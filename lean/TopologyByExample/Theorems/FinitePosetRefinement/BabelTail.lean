/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Cover
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# A retract test for products of finite spaces

Attach a two-point chain above a chosen point of each factor. The decorated product
strongly deformation retracts onto the original product, and a factor occurring infinitely
often remains a retract inside every nonempty open subset. Yet the product of the new
tips is a maximal point all of whose lower covers lie midway along three-point intervals.
This is impossible in any product with a two-point chain factor.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Babel

open Function Set

variable {P : Type*}

/-- Two fresh points above the principal ideal of `m`. For minimal `m` the only new
strict relations are those of the chain `old m < mid < tip`. -/
inductive Tail (m : P)
  | old (p : P)
  | mid
  | tip

namespace Tail

variable {m : P}

/-- Collapse both new points to the attachment point. -/
def collapse : Tail m → P
  | old p => p
  | _ => m

/-- An embedding into the product with a three-point chain. -/
def code : Tail m → P × Fin 3
  | old p => (p, 0)
  | mid => (m, 1)
  | tip => (m, 2)

theorem code_injective : Injective (code (m := m)) := by
  intro x y
  cases x <;> cases y <;> simp [code]

instance [Finite P] : Finite (Tail m) := Finite.of_injective _ code_injective

variable [PartialOrder P]

instance : PartialOrder (Tail m) := PartialOrder.lift code code_injective

instance : TopologicalSpace (Tail m) := Topology.upperSet _

instance : Topology.IsUpperSet (Tail m) := ⟨rfl⟩

theorem old_mono : Monotone (old (m := m)) :=
  fun _ _ h ↦ show (_, (0 : Fin 3)) ≤ (_, 0) from Prod.mk_le_mk.mpr ⟨h, le_rfl⟩

theorem collapse_mono : Monotone (collapse (m := m)) := by
  intro x y h
  have h' : (code x).1 ≤ (code y).1 := h.1
  cases x <;> cases y <;> exact h'

theorem old_collapse_le (x : Tail m) : old (collapse x) ≤ x := by
  cases x
  · exact le_rfl
  · exact Prod.mk_le_mk.mpr ⟨le_rfl, by decide⟩
  · exact Prod.mk_le_mk.mpr ⟨le_rfl, by decide⟩

theorem tip_max : IsMax (tip (m := m)) := by
  intro y h
  have hy : (2 : Fin 3) ≤ (code y).2 := h.2
  cases y <;> first | exact le_rfl | contradiction

theorem le_mid_of_lt_tip {x : Tail m} (h : x < tip) : x ≤ mid := by
  have hx : (code x).1 ≤ m := h.le.1
  cases x with
  | old p => exact Prod.mk_le_mk.mpr ⟨hx, by decide⟩
  | mid => exact le_rfl
  | tip => exact (lt_irrefl _ h).elim

theorem covBy_tip {x : Tail m} (h : x ⋖ tip) : x = mid := by
  apply (le_mid_of_lt_tip h.lt).eq_or_lt.resolve_right
  exact fun hx ↦ h.2 hx (lt_of_le_not_ge (Prod.mk_le_mk.mpr ⟨le_rfl, by decide⟩)
    (fun he ↦ (by decide : ¬ (2 : Fin 3) ≤ 1) he.2))

theorem old_covBy_mid (m : P) : old m ⋖ (mid (m := m)) := by
  refine ⟨lt_of_le_not_ge (old_collapse_le mid)
    (fun he ↦ (by decide : ¬ (1 : Fin 3) ≤ 0) he.2), ?_⟩
  intro y hy hy'
  cases y with
  | old p => exact hy.not_ge (old_mono hy'.le.1)
  | mid => exact lt_irrefl _ hy'
  | tip => exact (by decide : ¬ (2 : Fin 3) ≤ 1) hy'.le.2

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem old_continuous : Continuous (old (m := m)) :=
  Topology.IsUpperSet.monotone_iff_continuous.mp old_mono

theorem collapse_continuous : Continuous (collapse (m := m)) :=
  Topology.IsUpperSet.monotone_iff_continuous.mp collapse_mono

instance [PreconnectedSpace P] : ConnectedSpace (Tail m) := by
  suffices PreconnectedSpace (Tail m) from ⟨⟨mid⟩⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro s hs
  have he : s = collapse ⁻¹' (old ⁻¹' s) := by
    ext x
    have h := Topology.IsUpperSet.specializes_iff_le.mpr (old_collapse_le x)
    exact ⟨h.mem_closed hs.isClosed, h.mem_open hs.isOpen⟩
  rw [he]
  rcases preconnectedSpace_iff_clopen.mp ‹PreconnectedSpace P› _ (hs.preimage old_continuous)
    with h | h <;> simp [h]

