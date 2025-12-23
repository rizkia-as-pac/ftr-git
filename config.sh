alias gitlog='git log --all --decorate --oneline --graph'
alias gita='git status'
alias giko='GIT_EDITOR=nvim git commit'
function gpdiff {
  local tmp
  tmp="$(mktemp /tmp/gpdiff.XXXXXX)" || return 1

  # Pastikan berada di git repo
  git rev-parse --is-inside-work-tree >/dev/null 2>&1 || {
    echo "Not inside a git repository." >&2
    rm -f "$tmp"
    return 1
  }

  # Prompt
  cat >"$tmp" <<'PROMPT'
  buatkan saya git commit message yang profesional sesuai yang dengan conventionn. gunakan bahasa inggris, message harus juga ada scope nya, buat deskriptif, dan gunakan juga body jika memang terdapat banyak perubahan yang sebaiknya didetailkan di body JIKA PERUBAHAN TIDAK TERLALU BANYAK DAN TIDAK PERLU DIJELASKAN MAKA TIDAK PERLU MENGGUNAKAN BODY JANGAN BUAT BODY (WRITE IN CODEBLOCK SO I CAN EASILY COPY IT):
PROMPT
  printf "\n" >>"$tmp"

  # Diff:
  # - tanpa argumen: git diff (semua perubahan)
  # - dengan argumen: git diff <args...> (mis. file1 file2, --cached, commit range, dll)
  if [ "$#" -eq 0 ]; then
    git diff >>"$tmp"
  else
    git diff "$@" >>"$tmp"
  fi

  # Copy ke clipboard (linux xclip / mac pbcopy)
  if command -v pbcopy >/dev/null 2>&1; then
    pbcopy <"$tmp"
  else
    xclip -selection clipboard <"$tmp"
  fi

  rm -f "$tmp"
}


alias gitpushhelp="echo 'git push https://<username>:<token || password>@github.com/<username>/<repository>.git <branch>'"
alias gitclonehelp="echo 'git clone https://<username>:<token || password>@github.com/<username>/<repository>.git <branch>'"


