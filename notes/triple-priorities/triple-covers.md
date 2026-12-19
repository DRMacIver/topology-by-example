# Covering examples

The following are informal witness arguments. For each space all covering
properties use open refinements, without separation assumptions. The precise
definitions are those of the individual property files and the cover
predicates in `TopologyByExample.Theorems.Refinements`. The reference index
was searched for star-finite refinements, strong paracompactness, meta-Lindelöf
spaces and metacompactness. It points to regularity or normality assumptions
in classical implication results, and to examples of spaces built from
partial coordinate constraints. No claim of novelty is intended.

## Outcomes

The following are candidate witnesses, using the ranks of the original
list. There are impossibility arguments for 157, 203, 307, 338, 346,
375, 395, 399, 437, 471, 608, 614, 630, 679, 694, 952, 956 and 985.

* The countable fan of fences handles 1 and 691.
* The odd-support subspace of Bing's Example H handles 23, 98, 233,
  245, 712, 725 and 945.
* The upper set space of finite nonempty subsets of the reals handles
  134, 197, 226, 441 and 450.
* The constructions using finite sets of tests handle 10, 37, 220,
  517, 648 and 953.
* The branching fan of fences handles 17, 107, 161, 199, 285, 289, 358,
  406, 481, 535, 576, 607, 652, 689, 715, 718, 731, 886, 919, 987 and 996.
* The closed extension of the countably branching fan handles the
  preceding list except 17, 107 and 481. It also handles 139, 150,
  330, 380, 407, 462, 560, 740, 820, 851, 903 and 951.
* Products and subspaces involving the rationals handle 19, 76, 179,
  231, 256, 332, 788 and 922.
* The remaining variations handle 278, 528, 619, 643, 693, 714, 776 and 885.
* The Fortissimo sum and related examples handle 13, 26, 33, 48, 56,
  123, 130, 195, 247, 271, 325, 385, 506, 578, 579, 692, 905 and 916.
* Countable deletions and compact-cover variations handle 24, 85, 91,
  100, 137, 205, 221, 240, 246, 290, 310, 359, 378, 427, 566, 575,
  686 and 840.
* The layers over a compact space without convergent sequences handle
  268, 309, 436, 468, 603, 647, 706, 757, 850 and 897.
* The varying-height construction handles 110, 386, 558, 823 and 824.
* Ordinal layers and two directions of convergence handle 83, 148, 303
  and 606.
* Countable deletions within compact rows handle 42, 544 and 841.
* Replacing the origin of the interval handles 151, 219, 446, 509,
  626, 723, 769 and 976. Adding germs of intervals handles 910.
* Clopen refinements and the chain below a fan handle 58, 71, 253 and 494.
* Countably many rows of choices handle 430 and 745.
* Private convergent sequences and shared limits handle 35, 60, 86,
  101, 155, 237, 241, 429 and 979.
* Compact rows with strips handle 84 and 250. The compact graph with
  added points handles 277, 292 and 594.
* Products handle 164, 713 and 748. Symmetric distances handle 789 and 852.
* The cone over the example for 58 handles 534, 636, 807 and 929.

## 203 and 956. Collectionwise separation

A normal Lindelöf space is collectionwise normal. A discrete family
of closed sets is countable because the open neighbourhoods meeting
at most one member have a countable subcover. For each member take
an open neighbourhood whose closure misses all the others by normality,
since any subfamily has closed union. Enumerate the family and remove
from each neighbourhood the closures of the finitely many earlier ones.
The results still contain the respective closed sets and are disjoint.

An ultranormal space with open components is strongly collectionwise
normal. In fact the equivalence relation of belonging to the same
component is a neighbourhood of the diagonal, is transitive and lies
inside every other neighbourhood of the diagonal. For the last assertion,
two points in a component must have intersecting closures, since otherwise
a clopen separator would disconnect that component. Any neighbourhood of
a point in both closures contains both original points. Locally injectively
path connected spaces have open components.

## 151, 219, 446, 509, 626, 723, 769 and 976. A chain of origins

In the compact interval $K=[0,1]$, replace the origin $o$ by points
$p_n$ for $n\in\mathbb N$. Keep the original open sets away from $o$.
Basic neighbourhoods of $p_n$ consist of $p_0,\ldots,p_n$ together
with a punctured open ball around $o$. Write $q$ for the map collapsing
the chain to $o$. Each section choosing one origin embeds $K$. Every
closed set either meets the chain in a nonempty final segment, or misses
the chain and a whole punctured neighbourhood of $o$. In either case
its image is closed, by restriction to a suitable section. Disjoint
closed sets have disjoint images since nonempty final segments meet.
Thus normality follows by taking preimages of open separators.
The space is second countable, hence Lindelöf and ccc, and therefore
collectionwise normal by the preceding argument.

The sections cover the space and intersect pairwise. This gives path
connectedness and also $\sigma$-connectedness, by the theorem on countable
closed partitions of compact connected Hausdorff spaces applied on each
section. A continuous real-valued function must be constant along the
chain, so is bounded by its values on a single section. For weak infinite
dimensionality, take the images of the first two closed pairs. In $K$
separate the first pair by a finite boundary and the second by another
finite boundary disjoint from it. Indeed, cover one closed set by finitely
many balls whose closures avoid the other, choosing radii to avoid any
specified finite set on the boundaries. Pull back these partitions and
arbitrary partitions for the remaining pairs.

Define a diagonal neighbourhood $R$ by taking the union of the squares
of the basic neighbourhoods at $p_n$ with radii $1/(n+1)$, together
with the square of the complement of the chain. Every diagonal
neighbourhood $S$ contains $(p_0,p_n)$ for every $n$, and contains
$(x,p_0)$ for some $x$ outside the chain. But $(x,p_n)$ is outside
$R$ for sufficiently large $n$. Thus there is no square root.

For 446 use a circle as $K$ instead. The same partition and diagonal
arguments work. The section choosing $p_0$ is a homotopy inverse of $q$.
Writing $r$ for the retraction onto that section, $U\subseteq r^{-1}(U)$
for every open $U$. The homotopy taking the identity at time zero and
$r$ at every positive time is therefore continuous. Hence the rational
homology and Euler characteristic are those of the circle.

For 723 replace the punctured interval by countably many clopen copies
of the rationals. Use tails of whole copies in place of punctured balls.
The same diagonal argument applies with the $n$th tail at $p_n$. Of two
disjoint closed sets, at least one misses the chain and is confined to
finitely many copies. Separate there by clopens using ultranormality of
the rationals. This gives ultranormality and therefore weak infinite
dimensionality. Every nonempty open set contains a nonempty open part
of some copy. A compact set has compact intersection with that clopen
copy, hence cannot contain such an open set.

## 910. An interval with one-sided germs

Take a central copy of $[0,1]$, adjoining $x^+$ at each $x<1$ and $x^-$
at each $x>0$. Let $p$ forget the decoration. A central point has basic
neighbourhoods $p^{-1}(U)$ for ordinary open neighbourhoods $U$.
A neighbourhood base at $x^+$ consists of
$\{x^+\}\cup p^{-1}((x,b))$ for $b>x$, and similarly to the left at
$x^-$. The central interval is compact, and an open cover covering it
already covers every point. Every closed subset contains the central
point under each of its germs. Thus disjoint closed sets have disjoint
compact images and pullbacks of separators prove normality. More
directly, for a diagonal neighbourhood choose at each central point
a basic neighbourhood whose square is contained in it. A Lebesgue
number for the resulting interval cover shows that pairs with projected
distance less than half that number give a square root.

The sets $\{a^+\}\cup p^{-1}((a,b))\cup\{b^-\}$ are compact open
for $0\leq a<b\leq 1$. Indeed, the central section on $(a,b)$ extended
at the endpoints by the indicated germs is a continuous image of $[a,b]$,
and any open cover of this image covers the displayed set. At 0 or 1
one may use the whole endpoint fibre in place of its germ by taking
the corresponding central endpoint in the section. These sets form a
basis. A clopen set separating the closed central endpoints would
disconnect the central interval, so the space is not ultranormal.

## 58 and 253. Clopen refinements of countable covers

Let $D$ have cardinality $\mathfrak c$ and let $\kappa=2^{\mathfrak c}$.
Take a disjoint set $R$ of size $\mathfrak c$ with functions
$f_\alpha:R\to\mathbb N$ for $\alpha<\kappa$ realising every prescribed
finite pattern. Explicitly, index by subsets of $D$ and take $R$ to
consist of pairs $(s,g)$ with $s\subseteq D$ finite and
$g:\mathcal P(s)\to\mathbb N$. The coordinate associated with $A$
has value $g(A\cap s)$. Choose $s$ distinguishing the finitely many
subsets involved, then choose $g$.

Give $X=D\sqcup R$ the initial topology whose nonempty opens are all
the sets containing $R$. List all sequences of subsets of $X$ along
$\kappa$, repeating each cofinally often. At stage $\alpha$, if the
listed sequence $(U_i)$ is an open cover in the topology constructed
so far, partition $X$ into sets $C_{\alpha,i}\subseteq U_i$ as follows.
A point $r\in R$ goes to $C_{\alpha,f_\alpha(r)}$ whenever that choice
is allowed, and any remaining point goes to the first allowed piece.
Adjoin all the pieces as open sets. At limit stages take the topology
generated by the earlier opens.

At stage $\alpha$, every nonempty open set contains a point of $R$
realising any given finite pattern from coordinates $\geq\alpha$.
This holds initially, and at limits because a nonempty open set
contains a nonempty earlier one. In the successor step, if an old
open $W$ meets $C_{\alpha,i}$, apply the induction hypothesis on
$W\cap U_i$ with $f_\alpha=i$ added to the pattern. In particular,
if $W$ is a nonempty old open contained in $U_i$, then
$W\cap C_{\alpha,i}$ is nonempty.

Every nonempty final open contains a nonempty basic open with the
following extra property. Write the basic open as an initial open
intersected with finitely many pieces, in increasing order of stages.
Just before each piece $C_{\alpha,i}$ the preceding intersection is
already contained in the corresponding $U_i$. To see this, induct on
the stage. At a successor, in an open $W\cap C_{\alpha,i}$ refine
$W\cap U_i$ by induction, and append the indicated piece. The previous
paragraph ensures nonemptiness.

Two such basic opens intersect whenever they prescribe matching
piece indices at their common stages. Indeed the initial opens
intersect, and as we add stages in order, the currently nonempty
intersection lies in the open set allowing the next prescribed piece.
The preceding induction thus keeps it nonempty. The finite
$\Delta$-system lemma, followed by thinning on the countably many
possibilities for indices on the root, now yields ccc. Consequently
the space is weakly Lindelöf.

Every countable final open cover is already open at a bounded stage.
For each of its members at most $\mathfrak c$ basic opens suffice,
and $\operatorname{cf}(\kappa)>\mathfrak c$ by König's theorem.
A later occurrence on the list produces a disjoint open refinement,
which is locally finite since it covers. This proves countable
paracompactness. The set $D$ remains closed discrete throughout.

## 71 and 494. A chain below the tips of a fan

Take an uncountable set of pairwise distinct points $d_i$ with
corresponding tips $t_i$ and a disjoint infinite descending chain
$c_0>c_1>\cdots$. Use the Alexandrov topology of upsets, imposing
$d_i<t_i$ and $c_n<t_i$ for all $i,n$, with no further comparabilities.
The $d_i$ form an uncountable closed discrete set and are the only
closed points. Every closed discrete set therefore expands to disjoint
open pairs $\{d_i,t_i\}$. A cover member containing $c_0$ contains
all the tips, hence is dense. Every real-valued continuous function
is constant since it is constant on comparable points.

## 608. Point stars in P-spaces

