# Real functions from disjoint countable cuts

This informal argument continues the
[countable avoidance argument](two-core-avoidance.md). Let $X$ be a
nontrivial connected Polish space. Call it a candidate if it is
biconnected and has no dispersion point. Consider all continuous functions
$f:X\to[0,1]$ such that
$$
\{t:f^{-1}(t)\text{ is uncountable}\}\text{ is countable}.
$$
Write $x\equiv y$ if every such function takes equal values at $x,y$.
This is a closed equivalence relation.

* There is a set of size at most $\aleph_1$ meeting every countable
  closed cut separating any two equivalent points. Inequivalent points
  admit continuum many pairwise disjoint countable closed cuts between
  them. Thus when $2^{\aleph_0}>\aleph_1$ this is an exact characterization
  by the number of disjoint cuts.
* In ZFC the relation can be represented by countably many functions
  $h_n$ of the indicated kind with **pairwise disjoint closed sets**
  $S_n$ outside which the respective functions are locally constant.
  The sets can avoid any prescribed countable set. Each $S_n$ is a
  countable union of compact Cantor sets. At each point at most one
  coordinate is nondyadic. Every inequivalent pair takes values $0,1$
  in some coordinate, in one order or the other.
* In a candidate with two closed countable dispersion sets, either
  one class contains a closed candidate, or after at most one puncture
  every nondegenerate connected subset maps onto $[0,1]$ in at least
  one coordinate. The latter gives continuum many pairwise disjoint
  countable dispersion sets simultaneously avoiding the two originals.

The empty list of coordinates is allowed for the universal relation.
The size bound in the first assertion alone gives no restriction under
the continuum hypothesis. The representation uses no such hypothesis.

## From more than $\aleph_1$ cuts to a continuous family

A cut has two disjoint nonempty open sides $U,V$ with countable
remainder $S$. We count cuts as disjoint when their remainders are
disjoint. If more than $\aleph_1$ disjoint cuts separate $x,y$, orient
each toward $x$ first. Thinning, fix a basic open about each point
included in the corresponding side of every cut. Use codes listing
basic opens for both sides, requiring the two fixed opens to be listed.
Along with each code record a sequence $(d_j)$ enumerating $S$,
allowing repetitions. The remainder is nonempty by connectedness.

We need a perfect family in which no extra points appear in the
remainders. Here are details of the rank argument giving this step.
Use a complete metric and a countable base of balls with centres in
a countable dense set and positive rational radii. Fix for each base
open a countable cover by closed balls contained in it. Disjointness of
the listed sides and exclusion of all the $d_j$ from them are closed
conditions on codes and sequences. Form a tree of finite lists of
nonempty basic balls with the following tests at position $k\ge1$.

1. The closed ball has diameter at most $2^{-k}$ and, after the first
   position, lies in the preceding open ball.
2. For every open selected among the first $k$ bits of either list,
   it misses the first $k$ closed balls of that open's fixed cover.
3. The first $k$ points $d_j$ are outside the closed ball.

Membership of any fixed finite list is open in the parameters. The
ball inclusions and disjointness tests are fixed relations between
base elements, and only finitely many bits and open point conditions
are needed. An infinite branch yields an unlisted point of the
remainder by completeness, since the closed balls in test 2 cover
each selected open eventually in the sense that every ball is tested
from some stage on. Conversely a missing point avoids a finite closed
union at each step, so a branch of shrinking balls about it can always
be chosen.

Each original tree is well founded and has a countable ordinal rank,
using $\rho(s)=\sup\{\rho(t)+1:t\text{ is a child of }s\}$.
Uncountably many of the original codes have ranks
bounded by one countable ordinal $\alpha$, since there were more
than $\aleph_1$ codes. Record a label in the discrete countable set
$\alpha+1$ at every possible node, requiring strict decrease along
every actual tree edge. These are closed conditions since a violation
is open. All the retained codes admit labels. In the resulting closed
subspace of a Polish product, every point still codes an exact
enumeration, since the labels preclude a branch.

