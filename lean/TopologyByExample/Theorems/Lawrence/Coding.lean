/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NovakRecursion
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The coding lemma and its two instances

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality in
the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It formalises the coding step: a family `P` of subsets of a set `Ω` in which
every member has at least `κ` members of `P` inside it, and with at most `κ` codes `K`, carries a
map `B : Set Ω → K` that realises every code inside every member (`exists_coding`).

The two instances use `Ω := OmegaOne` and codes `Idx → ℕ`, where `Idx := Ω ⊕ (Ω × Ω)`, with
`κ = 2 ^ ℵ₁`:

* `Puncountable`, the uncountable subsets: `pigeonhole_uncountable` and `coding_uncountable`, in
  ZFC;
* `Pinfinite`, the countably infinite subsets: `pigeonhole_infinite`, and `coding_infinite` under
  the hypothesis `2 ^ ℵ₁ = 𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.Lawrence

open TopologyByExample.NovakRecursion

/-- The index type of the coordinates of the box product. -/
abbrev Idx : Type := OmegaOne ⊕ (OmegaOne × OmegaOne)

/-- The uncountable subsets of `OmegaOne`. -/
def Puncountable : Set (Set OmegaOne) := {w | ¬ w.Countable}

/-- The countably infinite subsets of `OmegaOne`. -/
def Pinfinite : Set (Set OmegaOne) := {w | w.Countable ∧ w.Infinite}

/-- **Coding lemma.** If `P` and the set of codes both have at most `κ` elements and every member
of `P` contains at least `κ` members of `P`, there is a map `B` such that every code is the value
of `B` at some member of `P` inside any given member of `P`. -/
theorem exists_coding {X K : Type} [Inhabited K] (κ : Cardinal) (hκ : ℵ₀ ≤ κ)
    (P : Set (Set X)) (hP : #P ≤ κ) (hK : #K ≤ κ)
    (hbig : ∀ w ∈ P, κ ≤ #{v | v ∈ P ∧ v ⊆ w}) :
    ∃ B : Set X → K, ∀ w ∈ P, ∀ k : K, ∃ v ∈ P, v ⊆ w ∧ B v = k := by
  classical
  rcases isEmpty_or_nonempty P with hE | hN
  · exact ⟨fun _ ↦ default, fun w hw ↦ (hE.false ⟨w, hw⟩).elim⟩
  have hle : #(P × K) ≤ #(Index κ) := by
    rw [mk_ord_toType, mk_prod, lift_id, lift_id]
    exact mul_le_of_le hκ hP hK
  obtain ⟨g, hg⟩ := Cardinal.le_def _ _ |>.1 hle
  have : Nonempty (P × K) := ⟨(hN.some, default)⟩
  let q : Index κ → P × K := Function.invFun g
  have hq : Function.Surjective q := Function.invFun_surjective hg
  let C : Index κ → Set (Set X) := fun a ↦ {v | v ∈ P ∧ v ⊆ (q a).1.val}
  have hC : ∀ a, κ ≤ #(C a) := fun a ↦ hbig _ (q a).1.property
  let p := points κ hκ id C hC
  have hp : ∀ a, p a ∈ C a := fun a ↦ (points_spec κ hκ id C hC a).1
  have hpi : Function.Injective p := points_injective κ hκ id C hC
  refine ⟨fun v ↦ if h : ∃ a, p a = v then (q h.choose).2 else default, ?_⟩
  intro w hw k
  obtain ⟨a, ha⟩ := hq (⟨w, hw⟩, k)
  refine ⟨p a, (hp a).1, ?_, ?_⟩
  · have := (hp a).2
    rwa [ha] at this
  · have h : ∃ b, p b = p a := ⟨a, rfl⟩
    change (if h : ∃ b, p b = p a then (q h.choose).2 else default) = k
    rw [dite_eq_left_of_eq_true (eq_true h), hpi h.choose_spec, ha]

/-- Splitting an infinite set into two disjoint halves of the same cardinality. -/
theorem exists_split {X : Type} (w : Set X) (h : ℵ₀ ≤ #w) :
    ∃ w₀ w₁ : Set X, w₀ ⊆ w ∧ w₁ ⊆ w ∧ Disjoint w₀ w₁ ∧ #w₀ = #w ∧ #w₁ = #w := by
  have e : #(w ⊕ w) = #w := by
    rw [mk_sum, lift_id, add_eq_self h]
  obtain ⟨e⟩ := Cardinal.eq.1 e
  let f₀ : w → X := fun x ↦ (e (Sum.inl x) : X)
  let f₁ : w → X := fun x ↦ (e (Sum.inr x) : X)
  have i₀ : Function.Injective f₀ := fun x y hxy ↦
    Sum.inl_injective (e.injective (Subtype.ext hxy))
  have i₁ : Function.Injective f₁ := fun x y hxy ↦
    Sum.inr_injective (e.injective (Subtype.ext hxy))
  refine ⟨range f₀, range f₁, ?_, ?_, ?_, mk_range_eq f₀ i₀, mk_range_eq f₁ i₁⟩
  · rintro _ ⟨x, rfl⟩
    exact (e (Sum.inl x)).property
  · rintro _ ⟨x, rfl⟩
    exact (e (Sum.inr x)).property
  · rw [Set.disjoint_left]
    rintro _ ⟨x, rfl⟩ ⟨y, hy⟩
    exact Sum.inr_ne_inl (e.injective (Subtype.ext hy))

/-- If `w₀ ∪ Z` is in `P` for every `Z ⊆ w₁`, with `w₀`, `w₁ ⊆ w` disjoint, then `P` has at least
`2 ^ #w₁` members inside `w`. -/
theorem power_le_card_of_split {X : Type} (P : Set (Set X)) (w w₀ w₁ : Set X) (h₀ : w₀ ⊆ w)
    (h₁ : w₁ ⊆ w) (hd : Disjoint w₀ w₁) (hZ : ∀ Z ⊆ w₁, w₀ ∪ Z ∈ P) :
    2 ^ #w₁ ≤ #{v | v ∈ P ∧ v ⊆ w} := by
  let F : Set w₁ → {v | v ∈ P ∧ v ⊆ w} := fun Z ↦
    ⟨w₀ ∪ Subtype.val '' Z, hZ _ (by rintro _ ⟨x, -, rfl⟩; exact x.property),
      union_subset h₀ (by rintro _ ⟨x, -, rfl⟩; exact h₁ x.property)⟩
  have hF : Function.Injective F := by
    intro Z Z' hZZ
    have hv : w₀ ∪ Subtype.val '' Z = w₀ ∪ Subtype.val '' Z' := congrArg Subtype.val hZZ
    have key : ∀ A B : Set w₁, w₀ ∪ Subtype.val '' A = w₀ ∪ Subtype.val '' B → A ⊆ B := by
      intro A B hAB x hx
      have hm : (x : X) ∈ w₀ ∪ Subtype.val '' B := hAB ▸ Or.inr ⟨x, hx, rfl⟩
      rcases hm with hm | ⟨y, hy, hyx⟩
      · exact (Set.disjoint_left.1 hd hm x.property).elim
      · rwa [← Subtype.ext hyx]
    exact (key _ _ hv).antisymm (key _ _ hv.symm)
  have := mk_le_of_injective hF
  rwa [mk_set] at this

