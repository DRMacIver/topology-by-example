# A CH counterexample to the complete-metric biconnected conjecture

**Status, 4 December 2026:** the existence theorem is Lean-verified, with CH
as its sole hypothesis. The final declaration is
`TopologyByExample.Conj5Complete.exists_counterexample` in
[`Conj5Complete.lean`](../../lean/TopologyByExample/Spaces/CompleteMetricBiconnected.lean).
Section 6 records the implementation's explicit strip and metric normalization,
which replace the corresponding choices in the paper argument below.
No canonical theorem, space, or study resolution has been registered from it.

Assume the continuum hypothesis. There exists a nonseparable completely
metrizable space X which is biconnected, has more than one point, and remains
connected after deleting any finite set. In particular X has no dispersion
point. Thus the unrestricted statement in
[Conjecture 5](conjecture-5-complete-metric-biconnected.md) is false under CH.
This construction does not answer the separable question.

The construction has two parts. First, a modification of Miller's recursion
produces a metrizable carrier M with a countable dense set D such that any two
nondegenerate connected subsets meet in D. Unlike an arbitrary Miller carrier,
this one contains compact Cantor witnesses detecting every nonconstant coloring
of D after finite deletion. Second, a complete metric amalgam of Polish totally
disconnected pieces maps onto M. Its fibers over D are singletons and its other
fibers are totally disconnected. The Cantor witnesses force the amalgam and
all its finite punctures to be connected; the intersection property on M forces
biconnectedness upstairs.

