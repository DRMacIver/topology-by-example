---
name: 'Ladders on ordinals with labels on the rungs'
kind: general
concerns:
  properties: [developable, moore-space]
status: lean
lean: TopologyByExample.LadderSystems.Ladders.graded
references:
  - source: fuchino-et-al-2010-reflection
    locator: 'Extended version, Proposition 1.5, p. 5'
    note: 'The ordinary ladders correspond to the isolated successor nodes of the source by sending $\xi$ to $\xi+1$. The extra label gives a variation.'
---
## Statement

Let $\Gamma$ be an ordinal and $S\subseteq\Gamma$ a set of
ordinals of countable cofinality. At each $\alpha\in S$ fix a
strictly increasing sequence $s_\alpha(n)$ cofinal in $\alpha$
with every term below $\alpha$.

Given $t:\mathbb N\to T$, use $\Gamma\times T$ as the node set and
take the $n$th node at $p_\alpha$ to be $(s_\alpha(n),t(n))$.
These are [ladder systems](../families/ladder-systems/index.md).
A constant label with $T$ a singleton gives the ordinary ordinal
ladders. With $T=\mathbb N$ and $t(n)=n$ the *ranked ladders*
admit a grading.

## Proof

For $\alpha<\beta$ in $S$ all sufficiently late terms at $\beta$
have first coordinate above $\alpha$, and hence cannot occur at
$\alpha$. Thus the intersection of the two ranges is finite.
In the ranked version put $r(\xi,n)=n$. The grades tend to infinity
on each ladder, so the [development criterion](../families/ladder-systems/results/development.md)
applies. $\blacksquare$
