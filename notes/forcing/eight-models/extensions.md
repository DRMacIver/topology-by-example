# Extending the iteration by finitely many vertices

This note proves the induction which keeps the
[section and localization properties](vertices.md) available. The
main point is to use auxiliary forcing orders with finitely many
extra points. They allow us both to evaluate names at old points and
to decide how to destroy a given Souslin tree without losing that
ability.

Write $W$ for the model after the [preparation](supports.md),
$G_i$ for the actual $P_i$-generic and $W_i=W[G_i]$. At each cut
we use the orders $\Theta_{i,n}$ of that note, starting with $J^n$.
We call the $n$ initial generic points the extra vertices. No extra
vertices means the actual iteration $P_i$. All orders use the same
patterns, on old countable supports, with the vertex part of a
condition given by a rectangle of $J^n$.

## Induction statements

We maintain the following statements at each cut $i$.

1. The orders have the chain condition, size bounds, pure decisions
   and localization of [the iteration lemma](supports.md).
   Forgetting any block of vertices gives a complete embedding of
   the order with fewer vertices into the one with more. The names
   for the common generic objects at actual coordinates agree under
   these embeddings. Permuting vertices gives the indicated
   isomorphisms.
2. For the countable models $M$ described below and each tuple $x$
   of $n$ distinct members of $U\setminus M$, the tuple $x$ and the
   actual coordinate generics induce a $\Theta_{i,n}$-generic over
   $M$. We denote its extension of the collapse by $N_i(x)$.
   For $x$ empty this is the collapse of $M[G_i]$.
3. The **extension property** holds. If $b\in M$ is a Boolean value
   of $\Theta_{i,n+k}$, write $\pi b$ for its projection to
   $\Theta_{i,n}$ (least Boolean cover). In the actual $W_i$,
   $\pi b$ is true at $x$ in the induced generic if and only if,
   outside every countable forbidden subset of $U$, one can pick
   $k$ further distinct vertices $y$ outside $M$ and $x$ with $b$
   true at $(x,y)$ in the corresponding induced generic.
4. The two properties of $U$ hold in $W_i$. In particular for the
   localization property we may use lists in the original ground
   model.

The induction starts with the [perfect tree construction](vertices.md).
More precisely, at cut $i$ we prove the assertions for every terminal
length $\lambda$ of the preparation with $i\le\lambda\le\kappa$.
Take patterns on $\lambda$ and supply model patterns on the model
part of $\lambda$. Choose the next recipe already in the shortest
case $\lambda=i$. For any longer preparation, the earlier arguments
apply to the models in that universe, with the same recipes. We
justify the passage between these universes below. We write the
argument for $\lambda=\kappa$ to keep the notation simple.

We first explain the models and deductions at a completed cut. Then
we give the successor and limit arguments. We use complete Boolean
algebras to take projections and joins. We use the orders themselves
for supports and for matching patterns.

### Models and generic objects

Take countable elementary $M$ in $W$ of a sufficiently large expanded
$H(\theta)$ containing the construction, its names and all operators
in use, and the cut in question. Use models supplied with a pattern
$t$ on $M\cap\kappa$ giving a $T_0$-generic over $M$. In particular
the letters on these coordinates are in $M$. There are such models
containing any prescribed parameters. Given names for them take an
elementary model $M_0$ before the preparation and meet its dense sets
for $A_\kappa*T_0$ by a sequence in $M_0$ using the countably closed
presentation. Cover all its coordinates in the process. Include the
union pattern as an assignment at the end. The resulting preparation
condition forces $M=M_0[A_\kappa]$ elementary, with unchanged old
intersections, and the indicated pattern generic over it. To see the
last assertion, one could continue with a $T_0$-generic through the
union, which already specifies its entire model trace. The same
construction applies on a shorter interval, and in the
[construction with signs](labels.md) we impose an extra requirement
in choosing $M_0$ and its extension.

At any cut $i\in M$, the induced generic of statement 2, once
established, is generic also over the collapse extended by the
restriction of $t$ to the tail from $i$. Indeed in the tail extension
the prefix is ccc and every maximal antichain there is old by
distributivity, all internally to the model. Thus we may combine
the two generics. For an interval ending at $j\in M$ the same applies
using $t$ just on $[i,j)$.

