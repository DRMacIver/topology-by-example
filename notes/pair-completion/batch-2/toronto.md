# Four implications for Toronto spaces

These are informal reductions, with no claim of formal verification. Write
κ for the cardinality of an infinite Toronto space X. Call a set full if
its cardinality is κ and small otherwise.

## Paths

If X has any nonconstant path, then X and all its full subspaces are
path connected. To see this, take the union of the nonsingleton path
components. Its complement cannot be full, as a copy of X would contain
a nonconstant path. The union is therefore full, and has no singleton
path component. Transfer that fact to X. The complement of any one
component is small, since otherwise adjoining one point of the component
would produce a copy of X having a singleton path component. Two
disjoint components cannot both have small complement.

Suppose a path in X has full image. Then X is a continuous image of the
unit interval, as is each full subspace. We can assume X has no isolated
points, by path connectedness and the T₁ hypothesis in the case of
interest. Every proper closed set C is small. Indeed, if it were full,
adjoining any one exterior point would give a copy of X with an
isolated point.

There is a decreasing sequence of full sets eventually contained in
each nonempty open set. Here is a construction.

* Start with any decreasing sequence Aₙ of full sets. For each proper
  closed C choose a continuous surjection p from the unit interval to
  X ∖ C. For each n the set of parameters t such that p(V) ∩ Aₙ is full
  for every neighbourhood V of t is closed and nonempty. Otherwise a
  finite subcover would make Aₙ ∖ C small. The sets are nested, so
  take a parameter t common to them all.
* Replace Aₙ by its intersection with the image of the ball of radius
  1/(n+1) about t. This refines the sequence so it converges to p(t)
  outside C, while preserving all earlier limits. Here convergence to x
  means eventual containment in each neighbourhood of x.
* Repeat, taking C to be the closure of the earlier limits chosen by this
  procedure. At a countable limit stage use a decreasing diagonal sequence,
  with its nth term contained in the nth terms of the first n earlier
  sequences in an enumeration. More precisely, the invariant is that
  later sequences are eventually contained in each term of each earlier
  sequence. Any finite intersection of earlier terms is full, since the
  latest of those sequences has a tail contained in that intersection.
  Thus finite intersections give the required diagonal sequence.
* This must stop at some countable stage. A fixed continuous surjection
  from the interval to X pulls back each strict increase in C to a strict
  increase of closed sets of the interval. At each strict increase some
  basic open interval misses the earlier closed set and meets the later
  one. It cannot witness another increase. Consequently the chosen limit
  points are dense after countably many steps, proving the assertion.

Choose a point of each term and link it to the next one by a path in
the earlier term. Put those paths on successive intervals
[1/(n+2), 1/(n+1)], with the endpoints in the matching order. The
resulting continuous map q on (0,1] tends to every point of X at 0.
Any continuous map from a nonempty closed subset S of a metric space
extends by assigning q(min(1,d(z,S))) to each point z off S. Continuity
at points of S follows from the simultaneous limits. Applied to the
boundary of a square, this contracts any loop relative to its endpoints.

Thus a counterexample to either implication must have only small path
images. In particular it cannot have cardinality ℵ₁ in the T₁ case,
since a countable T₁ path image is a singleton. Finite spaces have
finitely generated fundamental groups and contractible minimal open
neighbourhoods. In the infinite non-T₁ case the Toronto classification
gives the indiscrete case or a well-order topology consisting of upward
or downward sets. The minimum then gives a contraction. In the infinite
T₁ case with isolates the space is scattered and every path is constant.

### Comparing the two questions

In the remaining case every nonempty open set is path connected and
every finite family of nonempty open sets has nonempty intersection.
If X is semilocally simply connected, choose an open neighbourhood at
each point whose loops contract in X. This works for loops based at any
point of that neighbourhood by changing basepoint inside it. Subdivide
an arbitrary loop into finitely many arcs, each lying in a member of the
cover. Choose z in the common intersection of the finitely many chosen
sets. Join each breakpoint to z by a path in the intersection of the
two adjacent sets. Each of the resulting triangular loops lies in the
open set chosen for its arc and is null in X. Cancelling the auxiliary
paths gives a contraction of the original loop. Thus in this case
semilocal simple connectivity is equivalent to triviality of the
fundamental group. In particular any Toronto space with a fundamental
group that is not finitely generated would also fail to be semilocally
simply connected.

More generally this argument works for any open cover: conjugates of
loops lying in single members generate the whole fundamental group.
The generation assertion alone does not rule out a nontrivial group.

There is a necessary condition on convergence in either kind of
counterexample. For every point x and every full subset S missing x
there must be a sequence from S tending to x whose range is not
dense in X. Indeed join x to a point of S in the full subspace
S ∪ {x}. Restrict after the last visit to x and reparametrize to get
a path p starting at x and taking all its other values in S. If the
restriction to positive times tended to every point at zero, the
metric extension argument above would contract every loop. Thus some
nonempty open set is missed along a sequence of positive times tending
to zero, giving the required sequence.

