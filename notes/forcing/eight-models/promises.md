# Destroying many Souslin trees in one step

This is the first of three notes for the models with Souslin's
hypothesis and large $2^{\aleph_1}$, and their collapses. The
[construction with extra vertices](extensions.md) can treat
$\aleph_2$ tree names one at a time. Here we may have more names
than that. We give an order which treats an entire class of trees
while protecting the ccc of the remaining pattern forcing. Then
we [iterate it](towers.md) and [account for trees outside the
class](alignment.md).

We use the version with **countable** guide alphabets. In this
note $T$ is the ccc order of [patterns](supports.md) on a fixed
tail of the iteration. We allow an ambient extension of its
construction universe. The following properties are used.

* Each countable set of coordinates has a countable cover in the
  construction universe. On such an old cover there are only
  countably many possible full patterns. An arbitrary condition can
  be extended over the cover.
* $T$ is ccc. Thus for any countable elementary model a full pattern
  on a cover of the model coordinates gives a generic over the model.
  Indeed each maximal antichain in the model is countable and its
  members have domains in the model coordinates. The pattern extends
  a member by maximality and agreement on overlaps.

For the empty tail use trivial $T$. All trees in these arguments are
coded on $\omega_1$ with level and number as node labels. We use
normal splitting trees of height $\omega_1$ with countable levels.
We need each node to extend to all higher levels and to have two
incompatible extensions. We do not need uniqueness of nodes at a
limit with a specified path of predecessors. These trees suffice to
detect failure of Souslin's hypothesis. From any Souslin tree retain
the nodes having unboundedly many levels above them, using countable
levels and regularity of $\omega_1$. A remaining cone without a split
would give a cofinal branch.

## The order $R(T)$

Target all such Souslin trees $S$ for which $S\times T$ is ccc.
Equivalently $T$ forces that $S$ is Souslin, by the product criterion
and the fact that a cofinal branch gives an uncountable antichain
in a splitting tree.

A mark is a node together with its target tree. Marks are comparable
only in the same tree. A tuple of nodes on a common level avoids
a set of marks if every entry is incomparable with all the marks.
The entries carry their target labels too.

A promise on a fixed finite nonempty list of targets is a nonempty
pruned subtree of their level product. This means closure under
predecessors and extendibility of each tuple to every higher level.
Repetitions of targets are allowed. We use **conditional promises**,
given by a Boolean region of $T$ and a $T$-name required to be a
promise on that region. Use antichain codes for the region and
membership of each tuple, so the available promises form a set.
Take all such presentations. In particular they are closed under
transport by automorphisms of the pattern order.

A condition of $R(T)$ consists of countably many marks $a$, an
antichain on each target, and countably many conditional promises.
For each target marked include its whole tree as an unconditional
unary promise. Require each promise, wherever active, to have a
tuple avoiding $a$ on a level strictly above every mark in $a$.
This is a forcing requirement on the designated region of $T$.
The order extends the marks and the collection of promises.

### Room for new marks

In a pruned promise, above any tuple, some higher level has infinitely
many pairwise disjoint tuples, where disjointness includes the tree
labels. Work in the relevant $T$ extension, where the factors have
no cofinal branches.

Indeed if there is no infinite matching on any level of this cone,
each level has a finite transversal, the nodes of a finite maximal
matching. The minimum size of a transversal is nondecreasing by
projection and pruning. If unbounded in $\omega$, a level above
countably many witnesses gives a contradiction. Thus it eventually
has a constant value $b>0$. There are only finitely many transversals
of minimum size $b$ on a level. Starting with the empty set, for
each partial choice which does not hit every tuple choose one missed
tuple and branch over its finitely many nodes. The resulting finite
search of depth $b$ contains every minimum transversal. Projection
takes late minimum transversals to minimum transversals. Compactness
for products of finite sets gives coherent choices on all late
levels, since any finitely many levels can be handled by projecting
from the last. A further such choice of individual nodes in them
gives a cofinal branch in one factor, a contradiction.