We record explicitly how conditions are read. At the initial coordinates
use membership in closed trees. At an $L$ coordinate use membership of
the generic branch in the condition tree. For a Boolean condition
of a Souslin tree use the node of the generic branch on a countable
level deciding it. Label nodes by level and number, so all the
labels on a model level are in the model. At a Borel algebra of
additional vertices use the Borel test on its generic tuple.
At a discrete coordinate test its
letter. These are the usual one-step membership tests. For example,
any two ultrafilter trees containing the same branch are compatible
by intersection at the longer stem. A Borel algebra here is generated
under countable Boolean operations by cylinder tests, so its generic
membership tests agree with evaluation on the tuple.

A condition belongs to the generic exactly when it passes all these
coordinate tests, reading each name in the earlier generic. At a limit
this follows by considering two conditions passing all tests. Above
some cut in their common range of iteration there are no disagreements
of guides on the overlap. Their earlier prefixes belong to the earlier
generic by induction. Thus they are compatible by amalgamation.
Since the actual generic meets a dense set deciding membership of
each condition, this suffices. In proving induced genericity at a
limit one uses also the following detail. A condition passing the tests
can be amalgamated with a second such condition by taking a prefix
in the induced prefix generic and using intersections on the common
tail. These intersections still pass the tests. Equivalently, after
meeting all model dense sets, use the dense sets for refining or
being incompatible with each of two model conditions.

All real data are read Borelly in the extra vertices with the actual
generics given. This applies to condition and Boolean membership and
to the interpretation of names for reals. Each integer or ordinal
datum is decided on a countable antichain, each condition has countable
support, and all names in a condition are from strictly earlier cuts.
Unfold these tests by well-founded recursion. In a tree coordinate
only countably many levels are needed for any one reading, bounded
by an old countable ordinal by ccc. When evaluating a variable Borel
code, first use ccc to bound its forced countable rank by a fixed
countable ordinal. Below such a bound evaluation is Borel, with an
arbitrary default elsewhere. These observations give actual Borel
codes by the same recursion in the model and in the ambient universe.
They apply also to a real name for the code of a relation with further
free real arguments.

### Localization follows from induced genericity

Put a $P_i$-name for a Borel array on a finite power of $U$ into
a model $M$ as above. For each tuple take the entries in $M$ as
constants, identify repetitions, and use the induced generic on the
remaining distinct tuple $x$. The array value is computed in $N_i(x)$
by the membership tests, since the code is read from the actual
generics. Internally the list theorem for $\Theta_{i,n}$, including
the initial $J^n$, supplies a list in $M$ of width
$\lfloor m_j^{\epsilon/2}\rfloor$. There are only countably many such
lists externally. The union of the first $\lfloor m_j^{\epsilon/2}\rfloor$
at $j$ suffices and is old by the countable distributivity of the
preparations.

## The quotient at a completed cut

In $W_i$ let $\operatorname{Pos}_k(B)$ mean that a Borel test $B$ on
$U^k$ holds on a tuple of distinct entries outside every given countable
exclusion set. Write $C_k$ for the algebra of Borel sets modulo the
$\sigma$-ideal of sets failing this test. For $k=0$ use ordinary truth.

**Quotient lemma.** The quotient of $\Theta_{i,k}$ over $P_i$ has
completion $C_k$. In particular $C_k$ is ccc. Positivity of the
section $B(x,-)$ of a Borel family is Borel on every parameter power
of $U$. In either order of the blocks,
$$
 C_n*C_k^{\rm new}\simeq C_{n+k},
$$
where the second algebra uses Borel codes in the first extension and
the same old set $U$.

For the first assertion send a Borel test to its Boolean value on
the extra tuple in the quotient. Put a name for its code in a model
$M$ as above. This value is nonzero exactly when its projection is
in the actual generic, and statement 3 with empty first tuple says
exactly that the test is positive. Here truth on a fresh old tuple
is genuine Borel evaluation, by the membership tests. The map
preserves countable operations. Its image contains the individual
conditions of the quotient by the same Borel reading, so is dense.
The completion is ccc by statement 1, hence every element is a
countable join from this image.

