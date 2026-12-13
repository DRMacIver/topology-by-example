/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
import TopologyByExample.Theorems.CountableChainCondition
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# The Higson compactification of the discrete ray

Take the closure of the evaluation map for all interval-valued functions with successive
differences tending to zero. This adapts the graph construction of Lucas Wiman for 5269.
Clopens have eventually constant traces, but no injective sequence converges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace Function
open scoped Uniformity OnePoint

namespace TopologyByExample.OpenProblems.Solutions.SlowRay

/-- A real sequence whose steps tend to zero. -/
def Slow (f : ℕ → ℝ) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∀ᶠ n in atTop, |f (n + 1) - f n| < ε

/-- The coordinates of the compactification. -/
abbrev Coord := {f : ℕ → unitInterval // Slow fun n ↦ f n}

/-- Evaluate all coordinates simultaneously. -/
def ev (n : ℕ) (f : Coord) : unitInterval := f.val n

/-- The compactification of the discrete ray. -/
abbrev Space := ↥(closure (range ev))

instance : CompactSpace Space := isCompact_iff_compactSpace.mp isClosed_closure.isCompact

/-- The natural numbers in the compactification. -/
def ray (n : ℕ) : Space := ⟨ev n, subset_closure (mem_range_self n)⟩

/-- The ray is dense by construction. -/
theorem dense_ray : DenseRange ray := by
  intro x
  rw [closure_subtype]
  rw [← range_comp]
  exact x.property

instance : SeparableSpace Space := ⟨range ray, countable_range _, dense_ray⟩

/-- Uniform continuity on the compactification forces slow steps along the ray. -/
theorem slow_trace {g : Space → ℝ} (hg : Continuous g) : Slow (g ∘ ray) := by
  have h : Tendsto (fun n ↦ (ray (n + 1), ray n)) atTop (𝓤 Space) := by
    rw [uniformity_subtype, tendsto_comap_iff, Pi.uniformity, tendsto_iInf]
    intro f
    rw [tendsto_comap_iff, Metric.uniformity_basis_dist.tendsto_right_iff]
    intro ε hε
    simpa only [mem_ofPred_eq, comp_apply, Subtype.dist_eq, Real.dist_eq, ray, ev] using
      f.property ε hε
  have hh := (show Tendsto _ _ _ from CompactSpace.uniformContinuous_of_continuous hg).comp h
  rw [Metric.uniformity_basis_dist.tendsto_right_iff] at hh
  simpa only [mem_ofPred_eq, Slow, comp_apply, Real.dist_eq] using hh

/-- Extend a bounded slow function by the corresponding projection. -/
theorem extend_slow {f : ℕ → ℝ} (hf : Slow f) (hb : ∀ n, f n ∈ Icc 0 1) :
    ∃ g : Space → ℝ, Continuous g ∧ ∀ n, g (ray n) = f n := by
  let i : Coord := ⟨fun n ↦ ⟨f n, hb n⟩, hf⟩
  exact ⟨fun x ↦ (x.val i : ℝ), continuous_subtypeVal.comp
    ((continuous_apply i).comp continuous_subtypeVal), fun _ ↦ rfl⟩

private theorem sup_step {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    {a b : ℕ} {ε : ℝ} (h : ∀ j, |f j a - f j b| ≤ ε) :
    (⨆ j, f j a) ≤ (⨆ j, f j b) + ε := by
  apply ciSup_le
  intro j
  have hj := le_ciSup (f := fun i ↦ f i b) (show BddAbove _ from
    ⟨1, forall_mem_range.mpr fun i ↦ (hb i b).2⟩) j
  exact (sub_le_iff_le_add'.mp (abs_le.mp (h j)).2).trans (by gcongr)

/-- A countable supremum remains slow when the step bounds vanish uniformly in the tail. -/
theorem slow_sup {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    (hs : ∀ j, Slow (f j)) (hu : ∀ j n, |f j (n + 1) - f j n| ≤ 1 / ((j : ℝ) + 1)) :
    Slow (fun n ↦ ⨆ j, f j n) := by
  intro ε hε
  obtain ⟨J, hJ⟩ := eventually_atTop.1
    (tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds (half_pos hε)))
  have hsmall := (finite_Iio J).eventually_all.mpr
    fun j _ ↦ hs j _ (half_pos hε)
  filter_upwards [hsmall] with n hn
  have h (j : ℕ) : |f j (n + 1) - f j n| ≤ ε / 2 := by
    rcases lt_or_ge j J with hj | hj
    · exact (hn j hj).le
    · exact (hu j n).trans (hJ j hj).le
  refine lt_of_le_of_lt (abs_sub_le_iff.mpr ⟨?_, ?_⟩) (half_lt_self hε)
  · exact sub_le_iff_le_add'.mpr (sup_step hb h)
  · exact sub_le_iff_le_add'.mpr (sup_step hb (fun j ↦ by rw [abs_sub_comm]; exact h j))

private theorem sup_extend {f : ℕ → ℕ → ℝ} (hb : ∀ j n, f j n ∈ Icc 0 1)
    (hs : ∀ j, Slow (f j)) (hu : ∀ j n, |f j (n + 1) - f j n| ≤ 1 / ((j : ℝ) + 1)) :
    ∃ g : Space → ℝ, Continuous g ∧ (∀ j n, f j n ≤ g (ray n)) ∧
      (∀ n, (∀ j, f j n = 0) → g (ray n) = 0) := by
  have hle (j n : ℕ) : f j n ≤ ⨆ i, f i n :=
    le_ciSup (show BddAbove (range fun i ↦ f i n) from
      ⟨1, forall_mem_range.mpr fun i ↦ (hb i n).2⟩) j
  obtain ⟨g, hg, he⟩ := extend_slow (slow_sup hb hs hu) fun n ↦
    ⟨(hb 0 n).1.trans (hle 0 n), ciSup_le fun j ↦ (hb j n).2⟩
  exact ⟨g, hg, fun j n ↦ by rw [he]; exact hle j n, fun n hn ↦ by simp [he, hn]⟩

private def tent (a : ℕ → ℕ) (j n : ℕ) : ℝ :=
  max 0 (1 - |(n : ℝ) - a ((2 * j) ^ 2)| / (j + 1))

private theorem tent_zero {a : ℕ → ℕ} {j n : ℕ}
    (h : j + 1 + a ((2 * j) ^ 2) ≤ n ∨ j + 1 + n ≤ a ((2 * j) ^ 2)) : tent a j n = 0 := by
  apply max_eq_left
  rw [sub_nonpos, le_div_iff₀ (by positivity), one_mul, le_abs]
  rcases h with h | h
  · left
    rw [le_sub_iff_add_le]
    exact_mod_cast h
  · right
    rw [neg_sub, le_sub_iff_add_le]
    exact_mod_cast h

private theorem tent_step (a : ℕ → ℕ) (j n : ℕ) :
    |tent a j (n + 1) - tent a j n| ≤ 1 / ((j : ℝ) + 1) := by
  unfold tent
  refine (abs_max_sub_max_le_max _ _ _ _).trans (max_le (by rw [sub_self, abs_zero]; positivity) ?_)
  rw [sub_sub_sub_cancel_left, ← sub_div, abs_div, abs_of_pos (show 0 < (j : ℝ) + 1 by positivity)]
  apply div_le_div_of_nonneg_right _ (by positivity)
  refine (abs_abs_sub_abs_le _ _).trans ?_
  rw [sub_sub_sub_cancel_right, Nat.cast_add, Nat.cast_one]
  simp

private theorem no_increasing {a : ℕ → ℕ} (ha : StrictMono a) {x : Space}
    (ht : Tendsto (ray ∘ a) atTop (𝓝 x)) : False := by
  have hb (j n : ℕ) : tent a j n ∈ Icc 0 1 :=
    ⟨le_max_left _ _, max_le zero_le_one (sub_le_self _ (by positivity))⟩
  have hs (j : ℕ) : Slow (tent a j) := by
    intro ε hε
    filter_upwards [eventually_ge_atTop (j + 1 + a ((2 * j) ^ 2))] with n hn
    rw [tent_zero (.inl (Nat.le_succ_of_le hn)), tent_zero (.inl hn)]
    simpa
  obtain ⟨g, hg, hle, hz⟩ := sup_extend hb hs (tent_step a)
  have h := (hg.tendsto x).comp ht
  have he : 1 ≤ g x := by
    apply ge_of_tendsto (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ (2 * j) ^ 2) (fun j ↦ by dsimp; nlinarith) tendsto_id))
    exact Eventually.of_forall fun j ↦ by
      have hj := hle j (a ((2 * j) ^ 2))
      unfold tent at hj
      rw [sub_self, abs_zero, zero_div, sub_zero, max_eq_right zero_le_one] at hj
      exact hj
  have ho : g x = 0 := by
    apply tendsto_nhds_unique (h.comp (tendsto_atTop_mono (f := id)
      (g := fun i : ℕ ↦ (2 * i + 1) ^ 2) (fun i ↦ by dsimp; nlinarith) tendsto_id))
    apply tendsto_const_nhds.congr'
    refine Eventually.of_forall fun i ↦ (hz _ fun j ↦ tent_zero ?_).symm
    rcases le_or_gt j i with hji | hji
    · left
      exact (ha.add_le_nat _ _).trans (ha.monotone (by dsimp; nlinarith))
    · right
      exact (ha.add_le_nat _ _).trans (ha.monotone (by dsimp; nlinarith))
  linarith

private theorem separate_sequence {x : ℕ → Space} {p : Space} (hi : Injective x)
    (hp : ∀ n, x n ≠ p) (ht : Tendsto x atTop (𝓝 p)) :
    ∃ u : Space → ℝ, Continuous u ∧ (∀ j, 0 < u (x (2 * j))) ∧
      ∀ j, u (x (2 * j + 1)) < 0 := by
  let e : OnePoint ℕ → Space := OnePoint.rec p x
  have he : Continuous e := (OnePoint.continuous_iff_from_nat _).mpr ht
  have hin : Injective e := by
    intro a b
    induction a using OnePoint.rec <;> induction b using OnePoint.rec
    · exact fun _ ↦ rfl
    · exact fun h ↦ ((hp _) h.symm).elim
    · exact fun h ↦ ((hp _) h).elim
    · exact fun h ↦ congrArg OnePoint.some (hi h)
  let v : ℕ → ℝ := fun n ↦ if n % 2 = 0 then 1 / ((n : ℝ) + 1) else -(1 / ((n : ℝ) + 1))
  have hv : Tendsto v atTop (𝓝 0) := by
    apply tendsto_iff_dist_tendsto_zero.mpr
    convert tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) using 1
    ext n
    rw [Real.dist_eq, sub_zero]
    unfold v
    split <;> simp only [abs_neg, abs_of_pos (show 0 < 1 / ((n : ℝ) + 1) by positivity)]
  let w : C(OnePoint ℕ, ℝ) :=
    ⟨OnePoint.rec 0 v, by rw [OnePoint.continuous_iff_from_nat]; exact hv⟩
  obtain ⟨g, hg⟩ := ContinuousMap.exists_extension (he.isClosedEmbedding hin) w
  have heq (n : ℕ) : g (x n) = v n := ContinuousMap.congr_fun hg (n : OnePoint ℕ)
  refine ⟨g, g.continuous, fun j ↦ ?_, fun j ↦ ?_⟩
  · rw [heq, show v (2 * j) = 1 / ((↑(2 * j : ℕ) : ℝ) + 1) from ite_eq_left (by omega)]
    positivity
  · rw [heq, show v (2 * j + 1) = -(1 / ((↑(2 * j + 1 : ℕ) : ℝ) + 1)) from ite_eq_right (by omega)]
    exact neg_neg_of_pos (by positivity)

