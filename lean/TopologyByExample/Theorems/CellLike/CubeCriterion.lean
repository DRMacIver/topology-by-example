/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CubeFilling

/-!
# The cube extension criterion

A deformation relative to the square boundary descends along
the band parametrization. This proves the converse to the
additive relation supplied by a cube.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open scoped unitInterval
open Function

namespace TopologyByExample.CellLike

namespace CubeFilling

open SquareBand HalfInterval

variable {X : Type*} [TopologicalSpace X] {p : X} {a b c d : I → I → X}

omit [TopologicalSpace X] in
theorem paste_first (s t : I) : pasteT a b s (first t) = a s t := by
  rw [pasteT, ite_eq_left (first_le _), early_first]

theorem paste_second (ha : BasedSquare p a) (hb : BasedSquare p b) (s t : I) :
    pasteT a b s (second t) = b s t := by
  unfold pasteT
  split
  · rename_i h
    have ht : t = 0 := (late_second t).symm.trans (late_left h)
    rw [early_second, ha.top, ht, hb.bottom]
  · rw [late_second]

theorem descend {u v : I → I → X} (w : SquareSweep p u v) :
    ∃ f : I × I × I → X, Continuous f ∧ ∀ r s t, f (s, band r t) = w.val r s t := by
  let π := fun z : I × I × I ↦ (z.2.1, band z.1 z.2.2)
  have hs : Surjective π := by
    rintro ⟨s, x, y⟩
    obtain ⟨r, t, h⟩ := onto x y
    exact ⟨(r, s, t), Prod.ext rfl h⟩
  have he : ∀ z z' : I × I × I, π z = π z' →
      w.val z.1 z.2.1 z.2.2 = w.val z'.1 z'.2.1 z'.2.2 := by
    rintro ⟨r, s, t⟩ ⟨r', s', t'⟩ h
    obtain ⟨rfl, hb⟩ := Prod.mk.inj h
    obtain ⟨rfl, hr⟩ := fibers hb
    rcases hr with rfl | rfl | rfl
    · rfl
    · exact ((w.based r).bottom s).trans ((w.based r').bottom s).symm
    · exact ((w.based r).top s).trans ((w.based r').top s).symm
  obtain ⟨f, hf, heq⟩ := descend_compact (by unfold π; fun_prop) hs w.cont he
  exact ⟨f, hf, fun r s t ↦ heq (r, s, t)⟩

theorem of_equation (ha : BasedSquare p a) (hb : BasedSquare p b)
    (hc : BasedSquare p c) (hd : BasedSquare p d)
    (e : squareClass p d + squareClass p a = squareClass p b + squareClass p c) :
    Nonempty (CubeFilling p a b c d) := by
  rw [← hd.add_second ha, ← hb.add_second hc] at e
  obtain ⟨w⟩ := SquareSweep.exists_of_eq (hd.paste_second ha) (hb.paste_second hc) e
  obtain ⟨f, hf, h⟩ := descend w
  refine ⟨⟨fun s x y ↦ f (s, x, y), hf, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro x y
    obtain ⟨r, t, he⟩ := onto x y
    rw [← he, h, (w.based r).left]
  · intro x y
    obtain ⟨r, t, he⟩ := onto x y
    rw [← he, h, (w.based r).right]
  · intro s y
    simpa only [band, mix_zero, early_second, late_second] using
      (h 0 s (second y)).trans ((w.start _ _).trans (paste_second hd ha _ _))
  · intro s y
    simpa only [band, mix_one, early_first, late_first] using
      (h 1 s (first y)).trans ((w.finish _ _).trans (paste_first _ _))
  · intro s x
    simpa only [band, mix_one, early_second, late_second] using
      (h 1 s (second x)).trans ((w.finish _ _).trans (paste_second hb hc _ _))
  · intro s x
    simpa only [band, mix_zero, early_first, late_first] using
      (h 0 s (first x)).trans ((w.start _ _).trans (paste_first _ _))

theorem iff (ha : BasedSquare p a) (hb : BasedSquare p b)
    (hc : BasedSquare p c) (hd : BasedSquare p d) :
    Nonempty (CubeFilling p a b c d) ↔
      squareClass p d + squareClass p a = squareClass p b + squareClass p c :=
  ⟨fun ⟨w⟩ ↦ w.equation ha hb hc hd, of_equation ha hb hc hd⟩

end CubeFilling

end TopologyByExample.CellLike
