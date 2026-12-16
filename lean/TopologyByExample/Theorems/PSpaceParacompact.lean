/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.GridProperties

/-!
# Locally relatively compact P-spaces are paracompact

No separation axiom is assumed. In a locally relatively compact space every nonempty closed set
contains a minimal nonempty closed set, and in a P-space a compact set contains only finitely many
of them: countably many would form a closed, hence compact, set partitioned into relatively open
pieces. Call two minimal closed sets inseparable when they have no disjoint open neighbourhoods.
For each minimal closed set `Z` take an open set `W Z` meeting `Z`, inside a member of the cover
and inside an open set with compact closure, and disjoint from a neighbourhood of every minimal
closed set in that closure which is separable from `Z`. Every point lies in `W Z` for a minimal
closed set `Z` in its closure. If `W Z` meets `W Z₀`, a minimal closed set in the closure of a
common point is inseparable from both, which leaves finitely many `Z` for each `Z₀`: the family
`W` is a locally finite open refinement.

This settles TBE-OP-9755 negatively.

The declarations are in the namespace `TopologyByExample.PSpaceParacompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PSpaceParacompact

variable {X : Type*} [TopologicalSpace X]

/-- A minimal nonempty closed set. -/
def IsMinClosed (Z : Set X) : Prop :=
  IsClosed Z ∧ Z.Nonempty ∧ ∀ Z', IsClosed Z' → Z'.Nonempty → Z' ⊆ Z → Z' = Z

/-- Two sets are inseparable when no open sets meeting them are disjoint. -/
def Insep (Z Z' : Set X) : Prop :=
  ∀ A B, IsOpen A → IsOpen B → (A ∩ Z).Nonempty → (B ∩ Z').Nonempty → (A ∩ B).Nonempty

/-- An open set meeting a minimal closed set contains it. -/
theorem IsMinClosed.subset_of_isOpen {Z U : Set X} (hZ : IsMinClosed Z) (hU : IsOpen U)
    (h : (U ∩ Z).Nonempty) : Z ⊆ U := by
  by_contra hsub
  have hne : (Z ∩ Uᶜ).Nonempty := by
    obtain ⟨y, hyZ, hyU⟩ := not_subset.mp hsub
    exact ⟨y, hyZ, hyU⟩
  have := hZ.right.right _ (hZ.left.inter hU.isClosed_compl) hne inter_subset_left
  obtain ⟨y, hyU, hyZ⟩ := h
  rw [← this] at hyZ
  exact hyZ.right hyU

/-- Distinct minimal closed sets are disjoint. -/
theorem IsMinClosed.eq_of_nonempty {Z Z' : Set X} (hZ : IsMinClosed Z) (hZ' : IsMinClosed Z')
    (h : (Z ∩ Z').Nonempty) : Z = Z' := by
  have h₁ := hZ.right.right _ (hZ.left.inter hZ'.left) h inter_subset_left
  have h₂ := hZ'.right.right _ (hZ.left.inter hZ'.left) h inter_subset_right
  rw [← h₁, h₂]

/-- An open set meeting a set in the closure of a point contains the point. -/
theorem mem_of_subset_closure {Z U : Set X} {w : X} (hZ : Z ⊆ closure {w}) (hU : IsOpen U)
    (h : (U ∩ Z).Nonempty) : w ∈ U := by
  obtain ⟨y, hyU, hyZ⟩ := h
  obtain ⟨v, hvU, hv⟩ := _root_.mem_closure_iff.mp (hZ hyZ) U hU hyU
  rw [mem_singleton_iff.mp hv] at hvU
  exact hvU

/-- Inseparability is symmetric. -/
theorem Insep.symm {Z Z' : Set X} (h : Insep Z Z') : Insep Z' Z :=
  fun A B hA hB hAZ hBZ ↦ by
    rw [inter_comm]
    exact h B A hB hA hBZ hAZ

/-- A set inseparable from a set meeting an open set `V` lies in the closure of `V`. -/
theorem Insep.subset_closure {Z Z' V : Set X} (h : Insep Z Z') (hV : IsOpen V)
    (hVZ : (V ∩ Z').Nonempty) : Z ⊆ closure V := by
  intro y hy
  rw [_root_.mem_closure_iff]
  intro o ho hyo
  exact h o V ho hV ⟨y, hyo, hy⟩ hVZ

/-- In a locally relatively compact space, every nonempty closed set contains a minimal nonempty
closed set. -/
theorem exists_isMinClosed [LocallyRelativelyCompactSpace X] {F : Set X} (hF : IsClosed F)
    (hne : F.Nonempty) : ∃ Z ⊆ F, IsMinClosed Z := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨U, hU, hxU, hUc⟩ :=
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X) x
  set K := closure ({x} : Set X)
  have hKc : IsCompact K :=
    hUc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr hxU))
  have hKF : K ⊆ F := closure_minimal (singleton_subset_iff.mpr hx) hF
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKc
  obtain ⟨V, -, hVne, hVc, hVmin⟩ :=
    (isClosed_univ (X := K)).exists_minimal_nonempty_closed_subset
      ⟨⟨x, subset_closure rfl⟩, mem_univ _⟩
  have hemb := (isClosed_closure : IsClosed K).isClosedEmbedding_subtypeVal
  refine ⟨Subtype.val '' V, fun y ⟨v, _, hv⟩ ↦ hv ▸ hKF v.property,
    hemb.isClosedMap V hVc, hVne.image _, fun Z' hZ' hne' hsub ↦ ?_⟩
  have hZ'K : Z' ⊆ K := fun y hy ↦ by
    obtain ⟨v, _, rfl⟩ := hsub hy
    exact v.property
  have hpre : Subtype.val ⁻¹' Z' = V := by
    refine hVmin _ (fun v hv ↦ ?_) ?_ (hZ'.preimage continuous_subtypeVal)
    · obtain ⟨v', hv', hvv'⟩ := hsub hv
      rw [← Subtype.ext hvv']
      exact hv'
    · obtain ⟨y, hy⟩ := hne'
      exact ⟨⟨y, hZ'K hy⟩, hy⟩
  rw [← hpre, image_preimage_eq_inter_range, Subtype.range_coe]
  exact (inter_eq_left.mpr hZ'K).symm

/-- In a P-space, a compact set contains only finitely many minimal nonempty closed sets. -/
theorem finite_isMinClosed [PSpace X] {K : Set X} (hK : IsCompact K) :
    {Z : Set X | IsMinClosed Z ∧ Z ⊆ K}.Finite := by
  by_contra hinf
  let e := Set.Infinite.natEmbedding _ hinf
  let Z : ℕ → Set X := fun i ↦ (e i).val
  have hZ : ∀ i, IsMinClosed (Z i) := fun i ↦ (e i).property.left
  have hdisj : ∀ i j, i ≠ j → ∀ y ∈ Z i, y ∉ Z j := fun i j hij y hyi hyj ↦
    hij (e.injective (Subtype.ext ((hZ i).eq_of_nonempty (hZ j) ⟨y, hyi, hyj⟩)))
  have hclosed : ∀ p : ℕ → Prop, IsClosed (⋃ (i) (_ : p i), Z i) := fun p ↦ by
    rw [← isOpen_compl_iff, compl_iUnion]
    refine PSpace.isOpen_iInter _ fun i ↦ ?_
    rw [compl_iUnion]
    by_cases hp : p i
    · simp only [hp, iInter_true]
      exact (hZ i).left.isOpen_compl
    · simp only [hp, iInter_false, isOpen_univ]
  have hS : IsCompact (⋃ (i) (_ : True), Z i) :=
    hK.of_isClosed_subset (hclosed _) (iUnion₂_subset fun i _ ↦ (e i).property.right)
  obtain ⟨t, ht⟩ := hS.elim_finite_subcover (fun k ↦ (⋃ (i) (_ : i ≠ k), Z i)ᶜ)
    (fun k ↦ (hclosed _).isOpen_compl) (fun y hy ↦ by
      obtain ⟨i, _, hy⟩ := mem_iUnion₂.mp hy
      refine mem_iUnion.mpr ⟨i, fun hy' ↦ ?_⟩
      obtain ⟨j, hji, hyj⟩ := mem_iUnion₂.mp hy'
      exact hdisj i j (Ne.symm hji) y hy hyj)
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset t
  obtain ⟨y, hy⟩ := (hZ i).right.left
  obtain ⟨k, hk, hyk⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨i, trivial, hy⟩))
  have hik : i ≠ k := fun h ↦ hi (h ▸ hk)
  exact hyk (mem_iUnion₂.mpr ⟨i, hik, hy⟩)

/-- A locally relatively compact P-space is paracompact. -/
theorem paracompactSpace [PSpace X] [LocallyRelativelyCompactSpace X] : ParacompactSpace X := by
  classical
  refine ⟨fun α s hso hsc ↦ ?_⟩
  have hcov : ∀ x, ∃ a, x ∈ s a := fun x ↦ mem_iUnion.mp (hsc ▸ mem_univ x)
  choose V hVo hxV hVc using
    LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X)
  let β := {Z : Set X // IsMinClosed Z}
  choose z hz using fun Z : β ↦ Z.property.right.left
  let N : β → Set (Set X) := fun Z ↦ {Z' | IsMinClosed Z' ∧ Z' ⊆ closure (V (z Z))}
  have hN : ∀ Z, (N Z).Finite := fun Z ↦ finite_isMinClosed (hVc _)
  have hsep : ∀ (Z : β) (Z' : Set X), ∃ A, IsOpen A ∧ z Z ∈ A ∧
      (Insep Z.val Z' ∨ ∃ B, IsOpen B ∧ (B ∩ Z').Nonempty ∧ Disjoint A B) := by
    intro Z Z'
    by_cases h : Insep Z.val Z'
    · exact ⟨univ, isOpen_univ, mem_univ _, Or.inl h⟩
    · simp only [Insep, not_forall, exists_prop, not_nonempty_iff_eq_empty] at h
      obtain ⟨A, B, hA, hB, hAZ, hBZ, hAB⟩ := h
      exact ⟨A, hA, Z.property.subset_of_isOpen hA hAZ (hz Z),
        Or.inr ⟨B, hB, hBZ, disjoint_iff_inter_eq_empty.mpr hAB⟩⟩
  choose A hAo hzA hA using hsep
  choose a ha using fun Z : β ↦ hcov (z Z)
  let W : β → Set X := fun Z ↦ V (z Z) ∩ s (a Z) ∩ ⋂ Z' ∈ N Z, A Z Z'
  have hWo : ∀ Z, IsOpen (W Z) := fun Z ↦
    ((hVo _).inter (hso _)).inter ((hN Z).isOpen_biInter fun Z' _ ↦ hAo Z Z')
  have hzW : ∀ Z, z Z ∈ W Z := fun Z ↦
    ⟨⟨hxV _, ha Z⟩, mem_iInter₂.mpr fun Z' _ ↦ hzA Z Z'⟩
  -- a point of `W Z` sees only minimal closed sets inseparable from `Z`
  have key : ∀ (Z : β) {w : X} (D : Set X), w ∈ W Z → IsMinClosed D → D ⊆ closure {w} →
      D ∈ N Z ∧ Insep Z.val D := by
    intro Z w D hw hD hDw
    have hDN : D ∈ N Z := ⟨hD, hDw.trans (closure_minimal
      (singleton_subset_iff.mpr (subset_closure hw.left.left)) isClosed_closure)⟩
    refine ⟨hDN, ?_⟩
    rcases hA Z D with h | ⟨B, hB, hBD, hAB⟩
    · exact h
    · exfalso
      have hwA : w ∈ A Z D := mem_iInter₂.mp hw.right D hDN
      exact hAB.ne_of_mem hwA (mem_of_subset_closure hDw hB hBD) rfl
  have hmin : ∀ x : X, ∃ Z : β, Z.val ⊆ closure {x} := fun x ↦ by
    obtain ⟨Z, hZx, hZ⟩ := exists_isMinClosed isClosed_closure (singleton_nonempty x).closure
    exact ⟨⟨Z, hZ⟩, hZx⟩
  have hxW : ∀ x : X, ∃ Z : β, Z.val ⊆ closure {x} ∧ x ∈ W Z := fun x ↦ by
    obtain ⟨Z, hZx⟩ := hmin x
    exact ⟨Z, hZx, mem_of_subset_closure hZx (hWo Z) ⟨z Z, hzW Z, hz Z⟩⟩
  refine ⟨β, W, hWo, iUnion_eq_univ_iff.mpr fun x ↦ ?_, fun x ↦ ?_,
    fun Z ↦ ⟨a Z, fun y hy ↦ hy.left.right⟩⟩
  · obtain ⟨Z, -, hx⟩ := hxW x
    exact ⟨Z, hx⟩
  · obtain ⟨Z₀, -, hx⟩ := hxW x
    refine ⟨W Z₀, (hWo Z₀).mem_nhds hx, ?_⟩
    have hfin : (Subtype.val ⁻¹' ⋃ D ∈ (Subtype.val ⁻¹' N Z₀ : Set β), N D : Set β).Finite :=
      (((hN Z₀).preimage Subtype.val_injective.injOn).biUnion fun D _ ↦ hN D).preimage
        Subtype.val_injective.injOn
    refine hfin.subset fun Z hZ ↦ ?_
    obtain ⟨w, hwZ, hwZ₀⟩ := hZ
    obtain ⟨D, hDw⟩ := hmin w
    have h₀ := key Z₀ D.val hwZ₀ D.property hDw
    have h₁ := key Z D.val hwZ D.property hDw
    refine mem_preimage.mpr (mem_iUnion₂.mpr ⟨D, h₀.left, Z.property, ?_⟩)
    exact h₁.right.subset_closure (hVo _) ⟨z D, hxV _, hz D⟩

end TopologyByExample.PSpaceParacompact
