/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# The Banach category theorem and homogeneous second-category spaces

We prove the **Banach category theorem** (Banach 1930): in any topological space, an arbitrary
union of open meagre sets is meagre.

As an immediate consequence, every homogeneous topological space of the second category
(`¬ IsMeagre (Set.univ : Set X)`) is a Baire space (`BaireSpace X`): if `BaireSpace X` failed,
there would exist a nonempty open meagre subset `U`, and by homogeneity the union of all open
meagre subsets is all of `X`, contradicting `¬ IsMeagre Set.univ`.

## References

* S. Banach, *Théorème sur les ensembles de première catégorie*, Fund. Math. **16** (1930),
  395–398.
* J. C. Oxtoby, *Measure and Category*, Theorem 16.1.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

private theorem isNowhereDense_of_subset {X : Type*} [TopologicalSpace X] {A B : Set X}
    (hB : IsNowhereDense B) (hAB : A ⊆ B) : IsNowhereDense A :=
  subset_empty_iff.1 ((interior_mono (closure_mono hAB)).trans (subset_empty_iff.2 hB))

private theorem isMeagre_iff_exists_countable_nowhereDense {X : Type*} [TopologicalSpace X]
    {S : Set X} :
    IsMeagre S ↔ ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ S ⊆ ⋃ n, F n := by
  constructor
  · intro hS
    obtain ⟨𝒯, h𝒯nwd, h𝒯cnt, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.1 hS
    by_cases hne : 𝒯.Nonempty
    · obtain ⟨F, hFrange⟩ := h𝒯cnt.exists_eq_range hne
      refine ⟨F, fun n ↦ h𝒯nwd (F n) (hFrange ▸ mem_range_self n), ?_⟩
      simpa [hFrange, sUnion_range] using hScov
    · rw [not_nonempty_iff_eq_empty] at hne
      refine ⟨fun _ ↦ ∅, fun _ ↦ isNowhereDense_empty, ?_⟩
      simpa [hne] using hScov
  · rintro ⟨F, hF, hS⟩
    exact (isMeagre_iUnion fun n ↦ (hF n).isMeagre).mono hS

