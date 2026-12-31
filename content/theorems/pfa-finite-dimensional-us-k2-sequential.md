---
name: 'Sequentiality of finite-dimensional $k_2$-spaces with unique sequential limits under PFA'
kind: implication
hypotheses: [k2-space, countable-tightness, unique-sequential-limits, finite-dimensional]
conclusion: sequential
axioms: [pfa, continuum-aleph-two]
status: lean
lean: TopologyByExample.OrdinalCopies.sequential_finite
lean_proof: "TopologyByExample.OrdinalCopies.sequential_finite (TopologyByExample.SetTheory.PFAFor.base a1) a2"
references:
- source: bella-dow-hernandez-gutierrez-2019
  locator: 'Section “Forcing copies of $\omega_1$”'
  note: The forcing argument is adapted to distinguish images of points in compact Hausdorff spaces.
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md) and
[$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).
Every [finite-dimensional](../properties/finite-dimensional.md)
[$k_2$-space](../properties/k2-space.md) of
[countable tightness](../properties/countable-tightness.md) with
[unique sequential limits](../properties/unique-sequential-limits.md) is
[sequential](../properties/sequential.md).

## Proof

Let $X$ satisfy the hypotheses and $\dim X\le d$. The proof of the
[countable-dimensional case](pfa-countable-dimensional-us-k2-sequential.md)
applies once we establish pseudoradiality and the neighbourhood tests
for maps from compact Hausdorff spaces. The former follows from the
[finite-dimensional pseudoradiality theorem](pfa-finite-dimensional-r0-k2-countably-tight-pseudoradial.md),
since unique sequential limits imply $T_1$.

For the tests let $g:K\to X$ be continuous with $K$ compact Hausdorff,
and let $T\subseteq K$ be nonempty and closed. Use the same pieces as
before, nonempty closed subsets of $T$ cut out by at most $\aleph_1$
open sets. Again every piece has a refinement $Q$ with a persistent
point in $g[Q]$. Otherwise the resulting conditions give a
[filter with infinitely many distinct limits](pfa-pseudoradial-many-limits.md),
which is [impossible in finite dimension](pfa-finite-dimensional-r0-k2-countably-tight-pseudoradial.md).

Suppose no piece has singleton image. Whenever a persistent image point
is obtained, pass to a refinement avoiding it. This is possible since
its complement is open and the piece has another image point.
Persistence is inherited under refinement, so we obtain a piece $P$
and $d+2$ distinct points $x_0,\ldots,x_{d+1}$ such that every
neighbourhood of every $x_i$ meets the image of every refinement of $P$.

For each $i$ take the complement of the other $d+1$ points. These
open sets cover $X$. By the dimension bound they admit an open
shrinking still covering $X$ with empty common intersection. The
$i$th member must still contain $x_i$. Refine $P$ successively into
the inverse images of these $d+2$ neighbourhoods. Persistence allows
each step, giving a nonempty piece in the inverse image of the empty
intersection. Thus some piece has singleton image. Shrinking its
defining open sets at one of its points gives the required tests,
and the ordinal selection and closedness argument apply.
$\blacksquare$
