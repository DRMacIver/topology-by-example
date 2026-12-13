/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.SingularFibers.Oscillation

/-!
# Resolving closed sets at distinct heights

Over a compact totally disconnected parameter space times the interval, replace
certain points at countably many heights by copies of a fixed compactum.
Only one auxiliary coordinate can vary over any point. The resolution preserves
every subspace missing the chosen points, even if it is not closed.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.SingularFibers

variable {C : Type} [TopologicalSpace C]

/-- A sequence of closed sets, one per height, given by continuous nonnegative
functions vanishing exactly there. The union is dense in each vertical interval. -/
structure Levels (C : Type) [TopologicalSpace C] where
  /-- Defining functions of the closed sets. -/
  d : ℕ → C × unitInterval → ℝ
  /-- Each parameter is continuous. -/
  cont : ∀ n, Continuous (d n)
  /-- Only nonnegative parameters are used. -/
  nonneg : ∀ n p, 0 ≤ d n p
  /-- Each point has at most one free coordinate. -/
  unique : ∀ p m n, d m p = 0 → d n p = 0 → m = n
  /-- Each zero set meets a vertical line at most once. -/
  single : ∀ n c t s, d n (c, t) = 0 → d n (c, s) = 0 → t = s
  /-- Every open vertical interval contains a zero. -/
  dense : ∀ c x y, x < y → ∃ n t, x < t ∧ t < y ∧ d n (c, t) = 0

private theorem defining_function {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    {F : Set X} (hf : IsClosed F) :
    ∃ d : X → ℝ, Continuous d ∧ (∀ p, 0 ≤ d p) ∧ ∀ p, d p = 0 ↔ p ∈ F := by
  let := metrizableSpaceMetric X
  rcases F.eq_empty_or_nonempty with rfl | h
  · exact ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, by simp⟩
  · exact ⟨fun p ↦ Metric.infDist p F, Metric.continuous_infDist_pt _,
      fun _ ↦ Metric.infDist_nonneg, fun _ ↦ (hf.mem_iff_infDist_zero h).symm⟩

/-- Put the singularities over the chosen closed sets at distinct heights. -/
theorem levels_of_heights [MetrizableSpace C] {G : Set (C × unitInterval)}
    {r : ℕ → unitInterval} {D : ℕ → Set C} (hr : Function.Injective r)
    (hD : ∀ n, IsClosed (D n)) (hG : ∀ n c, c ∈ D n → (c, r n) ∉ G)
    (hd : ∀ (c : C) (x y : unitInterval), x < y → ∃ n, c ∈ D n ∧ x < r n ∧ r n < y) :
    ∃ l : Levels C, ∀ n p, p ∈ G → 0 < l.d n p := by
  choose d hc hn hz using fun n ↦ defining_function
    ((hD n).prod (isClosed_singleton (x := r n)))
  refine ⟨⟨d, hc, hn, ?_, ?_, ?_⟩, ?_⟩
  · intro p m n hm h
    exact hr (((hz m p).mp hm).2.symm.trans ((hz n p).mp h).2)
  · intro n c t s ht hs
    exact ((hz n _).mp ht).2.trans ((hz n _).mp hs).2.symm
  · intro c x y h
    obtain ⟨n, hc', hx, hy⟩ := hd c x y h
    exact ⟨n, r n, hx, hy, (hz n _).mpr ⟨hc', rfl⟩⟩
  · rintro n ⟨c, t⟩ hp
    refine lt_of_le_of_ne (hn n _) fun he ↦ ?_
    obtain ⟨hc', ht⟩ := (hz n _).mp he.symm
    change t = r n at ht
    exact hG n c hc' (ht ▸ hp)

namespace Levels

variable (l : Levels C) (o : Oscillation)

/-- A point of the resolution records the base point and all auxiliary values. -/
def resolution : Set ((C × unitInterval) × (ℕ → Cube)) :=
  {z | ∀ n, o.Allows (l.d n z.1) (z.2 n)}

/-- The resolution is closed, including above accumulation points of the chosen heights. -/
theorem closed_resolution : IsClosed (l.resolution o) := by
  unfold resolution
  rw [ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  let f : ((C × unitInterval) × (ℕ → Cube)) → ℝ × Cube := fun z ↦ (l.d n z.1, z.2 n)
  have hf : Continuous f :=
    ((l.cont n).comp continuous_fst).prodMk ((continuous_apply n).comp continuous_snd)
  have h := o.closed.preimage hf
  exact h

/-- A subspace missing the singularities lifts homeomorphically. -/
theorem lift {G : Set (C × unitInterval)} (h : ∀ n p, p ∈ G → 0 < l.d n p) :
    ∃ f : G → l.resolution o, IsEmbedding f := by
  let f : G → l.resolution o := fun p ↦
    ⟨(p.val, fun n ↦ o.g (l.d n p.val)), fun n ↦ Or.inr ⟨h n p.val p.property, rfl⟩⟩
  have hf : Continuous f :=
    (continuous_subtypeVal.prodMk (continuous_pi fun n ↦
      o.cont.comp_continuous ((l.cont n).comp continuous_subtypeVal)
        (fun p ↦ h n p.val p.property))).subtype_mk _
  exact ⟨f, IsEmbedding.of_comp hf (continuous_fst.comp continuous_subtypeVal)
    IsEmbedding.subtypeVal⟩

/-- Over a singularity at level `n`, that coordinate determines the whole point. -/
theorem eq_of_coord {z w : l.resolution o} (hp : z.val.1 = w.val.1)
    {n : ℕ} (hn : l.d n z.val.1 = 0) (he : z.val.2 n = w.val.2 n) : z = w := by
  refine Subtype.ext (Prod.ext hp (funext fun m ↦ ?_))
  by_cases h : m = n
  · exact h.symm ▸ he
  have hne : l.d m z.val.1 ≠ 0 := fun hm ↦ h (l.unique _ m n hm hn)
  have hw := w.property m
  rw [← hp] at hw
  exact ((z.property m).resolve_left fun ha ↦ hne ha.1).2.trans
    ((hw.resolve_left fun ha ↦ hne ha.1).2.symm)

end Levels

end TopologyByExample.OpenProblems.SingularFibers
