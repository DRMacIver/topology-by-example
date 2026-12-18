---
name: Spaces with a countable dispersion set and no closed point are Markov Rothberger
kind: implication
hypotheses: [has-countable-dispersion-set, ~has-closed-point]
conclusion: markov-rothberger
status: lean
lean: TopologyByExample.DispersionTargets.markov_of_dispersion_noClosed
---
## Statement

A space with a [countable dispersion set](../properties/has-countable-dispersion-set.md)
and no [closed point](../properties/has-closed-point.md) is
[Markov Rothberger](../properties/markov-rothberger.md).

## Proof

Let $D$ be a countable dispersion set. For $x\notin D$, choose
$y\ne x$ in $\overline{\{x\}}$. The pair $\{x,y\}$ is connected,
since every neighbourhood of $y$ contains $x$. Thus $y$ must lie
in $D$, whose complement is totally disconnected.

It follows that any family of open sets covering $D$ covers the space.
If the space is nonempty, enumerate $D$ with repetitions and on turn $n$
choose a member of the current cover containing its $n$th point.
For the empty space any legal choice wins. $\blacksquare$
