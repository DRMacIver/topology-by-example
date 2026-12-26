---
name: 'The weak Volterra property in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.weakly-volterra, arg2.weakly-volterra]
  - [~arg2.weakly-volterra, result.weakly-volterra]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.weaklyVolterra_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateCocountableExtension.weaklyVolterra_iff.mp,
  TopologyByExample.PrivateCocountableExtension.weaklyVolterra_iff.mpr⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [weakly Volterra](../properties/weakly-volterra.md)
if and only if $N$ is.

## Proof

Two dense $G_\delta$ sets in the extension restrict to dense
$G_\delta$ sets on each open copy, so meet if $N$ is weakly Volterra.

Conversely, let $A,B$ be disjoint dense $G_\delta$ sets in $N$.
Take the union of all copies of $A$, and likewise for $B$. These
unions are disjoint and dense in the extension because the open
copies have dense union. Both sets are $G_\delta$. Indeed, writing
$A=\bigcap_n U_n$ for open $U_n$, take for each $n$ the open union
of all copies of $U_n$. Their intersection is exactly the union of
all copies of $A$. The same argument works for $B$. $\blacksquare$
