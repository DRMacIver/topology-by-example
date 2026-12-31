/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Enter

/-!
# A motion tangent to one wall preserves its sides

Near any given point of the stationary wall the active coordinates
are fixed identically. Compactness makes this true locally along
the whole wall for every sufficiently small step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {w : X → Pt} {k : ℝ} {K : Set X}
  {σ τ : Signs} {V W C A D : Set X} {i j : Axis} {f g : Mask}

theorem eventually_along (hs : IsCompact S) (P : ℝ → X → Prop)
    (hl : ∀ x ∈ S, ∀ᶠ p in fine ×ˢ 𝓝 x, P p.1 p.2) :
    ∀ᶠ t in fine, ∀ x ∈ S, ∀ᶠ y in 𝓝 x, P t y := by
  apply eventually_on hs
  intro x hx
  obtain ⟨U, hu, R, hr, he⟩ := eventually_prod_iff.mp (hl x hx)
  filter_upwards [tendsto_fst.eventually hu, nearby.eventually hr.eventually_nhds]
    with p hp hq
  exact hq.mono fun _ hy ↦ he hp hy

theorem Push.invariant (h : Push π S T σ w) (hp : Sheet π)
    {u : Dir → Prop} (hm : Model π W x u)
    (hs : ∀ i, Active u i → x ∈ locus π S i) :
    ∀ᶠ p in fine ×ˢ 𝓝 x, p.2 ∈ W ↔ move π w p.1 p.2 ∈ W := by
  have he (i : Axis) : ∀ᶠ y in 𝓝 x, Active u i → w y i = 0 := by
    by_cases hi : Active u i
    · exact (h.stationary (hs i hi)).mono fun _ ho _ ↦ ho
    exact Eventually.of_forall fun _ hv ↦ (hi hv).elim
  filter_upwards [tendsto_snd.eventually hm, (h.field.limit hp tendsto_fst
    tendsto_snd).eventually hm, tendsto_snd.eventually (eventually_all.mpr he),
    h.field.coordinate hp tendsto_fst tendsto_snd] with p hy hz hu hv
  refine hy.trans ((active_congr ?_).trans hz.symm)
  intro i hi
  simp [dir, hv, hu _ hi]

theorem Push.same (h : Push π S T σ w) (hp : Sheet π) (hs : Orthogonal π S) :
    ∀ᶠ t in fine, ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ S ↔ move π w t y ∈ S :=
  eventually_along hs.compact _ fun x _ ↦ h.invariant hp (hs.model x) (fun _ hi ↦ hi)

theorem Push.same_side (h : Push π S T σ w) (hp : Sheet π)
    (hs : IsCompact S) (hv : Side π S τ W) :
    ∀ᶠ t in fine, ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ W ↔ move π w t y ∈ W := by
  apply eventually_along hs
  intro x hx
  obtain ⟨f, -, hm, hn⟩ := hv _ hx
  apply h.invariant hp hn
  intro i hi
  rw [locus, mem_ofPred_eq, hm.test hp, Mask.active_wall]
  exact Mask.active_meets.mp hi

end TopologyByExample.FixedPointIndex.Cubical
