/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Card
public import Mathlib.Order.Filter.Cofinite
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.CantorBendixson
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.General.Bundle07
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorff.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.Connectedness.Bundle01
import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01

/-!
# `TopologyByExample.Theorems.CompactHausdorff.Bundle02`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
section _Consolidated_001

/-!
# Classical theorems in the theory of Compact Hausdorff spaces

This file proves three classical theorems in general topology (and re-exports
`TopologyByExample.CompactHausdorff.radial_countablyTight_frechetUrysohn` from
`TopologyByExample.Theorems.CompactHausdorffCore`, where it is already established):

* `TopologyByExample.CompactHausdorff.scattered_ccc_separable`: every scattered space satisfying
  the countable chain condition is separable.
* `TopologyByExample.CompactHausdorff.arhangelskii_firstCountable_compact_t2`: **Arhangel'skiĭ's
  theorem** (1969) — every first-countable compact Hausdorff space has cardinality at most `𝔠`.
* `TopologyByExample.CompactHausdorff.mazurkiewicz_sierpinski_countable_compact_t2`:
  **Mazurkiewicz–Sierpiński theorem** (1920) — every countable compact Hausdorff space is linearly
  orderable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function
open scoped Ordinal

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### Scattered spaces with the countable chain condition -/

/-- Every scattered space satisfying the countable chain condition is separable: the isolated
points form a countable dense subset. -/
theorem scattered_ccc_separable {X : Type u} [TopologicalSpace X] [ScatteredSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    SeparableSpace X := by
  let D : Set X := {x : X | IsOpen ({x} : Set X)}
  have hDd : Dense D := by
    rw [dense_iff_inter_open]
    intro U hUo hUne
    obtain ⟨x, hxU, V, hVnhds, hVU⟩ := ScatteredSpace.exists_isolated (s := U) hUne
    obtain ⟨O, hOV, hOo, hxO⟩ := mem_nhds_iff.1 hVnhds
    have hEq : O ∩ U = {x} :=
      Subset.antisymm (fun y ⟨hyO, hyU⟩ ↦ hVU ⟨hOV hyO, hyU⟩)
        (singleton_subset_iff.2 ⟨hxO, hxU⟩)
    exact ⟨x, hxU, show IsOpen ({x} : Set X) from hEq ▸ hOo.inter hUo⟩
  have hDc : D.Countable := by
    let S : Set (Set X) := (fun x : X ↦ ({x} : Set X)) '' D
    have hSc : S.Countable := by
      refine hccc S ?_ ?_
      · rintro _ ⟨x, hxD, rfl⟩
        exact ⟨hxD, singleton_nonempty x⟩
      · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.2 fun h ↦ hne (congrArg _ h)
    exact MapsTo.countable_of_injOn (mapsTo_image _ D) singleton_injective.injOn hSc
  exact ⟨⟨D, hDc, hDd⟩⟩

/-! ### Arhangel'skiĭ's cardinality theorem -/

section Arhangelskii

variable {X : Type u} [TopologicalSpace X]

/-- Cardinality bound for a union indexed by a type in `Type 0`. -/
private theorem mk_iUnion_le_lift_mul_zero {ι : Type} {α : Type u} (f : ι → Set α)
    {c : Cardinal.{u}} (hc : ∀ i, #(f i) ≤ c) :
    #(⋃ i, f i) ≤ Cardinal.lift.{u, 0} #ι * c := by
  let g : (Σ i : ULift.{u, 0} ι, f i.down) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.2 ⟨p.1.down, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.1 ha with ⟨i, hi⟩
    exact ⟨⟨ULift.up i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ULift.{u, 0} ι, f i.down) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ULift.{u, 0} ι ↦ #(f i.down)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ULift.{u, 0} ι ↦ c) := Cardinal.sum_le_sum _ _ fun i ↦ hc i.down
    _ = #(ULift.{u, 0} ι) * c := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ = Cardinal.lift.{u, 0} #ι * c := by rw [Cardinal.mk_uLift]

/-- Cardinality bound for a union indexed by a type in the same universe. -/
private theorem mk_iUnion_le_mul {ι : Type u} {α : Type u} (f : ι → Set α)
    {c : Cardinal.{u}} (hc : ∀ i, #(f i) ≤ c) :
    #(⋃ i, f i) ≤ #ι * c := by
  let g : (Σ i : ι, f i) → ⋃ i, f i :=
    fun p ↦ ⟨p.2.val, mem_iUnion.2 ⟨p.1, p.2.property⟩⟩
  have hsurj : Surjective g := by
    rintro ⟨a, ha⟩
    rcases mem_iUnion.1 ha with ⟨i, hi⟩
    exact ⟨⟨i, ⟨a, hi⟩⟩, rfl⟩
  calc
    #(⋃ i, f i) ≤ #(Σ i : ι, f i) := Cardinal.mk_le_of_surjective hsurj
    _ = Cardinal.sum (fun i : ι ↦ #(f i)) := Cardinal.mk_sigma _
    _ ≤ Cardinal.sum (fun _ : ι ↦ c) := Cardinal.sum_le_sum _ _ hc
    _ = #ι * c := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]

/-- In a first-countable Hausdorff space, the closure of a set of cardinality at most `𝔠` has
cardinality at most `𝔠`. -/
private theorem mk_closure_le_continuum [T2Space X] [FirstCountableTopology X]
    {A : Set X} (hA : #A ≤ 𝔠) : #(closure A) ≤ 𝔠 := by
  classical
  have hseq : ∀ y : closure A, ∃ f : ℕ → A, Tendsto (fun n ↦ (f n).val) atTop (𝓝 y.val) := by
    intro y
    obtain ⟨u, huA, huy⟩ := mem_closure_iff_seq_limit.1 y.property
    exact ⟨fun n ↦ ⟨u n, huA n⟩, huy⟩
  choose f hf using hseq
  let φ : closure A → (ULift.{u} ℕ → A) := fun y n ↦ f y n.down
  have hinj : Injective φ := by
    intro y₁ y₂ h
    apply Subtype.ext
    have hfun : (fun n ↦ (f y₁ n).val) = (fun n ↦ (f y₂ n).val) :=
      funext fun n ↦ congrArg Subtype.val (congrFun h (ULift.up n))
    exact tendsto_nhds_unique (hf y₁) (hfun ▸ hf y₂)
  have hnat : #(ULift.{u} ℕ) = (ℵ₀ : Cardinal.{u}) := by
    rw [Cardinal.mk_uLift, Cardinal.mk_nat, Cardinal.lift_aleph0]
  calc
    #(closure A) ≤ #(ULift.{u} ℕ → A) := Cardinal.mk_le_of_injective hinj
    _ = #A ^ #(ULift.{u} ℕ) := by rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
    _ = #A ^ (ℵ₀ : Cardinal.{u}) := by rw [hnat]
    _ ≤ 𝔠 ^ (ℵ₀ : Cardinal.{u}) := Cardinal.power_le_power_right hA
    _ = (2 ^ (ℵ₀ : Cardinal.{u})) ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.two_power_aleph0]
    _ = 2 ^ ((ℵ₀ : Cardinal.{u}) * ℵ₀) := by rw [← Cardinal.power_mul]
    _ = 2 ^ (ℵ₀ : Cardinal.{u}) := by rw [Cardinal.mul_eq_self le_rfl]
    _ = 𝔠 := Cardinal.two_power_aleph0

/-- The finsets of a type of cardinality at most `𝔠` have cardinality at most `𝔠`. -/
private theorem mk_finset_le_continuum {α : Type u} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [Cardinal.mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    have : Countable (Finset α) := inferInstance
    exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le

/-- Cardinality of `OmegaOne` lifted to any universe is at most `𝔠`. -/
private theorem lift_mk_omegaOne_le_continuum :
    Cardinal.lift.{u, 0} #OmegaOne ≤ (𝔠 : Cardinal.{u}) := by
  have h0 : #OmegaOne ≤ (𝔠 : Cardinal.{0}) := by
    have hmk : #OmegaOne = Cardinal.aleph 1 := by
      change #(ω₁ : Ordinal.{0}).ToType = _
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [hmk]
    exact Cardinal.aleph_one_le_continuum
  have h1 := Cardinal.lift_le.{u, 0}.2 h0
  rwa [Cardinal.lift_continuum] at h1

/-- **Arhangel'skiĭ's theorem** (1969): every first-countable compact Hausdorff space has
cardinality at most the continuum `𝔠`. -/
theorem arhangelskii_firstCountable_compact_t2 [CompactSpace X] [T2Space X]
    [FirstCountableTopology X] : #X ≤ 𝔠 := by
  classical
  have hbase : ∀ x : X, ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ x ∈ B n) ∧
      ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
    intro x
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 x)
    choose B hBu hBo hxB using fun n ↦ mem_nhds_iff.1 (hu.mem n)
    refine ⟨B, fun n ↦ ⟨hBo n, hxB n⟩, fun V hV ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.mem_iff.1 hV
    exact ⟨n, (hBu n).trans hn⟩
  choose B hBopen hBbase using hbase
  let pick : Finset (X × ℕ) → Set X := fun u ↦
    if h : (⋃ p ∈ u, B p.1 p.2) ≠ Set.univ then {Classical.choose (nonempty_compl.2 h)} else ∅
  let step : Set X → Set X := fun S ↦
    closure (S ∪ ⋃ u : Finset (↥S × ULift.{u} ℕ),
      pick (u.image fun p ↦ (p.1.val, p.2.down)))
  let F : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec ↦
      step (closure (⋃ β : Iio α, rec β.val β.property))
  have hF_eq : ∀ α : OmegaOne, F α = step (closure (⋃ β : Iio α, F β.val)) := fun α ↦ by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hF_closed : ∀ α : OmegaOne, IsClosed (F α) := fun α ↦ by
    rw [hF_eq α]
    exact isClosed_closure
  have hF_sub : ∀ {β α : OmegaOne}, β < α → F β ⊆ F α := fun {β α} hβα ↦ by
    rw [hF_eq α]
    exact (subset_iUnion (fun γ : Iio α ↦ F γ.val) ⟨β, hβα⟩).trans
      (subset_closure.trans (subset_union_left.trans subset_closure))
  have hF_mono : Monotone F := fun β α hle ↦ by
    rcases hle.lt_or_eq with hlt | rfl
    · exact hF_sub hlt
    · exact Subset.rfl
  have hF_card : ∀ α : OmegaOne, #(F α) ≤ 𝔠 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      have hIio : Cardinal.lift.{u, 0} #(Iio α) ≤ (ℵ₀ : Cardinal.{u}) := by
        have h0 : #(Iio α) ≤ (ℵ₀ : Cardinal.{0}) :=
          Cardinal.le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α)
        simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{u, 0}.2 h0
      have hU : #(⋃ β : Iio α, F β.val) ≤ 𝔠 := by
        calc
          #(⋃ β : Iio α, F β.val) ≤ Cardinal.lift.{u, 0} #(Iio α) * 𝔠 :=
            mk_iUnion_le_lift_mul_zero (fun β : Iio α ↦ F β.val) (fun β ↦ ih β.val β.property)
          _ ≤ (ℵ₀ : Cardinal.{u}) * 𝔠 := mul_le_mul' hIio le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' Cardinal.aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      set S : Set X := closure (⋃ β : Iio α, F β.val)
      have hS : #S ≤ 𝔠 := mk_closure_le_continuum hU
      have hprod : #(↥S × ULift.{u} ℕ) ≤ 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_uLift,
          Cardinal.mk_nat, Cardinal.lift_aleph0]
        calc
          #S * (ℵ₀ : Cardinal.{u}) ≤ 𝔠 * 𝔠 :=
            mul_le_mul' hS Cardinal.aleph0_lt_continuum.le
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      have hfin : #(Finset (↥S × ULift.{u} ℕ)) ≤ 𝔠 := mk_finset_le_continuum hprod
      have hpick_le : ∀ u : Finset (X × ℕ), #(pick u) ≤ (1 : Cardinal.{u}) := by
        intro u
        dsimp only [pick]
        split_ifs
        · simp
        · simp
      let W : Set X :=
        ⋃ u : Finset (↥S × ULift.{u} ℕ), pick (u.image fun p ↦ (p.1.val, p.2.down))
      have hW : #W ≤ 𝔠 := by
        calc
          #W ≤ #(Finset (↥S × ULift.{u} ℕ)) * 1 := mk_iUnion_le_mul _ (fun u ↦ hpick_le _)
          _ = #(Finset (↥S × ULift.{u} ℕ)) := mul_one _
          _ ≤ 𝔠 := hfin
      have hunion : #((S ∪ W : Set X)) ≤ 𝔠 := by
        calc
          #((S ∪ W : Set X)) ≤ #S + #W := Cardinal.mk_union_le S W
          _ ≤ 𝔠 + 𝔠 := add_le_add hS hW
          _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
      exact mk_closure_le_continuum hunion
  let U : Set X := ⋃ α : OmegaOne, F α
  have hU_closed : IsClosed U := by
    rw [← closure_subset_iff_isClosed]
    intro y hy
    obtain ⟨a, haU, hay⟩ := mem_closure_iff_seq_limit.1 hy
    choose α hα using fun n ↦ mem_iUnion.1 (haU n)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    have haγ : ∀ n, a n ∈ F γ := fun n ↦ hF_mono (hγ ⟨n, rfl⟩) (hα n)
    exact mem_iUnion.2 ⟨γ, (hF_closed γ).mem_of_tendsto hay (Eventually.of_forall haγ)⟩
  have hU_univ : U = Set.univ := by
    by_contra hne
    obtain ⟨y, hyU⟩ := nonempty_compl.2 hne
    have havoid : ∀ x : U, ∃ n : ℕ, y ∉ B x.val n := by
      intro x
      have hxy : x.val ≠ y := fun h ↦ hyU (h ▸ x.property)
      obtain ⟨n, hn⟩ := hBbase x.val ({y}ᶜ) (isClosed_singleton.isOpen_compl.mem_nhds hxy)
      exact ⟨n, fun hyB ↦ hn hyB rfl⟩
    choose idx hidx using havoid
    have hcov : U ⊆ ⋃ x : U, B x.val (idx x) := fun x hx ↦
      mem_iUnion.2 ⟨⟨x, hx⟩, (hBopen x (idx ⟨x, hx⟩)).2⟩
    obtain ⟨t, ht⟩ := hU_closed.isCompact.elim_finite_subcover (fun x : U ↦ B x.val (idx x))
      (fun x ↦ (hBopen x.val (idx x)).1) hcov
    choose β hβ using fun x : U ↦ mem_iUnion.1 x.property
    obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable ((t.countable_toSet).image β)
    let γ : OmegaOne := Order.succ δ
    set Sγ : Set X := closure (⋃ β' : Iio γ, F β'.val)
    have htS : ∀ x : U, x ∈ t → x.val ∈ Sγ := fun x hxt ↦ by
      have hlt : β x < γ := (hδ ⟨x, hxt, rfl⟩).trans_lt (Order.lt_succ δ)
      exact subset_closure (mem_iUnion.2 ⟨⟨β x, hlt⟩, hβ x⟩)
    let u : Finset (↥Sγ × ULift.{u} ℕ) :=
      t.attach.image fun x ↦ (⟨x.val.val, htS x.val x.property⟩, ULift.up (idx x.val))
    let u' : Finset (X × ℕ) := u.image fun p ↦ (p.1.val, p.2.down)
    have hu'_eq : (⋃ p ∈ u', B p.1 p.2) = ⋃ x ∈ t, B x.val (idx x) := by
      ext z
      simp only [u', u, mem_iUnion, Finset.mem_image, Finset.mem_attach, true_and]
      constructor
      · rintro ⟨p, ⟨_, ⟨x, rfl⟩, rfl⟩, hz⟩
        exact ⟨x.val, x.property, hz⟩
      · rintro ⟨x, hxt, hz⟩
        exact ⟨(x.val, idx x), ⟨(⟨x.val, htS x hxt⟩, ULift.up (idx x)),
          ⟨⟨x, hxt⟩, rfl⟩, rfl⟩, hz⟩
    have hnot_univ : (⋃ p ∈ u', B p.1 p.2) ≠ Set.univ := by
      intro huniv
      have hy : y ∈ ⋃ x ∈ t, B x.val (idx x) := by
        rw [← hu'_eq, huniv]
        exact mem_univ y
      rcases mem_iUnion₂.1 hy with ⟨x, _, hyx⟩
      exact hidx x hyx
    let w : X := Classical.choose (nonempty_compl.2 hnot_univ)
    have hw_not : w ∉ ⋃ p ∈ u', B p.1 p.2 := Classical.choose_spec (nonempty_compl.2 hnot_univ)
    have hw_pick : w ∈ pick u' := by
      dsimp only [pick]
      rw [dite_eq_left_of_eq_true (eq_true hnot_univ)]
      rfl
    have hw_Fγ : w ∈ F γ := by
      rw [hF_eq γ]
      exact subset_closure (Or.inr (mem_iUnion.2 ⟨u, hw_pick⟩))
    have hw_U : w ∈ U := mem_iUnion.2 ⟨γ, hw_Fγ⟩
    exact hw_not (hu'_eq ▸ ht hw_U)
  calc
    #X = #(Set.univ : Set X) := (Cardinal.mk_univ (α := X)).symm
    _ = #U := by rw [hU_univ]
    _ ≤ Cardinal.lift.{u, 0} #OmegaOne * 𝔠 := mk_iUnion_le_lift_mul_zero F hF_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' lift_mk_omegaOne_le_continuum le_rfl
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

end Arhangelskii

/-! ### Mazurkiewicz–Sierpiński theorem -/

section MazurkiewiczSierpinski

/-! #### Lexicographic sum of two linear orders -/

/-- Disjoint sum of two linear orders with `inl` placed below `inr`. -/
private inductive SumOrder (A B : Type u) : Type u
  | inl : A → SumOrder A B
  | inr : B → SumOrder A B

private def sumOrderLt {A B : Type u} [LinearOrder A] [LinearOrder B] :
    SumOrder A B → SumOrder A B → Prop
  | SumOrder.inl a₁, SumOrder.inl a₂ => a₁ < a₂
  | SumOrder.inl _, SumOrder.inr _ => True
  | SumOrder.inr _, SumOrder.inl _ => False
  | SumOrder.inr b₁, SumOrder.inr b₂ => b₁ < b₂

private theorem sumOrderLt_irrefl {A B : Type u} [LinearOrder A] [LinearOrder B]
    (x : SumOrder A B) : ¬ sumOrderLt x x := by
  cases x with
  | inl a => exact lt_irrefl a
  | inr b => exact lt_irrefl b

private theorem sumOrderLt_trans {A B : Type u} [LinearOrder A] [LinearOrder B]
    {x y z : SumOrder A B} (hxy : sumOrderLt x y) (hyz : sumOrderLt y z) : sumOrderLt x z := by
  cases x <;> cases y <;> cases z <;> simp only [sumOrderLt] at hxy hyz ⊢
  · exact lt_trans hxy hyz
  · exact lt_trans hxy hyz

private theorem sumOrderLt_trichotomy {A B : Type u} [LinearOrder A] [LinearOrder B]
    (x y : SumOrder A B) : sumOrderLt x y ∨ x = y ∨ sumOrderLt y x := by
  cases x with
  | inl a₁ =>
    cases y with
    | inl a₂ =>
      rcases lt_trichotomy a₁ a₂ with h | rfl | h
      · exact Or.inl h
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr h)
    | inr _ => exact Or.inl trivial
  | inr b₁ =>
    cases y with
    | inl _ => exact Or.inr (Or.inr trivial)
    | inr b₂ =>
      rcases lt_trichotomy b₁ b₂ with h | rfl | h
      · exact Or.inl h
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr h)

private instance instLinearOrderSumOrder {A B : Type u} [LinearOrder A] [LinearOrder B] :
    LinearOrder (SumOrder A B) where
  le x y := sumOrderLt x y ∨ x = y
  lt := sumOrderLt
  le_refl _ := Or.inr rfl
  le_trans _ _ _ h₁ h₂ := by
    rcases h₁ with h₁ | rfl
    · rcases h₂ with h₂ | rfl
      · exact Or.inl (sumOrderLt_trans h₁ h₂)
      · exact Or.inl h₁
    · exact h₂
  lt_iff_le_not_ge x y := by
    constructor
    · intro h
      refine ⟨Or.inl h, ?_⟩
      rintro (hyx | hEq)
      · exact sumOrderLt_irrefl x (sumOrderLt_trans h hyx)
      · subst hEq
        exact sumOrderLt_irrefl y h
    · rintro ⟨h | rfl, hnot⟩
      · exact h
      · exact (hnot (Or.inr rfl)).elim
  le_antisymm x y hxy hyx := by
    rcases hxy with hxy | rfl
    · rcases hyx with hyx | hEq
      · exact (sumOrderLt_irrefl x (sumOrderLt_trans hxy hyx)).elim
      · exact hEq.symm
    · rfl
  le_total x y := by
    rcases sumOrderLt_trichotomy x y with h | rfl | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr (Or.inl h)
  toDecidableLE := Classical.decRel _

private instance instTopologicalSpaceSumOrder {A B : Type u} [LinearOrder A] [LinearOrder B] :
    TopologicalSpace (SumOrder A B) := Preorder.topology (SumOrder A B)

private instance instOrderTopologySumOrder {A B : Type u} [LinearOrder A] [LinearOrder B] :
    OrderTopology (SumOrder A B) := ⟨rfl⟩

/-! #### Lexicographic sum of countably many linear orders with a top point -/

/-- Countable lexicographic sum of linear orders `S n` (`n : ℕ`) adjoined with a top element
`top`. -/
private inductive ShellOrder (S : ℕ → Type u) : Type u
  | top : ShellOrder S
  | elt (n : ℕ) (s : S n) : ShellOrder S

private def shellOrderLt {S : ℕ → Type u} [∀ n, LinearOrder (S n)] :
    ShellOrder S → ShellOrder S → Prop
  | ShellOrder.top, _ => False
  | ShellOrder.elt _ _, ShellOrder.top => True
  | ShellOrder.elt m a, ShellOrder.elt n b => m < n ∨ ∃ h : m = n, h ▸ a < b

private theorem shellOrderLt_irrefl {S : ℕ → Type u} [∀ n, LinearOrder (S n)]
    (x : ShellOrder S) : ¬ shellOrderLt x x := by
  cases x with
  | top => exact id
  | elt m a =>
    rintro (hlt | ⟨_, ha⟩)
    · exact lt_irrefl m hlt
    · exact lt_irrefl a ha

private theorem shellOrderLt_trans {S : ℕ → Type u} [∀ n, LinearOrder (S n)]
    {x y z : ShellOrder S} (hxy : shellOrderLt x y) (hyz : shellOrderLt y z) :
    shellOrderLt x z := by
  cases x with
  | top => exact hxy.elim
  | elt m a =>
    cases y with
    | top => exact hyz.elim
    | elt n b =>
      cases z with
      | top => exact trivial
      | elt k c =>
        rcases hxy with hmn | ⟨rfl, hab⟩
        · rcases hyz with hnk | ⟨rfl, _⟩
          · exact Or.inl (lt_trans hmn hnk)
          · exact Or.inl hmn
        · rcases hyz with hnk | ⟨rfl, hbc⟩
          · exact Or.inl hnk
          · exact Or.inr ⟨rfl, lt_trans hab hbc⟩

private theorem shellOrderLt_trichotomy {S : ℕ → Type u} [∀ n, LinearOrder (S n)]
    (x y : ShellOrder S) : shellOrderLt x y ∨ x = y ∨ shellOrderLt y x := by
  cases x with
  | top =>
    cases y with
    | top => exact Or.inr (Or.inl rfl)
    | elt _ _ => exact Or.inr (Or.inr trivial)
  | elt m a =>
    cases y with
    | top => exact Or.inl trivial
    | elt n b =>
      rcases lt_trichotomy m n with hlt | rfl | hgt
      · exact Or.inl (Or.inl hlt)
      · rcases lt_trichotomy a b with hab | rfl | hba
        · exact Or.inl (Or.inr ⟨rfl, hab⟩)
        · exact Or.inr (Or.inl rfl)
        · exact Or.inr (Or.inr (Or.inr ⟨rfl, hba⟩))
      · exact Or.inr (Or.inr (Or.inl hgt))

private instance instLinearOrderShellOrder {S : ℕ → Type u} [∀ n, LinearOrder (S n)] :
    LinearOrder (ShellOrder S) where
  le x y := shellOrderLt x y ∨ x = y
  lt := shellOrderLt
  le_refl _ := Or.inr rfl
  le_trans _ _ _ h₁ h₂ := by
    rcases h₁ with h₁ | rfl
    · rcases h₂ with h₂ | rfl
      · exact Or.inl (shellOrderLt_trans h₁ h₂)
      · exact Or.inl h₁
    · exact h₂
  lt_iff_le_not_ge x y := by
    constructor
    · intro h
      refine ⟨Or.inl h, ?_⟩
      rintro (hyx | hEq)
      · exact shellOrderLt_irrefl x (shellOrderLt_trans h hyx)
      · subst hEq
        exact shellOrderLt_irrefl y h
    · rintro ⟨h | rfl, hnot⟩
      · exact h
      · exact (hnot (Or.inr rfl)).elim
  le_antisymm x y hxy hyx := by
    rcases hxy with hxy | rfl
    · rcases hyx with hyx | hEq
      · exact (shellOrderLt_irrefl x (shellOrderLt_trans hxy hyx)).elim
      · exact hEq.symm
    · rfl
  le_total x y := by
    rcases shellOrderLt_trichotomy x y with h | rfl | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr rfl)
    · exact Or.inr (Or.inl h)
  toDecidableLE := Classical.decRel _

private instance instTopologicalSpaceShellOrder {S : ℕ → Type u} [∀ n, LinearOrder (S n)] :
    TopologicalSpace (ShellOrder S) := Preorder.topology (ShellOrder S)

private instance instOrderTopologyShellOrder {S : ℕ → Type u} [∀ n, LinearOrder (S n)] :
    OrderTopology (ShellOrder S) := ⟨rfl⟩

/-! #### Gluing linear orders on compact clopen decompositions -/

variable {X : Type u} [TopologicalSpace X]

/-- If a clopen subset `K` of a compact space `X` is partitioned into two clopen subsets `K₁` and
`K₂` that are each linearly orderable, then `K` is linearly orderable. -/
private theorem linearlyOrderable_of_clopen_union [CompactSpace X]
    {K K₁ K₂ : Set X} (hK : IsClopen K) (hK₁ : IsClopen K₁) (hK₂ : IsClopen K₂)
    (hun : K₁ ∪ K₂ = K) (hdisj : Disjoint K₁ K₂)
    (h₁ : ∃ o : LinearOrder K₁, @OrderTopology K₁ _ o.toPreorder)
    (h₂ : ∃ o : LinearOrder K₂, @OrderTopology K₂ _ o.toPreorder) :
    ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
  classical
  obtain ⟨o₁, ho₁⟩ := h₁
  obtain ⟨o₂, ho₂⟩ := h₂
  let := o₁
  let := o₂
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK.isClosed.isCompact
  have hmem₂ : ∀ {y : X}, y ∈ K → y ∉ K₁ → y ∈ K₂ := fun {y} hyK hy1 ↦
    (hun.symm ▸ hyK : y ∈ K₁ ∪ K₂).resolve_left hy1
  let e : K ≃ SumOrder K₁ K₂ :=
    { toFun := fun y ↦
        if h : y.val ∈ K₁ then SumOrder.inl ⟨y.val, h⟩
        else SumOrder.inr ⟨y.val, hmem₂ y.property h⟩
      invFun := fun
        | SumOrder.inl a => ⟨a.val, hun ▸ Or.inl a.property⟩
        | SumOrder.inr b => ⟨b.val, hun ▸ Or.inr b.property⟩
      left_inv := fun y ↦ by
        dsimp only
        split_ifs <;> rfl
      right_inv := fun s ↦ by
        cases s with
        | inl a => simp [a.property]
        | inr b =>
          have hb : b.val ∉ K₁ := disjoint_right.1 hdisj b.property
          simp [hb] }
  have he_cont : Continuous e := by
    rw [OrderTopology.topology_eq_generate_intervals (α := SumOrder K₁ K₂),
      continuous_generateFrom_iff]
    rintro _ ⟨t, rfl | rfl⟩
    · cases t with
      | inl a =>
        have hEq : e ⁻¹' Ioi (SumOrder.inl a : SumOrder K₁ K₂) =
            Subtype.val ⁻¹' ((Subtype.val '' (Ioi a : Set K₁)) ∪ K₂) := by
          ext y
          simp only [mem_preimage, mem_Ioi, mem_union, mem_image, e, Equiv.coe_fn_mk]
          by_cases hy : y.val ∈ K₁
          · rw [dite_eq_left_of_eq_true (eq_true hy)]
            have hy2 : y.val ∉ K₂ := disjoint_left.1 hdisj hy
            simp only [hy2, or_false]
            constructor
            · intro hlt
              exact ⟨⟨y.val, hy⟩, hlt, rfl⟩
            · rintro ⟨a', ha', ha'y⟩
              have : (⟨y.val, hy⟩ : K₁) = a' := Subtype.ext ha'y.symm
              change a < ⟨y.val, hy⟩
              simpa only [this] using ha'
          · rw [dite_eq_right_of_eq_false (eq_false hy)]
            exact ⟨fun _ ↦ Or.inr (hmem₂ y.property hy), fun _ ↦ trivial⟩
        rw [hEq]
        exact ((hK₁.isOpen.isOpenMap_subtypeVal _ isOpen_Ioi).union hK₂.isOpen).preimage
          continuous_subtypeVal
      | inr b =>
        have hEq : e ⁻¹' Ioi (SumOrder.inr b : SumOrder K₁ K₂) =
            Subtype.val ⁻¹' (Subtype.val '' (Ioi b : Set K₂)) := by
          ext y
          simp only [mem_preimage, mem_Ioi, mem_image, e, Equiv.coe_fn_mk]
          by_cases hy : y.val ∈ K₁
          · rw [dite_eq_left_of_eq_true (eq_true hy)]
            constructor
            · intro h; exact h.elim
            · rintro ⟨b', _, hb'y⟩
              exact ((disjoint_left.1 hdisj hy) (hb'y ▸ b'.property)).elim
          · rw [dite_eq_right_of_eq_false (eq_false hy)]
            constructor
            · intro hlt
              exact ⟨⟨y.val, hmem₂ y.property hy⟩, hlt, rfl⟩
            · rintro ⟨b', hb', hb'y⟩
              have : (⟨y.val, hmem₂ y.property hy⟩ : K₂) = b' := Subtype.ext hb'y.symm
              change b < ⟨y.val, hmem₂ y.property hy⟩
              simpa only [this] using hb'
        rw [hEq]
        exact (hK₂.isOpen.isOpenMap_subtypeVal _ isOpen_Ioi).preimage continuous_subtypeVal
    · cases t with
      | inl a =>
        have hEq : e ⁻¹' Iio (SumOrder.inl a : SumOrder K₁ K₂) =
            Subtype.val ⁻¹' (Subtype.val '' (Iio a : Set K₁)) := by
          ext y
          simp only [mem_preimage, mem_Iio, mem_image, e, Equiv.coe_fn_mk]
          by_cases hy : y.val ∈ K₁
          · rw [dite_eq_left_of_eq_true (eq_true hy)]
            constructor
            · intro hlt
              exact ⟨⟨y.val, hy⟩, hlt, rfl⟩
            · rintro ⟨a', ha', ha'y⟩
              have : (⟨y.val, hy⟩ : K₁) = a' := Subtype.ext ha'y.symm
              change (⟨y.val, hy⟩ : K₁) < a
              simpa only [this] using ha'
          · rw [dite_eq_right_of_eq_false (eq_false hy)]
            constructor
            · intro h; exact h.elim
            · rintro ⟨a', _, ha'y⟩
              exact (hy (ha'y ▸ a'.property)).elim
        rw [hEq]
        exact (hK₁.isOpen.isOpenMap_subtypeVal _ isOpen_Iio).preimage continuous_subtypeVal
      | inr b =>
        have hEq : e ⁻¹' Iio (SumOrder.inr b : SumOrder K₁ K₂) =
            Subtype.val ⁻¹' (K₁ ∪ Subtype.val '' (Iio b : Set K₂)) := by
          ext y
          simp only [mem_preimage, mem_Iio, mem_union, mem_image, e, Equiv.coe_fn_mk]
          by_cases hy : y.val ∈ K₁
          · rw [dite_eq_left_of_eq_true (eq_true hy)]
            exact ⟨fun _ ↦ Or.inl hy, fun _ ↦ trivial⟩
          · rw [dite_eq_right_of_eq_false (eq_false hy)]
            simp only [hy, false_or]
            constructor
            · intro hlt
              exact ⟨⟨y.val, hmem₂ y.property hy⟩, hlt, rfl⟩
            · rintro ⟨b', hb', hb'y⟩
              have : (⟨y.val, hmem₂ y.property hy⟩ : K₂) = b' := Subtype.ext hb'y.symm
              change (⟨y.val, hmem₂ y.property hy⟩ : K₂) < b
              simpa only [this] using hb'
        rw [hEq]
        exact (hK₁.isOpen.union (hK₂.isOpen.isOpenMap_subtypeVal _ isOpen_Iio)).preimage
          continuous_subtypeVal
  let hhomeo : K ≃ₜ SumOrder K₁ K₂ := Continuous.homeoOfEquivCompactToT2 (f := e) he_cont
  exact (Homeomorph.linearlyOrderable_iff hhomeo).2 ⟨inferInstance, inferInstance⟩

/-- If a clopen subset `K` of a compact Hausdorff space has a decreasing sequence of clopen sets
`V n` starting at `V 0 = K` with `⋂ n, V n = {x}`, and every shell `V n \ V (n + 1)` is linearly
orderable, then `K` is linearly orderable. -/
private theorem linearlyOrderable_of_clopen_shells [CompactSpace X] [T2Space X]
    {K : Set X} {x : X} {V : ℕ → Set X}
    (hV0 : V 0 = K) (hVclop : ∀ n, IsClopen (V n)) (hVanti : Antitone V)
    (hVx : ∀ n, x ∈ V n) (hVinter : ⋂ n, V n = {x})
    (hshell : ∀ n, ∃ o : LinearOrder ↥(V n \ V (n + 1)),
      @OrderTopology ↥(V n \ V (n + 1)) _ o.toPreorder) :
    ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
  classical
  let S : ℕ → Set X := fun n ↦ V n \ V (n + 1)
  have hSclop : ∀ n, IsClopen (S n) := fun n ↦
    ⟨(hVclop n).isClosed.sdiff (hVclop (n + 1)).isOpen,
      (hVclop n).isOpen.sdiff (hVclop (n + 1)).isClosed⟩
  have hSK : ∀ n, S n ⊆ K := fun n ↦ sdiff_subset.trans (hV0 ▸ hVanti (Nat.zero_le n))
  have hxnotS : ∀ n, x ∉ S n := fun n hx ↦ hx.2 (hVx (n + 1))
  have hSdisj : Pairwise fun m n ↦ Disjoint (S m) (S n) := by
    intro m n hmn
    rw [disjoint_left]
    intro y hym hyn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hym.2 (hVanti hlt hyn.1)
    · exact hyn.2 (hVanti hgt hym.1)
  have huniq : ∀ y ∈ K, y ≠ x → ∃! n : ℕ, y ∈ S n := by
    intro y hyK hyx
    have hnot : ∃ m : ℕ, y ∉ V m := by
      by_contra hall
      push Not at hall
      exact hyx (mem_singleton_iff.1 (hVinter ▸ mem_iInter.2 hall))
    let m := Nat.find hnot
    have hm_not : y ∉ V m := Nat.find_spec hnot
    have hm_pos : 0 < m := Nat.pos_of_ne_zero fun h0 ↦ hm_not (h0 ▸ hV0.symm ▸ hyK)
    let n := m - 1
    have hmn : n + 1 = m := Nat.sub_add_cancel hm_pos
    have hyn : y ∈ V n := by
      by_contra hnotn
      exact Nat.find_min hnot (show n < m by omega) hnotn
    refine ⟨n, ⟨hyn, hmn.symm ▸ hm_not⟩, fun k hyk ↦ ?_⟩
    by_contra hkn
    exact (disjoint_left.1 (hSdisj hkn)) hyk ⟨hyn, hmn.symm ▸ hm_not⟩
  choose oS hoS using hshell
  let : ∀ n, LinearOrder ↥(S n) := oS
  let : ∀ n, OrderTopology ↥(S n) := hoS
  have hKclop : IsClopen K := hV0 ▸ hVclop 0
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKclop.isClosed.isCompact
  let idxOf : ∀ (y : K), y.val ≠ x → ℕ := fun y hy ↦ (huniq y.val y.property hy).exists.choose
  have hidxOf_mem : ∀ (y : K) (hy : y.val ≠ x), y.val ∈ S (idxOf y hy) :=
    fun y hy ↦ (huniq y.val y.property hy).exists.choose_spec
  have hidxOf_eq : ∀ (y : K) (hy : y.val ≠ x) {n : ℕ}, y.val ∈ S n → idxOf y hy = n :=
    fun y hy {n} hyn ↦ by
      by_contra hne
      exact (disjoint_left.1 (hSdisj hne)) (hidxOf_mem y hy) hyn
  let e : K ≃ ShellOrder (fun n ↦ ↥(S n)) :=
    { toFun := fun y ↦
        if h : y.val = x then ShellOrder.top
        else ShellOrder.elt (idxOf y h) ⟨y.val, hidxOf_mem y h⟩
      invFun := fun
        | ShellOrder.top => ⟨x, hV0 ▸ hVx 0⟩
        | ShellOrder.elt n s => ⟨s.val, hSK n s.property⟩
      left_inv := fun y ↦ by
        dsimp only
        split_ifs with h
        · exact Subtype.ext h.symm
        · rfl
      right_inv := fun t ↦ by
        cases t with
        | top => simp
        | elt n s =>
          have hsx : s.val ≠ x := fun h ↦ hxnotS n (h ▸ s.property)
          dsimp only
          rw [dite_eq_right_of_eq_false (eq_false hsx)]
          have hidx : idxOf ⟨s.val, hSK n s.property⟩ hsx = n :=
            hidxOf_eq ⟨s.val, hSK n s.property⟩ hsx s.property
          have hEq : ∀ {m k : ℕ} {a : ↥(S m)} {b : ↥(S k)},
              m = k → a.val = b.val →
              (ShellOrder.elt m a : ShellOrder (fun i ↦ ↥(S i))) =
                ShellOrder.elt k b := by
            intro m k a b hm hab
            subst hm
            exact congrArg (ShellOrder.elt (S := fun i ↦ ↥(S i)) m) (Subtype.ext hab)
          exact hEq hidx rfl }
  have he_cont : Continuous e := by
    rw [OrderTopology.topology_eq_generate_intervals (α := ShellOrder (fun n ↦ ↥(S n))),
      continuous_generateFrom_iff]
    rintro _ ⟨t, rfl | rfl⟩
    · cases t with
      | top =>
        have hEq : e ⁻¹' Ioi (ShellOrder.top : ShellOrder (fun n ↦ ↥(S n))) = ∅ := by
          ext y; simp [Ioi, LT.lt, shellOrderLt]
        rw [hEq]; exact isOpen_empty
      | elt n s =>
        have hEq : e ⁻¹' Ioi (ShellOrder.elt n s : ShellOrder (fun n ↦ ↥(S n))) =
            Subtype.val ⁻¹' (V (n + 1) ∪ Subtype.val '' (Ioi s : Set ↥(S n))) := by
          ext y
          simp only [mem_preimage, mem_Ioi, mem_union, mem_image, e, Equiv.coe_fn_mk]
          by_cases hyx : y.val = x
          · rw [dite_eq_left_of_eq_true (eq_true hyx)]
            exact ⟨fun _ ↦ Or.inl (hyx ▸ hVx (n + 1)), fun _ ↦ trivial⟩
          · rw [dite_eq_right_of_eq_false (eq_false hyx)]
            set m := idxOf y hyx
            have hym : y.val ∈ S m := hidxOf_mem y hyx
            constructor
            · rintro (hnm | ⟨rfl, hlt⟩)
              · exact Or.inl (hVanti hnm hym.1)
              · exact Or.inr ⟨⟨y.val, hym⟩, hlt, rfl⟩
            · rintro (hyV | ⟨s', hs', hs'y⟩)
              · left
                by_contra hle
                exact hym.2 (hVanti (Nat.succ_le_succ (le_of_not_gt hle)) hyV)
              · have hmn : m = n := hidxOf_eq y hyx (hs'y ▸ s'.property)
                right
                refine ⟨hmn.symm, ?_⟩
                subst hmn
                have : (⟨y.val, hym⟩ : S m) = s' := Subtype.ext hs'y.symm
                simpa only [this] using hs'
        rw [hEq]
        exact ((hVclop (n + 1)).isOpen.union
          ((hSclop n).isOpen.isOpenMap_subtypeVal _ isOpen_Ioi)).preimage continuous_subtypeVal
    · cases t with
      | top =>
        have hEq : e ⁻¹' Iio (ShellOrder.top : ShellOrder (fun n ↦ ↥(S n))) =
            Subtype.val ⁻¹' ({x}ᶜ : Set X) := by
          ext y
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, e, Equiv.coe_fn_mk]
          by_cases hyx : y.val = x
          · rw [dite_eq_left_of_eq_true (eq_true hyx)]
            exact ⟨fun h ↦ h.elim, fun h ↦ (h hyx).elim⟩
          · rw [dite_eq_right_of_eq_false (eq_false hyx)]
            exact ⟨fun _ ↦ hyx, fun _ ↦ trivial⟩
        rw [hEq]
        exact isClosed_singleton.isOpen_compl.preimage continuous_subtypeVal
      | elt n s =>
        have hEq : e ⁻¹' Iio (ShellOrder.elt n s : ShellOrder (fun n ↦ ↥(S n))) =
            Subtype.val ⁻¹' ((⋃ m < n, S m) ∪ Subtype.val '' (Iio s : Set ↥(S n))) := by
          ext y
          simp only [mem_preimage, mem_Iio, mem_union, mem_iUnion, mem_image, e, Equiv.coe_fn_mk]
          by_cases hyx : y.val = x
          · rw [dite_eq_left_of_eq_true (eq_true hyx)]
            constructor
            · intro h; exact h.elim
            · rintro (⟨m, _, hym⟩ | ⟨s', _, hs'y⟩)
              · exact (hxnotS m (hyx ▸ hym)).elim
              · exact (hxnotS n (hyx ▸ hs'y ▸ s'.property)).elim
          · rw [dite_eq_right_of_eq_false (eq_false hyx)]
            set m := idxOf y hyx
            have hym : y.val ∈ S m := hidxOf_mem y hyx
            constructor
            · rintro (hmn | ⟨rfl, hlt⟩)
              · exact Or.inl ⟨m, hmn, hym⟩
              · exact Or.inr ⟨⟨y.val, hym⟩, hlt, rfl⟩
            · rintro (⟨k, hkn, hyk⟩ | ⟨s', hs', hs'y⟩)
              · have hmk : m = k := hidxOf_eq y hyx hyk
                exact Or.inl (by change m < n; rw [hmk]; exact hkn)
              · have hmn : m = n := hidxOf_eq y hyx (hs'y ▸ s'.property)
                right
                refine ⟨hmn, ?_⟩
                subst hmn
                have : (⟨y.val, hym⟩ : S m) = s' := Subtype.ext hs'y.symm
                simpa only [this] using hs'
        rw [hEq]
        exact ((isOpen_iUnion fun m ↦ isOpen_iUnion fun _ ↦ (hSclop m).isOpen).union
          ((hSclop n).isOpen.isOpenMap_subtypeVal _ isOpen_Iio)).preimage continuous_subtypeVal
  let hhomeo : K ≃ₜ ShellOrder (fun n ↦ ↥(S n)) :=
    Continuous.homeoOfEquivCompactToT2 (f := e) he_cont
  exact (Homeomorph.linearlyOrderable_iff hhomeo).2 ⟨inferInstance, inferInstance⟩

/-! #### Cantor–Bendixson helpers for countable compact Hausdorff spaces -/

private theorem isClosed_derivedSet_inter {s : Set X} (hs : IsClosed s) :
    IsClosed (derivedSet s ∩ s) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hxs : x ∈ s := closure_minimal inter_subset_right hs hx
  refine ⟨?_, hxs⟩
  rw [mem_derivedSet, accPt_iff_nhds]
  intro U hU
  obtain ⟨O, hOU, hOo, hxO⟩ := mem_nhds_iff.1 hU
  obtain ⟨y, hyO, hyD, hys⟩ := mem_closure_iff.1 hx O hOo hxO
  by_cases hyx : y = x
  · subst hyx
    exact (accPt_iff_nhds.1 hyD) U hU
  · exact ⟨y, ⟨hOU hyO, hys⟩, hyx⟩

private theorem isClosed_iteratedDerivedSet_univ (α : Ordinal.{u}) :
    IsClosed (iteratedDerivedSet (Set.univ : Set X) α) := by
  induction α using Ordinal.limitRecOn with
  | zero =>
    rw [iteratedDerivedSet_zero]
    exact isClosed_univ
  | add_one β ih =>
    rw [iteratedDerivedSet_succ]
    exact isClosed_derivedSet_inter ih
  | limit α hα ih =>
    rw [iteratedDerivedSet_limit hα]
    exact isClosed_iInter fun β ↦ isClosed_iInter fun hβ ↦ ih β hβ

private theorem antitone_iteratedDerivedSet_univ :
    Antitone (iteratedDerivedSet (Set.univ : Set X)) := by
  intro α β hαβ
  induction β using Ordinal.limitRecOn with
  | zero =>
    have hα : α = 0 := nonpos_iff_eq_zero.1 hαβ
    subst hα; exact Subset.rfl
  | add_one γ ih =>
    rcases hαβ.lt_or_eq with hlt | rfl
    · have hle : α ≤ γ := Order.le_of_lt_add_one hlt
      rw [iteratedDerivedSet_succ]
      exact inter_subset_right.trans (ih hle)
    · exact Subset.rfl
  | limit β hβ ih =>
    rcases hαβ.lt_or_eq with hlt | rfl
    · rw [iteratedDerivedSet_limit hβ]
      exact iInter₂_subset α hlt
    · exact Subset.rfl

/-- If `K` is closed in compact Hausdorff `X` and avoids `iteratedDerivedSet univ (β + 1)`, then
`K ∩ iteratedDerivedSet univ β` is finite. -/
private theorem finite_inter_iteratedDerivedSet [CompactSpace X]
    {K : Set X} (hK : IsClosed K) {β : Ordinal.{u}}
    (hdisj : K ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) = ∅) :
    (K ∩ iteratedDerivedSet (Set.univ : Set X) β).Finite := by
  classical
  set A : Set X := K ∩ iteratedDerivedSet (Set.univ : Set X) β
  have hAc : IsClosed A := hK.inter (isClosed_iteratedDerivedSet_univ β)
  have hiso : ∀ z ∈ A, ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ U ∩ A = {z} := by
    intro z hzA
    have hnot : z ∉ iteratedDerivedSet (Set.univ : Set X) (β + 1) := fun h ↦ by
      have : z ∈ K ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) := ⟨hzA.1, h⟩
      rw [hdisj] at this
      exact this
    rw [iteratedDerivedSet_succ] at hnot
    have hnotacc : ¬ AccPt z (𝓟 (iteratedDerivedSet (Set.univ : Set X) β)) :=
      fun hacc ↦ hnot ⟨hacc, hzA.2⟩
    rw [accPt_iff_nhds] at hnotacc
    push Not at hnotacc
    rcases hnotacc with ⟨V, hVnhds, hV⟩
    obtain ⟨U, hUV, hUo, hzU⟩ := mem_nhds_iff.1 hVnhds
    refine ⟨U, hUo, hzU, Subset.antisymm (fun y ⟨hyU, hyA⟩ ↦ ?_)
      (singleton_subset_iff.2 ⟨hzU, hzA⟩)⟩
    exact hV y ⟨hUV hyU, hyA.2⟩
  choose U hUo hzU hUeq using hiso
  obtain ⟨t, ht⟩ := hAc.isCompact.elim_finite_subcover (fun z : A ↦ U z.val z.property)
    (fun z ↦ hUo z.val z.property) (fun z hz ↦ mem_iUnion.2 ⟨⟨z, hz⟩, hzU z hz⟩)
  have hsub : A ⊆ Subtype.val '' (t : Set A) := by
    intro y hyA
    rcases mem_iUnion₂.1 (ht hyA) with ⟨z, hzt, hyU⟩
    have hyz : y = z.val := mem_singleton_iff.1 ((hUeq z.val z.property) ▸ ⟨hyU, hyA⟩)
    exact ⟨z, hzt, hyz.symm⟩
  exact (t.finite_toSet.image Subtype.val).subset hsub

