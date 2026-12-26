---
name: Concentration in the two topologies
order: 2
status: lean
lean: TopologyByExample.MichaelModification.concentrated_iff
---
## Statement

The set $L$ is concentrated on $D$ if and only if every open
neighbourhood of $D$ in $M(D,L)$ has countable complement.

## Proof

*Ambient concentration gives countable complements.* Let $U$ be
open in $M(D,L)$ and contain $D$. For each $d\in D$ choose an
open neighbourhood $V_d$ in $X$ with $V_d\cap(D\cup L)\subseteq U$.
The union $V$ of the $V_d$ is open in $X$ and contains $D$.
The complement of $U$ is contained in $L\setminus V$, which is
countable.

*Countable complements give ambient concentration.* If $V$ is open
in $X$ and contains $D$, then $V\cap(D\cup L)$ is an open
neighbourhood of $D$ in $M(D,L)$ with complement $L\setminus V$.
$\blacksquare$
