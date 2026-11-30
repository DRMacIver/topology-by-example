---
name: Convergent sequence with two limits
aliases: [sequence with a doubled limit, '$\omega + 1$ with the endpoint doubled']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.TwoLimitSequence.nat 0⟩"}
lean:
  type: TopologyByExample.TwoLimitSequence
  module: TopologyByExample.Spaces.TwoLimitSequence
references:
  - {source: pi-base, locator: S000037, note: 'the same doubling of the endpoint, applied to $\omega_1 + 1$'}
forms:
  subject: the convergent sequence with two limits
---
## Definition

The points of the space $X$ are the natural numbers $n \in \mathbb{N}$ and two
further points $a$ and $b$, the *limits*. A set $U \subseteq X$ is open if

- whenever $a \in U$, there is $N$ with $n \in U$ for all $n \ge N$;
- whenever $b \in U$, there is $N$ with $n \in U$ for all $n \ge N$.

These sets form a topology: the conditions are preserved by unions, and by
intersections of two sets, taking the larger of the two values of $N$. Every
natural number is isolated, since the set $\{n\}$ satisfies the conditions
vacuously. The open sets
$$A_N = \{a\} \cup \{n : n \ge N\}, \qquad B_N = \{b\} \cup \{n : n \ge N\}$$
form neighbourhood bases at $a$ and at $b$.

## Description

The sequence $0, 1, 2, \dots$
[converges both to $a$ and to $b$](results/converges-to-both-limits.md), and
[every neighbourhood of $a$ meets every neighbourhood of $b$](results/limit-neighbourhoods-meet.md),
so the space is [T₁](t1.md) but [not Hausdorff](t2.md):
[a continuous map to a Hausdorff space takes the same value at the two limits](results/maps-to-hausdorff-identify-limits.md).
It is [compact](compact.md) and [second countable](second-countable.md). It is
[totally disconnected](totally-disconnected.md) but not totally separated, since
[totally separated spaces are Hausdorff](../../theorems/totally-separated-implies-t2.md).
So total disconnectedness, even with compactness and second countability, does
not imply the Hausdorff property.
