---
name: T₀ normal locally connected spaces with a dispersion point are countably metacompact
kind: implication
hypotheses: [t0, normal, has-dispersion-point, locally-connected]
conclusion: countably-metacompact
status: lean
lean: TopologyByExample.countablyMetacompactSpace_of_t0_normal_hasDispersionPoint_locallyConnected
---
## Statement

Every [T₀](../properties/t0.md), [normal](../properties/normal.md),
[locally connected](../properties/locally-connected.md) space that
[has a dispersion point](../properties/has-dispersion-point.md) is
[countably metacompact](../properties/countably-metacompact.md).

## Proof

Let $X$ be a T₀, normal, locally connected space with a dispersion point $p \in X$. As established
in the proof of [complete normality](t0-normal-dispersion-point-locally-connected-implies-completely-normal.md),
the set $\overline{\{p\}}$ has at most two points, and every singleton $\{x\}$ with
$x \notin \overline{\{p\}}$ is open in $X$.

Given any open cover $\mathcal{U}$ of $X$, pick for each $z \in \overline{\{p\}}$ a member
$U_z \in \mathcal{U}$ with $z \in U_z$, and set
$$\mathcal{V} = \{U_z : z \in \overline{\{p\}}\} \cup \{\{x\} : x \in X \setminus \overline{\{p\}}\}.$$
Each member of $\mathcal{V}$ is open and contained in some member of $\mathcal{U}$, and
$\mathcal{V}$ covers $X$. Moreover, any point $x \in X$ lies in at most the finite family
$\{U_z : z \in \overline{\{p\}}\}$ together with $\{x\}$, so $\mathcal{V}$ is a point-finite open
refinement of $\mathcal{U}$. Hence $X$ is metacompact, and in particular countably metacompact.
$\blacksquare$
