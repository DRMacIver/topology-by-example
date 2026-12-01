---
name: The positive reciprocal sequence is a discrete countable space
kind: general
status: lean
lean: TopologyByExample.ReciprocalSubsets.reciprocalHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 1, p. 60'}
---
## Statement

The map $n\mapsto1/(n+1)$ is a homeomorphism from the discrete space
$\mathbb N$ onto the real subspace $\{1/n:n\geq1\}$.

## Proof

The [convergent sequence with its limit](../families/fort-spaces/results/convergent-sequence.md)
is the one-point compactification of the discrete natural numbers, with the
point at infinity mapped to $0$ and $n$ mapped to $1/(n+1)$. Restricting this
homeomorphism to the original natural numbers removes exactly the point $0$
and gives the required homeomorphism onto the positive reciprocal sequence.
$\blacksquare$
