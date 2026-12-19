# Compact coherence and selection in a fan with cofinite rows

## Ranks 61 and 79

There is a compactly coherent space which is strategically $k$-Menger
but fails $k$-Rothberger. This gives both requested witnesses, since
a winning strategy gives selections for each fixed sequence of covers.

### The space

Let
$$
Y=\prod_{n\in\mathbb N}\{0,\dots,2^n-1\}
$$
with its compact product topology. Form a space $X$ consisting of one
point $p$ and the pairs $(n,y)\in\mathbb N\times Y$. Think of $Y$ as
a set of labels. Split level $n$ into the $2^n$ rows
$$
R_{n,j}=\{(n,y):y_n=j\}.
$$
A set is open when its intersection with each row is either empty or
cofinite in the row, and if it contains $p$ then for every $y$ it
contains $(n,y)$ for all sufficiently large $n$ depending on $y$.
These requirements are preserved by arbitrary unions and finite
intersections. The cofinite topologies here concern the sets of labels,
independently of the product topology used on the parameter space.

Each row is open and compact with the cofinite topology. Each column
$$
K_y=\{p\}\cup\{(n,y): n\in\mathbb N\}
$$
is a convergent sequence with its limit. Indeed its ordinary points
are isolated within the column by the rows, and $p$ can omit any
finitely many points. The tests on these compact subspaces are exactly
the stated conditions for openness. Thus $X$ is a $k_1$-space.

A compact subset lies in a union of finitely many rows and finitely
many columns. Otherwise choose points in it recursively so that no
two use the same row or the same label. The complement of the chosen
points is open, because each row and each column loses at most one
point. The chosen points are discrete by the open rows. This gives an
infinite closed discrete subspace of a compact space, a contradiction.

### A winning finite-selection strategy

Any open $U$ containing $p$ misses only finitely many entire rows.
Otherwise it would miss rows $R_{n,j_n}$ for infinitely many distinct
$n$. Choose one label taking all the prescribed values at those
coordinates. Its column would violate the condition at $p$.

Write $C(U)$ for the clopen subset of $Y$ consisting of labels avoiding
these finitely many omitted rows, that is, satisfying $y_n\ne j$ for
each $R_{n,j}$ missed entirely. In every other row $U$ omits only
finitely many points. Consequently
$$
E(U)=\{y\in C(U):K_y\not\subseteq U\}
$$
is countable.

On turn $m$ require a member of the current $k$-cover to contain $p$,
all rows of levels at most $m$, and all columns with labels on a
finite list $D_m$. This list contains the first $m$ exceptions from
each earlier selected member's enumeration of $E(U)$, taking them all
if fewer. In particular each exception occurring during the play
eventually belongs to every $D_m$.

For an arbitrary $m$-tuple of labels we can impose the extra condition
that all their columns lie in the cover member as well, since the union
of the requirements is compact. Thus the open sets $C(U)^m$, as $U$
ranges over all members meeting the original requirements at this turn,
cover $Y^m$. Choose finitely many of the corresponding members giving
a finite subcover of $Y^m$. This also works at $m=0$, using the
one-point empty power. All choices and enumerations can be fixed in
advance to define a strategy using only the history.

To test victory take finitely many rows and finitely many columns.
Go far enough that the rows are among those required and the number
of given columns is at most $m$. Among their labels, all those ever
occurring as exceptions are by then on $D_m$, increasing the turn
further if necessary. Put the remaining labels in an $m$-tuple, padding
arbitrarily. One of the selected $U$ has $C(U)$ containing the tuple's
entries. The remaining labels are never exceptions, so their columns
lie in $U$ too. This one selection contains all the specified rows and
columns, as required.

### No single selections

At turn $r\geq 0$ offer all sets of the following form. Choose one
level $n$ and a subset $A\subseteq\{0,\dots,2^n-1\}$ satisfying
$$
|A|\leq 2^{-r-2}2^n.
$$
Include $p$, every other level, and exactly the rows indexed by $A$
at level $n$. These are proper open sets since only one level is
restricted and its retained fraction is less than one. They form a
$k$-cover. For finitely many rows and columns take $n$ above the
specified rows and large enough for the bound to allow all the
values at $n$ of the given labels.

