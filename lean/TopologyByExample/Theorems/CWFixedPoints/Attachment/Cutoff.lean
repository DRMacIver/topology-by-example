/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Interval
public import Mathlib.Topology.Homotopy.Basic
import Mathlib.Topology.UrysohnsLemma

/-!
# Combining local homotopies

For a finite collection of disjoint closed sets, homotopies with a common
initial map can be combined to give a homotopy agreeing near each set with
its specified homotopy. We also extend a family defined near a closed set
by slowing it to a stop near the exterior.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X Y : Type} [TopologicalSpace X] [NormalSpace X] [TopologicalSpace Y]

/-- A cutoff equal to one near a closed set and zero near every point
outside a prescribed open neighbourhood. -/
theorem plateau {K U : Set X} (hk : IsClosed K) (ho : IsOpen U) (hs : K ⊆ U) :
    ∃ v : C(X, I), (∀ x ∈ K, ∀ᶠ y in 𝓝 x, v y = 1) ∧
      ∀ x ∉ U, ∀ᶠ y in 𝓝 x, v y = 0 := by
  obtain ⟨u, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl hk
    (disjoint_compl_left.mono_right hs)
  refine ⟨⟨fun x ↦ clamp (3 * u x - 1), by fun_prop⟩, ?_, ?_⟩
  · intro x hx
    have h : 2 / 3 < u x := by rw [h₁ hx]; norm_num
    filter_upwards [u.continuous.continuousAt.eventually (lt_mem_nhds h)] with y hy
    change 2 / 3 < u y at hy
    exact clamp_one (by linarith)
  · intro x hx
    have h : u x < 1 / 3 := by rw [h₀ hx]; norm_num
    filter_upwards [u.continuous.continuousAt.eventually (gt_mem_nhds h)] with y hy
    change u y < 1 / 3 at hy
    exact clamp_zero (by linarith)