In a subparacompact P-space take a sequence of open refinements
attaining order one at each point at some stage. At every point $x$
intersect one chosen neighbourhood from each refinement to obtain
an open neighbourhood $W_x$. For any $y$, take a stage at which it
belongs to a unique member $V$. Every $W_x$ containing $y$ lies in
$V$. Thus the $W_x$ form a point-star refinement, giving full
$\mathrm T_4$ and therefore collectionwise Hausdorffness.

One can even obtain a disjoint open refinement. Starting with the
given cover, iterate point-star refinement. Declare two points
equivalent if at every stage they lie together in some member.
Transitivity at stage $n$ follows by the point-star condition at
stage $n+1$. Each class is open as a countable intersection of
open stars, and is contained in a member of the initial cover by
the first refinement.

## 430 and 745. Countably many rows of independent choices

Let $D$ have cardinality $\aleph_1$ and write $C=\mathbb N^D$.
Adjoin isolated points in rows $R_n=\{n\}\times\mathbb N^C\times L$
for an auxiliary set $L$ of cardinality $\aleph_2$. A basic
neighbourhood of $p\in D$ contains $p$ and the points $(n,f,\ell)$
with $n\geq k$ and $f(c)=c(p)$ for all $c$ in some finite subset
of $C$, allowing deletion of countably many isolated points.

Every countable subset of the isolated points is closed discrete.
The same holds for $D$ itself, omitting the countability restriction.
Thus the space is anticompact. Each row of singletons is locally
finite because the points of $D$ can omit that row. The layer of
singletons of $D$ is locally finite too, so all singletons constitute
a $\sigma$-locally finite $k$-network.

For a countable open cover $(U_i)$, choose $c(p)$ with $p\in U_{c(p)}$
for each $p\in D$. Partition the space into clopen sets $A_i$ prescribed
by $c(p)=i$ on $D$ and $f(c)=i$ on the rows. Take $A_i\cap U_i$ and
all remaining isolated singletons for a disjoint open refinement.

The cover by the neighbourhoods of single points of $D$ with no
restrictions on the rows has no point-countable open refinement.
Choose a basic neighbourhood at each $p$ subordinate to a proposed
refinement. These choices belong to distinct refining members. Thin
to uncountably many $p$ with common threshold $k$, finite coordinate
sets forming a $\Delta$-system, and common prescriptions on its root.
The demands extend to a single $f$. In row $k$ take $\ell$ avoiding
all the deleted points, possible by the choice of $L$. This point
belongs to uncountably many refining members.

## 35, 155 and 237. Private convergent sequences over a cofinite space

Start with an uncountable cofinite space $D$. Attach to each $d\in D$
a private countably infinite set $P_d$ of isolated points. Write
$A_d=\{d\}\cup P_d$. A basic neighbourhood at $d$ is obtained by
omitting finitely many entire $A_e$ with $e\ne d$ and finitely many
isolated points. The complement of $A_e$ is regular open. Indeed its
closure contains none of $P_e$, so $e$ is outside the interior of that
closure. The isolated singletons are clopen. Thus the space is
semi-Hausdorff.

A neighbourhood of any centre leaves at most finitely many compact
convergent sequences and finitely many isolated points to be covered,
so the space is compact. Basic neighbourhoods are compact by the same
argument. For Rothberger, use the first cover to take a neighbourhood
of one centre, leaving only countably many points. Any zero-dimensional
subspace meets $D$ in at most finitely many points since an infinite
cofinite space is connected and $T_1$. Thus countably many cannot cover.
Deleting countably many points leaves an uncountable connected subset
of $D$, proving the assertion on dispersion.

For 155 partition $D$ into infinite sets $B,C$ and declare the complement
of $B$ open as well. Basic neighbourhoods at $C$ can now omit all of
$B$ while retaining the corresponding isolated points. The preceding
regular-open separators still work. But any neighbourhood at a member
of $C$ contains all but finitely many whole sets $P_b$, $b\in B$.
Its closure contains those centres $b$ too, so the interior of its
closure contains all but finitely many of $B$. This disproves
semiregularity.

In any subspace meeting $B$, choose from a given open cover one
neighbourhood of such a point. Otherwise start at a point of $C$ if
there is one. Only finitely many centres are still uncovered, so
finitely many more choices cover them. The uncovered isolated points
form a locally finite family of singletons in the subspace, since
each centre has a chosen neighbourhood missing all those points.
If no centres occur the subspace is discrete. This proves hereditary
paracompactness.

## 60, 86, 101, 241, 429 and 979. Many limits of a common discrete space

Use another isolated set $R$, uncountable, and countably many centres
$d_i$, each again with a private countably infinite set $P_i$ of
isolated points. Basic neighbourhoods of $d_i$ are the cofinite subsets
of $K_i=\{d_i\}\cup P_i\cup R$ containing $d_i$. Each $K_i$ is regular
open because at a different centre $d_j$ the private points $P_j$ lie
outside its closure. The isolated points have clopen singletons. These
facts give semi-Hausdorffness.

The $K_i$ are compact Hausdorff subspaces detecting openness by the
definition of the neighbourhoods. Hence the space is $k_3$ and
$\sigma$-compact. A compact subset meets only finitely many
$\{d_i\}\cup P_i$, since otherwise selecting one point per such arm
would give an infinite closed discrete subset of that compact set.
The increasing finite unions of the $K_i$ thus witness hemicompactness.
In the $k$-game choose one member covering the corresponding finite
union at each turn for a Markov win.

Against a sequence of open refinements of the cover by the $K_i$,
take a refining member at each centre in each refinement. At each
stage these are distinct for distinct centres. The chosen sets miss
only countably many points of $R$ altogether, so some point has
infinite order at every stage. This gives failure of submetacompactness.

For 60 take just two centres. The space is then compact, while the
same argument still gives failure of subparacompactness. Both variants
are $\omega$-Rothberger. To see this, at each turn require the chosen
set to contain the first centre, so it misses only finitely many
points of $R$. In addition require successively every finite list of
centres, private points and points missed from $R$ at previous turns.
For precision, enumerate finite requirements at the start using the
centres, the private points and formal symbols $(n,k)$ for the $k$th
missed point at turn $n$. Repeat every requirement infinitely often
and ignore symbols still undefined. Every finite set is eventually
covered in one selection because points of $R$ never missed need no
requirement. Ordinary Rothberger follows as well.

## 84 and 250. Compact rows with narrow deleted strips

Take disjoint open compact rows $R_n=[0,1]\times(\mathbb N\cup\{\infty\})$
for positive integers $n$, with the one-point compactification in the
second factor. Adjoin a point $z$. A basic neighbourhood of $z$
consists of $z$ and, in each row $n$ beyond some threshold, the part
$V_n\times\mathbb N$, with $V_n$ open of measure greater than $1-c/n$
for some positive constant $c$ common to those rows. Intersections
are allowed since constants can be added. The rows are clopen. For
a neighbourhood assignment first take $z$, then in each compact row
choose finitely many points from the closed uncovered remainder whose
assigned neighbourhoods cover it. The selected set is locally finite,
hence closed discrete in this $T_1$ space. Thus it is a D-space.

Any closed discrete set meets each row in finitely many points.
Expand these to pairwise disjoint open neighbourhoods in the row
with the closures of their horizontal projections having total measure
less than $1/n$. Their complements in the horizontal coordinate supply
an open expansion of $z$ disjoint from all the chosen neighbourhoods
if needed. This proves collectionwise Hausdorffness.

The closed union of the levels $[0,1]\times\{\infty\}$ cannot be
separated from $z$. An open neighbourhood of any whole such level
contains $[0,1]\times\{m\}$ for every sufficiently large $m$, by
compactness. Thus normality fails. Also cover by the rows and the
neighbourhood of $z$ consisting of $z$ and all finite levels. In any
open refinement, the members meeting the infinite level of row $n$
are confined to that row. Their union contains every sufficiently
late finite level of that row, so each neighbourhood at $z$ meets
refining members from infinitely many rows. This disproves countable
paracompactness.

## 277, 292 and 594. A compact graph with a countable family of added points

Let $Y$ be the irrational points in $[0,1]$, and write $h:Y\to[0,1]$
for the inclusion. Put $Y^*=Y\cup\{\infty\}$ with $Y$ open and with
complements of compact subsets of $Y$ as basic neighbourhoods at
infinity. In $Y^*\times[0,1]$ take
$$
K=\{(y,h(y)):y\in Y\}\cup(\{\infty\}\times[0,1]).
$$
This is closed, hence compact. Identify the graph with $Y$ and call
the interval over infinity the boundary. Let $K$ be open in a larger
space $X$ obtained by adjoining a countable closed discrete set
$D=\{d_n:n\in\mathbb N\}$.
To define neighbourhoods at these points, use a countably branching
tree of closed subspaces $Y_s$ of $Y$, each homeomorphic to $Y$, with
$Y$ as root. Children of a cell are pairwise disjoint and nowhere
dense in that cell. Give each child a natural number as label, ensuring
that inside each nonempty relatively open part of each cell there
is a whole child of each label. This is possible by enumerating
pairs of basic open sets and labels, taking the children successively
away from the finitely many already chosen. In a copy of Baire space
a closed nowhere dense copy of Baire space exists inside every basic
cylinder, by fixing infinitely many further coordinates and leaving
infinitely many free.

A cell is allowed for $n$ if its finite path from the root uses no
edge labelled $n$ (use the label of the child for each edge).
A basic neighbourhood of $d_n$ consists of $d_n$ and an open subset
of $Y$ meeting every allowed cell in a relatively dense open set.
The root is always allowed. Finite intersections preserve the condition,
and singletons can be omitted, giving a $T_1$ topology. A cell whose
last edge is labelled $n$ can be omitted at $d_n$, since it meets
any allowed cell either in the empty set or in a closed nowhere dense
subset.
The space is $\sigma$-compact. The countable open cover consisting
of $K$ and the sets $Y\cup\{d_n\}$ has no sequence of open refinements
attaining finite order everywhere. At each stage pick a member at
each $d_n$. These are distinct at the same stage, and the Baire
property of $Y$ gives a common point in all of them over all stages.

Each compact subset of $Y$ is closed in $X$, as it is closed in $K$
and meets each cell in a compact, hence relatively nowhere dense,
subset. Every map $f:L\to X$ continuous on a compact
Hausdorff domain has open fibres over the $d_n$. To prove this, take
a compact neighbourhood of a point mapping to $d_n$ inside the preimage
of $Y\cup\{d_n\}$. Its image $A$ is compact. If $A\cap Y$ were not
relatively compact in $Y$, it would contain a countably infinite closed
discrete subset of $Y$ by metrizability. Such a set is closed in
$Y\cup\{d_n\}$, since it is closed discrete, hence relatively nowhere dense, in
every cell it meets. This contradicts
compactness of $A$. The compact closure of $A\cap Y$ is avoided by
some neighbourhood of $d_n$, proving the fibre assertion.

Consequently $X$ is $k_2$-Hausdorff. For two maps, a disagreement
involving $d_n$ persists locally since its fibre is open and $X$ is
$T_1$. At two distinct boundary values use the interval projection
in the open subspace $K$. At two different graph points use the
Hausdorff space $Y$. When one value lies on the graph and the other
on the boundary, restrict to a compact neighbourhood on which the
first map takes values in $Y$. Its image is closed in $X$ and the
second map locally misses that image.

The subspace $K$ is sequential. If $B\subseteq K$ is sequentially
closed, its intersections with the graph and boundary are closed in
the respective metric subspaces. At a boundary point outside $B$,
choose a closed interval neighbourhood $I$ in the second coordinate
missing the boundary part of $B$. The graph points of $B$ over $I$
form a closed subset of $Y$. If noncompact they admit a sequence
escaping compact sets, with second coordinates converging in $I$ after
passing to a subsequence. This converges in $K$ to a boundary point
over $I$, a contradiction. Hence the graph points in question form
a compact set, which can be avoided near the given boundary point.
This proves closedness.