For any single choice at turn $r$, the labels whose columns it contains
form a clopen cylinder of relative size at most $2^{-r-2}$. If the
selections covered every column, compactness of $Y$ would give a finite
subcover by these cylinders. In the finite product over the coordinates
used, their union occupies at most the sum of their relative sizes,
at most $1/2$. Thus some column is missed. This rules out even the
selection principle $k$-Rothberger.

### Why this construction misses rank 873

Take one point per level with all the chosen labels distinct. The
complement $U$ of these points is a neighbourhood of $p$. Cover by
$U$ and the countably many rows. In a refinement a member covering
a chosen point must be confined to that point's row, where it is
cofinite. Every neighbourhood of $p$ meets all but finitely many
of these rows in cofinite sets, so meets infinitely many of the
refining members. There is no locally finite open refinement.

## Rank 206. A symmetrizable version

Replace the point $p$ by an additional cofinite row
$P=\{p_y:y\in Y\}$. Require the open sets to have open trace in each
row (including $P$), and for each $p_y$ in the open set require that
the tail of its own column is included. Now put
$K_y=\{p_y\}\cup\{(n,y):n\in\mathbb N\}$.

Use a symmetric distance inducing the cofinite topology on each row,
as in the [cofinite symmetrizability theorem](../../content/theorems/cofinite-implies-symmetrizable.md).
This applies also to $P$. Between distinct rows assign distance one
except for the pairs $p_y,(n,y)$, where the symmetric distance is
$1/(n+1)$. Any set containing a ball about each of its points has
open traces on every row, and at each $p_y$ it contains the indicated
tail. Conversely, at an ordinary point choose a radius small enough
within the row and less than $1/(n+1)$, so it introduces no cross-row
points. At $p_y$ choose the radius small enough both for the trace
on $P$ and for the required tail. Thus this symmetric distance
gives precisely the prescribed topology.

The row and column compactness arguments and the infinite matching
argument are unchanged, with the extra compact row $P$ included in
the finite bound. Requiring $P$ in every selected set gives the same
finite-selection strategy, because a neighbourhood of all of $P$
contains the tail of every column. The single-selection obstruction
also works, using $P$ in place of $p$ throughout. In particular the
space cannot be hemicompact, since a countable cofinal family of
compact sets would directly give a single-selection strategy. Thus
it cannot be a [$k_{\omega,1}$-space](../../content/theorems/k-omega-1-space-implies-hemicompact.md).

## Rank 570. Just one row on each level

In the split version take the cofinite topology on the whole of each
level $\{n\}\times Y$ as a single row, leaving the additional cofinite
row $P$ and the tail requirements unchanged. The same distance argument
gives symmetrizability, hence weak first countability. Again every
compact set lies in $P$ together with finitely many levels and
finitely many columns.

Fix one label $a$. At turn $m$ choose one member of the current
$k$-cover containing $P$, $K_a$, the first $m$ levels and the
columns of the first $m$ exceptions from each earlier selection.
Here a label is an exception if its column is not contained in that
selection. Each chosen open set meets every level since it contains
$K_a$, so it misses only finitely many points on each level. Hence
its exceptions form a countable set. The requirements at each turn
form a compact set by finite union, and every finite collection of
columns is eventually included in every selection. This wins the
$k$-Rothberger game.

On the other hand, given countably many compact sets, list the finitely
many labels used in a finite bound for each of them. A label outside
the resulting countable set exists since $Y$ is uncountable. Its
column is contained in none of the compact sets, since each of the
finite bounds can meet this column only on $P$ and finitely many
levels. Thus hemicompactness fails, and again so does the
$k_{\omega,1}$ property.

## Other properties of the split versions

Both split versions are $T_1$. Each is a countable union of compact
cofinite subspaces and is therefore hereditarily Lindelöf. Each is
even strategically Rothberger in the ordinary open-cover game. Assign
infinitely many turns to each row including $P$. On the first assigned
turn cover any one point of that row, then target the finitely many
uncovered points on successive assigned turns. Use arbitrary choices
if none remain. In particular the version for 206 is another witness
for 42 and 544. It also has cardinality continuum, which suffices for 575
and is below any measurable cardinal as required for 427.

