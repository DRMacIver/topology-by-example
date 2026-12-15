---
name: A space that is countable is ω-Rothberger
kind: implication
hypotheses:
- countable
conclusion: omega-rothberger
status: lean
lean: TopologyByExample.ForbiddenTriples.k3_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k3_1 _ _ inferInstance hn)
---
## Statement

If a space $X$ [is countable](../properties/countable.md), then $X$ [is ω-Rothberger](../properties/omega-rothberger.md).

## Proof

The finite subsets of a countable space $X$ form a countable family,
since each is the range of a finite sequence in $X$. This family
contains $\emptyset$, so list it as $F_0,F_1,\dots$ with repetitions
allowed. Given a sequence of $\omega$-covers, choose from the $n$th cover
a member containing $F_n$. Every finite set lies in one of the chosen
sets, all of which are proper and open. $\blacksquare$
