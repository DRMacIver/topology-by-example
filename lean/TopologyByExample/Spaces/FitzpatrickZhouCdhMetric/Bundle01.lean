/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.Spaces.OmegaOne

/-!
# `TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Bundle01`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Scale
section _Consolidated_001

/-!
# A tail-invariant uncountable λ-set

We take all finite modifications of a strictly eventually increasing family of length ω₁.
Every countable subset of this space is relatively Gδ.

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace


namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

/-- An element of the Baire space of sequences of natural numbers. -/
abbrev Seq := ℕ → ℕ

/-- A countable set of sequences has a common strict eventual upper bound. -/
theorem exists_bound (s : Set Seq) (hs : s.Countable) :
    ∃ b : Seq, ∀ x ∈ s, ∀ᶠ n in atTop, x n < b n := by
  rcases s.eq_empty_or_nonempty with rfl | h
  · exact ⟨0, by simp⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range h
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup (fun i ↦ f i n) + 1, ?_⟩
  rintro _ ⟨i, rfl⟩
  filter_upwards [eventually_ge_atTop i] with n hn
  exact Nat.lt_succ_of_le (Finset.le_sup (f := fun i ↦ f i n) (by simpa using hn))

/-- The diagonal bound used at a single countable ordinal stage. -/
def step (a : OmegaOne) (prev : ∀ i, i < a → Seq) : Seq :=
  (exists_bound (range fun i : Iio a ↦ prev i i.property)
    (by have := (OmegaOne.countable_Iio a).to_subtype; exact countable_range _)).choose

/-- A strictly eventually increasing sequence of length ω₁. -/
def scale : OmegaOne → Seq := wellFounded_lt.fix step

private theorem scale_lt {a b : OmegaOne} (h : a < b) :
    ∀ᶠ n in atTop, scale a n < scale b n := by
  have hi : scale b = step b (fun i _ ↦ scale i) := WellFounded.fix_eq _ _ _
  rw [hi]
  have := (OmegaOne.countable_Iio b).to_subtype
  exact (exists_bound _ (countable_range _)).choose_spec _ ⟨⟨a, h⟩, rfl⟩

/-- The space of all finite modifications of members of the scale. -/
def Carrier : Set Seq := {x | ∃ i, x =ᶠ[atTop] scale i}

/-- The eventual-equality class of a sequence, in the ambient space. -/
def tailClass (a : Seq) : Set Seq := {x | x =ᶠ[atTop] a}

/-- Each eventual-equality class is countable. -/
theorem countable_tailClass (a : Seq) : (tailClass a).Countable := by
  let patch (n : ℕ) (p : Fin n → ℕ) (i : ℕ) := if h : i < n then p ⟨i, h⟩ else a i
  refine (countable_iUnion (fun n ↦ countable_range (patch n))).mono ?_
  intro x hx
  obtain ⟨n, hn⟩ := eventually_atTop.1 hx
  refine mem_iUnion.2 ⟨n, fun i ↦ x i, funext fun i ↦ ?_⟩
  by_cases hi : i < n
  · simp [patch, hi]
  · simp [patch, hi, hn i (le_of_not_gt hi)]

/-- Membership of the constructed space is preserved by eventual equality. -/
theorem mem_carrier_of_eventuallyEq {x y : Seq} (hy : y ∈ Carrier) (h : x =ᶠ[atTop] y) :
    x ∈ Carrier := by
  obtain ⟨i, hi⟩ := hy
  exact ⟨i, h.trans hi⟩

private def index (x : Carrier) : OmegaOne := x.property.choose

private theorem index_spec (x : Carrier) : x.val =ᶠ[atTop] scale (index x) :=
  x.property.choose_spec

private theorem scale_injective : Function.Injective scale := by
  intro a b h
  rcases lt_trichotomy a b with hab | he | hba
  · obtain ⟨n, hn⟩ := (scale_lt hab).exists
    simp [h] at hn
  · exact he
  · obtain ⟨n, hn⟩ := (scale_lt hba).exists
    simp [h] at hn

