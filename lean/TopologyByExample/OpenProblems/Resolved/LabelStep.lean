/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic

/-!
# Unwinding a space

Let `Z` be a space with finitely many regions `{z | d z v ≤ s}`, where `v` runs through a finite set
`J`. A labelling assigns to each region a locally constant function with values in a finite set
`L v`, such that the labels of a point in two regions are related to each other in a prescribed way.

Suppose that `Z` has no labelling. We construct a space `Z'` over `Z` which has no labelling either,
such that connected subsets of `Z'` which lie over given closed sets `A` and `B` cannot meet over
two given separated parts of `A ∩ B`. The points over `A` get a new coordinate `x` and the
points over `B` a new coordinate `y`; we require `x < y` over the first part of `A ∩ B`, and
`¬ x < y` over the second part.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.Labels

variable {J : Type} {L : J → Type} (Rel : ∀ v w, L v → L w → Prop)

/-- The space has locally constant labels on its regions, and the labels of a point are related. -/
@[expose] public def Lab {Z : Type*} [TopologicalSpace Z] (d : Z → J → ℝ) (s : ℝ) : Prop :=
  ∃ q : ∀ v, Z → L v, (∀ v z, d z v ≤ s → ∀ᶠ y in 𝓝 z, d y v ≤ s → q v y = q v z) ∧
    ∀ z v w, d z v ≤ s → d z w ≤ s → Rel v w (q v z) (q w z)

variable {Rel}

public theorem Lab.mono {Z : Type*} [TopologicalSpace Z] {d : Z → J → ℝ} {s s' : ℝ} (hs : s ≤ s')
    (h : Lab Rel d s') : Lab Rel d s := by
  obtain ⟨q, h1, h2⟩ := h
  exact ⟨q, fun v z hz ↦ (h1 v z (hz.trans hs)).mono fun y hy hy' ↦ hy (hy'.trans hs),
    fun z v w hv hw ↦ h2 z v w (hv.trans hs) (hw.trans hs)⟩

/-- Each colouring of the pairs of a large finite set has two consecutive pairs of one colour. -/
theorem exists_chain (C : Type*) [Finite C] :
    ∃ M : ℕ, ∀ f : Fin M → Fin M → C, ∃ i j k, i < j ∧ j < k ∧ f i j = f j k := by
  refine ⟨Nat.card (Set C) + 1, fun f ↦ ?_⟩
  by_contra! h
  have h1 : Injective fun j ↦ {c | ∃ k, j < k ∧ f j k = c} := by
    have key : ∀ j k, j < k → {c | ∃ l, j < l ∧ f j l = c} ≠ {c | ∃ l, k < l ∧ f k l = c} :=
      fun j k hjk he ↦ by
        have h2 : f j k ∈ {c | ∃ l, j < l ∧ f j l = c} := ⟨k, hjk, rfl⟩
        rw [he] at h2
        obtain ⟨l, hkl, hl⟩ := h2
        exact h j k l hjk hkl hl.symm
    intro j k he
    rcases lt_trichotomy j k with h2 | h2 | h2
    · exact (key j k h2 he).elim
    · exact h2
    · exact (key k j h2 he.symm).elim
  have h2 := Nat.card_le_card_of_injective _ h1
  rw [Nat.card_fin] at h2
  omega

section Cone

variable {M : ℕ}

/-- The order on the coordinates. The additional value `none` makes sure that each value has values
in both relations to it. -/
def Lo : Option (Fin M) → Option (Fin M) → Prop
  | some i, some j => i < j
  | none, none => False
  | _, _ => True

theorem exists_left (i₀ : Fin M) (y : Option (Fin M)) : (∃ x, Lo x y) ∧ ∃ x, ¬ Lo x y := by
  cases y with
  | none => exact ⟨⟨some i₀, trivial⟩, none, id⟩
  | some j => exact ⟨⟨none, trivial⟩, some j, lt_irrefl j⟩

theorem exists_right (i₀ : Fin M) (x : Option (Fin M)) : (∃ y, Lo x y) ∧ ∃ y, ¬ Lo x y := by
  cases x with
  | none => exact ⟨⟨some i₀, trivial⟩, none, id⟩
  | some j => exact ⟨⟨none, trivial⟩, some j, lt_irrefl j⟩