Equivalently, finding even one x and one full S missing x such that
every sequence in S converging to x has dense range suffices to rule
out both kinds of counterexample. Finding a single sequence converging
to every point does not supply that condition.

### A restriction under GCH at regular cardinals

Suppose κ is regular, X is crowded and T₁, and GCH holds. For each
small subset E, there are fewer than κ distinct traces

    L_E(x) = {B ⊆ E | x ∈ closure B}.

This is the small-set trace bound. At a stage of a recursion of length
κ, let E consist of the earlier points. Pick the next point outside E
in a trace class of size κ, possible by regularity. No nondense subset of
E can have this new point in its closure, since that closure would
contain the whole trace class. The resulting full subspace is a copy
of X. It has a well-order in which every initial segment of every
proper closed subset is closed. Indeed, if the initial segment were
dense in the ambient X, its closure in the copy would also be full.
Otherwise the construction prevents any later point from belonging to
its closure.

For each path p and proper closed subset F in this copy, only countably
many values of p lie in F. Pulling the initial segments back to the
interval gives a strictly increasing chain of closed sets for each
successive value in the well-order. Countability follows by the same
basic-open-interval argument as before. Thus each nonconstant path
has dense image, since countable T₁ spaces admit only constant paths.

There is even a sequence tending to every point if a nonconstant path
exists. Pick a time t such that p(t) is not the least path value on
any basic neighbourhood of t. This is possible since the range is
uncountable and there are only countably many basic neighbourhoods.
Take times tₙ tending to t with p(tₙ) below p(t). For every proper
closed F the part of F strictly below p(t) is closed and misses p(t).
Thus p(tₙ) eventually misses F. This argument controls points, but
does not produce a sequence of linking paths with the required
simultaneous limits.

## Real-valued functions

For infinite T₁ Toronto spaces with isolated points write D for the dense
set of isolates. When X is nondiscrete, D is small. Let N = X ∖ D.
For any full S contained in N the isolated points of D ∪ S are exactly D.
Consequently every homeomorphism from X to D ∪ S preserves, in both
directions, the relation on nonisolates of having disjoint neighbourhoods.
Indeed, disjointness of two open sets can be tested on D by density.

Any symmetric irreflexive relation on N preserved in both directions
by these homeomorphisms is constant on distinct pairs. If it has an
edge, then the set of endpoints of edges is full, since otherwise its
complement in N is a full set without an edge. Restrict to those
endpoints to see that every point has a neighbour. This holds in every
full induced subgraph too. Hence for every x the set of its non-neighbours
is small. The same argument for the complementary relation rules out
an edge of the complement.

Thus if X is non-Hausdorff, no two nonisolates have disjoint
neighbourhoods. All continuous real-valued functions are constant on N.
Given two disjoint zero sets, at least one lies in D. That zero set is
open as a union of isolated singletons, hence clopen, so it separates
the two zero sets.

If A is a nonclosed cozero set, it too lies in D. Choose a boundary
point x and a small open neighbourhood V of x, available by the
small-neighbourhood theorem for Toronto spaces with isolates. If the
closure of A were small then the set

    A ∪ {x} ∪ (X ∖ (closure A ∪ V))

would be full. Its last summand alone is a copy of X, hence contains a
nonisolated point z. In the displayed subspace x remains nonisolated
by A. But the traces of V and the complement of the closure of A are
disjoint open neighbourhoods of x and z. This contradicts the preceding
conclusion in that copy of X. Therefore the closure of A is full. Its
isolates are precisely A, so transfer gives that D is cozero in X. Any
subset of the open discrete set D is now cozero, by zeroing a witnessing
function off that subset. In particular D ∖ A complements A. A closed
cozero set already has its ordinary clopen complement.

The T₁ case without isolates is hyperconnected, so real functions are
constant. The infinite non-T₁ cases are also connected with constant
real functions by the specialization order. All zero sets are clopen in
a finite space.

The remaining counterexample candidates for either real-function
question are therefore nondiscrete Hausdorff Toronto spaces. In this case
there are 2^κ possible full S contained in N. Homeomorphisms onto D ∪ S
with the same restriction to D coincide as X-valued maps, since D is
dense and X is Hausdorff. The infinite set D has at most 2^|D|
permutations, giving 2^|D| = 2^κ.

For the cozero question D must be uncountable,
since countably many isolated points form a cozero set in a T₁ space,
and a cozero D would give D ∖ U as a complement for each cozero U.
For the strong dimension question κ must be at least the continuum,
since a missing value between the two prescribed levels of a continuous
real function gives a clopen cut. Thus neither question at cardinality
ℵ₁ needs an extra axiom. There D is countable, and the trace count
forces the continuum above ℵ₁.

