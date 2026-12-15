---
name: A space that has finitely many homeomorphism orbits and is rigid is k-Menger
kind: implication
hypotheses:
- finitely-many-orbits
- rigid
conclusion: k-menger
status: lean
lean: TopologyByExample.ForbiddenTriples.T834
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.T834 _ _ inferInstance hn inferInstance)
---
## Statement

If a space $X$ [has finitely many homeomorphism orbits](../properties/finitely-many-orbits.md) and [is rigid](../properties/rigid.md), then $X$ [is k-Menger](../properties/k-menger.md).

## Proof

$X$ [is finite](finitely-many-orbits-rigid-implies-finite.md), [is compact](finite-implies-compact.md), and [is weakly locally compact](compact-implies-weakly-locally-compact.md). It follows that $X$ [is σ-compact](compact-implies-sigma-compact.md), [is hemicompact](weakly-locally-compact-sigma-compact-implies-hemicompact.md), and [is Markov k-Rothberger](hemicompact-implies-markov-k-rothberger.md).

It follows that $X$ [is Markov k-Menger](markov-k-rothberger-implies-markov-k-menger.md) and [is strategically k-Menger](markov-k-menger-implies-strategically-k-menger.md). Thus $X$ [is k-Menger](strategically-k-menger-implies-k-menger.md). $\blacksquare$

## Examples

* [The space of rational numbers](../spaces/rationals/index.md) has finitely many homeomorphism orbits and is not k-Menger.
* [The empty space](../spaces/empty-space/index.md) has finitely many homeomorphism orbits and is rigid.
* [The rigid countable real power](../spaces/rigid-real-power/index.md) is not k-Menger and is rigid.