private theorem truncate {b : ℕ → ℝ} (hb : ∀ n, b n ∈ Icc 0 1) (hs : Slow b) (j : ℕ) :
    ∃ f : ℕ → ℝ, (∀ n, f n ∈ Icc 0 1) ∧ Slow f ∧
      (∀ n, |f (n + 1) - f n| ≤ 1 / ((j : ℝ) + 1)) ∧ (∀ n, f n ≤ b n) ∧ f =ᶠ[atTop] b := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hs (1 / ((j : ℝ) + 1)) (by positivity))
  let d (n : ℕ) : ℝ := ((n : ℝ) - N) / ((j : ℝ) + 1)
  let f (n : ℕ) := min (b n) (max 0 (d n))
  have he : f =ᶠ[atTop] b := by
    filter_upwards [eventually_ge_atTop (N + j + 1)] with n hn
    apply min_eq_left
    refine (hb n).2.trans (le_max_of_le_right ?_)
    unfold d
    rw [le_div_iff₀ (by positivity), one_mul, le_sub_iff_add_le]
    exact_mod_cast (show j + 1 + N ≤ n by omega)
  refine ⟨f, fun n ↦ ⟨le_min (hb n).1 (le_max_left _ _),
    (min_le_left _ _).trans (hb n).2⟩, ?_, ?_, fun _ ↦ min_le_left _ _, he⟩
  · intro ε hε
    filter_upwards [hs ε hε, he, (tendsto_add_atTop_nat 1).eventually he] with n hn h1 h2
    change f (n + 1) = b (n + 1) at h2
    rwa [h1, h2]
  · intro n
    by_cases hn : N ≤ n
    · refine (abs_min_sub_min_le_max _ _ _ _).trans (max_le (hN n hn).le ?_)
      refine (abs_max_sub_max_le_max _ _ _ _).trans
        (max_le (by rw [sub_self, abs_zero]; positivity) ?_)
      unfold d
      rw [← sub_div, sub_sub_sub_cancel_right, Nat.cast_add, Nat.cast_one,
        add_sub_cancel_left, abs_of_pos (by positivity)]
    · have hz (m : ℕ) (hm : m ≤ N) : f m = 0 := by
        have hd : d m ≤ 0 := div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr
          (by exact_mod_cast hm)) (by positivity)
        unfold f
        rw [max_eq_left hd, min_eq_right (hb m).1]
      rw [hz n (by omega), hz (n + 1) (by omega), sub_self, abs_zero]
      positivity

