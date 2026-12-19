---
name: Local injective path connectedness in connected pseudonormal T₀ submetacompact spaces
kind: implication
hypotheses: [t0, submetacompact, pseudonormal, locally-injectively-path-connected, connected]
conclusion: injectively-path-connected
status: lean
lean: TopologyByExample.MinimalSeparation.paths_submetacompact
---
## Statement

Every [connected](../properties/connected.md)
[pseudonormal](../properties/pseudonormal.md) [T₀](../properties/t0.md)
[submetacompact](../properties/submetacompact.md) space
that is [locally injectively path connected](../properties/locally-injectively-path-connected.md)
is [injectively path connected](../properties/injectively-path-connected.md).

## Proof

Every point $x$ [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
$y$ by submetacompactness and the T₀ condition.

Write $aRb$ if $\overline{\{a\}}$ and $\overline{\{b\}}$ meet. We show that
$R$ is closed in $X\times X$. If $x$ lies outside a closed set $F$ and
$\overline{\{x\}}$ misses $F$, pseudonormality separates $\{y\}$ and $F$
by disjoint open sets. The first contains $x$ and its closure misses $F$.
For a pair $(a,b)$ outside $R$, apply this observation first to $a$ and
$\overline{\{b\}}$, obtaining $U$ about $a$, then to $b$ and $\overline U$,
obtaining $V$ about $b$. The closures of $U$ and $V$ are disjoint, so
$U\times V$ misses $R$.

Now apply the [path splicing argument for normal spaces](normal-connected-locally-injectively-path-connected-implies-injectively-path-connected.md).
Here is why closedness of $R$ suffices in both uses of normality.
For any two paths $\alpha,\beta$ the pairs $(t,s)$ with $\alpha(t)R\beta(s)$
form a closed set, so the extremal splice parameters exist whenever the
paths meet. For endpoints $a,b$ unrelated by $R$, the open set
$\{z:\neg(zRb)\}$ contains $\overline{\{a\}}$, since the closure of any
point in $\overline{\{a\}}$ is contained in $\overline{\{a\}}$.
It therefore serves as the neighbourhood in which to reroute the path
near $a$ while avoiding every point related to $b$. Interchanging $a,b$
gives the other neighbourhood. Thus the same proof gives transitivity of
joinability by injective paths or equality. Its classes are open by local
injective path connectedness, so connectedness gives the result. $\blacksquare$
