/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Order.ConditionallyCompleteLattice.Finset
public import Mathlib.Order.OrderIsoNat
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.SetTheory.Ordinal.Arithmetic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.BoxProduct.Bundle01
public import TopologyByExample.Theorems.General.Bundle02

/-!
# `TopologyByExample.Theorems.Lawrence.Bundle01`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.Lawrence.Coding
section _Consolidated_001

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

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.Lawrence.Regressive
section _Consolidated_002

/-!
# Gap-preserving regressive functions on the limit ordinals

This file formalises Part A of the reorganisation of Lawrence's argument that the box product of
`ω₁` copies of `ω + 1` is not normal (L. B. Lawrence, *Failure of normality in the box product of
uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203). Part A consists of the
purely ordinal-combinatorial lemmas about the gap-preserving regressive functions `r` that code
the nodes and maximal branches of Lawrence's tree.

For an ordinal `γ`, `Lim γ` is the set of limit ordinals below `γ` (in Mathlib's sense, so `0` is
not a limit; an ordinal that is not a limit is called *isolated*), and `fib r γ β` is the set of
`ε ∈ Lim γ` with `r ε = β`.

* `Regressive γ r`: `γ` is a limit; on `Lim γ`, `r ε < ε` and `r ε` is isolated; and `r` is
  *gap preserving*: for `δ < ε` in `Lim γ`, `r ε ≤ r δ` or `δ < r ε`.
* `Precode γ r`: moreover every proper restriction has finite fibres. `IsNode γ r`: moreover all
  fibres `fib r γ β` are finite. `IsEnd γ r`: a precode with an infinite fibre.
* `tau γ r`, `sigma r γ`, `Delta r γ n`: for a node, `tau γ r` is the range of the strictly
  increasing sequence `sigma r γ` (`range_sigma`), which is cofinal in `γ`.
* `idx r ε`: the index `n` with `sigma r ε n = r ε`, for `ε ∈ Lim γ` of a precode.

The main statements are `finite_image_antitoneSet` and `finite_antitoneSet` (A1);
`sigma_mem_tau`, `strictMono_sigma`, `notMem_tau_of_lt_of_lt`, `iSup_sigma`, `range_sigma` and
`mem_Delta_of_mem_tau` (A2); `Regressive.mem_tau` and `Precode.sigma_idx` (A3); `IsNode.succ` and
`IsNode.idx_succFun` (A4); and `IsEnd.existsUnique`, `Precode.exists_mem_fib_gt`,
`Precode.le_of_infinite`, `Precode.lt_of_notMem_fib`, `Precode.mem_Delta_idx`,
`Precode.exists_le_ncard` and `Precode.ne_of_mem_fib_le` (A5).

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal

/-! ### Limits below an ordinal and fibres -/

/-- The limit ordinals below `γ` (`0` is not a limit). -/
def Lim (γ : Ordinal.{0}) : Set Ordinal.{0} := {ε | IsSuccLimit ε ∧ ε < γ}

/-- The fibre of `r` over `β` among the limits below `γ`. -/
def fib (r : Ordinal.{0} → Ordinal.{0}) (γ β : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | r ε = β}

