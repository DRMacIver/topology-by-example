---
name: First countability and cofinite refinement
kind: transfer
operator: cofinite-refinement
clauses:
  - [~result.first-countable, arg1.first-countable]
  - [~arg1.countable, ~arg1.first-countable, result.first-countable]
lean_proof: >-
  ⟨TopologyByExample.CofiniteRefinement.reflectFirstCountableTopology,
  TopologyByExample.CofiniteRefinement.firstCountableTopology_of_countable⟩
status: lean
lean: TopologyByExample.CofiniteRefinement.reflectFirstCountableTopology
---
## Statement

If the [cofinite refinement](../operators/cofinite-refinement.md) $R(X)$ is [first
countable](../properties/first-countable.md), then $X$ is first countable. The
converse holds if $X$ is [countable](../properties/countable.md).

## Proof

At each $x$ choose a countable base of basic neighbourhoods $U_n\setminus F_n$ in the
refinement. For each $n$ shrink $U_n$ to an original open neighbourhood $V_n$ of $x$
by excluding each point of $F_n$ that some original neighbourhood excludes. If $W$ is
an original open neighbourhood of $x$, choose $n$ with $U_n\setminus F_n\subseteq W$.
Then $V_n\subseteq W$, since every remaining point of $F_n$ must belong to $W$.

Conversely, a countable neighbourhood base at $x$ in $X$ gives one in the refinement
by taking all finite deletions that retain $x$. When $X$ is countable there are only
countably many such deletions. $\blacksquare$
