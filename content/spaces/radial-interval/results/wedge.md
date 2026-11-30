---
name: The radial interval topology is the wedge of the lines through the origin
status: lean
lean: TopologyByExample.RadialInterval.nonempty_homeomorph_wedge
order: 1
---
## Statement

Let $D$ be the set of lines through the origin (the line of slope $s$ for each real $s$, and the
vertical line), with the discrete topology, and let $W$ be the space obtained from
$\mathbb{R} \times D$ by identifying the points of $\{0\} \times D$ with each other. Then $X$ is
homeomorphic to $W$.

## Proof

Choose a direction vector $v_\ell$ of each line $\ell \in D$: $(1, s)$ for the line of slope
$s$, and $(0, 1)$ for the vertical line. The map $\mathbb{R} \times D \to X$,
$(t, \ell) \mapsto t v_\ell$, identifies exactly the points of $\{0\} \times D$, all sent to the
origin, and is onto; so it induces a bijection $h : W \to X$. Its inverse sends a point $(a, b)$
with $a \ne 0$ to the class of $(a, \ell)$, $\ell$ the line of slope $b/a$, and a point $(0, b)$
to the class of $(b, \text{vertical})$.

$h$ is continuous: by the definition of the quotient topology it is enough that the map
$(t, \ell) \mapsto t v_\ell$ is continuous, and as $D$ is discrete, it is enough that each map $t \mapsto t v_\ell$ is
continuous into $X$, which holds because the preimage of an open set of $X$ under it is the
(open) trace of that set on $\ell$, read in the coordinate $t$. The inverse is continuous: by the
definition of the topology of $X$, it is enough that its composite with each map $t \mapsto tu$,
$u \ne 0$, is continuous. Writing $u = (u_1, u_2)$, this composite is $t \mapsto$ the class of
$(t u_1, \ell)$ if $u_1 \ne 0$, $\ell$ the line of slope $u_2/u_1$, and of $(t u_2, \text{vertical})$
if $u_1 = 0$ (for $t = 0$ both give the collapsed point), a continuous map followed by the
quotient map. $\blacksquare$
