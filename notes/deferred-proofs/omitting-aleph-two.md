# A regular space omitting ℵ₂

Goldstern, Judah and Shelah, *A regular topological space having no closed
subsets of cardinality ℵ₂*, Proceedings of the American Mathematical Society
111 (1991), 1151–1159. The relevant statement is the first corollary on
p. 1152. The paper is available at https://shelah.logic.at/files/95363/369.pdf.

The theorem `TopologyByExample.OmittingAlephTwo.exists_omitting`
in `Spaces.OmittingAlephTwo.Omission` provides a regular T₁ space of
size greater than ℵ₂ in which every uncountable closed subset has full
cardinality. The companion theorem `exists_omitting_both` states the
omissions of ℵ₁ and ℵ₂ together. `OpenProblems.Resolved.OmittingAlephTwo`
applies this to TBE-OP-3388.

## Proof outline

* If 2^𝔠 exceeds ℵ₂, use βℕ and the existing theorem
  `CountableSupportCoarse.mk_ultrafilter_le_of_isCompact`.
* Otherwise CH holds and 2^ℵ₁ = ℵ₂. In this case `exists_gap` provides
  a space of size 2^ℵ₂ in which all countable sets are closed, and
  uncountable sets have closure of full cardinality.
* The large space uses ranked branches of height ω₂. At a limit of
  countable cofinality we keep the branches whose ranks, earlier
  coordinates and restriction codes are all below this limit.
  Countably many codes suffice to identify a restriction there, and CH
  bounds their number by ℵ₁. Every small family of branches appears
  together at arbitrarily high such stages.
* For each injective family of length ω₁ choose limit candidates.
  Their coordinates record all earlier restrictions of the family,
  with one free bit at each stage. A sufficiently high rank ensures
  that distinct source branches have distinct restrictions at every
  stage where the limit candidate appears.
* At a stage, earlier Boolean coordinates extend by complete
  accumulation along the recorded families, in order of rank. A new
  block of ℵ₁ coordinates separates each active restriction from every
  countable set of others while realising all required finite patterns.
  This replaces the single separation demand per stage from the
  paper, avoiding a separate diamond principle or elementary-model
  assumption. In the induced topology every candidate belongs to the
  closure of its family.

This is an adaptation of the proof on pp. 1152–1158 for the first
corollary. The general main theorem for arbitrary λ and a stationary
diamond sequence is outside this claim.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
