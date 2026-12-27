# Deformations of tree-like continua, TBE-OP-2074

## Scope and provenance

The exact target is TopologyByExample.OpenProblems.PearlTopologyProceedings2.Lewis27BellamyTreeLikeDeformationFpp.
The proof draws on C. L. Hagopian,
"The fixed-point property for deformations of tree-like continua",
Fundamenta Mathematicae 155 (1998), 161–176,
DOI 10.4064/fm-155-2-161-176. Theorem 1.2 and Corollary 1.3 (p. 162)
give the positive answers for path-component-preserving maps and
deformations. This proof takes inspiration from the short directed arcs
and the Baire category control of folding in §3. It replaces the
transfinite rays and nested tree chains there with a minimal compact
set of short-step trajectories and integer potentials on two closed sets.

## A criterion for closed sets

Call a space split if whenever R, B are closed subsets and R ∩ B is
the disjoint union of two closed sets G and D, there are continuous
integer-valued a on R, b on B with a−b=1 on G, a−b=0 on D.
Here R and B need not cover the space.

A tree-like continuum is split. Choose disjoint open neighbourhoods
of G and D. Refine these two sets, X \\ R and X \\ B by a tree cover.
Label each link i by c_i=1 when it is contained in the first neighbourhood
and by c_i=0 otherwise. Links meeting both R and B must be contained
in one neighbourhood, so two such intersecting links have the same
label. In particular links meeting G have label 1, links meeting D
have label 0. We seek an integer a_i at each vertex and put b_i=a_i−c_i.
On an edge ij require a_i=a_j when the intersection of the links meets
R, and b_i=b_j when it meets B. These equations are compatible if both
are present, and prescribe a single difference a_i−a_j. The tree admits
a potential with these differences. Indeed, start with one vertex and
repeatedly connect a new vertex by an edge, assigning its value.
Connectivity guarantees an edge across any nontrivial cut because an open
cover inducing no such edge disconnects X. With m vertices we have used
m−1 edges, so all edge conditions hold. The linkwise assignments now
restrict to well-defined locally constant a and b on R and B. This
argument uses only the cardinality clause of the catalogue's tree nerve
condition and connectedness of X.

Consequently every two subcontinua intersect in a preconnected set.
Otherwise apply the split condition to an intersection partition and
observe that each integer function must be constant on its continuum.
In particular every arc between two points of a subcontinuum lies in
that subcontinuum, as follows by intersecting with the arc and pulling
back to its interval of parameters.

## Short forward steps

Let X be a split compact metric continuum, and f a continuous map with
each x joined to f(x) by a path. Assuming no fixed point, take δ>0 such
that d(x,f(x))>20δ throughout X. Use loop erasure to take injective
paths γ_x on I from x to f(x). Denote their ranges by F(x).

A step from x is the whole prefix J=γ_x([0,t]) to some y=γ_x(t),
provided this prefix is contained in the closed 5δ-ball about x.
Its diameter is at most 10δ, so f(J) is disjoint from J. Each step
ending at y satisfies J ∩ F(y)={y}, since the complementary suffix
of γ_x together with f(J) is a subcontinuum from y to f(y), and
this suffix meets J only at y. Each x admits a step of endpoint
distance exactly 5δ by the first hit of that sphere.

Take a minimal nonempty compact subset S closed under steps, by the
finite intersection property and Zorn. The whole prefix of any step
starting in S stays in S, by shortening the step.

## Choosing a cut

Let G_n consist of points q at which some initial portion of γ_q lies
within δ of q and the complementary suffix stays at distance at least
1/(n+1) from q. These sets cover X, by continuity at zero and
injectivity on the remaining compact interval. By Baire in S, choose n
and z₀ in S with a relative open neighbourhood contained in the closure
of G_n. Take an ambient open neighbourhood O of z₀ whose trace on S is
in that closure, contained in the δ-ball about z₀, and with diameter
strictly less than 1/(n+1). Choose y∈S with d(y,z₀)=5δ.

