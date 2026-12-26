# Through a positive cone

Fix a positive cone Q over a countable transitive model N with sections, ccc and CH.
Let T ⊆ S be an old alphabet and E an internal open code for one element of T. To
obtain a total array that reads E eventually on every generic of Q, use ccc to
thin to a countable predense family D of conditions deciding a value. Each p in D
decides exactly one value, by testing E in a generic containing p. For a letter z
in S, a condition p in D is good if z∈p and every other q in D containing z
agrees with p. Agreement means that they have an E-column in common. Read
the unique common value where there is such a p, and use a fixed element of T
elsewhere. This is a configuration test on (z,y) since D is countable and
internal, each q is a test, each single column test for p∈D is equality with
a fixed point of S, and agreement of fixed p and q has constant truth value.
Encode this as a total array by ignoring the first argument. For any Q-generic H
choose p∈D∩H. Q-eventually z belongs to p and every q∈D containing z belongs
to H, using internal countable conjunction on q with the observed value as an
old parameter. In particular p is good and the read value is the value of E.

To transport two such graphs through a guide, represent the test that their rows
agree by its Boolean value. A bounded lattice homomorphism on Q's completion
with point decisions supplied by the guide sends this Boolean value to true
exactly when the guide filter satisfies the test. This follows from restriction
to a guide condition for the positive and negative test, and does not require
countable completeness of that homomorphism. The same argument handles equality
to a constant. Consequently an internal label table on the rows implements
a germ map for the cone. Enforce the meaning of the reading array uniformly by
requiring that each p in a column of E has dense refinements on which the row is
constant in that column. This condition uses quantification only over old sets.
The guide label is independent of the chosen array by comparing two readings
of the same graph.

At a forcing successor the upper and lower variable alphabets are old and the
choice of guide depends on the prefix generic and suffix pattern. Use the
existing slicing and dense pullback of names to produce the local E. Need one
tail domain for all values of each input name, so thin the deciding conditions
of the input graph before choosing a common suffix domain. Assemble each lower
graph with the prefix forcing theorem and verify equality/constant Boolean
values via the pure homomorphism on the upper completion. The internal
representation must permit all equivalent graph codes.

## Prefix and product details

Correction to the sketch: the full product need not be ccc. Use a maximal
antichain in the domain of the upper graph, viewed as a Decision for its
domain times {∅}. Pattern.spans already applies to either kind of suffix.
Predensity under a spanning pattern y implies that the sliced graph is
total on a dense subset of the prefix. Call this condition TotalSlice. The
property uses only old sets. The sliced graph is still functional, so for
any prefix generic its unique value is the unique value on the product
with the filter of old subpatterns of the given assignment. This product
is always a filter (take unions), even when it is not generic.

For equality, let the upper event C assert existence of a common label of
two graph codes E and F. On any filter it means that their interpreted
relations intersect. On every prefix generic with the assigned suffix,
the two relations are singletons by the preceding paragraph, so equality
of their labels is equivalent to seeing C. The existing slicing decision
for this one column C and GuideLink.value_iff turn Witness C into the
guide assertion that those two labels are equal. This is the pure Boolean
value of equality by pureHom_value. No alignment of the frozen suffixes
used for E, F and C is needed.

Choose output names by one witnesses% in the augmented lower order with
the upper graph codes as indices. In the extension use the prefix generic
set and the suffix filter, choose a TotalSlice, form the dense pull via
the last coordinate's table of interpreted names, then evaluate Labelled
on the certificate for the index selected by the suffix. This formula is
absolute: its apparently unbounded witnesses f and the entries of σ are
bounded by old tests and components of the old certificate. The rest
uses the prefix powers and old graph code as explicit parameters. The
prefix dense pull is specified extensionally by those parameters. This
avoids a second name or collection construction at the prefix. Assemble
the represented GermMap from the resulting internal table of names.

## Interface for all kinds of stage, 05:05 UTC

Cleanest version is one internal table Z of labels in each prefix extension.
Its entries are ordered pairs ((k,F),y) where k is a guide index, F an open graph code
on the stage poset and y the label. Z is a single name in the prefix forcing.
I provide a construction of such a name by separation from any uniform local
predicate Φ V D k F y given a name D for packed parameters. The table need only
give the right answers for actual valid codes. The formulas in the eventual
augmented lower model will use the table as an evaluated parameter, so no
absoluteness across models is needed.

