---
name: 'Eliminating finite columns and finite sums in the construction from $\mathrm{Fin}$'
kind: general
status: lean
lean: TopologyByExample.Alpha.Transversal.Separation.fromFinOmega_iff_generated
references:
  - source: guevara-uzcategui-2018-orthogonal
    locator: '§§2–3, pp. 4–6'
    note: 'Conventions for relabelling and for sums over finite and countably infinite partitions.'
---
## Statement

Let $D$ be infinite and $\mathcal I\subseteq 2^D$. Write
$\mathcal B_\omega$ for the smallest class containing
$\mathrm{Fin}(\mathbb N)$ and closed under
[orthogonals and relabelling](transversal-orthogonal-ideal.md)
and under direct sums with index set $\mathbb N$.

Then $\mathcal I\in\mathcal B_\omega$ if and only if
$\mathcal I\in\mathcal G$, where [$\mathcal G$](transversal-orthogonal-ideal.md)
starts with the finite-set ideals on all countable sets and allows
orthogonals, relabelling and arbitrary countable sums.

## Proof

*From $\mathcal B_\omega$ to $\mathcal G$.* All the starting
ideals and operations of $\mathcal B_\omega$ are included in
those of $\mathcal G$.

*From $\mathcal G$ to $\mathcal B_\omega$.* We prove by induction
over the construction of each member of $\mathcal G$ that it
belongs to $\mathcal B_\omega$ whenever its ground set is infinite.
The ground sets are all countable by induction, since a countable
union of countable sets is countable. On an infinite ground set
the starting ideal is obtained from $\mathrm{Fin}(\mathbb N)$ by
a bijection. Orthogonals and relabellings preserve infinitude of
the ground set, so the induction passes through both operations.

Consider a sum $\mathcal I=\bigoplus_i\mathcal I_i$ on an
infinite disjoint union $D=\bigcup_i D_i$. Each summand is
[Fréchet](transversal-generated-separation.md), so it contains
all finite sets. If $\mathcal I$ has no infinite member it is
$\mathrm{Fin}(D)$, already treated. Otherwise fix an infinite
$A\in\mathcal I$.

*Retaining the infinite columns.* Let $S$ be the union of the
infinite $D_i$ and $\mathcal K$ the sum over those columns.
The finite columns impose no conditions, so for every $B\subseteq D$,
$$
 B\in\mathcal I\quad\Longleftrightarrow\quad B\cap S\in\mathcal K.
$$
Each summand of $\mathcal K$ belongs to $\mathcal B_\omega$ by
induction. Keep these columns and adjoin countably infinitely many
new columns, each a copy of $\mathbb N$ with the full power set
as ideal. The latter is $\mathrm{Fin}(\mathbb N)^\perp$.
The new index set can be put in bijection with $\mathbb N$,
so the resulting sum $\mathcal J$ on a set $E$ belongs to
$\mathcal B_\omega$. It too tests membership just by intersecting
with $S$ and testing in $\mathcal K$.

*Extending a partial bijection.* Put $P=A\cap S\in\mathcal K$.
Identify the two copies of $S\setminus P$ pointwise. The remaining
part of $D$ contains $A$ and the remaining part of $E$ contains
all the new columns. Both remaining parts are countably infinite,
so the identification extends to a bijection $b:D\to E$.

For each $B\subseteq D$, the sets $B\cap S$ and $b[B]\cap S$
agree outside $P$. Adding or deleting any part of a member of
an ideal preserves membership, by closure under finite unions
and subsets. Thus $B\in\mathcal I$ exactly when $b[B]\in\mathcal J$.
This works also for $S=\emptyset$ and completes the induction.
$\blacksquare$

The [class $\mathcal B$](transversal-orthogonal-ideal.md) allowing
nonempty finite sums satisfies
$\mathcal B_\omega\subseteq\mathcal B\subseteq\mathcal G$.
Thus all three agree on infinite ground sets. Every ground set
in $\mathcal B$ is countably infinite, since its sums are
nonempty and its initial ground set is $\mathbb N$.
