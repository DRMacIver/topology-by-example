# Points of countable character under PFA

T20 asks for the existence of a point of countable character in every
nonempty compact Hausdorff space of countable tightness, assuming PFA.
The following direct argument uses the properness game for the given
axiom. The inspiration for finite marked sets and the game is the proof
of Theorem 3.1 of Dow and Juhász, *Spaces of countable free set number
and PFA*, [arXiv:2202.00356v1](https://arxiv.org/abs/2202.00356v1).
Here each point carries a closed set in which later points must lie.
This lets us vary the closed sets along the finite chain.

Suppose X has no singleton Gδ. Call the nonempty closed Gδ subsets
regions. Each contains two distinct points and can be shrunk inside
any open set that it meets. Countably many nested regions have nonempty
intersection, itself a region.

## The countable sampling lemma

Suppose every region E inside some initial region admits a label y
and an output region H ⊆ E. The label carries a point x(y) ∈ E and a
closed set F(y) containing H but missing x(y). Allow any additional
requirements on y and H, inherited on shrinking H.

There is a region Q inside the initial one and a countable family of
labels with Q an allowed output for each, such that the closure of their
points contains Q. Otherwise choose labels at ω₁ stages. Intersect all
earlier output regions with the initial region, then shrink this
intersection away from the closure of all earlier points. This is
possible by the assumed failure of sampling. Apply the hypothesis in
this smaller region and continue. Each cut of the resulting sequence
has closure of the initial part disjoint from closure of the tail,
as the entire tail lies in the region chosen to avoid the initial part.
This contradicts countable tightness and compactness.

## Tests on finite lists

A label y records a region G(y), a point x(y) of it, a region F(y)
inside G(y) missing the point and a countable ordinal. Fix an open
neighbourhood U(y) of the point with closure missing F(y).
For a set R of lists write R_y for the lists that enter R when y is
prepended.

Define largeness at length zero to mean that R contains the empty list.
At length n+1 an option in E is a label y with x(y) ∈ E and an output
H ⊆ E ∩ F(y) where R_y is large at length n. Largeness at length n+1
means every subregion admits an option. All these largeness properties
are inherited on shrinking.

Given E, R and n, we can pass to a smaller region with no option,
or every subregion admits an option. In the latter case use the
sampling lemma to obtain a smaller region Q and countably
many labels whose points have Q in their closure. Each such y has
Q ⊆ F(y) and R_y large at length n on Q. Fix choices for these decisions.

## Marks

Attach to a label a countable record M containing labels, tests R and
codes for records. The ordinal on the label is strictly above those
in M. Require M to contain R_y whenever it contains R and y. Further
require that whenever R in M admits an option in the label's region
G at length n+1, for any open set W meeting G there is y in M with
x(y) ∈ W, G ⊆ F(y), and R_y large at length n on G. Require also that R
is then large at length n+1 on G. The latter requirement is retained
from the decision that all subregions admit options.

Such a mark can be obtained with its region inside a prescribed one.
Take M closed under the decision functions, recording output regions
by labels with those regions. Include the starting region. List the
tests and lengths and perform the decisions successively, using only
regions and samples recorded in M. The intersection of the successive
regions has the required property. Choose a point in it and a further
region missing the point to finish the mark.

Say m precedes n when the ordinal increases, the record, code and label
of m are all included in the record of n, and G(n) ⊆ F(m). In particular
the point of n is outside the closure of U(m).

## The game

Use finite chains of marks. Extend by inclusion, requiring that if an
inserted mark a precedes an old mark b, and every old mark strictly
between them has point in U(b), then the point of a belongs to U(b).
This is transitive by applying the same condition first to the marks in
the intermediate chain.

For a cofinal set D and finite lower chain p, let R(D,p) be the lists
which contain all additional labels of some member of D obtained from
p by adding marks above p. For every such list choose a witness.
Against a sequence of cofinal sets, collect countably many data starting
with the records, codes and labels of the starting condition. Close in
successive rounds under the preceding countable operations, R(D,p) and
the records, codes and labels of the witnesses to lists already present.
Use only cofinal sets already played and finite data already available.
Return the countable set of conditions with codes and labels seen so far.
In the limit every condition using such data has occurred in a response.

Place a mark b above the starting condition using the resulting countable
record. Start its region below the last marked future region, or in X
if the starting condition was empty. In any extension in D, let p be
the marks below b. They are recorded at b. In particular R(D,p) is a
test there. The upper part from b on shows that this test is large on
G(b) at the length of that part. Indeed at each successive mark the
appropriate test with the earlier labels removed belongs to its record.
Working backwards, there is an option at the mark by taking its label
and the region of the following mark, or its own future region at the
last step. Thus the test is large there by the mark requirement.

Let W be the intersection of those neighbourhoods in the extension
which contain the point of b. Read off a list witnessing R(D,p) from
the record at b, using the mark requirement to choose each label with
point in W and future region containing G(b). The chosen member of D
for this list has occurred in a response. All its additional marks
precede b. Take the union of the two conditions. This extends both,
since an inserted point between p and b meets every neighbourhood
required by the extension rule, and all marks from b onwards are
added at the top of the other chain. This proves properness.

## The contradiction

Apply PFA with the ℵ₁ requirements to have some ordinal at least α.
The union of the resulting filter is a chain unbounded in ω₁.
For each nonzero α choose a condition in the filter reaching α and
its first mark of ordinal at least α. By pressing down, on an unbounded
set of α all lower ordinals in these conditions are bounded by a fixed
γ. For such α above γ, every mark of the union with ordinal strictly
between γ and α has point in the neighbourhood of the chosen mark.
Indeed the two marks appear in a common extension in the filter and
the earlier one has to be inserted just before the chosen one.

The points of the chosen marks have a cluster point along the tails by
compactness. Countably many of them suffice to put it in their closure.
Choose α from the unbounded set beyond all their ordinals. This puts
the point in the closure of the neighbourhood of the chosen mark,
but also in its closed future region by the tail property. The two
sets are disjoint. Hence there is a singleton Gδ, which gives a point
of countable character by compactness.

## Transfer and applications

The implementation uses the countable record codes of Evgenii Pavlov's
`NoSModels`. The poset of marked chains and its tests are in
`Theorems/PfaCharacter`. Only the axiom on orders in the first universe
is needed. For a larger space first take a nonempty closed Gδ inside
the closure of a countable subset by Juhász's lemma. By C-closedness
and the Ismail–Nyikos bound this closure has cardinality at most the
continuum. Apply the argument to a small copy and lift the local base
back through the Gδ set. This gives a point of countable character
and, by shrinking inside an arbitrary nonempty open set, a dense set
of such points.

By C-closedness a nonclosed subset fails to be countably compact.
Choose a countably infinite subset with no accumulation point in the
given subset. Its remainder in its closure is closed, nonempty and Gδ
in the closure. A point there of countable character is the limit of
a sequence from the countable set. This proves sequentiality, hence
sequential compactness. Applying the result on embedded compact
Hausdorff subspaces proves the assertion for k₃-spaces. For compactly
coherent R₁ spaces first pass to the Kolmogorov quotient.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
