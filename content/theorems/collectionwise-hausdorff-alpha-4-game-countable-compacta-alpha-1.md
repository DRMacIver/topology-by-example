---
name: 'From $\alpha_4$ to $\alpha_1$ by the $k$-Menger game in collectionwise Hausdorff $T_2$ spaces with countable compact subsets'
kind: implication
hypotheses: [alpha-4, collectionwise-hausdorff, t2, strategically-k-menger, compact-sets-countable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.AlphaNetwork.game_collectionwise
lean_proof: "@TopologyByExample.AlphaNetwork.game_collectionwise X t h1 h2 h3 h4 h5"
---
## Statement

Let $X$ be [Hausdorff](../properties/t2.md),
[collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and [strategically $k$-Menger](../properties/strategically-k-menger.md).
If [all compact subsets are countable](../properties/compact-sets-countable.md),
then [$\alpha_4$](../properties/alpha-4.md) implies
[$\alpha_1$](../properties/alpha-1.md).

## Proof

Let $S_n$ be countably infinite sets converging to $x$.
By [absorption in the game](alpha-4-strategic-k-menger-absorption.md)
some $V$ contains $x$ and all but finitely many points of each $S_n$,
and every open cover of $X$ has a finite subfamily covering $V$.

Every closed discrete subset $D$ of $\overline V$ is closed and
discrete in $X$. For each $y\in X$ expand $D\cup\{y\}$ to pairwise
disjoint open neighbourhoods by collectionwise Hausdorffness. The
closure of the neighbourhood of $y$ misses $D\setminus\{y\}$.
Finitely many of these neighbourhoods cover $V$ and their closures
cover $\overline V$, so $D$ is finite.

Thus $\overline V$ is countably compact. Otherwise a countable open
cover without a finite subcover would give an infinite closed discrete
set by choosing points outside successive finite initial unions.
The space is
[strategically Menger](strategically-k-menger-implies-strategically-menger.md),
hence [Menger](strategically-menger-implies-menger.md) and therefore
[Lindelöf](menger-implies-lindelof.md). Its closed subspace
$\overline V$ is therefore [compact](lindelof-countably-compact-implies-compact.md).

Now $\overline V$ is countable and Hausdorff, hence has $G_\delta$
points and is [first
countable](pointwise-countable-type-gdelta-points-first-countable.md).
Apply [$\alpha_1$ there](first-countable-implies-alpha-1.md) to the
sets $S_n\cap\overline V$. The resulting set still contains all but finitely
many points of each $S_n$.
$\blacksquare$
