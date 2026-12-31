---
name: 'Dense subspaces of countable powers of leading-index groups are Fréchet–Urysohn exactly when the full power is'
kind: general
concerns:
  properties: [countable, t1, countable-network, countable-tightness, frechet-urysohn]
  operators: [product, countable-power]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_power_frechet_iff
---
## Statement

Let $G$ be a [leading-index group](../families/leading-index-groups/index.md)
with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
For any countable nonempty $I$ and dense $D\subseteq G^I$, the
subspace $D$ is [Fréchet–Urysohn](../properties/frechet-urysohn.md)
if and only if $G^I$ is Fréchet–Urysohn.

## Proof

The Fréchet property passes to subspaces. Conversely suppose $D$
is Fréchet. If $r$ is isolated, $G$ is discrete and its countable
powers are first countable. Otherwise $G$ has
[no isolated points](../families/leading-index-groups/results/no-isolated.md).

Fix $a\in D$ and $i\in I$. The set of $y\in G^I$ with $y_i\ne a_i$
is open and dense, since the coordinate projection is open and
$G\setminus\{a_i\}$ is open and dense. Its intersection with $D$
is therefore dense in $D$. Choose a sequence in this intersection
converging to $a$. The terms in coordinate $i$ are eventually
above $a_i$, since they avoid $a_i$ and converge to it. Their labels
then give a sequence of nonroot labels converging to $r$.

Thus $D$ can [reproduce the neighbourhoods on countable sets](leading-index-dense-power-traces.md)
at any chosen point of $G^I$. Also $G$ is countable, so it has a
[countable network](countable-implies-countable-network.md).
Its [countable power does too](countable-power-countable-network.md),
and $G^I$ embeds in that power by fixing all unused coordinates.
Consequently $G^I$ has a countable network and is
[countably tight](locally-countable-network-implies-countable-tightness.md).
Apply the [Fréchet transfer theorem](countable-traces-frechet.md).
$\blacksquare$

Together with [agreement on the five $\alpha$-properties](leading-index-dense-power-alpha.md)
this also gives agreement on the strong and strict Fréchet properties.
Indeed among Fréchet spaces the strong property is
[equivalent](frechet-urysohn-alpha-4-implies-strongly-frechet-urysohn.md)
to [$\alpha_4$](strongly-frechet-urysohn-implies-alpha-4.md), and
the strict property is
[equivalent](frechet-urysohn-alpha-2-implies-strictly-frechet-urysohn.md)
to [$\alpha_2$](strictly-frechet-urysohn-implies-alpha-2.md).