/-- If `K` is a nonempty closed subset of compact Hausdorff `X` avoiding
`iteratedDerivedSet univ β`, then `K` already avoids `iteratedDerivedSet univ (γ + 1)` for some
`γ < β`. -/
private theorem exists_lt_inter_succ_eq_empty [CompactSpace X]
    {K : Set X} (hK : IsClosed K) (hKne : K.Nonempty) {β : Ordinal.{u}}
    (hdisj : K ∩ iteratedDerivedSet (Set.univ : Set X) β = ∅) :
    ∃ γ < β, K ∩ iteratedDerivedSet (Set.univ : Set X) (γ + 1) = ∅ := by
  let S : Set Ordinal.{u} := {α | K ∩ iteratedDerivedSet (Set.univ : Set X) α = ∅}
  have hSne : S.Nonempty := ⟨β, hdisj⟩
  let α₀ : Ordinal.{u} := wellFounded_lt.min S hSne
  have hα₀_mem : K ∩ iteratedDerivedSet (Set.univ : Set X) α₀ = ∅ :=
    wellFounded_lt.min_mem S hSne
  have hα₀_le : α₀ ≤ β := le_of_not_gt fun h ↦ wellFounded_lt.not_lt_min S hdisj h
  have hα₀_ne : α₀ ≠ 0 := by
    intro h0
    rw [h0, iteratedDerivedSet_zero, inter_univ] at hα₀_mem
    exact hKne.ne_empty hα₀_mem
  have hnot_lim : ¬ Order.IsSuccLimit α₀ := by
    intro hlim
    have hnonempty : ∀ γ : Iio α₀, (K ∩ iteratedDerivedSet (Set.univ : Set X) γ.val).Nonempty := by
      intro γ
      refine Set.ne_empty_iff_nonempty.1 fun hemp ↦ ?_
      exact wellFounded_lt.not_lt_min S hemp γ.property
    have h0lt : (0 : Ordinal.{u}) < α₀ := pos_iff_ne_zero.2 hα₀_ne
    have : Nonempty (Iio α₀) := ⟨⟨0, h0lt⟩⟩
    have hdir : Directed (· ⊇ ·) fun γ : Iio α₀ ↦
        K ∩ iteratedDerivedSet (Set.univ : Set X) γ.val := by
      intro γ₁ γ₂
      refine ⟨⟨max γ₁.val γ₂.val, mem_Iio.2 (max_lt γ₁.property γ₂.property)⟩, ?_, ?_⟩
      · exact inter_subset_inter_right K (antitone_iteratedDerivedSet_univ (le_max_left _ _))
      · exact inter_subset_inter_right K (antitone_iteratedDerivedSet_univ (le_max_right _ _))
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun γ : Iio α₀ ↦ K ∩ iteratedDerivedSet (Set.univ : Set X) γ.val)
      hdir hnonempty
      (fun γ ↦ (hK.inter (isClosed_iteratedDerivedSet_univ γ.val)).isCompact)
      (fun γ ↦ hK.inter (isClosed_iteratedDerivedSet_univ γ.val))
    have hzK : z ∈ K := (mem_iInter.1 hz ⟨0, h0lt⟩).1
    have hzD : z ∈ iteratedDerivedSet (Set.univ : Set X) α₀ := by
      rw [iteratedDerivedSet_limit hlim]
      exact mem_iInter₂.2 fun γ hγ ↦ (mem_iInter.1 hz ⟨γ, hγ⟩).2
    have : z ∈ K ∩ iteratedDerivedSet (Set.univ : Set X) α₀ := ⟨hzK, hzD⟩
    rw [hα₀_mem] at this
    exact this
  have hsucc : ∃ γ, α₀ = γ + 1 := by
    revert hα₀_ne hnot_lim
    induction α₀ using Ordinal.limitRecOn with
    | zero => intro h _; exact (h rfl).elim
    | add_one γ _ => intro _ _; exact ⟨γ, rfl⟩
    | limit _ hlim _ => intro _ h; exact (h hlim).elim
  obtain ⟨γ, hγeq⟩ := hsucc
  rw [hγeq] at hα₀_le hα₀_mem
  have hγlt : γ < γ + 1 := by
    rw [← Order.succ_eq_add_one]
    exact Order.lt_succ γ
  exact ⟨γ, hγlt.trans_le hα₀_le, hα₀_mem⟩

