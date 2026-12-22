/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedTailSeparation
public import TopologyByExample.Theorems.ArtinianMarkedMotion
import all TopologyByExample.Theorems.ArtinianFiniteUnitMotion

/-!
# Marking all points in moving tails

Place the tails above selected marked closed points and mark every point
of every tail. When the selection is invariant under the motion, the action
on the finite space extends to one moving all the new points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.UpperTails

open MarkedFibres Moving

universe u

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
  {P : X → Prop} {S : Set X} {A B C D H : Prop}

/-- The extension obtained by placing tails at exactly the selected sites. -/
abbrev Space (S : Set X) (T : Type u) := UpperTails (Subtype.val : S → X) T

/-- A choice of sites preserved by a motion, with either no remaining
marked closed points or a conflicting pair of them. -/
structure Sites (P : X → Prop) (S : Set X) (B : Prop) : Prop where
  /-- All attachment points are closed. -/
  closed : ∀ x ∈ S, IsClosed ({x} : Set X)
  /-- All attachment points are marked. -/
  marked : ∀ x ∈ S, P x
  /-- A motion preserving the sites and moving every marked point. -/
  motion : ∃ f : X ≃ₜ X, f ≠ Homeomorph.refl X ∧ (∀ x, P (f x) ↔ P x) ∧
    (∀ x, P x → f x ≠ x) ∧ ∀ x, x ∈ S ↔ f x ∈ S
  /-- If a marked closed point remains then the indicated sign holds. -/
  remains : ∀ x, IsClosed ({x} : Set X) → x ∉ S → P x → B
  /-- In the positive case, a pair of such points share a generisation. -/
  pair : B → ∃ x y z, x ⤳ y ∧ x ⤳ z ∧ IsClosed ({y} : Set X) ∧ IsClosed ({z} : Set X) ∧
    y ∉ S ∧ z ∉ S ∧ P y ∧ P z ∧ y ≠ z

/-- Keep all old marks and mark every tail over a marked site. -/
abbrev marked (S : Set X) (T : Type u) (P : X → Prop) : Space S T → Prop := P ∘ project

private def relabel (f : X ≃ₜ X) (s : Equiv.Perm S) : Space S T → Space S T
  | old x => old (f x)
  | tip i t => tip (s i) t

private theorem continuous_relabel (f : X ≃ₜ X) (s : Equiv.Perm S)
    (hs : ∀ i, f i.val = (s i).val) : Continuous (relabel (T := T) f s) := by
  refine continuous_of_parts (old_open.continuous.comp f.continuous)
    (fun i ↦ (tip_closed (s i)).continuous) (fun i t ↦ ?_)
  simp only [relabel, hs]
  exact across _ _

private def action (f : X ≃ₜ X) (s : Equiv.Perm S) (hs : ∀ i, f i.val = (s i).val) :
    Space S T ≃ₜ Space S T where
  toFun := relabel f s
  invFun := relabel f.symm s.symm
  left_inv := by rintro (x | ⟨i, t⟩) <;> simp [relabel]
  right_inv := by rintro (x | ⟨i, t⟩) <;> simp [relabel]
  continuous_toFun := continuous_relabel _ _ hs
  continuous_invFun := continuous_relabel _ _ fun i ↦ by
    rw [← Equiv.apply_symm_apply s i, ← hs, Homeomorph.symm_apply_apply, Equiv.symm_apply_apply]

private theorem motion (h : Sites P S B) :
    ∃ e : Space S T ≃ₜ Space S T, e ≠ Homeomorph.refl _ ∧
      (∀ z, marked S T P (e z) ↔ marked S T P z) ∧ ∀ z, marked S T P z → e z ≠ z := by
  obtain ⟨f, hf, hk, hm, hs⟩ := h.motion
  let e : Space S T ≃ₜ Space S T := action f (f.toEquiv.subtypeEquiv hs) (fun _ ↦ rfl)
  have hp (z : Space S T) : project (e z) = f (project z) := by cases z <;> rfl
  refine ⟨e, fun he ↦ hf (Homeomorph.ext fun x ↦ ?_), fun z ↦ ?_, fun z hz he ↦ ?_⟩
  · exact old.inj (congrArg (fun d : Space S T ≃ₜ Space S T ↦ d (old x)) he)
  · exact (congrArg P (hp z)).to_iff.trans (hk _)
  exact hm (project z) hz ((hp z).symm.trans (congrArg project he))

/-- Sites form an antichain. -/
theorem Sites.antichain (h : Sites P S B) (i j : S) (hij : i.val ⤳ j.val) : i = j :=
  Subtype.ext (show j.val = i.val from
    hij.mem_closed (h.closed _ i.property) (mem_singleton _)).symm

variable [Finite X] [T0Space X]

