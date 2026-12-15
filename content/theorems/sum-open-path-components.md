---
name: A disjoint sum has open path components iff both summands do
kind: transfer
operator: sum
rule: iff-all
property: open-path-components
status: lean
lean: TopologyByExample.SatX2.openPathComponents_sum_iff
---
## Statement

$X \sqcup Y$ has [open path components](../properties/open-path-components.md) (every point has a path connected neighbourhood) if and only if $X$ and $Y$ both have.

## Proof

The summands are open in $X \sqcup Y$ and carry their own topologies.

*If $X$ and $Y$ have the property.* A path connected neighbourhood in $X$ of a point of $X$ is, as the image of a path connected set under the open inclusion, a path connected neighbourhood of the point in $X \sqcup Y$. The same applies to $Y$.

*If $X \sqcup Y$ has the property.* Let $x \in X$ and let $N$ be a path connected neighbourhood of $x$ in $X \sqcup Y$. Being connected and meeting the clopen set $X$, it lies in $X$. A subset of $X$ is path connected in $X$ exactly when its image is path connected in the sum, so $N$ is a path connected neighbourhood of $x$ in $X$. The same applies to $Y$. $\blacksquare$
