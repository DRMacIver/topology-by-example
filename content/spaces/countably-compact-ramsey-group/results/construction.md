---
name: 'Choosing the graph by recursion on the countable ordinals'
status: lean
lean: TopologyByExample.Alpha.CompactRamsey.exists_system
order: 6
---
## Statement

Under [CH](../../../axioms/ch.md), the following recursion can be
carried out through $\omega_1$ stages. It chooses the characters
of the [group](../index.md) and prescribes sets on which all
subsequent characters must vanish cofinitely.

At each stage $\alpha$, let $\mathcal A$ consist of the rows $R_i$
and all earlier prescriptions. It must be countable and
[good](masks.md), and each member must converge cofinitely to zero
in $K$. Denote by $\mathcal A^+$ the result of adding the two
prescriptions at stage $\alpha$.

The task for the stage is an array of pairs $(x_{ij},u_{ij})$
in $K\times Y$. Every array with all $u_{ij}$ countably supported
must occur cofinally often at stages above all these supports.
Its *visible array* at stage $\alpha$ is
$$
 z_{ij}=\left(x_{ij},
    (\chi_\beta(x_{ij})+u_{ij}(\beta))_{\beta<\alpha}\right)
    \in K\times F^\alpha.
$$

1. If every visible row tends to zero and each first-coordinate row
   range is controlled by $\mathcal A$, choose an infinite $M$ such
   that $z_{ij}$ tends to zero cofinitely on the pairs $i<j$ in $M$.
   Prescribe [the triangle $\Delta(x,M)$](interpolation.md).
   Otherwise any prescription preserving the family requirements
   will do, for example $R_0$.
2. Choose a strictly increasing $f:\mathbb N\to\mathbb N$ with
   $z_{0,f(n)}\to p$ in the visible product. Writing $p_K$ for its
   first component, prescribe $\{x_{0,f(n)}-p_K:n\in\mathbb N\}$.
   Both prescriptions must preserve the family requirements.
3. Choose $\chi_\alpha$ vanishing cofinitely on each member of
   $\mathcal A^+$. If $W=\{x_{0,j}:j\in\mathbb N\}$ is uncontrolled
   by $\mathcal A^+$, require $\chi_\alpha$ to be nonzero at
   infinitely many points of $W$.
4. For every finite $T\subseteq\alpha$ and finite $E\subseteq D$
   there must be $t\in D\setminus E$ with $\chi_\alpha(e_t)=1$ and
   $\chi_\beta(e_t)=0$ for every $\beta\in T$.

## Proof

It suffices to schedule tasks with all $u_{ij}$ countably supported.
Each such task has all these supports bounded by one countable
ordinal. Below a fixed bound the task uses only countably many
bits. By CH there are at most $\aleph_1$ such tasks. List them with
$\aleph_1$ repetitions each, using a bijection between
$\omega_1\times\omega_1$ and $\omega_1$. Each task occurs unboundedly
often, in particular above its support.

The [family of rows is good](masks.md), and each row converges to
zero since only one coordinate is nonzero on each vector and the
positions are distinct. At limit stages countably many earlier
families suffice, and every finite list of prescriptions occurs
together by some earlier stage.

**Choosing the two sets.** The visible product is compact metrizable.
When the hypotheses of 1 hold, choose an infinite set $S$ along which the visible
triangle converges cofinitely to zero. For a decreasing local base
$V_n$ at zero, choose each successive index $j_n$ large enough that
$z_{ij_n}\in V_n$ for every earlier selected $i$. Use
[successive refinements](fusion.md) on the first coordinates to
obtain $M\subseteq S$ preserving goodness. The new set converges
cofinitely to zero since the indexed triangle does. Otherwise
repeat $R_0$.

Now choose a converging subsequence of the first visible row. Its
first-coordinate differences from the limit form a null sequence.
[Thin once more](subsequence.md) to preserve goodness for the
enlarged family. Its range also converges cofinitely to zero.

**Choosing the character.** For every finite $T\subseteq\alpha$
consider the set
$$
 B_T=\{e_t:\chi_\beta(e_t)=0\text{ for all }\beta\in T\}.
$$
It meets every row since each earlier character vanishes cofinitely
on each row. It is therefore [uncontrolled](masks.md) by
$\mathcal A^+$. Apply the [character lemma](character.md) to these
countably many $B_T$ and, when uncontrolled, to $W$ as well.
Every mask vanishes cofinitely on the prescribed sets by continuity.
The resulting character meets requirement 3 and is nonzero on
infinitely many units from each $B_T$, giving 4. $\blacksquare$