/-- The cardinality of `OmegaOne` is `ℵ₁`. -/
theorem mk_omegaOne : #OmegaOne = Cardinal.aleph 1 := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [mk_toType, Ordinal.card_omega]

/-- The index type has cardinality `ℵ₁`. -/
theorem mk_idx : #Idx = Cardinal.aleph 1 := by
  rw [mk_sum, mk_prod, lift_id, lift_id, mk_omegaOne,
    mul_eq_self (aleph0_le_aleph 1), add_eq_self (aleph0_le_aleph 1)]

/-- The family of codes has at most `2 ^ ℵ₁` elements. -/
theorem mk_code_le : #(Idx → ℕ) ≤ 2 ^ Cardinal.aleph 1 := by
  rw [mk_arrow, lift_id, lift_id, mk_idx, mk_nat]
  calc ℵ₀ ^ Cardinal.aleph 1 ≤ (2 ^ ℵ₀) ^ Cardinal.aleph 1 :=
        power_le_power_right (Cardinal.cantor ℵ₀).le
    _ = 2 ^ Cardinal.aleph 1 := by
        rw [← power_mul, mul_eq_right (aleph0_le_aleph 1) (aleph0_le_aleph 1) aleph0_ne_zero]

/-- Every family of subsets of `OmegaOne` has at most `2 ^ ℵ₁` members. -/
theorem mk_family_le (P : Set (Set OmegaOne)) : #P ≤ 2 ^ Cardinal.aleph 1 := by
  have := mk_set_le P
  rwa [mk_set, mk_omegaOne] at this

