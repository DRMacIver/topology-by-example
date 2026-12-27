# Isbell–Mrówka spaces, scales and closed discrete subspaces

[The family](../../content/families/psi-spaces/index.md) uses an indexed
almost disjoint family on the integers. It includes the graphs of a
bounding scale, the branches coding those graphs, and the full binary
tree. The existing maximal example uses a different hypothesis.

## Literature

Rodrigues, Ronchim and Szeptycki,
[*Special sets of reals and weak forms of normality on Isbell–Mrówka spaces*](https://arxiv.org/abs/2112.09830v1),
Propositions 2.2, 3.2, 3.3 and 3.5, Corollary 2.3 and §5, give the
partitioner tests, their relation to λ-sets and Q-sets, and the
countable paracompactness criterion for branch spaces. A partitioner
almost contains each trace on one side and meets each trace on the
other side only finitely. Pseudonormality allows all countable sets
of tips to be separated in this way. Normality allows arbitrary sets.
For branches the two sides must be relatively Fσ. Conversely, exhaust
the two sides by relatively closed sets. To decide the colour of a
prefix use the first closed set meeting its cylinder, breaking ties
consistently. The colours stabilize correctly along every branch.

Corral Rojas, Rodrigues and Ronchim,
[*Weak λ-sets and almost-normal Isbell–Mrówka spaces*](https://arxiv.org/abs/2611.11025v1),
Corollary 6.6, bound the size of weak λ-sets by ℵ₁ in the extension by
ℵ₂ Cohen reals over CH. For TBE-OP-3674 a bound on ordinary λ-sets
suffices. The Lean argument proves that bound directly.

Hernández-Hernández and Hrušák,
[*Q-sets and normality of Ψ-spaces*](https://www.matmor.unam.mx/~michael/reprints_files/Q-sets_and_normality.pdf),
Topology Proc. 29 (2005), pp. 163–164, already answer the question of
TBE-OP-3674. They reduce it to the existence of a λ-set of size 𝔡 and
cite Miller, *Special sets of reals*, Theorem 22, for the bound ℵ₁ on
λ-sets in the Cohen model.

## The spectrum and the two cases of TBE-OP-3674

In a separable Fréchet–Urysohn Hausdorff space, choose for each member
of a closed discrete subspace a sequence from a fixed countable dense
set converging to it. Code the sequences by their graphs. Distinct
limits give almost disjoint graphs, and separating a countable subset
from its complement gives a partitioner. In a pseudonormal space this
produces a λ-set of the same size. For normal spaces the same proof
gives a Q-set. Branches give the converses, even with first countability
and local compactness.

If the dominating number is ℵ₁ then it equals the bounding number.
The graphs of a bounding scale have the required partitioners. The
resulting Ψ-space has the size of the dominating number.

For the other case, a λ-set of size ℵ₂ would give a matrix of ℵ₂ rows
of integers such that every countable set of rows is recognized by
infinite intersection with a single set of integers. In the Cohen
extension take a large family of isomorphic row names whose supports
form a Δ-system, then choose countably many of these rows. A name
for the proposed recognizing set has countable support. A further
row can be chosen with its petal disjoint from that support. Copy
finite conditions on the further row to fresh petals among the chosen
rows. Arbitrarily large hits in the chosen rows transfer back to the
further row without changing conditions on the recognizing set. This
contradicts recognition. In that model the dominating number exceeds
ℵ₁, ruling out the proposed space.

The two certified hypotheses give a split for the exact catalogue
statement. The two 30-point entries record the two sides. The scale
examples leave normality, complete normality, perfect normality and
countable paracompactness unassigned.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