/-- All mark-preserving actions commute and fix unmarked points when
these conditions hold on the original space. -/
theorem controlled [RigidSpace T] (h : Sites P S B) (ht : Shape T)
    (hc : Controlled P) : Controlled (marked S T P) := by
  constructor
  · intro e d he hd
    obtain ⟨f, hf⟩ := restrict ht e
    obtain ⟨g, hg⟩ := restrict ht d
    have h₁ (x : X) : P (f x) ↔ P x := by
      simpa only [hf, marked, comp_apply, project] using he (old x)
    have h₂ (x : X) : P (g x) ↔ P x := by
      simpa only [hg, marked, comp_apply, project] using hd (old x)
    refine ext_old ht h.antichain fun x ↦ ?_
    simp only [Homeomorph.trans_apply, hf, hg]
    exact congrArg old (congrArg (fun d : X ≃ₜ X ↦ d x) (hc.1 f g h₁ h₂))
  intro e he
  obtain ⟨f, hf⟩ := restrict ht e
  have h₁ (x : X) : P (f x) ↔ P x := by
    simpa only [hf, marked, comp_apply, project] using he (old x)
  rintro (x | ⟨i, t⟩) hx
  · exact (hf x).trans (congrArg old (hc.2 f h₁ x hx))
  exact (hx (h.marked _ i.property)).elim

omit [T0Space X] [TopologicalSpace T] in
/-- All points outside the new marking lie in the finite original subspace. -/
theorem finite_omissions (h : Sites P S B) : {z | ¬marked S T P z}.Finite := by
  refine (finite_range old).subset ?_
  rintro (x | ⟨i, t⟩) hx
  · exact mem_range_self _
  exact (hx (h.marked _ i.property)).elim

omit [Finite X] [T0Space X] in
/-- The selected points disappear from the closed-point test without
changing isolated points. The extension is assumed disconnected. -/
theorem marks [Nonempty T] (h : Sites P S B) (ht : Shape T)
    (hm : Motion P A True H D C) (hn : ¬PreconnectedSpace (Space S T)) :
    Marks (marked S T P) A B (¬B) D False := by
  have old_iff (x : X) :
      IsClosed ({old x} : Set (Space S T)) ↔ IsClosed ({x} : Set X) ∧ x ∉ S := by
    rw [old_closed, Subtype.range_coe_subtype]
    rfl
  have hc (z : Space S T) : IsClosed ({z} : Set (Space S T)) ↔
      ∃ x, z = old x ∧ IsClosed ({x} : Set X) ∧ x ∉ S := by
    rw [closed_iff ht.noClosed, Subtype.range_coe_subtype]
    rfl
  obtain ⟨x, hx⟩ := hm.omitted
  obtain ⟨y, ho, hn', ha⟩ := hm.high
  refine ⟨⟨old x, hx⟩, motion h, ⟨old y, ?_, fun h ↦ hn' ((old_iff _).mp h).1, ha⟩,
    ?_, ?_, ?_, ?_, iff_of_false (fun h ↦ hn h.1) id⟩
  · simpa using (old_open (a := (Subtype.val : S → X)) (T := T)).isOpenMap _ ho
  · rintro (z | ⟨i, t⟩) hz hp
    · exact hm.opens z (by simpa [preimage] using hz.preimage old_open.continuous) hp
    have he : old i.val = (tip i t : Space S T) := (across i t).mem_open hz (mem_singleton _)
    contradiction
  · constructor
    · rintro ⟨z, hz, hp⟩
      obtain ⟨w, rfl, hw, hw'⟩ := (hc _).mp hz
      exact h.remains w hw hw' hp
    intro hb
    obtain ⟨_, w, _, _, _, hw, _, hw', _, hp, -⟩ := h.pair hb
    exact ⟨old w, (old_iff _).mpr ⟨hw, hw'⟩, hp⟩
  · constructor
    · intro hsep hb
      obtain ⟨u, v, w, hv, hw, hx, hy, hi, hj, hp, hq, hne⟩ := h.pair hb
      exact hne (old.inj (hsep _ _ _ (old_spec.mpr hv) (old_spec.mpr hw)
        ((old_iff v).mpr ⟨hx, hi⟩) hp ((old_iff w).mpr ⟨hy, hj⟩) hq))
    intro hb _ z _ _ _ hz hp
    obtain ⟨w, rfl, hw, hw'⟩ := (hc _).mp hz
    exact (hb (h.remains w hw hw' hp)).elim
  rw [← hm.kernel]
  constructor
  · intro hk z hz
    by_cases hS : z ∈ S
    · exact h.marked _ hS
    exact hk (old z) ((old_iff _).mpr ⟨hz, hS⟩)
  intro hk z hz
  obtain ⟨w, rfl, hw, -⟩ := (hc _).mp hz
  exact hk _ hw

end TopologyByExample.UpperTails
