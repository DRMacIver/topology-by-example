---
name: Weak bases in locally Hausdorff Fréchet–Urysohn spaces
kind: implication
hypotheses: [weakly-first-countable, frechet-urysohn, locally-hausdorff]
conclusion: first-countable
status: lean
lean: TopologyByExample.WeakLimits.first_of_local
lean_proof: "@TopologyByExample.WeakLimits.first_of_local X t h1 h2 h3"
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[locally Hausdorff](../properties/locally-hausdorff.md) [Fréchet–Urysohn](../properties/frechet-urysohn.md)
space is [first countable](../properties/first-countable.md).

## Proof

Take a decreasing weak base $B_n(x)$. By the
[proof of $\alpha_1$](weakly-first-countable-locally-hausdorff-implies-alpha-1.md),
each $B_n(x)$ contains all but finitely many points of every infinite
set converging to $x$. If $B_n(x)$ were not a neighbourhood of $x$, a
sequence in its complement would converge to $x$ by the Fréchet–Urysohn
property. Its range would be infinite since finite sets are closed, a
contradiction. Thus the $B_n(x)$ are neighbourhoods and every open set
containing $x$ contains one of them. $\blacksquare$
