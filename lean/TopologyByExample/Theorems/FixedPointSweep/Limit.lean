/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Middle
public import TopologyByExample.Theorems.FixedPointSweep.Incidence

/-!
# The zero-width limit of the angular sweep

At zero compression width the original homeomorphism acts on
primal coordinates and the sweep on dual coordinates. Only
extreme dimension pairs can occur simultaneously. These are
precisely the contacts with affine neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m → E m} {F : Cuts}

theorem isOpen_affine (H : E m → E m) : IsOpen {x | AffineAt H x} := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨A, b, h⟩
  exact h.eventually_nhds.mono (fun _ hy ↦ ⟨A, b, hy⟩)

theorem affine_limit (h : P.grid.Prepared (F.tiling m).grid H)
    (hp : Positioned R P (F.tiling m)) (ha : Avoid R P (middle P (F.tiling m) H))
    {x u y v : V m} {t : ℝ} (hx : (x, u) ∈ P.incidence)
    (hy : (y, v) ∈ (F.tiling m).incidence)
    (he : H (x, 0) = (y, 0)) (hr : R.e (u, t) = (v, t)) : AffineAt H (x, 0) := by
  obtain ⟨A, ha', hx, hu⟩ := mem_iUnion₂.mp hx
  obtain ⟨B, hb', hy, hv⟩ := mem_iUnion₂.mp hy
  have hh : Hit R P A B (R.e (u, t)) :=
    hit_iff.mpr ⟨hu, by rw [hr]; exact Cuts.dual_plane hv⟩
  have hc : Grid.Contact H A.region B.region := ⟨_, hx, _, hy, he⟩
  have ha'' := Tiling.patch ha'
  have hb'' := Tiling.patch hb'
  have hd := (hp.le ha' hb' hh).antisymm (h.dim ha'' hb'' hc)
  apply h.affine ha'' hb'' hd _ _ hx _ hy he
  by_contra! hn
  have := A.dim_le
  have := B.dim_le
  exact ha (A, B) ⟨⟨ha', hb'⟩, hd, show 2 ≤ A.dim by omega, show A.dim < m by omega, hc⟩
    _ hh

/-- Both incidence relations and the sweep time. -/
abbrev Params (m : ℕ) := (V m × V m) × (V m × V m) × ℝ

/-- Primal coordinate at positive height, with a small admixture of the dual. -/
def primal (s : ℝ) (p : V m × V m) (t : ℝ) : E m := (mix (1 - s) p.1 p.2, s * (1 + t))

/-- Dual coordinate at sweep time, with a small admixture of the primal. -/
def shadow (s : ℝ) (p : V m × V m) (t : ℝ) : E m := (mix s p.1 p.2, t)

@[fun_prop] theorem continuous_primal {X : Type*} [TopologicalSpace X] {s t : X → ℝ}
    {p : X → V m × V m} (hs : Continuous s) (hp : Continuous p) (ht : Continuous t) :
    Continuous fun x ↦ primal (s x) (p x) (t x) := by unfold primal mix; fun_prop

@[fun_prop] theorem continuous_shadow {X : Type*} [TopologicalSpace X] {s t : X → ℝ}
    {p : X → V m × V m} (hs : Continuous s) (hp : Continuous p) (ht : Continuous t) :
    Continuous fun x ↦ shadow (s x) (p x) (t x) := by unfold shadow mix; fun_prop

end TopologyByExample.FixedPointIndex.Sweep
