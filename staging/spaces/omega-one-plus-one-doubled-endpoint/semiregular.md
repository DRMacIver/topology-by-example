---
value: false
status: lean
lean: TopologyByExample.OmegaOnePlusOneDoubledEndpoint.not_semiregularSpace
---
The top points $\omega_1$ and $\omega_1'$ have the same punctured neighbourhoods: for a set $S$, each
of $S \cup \{\omega_1\}$ and $S \cup \{\omega_1'\}$ is a neighbourhood of its top point exactly when
$S$ contains a tail $\{s : \beta < s < \omega_1\}$ of the countable ordinals. And $\omega_1$ is not
isolated, as such tails are nonempty. So, by the theorem on
[points with the same punctured neighbourhoods](../../theorems/twin-points.md), the closure of every
neighbourhood of $\omega_1$ is a neighbourhood of $\omega_1'$. The set $X \setminus \{\omega_1'\}$ is
open, since [$X$ is T₁](t1.md), and contains $\omega_1$ but not $\omega_1'$, so $X$ is not
semiregular by [the theorem on such pairs of points](../../theorems/closure-neighbourhood-regular-open.md).
$\blacksquare$
