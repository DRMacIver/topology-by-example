# A sufficient colouring criterion for a Polish example

This is a conditional construction for the [two-core question](research-account.md#what-remains-plausible-and-what-would-count-as-progress).
The constancy assertion below is **false**, as shown in the final section. The reduction is an informal
argument, not a verified example. It uses the
[thin strip seed](../conjecture-5-countable-carriers.md#1-seed-data),
including its [boundary deletion property](archive/n-light-fibers.md#7-boundary-port-deletion-in-the-thin-split-baire-implementation).

## The colouring question

Let $K=2^{\mathbb N}$ and identify its elements with subsets of $\mathbb N$.
Take a free ultrafilter $\mathcal U$ and a dense family $P\subseteq\mathcal U$
such that each member of $\mathcal U$ contains a member of $P$.
Let $G=C(K,\mathbb N)$ with discrete target. This is a countable set since
each function depends on finitely many bits. Put
$$
H_n=\{f\in G:\ n\notin x\Longrightarrow f(x)=n\}.
$$
Here the implication must hold for all $x\in K$. The $H_n$ are disjoint
by evaluation at the empty set, and each contains the constant $n$.

Allow countably many tests. One test consists of a function $f\in G$
and maps $g_i:\mathbb N^{\mathbb N}\to G$ for $i\in\mathbb N$ which are
continuous with $G$ taken discrete. For each $x\in P$ and each parameter
$t$ we require a neighbourhood $V$ of $t$ and a bound $m$ such that
$$
g_i(s)(x)=f(x)\qquad(s\in V,\ i\ge m).
$$
The neighbourhood and bound may depend on $x$ and $t$.

Write $N_i$ for the cylinder where the first $i$ bits vanish.
For each $f$ choose $r_i(f)$ equal to $f$ off $N_i$ and equal on $N_i$
to a fresh constant greater than $\max f$, distinct for different $i$.
Include the constant-parameter test $g_i=r_i(f)$ for each $f$.
These are allowed since $\varnothing\notin P$.

**Sufficient condition.** Can one choose the data so that for each
$J\subseteq\mathbb N$ of size at most one, every colouring $c:G\to 2$
satisfying both conditions below is constant?

1. On each $H_n$ with $n\notin J$, the colour is constant. Different
   $H_n$ are not required to have the same colour.
2. For every test and every parameter $t$, $c(g_i(t))$ is eventually $c(f)$.

The local uniformity required of the evaluations in the test definition
is stronger than the pointwise requirement on the colouring.
Only the displayed evaluations need the stronger property.

For instance, one may test perturbations supported near a continuously
parametrized family of compact subsets of $K\setminus P$. For a continuous
map $t\mapsto L_t$ into the Vietoris hyperspace of nonempty compact sets,
let $M_i(t)$ be the union of the length-$i$ cylinders meeting $L_t$.
Its value is locally constant. A second Baire parameter can select, at
each $i$, any function agreeing with $f$ off $M_i(t)$, using a fixed
enumeration for each possible cylinder union. Interleave the two
parameters. For fixed $x\in P$ some $M_m(t)$ misses $x$, and this
persists locally for every $i\ge m$ by nesting. Thus this is an allowed
test. No simultaneous parametrization of all compact subsets of the
complement is assumed.

## Realizing tests

Use copies of the totally disconnected Polish seed $Z$ with continuous
projection $p$ to Baire space. Its countable closed discrete ports project
bijectively onto a dense set, and each port is the sole point in its
projection fibre. Binary continuous maps on a copy factor continuously
through the projection, also after a port deletion with the corresponding
projected point removed.

Start with vertices $b_f$ for $f\in G$ and vertices $a_n$ for
$n\in\mathbb N$. Denote the latter set by $A$. Give $b_f$ label $f$.
Every port called fresh creates a distinct new vertex with the indicated
label. No two ports of the same piece are ever identified.

For each test use one piece with all ports fresh. Identify its projection
space with the product of two Baire spaces with coordinates $(t,u)$.
On $u=0^\infty$ give the piece label $f$. Else let $i$ be the first
nonzero position of $u$. Give it label $g_i(t)$ for an odd entry and
$f$ for an even entry. Pull this assignment back by $p$. Each evaluation
at $x\in P$ is continuous by the local uniformity condition. The assignment
is locally constant away from the zero slice.

Suppose a continuous binary colouring on the piece has port colours
prescribed by a common $c$ of their labels. Its continuous factor on the
projection space must have colour $c$ of the label off the zero slice,
by density of the projected ports there. Approaching $(t,0^\infty)$ with
even and odd entries forces condition 2 for this $t$. This argument does
not assume that any port projects to the zero slice.

## Enforcing label equalities

A fan piece has one port as apex and distinct selected ports converging
to it in projection. In Baire coordinates centred at the projected apex
choose a selected port in each shell of first difference $i$, by density.
All points of that shell have label $r_i(f)$ for a fixed $f$. Identify
the selected port with $b_{r_i(f)}$ and give all other shell ports fresh
vertices. The apex is the only point outside the shells.

* At every labelled vertex of label $f$, including $b_f$, attach a fan
  with this apex and this $f$. Repeat for newly created vertices in
  successive rounds, so each receives exactly one such fan.
* At $a_n$ attach a fan for every $f\in H_n$. These apices have no
  $G$-label. All fans at them use the same reference vertices as above.

In a continuous binary colouring, the colours of $b_{r_i(f)}$ converge
to the colour of $b_f$ by the fan at $b_f$. They must converge to the same
colour at every other apex using $f$. Thus each fresh vertex has the
colour of its label's reference vertex, and a surviving $a_n$ makes all
reference colours in $H_n$ equal. The fan at $b_f$ also ensures that
the resulting reference colouring passes the constant-parameter tests.

## Metric and continuity at shared vertices

There are countably many pieces. Give each a compatible bounded complete
metric with distinct ports at distance one, as in the
[metric normalization](../conjecture-5-countable-carriers.md#3-a-connected-polish-resolution).
On fan pieces also add the pullback pseudometric of the shell index in
the convergent sequence $\{0\}\cup\{1/(i+1):i\in\mathbb N\}$, with the
apex at zero. Truncate at one. The shell map is continuous, so this
preserves compatibility and completeness. Glue by the shortest chain metric.
Excursions between distinct vertices cost at least one. Hence each piece
is isometric, all vertices form a closed discrete set, and a small ball
at a vertex sees only incident pieces. A Cauchy sequence approaching the
vertex set converges to one vertex. Otherwise a tail stays in one piece.
The resulting space $X$ is Polish.

For $x\in P$ define $e_x$ on the labelled part $X\setminus A$ by evaluation
at $x$. Extend it to all $a_n$ with $n\notin x$ by value $n$. On this
domain it is continuous. Indeed, outside vertices this follows piecewise.
Each fresh vertex has only its original piece and its own fan. At a
reference vertex $b_g$ there is one apex fan, and in every other incident
piece it is a selected shell port. The shell index $i$ there satisfies
$r_i(f)=g$ for some $f$. To ensure a uniform bound on these indices choose
the fresh constant in $r_i(f)$ to exceed $i$ as well as $\max f$.
Then $i<\max g$ and the shell pseudometric gives a uniform neighbourhood
remaining in the same shell. At $a_n$ with $n\notin x$ all sufficiently
late shells have value $n$ uniformly over $f\in H_n$, since $x$ eventually
lies outside $N_i$. This checks continuity at arbitrarily high valence.

## Connectedness and dispersion

Assume the sufficient condition. The reference colouring in any continuous
binary colouring of $X$ or $X\setminus\{a_n\}$ is constant by the tests and
fan equalities. Every surviving port therefore has this colour. The
projected surviving ports are dense in the remaining projection space
even in the punctured fans. Factorization makes the entire colouring
constant. Thus these spaces are connected.

Two elementary observations verify the dispersion claims.

* On $X\setminus A$ a connected set has a single $G$-label, since all
  evaluations on the dense set $P$ are continuous there. For a fixed
  label, each fan piece meets at most one old vertex of that label.
  Its selected labels are pairwise distinct and differ from the label
  of its apex, if present. Test pieces use only fresh ports.
* Deleting all reference vertices $b_f$ leaves each fan incident with
  at most its apex among old vertices. Again test pieces start separately.

In either restriction the remaining parts of the pieces are totally
disconnected and attached along a forest. More explicitly, begin with the
separate test pieces and remaining original vertices, then add the fans
in order of creation. Every addition meets the previous union in at most
one vertex. Distinct trees are relatively open since small balls stay
within a piece or at incident pieces. Within a tree retract onto any one
piece by collapsing each branch to its attachment point. This map is
continuous by the same local ball description, and the retractions
separate points along finite incidence paths. Thus both complements are
totally disconnected.

Let $C$ be nondegenerate and connected. Its trace $I=\{n:a_n\in C\}$
is nonempty. If $I\notin\mathcal U$, choose $x\in P$ disjoint from $I$.
Then $e_x$ is defined on $C$ and takes distinct values at distinct
$a_n$ in $C$, so $I=\{n\}$ is a singleton. Choose an $x\in P$ missing
$n$ inside $N_i$ for each given $i$, using density. In every fan at
$a_n$ this distinguishes the entire $i$th shell from $a_n$, since
$f\in H_n$ and the fresh constant exceeds $\max f\ge n$.
Consequently $C$ meets no shell in any incident fan, isolating $a_n$
in $C$, a contradiction. Thus every nondegenerate connected subset has
ultrafilter-large trace. Any two meet, proving biconnectedness.

Finally take two copies sharing just the $a_n$, with the same metric
gluing. The argument on traces is unchanged, and deleting both copies'
reference vertices still leaves a forest, with the common apices as
roots. Deleting $A$ leaves separate totally disconnected copies.
No point disperses this double. Outside $A$ the other copy survives,
and at $a_n$ a punctured connected copy survives. The two cores are
closed countable discrete and disjoint.

## Obstructions to the colouring condition

Let $Q$ consist of all $x\in K$ such that for every test and each $t$,
$g_i(t)(x)=f(x)$ eventually. This time the bound may depend on $t$,
with no neighbourhood requirement. Then $P\subseteq Q$, and $Q$ is
coanalytic since failure has a parameter witness with a Borel test.

**Necessarily $Q\subseteq\mathcal U$.** Otherwise choose $x\in Q$ outside
the ultrafilter and $y\in P$ disjoint from $x$. If $x=\varnothing$,
colour by whether $f(x)=0$. This is constant on each $H_n$ and passes
every test. Otherwise fix $a\in x$ and $b\in y$, and colour by the
conjunction $f(x)=a$ and $f(y)=b$. This is nonconstant since clopens
separate $x,y$. It vanishes on every $H_n$. Indeed for $n\notin x$ the
first equality fails, and for $n\in x$ the second fails. Again the
colouring passes every test.

**Probability obstruction.** Suppose a Borel probability $\mu$ on $K$
gives measure zero to each individual divergence set
$$
\{x:g_i(t)(x)\ne f(x)\text{ infinitely often}\}
$$
and $\inf_{n\ne a}\mu\{x:n\notin x\}=\delta>0$ for some $a$.
Choose $1-\delta<r<1$ different from all countably many numbers
$\mu\{x:f(x)=a\}$ for $f\in G$. Colour by whether this number exceeds
$r$. The colouring is nonconstant on constant functions. It vanishes on
$H_n$ for $n\ne a$ and passes each test by bounded convergence. This
refutes the condition for $J=\{a\}$.

In particular $P=\mathcal U$ never works. Every Borel subset of
$K\setminus\mathcal U$ is null for fair coin measure. Indeed, saturating
such a set under finite changes gives a Borel tail event still disjoint
from $\mathcal U$. It has measure zero or one by the zero-one law,
and its image under bitwise complementation is disjoint from it and
has the same measure. Each divergence set is Borel and disjoint from
$P$, so the probability obstruction applies with $\delta=1/2$.

**Countably many compact parameter families cannot suffice.** Give $G$ the
Hausdorff topology of pointwise convergence on $P$. Each $H_n$ is
closed by density of $P$ in the clopen region missing $n$. No convergent
sequence can visit infinitely many different $H_n$. Otherwise pass to
terms in $H_{n_j}$ for distinct indices. Split these indices into two
infinite parts. The complement of one part belongs to $\mathcal U$, so
some $x\in P$ misses that entire part. Along those terms the values at
$x$ equal the distinct $n_j$, contradicting convergence. Hence
$\bigcup_n H_n$ is sequentially closed.

Restrict a test to a nonempty compact parameter set $L$. For each
$x\in P$ the convergence at $x$ is uniform over $L$ by a finite subcover.
Hence any sequence $g_{i_j}(t_j)$ with $t_j\in L$ and $i_j\to\infty$
converges to $f$ in this topology. Moreover each $g_i(L)$ is finite,
so the union of a tail of these images with $\{f\}$ is compact.

Initially colour $\bigcup_n H_n$ zero and give colour one to the
function $x\mapsto\mathbf 1_{1\in x}$. Its value at $\varnothing$
is zero, but it does not vanish on all sets missing $0$, so it is
outside the union. Process a countable list of compact test restrictions
in order. Give the current limit $f$ a colour if necessary. The previously
coloured set of the opposite colour is sequentially closed, being a
finite union of compact sets and possibly the initial union.
It misses $g_i(L)$ for all sufficiently late $i$, by the convergence
just proved. Assign the limit colour to a whole tail of images, and
continue. Arbitrary colours on leftover points give a nonconstant
colouring satisfying every listed restriction and every fan equality.
Thus even a countable union of compact families of tests cannot force
constancy.

## Why the continuous-map shortcut fails

An earlier version incorrectly claimed an equivalence with requiring
local constancy under changes near the images of compact sets by a
continuous map from Baire space onto $K\setminus P$. The argument took
closures of tail disagreement sets in the product of parameter space
and $K$. The test hypothesis keeps $x$ fixed and gives no such joint
control. For example take $p\in P$, $f=0$, and let $g_i$ be the
parameter-independent indicator of the cylinder agreeing with $p$
up to but excluding bit $i$, then differing at bit $i$. These cylinders
are pairwise disjoint, so this is an allowed test, yet $p$ belongs to
the closure of every tail of the disagreement sets.

## A colouring for every allowed family of tests

In fact the original condition fails too. Give $P$ a finer second-countable
topology by adding to its usual base the following sets as a subbase.
For each test, each basic parameter cylinder $V$, and each integer $m$, use
$$
W(V,m)=\{x\in P:\ \forall s\in V\ \forall i\ge m,\ g_i(s)(x)=f(x)\}.
$$
There are only countably many of these sets. At each fixed parameter
$t$ the sets with $t\in V$ cover $P$ by the test hypothesis.
Thus on any compact subset of the refined space, convergence at $t$
is uniform in $x$, by a finite subcover.

Apply the [diagonal lemma](two-core-diagonal.md) to this refined space
with $S_x=x$. The convergent sequence together with its limit is compact
and has finite intersection. Adjoin one member of $P$ avoiding that
finite intersection, possible by freeness and cofinality. The resulting
compact family $L\subseteq P$ has empty intersection.

Choose any $a$ and put $c(g)=1$ exactly when $g$ is identically $a$ on
$L$. This is nonconstant on constant functions. For every $n\ne a$
there is an $x\in L$ missing $n$, so every member of $H_n$ takes value
$n$ there and has colour zero. This gives condition 1 for $J=\{a\}$.
The uniform convergence just proved gives condition 2. This refutes
the requested constancy for every choice of data.

In the proposed space this obstruction can also be read directly.
Off $a_a$ the condition that all $e_x$ for $x\in L$ take value $a$
is meant only on the labelled part, since some evaluations can be
undefined on other apices. Give every remaining apex colour zero.
On test pieces the condition is locally constant even on the zero slice,
by the finite subcover (intersect the finitely many parameter cylinders).
At labelled fan apices all sufficiently late shells have their apex
colour uniformly, by compactness of $L$ and $\varnothing\notin L$.
At a surviving $a_n$ use one $x\in L$ missing $n$, which gives colour
zero on all sufficiently late shells uniformly in the incident fan.
Selected shell ports have the same uniform neighbourhoods as in the
metric argument above. Thus the punctured space actually disconnects,
including for the double using the same colouring in both copies.
