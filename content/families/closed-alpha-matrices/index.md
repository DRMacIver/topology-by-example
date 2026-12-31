---
name: Noetherian matrix spaces for sequence amalgamation
parameters: 'two amalgamation conditions $P,Q$, an ideal $\mathcal I$ on the matrix and an indexed family of blocks satisfying the requirements below'
conditions:
  - {id: half, statement: 'both ideal tests use the ultrafilter', lean: 'm.plan = TopologyByExample.Alpha.Matrix.half'}
  - {id: two, statement: 'only the ideal test within each row uses the ultrafilter', lean: 'm.plan = TopologyByExample.Alpha.Matrix.two'}
lean:
  binders: '(m : TopologyByExample.Alpha.NoethMatrix.Data)'
  space: TopologyByExample.Alpha.NoethMatrix.Point m
  module: TopologyByExample.Spaces.AlphaProductsNoethMatrixSpace
forms:
  subject: a Noetherian matrix space
---
## Definition

Let $D=\mathbb N\times\mathbb N$ and $R_i=\{i\}\times\mathbb N$.
Choose $P,Q$ and an ideal $\mathcal I$ on $D$ as in the
[matrix construction for sequence amalgamation](../alpha-matrices/index.md).
Each row belongs to $\mathcal I$. Every sequence eligible for $P$
admits a $P$-amalgamation in $\mathcal I$, while the rows admit no
$Q$-amalgamation there. These conditions ignore convergence.

In the named cases the tests specify both the ideal and the pair
$(P,Q)$. Using the ultrafilter for both tests goes with
$(\alpha_{1.5},\alpha_1)$. Using it only within rows goes with
$(\alpha_2,\alpha_{1.5})$.

Choose a family $(B_\xi)_{\xi<\mathfrak c}$ of subsets of $D$, allowing
empty blocks. Call a set *admissible at* $x$ if it meets each block
missing $x$ in a finite set. Require the following conditions.

1. Distinct indices give blocks with finite intersection. Each block
   meets each row finitely.
2. Every set admissible at any point belongs to $\mathcal I$.
3. At each $x$, any sequence eligible for $P$ whose members are
   admissible at $x$ has a $P$-amalgamation admissible at $x$.
4. If a set meets infinitely many blocks in infinite sets then it has
   an infinite subset meeting every block finitely.

Take the blocks and all singletons as a closed subbasis.

## Description

A set converges to $x$ precisely when it is admissible there. Indeed,
the complements of finite unions of blocks and singletons missing
$x$ form a neighbourhood base at $x$. Thus the third condition gives
$P$ at every point. The rows converge to every point by the first
condition, and the second makes them a witness against $Q$. The fourth
condition makes the space [Fréchet–Urysohn](values/frechet-urysohn.md).

If $\mathcal I$ contains every set meeting each row finitely, such
[blocks exist](results/tests.md) when
[the pseudo-intersection number equals the continuum](../../axioms/pseudo-intersection-number-continuum.md).
Both ideals used here have this additional property.
