---
name: 'Reduced words'
order: 12
status: lean
lean: TopologyByExample.VerticalBernstein.reduced_form
---
## Statement

Every motion in $\langle G,f\rangle$ can be written, in traversal order,
as an initial $a\in G$ followed by a list of steps
$(f^{\varepsilon},g)$ with $\varepsilon=\pm1$ and $g\in G$.
Consecutive opposite signs can be required to have a nonidentity
intervening motion.

## Proof

Start with the identity. Prepending a member of $G$ combines it with
the initial motion. Prepending $f$ or $f^{-1}$ gives a new step with
the old initial motion following it. If this would violate the stated
rule, cancel the opposite powers and use the next old motion as the
new initial motion. These operations suffice to form every product. $\blacksquare$
