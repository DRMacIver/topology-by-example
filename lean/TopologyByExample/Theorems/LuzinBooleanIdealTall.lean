/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinBooleanIdealBaire

/-!
# Tall ideals and convergent sequences

For an ideal containing the finite sets, tallness is exactly the condition
for having no injective convergent sequence. It is also equivalent to
closedness of the finite supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean.Ideal

variable {ι : Type*} {I : Order.Ideal (Set ι)} [TopologicalSpace (Set ι)]

/-- An ideal is tall if every infinite set contains an infinite member of the ideal. -/
def Tall (I : Order.Ideal (Set ι)) : Prop :=
  ∀ D : Set ι, D.Infinite → ∃ B ∈ I, B ⊆ D ∧ B.Infinite

/-- Tallness is exactly what makes the finite supports closed. -/
theorem closed_iff_tall (h : Agreement I) : IsClosed (finiteSupports ι) ↔ Tall I := by
  constructor
  · intro hc D hd
    obtain ⟨A, ha, hsub⟩ := (h D).mem_iff.mp
      (hc.isOpen_compl.mem_nhds (show D ∈ (finiteSupports ι)ᶜ from hd))
    refine ⟨D ∩ A, I.lower inter_subset_right ha, inter_subset_left, ?_⟩
    exact hsub (show D ∩ A ∈ window D A from fun i hi ↦
      ⟨fun h ↦ h.1, fun h ↦ ⟨h, hi⟩⟩)
  intro ht
  apply isClosed_of_closure_subset
  intro s hs
  by_contra hn
  obtain ⟨B, hb, hbs, hi⟩ := ht s hn
  obtain ⟨x, hx, hfin⟩ := mem_closure_iff_nhds.mp hs _ ((h s).mem_of_mem hb)
  exact hi ((show x.Finite from hfin).subset fun i hi ↦ (hx i hi).mpr (hbs hi))

/-- Tallness prevents convergence of injective sequences. After removing the
limit, mark one differing coordinate per term. Every ideal member is eventually
avoided, and an infinite collection of marks contradicts tallness. -/
theorem no_sequence_iff_tall (h : Agreement I) (hf : ∀ A : Set ι, A.Finite → A ∈ I) :
    ¬ HasNontrivialConvergentSequence (Set ι) ↔ Tall I := by
  refine ⟨fun hn ↦ (closed_iff_tall h).mp (Classical.byContradiction fun hc ↦
    hn (sequence_of_not_closed h hc)), ?_⟩
  rintro ht ⟨⟨u, x, hu, hx⟩⟩
  obtain ⟨N, hN⟩ := ((finite_singleton x).preimage hu.injOn).bddAbove
  have differ (n : ℕ) : ∃ i, ¬ (i ∈ u (N + 1 + n) ↔ i ∈ x) := by
    by_contra! he
    have hle := hN (show N + 1 + n ∈ u ⁻¹' {x} from Set.ext he)
    exact (by omega : ¬ N + 1 + n ≤ N) hle
  choose d hd using differ
  have avoid (A : Set ι) (ha : A ∈ I) : ∃ M, ∀ n ≥ M, d n ∉ A := by
    obtain ⟨M, hm⟩ := eventually_atTop.mp (hx ((h x).mem_of_mem ha))
    exact ⟨M, fun n hn hi ↦ hd n (hm (N + 1 + n) (by omega) (d n) hi)⟩
  have hinf : (range d).Infinite := by
    intro hfin
    obtain ⟨M, hm⟩ := avoid _ (hf _ hfin)
    exact hm M le_rfl (mem_range_self _)
  obtain ⟨B, hb, hs, hi⟩ := ht _ hinf
  obtain ⟨M, hm⟩ := avoid _ hb
  apply hi
  apply ((finite_Iio M).image d).subset
  intro i hi
  obtain ⟨n, rfl⟩ := hs hi
  exact mem_image_of_mem _ (show n ∈ Iio M from lt_of_not_ge fun hn ↦ hm n hn hi)

end TopologyByExample.LuzinBoolean.Ideal
