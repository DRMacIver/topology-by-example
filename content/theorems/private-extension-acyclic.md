---
name: Acyclicity in private extensions
kind: transfer
operator: private-extension
rule: iff-all
property: acyclic
status: lean
lean: TopologyByExample.PrivateExtension.acyclic_iff
---
## Statement

The [private extension](../operators/private-extension.md) of $X$ is
[acyclic](../properties/acyclic.md) if and only if $X$ is.

## Proof

Let $i$ denote the original inclusion and $p$ the projection. These
maps are continuous and $p\circ i$ is the identity. To deform the
identity of the extension to $i\circ p$, keep every point fixed for
$t<1$ and send it to its projection in the original copy at $t=1$.

For any open set $U$ of the extension, $(i\circ p)^{-1}(U)\subseteq U$
since $U$ contains the leaves of each of its original points. The inverse
image of $U$ under the deformation is therefore the open set
$$
([0,1)\times U)\cup([0,1]\times(i\circ p)^{-1}(U)).
$$
Thus $p$ is a homotopy equivalence and induces isomorphisms on reduced
integral homology in every degree. $\blacksquare$