private theorem no_remainder {x : ℕ → Space} {p : Space} (hi : Injective x)
    (hp : ∀ n, x n ≠ p) (hr : ∀ n, x n ∉ range ray) (ht : Tendsto x atTop (𝓝 p)) :
    False := by
  obtain ⟨u, hu, he, ho⟩ := separate_sequence hi hp ht
  have hsep (j : ℕ) : Disjoint {z | u z ≤ 0} {x (2 * j)} :=
    disjoint_singleton_right.mpr (not_le.mpr (he j))
  choose b hb0 hb1 hb using fun j ↦ exists_continuous_zero_one_of_isClosed
    (isClosed_le hu continuous_const) isClosed_singleton (hsep j)
  choose f hf hs hd hle heq using fun j ↦ truncate (fun n ↦ hb j (ray n))
    (slow_trace (b j).continuous) j
  obtain ⟨g, hg, hge, hz⟩ := sup_extend hf hs hd
  have h := (hg.tendsto p).comp ht
  have h1 : 1 ≤ g p := by
    apply ge_of_tendsto (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ 2 * j) (fun j ↦ by dsimp; omega) tendsto_id))
    refine Eventually.of_forall fun j ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.mp (heq j)
    have hcl := ((finite_Iio N).image ray).isClosed.isOpen_compl.inter_closure
      (t := range ray) (a := x (2 * j))
      ⟨fun hm ↦ hr _ (image_subset_range _ _ hm), dense_ray _⟩
    have hsub : (ray '' Iio N)ᶜ ∩ range ray ⊆ {z | b j z ≤ g z} := by
      rintro _ ⟨hn, n, rfl⟩
      have hn' : N ≤ n := not_lt.mp fun hl ↦ hn ⟨n, hl, rfl⟩
      exact (show f j n = b j (ray n) from hN n hn').ge.trans (hge j n)
    have hval : b j (x (2 * j)) ≤ g (x (2 * j)) :=
      closure_minimal hsub (isClosed_le (b j).continuous hg) hcl
    rwa [show b j (x (2 * j)) = 1 from hb1 j (mem_singleton _)] at hval
  have h0 : g p = 0 := by
    apply tendsto_nhds_unique (h.comp (tendsto_atTop_mono (f := id)
      (g := fun j : ℕ ↦ 2 * j + 1) (fun j ↦ by dsimp; omega) tendsto_id))
    apply tendsto_const_nhds.congr'
    refine Eventually.of_forall fun j ↦ Eq.symm ?_
    have hcl := (isOpen_lt hu (continuous_const (y := 0))).inter_closure
      (t := range ray) (a := x (2 * j + 1)) ⟨ho j, dense_ray _⟩
    suffices {z | u z < 0} ∩ range ray ⊆ {z | g z = 0} from
      closure_minimal this (isClosed_eq hg continuous_const) hcl
    rintro _ ⟨hn, n, rfl⟩
    exact hz n fun i ↦ le_antisymm ((hle i n).trans
      (show b i (ray n) = 0 from hb0 i (le_of_lt hn)).le) (hf i n).1
  linarith

/-- No injective sequence converges, even in the remainder. -/
theorem no_sequence : ¬ HasNontrivialConvergentSequence Space := by
  rintro ⟨x, p, hi, ht⟩
  by_cases h : ∃ᶠ n in atTop, x n ∈ range ray
  · obtain ⟨φ, hφ, hmem⟩ := extraction_of_frequently_atTop h
    choose a ha using hmem
    have hia : Injective a := fun i j hij ↦ hφ.injective (hi (by rw [← ha, ← ha, hij]))
    obtain ⟨ψ, hψ, hm⟩ := strictMono_subseq_of_tendsto_atTop
      (show Tendsto a atTop atTop by simpa [Nat.cofinite_eq_atTop] using hia.tendsto_cofinite)
    apply no_increasing hm (x := p)
    exact ((ht.comp hφ.tendsto_atTop).comp hψ.tendsto_atTop).congr'
      (Eventually.of_forall fun i ↦ (ha (ψ i)).symm)
  · have hne : ∀ᶠ n in atTop, x n ≠ p := by
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite.eventually (show ∀ᶠ y in cofinite, y ≠ p from
        by simp [Filter.eventually_cofinite])
    obtain ⟨φ, hφ, ha⟩ := extraction_of_frequently_atTop
      (hne.and (not_frequently.mp h)).frequently
    exact no_remainder (hi.comp hφ.injective) (fun n ↦ (ha n).1) (fun n ↦ (ha n).2)
      (ht.comp hφ.tendsto_atTop)

/-- Clopen traces stabilize. A clopen neighbourhood basis at a cluster point would therefore
make the whole ray converge. -/
theorem not_zeroDimensional : ¬ ZeroDimensionalSpace Space := by
  intro h
  obtain ⟨p, hp⟩ := exists_clusterPt_of_compactSpace (map ray atTop)
  change MapClusterPt p atTop ray at hp
  apply no_increasing strictMono_id (x := p)
  apply tendsto_nhds.mpr
  intro U hU hpU
  obtain ⟨V, hV, hpV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hpU
  have hs := slow_trace (hV.continuous_indicator (continuous_const (y := (1 : ℝ))))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hs 1 zero_lt_one)
  obtain ⟨M, hM, hm⟩ := frequently_atTop.mp (hp.frequently (hV.isOpen.mem_nhds hpV)) N
  refine mem_of_superset (Ici_mem_atTop M) fun n hn ↦ hVU ?_
  change ray n ∈ V
  induction n, hn using Nat.le_induction with
  | base => exact hm
  | succ n hn ih =>
    by_contra hout
    have he := hN n (hM.trans hn)
    simp [ih, hout] at he

open FrontierMined

/-- TBE-OP-5006, the separable version. -/
theorem op5006 :
    CompactHausdorffRowMUA3x011SeparableAndNotHasNontrivialConvergentSequenceHE26D13 :=
  ⟨Space, inferInstance, inferInstance, no_sequence, inferInstance, inferInstance,
    not_zeroDimensional⟩

/-- TBE-OP-4998, the countable chain condition version. -/
theorem op4998 :
    CompactHausdorffRowMUA3x003CountableChainConditionAndNotHasNontrivialConvH737D2F :=
  ⟨Space, inferInstance, inferInstance, countableChainCondition_of_separableSpace,
    no_sequence, inferInstance, not_zeroDimensional⟩

end TopologyByExample.OpenProblems.Solutions.SlowRay
