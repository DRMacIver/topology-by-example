# Free sets with a designated Q-set

In the [model](../../../lean/TopologyByExample/Forcing/FreeQSet/Result.lean)
constructed here every perfectly normal compact Hausdorff space is
separable, there is an uncountable $Q$-set, and
$$
\mathfrak s=\aleph_1<\mathfrak b=\operatorname{cov}(\mathcal M)=
\mathfrak c=2^{\aleph_1}=\aleph_2 .
$$
There is no Souslin tree. With these same values
[covered nodes](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Nodes.lean)
give the opposite answer to the separability question. This accounts
for both signs of $L$ in `realised_hechler_qset_noTree`.

## Two lists of reals

Start with GCH and write $W=\omega_1$. Use a finite support iteration
of length $\omega_2$, with ccc stage orders presented on $W$. At
[stage zero](../../../lean/TopologyByExample/Forcing/FreeQSet/Initial.lean)
add two lists of Cohen reals $u_\eta,r_\eta$ for $\eta<W$.
We will make $U=\{u_\eta:\eta<W\}$ a $Q$-set and keep the second
list splitting.

The [schedule](../../../lean/TopologyByExample/Forcing/FreeQSet/Schedule.lean)
provides cofinally many Hechler stages. It also gives an uncountable
free set for each nonempty thin relation on $W$ that needs one, as in
the [free or bounded principle](free-branches.md). This gives $L$ and
rules out Souslin trees. For the third kind of stage, let $Z$ be a
specified subset of $U$ and let $Y$ consist of **all** Cantor reals in
the current model outside $Z$. Our aim is to make $Y$ relatively
$F_\sigma$ in this model's Cantor space.

A [separation condition](../../../lean/TopologyByExample/Forcing/FreeQSet/Separation.lean)
has a finite stem $a$ of pairs $(n,s)$ and a finite set of promises
$(n,x)$ with $x\in Y$. The string $s$ specifies a cylinder to omit
from the $n$th closed set, whereas $x$ must belong to that closed set.
We forbid conflicts and extend both finite sets by inclusion. Every
$x\in Y$ can be promised a place by using a fresh $n$. For any
$x\in Z$ and any $n$ we can exclude a cylinder about $x$ by taking
its length sufficiently large. Thus the resulting union of closed
sets cuts out $U\setminus Z$ on $U$. Every subset of $U$ in the final
model [receives such a treatment](../../../lean/TopologyByExample/Forcing/FreeQSet/QSet.lean)
by scheduling names for sets of indices.

The [cardinal calculations](../../../lean/TopologyByExample/Forcing/FreeQSet/Endpoint.lean)
now leave just the splitting number. A later stage may depend on the
whole first coordinate. In particular, one cannot simply change a bit
there and leave the rest of a generic filter unchanged.

## Agreeing generic filters

Work over a countable transitive model. In it fix a countable elementary
submodel $K$ of a sufficiently large $H(\theta)$ containing the iteration
data, including [names for the presentations](../../../lean/TopologyByExample/Forcing/FreeQSet/Names.lean).
Write $\delta=K\cap W$, fix $\xi\ge\delta$ below $W$ and colour each of
finitely many sides zero or one. Fix also a finite cutoff $m$.

[Align a tuple of conditions](../../../lean/TopologyByExample/Forcing/FreeQSet/Align.lean)
as follows.

* At zero the sides must agree wherever they specify the same bit of
  either list below $\delta$. On $r_\xi$ from $m$ onwards two specified
  values at the same bit must agree exactly when the colours agree.
* At each later stage in $K$, the earlier parts force a common visible
  part of the stage conditions. For a free set this is the part of the
  finite free stem below $\delta$. For the other orders it is the
  entire stem. At stages outside $K$ there is no requirement.

Any one condition can be [strengthened](../../../lean/TopologyByExample/Forcing/FreeQSet/Diagonal.lean)
to work on all sides at once, with $m$ taken large enough. Decide
the visible parts starting at the largest coordinate in the support
and working downwards.

We prove by [induction on the prefix length](../../../lean/TopologyByExample/Forcing/FreeQSet/Limit.lean)
that through any such tuple there are generic filters on the respective
sides with the following properties.

1. They agree on all conditions of the prefix in $K$.
2. Given one condition in each filter, there is a stronger aligned
   tuple in these filters.
3. After the first stage, each $u_\eta$ with $\eta\ge\delta$ on
   any one side is absent from the model on each other side.