To prove weak Hausdorffness let $C=f(L)$. It is sequentially closed.
Indeed, for a convergent sequence of points of $C$, lift its terms to
$L$ and take an accumulation along a subnet. On the product of $L$
with the compact convergent sequence including its limit, the two
maps given by $f$ and the sequence have closed coincidence set. Thus
the limit belongs to $C$. In particular $C\cap K$ is closed in $K$.
At each $y\in C\cap Y$, enclose the compact fibre in an open $V$
with $\overline V\subseteq f^{-1}(Y)$. The image of $L\setminus V$
also has closed intersection with $Y$ by the same argument, so
$f(\overline V)$ is a compact neighbourhood of $y$ in $C\cap Y$.
Each intersection $C\cap Y_s$ is thus locally compact as a closed
subspace of $C\cap Y$. It is closed with empty interior in $Y_s$
since $Y_s$ is nowhere locally compact. Thus every
$d_n$ outside $C$ has a neighbourhood missing $C$.

Finally let $r$ be a retraction onto $A$. Its fixed set $A$ meets $K$
in a relatively closed set by sequentiality and uniqueness of sequence
limits. Suppose $d_n$ lies in the closure of
$A\cap Y$. By the neighbourhood rule, $A$ contains a nonempty
relatively open subset $U$ of some cell allowed for $n$. If
$r(d_n)\in K$, choose a small open interval neighbourhood of the
second coordinate of $r(d_n)$ whose closure misses the second
coordinates of a nonempty relatively open part of $U$. This is
possible since $h$ is injective and the cell has no isolated points.
The inverse image under $r$ of the corresponding open strip in $K$
is a neighbourhood of $d_n$ missing that part of $U$, impossible.
If $r(d_n)=d_j$ with $j\ne n$, choose a child labelled $j$ inside
$U$. It is allowed for $n$ and can be omitted at $d_j$, again
contradicting continuity since the child is fixed. Hence $d_n$ is
fixed. This proves that all retracts are closed.

## 375, 471 and 952. Strategic selections in P-spaces

Suppose that $X$ is a P-space and the second player wins the Menger
game by a strategy $\sigma$. In particular $X$ is Lindelöf by playing
one cover repeatedly.

Fix a finite history of the first player's moves in the simulated
Menger game. For each open cover $\mathcal U$ let $B(\mathcal U)$
be the union of the finitely many sets selected by $\sigma$ if the
next move is $\mathcal U$. Consider the following auxiliary game.
Starting with no sets accumulated, one player names points in succession,
and the other player responds to each point by an open neighbourhood.
The first player's goal is to ensure that after finitely many responses
their union contains $B(\mathcal U)$ for some $\mathcal U$.

The first player has a winning strategy. Otherwise call a finite
position bad when the first player has no winning continuation.
At each bad position and for every point there is a response keeping
the position bad. These responses cover $X$, so retain countably many
of them with their corresponding point moves, still covering $X$.
Starting at the empty position, repeat at all retained successors.
This gives a countable tree of bad positions. For each $x\in X$
intersect one retained neighbourhood containing $x$ at each node of
the tree to form $V_x$. The P-space property makes these sets open.
Use $\mathcal U=\{V_x:x\in X\}$ as the next simulated Menger cover.
The strategy chooses finitely many of these, say $V_{x_1},\ldots,V_{x_m}$.
Follow the tree for $m$ steps. At step $i$ follow the retained response
used for $x_i$ at the current node, playing its associated point.
The response contains the whole of $V_{x_i}$. At the end the union
therefore contains $B(\mathcal U)$, contradicting badness.

To play Rothberger, use the winning point strategy for the current
simulated Menger history. At each actual turn choose one member of
the current cover containing the prescribed point, and use it as
the response. After finitely many turns advance the simulated Menger
history by a witnessing cover $\mathcal U$ and repeat. Use one
arbitrary actual turn if the auxiliary game has already been won
without any responses. Every simulated Menger selection is covered
by the actual selections in its block, so the resulting strategy
wins. This proves strategic Rothberger and excludes 471 and 952,
since both [2-Markov Menger](../../content/theorems/2-markov-menger-implies-strategically-menger.md)
and [strategic k-Menger](../../content/theorems/strategically-k-menger-implies-strategically-menger.md)
imply strategic Menger.

For 375, the [finite tuple strategy](../../content/theorems/strategically-menger-implies-omega-menger.md)
selects without seeing future covers. Feed it the successive $k$-covers,
each of which is an $\omega$-cover. The selections form a countable
$\omega$-cover and therefore a $k$-cover by the P-space argument above.
This gives a winning strategic $k$-Menger play.

## 164, 713 and 748. Products

For 164 take the product of the Sierpiński space with $\mathbb Q$.
It is nonregular because the Sierpiński factor is nonregular. Projecting
to the rationals precludes any compact set with nonempty interior.
Restrict a given open cover to the section at the closed Sierpiński
point. Shrink this cover in $\mathbb Q$, using metric paracompactness
and normality, and take the cylinders over the shrunken sets. Their
closures lie in the original members since each open set containing
the closed point of a fibre contains that entire fibre.

For 748 take the [countably branching fan](../../content/spaces/branch-fan/index.md)
times $\mathbb Q$. The space is countable, so covering one prescribed
point per turn suffices in the 2-Markov Menger game. The factor
$\mathbb Q$ again precludes compact neighbourhoods. The product fails
$k$-Lindelöfness since pulling back a $k$-cover of the fan by projection
gives a $k$-cover, and any countable $k$-subcover would work on a
section homeomorphic to the fan.

For 713 use $S^1\times\mathbb R^{\mathbb N}$. It retracts by a
deformation onto the circle, so has Euler characteristic zero.
It is $k$-Lindelöf by second countability. Indeed, for each finite
union of basic opens contained in some cover member retain such a
member. These suffice by compactness. At turn $n$ take the
$\omega$-cover by $x_n<m$ on the second factor, indexed by positive
integers $m$. Given any finite selections choose each $x_n$ above
all the cutoffs selected at its turn. The resulting point is missed.

## 614. Closed refinements from a network

A $G_\delta$ space with a $\sigma$-locally finite network is
subparacompact. Given an open cover, use each network member $N$
contained in some cover member $U_N$. Express $U_N$ as a countable
union of closed sets and intersect each with $\overline N$. These
sets still cover $N$, so together give a closed refinement. It is
$\sigma$-locally finite by grouping according to network layer and
index in the countable union, since taking closures preserves local
finiteness.

Well order each locally finite closed layer. Subtract from each
member the union of its predecessors. The latter union is closed,
so the resulting differences are each countable unions of closed
sets. Grouping by the new countable index yields countably many
locally finite pairwise disjoint closed families covering the space
together. For each family take one open neighbourhood of each member
inside its assigned original cover member, avoiding the union of
the other closed members. Add all original opens with the union of
the whole closed family removed. This gives an open refinement in
which every point of the closed family has order one, as required.

## 789 and 852. A symmetric distance with extra limits

Adjoin to the ordinary real line one point $d_i$ for each index in
a finite or countable set. Take pairwise disjoint countable dense
sets $\{q_{i,n}:n\in\mathbb N\}$ without repetitions. Use ordinary
distance on the line and set the distance between $d_i$ and $q_{i,n}$
to $1/(n+1)$. All remaining distances between distinct points are one.
A set is open for the symmetric distance precisely when its trace on
the line is open and for each $d_i$ it contains, it contains all but
finitely many of the $q_{i,n}$. Indeed, at a real point we can use
a radius excluding all added points since at most one has distance
less than one.

This space is hereditarily Lindelöf. With infinitely many added points
the cover by the line together with one added point at a time has
no point-finite open refinement. A refining member at each $d_i$ has
dense open trace, so the Baire theorem gives a point in all these
distinct members.

With one added point $d$ the space fails the $G_\delta$ space property
since every countable intersection of neighbourhoods of $d$ meets
the line. Yet it is subparacompact. For any open cover fix a member
$W$ containing $d$. For the first refinement take $W$ and all traces
of cover members on the open line. The point $d$ has order one.
Each real point $x\in W$ lies in some closed rational-endpoint
interval $I\subset W$. Keep $W$ and subtract $I$ from the open
traces, obtaining a refinement attaining order one on $I$. For a
real point $x$ outside $W$, choose a closed rational-endpoint
interval $I$ around $x$ contained in some original member $V$.
The set $I\setminus W$ is closed in the whole space since its
complement contains $W$ and has open trace. Take $V$ and the
original opens with $I\setminus W$ removed. This attains order one
there. One choice of $V$ for each eligible $I$ suffices, so only
countably many refinements are needed.

## 395. Compact closures and a locally finite network in countably many layers

A locally relatively compact space with a $\sigma$-locally finite
$k$-network is meta-Lindelöf. Given an open cover, for each $x$ choose
a compact closed neighbourhood $K_x$. Take a finite family of network
sets covering $K_x$, using the whole space as the containing open set.
One needs compact closures for the network sets used here. To arrange
this, first take a finite cover of $K_x$ by open sets with compact
closures and use their union as the containing open set for the
$k$-network. Thus all the chosen network sets have compact closure.

Choose an open neighbourhood $V_x$ in $K_x$ subordinate to the given
cover, missing the closures of the finitely many chosen network sets
whose closures do not contain $x$. Then $y\in V_x$ implies that some
network set $N$ with compact closure satisfies
$y\in N$ and $x\in\overline N$.

Well order the points and retain $V_x$ precisely when $x$ is not
already covered by earlier retained sets. Fix $y$. The centres $x$
of retained sets containing $y$ lie in the union of the compact
closures of the network sets containing $y$ and having compact closure.
Only countably many occur, by local finiteness in each layer. Each
compact closure has a countable network by restriction, since each
layer meets a compact set in only finitely many members. Hence the
union has a countable network. In this union no uncountable sequence
of the retained centres is possible. Each centre has a network
neighbourhood in the sense of a network member containing it and
contained in its $V_x$, and these members are distinct since no
later centre belongs to $V_x$. Thus the retained cover is
point-countable.

The space is therefore [para-Lindelöf](../../content/theorems/weakly-locally-compact-network-meta-lindelof-implies-para-lindelof.md),
and [strongly paracompact](../../content/theorems/para-lindelof-locally-relatively-compact-implies-strongly-paracompact.md),
in particular metacompact.

## 534, 636, 807 and 929. The cone on the space in 58 and 253

Use the quotient of $X\times[0,1]$ collapsing $X\times\{0\}$ to a
point, with $X$ the space constructed in 58 and 253. This cone is
contractible by linear contraction of the height. The homotopy is
continuous since taking a product with the compact interval preserves
quotient maps. In particular the cone is path connected and its
integral homology is finitely generated. The closed base at height
one contains the uncountable closed discrete set $D$. Any disjoint
open expansion would restrict to a disjoint open expansion in the
base, contrary to ccc. Thus the cone is not collectionwise Hausdorff,
and since the singletons of $D$ form a discrete closed family it is
not collectionwise normal either.

We show simultaneously that the cone is normal and weakly infinite
dimensional. Pull back two pairs of disjoint closed sets to the
cylinder. In each pair prescribe that 0 is on the first open side
if the apex belongs to the first closed set or to neither, and on
the second side otherwise. On each vertical interval choose disjoint
open sides covering the respective closed sets and satisfying the
prescription, with a finite set of rational cut points as remaining
partition. For example take a finite union of relative open intervals
around the first closed set, including 0 when prescribed, whose
closure misses the second closed set and 0 if required. Take the
complement of the closure as the second side. Make the two finite
partitions disjoint by avoiding the first cut points in choosing
the second. Only countably many choices of side pairs occur.

For a fixed choice, the set of base points where it succeeds is open.
Indeed the projection of a closed set intersected with the complement
of its prescribed open cylinder is closed by compactness of the
interval. Thus success sets form a countable open cover of $X$. Take
a disjoint clopen refinement as proved in 58 and 253, using the
corresponding side pairs on each piece. The unions of the open sides
are saturated because of the uniform prescription at zero. They
descend to disjoint open separators for each pair, with disjoint
partitions between the pairs. For an infinite sequence use this
construction for the first two pairs, and ordinary separators for
the rest. The partitions have empty total intersection.

