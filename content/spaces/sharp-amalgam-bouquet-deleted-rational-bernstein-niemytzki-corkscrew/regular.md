---
value: true
status: lean
lean: TopologyByExample.LiphamAmalgam.AmalgamRatCorkscrew.regularSpace
---
## Proof

The corkscrew is [regular](../deleted-rational-bernstein-niemytzki-corkscrew/regular.md). Let $x \in X$
and let $W$ be an open neighbourhood of $x$.

*$x = b \in B$.* Take a collar $C(U, V) \subseteq W$, and open $U' \ni y_0$ in $Y$ and $V' \ni b$ in $B$
with $\overline{U'} \subseteq U$ and $\overline{V'} \subseteq V$. The closure of $C(U', V')$ lies in
$C(U, V)$.

*$x = k \in K$.* Take $U \ni k$ with $U \cap P = \{k\}$ and $\pi^{-1}(U) \subseteq W$, and $U' \ni k$ with
$\overline{U'} \subseteq U$. The closure of $\pi^{-1}(U')$ lies in $\pi^{-1}(\overline{U'}) \subseteq W$.

*$x = \iota_b(y)$, $y \notin P$.* Take $U' \ni y$ whose closure misses $P$ and satisfies
$\iota_b(\overline{U'}) \subseteq W$; the closure of $\iota_b(U')$ lies in $\iota_b(\overline{U'})$.
$\blacksquare$
