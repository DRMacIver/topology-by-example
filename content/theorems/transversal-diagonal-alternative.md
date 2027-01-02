---
name: 'An ultrafilter admits diagonal unions on one side of an orthogonal pair'
kind: general
concerns:
  properties: [baire]
  spaces: [baire-space]
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.Bipolar.diagonal_or_orth
---
## Statement

For a family $\mathcal I$ of subsets of $X$, its
*[orthogonal](transversal-orthogonal-ideal.md)* $\mathcal I^\perp$
consists of the sets meeting every member of $\mathcal I$ finitely.
Suppose $\mathcal I=\mathcal I^{\perp\perp}$. Let $p\mapsto B_p$
map [Baire space](../spaces/baire-space/index.md)
$P=\mathbb N^{\mathbb N}$ onto $\mathcal I$, with
$\{p\mid x\in B_p\}$ open for each $x\in X$.

A family $\mathcal A$ *admits diagonal unions* along an
[ultrafilter](../glossary/filter-and-ultrafilter.md) $\mu$ on $X$
if there are decreasing $D_n\in\mu$ such that
$$
 \bigcup_n A_n\in\mathcal A
 \quad\text{whenever}\quad
 A_n\in\mathcal A\ \text{and}\ A_n\subseteq D_n
 \quad\text{for every }n.
$$

For each ultrafilter $\mu$ on $X$, at least one of $\mathcal I$
and $\mathcal I^\perp$ admits diagonal unions along $\mu$.

## Proof

*An avoidance test.* Suppose there are $V_n\in\mu$ such that
each $B\in\mathcal A$ meets some $V_n$ finitely. Then
$\mathcal A^\perp$ admits diagonal unions along $\mu$. Take
$D_n=\bigcap_{j\le n}V_j$. If $A_n\in\mathcal A^\perp$ and
$A_n\subseteq D_n$, fix $B\in\mathcal A$ and choose $j$ with
$B\cap V_j$ finite. The tail from $j$ onwards lies in $V_j$,
and each earlier $A_n$ meets $B$ finitely.

We find this test for one of the two families. Write
$B(W)=\bigcup_{p\in W}B_p$ for $W\subseteq P$.

*A countable cover gives the test for $\mathcal I$.* If countably
many $W_n$ with $B(W_n)\notin\mu$ cover $P$, take
$V_n=X\setminus B(W_n)$. Every $B_p$ misses one of these sets.
A finite cover can be repeated since $P$ is nonempty.

*Failure of the cover gives the test for $\mathcal I^\perp$.*
Apply the [closed remainder argument](transversal-positive-tests.md)
to the family of all $W\subseteq P$ with $B(W)\notin\mu$. It gives
a nonempty closed $K\subseteq P$ such that $B(V)\in\mu$ for each
nonempty relatively open $V\subseteq K$.

List a countable base of nonempty open sets of $K$ as $(U_n)$,
repeating terms if necessary. Take $V_n=B(U_n)$. Fix
$A\in\mathcal I^\perp$. The set $A\cap B(K)$ is countable. Indeed,
each point in it belongs to $A\cap B_p$ for some $p$ in a fixed
countable dense subset of $K$, by openness of the membership tests.
Each such intersection is finite.

Apply the [finite intersection argument](transversal-positive-tests.md)
to the countable set $A\cap B(K)$. In detail, the closed sets
$$
 \{p\in K\mid A\cap B_p\subseteq F\},
 \qquad F\subseteq A\cap B(K)\text{ finite},
$$
cover $K$. Closedness follows since one point outside $F$ witnesses
failure on an open set. The space $K$ is completely metrizable,
being closed in a [countable power](countable-power-completely-metrizable.md)
of a [discrete space](discrete-implies-completely-metrizable.md).
By the [Baire category theorem](completely-metrizable-implies-baire.md)
some closed set in this countable cover contains a $U_n$. Hence
$A\cap V_n\subseteq F$ for the corresponding finite $F$.

Applying the avoidance test gives diagonal unions for the opposite
family in either case, since $\mathcal I^{\perp\perp}=\mathcal I$.
$\blacksquare$