We need all finite tuples even though the application uses just two
filters. Indeed, first obtain 1 and 2 at a given length using all three
properties at shorter lengths. This already shows that every dense set
on one side can be met by an aligned refinement. It also lets us decide
each test of membership of a condition in $K$ the same way on all sides.
We can therefore [impose extra dense requirements](../../../lean/TopologyByExample/Forcing/FreeQSet/Joint.lean)
in the external construction of the filters.

For 3, prescribe a high row on side $i$ and a name for a real on
another side $j$. [Duplicate](../../../lean/TopologyByExample/Forcing/FreeQSet/Duplicate.lean)
side $i$ with its colour and condition. Give its two copies different
bits at a fresh place in the prescribed row. The change at zero
preserves the later decisions. Use 1 and 2 for this larger tuple.
At least one copy differs from the interpretation of the name on
$j$. Refine to force that difference at the chosen bit and discard
the other copy. This proves density. There are only countably many
requirements externally, including all names on all sides.

## A separation stage

Suppose we have the filters at a positive prefix. At a stage in $K$
we must meet a dense set on one side while retaining the same visible
part on all sides. Here is the argument for the separation order.
Write $V$ for the model on the chosen side.

[Collect the promises](../../../lean/TopologyByExample/Forcing/FreeQSet/MeetQ.lean)
from the other sides. When the promised real $x$ belongs to $V$, it
belongs to $Y$ there. Otherwise it would be a $u_\eta$ on this side.
For $\eta\ge\delta$ this is impossible by 3. For $\eta<\delta$ the
two lists agree at $\eta$ and the two versions of $Y$ agree there,
by [elementarity](../../../lean/TopologyByExample/Forcing/FreeQSet/Compare.lean).
So put all these promises into the condition in $V$.

Let $D$ be the set of stems of extensions of this condition in the
given dense set. A *blocker* is a finite list of promises compatible
with the initial stem $a$ but conflicting with every stem in $D$.
No blocker can have all its reals in $Y$, since we could add its
promises before meeting the dense set. We claim that the remaining
promises, whose reals are all outside $V$, cannot block $D$ either.

First, if a blocker avoids a countable set $P$ of reals, then
[two models sharing the data](../../../lean/TopologyByExample/Forcing/FreeQSet/Common.lean)
$a,D,P$ and a numbering of $P$ can choose the same blocker avoiding
$P$. Here the original blocker may be external to both models. Keep
its finite list of integers $n$ and approximate the reals by tuples
of finite strings. Require that no conflict with $a$ is yet visible,
and that for each $d\in D$ at least one possible conflict remains.
At each [move](../../../lean/TopologyByExample/Forcing/FreeQSet/Nodes.lean)
lengthen every string and exclude the elements of $P$ numbered below
its previous length. The external blocker allows an infinite path
starting at the empty strings. The two models agree on the
[well-founded part](../../../lean/TopologyByExample/Forcing/FreeQSet/Paths.lean)
of the move relation, so they can follow the same least possible
continuation outside it in a fixed well-order. In the limit each
$d\in D$ is blocked, since only finitely many conflicts were possible
for that stem.

Thus if the external promises block $D$, there is a blocker in $V$
avoiding any prescribed countable set there. In fact there is one
[avoiding the whole of $U$](../../../lean/TopologyByExample/Forcing/FreeQSet/NoBlockers.lean).
Otherwise take a condition forcing the failure of this last assertion
together with the assertion about countable sets. Choose a fresh
elementary submodel containing the relevant names, with cut $\delta'$.
Apply the induction hypothesis at the prefix through this same condition
on two sides. Both extensions see the same $D,a$ and the same $u_\eta$
for $\eta<\delta'$. The set of these low reals has a common numbering,
using a ground injection of $\delta'$ into $\omega$. In the first
extension there is a blocker avoiding them. By the preceding argument
there is also one shared by both extensions. By 3 its reals avoid all
the high $u_\eta$ of the first extension as well, a contradiction.

Since $Y$ includes all reals of $V$ outside $U$, this proves the claim.
Take a stem in $D$ respecting the external promises. It extends the
stem on every side, and we can retain all their promises.

## Completing the induction

