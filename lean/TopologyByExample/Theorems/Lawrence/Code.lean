/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Lawrence.PressingDown
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin023

/-!
# `TopologyByExample.Theorems.Lawrence.Code`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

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

-- Source: TopologyByExample.Theorems.Lawrence.Code
section _Consolidated_002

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
end _Consolidated_002
