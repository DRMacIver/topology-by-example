---
name: 'σ-locally finite $k$-networks in finite support extensions'
kind: transfer
operator: finite-support-extension
rule: iff-all
property: sigma-locally-finite-k-network
status: lean
lean: TopologyByExample.FiniteSupportExtension.sigmaLocallyFiniteKNetwork_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ has a [σ-locally finite $k$-network](../properties/sigma-locally-finite-k-network.md)
if and only if $X$ has one.

## Proof

*From $X$ to the extension.* Start with a σ-locally finite $k$-network
in $X$. Its locally finite families
[remain locally finite](finite-support-extension-locally-finite-families.md)
in $F(X)$. Adjoin the [locally finite family of vertex singletons](finite-support-extension-vertex-singletons.md).

Suppose $K\subseteq U$ in $F(X)$, with $K$ compact and $U$ open.
The [union of the supports](finite-support-extension-compact-supports.md)
$S(K)$ is compact in $X$. We have
$$
K\cap X\subseteq S(K)\subseteq U\cap X,
$$
since each original point has itself as its sole support point and
each vertex in $U$ forces its whole support into $U$. Finitely many
members of the original $k$-network cover $S(K)$ inside $U\cap X$.
To cover $K$ inside $U$, add the singletons of the
[finitely many vertices in $K$](finite-support-extension-compact-subsets.md).

*From the extension to $X$.* Take traces on $X$ of the members of
a σ-locally finite $k$-network in $F(X)$. Local finiteness passes to
traces by restricting neighbourhoods. A compact subset of $X$ is
compact in $F(X)$ and each open set of $X$ is
[open in $F(X)$](finite-support-extension-open-embedding.md).
Thus the finite covers required in $X$ are obtained by taking traces
of the corresponding finite covers in $F(X)$. $\blacksquare$
