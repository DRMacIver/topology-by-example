---
name: Pytkeev families from compact Hausdorff tests
kind: general
concerns:
  properties: [k2-space, countable-tightness, pytkeev]
status: lean
lean: TopologyByExample.PytkeevSpace.of_probe_closure
---
## Statement

Let $X$ be a [compactly generated](../properties/k2-space.md) space
of [countable tightness](../properties/countable-tightness.md).
Suppose $x\in\overline A$ but $x\notin\overline{\{a\}}$ for all
$a\in A$. Then there is a sequence of infinite subsets of $A$ such
that every neighbourhood of $x$ contains one of them.

## Proof

Call a countable family of infinite subsets of $A$ a *Pytkeev family*
at $y$ if every neighbourhood of $y$ contains some member of the family.
By countable tightness we may replace $A$ by a countable subset with
$x$ still in its closure. Put
$$D=\bigcup_{a\in A}\overline{\{a\}}.$$

First consider a continuous map $f:K\to X$ from a compact Hausdorff
space and a point $p\in\overline{f^{-1}(D)}$ with $y=f(p)\notin D$.
We claim there is a Pytkeev family at $y$.

For $E\subseteq K$ write
$$T(E)=\{a\in A:f(E)\cap\overline{\{a\}}\ne\varnothing\}.$$
Every neighbourhood $E$ of $p$ has infinite $T(E)$. Otherwise
$\bigcup_{a\in T(E)}\overline{\{a\}}$ is a closed subset of $D$
whose preimage contains $E\cap f^{-1}(D)$ and therefore $p$.

Suppose no Pytkeev family exists at $y$. For each $\alpha<\omega_1$
choose recursively an open neighbourhood $U_\alpha$ of $y$ and a
closed neighbourhood $C_\alpha$ of $p$ contained in $f^{-1}(U_\alpha)$.
Write $B_\alpha=K\setminus f^{-1}(U_\alpha)$. Require that
$$T(E\cap B_\alpha)\ \text{is infinite whenever }T(E)\ \text{is infinite}$$
for each finite intersection $E$ of earlier sets $C_\beta,B_\beta$,
including the empty intersection $K$.

Indeed, there are only countably many such $E$. From each infinite
$T(E)$ delete a finite subset in all possible ways. The resulting
family is countable, so some open neighbourhood $U_\alpha$ of $y$
contains none of its members. Each infinite $T(E)$ thus has infinitely
many points outside $U_\alpha$. For each such point $a$ the closure of
$\{a\}$ misses $U_\alpha$, so $a\in T(E\cap B_\alpha)$. Regularity
of $K$ supplies $C_\alpha$.

For each $\delta<\omega_1$ choose
$$q_\delta\in\bigcap_{\alpha<\delta}C_\alpha
              \cap\bigcap_{\alpha\ge\delta}B_\alpha.$$
These closed sets have the finite intersection property. In any
finite selection, first intersect the $C_\alpha$, obtaining a
neighbourhood of $p$, then intersect with the $B_\alpha$ in increasing
order. The trace $T$ stays infinite throughout. Compactness now gives
$q_\delta$.

By compactness again, choose $q$ in the closure of every tail of
$(q_\delta)_{\delta<\omega_1}$. Then $f(q)$ belongs to the closure
of the images $f(q_\delta)$, yet no countable subfamily has $f(q)$
in its closure. Indeed, its indices have a countable upper bound
$\alpha$. All $q_\delta$ for $\delta\le\alpha$ lie in $B_\alpha$,
whereas the remaining tail lies in $C_\alpha$, so $q\in C_\alpha$.
Thus $U_\alpha$ contains $f(q)$ and misses the chosen subfamily.
This contradicts countable tightness and proves the claim.

Finally, for every open neighbourhood $U$ of $x$, the set
$D\cup(X\setminus U)$ misses $x$ but contains $A$, so it is not
closed. Compact generation gives a continuous $f:K\to X$ from a
compact Hausdorff space for which its preimage is not closed.
A point $p$ in the closure of this preimage but outside it satisfies
$f(p)\in U\setminus D$ and $p\in\overline{f^{-1}(D)}$, since
$f^{-1}(X\setminus U)$ is closed. By the claim, $f(p)$ admits a
Pytkeev family. Hence $x$ is in the closure of the points admitting
such a family. Choose countably many of them with $x$ still in their
closure. The union of their families is a Pytkeev family at $x$,
which we may enumerate with repetitions. $\blacksquare$
