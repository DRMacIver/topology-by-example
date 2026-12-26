## Reading the projected polynomial

For one exam row i the function selecting positions (all original
positions plus positions supporting sufficiently heavy monomials) is
arithmetical relative to its table of rational cuts. Images of a
finite set by this map are arithmetical likewise. Thus use the
existing compilation from Language.Arith to uniform predicates,
with the ordinary exam-input oracle, to get two fixed formula tokens
for reading positions and reading the selected coefficients. No
correctness assumption on the table, even that it is a probe, is
needed. All numbers, finite sets and rational codes are represented
by hereditarily finite sets. The program tokens are chosen once in
the old model.

For any tuple parameter and arbitrary names for an exam and an
injective basis, use the maximum principle with the first predicate
to get a name for the selected position. The corresponding variable
is the value read from the named basis at that position. Boolean
values of the second predicate give all requested rational cuts
of coefficients. This proves Walsh.Readings for a semantic family
given by any such two names.

To obtain the entire resulting code internally, form the uniform
family of these truth values over all selected positions, finite
sets and parameter values in the old configuration space. The
represented GermMap computes the corresponding lower-stage variable
labels, and its Boolean homomorphism the lower-stage cuts. For
duplicates, use the arithmetical enumeration of first occurrences.
The resulting list is injective and contains all labels by the
representative argument in CaptureSmall.Selecting. For the
coefficient indexed by m in the output list, take the supremum
of the positive answers to rational comparisons on the image of m
in the raw positions. This is the correct coefficient because the
Boolean values determine any limit. One more arithmetic formula
returns the actual lower cuts, including the case where the rational
comparison at equality had the wrong answer. That suffices for
transfer from upper to lower probes independently of tests.

For the additional conclusion about tests in the earlier model a
further obligation is uniform dependence on configuration parameters.
The numerical calculations preserve Borel measurability by the same
arithmetic grammar. The projected values of variable labels and
cuts must preserve Borel dependence as well as internality. One can
prove the former by the existing pure Borel reading theorem on cuts,
then for variables by the analogous recursion for charts of names
with arbitrary parameters in S. This is a separate piece from
definability of the projected code and will be investigated.

## Projection of Borel variable arrays at arbitrary limits

A proof reducing to the existing scalar Borel projection and the
successor variable projection. For each i<j let A_i(t) be the actual
projected variable, as computed from the internal tables of the
GermMaps. Thus in each generic extension the graph on (t,z) is
internal. It may not yet be known Borel. Assume the composition law
and projections of Borel families to all earlier proper cuts.

First include in the graph the terminal answers, z in the upper
alphabet for which a(t)=z is purely true. This is a Borel graph by
the scalar projection on tuples, applied to t and z jointly. The
domain exists as a Borel test by the section property. It is a
subgraph of A_i since labels of constants are unchanged.

For each arity n fix t to range over X^n by restricting the upper
array along a chart; we will need induction on n for exceptions.
In the i-th extension consider all Borel subgraphs of A_i on this
domain. By TraceCCC at arity n choose a countable family whose
union has maximal domain modulo the ideal of tuples hitting a
fixed countable set. Indeed choose a maximal disjoint family of
positive Borel restrictions of the candidate domains and use
countably many witnesses. Every Borel subgraph then has domain
contained in the union off a small exceptional set. Add explicitly
the terminal graph, so all terminal answers are covered without
exceptions. Call this subgraph B_i with domain D_i. The assertions
quantify only over internal Borel sets and the internal true graph,
so in the ground choose names for B_i and D_i by the maximum
principle, simultaneously at all cuts needed.

For a later proper cut k, totalize B_k by the default ∅. Apply the
induction hypothesis on the smaller interval from i to k to project
this Borel family, and restrict the result to the pure scalar
projection of D_k. This gives a Borel subgraph of A_i, by equality
of germs and composition. Thus, outside a countable support of bad
coordinates in the i-th extension, the pure projection of D_k is
contained in D_i. Use this for countably many k cofinal in the
support of the input. The union of the exceptional supports is
still countable inside that extension.

