---
name: A weakly Lindelöf star-compact space cannot consist of cut points
kind: implication
hypotheses: [weakly-lindelof, star-compact]
conclusion: ~cut-point-space
status: lean
lean: TopologyByExample.CutPointSpace.not_of_starCompact
---
## Statement

No [weakly Lindelöf](../properties/weakly-lindelof.md)
[star-compact](../properties/star-compact.md) space is
a [cut-point space](../properties/cut-point-space.md).

## Proof

Suppose otherwise. Take the [nested closed sets](weakly-lindelof-cut-point-nested-sequence.md)
$F_n$ and form the open sets
$$U_0=X\setminus F_1,\qquad U_{n+1}=\operatorname{int}F_n\setminus F_{n+2}.$$
These cover $X$. Indeed, for any point $x$, take the least $j$ with
$x\notin F_{j+1}$. If $j>0$ then $x\in F_j\subseteq\operatorname{int}F_{j-1}$,
so in either case $x\in U_j$.

Two members with indices differing by at least two are disjoint.
Thus the star of any selection with indices at most $m$ is contained in
$\bigcup_{j\le m+1} U_j$. This misses $F_{m+2}$, a contradiction.
$\blacksquare$