Let C be the component of y in S \\ O, compact and connected. By
minimality it fails to be closed under steps. Some step starting at
x∈C therefore meets O, since otherwise this connected step would stay
in C. Shorten it to end at z∈O. The subcontinuum Y=C∪[x,z] contains
y and z and meets F(z) only at z. Indeed [x,z] meets F(z) only at z,
and Y∩F(z) must be connected, with z separated from the closed C.

In X \\ O there is no subcontinuum containing f(z) and meeting Y.
Its intersection with Y∪F(z) would be disconnected. In a compact
Hausdorff space a component is an intersection of clopen sets. Separate
the component of f(z) in X \\ O from the entire compact Y \\ O by a
relative clopen set. Obtain an open U containing f(z), disjoint from
Y, with frontier E contained in O, by taking an ambient open
neighbourhood of this clopen set whose closure misses Y and the
complementary relative clopen set.

## The short-arc bound

Put R=X \\ U, B=closure U and L=B∪closedBall(z₀,2δ). Write D(x) for
F(x)⊆L. The predicate D is closed. Indeed D(x) says precisely that
x and f(x) belong to a common connected component of the compact L,
by the arc containment property. The latter relation on L is closed,
since clopen sets separate distinct components.

If p∈S∩O and f(p)∈U then D(p). It suffices to check this for nearby
q∈G_n∩O with f(q)∈U. Their short prefixes are within 2δ of z₀,
while their suffixes avoid O and hence E. Each such suffix is connected
and ends in U so stays in U.

## Integer levels and the trapping set

The frontier E=R∩B lies in O. For p∈E the point f(p) avoids E by the
displacement bound. Thus the points of E with f(p)∈U and the remaining
points form a closed partition. The split property gives integer
potentials a on R and b on B with a−b=1 on the first part and a−b=0
on the second. Normalize both so that a=0 on the continuum Y⊆R.

Define T by taking the union of

* the points of R with a<0,
* the points of B with b<0,
* the points x of R with a=0, D(x) and f(x)∈B.

This is closed. In the last part x∈L∩R implies d(x,z₀)≤2δ and hence
f(x)∉E, so that f(x) is actually in U. We have z∈S∩T and y∉T.

It remains to show that S∩T is closed under steps, contradicting
minimality. Let J be a step from x∈S∩T to w. If J meets E, then all
of J lies within 11δ of z₀, so f(J) avoids E. If x is in the third
part the same conclusion holds with 12δ. In either case if f(J)
meets U then f(J)⊆U, by connectedness. Put κ=1 if f(J)⊆U and κ=0
otherwise. At each point of J∩E one has a−b=κ. By gluing on closed
sets, a on J∩R and b+κ on J∩B define one continuous integer level
on J, hence constant. The level is nonpositive at x. If it is negative
then w∈T. At level zero, x must either lie in the third part or in B
with b(x)=−1. In both cases κ=1 and f(J)⊆U.

If w∈B then b(w)=−1. Otherwise w is in R with a(w)=0, and D(w)
will suffice. There exists p∈J with D(p). For x in the third part
use p=x. For x∈B and w outside B, the connected J meets E, so take
p∈J∩E and use the short-arc bound. Now F(p)∪f(J) is a subcontinuum
of L containing p and f(x). It contains the suffix of γ_x from p
to f(x), hence w. It also contains f(w), so D(w). This proves the
step closure and the contradiction.

Every deformation joins x by a path to its image. This gives the
required fixed point as well as the stronger theorem for maps preserving
path components. No assumption about local connectedness or dimension
of X is used.

Written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

The main conclusions are `TreeDeformation.fixedPoint_of_split`, `TreeDeformation.fixedPoint` and `TreeDeformation.deformation`. Fourteen claims, including the catalogue assertion, passed verification against the integrated modules.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
