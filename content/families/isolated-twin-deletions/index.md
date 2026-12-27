---
name: Deleting all but isolated pairs of Cantor twins
parameters: 'a paired patch system over Cantor space and a set $A$ of codes with singleton patches at both twins'
conditions:
  - id: selective
    statement: 'the retained points admit exact selections'
    lean: 'D.Selective'
  - id: open-region
    statement: '$K$ is open in the paired patch space'
    lean: '(IsOpen D.region)'
  - id: boundary
    statement: 'the ambient system admits lower selections and $\overline K\setminus K$ is uncountable'
    lean: 'D.Boundary'
  - id: many-isolated
    statement: '$K$ has $\mathfrak c$ isolated points'
    lean: 'D.ManyIsolated'
  - id: large-sample
    statement: 'some separable subspace of $K$ contains a discrete set of cardinality $\mathfrak c$'
    lean: 'D.LargeSample'
  - id: few
    statement: '$A$ is countable'
    lean: 'D.extra.Countable'
  - id: many
    statement: '$A$ is uncountable'
    lean: '¬D.extra.Countable'
  - id: countable
    statement: '$|A|=\aleph_0$'
    lean: '#D.extra = Cardinal.aleph0'
    implies: [few]
    implies_proof: TopologyByExample.IsolatedTwins.countable_of_size h_countable
  - id: first
    statement: '$|A|=\aleph_1$'
    lean: '#D.extra = Cardinal.aleph 1'
    implies: [many]
    implies_proof: TopologyByExample.IsolatedTwins.uncountable_of_first h_first
  - id: continuum
    statement: '$|A|=\mathfrak c$'
    lean: '#D.extra = 𝔠'
    implies: [many]
    implies_proof: TopologyByExample.IsolatedTwins.uncountable_of_full h_continuum
lean:
  binders: '(D : TopologyByExample.IsolatedTwins.Data)'
  space: TopologyByExample.IsolatedTwins.Data.Space D
  module: TopologyByExample.Spaces.IsolatedTwinResults
forms:
  subject: a space of Cantor patches with isolated twins
references:
  - source: hart-van-mill-simon-2014-recent-progress-iii
    locator: 'Gruenhage, Generalized metrizable spaces, Theorem 2.2 and the following paragraph, author copy pp. 4–5'
    note: 'The theorem assumes countable extent of the square. The following paragraph asks about countable extent of the space itself. The construction here addresses that question.'
---
## Definition

Use the ambient space $X=C\times\{0,1\}$ of a system of
[paired Cantor patches](../paired-cantor-patches/index.md),
where $C=2^{\mathbb N}$. Write $p(a,b)=a$ for the code.
Call $(a,0)$ the lower point and $(a,1)$ the upper point at $a$.

Choose $A\subseteq C$ such that at each code in $A$ both twins
have singleton patches. Keep all lower points and retain an upper
point exactly when its code lies in $A$. Give
$$
K=(C\times\{0\})\cup(A\times\{1\})
$$
the subspace topology. In particular $K$ need not be closed.

The retained points admit **exact selections** if, for every
sequence of sets $E_n\subseteq K$ with
$\bigcap_n\overline{p[E_n]}$ uncountable in $C$, there are
$x_n\in E_n$ converging in $K$ to some $x$ such that
$p(x_n)\ne p(x)$ for all $n$. Call such a $K$ **selective**.
The ambient system admits **lower selections** if the same
condition holds for subsets of $X$ with the additional requirement
that the limit be a lower point.

## Description

The [diagonal is a zero set](results/zero-set.md) for every $K$.
Selectivity gives [countable extent](values/countable-extent.md),
[countable paracompactness](values/countably-paracompact.md) and
[ultranormality](values/ultranormal.md). For selective $K$ the
[criterion for submetrizability](results/compression.md) is
exactly that $A$ be countable.

For each prescribed size of $A$ up to $\mathfrak c$ there are
selective examples of two kinds. Moving the children of the
patch construction before forming the patches gives an
[open subspace](results/open-construction.md). Deleting points
afterwards leaves [uncountably many omitted limits](results/boundary-construction.md)
and [local compactness fails](values/weakly-locally-compact.md).

With [continuum many pairs](../../spaces/isolated-twins-before-continuum/index.md)
even a locally compact space with a zero-set diagonal and countable
extent can [fail to be submetrizable](results/counterexample.md).
Its [square](results/square.md) has an uncountable closed discrete
subspace.
