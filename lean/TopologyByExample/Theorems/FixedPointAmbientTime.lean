/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointAmbientClosure
public import Mathlib.Topology.UnitInterval

/-!
# Following one time interval by successive chart changes

Advance the time separately at each parameter. A finite family of
cutoffs allows one chart core to be used at each step. At the end
each parameter has reached the required time or remained stationary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {P X : Type} [TopologicalSpace P] [CompactSpace P]
  [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Advancing by a fraction of a time interval moves the parameter
by at most the length of the interval. -/
theorem dist_convexComb_le (t s u : I) : dist (Icc.convexComb t s u) t ≤ dist s t := by
  change dist ((1 - (u : ℝ)) * t + u * s) (t : ℝ) ≤ dist (s : ℝ) (t : ℝ)
  rw [Real.dist_eq, Real.dist_eq,
    show (1 - (u : ℝ)) * t + u * s - t = u * (s - t : ℝ) by ring,
    abs_mul, abs_of_nonneg u.property.1]
  exact mul_le_of_le_one_left (abs_nonneg _) u.property.2

/-- Follow a homotopy over one interval using cutoffs for finitely
many chart cores containing the corresponding tracks. -/
theorem AmbientLimit.advance {b : P → X} {O : Set X} (hm : 4 ≤ m) (hb : OnChartLines m b)
    {J : I → P → X} (hJ : Continuous fun p : I × P ↦ J p.1 p.2)
    {t s : I} (ht : AmbientLimit O b (J t))
    {ι : Type} (S : Finset ι) (e : ι → V → X) (β : ι → P → I)
    (he : ∀ i, IsOpenEmbedding (e i) ∧ range (e i) ⊆ O ∧ Continuous (β i))
    (hcov : ∀ x, (∀ u, J u x = J s x) ∨ ∃ i ∈ S, β i x = 1)
    (hcore : ∀ i ∈ S, ∀ x, β i x ≠ 0 → ∀ u,
      J (Icc.convexComb t s u) x ∈ e i '' closedBall 0 (1 / 64)) :
    AmbientLimit O b (J s) := by
  classical
  let f (a : P → I) (x : P) := J (Icc.convexComb t s (a x)) x
  have hf (a : P → I) (ha : Continuous a) : Continuous (f a) :=
    hJ.comp (((Icc.continuous_convexComb t s).comp ha).prodMk continuous_id)
  have aux (F : Finset ι) (hF : F ⊆ S) :
      ∃ a : P → I, Continuous a ∧ (∀ i ∈ F, ∀ x, β i x = 1 → a x = 1) ∧
        AmbientLimit O b (f a) := by
    induction F using Finset.induction_on with
    | empty =>
      refine ⟨fun _ ↦ 0, continuous_const, by simp, ?_⟩
      simpa only [f, Icc.convexComb_zero] using ht
    | @insert i F _ ih =>
      have hi := hF (Finset.mem_insert_self i F)
      obtain ⟨a, ha, ha', h⟩ := ih ((Finset.subset_insert _ _).trans hF)
      let c (x : P) := max (a x) (β i x)
      have hc : Continuous c := ha.max (he i).2.2
      refine ⟨c, hc, fun j hj x hx ↦ ?_, ?_⟩
      · rcases Finset.mem_insert.mp hj with rfl | h'
        · unfold c
          rw [hx, max_eq_right (show a x ≤ (1 : I) from (a x).property.2)]
        · unfold c
          rw [ha' j h' x hx, max_eq_left (show β i x ≤ (1 : I) from (β i x).property.2)]
      refine h.change hm hb (he i).1 (he i).2.1 (hf c hc) (fun x hx ↦ ?_)
      have hn : β i x ≠ 0 := by
        intro hz
        have hcx : c x = a x := by simp [c, hz]
        exact hx (by unfold f; rw [hcx])
      exact ⟨hcore i hi x hn (a x), hcore i hi x hn (c x)⟩
  obtain ⟨a, -, ha, h⟩ := aux S (Finset.Subset.refl _)
  have heq : f a = J s := by
    ext x
    rcases hcov x with hx | ⟨i, hi, hx⟩
    · exact hx _
    unfold f
    rw [ha i hi x hx, Icc.convexComb_one]
  rwa [heq] at h

end TopologyByExample.FixedPointIndex
