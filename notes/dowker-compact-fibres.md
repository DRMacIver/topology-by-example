# Gluing the tail systems over compact fibres

Research note for TBE-OP-0003, 13 December 2026. The marked-row lemma is checked
in Lean. The topological arguments are informal. The input is the last construction in
[the bounded traces note](dowker-bounded-traces.md). The resulting space
is regular and fails countable paracompactness. It fails normality too.

## A useful consequence of the ideals

Use the same coherent finite-to-one functions $e_a:a\to\omega$ throughout.
Write $D(y,m)=\{a>y:e_a(y)\le m\}$, and let $J_r$ be the ideal generated
by bounded sets and $D(y,m)$ for $y\ge r$. On the tail starting at $r$,
write $A_b^r$ for the oscillation trace of the preceding note. We use
the following consequence of that argument. If $U\notin J_r$, then on
a club of $b$ every final segment of $A_b^r$ meets $U$ even after
deleting any finite union of $A_t^r$ for $t>b$.

Here is a strengthening of the ideal calculation that is useful for gluing.
Suppose $U$ is unbounded and for each $a\in U$ all but finitely many
$r<a$ are marked. Put $U_r=\{a\in U:r<a\text{ is marked at }a\}$.
Then
$$
                 U_r\notin J_r\quad\text{for all sufficiently large }r.
$$
The proof in
[`OmegaOne.eventually_avoids_finite_coordinates`](../lean/TopologyByExample/Theorems/OmegaOneFiniteAvoidance.lean)
uses a finite-set argument. Fix $m$ and let $L_a$ consist of the unmarked rows
below $a$ together with the coordinates where $e_a$ takes values at most $m$.
Beyond a fixed bound, every finite set misses $L_a$ for unboundedly many
$a\in U$. Otherwise choose a sequence of successive finite sets each meeting
every sufficiently late $L_a$. One ordinal of $U$ above all their cutoffs
would give a finite set meeting infinitely many pairwise disjoint sets.

Take a common bound for the countably many $m$. For $r$ above it apply
the conclusion to $F\cup\{r\}$ for each finite $F\subseteq[r,\omega_1)$.
There are unboundedly many $a>r$ in $U$ where $r$ is marked and $a$ avoids
every $D(y,m)$ for $y\in F$. Any finite list of bounds reduces to its maximum.

## A space of size ℵ₁

At each countable ordinal $a$ and level $n<\omega$ put a compact fibre
$K_{a,n}$ consisting of the isolated tags $r<a$ and one extra point
$*_a^n$ with cofinite neighbourhoods in the fibre. Write $(a,r,n)$
for an ordinary tagged point. A set is open if it is relatively open
in every fibre and satisfies the following rule for every ordinary point
$(b,r,n+1)$ it contains. For some cutoff $\theta<b$ and finite
$F\subseteq(b,\omega_1)$ it contains all
$$
 (a,r,n)\quad\text{with}\quad
 \max(r,\theta)<a<b,\qquad a\in A_b^r\setminus\bigcup_{t\in F} A_t^r.
$$
There is no extra rule at a star. Finite intersections work by taking
maxima and unions. Initial segments in the ordinal coordinate are clopen,
and singletons are closed. The topology on each fibre is exactly the
specified one, as a relatively open piece can be extended by adding all
strictly lower levels.

