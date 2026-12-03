---
name: Enumeration of the countable limit ordinals
status: lean
lean: TopologyByExample.MisraSparse.increasing_limitEnumeration
---
## Statement

The map $e(\beta) = \omega \cdot (1 + \beta)$ for $\beta < \omega_1$ is strictly increasing, and its range is exactly the set of nonzero countable limit ordinals.

## Proof

Left addition by $1$ and left multiplication by $\omega$ are strictly increasing functions of the right argument in ordinal arithmetic, so their composite $e$ is strictly increasing. Sums and products of countable ordinals are countable, and $\omega \cdot \delta$ is a nonzero limit ordinal whenever $\delta > 0$; thus $e(\beta)$ is a nonzero countable limit ordinal for every $\beta < \omega_1$.

Conversely, every nonzero countable limit ordinal has the form $\omega \cdot \delta$ for some ordinal $\delta > 0$. Since $\delta \ge 1$, ordinal subtraction yields an ordinal $\gamma = \delta - 1$ with $1 + \gamma = \delta$. Moreover $\gamma \le 1 + \gamma = \delta \le \omega \cdot \delta < \omega_1$, so $\gamma < \omega_1$ and $e(\gamma) = \omega \cdot \delta$. $\blacksquare$
