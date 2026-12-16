/-
Copyright (c) 2026 Evgenii Pavlov, Deklan Webster, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.Analysis.InnerProductSpace.Spectrum
public import Mathlib.Analysis.Normed.Group.InfiniteSum
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.List.GetD
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype
import Mathlib.MeasureTheory.Covering.BesicovitchVectorSpace
import Mathlib.MeasureTheory.Function.LpSpace.ContinuousFunctions
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Instances.AddCircle.Defs
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.Spaces.MooreLSpace.KroneckerUniform
public import TopologyByExample.Spaces.MooreLSpace.Walks
import TopologyByExample.Theorems.CompactAbelian.L2ConvolutionBasic
public import TopologyByExample.Theorems.Consolidated.DoubleMidset
public import TopologyByExample.Theorems.Consolidated.GeneralPart11
public import TopologyByExample.Theorems.Consolidated.TbeOp0149
public import TopologyByExample.Theorems.Consolidated.TbeOp0322

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.GeneralPart12`

Consolidated from 14 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Shani/Analytic.lean
section _Consolidated_001

/-!
# Shani's two-column coloring of the countable ordinals

This formalizes Theorem 14 of Assaf Shani, *On Moore's partition*. A color records which
semicircle contains the sum of a row angle multiplied by its oscillation and a column angle.
Two distinct column indices give a difference of angles outside the 2-torsion subgroup,
even when a row index coincides with one of them. This lets each row realize all four pairs
of colors. A compactness argument makes a finite Kronecker bound persist on a neighborhood
of the row angles. Countable bases provide the tags required by the oscillation theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Filter
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OpenProblems.Solutions.ShaniAnalytic

/-- The additive circle of circumference one. -/
abbrev C := UnitAddCircle

/-- The upper semicircle has color true. Its left endpoint belongs to it. -/
noncomputable def bit (x : C) : Bool := decide (1 / 2 ≤ (AddCircle.equivIco (1 : ℝ) 0 x).val)

/-- The open semicircle on which the indicated bit is constant. -/
noncomputable def arc (b : Bool) : Set C :=
  ((↑) : ℝ → C) '' (if b then Ioo (1 / 2) 1 else Ioo 0 (1 / 2))

/-- Each prescribed bit has an open set of witnesses. -/
theorem arc_open (b : Bool) : IsOpen (arc b) := by
  apply QuotientAddGroup.isOpenMap_coe
  cases b <;> exact isOpen_Ioo

/-- Every point of the open semicircle has its prescribed color. -/
theorem bit_of_arc {b : Bool} {x : C} (h : x ∈ arc b) : bit x = b := by
  obtain ⟨t, ht, rfl⟩ := h
  have hI : t ∈ Ico 0 (0 + 1 : ℝ) := by
    cases b <;> simp at ht <;> constructor <;> linarith [ht.1, ht.2]
  rw [bit, AddCircle.equivIco_coe_eq hI]
  cases b <;> simp at ht ⊢ <;> linarith [ht.1, ht.2]

private theorem hit_pos (t : ℝ) (ht : 0 < t) (ht' : t < 1 / 2) (a b : Bool) :
    ∃ x : C, x ∈ arc a ∧ x + (t : C) ∈ arc b := by
  cases a <;> cases b
  · let x : ℝ := (1 / 2 - t) / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩
  · let x : ℝ := 1 / 2 - t / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩
  · let x : ℝ := 1 - t / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t - 1, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, ?_⟩
    rw [AddCircle.coe_sub, AddCircle.coe_add, AddCircle.coe_period, sub_zero]
  · let x : ℝ := 1 / 2 + (1 / 2 - t) / 2
    refine ⟨(x : C), ⟨x, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, rfl⟩,
      x + t, ⟨by dsimp [x]; linarith, by dsimp [x]; linarith⟩, AddCircle.coe_add ..⟩

/-- Any two prescribed open semicircles can be hit at the specified relative shift,
provided doubling the shift is nonzero. -/
theorem hit_arcs (z : C) (hz : (2 : ℕ) • z ≠ 0) (a b : Bool) :
    ∃ x : C, x ∈ arc a ∧ x + z ∈ arc b := by
  let t : ℝ := AddCircle.equivIco (1 : ℝ) 0 z
  have hc : (t : C) = z := AddCircle.coe_equivIco
  have ht := (AddCircle.equivIco (1 : ℝ) 0 z).property
  change 0 ≤ t ∧ t < 0 + 1 at ht
  have hne : t ≠ 0 := by
    intro h
    apply hz
    rw [← hc, h]
    simp
  have hh : t ≠ 1 / 2 := by
    intro h
    apply hz
    rw [← hc, ← AddCircle.coe_nsmul, h, nsmul_eq_mul]
    norm_num
  rcases lt_or_gt_of_ne hh with h | h
  · exact hc ▸ hit_pos t (lt_of_le_of_ne ht.1 hne.symm) h a b
  · obtain ⟨u, hu, hv⟩ := hit_pos (1 - t) (by linarith [ht.2]) (by linarith) b a
    refine ⟨_, hv, ?_⟩
    rwa [← hc, add_assoc, ← AddCircle.coe_add, sub_add_cancel, AddCircle.coe_period,
      add_zero]

private theorem offset_disjoint {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {a u v : ι} (hau : a ≠ u) (hav : a ≠ v) (huv : u ≠ v) (d e : ℕ) :
    (2 : ℕ) • (e • z a + z v - (d • z a + z u)) ≠ 0 := by
  let t : Fin 3 → ι := ![a, u, v]
  have ht : Function.Injective t := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [t]
  have hz' := hz.comp t ht
  let coeff : Fin 3 → ℤ := ![2 * (e - d), -2, 2]
  intro h
  have hs : ∑ i : Fin 3, coeff i • (z ∘ t) i = 0 := by
    simp only [Fin.sum_univ_three, coeff, t, Matrix.cons_val_zero,
      Matrix.cons_val_one, Function.comp_apply]
    push_cast
    simp only [two_mul, add_zsmul, sub_zsmul, natCast_zsmul, neg_zsmul]
    simp only [two_nsmul] at h
    abel_nf at h ⊢
    simpa only [add_comm, add_left_comm, add_assoc] using h
  have hx := Fintype.linearIndependent_iff.mp hz' coeff hs 2
  norm_num [coeff] at hx

private theorem two_relation {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {u v : ι} (huv : u ≠ v) (x y : ℤ) (h : x • z u + y • z v = 0) : x = 0 ∧ y = 0 := by
  let t : Fin 2 → ι := ![u, v]
  have ht : Function.Injective t := by intro i j hij; fin_cases i <;> fin_cases j <;> simp_all [t]
  have he := Fintype.linearIndependent_iff.mp (hz.comp t ht) ![x, y] (by
    simpa [Fin.sum_univ_two, t] using h)
  exact ⟨he 0, he 1⟩

/-- The offset between the two columns is not killed by doubling.
Only the two column indices must differ. -/
theorem offset_not_twoTorsion {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z)
    {a u v : ι} (huv : u ≠ v) (d e : ℕ) :
    (2 : ℕ) • (e • z a + z v - (d • z a + z u)) ≠ 0 := by
  by_cases hau : a = u
  · subst a
    intro h
    have hh := two_relation hz huv (2 * ((e : ℤ) - d - 1)) 2 (by
      simp only [two_mul, add_zsmul, sub_zsmul, one_zsmul, natCast_zsmul]
      simp only [two_nsmul] at h
      abel_nf at h ⊢
      simpa only [add_comm, add_left_comm, add_assoc] using h)
    norm_num at hh
  by_cases hav : a = v
  · subst a
    intro h
    have hh := two_relation hz huv (-2) (2 * ((e : ℤ) - d + 1)) (by
      simp only [two_mul, add_zsmul, sub_zsmul, one_zsmul, natCast_zsmul]
      simp only [two_nsmul] at h
      abel_nf at h ⊢
      simpa only [add_comm, add_left_comm, add_assoc] using h)
    norm_num at hh
  exact offset_disjoint hz hau hav huv d e

private theorem row_hit {ι : Type*} {z : ι → C} (hz : LinearIndependent ℤ z) {l : ℕ}
    (hl : l ≤ 2) (a : ι) (b : Fin l → ι) (hb : Function.Injective b)
    (D : Fin l → ℕ) (φ : Fin l → Bool) :
    ∃ x : C, ∀ j, x + (D j • z a + z (b j)) ∈ arc (φ j) := by
  interval_cases l
  · exact ⟨0, fun j => Fin.elim0 j⟩
  · obtain ⟨x, hx, _⟩ := hit_pos (1 / 4) (by norm_num) (by norm_num) (φ 0) false
    exact ⟨x - (D 0 • z a + z (b 0)), fun j => by fin_cases j; simpa using hx⟩
  · let v (j : Fin 2) := D j • z a + z (b j)
    have hne : (2 : ℕ) • (v 1 - v 0) ≠ 0 :=
      offset_not_twoTorsion hz (hb.ne (by decide)) _ _
    obtain ⟨y, hy0, hy1⟩ := hit_arcs (v 1 - v 0) hne (φ 0) (φ 1)
    refine ⟨y - v 0, fun j => ?_⟩
    change y - v 0 + v j ∈ arc (φ j)
    fin_cases j
    · simpa using hy0
    · change y - v 0 + v 1 ∈ arc (φ 1)
      rwa [show y - v 0 + v 1 = y + (v 1 - v 0) by abel]

/-- The torus of row or column angles of a finite tuple. -/
abbrev Torus (k : ℕ) := Fin k → C

/-- The uniform orbit length for hitting an open target can be chosen on a neighborhood
of the independent row angles. -/
theorem stable_kronecker {k : ℕ} {z : Torus k} (hz : LinearIndependent ℤ z)
    {U : Set (Torus k)} (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ (N : ℕ) (V : Set (Torus k)), IsOpen V ∧ z ∈ V ∧
      ∀ w ∈ V, ∀ u : Torus k, ∃ m ≤ N, u + m • w ∈ U := by
  obtain ⟨N, hN⟩ := uniformKronecker k z hz U ho hne
  let W : Set (Torus k × Torus k) :=
    ⋃ m : Fin (N + 1), {q | q.2 + (m : ℕ) • q.1 ∈ U}
  have hW : IsOpen W := isOpen_iUnion fun m => ho.preimage
    (continuous_snd.add (continuous_fst.const_smul (m : ℕ)))
  have hc : ({z} : Set _) ×ˢ (univ : Set (Torus k)) ⊆ W := by
    intro ⟨w, u⟩ h
    obtain ⟨m, hm, hu⟩ := hN u
    have hw : w = z := h.1
    subst w
    exact mem_iUnion.mpr ⟨⟨m, Nat.lt_succ_of_le hm⟩, hu⟩
  obtain ⟨V, B, hV, _, hzV, hB, hVB⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ hW hc
  refine ⟨N, V, hV, hzV (mem_singleton _), fun w hw u => ?_⟩
  obtain ⟨m, hm⟩ := mem_iUnion.mp (hVB (show (w, u) ∈ V ×ˢ B from ⟨hw, hB trivial⟩))
  exact ⟨m, Nat.le_of_lt_succ m.isLt, hm⟩

/-- Open coordinate conditions on the shifted angles persist on a product of
neighborhoods of the three input tuples. -/
theorem pattern_boxes {k l : ℕ} (D : Fin k → Fin l → ℕ) (φ : Fin k → Fin l → Bool)
    {r : Torus k} {s : Torus l} (v : Torus k)
    (hv : ∀ i j, v i + (D i j • r i + s j) ∈ arc (φ i j)) :
    ∃ (U V : Set (Torus k)) (W : Set (Torus l)), IsOpen U ∧ v ∈ U ∧
      IsOpen V ∧ r ∈ V ∧ IsOpen W ∧ s ∈ W ∧
      ∀ u ∈ U, ∀ r' ∈ V, ∀ s' ∈ W, ∀ i j, u i + (D i j • r' i + s' j) ∈ arc (φ i j) := by
  let F : Set (Torus k × (Torus k × Torus l)) :=
    ⋂ i, ⋂ j, {q | q.1 i + (D i j • q.2.1 i + q.2.2 j) ∈ arc (φ i j)}
  have hF : IsOpen F := isOpen_iInter_of_finite fun i => isOpen_iInter_of_finite fun j =>
    (arc_open _).preimage (by fun_prop)
  have hx : (v, (r, s)) ∈ F := mem_iInter.mpr fun i => mem_iInter.mpr (hv i)
  obtain ⟨U, B, hU, hvU, hB, hrs, hUB⟩ := mem_nhds_prod_iff'.mp (hF.mem_nhds hx)
  obtain ⟨V, W, hV, hr, hW, hs, hVW⟩ := mem_nhds_prod_iff'.mp (hB.mem_nhds hrs)
  refine ⟨U, V, W, hU, hvU, hV, hr, hW, hs, fun u hu v' hv' w' hw' i j => ?_⟩
  exact mem_iInter.mp (mem_iInter.mp (hUB (show (u, v', w') ∈ U ×ˢ B from
     ⟨hu, hVW ⟨hv', hw'⟩⟩)) i) j

open TopologyByExample.OpenProblems.Solutions.Shani

/-- Shani’s coloring of increasing pairs, extended to all ordered pairs. -/
noncomputable def coloring (z : Ω → C) (O : Ω → Ω → ℕ) (a b : Ω) :=
  bit (O a b • z a + z b)

/-- The simultaneous oscillation and Kronecker theorems realize each prescribed
pattern on a rectangle with at most two columns. -/
theorem realize {k l : ℕ} (hl : l ≤ 2) {z : Ω → C} (hz : LinearIndependent ℤ z)
    (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (A : Set (Tup k)) (B : Set (Tup l)) (hA : ∀ γ, ∃ a ∈ A, ∀ i, γ < a i)
    (hB : ∀ γ, ∃ b ∈ B, ∀ j, γ < b j) (hinA : ∀ a ∈ A, Function.Injective a)
    (hinB : ∀ b ∈ B, Function.Injective b) (φ : Fin k → Fin l → Bool) :
    ∃ a ∈ A, ∃ b ∈ B, (∀ i j, a i < b j) ∧ ∀ i j, coloring z (osc e L) (a i) (b j) = φ i j := by
  classical
  obtain ⟨ba, hba⟩ := TopologicalSpace.exists_seq_basis (Torus k)
  obtain ⟨bb, hbb⟩ := TopologicalSpace.exists_seq_basis (Torus l)
  let u (s : ℕ) (a : Tup k) : ℕ := if z ∘ a ∈ ba s.unpair.1 then 1 else 0
  let v (s : ℕ) (b : Tup l) : ℕ := if z ∘ b ∈ bb s.unpair.2 then 1 else 0
  obtain ⟨a₀, ha₀, b₀, hb₀, D, h⟩ := tagged e L A B he hL
    (fun γ => by obtain ⟨a, ha, hw⟩ := hA γ; exact ⟨a, ha, fun i => (hw i).le⟩)
    (fun γ => by obtain ⟨b, hb, hw⟩ := hB γ; exact ⟨b, hb, fun i => (hw i).le⟩) u v
  choose y hy using fun i => row_hit hz hl (a₀ i) b₀ (hinB b₀ hb₀) (D i) (φ i)
  obtain ⟨U, V, W, hU, hyU, hV, haV, hW, hbW, hbox⟩ :=
    pattern_boxes (r := z ∘ a₀) (s := z ∘ b₀) D φ y hy
  obtain ⟨N, K, hK, haK, hstep⟩ := stable_kronecker (hz.comp a₀ (hinA a₀ ha₀)) hU ⟨y, hyU⟩
  obtain ⟨_, ⟨iₐ, rfl⟩, ha₁, ha₂⟩ := hba.exists_subset_of_mem_open
    (show z ∘ a₀ ∈ V ∩ K from ⟨haV, haK⟩) (hV.inter hK)
  obtain ⟨_, ⟨iᵦ, rfl⟩, hb₁, hb₂⟩ := hbb.exists_subset_of_mem_open hbW hW
  obtain ⟨a, ha, b, hb, uta, vtb, hab, t, ht⟩ := h (Nat.pair iₐ iᵦ) N
  have ha' : z ∘ a ∈ ba iₐ := by simpa [u, Nat.unpair_pair, ha₁] using uta
  have hb' (m) : z ∘ b m ∈ bb iᵦ := by simpa [v, Nat.unpair_pair, hb₁] using vtb m
  let st : Torus k := fun i => t i • z (a i)
  obtain ⟨m, hm, hms⟩ := hstep _ (ha₂ ha').2 st
  let jₘ : Fin (N + 1) := ⟨m, Nat.lt_succ_of_le hm⟩
  refine ⟨a, ha, b jₘ, hb _, fun i j => hab i jₘ j, fun i j => bit_of_arc ?_⟩
  have hhit := hbox _ hms _ (ha₂ ha').1 _ (hb₂ (hb' jₘ)) i j
  change _ ∈ arc (φ i j)
  rw [ht i jₘ j, add_nsmul, add_nsmul]
  change t i • z (a i) + D i j • z (a i) + m • z (a i) + z (b jₘ j) ∈ _
  simpa [st, add_assoc, add_comm, add_left_comm] using hhit

/-- Shani’s coloring realizes every Boolean pattern with at most two columns. -/
theorem exists_rectangles :
    ∃ c : Ω → Ω → Bool, ∀ (k l : ℕ), l ≤ 2 →
      ∀ (A : Set (Tup k)) (B : Set (Tup l)),
      (∀ γ, ∃ a ∈ A, ∀ i, γ < a i) → (∀ γ, ∃ b ∈ B, ∀ j, γ < b j) →
      (∀ a ∈ A, Function.Injective a) → (∀ b ∈ B, Function.Injective b) →
      ∀ φ : Fin k → Fin l → Bool, ∃ a ∈ A, ∃ b ∈ B,
        (∀ i j, a i < b j) ∧ ∀ i j, c (a i) (b j) = φ i j := by
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  exact ⟨_, fun _ _ hl => realize hl hz _ _ coherentFTO_coherentSeq lowerTraceAxioms⟩

end TopologyByExample.OpenProblems.Solutions.ShaniAnalytic

end
end _Consolidated_001

-- Source: MinimalSequence/Packing.lean
section _Consolidated_002

/-!
# Bounding chains of connected normal subgroups

At each strict step, the distance to the previous subgroup takes every
sufficiently small positive value t. Translate a point realizing t by the
inverse of a nearest element of that subgroup. It now lies at distance t
from the identity and still at distance t from the subgroup. For any finite
chain we may use the same t throughout. Subtracting the identity operator
and scaling by 1/t gives a 1-separated set in the unit ball.

The Peter–Weyl argument below is adapted from Deklan Webster's
`TbeOp0322.PeterWeyl`, written with Codex. We need the norm bound for the
representation itself, which is private there.

The packing proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.MinimalSequence
open Set Function Filter Topology TopologicalSpace
open scoped Pointwise

variable {K : Type} [Group K] [TopologicalSpace K]

/-- At most n strict enlargements by closed connected normal subgroups. -/
def Rank : ℕ → Subgroup K → Prop
  | 0, N => ∀ A : Subgroup K, A.Normal → IsClosed (A : Set K) →
      IsPreconnected (A : Set K) → A ≤ N
  | n+1, N => ∀ A : Subgroup K, A.Normal → IsClosed (A : Set K) →
      IsPreconnected (A : Set K) → ¬ A ≤ N → Rank n (N ⊔ A)

section Packing

open Metric

variable {D : Type} [NormedRing D] [NormedAlgebra ℝ D]
  (ρ : K →* D) (hc : Continuous ρ) (hu : ∀ x, ‖ρ x‖ ≤ 1)

private def rescale (t : ℝ) (x : K) := t⁻¹ • (ρ x - 1)

omit [TopologicalSpace K] [NormedAlgebra ℝ D] in
include hu in
private theorem dist_shift (x y z : K) :
    dist (ρ (x * y)) (ρ (x * z)) ≤ dist (ρ y) (ρ z) := by
  rw [map_mul, map_mul, dist_eq_norm, dist_eq_norm, ← mul_sub]
  exact (norm_mul_le _ _).trans (mul_le_of_le_one_left (norm_nonneg _) (hu x))

omit [TopologicalSpace K] in
private theorem scaled_dist {t : ℝ} (ht : 0 < t) (x y : K)
    (h : t ≤ dist (ρ x) (ρ y)) :
    1 ≤ ‖rescale ρ t x - rescale ρ t y‖ := by
  rw [rescale, rescale, ← smul_sub, sub_sub_sub_cancel_right, norm_smul,
    Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht), le_inv_mul_iff₀ ht]
  simpa [dist_eq_norm] using h

variable [CompactSpace K]

include hc hu in
private theorem next_point (M A : Subgroup K) (hM : IsClosed (M : Set K))
    (hker : ρ.ker ≤ M) (hA : IsPreconnected (A : Set K)) (hne : ¬ A ≤ M) :
    ∀ᶠ t : ℝ in 𝓝[>] 0, ∃ x ∈ M ⊔ A, ‖rescale ρ t x‖ ≤ 2 ∧
      ∀ y ∈ M, 1 ≤ ‖rescale ρ t x - rescale ρ t y‖ := by
  obtain ⟨a, ha, ham⟩ := Set.not_subset.mp (show ¬ (A : Set K) ⊆ M from hne)
  let S := ρ '' (M : Set K)
  have hS : IsCompact S := hM.isCompact.image hc
  have h1 : ρ 1 ∈ S := ⟨1, M.one_mem, rfl⟩
  have ha' : ρ a ∉ S := by
    rintro ⟨m, hm, he⟩
    have h : m⁻¹ * a ∈ ρ.ker := by
      rw [MonoidHom.mem_ker, map_mul, ← he, ← map_mul, inv_mul_cancel, map_one]
    exact ham (by simpa using M.mul_mem hm (hker h))
  have hd := (hS.isClosed.notMem_iff_infDist_pos ⟨_, h1⟩).mp ha'
  filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hd)]
    with t ht hta
  change (0 : ℝ) < t at ht
  obtain ⟨b, hb, he⟩ := hA.intermediate_value A.one_mem ha
    ((continuous_infDist_pt S).comp hc).continuousOn
    (show (infDist (ρ 1) S) ≤ t ∧ t ≤ infDist (ρ a) S from
      ⟨by rw [infDist_zero_of_mem h1]; exact ht.le, le_of_lt hta⟩)
  change infDist (ρ b) S = t at he
  obtain ⟨_, ⟨m, hm, rfl⟩, hm'⟩ := hS.exists_infDist_eq_dist ⟨_, h1⟩ (ρ b)
  refine ⟨m⁻¹ * b, (M ⊔ A).mul_mem ((show M ≤ M ⊔ A from le_sup_left) (M.inv_mem hm))
    ((show A ≤ M ⊔ A from le_sup_right) hb), ?_, ?_⟩
  · have h := dist_shift ρ hu m⁻¹ b m
    rw [inv_mul_cancel, map_one, ← hm', he, dist_eq_norm] at h
    rw [rescale, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr ht),
      inv_mul_le_iff₀ ht]
    linarith
  · intro y hy
    apply scaled_dist ρ ht
    have h := dist_shift ρ hu m (m⁻¹ * b) y
    rw [mul_inv_cancel_left] at h
    rw [← he]
    exact (infDist_le_dist_of_mem (show ρ (m * y) ∈ S from ⟨_, M.mul_mem hm hy, rfl⟩)).trans h

private def Pack (M : Subgroup K) (k : ℕ) (t : ℝ) : Prop :=
  ∃ s : Finset D, s.card = k ∧ (∀ z ∈ s, ‖z‖ ≤ 2) ∧
    (∀ z ∈ s, ∀ w ∈ s, z ≠ w → 1 ≤ ‖z - w‖) ∧
    ∀ z ∈ s, ∀ y ∈ M, 1 ≤ ‖z - rescale ρ t y‖

variable [IsTopologicalGroup K] [T2Space K]

include hc hu in
private theorem pack_of_not_rank (n : ℕ) (M : Subgroup K) (hM : IsClosed (M : Set K))
    (hker : ρ.ker ≤ M) (h : ¬ Rank n M) : ∀ᶠ t : ℝ in 𝓝[>] 0, Pack ρ M (n+1) t := by
  classical
  induction n generalizing M with
  | zero =>
    rw [Rank] at h
    push Not at h
    obtain ⟨A, _, _, ha, hne⟩ := h
    filter_upwards [next_point ρ hc hu M A hM hker ha hne] with t hp
    obtain ⟨x, _, h1, h2⟩ := hp
    exact ⟨{rescale ρ t x}, by simp, by simpa, by simp, by simpa⟩
  | succ n ih =>
    rw [Rank] at h
    push Not at h
    obtain ⟨A, hAn, hac, ha, hne, hn⟩ := h
    have hs : IsClosed ((M ⊔ A : Subgroup K) : Set K) := by
      have he : ((M ⊔ A : Subgroup K) : Set K) = (M : Set K) * (A : Set K) := by
        ext
        exact Subgroup.mem_sup_of_normal_right
      rw [he]
      exact (hM.isCompact.mul hac.isCompact).isClosed
    filter_upwards [next_point ρ hc hu M A hM hker ha hne,
      ih _ hs (hker.trans le_sup_left) hn] with t hp hq
    obtain ⟨x, hx, h1, h2⟩ := hp
    obtain ⟨s, hcard, hb, hsep, hout⟩ := hq
    have hnot : rescale ρ t x ∉ s := by
      intro hz
      have hbad := hout _ hz _ hx
      norm_num at hbad
    refine ⟨insert (rescale ρ t x) s, by rw [Finset.card_insert_of_notMem hnot, hcard],
      ?_, ?_, ?_⟩
    · simpa only [Finset.forall_mem_insert] using And.intro h1 hb
    · intro z hz w hw hzw
      rcases Finset.mem_insert.mp hz with rfl | hz <;>
        rcases Finset.mem_insert.mp hw with rfl | hw
      · exact (hzw rfl).elim
      · rw [norm_sub_rev]
        exact hout _ hw _ hx
      · exact hout _ hz _ hx
      · exact hsep _ hz _ hw hzw
    · intro z hz y hy
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact h2 y hy
      · exact hout _ hz y ((show M ≤ M ⊔ A from le_sup_left) hy)

include hc hu in
private theorem rank_of_rep [FiniteDimensional ℝ D] :
    Rank (5 ^ Module.finrank ℝ D) ρ.ker := by
  by_contra h
  obtain ⟨t, s, hcard, hb, hsep, _⟩ :=
    (pack_of_not_rank ρ hc hu _ ρ.ker (isClosed_eq hc continuous_const) le_rfl h).exists
  have hle := Besicovitch.card_le_of_separated s hb hsep
  exact Nat.not_succ_le_self _ (hcard ▸ hle)

include hc hu in
private theorem kernel_of_rep (hfd : FiniteDimensional ℝ D) (x : K) (hx : ρ x ≠ 1) :
    ∃ (N : Subgroup K) (n : ℕ), N.Normal ∧ IsClosed (N : Set K) ∧
      IsGδ (N : Set K) ∧ x ∉ N ∧ Rank n N := by
  exact ⟨ρ.ker, _, inferInstance, isClosed_eq hc continuous_const,
    (isClosed_singleton (x := (1 : D))).isGδ.preimage hc,
    hx, rank_of_rep ρ hc hu⟩

end Packing

open TopologyByExample.OpenProblems.Solutions.TbeOp0322
open MeasureTheory Module Module.End
open scoped ComplexInnerProductSpace
open TopologyByExample.OpenProblems.Solutions.CompactAbelian

section Operator

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    [CompactSpace H] [T2Space H] [MeasurableSpace H] [BorelSpace H]
    (μ : Measure H) [μ.IsHaarMeasure]

private theorem moved_regular (x : H) (hx : x ≠ 1) :
    ∃ v, translation μ x v ≠ v := by
  obtain ⟨g, h1, hx', _⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_singleton isClosed_singleton (disjoint_singleton.mpr hx)
  let f : C(H, ℂ) := ⟨fun a ↦ g a, Complex.continuous_ofReal.comp g.continuous⟩
  let v := ContinuousMap.toLp 2 μ ℂ f
  have he : ⇑v =ᵐ[μ] f := ContinuousMap.coeFn_toLp μ f
  refine ⟨v, fun h ↦ ?_⟩
  have hw := translation_ae μ x he
  rw [h] at hw
  have hf := Measure.eq_of_ae_eq (he.symm.trans hw) f.continuous
    (f.continuous.comp (continuous_const_mul _))
  have h0 : g x = 0 := h1 (mem_singleton _)
  have hu : g 1 = 1 := hx' (mem_singleton _)
  simpa [f, h0, hu] using congrFun hf x

variable [μ.InnerRegularCompactLTTop]

private def orbitVector (w : Lp ℂ 2 μ) : C(H, Lp ℂ 2 μ) :=
  ⟨fun y ↦ translation μ y w, continuous_translation μ w⟩

private def orbitOperator (w : Lp ℂ 2 μ) : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ :=
  (ContinuousMap.toLp 2 μ ℂ).comp (evalCLM (orbitVector μ w))

private theorem orbit_nonzero (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    orbitOperator μ w w ≠ 0 := by
  intro h
  have hz : evalCLM (orbitVector μ w) w = 0 :=
    ContinuousMap.toLp_injective (p := 2) (𝕜 := ℂ) μ (h.trans (map_zero _).symm)
  have he := DFunLike.congr_fun hz 1
  change ⟪translation μ 1 w, w⟫ = 0 at he
  rw [map_one, one_apply_eq_self] at he
  exact hw (inner_self_eq_zero.mp he)

private theorem orbit_commute (w : Lp ℂ 2 μ) (a : H) :
    orbitOperator μ w * translation μ a = translation μ a * orbitOperator μ w := by
  ext v : 1
  apply Lp.ext
  have hv : ⇑(orbitOperator μ w v) =ᵐ[μ] ⇑(evalCLM (orbitVector μ w) v) :=
    ContinuousMap.coeFn_toLp μ _
  have ht := translation_ae μ a hv
  refine (ContinuousMap.coeFn_toLp (p := 2) (𝕜 := ℂ) μ
    (evalCLM (orbitVector μ w) (translation μ a v))).trans ?_
  refine EventuallyEq.trans (EventuallyEq.of_eq ?_) ht.symm
  funext b
  change ⟪translation μ b w, translation μ a v⟫ = ⟪translation μ (a⁻¹ * b) w, v⟫
  rw [map_mul, mul_apply_eq_comp, translation_inner μ a⁻¹, inv_inv]

private theorem compact_commutant (w : Lp ℂ 2 μ) (hw : w ≠ 0) :
    ∃ T : Lp ℂ 2 μ →L[ℂ] Lp ℂ 2 μ, IsCompactOperator T ∧ IsSelfAdjoint T ∧
      T w ≠ 0 ∧ ∀ a, T * translation μ a = translation μ a * T := by
  let A := orbitOperator μ w
  have hc : IsCompactOperator A :=
    (isCompactOperator_evalCLM (orbitVector μ w)).clm_comp (ContinuousMap.toLp 2 μ ℂ)
  refine ⟨star A * A, hc.clm_comp (star A), ?_, ?_, ?_⟩
  · change star (star A * A) = star A * A
    rw [star_mul, star_star]
  · intro h
    apply orbit_nonzero μ w hw
    apply inner_self_eq_zero (𝕜 := ℂ) |>.mp
    change ⟪A w, A w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_right, ← ContinuousLinearMap.star_eq_adjoint,
      ← mul_apply_eq_comp, h, inner_zero_right]
  · intro a
    have ht : A * translation μ a⁻¹ = translation μ a⁻¹ * A := orbit_commute μ w _
    have he := congrArg star ht.symm
    rw [star_mul, star_mul, translation_star, inv_inv] at he
    rw [mul_assoc, show A * translation μ a = _ from orbit_commute μ w a,
      ← mul_assoc, he, mul_assoc]

end Operator

section Spectrum

variable {H E : Type} [Group H]
    [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]

private theorem moved_space (π : H →* (E →L[ℂ] E)) (hu : ∀ a, star (π a) = π a⁻¹)
    (T : E →L[ℂ] E) (hc : IsCompactOperator T) (hs : IsSelfAdjoint T)
    (ht : ∀ a, T * π a = π a * T)
    (x : H) (v : E) (hv : T (π x v - v) ≠ 0) :
    ∃ V : Submodule ℂ E, FiniteDimensional ℂ V ∧ (∀ a, ∀ u ∈ V, π a u ∈ V) ∧
      ∃ u ∈ V, π x u ≠ u := by
  let w := π x v - v
  have moved : ∃ c : ℂ, c ≠ 0 ∧ ∃ u ∈ eigenspace (T : E →ₗ[ℂ] E) c, π x u ≠ u := by
    by_contra! he
    apply hv
    rw [← Submodule.mem_bot (R := ℂ),
      ← ContinuousLinearMap.orthogonalComplement_iSup_eigenspaces_eq_bot hc hs.isSymmetric,
      ← Submodule.iInf_orthogonal, Submodule.mem_iInf]
    intro c
    rw [Submodule.mem_orthogonal]
    intro u hu'
    have htu : T u = c • u := mem_eigenspace_iff.mp hu'
    change ⟪u, T w⟫ = 0
    rw [← ContinuousLinearMap.adjoint_inner_left, ← ContinuousLinearMap.star_eq_adjoint,
      show star T = T from hs, htu, inner_smul_left]
    rcases eq_or_ne c 0 with rfl | h
    · simp
    have hinv : π x⁻¹ u = u := by
      calc
        π x⁻¹ u = π x⁻¹ (π x u) := by rw [he c h u hu']
        _ = u := by rw [← mul_apply_eq_comp, ← map_mul, inv_mul_cancel, map_one, one_apply_eq_self]
    rw [show w = π x v - v from rfl, inner_sub_right, ← ContinuousLinearMap.adjoint_inner_left,
      ← ContinuousLinearMap.star_eq_adjoint, hu, hinv, sub_self, mul_zero]
  obtain ⟨c, hne, u, hu, hm⟩ := moved
  refine ⟨eigenspace (T : E →ₗ[ℂ] E) c,
    ContinuousLinearMap.finite_dimensional_eigenspace hc c hne, ?_, u, hu, hm⟩
  intro a y hy
  have hy' : T y = c • y := mem_eigenspace_iff.mp hy
  apply mem_eigenspace_iff.mpr
  change T (π a y) = _
  rw [← mul_apply_eq_comp, ht, mul_apply_eq_comp, hy', map_smul]

omit [CompleteSpace E] in
private theorem restrict_space [TopologicalSpace H] (π : H →* (E →L[ℂ] E))
    (hc : ∀ v, Continuous fun a ↦ π a v) (hu' : ∀ a v, ‖π a v‖ = ‖v‖)
    (V : Submodule ℂ E) [FiniteDimensional ℂ V]
    (hi : ∀ a, ∀ u ∈ V, π a u ∈ V)
    (x : H) {u : E} (hu : u ∈ V) (hm : π x u ≠ u) :
    ∃ ρ : H →* (V →L[ℂ] V), Continuous ρ ∧ (∀ a, ‖ρ a‖ ≤ 1) ∧ ρ x ≠ 1 := by
  let ρ : H →* (V →L[ℂ] V) :=
    { toFun := fun a ↦ (π a).restrict (hi a)
      map_one' := by
        ext v : 1
        apply Subtype.ext
        change π 1 v.val = v.val
        rw [map_one, one_apply_eq_self]
      map_mul' := by
        intro a b
        ext v : 1
        apply Subtype.ext
        change π (a * b) v.val = π a (π b v.val)
        rw [map_mul, mul_apply_eq_comp] }
  refine ⟨ρ, continuous_clm_apply.mpr (fun v ↦ (hc v.val).subtype_mk _), ?_, ?_⟩
  · intro a
    apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro v
    rw [one_mul]
    exact (hu' a v.val).le
  exact fun he ↦ hm (congrArg Subtype.val (DFunLike.congr_fun he (⟨u, hu⟩ : V)))

end Spectrum

/-- Every nonidentity element is detected by a quotient with bounded rank. -/
theorem bounded_kernel [IsTopologicalGroup K] [CompactSpace K] [T2Space K]
    (x : K) (hx : x ≠ 1) :
    ∃ (N : Subgroup K) (n : ℕ), N.Normal ∧ IsClosed (N : Set K) ∧
      IsGδ (N : Set K) ∧ x ∉ N ∧ Rank n N := by
  let : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  let μ : Measure K := Measure.haar
  obtain ⟨v, hv⟩ := moved_regular μ x hx
  obtain ⟨T, hc, hs, hn, ht⟩ := compact_commutant μ _ (sub_ne_zero.mpr hv)
  obtain ⟨V, _, hi, u, hu, hm⟩ := moved_space (translation μ) (translation_star μ)
    T hc hs ht x v hn
  obtain ⟨ρ, hr, hn', he⟩ := restrict_space (translation μ) (continuous_translation μ)
    (translation_norm μ) V hi x hu hm
  have hfd : FiniteDimensional ℝ (V →L[ℂ] V) := FiniteDimensional.trans ℝ ℂ _
  exact kernel_of_rep (D := V →L[ℂ] V) ρ hr hn' hfd x he

end TopologyByExample.OpenProblems.Solutions.MinimalSequence

end
end _Consolidated_002

-- Source: TbeOp0375/Levels.lean
section _Consolidated_003

/-!
# The levels of Kunen's inverse system

The level sets are `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`, so `|K (n + 1)| = 2^|K n|`
(the cardinals `ℶ_n`). The bonding maps are the first projections. On `K 0` we take any free
ultrafilter, and `p (n + 1)` is a pair-good ultrafilter on `K (n + 1)` projecting onto `p n`.
Kunen instead takes good ultrafilters on the cardinals `ℶ_n` and finds onto maps between them
carrying one to the next; projecting from a product avoids that step.

We also build, for every point `a` of a level `K N`, a thread `(t m)_m` with `t N = a` and
`(t (m + 1)).1 = t m`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0375

/-- The level sets: `K 0 = ℕ` and `K (n + 1) = K n × Set (K n)`. -/
abbrev K : ℕ → Type
  | 0 => ℕ
  | n + 1 => Pt (K n)

/-- Every level is infinite. -/
instance instInfiniteK : ∀ n, Infinite (K n)
  | 0 => (inferInstance : Infinite ℕ)
  | n + 1 => by
    have := instInfiniteK n
    exact (inferInstance : Infinite (Pt (K n)))

/-- The chosen ultrafilters: a free ultrafilter on `ℕ`, then pair-good extensions. -/
def p : ∀ n, Ultrafilter (K n)
  | 0 => Ultrafilter.of (cofinite : Filter ℕ)
  | n + 1 => goodExt (p n)

theorem p_succ (n : ℕ) : p (n + 1) = goodExt (p n) := rfl

/-- The bonding maps carry each chosen ultrafilter to the previous one. -/
theorem map_fst_p (n : ℕ) : (p (n + 1)).map (Prod.fst : K (n + 1) → K n) = p n :=
  goodExt_map_fst (p n)

/-- No chosen ultrafilter is principal. -/
theorem p_ne_pure : ∀ (n : ℕ) (a : K n), p n ≠ pure a
  | 0, a, h => by
    have h1 : ({a}ᶜ : Set ℕ) ∈ p 0 := Ultrafilter.of_le _ (by simp)
    rw [h] at h1
    exact h1 rfl
  | n + 1, a, h => by
    apply p_ne_pure n a.1
    rw [← map_fst_p n, h, Ultrafilter.map_pure]

theorem card_K_succ (n : ℕ) : #(K (n + 1)) = #(Set (K n)) := card_pt (K n)

theorem card_K_lt_succ (n : ℕ) : #(K n) < #(K (n + 1)) := by
  rw [card_K_succ, mk_set]; exact cantor _

theorem card_K_mono {m n : ℕ} (h : m ≤ n) : #(K m) ≤ #(K n) := by
  induction h with
  | refl => exact le_rfl
  | step _ ih => exact ih.trans (card_K_lt_succ _).le

/-- Every chosen ultrafilter above level `0` is pair-good for index types of at most its size. -/
theorem p_pairGood (n : ℕ) (ι : Type) (hι : #ι ≤ #(K (n + 1))) : PairGood (p (n + 1)) ι := by
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hι
  exact (goodExt_pairGood (p n)).of_injective e e.injective

/-- A set of fewer than `|K (n + 1)|` ultrafilters other than `p (n + 1)` is avoided by a member
of `p (n + 1)`. -/
theorem p_avoid (n : ℕ) (S : Set (Ultrafilter (K (n + 1)))) (hpS : p (n + 1) ∉ S)
    (hS : #S < #(K (n + 1))) : ∃ A ∈ p (n + 1), ∀ u ∈ S, A ∉ u :=
  exists_avoid (p_pairGood n) S hpS hS

/-! ### Threads through a point -/

/-- The projection from a higher level to a lower one. -/
def down {m N : ℕ} (h : m ≤ N) : K N → K m :=
  Nat.leRecOn (motive := fun k ↦ K k → K m) h (fun f x ↦ f x.1) id

/-- The section from a lower level to a higher one, padding with empty sets. -/
def up {N m : ℕ} (h : N ≤ m) (x : K N) : K m :=
  Nat.leRecOn (motive := K) h (fun y ↦ ((y, ∅) : Pt _)) x

theorem down_self {m : ℕ} (x : K m) : down (le_refl m) x = x := by
  simp [down, Nat.leRecOn_self]

theorem down_succ {m N : ℕ} (h : m ≤ N) (x : K (N + 1)) :
    down (h.trans (Nat.le_succ N)) x = down h x.1 := by
  simp only [down]
  rw [Nat.leRecOn_succ h]

theorem down_fst {m N : ℕ} (h : m + 1 ≤ N) (x : K N) :
    (down h x).1 = down (Nat.le_of_succ_le h) x := by
  induction N, h using Nat.le_induction with
  | base => rw [down_self]; exact ((down_succ (le_refl m) x).trans (down_self _)).symm
  | succ N hN ih =>
    rw [down_succ hN, ih, ← down_succ]

theorem up_self {m : ℕ} (x : K m) : up (le_refl m) x = x := by
  simp [up, Nat.leRecOn_self]

theorem up_succ {N m : ℕ} (h : N ≤ m) (x : K N) :
    up (h.trans (Nat.le_succ m)) x = ((up h x, ∅) : Pt (K m)) := by
  simp only [up]
  rw [Nat.leRecOn_succ h]

/-- The thread through a point `a` of level `N`. -/
def thread {N : ℕ} (a : K N) (m : ℕ) : K m :=
  if h : m ≤ N then down h a else up (le_of_not_ge h) a

theorem thread_self {N : ℕ} (a : K N) : thread a N = a := by
  simp [thread, down_self]

theorem thread_fst {N : ℕ} (a : K N) (m : ℕ) : (thread a (m + 1)).1 = thread a m := by
  by_cases h1 : m + 1 ≤ N
  · simp only [thread, dite_eq_left h1, dite_eq_left (Nat.le_of_succ_le h1)]
    exact down_fst h1 a
  · have h2 : N ≤ m := Nat.le_of_lt_succ (lt_of_not_ge h1)
    simp only [thread, dite_eq_right h1]
    rcases lt_or_eq_of_le h2 with h3 | rfl
    · simp only [dite_eq_right (not_le.mpr h3)]
      rw [up_succ h2]
    · simp only [dite_eq_left (le_refl N), down_self]
      rw [up_succ (le_refl N), up_self]

end TopologyByExample.OpenProblems.Solutions.TbeOp0375

end
end _Consolidated_003

-- Source: TbeOp0163/Detect.lean
section _Consolidated_004

/-!
# Free groups are maximally almost periodic

Every nontrivial element of a free group acts nontrivially in some finite permutation
representation (`exists_perm_ne_one`), hence in some finite-dimensional unitary representation
(`exists_unitary_ne_one`). For a reduced word `x₀ x₁ ⋯ x_{r-1}` we let the letters act on the
points `0, …, r` so that `x_i` sends `i + 1` to `i`; reducedness says that these partial maps are
injective, and we extend them to permutations. The word then sends `r` to `0`. This is the
classical proof that free groups are residually finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open FreeGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

variable (L : List (Fin 2 × Bool))

/-- In a reduced word no letter is followed by its inverse. -/
theorem no_cancel (hL : IsReduced L) {p : ℕ} {s : Fin 2} {b : Bool} (h1 : L[p]? = some (s, b))
    (h2 : L[p + 1]? = some (s, !b)) : False := by
  obtain ⟨hp1, e1⟩ := List.getElem?_eq_some_iff.1 h1
  obtain ⟨hp2, e2⟩ := List.getElem?_eq_some_iff.1 h2
  have := List.IsChain.getElem hL p hp2
  rw [e1, e2] at this
  cases b <;> simp at this

/-- The letter `(s, true)` sits just below the point `p` (so `s` moves `p` down). -/
def Fwd (s : Fin 2) (p : ℕ) : Prop := 1 ≤ p ∧ L[p - 1]? = some (s, true)

/-- The letter `(s, false)` sits just above the point `p` (so `s` moves `p` up). -/
def Bwd (s : Fin 2) (p : ℕ) : Prop := L[p]? = some (s, false)

/-- `Fwd` is decidable. -/
instance (s : Fin 2) (p : ℕ) : Decidable (Fwd L s p) := by unfold Fwd; infer_instance

/-- A point moved up lies below the end of the word. -/
theorem lt_of_bwd {s : Fin 2} {p : ℕ} (h : Bwd L s p) : p < L.length :=
  (List.getElem?_eq_some_iff.1 h).1

/-- The partial map by which `s` acts on the points `0, …, r`. -/
def stepFun (s : Fin 2) (p : {p : Fin (L.length + 1) // Fwd L s p ∨ Bwd L s p}) :
    Fin (L.length + 1) :=
  if h : Fwd L s p.val then ⟨p.val.val - 1, by omega⟩
  else ⟨p.val.val + 1, by have := lt_of_bwd L (p.property.resolve_left h); omega⟩

/-- The partial maps are injective, because the word is reduced. -/
theorem stepFun_injective (hL : IsReduced L) (s : Fin 2) : Function.Injective (stepFun L s) := by
  rintro ⟨p, hp⟩ ⟨p', hp'⟩ heq
  apply Subtype.ext
  apply Fin.ext
  change (p : ℕ) = p'
  simp only [stepFun] at heq
  split_ifs at heq with h1 h2 h2
  · have := h1.1; have := h2.1
    have e : (p : ℕ) - 1 = (p' : ℕ) - 1 := by simpa [Fin.ext_iff] using heq
    omega
  · have hb := hp'.resolve_left h2
    have e : (p : ℕ) - 1 = (p' : ℕ) + 1 := by simpa [Fin.ext_iff] using heq
    have h1' := h1.2
    rw [e] at h1'
    exact (no_cancel L hL (b := false) hb h1').elim
  · have hb := hp.resolve_left h1
    have e : (p' : ℕ) - 1 = (p : ℕ) + 1 := by simpa [Fin.ext_iff] using heq.symm
    have h2' := h2.2
    rw [e] at h2'
    exact (no_cancel L hL (b := false) hb h2').elim
  · have e : (p : ℕ) + 1 = (p' : ℕ) + 1 := by simpa [Fin.ext_iff] using heq
    omega

/-- The permutation by which the generator `s` acts. -/
noncomputable def stepPerm (hL : IsReduced L) (s : Fin 2) : Equiv.Perm (Fin (L.length + 1)) := by
  classical
  exact (Equiv.ofInjective _ (stepFun_injective L hL s)).extendSubtype

/-- `s` moves `p` down when `(s, true)` sits just below `p`. -/
theorem stepPerm_of_fwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Fwd L s p) :
    stepPerm L hL s p = ⟨p.val - 1, by omega⟩ := by
  classical
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inl h)).trans ?_
  simp [stepFun, h]

/-- `s` moves `p` up when `(s, false)` sits just above `p`. -/
theorem stepPerm_of_bwd (hL : IsReduced L) {s : Fin 2} {p : Fin (L.length + 1)} (h : Bwd L s p) :
    stepPerm L hL s p = ⟨p.val + 1, by have := lt_of_bwd L h; omega⟩ := by
  classical
  have hf : ¬ Fwd L s p := by
    rintro ⟨h1, h2⟩
    have e : p.val - 1 + 1 = p.val := by omega
    exact no_cancel L hL (b := true) h2 (by rw [e]; exact h)
  unfold stepPerm
  refine (Equiv.extendSubtype_apply_of_mem _ p (Or.inr h)).trans ?_
  simp [stepFun, hf]

/-- The action of `F(α)` on the points `0, …, r` determined by the reduced word `L`. -/
noncomputable def wordAction (hL : IsReduced L) :
    FreeGroup (Fin 2) →* Equiv.Perm (Fin (L.length + 1)) :=
  FreeGroup.lift (stepPerm L hL)

/-- The element of a word with a first letter. -/
theorem mk_cons (x : Fin 2 × Bool) (l : List (Fin 2 × Bool)) :
    mk (x :: l) = (if x.2 then of x.1 else (of x.1)⁻¹) * mk l := by
  rcases x with ⟨s, b⟩
  rw [show (s, b) :: l = [(s, b)] ++ l from rfl, ← mul_mk]
  cases b
  · simp [of, inv_mk, invRev]
  · simp [of]

/-- The suffix of `L` from position `i` sends the last point `r` to `i`. -/
theorem wordAction_drop (hL : IsReduced L) : ∀ j i (h : i + j = L.length),
    wordAction L hL (mk (L.drop i)) (Fin.last _) = ⟨i, by omega⟩
  | 0, i, h => by
    have : L.drop i = [] := List.drop_eq_nil_of_le (by omega)
    rw [this, ← one_eq_mk, _root_.map_one, Equiv.Perm.one_apply]
    ext; simp; omega
  | j + 1, i, h => by
    have hi : i < L.length := by omega
    rw [List.drop_eq_getElem_cons hi, mk_cons, _root_.map_mul, Equiv.Perm.mul_apply,
      wordAction_drop hL j (i + 1) (by omega)]
    have hx : L[i]? = some L[i] := List.getElem?_eq_getElem hi
    generalize L[i] = x at hx ⊢
    rcases x with ⟨s, b⟩
    cases b
    · simp only [Bool.false_eq_true, ↓reduceIte, _root_.map_inv, wordAction,
        FreeGroup.lift_apply_of]
      rw [Equiv.Perm.inv_eq_iff_eq, stepPerm_of_bwd L hL (p := ⟨i, by omega⟩) hx]
    · simp only [↓reduceIte, wordAction, FreeGroup.lift_apply_of]
      rw [stepPerm_of_fwd L hL (p := ⟨i + 1, by omega⟩) ⟨by simp, by simpa using hx⟩]
      simp

/-- A nonempty reduced word acts nontrivially. -/
theorem wordAction_ne_one (hL : IsReduced L) (hne : L ≠ []) : wordAction L hL (mk L) ≠ 1 := by
  intro h
  have := wordAction_drop L hL L.length 0 (by simp)
  rw [List.drop_zero, h, Equiv.Perm.one_apply] at this
  have := congrArg Fin.val this
  simp only [Fin.val_last] at this
  exact hne (List.length_eq_zero_iff.1 this)

/-- Every nontrivial element of `F₂` acts nontrivially in a finite permutation representation. -/
theorem exists_perm_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Equiv.Perm (Fin d), ρ g ≠ 1 := by
  refine ⟨_, wordAction g.toWord isReduced_toWord, ?_⟩
  have := wordAction_ne_one g.toWord isReduced_toWord (by rwa [Ne, toWord_eq_nil_iff])
  rwa [mk_toWord] at this

/-- Permutation matrices as unitary matrices. -/
noncomputable def permUnitary (d : ℕ) : Equiv.Perm (Fin d) →* Matrix.unitaryGroup (Fin d) ℂ where
  toFun σ := ⟨Matrix.permMatrixHom σ, by
    rw [Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose, Matrix.permMatrixHom_apply,
      Matrix.conjTranspose_permMatrix, ← Matrix.permMatrix_mul, inv_inv, mul_inv_cancel,
      Matrix.permMatrix_one]⟩
  map_one' := Subtype.ext (_root_.map_one Matrix.permMatrixHom)
  map_mul' σ τ := Subtype.ext (_root_.map_mul Matrix.permMatrixHom σ τ)

/-- The matrix of `permUnitary d σ`. -/
theorem permUnitary_apply {d : ℕ} (σ : Equiv.Perm (Fin d)) :
    ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) =
      (σ⁻¹).permMatrix ℂ := by
  simp [permUnitary]

/-- `permUnitary` is injective. -/
theorem permUnitary_ne_one {d : ℕ} {σ : Equiv.Perm (Fin d)} (hσ : σ ≠ 1) :
    permUnitary d σ ≠ 1 := by
  intro h
  apply hσ
  have h1 : ((permUnitary d σ : Matrix.unitaryGroup (Fin d) ℂ) : Matrix (Fin d) (Fin d) ℂ) = 1 := by
    rw [h]; rfl
  rw [permUnitary_apply] at h1
  rw [← Matrix.permMatrix_one (n := Fin d) (R := ℂ)] at h1
  have h2 := PEquiv.toMatrix_injective h1
  have h3 : σ⁻¹ = 1 := by
    refine Equiv.ext fun x => ?_
    have := congrArg (fun f => f x) h2
    simpa using this
  simpa using h3

/-- **`F₂` is maximally almost periodic.** Every nontrivial element acts nontrivially in some
finite-dimensional unitary representation. -/
theorem exists_unitary_ne_one {g : FreeGroup (Fin 2)} (hg : g ≠ 1) :
    ∃ d, ∃ ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin d) ℂ, ρ g ≠ 1 := by
  obtain ⟨d, ρ, hρ⟩ := exists_perm_ne_one hg
  exact ⟨d, (permUnitary d).comp ρ, permUnitary_ne_one hρ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0163

end
end _Consolidated_004

-- Source: TbeOp2446/Main.lean
section _Consolidated_005

/-!
# `F_σ` characterized subgroups of the additive circle are countable

Let `u : ℕ → ℤ` have infinitely many nonzero terms, and suppose that the characterized subgroup
`H = {x | u n • x → 0}` of `UnitAddCircle` is a countable union of closed sets. Then `H` is
countable.

If `|u n|` is bounded, some value `c ≠ 0` is taken infinitely often, and `H` lies in the finite
`c`-torsion. Otherwise suppose `H` uncountable. In the complete metric
`N(x) = max(‖x‖, sup_n ‖u n • x‖)` on `H` the Baire category theorem gives `p ∈ H` and `r > 0`
with `p + x` in one of the closed sets whenever `N(x) < r`. With `η = min(r / 4, 1 / 8)` and
`e j = η / 16 · 2^(-j)`, iterate the block construction to get indices `1 = b 0 < b 1 < ⋯` and
`y j ∈ H` with `N(y j) ≤ 2η`, the coordinates of `y j` outside the block `[b j, b (j + 1))` of
norm `< e j`, and one coordinate inside it of norm `> η / 2`. The partial sums of the `y j`
have norm `≤ 2η + η / 8 < r`, so their translates by `p` lie in the closed set; the sum
`y = ∑ y j` converges in the circle, and `p + y` and hence `y` lie in `H`. But the coordinate of
index in block `j` of every long partial sum, hence of `y`, has norm `≥ 3η / 8`, against
`u n • y → 0`.

The question is Question 4.4 of D. Dikranjan and D. Impieri, *Questions on the Borel complexity
of characterized subgroups*, arXiv:1309.6228. The answer also follows from P. Leonetti,
*Complexity and Polishability of characterized subgroups on the unit circle*,
arXiv:2608.23801 (2026, preprint), Theorem 2.19 and the remark after it. The argument
formalized here (a Baire-category argument in the complete metric `N` followed by a block-sum
construction) was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology BoundedContinuousFunction

namespace TopologyByExample.CharacterizedFSigma

/-- A finite sum of nonnegative terms all bounded by `e i` except one bounded by `A ≥ 0` is at
most `A + ∑ e i`. -/
theorem sum_le_add_sum_of_le {a e : ℕ → ℝ} {A : ℝ} (i₀ J : ℕ) (hA : 0 ≤ A)
    (he : ∀ i, 0 ≤ e i) (hae : ∀ i, i ≠ i₀ → a i ≤ e i) (hai : a i₀ ≤ A) :
    ∑ i ∈ Finset.range J, a i ≤ A + ∑ i ∈ Finset.range J, e i := by
  by_cases hi : i₀ ∈ Finset.range J
  · rw [← Finset.add_sum_erase _ _ hi]
    refine add_le_add hai ((Finset.sum_le_sum fun i hi' => hae i (Finset.ne_of_mem_erase hi')).trans
      (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _) fun i _ _ => he i))
  · have : ∑ i ∈ Finset.range J, a i ≤ ∑ i ∈ Finset.range J, e i :=
      Finset.sum_le_sum fun i hi' => hae i fun h => hi (h ▸ hi')
    linarith

/-- If the sequence `u` is bounded and has infinitely many nonzero terms, its characterized
subgroup of the circle is countable. -/
theorem charSet_countable_of_bounded {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {B : ℝ}
    (hB : ∀ n, |(u n : ℝ)| ≤ B) : (charSet u).Countable := by
  have hc : ∃ c : ℤ, c ≠ 0 ∧ {n | u n = c}.Infinite := by
    by_contra! h
    refine hu (((Set.finite_Icc (-⌈B⌉) ⌈B⌉).sdiff (s := Set.Icc (-⌈B⌉) ⌈B⌉) (t := {0})).biUnion
      (fun c hc => h c hc.2) |>.subset fun n hn => ?_)
    have hle := abs_le.1 (hB n)
    have h1 : (u n : ℝ) ≤ ⌈B⌉ := hle.2.trans (Int.le_ceil B)
    have h2 : -(⌈B⌉ : ℝ) ≤ u n := by linarith [Int.le_ceil B]
    refine mem_iUnion₂.2 ⟨u n, ⟨⟨?_, ?_⟩, hn⟩, rfl⟩
    · exact_mod_cast h2
    · exact_mod_cast h1
  obtain ⟨c, hc0, hc⟩ := hc
  exact (countable_zsmul_eq_zero hc0).mono fun x hx => zsmul_eq_zero_of_tendsto hx hc

/-- If the characterized subgroup of the additive circle is a countable union of closed sets
and `u` has infinitely many nonzero terms, it is countable. -/
theorem charSet_countable {u : ℕ → ℤ} (hu : {n | u n ≠ 0}.Infinite) {F : ℕ → Set UnitAddCircle}
    (hF : ∀ m, IsClosed (F m)) (hH : charSet u = ⋃ m, F m) : (charSet u).Countable := by
  by_cases hb : ∃ B : ℝ, ∀ n, |(u n : ℝ)| ≤ B
  · obtain ⟨B, hB⟩ := hb
    exact charSet_countable_of_bounded hu hB
  push Not at hb
  by_contra hcount
  have hS : ¬ (seqSubgroup u : Set (ℕ →ᵇ UnitAddCircle)).Countable := fun h =>
    hcount ((h.image _).mono (charSet_subset_image u))
  obtain ⟨m, p, hp, r, hr, hball⟩ := exists_ball_subset hF hH
  set η : ℝ := min (r / 4) (1 / 8) with hηdef
  have hη : 0 < η := lt_min (by positivity) (by norm_num)
  have hη8 : η ≤ 1 / 8 := min_le_right _ _
  have hηr : η ≤ r / 4 := min_le_left _ _
  set e : ℕ → ℝ := fun j => η / 16 * (1 / 2) ^ j with hedef
  have he : ∀ j, 0 < e j := fun j => by positivity
  have heη : ∀ j, e j < η / 2 := fun j => by
    have : ((1 : ℝ) / 2) ^ j ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
    have := mul_le_mul_of_nonneg_left this (by positivity : (0 : ℝ) ≤ η / 16)
    simp only [hedef]
    linarith
  have hesum : ∀ J, ∑ i ∈ Finset.range J, e i ≤ η / 8 := fun J => by
    rw [← Finset.mul_sum]
    have := mul_le_mul_of_nonneg_left (sum_geometric_two_le J) (by positivity : (0 : ℝ) ≤ η / 16)
    linarith
  have hesummable : Summable e := summable_geometric_two.mul_left (η / 16)
  have step := fun j b => exists_step hS hb hη hη8 (he j) (heη j) b
  choose g hgS b' hbb' hgn hhead htail hlarge using step
  let bs : ℕ → ℕ := fun j => Nat.rec (motive := fun _ => ℕ) 1 (fun j bj => b' j bj) j
  have hbs0 : bs 0 = 1 := rfl
  have hbs : ∀ j, bs (j + 1) = b' j (bs j) := fun _ => rfl
  have hmono : StrictMono bs := strictMono_nat_of_lt_succ fun j => (hbs j) ▸ hbb' j (bs j)
  have hbs1 : ∀ j, 1 ≤ bs j := fun j => hbs0 ▸ hmono.monotone (Nat.zero_le j)
  let G : ℕ → ℕ →ᵇ UnitAddCircle := fun j => g j (bs j)
  -- Coordinates in the block of `j` are small for every other `i`.
  have hoff : ∀ i j k, i ≠ j → bs j ≤ k → k < bs (j + 1) → ‖G i k‖ < e i := by
    intro i j k hij hjk hkj
    rcases lt_or_gt_of_ne hij with h | h
    · exact htail i (bs i) k ((hbs i ▸ hmono.monotone h).trans hjk)
    · exact hhead i (bs i) k (hkj.trans_le (hmono.monotone h))
  set P : ℕ → ℕ →ᵇ UnitAddCircle := fun J => ∑ i ∈ Finset.range J, G i with hPdef
  have hPS : ∀ J, P J ∈ seqSubgroup u := fun J =>
    AddSubgroup.sum_mem _ fun i _ => hgS i (bs i)
  have hPapply : ∀ J k, P J k = ∑ i ∈ Finset.range J, G i k := fun J k => by simp [hPdef]
  have hPnorm : ∀ J, ‖P J‖ < r := by
    intro J
    refine ((norm_le (by positivity : (0 : ℝ) ≤ 2 * η + η / 8)).2 fun k => ?_).trans_lt
      (by linarith)
    rw [hPapply]
    refine (norm_sum_le _ _).trans ?_
    have hGle : ∀ i, ‖G i k‖ ≤ 2 * η := fun i => (norm_coe_le_norm _ k).trans (hgn i (bs i))
    by_cases hk : ∃ j, bs j ≤ k ∧ k < bs (j + 1)
    · obtain ⟨j, hj1, hj2⟩ := hk
      exact (sum_le_add_sum_of_le j J (by positivity) (fun i => (he i).le)
        (fun i hi => (hoff i j k hi hj1 hj2).le) (hGle j)).trans (by linarith [hesum J])
    · push Not at hk
      refine (sum_le_add_sum_of_le 0 J (by positivity) (fun i => (he i).le) (fun i _ => ?_)
        (hGle 0)).trans (by linarith [hesum J])
      by_cases hik : bs i ≤ k
      · exact (htail i (bs i) k (hbs i ▸ hk i hik)).le
      · exact (hhead i (bs i) k (not_le.1 hik)).le
  have hbase : ∀ J, p 0 + ∑ i ∈ Finset.range J, G i 0 ∈ F m := fun J => by
    rw [← hPapply]
    exact hball (P J) (hPS J) (hPnorm J)
  have hG0 : ∀ i, ‖G i 0‖ ≤ e i := fun i => (hhead i (bs i) 0 (hbs1 i)).le
  have hsum : Summable fun i => G i 0 := Summable.of_norm_bounded hesummable hG0
  set y := ∑' i, G i 0 with hydef
  have htend : Tendsto (fun J => ∑ i ∈ Finset.range J, G i 0) atTop (𝓝 y) :=
    hsum.hasSum.tendsto_sum_nat
  have hyF : p 0 + y ∈ F m :=
    (hF m).mem_of_tendsto (tendsto_const_nhds.add htend) (Eventually.of_forall hbase)
  have hyH : y ∈ charSet u := by
    have h1 : p 0 + y ∈ charSet u := hH ▸ mem_iUnion.2 ⟨m, hyF⟩
    have h2 : p 0 ∈ charSet u := apply_zero_mem hp
    have h3 := (show Tendsto (fun n => u n • (p 0 + y)) atTop (𝓝 0) from h1).sub
      (show Tendsto (fun n => u n • p 0) atTop (𝓝 0) from h2)
    change Tendsto (fun n => u n • y) atTop (𝓝 0)
    simpa [smul_add] using h3
  have hyc : Tendsto (fun k => coef u k • y) atTop (𝓝 0) := (tendsto_add_atTop_iff_nat 1).1 hyH
  have hlow : ∀ j, ∃ k, j ≤ k ∧ 3 * η / 8 ≤ ‖coef u k • y‖ := by
    intro j
    obtain ⟨k, hk1, hk2, hk3⟩ := hlarge j (bs j)
    refine ⟨k, (hmono.id_le j).trans hk1, ?_⟩
    have htk : Tendsto (fun J => coef u k • ∑ i ∈ Finset.range J, G i 0) atTop
        (𝓝 (coef u k • y)) := ((continuous_zsmul _).tendsto y).comp htend
    refine ge_of_tendsto htk.norm ?_
    filter_upwards [eventually_gt_atTop j] with J hJ
    have hPk := (mem_seqSubgroup.1 (hPS J)).1 k
    rw [hPapply, hPapply] at hPk
    rw [← hPk, ← Finset.add_sum_erase _ _ (Finset.mem_range.2 hJ)]
    have hrest : ‖∑ i ∈ (Finset.range J).erase j, G i k‖ ≤ η / 8 := by
      refine (norm_sum_le _ _).trans ?_
      refine (Finset.sum_le_sum fun i hi => (hoff i j k (Finset.ne_of_mem_erase hi) hk1
        (hbs j ▸ hk2)).le).trans ?_
      exact (Finset.sum_le_sum_of_subset_of_nonneg (Finset.erase_subset _ _)
        fun i _ _ => (he i).le).trans (hesum J)
    have htri := norm_sub_le (G j k + ∑ i ∈ (Finset.range J).erase j, G i k)
      (∑ i ∈ (Finset.range J).erase j, G i k)
    rw [add_sub_cancel_right] at htri
    linarith
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 hyc (3 * η / 8) (by positivity)
  obtain ⟨k, hk, hk'⟩ := hlow N
  have := hN k hk
  rw [dist_zero_right] at this
  linarith

end TopologyByExample.CharacterizedFSigma

end
end _Consolidated_005

-- Source: TbeOp4041/WedgeRefinement.lean
section _Consolidated_006

/-!
# Tree-likeness of the finite wedge

Refine the pullbacks of a cover simultaneously on the three copies. Choose
the member at the base point so it refines the same set on all three copies.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologyByExample.TreeLike
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-- Three copies of a continuum with tree covers, joined at a point, have tree covers. -/
theorem hasTreeCovers {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ConnectedSpace X] [Nontrivial X] (p : X) (hX : HasTreeCovers X) :
    HasTreeCovers (Space p) := by
  classical
  intro k W hWo hW
  have covered := Set.iUnion_eq_univ_iff.mp hW
  obtain ⟨k₀, hk₀⟩ := covered (none : Nodes p)
  let J := Fin 3 → Fin k
  let F (s : J) : Set X := (⋂ i, branch p i ⁻¹' W (s i)) ∩
    (if (∀ i, s i = k₀) then univ else {p}ᶜ)
  have hFo (s : J) : IsOpen (F s) := by
    apply IsOpen.inter (isOpen_iInter_of_finite fun i => (hWo (s i)).preimage (continuous_put p i))
    split <;> simp
  have hF (x : X) : ∃ s, x ∈ F s := by
    by_cases hx : x = p
    · subst x
      refine ⟨fun _ => k₀, Set.mem_iInter.mpr (fun i => ?_), by simp⟩
      simpa only [Set.mem_preimage, branch, put_root] using hk₀
    · choose s hs using (fun i : Fin 3 => covered (branch p i x))
      exact ⟨s, Set.mem_iInter.mpr hs, by split <;> simp [hx]⟩
  let e := Fintype.equivFin J
  obtain ⟨V, _, G, U, hU, hsub⟩ := hX _ (fun i => F (e.symm i)) (fun i => hFo _)
    (Set.iUnion_eq_univ_iff.mpr fun x => by
      obtain ⟨s, hs⟩ := hF x
      exact ⟨e s, by simpa using hs⟩)
  choose f hf using hsub
  let s (a : V) := e.symm (f a)
  have hs (a : V) : U a ⊆ F (s a) := hf a
  obtain ⟨r, hr⟩ := Set.iUnion_eq_univ_iff.mp hU.iUnion_eq p
  have hc (i : Fin 3) : s r i = k₀ := by
    have hh := (hs r hr).2
    split at hh
    · exact ‹∀ i, s r i = k₀› i
    · exact (hh rfl).elim
  let U' := clean p r U
  have hp (a : V) : p ∈ U' a ↔ a = r := by
    change (_ ∧ (a = r ∨ p ≠ p)) ↔ a = r
    exact ⟨fun ha => ha.2.resolve_right (not_not_intro rfl), fun ha => ⟨ha ▸ hr, Or.inl ha⟩⟩
  let _ := Fintype.ofFinite (Nodes r)
  refine ⟨Nodes r, inferInstance, graph G r, member p r U',
    member_treeCover (clean_treeCover hU hr) hp, ?_⟩
  intro v
  obtain ⟨i, a, rfl⟩ := exists_put v
  by_cases ha : a = r
  · subst a
    refine ⟨k₀, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    have hbr := (put_eq.mp hb).1
    subst b
    have hy := Set.mem_iInter.mp (hs r hx.1).1 j
    exact hc j ▸ hy
  · refine ⟨s a i, ?_⟩
    rintro z ⟨j, b, x, hb, hx, rfl⟩
    obtain ⟨rfl, hij | hbr⟩ := put_eq.mp hb
    · subst i
      exact Set.mem_iInter.mp (hs b hx.1).1 j
    · exact (ha hbr).elim

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

end
end
end _Consolidated_006

-- Source: TbeOp1487/Density.lean
section _Consolidated_007

/-!
# Every nonzero cyclic subgroup is dense for the norm `normN`

`exists_normN_zsmul_sub_lt`: for `t ≠ 0`, every real `s` and every `ε > 0` there is an integer
`k` with `normN (k t - s) < ε`.

We reduce to `t > 0` and `s ∈ [0, t]`, and choose a stage `n ≥ 3` with `t ∈ [T n⁻¹, T n]` and
`ε n ≤ ε`. The uniform bound of stage `n` gives `k ≤ K n` and an index `j₀` such that
`‖(k t - s) c‖ < ε n / 4` at every atom `c` of stage `n` other than `c n j₀`; that atom has
weight `2⁻ⁿ ≤ ε n / 2`, so `D n (k t - s) ≤ ε n / 2`. As `|k t - s| ≤ (K n + 1) T n`, the error
`|normN (k t - s) - D n (k t - s)| ≤ 4 |k t - s| η (n + 1)` is at most `ε n / 3` by the choice
of `η (n + 1)`.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- `2 (n + 1) ≤ 2 ⁿ` for `n ≥ 3`. -/
theorem two_mul_succ_le_two_pow {n : ℕ} (hn : 3 ≤ n) : 2 * (n + 1) ≤ 2 ^ n := by
  induction n, hn using Nat.le_induction with
  | base => norm_num
  | succ n hn ih => rw [pow_succ]; omega

/-- The density statement for `t > 0` and `s ∈ [0, t]`, with a natural number `k`. -/
theorem exists_normN_sub_lt_of_pos {t : ℝ} (ht : 0 < t) {s : ℝ} (hs0 : 0 ≤ s) (hst : s ≤ t)
    {ε : ℝ} (hε : 0 < ε) : ∃ k : ℕ, normN (k * t - s) < ε := by
  set n : ℕ := ⌈t⌉₊ + ⌈t⁻¹⌉₊ + ⌈ε⁻¹⌉₊ + 3 with hn_def
  have hn3 : 3 ≤ n := by omega
  have hnR : (n : ℝ) = ⌈t⌉₊ + ⌈t⁻¹⌉₊ + ⌈ε⁻¹⌉₊ + 3 := by rw [hn_def]; push_cast; ring
  have h1 := Nat.le_ceil t
  have h2 := Nat.le_ceil t⁻¹
  have h3 := Nat.le_ceil ε⁻¹
  have hc1 : (0 : ℝ) ≤ ⌈t⌉₊ := Nat.cast_nonneg _
  have hc2 : (0 : ℝ) ≤ ⌈t⁻¹⌉₊ := Nat.cast_nonneg _
  have hc3 : (0 : ℝ) ≤ ⌈ε⁻¹⌉₊ := Nat.cast_nonneg _
  have htT : t ≤ boxT n := by unfold boxT; linarith
  have htT' : (boxT n)⁻¹ ≤ t := by
    rw [inv_le_comm₀ (boxT_pos n) ht]
    unfold boxT; linarith
  have heps : eps n ≤ ε := by
    unfold eps
    rw [div_le_iff₀ (by positivity), ← div_le_iff₀' hε, one_div]
    linarith
  obtain ⟨k, hk, j₀, hj⟩ := (stage n).K_spec t ⟨htT', htT⟩ s ⟨hs0, hst.trans htT⟩
  refine ⟨k, ?_⟩
  set y : ℝ := k * t - s with hy
  -- the average at stage `n`
  have hD : D n y ≤ eps n / 2 := by
    have hsum : ∑ j, circNorm (y * atom n j) ≤
        ∑ j : Fin (2 ^ n), (eps n / 4 + if j = j₀ then 1 / 2 else 0) := by
      refine Finset.sum_le_sum fun j _ ↦ ?_
      by_cases hjj : j = j₀
      · simp only [hjj, ite_true]
        linarith [circNorm_le_half (y * atom n j₀), eps_pos n]
      · simp only [hjj, ite_false, add_zero]
        exact (hj j hjj).le
    rw [Finset.sum_add_distrib, Finset.sum_ite_eq' Finset.univ j₀,
      ite_eq_left_iff.mpr (fun h ↦ absurd (Finset.mem_univ _) h), Finset.sum_const,
      Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at hsum
    have hpow : (2 : ℝ) * (n + 1) ≤ 2 ^ n := by exact_mod_cast two_mul_succ_le_two_pow hn3
    have h2n : (0 : ℝ) < 2 ^ n := by positivity
    rw [D]
    calc ((2 : ℝ) ^ n)⁻¹ * ∑ j, circNorm (y * atom n j)
        ≤ ((2 : ℝ) ^ n)⁻¹ * ((2 : ℝ) ^ n * (eps n / 4) + 1 / 2) := by
          gcongr
          push_cast at hsum
          exact hsum
      _ = eps n / 4 + ((2 : ℝ) ^ n)⁻¹ / 2 := by field_simp
      _ ≤ eps n / 4 + eps n / 4 := by
          have : ((2 : ℝ) ^ n)⁻¹ / 2 ≤ eps n / 4 := by
            have hi : ((2 : ℝ) ^ n)⁻¹ ≤ (2 * ((n : ℝ) + 1))⁻¹ := inv_anti₀ (by positivity) hpow
            unfold eps
            calc ((2 : ℝ) ^ n)⁻¹ / 2 ≤ (2 * ((n : ℝ) + 1))⁻¹ / 2 := by gcongr
              _ = 1 / ((n : ℝ) + 1) / 4 := by field_simp; ring
          linarith
      _ = eps n / 2 := by ring
  -- the size of `y`
  have hyb : |y| ≤ ((stage n).K + 1) * boxT n := by
    have hkK : (k : ℝ) ≤ (stage n).K := by exact_mod_cast hk
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    rw [abs_le]
    constructor <;> nlinarith [boxT_pos n]
  have htail := abs_normN_sub_D_le n y
  have hsc := scale_succ_le_eps n
  have hK : (0 : ℝ) < ((stage n).K + 1) * boxT n := mul_pos (by positivity) (boxT_pos n)
  have hsc' : 4 * |y| * scale (n + 1) ≤ eps n / 3 := by
    rw [le_div_iff₀ (by rw [mul_assoc]; exact mul_pos (by norm_num) hK)] at hsc
    have := scale_pos (n + 1)
    have h4 : 4 * |y| * scale (n + 1) ≤ 4 * (((stage n).K + 1) * boxT n) * scale (n + 1) := by
      gcongr
    nlinarith
  rw [abs_le] at htail
  linarith [eps_pos n]

/-- **Density of cyclic subgroups.** For `t ≠ 0`, every real `s` and `ε > 0` there is an
integer `k` with `normN (k t - s) < ε`. -/
theorem exists_normN_zsmul_sub_lt {t : ℝ} (ht : t ≠ 0) (s : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ k : ℤ, normN (k * t - s) < ε := by
  have pos : ∀ t : ℝ, 0 < t → ∃ k : ℤ, normN (k * t - s) < ε := by
    intro t ht
    have hf0 := Int.fract_nonneg (s / t)
    have hf1 := Int.fract_lt_one (s / t)
    obtain ⟨k, hk⟩ := exists_normN_sub_lt_of_pos ht (s := Int.fract (s / t) * t)
      (mul_nonneg hf0 ht.le) (by nlinarith) hε
    refine ⟨k + ⌊s / t⌋, ?_⟩
    convert hk using 2
    rw [Int.fract]
    push_cast
    field_simp
    ring
  rcases ht.lt_or_gt with hneg | hpos
  · obtain ⟨k, hk⟩ := pos (-t) (neg_pos.mpr hneg)
    exact ⟨-k, by convert hk using 2; push_cast; ring⟩
  · exact pos t hpos

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end
end _Consolidated_007

-- Source: TbeOp1487/Witness.lean
section _Consolidated_008

/-!
# An infinite Hausdorff abelian group whose closed subgroups are all connected

`Witness` is the additive group of `ℝ` with the group norm `normN` of `TbeOp1487.Norm`.

## Main results

* `Witness` is a normed (hence Hausdorff, topological) abelian group, infinite, and connected:
  `normN y` is at most a constant times `|y|`, so the identity map from `ℝ` with its usual
  topology onto `Witness` is continuous (`continuous_toWitness`).
* `dense_zmultiples`: every nonzero cyclic subgroup of `Witness` is dense
  (`exists_normN_zsmul_sub_lt`).
* `connectedSpace_of_isClosed`: in a connected topological group in which every nontrivial
  cyclic subgroup is dense, every closed subgroup is trivial or the whole group, hence connected.
* `closedSubgroups_connected`: every closed subgroup of `Multiplicative Witness` is connected.

This file is part of our own argument for Open Problem 1.4.4 of Arhangel'skii and Tkachenko
(see `TopologyByExample.OpenProblems.Solutions.TbeOp1487`); it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1487

/-- `normN` as an additive group norm on `ℝ`. -/
def groupNorm : AddGroupNorm ℝ where
  toFun := normN
  map_zero' := normN_zero
  add_le' := normN_add_le
  neg' := normN_neg
  eq_zero_of_map_eq_zero' y hy := by
    by_contra h
    exact (normN_pos h).ne' hy

/-- The witness group: the additive group of `ℝ` with the norm `normN`. -/
def Witness : Type := ℝ

instance : AddCommGroup Witness := inferInstanceAs (AddCommGroup ℝ)

instance : NormedAddCommGroup Witness :=
  AddGroupNorm.toNormedAddCommGroup (E := Witness) groupNorm

instance : Infinite Witness := inferInstanceAs (Infinite ℝ)

/-- The identity map from `ℝ` to `Witness`, as an additive homomorphism. -/
def toWitness : ℝ →+ Witness := AddMonoidHom.id ℝ

/-- The norm of `Witness` is `normN`. -/
theorem norm_toWitness (y : ℝ) : ‖toWitness y‖ = normN y := rfl

/-- The identity from `ℝ` (usual topology) to `Witness` is continuous. -/
theorem continuous_toWitness : Continuous toWitness :=
  AddMonoidHomClass.continuous_of_bound toWitness
    (((2 : ℝ) ^ 0)⁻¹ * ∑ j, |atom 0 j| + 4) fun y ↦ by
      rw [norm_toWitness, Real.norm_eq_abs, mul_comm]
      exact normN_le y

/-- The identity from `ℝ` to `Witness` is surjective. -/
theorem surjective_toWitness : Function.Surjective toWitness := fun y ↦ ⟨y, rfl⟩

instance : ConnectedSpace Witness :=
  surjective_toWitness.connectedSpace continuous_toWitness

/-- Every nonzero cyclic subgroup of `Witness` is dense. -/
theorem dense_zmultiples {t : Witness} (ht : t ≠ 0) :
    Dense (AddSubgroup.zmultiples t : Set Witness) := by
  refine Metric.dense_iff.mpr fun x r hr ↦ ?_
  obtain ⟨k, hk⟩ := exists_normN_zsmul_sub_lt (t := (t : ℝ)) ht (x : ℝ) hr
  refine ⟨k • t, ?_, AddSubgroup.zsmul_mem_zmultiples t k⟩
  rw [Metric.mem_ball, dist_eq_norm]
  have e : (k • t - x : Witness) = (k * (show ℝ from t) - (show ℝ from x) : ℝ) := by
    change k • (show ℝ from t) - (show ℝ from x) = _
    rw [zsmul_eq_mul]
  rw [e]
  exact hk

/-- In a connected topological group in which every nontrivial cyclic subgroup is dense, every
closed subgroup is connected: it is trivial or the whole group. -/
theorem connectedSpace_of_isClosed {G : Type*} [Group G] [TopologicalSpace G] [ConnectedSpace G]
    (hd : ∀ g : G, g ≠ 1 → Dense (Subgroup.zpowers g : Set G)) (H : Subgroup G)
    (hH : IsClosed (H : Set G)) : ConnectedSpace H := by
  suffices hc : IsConnected (H : Set G) from isConnected_iff_connectedSpace.mp hc
  by_cases h : ∃ g ∈ H, g ≠ 1
  · obtain ⟨g, hgH, hg⟩ := h
    have hsub : (Subgroup.zpowers g : Set G) ⊆ H := Subgroup.zpowers_le.mpr hgH
    have huniv : (H : Set G) = univ :=
      eq_univ_of_univ_subset ((hd g hg).closure_eq ▸ closure_minimal hsub hH)
    rw [huniv]
    exact isConnected_univ
  · simp only [not_exists, not_and, not_not] at h
    have h1 : (H : Set G) = {1} := Set.eq_singleton_iff_unique_mem.mpr ⟨H.one_mem, h⟩
    rw [h1]
    exact isConnected_singleton

instance : Infinite (Multiplicative Witness) := inferInstanceAs (Infinite Witness)

instance : ConnectedSpace (Multiplicative Witness) := inferInstanceAs (ConnectedSpace Witness)

/-- Every nontrivial cyclic subgroup of `Multiplicative Witness` is dense. -/
theorem dense_zpowers {g : Multiplicative Witness} (hg : g ≠ 1) :
    Dense (Subgroup.zpowers g : Set (Multiplicative Witness)) := by
  have ht : Multiplicative.toAdd g ≠ 0 := hg
  have hsub : (AddSubgroup.zmultiples (Multiplicative.toAdd g) : Set Witness) ⊆
      (Subgroup.zpowers g : Set (Multiplicative Witness)) := by
    rintro x ⟨k, rfl⟩
    exact ⟨k, rfl⟩
  exact (dense_zmultiples ht).mono hsub

/-- Every closed subgroup of `Multiplicative Witness` is connected. -/
theorem closedSubgroups_connected (H : Subgroup (Multiplicative Witness))
    (hH : IsClosed (H : Set (Multiplicative Witness))) : ConnectedSpace H :=
  connectedSpace_of_isClosed (fun _ hg ↦ dense_zpowers hg) H hH

end TopologyByExample.OpenProblems.Solutions.TbeOp1487

end
end _Consolidated_008

-- Source: TbeOp3453/Basic.lean
section _Consolidated_009

/-!
# Boxes and prefix moves in the space of sequences of binary sequences

We work in `Z = ℕ → ℕ → Bool`, a countable power of the Cantor cube; a point is a sequence of rows,
each row a binary sequence. The set `U n x` of points agreeing with `x` on the first `n` entries of
each of the first `n` rows is clopen, and these sets form a neighbourhood basis at `x`; every
continuous Boolean function on `Z` is determined at a uniform depth.

A *box* `box qs`, for a finite list `qs` of finite binary words, is the set of points whose `i`-th
row begins with the `i`-th word. The *move* `move qs ps` replaces, in every row, the prefix given
by `qs` with the prefix given by `ps`; it maps `box qs` onto `box ps`, with inverse `move ps qs`,
and it changes each row only within its tail-equivalence class. Any box can be cut into as many
boxes as a given nonempty disjoint family of boxes, and every nonempty clopen set is a finite
disjoint union of boxes.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

open TbeOp0149

/-- Sequences of binary sequences. -/
abbrev Z := ℕ → ℕ → Bool

/-! ### Uniform neighbourhoods -/

/-- The points agreeing with `x` on the first `n` entries of each of the first `n` rows. -/
def U (n : ℕ) (x : Z) : Set Z := {y | ∀ i < n, ∀ j < n, y i j = x i j}

theorem mem_U_self (n : ℕ) (x : Z) : x ∈ U n x := fun _ _ _ _ ↦ rfl

theorem mem_U_comm {n : ℕ} {x y : Z} : y ∈ U n x ↔ x ∈ U n y :=
  ⟨fun h i hi j hj ↦ (h i hi j hj).symm, fun h i hi j hj ↦ (h i hi j hj).symm⟩

theorem mem_U_trans {n : ℕ} {x y z : Z} (h₁ : y ∈ U n x) (h₂ : z ∈ U n y) : z ∈ U n x :=
  fun i hi j hj ↦ (h₂ i hi j hj).trans (h₁ i hi j hj)

theorem U_mono {m n : ℕ} (h : m ≤ n) (x : Z) : U n x ⊆ U m x :=
  fun _ hy i hi j hj ↦ hy i (lt_of_lt_of_le hi h) j (lt_of_lt_of_le hj h)

theorem U_eq_of_mem {n : ℕ} {x y : Z} (h : y ∈ U n x) : U n y = U n x :=
  Set.ext fun _ ↦ ⟨fun hz ↦ mem_U_trans h hz, fun hz ↦ mem_U_trans (mem_U_comm.1 h) hz⟩

theorem isClopen_U (n : ℕ) (x : Z) : IsClopen (U n x) := by
  have hc : Continuous fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2 :=
    continuous_pi fun p ↦ (continuous_apply (p.2 : ℕ)).comp (continuous_apply (p.1 : ℕ))
  have : U n x = (fun y : Z ↦ fun p : Fin n × Fin n ↦ y p.1 p.2) ⁻¹'
      {fun p : Fin n × Fin n ↦ x p.1 p.2} := by
    ext y
    simp only [U, Set.mem_ofPred_eq, mem_preimage, mem_singleton_iff, funext_iff, Prod.forall]
    exact ⟨fun h a b ↦ h a a.isLt b b.isLt, fun h i hi j hj ↦ h ⟨i, hi⟩ ⟨j, hj⟩⟩
  rw [this]
  exact (isClopen_discrete _).preimage hc

theorem isOpen_U (n : ℕ) (x : Z) : IsOpen (U n x) := (isClopen_U n x).isOpen

/-- An element of a finite set of naturals is below its supremum plus one. -/
theorem lt_finset_sup_succ {I : Finset ℕ} {a : ℕ} (ha : a ∈ I) : a < I.sup id + 1 :=
  Nat.lt_succ_of_le (I.le_sup (f := id) ha)

/-- The sets `U n x` form a neighbourhood basis at `x`. -/
theorem exists_U_subset {O : Set Z} (hO : IsOpen O) {x : Z} (hx : x ∈ O) :
    ∃ n, U n x ⊆ O := by
  obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO x hx
  have hrow : ∀ a ∈ I, ∃ m, ∀ y : ℕ → Bool, (∀ j < m, y j = x a j) → y ∈ u a := by
    intro a ha
    obtain ⟨J, v, hv, hsub'⟩ := isOpen_pi_iff.1 (hu a ha).1 (x a) (hu a ha).2
    refine ⟨J.sup id + 1, fun y hy ↦ hsub' fun b hb ↦ ?_⟩
    rw [hy b (lt_finset_sup_succ hb)]
    exact (hv b hb).2
  choose! m hm using hrow
  refine ⟨max (I.sup id + 1) (I.sup m), fun y hy ↦ hsub fun a ha ↦ hm a ha _ fun j hj ↦ ?_⟩
  exact hy a (lt_of_lt_of_le (lt_finset_sup_succ ha) (le_max_left _ _)) j
    (lt_of_lt_of_le hj ((I.le_sup ha).trans (le_max_right _ _)))

/-- A continuous Boolean function on `Z` is determined at a uniform depth. -/
theorem exists_depth (f : Z → Bool) (hf : Continuous f) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y = f x := by
  have hloc : ∀ x, ∃ n, U n x ⊆ f ⁻¹' {f x} := fun x ↦
    exists_U_subset ((isOpen_discrete _).preimage hf) rfl
  choose n hn using hloc
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ U (n x) x)
    (fun x ↦ isOpen_U _ _) fun x _ ↦ mem_iUnion.2 ⟨x, mem_U_self _ _⟩
  refine ⟨t.sup n, fun x y hy ↦ ?_⟩
  obtain ⟨z, hz, hxz⟩ := mem_iUnion₂.1 (ht (mem_univ x))
  have hle : n z ≤ t.sup n := t.le_sup hz
  have hyz : y ∈ U (n z) z := by
    rw [← U_eq_of_mem hxz]
    exact U_mono hle x hy
  exact (hn z hyz).trans (hn z hxz).symm

/-! ### Boxes and moves -/

/-- Replace the first `m` entries of `x` by the word `p`. -/
def pre (p : List Bool) (m : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  fun j ↦ if j < p.length then p.getD j false else x (j - p.length + m)

/-- The `i`-th word of a list of words (empty beyond its length). -/
def row (qs : List (List Bool)) (i : ℕ) : List Bool := qs.getD i []

theorem row_eq_nil {qs : List (List Bool)} {i : ℕ} (h : qs.length ≤ i) : row qs i = [] := by
  simp [row, List.getD_eq_getElem?_getD, List.getElem?_eq_none h]

/-- The points whose `i`-th row begins with the `i`-th word of `qs`, for every `i`. -/
def box (qs : List (List Bool)) : Set Z :=
  {z | ∀ i j, j < (row qs i).length → z i j = (row qs i).getD j false}

/-- Replace, in every row, the prefix given by `qs` with the prefix given by `ps`. -/
def move (qs ps : List (List Bool)) (z : Z) : Z :=
  fun i ↦ pre (row ps i) (row qs i).length (z i)

theorem move_mem_box (qs ps : List (List Bool)) (z : Z) : move qs ps z ∈ box ps := by
  intro i j h
  simp [move, pre, h]

theorem move_move {qs ps : List (List Bool)} {z : Z} (hz : z ∈ box qs) :
    move ps qs (move qs ps z) = z := by
  funext i j
  simp only [move, pre]
  by_cases h : j < (row qs i).length
  · simp [h, hz i j h]
  · have h' : ¬ j - (row qs i).length + (row ps i).length < (row ps i).length := by omega
    simp only [h, h', ite_false]
    congr 1
    omega

theorem tailEq_move (qs ps : List (List Bool)) (z : Z) (i : ℕ) :
    TailEq (move qs ps z i) (z i) := by
  refine ⟨(row ps i).length, (row qs i).length, fun k ↦ ?_⟩
  have h : ¬ (row ps i).length + k < (row ps i).length := by omega
  simp only [move, pre, h, ite_false]
  congr 1
  omega

theorem continuous_move (qs ps : List (List Bool)) : Continuous (move qs ps) := by
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  simp only [move, pre]
  split_ifs
  · exact continuous_const
  · exact (continuous_apply _).comp (continuous_apply i)

theorem isOpen_box (qs : List (List Bool)) : IsOpen (box qs) := by
  have : box qs = ⋂ i : Fin qs.length, ⋂ j : Fin (row qs i).length,
      {z : Z | z i j = (row qs i).getD j false} := by
    ext z
    simp only [box, Set.mem_ofPred_eq, mem_iInter]
    constructor
    · intro h i j
      exact h i j j.isLt
    · intro h i j hj
      by_cases hi : i < qs.length
      · exact h ⟨i, hi⟩ ⟨j, hj⟩
      · rw [row_eq_nil (not_lt.1 hi)] at hj
        simp at hj
  rw [this]
  refine isOpen_iInter_of_finite fun i ↦ isOpen_iInter_of_finite fun j ↦ ?_
  change IsOpen ((fun z : Z ↦ z i j) ⁻¹' {(row qs i).getD j false})
  exact (isOpen_discrete _).preimage ((continuous_apply (j : ℕ)).comp (continuous_apply (i : ℕ)))

theorem box_nonempty (qs : List (List Bool)) : (box qs).Nonempty :=
  ⟨_, move_mem_box [] qs fun _ _ ↦ false⟩

/-! ### Uniform boxes -/

/-- The word list describing `U n x`. -/
def code (n : ℕ) (x : Z) : List (List Bool) := (List.range n).map fun i ↦ (List.range n).map (x i)

theorem row_code (n : ℕ) (x : Z) (i : ℕ) :
    row (code n x) i = if i < n then (List.range n).map (x i) else [] := by
  unfold row code
  by_cases hi : i < n
  · simp [hi, List.getD_eq_getElem?_getD]
  · simp [hi, List.getD_eq_getElem?_getD]

theorem box_code (n : ℕ) (x : Z) : box (code n x) = U n x := by
  ext z
  simp only [box, U, Set.mem_ofPred_eq, row_code]
  constructor
  · intro h i hi j hj
    have := h i j (by simp [hi, hj])
    simpa [hi, List.getD_eq_getElem?_getD, List.getElem?_range hj] using this
  · intro h i j hj
    by_cases hi : i < n
    · simp only [hi, ite_true, List.length_map, List.length_range] at hj ⊢
      simpa [List.getD_eq_getElem?_getD, List.getElem?_range hj] using h i hi j hj
    · simp [hi] at hj

theorem code_congr {n : ℕ} {x y : Z} (h : y ∈ U n x) : code n y = code n x := by
  refine List.map_congr_left fun i hi ↦ List.map_congr_left fun j hj ↦ ?_
  exact h i (List.mem_range.1 hi) j (List.mem_range.1 hj)

/-! ### Cutting boxes -/

/-- Lengthen the first word of `qs` by `v`. -/
def ext0 (qs : List (List Bool)) (v : List Bool) : List (List Bool) := (row qs 0 ++ v) :: qs.tail

theorem row_ext0_succ (qs : List (List Bool)) (v : List Bool) (i : ℕ) :
    row (ext0 qs v) (i + 1) = row qs (i + 1) := by
  cases qs <;> simp [row, ext0]

theorem mem_box_ext0 {qs : List (List Bool)} {b : Bool} {z : Z} :
    z ∈ box (ext0 qs [b]) ↔ z ∈ box qs ∧ z 0 (row qs 0).length = b := by
  have h0 : row (ext0 qs [b]) 0 = row qs 0 ++ [b] := by simp [row, ext0]
  constructor
  · intro h
    refine ⟨fun i j hj ↦ ?_, ?_⟩
    · cases i with
      | zero =>
        have := h 0 j (by rw [h0]; simp; omega)
        rw [this, h0, List.getD_append _ _ _ _ hj]
      | succ i =>
        have := h (i + 1) j (by rw [row_ext0_succ]; exact hj)
        rwa [row_ext0_succ] at this
    · have := h 0 (row qs 0).length (by rw [h0]; simp)
      rw [this, h0, List.getD_append_right _ _ _ _ le_rfl]
      simp
  · rintro ⟨h, hb⟩ i j hj
    cases i with
    | zero =>
      rw [h0] at hj ⊢
      by_cases hj' : j < (row qs 0).length
      · rw [List.getD_append _ _ _ _ hj', h 0 j hj']
      · have : j = (row qs 0).length := by simp at hj; omega
        subst this
        rw [List.getD_append_right _ _ _ _ le_rfl]
        simp [hb]
    | succ i =>
      rw [row_ext0_succ] at hj ⊢
      exact h (i + 1) j hj

theorem box_ext0_subset (qs : List (List Bool)) (b : Bool) : box (ext0 qs [b]) ⊆ box qs :=
  fun _ h ↦ (mem_box_ext0.1 h).1

theorem box_ext0_union (qs : List (List Bool)) :
    box (ext0 qs [false]) ∪ box (ext0 qs [true]) = box qs := by
  ext z
  simp only [mem_union, mem_box_ext0]
  cases z 0 (row qs 0).length <;> simp

theorem disjoint_box_ext0 (qs : List (List Bool)) :
    Disjoint (box (ext0 qs [false])) (box (ext0 qs [true])) := by
  refine disjoint_left.2 fun z h₁ h₂ ↦ ?_
  have := (mem_box_ext0.1 h₁).2.symm.trans (mem_box_ext0.1 h₂).2
  simp at this

/-- Two word lists with disjoint boxes. -/
def DisjBox (a b : List (List Bool)) : Prop := Disjoint (box a) (box b)

/-- A list of pairs of word lists whose first boxes are pairwise disjoint with union `V` and whose
second boxes are pairwise disjoint with union `W`. -/
structure Pieces (V W : Set Z) (l : List (List (List Bool) × List (List Bool))) : Prop where
  pw₁ : l.Pairwise fun p q ↦ DisjBox p.1 q.1
  pw₂ : l.Pairwise fun p q ↦ DisjBox p.2 q.2
  union₁ : ⋃ p ∈ l, box p.1 = V
  union₂ : ⋃ p ∈ l, box p.2 = W

/-- A box can be cut into pieces matching a nonempty pairwise disjoint list of boxes. -/
theorem exists_pieces_of_list (lw : List (List (List Bool))) (hne : lw ≠ [])
    (hpw : lw.Pairwise DisjBox) (qs : List (List Bool)) :
    ∃ l, Pieces (box qs) (⋃ d ∈ lw, box d) l := by
  induction lw generalizing qs with
  | nil => exact absurd rfl hne
  | cons d rest ih =>
    rcases rest with _ | ⟨d', rest'⟩
    · refine ⟨[(qs, d)], by simp, by simp, by simp, by simp⟩
    · obtain ⟨hd, hrest⟩ := List.pairwise_cons.1 hpw
      obtain ⟨l', hl'⟩ := ih (List.cons_ne_nil _ _) hrest (ext0 qs [true])
      refine ⟨(ext0 qs [false], d) :: l', ⟨?_, ?_, ?_, ?_⟩⟩
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₁⟩
        have hsub : box p.1 ⊆ box (ext0 qs [true]) := by
          rw [← hl'.union₁]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        exact (disjoint_box_ext0 qs).mono_right hsub
      · refine List.pairwise_cons.2 ⟨fun p hp ↦ ?_, hl'.pw₂⟩
        have hsub : box p.2 ⊆ ⋃ e ∈ d' :: rest', box e := by
          rw [← hl'.union₂]
          exact fun z hz ↦ mem_iUnion₂.2 ⟨p, hp, hz⟩
        refine disjoint_left.2 fun z hz hz' ↦ ?_
        obtain ⟨e, he, hze⟩ := mem_iUnion₂.1 (hsub hz')
        exact disjoint_left.1 (hd e he) hz hze
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₁, box_ext0_union]
      · simp only [List.mem_cons, iUnion_iUnion_eq_or_left]
        rw [hl'.union₂]
        simp only [List.mem_cons, iUnion_iUnion_eq_or_left]

/-- Every nonempty clopen set is a finite pairwise disjoint union of boxes. -/
theorem exists_list_of_isClopen {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ lw : List (List (List Bool)), lw ≠ [] ∧ lw.Pairwise DisjBox ∧ ⋃ d ∈ lw, box d = W := by
  classical
  obtain ⟨N, hN⟩ := exists_depth W.boolIndicator ((continuous_boolIndicator_iff_isClopen W).2 hW)
  have hNW : ∀ x ∈ W, U N x ⊆ W := fun x hx y hy ↦ by
    have := hN x y hy
    simp only [boolIndicator, hx] at this
    by_contra h
    simp [h] at this
  let ext (t : Fin N → Fin N → Bool) : Z := fun i j ↦
    if h : i < N ∧ j < N then t ⟨i, h.1⟩ ⟨j, h.2⟩ else false
  have hS : (Set.range fun t ↦ code N (ext t)).Finite := Set.finite_range _
  have hcode : ∀ x, code N x ∈ Set.range fun t ↦ code N (ext t) := fun x ↦
    ⟨fun i j ↦ x i j, code_congr fun i hi j hj ↦ by simp [ext, hi, hj]⟩
  let lw := (hS.toFinset.filter fun c ↦ (box c ∩ W).Nonempty).toList
  have hmem : ∀ c, c ∈ lw ↔ ∃ x, c = code N x ∧ (U N x ∩ W).Nonempty := by
    intro c
    simp only [lw, Finset.mem_toList, Finset.mem_filter, Set.Finite.mem_toFinset]
    constructor
    · rintro ⟨⟨t, rfl⟩, hne⟩
      exact ⟨ext t, rfl, by rwa [← box_code]⟩
    · rintro ⟨x, rfl, hne⟩
      exact ⟨hcode x, by rwa [box_code]⟩
  have hsub : ∀ x, (U N x ∩ W).Nonempty → U N x ⊆ W := by
    rintro x ⟨y, hy, hyW⟩
    rw [← U_eq_of_mem hy]
    exact hNW y hyW
  refine ⟨lw, ?_, ?_, ?_⟩
  · obtain ⟨x, hx⟩ := hne
    intro h
    have := (hmem (code N x)).2 ⟨x, rfl, x, mem_U_self _ _, hx⟩
    simp [h] at this
  · refine List.Nodup.pairwise_of_forall_ne (Finset.nodup_toList _) fun a ha b hb hab ↦ ?_
    obtain ⟨x, rfl, -⟩ := (hmem a).1 ha
    obtain ⟨y, rfl, -⟩ := (hmem b).1 hb
    refine disjoint_left.2 fun z hzx hzy ↦ hab ?_
    rw [box_code] at hzx hzy
    exact (code_congr (mem_U_trans hzx (mem_U_comm.1 hzy))).symm
  · ext z
    simp only [mem_iUnion, exists_prop]
    constructor
    · rintro ⟨c, hc, hz⟩
      obtain ⟨x, rfl, hne'⟩ := (hmem c).1 hc
      rw [box_code] at hz
      exact hsub x hne' hz
    · intro hz
      refine ⟨code N z, (hmem _).2 ⟨z, rfl, z, mem_U_self _ _, hz⟩, ?_⟩
      rw [box_code]
      exact mem_U_self _ _

/-- A box and a nonempty clopen set can be cut into matching finite families of boxes. -/
theorem exists_pieces (qs : List (List Bool)) {W : Set Z} (hW : IsClopen W) (hne : W.Nonempty) :
    ∃ l, Pieces (box qs) W l := by
  obtain ⟨lw, hlw, hpw, hU⟩ := exists_list_of_isClopen hW hne
  rw [← hU]
  exact exists_pieces_of_list lw hlw hpw qs

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_009

-- Source: TbeOp3453/Refit.lean
section _Consolidated_010

/-!
# Replacing a homeomorphism off a closed set by piecewise moves

Let `e` be a self-homeomorphism of `Z = ℕ → ℕ → Bool` and `L` a closed set. We build a
homeomorphism `e'` which agrees with `e` on `L`, is as close to `e` as we like (both `e'` and its
inverse agree with `e` and its inverse on any prescribed finite set of entries), and which near
every point outside `L` is a single move.

The complement of `L` is cut into maximal uniform neighbourhoods (a Whitney decomposition): for
`x ∉ L` take the least admissible depth `N ≥ n₀` with `U N x` disjoint from `L`. These sets
partition the complement of `L`, and they become small near `L`. The image of each piece under
`e` is clopen; we cut it into finitely many boxes, cut the piece into equally many boxes, and map
box to box by moves. The resulting map is a continuous bijection of a compact Hausdorff space.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- A continuous self-map of `Z` is uniformly continuous with respect to the sets `U n`. -/
theorem exists_depth_map (f : Z → Z) (hf : Continuous f) (n : ℕ) :
    ∃ N, ∀ x, ∀ y ∈ U N x, f y ∈ U n (f x) := by
  have h : ∀ p : Fin n × Fin n, ∃ N, ∀ x, ∀ y ∈ U N x, f y p.1 p.2 = f x p.1 p.2 := fun p ↦
    exists_depth (fun z ↦ f z p.1 p.2)
      ((continuous_apply (p.2 : ℕ)).comp ((continuous_apply (p.1 : ℕ)).comp hf))
  choose N hN using h
  refine ⟨Finset.univ.sup N, fun x y hy i hi j hj ↦ ?_⟩
  exact hN (⟨i, hi⟩, ⟨j, hj⟩) x y (U_mono (Finset.le_sup (Finset.mem_univ _)) x hy)

/-! ### The Whitney decomposition -/

section Whitney

variable {L : Set Z} {n₀ : ℕ}

theorem exists_whitney (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ := by
  obtain ⟨N, hN⟩ := exists_U_subset hL.isOpen_compl hx
  exact ⟨max N n₀, le_max_right _ _, (U_mono (le_max_left _ _) x).trans hN⟩

open Classical in
/-- The depth of the Whitney piece of `x`. -/
def wN (L : Set Z) (n₀ : ℕ) (x : Z) : ℕ :=
  if h : ∃ N, n₀ ≤ N ∧ U N x ⊆ Lᶜ then Nat.find h else 0

/-- The Whitney piece of `x`. -/
def wV (L : Set Z) (n₀ : ℕ) (x : Z) : Set Z := U (wN L n₀ x) x

theorem wN_spec (hL : IsClosed L) {x : Z} (hx : x ∉ L) :
    n₀ ≤ wN L n₀ x ∧ U (wN L n₀ x) x ⊆ Lᶜ := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_spec h

theorem wN_le (hL : IsClosed L) {x : Z} (hx : x ∉ L) {N : ℕ} (hN : n₀ ≤ N) (hU : U N x ⊆ Lᶜ) :
    wN L n₀ x ≤ N := by
  classical
  have h := exists_whitney (n₀ := n₀) hL hx
  rw [wN, dite_eq_left h]
  exact Nat.find_min' h ⟨hN, hU⟩

theorem mem_wV_self (L : Set Z) (n₀ : ℕ) (x : Z) : x ∈ wV L n₀ x := mem_U_self _ _

theorem wV_subset_compl (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ Lᶜ :=
  (wN_spec hL hx).2

theorem wV_subset_U (hL : IsClosed L) {x : Z} (hx : x ∉ L) : wV L n₀ x ⊆ U n₀ x :=
  U_mono (wN_spec hL hx).1 x

theorem wV_eq (hL : IsClosed L) {x y : Z} (hx : x ∉ L) (hy : y ∈ wV L n₀ x) :
    wV L n₀ y = wV L n₀ x := by
  have hyL : y ∉ L := wV_subset_compl hL hx hy
  have hUeq : U (wN L n₀ x) y = U (wN L n₀ x) x := U_eq_of_mem hy
  have h₁ : wN L n₀ y ≤ wN L n₀ x :=
    wN_le hL hyL (wN_spec hL hx).1 (hUeq ▸ (wN_spec hL hx).2)
  have h₂ : wN L n₀ x ≤ wN L n₀ y := by
    refine wN_le hL hx (wN_spec hL hyL).1 ?_
    rw [U_eq_of_mem (U_mono h₁ y (mem_U_comm.1 (show y ∈ U (wN L n₀ x) x from hy)))]
    exact (wN_spec hL hyL).2
  have : wN L n₀ y = wN L n₀ x := le_antisymm h₁ h₂
  rw [wV, wV, this, hUeq]

theorem wV_near (hL : IsClosed L) {x₀ y : Z} (hx₀ : x₀ ∈ L) {M : ℕ} (hy : y ∈ U M x₀)
    (hyL : y ∉ L) : wV L n₀ y ⊆ U M x₀ := by
  have hlt : M < wN L n₀ y := by
    by_contra hle
    have := (U_mono (not_lt.1 hle) y).trans (wN_spec hL hyL).2
    exact this (mem_U_comm.1 hy) hx₀
  rw [wV, ← U_eq_of_mem hy]
  exact U_mono hlt.le y

theorem wV_eq_box (L : Set Z) (n₀ : ℕ) (x : Z) : wV L n₀ x = box (code (wN L n₀ x) x) :=
  (box_code _ _).symm

end Whitney

/-! ### Piecewise moves -/

open Classical in
/-- Apply the move of the first pair of `l` whose first box contains the point. -/
def pmap (l : List (List (List Bool) × List (List Bool))) (y : Z) : Z :=
  if h : ∃ p ∈ l, y ∈ box p.1 then move (Classical.choose h).1 (Classical.choose h).2 y else y

theorem pmap_eq {l : List (List (List Bool) × List (List Bool))}
    (hl : l.Pairwise fun p q ↦ DisjBox p.1 q.1) {p : List (List Bool) × List (List Bool)}
    (hp : p ∈ l) {y : Z} (hy : y ∈ box p.1) : pmap l y = move p.1 p.2 y := by
  have h : ∃ p ∈ l, y ∈ box p.1 := ⟨p, hp, hy⟩
  rw [pmap, dite_eq_left h]
  obtain ⟨hq, hyq⟩ := Classical.choose_spec h
  by_contra hne
  have hpq : Classical.choose h ≠ p := fun e ↦ hne (by rw [e])
  have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.1 q.1 :=
    ⟨fun _ _ h ↦ Disjoint.symm h⟩
  exact disjoint_left.1 (hl.forall hq hp hpq) hyq hy

open Classical in
/-- The pieces chosen for a set `V` and its image under `e`. -/
def pc (e : Z ≃ₜ Z) (V : Set Z) : List (List (List Bool) × List (List Bool)) :=
  if h : ∃ l, Pieces V (e '' V) l then Classical.choose h else []

section Refit

variable (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n₀ : ℕ)

theorem pieces_pc (L : Set Z) (x : Z) :
    Pieces (wV L n₀ x) (e '' wV L n₀ x) (pc e (wV L n₀ x)) := by
  have h : ∃ l, Pieces (wV L n₀ x) (e '' wV L n₀ x) l := by
    rw [wV_eq_box]
    refine exists_pieces _ ?_ ((box_nonempty _).image _)
    rw [← wV_eq_box]
    exact ⟨e.isClosedMap _ (isClopen_U _ _).1, e.isOpenMap _ (isClopen_U _ _).2⟩
  rw [pc, dite_eq_left h]
  exact Classical.choose_spec h

open Classical in
/-- The refitted map. -/
def refit (e : Z ≃ₜ Z) (L : Set Z) (n₀ : ℕ) (x : Z) : Z :=
  if x ∈ L then e x else pmap (pc e (wV L n₀ x)) x

include hL

theorem refit_local {x : Z} (hx : x ∉ L) :
    ∃ p ∈ pc e (wV L n₀ x), x ∈ box p.1 ∧ ∀ y ∈ box p.1, y ∉ L ∧
      wV L n₀ y = wV L n₀ x ∧ refit e L n₀ y = move p.1 p.2 y := by
  have hP := pieces_pc e n₀ L x
  have hxV : x ∈ ⋃ p ∈ pc e (wV L n₀ x), box p.1 := by
    rw [hP.union₁]
    exact mem_wV_self _ _ _
  obtain ⟨p, hp, hxp⟩ := mem_iUnion₂.1 hxV
  refine ⟨p, hp, hxp, fun y hy ↦ ?_⟩
  have hyV : y ∈ wV L n₀ x := by
    rw [← hP.union₁]
    exact mem_iUnion₂.2 ⟨p, hp, hy⟩
  have hyL : y ∉ L := wV_subset_compl hL hx hyV
  have hwV : wV L n₀ y = wV L n₀ x := wV_eq hL hx hyV
  refine ⟨hyL, hwV, ?_⟩
  rw [refit, ite_eq_right hyL, hwV]
  exact pmap_eq hP.pw₁ hp hy

theorem refit_mem {x : Z} (hx : x ∉ L) : refit e L n₀ x ∈ e '' wV L n₀ x := by
  obtain ⟨p, hp, hxp, hloc⟩ := refit_local e hL n₀ hx
  rw [(hloc x hxp).2.2, ← (pieces_pc e n₀ L x).union₂]
  exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩

theorem refit_injective : Function.Injective (refit e L n₀) := by
  intro x y hxy
  by_cases hx : x ∈ L <;> by_cases hy : y ∈ L
  · simp only [refit, ite_eq_left hx, ite_eq_left hy] at hxy
    exact e.injective hxy
  · exfalso
    obtain ⟨z, hz, hzy⟩ := refit_mem e hL n₀ hy
    rw [refit, ite_eq_left hx, ← hzy] at hxy
    exact wV_subset_compl hL hy hz (e.injective hxy ▸ hx)
  · exfalso
    obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
    have h' : refit e L n₀ y = e y := by rw [refit, ite_eq_left hy]
    rw [h', ← hzx] at hxy
    exact wV_subset_compl hL hx hz (e.injective hxy ▸ hy)
  · have hV : wV L n₀ x = wV L n₀ y := by
      obtain ⟨z, hz, hzx⟩ := refit_mem e hL n₀ hx
      obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hy
      have hzw : z = w := e.injective (hzx.trans (hxy.trans hwy.symm))
      rw [← wV_eq hL hx hz, wV_eq hL hy (hzw ▸ hw)]
    obtain ⟨p, hp, hxp, hlocx⟩ := refit_local e hL n₀ hx
    obtain ⟨q, hq, hyq, hlocy⟩ := refit_local e hL n₀ hy
    rw [← hV] at hq
    have h₁ := (hlocx x hxp).2.2
    have h₂ := (hlocy y hyq).2.2
    have hpq : p = q := by
      by_contra hne
      have : Std.Symm fun p q : List (List Bool) × List (List Bool) ↦ DisjBox p.2 q.2 :=
        ⟨fun _ _ h ↦ Disjoint.symm h⟩
      refine disjoint_left.1 ((pieces_pc e n₀ L x).pw₂.forall hp hq hne)
        (move_mem_box p.1 p.2 x) ?_
      rw [← h₁, hxy, h₂]
      exact move_mem_box _ _ _
    subst hpq
    rw [← move_move (ps := p.2) hxp, ← move_move (ps := p.2) hyq, ← h₁, ← h₂, hxy]

theorem refit_surjective : Function.Surjective (refit e L n₀) := by
  intro z
  by_cases hz : e.symm z ∈ L
  · exact ⟨e.symm z, by rw [refit, ite_eq_left hz, e.apply_symm_apply]⟩
  · have hP := pieces_pc e n₀ L (e.symm z)
    have hzW : z ∈ ⋃ p ∈ pc e (wV L n₀ (e.symm z)), box p.2 := by
      rw [hP.union₂]
      exact ⟨e.symm z, mem_wV_self _ _ _, e.apply_symm_apply z⟩
    obtain ⟨p, hp, hzp⟩ := mem_iUnion₂.1 hzW
    have hy : move p.2 p.1 z ∈ wV L n₀ (e.symm z) := by
      rw [← hP.union₁]
      exact mem_iUnion₂.2 ⟨p, hp, move_mem_box _ _ _⟩
    have hyL : move p.2 p.1 z ∉ L := wV_subset_compl hL hz hy
    refine ⟨move p.2 p.1 z, ?_⟩
    rw [refit, ite_eq_right hyL, wV_eq hL hz hy, pmap_eq hP.pw₁ hp (move_mem_box _ _ _),
      move_move hzp]

theorem continuous_refit : Continuous (refit e L n₀) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  by_cases hx : x ∈ L
  · intro O hO
    rw [refit, ite_eq_left hx] at hO
    obtain ⟨t, htO, ht, hxt⟩ := mem_nhds_iff.1 hO
    obtain ⟨M, hM⟩ := exists_U_subset ht hxt
    obtain ⟨M', hM'⟩ := exists_U_subset ((isOpen_U M (e x)).preimage e.continuous)
      (mem_U_self M (e x))
    refine Filter.mem_map.2 (mem_of_superset ((isOpen_U M' x).mem_nhds (mem_U_self _ _))
      fun y hy ↦ ?_)
    refine htO (hM ?_)
    by_cases hyL : y ∈ L
    · rw [refit, ite_eq_left hyL]
      exact hM' hy
    · obtain ⟨w, hw, hwy⟩ := refit_mem e hL n₀ hyL
      rw [← hwy]
      exact hM' (wV_near hL hx hy hyL hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    refine (continuous_move p.1 p.2).continuousAt.congr ?_
    exact eventuallyEq_of_mem ((isOpen_box _).mem_nhds hxp) fun y hy ↦ (hloc y hy).2.2.symm

end Refit

/-- **Refitting.** A homeomorphism can be changed off a closed set `L` into one which near every
point outside `L` is a single move, while staying close to the original at depth `n`. -/
theorem exists_refit (e : Z ≃ₜ Z) {L : Set Z} (hL : IsClosed L) (n : ℕ) :
    ∃ e' : Z ≃ₜ Z, (∀ x ∈ L, e' x = e x) ∧ (∀ x, e' x ∈ U n (e x)) ∧
      (∀ y, e'.symm y ∈ U n (e.symm y)) ∧
      ∀ x ∉ L, ∃ qs ps, x ∈ box qs ∧ e' x = move qs ps x := by
  obtain ⟨N, hN⟩ := exists_depth_map e e.continuous n
  set n₀ := max N n
  let f : Z ≃ Z := Equiv.ofBijective (refit e L n₀)
    ⟨refit_injective e hL n₀, refit_surjective e hL n₀⟩
  let e' : Z ≃ₜ Z := Continuous.homeoOfEquivCompactToT2 (f := f) (continuous_refit e hL n₀)
  have he' : ∀ x, e' x = refit e L n₀ x := fun _ ↦ rfl
  have hnear : ∀ x, x ∉ L → e' x ∈ e '' U n₀ x := fun x hx ↦ by
    obtain ⟨w, hw, hwx⟩ := refit_mem e hL n₀ hx
    exact ⟨w, wV_subset_U hL hx hw, by rw [he', hwx]⟩
  refine ⟨e', fun x hx ↦ by rw [he', refit, ite_eq_left hx], fun x ↦ ?_, fun y ↦ ?_, fun x hx ↦ ?_⟩
  · by_cases hx : x ∈ L
    · rw [he', refit, ite_eq_left hx]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hwx]
      exact hN x w (U_mono (le_max_left _ _) x hw)
  · set x := e'.symm y
    have hy : e' x = y := e'.apply_symm_apply y
    by_cases hx : x ∈ L
    · rw [← hy, he', refit, ite_eq_left hx, e.symm_apply_apply]
      exact mem_U_self _ _
    · obtain ⟨w, hw, hwx⟩ := hnear x hx
      rw [← hy, ← hwx, e.symm_apply_apply]
      exact mem_U_comm.1 (U_mono (le_max_right _ _) x hw)
  · obtain ⟨p, -, hxp, hloc⟩ := refit_local e hL n₀ hx
    exact ⟨p.1, p.2, hxp, (hloc x hxp).2.2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_010

-- Source: TbeOp0917/Arms.lean
section _Consolidated_011

/-!
# Families of subcontinua with one common point

Count the nondegenerate subcontinua meeting pairwise only at the center.
A mark has one incident sheet for the parent and one for each child.
The corresponding subcontinua can be chosen in any open neighborhood
by boundary bumping.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- Index type for a family of size `n + 2`. -/
abbrev Branches (n : ℕ) := Option (Fin (n + 1))

/-- The point `p` belongs to `n + 2` nondegenerate subcontinua in `U`
that are otherwise disjoint. -/
def Arms (p : Space) (U : Set Space) (n : ℕ) : Prop :=
  ∃ K : Branches n → Set Space,
    (∀ a, K a ⊆ U ∧ IsCompact (K a) ∧ IsPreconnected (K a) ∧ (K a).Nontrivial ∧ p ∈ K a) ∧
      ∀ a b, a ≠ b → ∀ x ∈ K a, x ∈ K b → x = p

variable {U V : Set Space} {p : Space} {n : ℕ}

theorem Arms.image {g : Space → Space} (h : Arms p U n)
    (hg : ContinuousOn g U) (hi : InjOn g U) (hm : MapsTo g U V) : Arms (g p) V n := by
  obtain ⟨K, hk, hd⟩ := h
  refine ⟨fun i ↦ g '' K i, fun i ↦ ?_, ?_⟩
  · obtain ⟨hs, hc, hp, hn, h⟩ := hk i
    exact ⟨image_subset_iff.mpr (fun _ hx ↦ hm (hs hx)), hc.image_of_continuousOn (hg.mono hs),
      hp.image g (hg.mono hs), hn.image_of_injOn (hi.mono hs), mem_image_of_mem _ h⟩
  · rintro a b hab _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := hi ((hk b).1 hy) ((hk a).1 hx) he
    exact congrArg g (hd a b hab _ hx hy)

/-- Every neighborhood of a point in a nondegenerate metric continuum contains
a nondegenerate subcontinuum through the point. -/
theorem small_continuum {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {O : Set X} (ho : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ K ⊆ O, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ x ∈ K := by
  let := metrizableSpaceMetric X
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨A, ha, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((ho.sdiff isClosed_singleton).mem_nhds (show x ∈ O \ {y} from ⟨hx, hy.symm⟩))
  have hx' := mem_interior_iff_mem_nhds.mpr ha
  have hne : interior A ≠ univ := by
    intro he
    exact (hs (interior_subset (he.symm.subset (mem_univ y)))).2 rfl
  obtain ⟨z, hz, hz'⟩ := DoubleMidset.boundary_bumping_open isOpen_interior hne hx'
  have hx'' := subset_closure (mem_connectedComponentIn hx')
  refine ⟨_, ?_, isClosed_closure.isCompact, isPreconnected_connectedComponentIn.closure,
    ⟨_, hx'', _, hz, fun h ↦ hz' (h ▸ hx')⟩, hx''⟩
  exact (closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset) hc).trans
    (hs.trans sdiff_subset)

/-- One index for the original sheet, one for each attached sheet. -/
def node (i k : ℕ) : Branches (Nat.pair i k) → ℕ
  | none => i
  | some j => (childEquiv i k j).val

theorem node_lt (i k : ℕ) (j : Fin (Nat.pair i k + 1)) : i < node i k (some j) := by
  have h := (childEquiv i k j).property
  exact h.2.1.symm.trans_lt (parent_lt _ h.1)

theorem node_injective (i k : ℕ) : Injective (node i k) := by
  rintro (_ | a) (_ | b) h
  · rfl
  · exact ((node_lt i k b).ne h).elim
  · exact ((node_lt i k a).ne' h).elim
  · exact congrArg some ((childEquiv i k).injective (Subtype.ext h))

theorem node_base (i k : ℕ) {a : Branches (Nat.pair i k)} (h : a ≠ none) :
    sheet (node i k a) base = markPoint i k := by
  obtain _ | j := a
  · contradiction
  have hj := (childEquiv i k j).property
  exact (stagePieceBase_eq_mark_iff hj.1).mpr hj.2

theorem common_node (i k : ℕ) {a b : Branches (Nat.pair i k)}
    (h : node i k a < node i k b) {x : Space}
    (ha : x ∈ range (sheet (node i k a))) (hb : x ∈ range (sheet (node i k b))) :
    x = markPoint i k := by
  have hn : b ≠ none := by
    rintro rfl
    cases a with
    | none => exact lt_irrefl _ h
    | some j => exact (node_lt i k j).not_gt h
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  have hv : v = base := by
    have he := stagePiece_mem (o := base) (attachment := attachment)
      parent_lt (node i k a) u (node i k b) h
    unfold sheet at hu
    rw [hu, stagePiece_self] at he
    exact he
  rw [hv, node_base i k hn]

/-- All incident sheets give nondegenerate subcontinua in every neighborhood
of the mark. -/
theorem arms_at_mark (i k : ℕ) (ho : IsOpen U) (hp : markPoint i k ∈ U) :
    Arms (markPoint i k) U (Nat.pair i k) := by
  have hex (a : Branches (Nat.pair i k)) :
      ∃ t, sheet (node i k a) t = markPoint i k := by
    by_cases ha : a = none
    · subst a
      exact ⟨marks k, rfl⟩
    exact ⟨base, node_base i k ha⟩
  choose t ht using hex
  let s (a) := sheet (node i k a)
  have hc (a) : Continuous (s a) := continuous_stagePiece parent_lt _
  choose K hs hk hpc hn ht' using fun a ↦ small_continuum (ho.preimage (hc a))
    (show t a ∈ s a ⁻¹' U by simpa [s, ht] using hp)
  refine ⟨fun a ↦ s a '' K a, fun a ↦ ?_, ?_⟩
  · exact ⟨image_subset_iff.mpr (hs a), (hk a).image (hc a),
      (hpc a).image _ (hc a).continuousOn, (hn a).image (stagePiece_injective parent_lt _),
      ⟨_, ht' a, ht a⟩⟩
  intro a b hab x hx hy
  rcases lt_or_gt_of_ne ((node_injective i k).ne hab) with h | h
  · exact common_node i k h (image_subset_range _ _ hx) (image_subset_range _ _ hy)
  · exact common_node i k h (image_subset_range _ _ hy) (image_subset_range _ _ hx)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_011

-- Source: TbeOp3453/Fusion.lean
section _Consolidated_012

/-!
# A back-and-forth construction in `ℕ → ℕ → Bool`

Let `P ⊆ Z = ℕ → ℕ → Bool` be closed under moves and *countably controlled*: for every countable
`D ⊆ P` there are countably many closed sets, each disjoint from `D`, covering the complement of
`P`. Then for any two countable dense subsets `A`, `B` of `Z` contained in `P` there is a
homeomorphism `h` of `Z` with `h '' P = P` and `h '' A = B`.

This is the statement of Medini's Theorem 7.3 for the h-homogeneous embedding given by moves; the
proof here replaces his Knaster–Reichbach systems by a sequence of homeomorphisms converging
coordinatewise. At each stage we keep a homeomorphism `e` and a closed set `L` on which `e` is
final, with `x ∈ P ↔ e x ∈ P` and `x ∈ A ↔ e x ∈ B` on `L`. Closed sets of the control family are
added to `L` after refitting `e` off `L` (so that near the new points `e` is a move, which
preserves `P` and the countable move-closure of `A ∪ B`); points of `A` are matched with points of
`B` by a flip of finitely many entries inside a small uniform neighbourhood; both steps are
applied to the inverse as well. Points never frozen are sent into the complement of every
control set, hence into `P`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-! ### Flipping entries inside a uniform neighbourhood -/

/-- Add the pattern `p + b` (entrywise exclusive or) to the points of `U N p`. -/
def flipOn (N : ℕ) (p b : Z) (z : Z) : Z :=
  fun i j ↦ xor (z i j) ((U N p).boolIndicator z && xor (p i j) (b i j))

theorem flipOn_of_not_mem {N : ℕ} {p b z : Z} (hz : z ∉ U N p) : flipOn N p b z = z := by
  funext i j
  simp [flipOn, boolIndicator, hz]

theorem flipOn_mem {N : ℕ} {p b z : Z} (hb : b ∈ U N p) (hz : z ∈ U N p) :
    flipOn N p b z ∈ U N p := by
  intro i hi j hj
  simp [flipOn, boolIndicator, hz, hb i hi j hj, hz i hi j hj]

theorem flipOn_flipOn {N : ℕ} {p b : Z} (hb : b ∈ U N p) (z : Z) :
    flipOn N p b (flipOn N p b z) = z := by
  by_cases hz : z ∈ U N p
  · funext i j
    simp [flipOn, boolIndicator, hz, flipOn_mem hb hz]
  · rw [flipOn_of_not_mem hz, flipOn_of_not_mem hz]

theorem flipOn_self (N : ℕ) (p b : Z) : flipOn N p b p = b := by
  funext i j
  simp [flipOn, boolIndicator, mem_U_self]

theorem continuous_flipOn (N : ℕ) (p b : Z) : Continuous (flipOn N p b) := by
  have hI : Continuous (U N p).boolIndicator :=
    (continuous_boolIndicator_iff_isClopen _).2 (isClopen_U N p)
  refine continuous_pi fun i ↦ continuous_pi fun j ↦ ?_
  have hc : Continuous fun q : Bool × Bool ↦ xor q.1 (q.2 && xor (p i j) (b i j)) :=
    continuous_of_discreteTopology
  exact hc.comp (((continuous_apply j).comp (continuous_apply i)).prodMk hI)

/-- The flip as a homeomorphism. -/
def flipHomeo (N : ℕ) (p b : Z) (hb : b ∈ U N p) : Z ≃ₜ Z where
  toFun := flipOn N p b
  invFun := flipOn N p b
  left_inv := flipOn_flipOn hb
  right_inv := flipOn_flipOn hb
  continuous_toFun := continuous_flipOn N p b
  continuous_invFun := continuous_flipOn N p b

/-! ### Stages -/

variable {P A B : Set Z}

/-- A stage of the construction: a homeomorphism and a closed set on which it is final. -/
structure Stage (P A B : Set Z) where
  /-- The current homeomorphism. -/
  e : Z ≃ₜ Z
  /-- The frozen set. -/
  L : Set Z
  closed : IsClosed L
  hP : ∀ x ∈ L, (x ∈ P ↔ e x ∈ P)
  hAB : ∀ x ∈ L, (x ∈ A ↔ e x ∈ B)

/-- `t` extends `s` at depth `n`. -/
structure Extends (n : ℕ) (s t : Stage P A B) : Prop where
  sub : s.L ⊆ t.L
  eq : ∀ x ∈ s.L, t.e x = s.e x
  near : ∀ x, t.e x ∈ U n (s.e x)
  near_symm : ∀ y, t.e.symm y ∈ U n (s.e.symm y)

theorem Extends.refl (n : ℕ) (s : Stage P A B) : Extends n s s :=
  ⟨subset_rfl, fun _ _ ↦ rfl, fun _ ↦ mem_U_self _ _, fun _ ↦ mem_U_self _ _⟩

theorem Extends.trans {n : ℕ} {s t u : Stage P A B} (h₁ : Extends n s t) (h₂ : Extends n t u) :
    Extends n s u :=
  ⟨h₁.sub.trans h₂.sub, fun x hx ↦ (h₂.eq x (h₁.sub hx)).trans (h₁.eq x hx),
    fun x ↦ mem_U_trans (h₁.near x) (h₂.near x),
    fun y ↦ mem_U_trans (h₁.near_symm y) (h₂.near_symm y)⟩

theorem Extends.image_subset {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    s.e '' s.L ⊆ t.e '' t.L := by
  rintro _ ⟨x, hx, rfl⟩
  exact ⟨x, h.sub hx, h.eq x hx⟩

/-- The inverse stage. -/
def Stage.flip (s : Stage P A B) : Stage P B A where
  e := s.e.symm
  L := s.e '' s.L
  closed := s.e.isClosedMap _ s.closed
  hP := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hP x hx).symm
  hAB := by
    rintro _ ⟨x, hx, rfl⟩
    rw [s.e.symm_apply_apply]
    exact (s.hAB x hx).symm

theorem Extends.flip {n : ℕ} {s t : Stage P A B} (h : Extends n s t) :
    Extends n s.flip t.flip := by
  refine ⟨h.image_subset, ?_, h.near_symm, h.near⟩
  rintro _ ⟨x, hx, rfl⟩
  change t.e.symm (s.e x) = s.e.symm (s.e x)
  have h' := t.e.symm_apply_apply x
  rw [h.eq x hx] at h'
  rw [h', s.e.symm_apply_apply]

theorem Extends.of_flip_flip {n : ℕ} {s : Stage P A B} {t : Stage P A B}
    (h : Extends n s.flip.flip t) : Extends n s t := by
  have hL : s.flip.flip.L = s.L := s.e.symm_image_image s.L
  have he : ∀ x, s.flip.flip.e x = s.e x := fun _ ↦ rfl
  refine ⟨hL ▸ h.sub, fun x hx ↦ ?_, fun x ↦ ?_, fun y ↦ ?_⟩
  · rw [h.eq x (hL ▸ hx), he]
  · rw [← he]; exact h.near x
  · exact h.near_symm y

/-! ### The steps -/

section Steps

variable {D : Set Z} (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P)
  (hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D)

include hPm hDm

/-- Freeze a closed set disjoint from the move-closed set `D ⊇ A ∪ B`. -/
theorem exists_freeze (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ) {K : Set Z}
    (hK : IsClosed K) (hKD : Disjoint K D) : ∃ t, Extends n s t ∧ K ⊆ t.L := by
  obtain ⟨e', h₁, h₂, h₃, h₄⟩ := exists_refit s.e s.closed n
  have hnew : ∀ x ∈ K, x ∉ s.L → (x ∈ P ↔ e' x ∈ P) ∧ (x ∈ A ↔ e' x ∈ B) := by
    intro x hxK hxL
    obtain ⟨qs, ps, hx, hex⟩ := h₄ x hxL
    have hback : move ps qs (e' x) = x := by rw [hex, move_move hx]
    refine ⟨⟨fun h ↦ hex ▸ hPm qs ps x h, fun h ↦ hback ▸ hPm ps qs _ h⟩, ?_⟩
    have hxD : x ∉ D := disjoint_left.1 hKD hxK
    refine ⟨fun h ↦ absurd (hAD h) hxD, fun h ↦ ?_⟩
    exact absurd (hback ▸ hDm ps qs _ (hBD h)) hxD
  refine ⟨⟨e', s.L ∪ K, s.closed.union hK, ?_, ?_⟩, ⟨subset_union_left, h₁, h₂, h₃⟩,
    subset_union_right⟩
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hP x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).1
  · intro x hx
    by_cases hxL : x ∈ s.L
    · rw [h₁ x hxL]; exact s.hAB x hxL
    · exact (hnew x (hx.resolve_left hxL) hxL).2

/-- Freeze a closed set on the image side. -/
theorem exists_freeze_image (hAD : A ⊆ D) (hBD : B ⊆ D) (s : Stage P A B) (n : ℕ)
    {K : Set Z} (hK : IsClosed K) (hKD : Disjoint K D) :
    ∃ t, Extends n s t ∧ K ⊆ t.e '' t.L := by
  obtain ⟨t, ht, hKt⟩ := exists_freeze hPm hDm hBD hAD s.flip n hK hKD
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change K ⊆ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hKt

end Steps

/-- Match a point of `A` with a point of `B`. -/
theorem exists_forth (hA : A ⊆ P) (hB : B ⊆ P) (hBd : Dense B) (s : Stage P A B) (n : ℕ)
    {a : Z} (ha : a ∈ A) : ∃ t, Extends n s t ∧ a ∈ t.L := by
  by_cases haL : a ∈ s.L
  · exact ⟨s, Extends.refl n s, haL⟩
  have hO : IsOpen ((s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a) :=
    (s.e.isClosedMap _ s.closed).isOpen_compl.inter ((isOpen_U n a).preimage s.e.symm.continuous)
  have hea : s.e a ∈ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a := by
    refine ⟨fun ⟨x, hx, hxa⟩ ↦ haL (s.e.injective hxa ▸ hx), ?_⟩
    rw [mem_preimage, s.e.symm_apply_apply]
    exact mem_U_self _ _
  obtain ⟨N, hN⟩ := exists_U_subset hO hea
  set N' := max N n
  have hW : U N' (s.e a) ⊆ (s.e '' s.L)ᶜ ∩ s.e.symm ⁻¹' U n a :=
    (U_mono (le_max_left _ _) _).trans hN
  obtain ⟨b, hbW, hbB⟩ := hBd.inter_open_nonempty _ (isOpen_U N' (s.e a))
    ⟨_, mem_U_self _ _⟩
  let τ := flipHomeo N' (s.e a) b hbW
  have hτ : ∀ z, τ z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hτs : ∀ z, τ.symm z = flipOn N' (s.e a) b z := fun _ ↦ rfl
  have hfix : ∀ x ∈ s.L, τ (s.e x) = s.e x := fun x hx ↦
    flipOn_of_not_mem fun h ↦ (hW h).1 ⟨x, hx, rfl⟩
  have hab : τ (s.e a) = b := flipOn_self _ _ _
  have hcl : IsClosed (insert a s.L) := by
    rw [insert_eq]
    exact isClosed_singleton.union s.closed
  refine ⟨⟨s.e.trans τ, insert a s.L, hcl, ?_, ?_⟩, ⟨subset_insert _ _, ?_, ?_, ?_⟩,
    mem_insert _ _⟩
  · rintro x (rfl | hx)
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hab]
      exact ⟨fun _ ↦ hB hbB, fun _ ↦ hA ha⟩
    · change x ∈ P ↔ τ (s.e x) ∈ P
      rw [hfix x hx]
      exact s.hP x hx
  · rintro x (rfl | hx)
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hab]
      exact ⟨fun _ ↦ hbB, fun _ ↦ ha⟩
    · change x ∈ A ↔ τ (s.e x) ∈ B
      rw [hfix x hx]
      exact s.hAB x hx
  · exact fun x hx ↦ hfix x hx
  · intro x
    change τ (s.e x) ∈ U n (s.e x)
    rw [hτ]
    by_cases hx : s.e x ∈ U N' (s.e a)
    · have h₁ := U_mono (le_max_right N n) _ (flipOn_mem hbW hx)
      exact mem_U_trans (mem_U_comm.1 (U_mono (le_max_right N n) _ hx)) h₁
    · rw [flipOn_of_not_mem hx]
      exact mem_U_self _ _
  · intro y
    change s.e.symm (τ.symm y) ∈ U n (s.e.symm y)
    rw [hτs]
    by_cases hy : y ∈ U N' (s.e a)
    · have h₁ : s.e.symm (flipOn N' (s.e a) b y) ∈ U n a := (hW (flipOn_mem hbW hy)).2
      have h₂ : s.e.symm y ∈ U n a := (hW hy).2
      exact mem_U_trans (mem_U_comm.1 h₂) h₁
    · rw [flipOn_of_not_mem hy]
      exact mem_U_self _ _

/-- Match a point of `B` with a point of `A`. -/
theorem exists_back (hA : A ⊆ P) (hB : B ⊆ P) (hAd : Dense A) (s : Stage P A B) (n : ℕ)
    {b : Z} (hb : b ∈ B) : ∃ t, Extends n s t ∧ b ∈ t.e '' t.L := by
  obtain ⟨t, ht, hbt⟩ := exists_forth hB hA hAd s.flip n hb
  refine ⟨t.flip, ht.flip.of_flip_flip, ?_⟩
  change b ∈ t.e.symm '' (t.e '' t.L)
  rw [show t.e.symm '' (t.e '' t.L) = t.L from t.e.symm_image_image t.L]
  exact hbt

/-! ### Coordinatewise limits -/

theorem stable {f : ℕ → Z → Z} (hf : ∀ k x, f (k + 1) x ∈ U k (f k x)) (x : Z) (i j : ℕ) :
    ∀ m, max i j + 1 ≤ m → f m x i j = f (max i j + 1) x i j := by
  intro m hm
  induction m, hm using Nat.le_induction with
  | base => rfl
  | succ m hm ih =>
    rw [← ih]
    exact hf m x i (by omega) j (by omega)

/-- The coordinatewise limit of a sequence of homeomorphisms whose coordinates, and those of their
inverses, settle uniformly. -/
theorem exists_limit (f : ℕ → Z ≃ₜ Z) (hf : ∀ k x, f (k + 1) x ∈ U k (f k x))
    (hfs : ∀ k y, (f (k + 1)).symm y ∈ U k ((f k).symm y)) :
    ∃ h : Z ≃ₜ Z, ∀ x i j m, max i j + 1 ≤ m → h x i j = f m x i j := by
  let F (g : ℕ → Z ≃ₜ Z) (x : Z) : Z := fun i j ↦ g (max i j + 1) x i j
  have hcont (g : ℕ → Z ≃ₜ Z) : Continuous (F g) :=
    continuous_pi fun i ↦ continuous_pi fun j ↦
      (continuous_apply j).comp ((continuous_apply i).comp (g _).continuous)
  -- `F g` inverts `F (symm ∘ g)` when both settle
  have hinv : ∀ g : ℕ → Z ≃ₜ Z, (∀ k x, g (k + 1) x ∈ U k (g k x)) →
      (∀ k y, (g (k + 1)).symm y ∈ U k ((g k).symm y)) →
      ∀ y, F g (F (fun k ↦ (g k).symm) y) = y := by
    intro g hg hgs y
    funext i j
    set N := max i j + 1
    obtain ⟨M, hM⟩ := exists_U_subset
      ((isOpen_discrete {g N (F (fun k ↦ (g k).symm) y) i j}).preimage
        ((continuous_apply j).comp ((continuous_apply i).comp (g N).continuous)))
      (mem_singleton _)
    have hclose : (g (max M N)).symm y ∈ U M (F (fun k ↦ (g k).symm) y) := by
      intro i' hi' j' hj'
      exact stable (f := fun k ↦ (g k).symm) hgs y i' j' _ (by omega)
    have h₁ := hM hclose
    simp only [mem_preimage, mem_singleton_iff, Function.comp_apply] at h₁
    change g N (F (fun k ↦ (g k).symm) y) i j = y i j
    rw [← h₁, ← stable (f := fun k ↦ g k) hg _ i j (max M N) (le_max_right _ _),
      Homeomorph.apply_symm_apply]
  have hsymm : ∀ k, ((fun k ↦ (f k).symm) k).symm = f k := fun k ↦ Homeomorph.symm_symm _
  let h : Z ≃ₜ Z :=
    { toFun := F f
      invFun := F fun k ↦ (f k).symm
      left_inv := fun x ↦ by
        have := hinv (fun k ↦ (f k).symm) hfs (by simpa only [hsymm] using hf) x
        simpa only [hsymm] using this
      right_inv := hinv f hf hfs
      continuous_toFun := hcont f
      continuous_invFun := hcont fun k ↦ (f k).symm }
  exact ⟨h, fun x i j m hm ↦ (stable (f := fun k ↦ f k) hf x i j m hm).symm⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_012

-- Source: TbeOp0917/Count.lean
section _Consolidated_013

/-!
# The local branch count recovers each mark

Choose one point besides the center in each subcontinuum, then the first
coordinate where it differs from the center. These coordinates are distinct.
At every chosen coordinate except the least, the corresponding sheet must
attach precisely at the center. This also rules out unmarked centers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

variable {p x y : Space} {i j : ℕ}

private theorem diff_at_later (h : x.val i ≠ p.val i) (hij : i ≤ j) (hp : p.val j ≠ base) :
    x.val j ≠ p.val j := by
  intro he
  rcases hij.eq_or_lt with rfl | hlt
  · exact h he
  exact h (active_eq (he.symm ▸ hp) hp hlt)

/-- If the first differences of two points from `p` are ordered and no coordinate
witnesses both differences, the later sheet is attached at `p`. -/
theorem later_attaches (hij : i < j) (hx : x.val i ≠ p.val i)
    (hy : y.val j ≠ p.val j) (hmin : ∀ m < j, y.val m = p.val m)
    (hd : ∀ m, x.val m ≠ p.val m → y.val m ≠ p.val m → False) : sheet j base = p := by
  have hs : p ∈ finiteStage j := by
    intro m hm
    by_contra hne
    exact hd m (diff_at_later hx (hij.le.trans hm) hne) (diff_at_later hy hm hne)
  have hj : y.val j ≠ base := hy.trans_eq (hs j le_rfl)
  rw [← active_trunc hj]
  refine Eq.trans ?_ (trunc_eq_self parent_lt hs)
  apply Subtype.ext
  funext m
  by_cases hm : m < j
  · simp [trunc, hm, hmin m hm]
  · simp [trunc, hm]

variable {U : Set Space} {n : ℕ}

/-- First differences give an injection, with at most one index that is not
a child attached at the center. -/
theorem Arms.directions (ha : Arms p U n) :
    ∃ (d : Branches n → ℕ) (a : Branches n), Injective d ∧
      ∀ b ≠ a, d b ≠ 0 ∧ sheet (d b) base = p := by
  classical
  obtain ⟨K, hK, hd⟩ := ha
  choose x hx hne using fun a ↦ (hK a).2.2.2.1.exists_ne p
  have diff (a) : ∃ i, (x a).val i ≠ p.val i := by
    by_contra! h
    exact hne a (Subtype.ext (funext h))
  let d (a) := Nat.find (diff a)
  have hsep (a b) (hab : a ≠ b) (m : ℕ) (h : (x a).val m ≠ p.val m)
      (h' : (x b).val m ≠ p.val m) : False := by
    obtain ⟨-, hc, hp, -, hm⟩ := hK a
    obtain ⟨-, hc', hp', -, hm'⟩ := hK b
    exact separate_variation hc hp hc' hp' hm hm' (hd a b hab)
      (Varies.of_ne (hx a) hm h) (Varies.of_ne (hx b) hm' h')
  have hi : Injective d := by
    intro a b he
    by_contra hn
    exact hsep a b hn (d a) (Nat.find_spec (diff a)) (by rw [he]; exact Nat.find_spec (diff b))
  obtain ⟨a, -, hmin⟩ := Finset.exists_min_image Finset.univ d Finset.univ_nonempty
  refine ⟨d, a, hi, fun b hb ↦ ?_⟩
  have hlt : d a < d b := lt_of_le_of_ne (hmin b (Finset.mem_univ _)) (hi.ne hb.symm)
  refine ⟨by omega, later_attaches hlt (Nat.find_spec (diff a))
    (Nat.find_spec (diff b)) ?_ (hsep a b hb.symm)⟩
  exact fun m hm ↦ not_not.mp (Nat.find_min (diff b) hm)

/-- Any two nondegenerate subcontinua meeting only at the center force
the center to be a mark. -/
theorem Arms.is_mark (ha : Arms p U n) : ∃ i k, markPoint i k = p := by
  obtain ⟨d, a, -, hd⟩ := ha.directions
  obtain ⟨b, hb⟩ := exists_ne a
  obtain ⟨h0, he⟩ := hd b hb
  refine ⟨parent (d b), markIndex (d b), ?_⟩
  exact (stagePiece_base parent_lt h0).symm.trans he

/-- At a mark, the schedule bounds the size of every such family. -/
theorem arms_bound {i k : ℕ} (ha : Arms (markPoint i k) U n) : n ≤ Nat.pair i k := by
  classical
  obtain ⟨d, a, hi, hd⟩ := ha.directions
  let g (b : Branches n) : Branches (Nat.pair i k) :=
    if h : b = a then none
    else some ((childEquiv i k).symm ⟨d b, (hd b h).1,
      (stagePieceBase_eq_mark_iff (hd b h).1).mp (hd b h).2⟩)
  let r (u : Branches (Nat.pair i k)) := u.elim (d a) fun j ↦ (childEquiv i k j).val
  have hrg (b) : r (g b) = d b := by
    by_cases h : b = a
    · subst b
      simp [g, r]
    · simp [g, r, h]
  have hgi : Injective g := fun b c he ↦
    hi ((hrg b).symm.trans ((congrArg r he).trans (hrg c)))
  simpa [Branches] using Fintype.card_le_of_injective g hgi

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917

end
end _Consolidated_013

-- Source: TbeOp3453/Core.lean
section _Consolidated_014

/-!
# Matching countable dense sets inside a countably controlled set

The main theorem of this file, `exists_homeomorph_match`: if `P ⊆ ℕ → ℕ → Bool` is closed under
moves and countably controlled, then any two countable dense subsets of the cube contained in `P`
are matched by a self-homeomorphism of the cube which maps `P` onto itself. The control family is
taken for the (countable) closure of `A ∪ B` under all moves, and the back-and-forth stages of
`Fusion` are run along enumerations of `A`, `B` and the control family.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3453

/-- Apply a list of moves, the last one first. -/
def moves (l : List (List (List Bool) × List (List Bool))) (z : Z) : Z :=
  l.foldr (fun p z ↦ move p.1 p.2 z) z

/-- **Matching theorem.** Let `P ⊆ ℕ → ℕ → Bool` be closed under moves and countably controlled.
Then any two countable dense subsets `A`, `B` of the cube contained in `P` are matched by a
homeomorphism of the cube which maps `P` onto itself. -/
theorem exists_homeomorph_match {P A B : Set Z}
    (hPm : ∀ qs ps z, z ∈ P → move qs ps z ∈ P) (hA : A ⊆ P) (hB : B ⊆ P)
    (hAc : A.Countable) (hBc : B.Countable) (hAd : Dense A) (hBd : Dense B)
    (hctrl : ∀ D : Set Z, D.Countable → D ⊆ P → ∃ K : ℕ → Set Z, (∀ j, IsClosed (K j)) ∧
      (∀ j, Disjoint (K j) D) ∧ ∀ z ∉ P, ∃ j, z ∈ K j) :
    ∃ h : Z ≃ₜ Z, h '' P = P ∧ h '' A = B := by
  classical
  -- the closure of `A ∪ B` under moves
  let D : Set Z := ⋃ l, moves l '' (A ∪ B)
  have hDc : D.Countable := countable_iUnion fun _ ↦ (hAc.union hBc).image _
  have hAD : A ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inl hz, rfl⟩
  have hBD : B ⊆ D := fun z hz ↦ mem_iUnion.2 ⟨[], z, Or.inr hz, rfl⟩
  have hDm : ∀ qs ps z, z ∈ D → move qs ps z ∈ D := by
    intro qs ps z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨(qs, ps) :: l, z₀, hz₀, rfl⟩
  have hDP : D ⊆ P := by
    intro z hz
    obtain ⟨l, z₀, hz₀, rfl⟩ := mem_iUnion.1 hz
    induction l with
    | nil => exact hz₀.elim (fun h ↦ hA h) fun h ↦ hB h
    | cons p l ih => exact hPm p.1 p.2 _ (ih (mem_iUnion.2 ⟨l, z₀, hz₀, rfl⟩))
  obtain ⟨K, hKc, hKD, hKP⟩ := hctrl D hDc hDP
  obtain ⟨a, ha⟩ := hAc.exists_eq_range hAd.nonempty
  obtain ⟨b, hb⟩ := hBc.exists_eq_range hBd.nonempty
  have haA : ∀ k, a k ∈ A := fun k ↦ ha ▸ mem_range_self k
  have hbB : ∀ k, b k ∈ B := fun k ↦ hb ▸ mem_range_self k
  have step : ∀ (k : ℕ) (s : Stage P A B), ∃ t : Stage P A B, Extends k s t ∧ K k ⊆ t.L ∧
      K k ⊆ t.e '' t.L ∧ a k ∈ t.L ∧ b k ∈ t.e '' t.L := by
    intro k s
    obtain ⟨t₁, h₁, k₁⟩ := exists_freeze hPm hDm hAD hBD s k (hKc k) (hKD k)
    obtain ⟨t₂, h₂, k₂⟩ := exists_freeze_image hPm hDm hAD hBD t₁ k (hKc k) (hKD k)
    obtain ⟨t₃, h₃, k₃⟩ := exists_forth hA hB hBd t₂ k (haA k)
    obtain ⟨t₄, h₄, k₄⟩ := exists_back hA hB hAd t₃ k (hbB k)
    exact ⟨t₄, h₁.trans (h₂.trans (h₃.trans h₄)), k₁.trans (h₂.sub.trans (h₃.sub.trans h₄.sub)),
      k₂.trans (h₃.image_subset.trans h₄.image_subset), h₄.sub k₃, k₄⟩
  choose next hnext using step
  let s₀ : Stage P A B := ⟨Homeomorph.refl Z, ∅, isClosed_empty, by simp, by simp⟩
  let seq : ℕ → Stage P A B := fun k ↦ Nat.rec s₀ (fun k s ↦ next k s) k
  have hseq : ∀ k, Extends k (seq k) (seq (k + 1)) ∧ K k ⊆ (seq (k + 1)).L ∧
      K k ⊆ (seq (k + 1)).e '' (seq (k + 1)).L ∧ a k ∈ (seq (k + 1)).L ∧
      b k ∈ (seq (k + 1)).e '' (seq (k + 1)).L := fun k ↦ hnext k (seq k)
  have chain : ∀ k m, k ≤ m → (seq k).L ⊆ (seq m).L ∧
      ∀ x ∈ (seq k).L, (seq m).e x = (seq k).e x := by
    intro k m hkm
    induction m, hkm using Nat.le_induction with
    | base => exact ⟨subset_rfl, fun _ _ ↦ rfl⟩
    | succ m _ ih =>
      exact ⟨ih.1.trans (hseq m).1.sub, fun x hx ↦
        ((hseq m).1.eq x (ih.1 hx)).trans (ih.2 x hx)⟩
  obtain ⟨h, hh⟩ := exists_limit (fun k ↦ (seq k).e) (fun k x ↦ (hseq k).1.near x)
    (fun k y ↦ (hseq k).1.near_symm y)
  have hL : ∀ m, ∀ x ∈ (seq m).L, h x = (seq m).e x := by
    intro m x hx
    funext i j
    rw [hh x i j (max (max i j + 1) m) (le_max_left _ _),
      (chain m _ (le_max_right _ _)).2 x hx]
  have hR : ∀ m y, y ∈ (seq m).e '' (seq m).L → h.symm y ∈ (seq m).L := by
    rintro m _ ⟨x, hx, rfl⟩
    rw [← hL m x hx, h.symm_apply_apply]
    exact hx
  have hPiff : ∀ x, h x ∈ P ↔ x ∈ P := by
    intro x
    by_cases hx : ∃ m, x ∈ (seq m).L
    · obtain ⟨m, hm⟩ := hx
      rw [hL m x hm]
      exact ((seq m).hP x hm).symm
    · simp only [not_exists] at hx
      have hxP : x ∈ P := by
        by_contra hxP
        obtain ⟨j, hj⟩ := hKP x hxP
        exact hx (j + 1) ((hseq j).2.1 hj)
      refine ⟨fun _ ↦ hxP, fun _ ↦ ?_⟩
      by_contra hhx
      obtain ⟨j, hj⟩ := hKP _ hhx
      have := hR (j + 1) (h x) ((hseq j).2.2.1 hj)
      rw [h.symm_apply_apply] at this
      exact hx (j + 1) this
  refine ⟨h, ?_, ?_⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact (hPiff x).2 hx
    · intro hy
      exact ⟨h.symm y, (hPiff _).1 (by rwa [h.apply_symm_apply]), h.apply_symm_apply y⟩
  · ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      obtain ⟨k, rfl⟩ : x ∈ range a := ha ▸ hx
      rw [hL (k + 1) _ (hseq k).2.2.2.1]
      exact ((seq (k + 1)).hAB _ (hseq k).2.2.2.1).1 hx
    · intro hy
      obtain ⟨k, rfl⟩ : y ∈ range b := hb ▸ hy
      obtain ⟨x, hx, hxy⟩ := (hseq k).2.2.2.2
      exact ⟨x, ((seq (k + 1)).hAB x hx).2 (hxy ▸ hy), (hL (k + 1) x hx).trans hxy⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3453

end
end _Consolidated_014
