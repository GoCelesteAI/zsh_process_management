# Zsh Process Management

Demo scripts from **Lesson 15** of the [Zsh Shell Tutorial Series](https://www.youtube.com/@codegiz).

## Scripts

| File | Topic |
|------|-------|
| `process_info.sh` | Process IDs (`$$`, `$PPID`, `$!`), `ps`, and `pgrep` |
| `background_jobs.sh` | Background jobs (`&`), `jobs`, `wait`, and `kill %N` |
| `trap_signals.sh` | Signal handling with `trap`, cleanup functions |
| `nohup_killall.sh` | Persistent processes with `nohup`, `killall` by name |

## Usage

```bash
chmod +x *.sh

# Explore process IDs and ps output
./process_info.sh

# Manage background jobs
./background_jobs.sh

# Signal trapping and cleanup
./trap_signals.sh

# nohup and killall
./nohup_killall.sh
```

## License

MIT
