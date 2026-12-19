---
name: Common specialisations at limits along compact spaces
kind: general
concerns:
  properties: [strongly-choquet, subparacompact, coherent, compact, regular]
status: lean
lean: TopologyByExample.StronglyChoquetSpace.common_specialisation_of_contact
---
## Statement

Let $X$ be [strongly Choquet](../properties/strongly-choquet.md),
[subparacompact](../properties/subparacompact.md) and
[coherent](../properties/coherent.md). Suppose $f,g:K\to X$ are
continuous, where $K$ is [compact](../properties/compact.md) and
[regular](../properties/regular.md). If $t$ lies in the closure
of the set of parameters at which the two values have a common
generalisation, then $f(t)$ and $g(t)$ have a common specialisation.

## Proof

For each closed neighbourhood $N$ of $t$, let $C_N$ be the
intersection of the saturations of $f(N)$ and $g(N)$. It contains
a common generalisation of the two values at some point of $N$.
It is compact by coherence, since saturation preserves compactness.
Also $C_{N\cap M}\subseteq C_N\cap C_M$.

There is an irreducible closed set $D$ meeting all the $C_N$.
Indeed, take a minimal closed set meeting them all, using compactness
of each $C_N$ for descending chains. If two proper closed subsets
covered it, each would miss some $C_N$, so their union would miss
one too.

Each open neighbourhood of $f(t)$ contains $f(N)$ for some such
$N$ by regularity and continuity. It thus contains $C_N$ and meets
$D$, proving $f(t)\in D$. Similarly $g(t)\in D$. Both specialise
to a [least point of $D$](choquet-subparacompact-irreducible-least.md). $\blacksquare$