For any condition and any target put in its whole tree promise if
necessary. By the preceding argument, ccc of $T$ and countability of
the promises, there is one countable level bounding heights of
infinite disjoint witnessing families for all active promises in
every $T$ extension. Choose a new mark on the target arbitrarily
high above that bound avoiding the old marks, using its whole tree
promise. For each promise the new mark can interfere with at most
one tuple of its disjoint family, by the unique ancestor at the
lower level. A surviving tuple extends above the new mark. This
proves density of placing arbitrarily high marks in every target.
So the generic adds an unbounded antichain in each, provided
$\omega_1$ is preserved.

## Avoiding finitely many paths

Let $L$ be a countable elementary model of a sufficiently large
structure containing the data, and $\delta=L\cap\omega_1$.
A path through the levels below $\delta$ is a coherent choice
of one node at each of those levels in a target belonging to $L$.
The path need not have an upper bound at level $\delta$. Each
individual node below $\delta$ belongs to $L$ by countability of
levels. Say a set of marks below $\delta$ avoids a path if it
does not mark any of its nodes.

Let $r\in R(T)\cap L$ avoid finitely many such paths, fix a full
pattern $t$ on a cover of the model coordinates, and let $E\in L$
be dense in $R(T)\times T$. Then there is
$(r',v)\in E\cap L$ with $r'\le r$, $v\subseteq t$ and $r'$ still
avoiding the paths. With no paths this follows by projecting density
below $r$ onto $T$ in the model. For the other cases work in the
transitive collapse. Write $a$ for the marks of $r$.

In the extension of the collapse by its $T$-generic, form the following
obstruction in the level product of the indicated targets. Take the
tuples $w$ above the heights of $a$, avoiding $a$, for which there
is **no** pair $(r',v)\in E$ with
$$
 r'\le r,\quad v\text{ in the generic},\quad
 \text{all marks of }r'\text{ below the level of }w,\quad
 w\text{ avoiding those marks}.
$$
This is downward closed above the height bound, since a witness at
a lower level works at a higher tuple extending it.

If the assertion failed, in the extension by $t$ the projections
of the prescribed paths would belong to this obstruction at every
sufficiently high level below $\delta$. They are individual tuples
of the collapse. Thus the obstruction is unbounded internally.
On the nonzero Boolean region forcing unboundedness retain the
tuples with unbounded extensions, and add their predecessors. This
gives a conditional promise by countable levels. Adjoin it to $r$
in the collapse. It leaves room by its definition. Take an element
of $E$ below the resulting condition and a $T$ condition in that
region. In a generic through its $T$ component the new promise
has an arbitrarily high surviving tuple from the obstruction.
But this very pair from $E$ witnesses that the tuple is outside
the obstruction. This proves the assertion.

Notice that the argument used only the model's dense sets and the
paths below its height. It works for any finite list of such paths,
even if their possible extensions to the height came from different
larger models.

## Masters for towers

A master for $L$ forces that the generic meets $E\cap L$ for every
dense set $E\in L$. A $T$-master is also required to give a master
for the product when paired with every full pattern on an old cover
of the model coordinates. For a single model the sequence of
moves actually decides the model trace, by meeting also the dense
sets deciding membership of each model condition. To see why this
last claim holds, for $p$ in the model use the dense set of conditions
below or incompatible with $p$.

For a single $L$ start from $r\in R(T)\cap L$ and a finite list
of paths below $\delta$ **avoided by the marks of $r$**. We can find
a $T$-master below $r$ still avoiding them, with marks below
$\delta$. Use a descending sequence in $L$
and the avoidance lemma, attending to all dense sets and pairs of
dense sets with relevant patterns. There are only countably many
restrictions of patterns to the model coordinates, so one may list
the product tasks using an old countable cover. In each such task
the chosen $v$ has model domain.

We must ensure that the union of the moves still leaves room.
Enlarge the cover to include the domains of countable antichains
deciding the activation and the entire level $\delta$ for every
promise in a condition of the model. There are still only countably
many possible full patterns on the cover. Schedule each acquired
promise and each pattern where it is active. When the task is reached
there is a surviving tuple at $\delta$ for the current condition
under that pattern. Indeed a level of witnesses for this condition
is bounded below $\delta$ by ccc of $T$ and elementarity, and one
can extend to $\delta$ by pruning. The level and activation decisions
have been covered, so one tuple there suffices for this pattern.
Add its paths below $\delta$ to the finite protected list. Later
moves then preserve it. Each task takes a finite step and countably
many can be scheduled by dovetailing. The union is a condition, as
every active promise has room at $\delta$. It gives the desired master.

A tower $(L_j)_{j<\lambda}$ consists of countably many countable
elementary models, indexed by a countable ordinal, with the sequence
of all earlier entries an element of each later one. We take the
relevant forcing data in all models. Write
$\delta_*=\sup_{j<\lambda}(L_j\cap\omega_1)$ for a nonempty tower.
Starting in $L_0$ we can take a simultaneous $T$-master for the
tower with marks below $\delta_*$. We may also prescribe finitely
many paths through the levels below $\delta_*$ in targets of $L_0$
avoiding the initial marks.

Induct on the tower length. For a successor length first build the
master for the preceding tower in the last model, then apply the
single-model case. The preceding height belongs to the last model
and is less than its height. The truncations of the prescribed paths
needed in the first construction are there too, since each has a
node on that preceding level and the level is countable. The
existence of a master with the indicated restrictions is expressed
by predensity assertions and avoidance, so one can make the choice
inside the last model by elementarity.

At a limit length choose $0=\lambda_0<\lambda_1<\cdots$ cofinal.
From a condition in $L_{\lambda_n}$ take a master for the interval
$[\lambda_n,\lambda_{n+1})$ in $L_{\lambda_{n+1}}$, retaining the
finitely many protections through the interval height as above.
As in the singleton proof, schedule room for all acquired promises
at $\delta_*$ for every full pattern on a cover deciding the relevant
levels. Each new protection is on targets belonging to the current
model and can be truncated for each subsequent interval. The union
is a condition and is a master for every model in the tower.

### A uniform trace for one model

We need a variant in which the interpretation of the targets through
level $\delta$ is not yet fixed. Suppose the transitive collapse of
a model $L$ is fixed, with a starting condition there. Suppose there
are countably many possible pictures in larger elementary models
containing $L$, with the embeddings of the fixed collapse given.
Each is realized in a possible extension, and gives the relevant
trees through $\delta$ and the $T$ decisions there. Identify pattern
coordinates by their actual old ordinals, using the same countable
cover property. In each realization the two model heights, old
coordinates and their identifications are those specified by the
picture.

There is one generic trace on the inner collapse containing the
starting condition which has a lower bound in **every** realization.
Make the moves of the singleton proof in the fixed inner collapse.
Include the room tasks from every one of the larger pictures.
In each such picture countable antichains deciding activation and
membership on level $\delta$ for an inner promise are in the larger
model, which knows $\delta$. Their coordinates and values are
available from that picture. For each relevant full pattern the
required tuple at $\delta$ exists as in the singleton proof.
Project its paths below $\delta$ back to the fixed collapse. At any
finite step all the protected paths, from whatever pictures, can
be respected together by the avoidance lemma. The resulting descending
moves determine one inner trace. In every realization their interpreted
union has room by the tasks for that picture, so is a lower bound
forcing precisely this trace.

These arguments give properness at one step and the uniformity used
in [the iteration proof](towers.md). They explain the use of
$T$-names for promises. The obstruction in the avoidance proof can
depend on the pattern generic.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
