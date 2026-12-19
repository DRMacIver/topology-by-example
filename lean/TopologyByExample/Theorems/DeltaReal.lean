/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaMatrix
public import TopologyByExample.Theorems.DeltaTall
import TopologyByExample.Theorems.GammaPairReal

/-!
# A δ-set of reals which is not a γ-set under CH

The construction adapts Theorem 3.1 of Bardyla, Šupina and Zdomskyy.
The clopen cover given by omitted coordinates has no γ-subcover because
every infinite set of coordinates contains an infinite support of the family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.DeltaExample

open GammaPair SelectionPrinciples

variable {a : OmegaOne → Bits}

private theorem miss_id (h : ∀ α, Miss id (a α)) (x : space a) : Miss id x.val := by
  rcases x.property with hx | ⟨α, hα⟩
  · obtain ⟨N, hn⟩ := eventually_atTop.mp hx
    exact Eventually.of_forall fun n ↦ (eventually_ge_atTop N).mono fun k hk i hi ↦
      hn i ((hk.trans (Nat.right_le_pair n k)).trans hi.1)
  rw [← hα]
  exact h α

/-- The cover by omitted coordinates precludes the γ property. -/
theorem not_omegaGamma (ht : Tall a) (hm : ∀ α, Miss id (a α)) : ¬OmegaGamma (space a) := by
  classical
  let U (i : ℕ) := {x : space a | x.val i = false}
  have ho (i : ℕ) : IsOpen (U i) :=
    (isOpen_discrete ({false} : Set Bool)).preimage
      (show Continuous (fun x : space a ↦ x.val i) from
        (continuous_apply i).comp continuous_subtypeVal)
  have hp (i : ℕ) : U i ≠ univ := by
    let z : Bits := fun j ↦ decide (j = i)
    have hz : z ∈ space a := Or.inl ((eventually_gt_atTop i).mono fun j hj ↦
      decide_eq_false hj.ne')
    intro he
    have : (⟨z, hz⟩ : space a) ∈ U i := he.symm ▸ mem_univ _
    simp [U, z] at this
  have hc (F : Finset (space a)) : ∃ i, (F : Set (space a)) ⊆ U i := by
    obtain ⟨n, hn⟩ := ((eventually_all_finite F.finite_toSet).mpr fun x _ ↦ miss_id hm x).exists
    obtain ⟨k, hk⟩ := ((eventually_all_finite F.finite_toSet).mpr hn).exists
    exact ⟨Nat.pair n k, fun x hx ↦ hk x hx _ ⟨le_rfl, Nat.lt_succ_self _⟩⟩
  intro h
  obtain ⟨f, hf⟩ := h.eventually_mem U ho hc
  have hfin : (range f).Infinite := by
    intro hfin
    have hev (j : ℕ) : ∀ᶠ n in atTop, f n ≠ j := by
      obtain ⟨x, hx⟩ := not_forall.mp (mt eq_univ_of_forall (hp j))
      exact (hf x).mono fun n hn he ↦ hx (he ▸ hn)
    obtain ⟨n, hn⟩ := ((eventually_all_finite hfin).mpr fun j _ ↦ hev j).exists
    exact hn _ (mem_range_self n) rfl
  obtain ⟨α, hα, hs⟩ := ht _ hfin
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hf ⟨a α, Or.inr (mem_range_self α)⟩)
  apply hα
  refine ((finite_Iio N).image f).subset fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := hs hi
  refine ⟨j, ?_, rfl⟩
  change j < N
  apply lt_of_not_ge
  intro hj
  exact Bool.false_ne_true ((show a α (f j) = false from hn j hj).symm.trans hi)

/-- Under CH there is a set of reals with the δ property and no γ property. -/
theorem exists_real (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ X : Set ℝ, GerlitsNagyDelta X ∧ ¬GerlitsNagy X := by
  obtain ⟨a, ht, hm, hs⟩ := exists_tall hCH
  let j : Bits → ℝ := Subtype.val ∘ cantorSetHomeomorphNatToBool.symm
  have hj : IsEmbedding j :=
    IsEmbedding.subtypeVal.comp cantorSetHomeomorphNatToBool.symm.isEmbedding
  let e := (hj.comp (IsEmbedding.subtypeVal (p := (· ∈ space a)))).toHomeomorph
  refine ⟨_, (delta hs).image e.continuous e.surjective, fun h ↦ not_omegaGamma ht hm ?_⟩
  exact omegaGamma_of_selectionS1 (h.of_continuous_surjective e.symm e.symm.continuous
    e.symm.surjective)

end TopologyByExample.DeltaExample
