---
name: Every $W$-space is $\alpha_1$
kind: implication
hypotheses:
- w-space
conclusion: alpha-1
status: lean
lean: TopologyByExample.WSpace.alpha
cross_ids:
  pi-base:
  - T000897
---
## Statement

Every $W$-space is $\alpha_1$.

## Proof

For countably many sets $S_n$ converging to $x$, put $D=\bigcup_n S_n$. The traces on $D$ of moves after finite histories from $D$ form a countable base for the traces of neighbourhoods of $x$. Otherwise the second player could keep choosing points of $D$ outside one fixed neighbourhood. Take successive finite intersections to get a decreasing base $B_n$. Then $\bigcup_n (S_n\cap B_n)$ contains almost all of every $S_n$ and converges to $x$, since only finitely many rows can contribute points outside a given neighbourhood, each contributing only finitely many. $\blacksquare$
