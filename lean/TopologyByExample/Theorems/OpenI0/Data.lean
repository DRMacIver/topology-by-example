/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.OpenI0.Polynomial
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compact sets of targets of finite approximations

Control both coefficient sizes and the set of positions of a fixed number
of atoms. Projection of the resulting closed conditions is compact in the
product of unit disks.


This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenI0

noncomputable section


open Metric

/-- The finite polynomial with a given tuple of coefficients and positions. -/
def tuple {m : ℕ} (c : Fin m → ℂ) (z : Fin m → Circle) : Trig where
  ι := Fin m
  c := c
  z := z

theorem tuple_mass {m : ℕ} {c : Fin m → ℂ} (z : Fin m → Circle) {K : ℝ}
    (hc : ∀ i, ‖c i‖ ≤ K) : (tuple c z).mass ≤ m * K := by
  change ∑ i, ‖c i‖ ≤ _
  simpa using Finset.sum_le_sum (s := Finset.univ) (fun i _ ↦ hc i)

/-- The ordinary approximation property for bounded functions on a set of integers. -/
def Raw (E : Set ℤ) : Prop :=
  ∀ f : E → ℂ, (∀ n, ‖f n‖ ≤ 1) → ∀ ε > (0 : ℝ),
    ∃ m : ℕ, ∃ c : Fin m → ℂ, ∃ z : Fin m → Circle, ∀ n : E,
      ‖f n - (tuple c z).eval n.val‖ ≤ ε

/-- The closed unit disk for the target function. -/
abbrev Disk := closedBall (0 : ℂ) 1

/-- Functions in the closed unit disk approximated by bounded coefficients with
a prescribed number and set of possible tuples of points on the circle. -/
def good (E : Set ℤ) (m : ℕ) (K : ℝ) (P : Set (Fin m → Circle)) : Set (E → Disk) :=
  {f | ∃ c : Fin m → ℂ, (∀ i, ‖c i‖ ≤ K) ∧ ∃ z ∈ P, ∀ n : E,
    ‖(f n).val - (tuple c z).eval n.val‖ ≤ 1 / 8}

variable {E : Set ℤ} {m : ℕ} {K : ℝ} {P : Set (Fin m → Circle)}

theorem norm_of_disk (x : Disk) : ‖x.val‖ ≤ 1 := by
  simpa only [dist_zero_right] using (mem_closedBall.mp x.property)

theorem disk_mem {z : ℂ} (hz : ‖z‖ ≤ 1) : z ∈ Disk := by
  simpa [Disk, Metric.mem_closedBall] using hz

theorem good_closed (hP : IsClosed P) : IsClosed (good E m K P) := by
  let A := closedBall (0 : ℂ) K
  let B := (E → Disk) × (Fin m → A) × P
  have : CompactSpace A := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : CompactSpace Disk := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : CompactSpace P := isCompact_iff_compactSpace.mp hP.isCompact
  let s := {b : B | ∀ n : E, ‖(b.1 n).val - (tuple
    (fun i ↦ (b.2.1 i).val) b.2.2.val).eval n.val‖ ≤ 1 / 8}
  have hc : IsClosed s := by
    simp only [s, B, ofPred_forall]
    refine isClosed_iInter fun n ↦ isClosed_le ?_ continuous_const
    simp only [Trig.eval, tuple, wave]
    refine Continuous.norm (Continuous.sub ?_ (continuous_finsetSum _ fun i _ ↦ ?_))
    · fun_prop
    refine Continuous.mul ?_ (continuous_subtypeVal.comp ?_)
    · exact continuous_subtypeVal.comp ((continuous_apply _).comp
        (continuous_fst.comp continuous_snd))
    exact ((continuous_apply i).comp
      (continuous_subtypeVal.comp (continuous_snd.comp continuous_snd))).zpow _
  have he : good E m K P = Prod.fst '' s := by
    ext f
    constructor
    · rintro ⟨c, hc, z, hz, h⟩
      have ha (i) : c i ∈ A := by simpa [A, Metric.mem_closedBall] using hc i
      exact ⟨⟨f, (fun i ↦ ⟨c i, ha i⟩), ⟨z, hz⟩⟩, h, rfl⟩
    · rintro ⟨⟨f, c, z⟩, h, rfl⟩
      exact ⟨fun i ↦ (c i).val, fun i ↦ by simpa only [dist_zero_right] using
        (mem_closedBall.mp (c i).property), z.val, z.property, h⟩
  rw [he]
  exact (hc.isCompact.image continuous_fst).isClosed

theorem good_interior {I : Type} [Countable I] {Q : I → Set (Fin m → Circle)}
    (hq : ∀ i, IsClosed (Q i)) (hc : P ⊆ ⋃ i, Q i)
    (hn : (interior (good E m K P)).Nonempty) :
    ∃ i, (interior (good E m K (Q i))).Nonempty := by
  have : CompactSpace Disk := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have hsub : good E m K P ⊆ ⋃ i, good E m K (Q i) := by
    rintro f ⟨c, ha, z, hz, h⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hz)
    exact mem_iUnion.mpr ⟨i, c, ha, z, hi, h⟩
  by_contra! he
  have hh (i) : IsNowhereDense (good E m K (Q i)) := by
    rw [IsNowhereDense, (good_closed (hq i)).closure_eq]
    exact he i
  exact (hn.mono (interior_mono hsub)).ne_empty
    (interior_iUnion_of_isClosed (fun i ↦ good_closed (hq i)) hh)

end
end TopologyByExample.OpenI0
