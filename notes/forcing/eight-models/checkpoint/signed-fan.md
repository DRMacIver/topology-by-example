# Labels in the ultrafilter tree

For a fixed stage assign the tag (b,s) to the finite stem s,
where b is the vertex indexing that stage. A label at s is either
an element of the incoming pool T or tagged at some extension u
of s. Consequently every label at a child of s avoids the tag for s,
even if some of those children have already used their own tags.

Fix a single internal assignment of the certificates R_s for all
finite stems. For a graph representing the name a, close the
relation of stem and label under two rules.
1. Include (s,z) when z is in T and the equality to z can be forced
at the stem s.
2. For an array f and a parameter x, suppose a large set of children
s^k already carry the respective labels f(x,k). Give s the label of
this row of f computed at the station of s.
The inductive closure is internal, since the rule is definable.
Equivalently use membership in every internally closed relation.
This latter predicate is convenient for choosing tables of names.

Induction proves the range invariant above. If the station sees a
constant value, it is a label at some child; the alternative carries
the tag of the current stem. For comparing two outputs, equality of
their station labels is equivalent to equality on a large set of
children: each of the two rows eventually avoids this stem's tag.
Thus at a step we may pass from the child comparisons to the parent
comparison, using the pure decision equivalence in StemFilter.
First compare any derivation against a constant in T. The base case
uses directedness of trees with the same stem. Then compare any two
derivations by induction on the first, splitting on the last rule of
the second. In particular the relation is functional at each stem.
Its domain contains every stem deciding a value, and is closed when
a large set of children belongs to the domain. For the latter take
the sequence of their labels with a default elsewhere. Its graph is
internal and countable, so can be used as an array ignoring the
extra parameter. Pruning away the complement using CaptureRank.complete
then gives all stems.

For Borel dependence on a parameter, first take the domain of the
terminal answers using the graph of Boolean pure truth jointly in
the parameter and the output label. The graph is a scalar projection
of a test, and sections handle the existential quantifier. Starting
from this domain, iterate the child step on domains as in CaptureRank.
The partial graph of labels at every countable rank is Borel. At a
successor use a single array of all the child labels, with a default
on the missing parts, then the measurability of the station's table.
At countable limits use unions. On each chart of the parameter space
this domain calculation stops at a countable ordinal by TraceCCC.
The countably many charts cover all parameters. This yields the joint
Borel graph and the array needed to evaluate signs on a model row.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
