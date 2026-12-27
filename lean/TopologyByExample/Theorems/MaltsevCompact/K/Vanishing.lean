/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Descend

/-!
# Vanishing on unions and injectivity across collapsed axes

A retraction onto an overlap permits matching two trivializations.
For a map collapsing two axes, two analogous corrections eliminate
the variation along each axis before descent.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Cover

variable {f : Base.Map X Z} {g : Base.Map Y Z}

/-- Vanishing on both pieces of a compact union suffices if the
intersection retracts from one of them. -/
theorem vanish (h : Cover f g) (hf : Injective f) (hg : Injective g)
    (s : Base.Map Y X) (t : Base.Map Y Y) (e : ∀ y, f (s y) = g (t y))
    (r : ∀ x y, f x = g y → t y = y) {q : K₀ Z} (ha : pull f q = 0)
    (hb : pull g q = 0) : q = 0 := by
  obtain ⟨E,W,hq,⟨a⟩⟩ := represent_trivial f ha
  rw [hq, map_sub, pull_k, pull_k] at hb
  obtain ⟨V, hv⟩ := stable (sub_eq_zero.mp hb)
  let P := E.add (.full Z V)
  let U := W.add V
  let a' : Bridge (P.pull f) (.full X U) := a.add (.ident (.full X V))
  obtain ⟨b⟩ := Bridge.nonempty hv
  let b' : Bridge (P.pull g) (.full Y U) := b
  let c := b'.trans (transition a' b' s t e)
  have hi : P.Iso (.full Z U) := by
    apply h.descend a' c
    · exact fun _ _ h _ _ ↦ congrArg (fun x ↦ a'.f.a x _) (hf h)
    · exact fun _ _ h _ _ ↦ congrArg (fun y ↦ c.f.a y _) (hg h)
    · intro x y hxy v h
      have ht := r x y hxy
      have hs := hf ((e y).trans ((congrArg g ht).trans hxy.symm))
      change a'.f.a x v = a'.f.a (s y) (b'.r.a (t y) (b'.f.a y v))
      rw [hs, ht, b'.left y v (show P.p (g y) v = v from hxy ▸ h)]
  have he : k E + k (Bundle.full Z V) = k (Bundle.full Z W) + k (Bundle.full Z V) :=
    (k_add _ _).symm.trans (hi.eq.trans (k_add (Bundle.full Z W) (Bundle.full Z V)))
  exact hq.trans (sub_eq_zero.mpr (add_right_cancel he))

end Cover

/-- A quotient whose only identifications collapse the two axes
specified by the maps s and t onto their common intersection. -/
structure Axes (f : Base.Map X Y) (s t : Base.Map X X) : Prop where
  onto : Surjective f
  fst : ∀ x, f (s (t x)) = f (s x)
  snd : ∀ x, f (s (t x)) = f (t x)
  commute : ∀ x, s (t x) = t (s x)
  fibres : ∀ x y, f x = f y → x = y ∨
    (s x = x ∨ t x = x) ∧ (s y = y ∨ t y = y) ∧ s (t x) = s (t y)

namespace Axes

variable {f : Base.Map X Y} {s t : Base.Map X X}

theorem vanish (h : Axes f s t) {q : K₀ Y} (hq : pull f q = 0) : q = 0 := by
  obtain ⟨E,W,he,⟨a⟩⟩ := represent_trivial f hq
  let b := a.trans (transition a a (s.comp t) s h.fst)
  let c := b.trans (transition a a (s.comp t) t h.snd)
  have eh (x : X) (hx : s x = x ∨ t x = x) (v : E.V) (hv : E.p (f x) v = v) :
      c.f.a x v = a.f.a (s (t x)) v := by
    change a.f.a (s (t x)) (a.r.a (t x)
      (a.f.a (s (t x)) (a.r.a (s x) (a.f.a x v)))) = _
    rcases hx with hx | hx
    · rw [hx, a.left x v hv, h.commute x, hx]
      have h₁ : f (t x) = f x :=
        (congrArg f ((h.commute x).trans (congrArg t hx))).symm.trans
          ((h.fst x).trans (congrArg f hx))
      rw [a.left (t x) v (show E.p (f (t x)) v = v by rw [h₁, hv])]
    · rw [hx, a.right _ _ rfl, a.left x v hv]
  have hc (x y : X) (e : f x = f y) (v : E.V) (hv : E.p (f x) v = v) :
      c.f.a x v = c.f.a y v := by
    rcases h.fibres x y e with rfl | ⟨hx, hy, he'⟩
    · rfl
    · rw [eh x hx v hv, eh y hy v (e ▸ hv), he']
  have cov : Cover f f := fun y ↦ Or.inl (h.onto y)
  have hi : E.Iso (.full Y W) := cov.descend c c hc hc hc
  exact he.trans (sub_eq_zero.mpr hi.eq)

theorem injective (h : Axes f s t) : Injective (pull f) := by
  intro a b e
  exact sub_eq_zero.mp (h.vanish (q := a-b) (by rw [map_sub, e, sub_self]))

end Axes

end TopologyByExample.MaltsevCompact.K
