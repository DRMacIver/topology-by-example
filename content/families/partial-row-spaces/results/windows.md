---
name: 'Realising a finite test'
order: 2
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.window_nonempty
---
## Statement

If $D$ is dense in $2^L$, every window $W(F,u)$ is nonempty.

## Proof

The cylinder $\{y\in 2^L:y|_F=u\}$ is nonempty and open, so it
contains some $y\in D$. Take a length above every member of $F$,
using that $L$ is nonempty and has no greatest element. The prefix
of $y$ of this length lies in $W(F,u)$. $\blacksquare$
