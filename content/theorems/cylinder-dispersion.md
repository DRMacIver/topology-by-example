---
name: 'Dispersion sets must cover the labels of a mapping cylinder'
kind: general
concerns: {properties: [has-countable-dispersion-set, totally-disconnected]}
status: lean
lean: TopologyByExample.IsMappingCylinder.exists_surjection_dispersion_set
---
## Statement

Let $X$ be a [mapping cylinder](cylinder-deformation.md) with label
space $K$. If $D\subseteq X$ has totally disconnected complement,
there is a surjection $D\to K$.

## Proof

For each label $s$, the image of $(0,1]\times\{s\}$ is connected
and has at least two points, so it meets $D$. These images are
pairwise disjoint. Use the unique label at positive height and assign
an arbitrary label to the points of $D$ in the base. If $K$ is empty
then so are $X$ and $D$. $\blacksquare$