Proposed namespace Forcing.CaptureIteration. Structure
```
def LabelAt (Z k F y : ZFSet) := ZFSet.pair (ZFSet.pair k F) y ∈ Z

structure LabelLaw {V : CTM} (Q : ForcingPoset V.carrier)
    (T T' U Z k : ZFSet) : Prop where
  total : ∀ (a : Q.ElementName T) F, a.Realizes F → ∃ y ∈ T', LabelAt Z k F y
  eq : ∀ (a b : Q.ElementName T) F H, a.Realizes F → b.Realizes H →
    ∀ y ∈ T', LabelAt Z k F y → ∀ z ∈ T', LabelAt Z k H z →
      (y = z ↔ ∃ p ∈ U, ∀ x : Q.Generics, p ∈ x.val → a.eval x = b.eval x)
  fixed : ∀ (a : Q.ElementName T) F, a.Realizes F →
    ∀ y ∈ T', LabelAt Z k F y → ∀ t, (∀ x : Q.Generics, a.eval x = t) → y = t

theorem Plan.GuideLink.germMap
    {W : I.prev.poset.Name} (B : GuideLink I W X)
    (hA : Answers I.prev I) (hc : C.Sound f (insert j j))
    (ht : T ∈ M.carrier) (ht' : T' ∈ M.carrier)
    (Z : I.prev.poset.Name)
    (h : ∀ G, ∀ hg : IsGeneric I.prev.poset G,
      ∃ Q : ForcingPoset (M.extend _ hg).carrier,
        GuideCover Q C.indices (W.eval hg) ∧
        ∀ k ∈ C.indices, LabelLaw Q T T' (apply (W.eval hg) k) (Z.eval hg) k) :
    ∃ A : ForcingPoset.GermMap hA.pureHom T T', ∃ E ∈ M.carrier, A.Represents E
```
I will supply cone LabelLaw and generic table name from any uniform predicate and
a name for Q.P. For the fan and branch please aim at the above LabelLaw for an
arbitrary table Z agreeing with your own uniform formula on valid codes. I will
also supply a strengthened form for use in polynomial transfers.

## Internal certificate for cone columns

The supplied cone panel gives an actual guide at each index, and every
condition belongs to at least one of them. Keep only these two requirements,
the internal equation for the order, and the sign certificates. Each guide
is detected by CaptureFormula.Guiding from CaptureCone.Filters. This predicate
does not require ground parameters or preservation of the stronger panel
statement in further extensions. The internal axiom of choice gives a table
of certificates simultaneously, by selecting witnesses for Stamped with
schedule H(i,w(η)), guide W(η). The resulting formula ConeRows is uniform and
can feed any later selection by the forcing maximum principle. Conversely
it supplies some cone D (reading the internally quantified arity and base),
the GuideCover of its poset by W, and one SignedStation at each guide.

For each η, the new tag is (w(e(i)),w(η)), where e injects the stage
indices into Ω = ω₁. Any variable stamped with this tag would have a tag at
exactly stage i by injectivity of the two numberings. None can lie in the
upper pool, which only retains stages A outside i+1. All such variables and
the whole upper pool lie in the lower stage pool if i ∈ A. Applying
SignedStation.labelLaw thus gives precisely the required local assertion for
any prefix table Z computed by Labelled at this certificate and tag.

## Reading a Borel family at a fixed assignment

Encode the graph of an internal variable family by one event E, using the
first projection of its argument as the input and the second projection
as the candidate value. The old tests generate all new tests in arbitrary
extensions by the ground section property. Hence E is a name over that
basis. At wide stages freeze by reading the event after adjoining the tail
assignment and using the chain condition preserved there. At narrow stages
use the countable tail obtained by induction on generated tests, and
FixedCounts.generated_eq to return test membership after adjoining a tail
through a settling pattern over any prefix generic. In either case Seen is
ordinary membership in a single prefix name, at every parameter. Equality
of two columns in all product generics, potentially at different parameter
values or domains, also implies equality on the fixed assignment by
transport of forced truth. Thus this single reading agrees with each
individual frozen variable on all prefix generics.

At the last forcing Q pull the reading through the dense map. The generic
extensions agree by assembly, hence the pull is a configuration test at
every Q-generic. At any t the readings give exactly one value in T by the
individual total-slice theorem. Package the pulled event on pairs as an
internal family with the open-predicate lemma. BorelLabels at Q therefore
applies, and Selects.label_at gives precisely the projected value at each
t. The resulting prefix test remains a test after adjoining the tail.

## Restricting projection to the final forcing

PatternGeneric proves that the assignment is itself generic jointly with
any ordinary prefix generic under Sound. Thus the assigned point of a local
Q-generic is an actual augmented generic. The guide conditions are directed
and generate a filter on Q-generics. Its image under assignment tends to
the germ filter at the lower augmented point, because every Boolean value
is represented by an event code and B.point_pure detects exactly forcing
below some guide condition. Pull back any polynomial projection along this
map. Its tightness and coefficient limits pull back immediately. For its
representatives use B.read_variable to obtain local names for the old names,
then B.Selects.label_at to compute each output label. This gives a local
projection at the guide, independent of the rest of the iteration. Since
the same operation also transports the upper estimate of each evaluation,
it suffices to check evaluation at the good sign row for such local projections.

