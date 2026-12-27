/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.TubeLift
public import TopologyByExample.Theorems.MaltsevCompact.K.VanishingEuler

/-!
# Relative injectivity along a sphere of frame complements

Given a retraction onto the base, suppose the relative group is killed
by seven. In one step of building an equivariant frame the pullback on
this relative group is injective.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}

namespace Frame

variable {χ : G →* Circle} {j n : ℕ} (F : Frame X χ j n)

theorem relative [Finite G] (ho : ScalarOrder χ n) (hj : j < n)
    (p : Base.Map Y X) (i : Base.Map X Y) (hp : p.comp i = Base.ident X)
    (h₇ : ∀ a : K₀ Y, pull i a = 0 → 7 • a = 0) {b : K₀ Y} (hb : pull i b = 0)
    (he : pull (F.pullback p).proj b = 0) : b = 0 := by
  obtain ⟨a,h⟩ := (F.pullback p).lift_tube he
  have e : (F.pullback p).pullback (i.comp p) = F.pullback p := by
    change F.pullback ((p.comp i).comp p) = F.pullback p
    rw [hp]
    rfl
  have ha : pull i (a - pull (i.comp p) a) = 0 := by
    rw [map_sub, pull_comp, ← pull_comp p, hp, pull_ident, sub_self]
  have q := h.pull_base (i.comp p)
  rw [e, pull_comp i p b, hb, map_zero] at q
  have r := h.sub q
  rw [sub_zero] at r
  exact r.vanish ho hj (h₇ _ ha)

/-- Project a sphere in a pullback family to the original sphere. -/
def mapSphere (f : Base.Map Y X) : Base.Map (F.pullback f).S F.S where
  toFun v := ⟨⟨(f v.val.val.1, v.val.val.2), v.val.property⟩, v.property⟩
  cont := ((f.cont.prodMap continuous_id).comp
    (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _ |>.subtype_mk _
  equiv g x := Subtype.ext <| Subtype.ext <| Prod.ext (f.equiv g x.val.val.1) rfl

theorem product_injective [Finite G] (ho : ScalarOrder χ n) (hj : j < n)
    {z : Z} (hz : ∀ g, Z.act g z = z)
    (h₇ : ∀ a : K₀ (X.prod Z), pull (Base.sectionAt (Y := Z) X hz) a = 0 → 7 • a = 0)
    {b : K₀ (X.prod Z)} (hb : pull (Base.sectionAt (Y := Z) X hz) b = 0)
    (he : pull (F.proj.across Z) b = 0) : b = 0 := by
  let p := X.fst Z
  refine F.relative ho hj p _ rfl h₇ hb ?_
  let r := (F.mapSphere p).pair ((X.snd Z).comp (F.pullback p).proj)
  have e := congrArg (pull r) he
  rw [← pull_comp, map_zero] at e
  exact e

end Frame

end TopologyByExample.MaltsevCompact.K