/-- **Mazurkiewicz–Sierpiński theorem** (1920): every countable compact Hausdorff space is
linearly orderable. -/
theorem mazurkiewicz_sierpinski_countable_compact_t2 [CompactSpace X] [T2Space X] [Countable X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  have : ScatteredSpace X := compact_t2_countable_scattered
  have : TotallyDisconnectedSpace X := inferInstance
  have : ZeroDimensionalSpace X := inferInstance
  have hmain : ∀ (β : Ordinal.{u}) (n : ℕ) (K : Set X),
      IsClopen K →
      K ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) = ∅ →
      (K ∩ iteratedDerivedSet (Set.univ : Set X) β).ncard = n →
      ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
    intro β
    induction β using WellFoundedLT.induction with
    | ind β ihβ =>
      intro n
      induction n using Nat.strong_induction_on with
      | ind n ihn =>
        intro K hKclop hKsucc hKcard
        have hKfin : (K ∩ iteratedDerivedSet (Set.univ : Set X) β).Finite :=
          finite_inter_iteratedDerivedSet hKclop.isClosed hKsucc
        match n with
        | 0 =>
          have hKβ_empty : K ∩ iteratedDerivedSet (Set.univ : Set X) β = ∅ :=
            (Set.ncard_eq_zero hKfin).1 hKcard
          rcases K.eq_empty_or_nonempty with rfl | hKne
          · have : IsEmpty (∅ : Set X) := inferInstance
            let o : LinearOrder (∅ : Set X) :=
              { le := fun x _ ↦ x.property.elim
                lt := fun x _ ↦ x.property.elim
                le_refl := fun x ↦ x.property.elim
                le_trans := fun x _ _ _ _ ↦ x.property.elim
                lt_iff_le_not_ge := fun x _ ↦ x.property.elim
                le_antisymm := fun x _ _ _ ↦ x.property.elim
                le_total := fun x _ ↦ x.property.elim
                toDecidableLE := fun x _ ↦ x.property.elim }
            exact ⟨o, ⟨Subsingleton.elim _ _⟩⟩
          · obtain ⟨γ, hγβ, hγsucc⟩ :=
              exists_lt_inter_succ_eq_empty hKclop.isClosed hKne hKβ_empty
            exact ihβ γ hγβ _ K hKclop hγsucc rfl
        | 1 =>
          obtain ⟨x, hx_eq⟩ :=
            (Set.ncard_eq_one (s := K ∩ iteratedDerivedSet (Set.univ : Set X) β)).1 hKcard
          have hxK : x ∈ K := (hx_eq.symm ▸ mem_singleton x).1
          have : Nonempty X := ⟨x⟩
          obtain ⟨enum, henum⟩ := exists_surjective_nat X
          have hclop_sep : ∀ k : ℕ, ∃ C : Set X, IsClopen C ∧ x ∈ C ∧
              (enum k ≠ x → enum k ∉ C) := by
            intro k
            by_cases hk : enum k = x
            · exact ⟨Set.univ, isClopen_univ, mem_univ x, fun h ↦ (h hk).elim⟩
            · have hU : ({enum k}ᶜ : Set X) ∈ 𝓝 x :=
                isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hk)
              obtain ⟨C, hCclop, hxC, hCsub⟩ :=
                (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1
                  inferInstance).mem_nhds_iff.1 hU
              exact ⟨C, hCclop, hxC, fun _ hmem ↦ hCsub hmem rfl⟩
          choose C hCclop hxC hCsep using hclop_sep
          let V : ℕ → Set X := Nat.rec K fun k prev ↦ prev ∩ C k
          have hV0 : V 0 = K := rfl
          have hVclop : ∀ k, IsClopen (V k) := fun k ↦ by
            induction k with
            | zero => exact hKclop
            | succ k ih => exact ih.inter (hCclop k)
          have hVanti : Antitone V := antitone_nat_of_succ_le fun k ↦ inter_subset_left
          have hVx : ∀ k, x ∈ V k := fun k ↦ by
            induction k with
            | zero => exact hxK
            | succ k ih => exact ⟨ih, hxC k⟩
          have hVinter : ⋂ k, V k = {x} := by
            apply Subset.antisymm
            · intro y hy
              by_contra hyx
              obtain ⟨k, hk⟩ := henum y
              have hyk : y ∈ V (k + 1) := mem_iInter.1 hy (k + 1)
              exact hCsep k (hk.symm ▸ hyx) (hk ▸ hyk.2)
            · exact singleton_subset_iff.2 (mem_iInter.2 hVx)
          refine linearlyOrderable_of_clopen_shells hV0 hVclop hVanti hVx hVinter fun k ↦ ?_
          set Sk : Set X := V k \ V (k + 1)
          have hSkclop : IsClopen Sk :=
            ⟨(hVclop k).isClosed.sdiff (hVclop (k + 1)).isOpen,
              (hVclop k).isOpen.sdiff (hVclop (k + 1)).isClosed⟩
          have hSkK : Sk ⊆ K := sdiff_subset.trans (hV0 ▸ hVanti (Nat.zero_le k))
          have hSk_succ : Sk ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) = ∅ :=
            eq_empty_of_subset_empty (hKsucc ▸ inter_subset_inter_left _ hSkK)
          have hSk_β : Sk ∩ iteratedDerivedSet (Set.univ : Set X) β = ∅ := by
            apply eq_empty_of_forall_notMem
            intro y ⟨hySk, hyD⟩
            have hyx : y = x := mem_singleton_iff.1 (hx_eq ▸ ⟨hSkK hySk, hyD⟩)
            exact hySk.2 (hyx ▸ hVx (k + 1))
          exact ihn 0 (by omega) Sk hSkclop hSk_succ (by rw [hSk_β, Set.ncard_empty])
        | k + 2 =>
          have hne_inter : (K ∩ iteratedDerivedSet (Set.univ : Set X) β).Nonempty :=
            Set.nonempty_of_ncard_ne_zero (by omega)
          obtain ⟨x, hxA⟩ := hne_inter
          let F : Set X := (K ∩ iteratedDerivedSet (Set.univ : Set X) β) \ {x}
          have hFclosed : IsClosed F := (hKfin.subset sdiff_subset).isClosed
          have hopen : IsOpen (K \ F) := hKclop.isOpen.sdiff hFclosed
          have hxKF : x ∈ K \ F := ⟨hxA.1, fun h ↦ h.2 rfl⟩
          obtain ⟨U, hUclop, hxU, hUKF⟩ :=
            (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance).mem_nhds_iff.1
              (hopen.mem_nhds hxKF)
          have hUK : U ⊆ K := hUKF.trans sdiff_subset
          let K₁ : Set X := U
          let K₂ : Set X := K \ U
          have hK₁clop : IsClopen K₁ := hUclop
          have hK₂clop : IsClopen K₂ :=
            ⟨hKclop.isClosed.sdiff hUclop.isOpen, hKclop.isOpen.sdiff hUclop.isClosed⟩
          have hK₁_inter : K₁ ∩ iteratedDerivedSet (Set.univ : Set X) β = {x} := by
            apply Subset.antisymm
            · intro y ⟨hyU, hyD⟩
              by_contra hyx
              exact (hUKF hyU).2 ⟨⟨hUK hyU, hyD⟩, hyx⟩
            · exact singleton_subset_iff.2 ⟨hxU, hxA.2⟩
          have hK₂_inter : K₂ ∩ iteratedDerivedSet (Set.univ : Set X) β = F := by
            ext y
            simp only [K₂, F, mem_inter_iff, Set.mem_sdiff, mem_singleton_iff]
            constructor
            · rintro ⟨⟨hyK, hyU⟩, hyD⟩
              exact ⟨⟨hyK, hyD⟩, fun h ↦ hyU (h ▸ hxU)⟩
            · rintro ⟨⟨hyK, hyD⟩, hyx⟩
              refine ⟨⟨hyK, fun hyU ↦ ?_⟩, hyD⟩
              exact (hUKF hyU).2 ⟨⟨hyK, hyD⟩, hyx⟩
          have hK₁_succ : K₁ ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) = ∅ :=
            eq_empty_of_subset_empty (hKsucc ▸ inter_subset_inter_left _ hUK)
          have hK₂_succ : K₂ ∩ iteratedDerivedSet (Set.univ : Set X) (β + 1) = ∅ :=
            eq_empty_of_subset_empty (hKsucc ▸ inter_subset_inter_left _ sdiff_subset)
          have hK₁_card : (K₁ ∩ iteratedDerivedSet (Set.univ : Set X) β).ncard = 1 := by
            rw [hK₁_inter, Set.ncard_singleton]
          have hK₂_card : (K₂ ∩ iteratedDerivedSet (Set.univ : Set X) β).ncard = k + 1 := by
            rw [hK₂_inter]
            dsimp only [F]
            rw [Set.ncard_sdiff_singleton_of_mem hxA, hKcard]
            omega
          have hord₁ := ihn 1 (by omega) K₁ hK₁clop hK₁_succ hK₁_card
          have hord₂ := ihn (k + 1) (by omega) K₂ hK₂clop hK₂_succ hK₂_card
          exact linearlyOrderable_of_clopen_union hKclop hK₁clop hK₂clop
            (union_sdiff_cancel hUK) disjoint_sdiff_self_right hord₁ hord₂
  obtain ⟨α, hα⟩ := iteratedDerivedSet_mem_fixedPoints (Set.univ : Set X)
  have hp : Preperfect (iteratedDerivedSet (Set.univ : Set X) α) :=
    preperfect_iff_eq_relDerivedSet.2 (Function.mem_fixedPoints_iff.1 hα).symm
  have hempty : iteratedDerivedSet (Set.univ : Set X) α = ∅ :=
    ScatteredSpace.eq_empty_of_preperfect _ hp
  have hsucc_empty : Set.univ ∩ iteratedDerivedSet (Set.univ : Set X) (α + 1) = ∅ := by
    rw [univ_inter]
    have hαle : α ≤ α + 1 := by
      rw [← Order.succ_eq_add_one]
      exact Order.le_succ α
    exact eq_empty_of_subset_empty
      (hempty ▸ antitone_iteratedDerivedSet_univ hαle)
  have hcard : (Set.univ ∩ iteratedDerivedSet (Set.univ : Set X) α).ncard = 0 := by
    rw [hempty, inter_empty, Set.ncard_empty]
  have huniv_ord := hmain α 0 Set.univ isClopen_univ hsucc_empty hcard
  exact (Homeomorph.linearlyOrderable_iff (Homeomorph.Set.univ X)).1 huniv_ord

end MazurkiewiczSierpinski

end TopologyByExample.CompactHausdorff

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactHausdorffHereditarilyParacompactTheorems
section _Consolidated_002

/-!
# Hereditarily paracompact and completely normal compact Hausdorff spaces

This file proves three ZFC structure theorems for compact Hausdorff spaces:

* `TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_frechetUrysohn`:
  every compact Hausdorff hereditarily paracompact space is Fréchet–Urysohn (via the clopen
  `σ`-compact decomposition of locally compact paracompact spaces, Engelking 5.1.27).
* `TopologyByExample.CompactHausdorff.compact_t2_hereditarilyParacompact_scattered_eberlein`:
  every compact Hausdorff hereditarily paracompact scattered space is Eberlein compact.
* `TopologyByExample.CompactHausdorff.compact_t2_completelyNormal_sequential_frechetUrysohn`:
  every compact Hausdorff completely normal sequential space is Fréchet–Urysohn (Engelking 3.10.G).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### Clopen σ-compact partition of locally compact paracompact spaces -/

/-- `n`-step chain reachability along intersecting members of a family `V : ι → Set Y`. -/
private def ChainReach {ι Y : Type u} (V : ι → Set Y) : ℕ → ι → ι → Prop
  | 0, i, j => i = j
  | n + 1, i, j => ∃ k, ChainReach V n i k ∧ (V k ∩ V j).Nonempty

private theorem chainReach_add {ι Y : Type u} {V : ι → Set Y} {n m : ℕ} {i k j : ι}
    (h1 : ChainReach V n i k) (h2 : ChainReach V m k j) : ChainReach V (n + m) i j := by
  induction m generalizing j with
  | zero =>
    rw [Nat.add_zero]
    exact h2 ▸ h1
  | succ m ih =>
    rcases h2 with ⟨l, hkl, hlj⟩
    exact ⟨l, ih hkl, hlj⟩

private theorem chainReach_symm {ι Y : Type u} {V : ι → Set Y} {n : ℕ} {i j : ι}
    (h : ChainReach V n i j) : ChainReach V n j i := by
  induction n generalizing j with
  | zero => exact h.symm
  | succ n ih =>
    rcases h with ⟨k, hik, hkj⟩
    have h1 : ChainReach V 1 j k := ⟨j, rfl, inter_comm (V k) (V j) ▸ hkj⟩
    have h2 : ChainReach V (1 + n) j i := chainReach_add h1 (ih hik)
    rwa [Nat.add_comm] at h2

private theorem finite_chainReach {ι Y : Type u} {V : ι → Set Y}
    (hfin : ∀ i : ι, {j : ι | (V i ∩ V j).Nonempty}.Finite) (n : ℕ) (i : ι) :
    {j : ι | ChainReach V n i j}.Finite := by
  induction n with
  | zero =>
    change {j : ι | i = j}.Finite
    simp
  | succ n ih =>
    have hEq : {j : ι | ChainReach V (n + 1) i j} =
        ⋃ k ∈ {k : ι | ChainReach V n i k}, {j : ι | (V k ∩ V j).Nonempty} := by
      ext j
      simp [ChainReach]
    rw [hEq]
    exact ih.biUnion fun k _ ↦ hfin k

/-- A locally finite family of sets meets a compact set in only finitely many indices. -/
private theorem locallyFinite_finite_inter_isCompact {ι Y : Type u} [TopologicalSpace Y]
    {V : ι → Set Y} (hlf : LocallyFinite V) {K : Set Y} (hK : IsCompact K) :
    {j : ι | (K ∩ V j).Nonempty}.Finite := by
  have hcov : ∀ y ∈ K, ∃ O : Set Y, IsOpen O ∧ y ∈ O ∧ {j : ι | (V j ∩ O).Nonempty}.Finite := by
    intro y _
    obtain ⟨t, ht, hfin⟩ := hlf y
    obtain ⟨O, hOt, hOo, hyO⟩ := mem_nhds_iff.1 ht
    exact ⟨O, hOo, hyO, hfin.subset fun j ⟨z, hzj, hzO⟩ ↦ ⟨z, hzj, hOt hzO⟩⟩
  choose O hOo hyO hOfin using hcov
  obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover (fun y : K ↦ O y.val y.property)
    (fun y ↦ hOo y.val y.property) (fun y hy ↦ mem_iUnion.2 ⟨⟨y, hy⟩, hyO y hy⟩)
  refine (F.finite_toSet.biUnion fun y _ ↦ hOfin y.val y.property).subset ?_
  rintro j ⟨z, hzK, hzj⟩
  obtain ⟨y, hyF, hzy⟩ := mem_iUnion₂.1 (hFcov hzK)
  exact mem_iUnion₂.2 ⟨y, hyF, z, hzj, hzy⟩

/-- Any paracompact space covered by open sets with compact closures partitions into pairwise
disjoint clopen subsets, each a countable union of open sets with compact closures refining the
given cover (Engelking 5.1.27). -/
private theorem paracompact_clopen_sigmaCompact_partition
    {Y : Type u} [TopologicalSpace Y] [ParacompactSpace Y]
    {𝒰 : Set (Set Y)} (h𝒰o : ∀ u ∈ 𝒰, IsOpen u)
    (h𝒰c : ∀ u ∈ 𝒰, IsCompact (closure u)) (h𝒰cov : ⋃₀ 𝒰 = univ) :
    ∃ (ι : Type u) (P : ι → Set Y) (W : ι → Set (Set Y)),
      (∀ i, IsClopen (P i)) ∧
      Pairwise (fun i j ↦ Disjoint (P i) (P j)) ∧
      (⋃ i, P i = univ) ∧
      (∀ i, (W i).Countable) ∧
      (∀ i, ⋃₀ W i = P i) ∧
      (∀ i, ∀ w ∈ W i, IsOpen w ∧ IsCompact (closure w) ∧ ∃ u ∈ 𝒰, w ⊆ u) := by
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ :=
    paracompactSpace_iff_sets.1 inferInstance 𝒰 h𝒰o h𝒰cov
  let V : 𝒱 → Set Y := Subtype.val
  have hVcomp : ∀ v : 𝒱, IsCompact (closure (V v)) := fun v ↦ by
    obtain ⟨u, hu𝒰, hvu⟩ := h𝒱ref v.val v.property
    exact (h𝒰c u hu𝒰).of_isClosed_subset isClosed_closure (closure_mono hvu)
  have hVfin : ∀ v : 𝒱, {w : 𝒱 | (V v ∩ V w).Nonempty}.Finite := fun v ↦
    (locallyFinite_finite_inter_isCompact h𝒱lf (hVcomp v)).subset
      fun w ⟨z, hzv, hzw⟩ ↦ ⟨z, subset_closure hzv, hzw⟩
  let Rel : 𝒱 → 𝒱 → Prop := fun v w ↦ ∃ n : ℕ, ChainReach V n v w
  have hRel_refl : ∀ v : 𝒱, Rel v v := fun v ↦ ⟨0, rfl⟩
  have hRel_symm : ∀ {v w : 𝒱}, Rel v w → Rel w v := fun ⟨n, h⟩ ↦ ⟨n, chainReach_symm h⟩
  have hRel_trans : ∀ {a b c : 𝒱}, Rel a b → Rel b c → Rel a c :=
    fun ⟨n, h1⟩ ⟨m, h2⟩ ↦ ⟨n + m, chainReach_add h1 h2⟩
  let cls : 𝒱 → Set 𝒱 := fun v ↦ {w : 𝒱 | Rel v w}
  have hcls_cnt : ∀ v : 𝒱, (cls v).Countable := fun v ↦ by
    have hEq : cls v = ⋃ n : ℕ, {w : 𝒱 | ChainReach V n v w} := by
      ext w; simp [cls, Rel]
    rw [hEq]
    exact countable_iUnion fun n ↦ (finite_chainReach hVfin n v).countable
  let Classes : Set (Set 𝒱) := range cls
  let P : Classes → Set Y := fun C ↦ ⋃ v ∈ C.val, V v
  let W : Classes → Set (Set Y) := fun C ↦ V '' C.val
  have hPo : ∀ C : Classes, IsOpen (P C) := fun C ↦
    isOpen_biUnion fun v _ ↦ h𝒱o v.val v.property
  have hPdisj : Pairwise fun C₁ C₂ : Classes ↦ Disjoint (P C₁) (P C₂) := by
    intro C₁ C₂ hne
    rw [disjoint_left]
    intro y hy₁ hy₂
    obtain ⟨v₁, hv₁, hyv₁⟩ := mem_iUnion₂.1 hy₁
    obtain ⟨v₂, hv₂, hyv₂⟩ := mem_iUnion₂.1 hy₂
    have h12 : Rel v₁ v₂ := ⟨1, v₁, rfl, y, hyv₁, hyv₂⟩
    apply hne
    apply Subtype.ext
    rcases C₁.property with ⟨a₁, ha₁⟩
    rcases C₂.property with ⟨a₂, ha₂⟩
    rw [← ha₁] at hv₁ ⊢
    rw [← ha₂] at hv₂ ⊢
    ext w
    exact ⟨fun hw ↦ hRel_trans hv₂ (hRel_trans (hRel_symm h12) (hRel_trans (hRel_symm hv₁) hw)),
      fun hw ↦ hRel_trans hv₁ (hRel_trans h12 (hRel_trans (hRel_symm hv₂) hw))⟩
  have hPcov : ⋃ C : Classes, P C = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv𝒱, hyv⟩ := mem_sUnion.1 (h𝒱cov.symm ▸ mem_univ y)
    let v' : 𝒱 := ⟨v, hv𝒱⟩
    exact mem_iUnion.2 ⟨⟨cls v', v', rfl⟩, mem_iUnion₂.2 ⟨v', hRel_refl v', hyv⟩⟩
  have hPclopen : ∀ C : Classes, IsClopen (P C) := fun C ↦ by
    refine ⟨?_, hPo C⟩
    rw [← isOpen_compl_iff]
    have hEq : (P C)ᶜ = ⋃ (C' : Classes) (_ : C' ≠ C), P C' := by
      ext y
      simp only [mem_compl_iff, mem_iUnion]
      constructor
      · intro hy
        obtain ⟨C', hyC'⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ y)
        exact ⟨C', fun h ↦ hy (h ▸ hyC'), hyC'⟩
      · rintro ⟨C', hne, hyC'⟩ hyC
        exact disjoint_left.1 (hPdisj hne) hyC' hyC
    rw [hEq]
    exact isOpen_iUnion fun C' ↦ isOpen_iUnion fun _ ↦ hPo C'
  refine ⟨Classes, P, W, hPclopen, hPdisj, hPcov, ?_, ?_, ?_⟩
  · rintro ⟨C, v, rfl⟩
    exact (hcls_cnt v).image V
  · intro C
    ext y
    simp only [W, P, mem_sUnion, mem_image, mem_iUnion]
    constructor
    · rintro ⟨_, ⟨v, hvC, rfl⟩, hyv⟩
      exact ⟨v, hvC, hyv⟩
    · rintro ⟨v, hvC, hyv⟩
      exact ⟨V v, ⟨v, hvC, rfl⟩, hyv⟩
  · rintro C _ ⟨v, _, rfl⟩
    exact ⟨h𝒱o v.val v.property, hVcomp v, h𝒱ref v.val v.property⟩

