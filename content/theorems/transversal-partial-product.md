---
name: 'The partial transversal dichotomy with an $\alpha_3$ factor'
kind: general
concerns:
  properties: [partial-transversal-dichotomy, alpha-3]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.partial_prod_iff_of_three
---
## Statement

If $Y$ is a nonempty [$\alpha_3$](../properties/alpha-3.md) space,
then $X\times Y$ satisfies the
[partial transversal dichotomy](../properties/partial-transversal-dichotomy.md)
if and only if $X$ does.

## Proof

*From $X$ to the product.* Let $S_n$ be pairwise disjoint countably
infinite rows converging to $(x,y)$. Suppose that every thinning
has an infinite partial transversal converging to $(x,y)$. We seek
a set meeting infinitely many rows in infinite sets and converging
in both coordinates.

First give $X\times Y$ the coarser topology induced by the projection
to $X$. The rows and the given transversals still converge to
$(x,y)$ in this topology. The partial dichotomy
[lifts to the induced topology](transversal-partial-inducing.md).
It gives a set $A$ with $A\setminus(U\times Y)$ finite for each
neighbourhood $U$ of $x$ and $A\cap S_n$ infinite for infinitely
many $n$.

List those indices in increasing order as $n_0,n_1,\ldots$.
For each $i$ enumerate $A\cap S_{n_i}$ without repetitions as
$(x_{ij},y_{ij})$ for $j\in\mathbb N$. These pairs converge to
$(x,y)$ in the product topology because they are distinct points
of the original converging row. Thus $y_{ij}\to y$ as $j\to\infty$.
The second coordinates may repeat.

Apply the [thinning lemma for $\alpha_3$ with repetitions](alpha-3-counting-repetitions.md)
to the second coordinates. It gives $B\subseteq\mathbb N^2$
containing infinitely many positions in each of infinitely many
rows. For each neighbourhood $V$ of $y$, only finitely many
$(i,j)\in B$ have $y_{ij}\notin V$. Put
$$
 C=\{(x_{ij},y_{ij}):(i,j)\in B\}.
$$
The enumerations were injective, so $C$ meets infinitely many
$S_{n_i}$ in infinite sets. Since $C\subseteq A$, its points
outside $U\times V$ lie in the union of the finite sets
$A\setminus(U\times Y)$ and $C\setminus(X\times V)$ whenever
$U$ and $V$ are neighbourhoods of $x$ and $y$. This proves
convergence in the product.

*From the product to $X$.* Choose $y_0\in Y$ by nonemptiness.
The copy $X\times\{y_0\}$ of $X$
[inherits the partial dichotomy](subspace-partial-transversal.md).
$\blacksquare$

## A local condition for countable products

For a countable product one can use
[directed families of $\alpha_3$ subspaces](transversal-directed-cover.md)
in the factors. Each family should have size below $\mathfrak b$ and
contain a member covering each given countable convergent set at the
specified point.
