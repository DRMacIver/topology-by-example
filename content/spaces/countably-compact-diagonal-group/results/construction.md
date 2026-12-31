---
name: 'The diagonal construction on the countable ordinals'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.exists_diagonal_system
order: 3
---
## Statement

Under [CH](../../../axioms/ch.md) the following recursion can be
carried out. At each $\alpha<\omega_1$ it chooses a character
$\chi_\alpha$ for the [group](../index.md) and prescribes two sets
in $K$. The family $\mathcal A$ at the start of a stage consists
of all basis rows $R_i$ and earlier prescriptions. It must be
countable, satisfy the [row condition](masks.md) and consist of
sets tending cofinitely to zero. Let $\mathcal A^+$ include the
two new prescriptions.

Assign an array $(x_{ij},u_{ij})$ in $K\times Y$ to each stage.
Every array with all $u_{ij}$ countably supported must occur
cofinally often at stages above all these supports. At stage $\alpha$
the visible array is
$$
 z_{ij}=(x_{ij},(\chi_\beta(x_{ij})+u_{ij}(\beta))_{\beta<\alpha})
         \in K\times F^\alpha .
$$

1. When every visible row tends to zero, choose $b$ strictly
   increasing so that $z_{ij}$ tends cofinitely to zero on the
   [selected pairs $S_b$](columns.md). Prescribe
   $\{x_{ij}:(i,j)\in S_b\}$. Otherwise any prescription preserving
   the family requirements will do, for example $R_0$.
2. Choose a strictly increasing $f$ with $z_{0,f(n)}\to p$ and
   prescribe $\{x_{0,f(n)}-p_K:n\in\mathbb N\}$, where $p_K$ is
   the first coordinate. Both prescriptions must preserve the
   family requirements.
3. Require $\chi_\alpha$ to vanish cofinitely on every member of
   $\mathcal A^+$. If $\{x_{0,j}:j\in\mathbb N\}$ is
   [uncontrolled](masks.md) by $\mathcal A^+$, require $\chi_\alpha$
   to be nonzero on infinitely many points of this set.
4. Given finite $T\subseteq\alpha$ and finite $E\subseteq D$, there must
   be $t\in D\setminus E$ with $\chi_\alpha(e_t)=1$ and
   $\chi_\beta(e_t)=0$ for $\beta\in T$.

## Proof

Under CH the countable data for the arrays have cardinality at
most $\aleph_1$. Assign each array an unbounded set of stages using
a partition of $\omega_1$ into $\aleph_1$ uncountable pieces.
Below or at a bound for its supports use the zero array instead.

The initial rows meet the requirements. Outside a finite list of
rows, coordinate evaluation at any unit detects it and vanishes on
all listed rows. At a limit stage each finite union is already
covered at an earlier stage, and the whole family remains countable.

The visible product is compact metrizable. Use
[column selection](columns.md) for step 1 with $g$ the first
projection when the rows tend to zero. Otherwise repeat $R_0$.
For step 2 take a visibly convergent subsequence of
the first row. Its first-coordinate differences form a null
sequence $v_j$. Apply column selection to the array repeating
$v_j$ in each row, with $g$ the identity. Its selected values are
precisely $v_{b(n+1)}$ for $n\in\mathbb N$. Thin the subsequence
accordingly. Both new sets converge cofinitely to zero.

For each finite $T\subseteq\alpha$, the units annihilated by all
$\chi_\beta$, $\beta\in T$, contain a tail of every row. This
set is [uncontrolled](masks.md). There are countably many such
tests. Include also the extra test from step 3 when needed. Use
[character selection](../../countably-compact-ramsey-group/results/character.md)
to obtain $\chi_\alpha$ vanishing cofinitely on all prescriptions
and nonzero at infinitely many points in each test. This gives
steps 3 and 4. $\blacksquare$
