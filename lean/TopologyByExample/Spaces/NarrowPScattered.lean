/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPStrategies
public import TopologyByExample.Spaces.NarrowPSeparated
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Continuity from strong Choquet spaces to narrow P-groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

open Cardinal

variable {X G : Type} [TopologicalSpace X] [StronglyChoquetSpace X]
  [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [T2Space G] [PSpace G]

/-- Every nonempty subspace has a nonempty open piece mapped to a point. -/
theorem constant_piece (hg : IsNarrow G) {e : X → G}
    (hc : Continuous e) {s : Set X} (hs : s.Nonempty) :
    ∃ x ∈ s, ∃ V ∈ 𝓝 x, V ∩ s ⊆ e ⁻¹' {e x} := by
  by_contra! h
  obtain ⟨f, U, x, ho, hsep⟩ := separated_plays hc hs h
  let T (n : ℕ) := range fun c ↦ past (play f c) n
  let W := ⋂ n : ℕ, ⋂ t : T n, U n t.val
  have hw : IsOpen W := by
    refine PSpace.isOpen_iInter _ fun n ↦ ?_
    have : Countable (T n) := (finite_histories f n).to_subtype
    exact PSpace.isOpen_iInter _ fun t ↦ (ho _ _).1
  have h1 : 1 ∈ W := mem_iInter.mpr fun _ ↦ mem_iInter.mpr fun _ ↦ (ho _ _).2
  have hcnt : Countable (ℕ → Bool) := by
    apply hg.countable (fun c ↦ e (x c)) (hw.mem_nhds h1)
    intro c d hcd hw'
    obtain ⟨n, hn⟩ := hsep c d hcd
    exact hn (mem_iInter.mp (mem_iInter.mp hw' n) ⟨past (play f c) n, mem_range_self _⟩)
  have hle : #(ℕ → Bool) ≤ ℵ₀ := mk_le_aleph0
  rw [mk_arrow, mk_bool, mk_nat, lift_id, lift_id, two_power_aleph0] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- A continuous injection into a narrow Hausdorff P-group forces scatteredness. -/
theorem scattered (hg : IsNarrow G) {e : X → G} (hc : Continuous e)
    (hi : Function.Injective e) : ScatteredSpace X := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  obtain ⟨x, hx, V, hv, hvx⟩ := constant_piece hg hc hs
  exact ⟨x, hx, V, hv, fun _ h ↦ hi (hvx h)⟩

theorem scattered_of_factor (hg : RFactorizableGroup G) {e : X → G}
    (hc : Continuous e) (hi : Function.Injective e) : ScatteredSpace X :=
  scattered (narrow_of_factor hg) hc hi

end TopologyByExample.NarrowP