/-- The constructed space is uncountable. -/
theorem uncountable_carrier : Uncountable Carrier :=
  (show Function.Injective (fun i ↦ (⟨scale i, i, .rfl⟩ : Carrier)) from
    fun _ _ h ↦ scale_injective (congrArg Subtype.val h)).uncountable

private theorem low_gdelta (b : OmegaOne) : IsGδ {x : Carrier | index x < b} := by
  let U (k : ℕ) : Set Carrier := ⋃ n ≥ k, {x | x.val n < scale b n}
  have hopen (k : ℕ) : IsOpen (U k) := by
    refine isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ ?_
    exact (isOpen_discrete (Iio (scale b n))).preimage
      ((continuous_apply (A := fun _ : ℕ ↦ ℕ) n).comp continuous_subtypeVal)
  suffices {x : Carrier | index x < b} = ⋂ k, U k by
    rw [this]
    exact .iInter_of_isOpen hopen
  ext x
  simp only [mem_ofPred_eq, mem_iInter, U, mem_iUnion, exists_prop]
  constructor
  · intro hx k
    obtain ⟨n, hkn, he, hlt⟩ := ((eventually_ge_atTop k).and
      ((index_spec x).and (scale_lt hx))).exists
    exact ⟨n, hkn, he ▸ hlt⟩
  · intro hx
    by_contra! h
    have hle : ∀ᶠ n in atTop, scale b n ≤ scale (index x) n := by
      rcases h.eq_or_lt with h | h
      · simp [h]
      · exact (scale_lt h).mono fun _ hn ↦ hn.le
    obtain ⟨k, hk⟩ := eventually_atTop.1 (hle.and (index_spec x))
    obtain ⟨n, hn, hl⟩ := hx k
    obtain ⟨h1, h2⟩ := hk n hn
    exact (h2 ▸ hl).not_ge h1

/-- Every countable subset of the constructed space is relatively Gδ. -/
theorem isGdelta_countable {A : Set Carrier} (hA : A.Countable) : IsGδ A := by
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hA.image index)
  obtain ⟨b, hcb⟩ := exists_gt c
  let L : Set Carrier := {x | index x < b}
  have hAL : A ⊆ L := fun _ hx ↦ (hc (mem_image_of_mem _ hx)).trans_lt hcb
  have hL : L.Countable := by
    refine (((OmegaOne.countable_Iio b).biUnion (fun i _ ↦ countable_tailClass (scale i))).preimage
      Subtype.val_injective).mono ?_
    intro x hx
    exact mem_iUnion.2 ⟨index x, mem_iUnion.2 ⟨hx, index_spec x⟩⟩
  have hcut : IsGδ (⋂ x ∈ L \ A, ({x}ᶜ : Set Carrier)) :=
    .biInter_of_isOpen (hL.mono sdiff_subset) fun _ _ ↦ isClosed_singleton.isOpen_compl
  have he : A = L ∩ ⋂ x ∈ L \ A, ({x}ᶜ : Set Carrier) := by
    ext x
    simp only [mem_inter_iff, mem_iInter, Set.mem_sdiff, mem_compl_iff, mem_singleton_iff]
    grind [Subset]
  rw [he]
  exact (low_gdelta b).inter hcut

end TopologyByExample.OpenProblems.Solutions.TbeOp1778

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Moves
section _Consolidated_002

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

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.FitzpatrickZhouCdhMetric.Fusion
section _Consolidated_003

/-!
# Matching two countable dense subsets

Closed subsets on both sides of a finite stage are fixed by every later homeomorphism.
The next change occurs in a window small in both the domain and range coordinates.

The Lean proof in this file was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and
checked by Claude agents and by Lean; it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1778

private structure Stage (H D E : Set Carrier) where
  e : Carrier ≃ₜ Carrier
  left : Set Carrier
  right : Set Carrier
  closedL : IsClosed left
  closedR : IsClosed right
  paired (x) : e x ∈ right ↔ x ∈ left
  orbit_ok (x) : e x ∈ H ↔ x ∈ H
  color (x) : x ∈ left → x ∈ H → (x ∈ D ↔ e x ∈ E)

