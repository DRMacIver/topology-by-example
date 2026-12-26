/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SubuniformRel

/-!
# Columns

Suppose that the algebra of subsets of a regular cardinal `κ > α` modulo sets of size less than `α`
is isomorphic to the algebra of subsets of `γ` modulo sets of size less than `γ`. We divide both
sets into `cof γ` columns and choose the isomorphism such that it respects the columns. The initial
segments of `κ` then give an increasing sequence of subsets of `γ` which absorbs every set with
small intersections with the columns. As a consequence the algebra of `β⁺` modulo sets of size less
than `β` is never isomorphic to the algebra of `α` modulo sets of size less than `α`, for `β < α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

variable {α β γ : Cardinal.{0}} {K G : Type} [LinearOrder K]

/-- A set of size less than a regular cardinal is bounded. -/
theorem exists_bound (hK : (#K).IsRegular) (hs : ∀ ζ : K, #(Iio ζ) < #K) {S : Set K}
    (hS : #S < #K) : ∃ ζ, S ⊆ Iio ζ := by
  by_contra! hcon
  have h1 : (univ : Set K) ⊆ ⋃ s ∈ S, Iic s := fun ζ _ ↦ by
    obtain ⟨s, hs, hsζ⟩ := not_subset.1 (hcon ζ)
    exact mem_iUnion₂.2 ⟨s, hs, not_lt.1 hsζ⟩
  have h2 : #(⋃ s ∈ S, Iic s : Set K) < #K :=
    (card_biUnion_lt_iff_forall_of_isRegular hK hS).2 fun s _ ↦ by
      rw [← insert_Iio]
      exact mk_insert_le.trans_lt (add_lt_of_lt hK.aleph0_le (hs s)
        (one_lt_aleph0.trans_le hK.aleph0_le))
  have h3 := (mk_le_mk_of_subset h1).trans_lt h2
  rw [mk_univ] at h3
  exact h3.false

omit [LinearOrder K] in
/-- The isomorphism can be chosen such that it respects given columns. -/
theorem exists_columns (hα : ℵ₀ ≤ α) (hγ : ℵ₀ ≤ γ) (hαK : α < #K) (hG : #G = γ)
    {π : G → Idx γ} (hπ : ∀ i, #(π ⁻¹' {i}) = γ) (h : Similar #K α γ γ) :
    ∃ R : Set (Idx γ × K) → Set G → Prop, IsIso α γ R ∧
      ∀ i, R (Prod.fst ⁻¹' {i}) (π ⁻¹' {i}) := by
  classical
  have hcof := h.cof_eq hα hγ hαK.le le_rfl
  have hI : #(Idx γ) ≤ #K := by
    rw [mk_idx, ← hcof]
    exact (Ordinal.cof_ord_le α).trans hαK.le
  have hIK : #(Idx γ × K) = #K := by
    rw [mk_prod, lift_id, lift_id]
    exact mul_eq_right (hα.trans hαK.le) hI
      (mk_idx.trans_ne (regular_cof hγ).pos.ne')
  obtain ⟨R, hR⟩ := h.exists_isIso hα hγ hIK hG
  choose X hX using fun i : Idx γ ↦ hR.exists_right (Prod.fst ⁻¹' {i})
  obtain ⟨c, hc⟩ := exists_rank hγ hG.le
  have hex (g : G) : ∃ i, (g ∈ X i ∧ ∀ j < i, g ∉ X j) ∨ (∀ j, g ∉ X j) ∧ i = c g := by
    by_cases hg : ∃ i, g ∈ X i
    · obtain ⟨i, hi, hmin⟩ := wellFounded_lt.has_min {i | g ∈ X i} hg
      exact ⟨i, Or.inl ⟨hi, fun j hj hgj ↦ hmin j hgj hj⟩⟩
    · exact ⟨c g, Or.inr ⟨not_exists.1 hg, rfl⟩⟩
  choose ρ hρ using hex
  have hXX (i j : Idx γ) (hij : i ≠ j) : #(X i ∩ X j : Set G) < γ := by
    refine (hR.small (hR.inter (hX i) (hX j))).1 ?_
    have h1 : (Prod.fst ⁻¹' {i} ∩ Prod.fst ⁻¹' {j} : Set (Idx γ × K)) = ∅ := by
      rw [← preimage_inter, singleton_inter_eq_empty.2 hij, preimage_empty]
    rw [h1]
    simpa using aleph0_pos.trans_le hα
  have hRρ (i) : R (Prod.fst ⁻¹' {i}) (ρ ⁻¹' {i}) := by
    refine hR.congr (hX i) ?_ ?_
    · refine (mk_le_mk_of_subset (t := ⋃ j ∈ Iio i, X i ∩ X j) ?_).trans_lt
        (mk_biUnion_lt hγ (mk_Iio_idx i) fun j hj ↦ hXX i j (ne_of_gt hj))
      rintro g ⟨hg, hgi⟩
      rcases hρ g with ⟨h1, h2⟩ | ⟨h1, -⟩
      · refine mem_iUnion₂.2 ⟨ρ g, lt_of_le_of_ne (not_lt.1 fun h ↦ h2 i h hg) hgi, hg, h1⟩
      · exact absurd hg (h1 i)
    · refine (mk_le_mk_of_subset ?_).trans_lt (hc i)
      rintro g ⟨hg, hgi⟩
      have h3 : ρ g = i := hg
      rcases hρ g with ⟨h1, -⟩ | ⟨-, h1⟩
      · exact absurd (h3 ▸ h1) hgi
      · exact (h1.symm.trans h3).le
  have hρc (i) : #(ρ ⁻¹' {i}) = γ := by
    refine le_antisymm ((mk_set_le _).trans hG.le) (not_lt.1 fun hlt ↦ ?_)
    have h1 := (hR.small (hRρ i)).2 hlt
    have h2 : #K ≤ #(Prod.fst ⁻¹' {i} : Set (Idx γ × K)) :=
      mk_le_of_injective (f := fun ζ ↦ ⟨(i, ζ), rfl⟩) fun ζ η h ↦
        congrArg (fun x : (Prod.fst ⁻¹' {i} : Set (Idx γ × K)) ↦ x.val.2) h
    exact absurd h1 (not_lt.2 (hαK.le.trans h2))
  have he (i) : Nonempty ((ρ ⁻¹' {i} : Set G) ≃ (π ⁻¹' {i} : Set G)) :=
    Cardinal.eq.1 ((hρc i).trans (hπ i).symm)
  let e := fun i ↦ (he i).some
  let σ : G ≃ G := (Equiv.sigmaFiberEquiv ρ).symm.trans
    ((Equiv.sigmaCongrRight e).trans (Equiv.sigmaFiberEquiv π))
  have hσ (g) : π (σ g) = ρ g := (e (ρ g) ⟨g, rfl⟩).property
  refine ⟨_, hR.trans (IsIso.of_equiv hγ σ), fun i ↦ ⟨_, hRρ i, ?_⟩⟩
  have h1 : σ ⁻¹' (π ⁻¹' {i}) = ρ ⁻¹' {i} := by
    ext g
    simp only [mem_preimage, mem_singleton_iff, hσ]
  rw [h1, sdiff_self]
  simpa using aleph0_pos.trans_le hγ

/-- The images of the initial segments of `K`. -/
theorem exists_tower (hα : ℵ₀ ≤ α) (hK : (#K).IsRegular)
    (hs : ∀ ζ : K, #(Iio ζ) < #K) (hαK : α < #K) (hcof : α.ord.cof = γ.ord.cof) {π : G → Idx γ}
    {R : Set (Idx γ × K) → Set G → Prop} (hR : IsIso α γ R)
    (hπ : ∀ i, R (Prod.fst ⁻¹' {i}) (π ⁻¹' {i})) :
    ∃ T : K → Set G, (∀ ζ η, ζ ≤ η → #(T ζ \ T η : Set G) < γ) ∧
      (∀ i ζ, γ ≤ #(π ⁻¹' {i} \ T ζ : Set G)) ∧
      ∀ B : Set G, (∀ i, #(B ∩ π ⁻¹' {i} : Set G) < γ) → ∃ ζ, #(B \ T ζ : Set G) < γ := by
  choose T hT using fun ζ : K ↦ hR.exists_right (Prod.snd ⁻¹' Iio ζ)
  refine ⟨T, fun ζ η h ↦ ?_, fun i ζ ↦ not_lt.1 fun h ↦ ?_, fun B hB ↦ ?_⟩
  · refine (hR.small_diff (hT ζ) (hT η)).1 ?_
    rw [sdiff_eq_empty.2 (preimage_mono (Iio_subset_Iio h))]
    simpa using aleph0_pos.trans_le hα
  · have h1 := (hR.small_diff (hπ i) (hT ζ)).2 h
    have h2 : #(Ici ζ) ≤ #(Prod.fst ⁻¹' {i} \ Prod.snd ⁻¹' Iio ζ : Set (Idx γ × K)) :=
      mk_le_of_injective (f := fun η ↦ ⟨(i, η.val), rfl, not_lt.2 η.property⟩) fun η η' h ↦
        Subtype.ext (congrArg (fun x : (Prod.fst ⁻¹' {i} \ Prod.snd ⁻¹' Iio ζ :
          Set (Idx γ × K)) ↦ x.val.2) h)
    have h3 := add_lt_of_lt hK.aleph0_le (hs ζ) ((h2.trans_lt h1).trans hαK)
    refine h3.not_ge ((mk_univ (α := K)).symm.le.trans ?_)
    rw [← Iio_union_Ici (a := ζ)]
    exact mk_union_le _ _
  · obtain ⟨B', hB'⟩ := hR.exists_left B
    have h1 (i) : #(B' ∩ Prod.fst ⁻¹' {i} : Set (Idx γ × K)) < α :=
      (hR.small (hR.inter hB' (hπ i))).2 (hB i)
    have h2 : #B' ≤ α := by
      have h3 : B' ⊆ ⋃ i, B' ∩ Prod.fst ⁻¹' {i} := fun x hx ↦ mem_iUnion.2 ⟨x.1, hx, rfl⟩
      refine (mk_le_mk_of_subset h3).trans ((mk_iUnion_le _).trans
        (mul_le_of_le hα ?_ (ciSup_le' fun i ↦ (h1 i).le)))
      rw [mk_idx, ← hcof]
      exact Ordinal.cof_ord_le α
    obtain ⟨ζ, hζ⟩ := exists_bound hK hs (S := Prod.snd '' B')
      ((mk_image_le.trans h2).trans_lt hαK)
    refine ⟨ζ, (hR.small_diff hB' (hT ζ)).1 ?_⟩
    rw [sdiff_eq_empty.2 (image_subset_iff.1 hζ)]
    simpa using aleph0_pos.trans_le hα

omit [LinearOrder K] in
/-- The first coordinate has fibres of size `γ`. -/
theorem mk_fibre (i : Idx γ) : #(Prod.fst ⁻¹' {i} : Set (Idx γ × γ.ord.ToType)) = γ := by
  refine Eq.trans ?_ (mk_ord_toType γ)
  exact mk_congr ⟨fun x ↦ x.val.2, fun x ↦ ⟨(i, x), rfl⟩,
    fun ⟨⟨_, _⟩, hx⟩ ↦ Subtype.ext (Prod.ext (Eq.symm hx) rfl), fun x ↦ rfl⟩

theorem mk_columns (hγ : ℵ₀ ≤ γ) : #(Idx γ × γ.ord.ToType) = γ := by
  rw [mk_prod, lift_id, lift_id, mk_idx, mk_ord_toType]
  exact mul_eq_right hγ (Ordinal.cof_ord_le γ) (regular_cof hγ).pos.ne'

theorem mk_Iio_succ {κ : Cardinal.{0}} (ζ : κ.ord.ToType) : #(Iio ζ) < #κ.ord.ToType :=
  mk_Iio_lt ζ (by simp)

/-- For `β < α` the algebras of `(β⁺, β)` and `(α, α)` are not isomorphic. -/
theorem not_similar_succ (hβ : ℵ₀ ≤ β) (hβα : β < α) : ¬ Similar (Order.succ β) β α α := by
  classical
  intro h
  have hα : ℵ₀ ≤ α := hβ.trans hβα.le
  have hcof := h.cof_eq hβ hα (Order.le_succ β) le_rfl
  have hsucc : Order.succ β < α := by
    refine lt_of_le_of_ne (Order.succ_le_of_lt hβα) fun h' ↦ ?_
    have h1 := (isRegular_succ hβ).cof_ord
    rw [h', ← hcof] at h1
    exact absurd (Ordinal.cof_ord_le β) (not_le.2 (h1 ▸ hβα))
  let K := (Order.succ β).ord.ToType
  have hK : #K = Order.succ β := mk_ord_toType _
  have hKr : (#K).IsRegular := hK ▸ isRegular_succ hβ
  have hβK : β < #K := hK ▸ Order.lt_succ β
  obtain ⟨R, hR, hRπ⟩ := exists_columns (K := K) hβ hα hβK (mk_columns hα) mk_fibre (hK ▸ h)
  obtain ⟨T, -, hT2, hT3⟩ := exists_tower hβ hKr mk_Iio_succ hβK hcof hR hRπ
  obtain ⟨ν, hν, hν1, -⟩ := exists_thresholds hα
  have h1 (i : Idx α) (ζ : K) := Cardinal.le_mk_iff_exists_subset.1 ((hν i).le.trans (hT2 i ζ))
  choose E hE hEν using h1
  obtain ⟨ζ, hζ⟩ := hT3 (⋃ p : Idx α × K, E p.1 p.2) fun i ↦ by
    have h2 : (⋃ p : Idx α × K, E p.1 p.2) ∩ Prod.fst ⁻¹' {i} ⊆ ⋃ ζ, E i ζ := by
      rintro x ⟨hx, hxi⟩
      obtain ⟨⟨j, ζ⟩, hx⟩ := mem_iUnion.1 hx
      have h3 : x.1 = j := (hE j ζ hx).1
      have h4 : x.1 = i := hxi
      obtain rfl : j = i := h3.symm.trans h4
      exact mem_iUnion.2 ⟨ζ, hx⟩
    refine (mk_le_mk_of_subset h2).trans_lt ((mk_iUnion_le _).trans_lt (lt_of_le_of_lt
      (mul_le_mul' hK.le (ciSup_le' fun ζ ↦ (hEν i ζ).le)) (mul_lt_of_lt hα hsucc (hν i))))
  refine absurd (hν1 _ Prod.fst _ fun i ↦ ⟨i, le_rfl, ?_⟩) (not_le.2 hζ)
  rw [← hEν i ζ]
  exact mk_le_mk_of_subset fun x hx ↦
    ⟨⟨mem_iUnion.2 ⟨(i, ζ), hx⟩, (hE i ζ hx).2⟩, (hE i ζ hx).1⟩

end TopologyByExample.OpenProblems.Resolved.Subuniform

end
