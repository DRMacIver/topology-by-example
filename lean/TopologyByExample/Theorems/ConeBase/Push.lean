/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeFamily.Transport

/-!
# Moving the base of a family of cone attachments

A map of bases gives a canonical map of the attached spaces by
leaving the cylinder parameters unchanged. If the base map is
homotopic to the identity, its canonical map is homotopic to the
collar map of the attaching homotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.ConeFamily

open scoped unitInterval ContinuousMap

variable {X Y Z S J : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace S] (p : J → C(S, X))

/-- Postcompose a family of attaching maps. -/
abbrev via (f : C(X, Y)) (j : J) := f.comp (p j)

/-- Move the base along f while preserving all cylinder parameters. -/
def push (f : C(X, Y)) : C(Space p, Space (via p f)) :=
  map f id (fun _ ↦ .id _) (fun _ _ ↦ rfl)

@[simp] theorem push_incl (f : C(X, Y)) (x : X) :
    push p f (incl p x) = incl (via p f) (f x) := rfl

@[simp] theorem push_cell (f : C(X, Y)) (j : J) (z : I × S) :
    push p f (cell p j z) = cell (via p f) j z := rfl

theorem push_comp (f : C(X, Y)) (g : C(Y, Z)) :
    push p (g.comp f) = (push (via p f) g).comp (push p f) :=
  ext p (fun _ ↦ rfl) (fun _ _ ↦ rfl)

namespace Collar

variable [Nonempty S] [LocallyCompactSpace S]
  {f : C(X, X)} (H : (ContinuousMap.id X).Homotopy f)

/-- The path of attaching maps traced out by the homotopy. -/
def line (j : J) : Path (p j) (via p f j) where
  toFun t := (H.curry t).comp (p j)
  continuous_toFun := (ContinuousMap.continuous_precomp _).comp H.curry.continuous
  source' := by rw [H.curry_zero]; rfl
  target' := by rw [H.curry_one]

/-- Traverse the tail of the original homotopy from u to the end. -/
def tail (j : J) (u : I) : Path ((H.curry u).comp (p j)) (via p f j) where
  toFun t := (H.curry (Set.Icc.convexComb u 1 t)).comp (p j)
  continuous_toFun := (ContinuousMap.continuous_precomp _).comp
    (H.curry.continuous.comp (Set.Icc.continuous_convexComb _ _))
  source' := by rw [Set.Icc.convexComb_zero]
  target' := by rw [Set.Icc.convexComb_one, H.curry_one]

/-- Each cylinder first follows the remaining attaching homotopy. -/
def track (j : J) (u : I) :
    Path (((incl (via p f)).comp (H.curry u)).comp (p j))
      (ContinuousMap.const S (tip (via p f) j)) :=
  ((tail p H j u).map (ContinuousMap.continuous_postcomp (incl (via p f)))).trans
    (cap (via p f) j)

omit [LocallyCompactSpace S] in
theorem continuous_track (j : J) :
    Continuous fun z : I × I ↦ track p H j z.1 z.2 := by
  apply Path.trans_continuous_family
    (fun u ↦ (tail p H j u).map (ContinuousMap.continuous_postcomp (incl (via p f))))
    _ (fun _ ↦ cap (via p f) j)
  · exact (cap _ _).continuous.comp continuous_snd
  exact (ContinuousMap.continuous_postcomp (incl (via p f))).comp
    ((ContinuousMap.continuous_precomp (p j)).comp
      (H.curry.continuous.comp (by
        change Continuous fun z : I × I ↦ Set.Icc.convexComb z.1 1 z.2
        unfold Set.Icc.convexComb
        fun_prop)))

/-- Move the base through H while shortening the first part of the collar. -/
def drag (u : I) : C(Space p, Space (via p f)) :=
  fill ((incl (via p f)).comp (H.curry u)) (tip (via p f)) (fun j ↦ track p H j u)

theorem homotopic : (drag p H 0).Homotopic (drag p H 1) := by
  refine ⟨⟨⟨fun z ↦ drag p H z.1 z.2, ?_⟩, fun _ ↦ rfl, fun _ ↦ rfl⟩⟩
  refine continuous_family p ((incl _).continuous.comp H.continuous) fun j ↦ ?_
  change Continuous fun z : I × I × S ↦ track p H j z.1 z.2.1 z.2.2
  exact ((continuous_track p H j).comp
    (continuous_fst.prodMk continuous_snd.fst)).eval continuous_snd.snd

