# Dowker spaces of size ℵ₁ and bounded deletions

Research note for TBE-OP-0003, 13 December 2026. The
[bounded deletion arguments](../lean/TopologyByExample/Theorems/DowkerBounded)
are formalised. They also allow separate finite budgets at distinct lower
minima, prove an obstruction for regressive choices of the tail, and give
a family of systems eventually meeting any countable list of unbounded sets.
A single system for arbitrary finite deletions and simultaneous pairs suffices
for a [Dowker space of size ℵ₁](../lean/TopologyByExample/OpenProblems/Resolved/DowkerBounded.lean).
The existing construction supplies such a system under CH. The unrestricted
ZFC problem remains unresolved here.

## Target and partial result

Write Ω for ω₁. For a sequence of sets $A_b\subseteq b$, say that $b>0$
**hits** $U\subseteq\Omega$ with budget $k$ if for every $\theta<b$ and
every $F\subseteq\Omega\setminus(b+1)$ of size at most $k$ there is a point
$$
  \xi\in U\cap A_b\setminus\bigcup_{t\in F} A_t,\qquad \xi>\theta.
$$

**Claim.** For each fixed natural number $k$, ZFC gives a sequence such
that for each unbounded $U$, a club of limit ordinals hits $U$ with budget
$k$. In particular, countably many unbounded sets can be hit simultaneously
on a club, with the same budget.

