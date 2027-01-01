---
name: 'Cardinality and Cantor–Bendixson derivatives of the compactified branches of a generalised tower'
kind: general
concerns:
  properties: [compact, finite-cantor-bendixson-rank]
  operators: [one-point-compactification]
status: lean
lean: TopologyByExample.Alpha.Branch.generalized_tower_size
---
## Statement

Let $X\subseteq\mathbb N^{\mathbb N}$ be an
[$\aleph_1$-generalised tower](alpha-interval-lower.md). Identify
subsets of $\mathbb N$ with their characteristic functions and put
$$
Y=\{x[\mathbb N]:x\in X\},\qquad L=\mathrm{Fin}\cup Y,
$$
where $\mathrm{Fin}$ consists of all finite subsets of $\mathbb N$.

For either $T=L$ or $T=Y$, let $\Psi(T)$ be the
[Ψ-space of its branches](../families/psi-spaces/index.md) and
$K$ its [one-point compactification](../operators/one-point-compactification.md).
Then the [Cantor–Bendixson derivatives](../properties/finite-cantor-bendixson-rank.md)
satisfy
$$
|T|=|\Psi(T)|=|K|=|K'|=|X|,\qquad
K^{(2)}=\{\infty\},\qquad K^{(3)}=\emptyset.
$$

## Proof

Each $x\in X$ is the unique increasing enumeration of its
range, so $|Y|=|X|$. Since $X$ is uncountable and
$\mathrm{Fin}$ is countable, $|L|=|X|$ as well. There is one
tip for each label in $T$. Adjoining the countably many isolated
nodes and then $\infty$ leaves the cardinality unchanged.

The tips form a [closed discrete subspace](../families/psi-spaces/results/tips.md)
of $\Psi(T)$. Every compact subset of $\Psi(T)$ therefore meets
the tips in a [finite set](discrete-compact-implies-finite.md),
since the intersection is compact and discrete. Every neighbourhood
of $\infty$ in $K$ consequently contains all but finitely many
tips. In particular $\infty$ is
non-isolated, as is each tip since its basic neighbourhoods
contain all but finitely many nodes on its branch.

Thus $K'$ consists of all tips together with $\infty$ and has
cardinality $|X|$. Each tip is isolated in $K'$, whereas
$\infty$ still has infinitely many tips in every neighbourhood.
The second derivative is therefore $\{\infty\}$, whose derivative
is empty. $\blacksquare$
