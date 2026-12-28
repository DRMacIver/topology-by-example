/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import Mathlib.Topology.InductiveDimension.Classes
import TopologyByExample.Theorems.TinyBundle071

/-!
# An unseparated discrete family of `ℵ₁` Cantor sets

Assume the continuum hypothesis. We construct a normal collectionwise Hausdorff space with a
discrete family of `ℵ₁` copies of the Cantor set that cannot be separated by disjoint open sets.

The space is a product `W` of discrete spaces in which all points outside a subset `F` are made
isolated, as in Bing's Example G. The set `F` is the disjoint sum of the Cantor sets `K α`,
`α < ω₁`. For each choice of a clopen subset of every `K α` there is a coordinate that is the
characteristic function of the choice, and these coordinates make the space normal. For each
choice `Y` of a finite subset of every `K α` there is a coordinate that has different values at the
chosen points and that is constant outside small neighbourhoods of them, so the space is
collectionwise Hausdorff. The continuum hypothesis gives a family of functions `n Y : ω₁ → ℕ` such
that for every countable set of choices `Y` there are uncountably many `α` at which the values
`n Y α` are distinct. The neighbourhoods used by `Y` in `K α` depend on `n Y α` in such a way that
those for countably many `Y` with distinct values do not cover `K α`. A closing-off argument
shows that the sets `K α` cannot be separated.

Watson described a space of this kind with `𝔠` copies of the unit interval, separated by a measure
argument.

## References

* S. Watson, *Problems I wish I could solve*, in: *Open Problems in Topology*, North-Holland, 1990,
  Problem 34.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CompactFamily

/-! ### A countably independent family of functions -/

