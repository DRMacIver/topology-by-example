/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Schedule
public import TopologyByExample.Theorems.ChartDiagonal.Past
public import TopologyByExample.Theorems.ChartDiagonal.Steep

/-!
# Combining the earlier choices

The earlier charts lie in a single metrizable strip. A partition of
unity gives a common coordinate there. On the lower half-plane there
are no positive rays to test, and at every other old point the local
estimates follow from a previous chart.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open NormalSurface SpecialAronszajn

open TopologicalSpace
-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)

/-- Requirements imposed on the translation at one stage. -/
structure Ready (e : Plan) (i : Stage) (g : Point → ℝ) : Prop where
  steep : ∀ p ∈ (e.row i).domain, SteepAt g p
  captured : ∀ D ∈ requests e i, Reaches (origin e i) D →
    Captured (e.row i) (origin e i) g D

/-- The translations on the earlier strips agree up to continuous
functions on their common domains. -/
structure History (e : Plan) (i : Stage) (G : Iio i → Point → ℝ) : Prop where
  ready : ∀ j : Iio i, Ready e j (G j)
  change : ∀ j k, j < k → ContinuousOn (G k - G j) (e.row j).domain

variable {i : Stage} {G : Iio i → Point → ℝ}

/-- The transition functions in either order. -/
theorem History.both (h : History e i G) (j k : Iio i) :
    ContinuousOn (G j - G k) ((e.row j).domain ∩ (e.row k).domain) := by
  rcases lt_trichotomy j k with hj | rfl | hk
  · rw [← neg_sub]
    exact (h.change _ _ hj).neg.mono inter_subset_left
  · rw [sub_self]
    exact continuousOn_const
  exact (h.change _ _ hk).mono inter_subset_right

include ht

theorem History.join (h : History e i G) :
    ∃ g : Point → ℝ, ∀ j : Iio i, ContinuousOn (g - G j) (e.row j).domain := by
  let U (j : Iio i) := (e.row j).domain
  have hs : ⋃ j, U j ⊆ (e.row i).domain :=
    iUnion_subset fun j ↦ (e.extendsOfLE j.property.le).sub
  have hm := ((e.coord_embedding ht i).comp (IsEmbedding.inclusion hs)).metrizableSpace
  exact glue_union U (fun _ ↦ e.isOpen_domain ht _) hm G h.both

/-- A translation agreeing with the previous ones up to continuous
functions already satisfies the estimates at old points. -/
theorem History.old (h : History e i G) {g : Point → ℝ}
    (hg : ∀ j : Iio i, ContinuousOn (g - G j) (e.row j).domain)
    (p : Point) (hp : p ∈ (e.row i).domain) (hx : p.x ≠ origin e i) :
    SteepAt g p := by
  rw [(e.entry i).domain] at hp
  rcases hp with hy | hr
  · have ho : IsOpen base.domain := isOpen_lt (e.continuous_collapse ht).snd continuous_const
    exact fun _ _ _ _ ↦ ⟨_, ho.mem_nhds (base_mem.mpr hy),
      fun _ _ _ hu _ h₁ _ ↦ (hu.not_gt (base_mem.mp h₁)).elim⟩
  have hne : e.rank p.x ≠ i := fun he ↦ hx (e.rank.eq_symm_apply.mpr he)
  let j : Iio i := ⟨_, hr.lt_of_ne hne⟩
  have hj : p ∈ (e.row j).domain := e.covers p
  exact (h.ready j).steep p hj |>.change
    ((hg j).continuousAt ((e.isOpen_domain ht j).mem_nhds hj))

end TopologyByExample.ChartDiagonal
