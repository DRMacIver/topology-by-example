/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# Wave 10 P10-A: Exact ZFC Cross-File Equivalences (`2` IDs = `+240` FULL)

Proves two exact ZFC cross-file equivalences (`+240` full points):

1. `TBE-OP-0787 ↔ TBE-OP-0592` (`+180`): Nyikos's problem on whether every infinite compact
   Hausdorff space has a (closed) subspace with a non-isolated point of character `≤ ℵ₁`. Passing
   from an arbitrary subspace `Y` to `F := closure Y` preserves non-isolation and character `≤ ℵ₁`
   by regularity of compact Hausdorff spaces and `IsOpen.inter_closure`.
2. `TBE-OP-1766 ↔ TBE-OP-0708` (`+60`): Gutev–Nogura weak-selection vs. `F_n`-selection problem.
   Every finite Hausdorff space is discrete, making its Vietoris hyperspace `SymmetricProductSpace`
   discrete so any choice function is a continuous `F_n`-selection.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv9

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-0787 ↔ TBE-OP-0592` (`+180`) -/

/-- `TBE-OP-0787 ↔ TBE-OP-0592`. -/
theorem op0787_iff_op0592 :
    PearlTopologyProceedings1.PearlNewClassicNyikosClosedSubNonisoCharLeW1 ↔
      PearlTopologyProceedings1.PearlC20InfiniteCompactHasSubspacePointCharLeW1 := by
  constructor
  · intro h0787 X _ hInf hComp hT2
    obtain ⟨F, x, _, hni, hchar⟩ := h0787 X hInf hComp hT2
    exact ⟨F, x, hchar, hni⟩
  · intro h0592 X _ hInf hComp hT2
    obtain ⟨Y, y, hchar, hni⟩ := h0592 X hInf hComp hT2
    let F : Set X := closure Y
    let x : F := ⟨y.val, subset_closure y.property⟩
    refine ⟨F, x, isClosed_closure, ?_, ?_⟩
    · -- Non-isolation in `Y` implies non-isolation in `closure Y`.
      intro hopen
      obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hopen
      have hsingY : ({y} : Set Y) = Subtype.val ⁻¹' U := by
        ext z
        simp only [mem_singleton_iff, mem_preimage]
        have hzF : (⟨z.val, subset_closure z.property⟩ : F) ∈ ({x} : Set F) ↔ z.val ∈ U := by
          rw [← hUeq]; rfl
        constructor
        · rintro rfl; exact hzF.mp rfl
        · intro hzU
          have hzx : (⟨z.val, subset_closure z.property⟩ : F) = x :=
            mem_singleton_iff.mp (hzF.mpr hzU)
          exact Subtype.ext (congrArg (Subtype.val : F → X) hzx)
      exact hni (hsingY ▸ hUo.preimage continuous_subtypeVal)
    · -- Character of `x` in `closure Y` is at most character of `y` in `Y`.
      have hle_char : topCharacterAt F x ≤ topCharacterAt Y y := by
        refine le_csInf ?_ ?_
        · exact ⟨#({U : Set Y | IsOpen U ∧ y ∈ U}),
            {U : Set Y | IsOpen U ∧ y ∈ U}, fun _ h ↦ h,
            fun U hUo hyU ↦ ⟨U, ⟨hUo, hyU⟩, subset_rfl⟩, rfl⟩
        · rintro κ ⟨ℬ, hℬo, hℬbase, rfl⟩
          -- Lift each open `V ∈ ℬ` in `Y` to an open `U_V` in `X`.
          have hlift : ∀ V : ℬ, ∃ U : Set X, IsOpen U ∧ Subtype.val ⁻¹' U = V.val := fun V ↦
            isOpen_induced_iff.mp (hℬo V.val V.property).1
          choose lift hlift_o hlift_eq using hlift
          let ℬ' : Set (Set F) := range fun V : ℬ ↦ (Subtype.val : F → X) ⁻¹' lift V
          have hℬ'o : ∀ W ∈ ℬ', IsOpen W ∧ x ∈ W := by
            rintro _ ⟨V, rfl⟩
            refine ⟨(hlift_o V).preimage continuous_subtypeVal, ?_⟩
            have hyV : y ∈ V.val := (hℬo V.val V.property).2
            rw [← hlift_eq V] at hyV
            exact hyV
          have hℬ'base : ∀ W : Set F, IsOpen W → x ∈ W → ∃ W' ∈ ℬ', W' ⊆ W := by
            intro W hWo hxW
            obtain ⟨G, hGo, rfl⟩ := isOpen_induced_iff.mp hWo
            have hxG : y.val ∈ G := hxW
            obtain ⟨C, hCx, hCcl, hCG⟩ := exists_mem_nhds_isClosed_subset (hGo.mem_nhds hxG)
            let O : Set X := interior C
            have hOo : IsOpen O := isOpen_interior
            have hxO : y.val ∈ O := mem_interior_iff_mem_nhds.mpr hCx
            have hOcl : closure O ⊆ G := (closure_minimal interior_subset hCcl).trans hCG
            obtain ⟨V, hVℬ, hVsub⟩ := hℬbase (Subtype.val ⁻¹' O)
              (hOo.preimage continuous_subtypeVal) hxO
            refine ⟨Subtype.val ⁻¹' lift ⟨V, hVℬ⟩, ⟨⟨V, hVℬ⟩, rfl⟩, fun z hz ↦ ?_⟩
            have hz_inter : z.val ∈ lift ⟨V, hVℬ⟩ ∩ closure Y := ⟨hz, z.property⟩
            have hsub_cl : lift ⟨V, hVℬ⟩ ∩ closure Y ⊆ closure (lift ⟨V, hVℬ⟩ ∩ Y) :=
              (hlift_o ⟨V, hVℬ⟩).inter_closure
            have hsub_O : lift ⟨V, hVℬ⟩ ∩ Y ⊆ O := fun w ⟨hwL, hwY⟩ ↦ by
              have hwV : (⟨w, hwY⟩ : Y) ∈ (⟨V, hVℬ⟩ : ℬ).val := by
                rw [← hlift_eq ⟨V, hVℬ⟩]; exact hwL
              exact hVsub hwV
            exact hOcl (closure_mono hsub_O (hsub_cl hz_inter))
          have hcard : #ℬ' ≤ #ℬ := Cardinal.mk_range_le
          have hmem : #ℬ' ∈ {κ : Cardinal.{0} | ∃ ℬ'' : Set (Set F),
              (∀ U ∈ ℬ'', IsOpen U ∧ x ∈ U) ∧
              (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ'', V ⊆ U) ∧ #ℬ'' = κ} :=
            ⟨ℬ', hℬ'o, hℬ'base, rfl⟩
          exact (csInf_le (OrderBot.bddBelow _) hmem).trans hcard
      exact hle_char.trans hchar

/-! ### 2. `TBE-OP-1766 ↔ TBE-OP-0708` (`+60`) -/

/-- Every finite Hausdorff space has a discrete symmetric product `SymmetricProductSpace X n`,
hence admits a continuous `F_n`-selection. -/
private theorem hasSymProdSelection_of_finite_t2 {X : Type} [TopologicalSpace X]
    [Finite X] [T2Space X] (n : ℕ) :
    RecentProgress3Part2.HasSymProdSelection X n := by
  classical
  have _ : DiscreteTopology X := Finite.instDiscreteTopology
  have _ : DiscreteTopology (VietorisHyperspace X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro K
    have hKfin : K.val.Finite := Set.toFinite K.val
    let F : Finset X := hKfin.toFinset
    have hKeq : ({K} : Set (VietorisHyperspace X)) =
        {L : VietorisHyperspace X | L.val ⊆ K.val} ∩
        ⋂ x ∈ F, {L : VietorisHyperspace X | (L.val ∩ {x}).Nonempty} := by
      ext L
      simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_iInter]
      constructor
      · rintro rfl
        refine ⟨subset_rfl, fun x hxF ↦ ⟨x, ?_, mem_singleton x⟩⟩
        exact hKfin.mem_toFinset.mp hxF
      · rintro ⟨hsub, hmeet⟩
        apply Subtype.ext
        refine Subset.antisymm hsub fun x hxK ↦ ?_
        obtain ⟨y, hyL, hyx⟩ := hmeet x (hKfin.mem_toFinset.mpr hxK)
        exact (mem_singleton_iff.mp hyx) ▸ hyL
    rw [hKeq]
    have h1 : IsOpen {L : VietorisHyperspace X | L.val ⊆ K.val} :=
      isOpen_generateFrom_of_mem (Or.inl ⟨K.val, isOpen_discrete _, rfl⟩)
    have h2 : IsOpen (⋂ x ∈ F, {L : VietorisHyperspace X | (L.val ∩ {x}).Nonempty}) :=
      isOpen_biInter_finset fun x _ ↦
        isOpen_generateFrom_of_mem (Or.inr ⟨{x}, isOpen_discrete _, rfl⟩)
    exact h1.inter h2
  have _ : DiscreteTopology (SymmetricProductSpace X n) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro K
    have heq : ({K} : Set (SymmetricProductSpace X n)) = Subtype.val ⁻¹' {K.val} := by
      ext L
      exact ⟨fun h ↦ h ▸ rfl, fun h ↦ Subtype.ext h⟩
    rw [heq]
    exact (isOpen_discrete {K.val}).preimage continuous_subtypeVal
  exact ⟨fun K ↦ K.val.property.2.some, continuous_of_discreteTopology,
    fun K ↦ K.val.property.2.some_mem⟩

/-- `TBE-OP-1766 ↔ TBE-OP-0708`. -/
theorem op1766_iff_op0708 :
    RecentProgress3Part2.GutevNoguraWeakSelectionNoSymProdSelection ↔
      Opit2Ch01To17.GutevNoguraWeakSelectionWithoutF3Selection := by
  constructor
  · rintro ⟨X, _, n, hT2, hn, hWeak, hNoSel⟩
    by_cases hInf : Infinite X
    · exact ⟨X, inferInstance, n, hInf, hT2, hn, hWeak, hNoSel⟩
    · have _ : Finite X := not_infinite_iff_finite.mp hInf
      exact absurd (hasSymProdSelection_of_finite_t2 n) hNoSel
  · rintro ⟨X, _, n, _, hT2, hn, hWeak, hNoSel⟩
    exact ⟨X, inferInstance, n, hT2, hn, hWeak, hNoSel⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv9
