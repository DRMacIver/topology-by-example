# First-countable large isolated family with Lindelöf degree continuum

Take λ least with 2^λ > 𝔠, and well-order I in type λ. Isolate all full
branches b : I → Bool. Adjoin nodes p, binary maps on initial segments
R of I that can be written as unions of countably many nonempty principal
initial segments Iic(sₙ). A node is specified by its domain and values
there. Different sequences giving the same node are not different points.

There are at most 𝔠 nodes. Indeed |I| ≤ 𝔠 and each Iic(s) has fewer than
λ elements, hence supports at most 𝔠 binary maps. Recording countably
many such cutoffs and the restrictions at them suffices to determine a
node, since 𝔠^ω = 𝔠. There are at least 𝔠 nodes since I contains a
countably infinite sequence of distinct points. Its generated segment
admits all bit assignments on that sequence.

For i ∈ R take the neighbourhood of p consisting of p and all isolated
branches that agree with p through i but do not agree with p throughout
R. These are open, form decreasing bases and the chosen countably many
cutoffs suffice at each p. An isolated branch extending p is excluded
from every such neighbourhood, and a branch differing from p is excluded
once its differing coordinate has been reached. Distinct nodes disagreeing
on a common coordinate are separated by restricting both nodes through it.
Otherwise their domains differ. If i is in q's domain but not p's, every
coordinate in p's domain lies below i. Thus every branch in q's neighbourhood
at i extends p, and hence lies outside every basic neighbourhood of p.
This proves the Hausdorff property.

Every infinite set S of isolated branches has an accumulation node.
Start at S₀ = S. At step n, let sₙ be the least coordinate on which the
branches of Sₙ vary. Choose an infinite fiber Sₙ₊₁ of that coordinate in Sₙ.
All branches of Sₙ₊₁ agree through sₙ. These successive initial segments
fit together since the Sₙ decrease. They determine a node p on the union
of Iic(sₙ). Given i in the domain, choose n with i ≤ sₙ. All branches of
Sₙ₊₁ agree with p through i, but at least one fails to extend p since
Sₙ₊₁ varies at sₙ₊₁. This proves the assertion without a cofinality
assumption on λ.

Cover the nodes by at most 𝔠 members of an open cover. At most finitely
many isolated branches are left since otherwise an accumulation node
would contradict the choice. The nodes are a closed discrete space of
cardinality 𝔠, so L = 𝔠. The isolated branches show c = d = w = |X| =
2^λ > 𝔠. Character is ℵ₀. This is rank 01222102 in ZFC.

This argument is for the ordinary Lindelöf degree. The isolated branches
form a discrete subspace larger than the continuum, so the hereditary
analogue fails for this example.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
