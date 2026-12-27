# The obstruction to a locally compact envelope

The requested theorem is the negation of
OpenProblems.PorterWoodsMonkSetTheory.LocallyCompactSigmaCompactGroupEmbedsInCompactlyGenerated,
TBE-OP-2415. The target requires Hausdorffness, local compactness, a compact
set generating algebraically, and a closed topological embedding of groups.
Caprace and Cornulier, On embeddings into compactly generated groups,
arXiv:1211.5509, Theorem 1.3 pp. 2–3 and §5, especially Corollary 5.5
p. 10, give permutation examples with no nontrivial homomorphism into
any compactly generated locally compact group.
We use the same family with block sizes going to infinity. There is a direct
compactness proof for the embedding obstruction that avoids invoking
the structure theory of locally compact groups.

## The group

Let X be a countable union of disjoint blocks B_n of size n, with height
map h:X→ℕ. Consider the group S of permutations preserving the partition
into the union of the first n+1 blocks and the individual blocks B_j
for j>n, for some n. This is an increasing union of subgroups K_n,
the permutations preserving the partition given by q_n(x)=max(n,h(x)).
Every transposition belongs to S. For the topology take at the identity
the base T_n consisting of height-preserving permutations fixing every
point of height ≤ n. The T_n are descending subgroups and have trivial
intersection. For every g∈K_k, conjugation by g preserves T_n for n≥k
since both g and its inverse preserve the tail levels individually
and preserve the initial segment setwise. Thus this gives a Hausdorff
group topology.

Each K_n is compact as the image of the product over i of the finite
discrete symmetric groups of the fibres of q_n. The product map is
continuous since agreement in all coordinates ≤ max(n,m) gives agreement
modulo T_m. Hence S is σ-compact. Since K_0 contains T_0, there is a compact
identity neighbourhood and S is locally compact.

## A finite observation

Write c(x,y,z)=(x y)(x z) for the product of two transpositions, using
distinct letters, and consider a homomorphism into any topological group H.
Given a compact set C and a neighbourhood V of 1, there is an integer N
such that if all the indicated 3-cycles in a block of size > N map into C
then they all map into V.

Indeed, choose a neighbourhood D of 1 such that bDb⁻¹ ⊆ V for b∈C²,
using compactness of C². Cover C by finitely many sets in each of which
any two elements u,v satisfy uv⁻¹∈D. Fix x,y,z distinct. For sufficiently
many letters i distinct from x,y,z the images of c(x,i,y) lie in C. Some
two, say i,j, have quotient in D. This quotient is the image of c(x,i,j).
The element b=(i y)(j z)=c(y,i,j)c(j,y,z) has image in C², fixes x
and sends i,j to y,z. Conjugation therefore puts the image of c(x,y,z)
in V. This argument only uses products and conjugations among the
3-cycles and applies unchanged after any inner automorphism in H.

## Propagation

Suppose that f:S→H is a topological group embedding into a compactly
generated Hausdorff locally compact group. Choose a compact neighbourhood
V of 1 in H whose preimage under f is contained in T_0, using the induced
topology. Let L be a compact symmetric generating set and take
C={l v l⁻¹ : l∈L, v∈V}. Choose N as above. Continuity puts the images of
all cycles supported in a sufficiently remote block in V. Choose such
a block of size >N. For any l∈L their conjugates land in C, hence all
land back in V by the observation. Inducting over products shows that
all H-conjugates of every such 3-cycle belong to V. But in S a single
transposition exchanging one point of the block with a point of another
level conjugates a 3-cycle there to a permutation that does not preserve
height. This contradicts f⁻¹V⊆T_0. No closed image is needed.

## Stronger conclusion for continuous homomorphisms

The same bound proves the full continuous-homomorphism assertion of
Corollary 5.5. Given any fixed three-cycle and neighbourhood U of 1 in
H, choose compact neighbourhood V⊆U and n larger than the bound above
and the heights of the three letters. Conjugating a cycle of the nth
block by the three swaps pairing its letters with the prescribed ones
puts its image in V by propagation. Thus all 3-cycles have trivial image.
All transpositions involving a common letter now have identical image.
Any transposition therefore has the same image as one supported by two
arbitrarily high letters. Continuity kills all transpositions.

Given g∈S and a neighbourhood of 1 in H choose m large enough both
that g respects the stage-m partition and that T_m maps into the
neighbourhood. Correct g successively by left multiplication by the
transposition (x,gx) at each of the finitely many letters of height ≤m,
using the current permutation as g. Each correction preserves the
stage-m partition and fixes x without disturbing any fixed letter.
The final permutation belongs to T_m and has the same image as the
original g. By Hausdorffness, the image must be 1.

The [permutation group](../../lean/TopologyByExample/Theorems/LCEmbedding) and its
universal homomorphism obstruction give the
[negative solution](../../lean/TopologyByExample/OpenProblems/Resolved/LCEmbedding.lean).

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