## 157. Local relative compactness and para-Lindelöfness

Every locally relatively compact para-Lindelöf space is strongly
paracompact. Choose an open cover by sets with compact closure and
a locally countable open refinement $\mathcal V$. Each $V\in\mathcal V$
also has compact closure, being contained in an original member.
By local countability and compactness, finitely many neighbourhoods
each meeting just countably many members cover $\overline V$.
Hence each $V$ meets at most countably many members.

Join intersecting members by edges. Each graph component is countable
since for each natural $n$ only countably many vertices can be reached
from a fixed starting vertex in $n$ steps. The component unions are
pairwise disjoint open sets covering the space, so each is also closed.
In particular each such union contains the closures of its members,
and is therefore $\sigma$-compact and Lindelöf. As a closed subspace it
is locally relatively compact and thus
[strongly paracompact](../../content/theorems/lindelof-locally-relatively-compact-implies-strongly-paracompact.md).
Given an open cover, refine its restriction on each component union by a
star-finite open cover. Their combined family is open and star-finite,
since different component unions are disjoint.

## 1. A countable fan of fences

In the [fan of fences](../../content/spaces/fence-fan/index.md), retain the apex
and the arms labelled by the singletons of natural numbers in the reals.
This countable space is Lindelöf. Hereditary paracompactness of the ambient
fan gives paracompactness of the subspace.

To see the obstruction explicitly, write $e(m,n)$ and $v(m,n)$ for the edge
and vertex of height $n$ on arm $m$. Consider the open cover by the apex
tail of heights at least one, together with each individual arm. Every
refining member can contain at most one edge of height zero. Suppose
a star-finite open refinement existed. Pick a member $W$ at the apex.
For some $N$ it contains every edge of height $N$. If finitely many
refining members cover all edges of height $n+1$, then finitely many
members cover all edges of height $n$. Indeed, a member containing
$e(m,n)$ intersects any one containing $e(m,n+1)$ at their shared vertex
$v(m,n+1)$. Take the union of the finitely many finite stars.
Descent from $N$ to zero now gives a contradiction.

## 10. Countably metacompact and meta-Lindelöf without submetacompactness

Let $P$ have cardinality $\mathfrak c^+$ and let $C$ be the set of all
functions from $P$ to the natural numbers. Adjoin isolated points $(S,d)$
for all countably infinite $S\subset P$ and all $d:C\to\mathbb N$.
For finite $F\subset C$ set
$$
B(p,F)=\{p\}\cup\{(S,d):p\in S,\ d(c)=c(p)\text{ for all }c\in F\}.
$$
These give a base at $p$ since intersections correspond to unions of
finite sets. Choosing one subordinate basic neighbourhood per $p$, together
with the isolated singletons, gives a point-countable refinement of any
open cover. Indeed, at $(S,d)$ only neighbourhoods with $p\in S$ can meet
the point.

For a countable open cover, number its members and let $c(p)$ be the number
of the member chosen at $p$. Add the coordinate $c$ to each finite demand
set and group the resulting basic opens by $c(p)$, taking their unions.
An isolated point meets only the group indexed by $d(c)$, and each $p$
meets only its chosen group. Adding the isolated singletons gives a
point-finite refinement.

Now take the cover by all $B(p,\varnothing)$. In any sequence of open
refinements choose a member $V_{p,n}$ containing $p$ at each stage and
a finite $F_{p,n}$ with $B(p,F_{p,n})\subseteq V_{p,n}$. For distinct
$p$ the members chosen at the same stage are necessarily distinct. There
are countably many demands at each $p$, indexed by
$F_p=\bigcup_n F_{p,n}$. Find a countably infinite set $S$ of points whose
demands on shared coordinates agree. Then all demands for $p\in S$ extend
to a single $d:C\to\mathbb N$. The point $(S,d)$ lies in infinitely many
members at every stage, as required.

To prove compatibility, write $a_p$ for the assignment on $F_p$.
Construct an increasing continuous chain of sets $A_\xi\subseteq P$
of size at most $\mathfrak c$, starting with the empty set and taking
$\xi<\omega_1$. Put $C_\xi=\bigcup_{p\in A_\xi}F_p$. For each countable
partial assignment $r$ on $C_\xi$, finite $D\subseteq A_\xi$ and
countable $E\subseteq C_\xi\setminus\operatorname{dom}r$, add at the next
stage one $p\in P\setminus D$ such that $a_p$ extends $r$ and $F_p$
misses $E$, whenever such a $p$ exists. This respects the size bound
since $\mathfrak c^{\aleph_0}=\mathfrak c$.

Take $p$ outside $A=\bigcup_\xi A_\xi$ and let $r$ be the restriction
of $a_p$ to $F_p\cap\bigcup_\xi C_\xi$. Choose distinct $q_n\in A$
recursively, each extending $r$ and using no coordinate outside
$\operatorname{dom}r$ already used by an earlier $q_i$. Indeed the
previous choices, the domain of $r$ and the countable set of coordinates
to avoid all occur by some one stage, since $\omega_1$ is regular.
The point $p$ shows that the request has a solution, so one can take
$q_n$ from the next stage. The $a_{q_n}$ agree on every overlap.

## 13, 26, 33, 48, 56, 123, 130, 195, 247, 271, 325, 385, 506 and 692. A rigid Fortissimo sum

For each countably infinite ordinal $\alpha$ use a copy $C_\alpha$ of
the ordinal with its upper set topology. Each copy is compact and
connected since every open containing zero contains the whole copy.
The specialisation order recovers the ordinal, so the copies are rigid
and pairwise nonhomeomorphic. Take their disjoint sum and adjoin a
point $p$ with basic neighbourhoods containing $p$ and all copies
except a countable list. Each copy is clopen, so the components are
exactly the copies and the singleton $\{p\}$. Thus the space is rigid.

A set covered by finitely many members of each open cover meets only
finitely many copies. Otherwise choose a countably infinite list of
copies it meets. Cover by those copies and the basic neighbourhood of
$p$ omitting them. In particular neither $\sigma$-relative compactness
nor $\sigma$-compactness nor hemicompactness holds.

For the point-cover game choose a member covering $p$ on the first
turn, then cover the zero points of the countably many missed or
partially covered copies one per turn. For an $\omega$-cover or
$k$-cover, always require the selected member to contain $p$.
On turn $n$ also require the zero points of the first $n$ copies
in every earlier list of incompletely covered copies, using the whole
list if shorter. Every compact set meets only finitely many copies.
Each of these is either never incomplete, or is included in the
requirements eventually. This proves strategic $k$-Rothberger and
$\omega$-Rothberger, and in particular the corresponding Menger
properties.

Neither Markov Menger nor Markov $k$-Menger holds. At any fixed turn
each point guaranteed to be covered whatever the cover is lies among
only finitely many copies or is $p$. Indeed for any countably infinite
list of copies use the complements of the unions of all but finitely
many of them. This is a $k$-cover, and finitely many selections can
meet only finitely many listed copies. Some point is thus never
guaranteed. At each turn choose a cover making the strategy miss it.

For 2-Markov Menger use the
[coherent finite-to-one functions](../../content/spaces/fortissimo-aleph-one/2-markov-menger.md)
$f_\beta:\beta\to\mathbb N$ on the countable ordinals. On each turn
choose a cover member at $p$ and an ordinal $\beta<\omega_1$ strictly
bounding the indices of all incompletely covered copies, both depending
only on the current cover. On turn $n$ additionally cover the zero points
of the copies indexed by $\alpha<\beta$ with $f_\beta(\alpha)\le n$
or at which the preceding and current functions disagree on their
common domain. Ignore the comparison on the first turn. These are
finitely many requests. A point missed throughout would have an index
below every bound and an unchanging function value, which is impossible
at the turn numbered by that value.

For **578**, use the cocountable topology on $\omega_1$. Select any
member of the current cover, bound its complement and use the same
finite correction, now on individual points. Every discrete subspace
is countable by considering one isolating open set. The argument with
countably many omitted points still rules out Markov Menger. For
**905** multiply by an indiscrete pair. All opens are full preimages,
so the games are unchanged. Each point of a nonempty set has an
indistinguishable twin which is an accumulation point of the set.

For **916**, replace each isolated word in the countably branching fan
by a nontrivial finite chain with the upper set topology, using a
different size at each word. Use preimages of fan neighbourhoods at
the tip as a local base. Each chain is again a clopen component and
the tip is the only singleton component. The resulting countable space
is rigid and Menger. Taking the least point of every chain together
with the tip gives a closed copy of the original fan, so the space
is not $k$-Lindelöf.

For **579**, extend a countably infinite discrete set by a set $G$ of
size continuum. The nonempty opens are $G$ together with any subset
of the discrete set. The original set has no accumulation point.
On turn $n$ take a member containing its $n$th point to win Markov
Rothberger. Between any two different points, map the interior of the
unit interval injectively into $G$, avoiding the endpoints of the
path. This gives an injective path since each nonempty open contains
all the interior values.

## 17. A strongly paracompact pseudocompact space failing k-Lindelöfness

Use one infinite fence per finite word $t\in\mathbb N^{<\omega}$ and one
apex. The vertices $v(t,i)$ are isolated. An edge has least neighbourhood
$E(t,i)=\{e(t,i),v(t,i),v(t,i+1)\}$. A basic apex open $U_f$ contains the
apex and all vertices and edges of heights $i\ge f(t)$, where
$f:\mathbb N^{<\omega}\to\mathbb N$ vanishes eventually on each branch.
Pointwise maxima preserve this restriction, and every edge included has
both endpoints present. Consequently these prescriptions give a topology.

Every continuous real function is constant along each fence by specialization.
Every fence converges to the apex along its heights, so these constants are
all the value at the apex. The space is pseudocompact.

For an open cover, choose an apex member containing $U_f$. Fix an injection
$j$ from the words to positive integers. Set $g(t)=f(t)+j(t)$ when $f(t)>0$
and $g(t)=0$ otherwise. Use the apex member $U_g$ in the refinement. Use
individual edge stars $E(t,i)$ for $i<f(t)$, each contained in a cover
member at its edge. Group the remaining stars with $f(t)\le i<g(t)$ by the
positive difference $k=g(t)-i$, taking their union $W_k$ over the words.
Each group lies inside $U_f$. The resulting opens cover all points.
The apex member meets only $W_1$ besides itself. A group meets at most the
two neighbouring groups, itself, the apex member, and the star of height
$f(t)-1$ on a word with $j(t)=k$, of which there is at most one. Individual
stars meet only their neighbours along their own fence. This proves
star-finiteness.

The apex and all the edges of height zero form a closed subspace
homeomorphic to the [countably branching fan](../../content/spaces/branch-fan/index.md).
Indeed each such edge is isolated in the subspace, and the apex traces
contain precisely the tails required along each branch. The complement
is open since the remaining edges have both endpoints in it. The
k-Lindelöf property passes to a closed subspace $Y$, by enlarging each
member of a k-cover by $X\setminus Y$ and applying it to $K\cap Y$ for
compact $K\subseteq X$. The known failure for the branching fan therefore
gives the desired failure here.

For **107 and 481**, the same space is contractible. Fix the apex in
every map. On each fence let $g_n$ send vertices and edges below height
$n$ to $v(t,n)$ and preserve all other points. Thus $g_0$ is the identity.
Let $h_n$ agree with $g_n$ above height $n$ and send everything at or
below height $n$ to $e(t,n)$. These are continuous. For each edge the
images of its two endpoints are in the least open neighbourhood of the
image of the edge. At the apex the maps preserve every basic tail.
Both $g_n$ and $g_{n+1}$ take values in the least neighbourhoods of
the values of $h_n$ on the fences. Thus on a time interval one may
pass continuously from $g_n$ to $g_{n+1}$ by using $g_n$ before the
midpoint, $h_n$ at the midpoint and $g_{n+1}$ afterwards. Concatenate
on the intervals $[1-2^{-n},1-2^{-n-1}]$ and take the constant apex map
at time one. Each point on a fence has a neighbourhood on that fence
whose images eventually lie in any specified apex neighbourhood.
At the apex invariance of its basic tails proves joint continuity.