/-- **Banach category theorem:** in any topological space, the union of an arbitrary family of
open meagre sets is meagre. -/
theorem isMeagre_sUnion_open {X : Type*} [TopologicalSpace X] (𝒰 : Set (Set X))
    (hOpen : ∀ U ∈ 𝒰, IsOpen U) (hMeagre : ∀ U ∈ 𝒰, IsMeagre U) :
    IsMeagre (⋃₀ 𝒰) := by
  -- Consider pairwise disjoint families `ℱ` of nonempty open sets, each contained in some `U ∈ 𝒰`.
  let P : Set (Set X) → Prop := fun ℱ ↦
    (∀ V ∈ ℱ, IsOpen V ∧ V.Nonempty ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧ ℱ.PairwiseDisjoint id
  have hchain : ∀ c : Set (Set (Set X)), IsChain (· ⊆ ·) c → (∀ ℱ ∈ c, P ℱ) →
      ∃ ub, P ub ∧ ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hc hP
    refine ⟨⋃₀ c, ⟨fun V ⟨ℱ, hℱc, hVℱ⟩ ↦ (hP ℱ hℱc).1 V hVℱ, ?_⟩,
      fun ℱ hℱc ↦ subset_sUnion_of_mem hℱc⟩
    rintro V₁ ⟨ℱ₁, h1, hV1⟩ V₂ ⟨ℱ₂, h2, hV2⟩ hne
    rcases hc.total h1 h2 with h12 | h21
    · exact (hP ℱ₂ h2).2 (h12 hV1) hV2 hne
    · exact (hP ℱ₁ h1).2 hV1 (h21 hV2) hne
  obtain ⟨ℱ, -, hℱmax⟩ := zorn_subset_nonempty {ℱ | P ℱ}
    (fun c hc hchain_c _ ↦ hchain c hchain_c hc) ∅
    ⟨fun _ h ↦ h.elim, pairwiseDisjoint_empty⟩
  have hℱP : P ℱ := hℱmax.prop
  let G : Set X := ⋃₀ ℱ
  have hG_open : IsOpen G := isOpen_sUnion fun V hV ↦ (hℱP.1 V hV).1
  -- `⋃₀ 𝒰 \ G` is nowhere dense: its interior is empty by maximality of `ℱ`.
  have hrem_nwd : IsNowhereDense (⋃₀ 𝒰 \ G) := by
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set W : Set X := interior (closure (⋃₀ 𝒰 \ G))
    have hW_open : IsOpen W := isOpen_interior
    have hxW : x ∈ W := hx
    -- `W` meets `⋃₀ 𝒰 \ G`, so `W` meets some `U ∈ 𝒰`.
    have hW_meet : (W ∩ (⋃₀ 𝒰 \ G)).Nonempty := by
      have : x ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hxW
      exact (mem_closure_iff.1 this) W hW_open hxW
    obtain ⟨y, hyW, ⟨U, hU𝒰, hyU⟩, hyG⟩ := hW_meet
    -- Also `W` is disjoint from `G` (since `G` is open and disjoint from `⋃₀ 𝒰 \ G`).
    have hWG : Disjoint W G := by
      refine Set.disjoint_left.2 fun z hzW hzG ↦ ?_
      have hz_cl : z ∈ closure (⋃₀ 𝒰 \ G) := interior_subset hzW
      obtain ⟨w, hwG, _, hw_notG⟩ := (mem_closure_iff.1 hz_cl) G hG_open hzG
      exact hw_notG hwG
    -- Then `V := W ∩ U` is nonempty, open, contained in `U`, and disjoint from every member of `ℱ`.
    let V : Set X := W ∩ U
    have hV_notMem : V ∉ ℱ := fun hVℱ ↦
      Set.disjoint_left.1 hWG hyW (mem_sUnion.2 ⟨V, hVℱ, hyW, hyU⟩)
    have hP_ins : P (insert V ℱ) := by
      refine ⟨fun A hA ↦ ?_, ?_⟩
      · rcases mem_insert_iff.1 hA with rfl | hAℱ
        · exact ⟨hW_open.inter (hOpen U hU𝒰), ⟨y, hyW, hyU⟩, U, hU𝒰, inter_subset_right⟩
        · exact hℱP.1 A hAℱ
      · refine hℱP.2.insert fun A hAℱ _ ↦ ?_
        exact (hWG.mono_left inter_subset_left).mono_right (subset_sUnion_of_mem hAℱ)
    have hEq := hℱmax.eq_of_subset hP_ins (subset_insert V ℱ)
    exact hV_notMem (hEq ▸ mem_insert V ℱ)
  -- For each `V ∈ ℱ`, pick a countable nowhere-dense cover `F V n` of `V`.
  have hcovV : ∀ V : ℱ, ∃ F : ℕ → Set X, (∀ n, IsNowhereDense (F n)) ∧ (V : Set X) ⊆ ⋃ n, F n :=
    fun V ↦ by
      obtain ⟨U, hU𝒰, hVU⟩ := (hℱP.1 V.val V.property).2.2
      obtain ⟨F, hFn, hUcov⟩ := isMeagre_iff_exists_countable_nowhereDense.1 (hMeagre U hU𝒰)
      exact ⟨F, hFn, hVU.trans hUcov⟩
  choose F hFn hVcov using hcovV
  -- For each `n`, `E n := ⋃ V : ℱ, (V.val ∩ F V n)` is nowhere dense.
  let E : ℕ → Set X := fun n ↦ ⋃ V : ℱ, (V.val ∩ F V n)
  have hE_nwd : ∀ n, IsNowhereDense (E n) := by
    intro n
    rw [IsNowhereDense, eq_empty_iff_forall_notMem]
    intro x hx
    set O : Set X := interior (closure (E n))
    have hO_open : IsOpen O := isOpen_interior
    obtain ⟨y, hyO, hyE⟩ := (mem_closure_iff.1 (interior_subset hx)) O hO_open hx
    obtain ⟨V, hyV, _⟩ := mem_iUnion.1 hyE
    have hOV_open : IsOpen (O ∩ V.val) := hO_open.inter (hℱP.1 V.val V.property).1
    have hOV_ne : (O ∩ V.val).Nonempty := ⟨y, hyO, hyV⟩
    -- Since `F V n` is nowhere dense, `(O ∩ V.val) \ closure (F V n)` is nonempty and open.
    have hnot_sub : ¬ (O ∩ V.val ⊆ closure (F V n)) := fun hsub ↦ by
      have hsub' : O ∩ V.val ⊆ interior (closure (F V n)) := interior_maximal hsub hOV_open
      rw [hFn V n] at hsub'
      exact hsub' ⟨hyO, hyV⟩
    obtain ⟨z, ⟨hzO, hzV⟩, hz_notcl⟩ := Set.not_subset.1 hnot_sub
    let O' : Set X := (O ∩ V.val) \ closure (F V n)
    have hO'_open : IsOpen O' := hOV_open.sdiff isClosed_closure
    have hzO' : z ∈ O' := ⟨⟨hzO, hzV⟩, hz_notcl⟩
    -- Yet `z ∈ O ⊆ closure (E n)`, so `O'` must meet `E n` at some `w ∈ W.val ∩ F W n`.
    obtain ⟨w, ⟨⟨_, hwV⟩, hw_notF⟩, hwE⟩ :=
      (mem_closure_iff.1 (interior_subset hzO)) O' hO'_open hzO'
    obtain ⟨W, hwW, hwFW⟩ := mem_iUnion.1 hwE
    have hVW : V = W := by
      by_contra hne
      have hne' : V.val ≠ W.val := fun h ↦ hne (Subtype.ext h)
      exact Set.disjoint_left.1 (hℱP.2 V.property W.property hne') hwV hwW
    subst hVW
    exact hw_notF (subset_closure hwFW)
  -- Finally, `⋃₀ 𝒰 ⊆ (⋃₀ 𝒰 \ G) ∪ ⋃ n, E n`, which is a countable union of nowhere-dense sets.
  rw [isMeagre_iff_exists_countable_nowhereDense]
  refine ⟨fun k ↦ match k with | 0 => ⋃₀ 𝒰 \ G | n + 1 => E n, ?_, ?_⟩
  · rintro (_ | n)
    · exact hrem_nwd
    · exact hE_nwd n
  · intro x hx
    by_cases hxG : x ∈ G
    · obtain ⟨V, hVℱ, hxV⟩ := mem_sUnion.1 hxG
      obtain ⟨n, hxn⟩ := mem_iUnion.1 (hVcov ⟨V, hVℱ⟩ hxV)
      exact mem_iUnion.2 ⟨n + 1, mem_iUnion.2 ⟨⟨V, hVℱ⟩, hxV, hxn⟩⟩
    · exact mem_iUnion.2 ⟨0, hx, hxG⟩

/-- Every homogeneous topological space of the second category (`¬ IsMeagre Set.univ`) is a
Baire space. -/
theorem homogeneous_not_isMeagre_univ_baireSpace {X : Type*} [TopologicalSpace X]
    [hHom : HomogeneousSpace X] (hSec : ¬ IsMeagre (univ : Set X)) : BaireSpace X := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  by_contra hnot_dense
  rw [dense_iff_inter_open] at hnot_dense
  push Not at hnot_dense
  obtain ⟨U, hU_open, hU_ne, hU_disj⟩ := hnot_dense
  have hU_meagre : IsMeagre U := by
    rw [isMeagre_iff_exists_countable_nowhereDense]
    refine ⟨fun n ↦ (f n)ᶜ, fun n ↦ ?_, fun x hxU ↦ ?_⟩
    · rw [IsNowhereDense, (hfo n).isClosed_compl.closure_eq, interior_compl, (hfd n).closure_eq,
        compl_univ]
    · by_contra hnot
      simp only [mem_iUnion, mem_compl_iff, not_exists, not_not] at hnot
      have hmem : x ∈ U ∩ ⋂ n, f n := ⟨hxU, mem_iInter.2 hnot⟩
      rw [hU_disj] at hmem
      exact hmem
  -- By the Banach category theorem, the union `M` of all open meagre sets is meagre.
  let 𝒰 : Set (Set X) := {W : Set X | IsOpen W ∧ IsMeagre W}
  have hM_meagre : IsMeagre (⋃₀ 𝒰) :=
    isMeagre_sUnion_open 𝒰 (fun _ h ↦ h.1) (fun _ h ↦ h.2)
  -- By homogeneity, `⋃₀ 𝒰 = univ`.
  have hM_univ : ⋃₀ 𝒰 = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, hxU⟩ := hU_ne
    obtain ⟨h, hhx⟩ := hHom.out x y
    have hImg_open : IsOpen (h '' U) := h.isOpenMap U hU_open
    have hImg_meagre : IsMeagre (h '' U) := by
      rw [isMeagre_iff_exists_countable_nowhereDense] at hU_meagre ⊢
      obtain ⟨F, hFn, hUcov⟩ := hU_meagre
      refine ⟨fun n ↦ h '' F n, fun n ↦ ?_, ?_⟩
      · rw [IsNowhereDense, ← h.image_closure, ← h.image_interior, hFn n, image_empty]
      · rw [← image_iUnion]
        exact image_mono hUcov
    exact mem_sUnion.2 ⟨h '' U, ⟨hImg_open, hImg_meagre⟩, hhx ▸ mem_image_of_mem h hxU⟩
  rw [hM_univ] at hM_meagre
  exact hSec hM_meagre

end TopologyByExample
