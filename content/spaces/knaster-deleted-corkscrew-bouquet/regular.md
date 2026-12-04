---
value: true
status: lean
lean: TopologyByExample.KnasterDeletedCorkscrewBouquet.regularSpace
---
## Proof

For $0 < r < d_0$, the set $\overline{A}(r) = \{a\} \cup \{\pi(x, z) : x \in D,\; d(z, p) \le r\}$ is closed in $B(D)$: its complement contains $N(D, d_0 - r)$ around every $\beta(x)$ by the triangle inequality and has open traces on every fibre. Likewise, for any closed $F \subseteq D$ and $0 < \varepsilon < d_0$, the set $\overline{N}(F, \varepsilon) = \{\beta(x) : x \in F\} \cup \{\pi(x, z) : x \in F,\; d(z, b_0) \le \varepsilon\}$ is closed in $B(D)$, since its complement contains $A(d_0 - \varepsilon)$, contains $S(D \setminus F)$, and has open traces on every fibre. Finally, for any $x \in D$, $z \in K^{\circ}$, and $0 < \delta < \min(d(z, p), d(z, b_0))$, the image $\pi(x, \overline{B}(z, \delta))$ of the closed metric ball in $K^{\circ}$ is closed in $B(D)$, as its complement contains $A(d(z, p) - \delta)$, contains $N(D, d(z, b_0) - \delta)$, and has open fibre traces.

Let $u \in B(D)$ and let $U \subseteq B(D)$ be an open neighbourhood of $u$.

*Case 1: $u = a$.* Choose $r > 0$ with $A(r) \subseteq U$ and set $r' = \min(r, d_0) / 2$. Then $\overline{A}(r')$ is a closed neighbourhood of $a$ contained in $U$.

*Case 2: $u = \beta(x)$.* Choose an open neighbourhood $V \subseteq D$ of $x$ and $\varepsilon > 0$ with $N(V, \varepsilon) \subseteq U$. Because [the deleted Tychonoff corkscrew is regular](../deleted-tychonoff-corkscrew/regular.md), there is a closed neighbourhood $F \subseteq D$ of $x$ with $F \subseteq V$. Setting $\varepsilon' = \min(\varepsilon, d_0) / 2$, the set $\overline{N}(F, \varepsilon')$ is a closed neighbourhood of $\beta(x)$ contained in $U$.

*Case 3: $u = \pi(x, z)$.* Choose $\delta > 0$ with $\pi(x, B(z, \delta)) \subseteq U$ and set $\delta' = \min(\delta, d(z, p), d(z, b_0)) / 2$. Then $\pi(x, \overline{B}(z, \delta'))$ is a closed neighbourhood of $\pi(x, z)$ contained in $U$. $\blacksquare$
