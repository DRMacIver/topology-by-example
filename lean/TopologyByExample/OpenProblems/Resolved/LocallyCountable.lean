/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.SzentmiklossyFirstCountableLSpace

/-!
# Locally countable sequences in countably tight compacta under Martin's axiom

Let `Z` be a compact Hausdorff space all of whose finite powers are countably tight, and let `w` be
a family of points of `Z` indexed by a set of countable ordinals, such that every point `w α` has a
neighbourhood containing `w β` for countably many `β` only. Martin's axiom for `ℵ₁` dense sets
divides the index set into countably many pieces on each of which the family is discrete.

This is due, in various forms, to Z. Szentmiklóssy and Z. Balogh. The conditions are the finite
partial functions from the index set to the natural numbers whose fibres are discrete with respect
to fixed neighbourhoods. The countable chain condition follows from countable tightness applied to
a complete accumulation point of finite tuples.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.LocallyCountable

open SetTheory

/-- In a compact space an uncountable family of points has a complete accumulation point. -/
theorem exists_accumulation {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] {C : Set OmegaOne}
    (hC : ¬C.Countable) (z : OmegaOne → Y) :
    ∃ y, ∀ U : Set Y, IsOpen U → y ∈ U → ¬{ξ ∈ C | z ξ ∈ U}.Countable := by
  by_contra! h
  choose U hU hyU hc using h
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hU fun y _ ↦ mem_iUnion.2 ⟨y, hyU y⟩
  refine hC ((t.countable_toSet.biUnion fun y _ ↦ hc y).mono fun ξ hξ ↦ ?_)
  obtain ⟨y, hy, h⟩ := mem_iUnion₂.1 (ht (mem_univ (z ξ)))
  exact mem_iUnion₂.2 ⟨y, hy, hξ, h⟩

variable {Z : Type*} [TopologicalSpace Z] {w : OmegaOne → Z} {W V : OmegaOne → Set Z}
  {S : Set OmegaOne}

/-- Finite partial colourings of the index set with discrete colour classes. The colour of an index
outside the domain is `0`. -/
@[ext]
structure Colouring (w : OmegaOne → Z) (V : OmegaOne → Set Z) (S : Set OmegaOne) : Type where
  /-- The underlying function. -/
  val : OmegaOne →₀ ℕ
  /-- The domain is contained in the index set, and the colour classes are discrete. -/
  property : ↑val.support ⊆ S ∧
    ∀ α ∈ val.support, ∀ β ∈ val.support, α ≠ β → val α = val β → w β ∉ V α

/-- Colourings are ordered by extension. -/
instance : Preorder (Colouring w V S) where
  le p q := ∀ α ∈ p.val.support, q.val α = p.val α
  le_refl _ _ _ := rfl
  le_trans p q r hpq hqr α hα := by
    have h := hpq α hα
    have hq : α ∈ q.val.support := by
      rw [Finsupp.mem_support_iff, h]
      exact Finsupp.mem_support_iff.1 hα
    exact (hqr α hq).trans h

omit [TopologicalSpace Z] in
theorem Colouring.le_iff {p q : Colouring w V S} :
    p ≤ q ↔ ∀ α ∈ p.val.support, q.val α = p.val α :=
  Iff.rfl