/-- Under the continuum hypothesis there are functions `n Y : Ω → ℕ`, one for each `Y : Ω → A`, such
that the members of every countable set of functions `Y` have distinct values at uncountably many
points. -/
private theorem exists_index (h : Cardinal.continuum.{0} = ℵ₁) {Ω A : Type} [Nonempty A]
    (hΩ : #Ω = ℵ₁) (hA : #A ≤ 𝔠) :
    ∃ n : (Ω → A) → Ω → ℕ, ∀ S : Set (Ω → A), S.Countable → ∀ Q : Set Ω, Q.Countable →
      ∃ α ∉ Q, InjOn (fun Y ↦ n Y α) S := by
  classical
  have hne : Nonempty Ω := mk_ne_zero_iff.mp (by rw [hΩ]; exact (aleph_pos 1).ne')
  have hunc : ¬ (Set.univ : Set Ω).Countable := by
    rw [← le_aleph0_iff_set_countable, mk_univ, hΩ, not_le]
    exact aleph0_lt_aleph_one
  let Code := (ℕ → Ω) × (ℕ → ℕ → A)
  have hcard : #(Code × Ω) ≤ #Ω := by
    have h1 : #(ℕ → Ω) ≤ 𝔠 := by
      rw [← power_def, hΩ, ← h, mk_nat, continuum_power_aleph0]
    have h2 : #(ℕ → ℕ → A) ≤ 𝔠 := by
      have : #(ℕ → A) ≤ 𝔠 := by
        rw [← power_def, mk_nat]
        exact (power_le_power_right hA).trans_eq continuum_power_aleph0
      rw [← power_def, mk_nat]
      exact (power_le_power_right this).trans_eq continuum_power_aleph0
    rw [mk_prod, lift_id, lift_id, hΩ, ← h, mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum (mul_le_of_le aleph0_le_continuum h1 h2) le_rfl
  obtain ⟨i⟩ := (Cardinal.le_def _ _).mp hcard
  let g : Ω → Code × Ω := Function.invFun i
  have hg : Function.Surjective g := Function.invFun_surjective i.injective
  refine ⟨fun Y α ↦ sInf {k | (g α).1.2 k = Y ∘ (g α).1.1}, fun S hS Q hQ ↦ ?_⟩
  obtain rfl | hSne := S.eq_empty_or_nonempty
  · by_contra! hcon
    exact hunc (hQ.mono fun α _ ↦ by_contra fun hα ↦ hcon α hα (injOn_empty _))
  obtain ⟨s, rfl⟩ := hS.exists_eq_range hSne
  have hd : ∃ d : ℕ → Ω, ∀ a b, s a ∘ d = s b ∘ d → s a = s b := by
    refine ⟨fun k ↦ if hk : ∃ ω, s k.unpair.1 ω ≠ s k.unpair.2 ω then hk.choose else
      Classical.arbitrary Ω, fun a b hab ↦ by_contra fun hn ↦ ?_⟩
    have hk : ∃ ω, s (Nat.pair a b).unpair.1 ω ≠ s (Nat.pair a b).unpair.2 ω := by
      rw [Nat.unpair_pair]
      exact Function.ne_iff.mp hn
    have h1 := congrFun hab (Nat.pair a b)
    simp only [Function.comp_apply, dite_eq_left hk] at h1
    have h2 := hk.choose_spec
    simp only [Nat.unpair_pair] at h1 h2
    exact h2 h1
  obtain ⟨d, hd⟩ := hd
  have hα : ∃ α ∉ Q, (g α).1 = (d, fun k ↦ s k ∘ d) := by
    by_contra! hcon
    refine hunc ((hQ.image fun α ↦ (g α).2).mono fun ω _ ↦ ?_)
    obtain ⟨α, hα⟩ := hg ((d, fun k ↦ s k ∘ d), ω)
    exact ⟨α, by_contra fun hn ↦ hcon α hn (by rw [hα]), by simp only [hα]⟩
  obtain ⟨α, hαQ, hα⟩ := hα
  refine ⟨α, hαQ, ?_⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
  simp only [hα] at hab
  have ha : s (sInf {k | s k ∘ d = s a ∘ d}) ∘ d = s a ∘ d :=
    Nat.sInf_mem (s := {k | s k ∘ d = s a ∘ d}) ⟨a, rfl⟩
  have hb : s (sInf {k | s k ∘ d = s b ∘ d}) ∘ d = s b ∘ d :=
    Nat.sInf_mem (s := {k | s k ∘ d = s b ∘ d}) ⟨b, rfl⟩
  exact (hd _ _ ha).symm.trans ((congrArg s hab).trans (hd _ _ hb))

/-- A set of indices closed under a function of finitely many coordinates. -/
private theorem exists_closed {Ω I : Type} (T : Ω → Finset I) (b : Finset I → Finset I → Ω) :
    ∃ Q : Set Ω, Q.Countable ∧ ∀ R R' : Finset I, (R : Set I) ⊆ ⋃ β ∈ Q, (T β : Set I) →
      R' ⊆ R → b R R' ∈ Q := by
  classical
  let J (Q : Set Ω) : Set I := ⋃ β ∈ Q, (T β : Set I)
  let next (Q : Set Ω) : Set Ω :=
    Q ∪ (fun p : Finset I × Finset I ↦ b p.1 p.2) '' {p | (p.1 : Set I) ⊆ J Q ∧ p.2 ⊆ p.1}
  let q (k : ℕ) : Set Ω := next^[k] ∅
  have hq k : q (k + 1) = next (q k) := Function.iterate_succ_apply' next k ∅
  have hmono : Monotone q := monotone_nat_of_le_succ fun k ↦ by
    rw [hq]
    exact subset_union_left
  have hJ {Q : Set Ω} (hQ : Q.Countable) : {R : Finset I | (R : Set I) ⊆ J Q}.Countable := by
    have h1 : (J Q).Countable := hQ.biUnion fun β _ ↦ (T β).countable_toSet
    refine MapsTo.countable_of_injOn (f := fun R : Finset I ↦ (R : Set I)) (fun R hR ↦ ?_)
      Finset.coe_injective.injOn (Set.countable_ofPred_finite_subset h1)
    exact ⟨R.finite_toSet, hR⟩
  have hc k : (q k).Countable := by
    induction k with
    | zero => exact countable_empty
    | succ k ih =>
      rw [hq]
      refine ih.union (Countable.image ?_ _)
      refine ((hJ ih).prod (hJ ih)).mono ?_
      rintro p ⟨hp, hp'⟩
      exact ⟨hp, (Finset.coe_subset.mpr hp').trans hp⟩
  refine ⟨⋃ k, q k, countable_iUnion hc, fun R R' hR hR' ↦ ?_⟩
  have : ∃ k, (R : Set I) ⊆ J (q k) := by
    have hdir : Directed (· ⊆ ·) fun k ↦ J (q k) :=
      Monotone.directed_le fun a b hab ↦ biUnion_subset_biUnion_left (hmono hab)
    obtain ⟨_, ⟨k, rfl⟩, hk⟩ :=
      (directedOn_range.mpr hdir).exists_mem_subset_of_finite_of_subset_sUnion
        (range_nonempty _) R.finite_toSet (hR.trans <| by
          refine iUnion₂_subset fun β hβ c hc ↦ ?_
          obtain ⟨k, hk⟩ := mem_iUnion.mp hβ
          exact ⟨_, ⟨k, rfl⟩, mem_biUnion hk hc⟩)
    exact ⟨k, hk⟩
  obtain ⟨k, hk⟩ := this
  refine mem_iUnion.mpr ⟨k + 1, ?_⟩
  rw [hq]
  exact .inr ⟨(R, R'), ⟨hk, hR'⟩, rfl⟩

/-! ### Finite windows -/

/-- The Cantor set. -/
private abbrev Cantor : Type := ℕ × ℕ → Bool

/-- A finite window that separates the members of a finite set `E` of points of the Cantor set and
contains a different position in the row `i` for each of them. -/
private theorem exists_window (E : Finset Cantor) (i : ℕ) :
    ∃ (P : Finset (ℕ × ℕ)) (e : Cantor → ℕ), (∀ v ∈ E, (i, e v) ∈ P) ∧ InjOn e E ∧
      ∀ v ∈ E, ∀ v' ∈ E, (∀ p ∈ P, v p = v' p) → v = v' := by
  classical
  obtain ⟨e, he⟩ := countable_iff_exists_injOn.mp E.countable_toSet
  refine ⟨E.image (fun v ↦ (i, e v)) ∪ (E ×ˢ E).image fun q ↦
    if h : ∃ p, q.1 p ≠ q.2 p then h.choose else (0, 0), e, fun v hv ↦ ?_, he, ?_⟩
  · exact Finset.mem_union_left _ (Finset.mem_image_of_mem _ hv)
  · intro v hv v' hv' h
    by_contra hn
    have hp : ∃ p, v p ≠ v' p := Function.ne_iff.mp hn
    refine hp.choose_spec (h _ (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨(v, v'), Finset.mk_mem_product hv hv', ?_⟩)))
    simp only [dite_eq_left hp]

variable {Ω : Type}

/-- The coordinates: a clopen subset or a finite subset of every Cantor set. -/
private abbrev Coord (Ω : Type) : Type := (Ω → Clopens Cantor) ⊕ (Ω → Finset Cantor)

/-- The values of the coordinates. -/
private abbrev Value (Ω : Type) : Type := Option (Option (Ω × Cantor))

/-- The window used by the choice `Y` at `α`. -/
private noncomputable def window (n : (Ω → Finset Cantor) → Ω → ℕ) (Y : Ω → Finset Cantor)
    (α : Ω) : Finset (ℕ × ℕ) := (exists_window (Y α) (n Y α)).choose

open Classical in
/-- The value of a coordinate at the point `u` of the Cantor set with index `α`. -/
private noncomputable def val (n : (Ω → Finset Cantor) → Ω → ℕ) (c : Coord Ω) (α : Ω)
    (u : Cantor) : Value Ω :=
  match c with
  | .inl s => if u ∈ s α then some none else none
  | .inr Y => if h : ∃ v ∈ Y α, ∀ p ∈ window n Y α, u p = v p then some (some (α, h.choose))
      else none

private theorem val_inl_eq {n : (Ω → Finset Cantor) → Ω → ℕ} {s : Ω → Clopens Cantor} {α : Ω}
    {u : Cantor} : val n (.inl s) α u = some none ↔ u ∈ s α := by
  simp [val]

private theorem val_inr_of_mem {n : (Ω → Finset Cantor) → Ω → ℕ} {Y : Ω → Finset Cantor} {α : Ω}
    {v : Cantor} (hv : v ∈ Y α) : val n (.inr Y) α v = some (some (α, v)) := by
  have h : ∃ v' ∈ Y α, ∀ p ∈ window n Y α, v p = v' p := ⟨v, hv, fun _ _ ↦ rfl⟩
  have hs := (exists_window (Y α) (n Y α)).choose_spec.choose_spec.2.2
  rw [val, dite_eq_left h, ← hs v hv _ h.choose_spec.1 h.choose_spec.2]

private theorem isLocallyConstant_val (n : (Ω → Finset Cantor) → Ω → ℕ) (c : Coord Ω) (α : Ω) :
    IsLocallyConstant (val n c α) := by
  refine (IsLocallyConstant.iff_eventually_eq _).mpr fun u ↦ ?_
  cases c with
  | inl s =>
    by_cases hu : u ∈ s α
    · filter_upwards [(s α).isClopen.isOpen.mem_nhds hu] with v hv
      rw [val_inl_eq.mpr hu, val_inl_eq.mpr hv]
    · filter_upwards [(s α).isClopen.compl.isOpen.mem_nhds hu] with v hv
      rw [val, val, ite_eq_right hu, ite_eq_right (show v ∉ s α from hv)]
  | inr Y =>
    have : ∀ᶠ v in 𝓝 u, ∀ p ∈ window n Y α, v p = u p := by
      refine (Filter.eventually_all_finset _).mpr fun p _ ↦ ?_
      exact (continuous_apply p).tendsto u ((isOpen_discrete {u p}).mem_nhds rfl)
    filter_upwards [this] with v hv
    have he : (fun w ↦ w ∈ Y α ∧ ∀ p ∈ window n Y α, v p = w p) =
        fun w ↦ w ∈ Y α ∧ ∀ p ∈ window n Y α, u p = w p := by
      funext w
      refine propext (and_congr_right fun _ ↦ forall₂_congr fun p hp ↦ by rw [hv p hp])
    simp only [val, he]

/-! ### The space -/

/-- The product of the discrete spaces of values. -/
private def Space (_ : (Ω → Finset Cantor) → Ω → ℕ) : Type := Coord Ω → Value Ω

variable {n : (Ω → Finset Cantor) → Ω → ℕ}

/-- The point `u` of the Cantor set with index `α`. -/
private noncomputable def pt (n : (Ω → Finset Cantor) → Ω → ℕ) (α : Ω) (u : Cantor) : Space n :=
  fun c ↦ val n c α u

/-- The Cantor set with index `α`. -/
private noncomputable def fibre (n : (Ω → Finset Cantor) → Ω → ℕ) (α : Ω) : Set (Space n) :=
  range (pt n α)

/-- The union of the Cantor sets. -/
private noncomputable def base (n : (Ω → Finset Cantor) → Ω → ℕ) : Set (Space n) := ⋃ α, fibre n α

private theorem pt_mem_base (α : Ω) (u : Cantor) : pt n α u ∈ base n :=
  mem_iUnion.mpr ⟨α, u, rfl⟩

/-- The points of `base` have their neighbourhoods in the product; all other points are
isolated. -/
private instance : TopologicalSpace (Space n) where
  IsOpen U := ∀ x ∈ U, x ∈ base n → ∃ T : Finset (Coord Ω), ∀ w : Space n,
    (∀ c ∈ T, w c = x c) → w ∈ U
  isOpen_univ := fun _ _ _ ↦ ⟨∅, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := by
    classical
    intro U V hU hV x hx hb
    obtain ⟨S, hS⟩ := hU x hx.1 hb
    obtain ⟨T, hT⟩ := hV x hx.2 hb
    exact ⟨S ∪ T, fun w hw ↦ ⟨hS w fun c hc ↦ hw c (Finset.mem_union_left _ hc),
      hT w fun c hc ↦ hw c (Finset.mem_union_right _ hc)⟩⟩
  isOpen_sUnion := by
    intro 𝒰 h𝒰 x hx hb
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨T, hT⟩ := h𝒰 U hU x hxU hb
    exact ⟨T, fun w hw ↦ ⟨U, hU, hT w hw⟩⟩

private theorem isOpen_iff {U : Set (Space n)} : IsOpen U ↔ ∀ x ∈ U, x ∈ base n →
    ∃ T : Finset (Coord Ω), ∀ w : Space n, (∀ c ∈ T, w c = x c) → w ∈ U := Iff.rfl

private theorem isOpen_of_coord (c : Coord Ω) (S : Set (Value Ω)) :
    IsOpen {w : Space n | w c ∈ S} :=
  isOpen_iff.mpr fun x hx _ ↦ ⟨{c}, fun w hw ↦ by
    change w c ∈ S
    rw [hw c (Finset.mem_singleton_self c)]
    exact hx⟩

private theorem isOpen_of_disjoint {U : Set (Space n)} (hU : ∀ x ∈ U, x ∉ base n) : IsOpen U :=
  isOpen_iff.mpr fun x hx hb ↦ (hU x hx hb).elim

private instance : T1Space (Space n) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp (isOpen_iff.mpr fun y hy _ ↦ ?_)⟩
  obtain ⟨c, hc⟩ := Function.ne_iff.mp (show y ≠ x from hy)
  refine ⟨{c}, fun w hw he ↦ hc ?_⟩
  rw [← hw c (Finset.mem_singleton_self c), show w = x from he]

private theorem continuous_pt (α : Ω) : Continuous (pt n α) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_iff_mem_nhds.mpr fun u hu ↦ ?_
  obtain ⟨T, hT⟩ := isOpen_iff.mp hU _ hu (pt_mem_base α u)
  have : ∀ᶠ v in 𝓝 u, ∀ c ∈ T, val n c α v = val n c α u :=
    (Filter.eventually_all_finset _).mpr fun c _ ↦
      (IsLocallyConstant.iff_eventually_eq _).mp (isLocallyConstant_val n c α) u
  filter_upwards [this] with v hv using hT _ hv

open Classical in
/-- The coordinate that singles out the Cantor set with index `α`. -/
private noncomputable def single (α : Ω) : Coord Ω := .inl fun β ↦ if β = α then ⊤ else ⊥

private theorem val_single {α β : Ω} {u : Cantor} :
    val n (single α) β u = some none ↔ β = α := by
  rw [single, val_inl_eq]
  split_ifs with h
  · exact iff_of_true trivial h
  · exact iff_of_false id h

private theorem pt_inj {α β : Ω} {u v : Cantor} (h : pt n α u = pt n β v) : α = β ∧ u = v := by
  refine ⟨(val_single.mp ((congrFun h (single α)).symm.trans (val_single.mpr rfl))).symm, ?_⟩
  funext p
  let C : Clopens Cantor := ⟨{w | w p = true}, (isClopen_discrete {true}).preimage
    (continuous_apply p)⟩
  have h1 := congrFun h (.inl fun _ ↦ C)
  have h2 : u ∈ C ↔ v ∈ C := by
    rw [← val_inl_eq (n := n) (s := fun _ ↦ C) (α := α),
      ← val_inl_eq (n := n) (s := fun _ ↦ C) (α := β)]
    exact Eq.congr h1 rfl
  exact Bool.eq_iff_iff.mpr h2

private theorem isCompact_fibre (α : Ω) : IsCompact (fibre n α) :=
  isCompact_range (continuous_pt α)

private theorem isDiscreteFamily_fibre : IsDiscreteFamily (fibre n) := by
  intro x
  by_cases hx : x ∈ base n
  · obtain ⟨α, u, rfl⟩ := mem_iUnion.mp hx
    have key i (h : ({w : Space n | w (single α) ∈ ({some none} : Set (Value Ω))} ∩
        fibre n i).Nonempty) : i = α := by
      obtain ⟨_, hw, v, rfl⟩ := h
      exact val_single.mp hw
    exact ⟨_, isOpen_of_coord (single α) {some none}, val_single.mpr rfl,
      fun i j hi hj ↦ (key i hi).trans (key j hj).symm⟩
  · refine ⟨{x}, isOpen_of_disjoint fun y hy ↦ hy ▸ hx, rfl, fun i j hi _ ↦ ?_⟩
    obtain ⟨w, rfl, hw⟩ := hi
    exact (hx (mem_iUnion.mpr ⟨i, hw⟩)).elim

private instance : NormalSpace (Space n) := by
  refine ⟨fun A B hA hB hAB ↦ ?_⟩
  have hex α : ∃ C : Set Cantor, IsClopen C ∧ pt n α ⁻¹' A ⊆ C ∧ C ⊆ (pt n α ⁻¹' B)ᶜ :=
    exists_clopen_of_closed_subset_open (hA.preimage (continuous_pt α))
      (hB.preimage (continuous_pt α)).isOpen_compl fun u hu hu' ↦ disjoint_left.mp hAB hu hu'
  choose C hC hAC hCB using hex
  let c : Coord Ω := .inl fun α ↦ ⟨C α, hC α⟩
  refine ⟨{w | w c ∈ ({some none} : Set (Value Ω))} \ B ∪ A \ base n,
    {w | w c ∈ ({some none}ᶜ : Set (Value Ω))} \ A ∪ B \ base n,
    ((isOpen_of_coord _ _).sdiff hB).union (isOpen_of_disjoint fun _ h ↦ h.2),
    ((isOpen_of_coord _ _).sdiff hA).union (isOpen_of_disjoint fun _ h ↦ h.2), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hb : x ∈ base n
    · obtain ⟨α, u, rfl⟩ := mem_iUnion.mp hb
      exact .inl ⟨val_inl_eq.mpr (hAC α hx), disjoint_left.mp hAB hx⟩
    · exact .inr ⟨hx, hb⟩
  · intro x hx
    by_cases hb : x ∈ base n
    · obtain ⟨α, u, rfl⟩ := mem_iUnion.mp hb
      exact .inl ⟨fun h ↦ hCB α (val_inl_eq.mp h) hx, disjoint_right.mp hAB hx⟩
    · exact .inr ⟨hx, hb⟩
  · rw [disjoint_left]
    rintro x (⟨h1, h2⟩ | ⟨h1, h2⟩) (⟨h3, h4⟩ | ⟨h3, h4⟩)
    exacts [h3 h1, h2 h3, h4 h1, disjoint_left.mp hAB h1 h3]

private theorem isCollectionwiseHausdorff : IsCollectionwiseHausdorff (Space n) := by
  classical
  intro D hD hd
  have hfin α : (pt n α ⁻¹' D).Finite := by
    refine ((hD.preimage (continuous_pt α)).isCompact).finite (hd.preimage
      (continuous_pt α).continuousOn fun u v h ↦ (pt_inj h).2)
  let Y : Ω → Finset Cantor := fun α ↦ (hfin α).toFinset
  have hsub (S : Set (Space n)) (hS : S ⊆ D) : IsClosed S :=
    FirstCountableCwh.isClosed_of_subset_of_isDiscrete hD hd hS
  refine ⟨fun d ↦ if d.val ∈ base n then
    {w | w (.inr Y) ∈ ({d.val (.inr Y)} : Set (Value Ω))} \ (D \ {d.val}) else {d.val},
    fun d ↦ ?_, fun d d' hne ↦ ?_⟩
  · dsimp only
    split_ifs with h
    · exact ⟨(isOpen_of_coord _ _).sdiff (hsub _ sdiff_subset), rfl, fun h ↦ h.2 rfl⟩
    · exact ⟨isOpen_of_disjoint fun y hy ↦ hy ▸ h, rfl⟩
  · have hv : d.val ≠ d'.val := Subtype.val_injective.ne hne
    refine disjoint_left.mpr fun w hw hw' ↦ ?_
    dsimp only at hw hw'
    split_ifs at hw hw' with h h' h'
    · obtain ⟨α, u, hu⟩ := mem_iUnion.mp h
      obtain ⟨β, v, hv'⟩ := mem_iUnion.mp h'
      have h1 : d.val (.inr Y) = some (some (α, u)) := by
        rw [← hu]
        exact val_inr_of_mem ((hfin α).mem_toFinset.mpr
          (show pt n α u ∈ D from hu ▸ d.property))
      have h2 : d'.val (.inr Y) = some (some (β, v)) := by
        rw [← hv']
        exact val_inr_of_mem ((hfin β).mem_toFinset.mpr
          (show pt n β v ∈ D from hv' ▸ d'.property))
      have h3 : d.val (.inr Y) = d'.val (.inr Y) :=
        (show w (.inr Y) = _ from hw.1).symm.trans hw'.1
      rw [h1, h2] at h3
      simp only [Option.some.injEq, Prod.mk_inj] at h3
      exact hv (by rw [← hu, ← hv', h3.1, h3.2])
    · exact hw.2 ⟨hw' ▸ d'.property, fun h ↦ hv (h.symm.trans hw')⟩
    · exact hw'.2 ⟨hw ▸ d.property, fun h ↦ hv (hw.symm.trans h)⟩
    · exact hv (hw.symm.trans hw')

private theorem not_separated
    (hn : ∀ S : Set (Ω → Finset Cantor), S.Countable → ∀ Q : Set Ω, Q.Countable →
      ∃ α ∉ Q, InjOn (fun Y ↦ n Y α) S) :
    ¬ ∃ U : Ω → Set (Space n), (∀ α, IsOpen (U α) ∧ fibre n α ⊆ U α) ∧
      Pairwise fun α β ↦ Disjoint (U α) (U β) := by
  classical
  rintro ⟨U, hU, hd⟩
  have hT α : ∃ T : Finset (Coord Ω), ∀ u, ∀ w : Space n, (∀ c ∈ T, w c = val n c α u) →
      w ∈ U α := by
    choose T hT using fun u ↦ isOpen_iff.mp (hU α).1 (pt n α u) ((hU α).2 ⟨u, rfl⟩)
      (pt_mem_base α u)
    obtain ⟨t, -, ht⟩ := isCompact_univ.elim_nhds_subcover
      (fun u ↦ {v | ∀ c ∈ T u, val n c α v = val n c α u}) fun u _ ↦
        (Filter.eventually_all_finset _).mpr fun c _ ↦
          (IsLocallyConstant.iff_eventually_eq _).mp (isLocallyConstant_val n c α) u
    refine ⟨t.biUnion T, fun u w hw ↦ ?_⟩
    obtain ⟨v, hv, huv⟩ := mem_iUnion₂.mp (ht (mem_univ u))
    exact hT v w fun c hc ↦ (hw c (Finset.mem_biUnion.mpr ⟨v, hv, hc⟩)).trans (huv c hc)
  choose T hT using hT
  obtain ⟨α₀, -⟩ := hn ∅ countable_empty ∅ countable_empty
  let good (R R' : Finset (Coord Ω)) (β : Ω) : Prop :=
    ∃ u, ∀ c ∈ R, val n c β u = if c ∈ R' then some none else none
  obtain ⟨Q, hQ, hcl⟩ := exists_closed T fun R R' ↦
    if h : ∃ β, good R R' β then h.choose else α₀
  let J : Set (Coord Ω) := ⋃ β ∈ Q, (T β : Set (Coord Ω))
  have hJ : J.Countable := hQ.biUnion fun β _ ↦ (T β).countable_toSet
  obtain ⟨α, hαQ, hα⟩ := hn (Sum.inr ⁻¹' J) (hJ.preimage Sum.inr_injective) Q hQ
  -- A point of the Cantor set outside all the windows.
  have hu : ∃ u : Cantor, ∀ Y, Sum.inr Y ∈ J → val n (.inr Y) α u = none := by
    let e Y := (exists_window (Y α) (n Y α)).choose_spec.choose
    have he (Y : Ω → Finset Cantor) := (exists_window (Y α) (n Y α)).choose_spec.choose_spec
    refine ⟨fun p ↦ if h : ∃ q : (Ω → Finset Cantor) × Cantor, Sum.inr q.1 ∈ J ∧ q.2 ∈ q.1 α ∧
      p = (n q.1 α, e q.1 q.2) then !(h.choose.2 p) else true, fun Y hY ↦ ?_⟩
    rw [val, dite_eq_right_iff]
    rintro ⟨v, hv, h⟩
    have h1 := h _ ((he Y).1 v hv)
    have h2 : ∃ q : (Ω → Finset Cantor) × Cantor, Sum.inr q.1 ∈ J ∧ q.2 ∈ q.1 α ∧
      (n Y α, e Y v) = (n q.1 α, e q.1 q.2) := ⟨(Y, v), hY, hv, rfl⟩
    obtain ⟨h3, h4, h5⟩ := h2.choose_spec
    obtain ⟨h6, h7⟩ := Prod.mk_inj.mp h5
    have h8 : Y = h2.choose.1 := hα hY h3 h6
    have h9 : v = h2.choose.2 := by
      rw [← h8] at h4
      refine (he Y).2.1 hv h4 (h7.trans ?_)
      rw [← h8]
    change (if h : ∃ q : (Ω → Finset Cantor) × Cantor, Sum.inr q.1 ∈ J ∧ q.2 ∈ q.1 α ∧
      (n Y α, e Y v) = (n q.1 α, e q.1 q.2) then !(h.choose.2 (n Y α, e Y v)) else true) =
        v (n Y α, e Y v) at h1
    rw [dite_eq_left h2, ← h9] at h1
    simp at h1
  obtain ⟨u, hu⟩ := hu
  let R := (T α).filter (· ∈ J)
  let R' := R.filter fun c ↦ val n c α u = some none
  have hgood : good R R' α := by
    refine ⟨u, fun c hc ↦ ?_⟩
    have hcJ := (Finset.mem_filter.mp hc).2
    split_ifs with h
    · exact (Finset.mem_filter.mp h).2
    · have h' : val n c α u ≠ some none := fun h' ↦ h (Finset.mem_filter.mpr ⟨hc, h'⟩)
      cases c with
      | inl s => rw [val, ite_eq_right fun hs ↦ h' (val_inl_eq.mpr hs)]
      | inr Y => exact hu Y hcJ
  have hex : ∃ β, good R R' β := ⟨α, hgood⟩
  have hβ := hcl R R' (fun c hc ↦ (Finset.mem_filter.mp hc).2) (Finset.filter_subset _ _)
  rw [dite_eq_left hex] at hβ
  obtain ⟨u', hu'⟩ := hex.choose_spec
  obtain ⟨v, hv⟩ := hgood
  have hne : α ≠ hex.choose := fun h ↦ hαQ (h ▸ hβ)
  refine disjoint_left.mp (hd hne)
    (hT α v (fun c ↦ if c ∈ T α then val n c α v else val n c hex.choose u') fun c hc ↦
      ite_eq_left hc) (hT _ u' _ fun c hc ↦ ?_)
  by_cases h : c ∈ T α
  · have hR : c ∈ R := Finset.mem_filter.mpr ⟨h, mem_biUnion hβ hc⟩
    rw [ite_eq_left h, hv c hR, hu' c hR]
  · rw [ite_eq_right h]

/-- Under the continuum hypothesis there is a normal collectionwise Hausdorff space with an
unseparated discrete family of `ℵ₁` compact sets. -/
public theorem op4079_of_ch (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Opit1SetTheoretic.WatsonNormalCwhNotCwnAlephOneCompact := by
  have h1 : #TopologyByExample.OmegaOne = ℵ₁ := by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  have h2 : #(Finset Cantor) ≤ 𝔠 := by
    rw [mk_finset_of_infinite]
    simp
  obtain ⟨n, hn⟩ := exists_index h h1 h2
  exact ⟨Space n, inferInstance, inferInstance, inferInstance, isCollectionwiseHausdorff,
    fibre n, isCompact_fibre, isDiscreteFamily_fibre, not_separated hn⟩

end TopologyByExample.OpenProblems.Resolved.CompactFamily