In this space discard from the retained family the union of all basic
open sets containing only countably many of its members. This costs
only countably many members. Recursively split neighbourhoods into
two smaller ones with disjoint closures about distinct remaining
members, with closures inside the parent and diameters tending to
zero in a complete metric. At depth $k$ require also that the first
$k$ point coordinates in any child closure miss the first $k$ point
coordinates in every other child closure at that depth. These finitely
many inequalities are open conditions satisfied at the chosen centres
by disjointness of the original remainders. Each child still contains
uncountably many available centres.

The limits give a continuous family indexed by $p\in 2^{\mathbb N}$
with disjoint remainders $S_p=\{d_j(p):j\in\mathbb N\}$. The functions
$d_j$ are continuous and the two side relations are open in
$2^{\mathbb N}\times X$.

## Averaging the sides

We thin this Cantor family so that the average of the first-side
indicators has countable fibres at all nondyadic values. Order the
parameters lexicographically. For fixed $j$ colour an ordered pair
$p<q$ by the two bits
$$
1_{U_q}(d_j(p)),\qquad 1_{U_p}(d_j(q)).
$$
The colour is locally constant off the diagonal by disjointness of
remainders and openness of both side relations.

On any Cantor subset a locally constant finite colouring of increasing
pairs is constant on pairs from a further Cantor subset. Indeed, for
one colour, if some nonempty relatively open region omits it, restrict
there to a Cantor subset and use induction on the number of colours.
Otherwise every open region has a pair of that colour. Split recursively
about such a pair into ordered clopen pieces of shrinking diameter with
all cross pairs of that colour. The limits give the required set.

At step $j$ apply this argument inside each current Cantor piece for
colouring $j$, then split the result into two ordered Cantor pieces
of small diameter. Reindex the limits by binary paths. Thus for each
$j$ the comparison is homogeneous within each cylinder at depth $j$.
Use fair coin measure $\mu$ on these paths and put
$$
h(z)=\mu\{q:z\in U_q\}.
$$
For fixed $z$ at most one parameter has $z\in S_q$. At all other
parameters membership is locally constant in $z$. Bounded convergence
gives continuity of $h$, and the original anchors give values $1,0$.

Off the union of the remainders the first-side parameters are clopen,
so the value is dyadic. At $z=d_j(p)$, take the depth $j$ cylinder
containing $p$. Outside that cylinder the contribution is again dyadic.
Inside, the bit is constant on each of the two sides of $p$. Thus
the value is dyadic or of the form
$$
r\pm b(p),\qquad b(p)=\sum_{k\ge0}p(k)2^{-k-1},
$$
where $r$ is dyadic. Indeed the measure to the left of $p$ is $b(p)$
by summing the cylinders of first difference. For a fixed nondyadic
value only countably many paths can occur, since $b$ is at most
two-to-one. Each corresponding remainder is countable. This proves
$x\not\equiv y$.

For the uniform size bound, for each pair of basic opens for which
there do not exist more than $\aleph_1$ disjoint cuts putting them on
opposite sides, take a maximal disjoint family of such cuts. Pool all
their remainders. This uses at most $\aleph_1$ points and meets every
cut splitting equivalent points, by using basic opens inside its
sides about those points. In the other direction, a function distinguishing
two points gives continuum many disjoint countable levels strictly
between their values, each a cut by connectedness.

## Simultaneous coordinates

Take a countable cover of the open set of inequivalent ordered pairs
in $X^2$ by rectangles of the form
$$
\{f_n<a_n\}\times\{f_n>b_n\},\qquad a_n<b_n,
$$
using the functions in the definition and second countability.
Use only nonempty rectangles and repeat each infinitely often.
In each interval $(a_n,b_n)$ choose a Cantor set of levels avoiding
the exceptional values and the image of the prescribed countable
set. This is possible by splitting closed intervals recursively while
omitting successive forbidden points.