The [Cohen stage](../../../lean/TopologyByExample/Forcing/FreeQSet/SyncFamily.lean)
only requires matching bits on finite domains. At a
[Hechler stage](../../../lean/TopologyByExample/Forcing/FreeQSet/Hechler.lean)
use a common pointwise upper bound on the finitely many constraints
from the other sides. This bound can be external to the model meeting
the dense set. Each finite stem extension tests only finitely many
values, so the [open cover argument](../../../lean/TopologyByExample/Forcing/FreeHechler/Hechler.lean)
for internal bounds applies to this bound too. At a [free stage](../../../lean/TopologyByExample/Forcing/FreeQSet/Free.lean)
collect both the promises and the sets of predecessors of stem points.
Each finite subset of one such obstacle below $\delta$ has a common
upper bound, a test on which the sides agree by elementarity. The
[avoidance lemma](../../../lean/TopologyByExample/Forcing/FreeHechler/Free.lean)
lets us meet a dense set with all new low stem points outside those
obstacles. Add just the new low points to the other stems.

In each of the three later orders, a condition extending a test with
index below $\delta$ has a visible part that makes any matching
condition on another side [compatible with that test](../../../lean/TopologyByExample/Forcing/FreeQSet/Tests.lean).
Meeting the dense sets deciding such tests on every side thus gives
agreement. At coordinates outside $K$ we can choose filters separately.
[Join](../../../lean/TopologyByExample/Forcing/FreeQSet/Join.lean)
these coordinate filters to the prefix filters. For property 2, first
refine in the last coordinate. Strengthen the prefix conditions in the
filters to force the relevant order comparisons and the visible parts,
then use 2 on the prefix. This gives 1 and 2 at successor stages.

At a limit the finite supports of the tuple are bounded in some shorter
prefix. For a test in $K$ include its support too, so agreement on it
reduces to that prefix. To meet a dense set on one side, take prefix
filters through the tuple, extend the chosen filter to the full length
and find a member of the dense set in it. Refine the tuple below its
restriction on that side. Now [attach the remaining coordinates](../../../lean/TopologyByExample/Forcing/FreeQSet/Follow.lean)
of that member. At each such stage we may realise the shorter tuple
first. A prescribed visible part on one side can be copied on the
others with empty promises. Refine the earlier parts as at a successor.
This supplies the aligned refinements needed for 1 and 2 at a limit.

Finally suppose a condition forces that no $r_\xi$ splits some infinite
subset of $\omega$. Put a name for that set in $K$, choose $\xi\ge\delta$
and strengthen the condition to decide an eventual constant value of
$r_\xi$ on the set and a cutoff. Use the construction with two colours
through this strengthened condition. By agreement on $K$ the infinite
set is the same on both sides. But the two versions of $r_\xi$ are
[eventually complementary](../../../lean/TopologyByExample/Forcing/FreeQSet/Opposite.lean),
a contradiction.

## Why the stronger splitting property fails

In this model supported splitting ($LS$) fails. In fact,
[the support condition](../../../lean/TopologyByExample/Theorems/SplittingCompacta/Supports.lean)
on the first differences of countable relations already rules out
uncountable $Q$-sets when $\mathfrak b>\aleph_1$.

Suppose otherwise and choose distinct points $x_\xi$ of a $Q$-set in
Cantor space for $\xi<\omega_1$. Write the bits of $x_\xi$ in the odd
places of one row, leaving the even places zero. Choose distinct
indices $i_\xi$ for splitting reals, each outside the countable
support of its row. Choose an infinite side $a_\xi$ of each real,
either the real or its complement.

By [continuous reading on a small Q-set](../../../lean/TopologyByExample/Theorems/RothbergerQSet.lean)
there are continuous tests $g_n$ on Cantor space such that for each $\xi$,
eventually $g_n(x_\xi)=1$ exactly when $n\in a_\xi$. The tests have
discrete range. At each $x_\xi$ choose a length sufficient to determine
$g_n$ there. Since $\aleph_1<\mathfrak b$, a strictly increasing sequence
$d(n)$ of lengths eventually suffices at each $x_\xi$.

Two common countable relations now [read these tests](../../../lean/TopologyByExample/Theorems/UniverseProperties/FirstDifferences.lean).
One maps $2d(n)$ to $n$. In the other, for each $n$ and each point $y$
of a fixed countable dense set, write the odd bits of the row for $y$
and put a marker at $2d(n)$ if $g_n(y)=1$. A first disagreement with
the row for $x_\xi$ at $2d(n)$ occurs precisely for a marked row whose
point shares the first $d(n)$ bits with $x_\xi$. For large $n$ such a
row exists exactly when $n\in a_\xi$.

Choose $i_\xi$ outside the supports of both common relations. Its
real would have to split a set differing only finitely from $a_\xi$,
[an impossibility](../../../lean/TopologyByExample/Theorems/UniverseProperties/SupportedSplittingQSet.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
