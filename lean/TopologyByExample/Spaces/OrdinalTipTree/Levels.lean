/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTipTree.Closed

/-!
# The top level and finite lower levels of the ordinal tree

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalTipTree

noncomputable section

open EndTree
open scoped unitInterval

/-- A choice of ray representing each point. -/
def branch (x : Space) : OmegaOne := (exists_ray x).choose

/-- The height on the representing ray is independent of its choice. -/
def level (x : Space) : I := (exists_ray x).choose_spec.choose

theorem rep (x) : ray (branch x) (level x) = x :=
  (exists_ray x).choose_spec.choose_spec

@[simp] theorem level_ray (a t) : level (ray a t) = t :=
  (ray_eq_iff.mp (rep (ray a t))).1

theorem continuous_level : Continuous level := by
  refine continuous_def.mpr fun U hU ↦ (isOpen_iff _).mpr ⟨?_, fun a ↦ ?_⟩
  · rw [← preimage_comp, show level ∘ tip = fun _ ↦ 1 by exact funext fun a ↦ level_ray a 1]
    exact hU.preimage continuous_const
  · rw [← preimage_comp, show level ∘ ray a = id by exact funext (level_ray a)]
    exact hU

theorem tips : {x | level x = 1} = range tip := by
  ext x
  constructor
  · intro hx
    exact ⟨branch x, show ray (branch x) 1 = x by rw [← (show level x = 1 from hx), rep]⟩
  · rintro ⟨a, rfl⟩
    exact level_ray a 1

theorem tips_disconnected : IsTotallyDisconnected {x | level x = 1} := by
  rw [tips]
  exact tip_closed.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

theorem lower_discrete {z : I} (hz : z ≠ 1) : DiscreteTopology {x | level x = z} := by
  have closed (A : Set Space) (hA : A ⊆ {x | level x = z}) : IsClosed A := by
    refine (isClosed_iff _).mpr ⟨Set.Subsingleton.isClosed ?_, fun a ↦ Set.Subsingleton.isClosed ?_⟩
    · intro a ha _ _
      exact (hz ((show level (tip a) = z from hA ha).symm.trans (level_ray a 1))).elim
    · intro s hs t ht
      have h₁ : level (ray a s) = z := hA hs
      have h₂ : level (ray a t) = z := hA ht
      simpa only [level_ray] using h₁.trans h₂.symm
  apply discreteTopology_iff_forall_isClosed.mpr
  intro S
  have h := closed _ (Subtype.coe_image_subset {x | level x = z} S)
  rw [← preimage_image_eq S Subtype.val_injective]
  exact h.preimage continuous_subtypeVal

/-- Each level below the tips is finite, indexed by a bounded initial
segment of the binary code. -/
theorem lower_finite {z : I} (hz : z ≠ 1) : {x | level x = z}.Finite := by
  obtain ⟨k, hk⟩ := exists_lt_lev (lt_of_le_of_ne z.property.2 fun h ↦ hz (Subtype.ext h))
  let F : (Fin k → Bool) → Tree :=
    fun v ↦ pt (fun n ↦ if h : n < k then v ⟨n, h⟩ else false) z
  refine ((finite_range F).preimage inj.injOn).subset ?_
  intro x hx
  obtain ⟨a, t, rfl⟩ := exists_ray x
  change level (ray a t) = z at hx
  rw [level_ray] at hx
  subst t
  refine ⟨fun n ↦ code a n, ?_⟩
  rw [point_ray]
  refine pt_eq_iff.mpr ⟨rfl, fun n hn ↦ ?_⟩
  exact dite_eq_left (lev_strictMono.lt_iff_lt.mp (hn.trans hk))

end

end TopologyByExample.OrdinalTipTree
