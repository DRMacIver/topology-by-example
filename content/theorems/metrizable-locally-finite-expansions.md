---
name: 'Metrization from countably many locally finite expansions'
kind: general
status: lean
lean: TopologyByExample.ColumnSequences.metrizable_of_expansion_cover
---
## Statement

Let $X$ be a [first countable](../properties/first-countable.md)
[regular](../properties/regular.md) [$T_0$](../properties/t0.md)
space with a countable cover $(E_j)_{j\in J}$, where $J\ne\varnothing$.
Suppose each $E_j$ admits a
locally finite family of open sets $(U_{j,x})_{x\in E_j}$ with
$x\in U_{j,x}$. Then $X$ is [metrizable](../properties/metrizable.md).

## Proof

At each $x$ choose a countable open local basis $(V_{x,n})$.
For each fixed $j,n$ the family
$$
\{U_{j,x}\cap V_{x,n}:x\in E_j\}
$$
is locally finite since its members are contained in the corresponding
$U_{j,x}$. Taking all $j,n$ gives a basis. Indeed, for a given open
neighbourhood of $x$ take $j$ with $x\in E_j$ and $n$ with $V_{x,n}$
inside that neighbourhood. The result follows by the
[metrization theorem for σ-locally finite bases](regular-t0-sigma-locally-finite-base-implies-metrizable.md). $\blacksquare$
