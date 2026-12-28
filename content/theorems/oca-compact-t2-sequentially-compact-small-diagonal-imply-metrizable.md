---
name: The Open Coloring Axiom and small diagonals
kind: implication
axioms: [oca]
hypotheses: [compact, t2, sequentially-compact, small-diagonal]
conclusion: metrizable
status: lean
lean: TopologyByExample.SmallDiagonal.metrizable_of_oca
references:
- source: dow-pavlov-2006
  locator: Lemma 12
  note: The colouring in that proof under PFA is used here on all pairs of disjoint sequences with distinct limits.
---
## Statement

Assume the [Open Coloring Axiom](../axioms/oca.md).
Every [compact](../properties/compact.md) [Hausdorff](../properties/t2.md)
space that is [sequentially compact](../properties/sequentially-compact.md)
and has a [small diagonal](../properties/small-diagonal.md) is
[metrizable](../properties/metrizable.md).

## Proof

It suffices to treat separable spaces. Indeed, each separable closed
subspace inherits all the hypotheses. Once each such subspace is
metrizable, the [deleted square argument](ch-compact-t2-small-diagonal-imply-metrizable.md)
gives metrizability of the whole space. That step is independent of the
continuum hypothesis.

Assume $X$ is nonempty and fix a sequence $d:\mathbb N\to X$ with dense
range. Consider pairs $(a,b)$ of sequences of natural numbers with
disjoint ranges such that $d\circ a$ and $d\circ b$ converge to different
points. These pairs form a subspace of
$(\mathbb N^{\mathbb N})^2$, a separable metrizable space. Join two
pairs if the first range of either meets the second range of the other.
This is an open condition, witnessed by equality of two terms.

There is no uncountable clique. Otherwise, on some uncountable
subfamily the first and second limits lie in fixed disjoint open sets
$U$ and $V$, respectively. Indeed, this is immediate if a pair of
limits occurs uncountably often. Otherwise the small diagonal property
gives an uncountable set of limit pairs with compact closure off the
diagonal. Finitely many rectangles with disjoint sides cover that
closure.

Thin the family further so that the two sequences in $X$ lie in $U$
and $V$ from a common index on, and all members have the same finite
initial segments in $\mathbb N$ up to that index. Two tails on opposite
sides cannot meet, and a meeting involving an initial segment would
occur within one pair. This contradicts the clique condition.

By the Open Coloring Axiom countably many independent sets cover the
pairs. Write $A_n$ for the union of all first ranges in the $n$th
independent set. For every pair $(a,b)$ there is thus an $n$ for which
the range of $a$ lies in $A_n$ and that of $b$ misses $A_n$.

Consider the countable family of closed sets
$$
K_F=\overline{d\left[\bigcap_{n\in F}A_n\right]},
\qquad F\subseteq\mathbb N\text{ finite}.
$$
Whenever $d\circ a$ converges to $x$, every neighbourhood of $x$ contains
a $K_F$ containing $x$. To see this, take an open neighbourhood $W$ of
$x$ whose closure lies in the given neighbourhood. Discard a finite
initial segment so that $d\circ a$ lies in $W$. If the claim fails,
for each $m$ choose $b(m)$ with $d(b(m))\notin W$ belonging to every
$A_n$ with $n\le m$ that contains the range of $a$. Sequential compactness
gives a subsequence $b'$ of $b$ with $d\circ b'$ converging outside $W$.
Now $(a,b')$ is a pair of the required kind, yet every $A_n$ containing
the range of $a$ contains almost all terms of $b'$, a contradiction.

For each disjoint pair $K_F,K_G$ choose an open neighbourhood of the
diagonal whose closure misses $K_F\times K_G$. We claim their
intersection is the diagonal. Otherwise choose an off-diagonal point
in all of them and a rectangle around it with disjoint closed sides.
Inside this rectangle choose pairs of terms of $d$ in successive finite
intersections of the chosen neighbourhoods. A convergent subsequence
has distinct limits, which therefore belong to disjoint $K_F,K_G$.
The limit pair must also lie in the closure of the corresponding
neighbourhood, which is impossible.

The diagonal is thus $G_\delta$, so
[Šneider's theorem](sneider-compact-t2-gdelta-diagonal-metrizable.md)
gives metrizability. $\blacksquare$
