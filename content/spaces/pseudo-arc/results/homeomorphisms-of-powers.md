---
name: Homeomorphisms between powers of the pseudo-arc
status: lean
lean: TopologyByExample.PseudoArcConstruction.classify_power_homeomorph
---
## Statement

Every homeomorphism $e:P^I\to P^J$ between powers of the pseudo-arc
is given by a bijection $\sigma:J\to I$ and homeomorphisms
$g_j:P\to P$ by the formula
$$
e(y)_j=g_j(y_{\sigma(j)}).
$$

## Proof

Choose the [input and homeomorphism](invertible-coordinates.md)
for each output separately. If two outputs used the same input, the
first would determine the second, contradicting surjectivity. If some
input were unused, two vectors differing only in that input would have
the same image, contradicting injectivity. $\blacksquare$
