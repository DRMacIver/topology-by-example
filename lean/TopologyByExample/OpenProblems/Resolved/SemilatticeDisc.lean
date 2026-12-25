/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Order.Zorn
import TopologyByExample.Theorems.PuncturedLoops

/-!
# Maximal elements of topological semilattices, and discs through them

A continuous, commutative, associative and idempotent operation on a nonempty compact Hausdorff
space has a *maximal* point `p`: a product equals `p` only if both factors do
(`exists_maximal_point`). By the plane case of Brouwer's theorem no such point can have a disc
through it which is "stable", in the sense that a map from the space to the plane carries the disc
identically to a neighbourhood of `0` and takes the value `0` near `p` only at `p`
(`false_of_stable_disc`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.CubicalHouse

/-- A topological semilattice on a nonempty compact Hausdorff space has a point which is a product
only of itself with itself. -/
public theorem exists_maximal_point {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [Nonempty X] (m : X × X → X) (hm : Continuous m) (hi : ∀ x, m (x, x) = x)
    (hc : ∀ x y, m (x, y) = m (y, x)) (ha : ∀ x y z, m (x, m (y, z)) = m (m (x, y), z)) :
    ∃ p, ∀ y z, m (y, z) = p → y = p ∧ z = p := by
  let r : X → X → Prop := fun x y ↦ m (x, y) = x
  have htrans : ∀ {a b c}, r a b → r b c → r a c := by
    intro a b c hab hbc
    change m (a, c) = a
    have h : m (a, m (b, c)) = m (m (a, b), c) := ha a b c
    rw [show m (b, c) = b from hbc, show m (a, b) = a from hab] at h
    exact h.symm
  obtain ⟨p, hp⟩ : ∃ p, ∀ a, r p a → r a p := by
    refine exists_maximal_of_chains_bounded (fun c hcc ↦ ?_) htrans
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨Classical.arbitrary X, fun a h ↦ h.elim⟩
    have hcl : ∀ a : c, IsClosed {y | m ((a : X), y) = a} := fun a ↦
      isClosed_eq (hm.comp (by fun_prop)) continuous_const
    have : (⋂ a : c, {y | m ((a : X), y) = a}).Nonempty := by
      have : Nonempty c := hne.to_subtype
      refine IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed _ ?_ ?_
        (fun a ↦ (hcl a).isCompact) hcl
      · intro a b
        rcases eq_or_ne (a : X) b with h | h
        · exact ⟨a, Subset.rfl, by rw [Subtype.ext h]⟩
        rcases hcc a.property b.property h with h | h
        · exact ⟨b, fun y hy ↦ htrans h hy, Subset.rfl⟩
        · exact ⟨a, Subset.rfl, fun y hy ↦ htrans h hy⟩
      · exact fun a ↦ ⟨a, hi a⟩
    obtain ⟨y, hy⟩ := this
    exact ⟨y, fun a ha' ↦ mem_iInter.1 hy ⟨a, ha'⟩⟩
  have key : ∀ y z, m (y, z) = p → y = p := by
    intro y z h
    have h1 : r p y := by
      change m (p, y) = p
      rw [hc, ← h, ha, hi]
    have h2 : m (y, p) = y := hp y h1
    rw [← h2, hc]
    exact h1
  exact ⟨p, fun y z h ↦ ⟨key y z h, key z y (by rw [hc, h])⟩⟩

open TopologyByExample.OpenProblems.Solutions.TbeOp4583 in
/-- No stable disc passes through a maximal point of a semilattice operation. -/
public theorem false_of_stable_disc {E : Type*} [TopologicalSpace E] {X : Set E}
    (m : X × X → X) (hm : Continuous m) (hi : ∀ x, m (x, x) = x) (p : X)
    (hp : ∀ y z, m (y, z) = p → y = p ∧ z = p) (φ : ℝ × ℝ → E) (hφ : Continuous φ)
    (hφ0 : φ (0, 0) = p) {δ : ℝ} (hδ : 0 < δ) (hφX : ∀ w : ℝ × ℝ, |w.1| ≤ δ → |w.2| ≤ δ → φ w ∈ X)
    (ψ : E → ℝ × ℝ) (hψ : Continuous ψ) (hψφ : ∀ w, ψ (φ w) = w) {U : Set E} (hU : U ∈ 𝓝 (p : E))
    (hψ0 : ∀ q ∈ X, q ∈ U → ψ q = (0, 0) → q = p) : False := by
  classical
  -- the disc as a map into `X`
  let T : Set (ℝ × ℝ) := {w | |w.1| ≤ δ ∧ |w.2| ≤ δ}
  let g : T → X := fun w ↦ ⟨φ w, hφX w w.property.1 w.property.2⟩
  have hg : Continuous g := (hφ.comp continuous_subtypeVal).subtype_mk _
  let o : T := ⟨(0, 0), by simp [T, hδ.le]⟩
  have hgo : g o = p := Subtype.ext hφ0
  have hG : Tendsto (fun w : T × T ↦ ((m (g w.1, g w.2) : X) : E)) (𝓝 (o, o)) (𝓝 (p : E)) := by
    have hcont : Continuous fun w : T × T ↦ ((m (g w.1, g w.2) : X) : E) :=
      continuous_subtypeVal.comp (hm.comp ((hg.comp continuous_fst).prodMk
        (hg.comp continuous_snd)))
    have := hcont.tendsto (o, o)
    simpa only [hgo, hi] using this
  obtain ⟨ε, hε, hεU⟩ := Metric.eventually_nhds_iff.1 (hG.eventually hU)
  obtain ⟨c, hc0, hcδ, hcε⟩ : ∃ c : ℝ, 0 < c ∧ c ≤ δ ∧ c < ε :=
    ⟨min δ (ε / 2), lt_min hδ (half_pos hε), min_le_left _ _,
      (min_le_right _ _).trans_lt (half_lt_self hε)⟩
  -- the two factors
  let A : unitInterval × SquareBdy → ℝ × ℝ := fun x ↦
    (c * ((1 - x.1) * x.2.val.1), c * ((1 - x.1) * x.2.val.2))
  let B : unitInterval × SquareBdy → ℝ × ℝ := fun x ↦
    (c * (max 0 (1 - 2 * (x.1 : ℝ)) * x.2.val.1 + max 0 (2 * (x.1 : ℝ) - 1)),
      c * (max 0 (1 - 2 * (x.1 : ℝ)) * x.2.val.2))
  have hA : Continuous A := by fun_prop
  have hB : Continuous B := by fun_prop
  have hbd : ∀ u : SquareBdy, |u.val.1| ≤ 1 ∧ |u.val.2| ≤ 1 := fun u ↦
    ⟨(le_max_left _ _).trans u.property.le, (le_max_right _ _).trans u.property.le⟩
  have hmul : ∀ s t : ℝ, |s| ≤ 1 → |c * (t * s)| ≤ c * |t| := by
    intro s t hs
    rw [abs_mul, abs_mul, abs_of_pos hc0]
    exact mul_le_mul_of_nonneg_left (mul_le_of_le_one_right (abs_nonneg _) hs) hc0.le
  have hAc : ∀ x, |(A x).1| ≤ c ∧ |(A x).2| ≤ c := by
    intro x
    have h : |1 - (x.1 : ℝ)| ≤ 1 := abs_le.2
      ⟨by linarith [x.1.property.2], by linarith [x.1.property.1]⟩
    have h' : c * |1 - (x.1 : ℝ)| ≤ c := mul_le_of_le_one_right hc0.le h
    exact ⟨(hmul _ _ (hbd x.2).1).trans h', (hmul _ _ (hbd x.2).2).trans h'⟩
  have hBc : ∀ x, |(B x).1| ≤ c ∧ |(B x).2| ≤ c := by
    intro x
    have h0 := x.1.property.1
    have h1 := x.1.property.2
    obtain ⟨h2, h3⟩ := hbd x.2
    rcases le_total (x.1 : ℝ) (1 / 2) with h | h
    · have e1 : max 0 (1 - 2 * (x.1 : ℝ)) = 1 - 2 * x.1 := max_eq_right (by linarith)
      have e2 : max 0 (2 * (x.1 : ℝ) - 1) = 0 := max_eq_left (by linarith)
      have h4 : |1 - 2 * (x.1 : ℝ)| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
      have h' : c * |1 - 2 * (x.1 : ℝ)| ≤ c := mul_le_of_le_one_right hc0.le h4
      simp only [B, e1, e2, add_zero]
      exact ⟨(hmul _ _ h2).trans h', (hmul _ _ h3).trans h'⟩
    · have e1 : max 0 (1 - 2 * (x.1 : ℝ)) = 0 := max_eq_left (by linarith)
      have e2 : max 0 (2 * (x.1 : ℝ) - 1) = 2 * x.1 - 1 := max_eq_right (by linarith)
      simp only [B, e1, e2, zero_mul, zero_add, mul_zero, abs_zero]
      refine ⟨?_, hc0.le⟩
      rw [abs_mul, abs_of_pos hc0]
      exact mul_le_of_le_one_right hc0.le (abs_le.2 ⟨by linarith, by linarith⟩)
  have hAT : ∀ x, A x ∈ T := fun x ↦ ⟨(hAc x).1.trans hcδ, (hAc x).2.trans hcδ⟩
  have hBT : ∀ x, B x ∈ T := fun x ↦ ⟨(hBc x).1.trans hcδ, (hBc x).2.trans hcδ⟩
  let P : unitInterval × SquareBdy → X := fun x ↦ m (g ⟨A x, hAT x⟩, g ⟨B x, hBT x⟩)
  have hP : Continuous P := hm.comp ((hg.comp (hA.subtype_mk _)).prodMk (hg.comp (hB.subtype_mk _)))
  have hPU : ∀ x, (P x : E) ∈ U := by
    intro x
    refine hεU (y := (⟨A x, hAT x⟩, ⟨B x, hBT x⟩)) ?_
    have hd : ∀ w : ℝ × ℝ, |w.1| ≤ c → |w.2| ≤ c → dist w (0, 0) < ε := by
      intro w h1 h2
      rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero]
      exact (max_le h1 h2).trans_lt hcε
    rw [Prod.dist_eq]
    exact max_lt (hd _ (hAc x).1 (hAc x).2) (hd _ (hBc x).1 (hBc x).2)
  have hg_inj : ∀ w : T, g w = p → (w : ℝ × ℝ) = (0, 0) := by
    intro w hw
    have h1 : φ w = φ (0, 0) := by rw [hφ0, ← hw]
    rw [← hψφ w, h1, hψφ]
  have hne : ∀ x, ψ (P x) ≠ (0, 0) := by
    intro x h0
    obtain ⟨h1, h2⟩ := hp _ _ (Subtype.ext (hψ0 _ (P x).property (hPU x) h0))
    have hA0 : A x = (0, 0) := hg_inj _ h1
    have hB0 : B x = (0, 0) := hg_inj _ h2
    simp only [A, B, Prod.mk.injEq, mul_eq_zero, hc0.ne', false_or] at hA0 hB0
    have hx : (1 - (x.1 : ℝ)) = 0 := by
      by_contra hx
      have h3 : x.2.val.1 = 0 := hA0.1.resolve_left hx
      have h4 : x.2.val.2 = 0 := hA0.2.resolve_left hx
      have := x.2.property
      rw [h3, h4] at this
      norm_num at this
    have hx1 : (x.1 : ℝ) = 1 := by linarith
    rw [hx1] at hB0
    norm_num at hB0
  refine squareBdy_not_nullhomotopic_in_puncturedPlane
    ⟨fun x ↦ ((ψ (P x)).1 / c, (ψ (P x)).2 / c), ?_, ?_, ?_, ?_⟩
  · have : Continuous fun x ↦ ψ (P x) := hψ.comp (continuous_subtypeVal.comp hP)
    exact (this.fst.div_const c).prodMk (this.snd.div_const c)
  · intro t u h
    simp only [Prod.mk.injEq, div_eq_zero_iff, hc0.ne', or_false] at h
    exact hne (t, u) (Prod.ext h.1 h.2)
  · intro u
    have hAB : B (0, u) = A (0, u) := by simp [A, B]
    have h1 : P (0, u) = g ⟨A (0, u), hAT _⟩ := by
      simp only [P, hAB, hi]
    have h2 : ψ (P (0, u)) = A (0, u) := by
      rw [h1]
      exact hψφ _
    change ((ψ (P (0, u))).1 / c, (ψ (P (0, u))).2 / c) = u.val
    rw [h2]
    simp [A, hc0.ne']
  · have u₀ : SquareBdy := ⟨(1, 0), by simp⟩
    refine ⟨((ψ (P (1, u₀))).1 / c, (ψ (P (1, u₀))).2 / c), fun u ↦ ?_⟩
    have hAe : A (1, u) = A (1, u₀) := by simp [A]
    have hBe : B (1, u) = B (1, u₀) := by norm_num [B]
    have : P (1, u) = P (1, u₀) := by simp only [P, hAe, hBe]
    change ((ψ (P (1, u))).1 / c, (ψ (P (1, u))).2 / c) = _
    rw [this]

end TopologyByExample.OpenProblems.Resolved.CubicalHouse
