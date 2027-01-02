---
name: 'Detecting the full dichotomy of a common refinement at a constant point of a power'
kind: general
concerns:
  properties: [full-transversal-dichotomy, countably-infinite]
  operators: [product]
status: lean
lean: TopologyByExample.Alpha.Transversal.Reduction.Branches.fullAt_of_diagonal
---
## Statement

Let $I$ be nonempty. Fix $a\in\mathbb N$ and topologies $\tau_i$
on $\mathbb N$ for $i\in I$. Let $\tau$ be the topology generated
by all the $\tau_i$. Choose injections $e_i$ from $\mathbb N$ into
the positive integers with pairwise almost disjoint ranges, meaning
that any two with distinct indices have finite intersection.

Give $\mathbb N$ the [topology of almost disjoint copies](transversal-groupwise-branches.md)
in which each set $e_i[A]$ with $A\to_{\tau_i}a$ is prescribed to
converge to $0$. Write $Z$ for this space.

If the [full transversal dichotomy](../properties/full-transversal-dichotomy.md)
holds at the constant zero tuple of $Z^I$, it holds at $a$ in
$(\mathbb N,\tau)$.

## Proof

*Comparing convergence.* Put $d(n)=(e_i(n))_{i\in I}$. For every
$A\subseteq\mathbb N$ we have
$$
 d[A]\to\bar 0\text{ in }Z^I
 \quad\Longleftrightarrow\quad A\to_\tau a.
$$
Indeed, convergence on the left gives $e_i[A]\to 0$ for each $i$
by projection. By the [test on one branch](transversal-groupwise-branches.md)
this gives convergence of $A$ to $a$ in each $\tau_i$. Hence $A$
converges in $\tau$, since basic neighbourhoods are finite
intersections of neighbourhoods from the separate topologies.

Conversely, convergence in $\tau$ gives $e_i[A]\to 0$ for every
$i$. For every neighbourhood $U$ of $0$ only finitely many
$n\in A$ can satisfy $e_i(n)\notin U$, by injectivity of $e_i$.
A finite union of such exceptional sets accounts for every point
of $d[A]$ outside a given basic neighbourhood of $\bar 0$.

*Transferring the dichotomy.* Since $I$ is nonempty, $d$ is
injective. Send any disjoint converging rows at $a$ through $d$.
If every thinning of the original rows has a converging full
transversal, the same holds for the images by pulling thinnings
back and mapping the transversals forward.

Apply the full dichotomy at $\bar 0$. Intersect the resulting set
with the range of $d$ and take its inverse image. The equivalence
above gives convergence to $a$, and injectivity preserves cofinite
capture on the same infinitely many rows. $\blacksquare$