On each Cantor set the nonempty countable fibres have a Borel enumeration
by the [Luzin–Novikov theorem, Theorem 13.6 in Tserunyan's notes](https://sites.math.rutgers.edu/~ds2005/Anush%20DST%20lecture%20notes.pdf#page=49).
Indeed the incidence relation $f_n(z)=t$ is closed, and one can fill
gaps in the partial Borel functions by the first defined value.
Restrict to a further Cantor set on which every enumerating function
is continuous. For each inverse image of a basic open under each
function, remove a meagre set outside which it agrees with an open
set, using the Baire property of Borel sets. Cover the discarded sets
by a meagre $F_\sigma$. A Cantor set in the remaining dense
$G_\delta$ subset is obtained by successive splitting
inside the dense open conditions.

Now shrink all these Cantor sets simultaneously to $P_n$ so that
$S_n=f_n^{-1}(P_n)$ are pairwise disjoint. At stage $k$ split the
current pieces in the first $k$ families in two, introducing each
family when first reached. Choose the finitely many distinct centres
so that their entire fibres are disjoint. A previously chosen countable
fibre rules out only countably many levels in another family. Shrink
about the centres so the first $k$ enumerated points stay distinct
across different pieces, using continuity as in the earlier construction.
The limits have the desired disjointness. Each $S_n$ is closed and
is covered by the compact Cantor images of the enumerating functions,
which are injective because their input level is recovered by $f_n$.

Use ordered binary splitting on $P_n$ and let $h_n(z)$ be the fair
coin mass of levels strictly below $f_n(z)$ in $P_n$. This distribution
function is continuous because the measure has no atoms. In a gap
it is constant and dyadic since the corresponding initial segment
is clopen. A nondyadic value corresponds to one binary path and hence
one countable fibre of $f_n$. Thus each $h_n$ belongs to the original
family and has the required values on its rectangle. In particular
$H=(h_n)_n$ has exactly the stated classes as fibres.

There is a useful extra constraint on the image. On $S_n$ all other
coordinates are locally constant and still distinguish any two
inequivalent points by repetition of the rectangles. Consequently
the $H$-image of each compact chart in $S_n$ is zero-dimensional.
Dropping coordinate $n$ there gives a continuous injection of that
compact image into a product of countable dyadic sets, hence a
homeomorphism onto its image. Every point of $H(X)$ outside these
countably many compact zero-dimensional images has only dyadic
coordinates. This does not imply that the full image is zero-dimensional.

There is also a neighbourhood conclusion for **every** class, even an
uncountable one. For $a\in H(X)$ use the function
$$
g_a(x)=\sup_n 2^{-n}|h_n(x)-a_n|.
$$
This is continuous by uniform approximation by finite maxima and its
zero set is precisely the class over $a$. At positive values the
supremum is attained. Outside the countable set of radii of the form
$2^{-n}|d-a_n|$ for dyadic $d$, the sphere of radius $r>0$ therefore
has countable preimage. Even the whole sphere preimage lies in a
finite union of the $S_n$, since $2^{-n}\ge r$ is necessary. These
balls form a neighbourhood base in the image with its product
topology. No assertion that $H$ is a quotient map is needed.

## Applying the representation

Let $X$ now be a candidate. Distinct classes have neighbourhoods with
disjoint closures and countable boundaries by using two distinct
nondyadic thresholds in a distinguishing coordinate. Hence the
[first derivative](two-core-rank.md), if nonempty, lies in a single
class. If a class contains a nondegenerate connected subset without a
dispersion point, its closure there gives a closed candidate. Every
other class is totally disconnected by biconnectedness.

Otherwise at most one class has a nondegenerate component, and at most
one such component exists there. Delete its dispersion point if needed.
Now every nondegenerate connected subset contains an inequivalent pair,
so its image under some $h_n$ contains both endpoints and hence the
whole interval. For each nondyadic $t\in(0,1)$ the set
$$
\bigcup_n h_n^{-1}(t)
$$
therefore disperses the punctured space after restriction to it.
These countable sets are pairwise disjoint even across coordinates
since $h_n^{-1}(t)\subseteq S_n$. The prescribed countable set may
include both original closed dispersion sets. Each individual level
in the original candidate is closed countable and infinite by finite
removal. The unions need not be closed.

In a widely connected candidate any nonconstant coordinate already
suffices alone, since each nondegenerate connected set is dense and
its interval image contains every interior value. In that case either
there is a transversal of size at most $\aleph_1$ for all countable
closed separators or there are continuum many disjoint closed countable
dispersion sets of this level form. The alternatives can overlap.

The argument does not split a transversal into two sets meeting all
countable separators, nor exclude the displayed real-function
configuration. It gives no impossibility proof or example yet.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
