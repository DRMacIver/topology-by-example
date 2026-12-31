---
name: 'Countably many cosets with dense union in a weakly Lindelöf group'
kind: general
concerns:
  properties: [weakly-lindelof, admits-topological-group-structure]
status: lean
lean: TopologyByExample.Alpha.Feathered.dense_cosets
---
## Statement

Let $K$ be a subgroup with a countable neighbourhood base in a
[weakly Lindelöf](../properties/weakly-lindelof.md)
[topological group](../properties/admits-topological-group-structure.md)
$G$. Then countably many left cosets of $K$ have dense union in $G$.

## Proof

Take a neighbourhood base $(U_n)$ of $K$. For each $n$, use the
[countable translate theorem](group-countable-translates.md) to
choose a countable $D_n\subseteq G$ with $G=D_nU_n^{-1}$.
Put $D=\bigcup_n D_n$.

Let $O$ be nonempty open and choose $x\in O$. The set
$$
V=\bigcup_{k\in K}\{g:xgk\in O\}
$$
is open and contains $K$, since $g\in K$ allows $k=g^{-1}$.
Choose $n$ with $U_n\subseteq V$ and $y\in D_n$ with
$x\in yU_n^{-1}$. Then $x^{-1}y\in U_n\subseteq V$, so
$yk=x(x^{-1}y)k\in O$ for some $k\in K$.
Thus $\bigcup_{y\in D}yK$ meets every nonempty open set.
$\blacksquare$