For the remaining ranks listed under the branching fan, use the
following consequences. The space is countable, hence $\sigma$-compact,
Markov Rothberger and $\omega$-Rothberger. On turn $n$ require a cover
member containing the $n$th point, or for $\omega$-covers the first $n$
points together. These strategies give the corresponding Menger
properties. Conversely the $k$-cover without countable $k$-subcover can
be repeated every turn, defeating even strategic $k$-Menger.

Contractibility gives the homology of a point and path connectedness,
and the whole space is a contractible neighbourhood of each point.
It is also $\sigma$-connected. In a partition into closed sets, each
vertex belongs to the same part as its incident edges by specialisation.
Hence each fence lies in a single part, which must also contain the apex
since that part is closed.

## A simpler contractible example with a dense point

Take the [closed extension](../../content/operators/closed-extension.md)
of the [countably branching fan](../../content/spaces/branch-fan/index.md).
It adds a point $p$ lying in every nonempty open set. Every nonempty
open subspace contracts to $p$ by retaining the identity at time zero
and taking the constant map at all positive times. Moreover every
nonempty open set is dense, so the space is extremally disconnected.
The arguments using countability, contractibility and failure of
$k$-Lindelöfness then give the listed ranks. In particular local
contractibility yields the local homotopy properties, while countability
also gives hereditary Lindelöfness.

For any $X$, the closed extension $X^+$ is $k$-Lindelöf exactly when
$X$ is. Pair an open $U\subseteq X$ with $U\cup\{p\}$ in $X^+$.
This is a bijection from the proper open sets of $X$ onto the proper
open sets of $X^+$ containing $p$. A family on one side is a $k$-cover
exactly when its image on the other is. Indeed a compact $K\subseteq X$
extends to the compact set $K\cup\{p\}$, and a compact subset of $X^+$
meets the closed subspace $X$ in a compact subset. Members missing $p$
can always be discarded from a $k$-cover of $X^+$ since the empty set
is the only such open. Countable $k$-subcovers thus correspond both ways.

## 19. A three-point factor over the rationals

Let $F=\{a,b,c\}$ have least open neighbourhoods
$A=\{a,c\}$, $B=\{b,c\}$ and $\{c\}$ respectively. Take $X=\mathbb Q\times F$.
The open continuous projection onto $\mathbb Q$ sends compact sets to
compact sets. A compact set with nonempty interior would therefore yield
one in $\mathbb Q$, which is impossible.

Given an open cover, choose at each rational $q$ an open neighbourhood
$U_q$ of $q$ such that each of $U_q\times A$ and $U_q\times B$ is contained
in a cover member. This follows by intersecting the two horizontal
neighbourhoods provided by the product topology at $(q,a)$ and $(q,b)$.
Refine the cover by $U_q$ on the regular Lindelöf space $\mathbb Q$ to
a star-finite open cover. Crossing its members with $A$ and $B$ gives a
star-finite open refinement on $X$.

In every open refinement of the two vertical strips $\mathbb Q\times A$
and $\mathbb Q\times B$, members at $(0,a)$ and $(0,b)$ are distinct
and both contain $(0,c)$. This point never has order one, even over a
sequence of open refinements. Hence $X$ fails subparacompactness.

## 23. A meta-Lindelöf submetacompact space failing metacompactness

Take an uncountable set $P$ and adjoin isolated points $(S,n)$ for all
countably infinite $S\subseteq P$ and $n\in\mathbb N$. A basic neighbourhood
of $p\in P$ is
$$
B(p,k)=\{p\}\cup\{(S,n):p\in S,\ n\ge k\}.
$$
For any cover choose a subordinate $B(p,k_p)$ at each $p$ and take all
isolated singletons. This is point-countable because $S$ is countable.
At stage $m$ replace each $k_p$ by $\max(k_p,m)$. Each $p$ belongs to one
member throughout, and $(S,n)$ belongs only to its singleton at stage
$n+1$. Thus even subparacompactness holds.

For the cover by all $B(p,0)$, suppose an open refinement is given.
Choose a refining member containing $B(p,k_p)$ for each $p$. These
members are distinct. Some $k$ occurs uncountably often. For a countably
infinite subset $S$ of that fibre the point $(S,k)$ belongs to every one
of the chosen members with $p\in S$. This rules out point-finiteness.

## Further consequences

* **691.** The countable fan in 1 has cardinality below the continuum.
  Every subspace is a subspace of the original fan and hence paracompact.
* **98, 233, 517.** In 10 the groups for a countable cover are disjoint.
  Keep only the isolated singletons outside their union. This gives a
  disjoint open cover and in particular a locally finite one. The space is
  also a D-space. For a neighbourhood assignment take $P$ together with the
  isolated points outside the union of all assigned neighbourhoods of
  points of $P$. This set is closed, as its complement consists of isolated
  points. Each $p$ can be separated from the rest of this set by intersecting
  its assigned neighbourhood with a basic neighbourhood of $p$. The same
  D-space proof works in 23. Failure of submetacompactness implies failure
  of metacompactness.
* **725.** In 23, every subset of $P$ is closed. Also, every subset of
  the isolated points of fixed height $n$ is closed, since $B(p,n+1)$
  misses that entire level. Thus every set is an $F_\sigma$.
* **76, 922.** In 19 the pair $(0,a),(0,b)$ is closed discrete but has
  no disjoint neighbourhoods. Moreover a neighbourhood of $(0,c)$
  contains $V\times\{c\}$ for some rational neighbourhood $V$ of zero.
  Its closure contains $V\times F$. Thus no regular open neighbourhood
  of $(0,c)$ lies inside $\mathbb Q\times\{c\}$.
* **179, 788.** Instead take the subspace
  $Y=(\mathbb Q\times\{c\})\cup(\{0\}\times F)$ of 19. The projection is
  open, so again the space is nowhere locally compact. The obstruction to
  subparacompactness at $(0,c)$ applies verbatim, as does the obstruction
  to semiregularity after intersection with $Y$. For every $Z\subseteq Y$
  the projection onto $\pi(Z)$ is closed. To see this at $0\in\pi(Z)$,
  if a relatively closed set misses the fibre over zero its complement
  contains a relative neighbourhood of a point in that fibre, hence
  contains all points over a punctured neighbourhood of zero. Off zero
  the map is locally a homeomorphism. Given an open cover of $Z$, cover each
  finite fibre by finitely many members. Their union contains the preimage
  of an open neighbourhood of the base point, by closedness. Take a
  locally finite open refinement of these neighbourhoods in the metrizable
  image. For each refining set intersect its preimage with the corresponding
  finitely many original members. These intersections give a locally
  finite open refinement on $Z$.

## 24, 205, 221, 246, 310, 359, 378, 427, 575, 686 and 840. Countable deletions

On $[0,1]$ take the topology generated by ordinary opens with countably
many points deleted. Write $Y$ for the resulting Hausdorff space.
All countable sets are closed discrete, so compact sets are finite.
Every discrete subspace $D$ is countable. Each of its points has an
ordinary basic interval meeting $D$ countably and there are only
countably many ordinary basic intervals. The cardinality is continuum,
below every measurable cardinal. Indeed a countably complete ultrafilter
decides each digit in an injective binary coding and thus contains a
singleton by countable completeness.

Each open is $O\setminus C$ for $O$ ordinarily open and $C$ countable.
For a union of basic opens take the union of their ordinary parts and
extract a countable subcover of that ordinary union. Every nondegenerate
interval is connected. For a separation, the two ordinary parts
would cover and overlap on a nonempty relatively open interval.
This overlap cannot be removed by countably many deletions. Thus
removing one point never leaves a totally disconnected space.

The $k$-covers coincide with the $\omega$-covers. On turn $n\ge1$ keep
only members containing a finite required set $F_n$, initially empty.
These still cover all finite sets in single members, by adjoining $F_n$.
The $n$th powers of their ordinary open parts cover the ordinary compact
cube $[0,1]^n$. Choose finitely many members accordingly and list the
countably many points deleted from their ordinary parts. On turn $n$
require the first $n$ terms of every earlier list, using all if shorter.
For a fixed finite set $E$, eventually $n\ge|E|$ and every point in
$E$ ever deleted belongs to $F_n$. A chosen ordinary part then covers
$E$ without deleting any of its points since the chosen member contains
$F_n$. This proves strategic $k$-Menger. Conversely the ordinary opens
of length less than $2^{-n-2}$ give a $k$-cover on each turn $n$,
and one choice per turn cannot cover even the points.

No infinite subset is covered by finitely many members of every open
cover, by considering a countable infinite closed discrete subset and
covering it one point per open. Hence $Y$ is neither $\sigma$-relatively
compact nor Markov Menger. Under a Markov strategy each turn's set of
guaranteed points would be finitely covered for every cover, and the
union of these sets must exhaust $Y$ by choosing a defeating sequence
of covers otherwise.

For **359 and 378**, fix a countable ordinary dense set $D$ and use the
countable cover by $(Y\setminus D)\cup\{d\}$ for $d\in D$. In any
refinement take a member $V_d$ containing each $d$. They are distinct.
For each $m$ the points lying in at least $m$ of their ordinary parts
form a dense ordinary open. Indeed within an ordinary open interval
take a point of $D$, intersect with its ordinary part and repeat with
a fresh point $m-1$ times. The ordinary Baire theorem over all $m$ and
countably many open refinements gives a point of infinite order in
each refinement since their countably many deletions can all be avoided.
This rules out countable metacompactness and subparacompactness.

* For **24**, take the disjoint sum with $\beta\mathbb N$. One can
  [add the compact summand](../../content/theorems/sum-compact-k-lindelof.md)
  while retaining $k$-Lindelöfness. Adjoining the whole summand to
  each small-measure open still defeats $k$-Rothberger.
* For **205, 246 and 310**, multiply $Y$ by an indiscrete pair.
  Opens are preimages of opens in $Y$ and a subset is compact exactly
  when its projection is finite. Thus both games are unchanged.
  The limit point argument for 905 applies. Every closed set contains
  whole fibres, so no nonempty closed discrete subset exists, giving
  collectionwise Hausdorffness.
* For **91**, multiply the countably branching fan by an indiscrete
  pair. This gives a countable limit point compact space still
  failing $k$-Lindelöfness, since a set in the product is compact
  exactly when its projection is compact.
* For **686**, use the same countable-deletion topology on the whole
  real line. In the strategy replace the compact cube by $[-n,n]^n$,
  since each finite set eventually lies in $[-n,n]$. The small-measure
  argument still applies. The line is connected by the interval
  argument, and deleting any point separates the two remaining rays.

## 85, 100, 137, 240, 290 and 566. Path-connected variants

The $k$-cover strategies just used transfer to closed extensions by
the cover correspondence above. They also transfer from any space
$Z$ to $Z\times K$ for compact nonempty $K$. Given a $k$-cover,
replace each $U$ by the set of $z$ with $\{z\}\times K\subseteq U$.
These are proper opens by compactness and form a $k$-cover since
$L\times K$ is compact for compact $L$. Play on these opens and lift
the choices to the original cover. Projections of compact sets are
compact, so this wins whenever the base strategy wins. Conversely
offers on $Z$ can be pulled back to transfer a defeat.

For **137**, take $Y^+$ times a circle. The closed extension is
contractible, so the product has Euler characteristic zero. For
**290**, take the closed extension of the countably branching fan
times a circle. It is $\sigma$-compact and hence $\omega$-Lindelöf
by its finite powers, but still fails $k$-Lindelöfness.

