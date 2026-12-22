# Scattered spaces and clopen separation under Martin's axiom

This is an informal investigation of TBE-OP-4504 and TBE-OP-4505. The equivalence
and the positive direction under CH are verified in Lean. The following
argument under another hypothesis has undergone an independent informal
check. It has no Lean formalisation and gives no model of the negative
direction. Only the CH direction and equivalence enter the formal record.

## Question and reduction

Does ZFC give a perfectly normal scattered space without a clopen base?
Equivalently, can such a space have two points with no clopen separator?
Scattered spaces are T₀, so a clopen base would separate points.
In a perfectly normal space every closed set is a countable intersection
of open sets. Two comparable points in the specialization order must
therefore have the same closure. Here T₀ consequently gives T₁. Conversely,
failure of a clopen base gives a point and a nonempty closed set without a
clopen separator. Collapse the closed set. More generally, given any two
disjoint nonempty closed sets without a clopen separator, collapse them
separately to two points. The quotient is still scattered and perfectly
normal, and a clopen separator downstairs would pull back to one upstairs.

The [CH construction](../../../../content/spaces/scattered-plane-line-quotient/index.md) starts with a scattered refinement
of the plane in which every closed set misses only countably many points
of its Euclidean closure. Simply replacing “countable” by “of cardinality
less than the continuum” on the entire plane cannot work when CH fails.
A scattered space of cardinality at least ℵ₁ has an open subspace of
cardinality ℵ₁. Remove isolated points one at a time, taking unions of
the removed open sets at limits, through ω₁ steps. In a perfectly normal
space that open subspace is a countable union of closed sets. At least
one is uncountable. Its Euclidean closure has the cardinality of the
continuum by the perfect set theorem, so the proposed bound fails.

