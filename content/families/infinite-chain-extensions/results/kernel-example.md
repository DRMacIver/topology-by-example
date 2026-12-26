---
name: A kernel retract that fails co-sobriety
order: 24
when: [kc, singletons]
status: lean
lean: TopologyByExample.InfiniteChain.kernel_counterexample
references:
  - source: xu-xu-ji-qiu-2026-kernel-retracts
    locator: 'Theorem 8.1 and Corollary 8.2, pp. 7–8 of the preprint'
    note: 'The counterexample for van Douwen’s space.'
---
## Statement

Suppose $Z$ is KC and every $k$-irreducible subset of $Z$ missing
$o$ is a singleton. Then $E$ is co-sober but the image of the
[kernel](kernel.md) is not.

## Proof

The [criterion](co-sobriety.md) applies because compact sets in $Z$
are closed. The kernel image is homeomorphic to $Z$. Here $Z$ itself
is a nonempty compact saturated set. A covering by two proper compact
subsets would give two disjoint nonempty open complements, impossible
by hyperconnectedness. Thus $Z$ is $k$-irreducible. As $Z$ is $T_1$
and has at least two points, $Z$ cannot be the saturation of a point. $\blacksquare$
