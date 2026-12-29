---
name: Marked triangle cover
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: TopologyByExample.TriangleGroups.Marked.nonempty}
  - {condition: nontrivial, status: lean, lean: TopologyByExample.TriangleGroups.Marked.nontrivial}
lean:
  type: TopologyByExample.TriangleGroups.Marked.Space
  module: TopologyByExample.Spaces.MarkedTriangle.Witness
forms:
  subject: the marked triangle cover
---
## Definition

Start with the [triangle fibre product four-manifold](../triangle-fibre-product-manifold/index.md)
$M=(P\times P')/\Gamma$. Keep its notation for the even triangle
groups $D,D'$ and the label maps $\lambda,\lambda'$ onto $G=A_{17}$.
Write $a=r_0$, $b=r_1$ and $c=r_2=(ab)^{-1}$ in $D$.

Give $D$ a [second permutation action](results/marking.md) on
$221$ sheets, numbered $0$ through $220$. Arrange them in thirteen
consecutive rows of seventeen. Let $b$ act by the cyclic successor
$t$ in each row, and let $a$ act by the involution $s$ fixing $0$
and exchanging the following pairs.
$$
\begin{aligned}
&(1\,2)(3\,51)(4\,68)(5\,85)(6\,102)\\
&(7\,119)(8\,136)(9\,153)(10\,170)(11\,187)\\
&(12\,204)(13\,30)(14\,17)(15\,19)(16\,34)\\
&(18\,203)(20\,37)(21\,146)(22\,67)(23\,113)\\
&(24\,144)(25\,209)(26\,148)(27\,150)(28\,181)\\
&(29\,157)(31\,156)(32\,111)(33\,207)(35\,142)\\
&(36\,134)(38\,114)(39\,202)(40\,96)(41\,218)\\
&(42\,45)(43\,186)(44\,101)(46\,195)(47\,93)\\
&(48\,52)(49\,112)(50\,107)(53\,98)(54\,167)\\
&(55\,127)(56\,62)(57\,75)(58\,145)(59\,116)\\
&(60\,80)(61\,171)(63\,161)(64\,95)(65\,196)\\
&(66\,173)(69\,172)(70\,198)(71\,188)(72\,79)\\
&(73\,183)(74\,154)(76\,210)(77\,123)(78\,192)\\
&(81\,206)(82\,110)(83\,212)(84\,176)(86\,220)\\
&(87\,100)(88\,199)(89\,158)(90\,152)(91\,149)\\
&(92\,191)(94\,108)(97\,174)(99\,175)(103\,208)\\
&(104\,164)(105\,121)(106\,124)(109\,162)(115\,214)\\
&(117\,130)(118\,200)(120\,213)(122\,160)(125\,165)\\
&(126\,185)(128\,190)(129\,169)(131\,201)(132\,159)\\
&(133\,137)(135\,215)(138\,168)(139\,184)(140\,155)\\
&(141\,147)(143\,189)(151\,205)(163\,177)(166\,180)\\
&(178\,216)(179\,193)(182\,219)(194\,197)(211\,217)
\end{aligned}
$$
Mark sheet $1$, the unique sheet fixed by $c$. Write
$H=\operatorname{Stab}_D(1)$ and put
$$
\Pi=\{(u,v)\in H\times D':\lambda(u)=\lambda'(v)\}.
$$
The **marked triangle cover** is $X=(P\times P')/\Pi$ with the
quotient topology for the coordinatewise action.

## Description

The [covering $X\to M$](results/marking.md) preserves the
[positive sign of the Euler characteristic](euler-characteristic-zero.md)
and gives another [compact](compact.md) [aspherical](aspherical.md)
[four-manifold](locally-n-euclidean.md) with
[torsion-free integral homology](torsion-free-homology.md).
Here the [first homology group is infinite](results/first-homology.md).
There is a [continuous self-map without fixed points](fixed-point-property.md),
although [every homeomorphism has a fixed point](homeomorphism-fixed-point-property.md).
