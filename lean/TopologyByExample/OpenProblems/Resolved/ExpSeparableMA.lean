/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Axioms.LeafBundle001
import Mathlib.Topology.Separation.CompletelyRegular
import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.OpenProblems.Resolved.LadderSystem

/-!
# A `P`-space of countable extent which is not exponentially separable

Assume `MA(ℵ₁)` and `𝔠 = ℵ₂`. Then every family of `ℵ₁` functions from `ℕ` to `ℕ` is bounded
modulo finite sets, and there are only `ℵ₂` functions from `ω₁` to `ω₂`. The recursion of
`LadderSystem` gives a zero-dimensional Hausdorff `P`-space on the set `ω₂` in which every
`ω₁`-sequence has an accumulation point, and a map `T` from it onto the set of functions from `ℕ`
to `ℕ` such that `T y ≤ T x` for `y` near `x`. The sets of all `x` with `m ≤ T x n` are closed. By
a diagonal argument no countable set is strongly dense in this countable family.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Cardinal Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ExpSeparableMA

open PLotsSpace LadderSystem QagtPartQ3

/-- The set `ω₂`, to be given the topology defined by a neighbourhood system. -/
@[expose] def Pt (_f : OmegaTwo → Datum) : Type := OmegaTwo

variable {f : OmegaTwo → Datum}

/-- A set is open if it contains a basic neighbourhood of each of its points. -/
instance : TopologicalSpace (Pt f) where
  IsOpen U := ∀ x ∈ U, ∃ i, ∀ j, i ≤ j → (f x).2 j ⊆ U
  isOpen_univ _ _ := ⟨⊥, fun _ _ ↦ subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨i, hi⟩ := hU x hx.1
    obtain ⟨j, hj⟩ := hV x hx.2
    exact ⟨max i j, fun k hk ↦ subset_inter (hi k ((le_max_left i j).trans hk))
      (hj k ((le_max_right i j).trans hk))⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hU, hxU⟩ := hx
    obtain ⟨i, hi⟩ := hS U hU x hxU
    exact ⟨i, fun j hj ↦ (hi j hj).trans (subset_sUnion_of_mem hU)⟩

/-- The definition of the open sets. -/
theorem isOpen_def {U : Set (Pt f)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ i, ∀ j, i ≤ j → (f x).2 j ⊆ U := Iff.rfl

/-- The topology is that of a `P`-space. -/
theorem isPSpace : IsPSpace (Pt f) := by
  intro U hU
  refine isOpen_def.2 fun x hx ↦ ?_
  choose i hi using fun n ↦ isOpen_def.1 (hU n) x (mem_iInter.1 hx n)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range i)
  exact ⟨b, fun j hj ↦ subset_iInter fun n ↦ hi n j ((hb (mem_range_self n)).trans hj)⟩

variable {E : OmegaTwo → (ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo)}

/-- Open sets for a neighbourhood system. -/
theorem isOpen_iff (H : ∀ α, Good E f α (f α)) {U : Set (Pt f)} :
    IsOpen U ↔ ∀ x ∈ U, ∃ i, (f x).2 i ⊆ U :=
  isOpen_def.trans (forall₂_congr fun x _ ↦ exists_congr fun i ↦
    ⟨fun h ↦ h i le_rfl, fun h _ hj ↦ ((H x).anti hj).trans h⟩)

/-- The basic neighbourhoods are open and closed. -/
theorem isClopen (H : ∀ α, Good E f α (f α)) (x : Pt f) (i : OmegaOne) :
    IsClopen (X := Pt f) ((f x).2 i) := by
  have H' : ∀ β ∈ Set.univ, Good E f β (f β) := fun β _ ↦ H β
  refine ⟨isOpen_compl_iff.1 ((isOpen_iff H).2 fun y hy ↦ ?_),
    (isOpen_iff H).2 fun y hy ↦ exists_subset H' (mem_univ x) hy⟩
  obtain ⟨j, hj⟩ := exists_disjoint_of_notMem H' isLowerSet_univ (mem_univ x) (mem_univ y) hy
  exact ⟨j, subset_compl_iff_disjoint_right.2 hj⟩

/-- The space is Tychonoff. -/
theorem t35Space (H : ∀ α, Good E f α (f α)) : T35Space (Pt f) := by
  have : ZeroDimensionalSpace (Pt f) := by
    refine .of_isTopologicalBasis (u := {s | IsClopen s}) (fun s hs ↦ hs)
      (isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) fun x U hx hU ↦ ?_)
    obtain ⟨i, hi⟩ := (isOpen_iff H).1 hU x hx
    exact ⟨_, isClopen H x i, (H x).mem i, hi⟩
  have : T0Space (Pt f) := by
    refine ⟨fun x y h ↦ by_contra fun hxy ↦ ?_⟩
    obtain ⟨i, j, hij⟩ := exists_disjoint (S := Set.univ) (fun β _ ↦ H β) (mem_univ x)
      (mem_univ y) hxy
    exact disjoint_left.1 hij ((H x).mem i)
      ((h.mem_open_iff (isClopen H y j).isOpen).2 ((H y).mem j))
  infer_instance

