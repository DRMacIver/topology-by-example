---
name: 'A countable dispersion set from two real coordinates'
kind: general
concerns:
  properties: [has-countable-dispersion-set, totally-disconnected]
status: lean
lean: TopologyByExample.PlanarLipschitz.dispersion_of_sections
---
## Statement

Let $X$ be any space and $p,q:X\to\mathbb R$ continuous, with
$x\mapsto(p(x),q(x))$ injective. If some countable $S\subseteq\mathbb R$
has the property that $p^{-1}(\{t\})$ is countable for every
$t\notin S$, then $X$ has a
[countable dispersion set](../properties/has-countable-dispersion-set.md).

## Proof

Choose a countable dense set $D\subseteq\mathbb R$ missing $S$,
by choosing a point outside $S$ in each open interval with
rational endpoints. Remove
$$
 p^{-1}(D)\ \cup\ \{x:p(x)\in S,\ q(x)\in D\}.
$$
The first set is a countable union of countable fibres. The
second injects into $S\times D$, so it too is countable.

On every nonempty connected subset of the remainder, $p$ is
constant since its image misses the dense set $D$. If the
constant is outside $S$, the image under $q$ is countable and
connected, hence a singleton. If the constant belongs to $S$,
the image under $q$ misses $D$ and is again a singleton.
Injectivity of the pair of coordinates finishes the proof.
$\blacksquare$