For $B(x,y)$ use such a model containing a name for $B$. For each
$x$, existence of distinct $y$ outside $M$ and $x$ satisfying $B$
already implies positivity of its $y$-section. Take the model entries
of $x$ as constants. The witness gives truth of the projected value
at the other entries of $x$, so apply statement 3. The converse is
immediate. This gives a Borel test by the section property, since
the excluded model vertices form a countable set. In particular
$$
 \operatorname{Pos}_{n+k}(B)
 \quad\Longleftrightarrow\quad
 \operatorname{Pos}_n\{x:\operatorname{Pos}_k(B(x,-))\}.
$$
In the forward direction take a joint tuple outside the model and
the prescribed countable set. For the reverse choose the blocks
successively. This works with either order of the variables and after
intersecting with any Borel condition on the first block.

To check the test in a $C_n$ extension, a condition $D$ forces the
$y$-section at the generic $x$ small exactly when
$D(x)\wedge B(x,y)$ is jointly small. Indeed if forced small, cover
the countably many exceptional entries by an old countable set by
ccc. For every distinct old tuple $y$ outside it, the corresponding
$x$-section intersected with $D$ must be small. Use the displayed
equivalence in reverse order. Conversely a countable exclusion set
for the joint test gives one for the $y$-section in the extension.
For each fixed $y$ avoiding it, exclude also the entries of $y$ in
the $x$-test. This proves that the Borel test for positivity of the
fiber has exactly the right value on the generic tuple. Every new
Borel code can be read Borelly in that tuple, using countable antichains
and the rank bound as above. Thus joint Borel tests give all conditions
up to equivalence, with exactly the indicated zero ideal and Boolean
operations. This proves the lemma, including the ccc of the second
algebra in the extension.

In particular in $N_i(x)$ we may use Borel family readings from
the collapse of $M[G_i]$ with $x$ as extra parameters. The value of
the model's positivity test for a Borel family at $x$ is the true
ambient positivity of its section. Indeed a code asserting the test
for all old tuples can be taken in $M[G_i]$ by elementarity. The
assertion holds in the ambient universe on all $U$ tuples, and the
quotient lemma gives its internal interpretation at the extra tuple.

## Choosing a step

Ordinary steps are the ultrafilter trees of [the guide construction](guides.md),
including [coding](coding.md), or discrete letters. In one version
we also use steps to destroy a named normal splitting Souslin tree $S$.
Use this rule in $W_i$.

* If every $C_k$ forces that $S$ stays Souslin, force with $S$.
* Otherwise pick $k$ and $B\in C_k$ positive forcing its destruction,
  and use $C_k$ below $B$.

In the first case the generic branch destroys the Souslin property,
since a cofinal branch of a splitting tree gives an uncountable
antichain of nodes branching off it. In the second case the choice
of $B$ ensures destruction. At either type of step allow $\aleph_1$
guides. When the intended candidate is no longer Souslin one can
use the unit forcing with all these guides.

### The same step with extra vertices

Under the quotient lemma the model for $n$ extra vertices at cut $i$
is the $C_n$ extension of $W_i$. There use the same step, with the
following precise interpretation.

For $L$ keep the same alphabet and use the lifted ultrafilters defined
below. For $S$ keep the same tree. It is still Souslin by the choice
rule and its new Boolean conditions are still subsets of countable
levels. For $C_k$ below $B$ use the algebra of the quotient lemma in
the $C_n$ extension below the same test $B$ on the last $k$ variables.
In particular the order with this step, including the extra $n$
vertices, identifies with $\Theta_{i,n+k}$ below $B$ on the last
block. The identification respects projections forgetting any of the
first $n$ vertices by the Boolean tests on joint tuples. Discrete
steps are unchanged.

For an ultrafilter guide or an $L$ fan, read every new binary test
by a Borel family in $W_i$ on the $n$ vertices. For trees, ccc bounds
the required level uniformly, and for the last algebra use the joint
Borel reading. Declare it true in the lifted ultrafilter exactly
when the code supplied by $\Phi$ has value one at the extra tuple.
These pairs of input and output names give a name for an actual
operation. They cover all inputs by Borel reading. Conflicting
representations or failures of finite intersections would amount
to Borel conditions on the $n$ vertices, by the positivity test of
the guide algebra. They are empty on old tuples by the original
choices and hence have zero value. In the case of $L$ one uses
ordinary membership of subsets of the alphabet, since even a filter
chosen using an ideal was pulled back to the alphabet. There is no
need to reinterpret that ideal. The same argument gives (1) of
[the guide construction](guides.md) in the lift, using the common
list in $W_i$ for a Borel family of arrays. Thus all one-step
properties hold there. Using arbitrary additional variables or
permuting variables respects these operations, by the same finite
consistency test.