private structure Extends {H D E : Set Carrier} (n : ℕ) (s t : Stage H D E) : Prop where
  left : s.left ⊆ t.left
  right : s.right ⊆ t.right
  fixed : EqOn t.e s.e s.left
  invFixed : EqOn t.e.symm s.e.symm s.right
  close (x : Carrier) (i : ℕ) : i < n → (t.e x).val i = (s.e x).val i
  invClose (x : Carrier) (i : ℕ) : i < n → (t.e.symm x).val i = (s.e.symm x).val i

variable {H D E : Set Carrier}

private theorem Extends.refl (n : ℕ) (s : Stage H D E) : Extends n s s :=
  ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl, fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩

private theorem Extends.trans {n : ℕ} {s t u : Stage H D E}
    (a : Extends n s t) (b : Extends n t u) : Extends n s u where
  left := a.left.trans b.left
  right := a.right.trans b.right
  fixed _ hx := (b.fixed (a.left hx)).trans (a.fixed hx)
  invFixed _ hx := (b.invFixed (a.right hx)).trans (a.invFixed hx)
  close x i hi := (b.close x i hi).trans (a.close x i hi)
  invClose x i hi := (b.invClose x i hi).trans (a.invClose x i hi)

private def Stage.flip (s : Stage H D E) : Stage H E D where
  e := s.e.symm
  left := s.right
  right := s.left
  closedL := s.closedR
  closedR := s.closedL
  paired y := by simpa using (s.paired (s.e.symm y)).symm
  orbit_ok y := by simpa using (s.orbit_ok (s.e.symm y)).symm
  color y hy hh := by
    have h := s.color (s.e.symm y) ((s.paired _).mp (by simpa using hy))
      ((s.orbit_ok _).mp (by simpa using hh))
    simpa using h.symm

private theorem Extends.flip {n : ℕ} {s t : Stage H D E} (a : Extends n s t) :
    Extends n s.flip t.flip := ⟨a.right, a.left, a.invFixed, a.fixed, a.invClose, a.close⟩

private theorem moves_inside {f : Carrier ≃ₜ Carrier} {W : Set Carrier}
    (hf : EqOn f id Wᶜ) {x : Carrier} (hx : x ∈ W) : f x ∈ W := by
  by_contra hn
  have he : f (f x) = f x := hf hn
  exact hn ((f.injective he).symm ▸ hx)