The carrier uses the bucket-handle continuum and the graph-curve geometry
already proved in the repository's Miller modules. The Polish pieces use the
strip construction of Dijkstra and Lipham,
[*On cohesive almost zero-dimensional spaces*, Section 5.1](https://arxiv.org/pdf/2002.07010).
The required thinning and crossing arguments are proved below; they are not
being attributed to that paper as stated results.

## 1. Relative Cantor extension

### Abstract hypotheses and conclusion

Let K be a nonempty perfect compact metric space. Let R be an equivalence relation on K
written as the union of countably many closed symmetric relations R_n. Assume
every section R_n[x] is nowhere dense in K. Let D be a countable dense
R-independent set: distinct points of D are not R-related.

Let T be a countable compact R-independent subset of K with T contained in
D union {r}, where, if r is not in D, r is not R-related to any point of D.
Let B be an F_sigma meager subset of K such that T intersect B is contained in
D. Equivalently, choose closed nowhere-dense B_i whose union is B.

Then there is a Cantor set P in K such that:

1. T is contained in P, and D intersect P is dense in P.
2. P is R-independent.
3. P minus D is disjoint from B.
4. For every n, the compact set R_n[P] is nowhere dense. Consequently the
   saturation R[P] is meager and F_sigma.

One may additionally require P to lie in any prescribed nonempty open neighborhood of
T. Compact countability of T, rather than the special convergent-sequence
shape of the intended application, is sufficient.

The nowhere-dense sections are used only to make R_n[S] nowhere dense for a
countable compact reserved set S. No coordinate representation of R is needed.

### Two compactness observations

If S is countable and compact then R_n[S] is compact: it is the projection of
the compact set R_n intersect (S times K). It is a countable union of
nowhere-dense sections, hence meager. Since K is a Baire space, a closed meager
subset is nowhere dense. Thus R_n[S] is nowhere dense.

Write the off-diagonal relation R minus diagonal as a countable union of
compact subsets Q_j of K times K. This is possible because R is F_sigma and
the complement of the diagonal is open, hence F_sigma in a compact metric
space. Explicitly one may use

    Q_(n,m) = R_n intersect {(x,y): d(x,y) >= 1/m}.

If S is compact and R-independent, then (S times S) misses every Q_j.
For any finite set of indices there is an open neighborhood V of S such that
V times V misses those Q_j: otherwise pairs approaching S in the relevant
compact Q_j would have a limit in S times S. The same conclusion follows by
taking a sufficiently small metric neighborhood of S.

### Fusion invariant

Construct finite families of pairwise disjoint compact cells at successive
levels. Every cell has nonempty interior; every next-level cell lies in the
interior of a parent cell. Cells have diameter tending to zero, and every
parent has at least two children. Their finite unions are K_j.

Reserve a finite increasing collection A_j of selected points of D, and keep
S_j = T union A_j inside the union of the interiors of the cells. Every cell
at level j has a point of A_(j+1) added inside it. All reserved points are
retained forever. Since T union D is R-independent, every S_j is compact and
R-independent.

At stage j impose the following permanent restrictions:

* K_j times K_j misses Q_0 through Q_j.
* For each i <= j,

      K_j intersect B_i is contained in the 2^(-j)-neighborhood of T union A_i.

  Here B_i is registered before selecting the new points that enlarge A_i
  to A_(i+1); every D point selected at a later stage avoids B_i.
* Enumerate all pairs (n,V), where V ranges over a countable base of nonempty
  open subsets of K. At the stage handling (n,V), choose a nonempty open W
  with closure W contained in V and disjoint from R_n[S_j]. Permanently
  require all subsequent cells to avoid R_n[closure W].

Index shifts in A_i are immaterial; the essential fact is that for each B_i
there is one finite set of points selected before it was registered, and all
subsequently selected points avoid B_i.

### Carrying out one stage

Suppose the previous cells and finite reserved set have been constructed.
Inside each parent choose two distinct new points of D outside the finitely
many B_i already registered, and outside the previous countable compact
reserved set. These choices are possible: a finite union of closed nowhere-
dense sets and a countable compact set is nowhere dense, and D is dense.
The countable compact reserved set is nowhere dense because K is perfect
and no nonempty open subset of a perfect compact metric space is countable.
All old permanent restrictions hold on the parent interiors, so the new
points respect them automatically.

Let S be T together with all old and newly selected D points. This is compact
and R-independent. For the next saturation requirement (n,V), the first
compactness observation gives an open nonempty W with closure W contained
in V minus R_n[S]. Symmetry implies S misses R_n[closure W]. Since that set
is compact, an open neighborhood of S misses it too.

The second compactness observation gives an open neighborhood of S whose
square avoids the finitely many currently required Q_j.

For a registered B_i, all selected points added after registration avoid B_i.
The finitely many such points currently in S can be surrounded by open
neighborhoods disjoint from B_i. Around T and the finitely many earlier
points use neighborhoods inside the required small metric neighborhood of
T union A_i. Hence an open neighborhood O_i of S satisfies

    O_i intersect B_i subset N_(2^(-j))(T union A_i).

Intersect these finitely many neighborhoods with the previous parent
interiors and all the new permanent restrictions. This leaves an open
neighborhood O of S.

A countable compact metric space is zero-dimensional. Therefore S has a
finite partition into relatively clopen sets of arbitrarily small diameter,
respecting the previous parent cells and separating the two newly selected
points in each parent. Thicken the finitely many compact pieces to pairwise
disjoint relatively open sets in K with compact closures inside O, still
of sufficiently small diameter. These compact closures are the new cells.
Every cell has nonempty interior because it contains a point of S. If any
chosen partition cell were empty it is discarded. Every parent has at least
two children by the separated selected points. This completes the stage.

The same argument starts inside a prescribed nonempty open neighborhood of T. If T is
empty, start with any two points of D in that neighborhood; the application
always has nonempty T.

### Verification

Let P be the intersection of the decreasing finite unions K_j. All reserved
points lie in P. Each cell has descendants at every level and hence meets P
by compactness. Shrinking diameters, disjointness and binary splitting imply
P is nonempty, compact, zero-dimensional, and has no isolated points. Thus P
is a Cantor set. Every relative neighborhood of a point of P contains the
intersection of P with a sufficiently small cell containing that point.
This intersection contains a selected D point retained at the next stage.
Hence D intersect P is dense in P.

If distinct x,y in P were R-related, their pair would belong to some Q_j,
contradicting the permanent square-avoidance restriction. Thus P is
R-independent.

For fixed i, the shrinking-neighborhood conditions imply

    P intersect B_i subset T union A_i.

This set is contained in D except possibly for r. If r is not in D, the
assumption says that r does not belong to B_i. Thus P intersect B_i is
contained in D. This proves the required avoidance off D.

For each n and each basic open V, its registered W is disjoint from R_n[P].
The latter set is compact. It therefore has empty interior and is nowhere
dense. Taking the countable union proves that R[P] is meager and F_sigma.

### Indecomposable-continuum application

Let K be a nondegenerate indecomposable compact metric continuum. For each
member U_n of a countable base, put F_n = K minus U_n and let R_n consist of
pairs lying in the same connected component of F_n. This is a closed
symmetric relation: components and quasicomponents agree in the compact
Hausdorff space F_n, so pairs in different components have a clopen
separation and remain in different components in a neighborhood of the pair.
Each nonempty section is a proper subcontinuum of K and hence nowhere dense.
The union of the R_n is exactly the same-composant relation. Indeed a proper
subcontinuum misses a basic open set; conversely each component of F_n is a
proper subcontinuum.

Thus the abstract lemma applies to the composant relation. One can choose D
countable dense with distinct composants by selecting one fresh composant
point in each basic open set. At a countable construction stage, prior
Cantors supplied by this lemma have meager F_sigma saturations. Seed
composants and any other countably many forbidden composants also form
meager F_sigma sets. Closed nowhere-dense curves can be added to B directly.
A fresh witness r avoids B and all seed composants; the prescribed compact
countable mixed-color sequence T is then R-independent, exactly as needed.


## 2. Graph curves avoiding compact pieces

### Finite compact avoidance over a zero-dimensional base

Let T be compact metrizable and zero-dimensional, let E⊂T×R be compact, and
suppose every vertical section E_x is nowhere dense in R. Given continuous
g:T→R and ε>0, there exists continuous h:T→R with ‖h−g‖∞<ε and graph(h)∩E=∅.

For each x choose y_x within ε/3 of g(x) but outside E_x. Closedness of E
gives an open rectangle U_x×J_x about (x,y_x) missing E. Shrink U_x so that
g varies by less than ε/3 there. A finite clopen partition of T refines this
cover; on each member choose the corresponding constant y_x. Its graph
misses E and the resulting locally constant h is uniformly ε-close to g.
Finite unions of compact obstacles with nowhere-dense sections have the same
property, by the finite-union theorem for nowhere dense subsets of R.

### Relative avoidance with finitely many fixed values

Let P⊂T be finite. There is continuous h with ‖h−g‖∞<ε, h|P=g|P, and

\[
\operatorname{graph}(h)\cap E\subseteq
\{(x,g(x)):x\in P\}.
\]

For P empty, use the previous avoidance lemma. Otherwise choose decreasing
clopen neighborhoods N_m of P, with N_0=T, intersection P, and N_m contained
in the 1/m-neighborhood of P for m at least 1. The compact clopen annuli
N_m∖N_{m+1} partition T∖P. Apply the previous lemma on each annulus with
error less than min(ε/2,1/(m+1)); define h=g on P. The errors tend to zero
near P, so h is continuous there as well. This proves the relative lemma.

Thus fixed graph points may lie in E, but no other graph point is forced to
lie in E. The zero-dimensional hypothesis is essential to this argument.

### Countably many compact obstacles and dense exact interpolation

Let T be a Cantor space, let I⊂R be a nonempty open interval, let D⊂T×I be
dense, and let E_j⊂T×R be compact with nowhere-dense vertical sections. Then
there is a continuous h:T→I such that

1. {x∈T:(x,h(x))∈D} is dense in T;
2. graph(h)∩E_j is a finite subset of D for every j.

One may additionally start with any finite collection of interpolation points
in D having distinct base coordinates and require h to retain them, provided
they lie in the chosen vertical interval. One may also prescribe an arbitrary
uniformly small perturbation of an initial graph, with its compact range
strictly inside I. If both conditions are prescribed, the initial graph must
already take the specified interpolation values.

Here is an explicit fusion schedule. Enumerate a countable clopen basis B_n
of T. At stage n maintain a continuous h_n and a finite set F_n⊂D of exact
interpolation points, with distinct bases P_n. When E_j is first handled,
freeze its allowed exceptional set G_j to be the finite interpolation points
already present then. At all subsequent stages ensure

\[
\operatorname{graph}(h_n)\cap E_j\subseteq G_j.
\]

At the next stage choose a new point of D with base in B_n, distinct from all
previous bases, very close to the current graph, and outside all obstacles
handled by that stage. This is possible: finitely many compact obstacles have
nowhere-dense union in T×R, and the tubular neighborhood of the graph over
B_n is nonempty open. First choose a smaller open rectangle disjoint from
that union and from the finitely many old base fibers; density of D then
supplies the point. A small continuous modification on a clopen neighborhood
of its base interpolates this point while retaining all earlier fixed values.

Apply the relative avoidance lemma to the union of the finitely many handled
obstacles, with all current interpolation bases fixed. The new interpolation
points chosen after E_j was handled lie outside E_j. Thus the resulting graph
meets E_j only in its original finite exceptional set G_j.

The only remaining issue is avoidance in the uniform limit near these allowed
intersections. Let P_j^* be the finite base set of G_j. Choose compact sets
K_{j,m} increasing to T∖P_j^*, for example

\[
K_{j,m}=\{x\in T:d(x,P_j^*)\ge 1/m\}.
\]

If P_j^* is empty, use K_{j,m}=T. At stage n protect all pairs (j,m) with
j,m≤n. The graph of h_n over each K_{j,m} is compact and disjoint from E_j,
so it has positive distance from E_j. Choose a tail budget η_n smaller than
half every one of these finitely many distances and smaller than the distance
of the current graph to the boundary of its allowed vertical ribbon. Require
η_{n+1}≤η_n/4 and ‖h_{n+1}−h_n‖∞<η_n/4. All local modifications and relative
avoidance steps can be performed within any specified positive error, so
these requirements are compatible.

The sequence converges uniformly to h. Its displacement from h_n is less
than η_n/3, so every protected avoidance condition survives. The sets K_{j,m}
cover all bases outside P_j^*. At a base in P_j^*, the interpolated value is
fixed forever. Hence graph(h)∩E_j⊂G_j, and all exact interpolation points
survive as well. There is one in every B_n, proving dense exact trace.

### Application to the two Miller graphs

Restrict the old compact plane sets to the compact Cantor window and the
closed retained height band. Countable vertical sections are compact and
nowhere dense, so they satisfy the lemma. Add the usual forbidden countable
points as singleton compact obstacles. If such a point lies outside D it
cannot be an allowed interpolation exception, so it is avoided altogether.

Construct the lower and upper graphs separately in two disjoint vertical
subintervals of the local-density rectangle. The intervals maintain a fixed
positive gap. Bounded continuous extension from the compact Cantor window
to R gives the two full real graphs without changing their values on the
window or their gap. The vertical caps have longitudes outside the Cantor
set; inside the retained height band they miss the Miller carrier and hence
all old compact subsets of that carrier.

Therefore the resulting compact graph curve J has dense exact D-trace on
both graphs and satisfies J∩C_j⊂D for every old compact C_j; in fact each
such intersection is finite. This is the compact-obstacle extension of the Miller curve lemma used in
the recursion below.


## 3. The CH carrier

### Fixed continuum and countable core

Let K be the actual planar bucket-handle continuum used in the repository's
Miller construction. Use its central product strip, local graph curves,
global connected-separator criterion, and fresh-point argument. All graph
curves stay in the interior of that strip; their caps miss K.

Let R mean belonging to the same composant of K. It is an F-sigma relation:
for each basic nonempty open U, let R_U be the relation of lying in the same
component of K minus U. This relation is closed because K minus U is compact
Hausdorff and its components are its quasi-components. Its sections are
proper subcontinua, hence nowhere dense by indecomposability. Every proper
subcontinuum misses a basic open set, so R is the union of these R_U.

Choose a countable dense set D with distinct points in distinct composants.
Choose each successive point in its required basic open set outside the
countably many already used composants and the exceptional composants
needed for the strip argument. These forbidden sets are meager. The same
choice makes D infinite and disjoint from the exceptional composants.

### Generalized residual connectedness lemma

Let A be any meager F-sigma saturated union of composants, including all
seed composants and the exceptional composants. Let (J_n) be countably many
Miller local graph curves, each having dense exact D-trace on its lower and
upper graphs. For finite P subset D, put

    H = (D minus P) union (K minus (A union union_n J_n)).

Then H is connected. Here and below plane curves are restricted to K where
appropriate.

By the existing global connected-separator criterion it suffices to meet
every closed connected planar separator B of K. If B meets D minus P this
is immediate. Otherwise B meets D only in P. Each J_n has nowhere-dense
horizontal projection of its intersection with B: on either graph, an open
horizontal set contained in B would contain infinitely many of the dense
exact D interpolation points, contradicting B intersect D subset P. The
vertical caps do not meet the strip's Cantor longitudes. Each J_n also has
finite vertical sections in the strip.

Choose a composant outside A. It is connected and dense in K, so it meets
both open sides of B and hence B itself. Choose p in that intersection. If
p lies outside the open central strip, it already avoids every J_n. Otherwise
repeat the repository's local-subcontinuum argument for B at p. A vertical
nondegenerate local subcontinuum lies in the same composant, hence outside
A, and has points outside the countably many finite curve sections. In the
other case its horizontal projection contains an open Cantor window. The
horizontal projection of A in the strip is meager: saturation makes its
strip trace a product E times the height interval. Taking a fixed-height
section shows that E is F-sigma. If E were nonmeager, one of its closed pieces
would have interior in the Cantor base, and A would contain an open strip
rectangle, contradicting its meagerness. Choose a horizontal
coordinate avoiding E and all the curve/B projections. The local continuum
then supplies a point of B outside A and all J_n. The exceptional-coordinate
case is excluded by the choice of A, exactly as in MillerFreshPoints.

Thus every B meets H and H is connected. D minus P is dense in H because
it is dense in K. Consequently every nonconstant coloring of D minus P has
a common closure point r of its two color classes in H. If r is in D minus
P, retain r and a sequence of the other color converging to it. Otherwise
retain two color sequences converging to r. Their union with r is a compact
countable set T, contained in (D minus P) union {r}. It is R-independent:
the points of D are independent and a nonseed r lies outside all their
composants. Also r is either a seed point or avoids all the forbidden sets.

### CH recursion

Under CH enumerate in omega_1 stages both:

* all pairs (P, chi), with P finite in D and chi a nonconstant coloring of
  D minus P;
* all subsets delta of D that are locally dense in some central strip
  rectangle, as in the original Miller recursion.

At stage alpha there are only countably many earlier Cantors and curves.
Maintain Cantors C_beta and curves J_beta satisfying:

* each C_beta is R-independent and has D intersect C_beta dense;
* each saturation R[C_beta] is meager and F-sigma;
* two Cantors have no composant in common except for the very same seed
  point (in particular their intersection is contained in D);
* J_beta meets the eventual carrier only in its assigned delta_beta;
* J_beta has dense exact delta_beta trace on both of its graphs.

For the next coloring requirement, let A be the union of all earlier
R[C_beta], all seed composants, and the exceptional composants. It is
saturated, meager and F-sigma. Apply residual connectedness with the earlier
curves and the prescribed finite P to obtain T and r as above.

Apply the relative Cantor extension of Section 1 to T, with forbidden set
A union union_{beta<alpha} J_beta, inside the open set K minus P. It gives a
Cantor C_alpha containing T, with dense D-trace, independent composants,
meager F-sigma saturation, and no new nonseed point in the forbidden set.
Thus it is the required coloring witness and preserves all previous curves.
Its new nonseed points use entirely fresh composants.

Next handle delta_alpha. Apply the compact graph-avoidance lemma of Section 2 to the old Cantors
and C_alpha, and to the singleton obstacles D minus delta_alpha. Each compact
Cantor has at most one point on a vertical strip fiber, so its vertical
sections are nowhere dense. The new curve J_alpha has dense exact
delta_alpha interpolation on both graphs, meets every existing Cantor in a
finite subset of delta_alpha, and avoids D minus delta_alpha. Future Cantors
will avoid J_alpha outside D. This closes the recursion.

### Verification of the carrier

Put M = D union union_{alpha<omega_1} C_alpha, with its subspace topology in
K. Each composant meets M in at most one point. Within a Cantor this follows
from independence. Across stages any nonseed point uses a previously unused
composant, and seed composants can be revisited only at their unique point
of D.

The set D is dense in M. If M had a nontrivial clopen partition, its trace
would give a nonconstant coloring of D. The Cantor assigned to this coloring
contains the mixed-color witness T and r, so the restriction of that clopen
partition to this Cantor would contradict continuity. Hence M is connected.

Every nondegenerate connected subset E of M is dense in K: otherwise its
closure in K would be a proper subcontinuum, putting E in one composant,
whose intersection with M has at most one point. Thus M is widely connected.

Suppose E and F are two nondegenerate connected subsets of M whose traces
on D are disjoint. Partition D into two colors with E's trace in the first
and F's trace in the second. The two color closures cover the central product strip. By the Baire
property of that strip, one color delta is locally dense in a strip rectangle,
as in the original Miller proof. The corresponding curve J meets M only in delta. The connected set of
the other color misses J. But that set is dense in K, hence meets both open
sides of the separator J and must meet J, a contradiction. This proves the
first carrier hypothesis in Section 5. The enumerated coloring witnesses
prove its second hypothesis.


## 4. Polish pieces with singleton fibers over the core

### The Polish piece and its clopen traces

Use the strip construction in Dijkstra--Lipham, *On cohesive almost
zero-dimensional spaces*, arXiv:2002.07010, Section 5.1, before their later graph
selection. The source explicitly supplies pairwise disjoint compact completed
monotone jump graphs D_j, of height at most 1, with discrete midpoint sets M_j.
Their jump-coordinate sets are pairwise disjoint, dense in their respective
clopen Cantor cylinders, and avoid Cantor endpoints. The tiling conditions (i)
and (iii) have vertical mesh tending to zero. Put

    Y = (C x R) \ union_j (D_j \ M_j).

Primary source: https://arxiv.org/pdf/2002.07010, printed pp.7--8. The facts in
the preceding paragraph were checked directly there.

Y is Polish. Indeed a discrete midpoint set M_j is locally closed in its
closure, hence G-delta in the metric space D_j; consequently D_j\M_j is
F-sigma, and the displayed complement is G-delta in C x R.

Y is totally disconnected. Any connected subset lies in a vertical fiber. If
that fiber contained a nondegenerate interval inside Y, a shorter closed
interval I would miss every D_j: an interior midpoint of any D_j has a deleted
vertical neighborhood on both sides. Apply source condition (iii) to I for
large n. It gives a previous stage k_n <= n whose graph is at distance at most
3^-n from I, and covers I by two rectangles of heights at most 1/(n+1) and
1/(k_n+1). Since I is disjoint from each of finitely many earlier compact
graphs, k_n tends to infinity. The two heights then have sum less than the
length of I, a contradiction.

Fix a boundary graph D_0, supported on a clopen Cantor cylinder C0. Let Omega
be its open upper side in C0 x R, and put B=pi(M_0). The closed upper side in
Y is (Y intersect Omega) union M_0. Define its thinned subspace

    Z = M_0 union ((Y intersect Omega) \ (B x R)),       F=M_0.

Deleting the nonport points on each of countably many closed vertical fibers
is an F-sigma deletion, so Z is Polish. It is totally disconnected as a
subspace of Y. The ports F are closed discrete, and the coordinate map
p:Z -> C0 has singleton fibers over B.

The map p is onto. For c outside B, choose a vertical closed interval J above
D_0 of length greater than 1. Its intersections with the disjoint D_j are
disjoint closed sets of length at most 1. If only countably many points of J
were left outside their union, these intersections and the remaining
singletons would partition the continuum J into countably many closed sets.
Sierpinski's closed-partition theorem would make one member equal J, impossible.
Thus the residual fiber has uncountably many points, which survive any finite
deletion. Coordinates in B have their retained port.

Fix any finite E subset Z. Write J for the countable union of all jump
coordinates, and put G=C0\(J union pi(E)). Generic fibers over G are dense in
their full open upper intervals. Their union is dense in Z\E: this is clear
in Omega, while a boundary midpoint is approached by generic upper points
from its left side. Every internal midpoint lying in Omega survives the
thinning, because its horizontal projection misses B. In each localized
internal graph used below, finite deletion still leaves a dense midpoint
family.

**Generic-ray constancy.** Every clopen binary coloring of Z\E is constant on
each generic upper fiber. Suppose two colors occur on one such fiber. Let
A_0,A_1 be the two color classes, take their closures in Omega, and intersect
those closures with G x R. The resulting interface H is a nonempty closed
subset of the Polish space Omega intersect (G x R). Nonemptiness follows by
connectedness of the upper vertical interval and density of the generic fiber.
No point of Z\E lies in both closures. Generic coordinates exclude both the
deleted E and all thinned boundary fibers, so H lies in the union of the
internal D_j, j != 0.

Baire category supplies an open rectangle R and an internal j with
nonempty H intersect R contained in D_j. At a point (c,t) of that intersection,
c is not a jump coordinate, so D_j is continuous there. Inside the generic
part of R, the two closed color closures partition the complement of D_j.
The vertical intervals just above and below t must have opposite colors. If
both had one color, choose fixed heights on those intervals. Openness at
these heights and graph continuity force nearby generic fibers to have that
same color above and below their graph point. Their intervening intervals
avoid H and so retain that color. No actual point of the other color remains
in a smaller rectangle: an exceptional-coordinate point of the other color
would, by relative openness and generic density, give a generic one. This
contradicts (c,t) belonging to the other color's closure.

The fixed heights also make the opposite colors uniform on nearby generic
fibers, respectively above and below D_j. Choose a midpoint of M_j\E close
enough to c with its whole jump inside this rectangle. Dense jump coordinates
and jump heights tending to zero permit this. Approaching its coordinate from
the two sides through G approaches that midpoint in the two opposite colors.
The midpoint belongs to Z\E, a contradiction. This proves the constancy claim.

**Trace near a nonport coordinate.** Let c be outside B. Choose a surviving
upper-domain point over c and a monochromatic rectangle around it. Every
generic upper ray with coordinate in a smaller horizontal interval has that
color by ray constancy. Every surviving boundary midpoint with coordinate in
that smaller interval is a limit of these same-colored generic rays, using
its left approach. Closedness forces all such ports to have the chosen color.
Thus the port trace is locally constant at every nonport coordinate.

**Trace at a retained port.** A monochromatic rectangle around a port can be
taken strictly between the endpoints of its boundary jump. Generic upper rays
with coordinates just to its left meet that rectangle, so have the port's
color. Every surviving port sufficiently close on the left is a limit of
those rays and therefore has the same color. No right-side assertion is used.

**Robust transversal.** Any nonempty clopen H of Z\E contains a generic point,
by generic density. A monochromatic rectangle around that point colors every
generic upper ray in some horizontal interval. As above, every surviving port
in a smaller interval belongs to H. There are infinitely many such ports.
Hence F\E meets every nonempty clopen of Z\E. In particular the required
finite-deletion strengthening holds.


### Prescribing an approach side while matching dense countable sets

Let C0,C1 be Cantor spaces, and let D0,D1 be countable dense subsets. Suppose
A0,A1 are closed nowhere dense subsets, and h0:A0 -> A1 is a homeomorphism
carrying D0 intersect A0 onto D1 intersect A1. Then h0 extends to a homeomorphism
h:C0 -> C1 carrying D0 onto D1.

One proof alternates finite clopen partition refinements and a back-and-forth
on enumerations of the two dense countable sets. At each finite stage keep
paired clopen cells whose intersections with A0,A1 correspond under h0; refine
to mesh below 2^-n on both sides. Clopen subsets of A0 and A1 extend to clopens
of their Cantor spaces. Nowhere denseness supplies unused clopen pieces outside
A0,A1, so the refinements can have matching nonempty cells. To match the next
unmatched point of D0 outside A0, choose an unused point of D1 outside A1 in
the corresponding cell and add this finite prescribed pair; do the reverse
at the next stage. Finite additions outside the closed A_i preserve closedness,
nowhere denseness and continuity of the prescribed map. Shrinking meshes give
the desired homeomorphism, and the back-and-forth gives equality of the two
countable dense sets.

Application to a port witness: let c be a boundary jump coordinate in D0, and
choose distinct c_n in D0 on the jump's exposed side with c_n -> c. Given a
target port r in D1 and an opposite-colored sequence a_n -> r in D1, prescribe
c -> r and c_n -> a_n. The convergent sequences with their limits are closed
nowhere dense subsets of the two Cantor spaces, so the extension lemma applies.
Thus a one-sided trace restriction at c can kill the prescribed target coloring.

For a witness r outside D1, choose c outside D0 and all other countably many
exceptional coordinates, prescribe c -> r, and use the same extension lemma.
If both target colors accumulate at r, both pullback colors accumulate at c.


## 5. The complete metric counterexample

Assume a metric space M has a countably infinite dense subset D and satisfies:

* Every two nondegenerate connected subsets of M intersect in D.
* For every finite P subset D and every nonconstant coloring chi:D\P -> 2,
  there is a Cantor set C subset M\P such that D intersect C is dense, and a
  point r in C witnessing failure of continuity of that trace: if r belongs
  to D, opposite-colored points converge to r; otherwise points of both
  colors converge to r.

For every witness choose a parametrization of the thin seed as above that
kills its coloring, and take countably infinitely many copies of it. Identify
each port with its label in D, and retain all D as core points. The copy's
coordinate map, followed by its homeomorphism onto C, agrees with the core
label map and has singleton fibers above D intersect C.

Give D the complete discrete metric rho(d,e)=max(1,d_M(d,e)) for d != e.
On each piece choose a compatible complete metric whose port distances are
at least 1 and which dominates d_M between coordinate images. The standard
closed-discrete bump-map construction followed by adding the coordinate
distance gives this metric. Amalgamate by the shortest-path metric using the
piece metrics and rho on D. Transitions between distinct ports cost at least
rho. This preserves each piece topology, makes each piece closed, makes its
bulk open, and makes D closed and 1-separated. The coordinate maps combine
into a global 1-Lipschitz map f:X -> M.

Completeness: for a Cauchy sequence, distances to D converge. If their limit
is zero, nearby ports are eventually equal, giving convergence to that port.
If the limit is positive, late terms lie in one piece, since moving between
pieces must pay their positive distances to D. At sufficiently small scale
no shortcut through ports can improve the direct piece distance, so the
sequence is Cauchy in that complete piece and converges.

For finite E subset X, suppose H is a nontrivial clopen of X\E. Its trace on
D\E is nonconstant by the robust-transversal result on every punctured piece.
Put P=E intersect D and use the witness for that trace. Infinitely many copies
of its seed exist, and only finitely meet E in the bulk. Its ports avoid P, so
one copy is entirely untouched by E. Restriction of H to that copy contradicts
the chosen trace-killing parametrization. Thus X\E is connected for every
finite E, including E empty.

Each fiber of f over D is a singleton. A fiber over M\D misses the core and is
a topological disjoint sum of its intersections with the open bulk pieces;
each intersection is totally disconnected. Hence all fibers are totally
disconnected. If A,B are nondegenerate connected subsets of X, their images
are nondegenerate connected subsets of M, so meet at d in D. The unique point
above d belongs to both A and B. Therefore X is biconnected. Its connected
punctures are nondegenerate (D is infinite), so it has no dispersion point.

Both carrier hypotheses were established in Section 3. Hence, under CH,
this constructs the claimed completely metrizable biconnected space without
a dispersion point. There are uncountably many nonempty, pairwise disjoint
open bulk pieces, so X is nonseparable.

## 6. Lean formalization

The relative Cantor extension, compact graph avoidance, thinned Polish piece,
complete amalgam, and the full transfinite carrier construction received
separate independent mathematical checks. The full synthesis was checked by
all three other agents, including the finite-puncture bookkeeping, the use of
fresh composants, and the two directions of curve/Cantor avoidance.

The full construction now extends the repository's formalized bucket-handle
continuum, Miller graph curves, global connected-separator criterion, and
fresh-point arguments. The relative Cantor extension, compact graph avoidance,
CH recursion, thin Polish seed, crossing and trace arguments, parametrizations,
complete metric amalgam, and final existence theorem have all been proved in
Lean. No existence hypothesis substitutes for one of these constructions.

The implementation constructs its strip explicitly. Enumerate distinct Cantor
coordinates $b_j$, with a dense subsequence for every rational row $q_m$, and
put $w_j=2^{-j}/64$. The continuous increasing tilt is

$$g(c)=\sum_j w_j\bigl(\sqrt{c-b_j}-\sqrt{b_j-c}\bigr),$$

where square roots of nonpositive arguments mean zero. For
$z_j=(b_j,q_{m(j)}+g(b_j))$, transform the height by

$$F(c,t)=t+\sum_j w_j
  \frac{t-z_{j,2}}{|c-b_j|+|t-z_{j,2}|}.$$

At a center, the singular summand is zero and its lower and upper completions
are $-w_j$ and $w_j$. Restricting the completed transformation to
$t=q_m+g(c)$ gives compact, disjoint rows with dense vertical union. The tilt's
square-root increment at each center gives the required oriented jump limits.
The formalization proves all these properties and the ensuing crossing
arguments; it does not assume properties of an external strip construction.

For metric normalization, first bound the carrier metric by one. A continuous
real coordinate separates the closed discrete ports of each Polish seed by
at least one. Combine this coordinate, the carrier coordinate, and a compatible
complete metric, then truncate at one. Distinct ports now have distance exactly
one. Add missing core labels as isolated points at unit distance, so every
piece contains the entire unit-discrete core isometrically. The common-core
metric amalgam is complete. In the final implementation every parametrized
piece is repeated over the real numbers, making the uncountable family of
nonempty disjoint open bulk sets explicit.

The final theorem states exactly the existence claimed at the beginning of
this note, including nonseparability and connectedness of every finite
puncture. An independent check of the compiled theorem found no additional
hypotheses, and its axiom list is exactly `propext`, `Classical.choice`, and
`Quot.sound`. See the [formalization record](conjecture-5-formalization.md) for
module links and validation. The construction has since been integrated into
the canonical library and site. The separable question remains outside this result.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