/-- All fibres of `r` among the limits below `γ` are finite. -/
def FiniteFibres (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ β, (fib r γ β).Finite

variable {γ γ' ε δ β : Ordinal.{0}} {r r' : Ordinal.{0} → Ordinal.{0}}

/-- Membership in `Lim γ`. -/
theorem mem_Lim : ε ∈ Lim γ ↔ IsSuccLimit ε ∧ ε < γ := Iff.rfl

/-- Membership in a fibre. -/
theorem mem_fib : ε ∈ fib r γ β ↔ ε ∈ Lim γ ∧ r ε = β := Iff.rfl

/-- `Lim` is monotone. -/
theorem Lim_mono (h : γ ≤ γ') : Lim γ ⊆ Lim γ' := fun _ hε => ⟨hε.1, hε.2.trans_le h⟩

/-- `fib` is monotone in the bound. -/
theorem fib_mono (h : γ ≤ γ') : fib r γ β ⊆ fib r γ' β := fun _ hε => ⟨Lim_mono h hε.1, hε.2⟩

/-- A fibre consists of limits below `γ`. -/
theorem fib_subset_Lim : fib r γ β ⊆ Lim γ := fun _ hε => hε.1

/-- Restricting a fibre to the limits below a smaller bound. -/
theorem fib_inter_Lim (h : γ' ≤ γ) : fib r γ β ∩ Lim γ' = fib r γ' β := by
  ext ε
  exact ⟨fun hε => ⟨hε.2, hε.1.2⟩, fun hε => ⟨fib_mono h hε, hε.1⟩⟩

/-- Fibres depend only on the values of `r` on `Lim γ`. -/
theorem fib_congr (h : EqOn r r' (Lim γ)) : fib r γ β = fib r' γ β := by
  ext ε
  exact ⟨fun hε => ⟨hε.1, (h hε.1).symm.trans hε.2⟩, fun hε => ⟨hε.1, (h hε.1).trans hε.2⟩⟩

/-- Finiteness of fibres passes to smaller bounds. -/
theorem FiniteFibres.mono (hf : FiniteFibres γ r) (h : γ' ≤ γ) : FiniteFibres γ' r :=
  fun β => (hf β).subset (fib_mono h)

/-- `FiniteFibres` depends only on the values on `Lim γ`. -/
theorem FiniteFibres.congr (hf : FiniteFibres γ r) (h : EqOn r r' (Lim γ)) :
    FiniteFibres γ r' := fun β => fib_congr h ▸ hf β

/-- There are no limits below `ω`. -/
theorem Lim_omega0 : Lim ω = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => (Ordinal.omega0_le_of_isSuccLimit hε.1).not_gt hε.2

/-- A limit `ε` lies above `δ + ω` when `δ < ε`. -/
theorem add_omega0_le_of_lt (hε : IsSuccLimit ε) (h : δ < ε) : δ + ω ≤ ε := by
  rw [← Ordinal.add_sub_cancel_of_le h.le] at hε ⊢
  rcases Ordinal.isSuccLimit_add_iff.1 hε with hd | ⟨hd, -⟩
  · exact add_le_add_right (Ordinal.omega0_le_of_isSuccLimit hd) δ
  · have : ε = δ := by rw [← Ordinal.add_sub_cancel_of_le h.le, hd, add_zero]
    exact absurd h (this ▸ lt_irrefl δ)

/-- The limits below `γ + ω` are `γ` (if it is a limit) and the limits below `γ`. -/
theorem Lim_add_omega0 (hγ : IsSuccLimit γ) : Lim (γ + ω) = insert γ (Lim γ) := by
  ext ε
  constructor
  · rintro ⟨hε, hlt⟩
    rcases lt_trichotomy ε γ with h | rfl | h
    · exact Or.inr ⟨hε, h⟩
    · exact Or.inl rfl
    · exact absurd hlt (not_lt.2 (add_omega0_le_of_lt hε h))
  · rintro (rfl | hε)
    · exact ⟨hγ, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
    · exact Lim_mono (le_self_add) hε

/-! ### Blocks -/

/-- The block `ω * (β / ω)` of `β`: the greatest limit or `0` that is at most `β`. -/
noncomputable def block (β : Ordinal.{0}) : Ordinal.{0} := ω * (β / ω)

/-- `β` is its block plus `β % ω`. -/
theorem block_add_mod (β : Ordinal.{0}) : block β + β % ω = β := Ordinal.div_add_mod β ω

/-- The remainder `β % ω` is finite. -/
theorem mod_omega0_lt (β : Ordinal.{0}) : β % ω < ω := Ordinal.mod_lt β Ordinal.omega0_ne_zero

/-- The block of `β` is at most `β`. -/
theorem block_le (β : Ordinal.{0}) : block β ≤ β := Ordinal.mul_div_le β ω

/-- The block of `β` is `0` or a limit. -/
theorem block_eq_zero_or_isSuccLimit (β : Ordinal.{0}) : block β = 0 ∨ IsSuccLimit (block β) := by
  rcases eq_or_ne (β / ω) 0 with h | h
  · left
    simp [block, h]
  · exact Or.inr (Ordinal.isSuccLimit_mul_left Ordinal.isSuccLimit_omega0
      (pos_iff_ne_zero.2 h))

/-- The block of `β < γ` is below `γ`. -/
theorem block_lt (h : β < γ) : block β < γ := (block_le β).trans_lt h

/-! ### A1: antitone values -/

/-- `r` is gap preserving on the limits below `γ`. -/
def GapPreserving (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop :=
  ∀ δ ∈ Lim γ, ∀ ε ∈ Lim γ, δ < ε → r ε ≤ r δ ∨ δ < r ε

/-- The limits `ε ≥ δ` below `γ` with `r ε < δ`. -/
def antitoneSet (r : Ordinal.{0} → Ordinal.{0}) (γ δ : Ordinal.{0}) : Set Ordinal.{0} :=
  {ε ∈ Lim γ | δ ≤ ε ∧ r ε < δ}

/-- An infinite set of ordinals contains a strictly increasing sequence. -/
theorem exists_strictMono_of_infinite {s : Set Ordinal.{0}} (hs : s.Infinite) :
    ∃ f : ℕ → Ordinal.{0}, StrictMono f ∧ ∀ n, f n ∈ s := by
  have := hs.to_subtype
  obtain ⟨f, hf | hf⟩ := Infinite.exists_strictMono_or_strictAnti s
  · exact ⟨fun n => (f n).val, fun _ _ h => hf h, fun n => (f n).property⟩
  · exact (not_strictAnti_of_wellFoundedLT f hf).elim

/-- On `antitoneSet r γ δ`, a gap-preserving `r` is antitone. -/
theorem GapPreserving.antitoneOn (hg : GapPreserving γ r) :
    AntitoneOn r (antitoneSet r γ δ) := by
  intro ε hε ε' hε' h
  rcases h.eq_or_lt with rfl | h
  · exact le_rfl
  rcases hg ε hε.1 ε' hε'.1 h with h' | h'
  · exact h'
  · exact absurd (h'.trans hε'.2.2) (not_lt.2 hε.2.1)

/-- **A1**: a gap-preserving `r` takes only finitely many values below `δ` at limits `ε ≥ δ`. -/
theorem finite_image_antitoneSet (hg : GapPreserving γ r) (δ : Ordinal.{0}) :
    (r '' antitoneSet r γ δ).Finite := by
  by_contra hinf
  obtain ⟨a, ha, haR⟩ := exists_strictMono_of_infinite hinf
  choose e he hre using haR
  refine not_strictAnti_of_wellFoundedLT e fun k l hkl => ?_
  by_contra hle
  rw [not_lt] at hle
  have := hg.antitoneOn (he k) (he l) hle
  rw [hre, hre] at this
  exact (ha hkl).not_ge this

/-- **A1**: if moreover all fibres are finite, then `antitoneSet r γ δ` is finite. -/
theorem finite_antitoneSet (hg : GapPreserving γ r) (hf : FiniteFibres γ r)
    (δ : Ordinal.{0}) : (antitoneSet r γ δ).Finite := by
  refine ((finite_image_antitoneSet hg δ).biUnion fun b _ => hf b).subset fun ε hε => ?_
  exact mem_biUnion (mem_image_of_mem r hε) ⟨hε.1, rfl⟩

/-! ### Regressive functions, precodes, nodes and ends -/

/-- Conditions PC1-PC3: `γ` is a limit, and on `Lim γ`, `r ε < ε`, `r ε` is isolated, and `r` is
gap preserving. -/
structure Regressive (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop where
  /-- `γ` is a limit ordinal. -/
  isSuccLimit : IsSuccLimit γ
  /-- `r` is regressive on `Lim γ`. -/
  lt : ∀ ε ∈ Lim γ, r ε < ε
  /-- The values of `r` on `Lim γ` are isolated. -/
  not_isSuccLimit : ∀ ε ∈ Lim γ, ¬ IsSuccLimit (r ε)
  /-- `r` is gap preserving on `Lim γ`. -/
  gap : GapPreserving γ r

/-- A precode: `Regressive` and every proper restriction has finite fibres (PC4). -/
structure Precode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Regressive γ r where
  /-- PC4: the restriction to each `ε ∈ Lim γ` has finite fibres. -/
  finiteFibres_of_mem : ∀ ε ∈ Lim γ, FiniteFibres ε r

/-- A node: a precode all of whose fibres are finite. -/
structure IsNode (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- All fibres of `r` on `Lim γ` are finite. -/
  finiteFibres : FiniteFibres γ r

/-- An end: a precode with an infinite fibre. -/
structure IsEnd (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Prop
    extends Precode γ r where
  /-- Some fibre of `r` on `Lim γ` is infinite. -/
  exists_infinite : ∃ β, (fib r γ β).Infinite

/-- Gap preservation passes to smaller bounds. -/
theorem GapPreserving.mono (hg : GapPreserving γ r) (h : γ' ≤ γ) : GapPreserving γ' r :=
  fun δ hδ ε hε => hg δ (Lim_mono h hδ) ε (Lim_mono h hε)

/-- Gap preservation depends only on the values on `Lim γ`. -/
theorem GapPreserving.congr (hg : GapPreserving γ r) (h : EqOn r r' (Lim γ)) :
    GapPreserving γ r' := by
  intro δ hδ ε hε hlt
  rw [← h hδ, ← h hε]
  exact hg δ hδ ε hε hlt

/-- Restricting a regressive function to a smaller limit. -/
theorem Regressive.mono (hr : Regressive γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) :
    Regressive γ' r where
  isSuccLimit := hγ'
  lt ε hε := hr.lt ε (Lim_mono h hε)
  not_isSuccLimit ε hε := hr.not_isSuccLimit ε (Lim_mono h hε)
  gap := hr.gap.mono h

/-- The restriction to some `ε ∈ Lim γ`. -/
theorem Regressive.restrict (hr : Regressive γ r) (hε : ε ∈ Lim γ) : Regressive ε r :=
  hr.mono hε.1 hε.2.le

/-- `Regressive` depends only on the values on `Lim γ`. -/
theorem Regressive.congr (hr : Regressive γ r) (h : EqOn r r' (Lim γ)) : Regressive γ r' where
  isSuccLimit := hr.isSuccLimit
  lt ε hε := h hε ▸ hr.lt ε hε
  not_isSuccLimit ε hε := h hε ▸ hr.not_isSuccLimit ε hε
  gap := hr.gap.congr h

/-- A regressive function with finite fibres is a node (PC4 is then automatic). -/
theorem IsNode.of_finiteFibres (hr : Regressive γ r) (hf : FiniteFibres γ r) : IsNode γ r where
  toRegressive := hr
  finiteFibres_of_mem _ hε := hf.mono hε.2.le
  finiteFibres := hf

/-- The restriction of a precode to some `ε ∈ Lim γ` is a node. -/
theorem Precode.restrict (hc : Precode γ r) (hε : ε ∈ Lim γ) : IsNode ε r :=
  IsNode.of_finiteFibres (hc.toRegressive.restrict hε) (hc.finiteFibres_of_mem ε hε)

/-- The restriction of a node to a smaller limit is a node. -/
theorem IsNode.mono (hc : IsNode γ r) (hγ' : IsSuccLimit γ') (h : γ' ≤ γ) : IsNode γ' r :=
  IsNode.of_finiteFibres (hc.toRegressive.mono hγ' h) (hc.finiteFibres.mono h)

/-- `IsNode` depends only on the values on `Lim γ`. -/
theorem IsNode.congr (hc : IsNode γ r) (h : EqOn r r' (Lim γ)) : IsNode γ r' :=
  IsNode.of_finiteFibres (hc.toRegressive.congr h) (hc.finiteFibres.congr h)

/-- Every precode is a node or an end. -/
theorem Precode.isNode_or_isEnd (hc : Precode γ r) : IsNode γ r ∨ IsEnd γ r := by
  by_cases h : ∃ β, (fib r γ β).Infinite
  · exact Or.inr ⟨hc, h⟩
  · exact Or.inl ⟨hc, fun β => Set.not_infinite.1 fun hi => h ⟨β, hi⟩⟩

/-- `ω` with any `r` is a node (there are no limits below `ω`). -/
theorem isNode_omega0 (r : Ordinal.{0} → Ordinal.{0}) : IsNode ω r :=
  IsNode.of_finiteFibres
    { isSuccLimit := Ordinal.isSuccLimit_omega0
      lt := by simp [Lim_omega0]
      not_isSuccLimit := by simp [Lim_omega0]
      gap := by simp [GapPreserving, Lim_omega0] }
    fun β => (finite_empty).subset fun ε hε => by simpa [Lim_omega0] using hε.1

/-- The supremum of a bounded strictly increasing sequence of ordinals is a limit. -/
theorem isSuccLimit_iSup_of_strictMono {f : ℕ → Ordinal.{0}} (hf : StrictMono f)
    (hb : BddAbove (range f)) : IsSuccLimit (⨆ j, f j) := by
  refine Ordinal.isSuccLimit_iff.2 ⟨?_, isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  · exact ((zero_le.trans_lt (hf (Nat.lt_succ_self 0))).trans_le (le_ciSup hb 1)).ne'
  · obtain ⟨j, hj⟩ := (lt_ciSup_iff hb).1 ht
    exact (succ_le_of_lt hj).trans_lt ((hf (Nat.lt_succ_self j)).trans_le (le_ciSup hb (j + 1)))

/-! ### A2: the sets `tau` and the sequences `sigma` -/

/-- `τ`: the isolated `δ < γ` with `δ ≤ r ε` for every `ε ∈ Lim γ` above `δ`. -/
def tau (γ : Ordinal.{0}) (r : Ordinal.{0} → Ordinal.{0}) : Set Ordinal.{0} :=
  {δ | δ < γ ∧ ¬ IsSuccLimit δ ∧ ∀ ε ∈ Lim γ, δ < ε → δ ≤ r ε}

/-- `λ`: the largest element of `{b} ∪ fib r γ b`. -/
noncomputable def lam (r : Ordinal.{0} → Ordinal.{0}) (γ b : Ordinal.{0}) : Ordinal.{0} :=
  sSup (insert b (fib r γ b))

/-- `σ`: `σ 0 = 0` and `σ (j + 1) = λ (σ j) + 1`. -/
noncomputable def sigma (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) : ℕ → Ordinal.{0}
  | 0 => 0
  | n + 1 => lam r γ (sigma r γ n) + 1

/-- `Δ n`: the first `n + 1` values of `σ`. -/
noncomputable def Delta (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Set Ordinal.{0} :=
  sigma r γ '' Iic n

/-- `σ 0 = 0`. -/
@[simp] theorem sigma_zero : sigma r γ 0 = 0 := rfl

/-- The recursion step of `σ`. -/
theorem sigma_succ (n : ℕ) : sigma r γ (n + 1) = lam r γ (sigma r γ n) + 1 := rfl

/-- `τ` depends only on the values on `Lim γ`. -/
theorem tau_congr (h : EqOn r r' (Lim γ)) : tau γ r = tau γ r' := by
  ext δ
  refine and_congr_right fun _ => and_congr_right fun _ => ?_
  exact forall₂_congr fun ε hε => by rw [h hε]

/-- `λ` depends only on the values on `Lim γ`. -/
theorem lam_congr (h : EqOn r r' (Lim γ)) (b : Ordinal.{0}) : lam r γ b = lam r' γ b := by
  rw [lam, lam, fib_congr h]

/-- `σ` depends only on the values on `Lim γ`. -/
theorem sigma_congr (h : EqOn r r' (Lim γ)) : sigma r γ = sigma r' γ := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => rw [sigma_succ, sigma_succ, ih, lam_congr h]

/-- `Δ` depends only on the values on `Lim γ`. -/
theorem Delta_congr (h : EqOn r r' (Lim γ)) (n : ℕ) : Delta r γ n = Delta r' γ n := by
  rw [Delta, Delta, sigma_congr h]

section lam

variable {b : Ordinal.{0}} (hb : (fib r γ b).Finite)
include hb

/-- For a finite fibre, `λ b` is `b` or an element of the fibre over `b`. -/
theorem lam_mem : lam r γ b = b ∨ lam r γ b ∈ fib r γ b :=
  (insert_nonempty b _).csSup_mem (hb.insert b)

/-- `b ≤ λ b` for a finite fibre. -/
theorem le_lam : b ≤ lam r γ b := le_csSup (hb.insert b).bddAbove (mem_insert b _)

/-- Every element of a finite fibre over `b` is at most `λ b`. -/
theorem le_lam_of_mem (h : ε ∈ fib r γ b) : ε ≤ lam r γ b :=
  le_csSup (hb.insert b).bddAbove (mem_insert_of_mem b h)

/-- `λ b < γ` when `b < γ` and the fibre over `b` is finite. -/
theorem lam_lt (h : b < γ) : lam r γ b < γ := by
  rcases lam_mem hb with h' | h'
  · rw [h']
    exact h
  · exact h'.1.2

end lam

/-- `0` is not a limit. -/
theorem not_isSuccLimit_zero : ¬ IsSuccLimit (0 : Ordinal.{0}) := fun h => h.pos.ne' rfl

section A2

variable (hr : Regressive γ r) (hf : FiniteFibres γ r)
include hr

/-- `0 ∈ τ`. -/
theorem zero_mem_tau : (0 : Ordinal.{0}) ∈ tau γ r :=
  ⟨hr.isSuccLimit.pos, not_isSuccLimit_zero, fun _ _ _ => zero_le⟩

include hf

/-- The successor step of **A2(b)**: if `b ∈ τ` then `λ b + 1 ∈ τ`. -/
theorem lam_add_one_mem_tau {b : Ordinal.{0}} (hb : b ∈ tau γ r) : lam r γ b + 1 ∈ tau γ r := by
  refine ⟨hr.isSuccLimit.add_one_lt (lam_lt (hf b) hb.1), not_isSuccLimit_add_one _,
    fun ε hε hlt => ?_⟩
  rw [Order.add_one_le_iff]
  have hlam : lam r γ b < ε := (Order.lt_add_one_iff.2 le_rfl).trans hlt
  have hbε : b < r ε := by
    refine (hb.2.2 ε hε ((le_lam (hf b)).trans_lt hlam)).lt_of_ne fun heq => ?_
    exact (le_lam_of_mem (hf b) ⟨hε, heq.symm⟩).not_gt hlam
  rcases lam_mem (hf b) with h | h
  · rw [h]
    exact hbε
  · rcases hr.gap _ h.1 ε hε hlam with h' | h'
    · rw [h.2] at h'
      exact absurd hbε (not_lt.2 h')
    · exact h'

/-- **A2(b)**: `σ j ∈ τ`. -/
theorem sigma_mem_tau (j : ℕ) : sigma r γ j ∈ tau γ r := by
  induction j with
  | zero => exact zero_mem_tau hr
  | succ j ih => exact lam_add_one_mem_tau hr hf ih

/-- **A2(a)**: `σ j < γ`. -/
theorem sigma_lt (j : ℕ) : sigma r γ j < γ := (sigma_mem_tau hr hf j).1

/-- **A2(a)**: `σ j` is isolated. -/
theorem not_isSuccLimit_sigma (j : ℕ) : ¬ IsSuccLimit (sigma r γ j) :=
  (sigma_mem_tau hr hf j).2.1

omit hr hf in
/-- `λ (σ j) < σ (j + 1)`. -/
theorem lam_sigma_lt_sigma_succ (j : ℕ) : lam r γ (sigma r γ j) < sigma r γ (j + 1) :=
  Order.lt_add_one_iff.2 le_rfl

omit hr in
/-- **A2(c)**: `σ` is strictly increasing. -/
theorem strictMono_sigma : StrictMono (sigma r γ) :=
  strictMono_nat_of_lt_succ fun j =>
    (le_lam (hf _)).trans_lt (lam_sigma_lt_sigma_succ j)

omit hr in
/-- **A2(c)**: `σ` is injective. -/
theorem injective_sigma : Function.Injective (sigma r γ) := (strictMono_sigma hf).injective

omit hr in
/-- **A2(d)**: no element of `τ` lies strictly between `σ j` and `σ (j + 1)`. -/
theorem notMem_tau_of_lt_of_lt {j : ℕ} (h₁ : sigma r γ j < δ) (h₂ : δ < sigma r γ (j + 1)) :
    δ ∉ tau γ r := by
  intro hδ
  rw [sigma_succ, Order.lt_add_one_iff] at h₂
  rcases lam_mem (hf (sigma r γ j)) with h | h
  · exact absurd (h₂.trans h.le) (not_le.2 h₁)
  · rcases h₂.eq_or_lt with rfl | h₂
    · exact hδ.2.1 h.1.1
    · have := hδ.2.2 _ h.1 h₂
      rw [h.2] at this
      exact absurd h₁ (not_lt.2 this)

/-- **A2(e)**: `σ` is cofinal in `γ`. -/
theorem exists_lt_sigma (hδ : δ < γ) : ∃ j, δ < sigma r γ j := by
  by_contra hcon
  push Not at hcon
  have hbdd : BddAbove (range (sigma r γ)) := ⟨δ, forall_mem_range.2 hcon⟩
  have hs := isSuccLimit_iSup_of_strictMono (strictMono_sigma hf) hbdd
  have hsγ : (⨆ j, sigma r γ j) < γ := (ciSup_le hcon).trans_lt hδ
  obtain ⟨j, hj⟩ := (lt_ciSup_iff hbdd).1 (hr.lt _ ⟨hs, hsγ⟩)
  have hjs : sigma r γ j < ⨆ j, sigma r γ j :=
    (strictMono_sigma hf (Nat.lt_succ_self j)).trans_le (le_ciSup hbdd (j + 1))
  exact (not_le.2 hj) ((sigma_mem_tau hr hf j).2.2 _ ⟨hs, hsγ⟩ hjs)

/-- **A2(e)**: the supremum of `σ` is `γ`. -/
theorem iSup_sigma : ⨆ j, sigma r γ j = γ := by
  refine le_antisymm (ciSup_le fun j => (sigma_lt hr hf j).le) (le_of_forall_lt fun δ hδ => ?_)
  obtain ⟨j, hj⟩ := exists_lt_sigma hr hf hδ
  exact hj.trans_le (le_ciSup ⟨γ, forall_mem_range.2 fun j => (sigma_lt hr hf j).le⟩ j)

/-- **A2(f)**: `τ` is the range of `σ`. -/
theorem range_sigma : range (sigma r γ) = tau γ r := by
  classical
  refine Subset.antisymm (range_subset_iff.2 (sigma_mem_tau hr hf)) fun δ hδ => ?_
  have h : ∃ j, δ < sigma r γ j := exists_lt_sigma hr hf hδ.1
  obtain ⟨i, hi⟩ : ∃ i, Nat.find h = i + 1 := Nat.exists_eq_succ_of_ne_zero fun h0 => by
    have := Nat.find_spec h
    rw [h0, sigma_zero] at this
    exact (not_lt.2 zero_le) this
  have hlt : δ < sigma r γ (i + 1) := hi ▸ Nat.find_spec h
  have hle : sigma r γ i ≤ δ := not_lt.1 (Nat.find_min h (by rw [hi]; exact Nat.lt_succ_self i))
  rcases hle.eq_or_lt with heq | hlt'
  · exact ⟨i, heq⟩
  · exact absurd hδ (notMem_tau_of_lt_of_lt hf hlt' hlt)

/-- **A2(f)**: membership in `τ`. -/
theorem mem_tau_iff : δ ∈ tau γ r ↔ ∃ j, sigma r γ j = δ := by
  rw [← range_sigma hr hf, mem_range]

/-- **A2(g)**: an element of `τ` that is at most `σ n` lies in `Δ n`. -/
theorem mem_Delta_of_mem_tau {n : ℕ} (hδ : δ ∈ tau γ r) (hle : δ ≤ sigma r γ n) :
    δ ∈ Delta r γ n := by
  obtain ⟨j, rfl⟩ := (mem_tau_iff hr hf).1 hδ
  exact ⟨j, mem_Iic.2 ((strictMono_sigma hf).le_iff_le.1 hle), rfl⟩

omit hr in
/-- **A2(g)**: only finitely many limits below `γ` take a value of `r` in `Δ n`. -/
theorem finite_setOf_mem_Delta (n : ℕ) : {ε ∈ Lim γ | r ε ∈ Delta r γ n}.Finite := by
  refine ((finite_Iic n).biUnion fun j _ => hf (sigma r γ j)).subset ?_
  rintro ε ⟨hε, j, hj, hrε⟩
  exact mem_biUnion hj ⟨hε, hrε.symm⟩

end A2

/-- **A2(g)**: `Δ n` is finite. -/
theorem finite_Delta (n : ℕ) : (Delta r γ n).Finite := (finite_Iic n).image _

/-- `σ j ∈ Δ n` for `j ≤ n`. -/
theorem sigma_mem_Delta {j n : ℕ} (h : j ≤ n) : sigma r γ j ∈ Delta r γ n := ⟨j, mem_Iic.2 h, rfl⟩

/-- `Δ n ⊆ τ`. -/
theorem Delta_subset_tau (hr : Regressive γ r) (hf : FiniteFibres γ r) (n : ℕ) :
    Delta r γ n ⊆ tau γ r := by
  rintro _ ⟨j, -, rfl⟩
  exact sigma_mem_tau hr hf j

/-- `Δ` is monotone. -/
theorem Delta_mono {m n : ℕ} (h : m ≤ n) : Delta r γ m ⊆ Delta r γ n :=
  image_mono (Iic_subset_Iic.2 h)

/-- **A2(h)**: if there are no limits below `γ`, then `σ j = j`. -/
theorem sigma_eq_of_Lim_eq_empty (h : Lim γ = ∅) (j : ℕ) : sigma r γ j = j := by
  have hfib : ∀ b, fib r γ b = ∅ := fun b => subset_empty_iff.1 (h ▸ fib_subset_Lim)
  induction j with
  | zero => rfl
  | succ j ih => rw [sigma_succ, lam, hfib, insert_empty_eq, csSup_singleton, ih, Nat.cast_succ]

/-- **A2(h)** for the root: `σ j = j` when `γ = ω`. -/
theorem sigma_omega0 (j : ℕ) : sigma r ω j = j := sigma_eq_of_Lim_eq_empty Lim_omega0 j

/-! ### A3: the values of `r` lie in `τ` of the restriction -/

/-- **A3**: for `ε ∈ Lim γ`, `r ε ∈ τ` of the restriction of `r` to `ε`. -/
theorem Regressive.mem_tau (hr : Regressive γ r) (hε : ε ∈ Lim γ) : r ε ∈ tau ε r := by
  refine ⟨hr.lt ε hε, hr.not_isSuccLimit ε hε, fun δ hδ hlt => ?_⟩
  rcases hr.gap δ (Lim_mono hε.2.le hδ) ε hε hδ.2 with h | h
  · exact h
  · exact absurd h (not_lt.2 hlt.le)

/-- **A3**: for a precode and `ε ∈ Lim γ` there is exactly one `n` with `σ n = r ε`, where `σ`
is the sequence of the restriction to `ε`. -/
theorem Precode.existsUnique_sigma_eq (hc : Precode γ r) (hε : ε ∈ Lim γ) :
    ∃! n, sigma r ε n = r ε := by
  have hn := hc.restrict hε
  obtain ⟨n, hn'⟩ := (mem_tau_iff hn.toRegressive hn.finiteFibres).1 (hc.mem_tau hε)
  exact ⟨n, hn', fun m hm => injective_sigma hn.finiteFibres (hm.trans hn'.symm)⟩

/-- The index `n_ε`: the `n` with `sigma r ε n = r ε` (it exists and is unique for `ε ∈ Lim γ`
of a precode; see `sigma_idx`, `idx_eq_iff`). -/
noncomputable def idx (r : Ordinal.{0} → Ordinal.{0}) (ε : Ordinal.{0}) : ℕ :=
  Classical.epsilon fun n => sigma r ε n = r ε

/-- If some `σ n` equals `r ε`, then `σ (idx r ε) = r ε`. -/
theorem sigma_idx_of_exists (h : ∃ n, sigma r ε n = r ε) : sigma r ε (idx r ε) = r ε :=
  Classical.epsilon_spec h

/-- With finite fibres below `ε`, `idx r ε` is the unique index of `r ε`. -/
theorem idx_eq_of_sigma_eq {n : ℕ} (hf : FiniteFibres ε r) (h : sigma r ε n = r ε) :
    idx r ε = n :=
  injective_sigma hf ((sigma_idx_of_exists ⟨n, h⟩).trans h.symm)

/-- **A3**: `σ (n_ε) = r ε`. -/
theorem Precode.sigma_idx (hc : Precode γ r) (hε : ε ∈ Lim γ) : sigma r ε (idx r ε) = r ε :=
  sigma_idx_of_exists (hc.existsUnique_sigma_eq hε).exists

/-- **A3**: `n_ε` is the unique index of `r ε`. -/
theorem Precode.idx_eq_iff (hc : Precode γ r) (hε : ε ∈ Lim γ) {n : ℕ} :
    idx r ε = n ↔ sigma r ε n = r ε :=
  ⟨fun h => h ▸ hc.sigma_idx hε, idx_eq_of_sigma_eq (hc.finiteFibres_of_mem ε hε)⟩

/-! ### A4: successors of nodes are nodes -/

/-- The function of the successor of `(γ, r)` at level `n`: `r` updated at `γ` to `σ n`. -/
noncomputable def succFun (r : Ordinal.{0} → Ordinal.{0}) (γ : Ordinal.{0}) (n : ℕ) :
    Ordinal.{0} → Ordinal.{0} :=
  Function.update r γ (sigma r γ n)

/-- The successor function takes the value `σ n` at `γ`. -/
theorem succFun_self (n : ℕ) : succFun r γ n γ = sigma r γ n := Function.update_self _ _ _

/-- The successor function agrees with `r` on `Lim γ`. -/
theorem succFun_eqOn (n : ℕ) : EqOn (succFun r γ n) r (Lim γ) :=
  fun _ hε => Function.update_of_ne hε.2.ne _ _

/-- The successor function has the same `σ` at `γ` as `r`. -/
theorem sigma_succFun (n : ℕ) : sigma (succFun r γ n) γ = sigma r γ :=
  sigma_congr (succFun_eqOn n)

/-- **A4**: the successor of a node at any level is a node. -/
theorem IsNode.succ (hc : IsNode γ r) (n : ℕ) : IsNode (γ + ω) (succFun r γ n) := by
  have hL := Lim_add_omega0 hc.isSuccLimit
  have hτ := sigma_mem_tau hc.toRegressive hc.finiteFibres n
  refine IsNode.of_finiteFibres
    ⟨Ordinal.isSuccLimit_add γ Ordinal.isSuccLimit_omega0, ?_, ?_, ?_⟩ ?_
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.1
    · rw [succFun_eqOn n hε]
      exact hc.lt ε hε
  · intro ε hε
    rw [hL] at hε
    rcases hε with rfl | hε
    · rw [succFun_self]
      exact hτ.2.1
    · rw [succFun_eqOn n hε]
      exact hc.not_isSuccLimit ε hε
  · intro δ hδ ε hε hlt
    rw [hL] at hδ hε
    rcases hδ with rfl | hδ
    · rcases hε with rfl | hε
      · exact absurd hlt (lt_irrefl _)
      · exact absurd (hlt.trans hε.2) (lt_irrefl _)
    rw [succFun_eqOn n hδ]
    rcases hε with hεγ | hε
    · rw [hεγ, succFun_self]
      by_cases h : sigma r γ n < δ
      · exact Or.inl (hτ.2.2 δ hδ h)
      · refine Or.inr ((not_lt.1 h).lt_of_ne fun heq => ?_)
        exact hτ.2.1 (heq ▸ hδ.1)
    · rw [succFun_eqOn n hε]
      exact hc.gap δ hδ ε hε hlt
  · intro β
    refine ((hc.finiteFibres β).insert γ).subset fun ε hε => ?_
    have hε' := hε.1
    rw [hL] at hε'
    rcases hε' with rfl | hε'
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ ⟨hε', (succFun_eqOn n hε').symm.trans hε.2⟩

/-- **A4**: the restriction of the successor to `γ` has the same fibres. -/
theorem fib_succFun (n : ℕ) (β : Ordinal.{0}) : fib (succFun r γ n) γ β = fib r γ β :=
  fib_congr (succFun_eqOn n)

/-- **A4**: the index of the successor at the new level `γ` is `n`. -/
theorem IsNode.idx_succFun (hc : IsNode γ r) (n : ℕ) : idx (succFun r γ n) γ = n :=
  idx_eq_of_sigma_eq (hc.finiteFibres.congr (succFun_eqOn n).symm)
    (by rw [sigma_succFun, succFun_self])

/-! ### A5: ends -/

/-- The supremum of a nonempty bounded set of limits is a limit. -/
theorem isSuccLimit_csSup {s : Set Ordinal.{0}} (hne : s.Nonempty) (hb : BddAbove s)
    (hs : ∀ a ∈ s, IsSuccLimit a) : IsSuccLimit (sSup s) := by
  obtain ⟨a, ha⟩ := hne
  refine Ordinal.isSuccLimit_iff.2 ⟨((hs a ha).pos.trans_le (le_csSup hb ha)).ne',
    isSuccPrelimit_of_succ_lt fun t ht => ?_⟩
  obtain ⟨b, hb', htb⟩ := (lt_csSup_iff hb ⟨a, ha⟩).1 ht
  exact ((hs b hb').succ_lt htb).trans_le (le_csSup hb hb')

section A5

variable {l l' : Ordinal.{0}} (hc : Precode γ r) (hl : (fib r γ l).Infinite)
include hc hl

/-- **A5(a)**: an infinite fibre of a precode is cofinal in `γ`. -/
theorem Precode.exists_mem_fib_gt (hδ : δ < γ) : ∃ ε ∈ fib r γ l, δ < ε := by
  have hne := hl.nonempty
  have hb : BddAbove (fib r γ l) := ⟨γ, fun x hx => hx.1.2.le⟩
  have hsγ : sSup (fib r γ l) = γ := by
    refine (csSup_le hne fun x hx => hx.1.2.le).antisymm (not_lt.1 fun hlt => hl ?_)
    have hs := isSuccLimit_csSup hne hb fun x hx => hx.1.1
    refine ((hc.finiteFibres_of_mem _ ⟨hs, hlt⟩ l).insert (sSup (fib r γ l))).subset ?_
    intro x hx
    rcases (le_csSup hb hx).eq_or_lt with h | h
    · exact h ▸ mem_insert _ _
    · exact mem_insert_of_mem _ ⟨⟨hx.1.1, h⟩, hx.2⟩
  rw [← hsγ] at hδ
  exact (lt_csSup_iff hb hne).1 hδ

/-- **A5(a)**: `γ` is a limit of limits: `ε + ω < γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_lt (hε : ε ∈ Lim γ) : ε + ω < γ := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  exact (add_omega0_le_of_lt hx.1.1 hεx).trans_lt hx.1.2

/-- **A5(a)**: `ε + ω ∈ Lim γ` for every `ε ∈ Lim γ`. -/
theorem Precode.add_omega0_mem_Lim (hε : ε ∈ Lim γ) : ε + ω ∈ Lim γ :=
  ⟨Ordinal.isSuccLimit_add ε Ordinal.isSuccLimit_omega0, hc.add_omega0_lt hl hε⟩

/-- The value of an infinite fibre is below `γ`. -/
theorem Precode.lt_of_infinite : l < γ := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ (hc.lt x hx.1).trans hx.1.2

/-- The value of an infinite fibre is isolated. -/
theorem Precode.not_isSuccLimit_of_infinite : ¬ IsSuccLimit l := by
  obtain ⟨x, hx⟩ := hl.nonempty
  exact hx.2 ▸ hc.not_isSuccLimit x hx.1

/-- **A5(b)**: for `ε ∈ Lim γ` above `l`, `l ≤ r ε`. -/
theorem Precode.le_of_infinite (hε : ε ∈ Lim γ) (hlt : l < ε) : l ≤ r ε := by
  obtain ⟨x, hx, hεx⟩ := hc.exists_mem_fib_gt hl hε.2
  rcases hc.gap ε hε x hx.1 hεx with h | h
  · exact hx.2 ▸ h
  · exact absurd (hx.2 ▸ h) (not_lt.2 hlt.le)

/-- **A5(c)**: if `ε ∈ Lim γ` is not in the infinite fibre and `γ'` is an element of the fibre
below `ε`, then `γ' < r ε`. -/
theorem Precode.lt_of_notMem_fib (hε : ε ∈ Lim γ) (hnot : ε ∉ fib r γ l)
    (hγ' : γ' ∈ fib r γ l) (hlt : γ' < ε) : γ' < r ε := by
  rcases hc.gap γ' hγ'.1 ε hε hlt with h | h
  · rw [hγ'.2] at h
    have hlγ' : l < γ' := hγ'.2 ▸ hc.lt γ' hγ'.1
    exact absurd ⟨hε, h.antisymm (hc.le_of_infinite hl hε (hlγ'.trans hlt))⟩ hnot
  · exact h

/-- **A5(d)**: for `ε ∈ Lim γ` above `l`, `l ∈ Δ (n_ε)` of the restriction to `ε`. -/
theorem Precode.mem_Delta_idx (hε : ε ∈ Lim γ) (hlt : l < ε) : l ∈ Delta r ε (idx r ε) := by
  have hn := hc.restrict hε
  refine mem_Delta_of_mem_tau hn.toRegressive hn.finiteFibres
    ⟨hlt, hc.not_isSuccLimit_of_infinite hl, fun ε' hε' hlt' =>
      hc.le_of_infinite hl (Lim_mono hε.2.le hε') hlt'⟩ ?_
  rw [hc.sigma_idx hε]
  exact hc.le_of_infinite hl hε hlt

/-- **A5(e)**: the infinite fibre has elements with arbitrarily many elements of the fibre below
them. -/
theorem Precode.exists_le_ncard (N : ℕ) : ∃ γ' ∈ fib r γ l, N ≤ (fib r γ' l).ncard := by
  obtain ⟨T, hT, hTf, hTN⟩ := hl.exists_subset_ncard_eq (N + 1)
  have hTne : T.Nonempty := nonempty_of_ncard_ne_zero (by omega)
  have hm := hTne.csSup_mem hTf
  refine ⟨sSup T, hT hm, ?_⟩
  have hsub : T \ {sSup T} ⊆ fib r (sSup T) l := by
    rintro x ⟨hx, hxm⟩
    exact ⟨⟨(hT hx).1.1, (le_csSup hTf.bddAbove hx).lt_of_ne hxm⟩, (hT hx).2⟩
  have := ncard_sdiff_singleton_add_one hm hTf
  calc N = (T \ {sSup T}).ncard := by omega
    _ ≤ _ := ncard_le_ncard hsub (hc.finiteFibres_of_mem _ (hT hm).1 l)

/-- **A5(f)**: above an element `γ'` of the infinite fibre, `r` never takes a value `β < γ'`
other than `l`. -/
theorem Precode.ne_of_mem_fib_le (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l)
    (hε : ε ∈ Lim γ) (hle : γ' ≤ ε) : r ε ≠ β := by
  by_cases hεF : ε ∈ fib r γ l
  · exact hεF.2 ▸ hne.symm
  · have hlt : γ' < ε := hle.lt_of_ne fun h => hεF (h ▸ hγ')
    exact (hβ.trans (hc.lt_of_notMem_fib hl hε hεF hγ' hlt)).ne'

/-- **A5(f)**, as a set. -/
theorem Precode.setOf_eq_empty (hγ' : γ' ∈ fib r γ l) (hβ : β < γ') (hne : β ≠ l) :
    {ε ∈ Lim γ | γ' ≤ ε ∧ r ε = β} = ∅ :=
  eq_empty_of_forall_notMem fun _ hε => hc.ne_of_mem_fib_le hl hγ' hβ hne hε.1 hε.2.1 hε.2.2

end A5

/-- **A5(a)**: two infinite fibres of a precode have the same value. -/
theorem Precode.eq_of_infinite {l l' : Ordinal.{0}} (hc : Precode γ r)
    (hl : (fib r γ l).Infinite) (hl' : (fib r γ l').Infinite) : l = l' := by
  have key : ∀ {a b : Ordinal.{0}}, (fib r γ a).Infinite → (fib r γ b).Infinite → ¬ a < b := by
    intro a b ha hb hab
    obtain ⟨x, hx, hbx⟩ := hc.exists_mem_fib_gt ha (hc.lt_of_infinite hb)
    obtain ⟨y, hy, hxy⟩ := hc.exists_mem_fib_gt hb hx.1.2
    rcases hc.gap x hx.1 y hy.1 hxy with h | h
    · rw [hx.2, hy.2] at h
      exact absurd hab (not_lt.2 h)
    · rw [hy.2] at h
      exact absurd hbx (not_lt.2 h.le)
  exact le_antisymm (not_lt.1 (key hl' hl)) (not_lt.1 (key hl hl'))

/-- **A5(a)**: an end has exactly one infinite fibre. -/
theorem IsEnd.existsUnique (hc : IsEnd γ r) : ∃! l, (fib r γ l).Infinite := by
  obtain ⟨l, hl⟩ := hc.exists_infinite
  exact ⟨l, hl, fun l' hl' => (hc.toPrecode.eq_of_infinite hl hl').symm⟩

end TopologyByExample.Lawrence

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Lawrence.PressingDown
section _Consolidated_003

/-!
# Pressing down on the limit ordinals below `ω₁`

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203.
It proves the consequence A6 of Fodor's pressing-down lemma used there: a function `r` on the
limit ordinals below `ω₁` with `r ε < ε` has an infinite fibre `fib r ε β` below some limit
`ε < ω₁` (`exists_infinite_fib_of_regressive`).

The proof transports `r` to the well order `(ω₁).ToType`, where the limit points form a club
(`isClub_limit`), hence a stationary set; Mathlib's Fodor lemma gives a stationary, hence
uncountable, fibre, and a countably infinite part of that fibre lies below a later point of it.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Lawrence

open Order Set
open scoped Ordinal Cardinal

/-- The well order of the countable ordinals, as a small type. -/
private abbrev Ω₁ : Type := (ω₁ : Ordinal.{0}).ToType

private lemma cof_omega_one : (ω₁ : Ordinal.{0}).cof = ℵ₁ := by
  simp

private noncomputable instance : IsRegularCardinalOrder Ω₁ where
  type_lt_le_ord_cof := by
    rw [Ordinal.type_toType, Ordinal.cof_toType, cof_omega_one]
    simp

private lemma cof_Ω₁_ne : Order.cof Ω₁ ≠ ℵ₀ := by
  rw [Ordinal.cof_toType, cof_omega_one]
  exact Cardinal.aleph0_lt_aleph_one.ne'

/-- The ordinal denoted by a point of `Ω₁`. -/
private noncomputable def ord (x : Ω₁) : Ordinal.{0} := (Ordinal.ToType.mk.symm x).val

private lemma ord_lt (x : Ω₁) : ord x < ω₁ := (Ordinal.ToType.mk.symm x).property

private lemma ord_lt_ord {x y : Ω₁} : ord x < ord y ↔ x < y :=
  Ordinal.ToType.mk.symm.lt_iff_lt (x := x) (y := y)

private lemma ord_injective : Function.Injective ord := fun _ _ h =>
  Ordinal.ToType.mk.symm.injective (Subtype.ext h)

/-- The point of `Ω₁` denoting an ordinal below `ω₁`. -/
private noncomputable def pt_m003 (o : Ordinal.{0}) (h : o < ω₁) : Ω₁ :=
  Ordinal.ToType.mk ⟨o, h⟩

private lemma ord_pt (o : Ordinal.{0}) (h : o < ω₁) : ord (pt_m003 o h) = o := by
  simp [ord, pt_m003]

private lemma succ_lt_omega_one {o : Ordinal.{0}} (h : o < ω₁) : Order.succ o < ω₁ :=
  (Cardinal.isSuccLimit_omega 1).succ_lt h

private lemma cof_Ω₁ : Order.cof Ω₁ = ℵ₁ := by
  rw [Ordinal.cof_toType, cof_omega_one]

private lemma lt_pt_succ (x : Ω₁) :
    x < pt_m003 (Order.succ (ord x)) (succ_lt_omega_one (ord_lt x)) := by
  rw [← ord_lt_ord, ord_pt]
  exact Order.lt_succ _

private instance : Nonempty Ω₁ := ⟨pt_m003 0 (Cardinal.isSuccLimit_omega 1).pos⟩

private instance : NoMaxOrder Ω₁ := ⟨fun x => ⟨_, lt_pt_succ x⟩⟩

/-- The limit points of `Ω₁` form a club. -/
private lemma isClub_limit : IsClub {x : Ω₁ | IsSuccLimit (ord x)} := by
  have hc : IsClub {a : Ω₁ | ∀ b < a,
      a ∈ Ioi (pt_m003 (Order.succ (ord b)) (succ_lt_omega_one (ord_lt b)))} :=
    IsClub.diag cof_Ω₁_ne (fun b => isClub_Ioi _)
  have hz : IsClub (Ioi (pt_m003 0 (Cardinal.isSuccLimit_omega 1).pos)) := isClub_Ioi _
  convert hc.inter cof_Ω₁_ne hz using 1
  ext a
  simp only [mem_ofPred_eq, mem_inter_iff, mem_Ioi, ← ord_lt_ord, ord_pt,
    Ordinal.isSuccLimit_iff, isSuccPrelimit_iff_succ_lt]
  constructor
  · rintro ⟨h0, h⟩
    exact ⟨fun b hb => h _ hb, pos_iff_ne_zero.2 h0⟩
  · rintro ⟨h, h0⟩
    refine ⟨h0.ne', fun o ho => ?_⟩
    have := h (pt_m003 o (ho.trans (ord_lt a))) (by rw [ord_pt]; exact ho)
    rwa [ord_pt] at this

/-- A countable subset of `Ω₁` has a strict upper bound. -/
private lemma exists_gt_of_countable {A : Set Ω₁} (hA : A.Countable) :
    ∃ c, ∀ x ∈ A, x < c := by
  rw [← not_isCofinal_iff]
  intro h
  have h1 := Order.cof_le h
  rw [cof_Ω₁] at h1
  exact absurd (h1.trans (Cardinal.mk_le_aleph0_iff.2 hA.to_subtype))
    (not_le.2 Cardinal.aleph0_lt_aleph_one)

/-- **Pressing down on the limit ordinals below `ω₁`.** A function `r` with `r ε < ε` on the
limit ordinals `ε < ω₁` has an infinite fibre `fib r ε β` below some limit ordinal
`ε < ω₁`. -/
theorem exists_infinite_fib_of_regressive (r : Ordinal.{0} → Ordinal.{0})
    (hr : ∀ ε, Order.IsSuccLimit ε → ε < ω₁ → r ε < ε) :
    ∃ ε ∈ Lim ω₁, ∃ β, (fib r ε β).Infinite := by
  classical
  let S : Set Ω₁ := {x | IsSuccLimit (ord x)}
  let f : Ω₁ → Ω₁ := fun x =>
    if h : IsSuccLimit (ord x) then pt_m003 (r (ord x)) ((hr _ h (ord_lt x)).trans (ord_lt x))
    else x
  have hS : IsStationary S := isClub_limit.isStationary cof_Ω₁_ne
  have hf : ∀ x ∈ S, f x < x := by
    intro x hx
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord x) from hx]
    rw [← ord_lt_ord, ord_pt]
    exact hr _ hx (ord_lt x)
  obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton cof_Ω₁_ne hS hf
  have hFinf : (S ∩ f ⁻¹' {b}).Infinite := by
    intro hfin
    obtain ⟨c, hc⟩ := exists_gt_of_countable hfin.countable
    obtain ⟨x, hx, hcx⟩ := hb (isClub_Ioi c)
    exact (hc x hx).not_gt hcx
  let e := Set.Infinite.natEmbedding _ hFinf
  obtain ⟨c, hc⟩ := exists_gt_of_countable
    (Set.countable_range (fun n : ℕ => (e n).val))
  obtain ⟨ε, hε, hcε⟩ := hb (isClub_Ioi c)
  have hεlim : IsSuccLimit (ord ε) := hε.1
  refine ⟨ord ε, ⟨hεlim, ord_lt ε⟩, ord b, ?_⟩
  have hsub : (fun n : ℕ => ord (e n).val) '' univ ⊆ fib r (ord ε) (ord b) := by
    rintro _ ⟨n, -, rfl⟩
    have hn := (e n).property
    have hlt : (e n).val < ε :=
      (hc _ ⟨n, rfl⟩).trans hcε
    refine ⟨⟨hn.1, ord_lt_ord.2 hlt⟩, ?_⟩
    have h1 : f (e n).val = b := hn.2
    simp only [f, ↓reduceDIte, show IsSuccLimit (ord (e n).val) from hn.1] at h1
    have h2 := congrArg ord h1
    rw [ord_pt] at h2
    exact h2
  refine Set.Infinite.mono hsub (Set.infinite_image_iff ?_ |>.2 Set.infinite_univ)
  exact fun m _ n _ h => e.injective (Subtype.ext (ord_injective h))

end TopologyByExample.Lawrence

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.Lawrence.Code
section _Consolidated_004

/-!
# Codes and their points

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). Instead of building Lawrence's tree by transfinite recursion, a node of the
tree is a *code* `c = (γ, r, u)`: a countable limit ordinal `γ`, a gap-preserving regressive
function `r` on the limits below `γ` and a choice `u` of column sets, and the point `pt B c` of the
box product `Idx → ℕ∞` attached to a code is given by an explicit formula.

* `Code`, `Code.restrict`, `Code.Le` (`c ≼ d`), `Code.Equiv` (`c ≈ d`), `Code.Lt` (`c ≺ d`).
* `Code.IsPrecode P c`, `Code.IsNode P c`, `Code.IsEnd P c`: the conditions PC1-PC5, with all
  fibres finite for a node, and an infinite fibre for an end; `rootCode`.
* `M B c i n`, `base B c x` and `pt B c`: the values of the point of a code.
* `Code.succ c n v`: the successor of a node at level `n` with column set `v`
  (`Code.IsNode.succ`, `Code.succ_restrict_equiv`, `Code.IsNode.idx_succ`, `Code.lt_succ`).
* `chainSup C`: the union of a chain of precodes (`le_chainSup`, `chainSup_lt_omega_one`,
  `isPrecode_chainSup`, `add_omega0_lt_chainSup`).
* `Code.exists_least_disagreement`: two incomparable precodes have a least level of disagreement.
* The point facts: `Code.Equiv.pt_eq` (invariance), `Code.Le.pt_inr_eq` (rows),
  `Code.Le.pt_inl_eq_add` and `Code.Le.finite_setOf_pt_inl_ne` (row `0`), `pt_inl_of_mem_Lim`
  (limit positions), `pt_inl_ne_top` and `pt_inl_eq_top_of_infinite` (finiteness),
  `M_strictMono` and `B_le_M`, `countable_setOf_pt_ne_top` (countable support), and
  `pt_succ_cases` (the coordinates of a successor).

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set
open OmegaOne (toOrd)
open scoped Ordinal

/-! ### Codes -/

/-- A code `(γ, r, u)`: only the values of `r` and `u` on `Lim γ` matter. -/
structure Code where
  /-- The height of the code. -/
  γ : Ordinal.{0}
  /-- The regressive function. -/
  r : Ordinal.{0} → Ordinal.{0}
  /-- The column sets. -/
  u : Ordinal.{0} → Set OmegaOne

namespace Code

variable {c d e : Code} {ε δ : Ordinal.{0}}

/-- The restriction `c|ε`: the same functions with height `ε`. -/
def restrict (c : Code) (ε : Ordinal.{0}) : Code := ⟨ε, c.r, c.u⟩

/-- The height of a restriction. -/
@[simp] theorem restrict_γ (c : Code) (ε : Ordinal.{0}) : (c.restrict ε).γ = ε := rfl

/-- The function of a restriction. -/
@[simp] theorem restrict_r (c : Code) (ε : Ordinal.{0}) : (c.restrict ε).r = c.r := rfl

/-- The column sets of a restriction. -/
@[simp] theorem restrict_u (c : Code) (ε : Ordinal.{0}) : (c.restrict ε).u = c.u := rfl

/-- Restricting twice. -/
@[simp] theorem restrict_restrict (c : Code) (ε δ : Ordinal.{0}) :
    (c.restrict ε).restrict δ = c.restrict δ := rfl

/-- `c ≼ d`: `d` extends `c`. -/
structure Le (c d : Code) : Prop where
  /-- The height grows. -/
  γ_le : c.γ ≤ d.γ
  /-- The functions agree on the limits below the height of `c`. -/
  r_eqOn : EqOn c.r d.r (Lim c.γ)
  /-- The column sets agree on the limits below the height of `c`. -/
  u_eqOn : EqOn c.u d.u (Lim c.γ)

/-- `c ≈ d`: `c ≼ d` and `d ≼ c`. -/
structure Equiv (c d : Code) : Prop where
  /-- `c ≼ d`. -/
  le : c.Le d
  /-- `d ≼ c`. -/
  ge : d.Le c

/-- `c ≺ d`: `c ≼ d` with a smaller height. -/
structure Lt (c d : Code) : Prop where
  /-- `c ≼ d`. -/
  le : c.Le d
  /-- The height grows strictly. -/
  lt : c.γ < d.γ

/-- `≼` is reflexive. -/
@[refl] theorem Le.refl (c : Code) : c.Le c := ⟨le_rfl, fun _ _ => rfl, fun _ _ => rfl⟩

/-- `≼` is transitive. -/
theorem Le.trans (h : c.Le d) (h' : d.Le e) : c.Le e :=
  ⟨h.γ_le.trans h'.γ_le, fun _ hx => (h.r_eqOn hx).trans (h'.r_eqOn (Lim_mono h.γ_le hx)),
    fun _ hx => (h.u_eqOn hx).trans (h'.u_eqOn (Lim_mono h.γ_le hx))⟩

/-- `≼` is antisymmetric up to `≈`. -/
theorem Le.antisymm (h : c.Le d) (h' : d.Le c) : c.Equiv d := ⟨h, h'⟩

/-- `≈` is reflexive. -/
@[refl] theorem Equiv.refl (c : Code) : c.Equiv c := ⟨Le.refl c, Le.refl c⟩

/-- `≈` is symmetric. -/
theorem Equiv.symm (h : c.Equiv d) : d.Equiv c := ⟨h.ge, h.le⟩

/-- `≈` is transitive. -/
theorem Equiv.trans (h : c.Equiv d) (h' : d.Equiv e) : c.Equiv e :=
  ⟨h.le.trans h'.le, h'.ge.trans h.ge⟩

/-- Equivalent codes have the same height. -/
theorem Equiv.γ_eq (h : c.Equiv d) : c.γ = d.γ := le_antisymm h.le.γ_le h.ge.γ_le

/-- `≼` respects `≈` on the left. -/
theorem Equiv.trans_le (h : c.Equiv d) (h' : d.Le e) : c.Le e := h.le.trans h'

/-- `≼` respects `≈` on the right. -/
theorem Le.trans_equiv (h : c.Le d) (h' : d.Equiv e) : c.Le e := h.trans h'.le

/-- Equivalence from equal heights and agreement on the limits below them. -/
theorem equiv_of_eqOn (hγ : c.γ = d.γ) (hr : EqOn c.r d.r (Lim c.γ))
    (hu : EqOn c.u d.u (Lim c.γ)) : c.Equiv d :=
  ⟨⟨hγ.le, hr, hu⟩, ⟨hγ.ge, hγ ▸ hr.symm, hγ ▸ hu.symm⟩⟩

/-- `≺` implies `≼`. -/
theorem Lt.trans_le (h : c.Lt d) (h' : d.Le e) : c.Lt e :=
  ⟨h.le.trans h', h.lt.trans_le h'.γ_le⟩

/-- `≼` followed by `≺` is `≺`. -/
theorem Le.trans_lt (h : c.Le d) (h' : d.Lt e) : c.Lt e :=
  ⟨h.trans h'.le, h.γ_le.trans_lt h'.lt⟩

/-- Two codes below a common code are comparable. -/
theorem Le.le_or_le (hc : c.Le e) (hd : d.Le e) : c.Le d ∨ d.Le c := by
  rcases le_total c.γ d.γ with h | h
  · exact Or.inl ⟨h, fun x hx => (hc.r_eqOn hx).trans (hd.r_eqOn (Lim_mono h hx)).symm,
      fun x hx => (hc.u_eqOn hx).trans (hd.u_eqOn (Lim_mono h hx)).symm⟩
  · exact Or.inr ⟨h, fun x hx => (hd.r_eqOn hx).trans (hc.r_eqOn (Lim_mono h hx)).symm,
      fun x hx => (hd.u_eqOn hx).trans (hc.u_eqOn (Lim_mono h hx)).symm⟩

/-- A restriction to a smaller height lies below the code. -/
theorem restrict_le (hε : ε ≤ c.γ) : (c.restrict ε).Le c := ⟨hε, fun _ _ => rfl, fun _ _ => rfl⟩

/-- Restrictions are monotone in the height. -/
theorem restrict_le_restrict (h : δ ≤ ε) : (c.restrict δ).Le (c.restrict ε) :=
  ⟨h, fun _ _ => rfl, fun _ _ => rfl⟩

/-- If `c ≼ d`, then restrictions of `c` and `d` to a height at most that of `c` are
equivalent. -/
theorem Le.restrict (h : c.Le d) (hε : ε ≤ c.γ) : (c.restrict ε).Equiv (d.restrict ε) :=
  equiv_of_eqOn rfl (h.r_eqOn.mono (Lim_mono hε)) (h.u_eqOn.mono (Lim_mono hε))

/-- If `c ≼ d`, then `d|γ_c ≈ c`. -/
theorem Le.restrict_equiv (h : c.Le d) : (d.restrict c.γ).Equiv c :=
  (h.restrict le_rfl).symm

/-- Restrictions of equivalent codes are equivalent. -/
theorem Equiv.restrict (h : c.Equiv d) (hε : ε ≤ c.γ) : (c.restrict ε).Equiv (d.restrict ε) :=
  h.le.restrict hε

/-! ### Precodes, nodes and ends -/

variable (P : Set (Set OmegaOne))

/-- A precode (PC1-PC5): `(γ, r)` is a precode in the sense of `Lawrence.Precode`, `γ < ω₁`,
and the column sets at limits below `γ` lie in `P`. -/
structure IsPrecode (c : Code) : Prop where
  /-- PC1-PC4. -/
  precode : Precode c.γ c.r
  /-- The height is countable. -/
  lt_omega_one : c.γ < ω₁
  /-- PC5: the column sets lie in `P`. -/
  mem : ∀ ε ∈ Lim c.γ, c.u ε ∈ P

/-- A node: a precode all of whose fibres are finite. -/
structure IsNode (c : Code) : Prop extends c.IsPrecode P where
  /-- All fibres are finite. -/
  finiteFibres : FiniteFibres c.γ c.r

/-- An end: a precode with an infinite fibre. -/
structure IsEnd (c : Code) : Prop extends c.IsPrecode P where
  /-- Some fibre is infinite. -/
  exists_infinite : ∃ β, (fib c.r c.γ β).Infinite

variable {P}

/-- The height of a precode is a limit. -/
theorem IsPrecode.isSuccLimit (hc : c.IsPrecode P) : IsSuccLimit c.γ :=
  hc.precode.isSuccLimit

/-- The height of a precode is at least `ω`. -/
theorem IsPrecode.omega0_le (hc : c.IsPrecode P) : ω ≤ c.γ :=
  Ordinal.omega0_le_of_isSuccLimit hc.isSuccLimit

/-- A node gives a node in the sense of `Lawrence.IsNode`. -/
theorem IsNode.isNode (hc : c.IsNode P) : Lawrence.IsNode c.γ c.r :=
  ⟨hc.precode, hc.finiteFibres⟩

/-- A precode with finite fibres is a node. -/
theorem IsPrecode.isNode (hc : c.IsPrecode P) (hf : FiniteFibres c.γ c.r) : c.IsNode P :=
  ⟨hc, hf⟩

/-- Every precode is a node or an end. -/
theorem IsPrecode.isNode_or_isEnd (hc : c.IsPrecode P) : c.IsNode P ∨ c.IsEnd P := by
  by_cases h : ∃ β, (fib c.r c.γ β).Infinite
  · exact Or.inr ⟨hc, h⟩
  · exact Or.inl ⟨hc, fun β => Set.not_infinite.1 fun hi => h ⟨β, hi⟩⟩

/-- Being a precode is invariant under `≈`. -/
theorem Equiv.isPrecode (h : c.Equiv d) (hc : c.IsPrecode P) : d.IsPrecode P where
  precode := by
    have hp := hc.precode
    rw [h.γ_eq] at hp
    refine ⟨hp.toRegressive.congr ?_, fun ε hε β => ?_⟩
    · exact h.γ_eq ▸ h.le.r_eqOn
    · rw [← fib_congr ((h.γ_eq ▸ h.le.r_eqOn).mono (Lim_mono hε.2.le))]
      exact hp.finiteFibres_of_mem ε hε β
  lt_omega_one := h.γ_eq ▸ hc.lt_omega_one
  mem ε hε := by
    rw [← h.γ_eq] at hε
    exact h.le.u_eqOn hε ▸ hc.mem ε hε

/-- Being a node is invariant under `≈`. -/
theorem Equiv.isNode (h : c.Equiv d) (hc : c.IsNode P) : d.IsNode P :=
  ⟨h.isPrecode hc.toIsPrecode, h.γ_eq ▸ hc.finiteFibres.congr h.le.r_eqOn⟩

/-- Being an end is invariant under `≈`. -/
theorem Equiv.isEnd (h : c.Equiv d) (hc : c.IsEnd P) : d.IsEnd P := by
  refine ⟨h.isPrecode hc.toIsPrecode, ?_⟩
  obtain ⟨β, hβ⟩ := hc.exists_infinite
  exact ⟨β, h.γ_eq ▸ fib_congr h.le.r_eqOn ▸ hβ⟩

/-- The restriction of a precode to a limit below its height is a node. -/
theorem IsPrecode.restrict (hc : c.IsPrecode P) (hε : ε ∈ Lim c.γ) : (c.restrict ε).IsNode P where
  precode := (hc.precode.restrict hε).toPrecode
  lt_omega_one := hε.2.trans hc.lt_omega_one
  mem δ hδ := hc.mem δ (Lim_mono hε.2.le hδ)
  finiteFibres := hc.precode.finiteFibres_of_mem ε hε

/-- The restriction of a node to a limit at most its height is a node. -/
theorem IsNode.restrict (hc : c.IsNode P) (hε : IsSuccLimit ε) (hle : ε ≤ c.γ) :
    (c.restrict ε).IsNode P where
  precode := (hc.isNode.mono hε hle).toPrecode
  lt_omega_one := hle.trans_lt hc.lt_omega_one
  mem δ hδ := hc.mem δ (Lim_mono hle hδ)
  finiteFibres := hc.finiteFibres.mono hle

end Code

/-- The root code `(ω, 0, ∅)`. -/
def rootCode : Code := ⟨ω, fun _ => 0, fun _ => ∅⟩

/-- The root is a node. -/
theorem rootCode_isNode (P : Set (Set OmegaOne)) : rootCode.IsNode P where
  precode := (isNode_omega0 _).toPrecode
  lt_omega_one := Ordinal.omega0_lt_omega_one
  mem := by simp [rootCode, Lim_omega0]
  finiteFibres := (isNode_omega0 _).finiteFibres

/-- The root lies below every precode. -/
theorem rootCode_le {P : Set (Set OmegaOne)} {c : Code} (hc : c.IsPrecode P) : rootCode.Le c :=
  ⟨hc.omega0_le, by simp [rootCode, Lim_omega0], by simp [rootCode, Lim_omega0]⟩

/-! ### Invariance of `σ`, `Δ` and `n_ε` -/

namespace Code

variable {c d : Code} {ε : Ordinal.{0}}

/-- `σ` is invariant under `≈`. -/
theorem Equiv.sigma_eq (h : c.Equiv d) : sigma c.r c.γ = sigma d.r d.γ := by
  rw [← h.γ_eq]
  exact sigma_congr h.le.r_eqOn

/-- `Δ` is invariant under `≈`. -/
theorem Equiv.Delta_eq (h : c.Equiv d) (n : ℕ) : Delta c.r c.γ n = Delta d.r d.γ n := by
  rw [Delta, Delta, h.sigma_eq]

end Code

/-- `n_ε` depends only on the values of `r` on `Lim ε` and at `ε`. -/
theorem idx_congr {r r' : Ordinal.{0} → Ordinal.{0}} {ε : Ordinal.{0}} (h : EqOn r r' (Lim ε))
    (h' : r ε = r' ε) : idx r ε = idx r' ε := by
  simp only [idx, sigma_congr h, h']

/-- If `c ≼ d`, then `n_ε` agrees for `ε ∈ Lim γ_c`. -/
theorem Code.Le.idx_eq {c d : Code} {ε : Ordinal.{0}} (h : c.Le d) (hε : ε ∈ Lim c.γ) :
    idx d.r ε = idx c.r ε :=
  (idx_congr (h.r_eqOn.mono (Lim_mono hε.2.le)) (h.r_eqOn hε)).symm

/-! ### The values `M` -/

variable (B : Set OmegaOne → Idx → ℕ)

/-- `M_c(i, n) := n + Σ_{ε ∈ Lim γ_c, r_c ε ∈ Δ_c(n)} B(u_c ε)(i)`. -/
def M (c : Code) (i : Idx) (n : ℕ) : ℕ :=
  n + ∑ᶠ ε ∈ {ε | ε ∈ Lim c.γ ∧ c.r ε ∈ Delta c.r c.γ n}, B (c.u ε) i

variable {B}

/-- `M` depends only on the height and on the values on the limits below it. -/
theorem M_congr {c d : Code} (hγ : c.γ = d.γ) (hr : EqOn c.r d.r (Lim c.γ))
    (hu : EqOn c.u d.u (Lim c.γ)) : M B c = M B d := by
  funext i n
  have hs : {ε | ε ∈ Lim c.γ ∧ c.r ε ∈ Delta c.r c.γ n} =
      {ε | ε ∈ Lim d.γ ∧ d.r ε ∈ Delta d.r d.γ n} := by
    ext ε
    simp only [mem_ofPred_eq, ← hγ, Delta, sigma_congr hr]
    exact and_congr_right fun hε => by rw [hr hε]
  simp only [M, hs]
  congr 1
  refine finsum_mem_congr rfl fun ε hε => ?_
  rw [hu (hγ ▸ hε.1)]

/-- `M` is invariant under `≈`. -/
theorem Code.Equiv.M_eq {c d : Code} (h : c.Equiv d) : M B c = M B d :=
  M_congr h.γ_eq h.le.r_eqOn h.le.u_eqOn

/-- If `c ≼ d` then `M_{c|ε} = M_{d|ε}` for `ε ≤ γ_c`. -/
theorem Code.Le.M_restrict_eq {c d : Code} {ε : Ordinal.{0}} (h : c.Le d) (hε : ε ≤ c.γ) :
    M B (d.restrict ε) = M B (c.restrict ε) :=
  (h.restrict hε).symm.M_eq

/-- **B3(f)**: `n ≤ M_c(i, n)`. -/
theorem le_M (c : Code) (i : Idx) (n : ℕ) : n ≤ M B c i n := Nat.le_add_right _ _

section M

variable {c : Code} {i : Idx} (hf : FiniteFibres c.γ c.r)
include hf

/-- The set summed over in `M` is finite. -/
theorem finite_setOf_M (n : ℕ) : {ε | ε ∈ Lim c.γ ∧ c.r ε ∈ Delta c.r c.γ n}.Finite :=
  finite_setOf_mem_Delta hf n

/-- The sum in `M` as a finite sum. -/
theorem M_eq_sum (n : ℕ) :
    M B c i n = n + ∑ ε ∈ (finite_setOf_M hf n).toFinset, B (c.u ε) i := by
  rw [M, finsum_mem_eq_finite_toFinset_sum _ (finite_setOf_M hf n)]

/-- **B3(f)**: `M_c(i, n) ≥ B(u_c ε)(i)` when `ε ∈ Lim γ_c` and `r_c ε ∈ Δ_c(n)`. -/
theorem B_le_M {n : ℕ} {ε : Ordinal.{0}} (hε : ε ∈ Lim c.γ) (hΔ : c.r ε ∈ Delta c.r c.γ n) :
    B (c.u ε) i ≤ M B c i n := by
  rw [M_eq_sum hf]
  refine le_add_left (Finset.single_le_sum (f := fun ε => B (c.u ε) i) (fun _ _ => zero_le)
    ?_)
  rw [Finite.mem_toFinset]
  exact ⟨hε, hΔ⟩

/-- **B3(f)**: `n ↦ M_c(i, n)` is strictly increasing. -/
theorem M_strictMono : StrictMono (M B c i) := by
  refine strictMono_nat_of_lt_succ fun n => ?_
  rw [M_eq_sum hf, M_eq_sum hf]
  refine add_lt_add_of_lt_of_le (Nat.lt_succ_self n) (Finset.sum_le_sum_of_subset ?_)
  rw [Finite.toFinset_subset_toFinset]
  exact fun ε hε => ⟨hε.1, Delta_mono (Nat.le_succ n) hε.2⟩

/-- `M_c(i, ·)` is injective. -/
theorem M_injective : Function.Injective (M B c i) := (M_strictMono hf).injective

end M

/-! ### Blocks of limits and of successor blocks -/

/-- A limit is a multiple of `ω`. -/
theorem mod_omega0_eq_zero {ε : Ordinal.{0}} (hε : IsSuccLimit ε) : ε % ω = 0 :=
  Ordinal.mod_eq_zero_of_dvd (Ordinal.isSuccPrelimit_iff_omega0_dvd.1 hε.isSuccPrelimit)

/-- A limit is its own block. -/
theorem block_eq_self {ε : Ordinal.{0}} (hε : IsSuccLimit ε) : block ε = ε := by
  have := block_add_mod ε
  rwa [mod_omega0_eq_zero hε, add_zero] at this

/-- The block of `β ∈ [γ, γ + ω)` is `γ`, for a limit `γ`. -/
theorem block_eq_of_le_of_lt {γ β : Ordinal.{0}} (hγ : IsSuccLimit γ) (h₁ : γ ≤ β)
    (h₂ : β < γ + ω) : block β = γ := by
  obtain ⟨a, rfl⟩ := Ordinal.isSuccPrelimit_iff_omega0_dvd.1 hγ.isSuccPrelimit
  obtain ⟨k, rfl⟩ : ∃ k, β = ω * a + k := ⟨_, (Ordinal.add_sub_cancel_of_le h₁).symm⟩
  have hk : k < ω := (add_lt_add_iff_left _).1 h₂
  rw [block, Ordinal.mul_add_div _ Ordinal.omega0_ne_zero, Ordinal.div_eq_zero_of_lt hk,
    add_zero]

/-- A nonzero block of `β < γ` lies in `Lim γ`. -/
theorem block_mem_Lim {γ β : Ordinal.{0}} (hβ : β < γ) (h0 : block β ≠ 0) : block β ∈ Lim γ :=
  ⟨(block_eq_zero_or_isSuccLimit β).resolve_left h0, block_lt hβ⟩

/-! ### The point of a code -/

variable (B)

/-- The base value at position `x` of row `0`: with `ε` the block of `x` and `j = x % ω`, it is
`0` if `ε = 0`, `M_{c|ε}(x, n_ε)` if `j = 0`, and `max (M_{c|ε}(x, n_ε)) (B (u ε) x)` otherwise. -/
def base (c : Code) (x : OmegaOne) : ℕ :=
  if block (toOrd x) = 0 then 0
  else if toOrd x % ω = 0 then
    M B (c.restrict (block (toOrd x))) (.inl x) (idx c.r (block (toOrd x)))
  else max (M B (c.restrict (block (toOrd x))) (.inl x) (idx c.r (block (toOrd x))))
    (B (c.u (block (toOrd x))) (.inl x))

open Classical in
/-- The point of the box product attached to a code. On row `0` it is `base + #fib(x)` below the
height and `⊤` elsewhere; at column `b` of row `e` it is `M_{c|e}((e, b), n_e)` if `e` is a limit
below the height and `b ∈ u e`, and `⊤` otherwise. -/
def pt (c : Code) : Idx → ℕ∞
  | .inl x => if toOrd x < c.γ then (base B c x : ℕ∞) + (fib c.r c.γ (toOrd x)).encard else ⊤
  | .inr (e, b) => if toOrd e ∈ Lim c.γ ∧ b ∈ c.u (toOrd e) then
      (M B (c.restrict (toOrd e)) (.inr (e, b)) (idx c.r (toOrd e)) : ℕ∞) else ⊤

variable {B}
variable {c d : Code} {x e b : OmegaOne}

/-- The base value at a position with block `0`. -/
theorem base_of_block_eq_zero (h : block (toOrd x) = 0) : base B c x = 0 := by
  rw [base, ite_eq_left h]

/-- The base value at a limit position. -/
theorem base_of_isSuccLimit (h : IsSuccLimit (toOrd x)) :
    base B c x = M B (c.restrict (toOrd x)) (.inl x) (idx c.r (toOrd x)) := by
  rw [base, block_eq_self h, ite_eq_right h.pos.ne', ite_eq_left (mod_omega0_eq_zero h)]

/-- The base value depends only on the values of `r` and `u` on the limits below a bound
`γ'` above the position. -/
theorem base_congr {γ' : Ordinal.{0}} (hr : EqOn c.r d.r (Lim γ')) (hu : EqOn c.u d.u (Lim γ'))
    (hx : toOrd x < γ') : base B c x = base B d x := by
  unfold base
  by_cases h0 : block (toOrd x) = 0
  · rw [ite_eq_left h0, ite_eq_left h0]
  have hb := block_mem_Lim hx h0
  have hM : M B (c.restrict (block (toOrd x))) = M B (d.restrict (block (toOrd x))) :=
    M_congr rfl (hr.mono (Lim_mono hb.2.le)) (hu.mono (Lim_mono hb.2.le))
  rw [ite_eq_right h0, ite_eq_right h0, hM, idx_congr (hr.mono (Lim_mono hb.2.le)) (hr hb), hu hb]

/-- `pt` on row `0` below the height. -/
theorem pt_inl_of_lt (hx : toOrd x < c.γ) :
    pt B c (.inl x) = (base B c x : ℕ∞) + (fib c.r c.γ (toOrd x)).encard := by
  simp only [pt, ite_eq_left hx]

/-- `pt` on row `0` at or above the height. -/
theorem pt_inl_eq_top (hx : c.γ ≤ toOrd x) : pt B c (.inl x) = ⊤ := by
  simp only [pt, ite_eq_right (not_lt.2 hx)]

/-- `pt` at column `b` of a row `e ∈ Lim γ` with `b ∈ u e`. -/
theorem pt_inr_of_mem (he : toOrd e ∈ Lim c.γ) (hb : b ∈ c.u (toOrd e)) :
    pt B c (.inr (e, b)) = M B (c.restrict (toOrd e)) (.inr (e, b)) (idx c.r (toOrd e)) := by
  simp only [pt, ite_eq_left (And.intro he hb)]

/-- `pt` at the other columns. -/
theorem pt_inr_eq_top (h : ¬ (toOrd e ∈ Lim c.γ ∧ b ∈ c.u (toOrd e))) :
    pt B c (.inr (e, b)) = ⊤ := by
  simp only [pt, ite_eq_right h]

/-- **B3(b)**: rows outside `Lim γ` are `⊤`. -/
theorem pt_inr_eq_top_of_notMem (he : toOrd e ∉ Lim c.γ) (b : OmegaOne) :
    pt B c (.inr (e, b)) = ⊤ :=
  pt_inr_eq_top fun h => he h.1

/-- Columns outside `u e` are `⊤`. -/
theorem pt_inr_eq_top_of_notMem_u (hb : b ∉ c.u (toOrd e)) : pt B c (.inr (e, b)) = ⊤ :=
  pt_inr_eq_top fun h => hb h.2

/-- **B3(a)**: `pt` is invariant under `≈`. -/
theorem Code.Equiv.pt_eq (h : c.Equiv d) : pt B c = pt B d := by
  funext i
  rcases i with x | ⟨e, b⟩
  · by_cases hx : toOrd x < c.γ
    · rw [pt_inl_of_lt hx, pt_inl_of_lt (h.γ_eq ▸ hx), base_congr h.le.r_eqOn h.le.u_eqOn hx,
        ← h.γ_eq, fib_congr h.le.r_eqOn]
    · rw [pt_inl_eq_top (not_lt.1 hx), pt_inl_eq_top (h.γ_eq ▸ not_lt.1 hx)]
  · by_cases he : toOrd e ∈ Lim c.γ
    · by_cases hb : b ∈ c.u (toOrd e)
      · rw [pt_inr_of_mem he hb, pt_inr_of_mem (h.γ_eq ▸ he) (h.le.u_eqOn he ▸ hb),
          h.le.M_restrict_eq he.2.le, h.le.idx_eq he]
      · rw [pt_inr_eq_top_of_notMem_u hb, pt_inr_eq_top_of_notMem_u (h.le.u_eqOn he ▸ hb)]
    · rw [pt_inr_eq_top_of_notMem he, pt_inr_eq_top_of_notMem (h.γ_eq ▸ he)]

/-- **B3(a)**: the base value is invariant under `≈` below the height. -/
theorem Code.Equiv.base_eq (h : c.Equiv d) (hx : toOrd x < c.γ) : base B c x = base B d x :=
  base_congr h.le.r_eqOn h.le.u_eqOn hx

/-- **B3(b)**: if `c ≼ d`, then `pt d` and `pt c` agree on the rows `e ∈ Lim γ_c`. -/
theorem Code.Le.pt_inr_eq (h : c.Le d) (he : toOrd e ∈ Lim c.γ) (b : OmegaOne) :
    pt B d (.inr (e, b)) = pt B c (.inr (e, b)) := by
  have he' := Lim_mono h.γ_le he
  by_cases hb : b ∈ c.u (toOrd e)
  · rw [pt_inr_of_mem he hb, pt_inr_of_mem he' (h.u_eqOn he ▸ hb), h.M_restrict_eq he.2.le,
      h.idx_eq he]
  · rw [pt_inr_eq_top_of_notMem_u hb, pt_inr_eq_top_of_notMem_u (h.u_eqOn he ▸ hb)]

/-- **B3(c)**: if `c ≼ d`, the base values agree below `γ_c`. -/
theorem Code.Le.base_eq (h : c.Le d) (hx : toOrd x < c.γ) : base B d x = base B c x :=
  (base_congr h.r_eqOn h.u_eqOn hx).symm

/-- If `c ≼ d`, a fibre of `d` is the fibre of `c` together with its elements `≥ γ_c`. -/
theorem Code.Le.fib_eq_union (h : c.Le d) (β : Ordinal.{0}) :
    fib d.r d.γ β = fib c.r c.γ β ∪ {ε ∈ Lim d.γ | c.γ ≤ ε ∧ d.r ε = β} := by
  ext ε
  constructor
  · rintro ⟨hε, hr⟩
    by_cases hlt : ε < c.γ
    · exact Or.inl ⟨⟨hε.1, hlt⟩, (h.r_eqOn ⟨hε.1, hlt⟩).trans hr⟩
    · exact Or.inr ⟨hε, not_lt.1 hlt, hr⟩
  · rintro (⟨hε, hr⟩ | ⟨hε, -, hr⟩)
    · exact ⟨Lim_mono h.γ_le hε, (h.r_eqOn hε).symm.trans hr⟩
    · exact ⟨hε, hr⟩

/-- **B3(c)**: if `c ≼ d` and `x < γ_c`, then `pt d x = pt c x + #{ε ∈ Lim γ_d | γ_c ≤ ε,
r_d ε = x}`. -/
theorem Code.Le.pt_inl_eq_add (h : c.Le d) (hx : toOrd x < c.γ) :
    pt B d (.inl x) = pt B c (.inl x) + {ε ∈ Lim d.γ | c.γ ≤ ε ∧ d.r ε = toOrd x}.encard := by
  have hd : Disjoint (fib c.r c.γ (toOrd x)) {ε ∈ Lim d.γ | c.γ ≤ ε ∧ d.r ε = toOrd x} :=
    Set.disjoint_left.2 fun _ h₁ h₂ => not_le.2 h₁.1.2 h₂.2.1
  rw [pt_inl_of_lt (hx.trans_le h.γ_le), pt_inl_of_lt hx, h.base_eq hx, h.fib_eq_union,
    encard_union_eq hd, add_assoc]

/-- **B3(c)**: if `c ≼ d`, then `pt c x ≤ pt d x` for `x < γ_c`. -/
theorem Code.Le.pt_inl_le (h : c.Le d) (hx : toOrd x < c.γ) :
    pt B c (.inl x) ≤ pt B d (.inl x) := by
  rw [h.pt_inl_eq_add hx]
  exact le_self_add

/-- **B3(c)**: if `c ≼ d`, the positions below `γ_c` where `pt d` and `pt c` differ are values
`r_d ε < γ_c` at limits `ε ≥ γ_c` (the set `R_{γ_c}(r_d)` of A1). -/
theorem Code.Le.setOf_pt_inl_ne_subset (h : c.Le d) :
    {x | toOrd x < c.γ ∧ pt B d (.inl x) ≠ pt B c (.inl x)} ⊆
      toOrd ⁻¹' (d.r '' antitoneSet d.r d.γ c.γ) := by
  rintro x ⟨hx, hne⟩
  rw [h.pt_inl_eq_add hx] at hne
  obtain ⟨ε, hε, hle, hr⟩ : {ε ∈ Lim d.γ | c.γ ≤ ε ∧ d.r ε = toOrd x}.Nonempty := by
    by_contra h0
    rw [not_nonempty_iff_eq_empty] at h0
    rw [h0, encard_empty, add_zero] at hne
    exact hne rfl
  exact ⟨ε, ⟨hε, hle, hr ▸ hx⟩, hr⟩

/-- **B3(c)**: if `c ≼ d` and `x < γ_c` is not a value `r_d ε < γ_c` at a limit `ε ≥ γ_c`, then
`pt d x = pt c x`. -/
theorem Code.Le.pt_inl_eq_of_notMem (h : c.Le d) (hx : toOrd x < c.γ)
    (hβ : toOrd x ∉ d.r '' antitoneSet d.r d.γ c.γ) : pt B d (.inl x) = pt B c (.inl x) := by
  by_contra hne
  exact hβ (h.setOf_pt_inl_ne_subset ⟨hx, hne⟩)

/-- **B3(c)**: if `c ≼ d` with `d` a precode, `pt d` and `pt c` differ at only finitely many
positions below `γ_c`. -/
theorem Code.Le.finite_setOf_pt_inl_ne {P : Set (Set OmegaOne)} (hd : d.IsPrecode P)
    (h : c.Le d) : {x | toOrd x < c.γ ∧ pt B d (.inl x) ≠ pt B c (.inl x)}.Finite :=
  (((finite_image_antitoneSet hd.precode.gap c.γ).preimage
    OmegaOne.toOrd_injective.injOn)).subset h.setOf_pt_inl_ne_subset

/-- **B3(c)**: if `c ≼ d` with `d` a precode, the positions below `γ_c` where `pt d` and `pt c`
differ are isolated. -/
theorem Code.Le.not_isSuccLimit_of_pt_inl_ne {P : Set (Set OmegaOne)} (hd : d.IsPrecode P)
    (h : c.Le d) (hx : toOrd x < c.γ) (hne : pt B d (.inl x) ≠ pt B c (.inl x)) :
    ¬ IsSuccLimit (toOrd x) := by
  obtain ⟨ε, hε, hr⟩ := h.setOf_pt_inl_ne_subset ⟨hx, hne⟩
  exact hr ▸ hd.precode.not_isSuccLimit ε hε.1

/-- Fibres over limits are empty for a regressive function. -/
theorem fib_eq_empty_of_regressive (hc : Regressive c.γ c.r) {β : Ordinal.{0}}
    (hβ : IsSuccLimit β) : fib c.r c.γ β = ∅ :=
  eq_empty_of_forall_notMem fun ε hε => hc.not_isSuccLimit ε hε.1 (hε.2 ▸ hβ)

/-- **B3(d)**: fibres of a precode over limits are empty. -/
theorem Code.IsPrecode.fib_eq_empty {P : Set (Set OmegaOne)} (hc : c.IsPrecode P)
    {β : Ordinal.{0}} (hβ : IsSuccLimit β) : fib c.r c.γ β = ∅ :=
  fib_eq_empty_of_regressive hc.precode.toRegressive hβ

/-- The value of `pt` at a limit position, for a regressive function. -/
theorem pt_inl_of_mem_Lim_of_regressive (hc : Regressive c.γ c.r) (hx : toOrd x ∈ Lim c.γ) :
    pt B c (.inl x) = M B (c.restrict (toOrd x)) (.inl x) (idx c.r (toOrd x)) := by
  rw [pt_inl_of_lt hx.2, fib_eq_empty_of_regressive hc hx.1, encard_empty, add_zero,
    base_of_isSuccLimit hx.1]

/-- **B3(d)**: limit positions are never bumped: `pt c x = M_{c|x}(x, n_x)` for `x ∈ Lim γ`. -/
theorem pt_inl_of_mem_Lim {P : Set (Set OmegaOne)} (hc : c.IsPrecode P)
    (hx : toOrd x ∈ Lim c.γ) :
    pt B c (.inl x) = M B (c.restrict (toOrd x)) (.inl x) (idx c.r (toOrd x)) :=
  pt_inl_of_mem_Lim_of_regressive hc.precode.toRegressive hx

/-- **B3(e)**: for a node, `pt` is finite on row `0` below the height. -/
theorem pt_inl_ne_top {P : Set (Set OmegaOne)} (hc : c.IsNode P) (hx : toOrd x < c.γ) :
    pt B c (.inl x) ≠ ⊤ := by
  rw [pt_inl_of_lt hx]
  exact WithTop.add_ne_top.2 ⟨ENat.natCast_ne_top _, (hc.finiteFibres _).encard_lt_top.ne⟩

/-- **B3(e)**: `pt` is `⊤` at the value of an infinite fibre. -/
theorem pt_inl_eq_top_of_infinite {l : Ordinal.{0}} (hl : (fib c.r c.γ l).Infinite)
    (hx : toOrd x = l) : pt B c (.inl x) = ⊤ := by
  by_cases h : toOrd x < c.γ
  · rw [pt_inl_of_lt h, hx, hl.encard_eq, add_top]
  · exact pt_inl_eq_top (not_lt.1 h)

/-- **B3(e)**: for an end with infinite fibre over `l`, `pt` is finite at every other position
of row `0` below the height. -/
theorem pt_inl_ne_top_of_infinite {P : Set (Set OmegaOne)} {l : Ordinal.{0}}
    (hc : c.IsPrecode P) (hl : (fib c.r c.γ l).Infinite) (hx : toOrd x < c.γ)
    (hne : toOrd x ≠ l) : pt B c (.inl x) ≠ ⊤ := by
  rw [pt_inl_of_lt hx]
  refine WithTop.add_ne_top.2 ⟨ENat.natCast_ne_top _, ?_⟩
  refine (Set.not_infinite.1 fun hi => hne (hc.precode.eq_of_infinite hi hl)).encard_lt_top.ne

/-- **B3(g)**: if the height is countable and the column sets are countable, `pt` is finite at
only countably many coordinates. -/
theorem countable_setOf_pt_ne_top (hγ : c.γ < ω₁) (hu : ∀ ε ∈ Lim c.γ, (c.u ε).Countable) :
    {i | pt B c i ≠ ⊤}.Countable := by
  have hA : {x : OmegaOne | toOrd x < c.γ}.Countable := by
    refine (OmegaOne.countable_Iio (OmegaOne.mk ⟨c.γ, hγ⟩)).mono fun x hx => ?_
    rw [mem_Iio, ← OmegaOne.toOrd_lt_toOrd, OmegaOne.toOrd_mk]
    exact hx
  have hA' : {x : OmegaOne | toOrd x ∈ Lim c.γ}.Countable := hA.mono fun x hx => hx.2
  refine ((hA.image Sum.inl).union ((hA'.biUnion fun e he =>
    (countable_singleton e).prod (hu _ he)).image Sum.inr)).mono ?_
  rintro (x | ⟨e, b⟩) hi
  · by_cases hx : toOrd x < c.γ
    · exact Or.inl ⟨x, hx, rfl⟩
    · exact absurd (pt_inl_eq_top (not_lt.1 hx)) hi
  · by_cases h : toOrd e ∈ Lim c.γ ∧ b ∈ c.u (toOrd e)
    · exact Or.inr ⟨(e, b), mem_biUnion h.1 ⟨mem_singleton e, h.2⟩, rfl⟩
    · exact absurd (pt_inr_eq_top h) hi

/-! ### Successors (A4) -/

/-- The successor `succ(c, n, v) := (γ_c + ω, r_c[γ_c ↦ σ_c n], u_c[γ_c ↦ v])`. -/
def Code.succ (c : Code) (n : ℕ) (v : Set OmegaOne) : Code :=
  ⟨c.γ + ω, succFun c.r c.γ n, Function.update c.u c.γ v⟩

namespace Code

variable {P : Set (Set OmegaOne)} {n : ℕ} {v : Set OmegaOne}

/-- The height of a successor. -/
@[simp] theorem succ_γ (c : Code) (n : ℕ) (v : Set OmegaOne) : (c.succ n v).γ = c.γ + ω := rfl

/-- The function of a successor. -/
@[simp] theorem succ_r (c : Code) (n : ℕ) (v : Set OmegaOne) :
    (c.succ n v).r = succFun c.r c.γ n := rfl

/-- The column sets of a successor. -/
@[simp] theorem succ_u (c : Code) (n : ℕ) (v : Set OmegaOne) :
    (c.succ n v).u = Function.update c.u c.γ v := rfl

/-- The column set of a successor at the new level. -/
theorem succ_u_self (c : Code) (n : ℕ) (v : Set OmegaOne) : (c.succ n v).u c.γ = v :=
  Function.update_self _ _ _

/-- A code lies below its successors. -/
theorem le_succ (c : Code) (n : ℕ) (v : Set OmegaOne) : c.Le (c.succ n v) :=
  ⟨le_self_add, (succFun_eqOn n).symm, fun _ hε => (Function.update_of_ne hε.2.ne _ _).symm⟩

/-- **A4**: `c ≺ succ(c, n, v)`. -/
theorem lt_succ (c : Code) (n : ℕ) (v : Set OmegaOne) : c.Lt (c.succ n v) :=
  ⟨c.le_succ n v, lt_add_of_pos_right _ Ordinal.omega0_pos⟩

/-- **A4**: `succ(c, n, v)|γ_c ≈ c`. -/
theorem succ_restrict_equiv (c : Code) (n : ℕ) (v : Set OmegaOne) :
    ((c.succ n v).restrict c.γ).Equiv c :=
  (c.le_succ n v).restrict_equiv

/-- **A4**: `n_{γ_c}(succ(c, n, v)) = n` for a node `c`. -/
theorem IsNode.idx_succ (hc : c.IsNode P) (n : ℕ) (v : Set OmegaOne) :
    idx (c.succ n v).r c.γ = n :=
  hc.isNode.idx_succFun n

/-- **A4**: the successor of a node is a node. -/
theorem IsNode.succ (hc : c.IsNode P) (n : ℕ) (hv : v ∈ P) : (c.succ n v).IsNode P where
  precode := (hc.isNode.succ n).toPrecode
  lt_omega_one := Ordinal.isPrincipal_add_omega 1 hc.lt_omega_one Ordinal.omega0_lt_omega_one
  mem ε hε := by
    rw [succ_γ, Lim_add_omega0 hc.isSuccLimit] at hε
    rcases hε with rfl | hε
    · rw [succ_u_self]
      exact hv
    · rw [succ_u, Function.update_of_ne hε.2.ne]
      exact hc.mem ε hε
  finiteFibres := (hc.isNode.succ n).finiteFibres

end Code

section succ

variable {P : Set (Set OmegaOne)} {c : Code} {n : ℕ} {v : Set OmegaOne} {x e b : OmegaOne}

/-- The only limit of `Lim (γ + ω)` at or above a limit `γ` is `γ`. -/
theorem eq_of_mem_Lim_add_omega0 {γ ε : Ordinal.{0}} (hγ : IsSuccLimit γ)
    (hε : ε ∈ Lim (γ + ω)) (hle : γ ≤ ε) : ε = γ := by
  rw [Lim_add_omega0 hγ] at hε
  rcases hε with h | h
  · exact h
  · exact absurd h.2 (not_lt.2 hle)

/-- `γ ∈ Lim (γ + ω)` for a limit `γ`. -/
theorem mem_Lim_add_omega0 {γ : Ordinal.{0}} (hγ : IsSuccLimit γ) : γ ∈ Lim (γ + ω) := by
  rw [Lim_add_omega0 hγ]
  exact mem_insert _ _

/-- **B3(h)**: below `γ_c`, `pt (succ c n v)` is `pt c` bumped by one at `σ_c n`. -/
theorem pt_succ_inl_of_lt (hc : c.IsNode P) (hx : toOrd x < c.γ) :
    pt B (c.succ n v) (.inl x) =
      pt B c (.inl x) + if toOrd x = sigma c.r c.γ n then 1 else 0 := by
  rw [(c.le_succ n v).pt_inl_eq_add hx]
  congr 1
  by_cases hs : toOrd x = sigma c.r c.γ n
  · rw [ite_eq_left hs, ← encard_singleton c.γ]
    congr 1
    ext ε
    refine ⟨fun hε => eq_of_mem_Lim_add_omega0 hc.isSuccLimit hε.1 hε.2.1, ?_⟩
    rintro rfl
    exact ⟨mem_Lim_add_omega0 hc.isSuccLimit, le_rfl, by rw [Code.succ_r, succFun_self, hs]⟩
  · rw [ite_eq_right hs, encard_eq_zero, eq_empty_iff_forall_notMem]
    rintro ε ⟨hε, hle, hr⟩
    rw [eq_of_mem_Lim_add_omega0 hc.isSuccLimit hε hle, Code.succ_r, succFun_self] at hr
    exact hs hr.symm

/-- **B3(h)**: `pt (succ c n v) (σ_c n) = pt c (σ_c n) + 1`. -/
theorem pt_succ_inl_sigma (hc : c.IsNode P) (hx : toOrd x = sigma c.r c.γ n) :
    pt B (c.succ n v) (.inl x) = pt B c (.inl x) + 1 := by
  have hlt : toOrd x < c.γ := hx ▸ sigma_lt hc.precode.toRegressive hc.finiteFibres n
  rw [pt_succ_inl_of_lt hc hlt, ite_eq_left hx]

/-- **B3(h)**: `pt (succ c n v)` agrees with `pt c` at the other positions below `γ_c`. -/
theorem pt_succ_inl_of_ne (hc : c.IsNode P) (hx : toOrd x < c.γ)
    (hne : toOrd x ≠ sigma c.r c.γ n) : pt B (c.succ n v) (.inl x) = pt B c (.inl x) := by
  rw [pt_succ_inl_of_lt hc hx, ite_eq_right hne, add_zero]

/-- **B3(h)**: the value of `pt (succ c n v)` at position `γ_c` is `M_c(γ_c, n)`. -/
theorem pt_succ_inl_self (hc : c.IsNode P) (hx : toOrd x = c.γ) :
    pt B (c.succ n v) (.inl x) = M B c (.inl x) n := by
  have hg := hc.isNode.succ n
  have hmem : toOrd x ∈ Lim (c.succ n v).γ := hx ▸ mem_Lim_add_omega0 hc.isSuccLimit
  rw [pt_inl_of_mem_Lim_of_regressive hg.toRegressive hmem, hx,
    (c.succ_restrict_equiv n v).M_eq, hc.idx_succ]

/-- The fibres of a successor over ordinals at least `γ_c` are empty. -/
theorem fib_succ_eq_empty (hc : c.IsNode P) {β : Ordinal.{0}} (hβ : c.γ ≤ β) :
    fib (c.succ n v).r (c.succ n v).γ β = ∅ := by
  have hg := hc.isNode.succ n
  refine eq_empty_of_forall_notMem fun ε hε => ?_
  have hle : ε ≤ c.γ := by
    have := hε.1
    rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at this
    rcases this with h | h
    · exact h.le
    · exact h.2.le
  exact absurd hε.2 ((hg.lt ε hε.1).trans_le (hle.trans hβ)).ne

/-- **B3(h)**: the value of `pt (succ c n v)` at position `γ_c + j + 1` is
`max (M_c(γ_c + j + 1, n)) (B v (γ_c + j + 1))`. -/
theorem pt_succ_inl_add (hc : c.IsNode P) {j : ℕ} (hx : toOrd x = c.γ + ↑(j + 1)) :
    pt B (c.succ n v) (.inl x) = max (M B c (.inl x) n) (B v (.inl x)) := by
  have hlt : toOrd x < (c.succ n v).γ := by
    rw [hx, Code.succ_γ]
    exact (add_lt_add_iff_left _).2 (Ordinal.natCast_lt_omega0 _)
  have hle : c.γ ≤ toOrd x := hx ▸ le_self_add
  have hb : block (toOrd x) = c.γ := block_eq_of_le_of_lt hc.isSuccLimit hle hlt
  have hmod : toOrd x % ω ≠ 0 := by
    intro h0
    have h := block_add_mod (toOrd x)
    rw [hb, h0, add_zero, hx] at h
    have h' : (↑(j + 1) : Ordinal.{0}) = 0 := by
      have := congrArg (fun o => o - c.γ) h
      simpa using this.symm
    exact absurd h' (by exact_mod_cast Nat.succ_ne_zero j)
  rw [pt_inl_of_lt hlt, fib_succ_eq_empty hc hle, encard_empty, add_zero, base, hb,
    ite_eq_right hc.isSuccLimit.pos.ne', ite_eq_right hmod, (c.succ_restrict_equiv n v).M_eq,
    hc.idx_succ, Code.succ_u_self]

/-- **B3(h)**: the value of `pt (succ c n v)` at column `b ∈ v` of row `γ_c` is
`M_c((γ_c, b), n)`. -/
theorem pt_succ_inr_self (hc : c.IsNode P) (he : toOrd e = c.γ) (hb : b ∈ v) :
    pt B (c.succ n v) (.inr (e, b)) = M B c (.inr (e, b)) n := by
  have hmem : toOrd e ∈ Lim (c.succ n v).γ := he ▸ mem_Lim_add_omega0 hc.isSuccLimit
  rw [pt_inr_of_mem hmem (by rw [he, Code.succ_u_self]; exact hb), he,
    (c.succ_restrict_equiv n v).M_eq, hc.idx_succ]

/-- **B3(h)**: every coordinate of `pt (succ c n v)` is either that of `pt c`, or the bumped
position `σ_c n`, or one of the new coordinates `γ_c`, `γ_c + j + 1` of row `0` and `(γ_c, b)`,
`b ∈ v`, where `pt c` is `⊤`, with the stated values. -/
theorem pt_succ_cases (hc : c.IsNode P) (i : Idx) :
    pt B (c.succ n v) i = pt B c i ∨
      (∃ x, i = .inl x ∧ toOrd x = sigma c.r c.γ n ∧ pt B (c.succ n v) i = pt B c i + 1) ∨
      (pt B c i = ⊤ ∧
        ((∃ x, i = .inl x ∧ toOrd x = c.γ ∧ pt B (c.succ n v) i = M B c i n) ∨
        (∃ x, ∃ j : ℕ, i = .inl x ∧ toOrd x = c.γ + ↑(j + 1) ∧
          pt B (c.succ n v) i = max (M B c i n) (B v i)) ∨
        (∃ e b, i = .inr (e, b) ∧ toOrd e = c.γ ∧ b ∈ v ∧
          pt B (c.succ n v) i = M B c i n))) := by
  rcases i with x | ⟨e, b⟩
  · rcases lt_or_ge (toOrd x) c.γ with hx | hx
    · by_cases hs : toOrd x = sigma c.r c.γ n
      · exact Or.inr (Or.inl ⟨x, rfl, hs, pt_succ_inl_sigma hc hs⟩)
      · exact Or.inl (pt_succ_inl_of_ne hc hx hs)
    have htop := pt_inl_eq_top (B := B) hx
    rcases lt_or_ge (toOrd x) (c.γ + ω) with hx' | hx'
    · obtain ⟨k, hk⟩ := Ordinal.lt_omega0.1 (Ordinal.sub_lt_of_lt_add hx' Ordinal.omega0_pos)
      have hxk : toOrd x = c.γ + k := by rw [← hk, Ordinal.add_sub_cancel_of_le hx]
      refine Or.inr (Or.inr ⟨htop, ?_⟩)
      rcases k with _ | j
      · rw [Nat.cast_zero, add_zero] at hxk
        exact Or.inl ⟨x, rfl, hxk, pt_succ_inl_self hc hxk⟩
      · exact Or.inr (Or.inl ⟨x, j, rfl, hxk, pt_succ_inl_add hc hxk⟩)
    · exact Or.inl ((pt_inl_eq_top hx').trans htop.symm)
  · by_cases he : toOrd e ∈ Lim c.γ
    · exact Or.inl ((c.le_succ n v).pt_inr_eq he b)
    have htop := pt_inr_eq_top_of_notMem (B := B) he b
    by_cases h : toOrd e = c.γ ∧ b ∈ v
    · exact Or.inr (Or.inr ⟨htop, Or.inr (Or.inr ⟨e, b, rfl, h.1, h.2,
        pt_succ_inr_self hc h.1 h.2⟩)⟩)
    · refine Or.inl ((pt_inr_eq_top fun h' => ?_).trans htop.symm)
      obtain ⟨h₁, h₂⟩ := h'
      rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at h₁
      rcases h₁ with h₁ | h₁
      · rw [h₁, Code.succ_u_self] at h₂
        exact h ⟨h₁, h₂⟩
      · exact he h₁

end succ

/-! ### B1: chains of codes -/

open Classical in
/-- The union `(γ_C, r_C, u_C)` of a set `C` of codes: `γ_C` is the supremum of the heights, and
`r_C ε`, `u_C ε` are read off from some member of `C` whose height is above `ε`. -/
def chainSup (C : Set Code) : Code where
  γ := sSup (Code.γ '' C)
  r ε := if h : ∃ c ∈ C, ε < c.γ then h.choose.r ε else 0
  u ε := if h : ∃ c ∈ C, ε < c.γ then h.choose.u ε else ∅

section chain

variable {P : Set (Set OmegaOne)} {C : Set Code} {c : Code} {ε δ : Ordinal.{0}}
  (hP : ∀ c ∈ C, c.IsPrecode P) (hC : ∀ c ∈ C, ∀ d ∈ C, c.Le d ∨ d.Le c)

/-- The height of `chainSup C`. -/
theorem chainSup_γ (C : Set Code) : (chainSup C).γ = sSup (Code.γ '' C) := rfl

include hP in
/-- The heights of a set of precodes are bounded. -/
theorem bddAbove_γ_image : BddAbove (Code.γ '' C) :=
  ⟨ω₁, forall_mem_image.2 fun c hc => (hP c hc).lt_omega_one.le⟩

include hP in
/-- **B1(c)**: `γ_C ≤ ω₁`. -/
theorem chainSup_γ_le : (chainSup C).γ ≤ ω₁ :=
  csSup_le' (forall_mem_image.2 fun c hc => (hP c hc).lt_omega_one.le)

include hP in
/-- Each height is at most `γ_C`. -/
theorem γ_le_chainSup (hc : c ∈ C) : c.γ ≤ (chainSup C).γ :=
  le_csSup (bddAbove_γ_image hP) (mem_image_of_mem _ hc)

/-- **B1(b)**: every `ε < γ_C` is below the height of some member of `C`. -/
theorem exists_mem_lt_of_lt_chainSup (hε : ε < (chainSup C).γ) : ∃ c ∈ C, ε < c.γ := by
  obtain ⟨_, ⟨c, hc, rfl⟩, h⟩ := exists_lt_of_lt_csSup' hε
  exact ⟨c, hc, h⟩

/-- **B1(b)**: every `ε ∈ Lim γ_C` lies in `Lim γ_c` for some `c ∈ C`. -/
theorem exists_mem_of_mem_Lim_chainSup (hε : ε ∈ Lim (chainSup C).γ) :
    ∃ c ∈ C, ε ∈ Lim c.γ := by
  obtain ⟨c, hc, h⟩ := exists_mem_lt_of_lt_chainSup hε.2
  exact ⟨c, hc, hε.1, h⟩

/-- **B1(b)**: every pair `δ ≤ ε` in `Lim γ_C` lies in `Lim γ_c` for some `c ∈ C`. -/
theorem exists_mem_of_mem_Lim_chainSup₂ (hδ : δ ∈ Lim (chainSup C).γ)
    (hε : ε ∈ Lim (chainSup C).γ) (hle : δ ≤ ε) : ∃ c ∈ C, δ ∈ Lim c.γ ∧ ε ∈ Lim c.γ := by
  obtain ⟨c, hc, h⟩ := exists_mem_of_mem_Lim_chainSup hε
  exact ⟨c, hc, ⟨hδ.1, hle.trans_lt h.2⟩, h⟩

include hC in
/-- `r_C` agrees with each member of `C` on the limits below its height. -/
theorem chainSup_r_eq (hc : c ∈ C) (hε : ε ∈ Lim c.γ) : (chainSup C).r ε = c.r ε := by
  have h : ∃ c ∈ C, ε < c.γ := ⟨c, hc, hε.2⟩
  dsimp only [chainSup]
  rw [dite_eq_left h]
  obtain ⟨hd, hεd⟩ := h.choose_spec
  rcases hC _ hd c hc with h' | h'
  · exact (h'.r_eqOn ⟨hε.1, hεd⟩)
  · exact (h'.r_eqOn hε).symm

include hC in
/-- `u_C` agrees with each member of `C` on the limits below its height. -/
theorem chainSup_u_eq (hc : c ∈ C) (hε : ε ∈ Lim c.γ) : (chainSup C).u ε = c.u ε := by
  have h : ∃ c ∈ C, ε < c.γ := ⟨c, hc, hε.2⟩
  dsimp only [chainSup]
  rw [dite_eq_left h]
  obtain ⟨hd, hεd⟩ := h.choose_spec
  rcases hC _ hd c hc with h' | h'
  · exact (h'.u_eqOn ⟨hε.1, hεd⟩)
  · exact (h'.u_eqOn hε).symm

include hP hC in
/-- **B1(a)**: every member of `C` lies below `chainSup C`. -/
theorem le_chainSup (hc : c ∈ C) : c.Le (chainSup C) :=
  ⟨γ_le_chainSup hP hc, fun _ hε => (chainSup_r_eq hC hc hε).symm,
    fun _ hε => (chainSup_u_eq hC hc hε).symm⟩

include hP hC in
/-- If a member of `C` attains the height `γ_C`, it is equivalent to `chainSup C`. -/
theorem equiv_chainSup (hc : c ∈ C) (h : c.γ = (chainSup C).γ) : c.Equiv (chainSup C) :=
  Code.equiv_of_eqOn h (le_chainSup hP hC hc).r_eqOn (le_chainSup hP hC hc).u_eqOn

include hP in
/-- **B1(c)**: `γ_C` is a limit. -/
theorem isSuccLimit_chainSup (hne : C.Nonempty) : IsSuccLimit (chainSup C).γ :=
  isSuccLimit_csSup (hne.image _) (bddAbove_γ_image hP)
    (forall_mem_image.2 fun c hc => (hP c hc).isSuccLimit)

include hP in
/-- **B1(c)**: `ω ≤ γ_C`. -/
theorem omega0_le_chainSup (hne : C.Nonempty) : ω ≤ (chainSup C).γ :=
  Ordinal.omega0_le_of_isSuccLimit (isSuccLimit_chainSup hP hne)

include hC in
/-- Fibres of `r_C` below a limit `ε ∈ Lim γ_c` are those of `c`. -/
theorem fib_chainSup_eq (hc : c ∈ C) (hε : ε ∈ Lim c.γ) (β : Ordinal.{0}) :
    fib (chainSup C).r ε β = fib c.r ε β :=
  fib_congr fun _ hδ => chainSup_r_eq hC hc (Lim_mono hε.2.le hδ)

include hP hC in
/-- **B1(e)**: `γ_C < ω₁`, by pressing down. -/
theorem chainSup_lt_omega_one : (chainSup C).γ < ω₁ := by
  refine (chainSup_γ_le hP).lt_of_ne fun hγ => ?_
  obtain ⟨ε, hε, β, hβ⟩ := exists_infinite_fib_of_regressive (chainSup C).r fun ε hl hlt => by
    obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup (C := C) ⟨hl, hγ ▸ hlt⟩
    rw [chainSup_r_eq hC hc hεc]
    exact (hP c hc).precode.lt ε hεc
  obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup (C := C) (hγ ▸ hε)
  rw [fib_chainSup_eq hC hc hεc] at hβ
  exact hβ ((hP c hc).precode.finiteFibres_of_mem ε hεc β)

include hP hC in
/-- **B1(d)**: the union of a nonempty chain of precodes is a precode. -/
theorem isPrecode_chainSup (hne : C.Nonempty) : (chainSup C).IsPrecode P where
  precode :=
    { isSuccLimit := isSuccLimit_chainSup hP hne
      lt ε hε := by
        obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
        rw [chainSup_r_eq hC hc hεc]
        exact (hP c hc).precode.lt ε hεc
      not_isSuccLimit ε hε := by
        obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
        rw [chainSup_r_eq hC hc hεc]
        exact (hP c hc).precode.not_isSuccLimit ε hεc
      gap δ hδ ε hε hlt := by
        obtain ⟨c, hc, hδc, hεc⟩ := exists_mem_of_mem_Lim_chainSup₂ hδ hε hlt.le
        rw [chainSup_r_eq hC hc hδc, chainSup_r_eq hC hc hεc]
        exact (hP c hc).precode.gap δ hδc ε hεc hlt
      finiteFibres_of_mem ε hε β := by
        obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
        rw [fib_chainSup_eq hC hc hεc]
        exact (hP c hc).precode.finiteFibres_of_mem ε hεc β }
  lt_omega_one := chainSup_lt_omega_one hP hC
  mem ε hε := by
    obtain ⟨c, hc, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
    rw [chainSup_u_eq hC hc hεc]
    exact (hP c hc).mem ε hεc

include hP in
/-- **B1** (repair R1): if no member of `C` attains `γ_C`, then `γ_C` is a limit of limits:
`ε + ω < γ_C` for every `ε ∈ Lim γ_C`. -/
theorem add_omega0_lt_chainSup (hna : ∀ c ∈ C, c.γ < (chainSup C).γ)
    (hε : ε ∈ Lim (chainSup C).γ) : ε + ω < (chainSup C).γ := by
  obtain ⟨c, hc, hεc⟩ := exists_mem_lt_of_lt_chainSup hε.2
  exact (add_omega0_le_of_lt (hP c hc).isSuccLimit hεc).trans_lt (hna c hc)

end chain

/-! ### B2: least disagreement -/

/-- **B2**: two incomparable precodes have a least limit `ε` below both heights where they
disagree; their restrictions to `ε` are equivalent and `ε + ω` is at most both heights. -/
theorem Code.exists_least_disagreement {P : Set (Set OmegaOne)} {c d : Code}
    (hc : c.IsPrecode P) (hd : d.IsPrecode P) (h : ¬ (c.Le d ∨ d.Le c)) :
    ∃ ε ∈ Lim (min c.γ d.γ), (c.r ε ≠ d.r ε ∨ c.u ε ≠ d.u ε) ∧
      (∀ δ ∈ Lim ε, c.r δ = d.r δ ∧ c.u δ = d.u δ) ∧
      (c.restrict ε).Equiv (d.restrict ε) ∧ ε + ω ≤ min c.γ d.γ := by
  set S := {ε | ε ∈ Lim (min c.γ d.γ) ∧ (c.r ε ≠ d.r ε ∨ c.u ε ≠ d.u ε)} with hS
  have hne : S.Nonempty := by
    by_contra hS0
    rw [not_nonempty_iff_eq_empty, eq_empty_iff_forall_notMem] at hS0
    have hag : ∀ ε ∈ Lim (min c.γ d.γ), c.r ε = d.r ε ∧ c.u ε = d.u ε := fun ε hε => by
      by_contra hne
      rw [not_and_or] at hne
      exact hS0 ε ⟨hε, hne⟩
    refine h ?_
    rcases le_total c.γ d.γ with hle | hle
    · rw [min_eq_left hle] at hag
      exact Or.inl ⟨hle, fun ε hε => (hag ε hε).1, fun ε hε => (hag ε hε).2⟩
    · rw [min_eq_right hle] at hag
      exact Or.inr ⟨hle, fun ε hε => (hag ε hε).1.symm, fun ε hε => (hag ε hε).2.symm⟩
  have hmem := csInf_mem hne
  have hmin : ∀ δ ∈ Lim (sInf S), c.r δ = d.r δ ∧ c.u δ = d.u δ := by
    intro δ hδ
    by_contra hne'
    rw [not_and_or] at hne'
    exact (csInf_le' (⟨Lim_mono hmem.1.2.le hδ, hne'⟩ : δ ∈ S)).not_gt hδ.2
  have hlim : IsSuccLimit (min c.γ d.γ) := by
    rcases min_choice c.γ d.γ with h' | h' <;> rw [h']
    · exact hc.isSuccLimit
    · exact hd.isSuccLimit
  refine ⟨sInf S, hmem.1, hmem.2, hmin,
    Code.equiv_of_eqOn rfl (fun δ hδ => (hmin δ hδ).1) (fun δ hδ => (hmin δ hδ).2),
    add_omega0_le_of_lt hlim hmem.1.2⟩

/-! ### Values of a larger code at the level of a smaller one -/

/-- If `c ≺ d` with `d` a precode and `γ_c` a limit, then `pt d γ_c = M_c(γ_c, n_{γ_c}(d))`. -/
theorem Code.Lt.pt_inl_eq_M {P : Set (Set OmegaOne)} {c d : Code} {x : OmegaOne}
    (hd : d.IsPrecode P) (hc : IsSuccLimit c.γ) (h : c.Lt d) (hx : toOrd x = c.γ) :
    pt B d (.inl x) = M B c (.inl x) (idx d.r c.γ) := by
  rw [pt_inl_of_mem_Lim hd (hx ▸ ⟨hc, h.lt⟩), hx, h.le.restrict_equiv.M_eq]

/-- If `c ≺ d` with `γ_c` a limit, then at a column `b ∈ u_d γ_c` of row `γ_c`,
`pt d (γ_c, b) = M_c((γ_c, b), n_{γ_c}(d))`. -/
theorem Code.Lt.pt_inr_eq_M {c d : Code} {e b : OmegaOne} (hc : IsSuccLimit c.γ) (h : c.Lt d)
    (he : toOrd e = c.γ) (hb : b ∈ d.u c.γ) :
    pt B d (.inr (e, b)) = M B c (.inr (e, b)) (idx d.r c.γ) := by
  rw [pt_inr_of_mem (he ▸ ⟨hc, h.lt⟩) (he ▸ hb), he, h.le.restrict_equiv.M_eq]

end TopologyByExample.Lawrence

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.Lawrence.Closed
section _Consolidated_005

/-!
# The clopen sets of Lawrence's argument

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It studies, in the box product `Idx → ℕ∞`, the sets attached to a code `c`:

* `U B c`: the points that agree with `pt B c` on the columns `b ∈ u e` of each row
  `e ∈ Lim γ_c`, are at least `M_{c|e}((e, b), n_e) + 1` on the other columns of those rows,
  and differ from `pt B c` on row `0` below `γ_c` only at finitely many isolated positions;
* `V B c`: the points of `U B c` that are at least `pt B c` on row `0` below `γ_c`;
* `D P B c`: the union of the `V B d` over the nodes `d` with `c ≺ d`;
* `W B c`: the intersection of the `U B (c|ε)` over `ε ∈ Lim γ_c`.

The main results are:

* `isOpen_U`, `isClosed_U` (C1): for a node `c`, `U B c` is clopen;
* `pt_mem_V`, `U_subset_U`, `disjoint_U_of_not_le`, `le_of_pt_mem_U` (C2);
* `isOpen_W` (C3);
* `notMem_closure_D` (C4) and `isClosed_D` (C5);
* `isClosed_nodePoints` (C6): the set of points of nodes is closed;
* `isOpen_O`, `mem_O_self`, `disjoint_O_endPoints` and `nodePoints_disjoint_closure_endPoints`
  (C7): the points of nodes are not in the closure of the points of ends.

All topological statements refer to the box topology `boxTopology fun _ : Idx => ℕ∞`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set Topology
open OmegaOne (toOrd)
open BoxProduct (boxTopology nbhd mem_nbhd_self isOpen_nbhd exists_nbhd_subset eq_of_mem_nbhd
  nbhd_antitone)
open scoped Ordinal

/-- The box topology on `Idx → ℕ∞`. -/
local notation "𝒯" => boxTopology fun _ : Idx => ℕ∞

/-! ### Neighbourhoods in the box product -/

/-- A set is open in the box topology if it contains a basic neighbourhood of each of its
points. -/
theorem isOpen_of_forall_nbhd {S : Set (Idx → ℕ∞)}
    (h : ∀ x ∈ S, ∃ k : Idx → ℕ, nbhd x k ⊆ S) : IsOpen[𝒯] S := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  refine isOpen_iff_mem_nhds.2 fun x hx => ?_
  obtain ⟨k, hk⟩ := h x hx
  exact Filter.mem_of_superset ((isOpen_nbhd x k).mem_nhds (mem_nbhd_self x k)) hk

/-- A set is closed in the box topology if each point outside it has a basic neighbourhood
missing it. -/
theorem isClosed_of_forall_nbhd {S : Set (Idx → ℕ∞)}
    (h : ∀ x ∉ S, ∃ k : Idx → ℕ, nbhd x k ⊆ Sᶜ) : IsClosed[𝒯] S := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  exact isOpen_compl_iff.1 (isOpen_of_forall_nbhd h)

/-- Closure in the box topology: every basic neighbourhood meets the set. -/
theorem mem_closure_iff_nbhd {S : Set (Idx → ℕ∞)} {x : Idx → ℕ∞} :
    x ∈ closure[𝒯] S ↔ ∀ k : Idx → ℕ, (nbhd x k ∩ S).Nonempty := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  rw [mem_closure_iff_nhds]
  refine ⟨fun h k => h _ ((isOpen_nbhd x k).mem_nhds (mem_nbhd_self x k)), fun h t ht => ?_⟩
  obtain ⟨k, hk⟩ := exists_nbhd_subset ht
  exact (h k).mono (inter_subset_inter_left _ hk)

/-- A point of `OmegaOne` at a countable ordinal. -/
theorem exists_toOrd_eq {ε : Ordinal.{0}} (h : ε < ω₁) : ∃ e : OmegaOne, toOrd e = ε :=
  ⟨OmegaOne.mk ⟨ε, h⟩, OmegaOne.toOrd_mk _⟩

/-! ### The sets `U`, `V`, `D` and `W` -/

variable (P : Set (Set OmegaOne)) (B : Set OmegaOne → Idx → ℕ)

/-- The value `M_{c|e}((e, b), n_e)` at column `b` of row `e` (the value of `pt B c` there when
`e ∈ Lim γ_c` and `b ∈ u_c e`). -/
def rowVal (c : Code) (e b : OmegaOne) : ℕ :=
  M B (c.restrict (toOrd e)) (.inr (e, b)) (idx c.r (toOrd e))

/-- The deviation set: the positions of row `0` below `γ_c` where `x` differs from `pt B c`. -/
def dev (c : Code) (x : Idx → ℕ∞) : Set OmegaOne :=
  {y | toOrd y < c.γ ∧ x (.inl y) ≠ pt B c (.inl y)}

/-- Conditions (U1) and (U2): on each row `e ∈ Lim γ_c`, `x` equals `rowVal` at the columns of
`u_c e` and is above it at the others. -/
def RowCond (c : Code) (x : Idx → ℕ∞) : Prop :=
  ∀ e b, toOrd e ∈ Lim c.γ → (b ∈ c.u (toOrd e) → x (.inr (e, b)) = rowVal B c e b) ∧
    (b ∉ c.u (toOrd e) → ((rowVal B c e b + 1 : ℕ) : ℕ∞) ≤ x (.inr (e, b)))

/-- The set `U(c)`: (U1), (U2), and (U3) the deviation set is finite and consists of isolated
ordinals. -/
def U (c : Code) : Set (Idx → ℕ∞) :=
  {x | RowCond B c x ∧ (dev B c x).Finite ∧ ∀ y ∈ dev B c x, ¬ IsSuccLimit (toOrd y)}

/-- The set `V(c)`: the points of `U(c)` that are at least `pt B c` on row `0` below `γ_c`. -/
def V (c : Code) : Set (Idx → ℕ∞) :=
  {x | x ∈ U B c ∧ ∀ y, toOrd y < c.γ → pt B c (.inl y) ≤ x (.inl y)}

/-- The set `D(c)`: the union of the `V(d)` over the nodes `d` with `c ≺ d`. -/
def D (c : Code) : Set (Idx → ℕ∞) :=
  {x | ∃ d, d.IsNode P ∧ c.Lt d ∧ x ∈ V B d}

/-- The set `W(c)`: the intersection of the `U(c|ε)` over `ε ∈ Lim γ_c`. -/
def W (c : Code) : Set (Idx → ℕ∞) :=
  ⋂ ε ∈ Lim c.γ, U B (c.restrict ε)

/-- The neighbourhood code used for `U(c)`: it bounds row `0` by `pt B c + 1` and each column by
`rowVal + 1`. -/
def kU (c : Code) : Idx → ℕ
  | .inl y => (pt B c (.inl y)).toNat + 1
  | .inr (e, b) => rowVal B c e b + 1

/-- The points of the nodes. -/
def nodePoints : Set (Idx → ℕ∞) := {x | ∃ c, c.IsNode P ∧ x = pt B c}

/-- The points of the ends. -/
def endPoints : Set (Idx → ℕ∞) := {x | ∃ c, c.IsEnd P ∧ x = pt B c}

/-- The open set `O_c := U(c) \ D(c)` of C7. -/
def O (c : Code) : Set (Idx → ℕ∞) := U B c \ D P B c

variable {P B}
variable {c d : Code} {x y : Idx → ℕ∞} {k : Idx → ℕ} {ε : Ordinal.{0}}

/-- `pt B c` at a column `b ∈ u e` of a row `e ∈ Lim γ_c` is `rowVal`. -/
theorem pt_inr_eq_rowVal {e b : OmegaOne} (he : toOrd e ∈ Lim c.γ) (hb : b ∈ c.u (toOrd e)) :
    pt B c (.inr (e, b)) = rowVal B c e b :=
  pt_inr_of_mem he hb

/-- `rowVal` agrees for `c ≼ d` on the rows of `c`. -/
theorem Code.Le.rowVal_eq (h : c.Le d) {e : OmegaOne} (he : toOrd e ∈ Lim c.γ) (b : OmegaOne) :
    rowVal B d e b = rowVal B c e b := by
  rw [rowVal, rowVal, h.M_restrict_eq he.2.le, h.idx_eq he]

/-- `V(c) ⊆ U(c)`. -/
theorem V_subset_U : V B c ⊆ U B c := fun _ hx => hx.1

/-- A point of `U(c)` agrees with `pt B c` at the limit positions of row `0` below `γ_c`. -/
theorem eq_pt_of_mem_U (hx : x ∈ U B c) {y : OmegaOne} (hy : toOrd y < c.γ)
    (hl : IsSuccLimit (toOrd y)) : x (.inl y) = pt B c (.inl y) := by
  by_contra hne
  exact hx.2.2 y ⟨hy, hne⟩ hl

/-! ### C1: `U(c)` is clopen -/

/-- (U1), (U2) pass to the points of a neighbourhood whose code dominates `rowVal + 1`. -/
theorem RowCond.of_mem_nbhd (hx : RowCond B c x) (hy : y ∈ nbhd x k)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : RowCond B c y := by
  intro e b he
  obtain ⟨h1, h2⟩ := hx e b he
  refine ⟨fun hb => ?_, fun hb => ?_⟩
  · rw [eq_of_mem_nbhd hy (by rw [h1 hb]; exact ENat.natCast_ne_top _)]
    exact h1 hb
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · exact (Nat.cast_le.2 (hk e b)).trans ((hy _).2 hxt)
    · rw [eq_of_mem_nbhd hy hxt]
      exact h2 hb

/-- (U1), (U2) pass back from the points of a neighbourhood whose code dominates
`rowVal + 1`. -/
theorem RowCond.of_mem_nbhd_rev (hy : RowCond B c y) (hyx : y ∈ nbhd x k)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : RowCond B c x := by
  intro e b he
  obtain ⟨h1, h2⟩ := hy e b he
  refine ⟨fun hb => ?_, fun hb => ?_⟩
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · have := (hyx _).2 hxt
      rw [h1 hb, Nat.cast_le] at this
      exact absurd (hk e b) (by omega)
    · rw [← eq_of_mem_nbhd hyx hxt]
      exact h1 hb
  · by_cases hxt : x (.inr (e, b)) = ⊤
    · rw [hxt]
      exact le_top
    · rw [← eq_of_mem_nbhd hyx hxt]
      exact h2 hb

/-- For a node, the deviation set can only shrink in a basic neighbourhood. -/
theorem dev_subset_of_mem_nbhd (hc : c.IsNode P) (hy : y ∈ nbhd x k) :
    dev B c y ⊆ dev B c x := by
  rintro z ⟨hz, hne⟩
  refine ⟨hz, fun heq => hne ?_⟩
  rw [eq_of_mem_nbhd hy (by rw [heq]; exact pt_inl_ne_top hc hz), heq]

/-- For a node, the deviation set can only grow in a basic neighbourhood whose code dominates
`kU`. -/
theorem dev_subset_of_mem_nbhd_kU (hc : c.IsNode P) (hy : y ∈ nbhd x k) (hk : kU B c ≤ k) :
    dev B c x ⊆ dev B c y := by
  rintro z ⟨hz, hne⟩
  refine ⟨hz, fun heq => ?_⟩
  by_cases hxt : x (.inl z) = ⊤
  · have h1 := (hy (.inl z)).2 hxt
    have h2 : (pt B c (.inl z)).toNat + 1 ≤ k (.inl z) := hk (.inl z)
    obtain ⟨m, hm⟩ := ENat.ne_top_iff_exists.1 (pt_inl_ne_top (B := B) hc hz)
    rw [heq, ← hm, Nat.cast_le] at h1
    rw [← hm, ENat.toNat_natCast] at h2
    omega
  · exact hne (by rw [← eq_of_mem_nbhd hy hxt]; exact heq)

/-- **C1**: for a node `c` and `x ∈ U(c)`, every basic neighbourhood of `x` whose code dominates
`rowVal + 1` lies in `U(c)`. -/
theorem nbhd_subset_U (hc : c.IsNode P) (hx : x ∈ U B c)
    (hk : ∀ e b, rowVal B c e b + 1 ≤ k (.inr (e, b))) : nbhd x k ⊆ U B c :=
  fun _ hy => ⟨hx.1.of_mem_nbhd hy hk, hx.2.1.subset (dev_subset_of_mem_nbhd hc hy),
    fun z hz => hx.2.2 z (dev_subset_of_mem_nbhd hc hy hz)⟩

/-- **C1**: for a node `c` and `x ∉ U(c)`, the basic neighbourhood of `x` with code `kU B c`
misses `U(c)`. -/
theorem nbhd_kU_subset_compl_U (hc : c.IsNode P) (hx : x ∉ U B c) :
    nbhd x (kU B c) ⊆ (U B c)ᶜ := fun _ hy hyU =>
  hx ⟨hyU.1.of_mem_nbhd_rev hy fun _ _ => le_rfl,
    hyU.2.1.subset (dev_subset_of_mem_nbhd_kU hc hy le_rfl),
    fun z hz => hyU.2.2 z (dev_subset_of_mem_nbhd_kU hc hy le_rfl hz)⟩

/-- **C1**: `U(c)` is open for a node `c`. -/
theorem isOpen_U (hc : c.IsNode P) : IsOpen[𝒯] (U B c) :=
  isOpen_of_forall_nbhd fun _ hx => ⟨kU B c, nbhd_subset_U hc hx fun _ _ => le_rfl⟩

/-- **C1**: `U(c)` is closed for a node `c`. -/
theorem isClosed_U (hc : c.IsNode P) : IsClosed[𝒯] (U B c) :=
  isClosed_of_forall_nbhd fun _ hx => ⟨kU B c, nbhd_kU_subset_compl_U hc hx⟩

/-! ### C2: points, inclusions and branching -/

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `pt B d ∈ V(c)`. (No hypothesis on `c` is
needed; for an end `d` this is step 1 of C7.) -/
theorem pt_mem_V (hd : d.IsPrecode P) (h : c.Le d) : pt B d ∈ V B c := by
  refine ⟨⟨fun e b he => ⟨fun hb => ?_, fun hb => ?_⟩, h.finite_setOf_pt_inl_ne hd,
    fun y hy => h.not_isSuccLimit_of_pt_inl_ne hd hy.1 hy.2⟩, fun y hy => h.pt_inl_le hy⟩
  · rw [h.pt_inr_eq he, pt_inr_eq_rowVal he hb]
  · rw [h.pt_inr_eq he, pt_inr_eq_top_of_notMem_u hb]
    exact le_top

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `pt B d ∈ U(c)`. -/
theorem pt_mem_U (hd : d.IsPrecode P) (h : c.Le d) : pt B d ∈ U B c :=
  (pt_mem_V hd h).1

/-- **C2(d)**: the point of a precode lies in its own `V`. -/
theorem Code.IsPrecode.pt_mem_V (hc : c.IsPrecode P) : pt B c ∈ V B c :=
  Lawrence.pt_mem_V hc (Code.Le.refl c)

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `U(d) ⊆ U(c)`. -/
theorem U_subset_U (hd : d.IsPrecode P) (h : c.Le d) : U B d ⊆ U B c := by
  rintro x ⟨hr, hf, hl⟩
  have hsub : dev B c x ⊆
      dev B d x ∪ {y | toOrd y < c.γ ∧ pt B d (.inl y) ≠ pt B c (.inl y)} := by
    rintro y ⟨hy, hne⟩
    by_cases heq : x (.inl y) = pt B d (.inl y)
    · exact Or.inr ⟨hy, fun h' => hne (heq.trans h')⟩
    · exact Or.inl ⟨hy.trans_le h.γ_le, heq⟩
  refine ⟨fun e b he => ?_, (hf.union (h.finite_setOf_pt_inl_ne hd)).subset hsub, fun y hy => ?_⟩
  · obtain ⟨h1, h2⟩ := hr e b (Lim_mono h.γ_le he)
    rw [h.rowVal_eq he, ← h.u_eqOn he] at h1 h2
    exact ⟨h1, h2⟩
  · rcases hsub hy with hy' | hy'
    · exact hl y hy'
    · exact h.not_isSuccLimit_of_pt_inl_ne hd hy'.1 hy'.2

/-- **C2(a)**: if `c ≼ d` with `d` a precode, then `V(d) ⊆ U(c)`. -/
theorem V_subset_U_of_le (hd : d.IsPrecode P) (h : c.Le d) : V B d ⊆ U B c :=
  V_subset_U.trans (U_subset_U hd h)

/-- **C2(b)**: if two precodes `c`, `d` have equivalent restrictions to a common level
`ε ∈ Lim γ_c ∩ Lim γ_d` and disagree at `ε`, then `U(c)` and `U(d)` are disjoint. -/
theorem disjoint_U_of_disagree (hc : c.IsPrecode P) (hd : d.IsPrecode P) (hεc : ε ∈ Lim c.γ)
    (hεd : ε ∈ Lim d.γ) (heq : (c.restrict ε).Equiv (d.restrict ε))
    (hne : c.r ε ≠ d.r ε ∨ c.u ε ≠ d.u ε) : Disjoint (U B c) (U B d) := by
  obtain ⟨e, he⟩ := exists_toOrd_eq (hεc.2.trans hc.lt_omega_one)
  have hM : M B (c.restrict ε) = M B (d.restrict ε) := heq.M_eq
  have hec : toOrd e ∈ Lim c.γ := he ▸ hεc
  have hed : toOrd e ∈ Lim d.γ := he ▸ hεd
  rw [Set.disjoint_left]
  intro x hxc hxd
  by_cases hr : c.r ε = d.r ε
  · have hu : c.u ε ≠ d.u ε := hne.resolve_left (not_not.2 hr)
    have hidx : idx c.r ε = idx d.r ε := idx_congr (heq.le.r_eqOn : EqOn c.r d.r (Lim ε)) hr
    have hrow : ∀ b, rowVal B c e b = rowVal B d e b := fun b => by
      unfold rowVal
      rw [he, hM, hidx]
    obtain ⟨b, hb⟩ : ∃ b, ¬ (b ∈ c.u ε ↔ b ∈ d.u ε) := by
      by_contra h
      push Not at h
      exact hu (Set.ext h)
    by_cases hbc : b ∈ c.u ε
    · have hbd : b ∉ d.u ε := fun h => hb ⟨fun _ => h, fun _ => hbc⟩
      have h1 := (hxc.1 e b hec).1 (by rw [he]; exact hbc)
      have h2 := (hxd.1 e b hed).2 (by rw [he]; exact hbd)
      rw [h1, ← hrow, Nat.cast_le] at h2
      omega
    · have hbd : b ∈ d.u ε := by
        by_contra h
        exact hb ⟨fun h' => absurd h' hbc, fun h' => absurd h' h⟩
      have h1 := (hxd.1 e b hed).1 (by rw [he]; exact hbd)
      have h2 := (hxc.1 e b hec).2 (by rw [he]; exact hbc)
      rw [h1, hrow, Nat.cast_le] at h2
      omega
  · have h1 := eq_pt_of_mem_U hxc hec.2 hec.1
    have h2 := eq_pt_of_mem_U hxd hed.2 hed.1
    rw [pt_inl_of_mem_Lim hc hec] at h1
    rw [pt_inl_of_mem_Lim hd hed, h1, he, hM, Nat.cast_inj] at h2
    have hfd : FiniteFibres (d.restrict ε).γ (d.restrict ε).r :=
      hd.precode.finiteFibres_of_mem ε hεd
    have hi : idx c.r ε = idx d.r ε := M_injective hfd h2
    have hσ : sigma c.r ε = sigma d.r ε := heq.sigma_eq
    refine hr ?_
    rw [← hc.precode.sigma_idx hεc, ← hd.precode.sigma_idx hεd, hσ, hi]

/-- **C2(b)**: the sets `U` of two incomparable precodes are disjoint. -/
theorem disjoint_U_of_not_le (hc : c.IsPrecode P) (hd : d.IsPrecode P)
    (h : ¬ (c.Le d ∨ d.Le c)) : Disjoint (U B c) (U B d) := by
  obtain ⟨ε, hε, hne, -, heq, -⟩ := Code.exists_least_disagreement hc hd h
  exact disjoint_U_of_disagree hc hd (Lim_mono (min_le_left _ _) hε)
    (Lim_mono (min_le_right _ _) hε) heq hne

/-- **C2(c)**: for precodes, `pt B d ∈ U(c)` implies `c ≼ d`. -/
theorem le_of_pt_mem_U (hc : c.IsPrecode P) (hd : d.IsPrecode P) (h : pt B d ∈ U B c) :
    c.Le d := by
  by_contra hcd
  by_cases hdc : d.Le c
  · rcases hdc.γ_le.lt_or_eq with hlt | heq
    · obtain ⟨e, he⟩ := exists_toOrd_eq hd.lt_omega_one
      have hmem : toOrd e ∈ Lim c.γ := he ▸ ⟨hd.isSuccLimit, hlt⟩
      have := eq_pt_of_mem_U h hmem.2 hmem.1
      rw [pt_inl_eq_top (he ▸ le_rfl : d.γ ≤ toOrd e), pt_inl_of_mem_Lim hc hmem] at this
      exact ENat.natCast_ne_top _ this.symm
    · exact hcd ⟨heq.ge, fun x hx => (hdc.r_eqOn (by rwa [heq])).symm,
        fun x hx => (hdc.u_eqOn (by rwa [heq])).symm⟩
  · exact Set.disjoint_left.1 (disjoint_U_of_not_le hc hd (not_or.2 ⟨hcd, hdc⟩)) h
      (pt_mem_U hd (Code.Le.refl d))

/-- **C2(d)**: for precodes, `pt B d ∈ U(c) ↔ c ≼ d`. -/
theorem pt_mem_U_iff (hc : c.IsPrecode P) (hd : d.IsPrecode P) : pt B d ∈ U B c ↔ c.Le d :=
  ⟨le_of_pt_mem_U hc hd, pt_mem_U hd⟩

/-- **C2(d)**: for precodes, `U(d) ⊆ U(c) ↔ c ≼ d`. -/
theorem U_subset_U_iff (hc : c.IsPrecode P) (hd : d.IsPrecode P) : U B d ⊆ U B c ↔ c.Le d :=
  ⟨fun h => le_of_pt_mem_U hc hd (h (pt_mem_U hd (Code.Le.refl d))), U_subset_U hd⟩


/-! ### C3: `W(c)` is open -/

/-- Membership in `W(c)`. -/
theorem mem_W : x ∈ W B c ↔ ∀ ε ∈ Lim c.γ, x ∈ U B (c.restrict ε) := mem_iInter₂

/-- **C3**: `W(c)` is open for every precode `c`. -/
theorem isOpen_W (hc : c.IsPrecode P) : IsOpen[𝒯] (W B c) := by
  refine isOpen_of_forall_nbhd fun x hx => ⟨kU B c, fun y hy => ?_⟩
  rw [mem_W] at hx ⊢
  exact fun ε hε => nbhd_subset_U (hc.restrict hε) (hx ε hε) (fun _ _ => le_rfl) hy

/-- The point of a precode lies in its `W`. -/
theorem pt_mem_W (hc : c.IsPrecode P) : pt B c ∈ W B c :=
  mem_W.2 fun _ hε => pt_mem_U hc (Code.restrict_le hε.2.le)

/-! ### C4 and C5: `D(c)` is closed -/

/-- `D(c) ⊆ U(c)`. -/
theorem D_subset_U : D P B c ⊆ U B c := fun _ ⟨_, hd, hcd, hz⟩ =>
  V_subset_U_of_le hd.toIsPrecode hcd.le hz

/-- If `c ≺ d` with `c` a node and `d` a precode, then `d` lies above the successor of `c` at
level `n_{γ_c}(d)` with column set `u_d γ_c`. -/
theorem Code.IsNode.succ_le (hc : c.IsNode P) (hd : d.IsPrecode P) (h : c.Lt d) :
    (c.succ (idx d.r c.γ) (d.u c.γ)).Le d := by
  have hγ : c.γ ∈ Lim d.γ := ⟨hc.isSuccLimit, h.lt⟩
  refine ⟨add_omega0_le_of_lt hd.isSuccLimit h.lt, fun ε hε => ?_, fun ε hε => ?_⟩
  · rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at hε
    rcases hε with rfl | hε
    · rw [Code.succ_r, succFun_self, ← hd.precode.sigma_idx hγ]
      exact (congrFun h.le.restrict_equiv.sigma_eq _).symm
    · rw [Code.succ_r, succFun_eqOn _ hε]
      exact h.le.r_eqOn hε
  · rw [Code.succ_γ, Lim_add_omega0 hc.isSuccLimit] at hε
    rcases hε with rfl | hε
    · rw [Code.succ_u_self]
    · rw [Code.succ_u, Function.update_of_ne hε.2.ne]
      exact h.le.u_eqOn hε

/-- For `c ≺ d` with `c` a node and `d` a node, the points of `V(d)` take the value
`M_c(γ_c, n_{γ_c}(d))` at position `γ_c` of row `0`. -/
theorem eq_M_of_mem_V (hc : c.IsNode P) (hd : d.IsNode P) (h : c.Lt d) {g : OmegaOne}
    (hg : toOrd g = c.γ) (hx : x ∈ V B d) : x (.inl g) = M B c (.inl g) (idx d.r c.γ) := by
  rw [eq_pt_of_mem_U hx.1 (hg ▸ h.lt) (hg ▸ hc.isSuccLimit),
    h.pt_inl_eq_M hd.toIsPrecode hc.isSuccLimit hg]

/-- **C4** (Lawrence's Lemma 5): if `c` is a node, `x ∈ U(c)` and `x` is `⊤` at position `γ_c`
of row `0`, then `x` is not in the closure of `D(c)`. -/
theorem notMem_closure_D (hc : c.IsNode P) {g : OmegaOne} (hg : toOrd g = c.γ)
    (hx : x ∈ U B c) (htop : x (.inl g) = ⊤) : x ∉ closure[𝒯] (D P B c) := by
  have hf := hc.finiteFibres
  have hr := hc.precode.toRegressive
  obtain ⟨m, hm⟩ : ∃ m, ∀ j, m ≤ j → ∀ y : OmegaOne, toOrd y = sigma c.r c.γ j →
      x (.inl y) = pt B c (.inl y) := by
    have hfin : {j | sigma c.r c.γ j ∈ toOrd '' dev B c x}.Finite :=
      (hx.2.1.image toOrd).preimage (injective_sigma hf).injOn
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, fun j hj y hy => ?_⟩
    by_contra hne
    have hj' : j ∈ {j | sigma c.r c.γ j ∈ toOrd '' dev B c x} :=
      ⟨y, ⟨hy ▸ sigma_lt hr hf j, hne⟩, hy⟩
    exact absurd (hN hj') (by omega)
  rw [mem_closure_iff_nbhd]
  intro hcl
  obtain ⟨k, hk⟩ : ∃ k : Idx → ℕ, k (.inl g) = M B c (.inl g) m := ⟨fun _ => _, rfl⟩
  obtain ⟨x', hx'k, d, hd, hcd, hx'V⟩ := hcl k
  have hγ : c.γ ∈ Lim d.γ := ⟨hc.isSuccLimit, hcd.lt⟩
  have h4 := (hx'k (.inl g)).2 htop
  rw [eq_M_of_mem_V hc hd hcd hg hx'V, hk, Nat.cast_le] at h4
  have hmn : m ≤ idx d.r c.γ := (M_strictMono hf).le_iff_le.1 h4
  have hrd : d.r c.γ = sigma c.r c.γ (idx d.r c.γ) := by
    rw [← hd.precode.sigma_idx hγ]
    exact congrFun hcd.le.restrict_equiv.sigma_eq _
  obtain ⟨y, hy⟩ := exists_toOrd_eq ((sigma_lt hr hf (idx d.r c.γ)).trans hc.lt_omega_one)
  have hyc : toOrd y < c.γ := hy ▸ sigma_lt hr hf _
  have h5 : pt B c (.inl y) + 1 ≤ pt B d (.inl y) := by
    rw [hcd.le.pt_inl_eq_add hyc]
    gcongr
    exact Set.one_le_encard_iff_nonempty.2 ⟨c.γ, hγ, le_rfl, hrd.trans hy.symm⟩
  have h6 := hx'V.2 y (hyc.trans hcd.lt)
  have h7 := hm _ hmn y hy
  have hfin := pt_inl_ne_top (B := B) hc hyc
  rw [eq_of_mem_nbhd hx'k (h7 ▸ hfin), h7] at h6
  exact lt_irrefl _ ((ENat.add_one_le_iff hfin).1 (h5.trans h6))

/-- **C5** (Lawrence's Lemma 6): `D(c)` is closed for every node `c`. -/
theorem isClosed_D (hc : c.IsNode P) : IsClosed[𝒯] (D P B c) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  refine isClosed_of_closure_subset fun x hxcl => ?_
  have hx := mem_closure_iff_nbhd.1 hxcl
  have hxU : x ∈ U B c := by
    by_contra hxU
    obtain ⟨z, hz, hzD⟩ := hx (kU B c)
    exact nbhd_kU_subset_compl_U hc hxU hz (D_subset_U hzD)
  obtain ⟨g, hg⟩ := exists_toOrd_eq hc.lt_omega_one
  have hfin : x (.inl g) ≠ ⊤ := fun htop => notMem_closure_D hc hg hxU htop hxcl
  obtain ⟨x₀, hx₀, d₀, hd₀, hcd₀, hx₀V⟩ := hx 0
  obtain ⟨n, hn⟩ : ∃ n, n = idx d₀.r c.γ := ⟨_, rfl⟩
  have ha : x (.inl g) = M B c (.inl g) n := by
    rw [← eq_of_mem_nbhd hx₀ hfin, eq_M_of_mem_V hc hd₀ hcd₀ hg hx₀V, hn]
  obtain ⟨v, hv⟩ : ∃ v : Set OmegaOne, v = {b | x (.inr (g, b)) = M B c (.inr (g, b)) n} :=
    ⟨_, rfl⟩
  obtain ⟨k, hk⟩ : ∃ k : Idx → ℕ, ∀ e b, k (.inr (e, b)) = M B c (.inr (e, b)) n + 1 :=
    ⟨Sum.elim (fun _ => 0) fun p => M B c (.inr p) n + 1, fun _ _ => rfl⟩
  have claim : ∀ d, d.IsNode P → c.Lt d → ∀ z ∈ nbhd x k, z ∈ V B d →
      idx d.r c.γ = n ∧ d.u c.γ = v := by
    intro d hd hcd z hzk hzV
    have hi : idx d.r c.γ = n := by
      have := eq_M_of_mem_V hc hd hcd hg hzV
      rw [eq_of_mem_nbhd hzk hfin, ha, Nat.cast_inj] at this
      exact (M_injective hc.finiteFibres this).symm
    refine ⟨hi, Set.ext fun b => ?_⟩
    have hgL : toOrd g ∈ Lim d.γ := hg ▸ (⟨hc.isSuccLimit, hcd.lt⟩ : c.γ ∈ Lim d.γ)
    have hrow : rowVal B d g b = M B c (.inr (g, b)) n := by
      rw [rowVal, hg, hcd.le.restrict_equiv.M_eq, hi]
    obtain ⟨h1, h2⟩ := hzV.1.1 g b hgL
    rw [hrow, hg] at h1 h2
    rw [hv]
    change b ∈ d.u c.γ ↔ x (.inr (g, b)) = M B c (.inr (g, b)) n
    constructor
    · intro hb
      have hz := h1 hb
      by_cases hxt : x (.inr (g, b)) = ⊤
      · have := (hzk (.inr (g, b))).2 hxt
        rw [hz, Nat.cast_le, hk] at this
        omega
      · rw [← eq_of_mem_nbhd hzk hxt]
        exact hz
    · intro hb
      by_contra hbd
      have hz := h2 hbd
      rw [eq_of_mem_nbhd hzk (by rw [hb]; exact ENat.natCast_ne_top _), hb, Nat.cast_le] at hz
      omega
  obtain ⟨x₁, hx₁k, d₁, hd₁, hcd₁, hx₁V⟩ := hx k
  have hvP : v ∈ P := (claim d₁ hd₁ hcd₁ x₁ hx₁k hx₁V).2 ▸ hd₁.mem c.γ ⟨hc.isSuccLimit, hcd₁.lt⟩
  have hg' : (c.succ n v).IsNode P := hc.succ n hvP
  have hle : ∀ d, d.IsNode P → c.Lt d → ∀ z ∈ nbhd x k, z ∈ V B d → (c.succ n v).Le d := by
    intro d hd hcd z hzk hzV
    obtain ⟨hi, hu⟩ := claim d hd hcd z hzk hzV
    rw [← hi, ← hu]
    exact hc.succ_le hd.toIsPrecode hcd
  have hxU' : x ∈ U B (c.succ n v) := by
    by_contra hxU'
    obtain ⟨z, hz, d, hd, hcd, hzV⟩ := hx (k ⊔ kU B (c.succ n v))
    have hzk : z ∈ nbhd x k := nbhd_antitone x le_sup_left hz
    exact nbhd_kU_subset_compl_U hg' hxU' (nbhd_antitone x le_sup_right hz)
      (V_subset_U_of_le hd.toIsPrecode (hle d hd hcd z hzk hzV) hzV)
  refine ⟨c.succ n v, hg', c.lt_succ n v, hxU', fun y hy => ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  obtain ⟨z, hz, d, hd, hcd, hzV⟩ := hx k
  have hgd := hle d hd hcd z hz hzV
  have := (hgd.pt_inl_le hy).trans (hzV.2 y (hy.trans_le hgd.γ_le))
  rw [eq_of_mem_nbhd hz hlt.ne_top] at this
  exact not_le.2 hlt this


/-! ### C6: the points of the nodes form a closed set -/

/-- If `c ≼ d` and all fibres of `d` are finite, so are those of `c`. -/
theorem Code.Le.finiteFibres (h : c.Le d) (hd : FiniteFibres d.γ d.r) : FiniteFibres c.γ c.r :=
  fun β => (hd β).subset (by rw [h.fib_eq_union β]; exact subset_union_left)

/-- An end lies below no node. -/
theorem Code.IsEnd.not_le_node (hc : c.IsEnd P) (hd : d.IsNode P) : ¬ c.Le d := fun h => by
  obtain ⟨β, hβ⟩ := hc.exists_infinite
  exact hβ (h.finiteFibres hd.finiteFibres β)

/-- **C6** (Lawrence's Theorem 6): the set of points of the nodes is closed in the box
product. -/
theorem isClosed_nodePoints : IsClosed[𝒯] (nodePoints P B) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  have : T1Space (Idx → ℕ∞) := BoxProduct.t1Space
  refine isClosed_of_closure_subset fun x hxcl => ?_
  have key : ∀ O : Set (Idx → ℕ∞), IsOpen O → x ∈ O → (∀ c, c.IsNode P → pt B c ∉ O) →
      False := by
    intro O hO hxO hmiss
    obtain ⟨z, hzO, c, hc, rfl⟩ := mem_closure_iff.1 hxcl O hO hxO
    exact hmiss c hc hzO
  have hroot := rootCode_isNode P
  have hxroot : x ∈ U B rootCode := by
    by_contra h
    exact key _ (isClosed_U hroot).isOpen_compl h fun c hc hcU =>
      hcU (pt_mem_U hc.toIsPrecode (rootCode_le hc.toIsPrecode))
  -- The nodes whose `U` contains `x` form a chain.
  let C : Set Code := {c | c.IsNode P ∧ x ∈ U B c}
  have hP : ∀ c ∈ C, c.IsPrecode P := fun c hc => hc.1.toIsPrecode
  have hC : ∀ c ∈ C, ∀ d ∈ C, c.Le d ∨ d.Le c := fun c hc d hd => by
    by_contra h
    exact Set.disjoint_left.1 (disjoint_U_of_not_le (hP c hc) (hP d hd) h) hc.2 hd.2
  have hcx := isPrecode_chainSup hP hC ⟨rootCode, hroot, hxroot⟩
  by_cases hatt : ∃ c ∈ C, c.γ = (chainSup C).γ
  · -- The height is attained by some `c`: then `U(c) \ D(c)` meets the node points only in
    -- `pt c`.
    obtain ⟨c, hcC, hcγ⟩ := hatt
    have hc := hcC.1
    by_contra hxT
    refine key ((U B c \ D P B c) \ ({pt B c} : Set (Idx → ℕ∞)))
      (((isOpen_U hc).sdiff (isClosed_D hc)).sdiff isClosed_singleton)
      ⟨⟨hcC.2, ?_⟩, fun h => hxT ⟨c, hc, h⟩⟩ ?_
    · rintro ⟨d, hd, hcd, hxV⟩
      have := γ_le_chainSup hP (⟨hd, hxV.1⟩ : d ∈ C)
      rw [← hcγ] at this
      exact absurd hcd.lt (not_lt.2 this)
    · rintro d hd ⟨⟨hdU, hdD⟩, hdne⟩
      have hcd := le_of_pt_mem_U hc.toIsPrecode hd.toIsPrecode hdU
      rcases hcd.γ_le.lt_or_eq with hlt | heq
      · exact hdD ⟨d, hd, ⟨hcd, hlt⟩, hd.toIsPrecode.pt_mem_V⟩
      · exact hdne (Code.equiv_of_eqOn heq hcd.r_eqOn hcd.u_eqOn).pt_eq.symm
  · -- The height is not attained (repair R1): it is a limit of limits.
    push Not at hatt
    have hlt : ∀ c ∈ C, c.γ < (chainSup C).γ := fun c hc =>
      (γ_le_chainSup hP hc).lt_of_ne (hatt c hc)
    have hR1 : ∀ ε ∈ Lim (chainSup C).γ, ε + ω ∈ Lim (chainSup C).γ := fun ε hε =>
      ⟨Ordinal.isSuccLimit_add ε Ordinal.isSuccLimit_omega0, add_omega0_lt_chainSup hP hlt hε⟩
    -- `x ∈ W(c_x)`.
    have hxW : x ∈ W B (chainSup C) := by
      rw [mem_W]
      intro ε hε
      obtain ⟨c, hcC, hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
      have hle : ((chainSup C).restrict ε).Le c :=
        ⟨hεc.2.le, fun δ hδ => chainSup_r_eq hC hcC (Lim_mono hεc.2.le hδ),
          fun δ hδ => chainSup_u_eq hC hcC (Lim_mono hεc.2.le hδ)⟩
      exact U_subset_U hcC.1.toIsPrecode hle hcC.2
    -- Every node whose point lies in `W(c_x)` lies above `c_x`.
    have habove : ∀ d, d.IsNode P → pt B d ∈ W B (chainSup C) → (chainSup C).Le d := by
      intro d hd hdW
      rw [mem_W] at hdW
      have hle : ∀ ε ∈ Lim (chainSup C).γ, ((chainSup C).restrict (ε + ω)).Le d := fun ε hε =>
        le_of_pt_mem_U (hcx.restrict (hR1 ε hε)).toIsPrecode hd.toIsPrecode (hdW _ (hR1 ε hε))
      have hεmem : ∀ ε ∈ Lim (chainSup C).γ, ε ∈ Lim ((chainSup C).restrict (ε + ω)).γ :=
        fun ε hε => ⟨hε.1, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
      refine ⟨?_, fun ε hε => (hle ε hε).r_eqOn (hεmem ε hε),
        fun ε hε => (hle ε hε).u_eqOn (hεmem ε hε)⟩
      by_contra hγ
      rw [not_le] at hγ
      exact absurd (hle _ ⟨hd.isSuccLimit, hγ⟩).γ_le
        (not_le.2 (lt_add_of_pos_right _ Ordinal.omega0_pos))
    rcases hcx.isNode_or_isEnd with hnode | hend
    · have hxU : x ∉ U B (chainSup C) := fun h => lt_irrefl _ (hlt _ ⟨hnode, h⟩)
      refine (key _ ((isOpen_W hcx).sdiff (isClosed_U hnode)) ⟨hxW, hxU⟩ ?_).elim
      rintro d hd ⟨hdW, hdU⟩
      exact hdU (pt_mem_U hd.toIsPrecode (habove d hd hdW))
    · exact (key _ (isOpen_W hcx) hxW fun d hd hdW => hend.not_le_node hd (habove d hd hdW)).elim

/-! ### C7: the points of the nodes are not in the closure of the points of the ends -/

/-- **C7**: `O_c = U(c) \ D(c)` is open for every node `c`. -/
theorem isOpen_O (hc : c.IsNode P) : IsOpen[𝒯] (O P B c) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  exact (isOpen_U hc).sdiff (isClosed_D hc)

/-- **C7**: `pt B c ∈ O_c` for every node `c`. -/
theorem mem_O_self (hc : c.IsNode P) : pt B c ∈ O P B c :=
  ⟨pt_mem_U hc.toIsPrecode (Code.Le.refl c), fun ⟨_, hd, hcd, hV⟩ =>
    absurd (le_of_pt_mem_U hd.toIsPrecode hc.toIsPrecode hV.1).γ_le (not_le.2 hcd.lt)⟩

/-- **C7**: for every node `c`, `O_c` contains no point of an end. -/
theorem disjoint_O_endPoints (hc : c.IsNode P) : Disjoint (O P B c) (endPoints P B) := by
  rw [Set.disjoint_left]
  rintro _ ⟨hU, hD⟩ ⟨e, he, rfl⟩
  have hep := he.toIsPrecode
  by_cases hce : c.Le e
  · -- `c ≺ e|(γ_c + ω)`, whose `V` contains `pt e`.
    have hlt : c.γ < e.γ := hce.γ_le.lt_of_ne fun h =>
      he.not_le_node hc (Code.equiv_of_eqOn h hce.r_eqOn hce.u_eqOn).ge
    obtain ⟨β, hβ⟩ := he.exists_infinite
    have hmem : c.γ + ω ∈ Lim e.γ := hep.precode.add_omega0_mem_Lim hβ ⟨hc.isSuccLimit, hlt⟩
    exact hD ⟨e.restrict (c.γ + ω), hep.restrict hmem,
      ⟨⟨le_self_add, hce.r_eqOn, hce.u_eqOn⟩, lt_add_of_pos_right _ Ordinal.omega0_pos⟩,
      pt_mem_V hep (Code.restrict_le hmem.2.le)⟩
  · by_cases hec : e.Le c
    · exact he.not_le_node hc hec
    · exact Set.disjoint_left.1 (disjoint_U_of_not_le hc.toIsPrecode hep (not_or.2 ⟨hce, hec⟩))
        hU (pt_mem_U hep (Code.Le.refl e))

/-- **C7**: no point of a node lies in the closure of the set of points of the ends. -/
theorem nodePoints_disjoint_closure_endPoints :
    Disjoint (nodePoints P B) (closure[𝒯] (endPoints P B)) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  rw [Set.disjoint_left]
  rintro _ ⟨c, hc, rfl⟩ hcl
  obtain ⟨z, hzO, hzE⟩ := mem_closure_iff.1 hcl _ (isOpen_O hc) (mem_O_self hc)
  exact Set.disjoint_left.1 (disjoint_O_endPoints hc) hzO hzE

end TopologyByExample.Lawrence

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.Lawrence.Main
section _Consolidated_006

/-!
# The box product of `ω₁` copies of `ω + 1` is not normal

This file is part of the reorganisation of the argument of L. B. Lawrence, *Failure of normality
in the box product of uncountably many real lines*, Trans. Amer. Math. Soc. 348 (1996) 187-203 (no
claim of novelty). It completes the proof of Lawrence's theorem that the box product of `ω₁`
copies of `ω + 1` is not normal, and of his corollary that, if `2 ^ ℵ₁ = 𝔠`, the subspace of the
functions with countable support is not normal either.

The argument is parametrised by a family `P` of subsets of `ω₁` and a coding map
`B : Set ω₁ → (Idx → ℕ)` subject to two hypotheses: (Pig) for every `e : ω₁ → ℕ` some
`{β | e β ≤ m}` contains a member of `P`, and (Code) every code `k` is `B v` for some member `v` of
`P` inside any given member of `P`.

* `SuccData`, `succChoice`, `csucc` and `le_pt_csucc` (D1): every node `c` and neighbourhood code
  `e` give a successor of `c` whose new finite coordinates dominate `e`.
* `Subordinate` and `exists_isEnd_subordinate` (D2): with the successors chosen as a function of
  the points, some end is subordinate (each of its levels is the chosen successor of the
  previous one).
* `exists_update_mem_nbhd` (D3): a subordinate end and any neighbourhood of its point give a
  node and a point, differing from the point of the end in one coordinate, in both the
  neighbourhood and the chosen neighbourhood of the point of the node.
* `not_normalSpace_of_subset` (D4): a subspace of the box product `Idx → ℕ∞` containing the
  points of the nodes and the ends, and closed under changing one coordinate from `⊤` to a finite
  value, is not normal.
* `not_normalSpace_box_idx` and `not_normalSpace_countableSupport_idx` (E2): the two instances.
* `not_normalSpace_box_omegaPlusOne` and `not_normalSpace_sigma_box_omegaPlusOne` (E3): the
  statements for the box product of `ω₁` copies of `OnePoint ℕ`, and its `Σ`-product.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Lawrence

open Order Set Topology
open OmegaOne (toOrd)
open BoxProduct (boxTopology nbhd exists_nbhd_subset)
open scoped Ordinal

/-- The box topology on `Idx → ℕ∞`. -/
local notation "𝒯" => boxTopology fun _ : Idx => ℕ∞

/-! ### D1: the chosen successors -/

variable (P : Set (Set OmegaOne)) (B : Set OmegaOne → Idx → ℕ)

/-- The data `(m, v)` of a successor of a node of height `γ` for the neighbourhood code `e`:
`v ∈ P`, `m` dominates `e` at position `γ` of row `0` and at the columns `b ∈ v` of row `γ`, and
`B v = e`. -/
structure SuccData (γ : Ordinal.{0}) (e : Idx → ℕ) (m : ℕ) (v : Set OmegaOne) : Prop where
  /-- The column set lies in `P`. -/
  mem : v ∈ P
  /-- `m` dominates `e` at position `γ` of row `0`. -/
  le_inl : ∀ x, toOrd x = γ → e (.inl x) ≤ m
  /-- `m` dominates `e` at the columns of `v` in row `γ`. -/
  le_inr : ∀ g b, toOrd g = γ → b ∈ v → e (.inr (g, b)) ≤ m
  /-- The column set codes `e`. -/
  B_eq : B v = e

/-- **D1**: successor data exist, by (Pig) and (Code). -/
theorem exists_succData (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : ∃ m v, SuccData P B γ e m v := by
  by_cases hg : ∃ g : OmegaOne, toOrd g = γ
  · obtain ⟨g, hg⟩ := hg
    obtain ⟨m₀, w, hw, hwm⟩ := hPig fun b => e (.inr (g, b))
    obtain ⟨v, hv, hvw, hB⟩ := hCode w hw e
    refine ⟨max m₀ (e (.inl g)), v, hv, fun x hx => ?_, fun g' b hg' hb => ?_, hB⟩
    · rw [OmegaOne.toOrd_injective (hx.trans hg.symm)]
      exact le_max_right _ _
    · rw [OmegaOne.toOrd_injective (hg'.trans hg.symm)]
      exact (hwm (hvw hb)).trans (le_max_left _ _)
  · obtain ⟨m₀, w, hw, -⟩ := hPig fun _ => 0
    obtain ⟨v, hv, -, hB⟩ := hCode w hw e
    exact ⟨0, v, hv, fun x hx => absurd ⟨x, hx⟩ hg, fun g _ hg' _ => absurd ⟨g, hg'⟩ hg, hB⟩

/-- The chosen successor data for height `γ` and neighbourhood code `e`. -/
def succChoice (γ : Ordinal.{0}) (e : Idx → ℕ) : ℕ × Set OmegaOne :=
  Classical.epsilon fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2

/-- The chosen successor data satisfy `SuccData`. -/
theorem succChoice_spec (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (γ : Ordinal.{0})
    (e : Idx → ℕ) : SuccData P B γ e (succChoice P B γ e).1 (succChoice P B γ e).2 := by
  obtain ⟨m, v, h⟩ := exists_succData P B hPig hCode γ e
  exact Classical.epsilon_spec (p := fun p : ℕ × Set OmegaOne => SuccData P B γ e p.1 p.2)
    ⟨(m, v), h⟩

variable (E : (Idx → ℕ∞) → Idx → ℕ)

/-- The chosen successor of a code `c`, for the neighbourhood code `E (pt B c)` of its point. -/
def csucc (c : Code) : Code :=
  c.succ (succChoice P B c.γ (E (pt B c))).1 (succChoice P B c.γ (E (pt B c))).2

variable {P B E}
variable {c d : Code} {ε : Ordinal.{0}}

/-- The height of the chosen successor. -/
theorem csucc_γ (c : Code) : (csucc P B E c).γ = c.γ + ω := rfl

/-- The column set of the chosen successor at the new level. -/
theorem csucc_u_self (c : Code) :
    (csucc P B E c).u c.γ = (succChoice P B c.γ (E (pt B c))).2 :=
  Code.succ_u_self _ _ _

/-- A code lies below its chosen successor. -/
theorem le_csucc (c : Code) : c.Le (csucc P B E c) := c.le_succ _ _

/-- The chosen successor of a node is a node. -/
theorem csucc_isNode (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) :
    (csucc P B E c).IsNode P :=
  hc.succ _ (succChoice_spec P B hPig hCode _ _).mem

/-- **D1**: if `c` is a node and `(m, v)` are successor data for `e`, every coordinate where
`pt B c` is `⊤` and `pt B (c.succ m v)` is finite has value at least `e`. -/
theorem SuccData.le_pt_succ {e : Idx → ℕ} {m : ℕ} {v : Set OmegaOne} (hc : c.IsNode P)
    (hd : SuccData P B c.γ e m v) {i : Idx} (htop : pt B c i = ⊤)
    (hne : pt B (c.succ m v) i ≠ ⊤) : (e i : ℕ∞) ≤ pt B (c.succ m v) i := by
  rcases pt_succ_cases (B := B) (n := m) (v := v) hc i with h | ⟨x, rfl, -, h⟩ |
    ⟨-, ⟨x, rfl, hx, h⟩ | ⟨x, j, rfl, hx, h⟩ | ⟨g, b, rfl, hg, hb, h⟩⟩
  · exact absurd (h.trans htop) hne
  · rw [h, htop, top_add] at hne
    exact absurd rfl hne
  · rw [h, Nat.cast_le]
    exact (hd.le_inl x hx).trans (le_M c _ m)
  · rw [h, Nat.cast_le, ← hd.B_eq]
    exact le_max_right _ _
  · rw [h, Nat.cast_le]
    exact (hd.le_inr g b hg hb).trans (le_M c _ m)

/-- **D1** for the chosen successor: every coordinate where `pt B c` is `⊤` and
`pt B (csucc P B E c)` is finite has value at least `E (pt B c)`. -/
theorem le_pt_csucc (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsNode P) {i : Idx}
    (htop : pt B c i = ⊤) (hne : pt B (csucc P B E c) i ≠ ⊤) :
    (E (pt B c) i : ℕ∞) ≤ pt B (csucc P B E c) i :=
  (succChoice_spec P B hPig hCode _ _).le_pt_succ hc htop hne

/-! ### Invariance of the chosen successor -/

/-- A limit below `γ + ω` other than `γ` is below `γ`. -/
theorem lt_of_mem_Lim_add_omega0 {γ : Ordinal.{0}} (hε : ε ∈ Lim (γ + ω)) (hne : ε ≠ γ) :
    ε < γ :=
  lt_of_not_ge fun hle => (add_omega0_le_of_lt hε.1 (hle.lt_of_ne hne.symm)).not_gt hε.2

/-- Successors of equivalent codes with the same data are equivalent. -/
theorem Code.Equiv.succ (h : c.Equiv d) (n : ℕ) (v : Set OmegaOne) :
    (c.succ n v).Equiv (d.succ n v) := by
  have hγ := h.γ_eq
  refine Code.equiv_of_eqOn (by rw [Code.succ_γ, Code.succ_γ, hγ]) (fun ε hε => ?_)
    (fun ε hε => ?_)
  · simp only [Code.succ_r, succFun]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
      exact congrFun (sigma_congr h.le.r_eqOn) n
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.r_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩
  · simp only [Code.succ_u]
    rcases eq_or_ne ε c.γ with rfl | hne
    · rw [Function.update_self, ← hγ, Function.update_self]
    · rw [Function.update_of_ne hne, Function.update_of_ne (hγ ▸ hne)]
      exact h.le.u_eqOn ⟨hε.1, lt_of_mem_Lim_add_omega0 hε hne⟩

/-- The chosen successor is invariant under `≈` (it depends only on the height and the
point). -/
theorem csucc_congr (h : c.Equiv d) : (csucc P B E c).Equiv (csucc P B E d) := by
  unfold csucc
  rw [← h.γ_eq, h.pt_eq (B := B)]
  exact h.succ _ _

/-! ### D2: a subordinate end -/

variable (P B E) in
/-- A code is subordinate if each of its levels `ε + ω` is the chosen successor of the level
`ε`: `c|(ε + ω) ≈ csucc (c|ε)` for every `ε ∈ Lim γ_c`. -/
def Subordinate (c : Code) : Prop :=
  ∀ ε ∈ Lim c.γ, (c.restrict (ε + ω)).Equiv (csucc P B E (c.restrict ε))

/-- The root is subordinate. -/
theorem subordinate_rootCode : Subordinate P B E rootCode := fun ε hε => by
  rw [show rootCode.γ = ω from rfl, Lim_omega0] at hε
  exact absurd hε (notMem_empty ε)

/-- The chosen successor of a subordinate node is subordinate. -/
theorem subordinate_csucc (hc : c.IsNode P) (hs : Subordinate P B E c) :
    Subordinate P B E (csucc P B E c) := by
  intro ε hε
  have hle : c.Le (csucc P B E c) := le_csucc c
  rw [csucc_γ, Lim_add_omega0 hc.isSuccLimit] at hε
  rcases hε with rfl | hε
  · exact (csucc_congr (c.succ_restrict_equiv _ _)).symm
  · have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hc.isSuccLimit hε.2
    exact (hle.restrict hε').symm.trans ((hs ε hε).trans (csucc_congr (hle.restrict hε.2.le)))

/-- Two subordinate precodes are comparable. -/
theorem Subordinate.le_or_le (hc : c.IsPrecode P) (hd : d.IsPrecode P)
    (hsc : Subordinate P B E c) (hsd : Subordinate P B E d) : c.Le d ∨ d.Le c := by
  by_contra hcd
  obtain ⟨ε, hε, hne, -, heq, -⟩ := Code.exists_least_disagreement hc hd hcd
  have h1 : (c.restrict (ε + ω)).Equiv (d.restrict (ε + ω)) :=
    (hsc ε (Lim_mono (min_le_left _ _) hε)).trans
      ((csucc_congr heq).trans (hsd ε (Lim_mono (min_le_right _ _) hε)).symm)
  have hmem : ε ∈ Lim (c.restrict (ε + ω)).γ :=
    ⟨hε.1, lt_add_of_pos_right ε Ordinal.omega0_pos⟩
  rcases hne with h | h
  · exact h (h1.le.r_eqOn hmem)
  · exact h (h1.le.u_eqOn hmem)

variable (E) in
/-- **D2** (Lawrence's Theorem 7, existence half): there is a subordinate end. -/
theorem exists_isEnd_subordinate (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ∃ c : Code, c.IsEnd P ∧ Subordinate P B E c := by
  let S : Set Code := {c | c.IsNode P ∧ Subordinate P B E c}
  have hP : ∀ c ∈ S, c.IsPrecode P := fun c hc => hc.1.toIsPrecode
  have hC : ∀ c ∈ S, ∀ d ∈ S, c.Le d ∨ d.Le c := fun c hc d hd =>
    Subordinate.le_or_le hc.1.toIsPrecode hd.1.toIsPrecode hc.2 hd.2
  have hroot : rootCode ∈ S := ⟨rootCode_isNode P, subordinate_rootCode⟩
  have hcS := isPrecode_chainSup hP hC ⟨_, hroot⟩
  have hsub : Subordinate P B E (chainSup S) := by
    intro ε hε
    obtain ⟨c, hcS', hεc⟩ := exists_mem_of_mem_Lim_chainSup hε
    have hle := le_chainSup hP hC hcS'
    have hε' : ε + ω ≤ c.γ := add_omega0_le_of_lt hcS'.1.isSuccLimit hεc.2
    exact (hle.restrict hε').symm.trans
      ((hcS'.2 ε hεc).trans (csucc_congr (hle.restrict hεc.2.le)))
  refine ⟨chainSup S, ?_, hsub⟩
  rcases hcS.isNode_or_isEnd with hn | he
  · have hmem : csucc P B E (chainSup S) ∈ S :=
      ⟨csucc_isNode hPig hCode hn, subordinate_csucc hn hsub⟩
    exact absurd (γ_le_chainSup hP hmem) (not_le.2 (lt_add_of_pos_right _ Ordinal.omega0_pos))
  · exact he

/-! ### D3: the key point -/

/-- A limit `δ ≤ β` is at most the block of `β`. -/
theorem le_block {δ β : Ordinal.{0}} (hδ : IsSuccLimit δ) (h : δ ≤ β) : δ ≤ block β := by
  by_contra hlt
  rw [not_le] at hlt
  have h2 : β < block β + ω := Ordinal.lt_mul_div_add β Ordinal.omega0_ne_zero
  exact absurd (h2.trans_le ((add_omega0_le_of_lt hδ hlt).trans h)) (lt_irrefl β)

/-- The base value at a position with nonzero block is at least `M_{c|ε}(x, n_ε)`, where `ε` is
the block. -/
theorem M_le_base {x : OmegaOne} (h0 : block (toOrd x) ≠ 0) :
    M B (c.restrict (block (toOrd x))) (.inl x) (idx c.r (block (toOrd x))) ≤ base B c x := by
  unfold base
  rw [ite_eq_right h0]
  split_ifs
  · exact le_rfl
  · exact le_max_left _ _

/-- The base value is at most `pt` on row `0` below the height. -/
theorem base_le_pt {x : OmegaOne} (hx : toOrd x < c.γ) : (base B c x : ℕ∞) ≤ pt B c (.inl x) := by
  rw [pt_inl_of_lt hx]
  exact le_self_add

/-- **A5(d)** with **B3(f)**: for a precode `c` with infinite fibre over `l`, an element `γ'` of
the fibre and `ε ∈ Lim γ_c` above it, `B (u γ') ≤ M_{c|ε}(·, n_ε)`. -/
theorem B_le_M_of_mem_fib (hc : c.IsPrecode P) {l γ' : Ordinal.{0}}
    (hl : (fib c.r c.γ l).Infinite) (hγ' : γ' ∈ fib c.r c.γ l) (hε : ε ∈ Lim c.γ)
    (hlt : γ' < ε) (i : Idx) : B (c.u γ') i ≤ M B (c.restrict ε) i (idx c.r ε) := by
  have hlγ' : l < γ' := hγ'.2 ▸ hc.precode.lt γ' hγ'.1
  refine B_le_M (c := c.restrict ε) (hc.precode.finiteFibres_of_mem ε hε) ⟨hγ'.1.1, hlt⟩ ?_
  change c.r γ' ∈ Delta c.r ε (idx c.r ε)
  rw [hγ'.2]
  exact hc.precode.mem_Delta_idx hl hε (hlγ'.trans hlt)

/-- **D3** (Lawrence's Theorem 7, reduced to one level): for a subordinate end `c` and any
neighbourhood code `e`, there are a node `d` and a point, obtained from `pt B c` by changing one
coordinate from `⊤` to a finite value, that lies in the basic neighbourhood of `pt B c` with code
`e` and in that of `pt B d` with code `E (pt B d)`. -/
theorem exists_update_mem_nbhd (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (hc : c.IsEnd P)
    (hs : Subordinate P B E c) (e : Idx → ℕ) :
    ∃ d : Code, d.IsNode P ∧ ∃ i : Idx, ∃ n : ℕ, pt B c i = ⊤ ∧
      Function.update (pt B c) i (n : ℕ∞) ∈ nbhd (pt B c) e ∩ nbhd (pt B d) (E (pt B d)) := by
  have hp := hc.toIsPrecode
  obtain ⟨l, hl⟩ := hc.exists_infinite
  obtain ⟨g, hg⟩ := exists_toOrd_eq ((hp.precode.lt_of_infinite hl).trans hp.lt_omega_one)
  obtain ⟨γ', hγ', hN⟩ := hp.precode.exists_le_ncard hl (e (.inl g))
  have hdn : (c.restrict γ').IsNode P := hp.restrict hγ'.1
  have hle : (c.restrict γ').Le c := Code.restrict_le hγ'.1.2.le
  have hlγ' : l < γ' := hγ'.2 ▸ hp.precode.lt γ' hγ'.1
  have hgγ' : toOrd g < γ' := hg ▸ hlγ'
  have hfin : pt B (c.restrict γ') (.inl g) ≠ ⊤ := pt_inl_ne_top hdn hgγ'
  have htop : pt B c (.inl g) = ⊤ := pt_inl_eq_top_of_infinite hl hg
  have hn : ((pt B (c.restrict γ') (.inl g)).toNat : ℕ∞) = pt B (c.restrict γ') (.inl g) :=
    ENat.natCast_toNat hfin
  -- The data of the level `γ'`.
  have hsγ' := hs γ' hγ'.1
  have hγ'ω : γ' + ω ≤ c.γ := (hp.precode.add_omega0_lt hl hγ'.1).le
  have hsl : (csucc P B E (c.restrict γ')).Le c := hsγ'.symm.le.trans (Code.restrict_le hγ'ω)
  have hBE : B (c.u γ') = E (pt B (c.restrict γ')) := by
    have hu : c.u γ' = (csucc P B E (c.restrict γ')).u γ' :=
      hsγ'.le.u_eqOn ⟨hγ'.1.1, lt_add_of_pos_right _ Ordinal.omega0_pos⟩
    have hv := csucc_u_self (P := P) (B := B) (E := E) (c.restrict γ')
    rw [Code.restrict_γ] at hv
    rw [hu, hv]
    exact (succChoice_spec P B hPig hCode _ _).B_eq
  have hgt : ∀ ε ∈ Lim c.γ, γ' < ε → ∀ i,
      E (pt B (c.restrict γ')) i ≤ M B (c.restrict ε) i (idx c.r ε) := fun ε hε hlt i => by
    rw [← hBE]
    exact B_le_M_of_mem_fib hp hl hγ' hε hlt i
  have hcs := csucc_isNode (E := E) hPig hCode hdn
  -- Off the support of `pt B (c|γ')`, the finite values of `pt B c` dominate `E`.
  have key : ∀ i, pt B (c.restrict γ') i = ⊤ → pt B c i ≠ ⊤ →
      (E (pt B (c.restrict γ')) i : ℕ∞) ≤ pt B c i := by
    rintro (y | ⟨a, b⟩) hdi hci
    · have hyc : toOrd y < c.γ := by
        by_contra hy
        exact hci (pt_inl_eq_top (not_lt.1 hy))
      have hyγ' : γ' ≤ toOrd y := by
        by_contra hy
        exact pt_inl_ne_top hdn (not_le.1 hy) hdi
      by_cases hyω : toOrd y < γ' + ω
      · exact (le_pt_csucc hPig hCode hdn hdi (pt_inl_ne_top hcs hyω)).trans (hsl.pt_inl_le hyω)
      · have hb : γ' + ω ≤ block (toOrd y) :=
          le_block (Ordinal.isSuccLimit_add γ' Ordinal.isSuccLimit_omega0) (not_lt.1 hyω)
        have hlt : γ' < block (toOrd y) := (lt_add_of_pos_right _ Ordinal.omega0_pos).trans_le hb
        have hb0 : block (toOrd y) ≠ 0 := (hγ'.1.1.pos.trans hlt).ne'
        calc (E (pt B (c.restrict γ')) (.inl y) : ℕ∞)
            ≤ (M B (c.restrict (block (toOrd y))) (.inl y) (idx c.r (block (toOrd y))) : ℕ∞) :=
              Nat.cast_le.2 (hgt _ (block_mem_Lim hyc hb0) hlt _)
          _ ≤ base B c y := Nat.cast_le.2 (M_le_base hb0)
          _ ≤ pt B c (.inl y) := base_le_pt hyc
    · have ha : toOrd a ∈ Lim c.γ ∧ b ∈ c.u (toOrd a) := by
        by_contra ha
        exact hci (pt_inr_eq_top ha)
      have haγ' : γ' ≤ toOrd a := by
        by_contra ha'
        exact hci ((hle.pt_inr_eq ⟨ha.1.1, not_le.1 ha'⟩ b).trans hdi)
      rcases haγ'.eq_or_lt with heq | hlt
      · have hmem : toOrd a ∈ Lim (csucc P B E (c.restrict γ')).γ :=
          ⟨ha.1.1, heq ▸ lt_add_of_pos_right _ Ordinal.omega0_pos⟩
        rw [hsl.pt_inr_eq hmem b] at hci ⊢
        exact le_pt_csucc hPig hCode hdn hdi hci
      · rw [pt_inr_of_mem ha.1 ha.2]
        exact Nat.cast_le.2 (hgt _ ha.1 hlt _)
  refine ⟨c.restrict γ', hdn, .inl g, (pt B (c.restrict γ') (.inl g)).toNat, htop, ?_, ?_⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      refine ⟨fun h' => absurd htop h', fun _ => ?_⟩
      rw [hn, pt_inl_of_lt hgγ', hg]
      calc (e (.inl g) : ℕ∞) ≤ ((fib c.r γ' l).ncard : ℕ∞) := Nat.cast_le.2 hN
        _ = (fib c.r γ' l).encard := (hdn.finiteFibres l).cast_ncard_eq
        _ ≤ _ := le_add_self
    · rw [Function.update_of_ne hi]
      exact ⟨fun _ => rfl, fun h' => by rw [h']; exact le_top⟩
  · intro i
    rcases eq_or_ne i (.inl g) with rfl | hi
    · rw [Function.update_self]
      exact ⟨fun _ => hn, fun h' => absurd h' hfin⟩
    rw [Function.update_of_ne hi]
    refine ⟨fun hdi => ?_, fun hdi => ?_⟩
    · rcases i with y | ⟨a, b⟩
      · have hy : toOrd y < γ' := by
          by_contra hy
          exact hdi (pt_inl_eq_top (not_lt.1 hy))
        have hyl : toOrd y ≠ l := fun h' =>
          hi (by rw [OmegaOne.toOrd_injective (h'.trans hg.symm)])
        have h0 := hp.precode.setOf_eq_empty hl hγ' hy hyl
        rw [hle.pt_inl_eq_add hy]
        change pt B (c.restrict γ') (.inl y) + {ε ∈ Lim c.γ | γ' ≤ ε ∧ c.r ε = toOrd y}.encard = _
        rw [h0, encard_empty, add_zero]
      · have ha : toOrd a ∈ Lim γ' := by
          by_contra ha
          exact hdi (pt_inr_eq_top_of_notMem ha b)
        exact hle.pt_inr_eq ha b
    · by_cases hci : pt B c i = ⊤
      · rw [hci]
        exact le_top
      · exact key i hdi hci

/-! ### D4: failure of normality -/

variable (P B) in
/-- **D4** (Lawrence's Main Theorem, non-normality): under (Pig) and (Code), a subspace `Z` of the
box product `Idx → ℕ∞` that contains the points of the nodes and of the ends, and is closed under
changing one coordinate from `⊤` to a finite value, is not normal. -/
theorem not_normalSpace_of_subset (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) (Z : Set (Idx → ℕ∞))
    (hT : nodePoints P B ⊆ Z) (hT' : endPoints P B ⊆ Z)
    (hupd : ∀ x ∈ Z, ∀ i, x i = ⊤ → ∀ n : ℕ, Function.update x i (n : ℕ∞) ∈ Z) :
    ¬ @NormalSpace Z (TopologicalSpace.induced Subtype.val 𝒯) := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  have hA : IsClosed (Subtype.val ⁻¹' nodePoints P B : Set Z) :=
    isClosed_nodePoints.preimage continuous_subtypeVal
  have hB : IsClosed (Subtype.val ⁻¹' closure (endPoints P B) : Set Z) :=
    isClosed_closure.preimage continuous_subtypeVal
  have hAB : Disjoint (Subtype.val ⁻¹' nodePoints P B : Set Z)
      (Subtype.val ⁻¹' closure (endPoints P B)) :=
    nodePoints_disjoint_closure_endPoints.preimage _
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN.normal _ _ hA hB hAB
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.1 hV
  classical
  -- The neighbourhood codes of the points of the nodes, chosen as a function of the points.
  let E : (Idx → ℕ∞) → Idx → ℕ := fun x =>
    if hx : x ∈ U' then (exists_nbhd_subset (hU'.mem_nhds hx)).choose else 0
  have hE : ∀ x ∈ U', nbhd x (E x) ⊆ U' := fun x hx => by
    simp only [E, dite_eq_left hx]
    exact (exists_nbhd_subset (hU'.mem_nhds hx)).choose_spec
  obtain ⟨c, hc, hs⟩ := exists_isEnd_subordinate E hPig hCode
  have hcZ : pt B c ∈ Z := hT' ⟨c, hc, rfl⟩
  have hcV : pt B c ∈ V' :=
    hBV (show (⟨pt B c, hcZ⟩ : Z) ∈ Subtype.val ⁻¹' closure (endPoints P B) from
      subset_closure ⟨c, hc, rfl⟩)
  obtain ⟨e, he⟩ := exists_nbhd_subset (hV'.mem_nhds hcV)
  obtain ⟨d, hd, i, n, hi, hx₁, hx₂⟩ := exists_update_mem_nbhd hPig hCode hc hs e
  have hdZ : pt B d ∈ Z := hT ⟨d, hd, rfl⟩
  have hdU : pt B d ∈ U' :=
    hAU (show (⟨pt B d, hdZ⟩ : Z) ∈ Subtype.val ⁻¹' nodePoints P B from ⟨d, hd, rfl⟩)
  have hxZ := hupd _ hcZ i hi n
  exact Set.disjoint_left.1 hUV
    (show (⟨_, hxZ⟩ : Z) ∈ Subtype.val ⁻¹' U' from hE _ hdU hx₂) (he hx₁)

/-! ### E2: the two instances -/

variable (P B) in
/-- Under (Pig) and (Code), the box product `Idx → ℕ∞` is not normal. -/
theorem not_normalSpace_box (hPig : ∀ e : OmegaOne → ℕ, ∃ m, ∃ w ∈ P, w ⊆ {β | e β ≤ m})
    (hCode : ∀ w ∈ P, ∀ k : Idx → ℕ, ∃ v ∈ P, v ⊆ w ∧ B v = k) :
    ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_of_subset P B hPig hCode univ (subset_univ _) (subset_univ _)
    (fun _ _ _ _ _ => mem_univ _) isClosed_univ.isClosedEmbedding_subtypeVal.normalSpace

/-- **Lawrence's theorem** on the index type `Idx` (ZFC): the box product of `ℵ₁` copies of
`ℕ∞` is not normal. -/
theorem not_normalSpace_box_idx : ¬ @NormalSpace (Idx → ℕ∞) 𝒯 := by
  obtain ⟨B, hB⟩ := coding_uncountable
  exact not_normalSpace_box Puncountable B pigeonhole_uncountable hB

/-- Changing one coordinate keeps the support countable. -/
theorem countable_setOf_update_ne_top {x : Idx → ℕ∞} (hx : {i | x i ≠ ⊤}.Countable) (j : Idx)
    (a : ℕ∞) : {i | Function.update x j a i ≠ ⊤}.Countable := by
  refine (hx.insert j).mono fun i hi => ?_
  rcases eq_or_ne i j with rfl | hne
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ?_
    change x i ≠ ⊤
    rwa [mem_ofPred_eq, Function.update_of_ne hne] at hi

/-- The points of precodes with countable column sets have countable support. -/
theorem countable_setOf_pt_ne_top_of_isPrecode {c : Code} (hc : c.IsPrecode Pinfinite) :
    {i | pt B c i ≠ ⊤}.Countable :=
  countable_setOf_pt_ne_top hc.lt_omega_one fun ε hε => (hc.mem ε hε).1

/-- **Lawrence's corollary** on the index type `Idx`: if `2 ^ ℵ₁ = 𝔠`, the subspace of the box
product of `ℵ₁` copies of `ℕ∞` consisting of the functions with countable support is not
normal. -/
theorem not_normalSpace_countableSupport_idx
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace (BoxProduct.CountableSupport Idx) (BoxProduct.countableSupportTopology Idx) := by
  obtain ⟨B, hB⟩ := coding_infinite h
  exact not_normalSpace_of_subset Pinfinite B pigeonhole_infinite hB
    {x | {i | x i ≠ ⊤}.Countable}
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    (fun _ ⟨_, hc, hx⟩ => hx ▸ countable_setOf_pt_ne_top_of_isPrecode hc.toIsPrecode)
    fun _ hx j _ n => countable_setOf_update_ne_top hx j n

/-! ### E3: transport to `ω₁` copies of `OnePoint ℕ` -/

/-- If `ℵ₁ ≤ #J`, the box product of `J` copies of `OnePoint ℕ` is not normal. -/
theorem not_normalSpace_box_of_aleph_one_le {J : Type} (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace (J → OnePoint ℕ) (boxTopology fun _ : J => OnePoint ℕ) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace (J → OnePoint ℕ) := boxTopology fun _ : J => OnePoint ℕ
  let : TopologicalSpace (Idx → ℕ∞) := 𝒯
  intro hN
  exact not_normalSpace_box_idx (BoxProduct.isClosedEmbedding_transport φ.injective).normalSpace

/-- If `2 ^ ℵ₁ = 𝔠` and `ℵ₁ ≤ #J`, the subspace of the box product of `J` copies of
`OnePoint ℕ` consisting of the functions with countable support is not normal. -/
theorem not_normalSpace_sigma_box_of_aleph_one_le
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) {J : Type}
    (hJ : Cardinal.aleph 1 ≤ Cardinal.mk J) :
    ¬ @NormalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)) := by
  rw [← mk_idx] at hJ
  obtain ⟨φ⟩ := Cardinal.le_def _ _ |>.1 hJ
  let : TopologicalSpace {f : J → OnePoint ℕ // {j | f j ≠ OnePoint.infty}.Countable} :=
    TopologicalSpace.induced Subtype.val (boxTopology fun _ : J => OnePoint ℕ)
  let : TopologicalSpace (BoxProduct.CountableSupport Idx) :=
    BoxProduct.countableSupportTopology Idx
  intro hN
  exact not_normalSpace_countableSupport_idx h
    (BoxProduct.isClosedEmbedding_sigmaTransport φ.injective).normalSpace

/-- **Lawrence's theorem** (ZFC): the box product of `ω₁` copies of `ω + 1` is not normal. -/
theorem not_normalSpace_box_omegaPlusOne :
    ¬ @NormalSpace (OmegaOne → OnePoint ℕ) (boxTopology fun _ : OmegaOne => OnePoint ℕ) :=
  not_normalSpace_box_of_aleph_one_le mk_omegaOne.ge

/-- **Lawrence's corollary**: if `2 ^ ℵ₁ = 𝔠`, the `Σ`-product of `ω₁` copies of `ω + 1` (the
functions with countable support, as a subspace of the box product) is not normal. -/
theorem not_normalSpace_sigma_box_omegaPlusOne
    (h : (2 : Cardinal.{0}) ^ Cardinal.aleph 1 = Cardinal.continuum) :
    ¬ @NormalSpace {f : OmegaOne → OnePoint ℕ // {α | f α ≠ OnePoint.infty}.Countable}
      (TopologicalSpace.induced Subtype.val (boxTopology fun _ : OmegaOne => OnePoint ℕ)) :=
  not_normalSpace_sigma_box_of_aleph_one_le h mk_omegaOne.ge

end TopologyByExample.Lawrence

end

end _Consolidated_006
