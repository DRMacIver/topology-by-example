---
name: A space that is R₀ and a D-space in the sense of van Douwen is T₁
kind: implication
hypotheses:
- r0
- van-douwen-d-space
conclusion: t1
status: lean
lean: TopologyByExample.ForbiddenTriples.k12_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.k12_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is R₀](../properties/r0.md) and [is a D-space in the sense of van Douwen](../properties/van-douwen-d-space.md), then $X$ [is T₁](../properties/t1.md).

## Proof

Fix $x\in X$ and let $C=\overline{\{x\}}$. Assign the neighbourhood
$X$ to each point of $C$ and $X\setminus C$ to each point outside $C$.
Take a closed discrete set $D$ whose assigned neighbourhoods cover $X$.
To cover $x$ there must be a point $d\in D\cap C$.

The singleton $\{d\}$ is closed in the discrete subspace $D$, hence
closed in $X$ since $D$ is closed. By R₀, $d\in\overline{\{x\}}$
implies $x\in\overline{\{d\}}=\{d\}$. Thus $x=d$ is a closed point,
and $X$ is T₁. $\blacksquare$

## Examples

* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is R₀ and is not T₁.
* [The circle](../spaces/circle/index.md) is R₀ and is a D-space in the sense of van Douwen.
* [The Sierpiński space](../spaces/sierpinski-space/index.md) is not T₁ and is a D-space in the sense of van Douwen.
