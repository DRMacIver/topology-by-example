---
name: 'Domination and localisation by old reals after adding $\aleph_1$ random reals'
kind: general
status: lean
lean: TopologyByExample.Forcing.OldReals.extensions
---
## Statement

There exist countable transitive models $M\subseteq N$ of ZFC
such that the following hold, with the cardinalities in the three
clauses computed in $N$.

* Each function $\mathbb N\to\mathbb N$ in $N$ is eventually
  dominated by one in $M$.
* Each family in $N$ of at most $\aleph_1$ functions
  $\mathbb N\to\mathbb N$ from $M$ is eventually captured by a
  [slalom](transversal-directed-localisation.md) in $M$ of width
  at most $n+1$ at position $n$.
* The [continuum](../axioms/continuum-aleph-two.md) is $\aleph_2$,
  the [bounding number](bounding-dominating-splitting-numbers.md)
  is greater than $\aleph_1$, and the
  [uniformity number of the null ideal](transversal-directed-ideals.md)
  is $\aleph_1$.

## Proof

### Preparing the ground model

First obtain $M$ by the
[finite-support iteration for Martin’s axiom](four-universes-cichon-separation.md).
Begin with one of the [four countable transitive models of ZFC
with $2^{\aleph_1}=\aleph_2$](four-models-diagonal-regrouping.md).
This equality gives
$(\aleph_2)^{\aleph_1}=2^{\aleph_1\cdot\aleph_1}=\aleph_2$.
Iterate in this model for $\omega_2$ stages. Use
finite supports, so each condition imposes a restriction at only
finitely many stages. Take posets with the
[countable chain condition](../glossary/forcing.md) (ccc) on subsets
of $\omega_1$. Schedule names for codes of such posets together
with at most $\aleph_1$ dense sets, using the enumeration below.
At the scheduled stage use the named poset if it satisfies the
requirements in the intermediate model, and the trivial forcing
otherwise.

*Preserving the ccc.* Each initial iteration is ccc by the
[finite-support argument](fs-iterated-random-model.md). At a
successor stage an antichain indexed by $\omega_1$ would give, in
a generic filter for the preceding iteration, only countably many
indices whose restrictions belong to that filter. Their last
coordinates are pairwise incompatible. By the ccc at the preceding
stage a maximal antichain deciding a bound for these indices is
countable, giving a uniform bound below $\omega_1$, though every
restriction can belong to a generic filter. At a limit stage thin
uncountably many supports to a
[$\Delta$-system](finite-delta-system.md). At a stage past
the common root two restrictions are compatible by induction,
and their disjoint tails can be combined.

*Scheduling the posets.* Conditions using only canonical names for
ordinal labels form a dense set of size at most $\aleph_2$. Strengthen
the earlier part to decide the value at the last coordinate with a
noncanonical name. Replace that name by the canonical name of its
value. Repeat at strictly smaller ordinals. Only finitely many stages and ordinal
labels are needed per condition. A poset and its family of dense
sets can together be coded by a subset of $\omega_1$. At each
stage at most $(\aleph_2)^{\aleph_1}=\aleph_2$ names suffice,
using one countable deciding antichain from the dense set per bit.
Fix an injection from $\omega_2\times\omega_2$ to $\omega_2$ taking
$(\alpha,\xi)$ above $\alpha$, by recursion in a well-order of
type $\omega_2$. Schedule the $\xi$th name from stage $\alpha$ at the
stage assigned to $(\alpha,\xi)$.

Every code in the final model has such a name supported below some
stage by regularity of $\omega_2$. If its poset is ccc in the final
model it was ccc when considered, as any uncountable antichain would
persist. Density is absolute for these fixed sets. The generic filter
at the scheduled stage therefore witnesses the required instance of
[Martin’s axiom](../axioms/martins-axiom-aleph-one.md). Call the
resulting model $M$. The
[proof that Martin’s axiom raises $\mathfrak b$](martins-axiom-aleph-one-implies-not-bounding-number-aleph-one.md)
uses a poset of size at most $\aleph_1$. Thus
$\mathfrak c\ge\mathfrak b>\aleph_1$ in $M$. Counting real names
as above gives $\mathfrak c\le(\aleph_2)^{\aleph_0}=\aleph_2$.

### Adding the random reals

Over $M$ force with the positive sets modulo null sets in the fair
coin product on $2^{\omega_1\times\mathbb N}$, ordered by inclusion
modulo null sets. Use measurable sets depending on countably many
bits, with Borel codes on those bits. Closed sets on countable
supports suffice for a dense suborder by regularity of the measure.
Let $N$ be the generic extension. At each of the two forcing steps
the ground model is countable, so one obtains a generic filter by
successively meeting its dense sets. The extension remains countable
externally since every element is the value of a name from that
ground model.

Pairwise incompatible conditions have pairwise null intersections.
Only finitely many in an antichain can have measure above $1/k$
for each positive integer $k$, proving the ccc. Thus cardinals
are preserved. There are at most $\mathfrak c=\aleph_2$ conditions
in $M$, since both a countable support and a Borel code can be
specified by a sequence of ordinals below $\omega_1$. By countable
deciding antichains, at most $(\mathfrak c^{\aleph_0})^M=\aleph_2$
real names suffice, so the continuum stays $\aleph_2$.

For a name for $g:\mathbb N\to\mathbb N$, a maximal antichain
deciding $g(n)$ partitions the product up to null sets into
countably many measurable pieces labelled by the possible values.
Indeed a positive remainder would contradict maximality. This
reads $g$ as a sequence of random variables on countably many
bits. For a name defined only below a condition use zero outside
that condition. In $M$ choose $f(n)$ so large that
$$
 \mathbb P(g(n)>f(n))\le 2^{-n-1}.
$$
The probability of any such excess from position $m$ onwards is
at most $2^{-m}$. Hence eventual domination by $f$ is forced.

The [localisation theorem](transversal-directed-localisation.md)
applies by the ccc. For any family in $N$ of at most $\aleph_1$
functions choose one dominating function from $M$ for each.
Localise this family of old functions by a slalom $T$ from $M$.
Then $n\mapsto\max(T(n)\cup\{0\})$ eventually dominates every
function in the original family, proving $\mathfrak b>\aleph_1$.

### A small non-null set

Read each row of bits as the binary expansion of a real in $[0,1]$.
These $\aleph_1$ reals are pairwise distinct since equality for any
fixed pair has probability zero. They form a
[Sierpiński set](../axioms/exists-sierpinski-set.md).

Indeed, for any null set in $N$ take, for every $k$, a cover by
rational open intervals of total length at most $2^{-k}$. The
sequence of covers has a real code. As above its name uses only
countably many rows. Include also the support of a condition in
the generic filter forcing the length bounds. Below that condition
each remaining row is independent of the code and uniformly
distributed on $[0,1]$. Integrating over the bits of the code,
the conditional probability of belonging to the $k$th cover is
at most $2^{-k}$. Membership in all covers therefore has measure
zero for each remaining row. Thus only countably many of the row
reals can belong to the null set.

The set of row reals is consequently non-null, and every countable
set is null. This gives $\operatorname{non}(\mathcal N)=\aleph_1$.
$\blacksquare$