/-! ### Theorem 1: Compact Hausdorff hereditarily paracompact spaces are Fréchet–Urysohn -/

/-- Every compact Hausdorff hereditarily paracompact space is Fréchet–Urysohn. -/
theorem compact_t2_hereditarilyParacompact_frechetUrysohn
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilyParacompactSpace X] : FrechetUrysohnSpace X := by
  classical
  refine ⟨fun S x hx ↦ ?_⟩
  by_cases hxS : x ∈ S
  · exact ⟨fun _ ↦ x, fun _ ↦ hxS, tendsto_const_nhds⟩
  let Y : Set X := {y : X | y ≠ x}
  have hSY : S ⊆ Y := fun y hyS heq ↦ hxS (heq ▸ hyS)
  have : ParacompactSpace Y := HereditarilyParacompactSpace.out Y
  let 𝒰 : Set (Set Y) := {u : Set Y | IsOpen u ∧ IsCompact (closure u)}
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨Uy, Vx, hUyo, hVxo, hyUy, hxVx, hdisj⟩ := t2_separation y.property
    let u : Set Y := Subtype.val ⁻¹' Uy
    have huo : IsOpen u := hUyo.preimage continuous_subtypeVal
    have hcl_sub : closure (Subtype.val '' u) ⊆ Y := by
      have h1 : Subtype.val '' u ⊆ Vxᶜ := by
        rintro _ ⟨z, hz, rfl⟩
        exact fun hzVx ↦ disjoint_left.1 hdisj hz hzVx
      refine (closure_minimal h1 hVxo.isClosed_compl).trans fun z hz heq ↦ hz (heq ▸ hxVx)
    have huc : IsCompact (closure u) := by
      rw [Topology.IsInducing.subtypeVal.isCompact_iff,
        Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image,
        image_preimage_eq_iff.2 (by rwa [Subtype.range_coe])]
      exact isClosed_closure.isCompact
    exact mem_sUnion.2 ⟨u, ⟨huo, huc⟩, hyUy⟩
  obtain ⟨ι, P, W, hPclopen, hPdisj, hPcov, hWc, hWcov, hWprop⟩ :=
    paracompact_clopen_sigmaCompact_partition (𝒰 := 𝒰) (fun _ h ↦ h.1) (fun _ h ↦ h.2) h𝒰cov
  let S' : Set Y := Subtype.val ⁻¹' S
  let I : Set ι := {i : ι | (S' ∩ P i).Nonempty}
  have hKcomp : ∀ {O : Set X}, IsOpen O → x ∈ O → IsCompact (Subtype.val ⁻¹' Oᶜ : Set Y) := by
    intro O hOo hxO
    have hsub : Oᶜ ⊆ Y := fun y hy heq ↦ hy (heq ▸ hxO)
    rw [Topology.IsInducing.subtypeVal.isCompact_iff,
      image_preimage_eq_iff.2 (by rwa [Subtype.range_coe])]
    exact hOo.isClosed_compl.isCompact
  by_cases hIinf : I.Infinite
  · let e := hIinf.natEmbedding
    have he_inj : Injective (fun n ↦ (e n).val) := Subtype.val_injective.comp e.injective
    choose s' hs'S hs'P using fun n : ℕ ↦ (e n).property
    refine ⟨fun n ↦ (s' n).val, hs'S, ?_⟩
    rw [tendsto_nhds]
    intro O hOo hxO
    obtain ⟨F, hFcov⟩ := (hKcomp hOo hxO).elim_finite_subcover P (fun i ↦ (hPclopen i).isOpen)
      (fun y _ ↦ hPcov.symm ▸ mem_univ y)
    have hfin : {n : ℕ | (e n).val ∈ F}.Finite := F.finite_toSet.preimage he_inj.injOn
    obtain ⟨M, hM⟩ := hfin.bddAbove
    refine eventually_atTop.2 ⟨M + 1, fun n hn ↦ ?_⟩
    by_contra hnot
    obtain ⟨j, hjF, hjP⟩ := mem_iUnion₂.1 (hFcov hnot)
    have heq : (e n).val = j := by
      by_contra hne
      exact disjoint_left.1 (hPdisj hne) (hs'P n) hjP
    have hle : n ≤ M := hM (show (e n).val ∈ F from heq ▸ hjF)
    omega
  · have hIfin : I.Finite := Set.not_infinite.1 hIinf
    let Z : Set Y := ⋃ i ∈ I, P i
    have hZc : IsClosed Z := hIfin.isClosed_biUnion fun i _ ↦ (hPclopen i).isClosed
    have hS'Z : S' ⊆ Z := fun y hyS' ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ y)
      exact mem_iUnion₂.2 ⟨i, ⟨y, hyS', hi⟩, hi⟩
    let 𝒲 : Set (Set Y) := ⋃ i ∈ I, W i
    have h𝒲c : 𝒲.Countable := hIfin.countable.biUnion fun i _ ↦ hWc i
    have h𝒲cov : ⋃₀ 𝒲 = Z := by
      ext y
      simp only [𝒲, Z, mem_sUnion, mem_iUnion]
      constructor
      · rintro ⟨w, ⟨i, hiI, hw⟩, hyw⟩
        exact ⟨i, hiI, hWcov i ▸ mem_sUnion.2 ⟨w, hw, hyw⟩⟩
      · rintro ⟨i, hiI, hyP⟩
        obtain ⟨w, hw, hyw⟩ := mem_sUnion.1 ((hWcov i).symm ▸ hyP)
        exact ⟨w, ⟨i, hiI, hw⟩, hyw⟩
    have h𝒲ne : 𝒲.Nonempty := by
      by_contra hne
      have hZemp : Z = ∅ := by
        rw [← h𝒲cov, not_nonempty_iff_eq_empty.1 hne, sUnion_empty]
      have hSemp : S = ∅ := by
        refine eq_empty_of_forall_notMem fun y hyS ↦ ?_
        have : (⟨y, hSY hyS⟩ : Y) ∈ Z := hS'Z hyS
        rw [hZemp] at this
        exact this
      rw [hSemp, closure_empty] at hx
      exact hx
    have : Countable 𝒲 := h𝒲c.to_subtype
    have : Nonempty 𝒲 := h𝒲ne.to_subtype
    obtain ⟨w, hw_surj⟩ := exists_surjective_nat 𝒲
    have hw_open : ∀ k : ℕ, IsOpen (w k).val := fun k ↦ by
      obtain ⟨i, _, hwi⟩ := mem_iUnion₂.1 (w k).property
      exact (hWprop i _ hwi).1
    have hw_comp : ∀ k : ℕ, IsCompact (closure (w k).val) := fun k ↦ by
      obtain ⟨i, _, hwi⟩ := mem_iUnion₂.1 (w k).property
      exact (hWprop i _ hwi).2.1
    let K : ℕ → Set X := fun n ↦ ⋃ k ≤ n, Subtype.val '' closure (w k).val
    have hKc : ∀ n, IsClosed (K n) := fun n ↦
      (finite_le_nat n).isClosed_biUnion fun k _ ↦
        ((hw_comp k).image continuous_subtypeVal).isClosed
    have hxK : ∀ n, x ∉ K n := fun n hxKn ↦ by
      obtain ⟨k, _, y, _, hyx⟩ := mem_iUnion₂.1 hxKn
      exact y.property hyx
    have hpick : ∀ n : ℕ, ∃ y ∈ S, y ∉ K n := fun n ↦ by
      obtain ⟨y, hyKc, hyS⟩ := mem_closure_iff.1 hx (K n)ᶜ (hKc n).isOpen_compl (hxK n)
      exact ⟨y, hyS, hyKc⟩
    choose s hsS hsK using hpick
    refine ⟨s, hsS, ?_⟩
    rw [tendsto_nhds]
    intro O hOo hxO
    let L : Set Y := (Subtype.val ⁻¹' Oᶜ) ∩ Z
    have hLcomp : IsCompact L := (hKcomp hOo hxO).inter_right hZc
    have hLcov : L ⊆ ⋃ k : ℕ, (w k).val := fun y ⟨_, hyZ⟩ ↦ by
      obtain ⟨u, hu𝒲, hyu⟩ := mem_sUnion.1 (h𝒲cov.symm ▸ hyZ)
      obtain ⟨k, hk⟩ := hw_surj ⟨u, hu𝒲⟩
      exact mem_iUnion.2 ⟨k, (congrArg Subtype.val hk).symm ▸ hyu⟩
    obtain ⟨F, hFcov⟩ := hLcomp.elim_finite_subcover (fun k ↦ (w k).val) hw_open hLcov
    refine eventually_atTop.2 ⟨F.sup id, fun n hn ↦ ?_⟩
    by_contra hnot
    let y : Y := ⟨s n, hSY (hsS n)⟩
    have hyL : y ∈ L := ⟨hnot, hS'Z (hsS n)⟩
    obtain ⟨k, hkF, hywk⟩ := mem_iUnion₂.1 (hFcov hyL)
    have hkn : k ≤ n := le_trans (Finset.le_sup (f := id) hkF) hn
    exact hsK n (mem_iUnion₂.2 ⟨k, hkn, y, subset_closure hywk, rfl⟩)

/-! ### Theorem 2: Compact Hausdorff hereditarily paracompact scattered spaces are Eberlein -/

/-- Every empty space is Eberlein compact. -/
private theorem eberleinCompactSpace_of_isEmpty {A : Type u} [TopologicalSpace A] [IsEmpty A] :
    EberleinCompactSpace A :=
  ⟨⟨inferInstance, inferInstance, PEmpty, isEmptyElim,
    ⟨⟨Subsingleton.elim _ _⟩, isEmptyElim⟩, isEmptyElim⟩⟩

/-- Any compact space that embeds into an Eberlein compact space is Eberlein compact. -/
private theorem eberleinCompactSpace_of_isEmbedding {A B : Type u} [TopologicalSpace A]
    [TopologicalSpace B] [CompactSpace A] [hB : EberleinCompactSpace B]
    {f : A → B} (hf : IsEmbedding f) : EberleinCompactSpace A := by
  rcases hB.out with ⟨_, _, Γ, e, he, hc0⟩
  exact ⟨⟨inferInstance, hf.t2Space, Γ, e ∘ f, he.comp hf, fun a ε hε ↦ hc0 (f a) ε hε⟩⟩

/-- A compact Hausdorff space partitioned into pairwise disjoint clopen Eberlein compact subsets
together with at most one remaining point is Eberlein compact. -/
private theorem eberleinCompact_of_clopen_partition_subsingleton_compl
    {K : Type u} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {ι : Type u} {L : ι → Set K}
    (hLclopen : ∀ i, IsClopen (L i))
    (hLdisj : Pairwise fun i j ↦ Disjoint (L i) (L j))
    (hLsub : (⋃ i, L i)ᶜ.Subsingleton)
    (hLeb : ∀ i, EberleinCompactSpace (L i)) :
    EberleinCompactSpace K := by
  classical
  have hdata : ∀ i : ι, ∃ (Γ : Type u) (φ : L i → (Γ → ℝ)), IsEmbedding φ ∧
      ∀ (y : L i) (ε : ℝ), 0 < ε → {γ : Γ | ε ≤ |φ y γ|}.Finite := fun i ↦ (hLeb i).out.2.2
  choose Γ φ hφemb hφc0 using hdata
  let Γ' : Type u := ι ⊕ Σ i : ι, Γ i
  let e : K → (Γ' → ℝ) := fun y α ↦
    match α with
    | Sum.inl i => if y ∈ L i then 1 else 0
    | Sum.inr ⟨i, γ⟩ => if h : y ∈ L i then φ i ⟨y, h⟩ γ else 0
  have he_cont : Continuous e := by
    refine continuous_pi fun α ↦ ?_
    rcases α with i | ⟨i, γ⟩
    · rw [continuous_iff_continuousAt]
      intro y
      by_cases hy : y ∈ L i
      · refine (continuousAt_const (y := (1 : ℝ))).congr ?_
        filter_upwards [(hLclopen i).isOpen.mem_nhds hy] with z hz
        simp [e, hz]
      · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(hLclopen i).isClosed.isOpen_compl.mem_nhds hy] with z hz
        have hz' : z ∉ L i := hz
        simp [e, hz']
    · rw [continuous_iff_continuousAt]
      intro y
      by_cases hy : y ∈ L i
      · have hOn : ContinuousOn (fun z : K ↦ e z (Sum.inr ⟨i, γ⟩)) (L i) := by
          rw [continuousOn_iff_continuous_domRestrict]
          have hEq : (L i).domRestrict (fun z : K ↦ e z (Sum.inr ⟨i, γ⟩)) =
              fun z : L i ↦ φ i z γ := by
            funext z
            simp [Set.domRestrict, e]
          rw [hEq]
          exact (continuous_apply γ).comp (hφemb i).continuous
        exact hOn.continuousAt ((hLclopen i).isOpen.mem_nhds hy)
      · refine (continuousAt_const (y := (0 : ℝ))).congr ?_
        filter_upwards [(hLclopen i).isClosed.isOpen_compl.mem_nhds hy] with z hz
        have hz' : z ∉ L i := hz
        simp [e, hz']
  have he_inj : Injective e := by
    intro y₁ y₂ h
    by_cases h1 : y₁ ∈ ⋃ i, L i
    · obtain ⟨i, hy₁⟩ := mem_iUnion.1 h1
      have hval := congrFun h (Sum.inl i)
      simp only [e, hy₁, ite_true] at hval
      have hy₂ : y₂ ∈ L i := by
        by_contra hnot
        simp [hnot] at hval
      have hφeq : φ i ⟨y₁, hy₁⟩ = φ i ⟨y₂, hy₂⟩ := by
        funext γ
        have hγ := congrFun h (Sum.inr ⟨i, γ⟩)
        simpa [e, hy₁, hy₂] using hγ
      exact congrArg Subtype.val ((hφemb i).injective hφeq)
    · have h2 : y₂ ∉ ⋃ i, L i := by
        intro h2
        obtain ⟨i, hy₂⟩ := mem_iUnion.1 h2
        have hy₁ : y₁ ∉ L i := fun hy₁ ↦ h1 (mem_iUnion.2 ⟨i, hy₁⟩)
        have hval := congrFun h (Sum.inl i)
        simp [e, hy₁, hy₂] at hval
      exact hLsub h1 h2
  have hc0 : ∀ (y : K) (ε : ℝ), 0 < ε → {α : Γ' | ε ≤ |e y α|}.Finite := by
    intro y ε hε
    by_cases hy : y ∈ ⋃ i, L i
    · obtain ⟨i, hyi⟩ := mem_iUnion.1 hy
      let S : Set (Γ i) := {γ : Γ i | ε ≤ |φ i ⟨y, hyi⟩ γ|}
      have hSf : S.Finite := hφc0 i ⟨y, hyi⟩ ε hε
      refine ((finite_singleton (Sum.inl i)).union
        (hSf.image fun γ ↦ Sum.inr ⟨i, γ⟩)).subset ?_
      rintro (j | ⟨j, γ⟩) hmem
      · by_cases hji : j = i
        · exact Or.inl (congrArg Sum.inl hji)
        · have hyj : y ∉ L j := fun hyj ↦ disjoint_left.1 (hLdisj hji) hyj hyi
          have h0 : e y (Sum.inl j) = 0 := by simp [e, hyj]
          have : ε ≤ |(0 : ℝ)| := by change ε ≤ |e y (Sum.inl j)| at hmem; rwa [h0] at hmem
          rw [abs_zero] at this
          exact False.elim (not_lt_of_ge this hε)
      · by_cases hji : j = i
        · subst hji
          have hval : e y (Sum.inr ⟨j, γ⟩) = φ j ⟨y, hyi⟩ γ := by simp [e, hyi]
          exact Or.inr ⟨γ, by change ε ≤ |e y (Sum.inr ⟨j, γ⟩)| at hmem; rwa [hval] at hmem, rfl⟩
        · have hyj : y ∉ L j := fun hyj ↦ disjoint_left.1 (hLdisj hji) hyj hyi
          have h0 : e y (Sum.inr ⟨j, γ⟩) = 0 := by simp [e, hyj]
          have : ε ≤ |(0 : ℝ)| := by change ε ≤ |e y (Sum.inr ⟨j, γ⟩)| at hmem; rwa [h0] at hmem
          rw [abs_zero] at this
          exact False.elim (not_lt_of_ge this hε)
    · refine finite_empty.subset fun α hmem ↦ ?_
      have h0 : e y α = 0 := by
        rcases α with j | ⟨j, γ⟩ <;>
          have hyj : y ∉ L j := fun hyj ↦ hy (mem_iUnion.2 ⟨j, hyj⟩) <;>
          simp [e, hyj]
      have : ε ≤ |(0 : ℝ)| := by simpa only [mem_ofPred_eq, h0] using hmem
      rw [abs_zero] at this
      exact not_lt_of_ge this hε
  exact ⟨⟨inferInstance, inferInstance, Γ', e, (he_cont.isClosedEmbedding he_inj).isEmbedding, hc0⟩⟩

/-- Disjointifying a sequence of sets `D : ℕ → Set X` preserves the union and yields pairwise
disjoint subsets. -/
private theorem iUnion_sdiff_lt_eq {α : Type u} (D : ℕ → Set α) :
    (⋃ n : ℕ, D n \ ⋃ j < n, D j) = ⋃ n : ℕ, D n := by
  classical
  ext x
  simp only [mem_iUnion, Set.mem_sdiff, not_exists]
  constructor
  · rintro ⟨n, hn, _⟩
    exact ⟨n, hn⟩
  · intro h
    exact ⟨Nat.find h, Nat.find_spec h, fun j hj ↦ Nat.find_min h hj⟩

/-- If a clopen set `K` in a compact Hausdorff hereditarily paracompact zero-dimensional space
has the property that every point of `K \ {x}` admits a clopen Eberlein compact neighbourhood,
then `K` itself is Eberlein compact. -/
private theorem eberleinCompact_of_clopen_punctured_local_eberlein
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilyParacompactSpace X] [ZeroDimensionalSpace X]
    {K : Set X} (hKclopen : IsClopen K) {x : X}
    (hloc : ∀ y ∈ K, y ≠ x → ∃ U : Set X, IsClopen U ∧ y ∈ U ∧ EberleinCompactSpace U) :
    EberleinCompactSpace K := by
  classical
  let Y : Set X := K \ {x}
  have hYo : IsOpen Y := hKclopen.isOpen.sdiff isClosed_singleton
  have : ParacompactSpace Y := HereditarilyParacompactSpace.out Y
  let 𝒰 : Set (Set Y) :=
    {u : Set Y | IsClopen (Subtype.val '' u) ∧ EberleinCompactSpace (Subtype.val '' u)}
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := fun u hu ↦ by
    have hEq : u = Subtype.val ⁻¹' (Subtype.val '' u) :=
      (Subtype.val_injective.preimage_image u).symm
    rw [hEq]
    exact hu.1.isOpen.preimage continuous_subtypeVal
  have h𝒰c : ∀ u ∈ 𝒰, IsCompact (closure u) := fun u hu ↦ by
    have hEq : u = Subtype.val ⁻¹' (Subtype.val '' u) :=
      (Subtype.val_injective.preimage_image u).symm
    have hucl : IsClosed u := by
      rw [hEq]
      exact hu.1.isClosed.preimage continuous_subtypeVal
    rw [hucl.closure_eq, Topology.IsInducing.subtypeVal.isCompact_iff]
    exact hu.1.isClosed.isCompact
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨U, hUclopen, hyU, hUeb⟩ := hloc y.val y.property.1 y.property.2
    obtain ⟨C, hCclopen, hyC, hCsub⟩ :=
      exists_isClopen_mem_of_isOpen (hUclopen.isOpen.inter hYo) ⟨hyU, y.property⟩
    have hCY : C ⊆ Y := hCsub.trans inter_subset_right
    have hCU : C ⊆ U := hCsub.trans inter_subset_left
    let u : Set Y := Subtype.val ⁻¹' C
    have himg : Subtype.val '' u = C := image_preimage_eq_iff.2 (by rwa [Subtype.range_coe])
    have : CompactSpace C := isCompact_iff_compactSpace.1 hCclopen.isClosed.isCompact
    have hCeb : EberleinCompactSpace C :=
      eberleinCompactSpace_of_isEmbedding (f := Set.inclusion hCU)
        ((continuous_inclusion hCU).isClosedEmbedding (Set.inclusion_injective hCU)).isEmbedding
    exact mem_sUnion.2 ⟨u, ⟨himg.symm ▸ hCclopen, himg.symm ▸ hCeb⟩, hyC⟩
  obtain ⟨ι, P, W, hPclopen, hPdisj, hPcov, hWc, hWcov, hWprop⟩ :=
    paracompact_clopen_sigmaCompact_partition h𝒰o h𝒰c h𝒰cov
  have hpiece : ∀ i : ι, ∃ D : ℕ → Set X, (∀ n, IsClopen (D n)) ∧
      (∀ n, D n ⊆ Subtype.val '' P i) ∧ (∀ n, EberleinCompactSpace (D n)) ∧
      (⋃ n, D n) = Subtype.val '' P i := by
    intro i
    by_cases hWne : (W i).Nonempty
    · have : Countable (W i) := (hWc i).to_subtype
      have : Nonempty (W i) := hWne.to_subtype
      obtain ⟨w, hw_surj⟩ := exists_surjective_nat (W i)
      have hstep : ∀ n : ℕ, ∃ D : Set X, IsClopen D ∧ Subtype.val '' (w n).val ⊆ D ∧
          D ⊆ Subtype.val '' P i ∧ EberleinCompactSpace D := by
        intro n
        obtain ⟨_, hwcomp, u, hu𝒰, hwu⟩ := hWprop i (w n).val (w n).property
        have hcl_sub_P : closure (w n).val ⊆ P i :=
          closure_minimal (hWcov i ▸ subset_sUnion_of_mem (w n).property) (hPclopen i).isClosed
        have hucl : IsClosed u := by
          have hEq : u = Subtype.val ⁻¹' (Subtype.val '' u) :=
            (Subtype.val_injective.preimage_image u).symm
          rw [hEq]
          exact hu𝒰.1.isClosed.preimage continuous_subtypeVal
        have hcl_sub_u : closure (w n).val ⊆ u := closure_minimal hwu hucl
        have hZclosed : IsClosed (Subtype.val '' closure (w n).val) :=
          (hwcomp.image continuous_subtypeVal).isClosed
        have hOopen : IsOpen ((Subtype.val '' P i) ∩ (Subtype.val '' u)) :=
          (hYo.isOpenMap_subtypeVal _ (hPclopen i).isOpen).inter hu𝒰.1.isOpen
        have hZO : Subtype.val '' closure (w n).val ⊆
            (Subtype.val '' P i) ∩ (Subtype.val '' u) :=
          subset_inter (image_mono hcl_sub_P) (image_mono hcl_sub_u)
        obtain ⟨D, hDclopen, hZD, hDO⟩ :=
          exists_clopen_of_closed_subset_open hZclosed hOopen hZO
        have : CompactSpace D := isCompact_iff_compactSpace.1 hDclopen.isClosed.isCompact
        have hDU : D ⊆ Subtype.val '' u := hDO.trans inter_subset_right
        have : EberleinCompactSpace (Subtype.val '' u) := hu𝒰.2
        have hDeb : EberleinCompactSpace D :=
          eberleinCompactSpace_of_isEmbedding (f := Set.inclusion hDU)
            ((continuous_inclusion hDU).isClosedEmbedding
              (Set.inclusion_injective hDU)).isEmbedding
        exact ⟨D, hDclopen, (image_mono subset_closure).trans hZD,
          hDO.trans inter_subset_left, hDeb⟩
      choose D hDclopen hwD hDP hDeb using hstep
      refine ⟨D, hDclopen, hDP, hDeb, Subset.antisymm (iUnion_subset hDP) ?_⟩
      rintro _ ⟨y, hyP, rfl⟩
      obtain ⟨v, hvW, hyv⟩ := mem_sUnion.1 ((hWcov i).symm ▸ hyP)
      obtain ⟨n, hn⟩ := hw_surj ⟨v, hvW⟩
      exact mem_iUnion.2 ⟨n, hwD n ⟨y, (congrArg Subtype.val hn).symm ▸ hyv, rfl⟩⟩
    · have hPemp : P i = ∅ := by
        rw [← hWcov i, not_nonempty_iff_eq_empty.1 hWne, sUnion_empty]
      refine ⟨fun _ ↦ ∅, fun _ ↦ isClopen_empty, fun _ ↦ empty_subset _,
        fun _ ↦ eberleinCompactSpace_of_isEmpty, ?_⟩
      simp [hPemp]
  choose D hDclopen hDP hDeb hDcov using hpiece
  let L' : ι × ULift.{u} ℕ → Set X := fun p ↦ D p.1 p.2.down \ ⋃ j < p.2.down, D p.1 j
  have hL'clopen : ∀ p, IsClopen (L' p) := fun p ↦
    (hDclopen p.1 p.2.down).diff ((finite_lt_nat p.2.down).isClopen_biUnion fun j _ ↦
      hDclopen p.1 j)
  have hL'subP : ∀ p, L' p ⊆ Subtype.val '' P p.1 := fun p ↦ sdiff_subset.trans (hDP p.1 p.2.down)
  have hL'disj : Pairwise fun p q ↦ Disjoint (L' p) (L' q) := by
    rintro ⟨i₁, ⟨n₁⟩⟩ ⟨i₂, ⟨n₂⟩⟩ hne
    by_cases hi : i₁ = i₂
    · subst hi
      have hn : n₁ ≠ n₂ := fun h ↦ hne (by subst h; rfl)
      rw [disjoint_left]
      intro z hz₁ hz₂
      rcases lt_or_gt_of_ne hn with hlt | hgt
      · exact hz₂.2 (mem_iUnion₂.2 ⟨n₁, hlt, hz₁.1⟩)
      · exact hz₁.2 (mem_iUnion₂.2 ⟨n₂, hgt, hz₂.1⟩)
    · exact ((hPdisj hi).image Subtype.val_injective.injOn (subset_univ _) (subset_univ _)).mono
        (hL'subP _) (hL'subP _)
  have hL'cov : (⋃ p, L' p) = Y := by
    ext z
    constructor
    · intro hz
      obtain ⟨p, hzp⟩ := mem_iUnion.1 hz
      exact Subtype.coe_image_subset Y _ (hL'subP p hzp)
    · intro hzY
      obtain ⟨i, hiP⟩ := mem_iUnion.1 (hPcov.symm ▸ mem_univ (⟨z, hzY⟩ : Y))
      have hzD : z ∈ ⋃ n, D i n := hDcov i ▸ ⟨⟨z, hzY⟩, hiP, rfl⟩
      rw [← iUnion_sdiff_lt_eq (D i)] at hzD
      obtain ⟨n, hzn⟩ := mem_iUnion.1 hzD
      exact mem_iUnion.2 ⟨(i, ULift.up n), hzn⟩
  have : CompactSpace K := isCompact_iff_compactSpace.1 hKclopen.isClosed.isCompact
  let L : ι × ULift.{u} ℕ → Set K := fun p ↦ Subtype.val ⁻¹' L' p
  have hLclopen : ∀ p, IsClopen (L p) := fun p ↦ (hL'clopen p).preimage continuous_subtypeVal
  have hLdisj : Pairwise fun p q ↦ Disjoint (L p) (L q) := fun _ _ hne ↦
    (hL'disj hne).preimage Subtype.val
  have hLsub : (⋃ p, L p)ᶜ.Subsingleton := by
    intro a ha b hb
    apply Subtype.ext
    have ha' : a.val ∉ Y := fun haY ↦ by
      obtain ⟨p, hap⟩ := mem_iUnion.1 (hL'cov.symm ▸ haY)
      exact ha (mem_iUnion.2 ⟨p, hap⟩)
    have hb' : b.val ∉ Y := fun hbY ↦ by
      obtain ⟨p, hbp⟩ := mem_iUnion.1 (hL'cov.symm ▸ hbY)
      exact hb (mem_iUnion.2 ⟨p, hbp⟩)
    have hax : a.val = x := by
      by_contra hne
      exact ha' ⟨a.property, hne⟩
    have hbx : b.val = x := by
      by_contra hne
      exact hb' ⟨b.property, hne⟩
    exact hax.trans hbx.symm
  have hLeb : ∀ p, EberleinCompactSpace (L p) := fun p ↦ by
    have : CompactSpace (L p) := isCompact_iff_compactSpace.1 (hLclopen p).isClosed.isCompact
    have : EberleinCompactSpace (D p.1 p.2.down) := hDeb p.1 p.2.down
    let f : L p → D p.1 p.2.down := fun z ↦ ⟨z.val.val, z.property.1⟩
    have hf_cont : Continuous f :=
      (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
    have hf_inj : Injective f := fun _ _ h ↦
      Subtype.ext (Subtype.ext (congrArg (fun a : D p.1 p.2.down ↦ a.val) h))
    exact eberleinCompactSpace_of_isEmbedding (hf_cont.isClosedEmbedding hf_inj).isEmbedding
  exact eberleinCompact_of_clopen_partition_subsingleton_compl hLclopen hLdisj hLsub hLeb

/-- Every compact Hausdorff hereditarily paracompact scattered space is Eberlein compact. -/
theorem compact_t2_hereditarilyParacompact_scattered_eberlein
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [HereditarilyParacompactSpace X] [ScatteredSpace X] : EberleinCompactSpace X := by
  classical
  have : ZeroDimensionalSpace X := inferInstance
  let E : Set X := {x : X | ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ EberleinCompactSpace U}
  let F : Set X := Eᶜ
  have hFempty : F = ∅ := by
    by_contra hFne
    obtain ⟨x, hxF, V, hVnhd, hVF⟩ := ScatteredSpace.exists_isolated (ne_empty_iff_nonempty.1 hFne)
    obtain ⟨V', hV'V, hV'o, hxV'⟩ := mem_nhds_iff.1 hVnhd
    obtain ⟨K, hKclopen, hxK, hKV'⟩ := exists_isClopen_mem_of_isOpen hV'o hxV'
    have hKF : ∀ y ∈ K, y ≠ x → y ∈ E := fun y hyK hyx ↦ by
      by_contra hyE
      exact hyx (hVF ⟨hV'V (hKV' hyK), hyE⟩)
    exact hxF ⟨K, hKclopen, hxK, eberleinCompact_of_clopen_punctured_local_eberlein hKclopen hKF⟩
  have hEuniv : ∀ x : X, x ∈ E := fun x ↦ by
    by_contra hxE
    have : x ∈ F := hxE
    rw [hFempty] at this
    exact this
  choose U hUclopen hxU hUeb using hEuniv
  obtain ⟨t, htcov⟩ := isCompact_univ.elim_finite_subcover U (fun x ↦ (hUclopen x).isOpen)
    (fun x _ ↦ mem_iUnion.2 ⟨x, hxU x⟩)
  let eqv : Fin t.card ≃ t := t.equivFin.symm
  let D : ℕ → Set X := fun n ↦ if h : n < t.card then U (eqv ⟨n, h⟩).val else ∅
  have hDclopen : ∀ n, IsClopen (D n) := fun n ↦ by
    by_cases h : n < t.card
    · simpa only [D, h, dite_true] using hUclopen (eqv ⟨n, h⟩).val
    · simpa only [D, h, dite_false] using (isClopen_empty : IsClopen (∅ : Set X))
  have hDeb : ∀ n, EberleinCompactSpace (D n) := fun n ↦ by
    by_cases h : n < t.card
    · have hEq : D n = U (eqv ⟨n, h⟩).val := by simp [D, h]
      exact (Homeomorph.eberleinCompactSpace_iff (Homeomorph.setCongr hEq)).2 (hUeb _)
    · have hEq : D n = ∅ := by simp [D, h]
      exact (Homeomorph.eberleinCompactSpace_iff (Homeomorph.setCongr hEq)).2
        eberleinCompactSpace_of_isEmpty
  let L : ULift.{u} ℕ → Set X := fun n ↦ D n.down \ ⋃ j < n.down, D j
  have hLclopen : ∀ n, IsClopen (L n) := fun n ↦
    (hDclopen n.down).diff ((finite_lt_nat n.down).isClopen_biUnion fun j _ ↦ hDclopen j)
  have hLdisj : Pairwise fun m n ↦ Disjoint (L m) (L n) := by
    rintro ⟨m⟩ ⟨n⟩ hne
    have hmn : m ≠ n := fun h ↦ hne (congrArg ULift.up h)
    rw [disjoint_left]
    intro z hzm hzn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hzn.2 (mem_iUnion₂.2 ⟨m, hlt, hzm.1⟩)
    · exact hzm.2 (mem_iUnion₂.2 ⟨n, hgt, hzn.1⟩)
  have hLcov : (⋃ n, L n) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨x, hxt, hzx⟩ := mem_iUnion₂.1 (htcov (mem_univ z))
    let k : Fin t.card := eqv.symm ⟨x, hxt⟩
    have hzD : z ∈ ⋃ n, D n := by
      refine mem_iUnion.2 ⟨k.val, ?_⟩
      simp only [D, k.isLt, dite_true, Fin.eta, Equiv.apply_symm_apply, k]
      exact hzx
    rw [← iUnion_sdiff_lt_eq D] at hzD
    obtain ⟨n, hzn⟩ := mem_iUnion.1 hzD
    exact mem_iUnion.2 ⟨ULift.up n, hzn⟩
  have hLeb : ∀ n, EberleinCompactSpace (L n) := fun n ↦ by
    have : CompactSpace (L n) := isCompact_iff_compactSpace.1 (hLclopen n).isClosed.isCompact
    have : EberleinCompactSpace (D n.down) := hDeb n.down
    exact eberleinCompactSpace_of_isEmbedding (f := Set.inclusion sdiff_subset)
      ((continuous_inclusion sdiff_subset).isClosedEmbedding
        (Set.inclusion_injective sdiff_subset)).isEmbedding
  exact eberleinCompact_of_clopen_partition_subsingleton_compl hLclopen hLdisj
    (by rw [hLcov, compl_univ]; exact subsingleton_empty) hLeb

/-! ### Theorem 3: Compact Hausdorff completely normal sequential spaces are Fréchet–Urysohn -/

/-- For a sequence `f : ℕ → X` converging to `l` in a Hausdorff space, `insert l (f '' S)` is
closed for every `S : Set ℕ`. -/
private theorem isClosed_insert_image_of_tendsto {X : Type u} [TopologicalSpace X] [T2Space X]
    {f : ℕ → X} {l : X} (hf : Tendsto f atTop (𝓝 l)) (S : Set ℕ) :
    IsClosed (insert l (f '' S)) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro z hz
  have hzl : z ≠ l := fun h ↦ hz (Or.inl h)
  obtain ⟨Oz, Ol, hOzo, hOlo, hzOz, hlOl, hdisj⟩ := t2_separation hzl
  obtain ⟨M, hM⟩ := eventually_atTop.1 (hf.eventually (hOlo.mem_nhds hlOl))
  let F : Set X := f '' (S ∩ {n : ℕ | n < M})
  have hFc : IsClosed F := ((finite_lt_nat M).subset inter_subset_right).image f |>.isClosed
  have hzF : z ∉ F := fun ⟨n, ⟨hnS, _⟩, hfn⟩ ↦ hz (Or.inr ⟨n, hnS, hfn⟩)
  refine Filter.mem_of_superset ((hOzo.sdiff hFc).mem_nhds ⟨hzOz, hzF⟩) ?_
  rintro w ⟨hwOz, hwF⟩ (rfl | ⟨n, hnS, rfl⟩)
  · exact disjoint_left.1 hdisj hwOz hlOl
  · by_cases hnM : n < M
    · exact hwF ⟨n, ⟨hnS, hnM⟩, rfl⟩
    · exact disjoint_left.1 hdisj hwOz (hM n (le_of_not_gt hnM))

/-- Every compact Hausdorff completely normal sequential space is Fréchet–Urysohn
(Engelking 3.10.G). -/
theorem compact_t2_completelyNormal_sequential_frechetUrysohn
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [CompletelyNormalSpace X] [SequentialSpace X] : FrechetUrysohnSpace X := by
  classical
  refine ⟨fun A x hx ↦ ?_⟩
  by_contra hxA₁
  let A₁ : Set X := seqClosure A
  have hA₁_not_closed : ¬IsClosed A₁ := fun hcl ↦
    hxA₁ (closure_minimal subset_seqClosure hcl hx)
  have hA₁_not_seq : ¬IsSeqClosed A₁ := fun hseq ↦ hA₁_not_closed hseq.isClosed
  simp only [IsSeqClosed, not_forall] at hA₁_not_seq
  obtain ⟨y₀, y, hy₀A₁, hy₀tend, hyA₁⟩ := hA₁_not_seq
  have hev_notA : ∀ᶠ n in atTop, y₀ n ∉ A := by
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hfreq : ∃ᶠ n in atTop, y₀ n ∈ A := hnot.mono fun _ h ↦ not_not.1 h
    obtain ⟨φ, hφ, hφA⟩ := extraction_of_frequently_atTop hfreq
    exact hyA₁ ⟨y₀ ∘ φ, hφA, hy₀tend.comp hφ.tendsto_atTop⟩
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.1 hev_notA
  let g : ℕ → X := fun n ↦ y₀ (n + N₀)
  have hgA₁ : ∀ n, g n ∈ A₁ := fun n ↦ hy₀A₁ (n + N₀)
  have hg_ne : ∀ n, g n ≠ y := fun n heq ↦ hyA₁ (heq ▸ hgA₁ n)
  have hgtend : Tendsto g atTop (𝓝 y) := hy₀tend.comp (tendsto_add_atTop_nat N₀)
  have hstep : ∀ N : ℕ, ∃ m > N, ∀ k ≤ N, g m ≠ g k := fun N ↦ by
    let F : Finset X := (Finset.range (N + 1)).image g
    have hyF : y ∉ (F : Set X) := by
      simp only [F, Finset.mem_coe, Finset.mem_image, Finset.mem_range]
      rintro ⟨k, _, hgk⟩
      exact hg_ne k hgk
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (hgtend.eventually (F.finite_toSet.isClosed.isOpen_compl.mem_nhds hyF))
    refine ⟨max (N + 1) M, lt_of_lt_of_le (Nat.lt_succ_self N) (le_max_left _ _),
      fun k hk heq ↦ hM (max (N + 1) M) (le_max_right (N + 1) M) ?_⟩
    exact Finset.mem_coe.2 (Finset.mem_image.2
      ⟨k, Finset.mem_range.2 (Nat.lt_succ_of_le hk), heq.symm⟩)
  let φ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ Classical.choose (hstep prev)
  have hφ_gt : ∀ n, φ n < φ (n + 1) := fun n ↦ (Classical.choose_spec (hstep (φ n))).1
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ hφ_gt
  have hφ_ne : ∀ n k, k ≤ φ n → g (φ (n + 1)) ≠ g k := fun n ↦
    (Classical.choose_spec (hstep (φ n))).2
  let ys : ℕ → X := g ∘ φ
  have hysA₁ : ∀ n, ys n ∈ A₁ := fun n ↦ hgA₁ (φ n)
  have hys_ne : ∀ n, ys n ≠ y := fun n ↦ hg_ne (φ n)
  have hys_tend : Tendsto ys atTop (𝓝 y) := hgtend.comp hφ_mono.tendsto_atTop
  have hys_inj : Injective ys := by
    intro a b hab
    rcases lt_trichotomy a b with hlt | rfl | hgt
    · exfalso
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : b ≠ 0)
      exact hφ_ne m (φ a) (hφ_mono.monotone (by omega)) hab.symm
    · rfl
    · exfalso
      obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : a ≠ 0)
      exact hφ_ne m (φ b) (hφ_mono.monotone (by omega)) hab
  have hVex : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ ys n ∈ V ∧
      y ∉ closure V ∧ ∀ m, m ≠ n → ys m ∉ closure V := fun n ↦ by
    let C : Set X := insert y (ys '' {m : ℕ | m ≠ n})
    have hCc : IsClosed C := isClosed_insert_image_of_tendsto hys_tend {m : ℕ | m ≠ n}
    have hynC : ys n ∉ C := by
      rintro (heq | ⟨m, hmn, heq⟩)
      · exact hys_ne n heq
      · exact hmn (hys_inj heq)
    obtain ⟨K, hKnhd, hKc, hKC⟩ := exists_mem_nhds_isClosed_subset (hCc.isOpen_compl.mem_nhds hynC)
    obtain ⟨V, hVK, hVo, hynV⟩ := mem_nhds_iff.1 hKnhd
    have hclC : closure V ⊆ Cᶜ := (closure_minimal hVK hKc).trans hKC
    exact ⟨V, hVo, hynV, fun hyV ↦ hclC hyV (Or.inl rfl),
      fun m hmn hmV ↦ hclC hmV (Or.inr ⟨m, hmn, rfl⟩)⟩
  choose V hVo hysV _ hys_not_clV using hVex
  let U : ℕ → Set X := fun n ↦ V n \ ⋃ m < n, closure (V m)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    (hVo n).sdiff ((finite_lt_nat n).isClosed_biUnion fun _ _ ↦ isClosed_closure)
  have hysU : ∀ n, ys n ∈ U n := fun n ↦ by
    refine ⟨hysV n, ?_⟩
    simp only [mem_iUnion, not_exists]
    intro m hmn hmem
    exact hys_not_clV m n (Ne.symm (ne_of_lt hmn)) hmem
  have hUdisj : Pairwise fun m n ↦ Disjoint (U m) (U n) := by
    intro m n hmn
    rw [disjoint_left]
    intro z hzm hzn
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hzn.2 (mem_iUnion₂.2 ⟨m, hlt, subset_closure hzm.1⟩)
    · exact hzm.2 (mem_iUnion₂.2 ⟨n, hgt, subset_closure hzn.1⟩)
  have haex : ∀ n : ℕ, ∃ a : ℕ → X, (∀ k, a k ∈ A) ∧ (∀ k, a k ∈ U n) ∧
      Tendsto a atTop (𝓝 (ys n)) := fun n ↦ by
    obtain ⟨u, huA, hutend⟩ := hysA₁ n
    obtain ⟨K, hK⟩ := eventually_atTop.1 (hutend.eventually ((hUo n).mem_nhds (hysU n)))
    exact ⟨fun k ↦ u (k + K), fun k ↦ huA (k + K), fun k ↦ hK (k + K) (Nat.le_add_left K k),
      hutend.comp (tendsto_add_atTop_nat K)⟩
  choose a haA haU ha_tend using haex
  let P : Set X := range ys
  let B : Set X := {z : X | ∃ n k, a n k = z}
  let F : Set X := closure B \ (B ∪ P ∪ {y})
  have hPF : Disjoint (closure P) F := by
    have hclP : closure P ⊆ insert y P := by
      have hEq : insert y (ys '' univ) = insert y P := by rw [image_univ]
      exact closure_minimal (subset_insert y P)
        (hEq ▸ isClosed_insert_image_of_tendsto hys_tend univ)
    rw [disjoint_left]
    intro z hzP hzF
    rcases hclP hzP with rfl | hz
    · exact hzF.2 (Or.inr rfl)
    · exact hzF.2 (Or.inl (Or.inr hz))
  have hFP : Disjoint P (closure F) := by
    rw [disjoint_left]
    rintro _ ⟨n, rfl⟩ hclF
    obtain ⟨w, hwU, hwF⟩ := mem_closure_iff.1 hclF (U n) (hUo n) (hysU n)
    have hwcl : w ∈ closure (U n ∩ B) := by
      rw [mem_closure_iff]
      intro O hOo hwO
      obtain ⟨t, htOU, htB⟩ := mem_closure_iff.1 hwF.1 (O ∩ U n) (hOo.inter (hUo n)) ⟨hwO, hwU⟩
      exact ⟨t, htOU.1, htOU.2, htB⟩
    have hUnB : U n ∩ B ⊆ range (a n) := by
      rintro t ⟨htU, m, k, rfl⟩
      have hmn : m = n := by
        by_contra hne
        exact disjoint_left.1 (hUdisj hne) (haU m k) htU
      exact ⟨k, hmn ▸ rfl⟩
    have hcl_an : closure (range (a n)) ⊆ insert (ys n) (range (a n)) := by
      have hEq : insert (ys n) (a n '' univ) = insert (ys n) (range (a n)) := by rw [image_univ]
      exact closure_minimal (subset_insert _ _)
        (hEq ▸ isClosed_insert_image_of_tendsto (ha_tend n) univ)
    rcases hcl_an (closure_mono hUnB hwcl) with rfl | ⟨k, rfl⟩
    · exact hwF.2 (Or.inl (Or.inr ⟨n, rfl⟩))
    · exact hwF.2 (Or.inl (Or.inl ⟨n, k, rfl⟩))
  have hsep : Disjoint (𝓝ˢ P) (𝓝ˢ F) := CompletelyNormalSpace.completely_normal hPF hFP
  obtain ⟨G₀, hG₀, H₀, hH₀, hGH₀⟩ := Filter.disjoint_iff.1 hsep
  let G : Set X := interior G₀
  let H : Set X := interior H₀
  have hPG : P ⊆ G := fun z hz ↦
    mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hG₀ z hz)
  have hFH : F ⊆ H := fun z hz ↦
    mem_interior_iff_mem_nhds.2 (mem_nhdsSet_iff_forall.1 hH₀ z hz)
  have hclG_H : Disjoint (closure G) H :=
    (hGH₀.mono interior_subset interior_subset).closure_left isOpen_interior
  have hfex : ∀ n : ℕ, ∃ k : ℕ, a n k ∈ G := fun n ↦
    ((ha_tend n).eventually (isOpen_interior.mem_nhds (hPG ⟨n, rfl⟩))).exists
  choose f hfG using hfex
  let d : ℕ → X := fun n ↦ a n (f n)
  have hdtend_not : ¬Tendsto d atTop (𝓝 y) := fun htend ↦
    hyA₁ ⟨d, fun n ↦ haA n (f n), htend⟩
  rw [tendsto_nhds] at hdtend_not
  push Not at hdtend_not
  obtain ⟨W, hWo, hyW, hWnot⟩ := hdtend_not
  have hWfreq : ∃ᶠ n in atTop, d n ∉ W := Filter.not_eventually.1 hWnot
  obtain ⟨ψ, hψ_mono, hψW⟩ := extraction_of_frequently_atTop hWfreq
  let d' : ℕ → X := d ∘ ψ
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_clusterPt (f := Filter.map d' atTop)
    (le_principal_iff.2 univ_mem)
  have hz_clB : z ∈ closure B := by
    rw [mem_closure_iff_nhds]
    intro O hO
    obtain ⟨k, hk⟩ := (mapClusterPt_iff_frequently.1 hz O hO).exists
    exact ⟨d' k, hk, ψ k, f (ψ k), rfl⟩
  have hz_clG : z ∈ closure G := by
    rw [mem_closure_iff_nhds]
    intro O hO
    obtain ⟨k, hk⟩ := (mapClusterPt_iff_frequently.1 hz O hO).exists
    exact ⟨d' k, hk, hfG (ψ k)⟩
  have hzy : z ≠ y := by
    rintro rfl
    obtain ⟨k, hk⟩ := (mapClusterPt_iff_frequently.1 hz W (hWo.mem_nhds hyW)).exists
    exact hψW k hk
  have hz_notU : ∀ m : ℕ, z ∉ U m := fun m hzm ↦ by
    have hfreq : ∃ᶠ k in atTop, d' k ∈ U m :=
      mapClusterPt_iff_frequently.1 hz (U m) ((hUo m).mem_nhds hzm)
    obtain ⟨k₁, _, hk₁⟩ := Filter.frequently_atTop.1 hfreq 0
    obtain ⟨k₂, hk₂gt, hk₂⟩ := Filter.frequently_atTop.1 hfreq (k₁ + 1)
    have h1 : ψ k₁ = m := by
      by_contra hne
      exact disjoint_left.1 (hUdisj hne) (haU (ψ k₁) (f (ψ k₁))) hk₁
    have h2 : ψ k₂ = m := by
      by_contra hne
      exact disjoint_left.1 (hUdisj hne) (haU (ψ k₂) (f (ψ k₂))) hk₂
    have heq : k₁ = k₂ := hψ_mono.injective (h1.trans h2.symm)
    omega
  have hzF : z ∈ F := by
    refine ⟨hz_clB, ?_⟩
    rintro ((⟨m, k, rfl⟩ | ⟨m, rfl⟩) | rfl)
    · exact hz_notU m (haU m k)
    · exact hz_notU m (hysU m)
    · exact hzy rfl
  exact disjoint_left.1 hclG_H hz_clG (hFH hzF)

end TopologyByExample.CompactHausdorff

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
section _Consolidated_003

/-!
# Paracompactness, ccc, perfect normality, and compact linearly ordered spaces

This file proves four ZFC implications in the structure theory of paracompact and compact linearly
ordered topological spaces:

* `TopologyByExample.CompactHausdorff.paracompact_ccc_lindelof`: every paracompact space satisfying
  the countable chain condition is Lindelöf.
* `TopologyByExample.CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal`:
  every hereditarily paracompact normal `T₁` space satisfying the countable chain condition is
  perfectly normal.
* `TopologyByExample.CompactHausdorff`
  `.compact_linearlyOrderable_firstCountable_hereditarilyParacompact`:
  every compact first-countable linearly orderable space is hereditarily paracompact.
* `TopologyByExample.CompactHausdorff`
  `.compact_linearlyOrderable_hereditarilyParacompact_firstCountable`:
  every compact hereditarily paracompact linearly orderable space is first countable.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CompactHausdorff

universe u

/-! ### Paracompact spaces with the countable chain condition -/

/-- Every paracompact space satisfying the countable chain condition is Lindelöf. -/
theorem paracompact_ccc_lindelof {X : Type u} [TopologicalSpace X] [ParacompactSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    LindelofSpace X :=
  TopologyByExample.lindelofSpace_of_paracompactSpace_of_ccc hccc

/-- Every hereditarily paracompact normal `T₁` space satisfying the countable chain condition is
perfectly normal: every open subspace inherits both ccc and paracompactness, hence is Lindelöf,
making the space regular and hereditarily Lindelöf. -/
theorem hereditarilyParacompact_ccc_normal_t1_perfectlyNormal {X : Type u} [TopologicalSpace X]
    [HereditarilyParacompactSpace X] [NormalSpace X] [T1Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    PerfectlyNormalSpace X := by
  have : HereditarilyLindelofSpace X := .of_forall_isOpen fun U hUo ↦ by
    have : ParacompactSpace U := HereditarilyParacompactSpace.out U
    have hUccc : ∀ S : Set (Set U), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
        S.Countable := fun S hSo hSd ↦ by
      let emb : Set U → Set X := fun s ↦ Subtype.val '' s
      have hemb_inj : Injective emb := Subtype.val_injective.image_injective
      have himg : (emb '' S).Countable := hccc (emb '' S)
        (by
          rintro _ ⟨s, hs, rfl⟩
          exact ⟨hUo.isOpenMap_subtypeVal s (hSo s hs).1, (hSo s hs).2.image _⟩)
        (by
          rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
          exact (hSd hs₁ hs₂ fun h ↦ hne (congrArg emb h)).image
            Subtype.val_injective.injOn (subset_univ _) (subset_univ _))
      exact MapsTo.countable_of_injOn (mapsTo_image emb S) hemb_inj.injOn himg
    have : LindelofSpace U := paracompact_ccc_lindelof hUccc
    exact isLindelof_iff_lindelofSpace.2 inferInstance
  exact TopologyByExample.perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-! ### Order-topology helpers for compact linearly ordered spaces -/

/-- The canonical homeomorphism between a topological space and its order dual. -/
private def toDualHomeomorph (X : Type u) [TopologicalSpace X] : X ≃ₜ Xᵒᵈ where
  toFun := OrderDual.toDual
  invFun := OrderDual.ofDual
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_id
  continuous_invFun := continuous_id

/-- In a compact linearly ordered topological space, every nonempty subset has a least upper
bound. -/
private theorem exists_isLUB_of_compact_orderTopology {X : Type u} [LinearOrder X]
    [TopologicalSpace X] [OrderTopology X] [CompactSpace X] {A : Set X} (hA : A.Nonempty) :
    ∃ s : X, IsLUB A s := by
  obtain ⟨a₀, _⟩ := hA
  obtain ⟨top, -, htop⟩ := isCompact_univ.exists_isGreatest ⟨a₀, mem_univ a₀⟩
  have hUclosed : IsClosed (upperBounds A) := by
    have hEq : upperBounds A = ⋂ a ∈ A, Ici a := by
      ext x
      simp [upperBounds]
    rw [hEq]
    exact isClosed_biInter fun _ _ ↦ isClosed_Ici
  have hUne : (upperBounds A).Nonempty := ⟨top, fun a _ ↦ htop (mem_univ a)⟩
  obtain ⟨s, hsU, hsmin⟩ := hUclosed.isCompact.exists_isLeast hUne
  exact ⟨s, hsU, hsmin⟩

/-- In a linearly ordered topological space, the least upper bound of a nonempty set lies in its
closure. -/
private theorem mem_closure_of_isLUB {X : Type u} [LinearOrder X] [TopologicalSpace X]
    [OrderTopology X] {A : Set X} {s : X} (hA : A.Nonempty) (hs : IsLUB A s) :
    s ∈ closure A := by
  rw [mem_closure_iff_nhds]
  intro W hW
  rcases orderTopology_nhds_cases hW with
      huniv | ⟨a, has, haW⟩ | ⟨b, hsb, hbW⟩ | ⟨a, b, has, hsb, habW⟩
  · obtain ⟨x, hxA⟩ := hA
    exact ⟨x, huniv x, hxA⟩
  · have hnot : a ∉ upperBounds A := fun ha ↦ not_lt_of_ge (hs.2 ha) has
    simp only [upperBounds, mem_ofPred_eq, not_forall, not_le] at hnot
    obtain ⟨x, hxA, hax⟩ := hnot
    exact ⟨x, haW hax, hxA⟩
  · obtain ⟨x, hxA⟩ := hA
    exact ⟨x, hbW (lt_of_le_of_lt (hs.1 hxA) hsb), hxA⟩
  · have hnot : a ∉ upperBounds A := fun ha ↦ not_lt_of_ge (hs.2 ha) has
    simp only [upperBounds, mem_ofPred_eq, not_forall, not_le] at hnot
    obtain ⟨x, hxA, hax⟩ := hnot
    exact ⟨x, habW ⟨hax, lt_of_le_of_lt (hs.1 hxA) hsb⟩, hxA⟩

/-! ### Compact first-countable LOTS are hereditarily paracompact -/

/-- Locally finite refinement of the upper half `{y ∈ C | c₀ ≤ y}` of a finite-interval-covered
open class `C` in a subspace `Y` of a compact first-countable LOTS `X`. -/
private theorem locallyFinite_refinement_upper_of_compact_orderTopology {X : Type u} [LinearOrder X]
    [TopologicalSpace X] [OrderTopology X] [CompactSpace X] [FirstCountableTopology X]
    {Y : Set X} {U : Set (Set Y)} (hUo : ∀ u ∈ U, IsOpen u) {C : Set Y} (hCo : IsOpen C)
    (hCfin : ∀ a ∈ C, ∀ b ∈ C,
      ∃ F : Finset (Set Y), (F : Set (Set Y)) ⊆ U ∧ Icc a b ⊆ ⋃ u ∈ F, u)
    {c₀ : Y} (hc₀ : c₀ ∈ C) :
    ∃ V : Set (Set Y), (∀ v ∈ V, IsOpen v ∧ v ⊆ C ∧ ∃ u ∈ U, v ⊆ u) ∧
      {y ∈ C | c₀ ≤ y} ⊆ ⋃₀ V ∧
      ∀ y ∈ C, ∃ t ∈ 𝓝 y, {v ∈ V | (v ∩ t).Nonempty}.Finite := by
  classical
  let Cpos : Set Y := {y ∈ C | c₀ ≤ y}
  by_cases hmax : ∃ m ∈ Cpos, ∀ y ∈ Cpos, y ≤ m
  · rcases hmax with ⟨m, hm, hmax⟩
    obtain ⟨F, hFU, hFcov⟩ := hCfin c₀ hc₀ m hm.1
    refine ⟨(fun u ↦ u ∩ C) '' (F : Set (Set Y)), ?_, ?_, ?_⟩
    · rintro _ ⟨u, huF, rfl⟩
      exact ⟨(hUo u (hFU huF)).inter hCo, inter_subset_right, u, hFU huF, inter_subset_left⟩
    · intro y hy
      obtain ⟨u, huF, hyu⟩ := mem_iUnion₂.1 (hFcov ⟨hy.2, hmax y hy⟩)
      exact mem_sUnion.2 ⟨u ∩ C, ⟨u, huF, rfl⟩, hyu, hy.1⟩
    · intro y _
      exact ⟨univ, univ_mem, (F.finite_toSet.image _).subset fun _ hv ↦ hv.1⟩
  · push Not at hmax
    let A : Set X := Subtype.val '' Cpos
    have hAne : A.Nonempty := ⟨c₀.val, c₀, ⟨hc₀, le_rfl⟩, rfl⟩
    obtain ⟨s, hs⟩ := exists_isLUB_of_compact_orderTopology hAne
    have hlt_s : ∀ y ∈ Cpos, y.val < s := by
      intro y hy
      refine lt_of_le_of_ne (hs.1 ⟨y, hy, rfl⟩) fun heq ↦ ?_
      obtain ⟨z, hz, hyz⟩ := hmax y hy
      have hzs : z.val ≤ s := hs.1 ⟨z, hz, rfl⟩
      exact not_lt_of_ge (show z.val ≤ y.val from heq.symm ▸ hzs) hyz
    obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 s)
    have hstep : ∀ (a : Cpos) (n : ℕ), ∃ z : Cpos, z.val.val ∈ B n ∧ a.val < z.val := by
      intro a n
      have hW : B n ∩ Ioi a.val.val ∈ 𝓝 s :=
        inter_mem (hB.mem n) (isOpen_Ioi.mem_nhds (hlt_s a.val a.property))
      obtain ⟨x, ⟨hxB, hxa⟩, ⟨z, hz, rfl⟩⟩ :=
        mem_closure_iff_nhds.1 (mem_closure_of_isLUB hAne hs) _ hW
      exact ⟨⟨z, hz⟩, hxB, hxa⟩
    let cSub : ℕ → Cpos := Nat.rec ⟨c₀, hc₀, le_rfl⟩ fun n prev ↦ Classical.choose (hstep prev n)
    let c : ℕ → Y := fun n ↦ (cSub n).val
    have hc0 : c 0 = c₀ := rfl
    have hcCpos : ∀ n, c n ∈ Cpos := fun n ↦ (cSub n).property
    have hc_lt : ∀ n, c n < c (n + 1) := fun n ↦ (Classical.choose_spec (hstep (cSub n) n)).2
    have hc_mono : StrictMono c := strictMono_nat_of_lt_succ hc_lt
    have hc_memB : ∀ n, (c (n + 1)).val ∈ B n :=
      fun n ↦ (Classical.choose_spec (hstep (cSub n) n)).1
    have hc_cof : ∀ y ∈ Cpos, ∃ n, y < c n := by
      intro y hy
      obtain ⟨n, hn⟩ := hB.mem_iff.1 (isOpen_Ioi.mem_nhds (hlt_s y hy))
      exact ⟨n + 1, hn (hc_memB n)⟩
    have hc_cof_all : ∀ y ∈ C, ∃ n, y < c n := by
      intro y hy
      rcases le_or_gt c₀ y with hle | hlt
      · exact hc_cof y ⟨hy, hle⟩
      · exact ⟨0, hc0.symm ▸ hlt⟩
    choose F hFU hFcov using fun n ↦ hCfin (c n) (hcCpos n).1 (c (n + 1)) (hcCpos (n + 1)).1
    let W : ℕ → Set Y := fun n ↦ match n with
      | 0 => C ∩ Subtype.val ⁻¹' Iio (c 2).val
      | k + 1 => C ∩ Subtype.val ⁻¹' Ioo (c k).val (c (k + 3)).val
    have hWo : ∀ n, IsOpen (W n) := by
      rintro (_ | k)
      · exact hCo.inter (isOpen_Iio.preimage continuous_subtypeVal)
      · exact hCo.inter (isOpen_Ioo.preimage continuous_subtypeVal)
    have hWC : ∀ n, W n ⊆ C := by
      rintro (_ | k) <;> exact inter_subset_left
    let V : Set (Set Y) := ⋃ n : ℕ, (fun u ↦ u ∩ W n) '' (F n : Set (Set Y))
    refine ⟨V, ?_, ?_, ?_⟩
    · intro v hv
      rcases mem_iUnion.1 hv with ⟨n, u, huF, rfl⟩
      exact ⟨(hUo u (hFU n huF)).inter (hWo n), inter_subset_right.trans (hWC n),
        u, hFU n huF, inter_subset_left⟩
    · intro y hy
      have hex : ∃ m, y < c m := hc_cof y hy
      let m := Nat.find hex
      have hm_lt : y < c m := Nat.find_spec hex
      have hm_ne : m ≠ 0 := fun h0 ↦
        not_lt_of_ge (show c m ≤ y by rw [h0, hc0]; exact hy.2) hm_lt
      obtain ⟨n, hn⟩ := Nat.exists_eq_succ_of_ne_zero hm_ne
      rw [hn] at hm_lt
      have hcn_le : c n ≤ y :=
        le_of_not_gt (Nat.find_min hex (show n < m by rw [hn]; exact Nat.lt_succ_self n))
      obtain ⟨u, huF, hyu⟩ := mem_iUnion₂.1 (hFcov n ⟨hcn_le, hm_lt.le⟩)
      have hyW : y ∈ W n := by
        cases n with
        | zero => exact ⟨hy.1, lt_trans hm_lt (hc_lt 1)⟩
        | succ k =>
          exact ⟨hy.1, lt_of_lt_of_le (hc_lt k) hcn_le, lt_trans hm_lt (hc_lt (k + 2))⟩
      exact mem_sUnion.2 ⟨u ∩ W n, mem_iUnion.2 ⟨n, u, huF, rfl⟩, hyu, hyW⟩
    · intro y hy
      obtain ⟨m, hm⟩ := hc_cof_all y hy
      let t : Set Y := Subtype.val ⁻¹' Iio (c m).val
      refine ⟨t, (isOpen_Iio.preimage continuous_subtypeVal).mem_nhds hm, ?_⟩
      let S : Set (Set Y) :=
        ⋃ n ∈ Finset.range (m + 1), (fun u ↦ u ∩ W n) '' (F n : Set (Set Y))
      have hSfin : S.Finite :=
        (Finset.range (m + 1)).finite_toSet.biUnion fun n _ ↦ (F n).finite_toSet.image _
      refine hSfin.subset fun v ⟨hvV, z, hzv, hzt⟩ ↦ ?_
      rcases mem_iUnion.1 hvV with ⟨n, u, huF, rfl⟩
      have hn : n < m + 1 := by
        by_contra hge
        have hle : m + 1 ≤ n := le_of_not_gt hge
        obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
        have hmk : m ≤ k := by omega
        have hcz : (c k).val < z.val := hzv.2.2.1
        have hzm : z.val < (c m).val := hzt
        exact not_lt_of_ge (hc_mono.monotone hmk) (lt_trans hcz hzm)
      exact mem_iUnion₂.2 ⟨n, Finset.mem_range.2 hn, u, huF, rfl⟩

/-- Locally finite refinement of a single finite-interval-covered open class `C` in a subspace `Y`
of a compact first-countable LOTS `X`, combining the upper and lower halves via `OrderDual`. -/
private theorem locallyFinite_refinement_class_of_compact_orderTopology {X : Type u} [LinearOrder X]
    [TopologicalSpace X] [OrderTopology X] [CompactSpace X] [FirstCountableTopology X]
    {Y : Set X} {U : Set (Set Y)} (hUo : ∀ u ∈ U, IsOpen u) {C : Set Y} (hCo : IsOpen C)
    (hCfin : ∀ a ∈ C, ∀ b ∈ C,
      ∃ F : Finset (Set Y), (F : Set (Set Y)) ⊆ U ∧ Icc a b ⊆ ⋃ u ∈ F, u)
    {c₀ : Y} (hc₀ : c₀ ∈ C) :
    ∃ V : Set (Set Y), (∀ v ∈ V, IsOpen v ∧ v ⊆ C ∧ ∃ u ∈ U, v ⊆ u) ∧
      C ⊆ ⋃₀ V ∧
      ∀ y ∈ C, ∃ t ∈ 𝓝 y, {v ∈ V | (v ∩ t).Nonempty}.Finite := by
  classical
  obtain ⟨Vpos, hVpos_prop, hVpos_cov, hVpos_lf⟩ :=
    locallyFinite_refinement_upper_of_compact_orderTopology hUo hCo hCfin hc₀
  let eX := toDualHomeomorph X
  have : CompactSpace Xᵒᵈ := eX.compactSpace
  have : FirstCountableTopology Xᵒᵈ :=
    ⟨fun x ↦ FirstCountableTopology.nhds_generated_countable (OrderDual.ofDual x)⟩
  let Yd : Set Xᵒᵈ := OrderDual.ofDual ⁻¹' Y
  let eY : Y ≃ₜ Yd :=
    { toFun := fun y ↦ ⟨OrderDual.toDual y.val, y.property⟩
      invFun := fun y ↦ ⟨OrderDual.ofDual y.val, y.property⟩
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := continuous_subtypeVal.subtype_mk fun y ↦ y.property
      continuous_invFun := continuous_subtypeVal.subtype_mk fun y ↦ y.property }
  let Ud : Set (Set Yd) := (fun u ↦ eY '' u) '' U
  have hUdo : ∀ u ∈ Ud, IsOpen u := by
    rintro _ ⟨u, hu, rfl⟩
    exact eY.isOpenMap u (hUo u hu)
  let Cd : Set Yd := eY '' C
  have hCdo : IsOpen Cd := eY.isOpenMap C hCo
  have hCdfin : ∀ a ∈ Cd, ∀ b ∈ Cd,
      ∃ F : Finset (Set Yd), (F : Set (Set Yd)) ⊆ Ud ∧ Icc a b ⊆ ⋃ u ∈ F, u := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    obtain ⟨F, hFU, hFcov⟩ := hCfin b hb a ha
    refine ⟨F.image (fun u ↦ eY '' u), ?_, ?_⟩
    · intro u hu
      rcases Finset.mem_image.1 hu with ⟨u', hu', rfl⟩
      exact ⟨u', hFU hu', rfl⟩
    · intro z ⟨haz, hzb⟩
      have hzI : eY.symm z ∈ Icc b a := ⟨hzb, haz⟩
      obtain ⟨u, huF, hzu⟩ := mem_iUnion₂.1 (hFcov hzI)
      exact mem_iUnion₂.2 ⟨eY '' u, Finset.mem_image.2 ⟨u, huF, rfl⟩,
        ⟨eY.symm z, hzu, eY.apply_symm_apply z⟩⟩
  obtain ⟨Vd, hVd_prop, hVd_cov, hVd_lf⟩ :=
    locallyFinite_refinement_upper_of_compact_orderTopology hUdo hCdo hCdfin
      (mem_image_of_mem eY hc₀)
  let Vneg : Set (Set Y) := (fun v ↦ eY ⁻¹' v) '' Vd
  have hVneg_prop : ∀ v ∈ Vneg, IsOpen v ∧ v ⊆ C ∧ ∃ u ∈ U, v ⊆ u := by
    rintro _ ⟨v, hv, rfl⟩
    obtain ⟨hvo, hvC, _, ⟨u, huU, rfl⟩, hvu⟩ := hVd_prop v hv
    refine ⟨hvo.preimage eY.continuous, fun y hy ↦ ?_, u, huU, fun y hy ↦ ?_⟩
    · obtain ⟨y', hy'C, hEq⟩ := hvC hy
      exact eY.injective hEq ▸ hy'C
    · obtain ⟨y', hy'u, hEq⟩ := hvu hy
      exact eY.injective hEq ▸ hy'u
  have hVneg_cov : {y ∈ C | y ≤ c₀} ⊆ ⋃₀ Vneg := by
    intro y ⟨hyC, hyc₀⟩
    have hy' : eY y ∈ {z ∈ Cd | eY c₀ ≤ z} := ⟨mem_image_of_mem eY hyC, hyc₀⟩
    obtain ⟨v, hvVd, hyv⟩ := mem_sUnion.1 (hVd_cov hy')
    exact mem_sUnion.2 ⟨eY ⁻¹' v, ⟨v, hvVd, rfl⟩, hyv⟩
  have hVneg_lf : ∀ y ∈ C, ∃ t ∈ 𝓝 y, {v ∈ Vneg | (v ∩ t).Nonempty}.Finite := by
    intro y hyC
    obtain ⟨td, htd, hfin⟩ := hVd_lf (eY y) (mem_image_of_mem eY hyC)
    refine ⟨eY ⁻¹' td, eY.continuous.continuousAt htd, ?_⟩
    refine (hfin.image (fun v ↦ eY ⁻¹' v)).subset ?_
    rintro _ ⟨⟨v, hvVd, rfl⟩, z, hzv, hzt⟩
    exact ⟨v, ⟨hvVd, eY z, hzv, hzt⟩, rfl⟩
  refine ⟨Vpos ∪ Vneg, ?_, ?_, ?_⟩
  · rintro v (hv | hv)
    · exact hVpos_prop v hv
    · exact hVneg_prop v hv
  · intro y hyC
    rcases le_or_gt c₀ y with hle | hlt
    · exact sUnion_mono subset_union_left (hVpos_cov ⟨hyC, hle⟩)
    · exact sUnion_mono subset_union_right (hVneg_cov ⟨hyC, hlt.le⟩)
  · intro y hyC
    obtain ⟨t₁, ht₁, hfin₁⟩ := hVpos_lf y hyC
    obtain ⟨t₂, ht₂, hfin₂⟩ := hVneg_lf y hyC
    refine ⟨t₁ ∩ t₂, inter_mem ht₁ ht₂,
      (hfin₁.union hfin₂).subset fun v ⟨hv, z, hzv, hzt₁, hzt₂⟩ ↦ ?_⟩
    rcases hv with hv | hv
    · exact Or.inl ⟨hv, z, hzv, hzt₁⟩
    · exact Or.inr ⟨hv, z, hzv, hzt₂⟩

/-- Every compact first-countable linearly orderable space is hereditarily paracompact. -/
theorem compact_linearlyOrderable_firstCountable_hereditarilyParacompact
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [FirstCountableTopology X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    HereditarilyParacompactSpace X := ⟨fun Y ↦ by
  classical
  rcases hlo with ⟨o, ho⟩
  let := o
  refine paracompactSpace_iff_sets.2 fun U hUo hU ↦ ?_
  let Rel : Y → Y → Prop := fun y z ↦
    ∃ F : Finset (Set Y), (F : Set (Set Y)) ⊆ U ∧ Icc (min y z) (max y z) ⊆ ⋃ u ∈ F, u
  have hRel_refl : ∀ y : Y, Rel y y := fun y ↦ by
    obtain ⟨u, huU, hyu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ y)
    refine ⟨{u}, by simpa using huU, fun w ⟨hw1, hw2⟩ ↦ ?_⟩
    have hwy : w = y := le_antisymm (by simpa using hw2) (by simpa using hw1)
    exact mem_iUnion₂.2 ⟨u, Finset.mem_singleton_self u, hwy ▸ hyu⟩
  have hRel_symm : ∀ {y z : Y}, Rel y z → Rel z y := by
    rintro y z ⟨F, hFU, hFcov⟩
    exact ⟨F, hFU, by rwa [min_comm z y, max_comm z y]⟩
  have hRel_trans : ∀ {x y z : Y}, Rel x y → Rel y z → Rel x z := by
    rintro x y z ⟨F₁, hF₁U, hF₁cov⟩ ⟨F₂, hF₂U, hF₂cov⟩
    refine ⟨F₁ ∪ F₂, by rw [Finset.coe_union]; exact union_subset hF₁U hF₂U, fun w ⟨hw1, hw2⟩ ↦ ?_⟩
    rcases le_total w y with hwy | hyw
    · rcases min_le_iff.1 hw1 with hxw | hzw
      · obtain ⟨u, hu, hwu⟩ := mem_iUnion₂.1 (hF₁cov ⟨le_trans (min_le_left x y) hxw,
          le_trans hwy (le_max_right x y)⟩)
        exact mem_iUnion₂.2 ⟨u, Finset.mem_union_left F₂ hu, hwu⟩
      · obtain ⟨u, hu, hwu⟩ := mem_iUnion₂.1 (hF₂cov ⟨le_trans (min_le_right y z) hzw,
          le_trans hwy (le_max_left y z)⟩)
        exact mem_iUnion₂.2 ⟨u, Finset.mem_union_right F₁ hu, hwu⟩
    · rcases le_max_iff.1 hw2 with hwx | hwz
      · obtain ⟨u, hu, hwu⟩ := mem_iUnion₂.1 (hF₁cov ⟨le_trans (min_le_right x y) hyw,
          le_trans hwx (le_max_left x y)⟩)
        exact mem_iUnion₂.2 ⟨u, Finset.mem_union_left F₂ hu, hwu⟩
      · obtain ⟨u, hu, hwu⟩ := mem_iUnion₂.1 (hF₂cov ⟨le_trans (min_le_left y z) hyw,
          le_trans hwz (le_max_right y z)⟩)
        exact mem_iUnion₂.2 ⟨u, Finset.mem_union_right F₁ hu, hwu⟩
  let cls : Y → Set Y := fun y ↦ {z : Y | Rel y z}
  have hcls_open : ∀ y : Y, IsOpen (cls y) := fun y ↦ by
    rw [isOpen_iff_mem_nhds]
    intro z hzy
    obtain ⟨u, huU, hzu⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ z)
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.1 (hUo u huU)
    have hsub : ∀ {I : Set X}, IsOpen I → z.val ∈ I → I ⊆ W →
        (∀ a ∈ I, ∀ b ∈ I, Icc a b ⊆ I) → cls y ∈ 𝓝 z := fun hIo hzI hIW hconv ↦ by
      refine Filter.mem_of_superset ((hIo.preimage continuous_subtypeVal).mem_nhds hzI) ?_
      intro w hwI
      refine hRel_trans hzy ⟨{Subtype.val ⁻¹' W}, by simpa using huU, fun t ⟨ht1, ht2⟩ ↦ ?_⟩
      refine mem_iUnion₂.2 ⟨Subtype.val ⁻¹' W, Finset.mem_singleton_self _, hIW ?_⟩
      rcases le_total z w with hzw | hwz
      · rw [min_eq_left hzw] at ht1
        rw [max_eq_right hzw] at ht2
        exact hconv z.val hzI w.val hwI ⟨ht1, ht2⟩
      · rw [min_eq_right hwz] at ht1
        rw [max_eq_left hwz] at ht2
        exact hconv w.val hwI z.val hzI ⟨ht1, ht2⟩
    rcases orderTopology_nhds_cases (hWo.mem_nhds hzu) with
        huniv | ⟨a, haz, haW⟩ | ⟨b, hzb, hbW⟩ | ⟨a, b, haz, hzb, habW⟩
    · exact hsub isOpen_univ (mem_univ _) (fun x _ ↦ huniv x) (fun _ _ _ _ _ _ ↦ trivial)
    · exact hsub isOpen_Ioi haz haW (fun p hp _ _ t ⟨hpt, _⟩ ↦ lt_of_lt_of_le hp hpt)
    · exact hsub isOpen_Iio hzb hbW (fun _ _ q hq t ⟨_, htq⟩ ↦ lt_of_le_of_lt htq hq)
    · exact hsub isOpen_Ioo ⟨haz, hzb⟩ habW
        (fun p hp q hq t ⟨hpt, htq⟩ ↦ ⟨lt_of_lt_of_le hp.1 hpt, lt_of_le_of_lt htq hq.2⟩)
  let Classes : Set (Set Y) := range cls
  have hCref : ∀ C : Classes, ∃ V : Set (Set Y),
      (∀ v ∈ V, IsOpen v ∧ v ⊆ C.val ∧ ∃ u ∈ U, v ⊆ u) ∧
      C.val ⊆ ⋃₀ V ∧
      ∀ y ∈ C.val, ∃ t ∈ 𝓝 y, {v ∈ V | (v ∩ t).Nonempty}.Finite := by
    rintro ⟨C, c₀, rfl⟩
    refine locallyFinite_refinement_class_of_compact_orderTopology hUo (hcls_open c₀) ?_
      (hRel_refl c₀)
    intro a ha b hb
    obtain ⟨F, hFU, hFcov⟩ := hRel_trans (hRel_symm ha) hb
    refine ⟨F, hFU, fun w ⟨haw, hwb⟩ ↦ hFcov ⟨le_trans (min_le_left a b) haw,
      le_trans hwb (le_max_right a b)⟩⟩
  choose Vc hVc_prop hVc_cov hVc_lf using hCref
  let V : Set (Set Y) := ⋃ C : Classes, Vc C
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases mem_iUnion.1 hv with ⟨C, hvC⟩
    exact (hVc_prop C v hvC).1
  · refine eq_univ_of_forall fun y ↦ ?_
    let Cy : Classes := ⟨cls y, y, rfl⟩
    obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hVc_cov Cy (hRel_refl y))
    exact mem_sUnion.2 ⟨v, mem_iUnion.2 ⟨Cy, hv⟩, hyv⟩
  · rw [locallyFinite_subtype_iff]
    intro y
    let Cy : Classes := ⟨cls y, y, rfl⟩
    obtain ⟨t, ht, hfin⟩ := hVc_lf Cy y (hRel_refl y)
    refine ⟨t ∩ cls y, inter_mem ht ((hcls_open y).mem_nhds (hRel_refl y)), hfin.subset ?_⟩
    rintro v ⟨hvV, z, hzv, hzt, hzy⟩
    rcases mem_iUnion.1 hvV with ⟨C, hvC⟩
    have hCEq : C = Cy := by
      apply Subtype.ext
      rcases C.property with ⟨c, hc⟩
      have hzC : z ∈ C.val := (hVc_prop C v hvC).2.1 hzv
      rw [← hc] at hzC ⊢
      ext w
      exact ⟨fun hcw ↦ hRel_trans hzy (hRel_trans (hRel_symm hzC) hcw),
        fun hyw ↦ hRel_trans hzC (hRel_trans (hRel_symm hzy) hyw)⟩
    exact ⟨hCEq ▸ hvC, z, hzv, hzt⟩
  · intro v hv
    rcases mem_iUnion.1 hv with ⟨C, hvC⟩
    exact (hVc_prop C v hvC).2.2⟩

/-! ### Compact hereditarily paracompact LOTS are first countable -/

/-- In a compact hereditarily paracompact linearly ordered topological space, every nonempty open
initial ray `Iio x` admits a countable cofinal subset. -/
private theorem exists_countable_cofinal_Iio_of_compact_hereditarilyParacompact {X : Type u}
    [LinearOrder X] [TopologicalSpace X] [OrderTopology X] [CompactSpace X]
    [HereditarilyParacompactSpace X] {x : X} (hne : (Iio x).Nonempty) :
    ∃ L ⊆ Iio x, L.Countable ∧ ∀ y < x, ∃ l ∈ L, y ≤ l := by
  by_contra hno
  push Not at hno
  let Z : Set X := Iio x
  have hZomega : ∀ C : Set Z, C.Countable → IsCompact (closure C) := fun C hCc ↦ by
    let A : Set X := Subtype.val '' C
    obtain ⟨b, hbx, hb⟩ := hno A (Subtype.coe_image_subset Z C) (hCc.image _)
    have hcl_sub : closure A ⊆ Iic b := closure_minimal (fun a ha ↦ (hb a ha).le) isClosed_Iic
    have hcl_Z : closure A ⊆ Z := hcl_sub.trans fun z hz ↦ lt_of_le_of_lt hz hbx
    have hcl_eq : closure C = Subtype.val ⁻¹' closure A :=
      Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image C
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, hcl_eq,
      image_preimage_eq_iff.2 (by rwa [Subtype.range_coe])]
    exact isClosed_closure.isCompact
  have : CountablyCompactSpace Z := countablyCompactSpace_of_omegaBounded hZomega
  have : ParacompactSpace Z := HereditarilyParacompactSpace.out Z
  have : CompactSpace Z := compactSpace_of_paracompactSpace_of_countablyCompactSpace
  have hZcomp : IsCompact Z := isCompact_iff_compactSpace.2 inferInstance
  obtain ⟨m, hmZ, hmmax⟩ := hZcomp.exists_isGreatest hne
  obtain ⟨y, hyx, hmy⟩ := hno {m} (singleton_subset_iff.2 hmZ) (countable_singleton m)
  exact not_lt_of_ge (hmmax hyx) (hmy m rfl)

/-- Every compact hereditarily paracompact linearly orderable space is first countable. -/
theorem compact_linearlyOrderable_hereditarilyParacompact_firstCountable
    {X : Type u} [TopologicalSpace X] [CompactSpace X] [HereditarilyParacompactSpace X]
    (hlo : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X := ⟨fun x ↦ by
  classical
  rcases hlo with ⟨o, ho⟩
  let := o
  have hL : ∃ L ⊆ Iio x, L.Countable ∧ ∀ y < x, ∃ l ∈ L, y ≤ l := by
    by_cases hne : (Iio x).Nonempty
    · exact exists_countable_cofinal_Iio_of_compact_hereditarilyParacompact hne
    · refine ⟨∅, empty_subset _, countable_empty, fun y hy ↦ ?_⟩
      exact False.elim (hne ⟨y, hy⟩)
  have hR : ∃ R ⊆ Ioi x, R.Countable ∧ ∀ y, x < y → ∃ r ∈ R, r ≤ y := by
    by_cases hne : (Ioi x).Nonempty
    · let eX := toDualHomeomorph X
      have : CompactSpace Xᵒᵈ := eX.compactSpace
      have : HereditarilyParacompactSpace Xᵒᵈ :=
        (Homeomorph.hereditarilyParacompactSpace_iff eX).1 inferInstance
      have hne' : (Iio (OrderDual.toDual x)).Nonempty := by
        obtain ⟨y, hy⟩ := hne
        exact ⟨OrderDual.toDual y, hy⟩
      obtain ⟨Ld, hLdsub, hLdc, hLdcof⟩ :=
        exists_countable_cofinal_Iio_of_compact_hereditarilyParacompact hne'
      refine ⟨OrderDual.ofDual '' Ld, ?_, hLdc.image _, fun y hxy ↦ ?_⟩
      · rintro _ ⟨l, hl, rfl⟩
        exact hLdsub hl
      · obtain ⟨l, hl, hly⟩ := hLdcof (OrderDual.toDual y) hxy
        exact ⟨OrderDual.ofDual l, mem_image_of_mem _ hl, hly⟩
    · refine ⟨∅, empty_subset _, countable_empty, fun y hy ↦ ?_⟩
      exact False.elim (hne ⟨y, hy⟩)
  obtain ⟨L, hLsub, hLc, hLcof⟩ := hL
  obtain ⟨R, hRsub, hRc, hRcof⟩ := hR
  let B : Set (Set X) :=
    {univ} ∪ (Ioi '' L) ∪ (Iio '' R) ∪ ((fun p : X × X ↦ Ioo p.1 p.2) '' (L ×ˢ R))
  have hBc : B.Countable :=
    (((countable_singleton univ).union (hLc.image _)).union (hRc.image _)).union
      ((hLc.prod hRc).image _)
  have hBmem : ∀ s ∈ B, s ∈ 𝓝 x := by
    rintro s (((rfl | ⟨l, hl, rfl⟩) | ⟨r, hr, rfl⟩) | ⟨⟨l, r⟩, ⟨hl, hr⟩, rfl⟩)
    · exact univ_mem
    · exact isOpen_Ioi.mem_nhds (hLsub hl)
    · exact isOpen_Iio.mem_nhds (hRsub hr)
    · exact isOpen_Ioo.mem_nhds ⟨hLsub hl, hRsub hr⟩
  have hBbasis : (𝓝 x).HasBasis (· ∈ B) id := by
    refine ⟨fun V ↦ ⟨fun hV ↦ ?_, fun ⟨s, hsB, hsV⟩ ↦ mem_of_superset (hBmem s hsB) hsV⟩⟩
    rcases orderTopology_nhds_cases hV with
        huniv | ⟨a, hax, haV⟩ | ⟨b, hxb, hbV⟩ | ⟨a, b, hax, hxb, habV⟩
    · exact ⟨univ, Or.inl (Or.inl (Or.inl rfl)), fun y _ ↦ huniv y⟩
    · obtain ⟨l, hlL, hal⟩ := hLcof a hax
      exact ⟨Ioi l, Or.inl (Or.inl (Or.inr ⟨l, hlL, rfl⟩)),
        fun y hy ↦ haV (lt_of_le_of_lt hal hy)⟩
    · obtain ⟨r, hrR, hrb⟩ := hRcof b hxb
      exact ⟨Iio r, Or.inl (Or.inr ⟨r, hrR, rfl⟩), fun y hy ↦ hbV (lt_of_lt_of_le hy hrb)⟩
    · obtain ⟨l, hlL, hal⟩ := hLcof a hax
      obtain ⟨r, hrR, hrb⟩ := hRcof b hxb
      exact ⟨Ioo l r, Or.inr ⟨(l, r), ⟨hlL, hrR⟩, rfl⟩,
        fun y ⟨hly, hyr⟩ ↦ habV ⟨lt_of_le_of_lt hal hly, lt_of_lt_of_le hyr hrb⟩⟩
  have hcb : (𝓝 x).HasCountableBasis (· ∈ B) id := ⟨hBbasis, hBc⟩
  exact hcb.isCountablyGenerated⟩

end TopologyByExample.CompactHausdorff

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.ParovicenkoConditions
section _Consolidated_004

/-!
# The topological conditions in Parovičenko's characterization

On compact Hausdorff spaces the F-space condition is equivalently separation
of the closures of disjoint open F-sigma sets. We use that exact formulation,
and prove its equivalence with countable clopen separation in the
zero-dimensional case.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X]

/-- The open-F-sigma formulation of the F-space condition, used on compact spaces. -/
def DisjointOpenFsigmaClosures (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U V : Set X, IsOpen U → IsOpen V → IsGδ Uᶜ → IsGδ Vᶜ →
    Disjoint U V → Disjoint (closure U) (closure V)

/-- Every nonempty G-delta has nonempty interior. -/
def NonemptyGdeltaInterior (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ s : Set X, IsGδ s → s.Nonempty → (interior s).Nonempty

/-- A compact set in an open set is contained in an intervening clopen set. -/
theorem exists_clopen_between [ZeroDimensionalSpace X] {K U : Set X}
    (hK : IsCompact K) (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ C : Clopens X, K ⊆ C ∧ (C : Set X) ⊆ U := by
  choose V hV hxV hVU using fun x : K ↦ exists_isClopen_mem_of_isOpen hU (hKU x.property)
  obtain ⟨F, hF⟩ := hK.elim_finite_subcover V (fun x ↦ (hV x).isOpen)
    (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  refine ⟨⟨⋃ x ∈ F, V x, isClopen_biUnion_finset fun x _ ↦ hV x⟩, hF, ?_⟩
  exact iUnion₂_subset fun x _ ↦ hVU x

/-- Disjoint open F-sigma closures imply countable clopen separation. -/
theorem DisjointOpenFsigmaClosures.countableSeparation [CompactSpace X]
    [ZeroDimensionalSpace X] (h : DisjointOpenFsigmaClosures X) : CountableSeparation X := by
  intro A B hd
  have hg (A : ℕ → Clopens X) : IsGδ (⋃ n, (A n : Set X))ᶜ := by
    rw [compl_iUnion]
    exact IsGδ.iInter_of_isOpen fun n ↦ (A n).isClopen.compl.isOpen
  have hc := h _ _ (isOpen_iUnion fun n ↦ (A n).isOpen)
    (isOpen_iUnion fun n ↦ (B n).isOpen) (hg A) (hg B) hd
  obtain ⟨C, hAC, hCB⟩ := exists_clopen_between isClosed_closure.isCompact
    isClosed_closure.isOpen_compl hc.subset_compl_right
  refine ⟨C, subset_closure.trans hAC, ?_⟩
  intro x hx hxc
  exact hCB hxc (subset_closure hx)

/-- In a compact zero-dimensional space every open F-sigma is a countable union of clopens. -/
theorem exists_clopen_union [CompactSpace X] [ZeroDimensionalSpace X]
    {U : Set X} (hU : IsOpen U) (hg : IsGδ Uᶜ) :
    ∃ A : ℕ → Clopens X, U = ⋃ n, (A n : Set X) := by
  obtain ⟨V, hV, he⟩ := isGδ_iff_eq_iInter_nat.mp hg
  have hu : U = ⋃ n, (V n)ᶜ := by
    have hh := congrArg compl he
    simpa only [compl_compl, compl_iInter] using hh
  have hsub (n) : (V n)ᶜ ⊆ U := hu ▸ subset_iUnion (fun k ↦ (V k)ᶜ) n
  choose A hVA hAU using fun n ↦
    exists_clopen_between (hV n).isClosed_compl.isCompact hU (hsub n)
  refine ⟨A, Subset.antisymm ?_ (iUnion_subset hAU)⟩
  rw [hu]
  exact iUnion_mono hVA

/-- Countable clopen separation implies the open-F-sigma closure condition. -/
theorem CountableSeparation.disjointOpenFsigmaClosures [CompactSpace X]
    [ZeroDimensionalSpace X] (h : CountableSeparation X) : DisjointOpenFsigmaClosures X := by
  intro U V hU hV hgU hgV hd
  obtain ⟨A, rfl⟩ := exists_clopen_union hU hgU
  obtain ⟨B, rfl⟩ := exists_clopen_union hV hgV
  obtain ⟨C, hAC, hBC⟩ := h A B hd
  exact disjoint_compl_right.mono
    (closure_minimal hAC C.isClosed) (closure_minimal hBC C.isClopen.compl.isClosed)

/-- The two F-space formulations agree for compact zero-dimensional spaces. -/
theorem disjointOpenFsigmaClosures_iff_countableSeparation [CompactSpace X]
    [ZeroDimensionalSpace X] : DisjointOpenFsigmaClosures X ↔ CountableSeparation X :=
  ⟨DisjointOpenFsigmaClosures.countableSeparation, CountableSeparation.disjointOpenFsigmaClosures⟩

/-- In a space without isolated points, nonempty G-delta interior is automatically infinite. -/
theorem NonemptyGdeltaInterior.infinite [T1Space X] [PerfectSpace X]
    (h : NonemptyGdeltaInterior X) : InfiniteGdeltaInterior X := by
  intro s hs hn
  obtain ⟨x, hx⟩ := h s hs hn
  exact infinite_of_mem_nhds x (isOpen_interior.mem_nhds hx)

/-- Infinite G-delta interior includes the nonempty-interior condition. -/
theorem InfiniteGdeltaInterior.nonempty (h : InfiniteGdeltaInterior X) :
    NonemptyGdeltaInterior X := fun s hs hn ↦ (h s hs hn).nonempty

/-- A topological space has a base of cardinality at most the given cardinal. -/
def WeightAtMost (X : Type*) [TopologicalSpace X] (κ : Cardinal) : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ #B ≤ κ

/-- Exact weight, stated without making a choice of a particular smallest base. -/
def HasWeight (X : Type*) [TopologicalSpace X] (κ : Cardinal) : Prop :=
  WeightAtMost X κ ∧ ∀ B : Set (Set X), IsTopologicalBasis B → κ ≤ #B

/-- In a compact space, a clopen set is a finite union from any base. -/
theorem exists_finite_basis_union [CompactSpace X] {B : Set (Set X)}
    (hB : IsTopologicalBasis B) (U : Clopens X) :
    ∃ F : Finset B, (U : Set X) = ⋃ b ∈ F, (b : Set X) := by
  classical
  choose V hV hxV hVU using fun x : U ↦ hB.mem_nhds_iff.mp (U.isOpen.mem_nhds x.property)
  obtain ⟨F, hF⟩ := U.isClosed.isCompact.elim_finite_subcover V
    (fun x ↦ hB.isOpen (hV x)) (fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxV ⟨x, hx⟩⟩)
  let f : U → B := fun x ↦ ⟨V x, hV x⟩
  refine ⟨F.image f, Subset.antisymm ?_ ?_⟩
  · intro x hx
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.mp (hF hx)
    exact mem_iUnion₂.mpr ⟨f u, Finset.mem_image.mpr ⟨u, hu, rfl⟩, hxu⟩
  · intro x hx
    obtain ⟨b, hb, hxb⟩ := mem_iUnion₂.mp hx
    obtain ⟨u, _, rfl⟩ := Finset.mem_image.mp hb
    exact hVU u hxb

/-- A bound on the weight bounds the number of clopens by finite subsets of a base. -/
theorem cardinal_clopens_le [CompactSpace X] {κ : Cardinal}
    (hκ : ℵ₀ ≤ κ) (hw : WeightAtMost X κ) : #(Clopens X) ≤ κ := by
  classical
  obtain ⟨B, hB, hBc⟩ := hw
  choose F hF using exists_finite_basis_union hB
  have hi : Function.Injective F := by
    intro U V he
    apply Clopens.ext
    rw [hF U, hF V, he]
  calc
    #(Clopens X) ≤ #(Finset B) := mk_le_of_injective hi
    _ ≤ #(List B) := mk_le_of_surjective List.toFinset_surjective
    _ ≤ max ℵ₀ #B := mk_list_le_max _
    _ ≤ κ := max_le hκ hBc

end TopologyByExample.ClopenPatterns

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.RealStoneCechSequences
section _Consolidated_005

/-!
# Real sequences in the Stone–Čech compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology
namespace TopologyByExample

/-- A real sequence converging to a nonreal Stone–Čech point escapes every bounded interval. -/
theorem tendsto_abs_atTop_of_nonreal_limit {x : ℕ → ℝ} {p : StoneCech ℝ}
    (hp : p ∉ range (stoneCechUnit : ℝ → StoneCech ℝ))
    (hx : Tendsto (stoneCechUnit ∘ x) atTop (𝓝 p)) :
    Tendsto (fun n ↦ |x n|) atTop atTop := by
  apply tendsto_atTop.2
  intro b
  let K := stoneCechUnit '' Icc (-|b|) |b|
  have hK : IsClosed K := (isCompact_Icc.image continuous_stoneCechUnit).isClosed
  have hpK : p ∉ K := fun ⟨y, _, hy⟩ ↦ hp ⟨y, hy⟩
  filter_upwards [hx.eventually (hK.isOpen_compl.mem_nhds hpK)] with n hn
  have hlarge : |b| < |x n| := by
    by_contra h
    exact hn ⟨x n, abs_le.1 (not_lt.1 h), rfl⟩
  exact (le_abs_self b).trans hlarge.le

/-- A convergent sequence of real points has a real limit even in βℝ. -/
theorem real_stoneCech_limit_mem {x : ℕ → ℝ} {p : StoneCech ℝ}
    (hx : Tendsto (stoneCechUnit ∘ x) atTop (𝓝 p)) :
    p ∈ range (stoneCechUnit : ℝ → StoneCech ℝ) := by
  by_contra hp
  obtain ⟨φ, hφ, hmono⟩ := strictMono_subseq_of_tendsto_atTop
    (tendsto_abs_atTop_of_nonreal_limit hp hx)
  have hinj : Function.Injective (x ∘ φ) := by
    intro i j h
    apply hmono.injective
    exact congrArg abs h
  have hc (ψ : ℕ → ℕ) (hψ : StrictMono ψ) : IsClosed (range (x ∘ φ ∘ ψ)) := by
    apply isClosed_range_of_not_tendsto
    intro l θ hθ ht
    have ha := hx.comp (hφ.tendsto_atTop.comp (hψ.tendsto_atTop.comp hθ.tendsto_atTop))
    have hb := continuous_stoneCechUnit.continuousAt.tendsto.comp ht
    exact hp ⟨l, tendsto_nhds_unique hb ha⟩
  have he : StrictMono (fun n : ℕ ↦ 2 * n) := by intro a b h; dsimp; omega
  have ho : StrictMono (fun n : ℕ ↦ 2 * n + 1) := by intro a b h; dsimp; omega
  have hd : Disjoint (range (x ∘ φ ∘ fun n ↦ 2 * n))
      (range (x ∘ φ ∘ fun n ↦ 2 * n + 1)) := by
    apply disjoint_left.2
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have hh := hinj hj
    dsimp at hh
    omega
  have hh := disjoint_stoneCech_hulls (hc _ he) (hc _ ho) hd
  have hmem (ψ : ℕ → ℕ) (hψ : StrictMono ψ) :
      p ∈ closure (stoneCechUnit '' range (x ∘ φ ∘ ψ)) := by
    apply mem_closure_of_tendsto (hx.comp (hφ.tendsto_atTop.comp hψ.tendsto_atTop))
    exact Filter.Eventually.of_forall fun n ↦ ⟨x (φ (ψ n)), mem_range_self n, rfl⟩
  exact disjoint_left.1 hh (hmem _ he) (hmem _ ho)

/-- The real image in βℝ is sequentially closed. -/
theorem isSeqClosed_real_stoneCech :
    IsSeqClosed (range (stoneCechUnit : ℝ → StoneCech ℝ)) := by
  intro x p hx hp
  choose y hy using hx
  have he : stoneCechUnit ∘ y = x := funext hy
  exact real_stoneCech_limit_mem (he.symm ▸ hp)

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.StoneCechClosedCopies
section _Consolidated_006

/-!
# Copies of βℕ in its infinite closed subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneCechNaturals

/-- Mapping ultrafilters by any map of discrete carriers is continuous. -/
theorem continuous_map_nat (q : ℕ → ℕ) : Continuous (fun u : Ultrafilter ℕ ↦ u.map q) := by
  apply ultrafilterBasis_is_basis.continuous_iff.2
  rintro _ ⟨A, rfl⟩
  exact ultrafilter_isOpen_basic (q ⁻¹' A)

/-- An infinite subspace has a sequence of points supported on disjoint sets of naturals. -/
theorem exists_disjoint_supports {K : Set (Ultrafilter ℕ)} (hK : K.Infinite) :
    ∃ (p : ℕ → K) (B : ℕ → Set ℕ), (∀ n, B n ∈ (p n).val) ∧
      Pairwise (fun m n ↦ Disjoint (B m) (B n)) := by
  classical
  let := hK.to_subtype
  obtain ⟨U, hUi, hUo, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint K
  choose p hp using fun n ↦ (hUi n).nonempty
  have hb := ultrafilterBasis_is_basis.induced (Subtype.val : K → Ultrafilter ℕ)
  have hA (n : ℕ) : ∃ A : Set ℕ, A ∈ (p n).val ∧
      (Subtype.val : K → Ultrafilter ℕ) ⁻¹' {u | A ∈ u} ⊆ U n := by
    obtain ⟨V, ⟨W, ⟨A, rfl⟩, rfl⟩, hm, hs⟩ :=
      hb.mem_nhds_iff.1 ((hUo n).mem_nhds (hp n))
    exact ⟨A, hm, hs⟩
  choose A hmem hsub using hA
  have hnot (m n : ℕ) (hmn : m ≠ n) : A m ∉ (p n).val := by
    intro hm
    exact disjoint_left.1 (hd hmn) (hsub m hm) (hp n)
  let B := fun n ↦ A n \ ⋃ i ∈ Iio n, A i
  refine ⟨p, B, ?_, ?_⟩
  · intro n
    apply ((p n).val.sdiff_mem_iff).2
    refine ⟨hmem n, ?_⟩
    intro h
    obtain ⟨i, hi, hm⟩ := ((p n).val.finite_biUnion_mem_iff (s := A) (finite_Iio n)).1 h
    exact hnot i n (ne_of_lt hi) hm
  · intro m n hmn
    refine disjoint_left.2 fun k hkm hkn ↦ ?_
    rcases lt_or_gt_of_ne hmn with hlt | hgt
    · exact hkn.2 (mem_iUnion.2 ⟨m, mem_iUnion.2 ⟨hlt, hkm.1⟩⟩)
    · exact hkm.2 (mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨hgt, hkn.1⟩⟩)

/-- Every infinite closed subspace of βℕ contains a closed copy of βℕ. -/
theorem exists_closedEmbedding_of_infinite_isClosed {K : Set (Ultrafilter ℕ)}
    (hK : K.Infinite) (hclosed : IsClosed K) :
    ∃ g : Ultrafilter ℕ → K, IsClosedEmbedding g := by
  classical
  let : CompactSpace K := isCompact_iff_compactSpace.1 hclosed.isCompact
  obtain ⟨p, B, hB, hd⟩ := exists_disjoint_supports hK
  let q : ℕ → ℕ := fun k ↦ if h : ∃ n, k ∈ B n then h.choose else 0
  have hq (n : ℕ) {k : ℕ} (hk : k ∈ B n) : q k = n := by
    have hex : ∃ m, k ∈ B m := ⟨n, hk⟩
    dsimp only [q]
    rw [dite_eq_left hex]
    by_contra hne
    exact disjoint_left.1 (hd hne) hex.choose_spec hk
  have hpq (n : ℕ) : (p n).val.map q = pure n := by
    apply Ultrafilter.eq_of_le
    change ((p n).val.map q : Filter ℕ) ≤ (pure n : Filter ℕ)
    apply Filter.le_pure_iff.2
    exact Ultrafilter.mem_map.2 (mem_of_superset (hB n) (fun k hk ↦ hq n hk))
  let g : Ultrafilter ℕ → K := Ultrafilter.extend p
  have hg : Continuous g := continuous_ultrafilter_extend p
  have hleft : (fun u ↦ (g u).val.map q) = id := by
    apply denseRange_pure.equalizer
      ((continuous_map_nat q).comp (continuous_subtypeVal.comp hg)) continuous_id
    funext n
    have hext := congrFun (ultrafilter_extend_extends p) n
    change g (pure n) = p n at hext
    change (g (pure n)).val.map q = pure n
    rw [hext]
    exact hpq n
  refine ⟨g, hg.isClosedEmbedding ?_⟩
  intro u v huv
  have heq := congrArg (fun z : K ↦ z.val.map q) huv
  change (fun u ↦ (g u).val.map q) u = (fun u ↦ (g u).val.map q) v at heq
  exact (congrFun hleft u).symm.trans (heq.trans (congrFun hleft v))

/-- No injective sequence converges in βℕ. -/
theorem not_injective_of_tendsto {f : ℕ → Ultrafilter ℕ} {u : Ultrafilter ℕ}
    (hf : Tendsto f atTop (𝓝 u)) : ¬Function.Injective f := by
  let := extremallyDisconnected
  let := SequentiallyDiscreteSpace.of_extremallyDisconnected (X := Ultrafilter ℕ)
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (SequentiallyDiscreteSpace.eventually_eq_of_tendsto f u hf)
  intro hinj
  have h := hinj ((hN N le_rfl).trans (hN (N + 1) (by omega)).symm)
  omega

/-- βℕ has a closed subspace which is not extremally disconnected. -/
theorem exists_closed_not_extremallyDisconnected :
    ∃ K : Set (Ultrafilter ℕ), IsClosed K ∧ ¬ExtremallyDisconnected K := by
  refine ⟨(range (pure : ℕ → Ultrafilter ℕ))ᶜ,
    StoneCechRemainder.isOpen_range_pure.isClosed_compl, ?_⟩
  exact StoneCechRemainder.not_extremallyDisconnected

end TopologyByExample.StoneCechNaturals

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BetaNatPermutations
section _Consolidated_007

/-!
# Maps of `ℕ` acting on the remainder `ℕ*`

A permutation `π` of `ℕ` induces the autohomeomorphism `U ↦ π(U)` of the remainder `ℕ*`
(`permHomeo`). Two maps `f, f' : ℕ → ℕ` that induce the same map on all free ultrafilters agree
off a finite set (`finite_ne_of_map_eq`); this rests on the fact that an infinite set on which
`f` and `f'` never agree contains an infinite subset on which their images are disjoint
(`exists_infinite_subset_image_disjoint`). A map `σ` that changes a three-colouring of `ℕ`
moves every ultrafilter (`map_ne_self_of_coloring`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.BetaNatPerm

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- The image of a free ultrafilter under a permutation of `ℕ` is free. -/
theorem isFree_map_perm (π : Equiv.Perm ℕ) {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) :
    IsFreeUltrafilter (U.map π) := by
  intro s hs
  rw [Ultrafilter.mem_coe, Ultrafilter.mem_map]
  refine hU ?_
  rw [Filter.mem_cofinite, ← Set.preimage_compl]
  exact (Filter.mem_cofinite.1 hs).preimage π.injective.injOn

/-- A permutation of `ℕ` induces an autohomeomorphism of `ℕ*`. -/
noncomputable def permHomeo (π : Equiv.Perm ℕ) : BetaNatRemainder ≃ₜ BetaNatRemainder where
  toFun U := ⟨U.val.map π, isFree_map_perm π U.property⟩
  invFun U := ⟨U.val.map π.symm, isFree_map_perm π.symm U.property⟩
  left_inv U := Subtype.ext (by
    change (U.val.map π).map π.symm = U.val
    rw [Ultrafilter.map_map, Equiv.symm_comp_self, Ultrafilter.map_id])
  right_inv U := Subtype.ext (by
    change (U.val.map π.symm).map π = U.val
    rw [Ultrafilter.map_map, Equiv.self_comp_symm, Ultrafilter.map_id])
  continuous_toFun :=
    ((StoneCechNaturals.continuous_map_nat π).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun :=
    ((StoneCechNaturals.continuous_map_nat π.symm).comp continuous_subtypeVal).subtype_mk _

@[simp] theorem permHomeo_val (π : Equiv.Perm ℕ) (U : BetaNatRemainder) :
    (permHomeo π U).val = U.val.map π := rfl

/-- Iterates of the autohomeomorphism induced by a permutation are induced by the iterates. -/
theorem permHomeo_iterate_val (π : Equiv.Perm ℕ) (k : ℕ) (U : BetaNatRemainder) :
    ((⇑(permHomeo π))^[k] U).val = U.val.map (⇑π)^[k] := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', permHomeo_val, ih, Ultrafilter.map_map,
      Function.iterate_succ']

/-- Every infinite set belongs to some free ultrafilter. -/
theorem exists_mem_of_infinite {D : Set ℕ} (hD : D.Infinite) :
    ∃ U : BetaNatRemainder, D ∈ U.val := by
  have := hD.cofinite_inf_principal_neBot
  refine ⟨⟨Ultrafilter.of (cofinite ⊓ 𝓟 D), ?_⟩, ?_⟩
  · exact (Ultrafilter.of_le _).trans inf_le_left
  · exact Ultrafilter.of_le _ (Filter.mem_inf_of_right (mem_principal_self D))

/-- Every infinite set has an infinite subset on which a given map is constant or injective. -/
theorem exists_infinite_const_or_injOn (g : ℕ → ℕ) {D : Set ℕ} (hD : D.Infinite) :
    ∃ D' ⊆ D, D'.Infinite ∧ ((∃ c, ∀ d ∈ D', g d = c) ∨ InjOn g D') := by
  by_cases hr : (g '' D).Finite
  · by_contra hcon
    refine hD (Set.Finite.subset (hr.biUnion fun c _ => ?_ : (⋃ c ∈ g '' D, D ∩ g ⁻¹' {c}).Finite)
      fun d hd => mem_iUnion₂.2 ⟨g d, mem_image_of_mem g hd, hd, rfl⟩)
    by_contra hinf
    exact hcon ⟨D ∩ g ⁻¹' {c}, inter_subset_left, hinf, Or.inl ⟨c, fun d hd => hd.2⟩⟩
  · obtain ⟨T, hTD, hinj, himg⟩ := (Set.surjOn_image g D).exists_subset_injOn_image_eq
    refine ⟨T, hTD, ?_, Or.inr hinj⟩
    intro hT
    exact hr (himg ▸ hT.image g)

/-- If `f` and `f'` disagree everywhere on an infinite set `D`, there is an infinite subset
`D' ⊆ D` with `f[D']` and `f'[D']` disjoint. -/
theorem exists_infinite_subset_image_disjoint {f f' : ℕ → ℕ} {D : Set ℕ} (hD : D.Infinite)
    (hne : ∀ d ∈ D, f d ≠ f' d) :
    ∃ D' ⊆ D, D'.Infinite ∧ Disjoint (f '' D') (f' '' D') := by
  obtain ⟨D₁, hD₁D, hD₁, hf⟩ := exists_infinite_const_or_injOn f hD
  obtain ⟨D₂, hD₂D₁, hD₂, hf'⟩ := exists_infinite_const_or_injOn f' hD₁
  have hD₂D : D₂ ⊆ D := hD₂D₁.trans hD₁D
  have hfD₂ : (∃ c, ∀ d ∈ D₂, f d = c) ∨ InjOn f D₂ := by
    rcases hf with ⟨c, hc⟩ | hi
    · exact Or.inl ⟨c, fun d hd => hc d (hD₂D₁ hd)⟩
    · exact Or.inr (hi.mono hD₂D₁)
  rcases hfD₂ with ⟨c, hc⟩ | hfi
  · rcases hf' with ⟨c', hc'⟩ | hfi'
    · obtain ⟨d, hd⟩ := hD₂.nonempty
      have hcc : c ≠ c' := by
        have := hne d (hD₂D hd)
        rwa [hc d hd, hc' d hd] at this
      refine ⟨D₂, hD₂D, hD₂, Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      exact hcc ((hc a ha).symm.trans (hab.symm.trans (hc' b hb)))
    · -- `f` constant `c`, `f'` injective: remove the (at most one) point with `f' = c`.
      have hfin : {x ∈ D₂ | f' x = c}.Finite := by
        refine Set.Subsingleton.finite fun x hx y hy => hfi' hx.1 hy.1 (hx.2.trans hy.2.symm)
      refine ⟨D₂ \ {x ∈ D₂ | f' x = c}, sdiff_subset.trans hD₂D, hD₂.sdiff hfin,
        Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      refine hb.2 ⟨hb.1, ?_⟩
      rw [hab, hc a ha.1]
  · rcases hf' with ⟨c', hc'⟩ | hfi'
    · have hfin : {x ∈ D₂ | f x = c'}.Finite := by
        refine Set.Subsingleton.finite fun x hx y hy => hfi hx.1 hy.1 (hx.2.trans hy.2.symm)
      refine ⟨D₂ \ {x ∈ D₂ | f x = c'}, sdiff_subset.trans hD₂D, hD₂.sdiff hfin,
        Set.disjoint_left.2 ?_⟩
      rintro y ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
      refine ha.2 ⟨ha.1, ?_⟩
      rw [← hab, hc' b hb.1]
    · -- both injective on `D₂`: choose the points one at a time.
      have key : ∀ s : Finset ℕ, (∀ x ∈ s, x ∈ D₂) →
          ∃ y, y ∈ D₂ ∧ ∀ x ∈ s, x ≠ y ∧ f x ≠ f' y ∧ f' x ≠ f y := by
        intro s hs
        have h1 : {y ∈ D₂ | f y ∈ f' '' (s : Set ℕ)}.Finite := by
          refine Set.Finite.of_finite_image ((s.finite_toSet.image f').subset ?_) (hfi.mono
            (fun y hy => hy.1))
          rintro _ ⟨y, hy, rfl⟩
          exact hy.2
        have h2 : {y ∈ D₂ | f' y ∈ f '' (s : Set ℕ)}.Finite := by
          refine Set.Finite.of_finite_image ((s.finite_toSet.image f).subset ?_) (hfi'.mono
            (fun y hy => hy.1))
          rintro _ ⟨y, hy, rfl⟩
          exact hy.2
        obtain ⟨y, hyD, hy⟩ := (hD₂.sdiff ((h1.union h2).union s.finite_toSet)).nonempty
        refine ⟨y, hyD, fun x hx => ⟨fun h => hy (Or.inr (h ▸ hx)), fun h => hy (Or.inl (Or.inr
          ⟨hyD, ⟨x, hx, h⟩⟩)), fun h => hy (Or.inl (Or.inl ⟨hyD, ⟨x, hx, h⟩⟩))⟩⟩
      obtain ⟨u, hu, hr⟩ := exists_seq_of_forall_finset_exists (fun x => x ∈ D₂)
        (fun x y => x ≠ y ∧ f x ≠ f' y ∧ f' x ≠ f y) key
      have hinj : Function.Injective u := by
        intro m n hmn
        by_contra hne'
        rcases lt_or_gt_of_ne hne' with h | h
        · exact (hr m n h).1 hmn
        · exact (hr n m h).1 hmn.symm
      refine ⟨range u, by rintro _ ⟨n, rfl⟩; exact hD₂D (hu n),
        Set.infinite_range_of_injective hinj, Set.disjoint_left.2 ?_⟩
      rintro y ⟨_, ⟨m, rfl⟩, rfl⟩ ⟨_, ⟨n, rfl⟩, hmn⟩
      rcases lt_trichotomy m n with h | rfl | h
      · exact (hr m n h).2.1 hmn.symm
      · exact hne _ (hD₂D (hu m)) hmn.symm
      · exact (hr n m h).2.2 hmn

/-- Two maps `ℕ → ℕ` that induce the same map on every free ultrafilter agree off a finite
set. -/
theorem finite_ne_of_map_eq {f f' : ℕ → ℕ}
    (h : ∀ U : BetaNatRemainder, U.val.map f = U.val.map f') : {n | f n ≠ f' n}.Finite := by
  by_contra hinf
  obtain ⟨D', hD'D, hD', hdisj⟩ := exists_infinite_subset_image_disjoint hinf (fun d hd => hd)
  obtain ⟨U, hU⟩ := exists_mem_of_infinite hD'
  have h1 : f '' D' ∈ U.val.map f := by
    rw [Ultrafilter.mem_map]
    exact mem_of_superset hU (subset_preimage_image f D')
  have h2 : f' '' D' ∈ U.val.map f' := by
    rw [Ultrafilter.mem_map]
    exact mem_of_superset hU (subset_preimage_image f' D')
  rw [h U] at h1
  exact (U.val.map f').empty_notMem
    (by simpa [disjoint_iff_inter_eq_empty.1 hdisj] using Filter.inter_mem h1 h2)

/-- If `σ` changes a three-colouring of `ℕ` at every point, it moves every ultrafilter. -/
theorem map_ne_self_of_coloring {σ : ℕ → ℕ} (c : ℕ → Fin 3) (hc : ∀ n, c (σ n) ≠ c n)
    (U : Ultrafilter ℕ) : U.map σ ≠ U := by
  intro hU
  obtain ⟨i, hi⟩ := Ultrafilter.eq_pure_of_finite (U.map c)
  have hA : c ⁻¹' {i} ∈ U := by
    have : ({i} : Set (Fin 3)) ∈ U.map c := by rw [hi]; exact mem_pure.2 rfl
    exact Ultrafilter.mem_map.1 this
  have hB : σ ⁻¹' (c ⁻¹' {i}) ∈ U := by
    have h' : c ⁻¹' {i} ∈ U.map σ := by rw [hU]; exact hA
    exact Ultrafilter.mem_map.1 h'
  obtain ⟨n, hn1, hn2⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA hB)
  exact hc n (by simp only [mem_preimage, mem_singleton_iff] at hn1 hn2; rw [hn1, hn2])

end TopologyByExample.BetaNatPerm

end

end _Consolidated_007
