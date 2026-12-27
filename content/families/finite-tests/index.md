---
name: Finite test spaces
parameters: 'a nonempty set $Y$ of tips, a nonempty set $I$ of tests, a nonempty alphabet $K$ and functions $p_i\colon Y\to K$ with finite identifying sets'
conditions:
  - id: few-tips
    statement: '$Y$ is countable'
    lean: 'Countable D.Y'
  - id: many-tips
    statement: '$Y$ is uncountable'
    lean: 'Uncountable D.Y'
  - id: small-tips
    statement: '$|Y|\le\mathfrak c$'
    lean: '#D.Y ≤ 𝔠'
  - id: large-tips
    statement: '$\mathfrak c<|Y|$'
    lean: '𝔠 < #D.Y'
  - id: few-tests
    statement: '$I$ is countable'
    lean: 'Countable D.I'
  - id: finite-tests
    statement: '$I$ is finite'
    lean: 'Finite D.I'
    implies: [few-tests]
  - id: infinite-tests
    statement: '$I$ is infinite'
    lean: 'Infinite D.I'
  - id: many-tests
    statement: '$I$ is uncountable'
    lean: 'Uncountable D.I'
    implies: [infinite-tests]
  - id: small-columns
    statement: 'each test has countable range'
    lean: '(D.SmallColumns)'
  - id: universal
    statement: 'each cut can be read by one test'
    lean: '(D.Universal)'
  - id: countable-cuts
    statement: 'each countable cut can be read by one test'
    lean: '(D.CountableCuts)'
  - id: finite-cuts
    statement: 'every cut separated by finite test sets has a finite side'
    lean: '(D.FiniteCuts)'
  - id: stabilising
    statement: 'there is a sequence of $\omega_1$ distinct tips on which every test is eventually constant'
    lean: '(D.HasTail)'
  - id: uncountable-width
    statement: '$\aleph_0<\kappa$'
    lean: 'Cardinal.aleph0 < D.width'
  - id: small-width
    statement: '$\kappa\le\mathfrak c$'
    lean: 'D.width ≤ 𝔠'
  - id: continuum-lower
    statement: '$\mathfrak c\le\kappa$'
    lean: '𝔠 ≤ D.width'
    implies: [uncountable-width]
    implies_proof: 'Cardinal.aleph0_lt_continuum.trans_le h_continuum_lower'
  - id: large-width
    statement: '$\mathfrak c<\kappa$'
    lean: '𝔠 < D.width'
    implies: [continuum-lower]
    implies_proof: 'h_large_width.le'
  - id: width-omega
    statement: '$\kappa=\aleph_0$'
    lean: 'D.width = Cardinal.aleph0'
    implies: [small-width]
    implies_proof: 'h_width_omega.trans_le Cardinal.aleph0_le_continuum'
  - id: width-first
    statement: '$\kappa=\aleph_1$'
    lean: 'D.width = Cardinal.aleph 1'
    implies: [uncountable-width, small-width]
    implies_proof: 'by first | exact Cardinal.aleph0_lt_aleph_one.trans_eq h_width_first.symm | exact h_width_first.trans_le Cardinal.aleph_one_le_continuum'
  - id: width-c
    statement: '$\kappa=\mathfrak c$'
    lean: 'D.width = 𝔠'
    implies: [small-width, continuum-lower]
    implies_proof: 'by first | exact h_width_c.le | exact h_width_c.ge'
  - id: width-power
    statement: '$\kappa=2^{\aleph_1}$'
    lean: 'D.width = 2 ^ (Cardinal.aleph 1 : Cardinal.{0})'
    implies: [continuum-lower]
    implies_proof: 'TopologyByExample.FiniteTests.Data.power_lower D h_width_power'
  - id: width-double
    statement: '$\kappa=2^{\mathfrak c}$'
    lean: 'D.width = 2 ^ 𝔠'
    implies: [large-width]
    implies_proof: '(Cardinal.cantor 𝔠).trans_eq h_width_double.symm'
  - id: giant
    statement: '$2^{\mathfrak c}<\kappa$'
    lean: '2 ^ 𝔠 < D.width'
    implies: [large-width]
    implies_proof: '(Cardinal.cantor 𝔠).trans h_giant'
lean:
  binders: '(D : TopologyByExample.FiniteTests.Data) [Nonempty D.Y] [Nonempty D.I] [Nonempty D.K]'
  space: TopologyByExample.FiniteTests.Data.Space D
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: a finite test space
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Tall, Tall’s Questions, ch. 3, §D, pp. 26–27, Theorem D.1 and Questions D3–D7'
    note: 'Neighbourhood functions witnessing normality motivate the test matrices. The topology here realises finite intersections of their prescriptions.'
---
## Definition

Take nonempty sets $Y,I,K$. For each $i\in I$ choose a function
$p_i\colon Y\to K$, called a *test*. A finite set $J\subseteq I$
*identifies* $y\in Y$ if every other $z\in Y$ has
$p_i(z)\ne p_i(y)$ for some $i\in J$. Require each $y$ to have
such an identifying set.

The points of $Y$ are called *tips*. Adjoin an isolated point $(a,n)$
for every finite partial function $a\colon I\rightharpoonup K$ and
every $n\in\mathbb N$, including the empty function at every height.
Call these points *records*. A neighbourhood base at $y$ consists of
the sets
$$
V(y,J,k)=\{y\}\cup\{(a,n):n\ge k,\ J\subseteq\operatorname{dom}a,\
  a(i)=p_i(y)\text{ for }i\in J\},
$$
where $J$ is finite and $k\in\mathbb N$. Intersections at a common
tip use the union of the test sets and the larger height.

A *cut* is a set $A\subseteq Y$, with sides $A$ and $Y\setminus A$.
Test $i$ *reads* the cut if its values on the two sides are disjoint.
Call the system *universal* if every cut can be read by one test.
An assignment $y\mapsto J_y$ of finite test sets *separates* a cut
if each pair $y,z$ on opposite sides has a *conflict*, a test
$i\in J_y\cap J_z$ with $p_i(y)\ne p_i(z)$. Put
$\kappa=\max(\aleph_0,|I|,|K|)$.

## Description

The tips form a [closed discrete set](results/tips.md). Two basic
neighbourhoods at tips are disjoint precisely when their tests
[conflict](results/conflicts.md). Separating every cut, with the
assignment allowed to depend on the cut, characterises
[normality](results/cuts.md). A single assignment separating all
pairs characterises [paracompactness](results/expansions.md).
These spaces suffice for the
[neighbourhood function problem](../../theorems/tall-test-matrices.md).

A countable set of tests gives
[metrizability](results/countability.md). Uncountably many tests
force all [countable subsets to be closed](values/countable-closed.md).
If each test has countable range, a
[regular $G_\delta$-diagonal](results/diagonal-test.md)
is equivalent to the existence of countably many tests distinguishing
all tips. In the normal case the criterion reduces to
[$|Y|\le\mathfrak c$](results/normal-size.md).
