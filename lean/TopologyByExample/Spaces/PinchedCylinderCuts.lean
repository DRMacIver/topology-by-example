/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedCylinders
public import TopologyByExample.Theorems.CutPoints
public import Mathlib.Topology.Perfect

/-!
# Cut points of pinched cylinders

For a dense marking the pinched cylinder has a cut point precisely when
its base has an isolated point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Filter

namespace TopologyByExample.PinchedCylinder

variable {X : Type*} [TopologicalSpace X] [T1Space X] (d : ℕ → X)

/-- Below the pinches the line at an isolated point admits a cut. -/
theorem hasCutPoint (hd : DenseRange d) (hx : ∃ x : X, IsOpen ({x} : Set X)) :
    HasCutPoint (Space d) := by
  obtain ⟨x, hx⟩ := hx
  let p := mk d (x, -1)
  let U := mk d '' ({x} ×ˢ Iio (-1 : ℝ))
  let F := mk d '' ({x} ×ˢ Iic (-1 : ℝ))
  have hF : IsClosed F := isClosedMap_mk d _ (isClosed_singleton.prod isClosed_Iic)
  have hU : IsOpen U := by
    let S := ({x} ×ˢ Iio (-1 : ℝ))
    change IsOpen (mk d '' S)
    apply (isQuotientMap_mk d).isOpen_preimage.mp
    have hh : mk d ⁻¹' (mk d '' S) = S := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro q ⟨⟨y, t⟩, ⟨hy, ht⟩, he⟩
      rcases (mk_eq_mk d).mp he with rfl | ⟨n, hn, _⟩
      · exact ⟨hy, ht⟩
      have hne : t = (n : ℝ) := by
        rcases hn with h | h <;> exact congrArg Prod.snd h
      exact absurd (show t < -1 from ht) (by rw [hne]; linarith [Nat.cast_nonneg (α := ℝ) n])
    rw [hh]
    exact hx.prod isOpen_Iio
  have hcov : ({p}ᶜ : Set (Space d)) ⊆ U ∪ Fᶜ := by
    intro z hz
    by_cases hf : z ∈ F
    · obtain ⟨⟨y, t⟩, ⟨hy, ht⟩, rfl⟩ := hf
      change y = x at hy
      subst y
      rcases lt_or_eq_of_le (show t ≤ -1 from ht) with h | rfl
      · exact .inl ⟨(x, t), ⟨rfl, h⟩, rfl⟩
      exact (hz rfl).elim
    exact .inr hf
  have hn {s : ℝ} (hs : s ≠ -1) : mk d (x, s) ∈ ({p}ᶜ : Set (Space d)) :=
    fun he ↦ hs (congrArg (height d) (show mk d (x, s) = p from he))
  have hz : mk d (x, 0) ∈ Fᶜ := by
    rintro ⟨⟨y, t⟩, ⟨_, ht⟩, he⟩
    have ht' : t = 0 := congrArg (height d) he
    exact absurd (show t ≤ -1 from ht) (by linarith)
  have := preconnectedSpace d hd
  refine ⟨p, fun h ↦ ?_⟩
  obtain ⟨_, _, ⟨q, hq, rfl⟩, hf⟩ := h U Fᶜ hU hF.isOpen_compl hcov
    ⟨_, hn (s := -2) (by norm_num), (x, -2), ⟨rfl, by norm_num⟩, rfl⟩
    ⟨_, hn (s := 0) (by norm_num), hz⟩
  exact hf ⟨q, ⟨hq.1, le_of_lt hq.2⟩, rfl⟩

/-- Above a deleted point all sufficiently late marked lines still meet in succession. -/
theorem preconnected_compl_singleton [PerfectSpace X] (hd : DenseRange d) (p : Space d) :
    IsPreconnected ({p}ᶜ : Set (Space d)) := by
  classical
  obtain ⟨N, hN⟩ := exists_nat_gt (height d p)
  let B := Prod.fst '' (mk d ⁻¹' {p})
  let I (n : ℕ) := if d (N + n) ∈ B then Ioi (height d p) else (univ : Set ℝ)
  let L (n : ℕ) := (fun t : ℝ ↦ mk d (d (N + n), t)) '' I n
  have hL (n : ℕ) : IsPreconnected (L n) := by
    have hI : IsPreconnected (I n) := by
      unfold I
      split
      · exact isPreconnected_Ioi
      exact isPreconnected_univ
    exact hI.image _ (continuous_line d _).continuousOn
  have hI (n m : ℕ) : ((N + m : ℕ) : ℝ) ∈ I n := by
    unfold I
    split
    · exact hN.trans_le (Nat.cast_le.mpr (Nat.le_add_right N m))
    exact mem_univ _
  have hc : IsPreconnected (⋃ n, L n) := by
    refine IsPreconnected.iUnion_of_chain hL fun n ↦ ?_
    exact ⟨_, ⟨_, hI n n, rfl⟩, _, hI (n + 1) n, (pinch d (N + n)).symm⟩
  have hs : (⋃ n, L n) ⊆ ({p}ᶜ : Set (Space d)) := by
    intro z hz
    obtain ⟨n, t, ht, rfl⟩ := mem_iUnion.mp hz
    intro he
    change mk d (d (N + n), t) = p at he
    have hb : d (N + n) ∈ B := ⟨_, he, rfl⟩
    rw [show I n = Ioi (height d p) from by simp [I, hb]] at ht
    exact (show height d p < t from ht).ne (congrArg (height d) he.symm)
  have hB : B.Finite := (finite_fibre d p).image _
  have : ∀ x : X, NeBot (𝓝[≠] x) := perfectSpace_iff_forall_not_isolated.mp inferInstance
  have ha := Dense.sdiff_finite hd (hB.union ((finite_Iio N).image d))
  have hD : Dense (⋃ n, L n) := by
    refine ((surjective_mk d).denseRange.dense_image (continuous_mk d)
      (ha.prod (dense_univ (X := ℝ)))).mono ?_
    rintro _ ⟨⟨x, t⟩, ⟨⟨⟨m, rfl⟩, hx⟩, _⟩, rfl⟩
    have hle : N ≤ m := not_lt.mp fun h ↦ hx (.inr ⟨m, h, rfl⟩)
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hle
    have hb : d (N + n) ∉ B := fun h ↦ hx (.inl h)
    exact mem_iUnion.mpr ⟨n, t, by simp [I, hb], rfl⟩
  exact hc.subset_closure hs (fun x _ ↦ hD x)

/-- A dense sequence on a base without isolated points yields a space without cut points. -/
theorem not_hasCutPoint [PerfectSpace X] (hd : DenseRange d) :
    ¬HasCutPoint (Space d) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (preconnected_compl_singleton d hd p)

/-- For dense markings cut points exist exactly when the base has an isolated point. -/
theorem hasCutPoint_iff (hd : DenseRange d) :
    HasCutPoint (Space d) ↔ ∃ x : X, IsOpen ({x} : Set X) := by
  refine ⟨fun h ↦ ?_, hasCutPoint d hd⟩
  by_contra! hx
  have : PerfectSpace X := perfectSpace_iff_forall_not_isolated.mpr fun x ↦
    ⟨fun he ↦ hx x ((isOpen_singleton_iff_punctured_nhds x).mpr he)⟩
  exact not_hasCutPoint d hd h

end TopologyByExample.PinchedCylinder
