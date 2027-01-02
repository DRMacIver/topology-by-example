---
name: 'Finite deletions for rows labelled by tuples of paths'
kind: general
concerns:
  properties: [partial-transversal-dichotomy]
  spaces: [cantor-set]
status: lean
lean: TopologyByExample.Alpha.Transversal.FiniteCutoffs.Tests.thin
---
## Statement

Let $Y$ be a set with [labels and tests](transversal-cutoff-centres.md)
given by $\lambda:Y\to Z^I$, $T_n$ and $L_{i,w}$, where $I$ is finite
and $Z=2^{\mathbb N}$. Let the rows $(S_r)_{r\in\mathbb N}$ pass
the tests. They may overlap and may be finite. Suppose that

* $\chi:Z\to\Gamma$ satisfies the
  [simultaneous colouring condition](transversal-cutoff-colouring.md)
  and some colour $c$ is safe for all the rows, and
* no set passing the tests meets infinitely many $S_r$ in infinite
  sets.

Then there are $S'_r\subseteq S_r$ with $S_r\setminus S'_r$ finite
for each $r$ such that every set passing the tests meets $S'_r$ for
only finitely many indices $r$.

## Proof

Write *large* for meeting infinitely many $S_r$ in infinite sets.
We first find a countable family of sets, none large, that account
for the limits of labels of sequences in sets passing the tests.
We then use this family to decide which points to delete.

*Collecting the sets.* Use the assignments $a$, sets $D_a(z,n)$
and centres from the [covering result for centres](transversal-cutoff-centres.md).
For each $a$ we seek a countable family $\mathcal F_a$ of subsets
of $Y$, none large, with the following property. If $y_j$ is a
sequence in a set $A$ passing the tests and its labels converge to
a tuple $z$ matching $a$, some single member of $\mathcal F_a$
contains $y_j$ for all sufficiently large $j$.

Proceed by induction on the number of free coordinates. Include in
$\mathcal F_a$ all $D_a(z,n)$ that are not large. These form a
countable family, since at each depth there are only finitely many
boxes and the restrictions from $a$ are fixed.

If the matching limit $z$ is not a centre, one of these sets works.
Indeed, take $n$ with $D_a(z,n)$ not large. The labels eventually
belong to $B_n(z)$. At each coordinate $i$, apply the test for $A$
at $i,z_i$. The labels eventually agree with $z_i$ up to the depth
given by that test, so eventually $y_j\in L_{i,z_i}$. Finiteness
of $I$ makes this simultaneous, and matching gives eventual
membership in $D_a(z,n)$.

If there are no free coordinates, there are no centres and the
construction is complete. Otherwise take the countable $E$ from
the covering result. For each free $i$ and each $w\in E$, add the
whole family for $a\cup\{(i,w)\}$ to $\mathcal F_a$. Each new
assignment has one fewer free coordinate, so induction applies,
and the union is countable. Every centre matches at least one
of these extensions, giving the required property also when the
limit is a centre.

*Deleting points.* Give the members $F$ of $\mathcal F_{\varnothing}$
distinct numbers $e(F)\in\mathbb N$. In row $r$ delete $S_r\cap F$
whenever $e(F)\le r$ and that intersection is finite. The remainder
$S'_r$ is cofinite in $S_r$. For each fixed $F$, only finitely
many rows have infinite intersection with $F$. Hence $S'_r$ is
disjoint from $F$ for every sufficiently large $r$.

If $A$ passes the tests and meets infinitely many $S'_r$, choose
$y_j\in A\cap S'_{r_j}$ at strictly increasing indices $r_j$.
The label space $Z^I$ is compact metrizable, so some subsequence
of the labels converges. Its limit matches the empty assignment.
The corresponding points therefore lie eventually in one member
of $\mathcal F_{\varnothing}$, contradicting the deletions.
$\blacksquare$
