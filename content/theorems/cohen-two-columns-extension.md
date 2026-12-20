---
name: The two-column principle and small families of reals in the Cohen model
kind: general
status: lean
lean: TopologyByExample.Forcing.CohenSymmetry.hypothesis_extension
---
## Statement

Let $M$ be a countable transitive model of ZFC and the generalised
continuum hypothesis. Let $G$ be generic over $M$ for the forcing
adding $\omega_2^M$ Cohen reals. The following holds in $M[G]$.

Write $V=\mathcal P(\omega)$. There is a linearly ordered set $I$ of
size at most $\mathfrak c$ and a family $C_i\subseteq V$ for each
$i\in I$ such that $2^{|C_i|}\le\mathfrak c$ and every $E\in V$ belongs
to all sufficiently late $C_i$. The same order has the following
[two-column property](../axioms/cohen-two-columns.md).

Let $A_i,B_i\subseteq\omega$ for $i\in I$ and let $\mathcal L$ be a
proper filter on $\omega$. Suppose that for each $E\in V$ we have $E\in\mathcal L$ whenever
$$
\forall i\in I\;\exists j\ge i\;(A_j\subseteq E\ \lor\ B_j\subseteq E).
$$
There is a map $u:V\to I$ such that for any disjoint finite $F,H\subseteq V$,
some integer belongs to all $A_{u(S)}$ with $S\in F$ and all $B_{u(S)}$
with $S\in H$.

## Proof

Put $\kappa=\omega_2^M$. Cohen forcing has the countable chain condition
and preserves cardinals. In the extension
$\mathfrak c=2^{\aleph_1}=\kappa$. Indeed the generic reals give the lower
bound. For the upper bound, a nice name for a subset of $\omega_1$
uses one countable antichain per ordinal below $\omega_1$. The forcing
has size $\kappa$ in $M$, and there are at most
$\kappa^{\aleph_1}=(2^{\aleph_1})^{\aleph_1}=\kappa$ such names in $M$.

Take $I=\kappa$ and enumerate $V$ in order type $\kappa$. Let $C_i$ be
the set of entries strictly before $i$. Every real is eventually
included, and $|C_i|\le\aleph_1$. Thus its power set has size at most
$\mathfrak c$. Even the tagged pairs $(i,S)$ with $S\subseteq C_i$ can
be injected into $V$, by coding $i$ and $S$ separately and pairing the
two reals.

For the two columns apply the
[independent rows theorem](cohen-independent-submatrix.md). The
cofinal trace condition holds since $j>i$ implies $j\ge i$. We obtain
a set $J\in M$ of independent rows of size $\kappa$ in $M$, hence also
in $M[G]$. Choose an injection $u:V\to J$ there. The sets $u[F]$ and
$u[H]$ are disjoint, so choosing the first column on one and the second
on the other gives the required integer. $\blacksquare$
