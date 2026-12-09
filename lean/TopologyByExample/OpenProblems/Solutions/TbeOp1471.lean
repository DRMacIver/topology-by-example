/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Cosmic images of real powers in countably tight compact spaces

For the cosmicity part of Tkachuk's Problem 4.5 in *Condensations of Cp(X) onto
σ-compact spaces*, restrict the map to each bounded cube. Its image is a countably tight
dyadic compactum, hence metrizable by the Arhangel'skiĭ–Ponomarev theorem. Compactness then
gives countably many determining coordinates on each cube. Their union determines the map
on the whole power by coordinatewise truncation. Its image has a countable network.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1471

private theorem metric_depends {I D Y : Type} [TopologicalSpace D] [CompactSpace D]
    [T2Space D] [MetricSpace Y] {f : (I → D) → Y} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y, EqOn x y S → f x = f y := by
  classical
  let W (i : I) := {p : (I → D) × (I → D) | p.1 i ≠ p.2 i}
  have hw (i : I) : IsOpen (W i) :=
    isOpen_ne_fun ((continuous_apply i).comp continuous_fst)
      ((continuous_apply i).comp continuous_snd)
  have hfin (ε : ℝ) (hε : 0 < ε) : ∃ F : Finset I, ∀ x y, EqOn x y F → dist (f x) (f y) < ε := by
    let B := {p : (I → D) × (I → D) | ε ≤ dist (f p.1) (f p.2)}
    have hc : IsCompact B := (isClosed_le continuous_const
      ((hf.comp continuous_fst).dist (hf.comp continuous_snd))).isCompact
    have hcov : B ⊆ ⋃ i, W i := by
      intro p hp
      by_contra hn
      have he : p.1 = p.2 := funext fun i ↦ by
        by_contra hi
        exact hn (mem_iUnion.mpr ⟨i, hi⟩)
      change ε ≤ dist (f p.1) (f p.2) at hp
      rw [he, dist_self] at hp
      exact hε.not_ge hp
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover W hw hcov
    refine ⟨F, fun x y he ↦ lt_of_not_ge fun hn ↦ ?_⟩
    obtain ⟨i, hi, hne⟩ := mem_iUnion₂.mp (hF (show (x,y) ∈ B from hn))
    exact hne (he hi)
  choose F hF using fun n : ℕ ↦ hfin (1 / (n + 1)) (by positivity)
  refine ⟨⋃ n, (F n : Set I), countable_iUnion fun n ↦ (F n).countable_toSet, ?_⟩
  intro x y he
  apply eq_of_forall_dist_le
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ((hF n x y (he.mono (subset_iUnion (fun k ↦ (F k : Set I)) n))).trans hn).le

private theorem tight_subtype {K : Type} [TopologicalSpace K] [h : CountablyTightSpace K]
    (S : Set K) : CountablyTightSpace S := ⟨fun A x hx ↦ by
  rw [closure_subtype] at hx
  obtain ⟨C, hCA, hc, hxC⟩ := h.out _ _ hx
  refine ⟨Subtype.val ⁻¹' C, ?_, hc.preimage Subtype.val_injective, ?_⟩
  · intro a ha
    obtain ⟨b, hb, he⟩ := hCA ha
    exact (Subtype.ext he : b = a) ▸ hb
  · rw [closure_subtype, image_preimage_eq_of_subset]
    · exact hxC
    · exact hCA.trans (image_subset_range _ _)⟩

private theorem cube_depends {I D K : Type} [TopologicalSpace D] [Nonempty D]
    [CompactSpace D] [MetrizableSpace D] [TopologicalSpace K] [T2Space K]
    [CountablyTightSpace K] {f : (I → D) → K} (hf : Continuous f) :
    ∃ S : Set I, S.Countable ∧ ∀ x y, EqOn x y S → f x = f y := by
  have hD : DyadicSpace D := compact_metrizable_dyadic
  obtain ⟨_, _, hempty | ⟨J, g, hg, hgs⟩⟩ := hD.out
  · exact (hempty.false (Classical.arbitrary D)).elim
  let q (b : I × J → Bool) (i : I) := g (fun j ↦ b (i,j))
  have hq : Continuous q := continuous_pi fun i ↦
    hg.comp (continuous_pi fun j ↦ continuous_apply (i,j))
  have hqs : Surjective q := by
    intro x
    choose b hb using fun i ↦ hgs (x i)
    exact ⟨fun p ↦ b p.1 p.2, funext hb⟩
  let : CompactSpace (range f) := isCompact_iff_compactSpace.mp (isCompact_range hf)
  let : DyadicSpace (range f) := ⟨inferInstance, inferInstance,
    Or.inr ⟨I × J, rangeFactorization f ∘ q, hf.rangeFactorization.comp hq,
      rangeFactorization_surjective.comp hqs⟩⟩
  let := tight_subtype (range f)
  let : MetrizableSpace (range f) := dyadic_countableTightness_metrizable
  let := metrizableSpaceMetric (range f)
  obtain ⟨S, hS, h⟩ := metric_depends hf.rangeFactorization
  exact ⟨S, hS, fun x y he ↦ congrArg Subtype.val (h x y he)⟩