The local compactness of the CH construction is also a restriction.
Dow and Tall, [*PFA(S)[S] and countably compact spaces*, Theorem 2.7](https://arxiv.org/pdf/1607.04368#page=4),
give a consistency result without large cardinals in which every locally
compact perfectly normal space is paracompact. A paracompact Hausdorff
scattered space admits disjoint clopen refinements of open covers, so
collapsing disjoint closed sets in such a seed cannot work there.

## A construction under a forcing axiom

Write c for the continuum. Assume Martin's axiom for σ-centred partial
orders and fewer than c dense sets. This hypothesis holds under CH and
under Martin's axiom with larger continuum. The proposed construction uses
a subset of the square, with no demand for compact neighbourhoods.

Let P be the unit square with its Euclidean metric. Call a compact subset
of P thin if both coordinate projections are nowhere dense in the interval.
Every nontrivial interval contains points outside any family of fewer than
c nowhere dense closed sets. Indeed, force with rational closed intervals
of positive length inside the interval, ordered by shrinking. The partial
order is countable, avoiding each of the given sets is dense, and the
closed intervals selected by a filter have a common point by compactness.

**Compact covering lemma.** Suppose there are fewer than c compact sets
$K_i$ in P, and $B$ is a set of fewer than c points disjoint from all of
them. There are countably many compact sets $L_n$ disjoint from $B$ such
that every $K_i$ lies entirely in some $L_n$. If all the $K_i$ are thin,
the $L_n$ may be required to be thin as well.

For the last requirement, choose a countable dense set in each coordinate
outside all the corresponding projections, by the interval observation.
Add the associated vertical and horizontal segments to the family of
obstacles consisting of the singletons of $B$. Thus every obstacle is
compact and disjoint from every $K_i$.

Use conditions consisting of a finite relation $R$ between indices $i$
and integers $n$ in ℕ, and finitely many pairs $(n,U)$ for rational basic
open sets $U$ of P. A pair $(i,n)$ in $R$ requires $K_i$ to miss each
$U$ listed at $n$. Extend by adding requirements. Conditions with the
same list of open sets are centred, since finite unions of the relations
are allowed. In particular, the same index may occur at several integers.
There are only countably many finite lists. It is dense to put a given
$i$ at some fresh integer. For each obstacle and integer $n$ it is dense
to cover the obstacle by listed open sets at $n$, since it misses the
finite union of compact sets currently assigned to $n$. Apply the axiom.
For each $n$ take the complement in P of all open sets listed there in
the filter. Directedness guarantees every assignment, and the dense sets
guarantee all required avoidances. This proves the lemma.

## Recursion

List all countable subsets of P as $(A_\gamma)_{\gamma<\mathfrak c}$.
There are only c many since $\mathfrak c^{\aleph_0}=\mathfrak c$. Also
schedule every closed subset of P having a coordinate projection containing
a nontrivial interval at c many stages. This is possible by second
countability. We choose distinct points $x_\alpha$ in the scheduled sets
and assign each a decreasing countable open neighbourhood base
$N(\alpha,k)$ inside $X_{\le\alpha}=\{x_\xi:\xi\le\alpha\}$. Write
$K(\alpha,k)$ for the closure in P of $N(\alpha,k)$. Maintain the following.

1. $N(\alpha,k)$ lies in the ball of radius $2^{-k}$ about $x_\alpha$,
   and its trace on $X_{<\alpha}$ is open in the topology already defined.
2. $K(\alpha,k)$ is thin and $K(\alpha,k+1)\cap X\subseteq N(\alpha,k)$,
   where $X$ denotes the eventual set of all chosen points. The inclusion
   is checked on $X_{\le\alpha}$ when making the choice. Later points
   will avoid all earlier compact sets $K(\alpha,k)$.
3. For every $\gamma\le\alpha$ with $A_\gamma\subseteq X_{<\alpha}$
   and $x_\alpha\in\overline{A_\gamma}^{P}$, each $N(\alpha,k)$ meets
   $A_\gamma$ arbitrarily close to $x_\alpha$ in P.

At the start of stage $\alpha$, apply the compact covering lemma to all
$K(\xi,k)$ for $\xi<\alpha$ with no forbidden points. Reserve the
countably many resulting thin compact sets $L_{\alpha,n}$. In particular,
each earlier $K(\xi,k)$ lies in one of them. Choose $x_\alpha$ in the
scheduled closed set avoiding all reserved sets through stage $\alpha$.
In a coordinate whose projection contains a nontrivial interval, fewer
than c nowhere dense projections must be avoided. This choice is therefore
possible and automatically avoids all earlier points.

Here is the construction of $N(\alpha,k)$, writing $x=x_\alpha$. Let
$W=X_{<\alpha}$ for $k=0$ and otherwise let $W$ be the old part of
$N(\alpha,k-1)$. For each index $\gamma$ in condition 3, choose a
sequence of points $a_{\gamma,m}$ from $A_\gamma\cap W$ converging to
$x$ in P, using condition 3 at the preceding step when $k>0$.
Choose the points close enough that each admits an old basic neighbourhood
$V_{\gamma,m}$ whose closure in P lies in the ball about $x$ of radius
$2^{-k-m-1}$ and meets $X_{<\alpha}$ only inside $W$. This follows by
first taking an old basic neighbourhood inside $W$ in the old topology,
then shrinking once more by condition 2 and further by condition 1.

For each $\gamma$ the set
$$
H_\gamma=\{x\}\cup\bigcup_m\overline{V_{\gamma,m}}^{P}
$$
is compact by convergence of the radii to zero. Its projections are closed
and meagre, hence nowhere dense. It misses $X_{<\alpha}\setminus W$.
Apply the lemma to these fewer than c sets and this forbidden set of
points. Write $H_\gamma\subseteq D_{j(\gamma)}$ for the resulting thin
compact covers. Put
$$
N(\alpha,k)=\{x\}\cup
\bigcup_{\gamma}\ \bigcup_{m\ge j(\gamma)}V_{\gamma,m}.
$$
The old trace is open, is contained in $W$, and retains a tail of each
chosen sequence. Its closure together with $x$ is contained in
$$
\{x\}\cup\bigcup_j
\left(D_j\cap\overline B_P(x,2^{-k-j-1})\right),
$$
a compact set for the same shrinking-radius reason. The latter is thin
and misses $X_{<\alpha}\setminus W$. This gives all the conditions,
also when the family of active indices is empty.

The bases do define a topology. At an old point of a new basic set one
can shrink to an old basic set by openness of its trace, and at its new
point the bases are nested. Earlier stages remain open subspaces. The
resulting space is scattered by taking the least index in any nonempty
subset. Its topology refines the Euclidean subspace topology by condition 1.

## Perfect normality

For any closed $F$ of the refined space,
$$
(X\cap\overline F^P)\setminus F\subseteq X_{<\beta}
\quad\text{for some }\beta<\mathfrak c.
$$
Indeed choose a countable Euclidean-dense subset $A_\gamma$ of $F$ and
take $\beta$ above $\gamma$ and all the indices of its points. This is
possible since c has uncountable cofinality. Condition 3 gives the claim.

Let $U=X\setminus F$. The portion of $U$ outside $\overline F^P$ is
covered by countably many open sets whose closures miss $F$, by the
metric topology. For each remaining point $x_\xi$ of $U$ choose a
basic neighbourhood $N(\xi,k_\xi)$ such that
$K(\xi,k_\xi)\cap X\subseteq U$, using condition 2. Here $\xi<\beta$,
so each such compact set is contained in a reserved $L_{\beta,n}$.
Apply the compact covering lemma again to these chosen compact sets
with forbidden points $F\cap X_{<\beta}$, obtaining compact sets $M_m$.
Group the chosen neighbourhoods by a pair $(n,m)$ witnessing containment
of their compact closures in $L_{\beta,n}\cap M_m$. Each group has open
union whose closure in the refined space misses $F$. Indeed $M_m$ avoids
all the earlier points of $F$ and $L_{\beta,n}$ avoids all later points
including $x_\beta$.

Thus every open set is covered by countably many open sets with closures
inside it. It is consequently an Fσ, and the space is normal. For the
latter, given disjoint closed sets $F,G$, use such covers $U_n$ of the
complement of $G$ and $V_n$ of the complement of $F$. The union over $n$
of $U_n\setminus\bigcup_{m\le n}\overline{V_m}$ and its counterpart with
$U,V$ interchanged give disjoint open neighbourhoods of $F,G$.
This proves perfect normality.

## Failure of clopen separation

The construction makes $X$ dense in P and gives c points on each of its
two vertical sides. Suppose a clopen $C$ separates their traces on $X$.
Put $D=\overline C^P\cap\overline{X\setminus C}^P$. Its intersection with
$X$ is bounded in the well-order by the closed-set calculation applied
twice. Thus neither projection of $D$ can contain a nontrivial interval,
by the schedule. Both projections are compact, so their complements are
dense. It follows that $P\setminus D$ is connected. In fact all vertical
and horizontal segments whose corresponding coordinates miss the
projections form a connected dense subset, since every vertical segment
in this family crosses every horizontal one.

But the two closed sets defining $D$ cover P, and away from $D$ they
partition the complement into disjoint relatively closed sets. Both are
nonempty since the two sides have c points of $X$ each. This contradiction
rules out a clopen separator, finishing the construction after taking
the two-set quotient.

## What would remain

On this argument, a model of nonexistence would have to fail even
the stated σ-centred fragment of Martin's axiom. In particular the usual
proper forcing axiom would give examples, since it gives continuum ℵ₂
and applies to σ-centred posets. Adding a new real can break an old
counterexample without settling the existential question. Given fixed
closed sets and an old continuous Urysohn function with values 0 and 1
there, a new real strictly between 0 and 1 produces a clopen cut on the
old points, with the topology generated by the old opens. Both sides of
the cut are unions of old rational sublevel or superlevel sets. This
observation says nothing about spaces or functions built in the extension.
The unrestricted ZFC question and the consistency of nonexistence remain
unsettled here.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