omit [TopologicalSpace Z] in
/-- Two colourings agreeing on the common part of their domains, with no conflict between the
remaining parts, have a common extension. -/
theorem Colouring.compatible {a b : Colouring w V S}
    (hroot : ∀ α ∈ a.val.support, α ∈ b.val.support → a.val α = b.val α)
    (h : ∀ α ∈ a.val.support, α ∉ b.val.support → ∀ β ∈ b.val.support, β ∉ a.val.support →
      w α ∉ V β ∧ w β ∉ V α) : Compatible a b := by
  classical
  let q : OmegaOne →₀ ℕ := a.val + b.val.filter (· ∉ a.val.support)
  have hq₁ (α) (hα : α ∈ a.val.support) : q α = a.val α := by
    rw [Finsupp.add_apply, Finsupp.filter_apply, ite_eq_right (not_not.2 hα), add_zero]
  have hq₀ (α) (hα : α ∉ a.val.support) : q α = b.val α := by
    rw [Finsupp.add_apply, Finsupp.filter_apply, ite_eq_left hα, Finsupp.notMem_support_iff.1 hα,
      zero_add]
  have hq₂ (α) (hα : α ∈ b.val.support) : q α = b.val α := by
    by_cases h : α ∈ a.val.support
    · rw [hq₁ α h, hroot α h hα]
    · exact hq₀ α h
  have hqs (α) (hα : α ∈ q.support) : α ∈ a.val.support ∨ α ∈ b.val.support := by
    by_contra! h
    refine Finsupp.mem_support_iff.1 hα ?_
    rw [hq₀ α h.1, Finsupp.notMem_support_iff.1 h.2]
  refine ⟨⟨q, fun α hα ↦ ?_, fun α hα β hβ hαβ hqαβ ↦ ?_⟩, hq₁, hq₂⟩
  · exact (hqs α hα).elim (fun h ↦ a.property.1 h) fun h ↦ b.property.1 h
  · by_cases hab : (α ∈ a.val.support ∧ β ∈ a.val.support)
    · rw [hq₁ α hab.1, hq₁ β hab.2] at hqαβ
      exact a.property.2 α hab.1 β hab.2 hαβ hqαβ
    by_cases hab' : (α ∈ b.val.support ∧ β ∈ b.val.support)
    · rw [hq₂ α hab'.1, hq₂ β hab'.2] at hqαβ
      exact b.property.2 α hab'.1 β hab'.2 hαβ hqαβ
    rcases hqs α hα with hα' | hα'
    · have hβa : β ∉ a.val.support := fun h ↦ hab ⟨hα', h⟩
      have hβ' := (hqs β hβ).resolve_left hβa
      exact (h α hα' (fun h ↦ hab' ⟨h, hβ'⟩) β hβ' hβa).2
    · have hβb : β ∉ b.val.support := fun h ↦ hab' ⟨hα', h⟩
      have hβ' := (hqs β hβ).resolve_right hβb
      exact (h β hβ' hβb α hα' fun h ↦ hab ⟨h, hβ'⟩).1

omit [TopologicalSpace Z] in
/-- An uncountable set of colourings has uncountably many domains, up to compatibility. -/
theorem Colouring.not_countable_supports {A : Set (Colouring w V S)} (hA : ¬A.Countable) :
    ¬((fun p : Colouring w V S ↦ p.val.support) '' A).Countable := by
  classical
  intro h
  have hsub : A ⊆ ⋃ D ∈ (fun p : Colouring w V S ↦ p.val.support) '' A,
      {p : Colouring w V S | p ∈ A ∧ p.val.support = D} :=
    fun p hp ↦ mem_iUnion₂.2 ⟨p.val.support, ⟨p, hp, rfl⟩, hp, rfl⟩
  refine hA ((h.biUnion fun D _ ↦ ?_).mono hsub)
  have hinj : InjOn (fun (p : Colouring w V S) (α : D) ↦ p.val α)
      {p : Colouring w V S | p ∈ A ∧ p.val.support = D} := by
    rintro p ⟨-, hp⟩ q ⟨-, hq⟩ hpq
    refine Colouring.ext (Finsupp.ext fun α ↦ ?_)
    by_cases hα : α ∈ D
    · exact congrFun hpq ⟨α, hα⟩
    · rw [Finsupp.notMem_support_iff.1 (hp ▸ hα), Finsupp.notMem_support_iff.1 (hq ▸ hα)]
  exact countable_of_injective_of_countable_image hinj (to_countable _)

/-- Among uncountably many disjoint finite tuples of indices there are two without conflict. -/
theorem exists_clear {n : ℕ} [CountablyTightSpace (Fin n → Z)] [CompactSpace Z]
    (hVW : ∀ α ∈ S, closure (V α) ⊆ W α) (hW : ∀ α ∈ S, IsOpen (W α))
    (hc : ∀ α ∈ S, {β ∈ S | w β ∈ W α}.Countable) {C : Set OmegaOne} (hC : ¬C.Countable)
    {e : OmegaOne → Fin n → OmegaOne} (heS : ∀ ξ i, e ξ i ∈ S)
    (heinj : ∀ ξ ζ i j, e ξ i = e ζ j → ξ = ζ) :
    ∃ ξ ∈ C, ∃ η ∈ C, ξ ≠ η ∧ ∀ i j, w (e ξ i) ∉ V (e η j) ∧ w (e η j) ∉ V (e ξ i) := by
  let z (ξ : OmegaOne) (i : Fin n) : Z := w (e ξ i)
  obtain ⟨y, hy⟩ := exists_accumulation hC z
  have hyW (α) (hα : α ∈ S) (i : Fin n) : y i ∉ W α := by
    intro hm
    refine hy {x | x i ∈ W α} ((hW α hα).preimage (continuous_apply i)) hm ?_
    refine countable_of_injective_of_countable_image (f := fun ξ ↦ e ξ i)
      (fun ξ _ ζ _ h ↦ heinj ξ ζ i i h) ((hc α hα).mono ?_)
    rintro _ ⟨ξ, hξ, rfl⟩
    exact ⟨heS ξ i, hξ.2⟩
  have hycl : y ∈ closure (z '' C) := by
    refine mem_closure_iff.2 fun U hU hyU ↦ ?_
    by_contra hne
    refine hy U hU hyU ((countable_empty).mono fun ξ hξ ↦ ?_)
    exact hne ⟨z ξ, hξ.2, ξ, hξ.1, rfl⟩
  obtain ⟨B, hBC, hBc, hyB⟩ : ∃ B ⊆ C, B.Countable ∧ y ∈ closure (z '' B) := by
    obtain ⟨T, hT, hTc, hyT⟩ := CountablyTightSpace.out _ _ hycl
    have hT' (t : Fin n → Z) : ∃ ξ, t ∈ T → ξ ∈ C ∧ z ξ = t := by
      by_cases ht : t ∈ T
      · obtain ⟨ξ, hξ, h⟩ := hT ht
        exact ⟨ξ, fun _ ↦ ⟨hξ, h⟩⟩
      · exact ⟨⊥, fun h ↦ (ht h).elim⟩
    choose k hk using hT'
    have hsub : T ⊆ z '' (k '' T) := fun t ht ↦ ⟨k t, ⟨t, ht, rfl⟩, (hk t ht).2⟩
    exact ⟨k '' T, image_subset_iff.2 fun t ht ↦ (hk t ht).1, hTc.image k, closure_mono hsub hyT⟩
  have hbad : {ξ | ∃ j, ∃ ζ ∈ B, ∃ i, w (e ξ j) ∈ W (e ζ i)}.Countable := by
    have : {ξ | ∃ j, ∃ ζ ∈ B, ∃ i, w (e ξ j) ∈ W (e ζ i)} ⊆
        ⋃ j, ⋃ ζ ∈ B, ⋃ i, (fun ξ ↦ e ξ j) ⁻¹' {β ∈ S | w β ∈ W (e ζ i)} := by
      rintro ξ ⟨j, ζ, hζ, i, h⟩
      exact mem_iUnion.2 ⟨j, mem_iUnion₂.2 ⟨ζ, hζ, mem_iUnion.2 ⟨i, heS ξ j, h⟩⟩⟩
    refine (countable_iUnion fun j ↦ hBc.biUnion fun ζ _ ↦ countable_iUnion fun i ↦ ?_).mono this
    exact (hc _ (heS ζ i)).preimage_of_injOn fun ξ _ ζ _ h ↦ heinj ξ ζ j j h
  obtain ⟨η, hηC, hη⟩ : ∃ η ∈ C, η ∉ B ∪ {ξ | ∃ j, ∃ ζ ∈ B, ∃ i, w (e ξ j) ∈ W (e ζ i)} :=
    not_subset.1 fun h ↦ hC ((hBc.union hbad).mono h)
  let F : Set Z := ⋃ j, closure (V (e η j))
  have hF : IsClosed F := isClosed_iUnion_of_finite fun _ ↦ isClosed_closure
  have hyF (i) : y i ∉ F := by
    intro h
    obtain ⟨j, hj⟩ := mem_iUnion.1 h
    exact hyW _ (heS η j) i (hVW _ (heS η j) hj)
  obtain ⟨_, hzF, ξ, hξB, rfl⟩ := mem_closure_iff.1 hyB {x | ∀ i, x i ∉ F} (by
    have : {x : Fin n → Z | ∀ i, x i ∉ F} = ⋂ i, (fun x ↦ x i) ⁻¹' Fᶜ := by
      ext x
      simp
    rw [this]
    exact isOpen_iInter_of_finite fun i ↦ hF.isOpen_compl.preimage (continuous_apply i)) hyF
  refine ⟨ξ, hBC hξB, η, hηC, fun h ↦ hη (Or.inl (h ▸ hξB)), fun i j ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩⟩
  · exact hzF i (mem_iUnion.2 ⟨j, subset_closure h⟩)
  · exact hη (Or.inr ⟨j, ξ, hξB, i, hVW _ (heS ξ i) (subset_closure h)⟩)

/-- The countable chain condition for colourings. -/
theorem Colouring.ccc [CompactSpace Z] (hT : ∀ n, CountablyTightSpace (Fin n → Z))
    (hVW : ∀ α ∈ S, closure (V α) ⊆ W α) (hW : ∀ α ∈ S, IsOpen (W α))
    (hc : ∀ α ∈ S, {β ∈ S | w β ∈ W α}.Countable) : CCC (Colouring w V S) := by
  classical
  intro A hA
  by_contra hAc
  obtain ⟨Δ, n, p, hpi, hpA, hΔ, hcard, hblock⟩ :=
    Szentmiklossy.exists_delta_block_sequence _ (Colouring.not_countable_supports hAc)
  choose a haA hap using hpA
  replace hap (ξ) : (a ξ).val.support = p ξ := hap ξ
  obtain ⟨g, hg⟩ : ∃ g : Δ → ℕ, ¬{ξ | (fun α : Δ ↦ (a ξ).val α) = g}.Countable := by
    by_contra! h
    have : (⋃ g : Δ → ℕ, {ξ | (fun α : Δ ↦ (a ξ).val α) = g}).Countable := countable_iUnion h
    exact not_countable (countable_univ_iff.1 (this.mono fun ξ _ ↦ mem_iUnion.2 ⟨_, rfl⟩))
  let e (ξ : OmegaOne) (i : Fin n) : OmegaOne := (p ξ \ Δ).orderEmbOfFin (hcard ξ) i
  have he (ξ i) : e ξ i ∈ p ξ \ Δ := Finset.orderEmbOfFin_mem _ _ _
  have heS (ξ i) : e ξ i ∈ S := by
    refine (a ξ).property.1 ?_
    rw [hap]
    exact (Finset.mem_sdiff.1 (he ξ i)).1
  have hesurj (ξ) (α) (hα : α ∈ p ξ \ Δ) : ∃ i, e ξ i = α := by
    have : α ∈ range ((p ξ \ Δ).orderEmbOfFin (hcard ξ)) := by
      rw [Finset.range_orderEmbOfFin]
      exact hα
    exact this
  have heinj (ξ ζ i j) (h : e ξ i = e ζ j) : ξ = ζ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact (hblock ξ ζ hlt _ (he ξ i) _ (he ζ j)).ne h
    · exact (hblock ζ ξ hlt _ (he ζ j) _ (he ξ i)).ne' h
  have := hT n
  obtain ⟨ξ, hξ, η, hη, hne, hclear⟩ := exists_clear hVW hW hc hg heS heinj
  refine hA (a ξ) (haA ξ) (a η) (haA η) (fun h ↦ hne (hpi ?_)) (Colouring.compatible ?_ ?_)
  · rw [← hap, ← hap, h]
  · intro α h₁ h₂
    rw [hap] at h₁ h₂
    have hα : α ∈ Δ := by
      by_contra h
      obtain ⟨i, hi⟩ := hesurj ξ α (Finset.mem_sdiff.2 ⟨h₁, h⟩)
      obtain ⟨j, hj⟩ := hesurj η α (Finset.mem_sdiff.2 ⟨h₂, h⟩)
      exact hne (heinj ξ η i j (hi.trans hj.symm))
    have h₃ : (fun α : Δ ↦ (a ξ).val α) = g := hξ
    have h₄ : (fun α : Δ ↦ (a η).val α) = g := hη
    exact congrFun (h₃.trans h₄.symm) ⟨α, hα⟩
  · intro α hα hα' β hβ hβ'
    rw [hap] at hα hα' hβ hβ'
    obtain ⟨i, rfl⟩ := hesurj ξ α (Finset.mem_sdiff.2 ⟨hα, fun h ↦ hα' (hΔ η h)⟩)
    obtain ⟨j, rfl⟩ := hesurj η β (Finset.mem_sdiff.2 ⟨hβ, fun h ↦ hβ' (hΔ ξ h)⟩)
    exact hclear i j

/-- Under Martin's axiom for `ℵ₁` dense sets, a locally countable family of points of a compact
Hausdorff space with countably tight finite powers is a union of countably many discrete ones. -/
theorem exists_discrete_partition (hMA : MartinsAxiomKappa ℵ₁) [CompactSpace Z] [T2Space Z]
    (hT : ∀ n, CountablyTightSpace (Fin n → Z)) (hW : ∀ α ∈ S, IsOpen (W α))
    (hw : ∀ α ∈ S, w α ∈ W α) (hc : ∀ α ∈ S, {β ∈ S | w β ∈ W α}.Countable) :
    ∃ (V : OmegaOne → Set Z) (c : OmegaOne → ℕ), (∀ α ∈ S, IsOpen (V α) ∧ w α ∈ V α) ∧
      ∀ α ∈ S, ∀ β ∈ S, α ≠ β → c α = c β → w β ∉ V α := by
  classical
  have hV (α) : ∃ V : Set Z, α ∈ S → IsOpen V ∧ w α ∈ V ∧ closure V ⊆ W α := by
    by_cases hα : α ∈ S
    · obtain ⟨N, ⟨hN, hNc⟩, hNW⟩ := (closed_nhds_basis (w α)).mem_iff.1
        ((hW α hα).mem_nhds (hw α hα))
      exact ⟨interior N, fun _ ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.2 hN,
        (closure_minimal interior_subset hNc).trans hNW⟩⟩
    · exact ⟨∅, fun h ↦ (hα h).elim⟩
  choose V hV using hV
  have hccc : CCC (Colouring w V S) :=
    Colouring.ccc hT (fun α hα ↦ (hV α hα).2.2) hW hc
  have : Nonempty (Colouring w V S) := ⟨⟨0, by simp, by simp⟩⟩
  let D (α : OmegaOne) : Set (Colouring w V S) := {p | α ∈ S → p.val α ≠ 0}
  have hD (α) : IsUpperSet (D α) ∧ IsCofinal (D α) := by
    refine ⟨fun p q hpq hp hα ↦ ?_, fun p ↦ ?_⟩
    · rw [Colouring.le_iff.1 hpq α (Finsupp.mem_support_iff.2 (hp hα))]
      exact hp hα
    · by_cases h : α ∈ S ∧ p.val α = 0
      · obtain ⟨hα, h0⟩ := h
        let m := p.val.support.sup p.val + 1
        have hm (β) (hβ : β ∈ p.val.support) : p.val β < m :=
          Nat.lt_succ_of_le (Finset.le_sup (f := p.val) hβ)
        have hval (β) (hβ : β ≠ α) : (p.val.update α m) β = p.val β := by
          simp [Finsupp.update_apply, hβ]
        have hvalα : (p.val.update α m) α = m := by simp
        have hsup (β) (hβ : β ∈ (p.val.update α m).support) (hne : β ≠ α) :
            β ∈ p.val.support := by
          rw [Finsupp.mem_support_iff, hval β hne] at hβ
          exact Finsupp.mem_support_iff.2 hβ
        refine ⟨⟨p.val.update α m, fun β hβ ↦ ?_, fun β hβ γ hγ hne heq ↦ ?_⟩, fun _ ↦ ?_,
          fun β hβ ↦ ?_⟩
        · by_cases hβα : β = α
          · exact hβα ▸ hα
          · exact p.property.1 (hsup β hβ hβα)
        · by_cases hβα : β = α
          · have hγα : γ ≠ α := fun h ↦ hne (hβα.trans h.symm)
            rw [hβα, hvalα, hval γ hγα] at heq
            exact ((hm γ (hsup γ hγ hγα)).ne heq.symm).elim
          · by_cases hγα : γ = α
            · rw [hγα, hvalα, hval β hβα] at heq
              exact ((hm β (hsup β hβ hβα)).ne heq).elim
            · rw [hval β hβα, hval γ hγα] at heq
              exact p.property.2 β (hsup β hβ hβα) γ (hsup γ hγ hγα) hne heq
        · change (p.val.update α m) α ≠ 0
          rw [hvalα]
          exact Nat.succ_ne_zero _
        · refine hval β fun h ↦ Finsupp.mem_support_iff.1 hβ (h ▸ h0)
      · exact ⟨p, fun hα h0 ↦ h ⟨hα, h0⟩, le_rfl⟩
  have hO : #OmegaOne = ℵ₁ := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = ℵ₁
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨G, ⟨-, hdir, -⟩, hG⟩ := hMA (Colouring w V S) hccc (range D)
    (by
      rintro _ ⟨α, rfl⟩
      exact hD α) (mk_range_le.trans hO.le)
  have hc' (α) : ∃ k, α ∈ S → k ≠ 0 ∧ ∃ p ∈ G, p.val α = k := by
    obtain ⟨p, hpG, hp⟩ := hG (D α) ⟨α, rfl⟩
    exact ⟨p.val α, fun hα ↦ ⟨hp hα, p, hpG, rfl⟩⟩
  choose c hc' using hc'
  refine ⟨V, c, fun α hα ↦ ⟨(hV α hα).1, (hV α hα).2.1⟩, fun α hα β hβ hne hcαβ ↦ ?_⟩
  obtain ⟨h0, p, hp, hpα⟩ := hc' α hα
  obtain ⟨h0', q, hq, hqβ⟩ := hc' β hβ
  obtain ⟨r, -, hpr, hqr⟩ := hdir p hp q hq
  have hrα : r.val α = c α := by
    rw [← hpα]
    exact hpr α (Finsupp.mem_support_iff.2 (hpα ▸ h0))
  have hrβ : r.val β = c β := by
    rw [← hqβ]
    exact hqr β (Finsupp.mem_support_iff.2 (hqβ ▸ h0'))
  exact r.property.2 α (Finsupp.mem_support_iff.2 (hrα ▸ h0)) β
    (Finsupp.mem_support_iff.2 (hrβ ▸ h0')) hne (by rw [hrα, hrβ, hcαβ])

end TopologyByExample.OpenProblems.Resolved.LocallyCountable