/-- If all `ω₁`-sequences are treated, then the extent is countable. -/
theorem topExtent_le (H : ∀ α, Good E f α (f α))
    (hE : ∀ (s : OmegaOne → OmegaTwo) (b : OmegaTwo), ∃ α, b < α ∧ E α = .inr s) :
    topExtent (Pt f) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro _ ⟨D, hD, hd, rfl⟩
  by_contra! hlt
  have h1 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  obtain ⟨g⟩ : Nonempty (OmegaOne ↪ D) :=
    Cardinal.le_def _ _ |>.1 (h1.trans_le (succ_aleph0 ▸ Order.succ_le_of_lt hlt))
  let s : OmegaOne → OmegaTwo := fun ξ ↦ ((g ξ).val : Pt f)
  have hs : Function.Injective s := Subtype.val_injective.comp g.injective
  have hsD : range s ⊆ D := range_subset_iff.2 fun ξ ↦ (g ξ).property
  obtain ⟨b, hb⟩ := OmegaTwo.exists_gt_of_omegaOne s
  obtain ⟨α, hα, hEα⟩ := hE s b
  obtain ⟨γ, hγ⟩ : ∃ γ, ∀ i, (((f γ).2 i ∩ range s) \ {γ}).Nonempty := by
    rcases (H α).acc s hEα hs fun ξ ↦ (hb ξ).trans hα with ⟨γ, -, hγ⟩ | h
    · exact ⟨γ, hγ⟩
    · refine ⟨α, fun i ↦ ?_⟩
      obtain ⟨x, hx, ξ, rfl⟩ := h i
      exact ⟨s ξ, ⟨hx, mem_range_self ξ⟩, ((hb ξ).trans hα).ne⟩
  have hγD : γ ∈ D := by
    by_contra h
    obtain ⟨i, hi⟩ := (isOpen_iff H).1 hD.isOpen_compl γ h
    obtain ⟨x, ⟨hx, hxs⟩, -⟩ := hγ i
    exact hi hx (hsD hxs)
  obtain ⟨O, hO, hOD⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd γ hγD
  obtain ⟨i, hi⟩ := (isOpen_iff H).1 hO γ (hOD.symm.subset rfl).1
  obtain ⟨x, ⟨hx, hxs⟩, hxγ⟩ := hγ i
  exact hxγ (hOD.subset ⟨hi hx, hsD hxs⟩)

/-- If all functions are values, then the space is not exponentially separable. -/
theorem not_isExponentiallySeparable (H : ∀ α, Good E f α (f α))
    (hE : ∀ g : ℕ → ℕ, ∃ α, E α = .inl g) : ¬ IsExponentiallySeparable (Pt f) := by
  intro h
  let F : ℕ × ℕ → Set (Pt f) := fun p ↦ {x | p.2 ≤ (f x).1 p.1}
  obtain ⟨A, hA, hAd⟩ := h (range F) (countable_range F) (by
    rintro _ ⟨p, rfl⟩
    refine isOpen_compl_iff.1 ((isOpen_iff H).2 fun x hx ↦ ⟨⊥, fun y hy hyF ↦ hx ?_⟩)
    exact hyF.trans (le_of_mem (S := Set.univ) (fun β _ ↦ H β) (mem_univ x) hy p.1))
  have hne : A.Nonempty := by
    obtain ⟨x, hx, -⟩ := hAd ∅ (empty_subset _) ⟨(⊥ : OmegaTwo), fun _ h ↦ h.elim⟩
    exact ⟨x, hx⟩
  obtain ⟨a, rfl⟩ := hA.exists_eq_range hne
  obtain ⟨α, hα⟩ := hE fun n ↦ (f (a n)).1 n + 1
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hAd (range fun n ↦ F (n, (f (a n)).1 n + 1))
    (range_subset_iff.2 fun n ↦ mem_range_self _) ⟨α, by
      rintro _ ⟨n, rfl⟩
      exact (congrFun ((H α).tar _ hα) n).ge⟩
  exact Nat.not_succ_le_self _ (hn _ ⟨n, rfl⟩)

