---
name: 'Recognising countable sets by compact tests'
kind: general
concerns:
  properties: [separable, first-countable]
status: lean
lean: TopologyByExample.CompactTraceTests.lambda_of_closures
---
## Statement

In a nonempty [separable](../properties/separable.md)
[first countable](../properties/first-countable.md) space $Y$,
let $(V_i)_{i\in I}$ be open sets. Suppose for each countable
$T\subseteq I$ there is a countable compact $L\subseteq Y$
such that
$$
 i\in T\quad\Longleftrightarrow\quad
 L\cap\overline{V_i}\ne\varnothing.
$$
Then the Cantor space contains a
[$\lambda$-set](psi-branches-pseudonormal.md) of size $|I|$.

## Proof

Choose a dense sequence in $Y$ and assign each $i$ the
[trace code](transversal-fan-trace.md) of $V_i$. Each
countable $T$ is the inverse image of a $G_\delta$ set of
codes, using the compact set that recognises $T$. Applying
this to singletons shows that the codes are distinct. Every
countable subset of the range is therefore a relative
$G_\delta$, as required. $\blacksquare$