For $S$, use a guide extending each node. For $C_k$ we must take
some care to cover a dense set in **every** lift, since just extending
each old condition would not give this assertion.

For every positive joint Borel test $R(u,z)$ of any finite first
arity, restricted to the desired cone $B(z)$, choose a model as
above for its code. Choose $z_0$ of distinct entries outside that
model with $R(-,z_0)$ positive, by the reversed fiber test. Start
one guide with the request $R(u,-)$ for all distinct $u$ outside the
model and $z_0$ satisfying $R(u,z_0)$. This is a Borel request.
For a finite group of such $u$ concatenate their distinct entries.
The joint requirement holds at $z_0$, so by statement 3 its section
in $z$ is positive. This proves the finite intersection property.
Extend the guide in the usual way. In the lift it contains $R(u,-)$
on a positive set of $u$. Under any positive restriction on $u$
where a condition is proposed, repeat the argument with that
restriction built into $R$. Thus it is forced that some guide
contains the proposed condition. CH pays for all these guides
simultaneously. If more indices are needed, repeat an initial request
and construct the guide afresh at each index. In the splitting models
different tags must have their own ultrafilter constructions, even
when they start from identical requests.

These choices can all be made in the extension by the preparation
through $i$ and the iteration through $i$. Indeed the induction is
carried out also with preparation ending at the cut in question.
The arguments for models and earlier cuts use just the corresponding
restrictions of the preparation. Passing to the full preparation
afterward adds no countable data over the prefix, by commutation.
Tests on Borel codes, tuples, countable exclusion sets and the listed
operators on these codes are unchanged. A ccc assertion needed for
the next order persists by applying countable closure to the ccc
two-step forcing before commuting. This also applies to the products
with a tree in the choice rule. A witness to destruction already
forced by a positive condition persists by preservation of $\omega_1$.

## Successor verification

At an $L$ step forgetting vertices gives a complete embedding by
the extension of the ultrafilters and the rank proof of predensity
in [the guide construction](guides.md). This uses the usual two-step
argument, first taking the generic for the larger prefix. The generic
branch for the larger step is also generic for the smaller one.
Incompatibility is respected, since trees through a common branch
with compatible stems can be intersected at the longer stem. The
same rank proof in a collapsed model shows that the actual branch
induces a generic over $N_i(x)$. Here the lifted guide on every model
test is the trace of the actual guide. The test is a Borel family with
code in $M[G_i]$ evaluated at $x$, so the agreement follows from the
definition using $\Phi$ and its assertion on all old tuples.

At $S$ use the unchanged tree and countable antichains, each decided
by a common level. This gives both the complete embeddings and the
induced generics, with the same trace argument on guide tests.
At an additional-vertex step use the quotient lemma and permutation
of blocks. For induced genericity a model maximal antichain in the
last algebra has a countable sequence of Borel representatives.
The Boolean assertion that it is maximal is the assertion that
the complement of their union in the cone is small. The positivity
test transfers this assertion to the actual algebra, so the actual
generic meets it. More precisely the induced generic on $x$ followed
by the new generic tuple $z$ is exactly the one given by the quotient
description with $x,z$ as the two blocks. The same trace conclusion
for the guides holds here too. Discrete steps are immediate.

### The extension property at a successor

The implication from a fresh witness to projection follows from
the embeddings. For the other direction work below an actual
condition forcing the projection true at $x$. We can strengthen it
and work with a single model condition $r$ in place of $b$, since
$b$ is a countable join of conditions in the model and projection
preserves joins. A countable set to avoid may be enlarged to an old
countable set by ccc.

