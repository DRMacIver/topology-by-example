---
value: true
status: lean
lean: TopologyByExample.ConvergingSequenceNonHausdorff.semiregularSpace
---
We show that every open set $W$ contains, around each of its points $x$, a regular open set, that
is, an open set equal to the interior of its closure.

*If $x = \infty$.* Since [the sets $T_n$ form a neighbourhood base at $\infty$](results/neighbourhoods-of-infinity.md),
some $T_n$ satisfies $\infty \in T_n \subseteq W$. The set $T_n$ is open, and closed: its complement
$Y \times \{0, \dots, n - 1\}$ is open in $Y \times \mathbb{N}$, hence in $X$. A clopen set is
regular open.

*If $x = (y, k)$.* Let $e \colon Y \to X$ be the map $e(z) = (z, k)$. It is continuous and
injective, and it is an open map, since for $V$ open in $Y$ the set $V \times \{k\}$ is open in
$Y \times \mathbb{N}$, hence in $X$. Its image $Y \times \{k\}$ is closed in $X$, since its
complement is $\{\infty\} \cup \bigcup_{j \ne k} Y \times \{j\}$, whose trace on
$Y \times \mathbb{N}$ is open and whose complement $Y \times \{k\}$ is compact. The set
$e^{-1}(W)$ is open in $Y$ and contains $y$. Since $Y$ is
[semiregular](../opc-sequential-fan/semiregular.md), there is a regular open set $R$ of $Y$ with
$y \in R \subseteq e^{-1}(W)$. Then $x \in e(R) \subseteq W$, and we show that $e(R)$ is regular
open in $X$.

It is open, so $e(R) \subseteq \operatorname{int} \overline{e(R)}$. Conversely, let
$z \in \operatorname{int} \overline{e(R)}$, and let $O$ be open with
$z \in O \subseteq \overline{e(R)}$. As $e(R)$ lies in the closed set $Y \times \{k\}$, so does
$\overline{e(R)}$, and $z = e(y')$ for some $y' \in Y$. The set $e^{-1}(O)$ is open in $Y$ and
contains $y'$. It lies in $\overline{R}$: if $w \in e^{-1}(O)$ and $V$ is an open neighbourhood of
$w$ in $Y$, then $e(V)$ is an open neighbourhood of $e(w) \in \overline{e(R)}$, so it meets $e(R)$,
and since $e$ is injective, $V$ meets $R$. So
$y' \in \operatorname{int} \overline{R} = R$, and $z = e(y') \in e(R)$.

So the regular open sets form a base, and $X$ is [semiregular](../../properties/semiregular.md).
$\blacksquare$
