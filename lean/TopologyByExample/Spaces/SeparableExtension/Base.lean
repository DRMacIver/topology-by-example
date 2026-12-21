/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SpecializationContractions

/-!
# A strongly connected extension preserving maps from separable spaces

Adjoin uncountably many discrete points above a chosen point. Requiring an
open set meeting the original space to contain almost all of the added points
makes the new space strongly connected. Maps from separable domains only
visit countably many added points, so they still lift to the finer topology
where the original space is a deformation retract.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SeparableExtension

/-- One discrete set of new points. The parameter selects one of two topologies. -/
inductive Point {X : Type} (o : X) (fine : Bool)
  /-- An original point. -/
  | old (x : X)
  /-- A new point above the basepoint. -/
  | extra (t : ℝ)

variable {X : Type} [TopologicalSpace X] {o : X} {fine : Bool}

open Point

/-- At the chosen point all the new points are required in either topology. -/
def Good (U : Set (Point o fine)) : Prop :=
  IsOpen (old ⁻¹' U) ∧ (old o ∈ U → ∀ t, extra t ∈ U) ∧
  (fine = false → ∀ x, old x ∈ U → (extra ⁻¹' Uᶜ).Countable)

instance : TopologicalSpace (Point o fine) where
  IsOpen := Good
  isOpen_univ := ⟨isOpen_univ, by simp, by simp⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun h t ↦ ⟨hu.2.1 h.1 t, hv.2.1 h.2 t⟩, fun e x hx ↦ by
      rw [compl_inter, preimage_union]
      exact (hu.2.2 e x hx.1).union (hv.2.2 e x hx.2)⟩
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s h ↦ (hs s h).1
    · rintro ⟨U, hu, h⟩ t
      exact mem_sUnion.mpr ⟨U, hu, (hs U hu).2.1 h t⟩
    · rintro e x ⟨U, hu, h⟩
      exact ((hs U hu).2.2 e x h).mono (preimage_mono (compl_subset_compl.mpr
        (subset_sUnion_of_mem hu)))

/-- The added points are isolated in either topology. -/
theorem open_extra (t : ℝ) : IsOpen ({extra t} : Set (Point o fine)) := by
  change Good _
  have he : old ⁻¹' ({extra t} : Set (Point o fine)) = ∅ := by ext; simp
  simp [Good, he]

private theorem above (t : ℝ) : (extra t : Point o fine) ⤳ old o :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ (show Good _ from h).2.1 hx t

/-- Any real-valued continuous map is constant on the dense set of added points. -/
theorem strong (o : X) : StronglyConnectedSpace (Point o false) := by
  constructor
  intro f
  have eq (p : Point o false) : f p = f (old o) := by
    cases p with
    | extra t => exact ((above t).map f.continuous).eq
    | old x =>
      by_contra h
      have ho : Good (f ⁻¹' {f (old o)}ᶜ) := isOpen_compl_singleton.preimage f.continuous
      have hc := ho.2.2 rfl x h
      have hall : (Set.univ : Set ℝ).Countable :=
        hc.mono fun t _ ↦ show ¬ f (extra t) ≠ f (old o) from not_not.mpr
          ((above t).map f.continuous).eq
      exact not_countable_univ hall
  exact fun p q ↦ (eq p).trans (eq q).symm

/-- Identity on the two underlying sets. -/
def forget (o : X) : Point o true ≃ Point o false where
  toFun
    | old x => old x
    | extra t => extra t
  invFun
    | old x => old x
    | extra t => extra t
  left_inv := by rintro (_ | _) <;> rfl
  right_inv := by rintro (_ | _) <;> rfl

/-- The finer space maps continuously into the strongly connected one. -/
theorem continuous_forget (o : X) : Continuous (forget o) := by
  refine continuous_def.mpr fun U hu ↦ ?_
  change Good U at hu
  exact ⟨hu.1, hu.2.1, by simp⟩

/-- Continuity on separable domains lifts along the bijection. -/
theorem lift_continuous {Y : Type} [TopologicalSpace Y] [SeparableSpace Y]
    {f : Y → Point o false} (h : Continuous f) : Continuous ((forget o).symm ∘ f) := by
  obtain ⟨S, hs, hd⟩ := exists_countable_dense Y
  have count : {t | extra t ∈ range f}.Countable := by
    refine ((hs.image f).preimage
      (show Function.Injective (extra : ℝ → Point o false) from fun _ _ e ↦ Point.extra.inj e)
      ).mono ?_
    rintro t ⟨y, hy⟩
    obtain ⟨z, hz, hzs⟩ := (hd.inter_open_nonempty _ ((open_extra t).preimage h) ⟨y, hy⟩)
    exact ⟨z, hzs, hz⟩
  refine continuous_def.mpr fun U hu ↦ ?_
  change Good U at hu
  let V := ((forget o).symm ⁻¹' U) ∪ extra '' {t | extra t ∉ range f}
  have hv : IsOpen V := by
    change Good V
    have eq : old ⁻¹' V = old ⁻¹' U := by
      ext x
      simp [V, forget]
    refine ⟨eq.symm ▸ hu.1, fun hx t ↦ Or.inl (hu.2.1 (show old o ∈ U from ?_) t),
      fun _ _ _ ↦ count.mono ?_⟩
    · exact (show o ∈ old ⁻¹' U from eq ▸ (show o ∈ old ⁻¹' V from hx))
    · exact fun t hn ↦ by
        by_contra ht
        exact hn (Or.inr ⟨t, ht, rfl⟩)
  have he : ((forget o).symm ∘ f) ⁻¹' U = f ⁻¹' V := by
    ext y
    refine ⟨fun hy ↦ Or.inl hy, ?_⟩
    rintro (hy | ⟨t, ht, he⟩)
    · exact hy
    · exact (ht ⟨y, he.symm⟩).elim
  rw [he]
  exact hv.preimage h

/-- The copy of the original space in the finer topology. -/
def includeOld (o : X) : C(X, Point o true) :=
  ⟨old, continuous_def.mpr fun _ hu ↦ (show Good _ from hu).1⟩

/-- Collapse all added points to the basepoint. -/
def collapse (o : X) : C(Point o true, X) where
  toFun
    | old x => x
    | extra _ => o
  continuous_toFun := continuous_def.mpr fun _ hu ↦ ⟨hu, fun h _ ↦ h, by simp⟩

/-- In the finer topology the retraction is a homotopy inverse. -/
def equiv (o : X) : ContinuousMap.HomotopyEquiv X (Point o true) where
  toFun := includeOld o
  invFun := collapse o
  left_inv := ContinuousMap.Homotopic.refl _
  right_inv := (SpecializationContractions.homotopic_of_specializes (by
    rintro (x | t)
    · exact specializes_refl _
    · exact above t)).symm

end TopologyByExample.SeparableExtension
