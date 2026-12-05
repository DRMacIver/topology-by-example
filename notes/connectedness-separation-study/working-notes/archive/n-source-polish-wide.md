# Nontrivial Polish widely connected spaces exist

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

Targeted source check, 5 December 2026. Scratch only; no Lean claim or
claim about the unresolved biconnected Polish problem.

David Lipham, *Widely-connected sets in the bucket-handle continuum*,
Fundamenta Mathematicae **240** (2018), 161–174:
[primary arXiv PDF, version 8](https://arxiv.org/pdf/1608.00292).
The page numbers below refer to that PDF's printed pagination.

* Section 6, Theorem 4, p. 12, explicitly proves that W[X₃] is widely
  connected and completely metrizable.
* The construction is a subspace of the planar bucket-handle continuum,
  and includes its diagonal Cantor set. It is therefore separable and
  nontrivial. Its compatible complete metric need not be the inherited
  Euclidean metric.
* Proposition 10, pp. 12–13, explicitly proves that W[X₃] is **not
  biconnected**. Its proof first shows that deleting any countable subset
  leaves it connected, then produces two disjoint nondegenerate connected
  subsets by a Bernstein allocation.

There is also the later direct statement in David S. Lipham,
*Dispersion points and rational curves*,
[arXiv:1904.04463v8](https://arxiv.org/pdf/1904.04463v8), Example 2,
pp. 7–8: a rim-discrete widely connected Gδ subspace of the plane exists.
The final paragraph of that example explicitly verifies complete
metrizability. Its statement does not assert biconnectedness.

## Dispersion points

Independently of these constructions, every nontrivial widely connected
T₁ space X has connected punctures and hence has no dispersion point.
Here is the short argument, so no extra source theorem is needed.

If X\{p}=A⊔B were a separation, then A∪{p} would be a proper closed
connected subset of X. To check connectedness, a separation of A∪{p}
would have a nonempty side H missing p. This side is closed in X because
A∪{p} is closed, and open in X because A is open in X. That contradicts
connectedness of X. Since A is nonempty, A∪{p} is nondegenerate, contrary
to wide connectedness. Thus X\{p} is connected. A nontrivial connected
T₁ space is infinite, so this puncture remains nondegenerate and p is
not a dispersion point.

Consequently Polishness, wide connectedness, and absence of dispersion
points are jointly possible in ZFC. Any impossibility argument for the
main problem must use biconnectedness as an additional hypothesis.

## Countable deletion: the two constructions behave differently

The countable-deletion statement in the first paper is specific to its
construction. In Proposition 10 the starting observation is that the
local vertical-quasicomponent conclusion of Proposition 7 survives adding
one arbitrary point to the excluded closed jump graph. Enumerating the
deleted points and assigning one to each excluded graph permits the
Baire argument of Proposition 8 to be repeated. Proposition 9 then gives
connectibility of each remaining strip. Every vertical fiber is still
dense, since it is a real interval minus a countable set. The final
argument at deleted diagonal points uses the two-sided bucket-handle
charts and the dense surviving base coordinates. These are geometric
properties of W[X₃], not consequences stated for arbitrary Polish widely
connected spaces. The Bernstein step after countable-deletion robustness
has been established is the general Polish-space step.

The later rim-discrete example shows that the robustness cannot be
generalized as suggested. Here is the deduction from the exact Example 2
statement, independently of its construction.

Let M be that nontrivial rim-discrete widely connected Polish plane set.
Choose distinct points and, by regularity, an open neighborhood V of one
whose closure misses the other. Choose a nonempty basic open U⊂V whose
boundary S=∂_M U is discrete. Then cl_M U is proper, and S is closed
discrete and countable by second countability. Moreover

    M\S = U ⊔ (M\cl_M U)

is a separation into two nonempty relatively clopen sets. The proper
closed sets cl_M U and M\U are both totally disconnected: any
nondegenerate connected subset of either would be dense in M by
wideness, contradicting proper closedness. It follows that both pieces
of the displayed separation are totally disconnected, and hence M\S
is totally disconnected. Thus S is a closed countable dispersion set.

In fact S is infinite. The puncture argument above can be iterated:
each finite puncture of a nontrivial widely connected T₁ space is still
connected, nontrivial, and widely connected. Therefore no finite S can
produce the displayed separation.

So a Polish widely connected space can have a closed countably infinite
discrete dispersion set. There is no conflict with Proposition 10: the
two papers use different strip constructions, and the older robustness
argument relies on the special local property just described. The
countable-core theorem therefore cannot by itself contradict wide
connectedness plus Polishness. Example 2 does not establish the additional
biconnectedness required by the main problem.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
