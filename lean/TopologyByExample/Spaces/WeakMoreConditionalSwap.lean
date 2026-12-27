/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakMoreRowSwap
public import TopologyByExample.Spaces.WeakMoreRows
public import TopologyByExample.Spaces.WeakMoreOnClopen

/-!
# A conditional transposition of the distinguished coordinate

Exchange position n of row r with the distinguished coordinate only
when positions below n in row r have all changed activity. This test
is preserved by the exchange and eventually fails on each compact set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

namespace Row

variable {I G : Type} [One G] [TopologicalSpace G] {L : Set I} (c : Coordinates L Labels)

variable (G) in
/-- Transpose a row position and the distinguished coordinate. -/
def cross (p : ℕ × ℕ) : Mixed G L ≃ₜ Mixed G L :=
  c.perm G (Equiv.swap none (some p))

theorem cross_twice (p : ℕ × ℕ) (x : Mixed G L) : cross G c p (cross G c p x) = x := by
  have he : (cross G c p).trans (cross G c p) = Homeomorph.refl _ := by
    rw [cross, c.perm_trans, Equiv.swap_swap, c.perm_refl]
  exact DFunLike.congr_fun he x

theorem preserves_test (p : ℕ × ℕ) :
    MapsTo (cross G c p) (test G L (table c) p.1 p.2) (test G L (table c) p.1 p.2) := by
  intro x hx k hk
  have he : some (p.1, k) ≠ some p := fun h ↦ hk.ne (congrArg Prod.snd (Option.some.inj h))
  apply (c.perm_moved _ _ (some (p.1, k))).mpr
  rw [Equiv.swap_apply_of_ne_of_ne (by simp) he]
  exact hx k hk

variable (G) in
/-- The same transposition conditional on passing the row test. -/
def conditional (p : ℕ × ℕ) : Mixed G L ≃ₜ Mixed G L :=
  actOnClopen (test_clopen (table c) p.1 p.2) (cross G c p).continuous
    (cross G c p).continuous (preserves_test c p) (preserves_test c p)
    (fun x _ ↦ cross_twice c p x) (fun x _ ↦ cross_twice c p x)

theorem conditional_moved (p : ℕ × ℕ) {x : Mixed G L}
    (h : x ∈ test G L (table c) p.1 p.2) :
    conditional G c p x ∈ moved G L (c.index none) ↔ x ∈ moved G L (table c p) := by
  rw [show conditional G c p x = cross G c p x from onSet_mem h, cross, c.perm_moved,
    Equiv.swap_apply_left]
  rfl

theorem conditional_limit :
    let : TopologicalSpace (Mixed G L ≃ₜ Mixed G L) := compactOpenHomeoTopology _
    Tendsto (conditional G c) along (𝓝 (Homeomorph.refl _)) := by
  intro
  apply compact_open_of_compacts
  intro K hk
  rw [along, eventually_curry_iff]
  refine Eventually.of_forall fun r ↦ ?_
  filter_upwards [compact_escapes (table c) r hk] with n hn
  exact fun x hx ↦ onSet_off (hn hx)

end Row

end TopologyByExample.WeakProduct.Switch
