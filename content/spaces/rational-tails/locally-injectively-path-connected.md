---
value: true
status: lean
lean: TopologyByExample.RationalTails.locallyInjective
---
The real line has an open interval basis, so the theorem on
[attaching lines](../../theorems/attached-lines-locally-injectively-path-connected.md)
gives the required neighbourhoods in the open subspace $Y$.
It remains to consider $p$.

*Joining injective paths.* In any subspace of $X$, the relation
of being equal or joined by an injective path is transitive. Indeed,
if two injective paths $f,g$ satisfy $f(1)=g(0)$, the set
$$
\{(s,t)\in[0,1]^2:f(s)=g(t)\}
$$
is sequentially closed by [uniqueness of sequential limits](unique-sequential-limits.md).
It is therefore closed in the metric square, hence compact.
Choose a pair $(s,t)$ with $s$ least. The initial part of $f$
up to $s$ and the final part of $g$ from $t$ meet only at their
common endpoint. Concatenating them, omitting any degenerate
piece, gives an injective path if the endpoints differ.

*Neighbourhoods of $p$.* Given an open neighbourhood $U$ of $p$,
choose $W$ and bounds $c_r$ as in the definition, increasing the
bounds to make them positive. Put
$$
V=\{p\}\cup\bigcup_{x\in W}L_x
  \cup\bigcup_{r\in\mathbb{Q}}\bigl(\{r\}\times(c_r,\infty)\bigr).
$$
This is an open neighbourhood of $p$ contained in $U$. Its trace
on the zero section is $W$, and its trace on each line is open.

Each point $(r,s)$ of a rational line with $s>c_r$ joins $p$
injectively by going to positive infinity. For $0\le u<1$, take
the point of height $s+(1-u)^{-1}-1$ on $L_r$, and at $u=1$
take $p$. Continuity at $1$ follows from the tail condition.

For $x\in W$, join $(x,s)$ to $(x,0)$ by a segment. Choose a rational
$r$ in a small open interval about $x$ contained in $W$. A segment
of the zero section joins $(x,0)$ to $(r,0)$, and the entire line
$L_r$ is available to go from there to $p$. Thus every point in
$V$ can be joined to $p$ in $V$. By the transitivity just proved
and reversal of paths, $V$ is injectively path connected.
$\blacksquare$

In particular the space is
[locally path connected](../../theorems/locally-injectively-path-connected-implies-locally-path-connected.md).