**Countable separation.** Two disjoint closed sets $P,Q$ with $P$
countable can be separated by a countable clopen set containing $P$ and
missing $Q$. Here is the extra detail needed for the stars in the
[original painting argument](../lean/TopologyByExample/OpenProblems/Solutions/TbeOp0067/Layers.lean#L189).

Work up to an ordinal $\beta$ bounding $P$. Assign distinct natural
numbers to the ordinals up to $\beta$. Number the ordinary parents
$(b,r,n+1)$ there injectively by natural numbers, allowing gaps so that
each parent's number is at least the index of $b$. At each parent discard earlier
parents' traces in the same row and level. A trace based at a smaller
ordinal can be discarded by raising the cutoff. At parent number $i$
discard all children with ordinal index at most $i$, again by raising
the cutoff for those below $b$.
The retained children of each parent still satisfy its neighbourhood
rule. Each ordinary child has at most one parent, and at each fixed
ordinal only finitely many parents can send children there.

First choose in each fibre a clopen piece containing its part of $P$
and avoiding $Q$. This is possible by taking just the points of $P$ if
the star is outside $P$, and the complement of $Q$ otherwise. Now
for each ordinary child with a retained parent, have it copy its parent's
colour unless the child belongs to $P$ or $Q$, in which case its prescribed
colour wins. All other points keep their initial colour. This recursion
is well founded because the ordinal indices strictly decrease on going
from child to parent. Only finitely many ordinary points
per fibre are changed, so both colours are relatively open. At a parent
of either colour intersect the retained children with the open complement
of the opposite prescribed closed set. All remaining children copy the
colour. Outside the initial segment use the other colour. This proves
the separation assertion, in particular regularity and zero-dimensionality.

## Why the covering argument succeeds

For an open $V$ containing $*_a^0$ on an unbounded set $U$ of ordinals,
mark the ordinary tags in $V$ at each such fibre. By the ideal calculation,
for all sufficiently large $r$ the closure of $V$ contains $(b,r,1)$
on a club of $b$. The diagonal intersection of these clubs contains a
club of $b$ where **every** tag between that fixed threshold and $b$ is
present. At the next step use the ordinary points in this club above
the threshold, with the marking argument on the tail of rows. The same
proof works with finitely many exceptions among tags above any fixed
threshold. Iterating, $\overline V$ meets arbitrarily high levels.

If the space were countably paracompact, refine the increasing cover by
the open sets of levels below $n$ to a locally finite open cover. Label
each member by a bound $n$ witnessing refinement. The complements of
the unions of the closures of members labelled above $n$ are open,
increase to cover the space by local finiteness, and have closure in the
levels strictly below $n$. For the last assertion,
a point at level at least $n$ lies in an open member labelled above $n$.
One of these complements contains unboundedly many bottom stars, a
contradiction.

**Failure of normality.** The bottom stars form a closed set, as do all
positive levels together. The same argument shows that every open
neighbourhood of the former has closure meeting the latter. This pair
concerns the whole space.

## What normality would require of a repair

Keep the bottom fibres, the ordinary row convergence from level zero to
one, and the closed upper tail. Allow extra convergence. For each row
$r$ choose disjoint stationary sets $S_r$ of limit ordinals $b>r$.
For clarity, these exist by taking injections $j_b:b\to\omega$. For
each $r$ one value of $j_b(r)$ occurs stationarily often among limit
$b>r$; fix a common value for uncountably many $r$ and reindex these
disjoint sets in increasing order of their original indices, trimming
bounded initial segments.

Select $p_b=(b,r,1)$ for $b\in S_r$. In the first two levels assume
that every subset of these selected points is closed, that neighbourhoods
at $p_b$ can avoid all bottom ordinals outside $(\theta,b)$ for each
$\theta<b$, and that the first two levels are normal Hausdorff.
Assume also that the upper level is closed in this subspace and its
ordinary points are relatively isolated. These conditions hold in the
basic construction.

**Claim.** These hypotheses already give a single original
`Trace.System`.

For unbounded $U$, let $H$ be the closure of the corresponding bottom
stars in the two levels. For all sufficiently large $r$, almost all of
$S_r$ modulo the nonstationary ideal belongs to
$\{b:p_b\in H\}$. Otherwise take the closed set of all selected points
outside $H$ and separate it from $H$. The open side containing the stars
has closure containing club-many points in each sufficiently late row,
contradicting the stationary omissions. For two unbounded sets one can
thus find arbitrarily high selected points common to both closures.

For each selected $p_b$ choose an open neighbourhood $W_b$ whose closure
misses all other selected points and whose bottom ordinals are below
$b$. Put $A_b=\{a:*_a^0\in W_b\}$, with empty traces elsewhere. At a
common closure point intersect $W_b$ with a cutoff neighbourhood and the
complements of finitely many later $\overline{W_t}$. This still meets
each set of stars, proving exactly the required simultaneous hits.

Normality of the full space alone does **not** imply the normality
hypothesis on this open two-level subspace. In fact there is a concrete
test for a repair that tries to exploit this distinction. In a normal
full space the closures of any two unbounded sets of bottom stars must
meet. Otherwise separating open sets with disjoint closures would both
have closure containing club-many ordinary points in every sufficiently
late row at level one. Moreover the closure of each unbounded set of
bottom stars must meet every level tail, by normal separation from that
tail and the iterated covering argument. A proposed repair has to supply
these actual intersections, even when the corresponding sets of stars
are thin inside their fibres.

## Why sending the same traces to the stars is problematic

Here are two tests for proposed repairs. Say that a parent $(t,r,1)$
**uses the stars** if every neighbourhood of it contains the bottom
stars on a final segment of $A_t^r$ with finitely many later traces in
that row deleted. We allow the cutoff and deletions to depend on the
neighbourhood.

First, the tail constructions can be synchronized. Use the original
lower trace $L(a,b)$ on the tail starting at $r$, replacing each entry
below $r$ by $r$ and removing repetitions, for $r<a<b$. At $a=r$ use
the empty trace. This satisfies the lower trace axioms. In the
concatenation axiom, strict separation after truncation implies strict
separation before truncation for nonempty pieces. The bottom and
diagonal cases are immediate. Use common rotations and a common arc.
For each limit $b>r$, membership in $A_b^r$ agrees with membership in
$A_b^0$ sufficiently near $b$, since the minimum eventually exceeds $r$.

For any two rows $r<s$ with $J_r$ proper, the parents $(b,r,1)$ and
$(b,s,1)$ cannot both use the stars on a stationary set of $b$ in a
Hausdorff space. Indeed, on a club of $b$ every final segment of their
common trace survives arbitrary finitely many later deletions from
**both** rows. To see this, repeat the stationary bad-family calculation
of the preceding note, pressing down a common bound for the two rows'
prefixes, disagreements, and the cutoffs for agreement of the main
traces. After fixing these data, choose the lower set where the lower
function exceeds all upper values at the finitely many prefix points.
This is unbounded by properness of $J_r$, since all those points are at
least $r$. All shifts vanish. Thus the one main phase must enter the
arc and finitely many other phases must avoid its closure, just as in
the single-row proof. The shift calculation uses the truncated prefix
for each deleting row and the same untruncated final word in both.
Disjoint neighbourhoods would contradict survival. Pressing down the
two row indices gives the same conclusion for varying pairs of rows
above a fixed threshold of properness.

Second, there is an obstruction even if only one row at a time uses
the stars. Suppose the two-level normality and cutoff hypotheses above
hold, with all one-per-fibre ordinary upper selections closed. Suppose
some fixed row $r$ with proper $J_r$ uses the stars for stationarily
many $t$. This time no synchronization of the systems is needed.

For each such $t$ choose an open set $W_t$ about $(t,r,1)$ whose closure
misses the rest of the ordinary upper points. This is possible because
that point is isolated in the closed upper level. Fix a cutoff and a
finite family of later deletions witnessing its use of the stars.
Press down and thin as in the bounded traces note to a stationary set
$B$ of $t$ with common cutoff, common list of deleting prefixes, and
common upper restrictions through a bound $q$ for these prefixes and
disagreements. Increase the common cutoff so that the main trace above
it has minimum greater than $q$. Choose an unbounded lower set where
the lower functions exceed all the fixed prefix values, using properness
of $J_r$.

For club-many $d$ above the cutoff, apply the Moore chain at $d$ to
this lower set and upper set $B$. Start strictly above $d$ and fix the
first good pair. Its minimum $x$ exceeds $q$. Choose $N$ by uniform
Kronecker to enter the main arc at $x$ and avoid the closed deleting
arcs at all the distinct prefix minima, from any starting phase. Run
the chain for $N$ steps with upper members $t_0,\ldots,t_N$. As in
the collision argument of the preceding note, prescribe the last
lower function through a bound below $d$ for the chain traces and
disagreements, also above $q$. On every sufficiently late $a<d$
extending this prescription the main counts are $n+i$ with minimum
$x$. The deleting counts are also $n+i$ since their prefixes consist
of ones. Thus at least one $W_{t_i}$ contains $*_a^0$.

Press down this last bound and fix the prescription on a stationary
set $S$ of $d$. The set $U$ of lower ordinals extending it is unbounded
by the final lower witnesses. At each $d\in S$ every ordinary upper
point over $d$ has a neighbourhood missing all bottom stars from $U$.
Use the cutoff and the complements of the finitely many
$\overline{W_{t_i}}$, noting $t_i>d$. Partition $S$ into disjoint
stationary sets indexed by the rows as before. The selected points
now contradict the necessary closure property for $U$.

Thus even activating one ordinary parent per limit ordinal on a stationary
set, with its row chosen regressively above a threshold of properness,
cannot give a normal two-level space by this rule. A repair relying on
normality only in the full space would have to explain where the missing
intersections reappear at higher levels.

## A whole-space obstruction with the extra deletions

The following variant closes the higher-level loophole for one natural
choice of rules. Use the compact fibres above and permit, in every row
rule at $(b,r,n+1)$, the additional deletion of finitely many $D(y,m)$
with $r\le y<b$. The preceding note proves the required club conclusion
with these deletions. At an arbitrary set of ordinary parents also require
the same row rule on the stars of the preceding level. Impose no further
conditions. **No such choice yields a normal Hausdorff space.** The
systems need not be synchronized.

To see why the selection argument now works in the whole space, take
any stationary set $S$ of limit ordinals and split it into disjoint
stationary sets $S_r$ above $r$ as before. Thin each $S_r$ to a
stationary subset on which $e_b(r)$ is constant, say $m_r$. Every
subset of the resulting selection $(b,r,1)$ is closed in the whole
space. Its complement is relatively open in each fibre. At a level-two
parent in row $r$ simply delete $D(r,m_r)$. All stars are already in
the complement, and no other level needs a deletion. Thus normality
would force the same necessary closure property for this selection
as in the two-level argument. In particular, the construction of a
single trace system from a selection works here in the whole space.

Fix a row $r$ above the threshold of properness. If the additional
star rule is imposed at stationarily many $(t,r,1)$, repeat the
collision argument above. The sets $W_t$ can be chosen in the full
space since the tail of levels at least one minus that one ordinary
point is closed. In pressing down the witnesses for $W_t$, include
the finitely many additional deletion coordinates and fix their bounds.
In choosing the lower set remove these finitely many $D(y,m)$ as
well. This still leaves an unbounded set by properness. The final
prescription, taken through a bound above all these coordinates,
ensures their avoidance. Apply the closed selection argument of the
previous paragraph inside the stationary set of collisions.

Otherwise each sufficiently late row has a club of ordinals where
its level-one ordinary point has no star rule. Intersect each $S_r$
in a closed selection with the corresponding club, ignoring the
boundedly many earlier rows. Each selected point then has an open
neighbourhood consisting of that point and the bottom ordinary
points in its row. The selection misses the closure of all bottom
stars, again contradicting the necessary closure property.

In particular this last obstruction depends on the freedom to make
thin selections closed. The argument does not rule out the same
attachment in the full space *without* the extra deletions, nor a
different transition between levels.

## A sufficient condition using several levels

There is a positive reduction for the version without the extra
deletions. Fix a single row $r$ and work above $r$. Let $H(U)$ be the
set of $b>r$ where $U$ survives every cutoff and every finite deletion
of later row-$r$ traces. Put $H^0(U)=U$ and iterate. Consider
$$
  \forall U,V\text{ unbounded}\quad
  \exists j<\omega\quad H^j(U)\cap H^j(V)\ne\varnothing. \tag{*}
$$
No uniform bound on $j$ is needed. This is a relaxation of simultaneous
hits. We have no proof that it is strictly weaker.

**Sufficiency.** First $H(U)$ must be unbounded whenever $U$ is.
Otherwise choose a disjoint pair of unbounded subsets of $U$ above a
bound for $H(U)$. All their positive iterates are empty, by monotonicity
and the fact that points below the bound cannot hit a set above it.
Consequently unbounded sections of closed sets propagate upwards in the
ordinary layered space on this one row, with no compact fibres. Two
uncountable closed sets have unbounded sections at some common level
by propagation, then intersect higher up or at that level by (*).
The countable separator argument uses no hitting assumption. So the
space is normal Hausdorff. The positive level tails witness failure of
countable paracompactness as in the original construction, since the
complement of any open superset of such a tail is countable.
The carrier has size ℵ₁. A sufficient intermediate goal, for a row where
clubs are $J_r$-positive, is that every unbounded set has a
$J_r$-positive finite iterate. The next iterate then contains a club
and every subsequent one does too. One may arrange that all clubs are
positive by partitioning the limit ordinals into stationary pieces
indexed by finite coordinate sets and natural bounds. On each piece
raise the function on those finitely many coordinates above the assigned
bound wherever defined. This preserves coherence and finite-to-oneness.
No preservation of (*) under this change is asserted.

**Necessity for one attachment.** In the full compact-fibre construction
suppose exactly row $r$ uses the stars at each step, and all other
parents use just their ordinary children. Use precisely the stated
rules, without extra deletions. For $U$ above $r$ the closure of its
bottom stars is exactly those stars together with
$$
    \{(b,r,j):j\ge1,\ b\in H^j(U)\}.
$$
The inclusion from right to left follows by induction from the
neighbourhood rules. Conversely the displayed enlargement is closed.
Above level zero it has at most one ordinary point per fibre. At an
omitted parent in row $r$, failure to hit the previous section gives
the cutoff and deletions needed for the complement. All other parents
automatically miss the preceding section in their own row. The bottom
stars cause no additional conditions after the first step.

If the full space is normal, closures of any two unbounded sets of
bottom stars must meet, as proved above. The formula gives (*) directly.
Thus for this attachment the ordinary one-row space would already
suffice. The collision argument rules out a club of first-step hits for
all unbounded sets, but says nothing decisive about (*). In particular
a failure of (*) can be witnessed by two disjoint unbounded sets whose
iterates stay disjoint at every common finite depth. No such pair or
proof of (*) is supplied here.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