For **85, 100 and 240**, take $Y^+$ times the closed unit square.
In any basic open rectangle with convex square part, join points by
a path in the first factor and an injective segment in the second
when the square coordinates differ. For equal square coordinates
use a small simple triangular loop based there. Only its endpoints
repeat and they have distinct first coordinates. All nonempty
first-factor opens are contractible via the adjoined point. Thus
the product is injectively path connected and locally so.
It contains a closed copy of $Y$. Failure of $\sigma$-relative
compactness passes from this closed copy to the product by enlarging
relative covers with its complement. Thus the product cannot be
Markov Menger or $\sigma$-compact either.

For **566**, take the quotient cone on $Y$, collapsing
$Y\times\{1\}$ in $Y\times[0,1]$. Each arm including the tip embeds
by continuity of the height. Two different arms together form an
embedded arc, by disjoint neighbourhoods of the base points and the
ordinary terminal intervals at the tip. The closed base copy of $Y$
rules out metacompactness.

Each compact subset of the cone meets only finitely many arms off
the tip. Otherwise choose a point from each of countably many arms
so met. The set is closed discrete since its preimage in the product
and every subset of that preimage are closed, by closed discreteness
of the countable set of base coordinates. Given a $k$-cover replace
each open by the set of base points whose whole arm it contains.
These are proper opens by compactness of the interval. They form
a $k$-cover of $Y$ since finitely many arms have compact union.
The strategy on $Y$ lifts as before, winning by finiteness of the
number of arms required for each compact set.

## 37, 220, 245, 712, 945. Combining the two constructions

Combine the isolated labels of 10 and 23 into $(S,d,n)$. Require the
membership conditions from both constructions simultaneously, with a
finite set of coordinates and a height threshold. Keep $|P|=\mathfrak c^+$.
First take all countably infinite supports $S$. Raising thresholds stage
by stage gives subparacompactness and using a coordinate for the label
of the chosen cover member gives disjoint refinements of countable covers,
exactly as before. Thus every finite open cover admits a disjoint open
refinement, and grouping it by cover member gives an open shrinking of
order one. In particular the dimension is at most one. For every two
disjoint closed sets, apply this to the cover by their complements. One
gets a clopen separation and may take the empty partition. This proves
weak infinite-dimensionality in the sense of the property definition.

For the unrestricted cover by basic neighbourhoods with no demands and
threshold zero, any refinement chooses different members at different
$p$. Find uncountably many $p$ on which the chosen thresholds are constant,
the finite coordinate sets form a Δ-system, and the values demanded on
its root are fixed. This follows by taking an uncountable threshold
fibre, applying the finite Δ-system lemma and partitioning by the countably
many possible root valuations. Any countably infinite subset $S$ gives
an isolated point at that height belonging to all the chosen members
for $p\in S$. Thus metacompactness, hence paracompactness, fails.

The same refinement cannot be locally countable. Fix one $p$ among the
uncountably many compatible points and take any basic neighbourhood at $p$.
Its finitely many coordinate demands agree with the root, and meet the
disjoint petals of at most finitely many other points. For every remaining
$q$ one can therefore satisfy simultaneously the neighbourhood demands
at $p$ and the refinement demands at $q$, taking height at least the two
thresholds and a countably infinite support containing both. Hence every
neighbourhood at $p$ meets uncountably many refining members. This proves
the required failure of para-Lindelöfness for 37.

Finally allow all infinite $S$, with no countability restriction. The
order-one refinements of finite covers and the sequence witnessing
subparacompactness are unchanged. The support of the common point in the
Δ-system argument may be the entire uncountable set of compatible
points. This precludes a point-countable refinement and gives 220.

## A subspace of Bing's Example H for 23 and 725

