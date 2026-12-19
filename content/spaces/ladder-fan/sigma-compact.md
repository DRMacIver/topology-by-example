---
value: false
status: lean
lean: TopologyByExample.LadderFan.not_sigmaCompact
---
Let $K$ be compact. Any $S\subseteq K\cap\omega_1$ meeting each $R_\alpha$
in only finitely many points is closed in the fan, since its complement is
open. Such an $S$ is discrete and compact, hence finite.

If $K\cap\omega_1$ were uncountable, for each $\beta<\omega_1$ we could
choose $f(\beta)\in K\cap\omega_1$ above $\beta$. Take a nonzero limit
$\delta<\omega_1$ with $R_\delta=\varnothing$ and $f[\delta]\subseteq\delta$.
Then $K\cap\delta$ is cofinal in $\delta$. Choose a strictly increasing
sequence there with supremum $\delta$. Its range meets each $R_\alpha$
only finitely. Indeed, for $\alpha<\delta$ the sequence eventually exceeds
$\alpha$, and for $\alpha>\delta$ the set $R_\alpha\cap\delta$ is finite.
This contradicts the preceding paragraph.

Thus every compact set is countable. Countably many such sets cannot
cover the uncountable fan. $\blacksquare$