/-- Families of `ℵ₁` functions are bounded modulo finite sets if `ℵ₁ < 𝔟`. -/
theorem exists_bound (h : CardinalCharacteristics.boundingNumber ≠ ℵ₁)
    (F : OmegaOne → ℕ → ℕ) : ∃ h : ℕ → ℕ, ∀ ξ, ∃ m, ∀ n, F ξ n ≤ h n + m := by
  have h1 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  have h2 : #(range F) < CardinalCharacteristics.boundingNumber :=
    (mk_range_le.trans_eq h1).trans_lt
      (lt_of_le_of_ne CardinalCharacteristics.aleph_one_le_boundingNumber h.symm)
  have h3 : CardinalCharacteristics.IsEventuallyBounded (range F) := by
    by_contra h4
    exact h2.not_ge (csInf_le' ⟨_, h4, rfl⟩)
  obtain ⟨g, hg⟩ := h3
  refine ⟨g, fun ξ ↦ ?_⟩
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hg _ (mem_range_self ξ))
  refine ⟨∑ n ∈ Finset.range N, F ξ n, fun n ↦ ?_⟩
  rcases lt_or_ge n N with hn | hn
  · exact (Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.2 hn)).trans
      (Nat.le_add_left _ _)
  · exact (hN n hn).trans (Nat.le_add_right _ _)

/-- If `2 ^ ℵ₁ = ℵ₂` then all tasks can be listed, each of them cofinally often. -/
theorem exists_tasks (h : (2 : Cardinal.{0}) ^ (ℵ₁ : Cardinal.{0}) = Order.succ ℵ₁) :
    ∃ E : OmegaTwo → (ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo),
      ∀ t (b : OmegaTwo), ∃ α, b < α ∧ E α = t := by
  have h1 : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  have h0 : ℵ₀ ≤ Order.succ (ℵ₁ : Cardinal.{0}) := (aleph0_le_aleph 1).trans (Order.le_succ _)
  have h2 : #(OmegaOne → OmegaTwo) = Order.succ ℵ₁ := by
    rw [mk_arrow, lift_id, lift_id, mk_omegaTwo, h1, ← h, ← power_mul,
      mul_eq_self (aleph0_le_aleph 1)]
  have h3 : #(ℕ → ℕ) ≤ Order.succ (ℵ₁ : Cardinal.{0}) := by
    rw [← power_def, mk_nat, aleph0_power_aleph0, ← two_power_aleph0, ← h]
    exact power_le_power_left two_ne_zero (aleph0_le_aleph 1)
  have h4 : #(OmegaTwo × ((ℕ → ℕ) ⊕ (OmegaOne → OmegaTwo))) = #OmegaTwo := by
    rw [mk_prod, lift_id, lift_id, mk_sum, lift_id, lift_id, h2, mk_omegaTwo,
      add_eq_right h0 h3, mul_eq_self h0]
  obtain ⟨e⟩ := Cardinal.eq.1 h4
  refine ⟨fun α ↦ (e.symm α).2, fun t b ↦ ?_⟩
  by_contra! hb
  have h5 : ∀ x, e (x, t) < OmegaTwo.succ b := fun x ↦ by
    refine (not_lt.1 fun h6 ↦ hb _ h6 ?_).trans_lt (OmegaTwo.lt_succ b)
    rw [Equiv.symm_apply_apply]
  have h6 : #OmegaTwo ≤ #(Iio (OmegaTwo.succ b)) :=
    mk_le_of_injective (f := fun x ↦ ⟨e (x, t), h5 x⟩) fun x y hxy ↦
      congrArg Prod.fst (e.injective (Subtype.ext_iff.1 hxy))
  refine h6.not_gt (Cardinal.mk_Iio_lt _ ?_)
  rw [mk_omegaTwo]
  exact (Ordinal.type_toType ordTwo).symm

/-- **TBE-OP-3177**, negative answer under `MA(ℵ₁)` and `𝔠 = ℵ₂`. -/
theorem op3177 (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1) ∧
    Cardinal.continuum.{0} = Cardinal.aleph 2) :
    ¬ TkachukPSpaceCountableExtentIsExpSeparable := by
  intro h
  obtain ⟨h1, h2⟩ := Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2 hMA
  have h3 := SetTheory.two_pow_aleph_one_eq_continuum_of_maSigmaCentred_not_ch
    (SetTheory.martinsAxiomSigmaCentred_of_martinsAxiom h1) h2
  have h4 : (Cardinal.aleph 2 : Cardinal.{0}) = Order.succ (Cardinal.aleph 1) := by
    rw [Cardinal.succ_aleph]; norm_num
  obtain ⟨E, hE⟩ := exists_tasks (h3.trans (hMA.2.trans h4))
  obtain ⟨f, H⟩ := exists_system E (exists_bound
    (CardinalCharacteristics.maAlephOne_implies_not_boundingNumber_eq_aleph_one hMA.1))
  exact not_isExponentiallySeparable H (fun g ↦ (hE (.inl g) ⊥).imp fun _ h ↦ h.2)
    (h (Pt f) (t35Space H) isPSpace (topExtent_le H fun s ↦ hE (.inr s)))

end TopologyByExample.OpenProblems.Resolved.ExpSeparableMA

end
