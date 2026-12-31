---
name: 'Residual conditions outside countably many coordinate slices'
kind: general
concerns:
  properties: [second-countable, rothberger, hereditarily-separable]
  operators: [product]
status: lean
lean: TopologyByExample.BooleanLuzin.away_of_generic
---
## Statement

Let $(x_\alpha)_{\alpha<\omega_1}$ be a sequence in $A$ that is
[generic in finite powers](dense-generic-sequences.md). Let
$e:X\to A$ be an injection whose range lies in the range of the
sequence. For any residual $R\subseteq A^m$, there is a countable
$C\subseteq X$ such that
$$
(e(t_1),\ldots,e(t_m))\in R
$$
whenever the $t_i$ are pairwise distinct and lie outside $C$.

## Proof

Intersect the inverse images of $R$ under the finitely many
coordinate permutations. This intersection is residual since
permutations act by homeomorphisms. Take a bound $\beta$ for the
intersection in the definition of genericity. Let $C$ be the inverse
image under $e$ of the terms indexed below $\beta$. This is countable
by injectivity.

For the proposed tuple choose indices representing its images.
They are distinct and at least $\beta$. Sort them into increasing
order, apply genericity and undo the sorting permutation. $\blacksquare$