At cardinality continuum a failure of strong dimension zero would
imply cozero complementation. A bad pair of zero sets gives a surjection
onto the unit interval by dividing the absolute value of the first
witness by the sum of both absolute values. Select one point per fibre
and transfer the resulting continuous bijection to X, obtaining
g from X onto the unit interval. There is a Cantor set K disjoint from
g(D), since the interval contains continuum many pairwise disjoint
Cantor sets and D has smaller cardinality. The full subspace
D ∪ g⁻¹(K) has isolate set D, which is cozero there by distance from K.
Transfer gives cozero isolates in X.

### Further restrictions on a Hausdorff counterexample

Write λ = |D|. If D is not cozero, the boundary of every zero set
is small. Indeed, let A be the complementary cozero set. Its isolated
points D ∩ A are dense in A, so their closure contains the boundary.
If the boundary were full, the subspace consisting of it and D ∩ A
would be a copy of X whose isolates are cozero. In particular, for a
continuous map into a metric space the inverse image of any closed
set has small boundary, using the distance to that set when nonempty.

Suppose further that κ has uncountable cofinality. The ideal of
subsets of D with small closure is then closed under countable
unions. Suppose each Aₙ ⊆ D has small closure but the union A has full
closure. Delete the union of these small closures from the closure
of A, retaining a full set S. In A ∪ S the isolate set is A, and each
Aₙ is clopen there, since no point of S belongs to its closure and all
points of A are isolated. Thus A is cozero, contradicting the assumption
on D by transfer. Any subset of D of size less than λ has small
closure, since otherwise it would be the full set of isolates of a
copy of X. Thus λ has uncountable cofinality too.

For arbitrary κ, independently of the cozero assumption, let J be the
ideal of subsets of D with small closure and H the ideal of subsets
of D closed in X. These ideals satisfy two further restrictions.

* For each E outside J, the two ideals restricted to E are
  simultaneously isomorphic to the original ideals. Indeed the closure
  of E is a copy of X with isolates exactly E, and closures of subsets
  of E are the same in that copy.
* Given fewer than cf κ members of J, one permutation of D maps all
  those members into H. Retain D and delete all nonisolated points in
  their closures. This leaves a full subspace with the same isolates,
  in which all the specified sets are closed. A homeomorphism back to
  X restricts to the desired permutation.

In the second assertion the deletion removes fewer than κ points, so
the permutation also preserves J in both directions. Consequently, if
J has a cofinal family under inclusion of size less than cf κ, it
follows that H = J. This last equality suffices for both implications,
without any assumption about D being cozero. To see this, take any
A ⊆ D with a nonisolated adherent x. If a full set S of nonisolates lay
outside its closure, then D ∪ S ∪ {x} would be a copy of X in which A
had small closure but was not closed. Thus almost all nonisolates are
in the closure of A, in the sense that fewer than κ are missed. No
continuous real function can separate two nonisolates, for disjoint
closed intervals about their values would yield two such subsets A
with disjoint closures. This gives strong dimension zero as before.
Any nonclosed cozero set then lies in D and has full closure, again
giving cozero complementation. Therefore a counterexample to either
implication requires cof J ≥ cf κ.

Moreover, H ≠ J forces every point to have a small closed
neighbourhood. Take A ∈ J not in H, a nonisolated adherent x, and a
small open neighbourhood V of x. In the full subspace

    (A ∩ V) ∪ {x} ∪ (X ∖ (closure A ∪ V))

the first two terms form a small clopen neighbourhood of the
nonisolated point x. Therefore the set Q of nonisolates having small
closed neighbourhoods in X is nonempty. If Q were small, remove it,
keeping all of D. A nonisolated point with a small closed neighbourhood
in this copy has an open neighbourhood W in X whose trace has small
closure in the copy. Since W ∩ D is dense in W, the closure of W in X
meets the copy in a small set and is therefore small. This contradicts
the removal of Q. Thus Q is full, and transferring from D ∪ Q proves
the assertion.

Independently of the cozero assumption, suppose λ and κ are regular.
Then every subset of X of size less than λ is closed and discrete.
For a nonisolated x consider the property of being in the closure of
some subset of D of size less than λ. All nonisolates have the same
truth value for this property. It is preserved in both directions
under homeomorphisms onto D ∪ S with S a full subset of N, so if it
varied we could take S to be a full set of one of the two truth values.
If true everywhere, enumerate D in order type λ. Its initial segments
would have small closures covering X by regularity of λ, contradicting
regularity of κ. Finally, if x were a limit point of any set of size
less than λ, choose a small open neighbourhood V of x. Retain x, the
given set in V, and all of X outside V. In this copy of X the point x
is still nonisolated and is in the closure of the fewer than λ relative
isolates in V, a contradiction.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
