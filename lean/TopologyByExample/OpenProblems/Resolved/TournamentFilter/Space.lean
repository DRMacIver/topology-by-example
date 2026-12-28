/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TournamentFilter.Supports

/-!
# Two isolated arms attached to a pointed space

Attach the two filters at the distinguished point of a space. Normality passes
to the result. In any weaker linear order, every neighbourhood of the attachment
point must meet an arm on the right.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TournamentFilter

/-- Two discrete arms over a space with a distinguished point. -/
inductive X (I : Type) where
  | base (i : I)
  | low (y : Y)
  | high (b : B)

open X

variable {I : Type} [TopologicalSpace I] [Zero I]

instance : TopologicalSpace (X I) where
  IsOpen W := IsOpen (base ⁻¹' W) ∧
    (base 0 ∈ W → (∀ᶠ y in U, low y ∈ W) ∧ (∀ᶠ b in V, high b ∈ W))
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ ⟨univ_mem, univ_mem⟩⟩
  isOpen_inter W Z hw hz :=
    ⟨hw.1.inter hz.1, fun h ↦ ⟨(hw.2 h.1).1.and (hz.2 h.2).1, (hw.2 h.1).2.and (hz.2 h.2).2⟩⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun W hw ↦ (hs W hw).1
    rintro ⟨W, hw, hp⟩
    obtain ⟨hu, hv⟩ := (hs W hw).2 hp
    exact ⟨hu.mono fun _ h ↦ mem_sUnion_of_mem h hw, hv.mono fun _ h ↦ mem_sUnion_of_mem h hw⟩

theorem open_iff {W : Set (X I)} : IsOpen W ↔ IsOpen (base ⁻¹' W) ∧
    (base 0 ∈ W → (∀ᶠ y in U, low y ∈ W) ∧ (∀ᶠ b in V, high b ∈ W)) := Iff.rfl

theorem continuous_base : Continuous (base : I → X I) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h).1

theorem open_low (y : Y) : IsOpen ({low y} : Set (X I)) := by
  rw [open_iff]
  simp [preimage]

theorem open_high (b : B) : IsOpen ({high b} : Set (X I)) := by
  rw [open_iff]
  simp [preimage]

theorem closed_countable {A : Set (X I)} (ha : A.Countable) (hb : IsClosed (base ⁻¹' A)) :
    IsClosed A := by
  apply isOpen_compl_iff.mp
  refine open_iff.mpr ⟨hb.isOpen_compl, fun _ ↦
    ⟨avoid (ha.preimage (f := low) (fun _ _ h ↦ low.inj h)), ?_⟩⟩
  let C := high ⁻¹' A
  have hc : #C ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr (ha.preimage (fun _ _ h ↦ high.inj h))
  obtain ⟨l, hl⟩ := bound (hc.trans (aleph0_le_mk Y)) (fun b : C ↦ level b.val)
  filter_upwards [higher l] with b h ha
  exact h.not_ge (hl ⟨b, ha⟩).le

instance [T1Space I] : T1Space (X I) where
  t1 x := closed_countable (countable_singleton x)
    ((finite_singleton x).preimage (f := base) (fun _ _ _ _ h ↦ base.inj h)).isClosed

/-- Project both isolated arms to the point of attachment. -/
def retract : X I → I
  | base i => i
  | _ => 0

private theorem enlarge {S : Set (X I)} {W : Set I} (hw : IsOpen W) (hs : base ⁻¹' S ⊆ W) :
    IsOpen (retract ⁻¹' W ∪ S) := by
  refine open_iff.mpr ⟨?_, fun h ↦ ?_⟩
  · change IsOpen (W ∪ base ⁻¹' S)
    rwa [union_eq_self_of_subset_right hs]
  have h0 : (0 : I) ∈ W := h.elim id fun h ↦ hs (show 0 ∈ base ⁻¹' S from h)
  exact ⟨Eventually.of_forall fun _ ↦ Or.inl h0, Eventually.of_forall fun _ ↦ Or.inl h0⟩

instance [NormalSpace I] : NormalSpace (X I) where
  normal S T hs ht hd := by
    obtain ⟨W, Z, hw, hz, hsw, htz, hwz⟩ :=
      normal_separation (hs.preimage continuous_base) (ht.preimage continuous_base)
        (hd.preimage base)
    refine ⟨(retract ⁻¹' W ∪ S) \ T, (retract ⁻¹' Z ∪ T) \ S,
      (enlarge hw hsw).sdiff ht, (enlarge hz htz).sdiff hs,
      fun x hx ↦ ⟨Or.inr hx, fun h ↦ disjoint_left.mp hd hx h⟩,
      fun x hx ↦ ⟨Or.inr hx, fun h ↦ disjoint_left.mp hd h hx⟩, disjoint_left.mpr ?_⟩
    exact fun _ h k ↦ disjoint_left.mp hwz (h.1.resolve_right k.2) (k.1.resolve_right h.2)

/-- An open set cannot put both arms strictly below the attachment point in a
linear order with open final rays. -/
theorem no_upper_bound [LinearOrder (X I)] (hr : ∀ x : X I, IsOpen (Ioi x))
    {W : Set (X I)} (hw : IsOpen W) (hp : base 0 ∈ W)
    (hl : ∀ y, low y ∈ W → low y < (base 0 : X I))
    (hh : ∀ b, high b ∈ W → high b < (base 0 : X I)) : False := by
  obtain ⟨hu, hv⟩ := (open_iff.mp hw).2 hp
  exact incompatible low high (base 0 : X I) (hu.mono hl) (hv.mono hh)
    (fun x h ↦ ((open_iff.mp (hr x)).2 h).1) (fun x h ↦ ((open_iff.mp (hr x)).2 h).2)

end TopologyByExample.OpenProblems.Resolved.TournamentFilter