variable {Z : Type} (α β ρ : Z → ℝ)

/-- The point over `z` with the coordinates `p`. -/
noncomputable def pt (p : Option (Fin M) × Option (Fin M)) (z : Z) :
    Z × (Option (Fin M) → ℝ) × (Option (Fin M) → ℝ) :=
  (z, Pi.single p.1 (α z), Pi.single p.2 (β z))

/-- The points over which the coordinates `p` are allowed. -/
def Dom (p : Option (Fin M) × Option (Fin M)) : Set Z :=
  {z | (Lo p.1 p.2 → ρ z ≤ 0) ∧ (¬ Lo p.1 p.2 → 0 ≤ ρ z)}

/-- The space over `Z`. -/
noncomputable def Total (M : ℕ) : Set (Z × (Option (Fin M) → ℝ) × (Option (Fin M) → ℝ)) :=
  ⋃ p, pt α β p '' Dom ρ p

variable {α β ρ}

theorem mem_total_left (i₀ : Fin M) {z : Z} (hz : α z = 0) (p : Option (Fin M) × Option (Fin M)) :
    pt α β p z ∈ Total α β ρ M := by
  have h : ∀ x, pt α β (x, p.2) z = pt α β p z := fun x ↦ by simp [pt, hz]
  obtain ⟨⟨x, hx⟩, x', hx'⟩ := exists_left i₀ p.2
  rcases le_total (ρ z) 0 with h1 | h1
  · exact mem_iUnion.2 ⟨(x, p.2), z, ⟨fun _ ↦ h1, fun h ↦ (h hx).elim⟩, h x⟩
  · exact mem_iUnion.2 ⟨(x', p.2), z, ⟨fun h ↦ (hx' h).elim, fun _ ↦ h1⟩, h x'⟩

theorem mem_total_right (i₀ : Fin M) {z : Z} (hz : β z = 0) (p : Option (Fin M) × Option (Fin M)) :
    pt α β p z ∈ Total α β ρ M := by
  have h : ∀ x, pt α β (p.1, x) z = pt α β p z := fun x ↦ by simp [pt, hz]
  obtain ⟨⟨x, hx⟩, x', hx'⟩ := exists_right i₀ p.1
  rcases le_total (ρ z) 0 with h1 | h1
  · exact mem_iUnion.2 ⟨(p.1, x), z, ⟨fun _ ↦ h1, fun h ↦ (h hx).elim⟩, h x⟩
  · exact mem_iUnion.2 ⟨(p.1, x'), z, ⟨fun h ↦ (hx' h).elim, fun _ ↦ h1⟩, h x'⟩

theorem mem_total {z : Z} {p : Option (Fin M) × Option (Fin M)} (hz : z ∈ Dom ρ p) :
    pt α β p z ∈ Total α β ρ M :=
  mem_iUnion.2 ⟨p, z, hz, rfl⟩

variable [TopologicalSpace Z]

theorem continuous_pt (hα : Continuous α) (hβ : Continuous β)
    (p : Option (Fin M) × Option (Fin M)) : Continuous (pt α β p) :=
  continuous_id.prodMk (((continuous_single p.1).comp hα).prodMk ((continuous_single p.2).comp hβ))

theorem isClosed_dom (hρ : Continuous ρ) (p : Option (Fin M) × Option (Fin M)) :
    IsClosed (Dom ρ p) := by
  by_cases h : Lo p.1 p.2
  · simpa [Dom, h] using isClosed_le hρ continuous_const
  · simpa [Dom, h] using isClosed_le continuous_const hρ

variable [CompactSpace Z]

theorem isCompact_piece (hα : Continuous α) (hβ : Continuous β) (hρ : Continuous ρ)
    (p : Option (Fin M) × Option (Fin M)) : IsCompact (pt α β p '' Dom ρ p) :=
  (isClosed_dom hρ p).isCompact.image (continuous_pt hα hβ p)

