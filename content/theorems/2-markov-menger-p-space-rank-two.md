---
name: The second derivative of a Hausdorff 2-Markov Menger P-space is empty
kind: general
concerns: {properties: [p-space, 2-markov-menger, t2, finite-cantor-bendixson-rank]}
status: lean
lean: TopologyByExample.PSpace.second_derivative_empty
---
## Statement

A [Hausdorff](../properties/t2.md) [2-Markov Menger](../properties/2-markov-menger.md)
[P-space](../properties/p-space.md) has empty second [Cantor–Bendixson derivative](../glossary/cantor-bendixson-derivative.md),
so its Cantor–Bendixson rank is at most two.

## Proof

Its first derivative, the set of non-isolated points, is
[countable](2-markov-menger-p-space-countable-derivative.md).
In a $T_1$ P-space every countable set is closed, being a countable
union of closed singletons. Thus the first derivative is discrete,
since removing any one of its points leaves a closed set. Its own
derivative is empty. $\blacksquare$
