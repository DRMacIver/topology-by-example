---
name: Local homotopy properties of chain extensions
kind: transfer
operator: chain-extension
clauses:
  - [~result.semilocally-contractible, arg1.semilocally-contractible]
  - [~arg1.semilocally-contractible, result.semilocally-contractible]
  - [~arg1.weakly-locally-simply-connected, result.weakly-locally-simply-connected]
  - [~arg1.t1, ~result.weakly-locally-simply-connected, arg1.weakly-locally-simply-connected]
  - [~arg1.locally-contractible, result.locally-contractible]
status: lean
lean: TopologyByExample.ChainExtension.semiContractible_iff
lean_proof: >-
  ⟨TopologyByExample.ChainExtension.semiContractible_iff.mp,
  TopologyByExample.ChainExtension.semiContractible_iff.mpr,
  TopologyByExample.ChainExtension.weakLocalSimple,
  fun h k ↦ by let := h; exact TopologyByExample.ChainExtension.weakLocalSimple_base k,
  TopologyByExample.ChainExtension.localContractible⟩
---
## Statement

Let $C(X)$ be the [chain extension](../operators/chain-extension.md) of $X$.

* $C(X)$ is [semilocally contractible](../properties/semilocally-contractible.md)
  if and only if $X$ is.
* If $X$ is [weakly locally simply connected](../properties/weakly-locally-simply-connected.md),
  so is $C(X)$. The converse holds if $X$ is [$T_1$](../properties/t1.md).
* If $X$ is [locally contractible](../properties/locally-contractible.md),
  so is $C(X)$.

## Proof

If $X$ is empty or is not separable, then $C(X)=X$ and there is nothing to
prove. Suppose that $X$ is nonempty and separable. Let $r$ be the collapse.
For $S\subseteq X$ the [homotopy from the identity to the collapse](chain-extension-homotopy.md)
preserves $r^{-1}(S)$ at all times. Hence $r$ restricts to a homotopy
equivalence $r^{-1}(S)\to S$. If $S$ is a neighbourhood of $r(z)$ then
$r^{-1}(S)$ is a neighbourhood of $z$.

*Semilocal contractibility.* If the inclusion of $S$ in $X$ is nullhomotopic, then so is the inclusion
of $r^{-1}(S)$ in $C(X)$, since it is homotopic to a map factoring through
$S\hookrightarrow X$. Conversely, restrict a neighbourhood in $C(X)$ of
a point of $X$ to $X$, and compose the nullhomotopy of its inclusion with $r$.
This proves the first claim.

*Simply connected neighbourhoods.* If $S$ is simply connected, so is $r^{-1}(S)$. For the converse suppose that
$X$ is $T_1$, and let $S$ be a simply connected neighbourhood in $C(X)$ of
a point $x\in X$. If $S$ meets $C_n$ then it contains $d_n$. Otherwise the
open sets $C_n$ and $C(X)\setminus(C_n\cup\{d_n\})$ would separate $S$,
the second being open since $d_n$ is closed in $X$. Hence $r$ maps $S$
into $S\cap X$, and as above it is a homotopy equivalence onto $S\cap X$.
Thus $S\cap X$ is a simply connected neighbourhood of $x$ in $X$.

*Local contractibility.* Suppose that $X$ is locally contractible, and let $V$ be an open
neighbourhood of $z$. If $z\in X$, choose a contractible open neighbourhood
$S\subseteq V\cap X$ of $z$. Then $r^{-1}(S)$ is open, contractible and
contained in $V$. If $z$ is a chain point, its least open neighbourhood is a
finite chain with least element $z$. Moving every point to $z$ at the final
time contracts it. $\blacksquare$