theorem isCompact_total (hα : Continuous α) (hβ : Continuous β) (hρ : Continuous ρ) :
    IsCompact (Total α β ρ M) :=
  isCompact_iUnion fun p ↦ isCompact_piece hα hβ hρ p

theorem locallyConnected_total [T2Space Z] [LocallyConnectedSpace Z] (i₀ : Fin M)
    (hα : Continuous α) (hβ : Continuous β) (hρ : Continuous ρ)
    (h0 : ∀ z, ρ z = 0 → (∀ᶠ y in 𝓝 z, α y = 0) ∨ ∀ᶠ y in 𝓝 z, β y = 0) :
    LocallyConnectedSpace (Total α β ρ M) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  rintro ⟨ζ, hζ⟩ U hU
  obtain ⟨U', hU', hUU⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  obtain ⟨p₀, z₀, hz₀, rfl⟩ := mem_iUnion.1 hζ
  have h1 : ∀ p, pt α β p z₀ = pt α β p₀ z₀ → ∀ᶠ y in 𝓝 z₀, pt α β p y ∈ U' := fun p hp ↦
    (continuous_pt hα hβ p).continuousAt (by rw [hp]; exact hU')
  have h2 : ∀ᶠ y in 𝓝 z₀, ∀ p, pt α β p z₀ = pt α β p₀ z₀ → pt α β p y ∈ U' :=
    Filter.eventually_all.2 fun p ↦ Filter.eventually_imp_distrib_left.2 (h1 p)
  -- the coordinates which are allowed at the point are allowed near the point
  have h3 : ∀ᶠ y in 𝓝 z₀, ∀ p, z₀ ∈ Dom ρ p → pt α β p y ∈ Total α β ρ M := by
    rcases lt_trichotomy (ρ z₀) 0 with h | h | h
    · filter_upwards [hρ.continuousAt.eventually_lt_const h] with y hy p hp
      exact mem_total ⟨fun _ ↦ hy.le, fun h' ↦ absurd (hp.2 h') (not_le.2 h)⟩
    · rcases h0 z₀ h with h' | h'
      · filter_upwards [h'] with y hy p _ using mem_total_left i₀ hy p
      · filter_upwards [h'] with y hy p _ using mem_total_right i₀ hy p
    · filter_upwards [hρ.continuousAt.eventually_const_lt h] with y hy p hp
      exact mem_total ⟨fun h' ↦ absurd (hp.1 h') (not_le.2 h), fun _ ↦ hy.le⟩
  obtain ⟨V, hV, hVc, hV'⟩ := locallyConnectedSpace_iff_connected_subsets.1 ‹_› z₀ _
    (h2.and h3)
  let G : Set (Option (Fin M) × Option (Fin M)) := {p | pt α β p z₀ = pt α β p₀ z₀ ∧ z₀ ∈ Dom ρ p}
  let N := ⋃ p ∈ G, pt α β p '' V
  have hN : N ⊆ Total α β ρ M := iUnion₂_subset fun p hp ↦ by
    rintro _ ⟨y, hy, rfl⟩
    exact (hV' hy).2 p hp.2
  have hNc : IsPreconnected N := by
    refine isPreconnected_of_forall (pt α β p₀ z₀) fun ζ hζ' ↦ ?_
    obtain ⟨p, hp, hζp⟩ := mem_iUnion₂.1 hζ'
    exact ⟨pt α β p '' V, subset_iUnion₂_of_subset p hp Subset.rfl,
      ⟨z₀, mem_of_mem_nhds hV, hp.1⟩, hζp, hVc.image _ (continuous_pt hα hβ p).continuousOn⟩
  have hNn : ∀ᶠ ζ in 𝓝 (pt α β p₀ z₀), ζ ∈ Total α β ρ M → ζ ∈ N := by
    have h4 : ∀ᶠ ζ in 𝓝 (pt α β p₀ z₀), ∀ p, pt α β p₀ z₀ ∉ pt α β p '' Dom ρ p →
        ζ ∉ pt α β p '' Dom ρ p :=
      Filter.eventually_all.2 fun p ↦ Filter.eventually_imp_distrib_left.2 fun hp ↦
        (isCompact_piece hα hβ hρ p).isClosed.isOpen_compl.mem_nhds hp
    have h5 : ∀ᶠ ζ in 𝓝 (pt α β p₀ z₀), ζ.1 ∈ V :=
      continuous_fst.continuousAt.eventually hV
    filter_upwards [h4, h5] with ζ h4 h5 h6
    obtain ⟨p, y, hy, rfl⟩ := mem_iUnion.1 h6
    by_cases h7 : pt α β p₀ z₀ ∈ pt α β p '' Dom ρ p
    · obtain ⟨z, hz, hz'⟩ := h7
      have h8 : z = z₀ := congrArg Prod.fst hz'
      rw [h8] at hz hz'
      exact mem_iUnion₂.2 ⟨p, ⟨hz', hz⟩, y, h5, rfl⟩
    · exact (h4 p h7 ⟨y, hy, rfl⟩).elim
  refine ⟨Subtype.val ⁻¹' N, ?_, ?_, ?_⟩
  · exact (continuous_subtypeVal.continuousAt.eventually hNn).mono fun ζ h ↦ h ζ.property
  · exact Topology.IsInducing.subtypeVal.isPreconnected_image.1
      (by rwa [Subtype.image_preimage_coe, inter_eq_right.2 hN])
  · refine fun ζ hζ' ↦ hUU ?_
    obtain ⟨p, hp, y, hy, hy'⟩ := mem_iUnion₂.1 hζ'
    change ζ.val ∈ U'
    rw [← hy']
    exact (hV' hy).1 p hp.1

omit [CompactSpace Z] in
/-- Connected sets over the two closed sets do not meet over both parts of the intersection. -/
theorem separated {E F : Set (Total α β ρ M)} (hE : IsPreconnected E) (hF : IsPreconnected F)
    (hE1 : ∀ ζ ∈ E, α ζ.val.1 = 1) (hF1 : ∀ ζ ∈ F, β ζ.val.1 = 1) {a b : Total α β ρ M}
    (ha : a ∈ E ∩ F) (hb : b ∈ E ∩ F) (hρa : ρ a.val.1 < 0) : ¬ 0 < ρ b.val.1 := by
  have hfin : IsDiscrete (range fun x : Option (Fin M) ↦
      (Pi.single x 1 : Option (Fin M) → ℝ)) := ⟨inferInstance⟩
  have hform : ∀ ζ : Total α β ρ M, ∃ p z, z ∈ Dom ρ p ∧ ζ.val = pt α β p z := fun ζ ↦ by
    obtain ⟨p, z, hz, hp⟩ := mem_iUnion.1 ζ.property
    exact ⟨p, z, hz, hp.symm⟩
  have hEf : ∀ ζ ∈ E, ∀ p z, ζ.val = pt α β p z → ζ.val.2.1 = Pi.single p.1 1 := by
    intro ζ hζ p z hp
    have h3 : α ζ.val.1 = 1 := hE1 ζ hζ
    rw [hp] at h3 ⊢
    change α z = 1 at h3
    change (Pi.single p.1 (α z) : Option (Fin M) → ℝ) = _
    rw [h3]
  have hFf : ∀ ζ ∈ F, ∀ p z, ζ.val = pt α β p z → ζ.val.2.2 = Pi.single p.2 1 := by
    intro ζ hζ p z hp
    have h3 : β ζ.val.1 = 1 := hF1 ζ hζ
    rw [hp] at h3 ⊢
    change β z = 1 at h3
    change (Pi.single p.2 (β z) : Option (Fin M) → ℝ) = _
    rw [h3]
  have h2 : a.val.2.1 = b.val.2.1 := by
    refine hE.constant_of_mapsTo hfin (f := fun ζ : Total α β ρ M ↦ ζ.val.2.1)
      (by fun_prop) (fun ζ hζ ↦ ?_) ha.1 hb.1
    obtain ⟨p, z, -, hp⟩ := hform ζ
    exact ⟨p.1, (hEf ζ hζ p z hp).symm⟩
  have h3 : a.val.2.2 = b.val.2.2 := by
    refine hF.constant_of_mapsTo hfin (f := fun ζ : Total α β ρ M ↦ ζ.val.2.2)
      (by fun_prop) (fun ζ hζ ↦ ?_) ha.2 hb.2
    obtain ⟨p, z, -, hp⟩ := hform ζ
    exact ⟨p.2, (hFf ζ hζ p z hp).symm⟩
  have hinj : ∀ x x' : Option (Fin M),
      (Pi.single x 1 : Option (Fin M) → ℝ) = Pi.single x' 1 → x = x' := fun x x' he ↦ by
    by_contra hne
    have h4 := congrFun he x
    rw [Pi.single_eq_same, Pi.single_eq_of_ne hne] at h4
    exact one_ne_zero h4
  obtain ⟨p, z, hz, hp⟩ := hform a
  obtain ⟨p', z', hz', hp'⟩ := hform b
  rw [hEf a ha.1 p z hp, hEf b hb.1 p' z' hp'] at h2
  rw [hFf a ha.2 p z hp, hFf b hb.2 p' z' hp'] at h3
  have h4 := hinj _ _ h2
  have h5 := hinj _ _ h3
  rw [hp] at hρa
  rw [hp', not_lt]
  refine hz'.1 ?_
  rw [← h4, ← h5]
  by_contra h6
  exact absurd (hz.2 h6) (not_le.2 hρa)

end Cone

/-- The step of the construction. -/
public theorem exists_step [Finite J] [∀ v, Finite (L v)] {Z : Type} [TopologicalSpace Z]
    [CompactSpace Z] [TopologicalSpace.MetrizableSpace Z] [LocallyConnectedSpace Z] {d : Z → J → ℝ}
    (hd : Continuous d) (u : C(Z, ℝ × ℝ × ℝ)) {s s' : ℝ} (hs : s < s') (h : ¬ Lab Rel d s) :
    ∃ (Z' : Type) (_ : TopologicalSpace Z') (_ : CompactSpace Z')
      (_ : TopologicalSpace.MetrizableSpace Z') (_ : LocallyConnectedSpace Z') (g : C(Z', Z)),
      Surjective g ∧ ¬ Lab Rel (fun z ↦ d (g z)) s' ∧
      ((∀ z, 0 ≤ (u z).1 → 0 ≤ (u z).2.1 → (u z).2.2 ≠ 0) →
        ∀ E F : Set Z', IsPreconnected E → IsPreconnected F → (∀ e ∈ E, 1 ≤ (u (g e)).1) →
          (∀ e ∈ F, 1 ≤ (u (g e)).2.1) → ∀ a ∈ E ∩ F, ∀ b ∈ E ∩ F, (u (g a)).2.2 < 0 →
            ¬ 0 < (u (g b)).2.2) := by
  classical
  by_cases hu : ∀ z, 0 ≤ (u z).1 → 0 ≤ (u z).2.1 → (u z).2.2 ≠ 0
  swap
  · exact ⟨Z, inferInstance, inferInstance, inferInstance, inferInstance, .id Z, surjective_id,
      fun h' ↦ h (h'.mono hs.le), fun h' ↦ (hu h').elim⟩
  let α : Z → ℝ := fun z ↦ max 0 (min 1 (u z).1)
  let β : Z → ℝ := fun z ↦ max 0 (min 1 (u z).2.1)
  let ρ : Z → ℝ := fun z ↦ (u z).2.2
  have hα : Continuous α := by fun_prop
  have hβ : Continuous β := by fun_prop
  have hρ : Continuous ρ := by fun_prop
  have hα0 : ∀ z, (u z).1 < 0 → α z = 0 := fun z hz ↦
    max_eq_left ((min_le_right _ _).trans hz.le)
  have hβ0 : ∀ z, (u z).2.1 < 0 → β z = 0 := fun z hz ↦
    max_eq_left ((min_le_right _ _).trans hz.le)
  have h0 : ∀ z, ρ z = 0 → (∀ᶠ y in 𝓝 z, α y = 0) ∨ ∀ᶠ y in 𝓝 z, β y = 0 := fun z hz ↦ by
    by_cases h1 : 0 ≤ (u z).1
    · have h2 : (u z).2.1 < 0 := by
        by_contra! h2
        exact hu z h1 h2 hz
      have h3 : Continuous fun z ↦ (u z).2.1 := by fun_prop
      exact .inr ((h3.continuousAt.eventually_lt_const h2).mono hβ0)
    · have h3 : Continuous fun z ↦ (u z).1 := by fun_prop
      exact .inl ((h3.continuousAt.eventually_lt_const (not_le.1 h1)).mono hα0)
  -- a finite cover by small connected sets
  let Small : Set Z → Prop := fun V ↦
    (∀ v, ∀ z ∈ V, d z v ≤ s → ∀ y ∈ V, d y v ≤ s') ∧
      ((∀ z ∈ V, 0 < ρ z) ∨ (∀ z ∈ V, ρ z < 0) ∨ (∀ z ∈ V, α z = 0) ∨ ∀ z ∈ V, β z = 0)
  have h1 : ∀ z, ∃ V : Set Z, IsOpen V ∧ z ∈ V ∧ IsPreconnected V ∧ Small V := fun z ↦ by
    have h2 : ∀ᶠ y in 𝓝 z, ∀ v, (d z v < s' → d y v < s') ∧ (s < d z v → s < d y v) :=
      Filter.eventually_all.2 fun v ↦ by
        have h3 : Continuous fun z ↦ d z v := by fun_prop
        exact (Filter.eventually_imp_distrib_left.2 fun h ↦
          h3.continuousAt.eventually_lt_const h).and
          (Filter.eventually_imp_distrib_left.2 fun h ↦ h3.continuousAt.eventually_const_lt h)
    have h3 : ∃ S ∈ 𝓝 z, (∀ z ∈ S, 0 < ρ z) ∨ (∀ z ∈ S, ρ z < 0) ∨ (∀ z ∈ S, α z = 0) ∨
        ∀ z ∈ S, β z = 0 := by
      rcases lt_trichotomy (ρ z) 0 with h | h | h
      · exact ⟨_, hρ.continuousAt.eventually_lt_const h, .inr (.inl fun _ ↦ id)⟩
      · rcases h0 z h with h' | h'
        · exact ⟨_, h', .inr (.inr (.inl fun _ ↦ id))⟩
        · exact ⟨_, h', .inr (.inr (.inr fun _ ↦ id))⟩
      · exact ⟨_, hρ.continuousAt.eventually_const_lt h, .inl fun _ ↦ id⟩
    obtain ⟨S, hS, h3⟩ := h3
    obtain ⟨V, hV, hVo, hzV, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1
      ‹_› z _ (Filter.inter_mem h2 hS)
    refine ⟨V, hVo, hzV, hVc.isPreconnected, fun v y hy hys x hx ↦ ?_, ?_⟩
    · rcases le_or_gt (d z v) s with h4 | h4
      · exact (((hV hx).1 v).1 (h4.trans_lt hs)).le
      · exact absurd hys (not_le.2 (((hV hy).1 v).2 h4))
    · exact h3.imp (fun h z hz ↦ h z (hV hz).2) (Or.imp (fun h z hz ↦ h z (hV hz).2)
        (Or.imp (fun h z hz ↦ h z (hV hz).2) fun h z hz ↦ h z (hV hz).2))
  choose V hVo hzV hVc hVs using h1
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover V hVo
    fun z _ ↦ mem_iUnion.2 ⟨z, hzV z⟩
  obtain ⟨M, hM⟩ := exists_chain (t → ∀ v, L v)
  obtain ⟨i₀⟩ : Nonempty (Fin M) := by
    by_contra hne
    have : IsEmpty (Fin M) := not_nonempty_iff.1 hne
    obtain ⟨i, -⟩ := hM fun i ↦ isEmptyElim i
    exact isEmptyElim i
  have hT := isCompact_total (M := M) hα hβ hρ
  refine ⟨Total α β ρ M, inferInstance, isCompact_iff_compactSpace.1 hT, inferInstance,
    locallyConnected_total i₀ hα hβ hρ h0, ⟨fun ζ ↦ ζ.val.1, by fun_prop⟩, fun z ↦ ?_, ?_, ?_⟩
  · rcases le_total (ρ z) 0 with h2 | h2
    · exact ⟨⟨_, mem_total (p := (none, some i₀)) ⟨fun _ ↦ h2, fun h ↦ (h trivial).elim⟩⟩, rfl⟩
    · exact ⟨⟨_, mem_total (p := (none, none)) ⟨fun h ↦ h.elim, fun _ ↦ h2⟩⟩, rfl⟩
  · rintro ⟨q, hq1, hq2⟩
    refine h ?_
    -- the coordinates over a member of the cover
    let cd : t → Fin M → Fin M → Option (Fin M) × Option (Fin M) := fun k i j ↦
      if ∀ z ∈ V k, 0 < ρ z then (some j, some i) else (some i, some j)
    have hcd : ∀ (k : t) i j, i < j → ∀ z ∈ V k, pt α β (cd k i j) z ∈ Total α β ρ M := by
      intro k i j hij z hz
      by_cases h2 : ∀ z ∈ V k, 0 < ρ z
      · rw [show cd k i j = (some j, some i) from ite_eq_left h2]
        exact mem_total ⟨fun h ↦ absurd h (not_lt.2 hij.le), fun _ ↦ (h2 z hz).le⟩
      · rw [show cd k i j = (some i, some j) from ite_eq_right h2]
        rcases (hVs k).2 with h3 | h3 | h3 | h3
        · exact (h2 h3).elim
        · exact mem_total ⟨fun _ ↦ (h3 z hz).le, fun h ↦ (h hij).elim⟩
        · exact mem_total_left i₀ (h3 z hz) _
        · exact mem_total_right i₀ (h3 z hz) _
    have hLn : ∀ (k : t) (v : J), Nonempty (L v) := fun k v ↦ by
      rcases le_total (ρ k) 0 with h2 | h2
      · exact ⟨q v ⟨_, mem_total (p := (none, some i₀))
          ⟨fun _ ↦ h2, fun h ↦ (h trivial).elim⟩⟩⟩
      · exact ⟨q v ⟨_, mem_total (p := (none, none)) ⟨fun h ↦ h.elim, fun _ ↦ h2⟩⟩⟩
    -- the colour of a pair
    let col : Fin M → Fin M → t → ∀ v, L v := fun i j k v ↦
      if hx : (∃ z ∈ V k, d z v ≤ s) ∧ i < j then
        q v ⟨pt α β (cd k i j) hx.1.choose, hcd k i j hx.2 _ hx.1.choose_spec.1⟩
      else (hLn k v).some
    have hcol : ∀ i j (hij : i < j) (k : t) v z (hz : z ∈ V k), d z v ≤ s →
        col i j k v = q v ⟨pt α β (cd k i j) z, hcd k i j hij z hz⟩ := by
      intro i j hij k v z hz hzs
      have hx : (∃ z ∈ V k, d z v ≤ s) ∧ i < j := ⟨⟨z, hz, hzs⟩, hij⟩
      rw [show col i j k v = q v ⟨pt α β (cd k i j) hx.1.choose,
        hcd k i j hx.2 _ hx.1.choose_spec.1⟩ from dite_eq_left hx]
      have : PreconnectedSpace (V k) := isPreconnected_iff_preconnectedSpace.1 (hVc k)
      have h2 : IsLocallyConstant fun y : V k ↦
          q v ⟨pt α β (cd k i j) y, hcd k i j hij y y.property⟩ := by
        refine (IsLocallyConstant.iff_eventually_eq _).2 fun y ↦ ?_
        have h3 : Continuous fun y : V k ↦
            (⟨pt α β (cd k i j) y, hcd k i j hij y y.property⟩ : Total α β ρ M) :=
          ((continuous_pt hα hβ _).comp continuous_subtypeVal).subtype_mk _
        refine (h3.continuousAt.eventually (hq1 v _ ((hVs k).1 v z hz hzs y y.property))).mono
          fun x hx ↦ hx ((hVs k).1 v z hz hzs x x.property)
      exact h2.apply_eq_of_preconnectedSpace ⟨_, hx.1.choose_spec.1⟩ ⟨z, hz⟩
    obtain ⟨m₁, m₂, m₃, h12, h23, hm⟩ := hM col
    have hover : ∀ (k l : t) v z, z ∈ V k → z ∈ V l → d z v ≤ s →
        col m₁ m₂ k v = col m₁ m₂ l v := by
      have hsame : ∀ (k l : t) i j i' j' (hij : i < j) (hij' : i' < j') v z, z ∈ V k → z ∈ V l →
          d z v ≤ s → pt α β (cd k i j) z = pt α β (cd l i' j') z →
          col i j k v = col i' j' l v := by
        intro k l i j i' j' hij hij' v z hk hl hzs he
        rw [hcol i j hij k v z hk hzs, hcol i' j' hij' l v z hl hzs]
        exact congrArg _ (Subtype.ext he)
      have hmix : ∀ (k l : t) v z, z ∈ V k → z ∈ V l → d z v ≤ s → (∀ z ∈ V k, 0 < ρ z) →
          (¬ ∀ z ∈ V l, 0 < ρ z) → col m₁ m₂ k v = col m₁ m₂ l v := by
        intro k l v z hk hl hzs h2 h3
        have hck : ∀ i j, cd k i j = (some j, some i) := fun i j ↦ ite_eq_left h2
        have hcl : ∀ i j, cd l i j = (some i, some j) := fun i j ↦ ite_eq_right h3
        rcases (hVs l).2 with h4 | h4 | h4 | h4
        · exact (h3 h4).elim
        · exact absurd (h4 z hl) (not_lt.2 (h2 z hk).le)
        · refine (congrFun (congrFun hm k) v).trans
            (hsame k l m₂ m₃ m₁ m₂ h23 h12 v z hk hl hzs ?_)
          rw [hck, hcl]
          simp [pt, h4 z hl]
        · refine (hsame k l m₁ m₂ m₂ m₃ h12 h23 v z hk hl hzs ?_).trans
            (congrFun (congrFun hm l) v).symm
          rw [hck, hcl]
          simp [pt, h4 z hl]
      intro k l v z hk hl hzs
      by_cases h2 : ∀ z ∈ V k, 0 < ρ z <;> by_cases h3 : ∀ z ∈ V l, 0 < ρ z
      · refine hsame k l _ _ _ _ h12 h12 v z hk hl hzs ?_
        rw [show cd k m₁ m₂ = _ from ite_eq_left h2, show cd l m₁ m₂ = _ from ite_eq_left h3]
      · exact hmix k l v z hk hl hzs h2 h3
      · exact (hmix l k v z hl hk hzs h3 h2).symm
      · refine hsame k l _ _ _ _ h12 h12 v z hk hl hzs ?_
        rw [show cd k m₁ m₂ = _ from ite_eq_right h2, show cd l m₁ m₂ = _ from ite_eq_right h3]
    have hk : ∀ z, ∃ k : t, z ∈ V k := fun z ↦ by
      obtain ⟨k, hk, hz⟩ := mem_iUnion₂.1 (ht (mem_univ z))
      exact ⟨⟨k, hk⟩, hz⟩
    choose k hk using hk
    refine ⟨fun v z ↦ col m₁ m₂ (k z) v, fun v z hz ↦ ?_, fun z v w hv hw ↦ ?_⟩
    · filter_upwards [(hVo (k z)).mem_nhds (hk z)] with y hy hys
      exact hover _ _ v y (hk y) hy hys
    · beta_reduce
      rw [hcol m₁ m₂ h12 _ v z (hk z) hv, hcol m₁ m₂ h12 _ w z (hk z) hw]
      exact hq2 _ v w ((hVs (k z)).1 v z (hk z) hv z (hk z)) ((hVs (k z)).1 w z (hk z) hw z (hk z))
  · intro _ E F hE hF hE1 hF1 a ha b hb hρa
    refine separated hE hF (fun ζ hζ ↦ ?_) (fun ζ hζ ↦ ?_) ha hb hρa
    · exact (congrArg _ (min_eq_left (hE1 ζ hζ))).trans (max_eq_right zero_le_one)
    · exact (congrArg _ (min_eq_left (hF1 ζ hζ))).trans (max_eq_right zero_le_one)

end TopologyByExample.OpenProblems.Resolved.Labels
