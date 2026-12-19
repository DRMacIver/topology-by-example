---
name: The extended real line with reentry has closed kernels on compact Hausdorff domains
kind: general
concerns:
  properties: [k2-hausdorff, compact, t2]
status: lean
lean: TopologyByExample.extendedRealLineWithReentry_kTwoHausdorff
references:
  - {source: lattenero-reentry, locator: "Definition 2.1 and Open Problem 7.1(1)", note: Construction and question}
---
## Statement

Identify $-\infty,0,+\infty$ in the extended real line with its
order topology. In the quotient retain all open sets missing the
identified point and those open neighbourhoods of it with dense
inverse image. The resulting extended real line with reentry is
[$k_2$-Hausdorff](../properties/k2-hausdorff.md).

## Proof

The extended real line is a compact Hausdorff interval with
a countable base and no isolated points. In particular it is
sequential. The set of three points is closed. Apply the
[density modification theorem](density-modified-collapse-k2-hausdorff.md).
Equivalently, [the kernel is closed](k2-hausdorff-closed-kernels.md)
for each continuous map from a compact Hausdorff space. $\blacksquare$
