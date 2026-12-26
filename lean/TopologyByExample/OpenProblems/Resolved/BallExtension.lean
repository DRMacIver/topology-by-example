/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Tactic

/-!
# Extending maps over a ball in the complement of a closed set

Let `X` be a closed subset of a normed space `E` with connected complement, let `B ≠ E` be a set
with a point outside `B ∪ X`, and let `g` be a map which is defined on `E` except at finitely many
points outside `X`. Then the restriction of `g` to `X` extends to a continuous map on `B`. If `p`
is an exceptional point in the interior of a ball `D` in the complement of `X`, with centre `c`,
then one may replace `g` on `D` by its composition with the radial retraction of `D \ {c}` onto the
sphere. So the exceptional point `p` moves to `c`, and in finitely many steps out of `B`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Metric Filter

namespace TopologyByExample.OpenProblems.Resolved.DrilledSeparators

variable {E Y : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [TopologicalSpace Y]

/-- The map which is the identity outside a ball and the radial retraction to the sphere inside. -/
noncomputable def radial (c : E) (r : ℝ) (x : E) : E := c + (max 1 (r / ‖x - c‖)) • (x - c)

theorem radial_of_le {c x : E} {r : ℝ} (hr : 0 < r) (h : r ≤ ‖x - c‖) : radial c r x = x := by
  rw [radial, max_eq_left ((div_le_one (hr.trans_le h)).2 h), one_smul, add_sub_cancel]

theorem dist_radial_of_lt {c x : E} {r : ℝ} (hr : 0 < r) (hx : x ≠ c) (h : ‖x - c‖ < r) :
    dist (radial c r x) c = r := by
  have h0 : 0 < ‖x - c‖ := norm_pos_iff.2 (sub_ne_zero.2 hx)
  rw [radial, max_eq_right ((one_le_div h0).2 h.le), dist_eq_norm, add_sub_cancel_left, norm_smul,
    Real.norm_of_nonneg (by positivity), div_mul_cancel₀ _ h0.ne']

theorem continuousOn_radial (c : E) (r : ℝ) : ContinuousOn (radial c r) {c}ᶜ := by
  refine continuousOn_const.add ((continuousOn_const.sup (continuousOn_const.div
    (continuous_id.sub continuous_const).norm.continuousOn fun x hx ↦ ?_)).smul
    (continuous_id.sub continuous_const).continuousOn)
  exact (norm_pos_iff.2 (sub_ne_zero.2 hx)).ne'

/-- The map `g` on `X` extends to a map which is continuous outside the finite set `P`. -/
def Good (X : Set E) (g : E → Y) (P : Finset E) : Prop :=
  ∃ h : E → Y, ContinuousOn h (P : Set E)ᶜ ∧ EqOn h g X

omit [NormedSpace ℝ E] in
theorem Good.mono {X : Set E} {g : E → Y} {P Q : Finset E} (h : Good X g P) (hPQ : P ⊆ Q) :
    Good X g Q := by
  obtain ⟨h, h1, h2⟩ := h
  exact ⟨h, h1.mono (compl_subset_compl.2 (Finset.coe_subset.2 hPQ)), h2⟩

/-- An exceptional point in a small ball moves to the centre. -/
theorem Good.move [DecidableEq E] {X : Set E} {g : E → Y} {P : Finset E} {p c : E} {ε : ℝ}
    (h : Good X g (insert p P)) (hp : dist p c < ε) (hX : Disjoint (ball c ε) X) :
    Good X g (insert c P) := by
  obtain ⟨h, h1, h2⟩ := h
  obtain ⟨r, ⟨hr1, hr2⟩, hrP⟩ := (Ioo_infinite hp).exists_notMem_finset
    ((insert p P).image fun q ↦ dist q c)
  have hr : 0 < r := dist_nonneg.trans_lt hr1
  have hrP : ∀ q ∈ insert p P, dist q c ≠ r := fun q hq h ↦
    hrP (h ▸ Finset.mem_image_of_mem (fun q ↦ dist q c) hq)
  refine ⟨h ∘ radial c r, h1.comp ((continuousOn_radial c r).mono ?_) fun x hx hxP ↦ ?_,
    fun x hx ↦ ?_⟩
  · refine compl_subset_compl.2 (singleton_subset_iff.2 ?_)
    exact Finset.mem_coe.2 (Finset.mem_insert_self _ _)
  · have hx : x ∉ insert c P := hx
    have hxP : radial c r x ∈ insert p P := hxP
    rw [Finset.mem_insert, not_or] at hx
    by_cases hxr : ‖x - c‖ < r
    · exact hrP _ hxP (dist_radial_of_lt hr hx.1 hxr)
    · rw [radial_of_le hr (not_lt.1 hxr), Finset.mem_insert] at hxP
      rcases hxP with rfl | hxP
      · rw [← dist_eq_norm] at hxr
        exact hxr hr1
      · exact hx.2 hxP
  · have : r ≤ ‖x - c‖ := by
      by_contra! h
      rw [← dist_eq_norm] at h
      exact disjoint_left.1 hX (mem_ball.2 (h.trans hr2)) hx
    simp only [Function.comp_apply, radial_of_le hr this]
    exact h2 hx

/-- An exceptional point moves to every other point of a connected complement. -/
theorem Good.transport [DecidableEq E] {X : Set E} (hX : IsClosed X) (hXc : IsPreconnected Xᶜ)
    {g : E → Y} {p q : E} (hp : p ∉ X) (hq : q ∉ X) {P : Finset E} (h : Good X g (insert p P)) :
    Good X g (insert q P) := by
  refine hXc.induction₂' (fun p q ↦ ∀ P : Finset E, Good X g (insert p P) → Good X g (insert q P))
    (fun x hx ↦ ?_) (fun x y z _ _ _ h1 h2 P hP ↦ h2 P (h1 P hP)) hp hq P h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hX.isOpen_compl x hx
  refine mem_nhdsWithin_of_mem_nhds (mem_of_superset (ball_mem_nhds x (half_pos hε)) fun y hy ↦ ?_)
  have hy : dist y x < ε / 2 := hy
  refine ⟨fun P hP ↦ hP.move (ε := ε / 2) (by rwa [dist_comm]) ?_,
    fun P hP ↦ hP.move (ε := ε) (by linarith) ?_⟩
  · refine disjoint_left.2 fun z hz hzX ↦ hball (mem_ball.2 ?_) hzX
    linarith [dist_triangle z y x, mem_ball.1 hz]
  · exact disjoint_left.2 fun z hz hzX ↦ hball hz hzX

/-- A map with finitely many exceptional points outside `X` can be changed outside `X` to a map
which is continuous on `B`. -/
theorem exists_continuousOn {X B : Set E} (hX : IsClosed X) (hXc : IsPreconnected Xᶜ) {q : E}
    (hqX : q ∉ X) (hqB : q ∉ B) {g : E → Y} {P : Finset E} (hP : ∀ p ∈ P, p ∉ X)
    (hg : ContinuousOn g (P : Set E)ᶜ) : ∃ h : E → Y, ContinuousOn h B ∧ EqOn h g X := by
  classical
  have key : ∀ P : Finset E, (∀ p ∈ P, p ∉ X) → Good X g (P ∪ {q}) → Good X g {q} := by
    intro P
    induction P using Finset.induction_on with
    | empty => exact fun _ h ↦ h.mono (by simp)
    | insert p P _ ih =>
      intro hP h
      refine ih (fun x hx ↦ hP x (Finset.mem_insert_of_mem hx)) ?_
      rw [Finset.insert_union] at h
      refine (h.transport hX hXc (hP p (Finset.mem_insert_self _ _)) hqX).mono ?_
      intro x hx
      simp only [Finset.mem_insert, Finset.mem_union, Finset.mem_singleton] at hx ⊢
      tauto
  obtain ⟨h, h1, h2⟩ := key P hP (Good.mono (P := P) ⟨g, hg, fun _ _ ↦ rfl⟩
    Finset.subset_union_left)
  exact ⟨h, h1.mono fun x hx hxq ↦ hqB (by
    rw [Finset.coe_singleton, mem_singleton_iff] at hxq
    exact hxq ▸ hx), h2⟩

end TopologyByExample.OpenProblems.Resolved.DrilledSeparators
