---
name: 'An isolated orbit point with trivial stabilizer makes the compact-open group discrete'
kind: general
concerns:
  properties: [compact-open-homeo-group, nontrivial-point-stabilizers]
status: lean
lean: TopologyByExample.LineBridges.discrete_test
---
## Statement

Let $x$ be a point of $X$ with trivial
[stabilizer](../properties/nontrivial-point-stabilizers.md).
If $x$ is isolated in its homeomorphism orbit, the
[compact-open topology](../properties/compact-open-homeo-group.md)
on the homeomorphism group is discrete.

## Proof

Choose an open neighbourhood $U$ of $x$ meeting its orbit only
at $x$. The identity is the only homeomorphism taking $x$ into
$U$. For any homeomorphism $f$, requiring $g(x)\in f(U)$
defines an open set in the compact-open topology since
$\{x\}$ is compact. It consists of $f$ alone, since
$f^{-1}g$ sends $x$ into $U$. $\blacksquare$