private theorem move_step (s : Stage H D E) (hs : Saturated H) (hEH : E ⊆ H)
    (hE : Dense E) (hcE : Dense (H \ E)) (x : Carrier) (hx : x ∈ H) (n : ℕ) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left := by
  classical
  by_cases hp : x ∈ s.left
  · exact ⟨s, .refl n s, hp⟩
  let a := s.e x
  let U := s.rightᶜ ∩ window a n ∩ (s.e.symm ⁻¹' window x n)
  have hu : IsOpen U :=
    (s.closedR.isOpen_compl.inter (isOpen_window _ _)).inter
      ((isOpen_window _ _).preimage s.e.symm.continuous)
  have hau : a ∈ U := by
    refine ⟨⟨fun h ↦ hp ((s.paired x).1 h), fun _ _ ↦ rfl⟩, ?_⟩
    change s.e.symm (s.e x) ∈ window x n
    simp only [Homeomorph.symm_apply_apply]
    exact fun _ _ ↦ rfl
  obtain ⟨k, hk⟩ := exists_window hu hau
  let W := window a k
  have haW : a ∈ W := fun _ _ ↦ rfl
  obtain ⟨b, hb, hbH, hcolor⟩ : ∃ b ∈ W, b ∈ H ∧ (x ∈ D ↔ b ∈ E) := by
    by_cases hd : x ∈ D
    · obtain ⟨b, hw, he⟩ := hE.inter_open_nonempty W (isOpen_window _ _) ⟨a, haW⟩
      exact ⟨b, hw, hEH he, iff_of_true hd he⟩
    · obtain ⟨b, hw, hh, he⟩ := hcE.inter_open_nonempty W (isOpen_window _ _) ⟨a, haW⟩
      exact ⟨b, hw, hh, iff_of_false hd he⟩
  let m := move a b
  have hm : EqOn m id Wᶜ := fun _ h ↦ move_fixed hb h
  have him : EqOn m.symm id Wᶜ := by
    intro z hz
    exact m.symm_apply_eq.mpr (hm hz).symm
  have fixedR {z : Carrier} (hz : z ∈ s.right) : m z = z :=
    hm (fun h ↦ (hk h).1.1 hz)
  have imR {z : Carrier} (hz : z ∈ s.right) : m.symm z = z :=
    him (fun h ↦ (hk h).1.1 hz)
  have pairedR (z : Carrier) : m z ∈ s.right ↔ z ∈ s.right := by
    refine ⟨fun h ↦ ?_, fun h ↦ (fixedR h).symm ▸ h⟩
    rwa [← imR h, Homeomorph.symm_apply_apply] at h
  let g := s.e.trans m
  have hg (z : Carrier) : g z ∈ H ↔ z ∈ H :=
    (move_mem_iff hs ((s.orbit_ok _).2 hx) hbH _).trans (s.orbit_ok z)
  have hxb : g x = b := move_self a b
  let t : Stage H D E := {
    e := g
    left := insert x s.left
    right := insert b s.right
    closedL := isClosed_singleton.union s.closedL
    closedR := isClosed_singleton.union s.closedR
    paired := fun z ↦ by
      simp only [mem_insert_iff, ← hxb, EmbeddingLike.apply_eq_iff_eq]
      exact or_congr Iff.rfl ((pairedR _).trans (s.paired z))
    orbit_ok := hg
    color := fun z hz hh ↦ by
      rcases hz with rfl | hz
      · simpa only [hxb] using hcolor
      · change z ∈ D ↔ m (s.e z) ∈ E
        rw [fixedR ((s.paired _).2 hz)]
        exact s.color z hz hh }
  refine ⟨t, ⟨subset_insert _ _, subset_insert _ _, fun z hz ↦ fixedR ((s.paired _).2 hz),
    fun z hz ↦ congrArg s.e.symm (imR hz), ?_, ?_⟩, mem_insert _ _⟩
  · intro z i hi
    change (m (s.e z)).val i = (s.e z).val i
    by_cases hz : s.e z ∈ W
    · exact ((hk (moves_inside hm hz)).1.2 i hi).trans ((hk hz).1.2 i hi).symm
    · rw [show m (s.e z) = s.e z from hm hz]
  · intro z i hi
    change (s.e.symm (m.symm z)).val i = (s.e.symm z).val i
    by_cases hz : z ∈ W
    · exact ((hk (moves_inside him hz)).2 i hi).trans ((hk hz).2 i hi).symm
    · rw [show m.symm z = z from him hz]

private theorem freeze (s : Stage H D E) (n : ℕ) (K : Set Carrier)
    (hc : IsClosed K) (hd : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  let t : Stage H D E := {
    e := s.e
    left := s.left ∪ K ∪ s.e ⁻¹' K
    right := s.right ∪ s.e.symm ⁻¹' K ∪ K
    closedL := (s.closedL.union hc).union (hc.preimage s.e.continuous)
    closedR := (s.closedR.union (hc.preimage s.e.symm.continuous)).union hc
    paired := fun x ↦ by simp [s.paired]
    orbit_ok := s.orbit_ok
    color := fun x hx hh ↦ by
      rcases hx with (h | h) | h
      · exact s.color x h hh
      · exact (Set.disjoint_left.mp hd h hh).elim
      · exact (Set.disjoint_left.mp hd h ((s.orbit_ok _).2 hh)).elim }
  exact ⟨t, ⟨fun _ h ↦ Or.inl (Or.inl h), fun _ h ↦ Or.inl (Or.inl h), fun _ _ ↦ rfl,
    fun _ _ ↦ rfl, fun _ _ _ ↦ rfl, fun _ _ _ ↦ rfl⟩,
    fun _ h ↦ Or.inl (Or.inr h), fun _ h ↦ Or.inr h⟩

private theorem advance (s : Stage H D E) (hs : Saturated H)
    (hD : Dense D) (hE : Dense E) (hdH : D ⊆ H) (heH : E ⊆ H)
    (hcD : Dense (H \ D)) (hcE : Dense (H \ E)) (x : Carrier) (hx : x ∈ H) (n : ℕ)
    (K : Set Carrier) (hc : IsClosed K) (hk : Disjoint K H) :
    ∃ t : Stage H D E, Extends n s t ∧ x ∈ t.left ∧ x ∈ t.right ∧ K ⊆ t.left ∧ K ⊆ t.right := by
  obtain ⟨u, hsu, hxu⟩ := move_step s hs heH hE hcE x hx n
  obtain ⟨v, huv, hxv⟩ := move_step u.flip hs hdH hD hcD x hx n
  obtain ⟨t, hvt, hkl, hkr⟩ := freeze v.flip n K hc hk
  exact ⟨t, (hsu.trans huv.flip).trans hvt, hvt.left (huv.right hxu), hvt.right hxv, hkl, hkr⟩

private theorem limit_map (e : ℕ → Carrier → Carrier) (K : ℕ → Set Carrier)
    (hcont : ∀ n, Continuous (e n)) (hm : Monotone K) (hc : ∀ x, ∃ n, x ∈ K n)
    (hfix : ∀ n, EqOn (e (n + 1)) (e n) (K n))
    (hcoord : ∀ n x i, i < n → (e (n + 1) x).val i = (e n x).val i) :
    ∃ f : Carrier → Carrier, Continuous f ∧ ∀ n, EqOn f (e n) (K n) := by
  choose k hk using hc
  let f (x : Carrier) := e (k x) x
  have stable {n m : ℕ} (hn : n ≤ m) {x : Carrier} (hx : x ∈ K n) : e m x = e n x := by
    induction m, hn using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (hfix m (hm h hx)).trans ih
  have fixed (n : ℕ) : EqOn f (e n) (K n) := by
    intro x hx
    exact (stable (le_max_left (k x) n) (hk x)).symm.trans (stable (le_max_right (k x) n) hx)
  have stableCoord (i : ℕ) {m : ℕ} (hm : i + 1 ≤ m) (x : Carrier) :
      (e m x).val i = (e (i + 1) x).val i := by
    induction m, hm using Nat.le_induction with
    | base => rfl
    | succ m h ih => exact (hcoord m x i (by omega)).trans ih
  refine ⟨f, continuous_induced_rng.2 (continuous_pi fun i ↦ ?_), fixed⟩
  have he (x : Carrier) : (f x).val i = (e (i + 1) x).val i := by
    let m := max (k x) (i + 1)
    rw [fixed m (hm (le_max_left _ _) (hk x))]
    exact stableCoord i (le_max_right _ _) x
  exact ((continuous_apply (A := fun _ : ℕ ↦ ℕ) i).comp
    (continuous_subtypeVal.comp (hcont (i + 1)))).congr (fun x ↦ (he x).symm)

/-- Two countable dense subsets of the constructed λ-set are carried onto one another. -/
theorem match_dense (hD : Dense D) (hcD : D.Countable) (hE : Dense E) (hcE : E.Countable) :
    ∃ h : Carrier ≃ₜ Carrier, h '' D = E := by
  classical
  have := uncountable_carrier
  obtain ⟨H, hcount, hs, hsub, hrem⟩ := exists_saturated (hcD.union hcE)
  have hdH : D ⊆ H := subset_union_left.trans hsub
  have heH : E ⊆ H := subset_union_right.trans hsub
  have h0 : Dense (H \ D) := hrem.mono (sdiff_subset_sdiff_right subset_union_left)
  have h1 : Dense (H \ E) := hrem.mono (sdiff_subset_sdiff_right subset_union_right)
  have := hcount.to_subtype
  have := (hD.nonempty.mono hdH).to_subtype
  obtain ⟨p, hp⟩ := exists_surjective_nat H
  obtain ⟨U, hU, hHU⟩ := (isGdelta_countable hcount).eq_iInter_nat
  let K (n : ℕ) := (U n)ᶜ
  have hdis (n : ℕ) : Disjoint (K n) H := by
    apply Set.disjoint_left.mpr
    intro x hx h
    exact hx (mem_iInter.1 (hHU ▸ h) n)
  let init : Stage H D E := {
    e := Homeomorph.refl _
    left := ∅
    right := ∅
    closedL := isClosed_empty
    closedR := isClosed_empty
    paired := fun _ ↦ Iff.rfl
    orbit_ok := fun _ ↦ Iff.rfl
    color := fun _ h ↦ h.elim }
  have step (n : ℕ) (s : Stage H D E) :=
    advance s hs hD hE hdH heH h0 h1 (p n).val (p n).property n (K n)
      (hU n).isClosed_compl (hdis n)
  let s : ℕ → Stage H D E := Nat.rec init fun n t ↦ (step n t).choose
  have hn (n : ℕ) := (step n (s n)).choose_spec
  have ext (n : ℕ) : Extends n (s n) (s (n + 1)) := (hn n).1
  have hmL := monotone_nat_of_le_succ (fun n ↦ (ext n).left)
  have hmR := monotone_nat_of_le_succ (fun n ↦ (ext n).right)
  have cover (x : Carrier) : ∃ n, x ∈ (s n).left ∧ x ∈ (s n).right := by
    by_cases h : x ∈ H
    · obtain ⟨n, he⟩ := hp ⟨x, h⟩
      have hx : (p n).val = x := congrArg Subtype.val he
      exact ⟨n + 1, hx ▸ (hn n).2.1, hx ▸ (hn n).2.2.1⟩
    · rw [hHU, mem_iInter] at h
      push Not at h
      obtain ⟨n, h⟩ := h
      exact ⟨n + 1, (hn n).2.2.2.1 h, (hn n).2.2.2.2 h⟩
  obtain ⟨f, hf, hfix⟩ := limit_map (fun n ↦ (s n).e) _ (fun n ↦ (s n).e.continuous)
    hmL (fun x ↦ (cover x).imp fun _ h ↦ h.1) (fun n ↦ (ext n).fixed) (fun n ↦ (ext n).close)
  obtain ⟨g, hg, hgfix⟩ := limit_map (fun n ↦ (s n).e.symm) _ (fun n ↦ (s n).e.symm.continuous)
    hmR (fun x ↦ (cover x).imp fun _ h ↦ h.2) (fun n ↦ (ext n).invFixed)
    (fun n ↦ (ext n).invClose)
  let h : Carrier ≃ₜ Carrier := {
    toFun := f
    invFun := g
    left_inv := fun x ↦ by
      obtain ⟨n, hx, _⟩ := cover x
      rw [hfix n hx, hgfix n ((s n).paired x |>.2 hx), Homeomorph.symm_apply_apply]
    right_inv := fun y ↦ by
      obtain ⟨n, _, hy⟩ := cover y
      have hx : (s n).e.symm y ∈ (s n).left := ((s n).paired _).1 (by simpa using hy)
      rw [hgfix n hy, hfix n hx, Homeomorph.apply_symm_apply]
    continuous_toFun := hf
    continuous_invFun := hg }
  refine ⟨h, h.image_eq_preimage_symm _ ▸ ?_⟩
  ext y
  obtain ⟨n, _, hy⟩ := cover y
  change g y ∈ D ↔ y ∈ E
  rw [hgfix n hy]
  by_cases hH : y ∈ H
  · have hp := (s n).color ((s n).e.symm y) (((s n).paired _).1 (by simpa using hy))
      (((s n).orbit_ok _).1 (by simpa using hH))
    simpa using hp
  · refine iff_of_false (fun hx ↦ hH ?_) (fun he ↦ hH (heH he))
    simpa using ((s n).orbit_ok _).2 (hdH hx)

end TopologyByExample.OpenProblems.Solutions.TbeOp1778

end

end _Consolidated_003
