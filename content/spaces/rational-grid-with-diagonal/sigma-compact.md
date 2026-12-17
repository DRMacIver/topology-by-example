---
value: false
status: lean
lean: TopologyByExample.RationalGrid.not_sigmaCompactSpace
---
Let $L$ be the closed subset of $X$ given by $x+y=\sqrt 2$.
On $L\cap G$ exactly one coordinate is rational, so $x-y$ is irrational.
The map $(x,y)\mapsto x-y$ sends $L$ onto the irrationals, since for every
irrational $t$ the point $((\sqrt 2+t)/2,(\sqrt 2-t)/2)$ lies in $L$.

If $X$ were $\sigma$-compact, intersecting a countable compact cover with
$L$ and taking continuous images would cover the irrationals by countably
many compact subsets of the irrationals. Each such set is closed in
$\mathbb R$ with empty interior by the density of $\mathbb Q$. Together
with the rational singletons these sets would cover $\mathbb R$ by
countably many nowhere dense sets, contrary to the [Baire category
theorem](../../theorems/completely-metrizable-implies-baire.md).
$\blacksquare$