Both are metacompact. Take finitely many members of the given cover to
cover $P$. Within each ordinary row restrict the cover to that open
compact row and take finitely many restricted members covering the row.
This gives a point-finite open refinement. Neither version is countably
paracompact, by the same matching used in the unsplit case. A neighbourhood
of an individual $p_y$ contains all but finitely many points of $P$.
If such a neighbourhood missed infinitely many whole rows, prescribe
a missed value at infinitely many levels while leaving infinitely many
levels free. There are then uncountably many columns violating the tail
condition, whereas the neighbourhood could omit only finitely many
points of $P$. For the version with one row per level every column
already meets every level.

The spaces are weakly first countable by symmetrizability, so are
sequential, hence $k_2$ and $k_1$. They cannot be Markov $k$-Menger,
since that would imply [hemicompactness](../../content/theorems/k1-markov-k-menger-hemicompact.md).
This also supplies 148, 303 and 606 with the one-row version.

## Ranks 192, 524 and 783. A single point over Baire space

Let $D=\mathbb N^{\mathbb N}$ with its usual metric topology for the
purpose of defining the following space. In $X=D\cup\{p\}$ isolate
the points of $D$ and give $p$ the neighbourhoods whose complements
are closed discrete subsets of the original Baire space. These form
a topology since subsets and finite unions of closed discrete sets
are closed discrete. Every such omitted set is countable by second
countability of Baire space. The result is $T_1$ and has a clopen
base. It is ultraparacompact by taking one cover member at $p$ and
the remaining isolated singletons. It is strategically Rothberger
by choosing a member at $p$ on the first turn and enumerating the
missed points on subsequent turns.

A subset $A$ of $D$ has $p$ in its closure exactly when $A$ is not
closed discrete in ordinary Baire space. In that case choose distinct
points of $A$ converging to an accumulation point in the metric
topology. Their range has compact closure there, so each closed
discrete set meets only finitely many terms. The sequence therefore
converges to $p$ in $X$. This proves the Fréchet property, giving
countable tightness, sequentiality and compact coherence.

A subset $B\subseteq X$ can be covered by finitely many members of
every open cover exactly when the trace $B\cap D$ is relatively
compact in the original Baire space. Indeed, if its closure is compact,
a member at $p$ leaves only finitely many points of $B$ uncovered.
If its closure is noncompact, some coordinate projection is infinite,
since otherwise the closure would be a closed subset of a compact
product of finite sets. Choosing points with distinct values in that
coordinate gives an infinite closed discrete set in $B\cap D$. Its
complement and the isolated singletons form an open cover with no
finite subfamily covering $B$. In particular $A\cup\{p\}$ is compact
exactly when $A\subseteq D$ has compact closure in Baire space.

No countably many such bounded sets cover $X$. Choose a function
whose value at coordinate $n$ avoids the finitely many values at
that coordinate on the $n$th set. Thus $X$ fails $\sigma$-relative
compactness, in particular $\sigma$-compactness and Markov Menger.

## Rank 873 with an additional hypothesis

The general countably paracompact case remains unresolved in these
arguments. A stronger finite-choice game hypothesis would suffice
by the [strategic version](../../content/theorems/countably-paracompact-strategic-k-menger-strategic-k-rothberger.md).
An independent sufficient hypothesis on the space is Čech completeness,
in which case even countable paracompactness can be dropped.

Suppose $X$ is Čech complete and $k$-Menger. For each $x$ there
is a compact $C$ containing $x$ and a decreasing countable outer
base of open sets $W_n$ for $C$. Indeed, embed $X$ in a compact
Hausdorff space as the intersection of open sets $G_n$. Choose open
neighbourhoods $V_n$ of $x$ in the compactification with
$\overline{V_n}\subseteq G_n$ and $\overline{V_{n+1}}\subseteq V_n$.
Put $C=\bigcap_n\overline{V_n}$ and $W_n=V_n\cap X$. For any open
set $O$ of the compactification containing $C$, the compact sets
$\overline{V_n}\setminus O$ decrease to the empty set. Thus every
open neighbourhood of $C$ in $X$ contains all sufficiently late $W_n$.

By the [compact bound lemma](../../content/theorems/compact-bound-eventual-k-menger.md)
some $W_n$ is contained in a compact set. This is a compact neighbourhood
of $x$. The space is Lindelöf by $k$-Menger, so countably many such
neighbourhoods cover by their interiors. Increasing finite unions
of these compact neighbourhoods witness hemicompactness, and choosing
a cover member containing the corresponding union at each turn gives
$k$-Rothberger.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
