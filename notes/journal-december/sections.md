# Sections over a countable base

The merged open-map argument uses first countability of the source.
Here is the proposed strengthening, to be checked in Lean.

Let an open surjection $q:X\to Y$ have a countable zero-dimensional
$T_1$ target. Suppose each $x$ has a sequence $B_n(x)$ of neighbourhoods
such that each neighbourhood $U$ of $x$ contains
$B_n(x)\cap q^{-1}(V)$ for some $n$ and some neighbourhood $V$ of $q(x)$.
Then every continuous section over a closed subset $A$ extends to $Y$.

Start with arbitrary lifts extending the given section. As before, keep a
locally constant family of open sets of allowed lifts. At a turn for $(y,n)$,
shrink the allowed set at $y$ inside $B_n$ of the current lift. By openness,
there is a clopen neighbourhood of $y$ on which such lifts are possible,
the old allowed set is constant, and all earlier distinct points are avoided.
Shrink further so all prescribed lifts there lie in the new open set.
At a point outside $A$ use closedness, and on $A$ use continuity on $A$.
Make the change on the whole clopen set. Preserve every lift over $A$ and
all previously treated points. Once all pairs have been treated, the
permanent lifts form a section continuous at each $y$, by intersecting the
clopen neighbourhood from the appropriate turn with $V$.

For a closed map from a regular space with first countable fibres take a
local base within the fibre, lift each member to a neighbourhood in $X$,
then shrink to a closed neighbourhood. Given an open $U$ containing $x$,
choose one of these closed neighbourhoods $B$ whose trace lies in $U$.
The complement of $q(B\setminus U)$ supplies $V$. In a Hausdorff group
take the quotient by a compact first countable normal subgroup of countable
index. Translation identifies each fibre with the subgroup and compactness
makes the quotient closed. A section recovers a product of spaces. For the
identity path component of a group with an essential loop and a countable
dispersion set, the circle theorem supplies precisely these assumptions.

## Arbitrary closed subgroups, before formalisation

Compactness can be dropped in the coset case. Let H be a first countable
closed subgroup of a topological group G. For the quotient q by left
cosets one needs a countable base modulo inverse images. Take ambient
neighbourhoods Vᵢ of the identity whose traces on H form a base there.
For x in G choose neighbourhoods Bᵢ of x so that a⁻¹b lies in Vᵢ whenever
a,b belong to Bᵢ. Given W about x, take U about x and D about the identity
with U D contained in W. Choose i with the trace of Vᵢ contained in D.
If b belongs to Bᵢ and to q⁻¹ q(U ∩ Bᵢ), take a in U ∩ Bᵢ with q(a)=q(b).
Then a⁻¹b belongs to H and Vᵢ, so b belongs to W.

The coset space is regular. Given W about q(x), take a neighbourhood U
of the identity so small that q(a⁻¹b x) belongs to W for a,b in U. If
q(z) belongs to the closure of q(U x), then q(U z) meets q(U x), so
q(az)=q(bx) for a,b in U. Thus q(z) belongs to W. Closedness gives T₁.
For countable index this proves zero-dimensionality. The extension
theorem now applies to any section prescribed on a closed part, and
multiplying the resulting representatives on the right by H gives a
product homeomorphism even for nonnormal H.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
