/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import Mathlib.Topology.Order.SuccPred

/-!
# An uncountable product of noncompact ordinal spaces is a k-space

For Problem 1 from Chattanooga (1996), take continuum many copies of the open-ended
ordinal space of length `𝔠⁺`. At each product point, finite coordinate conditions give a
neighbourhood basis of size at most `𝔠`. Thus every closure point of a set is already
in the closure of at most `𝔠` of its points. In each coordinate these points are bounded,
so they lie together in a compact product of closed ordinal intervals.

Noble, *Products of uncountably many k-spaces*, Proc. Amer. Math. Soc. 31 (1972),
609–612, Example on p. 610, gave the regular ordinal of length `κ` to the power `κ`.
Here the ordinal has greater cofinality than the number of factors, so one compact box
suffices to contain all the points selected from the finite coordinate conditions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1394

open Set Filter Topology Function Cardinal ClosedOrdinalCPlus
open scoped Cardinal

private noncomputable def slice (a t : CPlus) : Set CPlus := if t < a then Ioc t a else Iic a

private theorem slice_basis (a b : CPlus) (hab : a ≤ b) :
    (𝓝 a).HasBasis (fun _ : Iic b ↦ True) (fun t ↦ slice a t.val) := by
  classical
  refine ⟨fun V ↦ ⟨fun hV ↦ ?_, ?_⟩⟩
  · by_cases h : ∃ l, l < a
    · obtain ⟨l, hla, hl⟩ := (SuccOrder.hasBasis_nhds_Ioc_of_exists_lt h).mem_iff.mp hV
      exact ⟨⟨l, hla.le.trans hab⟩, trivial, by simpa [slice, hla] using hl⟩
    · refine ⟨⟨a, hab⟩, trivial, ?_⟩
      simp only [slice, lt_irrefl, ite_false]
      intro y hy
      have : y = a := (le_of_not_gt (fun hh ↦ h ⟨y, hh⟩)).antisymm hy |>.symm
      exact this ▸ mem_of_mem_nhds hV
  · rintro ⟨t, -, ht⟩
    apply mem_of_superset _ ht
    unfold slice
    split_ifs with h
    · exact (isOpen_Ioi.inter (SuccOrder.isOpen_Iic (a := a))).mem_nhds ⟨h, mem_Iic.mpr le_rfl⟩
    · exact (SuccOrder.isOpen_Iic (a := a)).mem_nhds (mem_Iic.mpr le_rfl)

private theorem closure_small {A : Set (ℝ → CPlus)} {x : ℝ → CPlus} (hx : x ∈ closure A) :
    ∃ B ⊆ A, #B ≤ 𝔠 ∧ x ∈ closure B := by
  classical
  obtain ⟨b, hb⟩ := CPlus.bddAbove_of_card_le_continuum
    ((Cardinal.mk_range_le (f := x)).trans_eq Cardinal.mk_real)
  have hxb (i : ℝ) : x i ≤ b := hb (mem_range_self i)
  let cell (s : Finset (ℝ × Iic b)) : Set (ℝ → CPlus) :=
    {y | ∀ p ∈ s, y p.1 ∈ slice (x p.1) p.2.val}
  have hcell (s : Finset (ℝ × Iic b)) : cell s ∈ 𝓝 x := by
    have h (p : ℝ × Iic b) : ∀ᶠ y : ℝ → CPlus in 𝓝 x, y p.1 ∈ slice (x p.1) p.2.val :=
      (continuous_apply p.1).continuousAt
        ((slice_basis _ b (hxb p.1)).mem_of_mem (i := p.2) trivial)
    exact (eventually_all_finset s).mpr fun p _ ↦ h p
  have href {V : Set (ℝ → CPlus)} (hV : V ∈ 𝓝 x) : ∃ s, cell s ⊆ V := by
    rw [nhds_pi] at hV
    obtain ⟨⟨I, f⟩, ⟨hI, -⟩, hsub⟩ :=
      (hasBasis_pi fun i ↦ slice_basis (x i) b (hxb i)).mem_iff.mp hV
    refine ⟨hI.toFinset.image (fun i ↦ (i, f i)), fun y hy ↦ hsub ?_⟩
    intro i hi
    exact hy (i, f i) (Finset.mem_image_of_mem _ (hI.mem_toFinset.mpr hi))
  choose pick hp using fun s ↦ (mem_closure_iff_nhds.mp hx (cell s) (hcell s))
  refine ⟨range pick, ?_, ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact (hp s).2
  · refine Cardinal.mk_range_le.trans ?_
    simp only [Cardinal.mk_finset_of_infinite, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id]
    exact (mul_le_mul_right (CPlus.card_Iic_le_continuum b) 𝔠).trans
      (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le).le
  · apply mem_closure_iff_nhds.mpr
    intro V hV
    obtain ⟨s, hs⟩ := href hV
    exact ⟨pick s, hs (hp s).1, mem_range_self s⟩

/-- Continuum many copies of the ordinal space of length `𝔠⁺` witness the Chattanooga question. -/
theorem proved :
    PearlTopologyProceedings2.Chattanooga1UncountableNoncompactTychonoffProductKSpace := by
  classical
  refine ⟨ℝ, fun _ ↦ CPlus, fun _ ↦ inferInstance, not_countable,
    fun _ ↦ ⟨inferInstance, CPlus.not_compactSpace⟩, ?_⟩
  intro A hA
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨B, hBA, hBc, hxB⟩ := closure_small hx
  have hbound (i : ℝ) : BddAbove ((fun y : ℝ → CPlus ↦ y i) '' B) :=
    CPlus.bddAbove_of_card_le_continuum (Cardinal.mk_image_le.trans hBc)
  choose b hb using hbound
  let K := univ.pi (fun i ↦ Iic (b i))
  have hK : IsCompact K := isCompact_univ_pi fun i ↦ by
    rw [← Icc_bot]; exact isCompact_Icc
  have hBK : B ⊆ K := fun y hy i _ ↦ hb i ⟨y, hy, rfl⟩
  have hclosed := hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp
    (hA K hK)
  have hcl : closure B ⊆ Subtype.val '' ((Subtype.val : K → _) ⁻¹' A) :=
    hclosed.closure_subset_iff.mpr fun y hy ↦ ⟨⟨y, hBK hy⟩, hBA hy, rfl⟩
  obtain ⟨y, hy, rfl⟩ := hcl hxB
  exact hy

end TopologyByExample.OpenProblems.Solutions.TbeOp1394