/-- A local homotopy of a map extends to the whole space after shrinking
about a closed subset of the open domain. -/
theorem localize_homotopy {K U : Set X} (hk : IsClosed K) (ho : IsOpen U) (hs : K ⊆ U)
    (f : C(X, Y)) (P : C(I × U, Y)) (h₀ : ∀ x, P (0, x) = f x.val) :
    ∃ F : C(I × X, Y), (∀ x, F (0, x) = f x) ∧
      ∀ x ∈ K, ∀ᶠ y in 𝓝 x, ∃ hy : y ∈ U, ∀ t, F (t, y) = P (t, ⟨y, hy⟩) := by
  classical
  obtain ⟨v, hv, hv'⟩ := plateau hk ho hs
  let F (p : I × X) := if h : p.2 ∈ U then P (p.1 * v p.2, ⟨p.2, h⟩) else f p.2
  have ha (p : I × X) (hp : p.1 * v p.2 = 0) : F p = f p.2 := by
    unfold F
    split
    · rw [hp, h₀]
    rfl
  have hc : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro p
    by_cases h : p.2 ∈ U
    · let A : Set (I × X) := Prod.snd ⁻¹' U
      have hA : IsOpen A := ho.preimage continuous_snd
      have hc' : ContinuousOn F A := by
        rw [continuousOn_iff_continuous_domRestrict]
        have he : A.domRestrict F = fun q ↦ P (q.val.1 * v q.val.2, ⟨q.val.2, q.property⟩) :=
          funext fun q ↦ dite_eq_left q.property
        rw [he]
        fun_prop
      exact hc'.continuousAt (hA.mem_nhds h)
    apply (f.continuous.comp continuous_snd).continuousAt.congr
    filter_upwards [(continuousAt_snd (p := p)).eventually (hv' p.2 h)] with q hq
    exact (ha q (by rw [show v q.2 = 0 from hq, mul_zero])).symm
  refine ⟨⟨F, hc⟩, fun x ↦ ha (0, x) (zero_mul _), fun x hx ↦ ?_⟩
  filter_upwards [ho.mem_nhds (hs hx), hv x hx] with y hy hy'
  refine ⟨hy, fun t ↦ ?_⟩
  change F (t, y) = _
  simp only [F, dite_eq_left hy, hy', mul_one]

/-- Combine finitely many homotopies with a common starting value by
requiring agreement near disjoint closed sets. -/
theorem combine_homotopies {ι : Type} (s : Finset ι) {K : ι → Set X}
    (hk : ∀ i, IsClosed (K i)) (hd : Pairwise fun i j ↦ Disjoint (K i) (K j))
    (f : C(X, Y)) (P : ι → C(I × X, Y)) (h₀ : ∀ i x, P i (0, x) = f x) :
    ∃ F : C(I × X, Y), (∀ x, F (0, x) = f x) ∧
      ∀ i ∈ s, ∀ x ∈ K i, ∀ᶠ y in 𝓝 x, ∀ t, F (t, y) = P i (t, y) := by
  classical
  induction s using Finset.induction_on with
  | empty => exact ⟨f.comp .snd, fun _ ↦ rfl, fun i hi ↦ (Finset.notMem_empty _ hi).elim⟩
  | @insert i s hi ih =>
    obtain ⟨G, hG, hG'⟩ := ih
    have hc := s.finite_toSet.isClosed_biUnion (fun j _ ↦ hk j)
    have hs : K i ⊆ (⋃ j ∈ s, K j)ᶜ := by
      intro x hx h
      obtain ⟨j, hj, hx'⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd (show i ≠ j from fun h ↦ hi (h.symm ▸ hj))) hx hx'
    obtain ⟨v, hv, hv'⟩ := plateau (hk i) hc.isOpen_compl hs
    let a : C(X, I) := ⟨fun x ↦ clamp (1 - 2 * (v x : ℝ)), by fun_prop⟩
    let b : C(X, I) := ⟨fun x ↦ clamp (2 * (v x : ℝ) - 1), by fun_prop⟩
    let F (p : I × X) := if (v p.2 : ℝ) ≤ 1 / 2 then G (p.1 * a p.2, p.2)
      else P i (p.1 * b p.2, p.2)
    have hF : Continuous F := by
      refine Continuous.if_le (by fun_prop) (by fun_prop)
        (continuous_subtypeVal.comp (v.continuous.comp continuous_snd)) continuous_const ?_
      intro p hp
      change (v p.2 : ℝ) = 1 / 2 at hp
      have ha : a p.2 = 0 := clamp_zero (by linarith)
      have hb : b p.2 = 0 := clamp_zero (by linarith)
      rw [ha, hb, mul_zero, hG, h₀]
    refine ⟨⟨F, hF⟩, ?_, ?_⟩
    · intro x
      change F (0, x) = f x
      simp only [F, zero_mul, hG, h₀, ite_self]
    · intro j hj x hx
      rcases Finset.mem_insert.mp hj with rfl | hj
      · filter_upwards [hv x hx] with y hy t
        have hl : ¬ (v y : ℝ) ≤ 1 / 2 := by rw [hy]; norm_num
        have hb : b y = 1 := clamp_one (by rw [hy]; norm_num)
        change F (t, y) = _
        simp only [F, ite_eq_right hl, hb, mul_one]
      have hn : x ∉ (⋃ j ∈ s, K j)ᶜ := fun h ↦ h (mem_iUnion₂.mpr ⟨j, hj, hx⟩)
      filter_upwards [hv' x hn, hG' j hj x hx] with y hy hy' t
      have hl : (v y : ℝ) ≤ 1 / 2 := by rw [hy]; norm_num
      have ha : a y = 1 := clamp_one (by rw [hy]; norm_num)
      change F (t, y) = _
      simp only [F, ite_eq_left hl, ha, mul_one, hy']

end TopologyByExample.FixedPointIndex
