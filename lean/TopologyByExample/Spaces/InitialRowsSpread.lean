/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsWindows
public import TopologyByExample.Theorems.CountableSpread

/-!
# Hereditary Lindelöfness by induction on the length

A finite test of a prefix projects to an open set of full rows.
After selecting countably many of those open sets, every prefix
omitted from the corresponding windows lies below a selected length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- A projected test capturing a second prefix forces it into the original
neighbourhood unless the second prefix is shorter. -/
private theorem project {p : Point D} {U : Set (Point D)} (h : U ∈ 𝓝 p) :
    ∃ V : Set D, IsOpen V ∧ full p ∈ V ∧
      ∀ q : Point D, full q ∈ V → q ∈ U ∨ q.ht < p.ht := by
  obtain ⟨F, hF, hf⟩ := window_mem h
  refine ⟨Subtype.val ⁻¹' test F p.bit, (test_open _ _).preimage continuous_subtypeVal,
    fun i hi ↦ (full_bit p (hF i hi)).symm, fun q hv ↦ ?_⟩
  refine or_iff_not_imp_right.mpr fun hn ↦ hf fun i hi ↦ ?_
  have hl := (hF i hi).trans_le (le_of_not_gt hn)
  exact ⟨hl, (full_bit q hl).trans (hv i hi)⟩

private theorem reduce [HereditarilyLindelofSpace D] (S : Set (Point D))
    (ih : ∀ p ∈ S, IsLindelof {q ∈ S | q.ht < p.ht}) : IsLindelof S := by
  refine isLindelof_iff_countable_subcover.mpr fun U ho hu ↦ ?_
  choose j hj using fun p : S ↦ mem_iUnion.mp (hu p.property)
  choose V hop hv hstep using fun p : S ↦ project ((ho _).mem_nhds (hj p))
  have hl := HereditarilyLindelofSpace.isLindelof (full '' S)
  have hc : full '' S ⊆ ⋃ p, V p := by
    rintro _ ⟨p, hp, rfl⟩
    exact mem_iUnion.mpr ⟨⟨p, hp⟩, hv _⟩
  obtain ⟨K, hk, he⟩ := hl.elim_countable_subcover V hop hc
  choose A ha hA using fun p : S ↦
    (ih p.val p.property).elim_countable_subcover U ho (fun _ h ↦ hu h.1)
  refine ⟨⋃ p ∈ K, insert (j p) (A p), hk.biUnion fun p _ ↦ (ha p).insert _, ?_⟩
  intro q hq
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (he (mem_image_of_mem _ hq))
  rcases hstep p q hx with h | h
  · exact mem_iUnion₂.mpr ⟨j p, mem_iUnion₂.mpr ⟨p, hp, Or.inl rfl⟩, h⟩
  obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp (hA p ⟨hq, h⟩)
  exact mem_iUnion₂.mpr ⟨i, mem_iUnion₂.mpr ⟨p, hp, Or.inr hi⟩, hm⟩

/-- Hereditary Lindelöfness passes from the full rows to their prefixes. -/
theorem hereditary [WellFoundedLT L] [HereditarilyLindelofSpace D] :
    HereditarilyLindelofSpace (Point D) := by
  refine ⟨fun S _ ↦ ?_⟩
  have below (a : L) : IsLindelof {q ∈ S | q.ht < a} := by
    induction a using WellFoundedLT.induction with
    | ind a ih =>
      refine reduce _ fun p hp ↦ ?_
      have he : {q ∈ {q ∈ S | q.ht < a} | q.ht < p.ht} = {q ∈ S | q.ht < p.ht} :=
        Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1.1, h.2⟩,
          fun h ↦ ⟨⟨h.1, h.2.trans hp.2⟩, h.2⟩⟩
      rw [he]
      exact ih p.ht hp.2
  exact reduce S fun p _ ↦ below p.ht

/-- Every discrete subspace is countable. -/
theorem countable_spread [WellFoundedLT L] [HereditarilyLindelofSpace D] :
    CountableSpread (Point D) := by
  have := hereditary (D := D)
  exact countableSpread_of_hereditarilyLindelof

end TopologyByExample.InitialRows
