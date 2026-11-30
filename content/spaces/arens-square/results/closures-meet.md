---
name: Two rational points whose neighbourhoods have meeting closures
status: lean
lean: TopologyByExample.ArensSquare.closure_inter_closure_nonempty
order: 1
---
## Statement

If $U$ is a neighbourhood of $(\tfrac13, \tfrac12)$ and $V$ a neighbourhood of
$(\tfrac23, \tfrac12)$, then $\overline{U} \cap \overline{V}$ is nonempty.

## Proof

Write $p = (\tfrac13, \tfrac12)$ and $q = (\tfrac23, \tfrac12)$, points of $S$. Choose
$\varepsilon \le \tfrac18$ with $U_\varepsilon(p) \subseteq U$ and $U_\varepsilon(q) \subseteq V$.
Choose a rational $r$ with $|r\sqrt2 - \tfrac12| < \varepsilon$; then $0 < r\sqrt2 < 1$, and
$m = (\tfrac12, r\sqrt2)$ is a point of $M$. We show that $m$ lies in the closure of
$U_\varepsilon(p)$; the same argument, with $\tfrac23$ in place of $\tfrac13$, shows that it lies
in the closure of $U_\varepsilon(q)$.

Let $\delta > 0$. The intervals $(r\sqrt2 - \delta, r\sqrt2 + \delta)$ and
$(\tfrac12 - \varepsilon, \tfrac12 + \varepsilon)$ meet, since $|r\sqrt2 - \tfrac12| < \varepsilon$,
and their intersection is an open interval $J \subseteq (0, 1)$. The open box
$(\max(\tfrac14, \tfrac13 - \varepsilon), \tfrac13) \times J$ contains a point $s$ of $S$, by the
density of the rationals. Its horizontal coordinate lies strictly between $\tfrac14$ and
$\tfrac34$ and within $\varepsilon$ of $\tfrac13$, and its height lies within $\delta$ of
$r\sqrt2$ and within $\varepsilon$ of $\tfrac12$. So $s$ lies in the strip $U_\delta(m)$ and in
$U_\varepsilon(p)$. Every basic neighbourhood of $m$ thus meets $U_\varepsilon(p)$.
$\blacksquare$
