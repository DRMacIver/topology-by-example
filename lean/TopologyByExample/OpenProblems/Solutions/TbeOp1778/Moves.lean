/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.Solutions.TbeOp1778.Scale

/-!
# Local homeomorphisms of a tail-invariant λ-set

A coordinate swap along a branch of Baire space moves its distinguished point and changes
only finitely many coordinates of every other point.

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace PiNat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

/-- A basic neighbourhood given by an initial string of coordinates. -/
def window (a : Carrier) (n : ℕ) : Set Carrier := Subtype.val ⁻¹' cylinder a.val n

/-- Windows are open in the subspace topology. -/
theorem isOpen_window (a : Carrier) (n : ℕ) : IsOpen (window a n) :=
  (isOpen_cylinder _ _ _).preimage continuous_subtypeVal

/-- Every relatively open neighbourhood contains a window with the specified center. -/
theorem exists_window {U : Set Carrier} (ho : IsOpen U) {a : Carrier} (ha : a ∈ U) :
    ∃ n, window a n ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.1 ho
  obtain ⟨_, ⟨x, n, rfl⟩, hx, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open ha hv
  exact ⟨n, preimage_mono ((mem_cylinder_iff_eq.mp hx).le.trans hsub)⟩

/-- The eventual-equality class of a point, inside the constructed space. -/
def orbit (a : Carrier) : Set Carrier := Subtype.val ⁻¹' tailClass a.val

/-- Every orbit is countable. -/
theorem countable_orbit (a : Carrier) : (orbit a).Countable :=
  (countable_tailClass a.val).preimage Subtype.val_injective

/-- Every orbit meets every nonempty open set. -/
theorem dense_orbit (a : Carrier) : Dense (orbit a) := by
  rw [dense_iff_inter_open]
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  obtain ⟨n, hn⟩ := exists_window hU hx
  let y (i : ℕ) := if i < n then x.val i else a.val i
  have he : y =ᶠ[atTop] a.val := by
    filter_upwards [eventually_ge_atTop n] with i hi
    simp [y, hi.not_gt]
  let z : Carrier := ⟨y, mem_carrier_of_eventuallyEq a.property he⟩
  exact ⟨z, hn (fun i hi ↦ by simp [z, y, hi]), he⟩

/-- A set closed under finite changes of coordinates. -/
def Saturated (S : Set Carrier) : Prop := ∀ a ∈ S, orbit a ⊆ S