Fix t avoiding these exceptions in the i-th extension. If absent
from D_i then the gap propagates purely to all the chosen k. This
is impossible by the same stabilization proof as in CutEvents:
the open cover deciding a(t) eventually gives a terminal value
purely true at a later cut, contradicting the gap there. No
exception treatment is needed at later cuts here because D_k
includes the terminal domain exactly for all their generics.

Finally, for each of the countably many exceptional vertices and
each possible position, use the result for arity n-1 on the upper
family with that fixed vertex inserted. These are all actual ground
vertices, even if their list was chosen in the i-th extension.
Combine the countably many graphs and B_i. At arity zero the ideal
is trivial. This gives the full projected graph as a Borel test.
The countable-support reduction may use the usual freezing lemma
at the chosen i-generic to replace a pattern name by an ordinary
one. For cofinality greater than ω the support is bounded.

## Model-stage tags from full tables

Use internal pools indexed by all stages below j when producing
the universal tables. To verify that outputs of tests in K with
inputs tagged only by K-coordinates retain this property, argue
on membership of the fresh stage in K. Suppose r<j outside K and
let k be the least member of K∩(j+1) above r. It cannot be a
successor or a limit of countable cofinality, by elementarity and
closure under countable sequences *in* the model. The projected
array at k, if it is in the trace on Borel names of K, has a
countable support in K, necessarily bounded by an ordinal in K
below k, hence before r. Projection from k down through r cannot
introduce tag r. This bound is taken for the projected array at
k, not for the original name at j, because the station chosen at
an intervening step could depend on earlier coordinates outside
the original support.

## Simplification at limits via recurrence of domains

Replace the maximal partial graph argument above by the existing
CaptureProjection recurrence of *domains*. Fix one chart b of
arity m mapping tuples t to parameters in S. At each proper cut k
let the terminal domain be the open event
    ∃ z ∈ S, ρ_{kδ}(v(b(t))=z).
By preservation of configuration tests by scalar projection, then
section and chart restriction, this is Borel. It carries the correct
label by GermMap.eq_iff and constancy at each old z. No test for
membership in the upper alphabet is required.

Take a final family open code G with columns (t,z) exactly when
v(t)=z. It is a name for a configuration test, by the upper Borel
graph assumption and the algebra. In the chosen initial generic
use the tail pattern s, read_named, the basis of ground configuration
tests from Base.generated_extension, and bounded to take an ordinary
reading F bounded by countably many coordinates. Choose cuts x_n
covering this support, starting with the initial cut.

Iterate on tuples the operation at n of joining the terminal
domain at x_n with the projection of the domain at x_{n+1}.
Take countable unions as usual. The existing Regular, stop_at and
FailureThread machinery works with arbitrary terminal Borel events.
Once there is no change along s, any missing tuple at the initial
generic would give a propagating failure on all cuts, by fusion,
in some final ordinary generic. But F has a value z for the
parameter b(t) there, because its supported version is the graph
of a variable, total over S. By later this answer has a matching
witness at a proper cut, contradicting failure. Therefore one
countable approximation gives the whole graph at that chart.

To show the approximations give Borel graphs, induct on countable
ordinals. On the image of a domain under b use the restricted
actual graph of the projected variables. The graph is internal into
S at every cut by VariableFamily.project. At a countable union of
domains use the corresponding union of image restrictions, which is
internal since the domains and the fixed actual graph are internal.
For the terminal domain use the scalar projected joint graph. At
a step, totalize the next restricted graph over S using a default
label, project this total Borel family by the induction hypothesis
on shorter intervals, and restrict it to the image of the projected
domain. This is correct by equality of germs on the projected event
at every old tuple, and composition. Images are tests by Base.image_borel.
Finally the whole actual graph is a countable union of the restrictions
over the chart images of the whole tuple powers. This last union is
again internally indexed by the charts and the actual graph.

This argument uses neither maximality modulo the tuple ideal nor
additional covering over frozen exceptions. Only the terminal event
needs to be generalized in CaptureProjection.AtStep and FailureThread.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
