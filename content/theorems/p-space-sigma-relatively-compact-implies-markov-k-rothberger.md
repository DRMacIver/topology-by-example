---
name: σ-relatively compact P-spaces are Markov k-Rothberger
kind: implication
hypotheses: [p-space, sigma-relatively-compact]
conclusion: markov-k-rothberger
status: lean
lean: TopologyByExample.PSpace.markovKRothberger
---
## Statement

Every [σ-relatively compact](../properties/sigma-relatively-compact.md)
[P-space](../properties/p-space.md) is
[Markov k-Rothberger](../properties/markov-k-rothberger.md).

## Proof

If $X$ is empty there is no $k$-cover. Otherwise, as in the
[ordinary game](p-space-sigma-relatively-compact-implies-markov-rothberger.md),
choose a sequence $(y_n)$ such that for every $x\in X$ there is some
$y_i$ whose every open neighbourhood contains $x$.

On turn $n$ select a member of the current $k$-cover containing
$\{y_0,\dots,y_n\}$. This is possible since finite sets are compact.
Given a finite subset of $X$, each of its points has an associated
index $i$ as above, so any turn beyond all these indices covers the
whole finite set. The chosen members therefore form a countable
$\omega$-cover. In a P-space each such cover
[is a $k$-cover](lindelof-p-space-implies-k-rothberger.md), as required.
$\blacksquare$