private abbrev Box (n : ℕ) := Icc (-(n : ℝ)) n

private def cut (n : ℕ) (x : ℝ) : Box n :=
  ⟨max (-n : ℝ) (min n x), le_max_left _ _,
    max_le (by linarith [Nat.cast_nonneg (α := ℝ) n]) (min_le_left _ _)⟩

private theorem cut_tendsto {I : Type} (x : I → ℝ) :
    Tendsto (fun n : ℕ ↦ fun i ↦ (cut n (x i) : ℝ)) atTop (𝓝 x) := by
  apply tendsto_pi_nhds.mpr
  intro i
  obtain ⟨N, hN⟩ := exists_nat_ge |x i|
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_ge_atTop N] with n hn
  have hh : |x i| ≤ (n : ℝ) := hN.trans (by exact_mod_cast hn)
  exact max_eq_right (by simpa [min_eq_right (abs_le.mp hh).2] using (abs_le.mp hh).1) |>.trans
    (min_eq_right (abs_le.mp hh).2)

/-- Every continuous image of a real power inside a countably tight compact Hausdorff space
has a countable network. -/
theorem proved : TkachukCpOpenProblems.RealPowerImageInCountablyTightCompactIsCosmic := by
  classical
  intro I K _ f hK hT hct hf
  let g (n : ℕ) (x : I → Box n) := f (fun i ↦ (x i : ℝ))
  have hc (n : ℕ) : Continuous (g n) :=
    hf.comp (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i))
  have hne (n : ℕ) : Nonempty (Box n) := ⟨cut n 0⟩
  choose S hS hdet using fun n ↦ cube_depends (hc n)
  let T : Set I := ⋃ n, S n
  have hT' : T.Countable := countable_iUnion hS
  have := hT'.to_subtype
  let ext (x : T → ℝ) (i : I) := if h : i ∈ T then x ⟨i,h⟩ else 0
  have he : Continuous ext := by
    apply continuous_pi
    intro i
    by_cases h : i ∈ T
    · simpa [ext, h] using (continuous_apply (⟨i,h⟩ : T) (A := fun _ ↦ ℝ))
    · simpa [ext, h] using (continuous_const : Continuous (fun _ : T → ℝ ↦ (0 : ℝ)))
  have hsame (x : I → ℝ) : f (ext fun i ↦ x i) = f x := by
    let y := ext fun i ↦ x i
    have hn (n : ℕ) : g n (fun i ↦ cut n (y i)) = g n (fun i ↦ cut n (x i)) := by
      apply hdet n
      intro i hi
      have hit : i ∈ T := subset_iUnion S n hi
      simp [y, ext, hit]
    exact tendsto_nhds_unique (hf.continuousAt.tendsto.comp (cut_tendsto y))
      ((hf.continuousAt.tendsto.comp (cut_tendsto x)).congr (fun n ↦ (hn n).symm))
  let q : (T → ℝ) → range f := rangeFactorization f ∘ ext
  have hq : Continuous q := hf.rangeFactorization.comp he
  have hqs : Surjective q := by
    rintro ⟨_, x, rfl⟩
    exact ⟨fun i ↦ x i, Subtype.ext (hsame x)⟩
  obtain ⟨b, hb, -, hbase⟩ := exists_countable_basis (T → ℝ)
  refine ⟨inferInstance, inferInstance, (fun U ↦ q '' U) '' b, hb.image _, ?_⟩
  intro U hU z hz
  obtain ⟨x, rfl⟩ := hqs z
  obtain ⟨V, hV, hx, hVU⟩ := hbase.exists_subset_of_mem_open hz (hU.preimage hq)
  exact ⟨_, mem_image_of_mem _ hV, mem_image_of_mem q hx, image_subset_iff.mpr hVU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1471