A variation with the same obstruction is convenient for formalisation.
In [Bing's Example H](../../content/spaces/bing-example-h/index.md) keep all
distinguished points and the other points having only countably many
coordinates of odd value. Call this subspace $Z$. The coordinate
$q=\{p\}$ can be included in each spike at $x_p$, so each isolated point
meets spikes with at most countably many centres. Singleton isolates
complete the refinement. Raising the spike heights as in 23 gives
subparacompactness because every isolated point has a finite value at
the empty coordinate. The subspace also inherits the $G_\delta$ property
from Bing's Example H. The D-space argument above applies to its closed
discrete set of distinguished points.

If a point-finite refinement of the cover by relative opens with at most
one centre existed, take one subordinate spike about each centre. In the
full space infinitely many of these spikes have a common point $y$.
This point cannot be a centre. Choose a countably infinite subfamily
and retain $y$ on all their specified coordinates, doubling its values
elsewhere. The height inequalities still hold, and the resulting point
in $Z$ belongs to every spike of the subfamily. Their corresponding
refinement members are distinct, a contradiction.

To see ultranormality, take disjoint closed sets $A,B$ in $Z$. Test odd
parity at $q=\{p:x_p\in A\}$, giving a clopen $H$ with the same distinguished
points as $A$. Both $H\cap B$ and $A\setminus H$ are closed sets of isolated
points, hence clopen. Thus $(H\setminus B)\cup A$ is a clopen separator.

## 134, 197, 226, 441, 450. The nonempty finite subsets of the reals

Use the existing space `TopologyByExample.UpperSetFinsetReal.Space`.
Its opens are the families upward closed for inclusion. The principal
upper sets at the singletons are a point-finite refinement of every open
cover. The singleton vertices form a closed discrete set of cardinality
$\mathfrak c$. Two nonempty opens meet at the union of a pair of their
members, so the space satisfies the countable chain condition. If the
principal upper sets at the singletons had a locally countable refinement,
every nonempty refining member would meet any given nonempty open.
Hence there would be countably many nonempty members. This is impossible
since a refining member covers at most one singleton.

Principal upper sets have a least element, and contract by setting the map
equal to that element only at the final time and retaining the identity
before it. They are a base. The entire space contracts by first deforming
the identity to $S\mapsto S\cup\{0\}$ and then deforming this map to
the constant singleton $\{0\}$. Indeed each of the end maps is pointwise
below the middle one. For two continuous maps $f\le g$, use $f$ at time
zero and $g$ at positive times. Inverse images of opens are open by
upward closure. Contractibility gives the required total homology.

For **776**, multiply by the unit square. To connect points with different
square coordinates, use a path in the first factor and the injective
segment in the second. If the square coordinates agree, use a polygonal
simple loop based there in the square. The projected loop repeats only
its endpoints, which have distinct first coordinates. Metacompactness
survives the product by compactness of the square. Indeed, finitely many
rectangles subordinate to the cover cover each vertical fibre. Shrink the
horizontal sides to a common neighbourhood, obtain a point-finite
refinement of these neighbourhoods, and use the finite list of vertical
sides over each refining set. Para-Lindelöfness would pass to the closed
slice at a fixed square point, which is impossible.

For **885**, add one point $z$ with only its singleton as a minimal open
neighbourhood. Require any open containing $\{0\}$ to contain $z$ as
well. Keep the original condition of upward closure on the old points.
The principal upper sets of the singletons, with $z$ added to the one
indexed by zero, still give point-finite refinements. The old space is
closed, so failure of para-Lindelöfness persists. The enlarged space is
connected by adjoining $z$ to its connected old subspace through the
specialisation $\{0\}\in\overline{\{z\}}$. Deleting $\{0\}$ leaves $z$
clopen and the rest nonempty.

## 528. A punctured power of a one-point compactification

Write $A$ for the one-point compactification of the discrete space
$D$ of size $\aleph_2$, adjoining $\infty$. Take
$X=A^{\mathbb N}\setminus\{(\infty,\infty,\dots)\}$. The strips
$$
U(n,a)=\{x:x_n=a\},\qquad n\in\mathbb N,\ a\in D,
$$
are compact clopen sets covering $X$. In particular $X$ is locally
relatively compact. Any open cover can be refined by selecting a finite
subcover on each strip and intersecting its members with that strip.
Each point lies in at most countably many strips, giving meta-Lindelöfness.

For each sequence of open refinements of the strip cover and each
$(n,a)$, select a member at every stage covering the point equal to
$a$ at $n$ and $\infty$ elsewhere. Every such member lies in $U(n,a)$
since no other strip contains this point. Each contains a basic
neighbourhood fixing $x_n=a$ and forbidding finitely many values at
finitely many other coordinates. Let $F(a)$ be the union of all the
forbidden values over the coordinates $n$ and the stages. This set is
countable.

Choose distinct $a_n$ with $a_n\notin F(a_m)$ for all $m\ne n$.
Then $(a_n)_n$ lies in infinitely many distinct selected members at
every stage, ruling out submetacompactness. To make the choices, in
any $B\subseteq D$ of size $\aleph_2$ some $a\in B$ has $\aleph_2$
compatible partners $b\in B$, meaning $a\ne b$, $a\notin F(b)$ and
$b\notin F(a)$. Otherwise take $\aleph_1$ distinct $a$ in $B$ and
choose $b$ outside those points, their partner sets and their forbidden
sets. All these exclusions together have size at most $\aleph_1$.
Then $F(b)$ contains every one of the chosen points, a contradiction.
Choose such an $a$ and pass to its set of compatible partners at each
step.

## 619. Countably many exceptions at a vertex

On a set $P$ of size $\aleph_2$ adjoin one isolated point for each
two-element subset of $P$. At $p$ give basic neighbourhoods consisting of
$p$ and all incident pairs except for countably many. As in 10 this is
a D-space. Given disjoint closed $A,B$ with $A$ countable, choose at each
vertex of $A$ a basic neighbourhood missing $B$. At each vertex of $B$
choose a basic neighbourhood missing $A$ and delete all pairs involving
a vertex of $A$. The two unions, with the respective isolated members
of $A,B$ included, are disjoint open neighbourhoods. Normality fails.
Take disjoint sets of vertices of sizes $\aleph_1$ and $\aleph_2$.
Given basic neighbourhoods on the smaller set, some vertex $q$ of the
larger occurs in all their selected incident pairs in the sense that
$\{p,q\}$ belongs to the chosen neighbourhood for every $p$ in the
smaller set. Every neighbourhood of $q$ contains such a pair.

## 648 and 953. More properties of the combined example

In the combined space for 37, choose at each $p$ a basic neighbourhood
inside a member $U_p$ of the given cover. For each cover member $U$ put
$P_U=\{p:U_p=U\}$. When choosing the neighbourhood at $p$, additionally
test the indicator coordinate of $P_{U_p}$. Group by $U_p$ and assign each
still uncovered isolated point to one covering member. The resulting open
$W_U$ has no new isolated points in its closure. For $p\notin P_U$ the
chosen neighbourhood at $p$ restricted by the test $d(1_{P_U})=0$
misses the entire group for $U$, as well as all the leftover isolated
points. This proves $\overline{W_U}\subseteq U$. The D-space argument
still works, giving 648. With arbitrary infinite supports the same
argument and the disjoint finite-cover refinements give a normal D-space
failing meta-Lindelöfness, as required for 953.

## 693. A chain with a continuum of limit points

On a copy of $\mathbb N$ use the open tails $[k,\infty)$ and the empty set.
Adjoin one point $p$ per real number, with basic neighbourhoods
$\{p\}\cup[k,\infty)$. These points are closed discrete as a set.
Continuous real functions are constant along the chain by specialisation,
and the chain converges to each added point. For a cover, choose a
subordinate basic neighbourhood of threshold $k_p$ at each added point.
The whole chain is subordinate to a cover member at zero. Use the chain
as one refining member and raise all chosen thresholds to at least $n$
at stage $n$. Added points have order one throughout. A chain point $m$
has order one at stage $m+1$. This gives subparacompactness.

## 231, 256, 332 and 714. Other small factors

For **231**, take the product of $\mathbb Q$ with the Sierpiński space
having a least point $a$ and an open singleton $\{b\}$. The projection
to the rationals is open, so there is no compact neighbourhood. The
specialisation from $b$ to $a$ in a vertical fibre is strict, ruling
out $R_0$. Any open cover contains a member covering the whole fibre
at $q$ for each rational $q$, by considering $(q,a)$. At the stage
indexed by $q$ retain this member and delete the closed fibre from
all the others. This gives the order-one condition on the fibre.

For **256**, use instead a countably infinite cofinite space. It is
compact, so the finite-rectangle argument used for 776 works also with
star-finite refinements of the horizontal cover on $\mathbb Q$. Every
refining set meets sets from just finitely many horizontal members,
each carrying a finite list. A vertical fibre is a closed irreducible
set with no generic point. Again the projection is open.

For **332 and 714**, use the three points $a,b,c$ with the only proper
nonempty open set $\{b,c\}$. Take the product with $\mathbb Q$ or
the circle respectively. The points $b,c$ are indistinguishable.
This factor is contractible to $a$, by using the identity before
the last time and the constant map at that time. Thus the second
product has the homology of the circle. The first has no compact
neighbourhood by projection.

Both bases are D-spaces. For the circle take a finite subcover from
the assigned neighbourhoods. For the rationals enumerate the points
and select a point exactly when it is outside the previously selected
neighbourhoods. Each point belongs to an assigned open set meeting
only finitely many selected points, since later choices miss this
set. The selected set is therefore closed discrete. Apply the D-space
property on the closed slice at $a$. Each assigned open containing
a point of this slice contains the whole fibre over that point.
The chosen closed discrete subset thus suffices in the product.

## 268, 436, 468, 706, 757 and 850. Discrete layers over a compact space

Take $B=\beta\mathbb N\setminus\mathbb N$. This compact Hausdorff space
has no isolated points, since any clopen neighbourhood contains the
remainders of two disjoint infinite subsets of $\mathbb N$. It has no
injective convergent sequence. Indeed if distinct ultrafilters converged,
pass to a subsequence in pairwise disjoint clopens missing the limit,
choosing each new term outside the earlier finitely many clopens.
Taking the union of the natural-number traces of the even clopens
gives a clopen in $\beta\mathbb N$ splitting the subsequence, impossible.
Its cardinality is $2^{\mathfrak c}$, and it maps continuously onto
$[0,1]$ by extending a sequence with all tails dense.

Use $X=\mathbb Z\times B$. An open neighbourhood base at $(n,b)$ is
$$
\{(n,b)\}\cup\{(m,c):m<n,\ c\in V\},
$$
where $V$ is open in $B$ and contains $b$. These are indeed basic
opens, since at lower points one can use the same $V$. Every layer
is discrete as a subspace. Each open is downward closed in the integer
coordinate and the projection to $B$ is continuous.

Every compact set $K$ is bounded above in height, by the open cover
of all upper-bounded initial segments. Its intersection with any
finitely many consecutive layers ending at that bound is compact,
since lower initial segments are open. A compact set in finitely
many layers is finite. The highest layer contributes only finitely
many points since it is closed discrete there. If a lower layer
contributes infinitely many points but higher layers only finitely
many, take infinitely many of its coordinates whose closure in $B$
avoids all the finitely many higher coordinates. This is possible
because every infinite subset of $B$ has infinitely many accumulation
points. Otherwise take a countably infinite subset. If its accumulation
points are finite, disjoint closed neighbourhoods of these points
give an infinite subsequence with only one accumulation point and
therefore convergent, by compactness. Now the chosen lower-layer
points are closed discrete in the compact set, a contradiction.
Consequently the projection of $K$ is countable and compact. It must
be finite, since an infinite countable compact Hausdorff space is
metrizable and contains a nontrivial convergent sequence.

Thus no compact set contains a nonempty open and countably many
compact sets cannot cover $X$. Each layer witnesses failure of
hereditary Lindelöfness. No nonempty closed set is discrete, as
a closed set containing $(n,b)$ contains $(n+1,b)$ as well and
every neighbourhood of the latter contains the former. This gives
collectionwise Hausdorffness. The space is disconnected by projection.
Its cardinality is below every measurable cardinal. A countably
complete ultrafilter decides any binary code of countable length, and
is also closed under continuum many intersections. Otherwise the
least index of a failed condition would give a nonprincipal countably
complete ultrafilter on a set of size continuum. Apply this to
binary codes of length continuum.

On turn $n\ge1$ of the $k$-Menger game, for each tuple in $B^n$
choose a cover member containing the corresponding $n$ points at
height $n+1$. Its trace at height $n$ contains ordinary neighbourhoods
of all these coordinates. By compactness of $B^n$ finitely many such
members suffice to cover in a single member any $n$ points of that
layer. This selection depends only on the turn and the cover.
Every compact set is eventually covered in one member by downward
closure, the upper bound and finiteness of the projection. This gives
Markov $k$-Menger. Conversely pull back the small-measure offers of
24 along $X\to B\to[0,1]$. The finite projection property makes
them $k$-covers, and surjectivity rules out $k$-Rothberger.

For **309 and 647**, take the closed extension of $X$ times the unit
square and the circle respectively. The closed extension and compact
product preserve the Markov $k$-Menger strategy by the same current-turn
rules used for 137. This implies Markov Menger by replacing each cover
lacking a finite subcover by its finite unions and unpacking the
selected unions. If any offered cover has a finite subcover choose one
immediately. The closed copy of $X$ rules out $\sigma$-compactness.
The square supplies injective paths as for 85 and the product with
the circle has the homotopy type of the circle.

## 603 and 897. Making the layers rigid

Use $B=\beta\mathbb N$ itself and the nonnegative integer layers only.
The preceding proofs that compact sets are finite and that Markov
$k$-Menger holds still apply. For each principal ultrafilter $i$, attach
two finite chains with common minimum $(0,i)$ and with one and $i+2$
further points, respectively. Use the final topology with respect to the
original space and the attached chains, each chain carrying its upper
set topology. Collapsing the chains back to their minima is continuous,
so compact sets in this extension are finite. Restrict a $k$-cover
to the old subspace. No trace can be the whole subspace since any open
containing a minimum contains both attached chains. The traces form a
$k$-cover, and the old Markov selections lift to winning selections
since covering each collapsed image covers the original set.

To check rigidity use the order in which $x\le y$ means every
neighbourhood of $x$ contains $y$. In the original space this is
exactly reverse height order on each vertical fibre, with different
fibres incomparable. The new orders simply attach the stated chains
above the minima. A homeomorphism must preserve the points with two
distinct immediate successors. These are exactly the attachment points,
distinguished individually by the lengths of their branches. Thus the
homeomorphism fixes all attached points and preserves the old
subspace. There it permutes the fibres by some bijection $f$ of $B$,
preserving heights since each reverse copy of $\mathbb N$ is rigid.
For an open $V$ of $B$ and $b$ with $f(b)\in V$, apply continuity at
$(1,b)$ to the preimage of the vertical cylinder over $V$. Its trace
in layer zero contains an ordinary neighbourhood of $b$ inside
$f^{-1}(V)$. Hence $f$ is continuous and fixes a dense set of principal
ultrafilters. Since $B$ is Hausdorff, $f$ is the identity.

## 110, 386, 558, 823 and 824. Variable heights

Modify the [Hofmann–Lawson space](../../content/spaces/hofmann-lawson-space/index.md)
by using $B=\beta\mathbb N\setminus\mathbb N$ instead of the unit interval
as its base. Every infinite closed subset of $B$ has size
$2^{\mathfrak c}$. Indeed choose points in countably many disjoint
clopens meeting it, by successively splitting off a clopen part and
keeping an infinite part. The clopens may be taken in $\beta\mathbb N$.
The extension of this sequence to $\beta\mathbb N$ is injective, since
any two disjoint subsets of the sequence lie in disjoint clopens
obtained by uniting the respective natural-number traces.

There are at most $2^{\mathfrak c}$ pairs consisting of an infinite
closed subset $C$ and an upper semicontinuous function
$h:C\to(0,1)$, by the clopen base of size continuum and the countable
family of closed tests $\{h\ge q\}$ for rational $q$. For each pair
choose a fresh $b\in C$ by transfinite recursion. At $b$ permit only
irrational heights if $h(b)$ is rational, and only rational heights
otherwise. At unused points permit the rational heights. Let $Z$
be the resulting subspace of $B\times(0,1)$ using lower rays in the
second factor.

Each compact set projects to a finite subset of $B$. Its projection
is closed, each nonempty vertical section has a maximum by compactness,
and these maxima are upper semicontinuous because the part of the
compact set above any closed height threshold has closed projection.
An infinite projection would contradict the choice of heights. In
particular $Z$ is nowhere locally compact and not $\sigma$-compact.
It is not compactly coherent either. Every union of fibres has closed
trace on compact sets by the finite projection property, but the
projection is open and the base is not discrete.

Yet $Z$ is core-compact. Inside an open rectangle at a point take a
smaller rectangle with clopen horizontal part $D$ and threshold $r$
strictly below the larger threshold. For each $b\in D$ pick a permitted
height strictly between the thresholds. A member of any given open
cover of the larger rectangle containing that point covers all heights
below $r$ over a neighbourhood of $b$. Compactness of $D$ completes
the finite selection.

It is Markov $k$-Menger. On turn $n\ge2$, for each tuple in $B^n$
pick a cover member containing a point over each of its coordinates
with height above $1-1/n$. The member covers all heights below that
threshold over ordinary neighbourhoods of the coordinates. Use
compactness of $B^n$ to select finitely many members accordingly.
Each compact subset eventually has at most $n$ projected points and
height bounded by a number strictly below $1-1/n$. Thus some single
selection covers it.

For **558**, allow also height zero everywhere, using lower rays in
$[0,1)$. The same core-compactness proof applies. The part of any
compact set at or above any positive threshold still projects to
finitely many coordinates, so no compact set has interior. The dense
level zero is compact Hausdorff and Baire, giving second category.
For **824**, take the sum of copies of $Z$ multiplied by indiscrete
spaces of sizes $1,2,3,\ldots$. The open sets in each summand are
full preimages and compactness is detected on projection, preserving
both core-compactness and absence of compact neighbourhoods. The
original space is $T_0$, so the sizes of the indistinguishability
classes distinguish infinitely many orbits.

## 42, 544 and 841. Countable deletions within compact rows

Begin with countably many open rows, each consisting of a copy of $Y$
from 24 with one extra point $q_n$ whose neighbourhoods are cofinite
in the row. Thus each row is compact. Add a point $p$. The columns
are indexed by $t\in[0,1]$ and contain the points labelled $t$ in
each row. At $p$ take basic neighbourhoods consisting of $p$ and all
column points of all rows from some $N$ onwards, except for countably
many omitted points with only finitely many omissions per column.
These neighbourhoods omit every $q_n$. Their row traces are open
by the countable-deletion topology.

Each column together with $p$ is compact. Every compact subset lies
in $p$ together with finitely many rows and columns. Indeed the $q_n$
are closed discrete. Infinitely many column points with all row and
all column indices distinct would likewise be closed discrete, since
they can be omitted at $p$ and individually excluded in the rows.
The space is $\sigma$-compact. It is strategically Rothberger for
ordinary covers. Cover $p$ once, allocate infinitely many turns to
each row, and in each row first cover $q_n$ and then its finitely
many remaining points.

On turn $m$ of the $k$-Menger game retain only those cover members
containing $p$ and the first $m$ whole rows. For each such member $U$
form the set $V_U$ of labels $t$ whose column is contained in $U$.
It is open in $Y$. Indeed membership requires belonging to finitely
many open row traces and avoiding a countable set of omitted labels
in the remaining rows. Any finite set of labels is contained in some
$V_U$, since its columns together with $p$ and the required rows
form a compact set. The finite selection strategy for 24 applies
to these $V_U$, even allowing the whole set of labels as a member.
Play the corresponding $U$. Every finite set of labels is eventually
covered together each turn, so this wins by the compact set description.

In contrast, on turn $m$ offer all opens obtained by choosing any
one row, retaining in that row just an ordinary open set of labels
of length less than $2^{-m-2}$ and omitting its $q_n$, and retaining
everything outside that row. This is a $k$-cover since the exceptional
row may avoid the finitely many required rows and its small open
may contain all the finitely many required labels. With only one
selection per turn some label lies in none of the chosen small opens.
Its column together with $p$ lies in no selected member.

## 83. Ordinal layers

Use the nonnegative layers of 268 with $B=[0,\omega_1]$ in its order
topology. Markov Menger holds by choosing, on turn $n$, finitely many
cover members covering layer $n$. This is possible because members
at level $n+1$ cover level $n$ by ordinary neighbourhoods in the
compact space $B$. To show Rothberger, allocate infinitely many turns
to each layer. On those turns select a member at the next layer
above the largest ordinal still to cover, using the uncovered
closed subset of $B$ left after removing just the ordinary open
neighbourhoods so far obtained from these choices. Its maximum strictly
decreases until the remainder is empty.

Every compact subset is countable. Its top layer is finite as before.
Suppose a lower layer contains uncountably many coordinates while the
higher layers contain countably many. Some countable limit ordinal
outside those higher coordinates is approached by an increasing
sequence of the lower coordinates. Indeed start above the supremum
of all the countable higher coordinates and take any strictly increasing
sequence of countable ordinals from the given layer. Its supremum is
still countable. The sequence of points is closed discrete in the
compact set after discarding any terms among the higher coordinates.
This contradicts compactness and rules out $\sigma$-compactness.

## 148, 303 and 606. Two directions of convergence

Take isolated points $x_{\alpha,n}$ for $\alpha<\omega_1$, $n\in\mathbb N$.
Adjoin a point $q_n$ to each row, with cofinite row neighbourhoods.
Adjoin a point $p$ with neighbourhoods containing all but finitely many
points of each column, and containing every point of all but countably
many columns. These basic neighbourhoods need contain no $q_n$.
Each row with its $q_n$ is compact and each column with $p$ is
compact. The whole space is $\sigma$-compact.

Every compact subset lies in finitely many such rows and columns
together with $p$. Indeed the $q_n$ form a closed discrete set.
If finitely many rows and columns do not cover the isolated points
of a compact set, choose infinitely many of its isolated points with
distinct row and distinct column indices. They form a closed discrete
set since they can all be omitted at $p$, and at most one needs to
be omitted at each $q_n$.

On turn $n$ of the $k$-Rothberger game require a cover member containing
$p$, the first $n$ full compact rows and the first $n$ compact columns
from every earlier list of incomplete columns. Each list is countable
by the neighbourhood condition at $p$. A fixed compact set lies in the
selected member eventually, by the finite description above. This is
a winning strategy.

Fix a turn of a proposed Markov $k$-Menger strategy. There can be only
finitely many columns guaranteed to be covered in single members on
this turn. Otherwise choose countably many such columns and a point
of each in distinct rows. For the resulting closed discrete set $D$,
the complements of $D\setminus F$ for finite $F\subseteq D$ form a
$k$-cover. A finite selection misses almost all the chosen points.
Thus there is a column never guaranteed. On each turn choose a cover
making the response fail to cover this compact column in any one
member. This defeats the strategy, ruling out Markov $k$-Menger and
hence also Markov $k$-Rothberger.

## 307. Compact Hausdorff tests in a P-space

Every compactly generated P-space $X$ is Alexandrov. Given a continuous
map $f:K\to X$ with $K$ compact Hausdorff, let $D=\bigcup_i f^{-1}(F_i)$
for any family of closed subsets $F_i$ of $X$. Suppose $z\in\overline D
\setminus D$. Starting with $U_0=K$, choose $z_n\in U_n\cap f^{-1}(F_{i_n})$
and then a neighbourhood $U_{n+1}$ of $z$ whose closure lies in
$U_n\setminus f^{-1}(F_{i_n})$, using regularity. A cluster point of
$(z_n)$ belongs to every $\overline{U_n}$, so it lies outside
$\bigcup_n f^{-1}(F_{i_n})$. Yet this union is closed by the P-space
property and contains every term, a contradiction. Thus $D$ is closed.
Compact generation makes $\bigcup_i F_i$ closed in $X$ and the claim
follows by taking complements. In particular the least neighbourhoods
are compact open sets forming a base.

## 338, 346, 399, 437, 630, 679, 694 and 985. Selection on P-spaces

Every Lindelöf P-space $X$ is $\omega$-Lindelöf by its
[finite powers](../../content/theorems/p-space-lindelof-finite-products.md).
For any countable $\omega$-cover $\mathcal U$, and any set $A$ finitely
covered by each open cover, some single member of $\mathcal U$ contains
$A$. Indeed at each $x$ intersect all members containing $x$, an open
neighbourhood by the P-space property. Finitely many of these suffice
on $A$. Some member of $\mathcal U$ contains their finitely many centres,
hence all those intersections. In particular a countable $\omega$-cover
is a $k$-cover.

For a sequence of $\omega$-covers, take all intersections formed by
choosing one member at each turn. These opens form an $\omega$-cover.
Take a countable $\omega$-subcover and enumerate it. On turn $n$ use
the $n$th factor of the $n$th intersection. These choices form a
countable $\omega$-cover, hence a $k$-cover. This proves both
$\omega$-Rothberger and $k$-Rothberger, since every $k$-cover is an
$\omega$-cover. Ordinary Rothberger follows also by the analogous
argument with ordinary covers and Lindelöfness.

Now suppose $X$ is $\sigma$-relatively compact, hence Lindelöf, and
write $X=\bigcup_n A_n$ with $A_n$ as in the first paragraph. Each
$A_n$ is contained in the saturation of a finite set. Otherwise the
opens missing at least one point of $A_n$ form an $\omega$-cover.
A countable $\omega$-subcover contradicts the first paragraph. Thus
there is a countable set of points whose individual saturations cover
$X$. In the ordinary game cover one such point per turn for Markov
Rothberger. In the $k$-game require the first $n$ of them on turn $n$.
The resulting selections form a countable $\omega$-cover and hence
a $k$-cover. This gives Markov $k$-Rothberger and therefore
[hemicompactness](../../content/theorems/markov-k-rothberger-implies-hemicompact.md).
The argument for the empty space needs no points since every legal
ordinary cover is nonempty and no $k$-cover exists. Both Markov Menger
and $\sigma$-compactness imply $\sigma$-relative compactness. For Markov
Menger take the sets of points guaranteed to be covered on each turn.

## 278. The cone on the Sorgenfrey line

Collapse $Y\times\{1\}$ in $Y\times[0,1]$, where $Y$ is the
[Sorgenfrey line](../../content/spaces/sorgenfrey-line/index.md). The product
is regular Lindelöf, hence normal. The quotient is Lindelöf and normal
$T_1$, since the quotient map is closed and the fibres are closed.
Consequently it is strongly paracompact. The vertical segments give paths
to the cone point. Its square has the Sorgenfrey plane as a closed
subspace, so is not Lindelöf by the uncountable closed discrete
antidiagonal. This
[rules out $\omega$-Lindelöfness](../../content/theorems/omega-lindelof-finite-powers.md).

## 643. Countable supports in a Cantor cube

Take the points of $2^{\mathbb R}$ of countable support. Every countable
set lies in a closed compact subcube, by taking the union of its supports.
Thus the space is $\omega$-bounded. Its dense subspace of points of
[finite support](../../content/spaces/sigma-product-cantor-cube-reals/countable-chain-condition.md)
satisfies the countable chain condition, so the whole space does.

The cover by the sets requiring value zero at a single coordinate has
no finite subcover. In a point-finite open refinement we could choose
points $x_n$ successively outside all members meeting earlier choices,
since at each step there would be only finitely many such members.
Each refining member would meet the resulting set at most once.
This would give an infinite closed discrete subset inside the compact
closure of a countable set, a contradiction.

## Remaining difficulties with refinements

These are unsuccessful attempts only. They are separate from the
candidate resolutions in the outcome list.

* For 78 and 208 the independent-choice construction of 430 and 745
  has too much disjointness. Each row of points is closed discrete,
  as is the set of centres. For each closed discrete layer one can
  give all its points order one in a single open refinement, by taking
  subordinate isolating neighbourhoods and covering the complement
  separately. Conversely the dense trace construction for 852 prevents
  even countable metacompactness. It would be necessary to retain a
  failure of finite order across uncountable covers while allowing
  prescribed countable groupings of the centres.
* For 96 and 168 the construction at 10 illustrates a difficulty with
  requiring the refinement to be locally countable. Apply such a
  refinement to the cover by single-centre sets. At each centre
  shrink its chosen refining neighbourhood to meet only countably
  many other chosen neighbourhoods. The resulting intersection graph
  has countable components. Their unions are disjoint, and within
  each component the cover by the chosen neighbourhoods is countable.
  In this model all leftover points are isolated. In particular, to
  obstruct metacompactness one needs a mechanism surviving this
  decomposition. Also, any locally relatively compact example for
  either rank is excluded by the argument for 157.
* For 167, 536, 618 and 940 a D-space supplies a closed discrete
  kernel for the neighbourhood assignment. Even if the kernel has
  a discrete open expansion, intersecting those expanded sets with
  the assigned neighbourhoods can destroy coverage. The sets remaining
  uncovered are closed, but repeating the procedure gives no countable
  bound on how many repetitions will suffice. The compact rows in 84
  avoid this problem at the expense of normality.
* For 232, 623 and 915 the chain of origins gives a sharp diagonal
  obstruction in a path connected space. Distinct origins on the
  chain cannot lie on a common arc since the image of an arc is
  Hausdorff. The cover by the basic neighbourhoods used for the
  diagonal obstruction, together with the complement of the chain,
  admits no shrinking. The closure of any open set containing an
  origin contains a whole final segment of origins.
* For 400, 456, 665 and 918 the common-limit construction for 60
  fails the singleton $G_\delta$ requirement. Giving each centre
  a countable decreasing local sequence of neighbourhoods with
  singleton intersection would lose the shared-point obstruction.
  Indeed, index the countably many centres by $i$ and use the $n$th
  neighbourhood simultaneously for all $i$ at stage $n$. With two
  centres each isolated point can then avoid both neighbourhoods
  at some stage. For infinitely many centres this only gives
  eventual avoidance separately, which need not be uniform.
* For 420 a shrinking gives a closed refinement by taking the closures,
  but the original point-countable refinement need not be locally
  finite. Thus the union of even one initial segment of the closed
  family may fail to be closed. This blocks the disjointification
  used in 614.
* For 533 the compact graph construction has a Baire obstruction to
  finite order, but its closed boundary interval also obstructs
  Rothberger selection. The boundary need not be closed in every
  compactification model, so here it matters that all added points
  have neighbourhoods missing it.
* For 844 the space in 58 and 253 gives disjoint clopen refinements
  only for countable covers. The stage construction for countably
  many pieces uses countability of possible prescriptions on a
  finite root. Allowing uncountably many pieces loses that argument
  for ccc. For 865 passing to the cone ensures path connectedness,
  but away from the apex a path has a continuous projection to the
  base. A point with no connected neighbourhood in the base cannot
  gain path connected neighbourhoods there by taking this cone.
* For 687 the compact semi-Hausdorff example for 60 cannot have a
  KC square. Its diagonal is compact and nonclosed. The compact
  graph example removes the coincidence obstruction for compact
  Hausdorff domains, but retains a non-Hausdorff compact subspace.
* For 752 a metric core with different limits having dense open
  traces gives many points of high order. It also makes those
  limits inseparable by disjoint opens, violating $R_1$ in the
  $T_1$ examples above. The alternative route through locally
  finite shrinkings is unavailable from a point-finite open
  refinement alone.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
