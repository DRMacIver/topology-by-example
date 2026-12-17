---
value: true
status: lean
lean: TopologyByExample.PengWuVec.meagre_hereditary
---
We first show that $V$ is hereditarily Lindelöf. Let $(x_\xi)_{\xi < \omega_1}$ be any family
of points in $V$ together with basic open neighbourhoods $U_\xi$ around $x_\xi$. Passing to
uncountable subfamilies via the $\Delta$-system lemma on the finite sets of generator indices
and coordinate supports, we may fix common core indices, a common finite support of
coordinates, and the same number of remaining generator indices beyond a common root. Using
second countability of the finite-dimensional real parameter space for the coordinates and
coefficients, every uncountable subset has a condensation point in the parameter tuple
$(\theta \circ b, c)$ of generator parameters and real coefficients.

Given any positive tolerances on the core coordinates and finitely many test coordinates
outside the core, choose a tail block whose generator coordinates all lie strictly above
the test indices and whose real coefficients are arbitrarily close to those of a fixed block.
The rational independence of the phases $\theta_\alpha$ and the unbounded oscillation of
$f(x) = x^{-1}\sin(x^{-1})$ near $0$ produce a pair of blocks whose linear combinations match
the required values simultaneously at all test coordinates while cancelling on the core. Thus
no uncountable right-separated subspace exists in $V$, so $V$ is hereditarily Lindelöf.

Since $\mathbb{R}^{\mathbb{N}} \times c_{00}$ is second countable, the product
$X = V \times \mathbb{R}^{\mathbb{N}} \times c_{00}$ is also hereditarily Lindelöf. $\blacksquare$
