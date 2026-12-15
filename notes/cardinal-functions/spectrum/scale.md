# Three ccc Lindelöf profiles with χ above the continuum

Write κ = ℵω > 𝔠 and λ = κ⁺. The goal before adding the weight-raising
summand is c = L = ω, d = w = λ, χ = κ, size 2^κ.

## Scale

Let I be a linearly ordered set of size κ, the ordinals below the
initial ordinal of κ. Choose by recursion words b_α ∈ I^ω for α < λ,
such that α < β implies b_α(n) < b_β(n) for all sufficiently large n.
At stage β there are at most κ earlier words. Inject them into κ.
Require b_α(n) < ℵ_(n+1) throughout. At coordinate n consider only
those indexed below ℵₙ. Regularity
of ℵ_(n+1) then supplies a strictly larger value than all earlier
values indexed below ℵₙ. Each earlier word is considered eventually.
This uses eventual strict increase only, with no cofinality requirement.

## The compact product and its refinement

Write D=(I ∪ {∞})^ω with the ordinary topology of a product of
one-point compactifications of discrete I. Embed I^ω in D and let B
be the range of the b_α. Refine D by making every element of B an
isolated point. All finite powers of this refinement are Lindelöf.

First establish the following fact. Suppose T ⊆ D^m is nonempty,
compact, second countable, and for every i<m, α<λ the set of points
x∈T with x_i=b_α has empty interior in T. Then some x∈T has x_i∉B
for all i. Indeed each set A_i of x with x_i∈B is meagre in T.
Otherwise fix i and take the least ordinal γ for which A, the
preimage of {b_α: α<γ}, is nonmeagre. Such γ exists by assumption.
Every individual fiber is closed nowhere dense, so for x∈A we may
discard all y∈A whose index is at most that of x, losing only a
meagre set.

Take a countable dense subset D₀ of A. For each n let R_n(x,y) mean
for all k≥n that if both x_i(k), y_i(k) belong to I, then
x_i(k)<y_i(k). This is a closed condition on the pair since any
failure is witnessed at two isolated values. For each x∈A, the
union over n of the sections R_n(x,–) contains all later members
of A. Since they form a nonmeagre set, at least one section has
interior meeting A (the boundaries of these closed sections are
nowhere dense). Thus it contains y∈D₀. The index of y strictly
bounds that of x. So A lies in the union, over D₀, of countably
many meagre initial segments, a contradiction. Apply Baire to T
and the finite union of the A_i. The same argument works with a
specified subset of the m coordinates in place of all coordinates.

Now let C⊆D^m be any nonempty compact set. Fix a set J of coordinates.
Suppose no fiber x_i=b_α, i∈J, has relative interior in C. There
is a nonempty compact second-countable T⊆C with the same property.
Choose a countable increasing sequence of nonempty countable samples
S_n⊆C. At stage n, let I_n be all values in I occurring in words in
S_n, a countable set. For each basic test involving finitely many
evaluations at coordinates, each required to equal or differ from
a specified value in I_n, consider its intersection with C. If nonempty,
add a point there to S_(n+1). For each i∈J where the i-coordinate
is not constant on this intersection, add two points witnessing
the change. Then T is the closure of the union of all samples. It
lies in the product on the countable alphabet ⋃I_n plus ∞, hence is
second countable. The tests over this alphabet form a basis for T.
If an i-coordinate is constant equal to b_α on a nonempty relative
open in T, take one such test witnessing this. Its letters occur at
a common stage, so this coordinate was constant on the intersection
of that test with C. That intersection is relatively open nonempty
in C, a contradiction. The preceding fact therefore gives a point
of C with no scale marks on J.

To prove Lindelöfness, fix any cover of D^m by refined opens.
Call a compact subset bad if no countably many of these opens cover
it. Suppose there is a bad compact subset and choose one, C, maximizing
the number of coordinates identically equal to some scale element.
In C remove the union of all relatively ordinary open regions that
can be covered by countably many of the refined opens. The closed
remainder C' is nonempty by compactness. Every closed subregion of
C meeting C' in its relative interior is bad. If a new coordinate
were constant at a scale element on a nonempty relative open of C',
choose a relatively closed neighbourhood F in C whose interior meets
C' and with F∩C' contained in that fiber. The part of F in the fiber
is compact with an extra fixed coordinate, so is countably covered
by maximality. Its complement in F is a countable union of ordinary
compact sets, one for each place where the coordinate differs from
the prescribed word, since every prescribed letter is isolated. Each
of these compact sets misses C', hence has a countable subcover by
the definition of the removed regions and an ordinary finite subcover.
Thus F is countably covered, a contradiction.

Apply the preceding fact to C' with J the coordinates not fixed at a
scale point throughout C. We obtain x∈C' having no marks on J. Any
refined basic neighbourhood of x restricts to an ordinary open set
on C, since every isolation requirement on the remaining coordinates
holds throughout C. One cover element therefore already covers an
ordinary relative neighbourhood of x in C, contradicting x∈C'.

## The cones

Use coordinates (n,t), where n is natural and t is a word in I of
length n. A delayed path (N,b) in ℕ×D produces the set of tests
(n,t) where n≥N and b restricted to n equals t. For each finite list
of delayed paths take the union of their test sets. These unions are
the underlying space X, a subspace of the binary cube on κ coordinates.
In addition to this subspace topology declare the sets
O_α = {x: (n,b_α↾n)∈x for arbitrarily large n}
open. Membership in O_α is equivalent to having b_α in the list
of paths representing x, since a finite union of bounded subsets of
ω is bounded and distinct words have a distinguishing coordinate.

The map from each finite power of the refined D, for each fixed list
of delays, to X is continuous. Each test sees only finitely many
exact letters and is clopen. Each O_α pulls back to the union of
coordinate copies of the isolated point b_α. These countably many
images cover X, so Lindelöfness follows from the finite power claim.

Every finite set of tests occurs as a point of X, by taking for each
test the path that starts showing at that length and is ∞ from
then on. One can therefore satisfy any finite consistent prescription
of test values, together with any finitely many positive marks, by
appending the corresponding paths with sufficiently large delay.
Consequently two refined basic opens are compatible whenever their
ordinary tests are compatible, proving ccc by the ccc of the ordinary
cube. Every point has finitely many marks. Thus the ordinary local
base, restricted by all the marks of the point, gives character ≤κ.
There are λ basic opens and λ marks to meet, so d=w=λ. The space is
Hausdorff and has size at most 2^κ. Add the ordinary full binary cube of weight κ to pin the
character and cardinality. The latter has density ≤κ and is compact
ccc. Under 2^κ>λ this gives 01033024. Raising weight to 2^κ gives
01034024 and raising it to λ⁺ under 2^κ>λ⁺ gives 01034025.

Written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