At $L$ let the actual stem be $\sigma$ and the stem of $r$ be
$\tau$. They are comparable since the projected condition requires
the common branch through $\tau$. If $\tau$ is longer, extend the
actual stem to it. If $\sigma$ is longer, intersect $r$ with the
event that the common branch passes through $\sigma$. This is a
model event at the smaller arity, and its image is true on the
actual condition, so the new projection is still true. We used
$\pi(b\wedge e(a))=\pi(b)\wedge a$ for the embedding $e$. Projecting
this strengthened requirement to the preceding cut in particular
requires $\sigma$ in the tree of $r$. Project down to the preceding
cut and fewer vertices. Projections in the two directions commute
down to this common order since the two embeddings into the large
order agree there. Thus the earlier extension property supplies
fresh $y$ with the needed prefix and tree test. Strengthen the
actual prefix accordingly. The interpreted tree of $r$ and the
actual tree can now be intersected at the longer stem. The
interpretation is a genuine tree in the actual forcing by the
trace assertion. This gives the required witness densely.

At $S$ bound the level reading the last entry of $r$ by a single
model ordinal, using ccc of its prefix. Refine the actual condition
to a node at least that high, fixing its ancestor on this level.
The ancestor has a model label. Intersect $r$ with the requirement
of passing through that ancestor, project and apply the earlier
extension property as above. The actual node then works. The
discrete case uses the same proof with a single letter.

At a $C_l$ step work over $W_i$. With the last $l$ vertices denoted
by $z$, the large event and its projection are Borel tests
$R(x,y,z)$ and $D(x,z)$ read in $M[G_i]$, using the identification
with the earlier orders and the cone on $z$. Take a positive actual
condition $A(z)$ forcing $D(x,z)$. Choose a larger model $M'$ of
the kind above containing names for the readings and $A$, the tuple
$x$ as constants, the countable set to avoid, the old model, and
a countable exclusion set witnessing smallness of
$A(z)\wedge\neg D(x,z)$. Such parameters in $W_i$ can be included
by taking their names, with $M'$ chosen in $W$. Pick old $z_0$
in $A$ outside $M'$ with distinct entries. Then $D(x,z_0)$ holds.
Over $M$, with $x,z_0$ fixed, the earlier extension property gives
$y$ outside $M',z_0$ satisfying $R(x,y,z_0)$. Now over $M'$ keep
$y$ fixed and use $z_0$ as the fresh witness for
$A(z)\wedge R(x,y,z)$. By the earlier extension property again this
is a positive test on $z$. It gives the required strengthening.
Using just the one model in both applications would not ensure that
the strengthening is positive.

### The section property at a successor

For $S$ there are no new reals, by the countable level reading.
Discrete forcing also adds none. At a $C_l$ step read a proposed
relation as a Borel test $R(x,y,z)$ with the additional generic
vertices $z$. Take the earlier countable hitting set with $x,z$
as parameters. For each fixed old $x,y$ with $y$ outside $x$, a
generic $z$ avoids those entries. The implication to a witness in
the countable set therefore holds modulo the small ideal, as it
holds on old distinct $z$ avoiding those entries. This suffices
for all the old tuples, which are precisely the tuples from $U$.

At $L$ the pure answers to the new relation are Borel on $U$ tuples
at each fixed stem. Here are details that also explain the role of
the auxiliary orders. Take a model containing the name. On each
tuple use its entries in the model as constants and read the induced
prefix generic on the rest. In this collapsed extension compute
the pure answer for the indicated stem to the relation applied to
the tuple. This is Borel in the tuple. There are countably many
choices of model entries and equality patterns. On each piece the
answer is read by model names over the prefix with the remaining
extra vertices, by the membership tests above. The pure witness in
the model interprets as a genuine tree at that stem and forces the
same answer by induced genericity. So these are the actual pure
answers. Take the union of the countable hitting sets for the
countably many stems. A condition forcing a failure for fixed
$x,y$ would give the same failure at its stem, since the condition
is compatible with the pure witness for each of the countably
many substitutions. The tuple can first be decided by strengthening.
This proves the section property. Localization follows as before.

## Limit verification

Suppose the assertions hold below a limit $\delta$. The chain condition
and the list and decision lemmas hold by [the support argument](supports.md).
To lift a condition forgetting some of the extra vertices, use the
same initial tests and interpret its later names by the complete
embeddings at earlier cuts. For an induced generic on an old tuple
use the corresponding induced prefix generics instead. In this latter
case we interpret a tail when its earlier prefix tests hold. At
each coordinate these interpretations give genuine conditions with
the prescribed guide by the one-step assertions. They give names in
the actual order, using defaults off the required prefix. Their
supports are the same, with model ordinals returned to their original
labels. This uses the old countable pattern on a model support.
Nothing requires the iteration to contain arbitrary new supports
from an extension by $J^n$.

