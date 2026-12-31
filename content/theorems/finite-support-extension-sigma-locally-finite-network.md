---
name: σ-locally finite networks in finite support extensions
kind: transfer
operator: finite-support-extension
rule: iff-all
property: sigma-locally-finite-network
status: lean
lean: TopologyByExample.FiniteSupportExtension.sigmaLocallyFiniteNetwork_iff
---
## Statement

The [finite support extension](../operators/finite-support-extension.md)
$F(X)$ has a [σ-locally finite network](../properties/sigma-locally-finite-network.md)
if and only if $X$ has one.

## Proof

*From $X$ to the extension.* Take a network in $X$ that is a countable
union of locally finite families. These families
[remain locally finite](finite-support-extension-locally-finite-families.md)
in $F(X)$. Add one more locally finite family consisting of all the
[vertex singletons](finite-support-extension-vertex-singletons.md).
The enlarged family is a network. At an original point use a member
of the original network inside the trace of the given open set.
At a vertex use its singleton.

*From the extension to $X$.* Intersect each member of a σ-locally
finite network in $F(X)$ with $X$. Each locally finite family gives
a locally finite family of traces by restricting neighbourhoods to $X$.
Each open set of $X$ is [open in $F(X)$](finite-support-extension-open-embedding.md),
so the traces still give a network. $\blacksquare$
