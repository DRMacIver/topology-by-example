---
name: Homeomorphisms extend over finite support extensions
kind: general
concerns:
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.congr
---
## Statement

Any homeomorphism $f:X\to Y$ extends to a homeomorphism of the
[finite support extensions](../operators/finite-support-extension.md).

## Proof

Send the vertex $v_A$ to $v_{f[A]}$. This bijection preserves
containment of supports in both directions and agrees with $f$
on original points, so it preserves open sets in both directions.
$\blacksquare$