For the global embedding both order and incompatibility are respected
by the earlier embeddings. Indeed for incompatibility cut beyond the
finitely many discrepancies of two conditions. To verify predensity
take a maximal antichain of the smaller order and a condition of
the larger. Supply a generic pattern through the latter's guides,
working temporarily in the extension by the pattern order. If
$\delta$ has uncountable cofinality the antichain is already at an
earlier cut. For countable cofinality take the ranks of
[the decision proof](supports.md#countable-cofinality) for this
antichain, with trivial labels. After plugging in the pattern use
the old transition lists there.

At a cut, take an earlier generic through the current larger prefix.
Its restriction to the smaller order is generic over the original
universe by induction. We need only the old predensity of the images
of the transition antichains, which persists for the same orders.
We do not assume completeness for new antichains after forcing
with the whole overlapping pattern. Thus the restricted generic
selects a transition witness, or a matched member at rank zero.
Strengthen the larger prefix to make this selection. Extend through
the next segment by amalgamating with the interpreted witness there.
The guides agree on the overlap. This forces smaller rank at the
next cut and leaves the remainder of the larger condition matching
the pattern, since it need not be changed. Repeating, one reaches
rank zero after finitely many moves, where the same amalgamation
gives compatibility with the indicated antichain member. All the
conditions witnessing this are old, so predensity holds in the
original universe. This proves completeness.

For the induced generic over $M$ apply the same argument to a model
maximal antichain, now with the assigned $t$. Given an actual
condition, begin at a cut in $M$ above its finitely many discrepancies
with $t$ on the model coordinates. At countable cofinality the model
has a sequence cofinal in $\delta$, so this can be one of the cuts
of its rank calculation. The induced earlier generics are generic
also over the appropriate model tail patterns. Hence the same
transitions apply. The condition at rank zero is read in the
actual generic by the coordinate tests, and the amalgamation forces
these tests. For uncountable cofinality use the model bound on the
antichain. This proves that every model dense set is met. Together
with the coordinate criterion this proves statement 2.

For statement 3, as at successors, start with an actual condition
forcing the projection true and select a single witnessing condition
$r$ of the larger arity from the model antichain. Take a model cut
past the finitely many disagreements of the two patterns on the
overlap. Projection to the common earlier order factors in either
direction. Thus the earlier extension property supplies $y$ avoiding
the given countable set with the prefix of $r$ true in the induced
generic at $x,y$. Strengthen the actual prefix to fix these vertices
and this assertion. The tail of $r$ now interprets as a genuine
matching tail and can be amalgamated with the remaining actual
condition. This proves statement 3.

Finally put a name for a Borel relation in $M$. For each earlier
cut $i$ of $M$ and each tuple, use its model entries as constants,
and use the other distinct entries as extra vertices. In the model
compute the pure truth of the test from $i$ to $\delta$ at the
assigned tail of $t$ and the induced prefix generic. This is a
Borel function of the tuple in $W_i$, by the countable decomposition
and membership tests used at $L$. In detail the model's pure answer
after plugging in the tail has an old model antichain code over
the prefix, since the tail adds no countable data and preserves
prefix ccc. Take a hitting set for this function at $i$. It can
be covered by a countable subset of $U$ in $W$, uniformly over the
prefix generic, by ccc. Take the union for all model cuts.

If an actual condition forces failure for this countable set, fix
the witnessing old tuple by strengthening and pass to a model cut
above every discrepancy of the condition with $t$ on model indices.
Over any prefix generic through its restriction, each of the model
pure witnesses for this tuple and for the countable substitutions
maps to an actual tail compatible with the given condition. It forces
the corresponding answer by statement 2. Thus the earlier pure
function would itself witness failure. We only used compatibility
with one witness at a time. This proves the section property, and
localization was already deduced from induced genericity.

This completes the induction. In particular the choice of a step
using $C_k$ invokes the quotient lemma only at a **completed earlier
cut**. No preservation of an arbitrary Souslin tree by the initial
perfect tree forcing was assumed.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
