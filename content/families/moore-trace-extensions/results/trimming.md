---
name: 'Trimming a lifted closure'
order: 8
status: lean
lean: TopologyByExample.MooreTraces.Data.trim_closure
---
## Statement

Let $B,C\in\mathcal B$ with $\overline B^{\,X}\subseteq C$.
For every $k$ some $m$ satisfies
$\overline{B^m}^{\,Y}\subseteq C^k$.

## Proof

Choose $m$ so that $B^m\subseteq C^k$,
using $A_B\subseteq^*A_C$. The
[closure formula](closure.md) adds only points of
$\overline B^{\,X}\subseteq C$. $\blacksquare$