## Cone families

Read a single open event on S by induction on Named over the basis of
configuration tests. A configuration test is read constantly. A mask uses
the cone's representative for the masking Boolean value. Complements and
countable unions commute with generic eventuality on tests. For the latter,
choose the test representing each constituent from the ground test algebra
using the first-order condition equating forces with dense truth. The
family of these representatives is internal and countable. This gives an
open event a joint Borel reading g on (t,z), valid for every generic.

Apply this to the event of a variable graph, using x = (t,y). A candidate
y with g(x,z) might vary with z in a way that is invisible for every
fixed y. Discard candidates for which the fibre of g(x,−) on the cone is
not positive, a Borel test by the section theorem. For fixed t the remaining
candidates are precisely the possible values of that name by the forcing
theorem on a positive set. They are contained in a ground countable set by
the chain condition. Thus eventually at each generic exactly the actual y
is a candidate simultaneously for all y. Take this unique choice when
there is one, with empty configuration as a default. Configuration tests
admit the needed quantifiers, so this gives a single array in the ground
test algebra reading all variables. Use the ordinary station graph operation
to see the labels in the ground. All readings of the same variable give
the same label, completing the Borel conclusion.

## Cone signs

For a name for a sequence of coefficients it is not possible to identify
its entire value with a single old sequence eventually along a generic.
Instead, transfer arithmetic statements with a finite argument, and use
finite approximations in the sum of absolute coefficients.

Here is the transfer principle. Take a visible family of oracles f(z) on
the configuration space, a fixed generic x, and an oracle b such that each
single lookup f(z)(i) eventually gives b(i) under C.filter x. For any
formula with old external argument and any fixed finite object the truth
for b equals eventual truth for f(z). Freeze the external argument at
all seed predicates. Now every subformula applied to f(z) is a single
Borel test jointly on z and the finite argument, by Formula.eval. Induct
on the formula. Atomic oracle lookups use the given convergence. Negation
uses generic decision of a Borel test. For the existential quantifier use
C.eventually_ex on the countable core, with the applicable joint Borel
predicate encoded by one old set. All other steps commute pointwise.

Use C.read_config on the upper exam event E and permute arguments to get
one e reading at (t,z) the rational coefficient comparisons. Its bit
oracle is visible in z, and lookup at each finite object has the correct
generic limit. Thus the above transfer applies to Weight with integer
cost bound and to Trims by a rational polynomial at a rational tolerance.
Fixing an upper row r and a column n, write Fz for the resulting old
field at t,z, and Fx for the upper field at a generic x. With Fx of bounded
weight, for each ε>0 there is a fixed rational polynomial P with Trims
error < ε for Fx and eventually also for Fz under C.filter x. In particular
all coefficients of Fz are eventually uniformly within 2ε of those of Fx.
For any signs converging on every finite set of variables, evaluation of
Fz on those signs converges to evaluation of Fx by approximating both via P.

For upper basis arrays read their natural-letter graphs using the same
single occurrence test, taking unique candidate when available. This
produces f(t,i,z), jointly Borel in all arguments, tending per i to the
actual variable of position i in x. The possible values W over every
(t,i) form a Borel test by positivity of sections and projection. Include
the naturals and assume this subset of the upper pool is contained in the
sign pool. By the support theorem all f(t,i,z) use only countably many
old constants and vertices in t and z. Given any generic x and position i,
each vertex of the value in x can be avoided in z, so already it belongs
to these constants or t. Hence a single old basis v0(t) lists all possible
upper variables. The map sending i to the index of f(t,i,z) in that basis
is eventually well-defined and injective for each t,x. Indeed both require
only universal quantification over the naturals on a Borel test with old
parameters. Replace the map by the identity where it is malformed. This
embedding is arithmetic in t,z, so carrying the old field Fz along it
produces a field on v0 to which the existing station theorem applies.

Take the filter on pairs (x,z) whose eventual statements mean eventually
in the guide on generic x, eventually for z under C.filter x. Its second
projection tends to the station filter. Weight holds on the station filter
by arithmetic decision there and the transfer just proved. On the pair
filter, first move the given projection's index maps by the embeddings
of the preceding paragraph. Coefficient convergence and tightness on
that filter follow from uniform coefficient approximation. Compare this
projection with the station chart by Projects.canonical. For a comparison
of positions, use a variable representative of the projected name. Its
reading by an array gives its recorded label by PureLabel. Hence the
station distinguishes it from every different chart label, and identifies
it with equal chart labels since neither input can have the reserved tag.
Thus the output polynomial on labels agrees with the chart projection.
The station commutes with sign evaluation on the good row (requiring the
basis, selected array and residual test to be early). The upper bound on
generics transfers to this limit via the finite approximations above.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
