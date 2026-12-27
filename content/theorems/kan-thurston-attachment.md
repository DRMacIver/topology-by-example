---
name: Acyclic envelopes for aspherical attachments
kind: general
concerns: {properties: [aspherical, acyclic]}
status: lean
lean: TopologyByExample.KanThurston.Envelope.attach
---
## Statement

Use the notation and hypotheses of the
[action extension across a product](kan-thurston-actions.md), giving
all the orders their upper-set topologies. Say that a monotone map
is an *acyclic envelope* if its source and target are
[aspherical](../properties/aspherical.md), its target is also
[acyclic](../properties/acyclic.md), and the map
[admits extensions of actions](order-actions-injective.md).

Assume $J$ is contractible, $H$ is acyclic and aspherical, and
$u:X\to W$ and $g:R\to Y$ are acyclic envelopes. Then the map
$P\to Q$ constructed there is an acyclic envelope.

## Proof

The action extension is already known. As $H$ is acyclic,
[projection](product-of-acyclic-spaces.md) $R\times H\to R$ is an
integral homology equivalence. So is its section at $b$. Thus the
inclusion $W\to Q$ gives a
[homology equivalence](double-cylinder-homology.md). In particular
$Q$ is acyclic.

For asphericity use [Whitehead’s union theorem](aspherical-union.md)
on each double cylinder. Principal open sets are contractible, so
the local hypotheses hold. The two open cylinders retract by homotopy
to their ends and meet in the common domain. We check in each case
that loops in both ends and in the common domain are detected in the
whole cylinder.

Maps admitting extensions of actions induce injections on fundamental
groups. They also compose. Indeed one can extend the permutation labels
of the first extension through the second map, then evaluate the
resulting permutations at a fixed state to obtain the required
intertwining functions. In particular $a=vg$ detects loops.

For $Q$ project to $W$ by the identity on $W$ and by $a$ on the
first coordinate of $R\times H$. This detects loops from $W$ and
from $R$. There is also a map to $H$, constant at $b$ on
$W$. Together the two maps detect loops from $R\times H$.
All three orders are aspherical, so $Q$ is aspherical.

In $B$ collapse the factor $J$ to obtain a projection to $X$. It
detects loops from $X$, from $R$ and from $R\times J$, since $f$
detects loops by $uf=a$ and $J$ is contractible. This proves
asphericity of $B$. The collapse itself admits extensions of actions.
For a flat labelling on $B$, use the regular action of its restriction
to $X$. Extend the identity intertwining functions across the short
cylinder to the section at $l$, and along $\{x\}\times J$ by the
unique normalized transport from $l$. The triangle identity in
the [product calculation](kan-thurston-actions.md) gives equivariance.

Finally project $P$ to $W$ by that collapse followed by $u$ on $B$,
by $v$ on $Y$ and by $a$ on $R$. These three maps detect loops.
As $B,Y,R$ are aspherical, the union theorem gives asphericity of
$P$. $\blacksquare$
