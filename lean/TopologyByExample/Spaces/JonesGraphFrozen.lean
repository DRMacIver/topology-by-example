/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphDraftFamilies

/-!
# Preserving marked vertical fibres

Interpolation fixes both the horizontal image and the affine map of
heights on each marked fibre. This condition survives limits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

theorem Rise.eq_of_coefficients {u v : Rise} (hs : u.scale = v.scale)
    (hb : u.bias = v.bias) : u = v := by
  cases u
  cases v
  congr

namespace Draft

/-- Two drafts agree above all marked inputs. -/
def Frozen (P : Set ℝ) (d e : Draft) : Prop :=
  ∀ x ∈ P, d.axis x = e.axis x ∧ d.skew.over x = e.skew.over x

namespace Frozen

variable {P Q : Set ℝ} {d e f : Draft}

theorem refl (P : Set ℝ) (d : Draft) : Frozen P d d := fun _ _ ↦ ⟨rfl, rfl⟩

theorem symm (h : Frozen P d e) : Frozen P e d :=
  fun x hx ↦ ⟨(h x hx).1.symm, (h x hx).2.symm⟩

theorem trans (h : Frozen P d e) (k : Frozen P e f) : Frozen P d f :=
  fun x hx ↦ ⟨(h x hx).1.trans (k x hx).1, (h x hx).2.trans (k x hx).2⟩

theorem mono (h : Frozen P d e) (hs : Q ⊆ P) : Frozen Q d e := fun x hx ↦ h x (hs hx)

theorem action (h : Frozen P d e) {p : Plane} (hp : p.1 ∈ P) : d.skew p = e.skew p :=
  Prod.ext (h _ hp).1 (congrArg (fun v : Rise ↦ v p.2) (h _ hp).2)

private theorem point_limit {X ι : Type} [TopologicalSpace X] {l : Filter ι} [l.NeBot]
    {a : ι → X} {b : X} (ht : Tendsto a l (𝓝 b)) (x : ℝ)
    {g : X × ℝ → ℝ} (hg : Continuous g) {c : ℝ}
    (hc : ∀ᶠ i in l, c = g (a i, x)) : c = g (b, x) := by
  have hp := ht.prodMk_nhds (tendsto_const_nhds (x := x))
  exact tendsto_nhds_unique_of_eventuallyEq tendsto_const_nhds ((hg.tendsto _).comp hp) hc

theorem limit {ι : Type} {l : Filter ι} [l.NeBot] {a : ι → Draft}
    (h : ∀ᶠ i in l, Frozen P d (a i)) (ht : Tendsto a l (𝓝 e)) : Frozen P d e := by
  intro x hx
  refine ⟨point_limit ht x varies.eval (h.mono fun _ hi ↦ (hi x hx).1), ?_⟩
  apply Rise.eq_of_coefficients
  · exact point_limit ht x scale_continuous (h.mono fun _ hi ↦ congrArg Rise.scale (hi x hx).2)
  exact point_limit ht x bias_continuous (h.mono fun _ hi ↦ congrArg Rise.bias (hi x hx).2)

end Frozen

end Draft

end TopologyByExample.JonesGraph