theorem drag_zero : drag p H 0 = slide (line p H) := by
  apply ext
  · intro x
    exact congrArg (incl (via p f)) (H.map_zero_left x)
  rintro j ⟨t, s⟩
  rw [drag, fill_cell, slide_cell, track, Path.trans_apply, Path.trans_apply]
  split
  · rename_i h
    let u : I := ⟨2 * t.val, (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, h⟩⟩
    change incl _ (H.curry (Set.Icc.convexComb 0 1 u) (p j s)) =
      incl _ (H.curry u (p j s))
    rw [Set.Icc.convexComb_zero_one]
  rfl

/-- Pause for half a unit before moving along a cylinder. -/
def pause (j : J) :
    Path ((incl (via p f)).comp (via p f j)) (.const S (tip (via p f) j)) :=
  (Path.refl _).trans (cap (via p f) j)

theorem drag_one :
    drag p H 1 = fill ((incl (via p f)).comp f) (tip (via p f)) (pause p (f := f)) := by
  apply ext
  · intro x
    exact congrArg (incl (via p f)) (H.map_one_left x)
  rintro j ⟨t, s⟩
  rw [drag, fill_cell, fill_cell, track, pause, Path.trans_apply, Path.trans_apply]
  split
  · rename_i h
    let u : I := ⟨2 * t.val, (unitInterval.mul_pos_mem_iff zero_lt_two).2 ⟨t.property.1, h⟩⟩
    change incl _ (H.curry (Set.Icc.convexComb 1 1 u) (p j s)) =
      incl _ (f (p j s))
    rw [Set.Icc.convexComb_eq, H.curry_one]
  rfl

/-- The collar comparison can be deformed to the canonical push. -/
theorem slide_push : (slide (line p H)).Homotopic (push p f) := by
  have hi : push p f = fill ((incl (via p f)).comp f) (tip (via p f)) (cap (via p f)) :=
    ext p (fun _ ↦ rfl) (fun _ _ ↦ rfl)
  have h := homotopic p H
  rw [drag_zero, drag_one] at h
  rw [hi]
  exact h.trans (fill_homotopic _ _ _ _ fun j ↦ Path.Homotopic.refl_trans _)

end Collar

/-- The indicated map has an inverse up to homotopy. -/
def HasHomotopyInverse (f : C(X, Y)) : Prop :=
  ∃ g : C(Y, X), (g.comp f).Homotopic (.id X) ∧ (f.comp g).Homotopic (.id Y)

theorem HasHomotopyInverse.equivalent {f : C(X, Y)} (h : HasHomotopyInverse f) :
    Nonempty (X ≃ₕ Y) := by
  obtain ⟨g, hg, hf⟩ := h
  exact ⟨⟨f, g, hg, hf⟩⟩

theorem HasHomotopyInverse.of_homotopic {f g : C(X, Y)}
    (h : f.Homotopic g) (hf : HasHomotopyInverse f) : HasHomotopyInverse g := by
  obtain ⟨a, ha, hb⟩ := hf
  exact ⟨a, ((ContinuousMap.Homotopic.refl _).comp h.symm).trans ha,
    (h.symm.comp (.refl _)).trans hb⟩

/-- If two consecutive two-step compositions are equivalences, the first
map itself is an equivalence. -/
theorem HasHomotopyInverse.of_two_composites {T : Type*} [TopologicalSpace T]
    {f : C(X, Y)} {g : C(Y, Z)} {h : C(Z, T)}
    (ha : HasHomotopyInverse (g.comp f)) (hb : HasHomotopyInverse (h.comp g)) :
    HasHomotopyInverse f := by
  obtain ⟨a, hf, hg⟩ := ha
  obtain ⟨b, hh, _⟩ := hb
  refine ⟨a.comp g, hf, ?_⟩
  have h₁ := hh.symm.comp (.refl (f.comp (a.comp g)))
  have h₂ := (ContinuousMap.Homotopic.refl (b.comp h)).comp (hg.comp (.refl g))
  exact h₁.trans (h₂.trans hh)

variable [Nonempty S] [LocallyCompactSpace S]

theorem push_of_homotopic_id {f : C(X, X)} (h : f.Homotopic (.id X)) :
    HasHomotopyInverse (push p f) := by
  obtain ⟨H⟩ := h.symm
  apply HasHomotopyInverse.of_homotopic (Collar.slide_push p H)
  let e := change (Collar.line p H)
  exact ⟨e.invFun, e.left_inv, e.right_inv⟩

/-- The canonical map of cone attachments of a base equivalence is a
homotopy equivalence. -/
theorem push_inverse (e : X ≃ₕ Y) : HasHomotopyInverse (push p e.toFun) := by
  have h₁ := push_of_homotopic_id p e.left_inv
  have h₂ := push_of_homotopic_id (via p e.toFun) e.right_inv
  rw [push_comp] at h₁ h₂
  exact HasHomotopyInverse.of_two_composites h₁ h₂

/-- A base homotopy equivalence preserves the homotopy type of the
attached space, even if compatibility is only up to homotopy. -/
theorem base_equivalence (e : X ≃ₕ Y) {q : J → C(S, Y)}
    (h : ∀ j, (e.toFun.comp (p j)).Homotopic (q j)) :
    Nonempty (Space p ≃ₕ Space q) := by
  obtain ⟨g⟩ := (push_inverse p e).equivalent
  obtain ⟨b⟩ := equivalent h
  exact ⟨g.trans b⟩

end TopologyByExample.ConeFamily