/-- Countably many specified points lie in a countable saturated set, whose remaining points
are dense even after all specified points are removed. -/
theorem exists_saturated {D : Set Carrier} (hc : D.Countable) :
    ∃ H : Set Carrier, H.Countable ∧ Saturated H ∧ D ⊆ H ∧ Dense (H \ D) := by
  let A : Set Carrier := ⋃ d ∈ D, orbit d
  have hA : A.Countable := hc.biUnion (fun d _ ↦ countable_orbit d)
  have := uncountable_carrier
  obtain ⟨b, hb⟩ : ∃ b, b ∉ A := by
    by_contra! hall
    exact not_countable ((hA.mono (fun x _ ↦ hall x) : (univ : Set Carrier).Countable)
      |> countable_univ_iff.mp)
  have hd : D ⊆ A := fun d hd ↦ mem_iUnion.2 ⟨d, mem_iUnion.2 ⟨hd, EventuallyEq.rfl⟩⟩
  refine ⟨A ∪ orbit b, hA.union (countable_orbit b), ?_, hd.trans subset_union_left, ?_⟩
  · rintro x (hx | hx) z hz
    · obtain ⟨d, hd', hxd⟩ := mem_iUnion₂.1 hx
      exact Or.inl (mem_iUnion₂.2 ⟨d, hd', hz.trans hxd⟩)
    · exact Or.inr (hz.trans hx)
  · refine (dense_orbit b).mono (fun x hx ↦ ⟨Or.inr hx, fun h ↦ hb ?_⟩)
    exact mem_iUnion₂.2 ⟨x, h, hx.symm⟩

/-- Exchange successive digits only as long as the input follows the distinguished branch. -/
def shift (a b x : Seq) (i : ℕ) : ℕ :=
  if ∀ j < i, x j = a j then Equiv.swap (a i) (b i) (x i) else x i

private theorem shift_prefix (a b x : Seq) (n : ℕ) :
    (∀ i < n, shift a b x i = b i) ↔ ∀ i < n, x i = a i := by
  induction n with
  | zero => simp
  | succ n ih =>
    simp only [Nat.forall_lt_succ_right, ih]
    constructor
    · rintro ⟨h, hn⟩
      refine ⟨h, ?_⟩
      rw [shift, ite_eq_left h, Equiv.swap_apply_eq_iff, Equiv.swap_apply_right] at hn
      exact hn
    · rintro ⟨h, hn⟩
      exact ⟨h, by rw [shift, ite_eq_left h, hn, Equiv.swap_apply_left]⟩

/-- Reversing the distinguished branches undoes the coordinate map. -/
theorem shift_inv (a b x : Seq) : shift b a (shift a b x) = x := by
  funext i
  by_cases h : ∀ j < i, x j = a j
  · rw [shift, ite_eq_left ((shift_prefix a b x i).2 h), shift, ite_eq_left h,
      Equiv.swap_comm (b i) (a i), Equiv.swap_apply_self]
  · rw [shift, ite_eq_right (fun z ↦ h ((shift_prefix a b x i).1 z)), shift, ite_eq_right h]

/-- Each coordinate of the branch map depends on a finite initial string. -/
theorem shift_continuous (a b : Seq) : Continuous (shift a b) := by
  apply continuous_pi
  intro n
  rw [continuous_iff_continuousAt]
  intro x
  apply ContinuousAt.congr_of_eventuallyEq (f := fun _ : Seq ↦ shift a b x n) continuousAt_const
  filter_upwards [(isOpen_cylinder (fun _ ↦ ℕ) x (n + 1)).mem_nhds (self_mem_cylinder _ _)]
    with y hy
  have he : (∀ i < n, y i = a i) ↔ ∀ i < n, x i = a i := by
    apply forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
    rw [hy i (by omega)]
  simp only [shift, he, hy n (by omega)]

private theorem shift_tail {a b x : Seq} (h : x ≠ a) : shift a b x =ᶠ[atTop] x := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp h
  filter_upwards [eventually_gt_atTop j] with i hi
  rw [shift, ite_eq_right (fun z ↦ hj (z j hi))]

/-- A branch swap with both distinguished points in the space keeps every point in it. -/
theorem shift_mem (a b x : Carrier) : shift a.val b.val x.val ∈ Carrier := by
  rcases eq_or_ne x a with rfl | h
  · have he : shift x.val b.val x.val = b.val := funext fun i ↦ by simp [shift]
    rw [he]
    exact b.property
  · exact mem_carrier_of_eventuallyEq x.property (shift_tail (Subtype.val_injective.ne h))

/-- The branch swap on the subspace. -/
def move (a b : Carrier) : Carrier ≃ₜ Carrier where
  toFun x := ⟨shift a.val b.val x.val, shift_mem a b x⟩
  invFun x := ⟨shift b.val a.val x.val, shift_mem b a x⟩
  left_inv x := Subtype.ext (shift_inv _ _ x.val)
  right_inv x := Subtype.ext (shift_inv _ _ x.val)
  continuous_toFun := ((shift_continuous _ _).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := ((shift_continuous _ _).comp continuous_subtypeVal).subtype_mk _

/-- The distinguished point is sent to the requested target. -/
theorem move_self (a b : Carrier) : move a b a = b := by
  ext n
  change shift a.val b.val a.val n = b.val n
  simp [shift]

/-- The inverse is the branch swap in the opposite direction. -/
theorem move_symm (a b : Carrier) : (move a b).symm = move b a := rfl

/-- A move between points of a saturated set preserves membership in that set. -/
theorem move_mem_iff {H : Set Carrier} (hs : Saturated H) {a b : Carrier}
    (ha : a ∈ H) (hb : b ∈ H) (x : Carrier) : move a b x ∈ H ↔ x ∈ H := by
  have forward {p q : Carrier} (hq : q ∈ H) {z : Carrier} (hz : z ∈ H) : move p q z ∈ H := by
    rcases eq_or_ne z p with rfl | hn
    · simpa [move_self] using hq
    · exact hs z hz (shift_tail (Subtype.val_injective.ne hn))
  refine ⟨fun hx ↦ ?_, fun hx ↦ forward hb hx⟩
  have hz : (move a b).symm (move a b x) ∈ H := forward ha hx
  simpa using hz

/-- When both distinguished points agree on a prefix, the move fixes the outside of its window. -/
theorem move_fixed {a b x : Carrier} {n : ℕ} (hb : b ∈ window a n) (hx : x ∉ window a n) :
    move a b x = x := by
  apply Subtype.ext
  funext i
  change shift a.val b.val x.val i = x.val i
  by_cases hi : i < n
  · simp [shift, hb i hi]
  · have hn : ¬ ∀ j < i, x.val j = a.val j :=
      fun h ↦ hx (fun j hj ↦ h j (hj.trans_le (le_of_not_gt hi)))
    simp [shift, hn]

end TopologyByExample.OpenProblems.Solutions.TbeOp1778
