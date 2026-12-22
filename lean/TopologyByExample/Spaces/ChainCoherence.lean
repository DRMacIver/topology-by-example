/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidPunctured
public import TopologyByExample.Spaces.RigidCountableBouquet
public import TopologyByExample.Theorems.DomainTheoryProperties
import all TopologyByExample.Theorems.RigidRetraction
import Mathlib.Order.Preorder.Finite
import Mathlib.Tactic.TypeStar

/-!
# Coherence and generic points for the rigid extension by finite chains

Each node has a finite open neighbourhood, so a free ultrafilter can only
converge on the original copy. An irreducible closed set meeting a chain has
a generic point at the highest node it contains on that chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Over a Hausdorff base the intersection of any two compact sets is compact. -/
theorem compact_inter [T2Space X] {K L : Set (Space X)} (hk : IsCompact K) (hl : IsCompact L) :
    IsCompact (K ∩ L) := by
  refine isCompact_iff_ultrafilter_le_nhds'.mpr fun f hf ↦ ?_
  by_cases hp : ∃ p, f = pure p
  · obtain ⟨p, rfl⟩ := hp
    exact ⟨p, hf, pure_le_nhds _⟩
  have orig (a : Space X) (ha : f.toFilter ≤ 𝓝 a) : ∃ x, a = base x := by
    cases a with
    | base x => exact ⟨x, rfl⟩
    | node n i =>
      have ht := ha ((open_tail n i).mem_nhds ⟨i, mem_Ici.mpr le_rfl, rfl⟩)
      obtain ⟨p, _, he⟩ := Ultrafilter.eq_pure_of_finite_mem ((toFinite (Ici i)).image _) ht
      exact (hp ⟨p, he⟩).elim
  obtain ⟨a, ha, hfa⟩ := hk.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_left)
  obtain ⟨b, hb, hfb⟩ := hl.ultrafilter_le_nhds' f (mem_of_superset hf inter_subset_right)
  obtain ⟨x, rfl⟩ := orig a hfa
  obtain ⟨y, rfl⟩ := orig b hfb
  have he : x = y := tendsto_nhds_unique ((continuous_retract.tendsto (base x)).mono_left hfa)
    ((continuous_retract.tendsto (base y)).mono_left hfb)
  subst y
  exact ⟨_, ⟨ha, hb⟩, hfa⟩

/-- The rigid extension of a separable Hausdorff space is coherent. -/
theorem coherent [T2Space X] : CoherentSpace (Space X) :=
  ⟨fun _ _ hk _ hl _ ↦ compact_inter hk hl⟩

/-- Attaching the finite chains preserves and reflects quasi-sobriety. -/
theorem quasiSober_iff : QuasiSober (Space X) ↔ QuasiSober X := by
  refine ⟨fun _ ↦ isClosedEmbedding_includeBase.quasiSober, fun _ ↦ ⟨fun {F} hi hc ↦ ?_⟩⟩
  by_cases h : ∃ n i, node n i ∈ F
  · obtain ⟨n, i, hiF⟩ := h
    obtain ⟨j, hj, hm⟩ := (toFinite (node n ⁻¹' F)).exists_maximal ⟨i, hiF⟩
    have hs := subset_closure_inter_of_isPreirreducible_of_isOpen hi.2 (open_tail n j)
      ⟨_, hj, j, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨node n j, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hj) hc)
      (hs.trans (closure_mono ?_))⟩
    rintro _ ⟨hk, k, hjk, rfl⟩
    exact congrArg (node n) (le_antisymm (hm hk hjk) hjk)
  have hf : EqOn (fun p ↦ includeBase (retract p)) id F := by
    rintro (x | ⟨n, i⟩) hx
    · rfl
    exact (h ⟨n, i, hx⟩).elim
  have hr := hi.image retract continuous_retract.continuousOn
  obtain ⟨x, hx⟩ := QuasiSober.sober hr.closure isClosed_closure
  have hg := hx.image continuous_includeBase
  rw [closure_image_closure continuous_includeBase, image_image, hf.image_eq_self,
    hc.closure_eq] at hg
  exact ⟨includeBase x, hg⟩

end RigidRetraction

namespace RigidPunctured

theorem coherent : CoherentSpace Space :=
  RigidRetraction.coherent (X := IntegerPuncturedPlane.Space)

theorem quasiSober : QuasiSober Space :=
  (RigidRetraction.quasiSober_iff (X := IntegerPuncturedPlane.Space)).mpr inferInstance

end RigidPunctured

namespace RigidCountableBouquet

theorem coherent : CoherentSpace Space := RigidRetraction.coherent

theorem quasiSober : QuasiSober Space := RigidRetraction.quasiSober_iff.mpr inferInstance

end RigidCountableBouquet

end TopologyByExample