end Tail

/-- Every lower cover sits in the middle of a three-point interval ending at `x`. -/
def TripleCovers {A : Type*} [PartialOrder A] (x : A) : Prop :=
  ∀ y, y ⋖ x → ∃ z, z ⋖ y ∧ ∀ w, z ≤ w → w < x → w ≤ y

theorem TripleCovers.map {A B : Type*} [PartialOrder A] [PartialOrder B] {x : A}
    (h : TripleCovers x) (e : A ≃o B) : TripleCovers (e x) := by
  intro y
  obtain ⟨y, rfl⟩ := e.surjective y
  intro hy
  obtain ⟨z, hz, hw⟩ := h y ((apply_covBy_apply_iff e).mp hy)
  refine ⟨e z, (apply_covBy_apply_iff e).mpr hz, ?_⟩
  intro w
  obtain ⟨w, rfl⟩ := e.surjective w
  simpa only [e.le_iff_le, e.lt_iff_lt] using hw w

variable {ι : Type*} {A : ι → Type*} [∀ i, PartialOrder (A i)]

/-- The product of tips has the three-point interval property. -/
theorem tripleCovers_tips (m : ∀ i, A i) : TripleCovers (fun i ↦ Tail.tip (m := m i)) := by
  classical
  intro y hy
  obtain ⟨i, hi, he⟩ := Pi.covBy_iff.mp hy
  have hi' := Tail.covBy_tip hi
  refine ⟨update y i (Tail.old (m i)), Pi.covBy_iff.mpr ⟨i, ?_, ?_⟩, ?_⟩
  · rw [update_self, hi']
    exact Tail.old_covBy_mid _
  · exact fun j hj ↦ update_of_ne hj _ _
  intro w hw hlt j
  by_cases hj : j = i
  · subst j
    rw [hi']
    apply Tail.le_mid_of_lt_tip
    refine lt_of_le_of_ne (hlt.le i) fun heq ↦ hlt.ne ?_
    funext k
    by_cases hk : k = i
    · subst k
      exact heq
    · exact le_antisymm (hlt.le k) (by simpa [update_of_ne hk, he k hk] using hw k)
  · rw [he j hj]
    exact hlt.le j

/-- A two-point chain coordinate obstructs the three-point interval property at
every maximal point. It suffices to have a greatest element covering a minimal one. -/
theorem not_tripleCovers_of_coord (i : ι) {a b : A i} (ha : IsMin a) (hb : ∀ p, p ≤ b)
    (hab : a ⋖ b) {x : ∀ i, A i} (hx : IsMax x) : ¬ TripleCovers x := by
  classical
  have hxi : x i = b := by
    have h : update x i b = x :=
      hx.eq_of_ge (le_update_iff.mpr ⟨hb _, fun _ _ ↦ le_rfl⟩)
    exact (congrFun h i).symm.trans (update_self ..)
  let y := update x i a
  have hy : y ⋖ x := Pi.covBy_iff.mpr ⟨i, by simpa [y, hxi] using hab,
    fun j hj ↦ update_of_ne hj _ _⟩
  intro h
  obtain ⟨z, hz, hw⟩ := h y hy
  have hzi : z i = a := ha.eq_of_le (by simpa [y] using hz.le i)
  have hlt : update z i b < x := by
    apply lt_of_le_not_ge
    · exact update_le_iff.mpr ⟨hxi.ge, fun j _ ↦ (hz.le.trans hy.le) j⟩
    · intro he
      apply hz.lt.not_ge
      intro j
      by_cases hj : j = i
      · subst j
        simp [y, hzi]
      · simpa [y, update_of_ne hj] using (hy.le.trans he) j
  have hle := hw _ (le_update_iff.mpr ⟨hb _, fun _ _ ↦ le_rfl⟩) hlt
  exact hab.lt.not_ge (by simpa [y] using hle i)

/-- No product of decorated factors is order-isomorphic to a product with a
Sierpiński coordinate. The index sets and the remaining factors can be unrelated. -/
theorem no_orderIso {κ : Type*} {B : κ → Type*} [∀ j, PartialOrder (B j)]
    (m : ∀ j, B j) (i : ι) {a b : A i} (ha : IsMin a) (hb : ∀ p, p ≤ b) (hab : a ⋖ b) :
    IsEmpty ((∀ j, Tail (m j)) ≃o (∀ i, A i)) := by
  constructor
  intro e
  have hmax : IsMax (fun j ↦ Tail.tip (m := m j)) := fun _ h j ↦ Tail.tip_max (h j)
  exact not_tripleCovers_of_coord i ha hb hab (e.isMax_apply.mpr hmax)
    ((tripleCovers_tips m).map e)

variable [∀ i, TopologicalSpace (A i)] [∀ i, Topology.IsUpperSet (A i)]

/-- The product topology detects the coordinatewise order by specialization. -/
theorem specializes_product {x y : ∀ i, A i} : x ⤳ y ↔ y ≤ x := by
  simp only [specializes_pi, Topology.IsUpperSet.specializes_iff_le, Pi.le_def]

/-- The same obstruction holds for homeomorphisms in the ordinary product topology. -/
theorem no_homeomorph {κ : Type*} {B : κ → Type*} [∀ j, PartialOrder (B j)]
    (m : ∀ j, B j) (i : ι) {a b : A i} (ha : IsMin a) (hb : ∀ p, p ≤ b) (hab : a ⋖ b) :
    IsEmpty ((∀ j, Tail (m j)) ≃ₜ (∀ i, A i)) := by
  constructor
  intro e
  exact (no_orderIso m i ha hb hab).false ⟨e.toEquiv, fun {x y} ↦
    specializes_product.symm.trans (e.isInducing.specializes_iff.trans specializes_product)⟩

variable (m : ∀ i, A i)

/-- Include the product of original factors. -/
def inclusion : C((∀ i, A i), ∀ i, Tail (m i)) :=
  ⟨fun x i ↦ Tail.old (x i),
    continuous_pi fun i ↦ Tail.old_continuous.comp (continuous_apply i)⟩

/-- Collapse the tails simultaneously in all coordinates. -/
def retraction : C((∀ i, Tail (m i)), ∀ i, A i) :=
  ⟨fun x i ↦ Tail.collapse (x i),
    continuous_pi fun i ↦ Tail.collapse_continuous.comp (continuous_apply i)⟩

theorem retraction_leftInverse : LeftInverse (retraction m) (inclusion m) :=
  fun _ ↦ rfl

/-- The original product is a strong deformation retract. At time zero collapse
all the tails, and at positive times use the identity. -/
theorem strong_deformation :
    ((inclusion m).comp (retraction m)).HomotopicRel (ContinuousMap.id _)
      (range (inclusion m)) := by
  classical
  let X := ∀ i, Tail (m i)
  let r := (inclusion m).comp (retraction m)
  let S : Set (unitInterval × X) := Prod.fst ⁻¹' ({0} : Set unitInterval)
  have hS : IsClosed S := isClosed_singleton.preimage continuous_fst
  have hc : Continuous (S.piecewise (fun p ↦ r p.2) Prod.snd) :=
    hS.continuous_piecewise_of_specializes (r.continuous.comp continuous_snd)
      continuous_snd (fun p ↦ specializes_product.mpr (fun i ↦ Tail.old_collapse_le (p.2 i)))
  refine ⟨⟨⟨⟨_, hc⟩, fun x ↦ ?_, fun x ↦ ?_⟩, ?_⟩⟩
  · simp [S, piecewise, r]
  · simp [S, piecewise]
  · rintro t _ ⟨x, rfl⟩
    change S.piecewise (fun p ↦ r p.2) Prod.snd (t, inclusion m x) = inclusion m x
    by_cases ht : (t, inclusion m x) ∈ S
    · exact piecewise_eq_of_mem _ _ _ ht
    · exact piecewise_eq_of_notMem _ _ _ ht

/-- A retract of infinitely many factors is a retract of every nonempty open
subspace of the decorated product. Choose a single basic cylinder in the open set
and vary an unrestricted coordinate. The projection works on the entire open set. -/
theorem retract_open {Q : Type*} [TopologicalSpace Q]
    (hQ : {i | ∃ (s : C(Q, A i)) (r : C(A i, Q)), LeftInverse r s}.Infinite)
    {U : Set (∀ i, Tail (m i))} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s := by
  classical
  obtain ⟨x, hx⟩ := hne
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.mp hU x hx
  obtain ⟨i, ⟨s, r, hr⟩, hi⟩ := hQ.exists_notMem_finset I
  have hmem (q : Q) : update x i (Tail.old (s q)) ∈ U := by
    apply hsub
    intro j hj
    have hji : j ≠ i := fun h ↦ hi (h ▸ hj)
    rw [update_of_ne hji]
    exact (hu j hj).2
  refine ⟨⟨fun q ↦ ⟨_, hmem q⟩, ?_⟩, ⟨fun y ↦ r (Tail.collapse (y.val i)), ?_⟩, ?_⟩
  · exact (continuous_const.update i (Tail.old_continuous.comp s.continuous)).subtype_mk _
  · exact r.continuous.comp (Tail.collapse_continuous.comp
      ((continuous_apply i).comp continuous_subtypeVal))
  · intro q
    change r (Tail.collapse (update x i (Tail.old (s q)) i)) = q
    rw [update_self]
    exact hr q

/-- For countably repeated factors, every space homeomorphic to a listed factor
is a retract of each nonempty open subspace. -/
theorem retract_open_repeated {Q : Type*} [TopologicalSpace Q] (i : ι) (e : Q ≃ₜ A i)
    {U : Set (∀ p : ι × ℕ, Tail (m p.1))} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ (s : C(Q, U)) (r : C(U, Q)), LeftInverse r s := by
  apply retract_open (A := fun p : ι × ℕ ↦ A p.1) (fun p ↦ m p.1) _ hU hne
  have hinj : Injective (fun n : ℕ ↦ (i, n)) :=
    fun _ _ h ↦ congrArg Prod.snd h
  apply (infinite_range_of_injective hinj).mono
  rintro _ ⟨n, rfl⟩
  exact ⟨e.toContinuousMap, e.symm.toContinuousMap, e.symm_apply_apply⟩

/-- A Sierpiński coordinate in the original family rules out a homeomorphism even
after both families are repeated countably often. -/
theorem no_homeomorph_repeated (i : ι) (e : Fin 2 ≃o A i) :
    IsEmpty ((∀ p : ι × ℕ, Tail (m p.1)) ≃ₜ (∀ p : ι × ℕ, A p.1)) := by
  apply no_homeomorph (A := fun p : ι × ℕ ↦ A p.1) (fun p : ι × ℕ ↦ m p.1) (i, 0)
    (e.isMin_apply.mpr isMin_bot) (b := e ⊤)
  · intro x
    obtain ⟨x, rfl⟩ := e.surjective x
    exact e.monotone le_top
  · apply (apply_covBy_apply_iff e).mpr
    apply Fin.covBy_iff.mpr
    change (0 : ℕ) ⋖ 1
    exact ⟨by decide, fun {_} h h' ↦ by omega⟩

end TopologyByExample.FinitePoset.Babel