The target in [the trace system](../lean/TopologyByExample/OpenProblems/Resolved/SetTheoreticFlagship.lean#L2862)
asks for a single sequence that works for *all* finite budgets, and only
asks for arbitrarily high simultaneous hits for pairs. For that target,
arbitrarily high can already be strengthened to stationary. Given a club
$C$, thin each unbounded set to an unbounded subset with all its limit
points in $C$ by taking at most one point per gap of $C$. A positive hit
must be a limit point of the thinned set.

## The oscillation calculation

Use the conventions of the
[Moore L-space development](../lean/TopologyByExample/Spaces/MooreLSpace/Interface.lean).
Let $e_b:b\to\omega$ be coherent modulo finite differences and finite-to-one.
Write $L(a,b)$ for the finite lower trace in increasing order. It is nonempty
for $0<a<b$, lies below $a$, and moves above every fixed bound below a limit
$b$ as $a$ approaches $b$ from below. When $L(b,t)$ lies entirely below
$L(a,b)$, we have the concatenation
$L(a,t)=L(b,t){}^\frown L(a,b)$.

On $L(a,b)$ write a zero at $y$ if $e_a(y)\le e_b(y)$ and a one otherwise.
Write $o(a,b)$ for the number of adjacent 01 transitions and $x(a,b)$ for
the minimum of the trace.

We need the following detail of Moore's proof. Given unbounded $U,B$ with
all members of $B$ limit ordinals, suppose $r\le q$ and
$\min L(a,b)>r$ whenever $b\in B$ and $q<a<b$. Then there are a fixed
$x>r$ and a fixed first bit $s$ such that for every $N$ we can find
$a\in U$ and $b_0,\ldots,b_N\in B$, with $q<a<\min_i b_i$, satisfying

$$
  x(a,b_i)=x,\qquad o(a,b_i)=n+i
$$

for some $n$, all with first bit $s$. Moreover $e_a$ below $r+1$ can be
kept fixed throughout, including as $N$ varies. The starting number $n$
may depend on $N$.

Here are details because the black-box oscillation theorem alone omits
the fixed minimum. Use the one-coordinate case of
[Oscillation.lean](../lean/TopologyByExample/Spaces/MooreLSpace/Oscillation.lean#L444).
Choose a limit $d>q$ supporting StepEq, StepGt and PickBelow for $U,B$
exactly as in `oscHypothesis_of`. Start with members of $U,B$ strictly above
$d$ and apply `chain_base` once. Keep this starting pair fixed. Its trace
from the upper member down to $d$ is nonempty, with minimum $x>r$, and
ends in a one. Iterate `chain_step` $N$ times. Each step appends a nonempty
block of zeros followed by a nonempty block of ones, preserving both
functions through the old maximum. Thus the minimum, first bit and
restriction of the lower function through $r$ are fixed, and the transition
count increases by one per step.

Finally choose a bound below $d$ above all these finite traces, $q$, and
all disagreements below $d$ of the finitely many upper functions with
$e_d$. Use PickBelow to choose $a\in U$ sufficiently near $d$ from below
that $L(a,d)$ lies above the bound, with $e_a$ agreeing below the bound
with the last lower function. Each trace now acquires the same final word
on $L(a,d)$. There is no extra 01 at the join because the previous last
bit was one. This proves the stated detail without needing to choose the
length of the chain before its first step.

## Construction

Take a family $(z_y)_{y<\Omega}$ in the circle $\mathbb R/\mathbb Z$
linearly independent over the integers. Take a nonempty open arc $I$
of length $\ell<1/(k+1)$. Put
$$
 A_b=\{0<a<b:o(a,b)z_{x(a,b)}\in I\}.
$$

Suppose for some unbounded $U$ the bad limit ordinals $b$ are stationary.
For each choose a witnessing cutoff and finite family $F_b$. For every
$t\in F_b$, the prefix $L(b,t)$ lies below $b$, and $e_t$ agrees with
$e_b$ off a finite set below $b$. By pressing down, bound all these
prefixes and disagreements by a common $r<b$ on a stationary subset.
Increase the cutoff at each $b$ so that beyond it $L(a,b)$ lies above
$r$. Press down again to make the cutoff a common $q\ge r$.

Enumerate each $F_b$ in order. Thin to a stationary $B$ on which the
length, the list of prefixes and the restrictions $e_t\upharpoonright(r+1)$
in that list are fixed. There are only countably many possibilities,
since all the restrictions are finite modifications of one function on
a countable domain. Empty lists are allowed.

Apply the oscillation calculation above. For the $j$th later ordinal
$t$ of each $b_i$, the word on $L(a,t)$ consists of a fixed prefix
followed by the word on $L(a,b_i)$. Indeed the first part uses only the
fixed restrictions through $r$, and the second lies above all disagreements.
Consequently
$$
  x(a,t)=y_j\le r,\qquad o(a,t)=n+i+d_j,
$$
where $d_j$ counts transitions in the prefix plus the possible transition
to $s$. Both $y_j$ and $d_j$ are fixed before choosing $N$.

For the coordinate $x$ require the phase to lie in $I$. For each distinct
$y_j=y$ require its phase to lie outside
$$
   \bigcup_{j:y_j=y}(\overline I-d_jz_y).
$$
These requirements describe a nonempty open box in a finite torus.
Indeed $x>r$, and each excluded union has length at most $k\ell<1$.
By [uniform Kronecker](../lean/TopologyByExample/Spaces/MooreLSpace/KroneckerUniform.lean),
some $N$ works from every starting phase. Use the calculation for that
$N$ and start at the vector of $n$th multiples. The resulting $i$ gives
$a\in U\cap A_{b_i}$ above the cutoff outside every deleted trace,
a contradiction. Intersecting clubs proves the countable version.

## What remains

The calculation gives a more precise necessary condition for failure
with unrestricted finite deletions. Fix any arc length $0<\ell<1$.
After the same stationary thinning (including fixing the finite size),
some *single* minimum $y$ must have shifts whose translated closed arcs
cover the circle. Thus there must be at least $\lceil 1/\ell\rceil$
distinct shifts at that same minimum. Having many different minima is
harmless. The same proof allows a separate nonempty arc $I_y$ at each
minimum, with the corresponding local bound.

One cannot simply use independence once per deleted ordinal. Several
later ordinals can have the same first lower-trace point. Nor does
shrinking a fixed arc suffice. For any irrational rotation the translates
of a nonempty open arc by nonnegative iterates cover the circle, hence
some finite subfamily covers it.

### The collisions really occur

In fact this construction cannot give the club conclusion for unrestricted
finite deletions, even with variable arcs. Given *any* stationary set $S$
of limits and unbounded $U$, there are a stationary $S'\subseteq S$ and
an unbounded $U'\subseteq U$ such that no member of $S'$ hits $U'$ with
unrestricted finite deletions.

Use the one-coordinate Moore chain at $d\in S$ with lower set $U$ and
upper set $\Omega$. The closure conditions for the steps hold on a club.
Start strictly above $d$ and fix the first good pair. Write $y$ for the
first minimum of its trace down to $d$. Choose $N$ such that for every
phase $w$ some $i\le N$ has $w+i z_y\in I_y$. Run the chain for $N$
steps, writing $t_i$ for its upper members and $a_*$ for its last lower
member. Each $t_i>d$ because the trace is nonempty. Fix $r_d<d$ above
all the traces $L(d,t_i)$ and the disagreements of $e_{t_i}$ with $e_d$
below $d$. Let $p_d=e_{a_*}\upharpoonright(r_d+1)$.

For every $a<d$ sufficiently near $d$ with $e_a$ extending $p_d$, the
same concatenation calculation gives
$o(a,t_i)=n+i$ with common minimum $y$. Hence the finitely many $A_{t_i}$
cover all such $a$, regardless of membership in $A_d$. Press down $r_d$
and thin to a stationary $S'$ with common restriction $p$. The set
$U'$ of members of $U$ extending $p$ is unbounded since each $a_*$
is at least its corresponding $d$. This proves the assertion. It leaves
open the possibility of stationary simultaneous successes elsewhere,
as required by the actual problem.

### A family of systems that eventually works for every unbounded set

For $y<\Omega$ and $m<\omega$ put
$D(y,m)=\{a>y:e_a(y)\le m\}$. Let $J_r$ be generated by bounded sets
and these sets for $y\ge r$. For **every** unbounded $U$ there is
$r_U<\omega_1$ such that $U\notin J_r$ for all $r\ge r_U$.

This ideal calculation is the all-marked case of
[`OmegaOne.eventually_avoids_finite_coordinates`](../lean/TopologyByExample/Theorems/LeafBundle021.lean).
It only uses finiteness of the sublevel sets, independently of coherence.

Indeed, otherwise recursively choose $\omega_1$ pairwise disjoint
nonempty finite sets $F_i$ of coordinates, each above all the preceding
ones, and bounds $m_i<\omega$, $q_i<\omega_1$ such that every $a\in U$
above $q_i$ belongs to some $D(y,m_i)$ for $y\in F_i$. Thin to a
constant $m$ on an infinite sequence of indices, then take one $a\in U$
above all their cutoffs. This forces infinitely many values of the
argument of $e_a$ to have image at most $m$, contrary to finite-to-one.

For each $r$ run the construction on the ordinal tail $[r,\omega_1)$,
using its order isomorphism with $\omega_1$ to transport the lower trace,
and **restricting the same original functions** $e_a$ to $[r,a)$.
They are still coherent and finite-to-one. Put empty traces below $r$.
Every $U\notin J_r$ is hit on a club with **all** finite budgets at
once, using any fixed arc of length less than one. Indeed, in
the stationary bad family argument first fix the prefixes and upper
restrictions, then restrict $U$ to the unbounded subset where $e_a$ is
larger than every corresponding upper value on every prefix point.
All prefix words are strings of ones. There are no 01 transitions even
at the join, so all $d_j=0$. Each minimum now excludes only one arc.
One can even allow a further deletion of finitely many $D(y,m)$
with $r\le y<b$ in the
definition of a hit. Press down their coordinates and thin to fix their
bounds as well, and remove them from $U$ before applying the calculation.

Consequently any countable list of unbounded sets works simultaneously
for every sufficiently late system. The order of quantifiers matters.
Even selecting a tail separately at each parent $b$ by a regressive
function $r(b)<b$ fails to give the **club** conclusion. On a stationary
set the choice is constant. In the collision proof above take the upper
set of the Moore chain to be this same stationary set, so that all the
deleting traces use that very choice as well.

This does not give normality. A small side in $J_r$ can still be
uncountable, so the enumeration in `children` is unavailable. Also for
large enough $r$ the ideal is proper (apply the argument to $U=\Omega$)
but the $D(r,m)$ cover the tail above $r$. The decreasing-tail proof
cannot use this ideal in place of countability without an additional
argument.

In [the layered construction](../lean/TopologyByExample/OpenProblems/Resolved/SetTheoreticFlagship.lean#L3195)
intersection of two neighbourhood conditions takes the union of their
deletion sets. The countable disjointification in `children` also uses
finite sets of unbounded sizes. Simply fixing a budget loses the filter
argument. The two potential routes left by these calculations are to
obtain stationary simultaneous successes rather than club successes,
or to change the topology to handle the exceptional sets above.

The topology in this note is from the project adaptation of Carvalho and
Rodrigues, [A Dowker P-space of cardinality ℵ₂ in ZFC](https://arxiv.org/abs/2612.09821),
§§3–4. The oscillation argument uses the project's formalization of
J. T. Moore, *A solution to the L space problem*, Lemmas 4.1–4.2.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
The formalisation update was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