/-- **(Pig), uncountable instance.** For every `e : ω₁ → ℕ` some `{β | e β ≤ m}` contains an
uncountable set. -/
theorem pigeonhole_uncountable (e : OmegaOne → ℕ) :
    ∃ m : ℕ, ∃ w ∈ Puncountable, w ⊆ {β | e β ≤ m} := by
  by_contra hcon
  push Not at hcon
  have hc : ∀ m : ℕ, {β | e β = m}.Countable := fun m ↦ by
    by_contra hm
    exact hcon m _ hm fun β hβ ↦ (le_of_eq hβ)
  have : (Set.univ : Set OmegaOne).Countable := by
    have hu : (Set.univ : Set OmegaOne) = ⋃ m : ℕ, {β | e β = m} := by
      ext β
      simp
    rw [hu]
    exact Set.countable_iUnion hc
  exact not_countable_univ this

/-- **(Pig), `Σ` instance.** For every `e : ω₁ → ℕ` some `{β | e β ≤ m}` contains a countably
infinite set. -/
theorem pigeonhole_infinite (e : OmegaOne → ℕ) :
    ∃ m : ℕ, ∃ w ∈ Pinfinite, w ⊆ {β | e β ≤ m} := by
  obtain ⟨m, w, hw, hsub⟩ := pigeonhole_uncountable e
  have h1 : ℵ₀ ≤ #w := by
    have : ¬ #w ≤ ℵ₀ := fun h ↦ hw (Set.countable_coe_iff.1 (mk_le_aleph0_iff.1 h))
    exact (not_le.1 this).le
  obtain ⟨p, hpw, hp⟩ := Cardinal.le_mk_iff_exists_subset.1 h1
  refine ⟨m, p, ⟨?_, ?_⟩, hpw.trans hsub⟩
  · exact Set.countable_coe_iff.1 (mk_le_aleph0_iff.1 hp.le)
  · exact Set.infinite_coe_iff.1 (Cardinal.infinite_iff.2 hp.ge)

/-- The cardinal `2 ^ ℵ₁` is infinite. -/
theorem aleph0_le_two_power : ℵ₀ ≤ 2 ^ Cardinal.aleph 1 :=
  (aleph0_le_aleph 1).trans (Cardinal.cantor _).le

/-- **(Code), uncountable instance**, in ZFC. -/
theorem coding_uncountable :
    ∃ B : Set OmegaOne → (Idx → ℕ), ∀ w ∈ Puncountable, ∀ k : Idx → ℕ,
      ∃ v ∈ Puncountable, v ⊆ w ∧ B v = k := by
  refine exists_coding (2 ^ Cardinal.aleph 1) aleph0_le_two_power Puncountable
    (mk_family_le _) mk_code_le ?_
  intro w hw
  have hlt : ℵ₀ < #w := by
    by_contra h
    exact hw (Set.countable_coe_iff.1 (mk_le_aleph0_iff.1 (not_lt.1 h)))
  have hw1 : Cardinal.aleph 1 ≤ #w := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt hlt
  obtain ⟨w₀, w₁, h₀, h₁, hd, c₀, c₁⟩ := exists_split w hlt.le
  have hw₀ : ¬ w₀.Countable := fun hc ↦ by
    have := mk_le_aleph0_iff.2 hc.to_subtype
    rw [c₀] at this
    exact not_lt.2 this hlt
  have := power_le_card_of_split Puncountable w w₀ w₁ h₀ h₁ hd fun Z _ hc ↦
    hw₀ (hc.mono subset_union_left)
  rw [c₁] at this
  exact (power_le_power_left two_ne_zero hw1).trans this

/-- **(Code), `Σ` instance**, assuming `2 ^ ℵ₁ = 𝔠`. -/
theorem coding_infinite (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ∃ B : Set OmegaOne → (Idx → ℕ), ∀ w ∈ Pinfinite, ∀ k : Idx → ℕ,
      ∃ v ∈ Pinfinite, v ⊆ w ∧ B v = k := by
  refine exists_coding (2 ^ Cardinal.aleph 1) aleph0_le_two_power Pinfinite
    (mk_family_le _) mk_code_le ?_
  intro w ⟨hwc, hwi⟩
  have h1 : ℵ₀ ≤ #w := Cardinal.infinite_iff.1 (Set.infinite_coe_iff.2 hwi)
  have h2 : #w ≤ ℵ₀ := mk_le_aleph0_iff.2 hwc.to_subtype
  obtain ⟨w₀, w₁, h₀, h₁, hd, c₀, c₁⟩ := exists_split w h1
  have hw₀ : w₀.Infinite := Set.infinite_coe_iff.1 (Cardinal.infinite_iff.2 (c₀ ▸ h1))
  have := power_le_card_of_split Pinfinite w w₀ w₁ h₀ h₁ hd fun Z hZ ↦
    ⟨(hwc.mono (union_subset h₀ (hZ.trans h₁))), hw₀.mono subset_union_left⟩
  rw [c₁, le_antisymm h2 h1, two_power_aleph0, ← h] at this
  exact this

end TopologyByExample.Lawrence
