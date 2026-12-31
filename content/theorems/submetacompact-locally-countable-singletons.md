---
name: Locally finite layers of singletons in submetacompact spaces
kind: general
concerns:
  properties: [submetacompact, locally-countable, sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.SubmetacompactSpace.singleton_layers
---
## Statement

Let $D$ be a subset of a [submetacompact](../properties/submetacompact.md)
space $X$. If every point of $X$ has a neighbourhood meeting $D$ in
a countable set, then the family $\{\{d\}:d\in D\}$ is σ-locally
finite in $X$.

## Proof

Apply the [refinement theorem](submetacompact-locally-countable-family-refinement.md)
to the family of these singletons. A set $L$ with
$d\in L\subseteq\{d\}$ can only be $\{d\}$, so every required
singleton occurs. Keep only these singletons in each locally finite
family. $\blacksquare$
