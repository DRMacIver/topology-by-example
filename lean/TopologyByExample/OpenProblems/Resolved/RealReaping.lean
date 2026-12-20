/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.OpenProblems.SelectionAndReals

/-!
# Real reaping and countable splitting

The same families of infinite sets witness both minima. A sequence of sets codes a sequence
of points in Cantor space. On any infinite set of indices, convergence of the points means
that none of the sets splits the index set. Cantor space embeds as a closed subset of the
real line and maps continuously onto every nonempty compact metric space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Filter Set Topology
open scoped Cardinal
open TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.RealReaping

private theorem not_splits_iff {A : Set ℕ} (u : ℕ → Bool) :
    ¬ Splits {n | u n = true} A ↔ ∃ b, Tendsto u (cofinite ⊓ 𝓟 A) (𝓝 b) := by
  let S := {n | u n = true}
  constructor
  · intro h
    by_cases h' : (A ∩ S).Finite
    · refine ⟨false, tendsto_nhds_of_eventually_eq (eventually_inf_principal.2 ?_)⟩
      exact h'.eventually_cofinite_notMem.mono fun n hn ha =>
        Bool.eq_false_iff.2 fun ht => hn ⟨ha, ht⟩
    · have hf : (A \ S).Finite := not_infinite.mp fun hi => h ⟨h', hi⟩
      refine ⟨true, tendsto_nhds_of_eventually_eq (eventually_inf_principal.2 ?_)⟩
      exact hf.eventually_cofinite_notMem.mono fun n hn ha =>
        by_contra fun ht => hn ⟨ha, ht⟩
  · rintro ⟨b, hb⟩ ⟨h₁, h₂⟩
    rw [nhds_discrete, tendsto_pure] at hb
    have he := eventually_inf_principal.1 hb
    cases b
    · obtain ⟨n, ⟨ha, ht⟩, hn⟩ := (h₁.frequently_cofinite.and_eventually he).exists
      exact Bool.false_ne_true ((hn ha).symm.trans ht)
    · obtain ⟨n, ⟨ha, ht⟩, hn⟩ := (h₂.frequently_cofinite.and_eventually he).exists
      exact ht (hn ha)

private theorem cantor_iff (F : Set (Set ℕ)) :
    (¬ ∃ S : ℕ → Set ℕ, ∀ A ∈ F, ∃ i, Splits (S i) A) ↔
      ∀ u : ℕ → ℕ → Bool, ∃ A ∈ F, ∃ x, Tendsto u (cofinite ⊓ 𝓟 A) (𝓝 x) := by
  classical
  constructor
  · intro h u
    have hh := mt (fun h' => Exists.intro (fun i => {n | u n i = true}) h') h
    push Not at hh
    obtain ⟨A, hA, h'⟩ := hh
    choose x hx using fun i => (not_splits_iff (A := A) fun n => u n i).1 (h' i)
    exact ⟨A, hA, x, tendsto_pi_nhds.2 hx⟩
  · rintro h ⟨S, hS⟩
    let u := fun n i => decide (n ∈ S i)
    obtain ⟨A, hA, x, hx⟩ := h u
    obtain ⟨i, hi⟩ := hS A hA
    apply (not_splits_iff (A := A) fun n => u n i).2 ⟨x i, tendsto_pi_nhds.1 hx i⟩
    simpa [u] using hi

private theorem real_tendsto_iff {A : Set ℕ} {f : ℕ → ℝ} {x : ℝ} :
    Tendsto f (cofinite ⊓ 𝓟 A) (𝓝 x) ↔
      ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ∈ A, N ≤ n → |f n - x| < ε := by
  simp only [Metric.tendsto_nhds, Real.dist_eq, eventually_inf_principal,
    Nat.cofinite_eq_atTop, eventually_atTop]
  exact forall_congr' fun _ => forall_congr' fun _ =>
    exists_congr fun _ => forall_congr' fun _ =>
      ⟨fun h a b => h b a, fun h a b => h b a⟩

/-- A family of infinite sets reaps every bounded real sequence exactly when no countable
collection splits all its members. -/
theorem realReaping_iff {F : Set (Set ℕ)} (hF : ∀ A ∈ F, A.Infinite) :
    (∀ f : ℕ → ℝ, (∃ M : ℝ, ∀ n, |f n| ≤ M) →
      ∃ A ∈ F, ∃ x : ℝ, ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ∈ A, N ≤ n → |f n - x| < ε) ↔
      ¬ ∃ S : ℕ → Set ℕ, ∀ A ∈ F, ∃ i, Splits (S i) A := by
  rw [cantor_iff]
  constructor
  · intro h u
    let v := fun n => cantorSetHomeomorphNatToBool.symm (u n)
    have hbound (n : ℕ) : |(v n : ℝ)| ≤ 1 := by
      obtain ⟨h₀, h₁⟩ := cantorSet_subset_unitInterval (v n).property
      rwa [abs_of_nonneg h₀]
    obtain ⟨A, hA, x, hx⟩ := h (fun n => (v n : ℝ)) ⟨1, hbound⟩
    have := (hF A hA).cofinite_inf_principal_neBot
    have ht := real_tendsto_iff.2 hx
    have hmem := isClosed_cantorSet.mem_of_tendsto ht (.of_forall fun n => (v n).property)
    let y : cantorSet := ⟨x, hmem⟩
    have hv : Tendsto v (cofinite ⊓ 𝓟 A) (𝓝 y) := tendsto_subtype_rng.2 ht
    refine ⟨A, hA, cantorSetHomeomorphNatToBool y, ?_⟩
    simpa [Function.comp_def, v] using
      (cantorSetHomeomorphNatToBool.continuous.tendsto y).comp hv
  · rintro h f ⟨M, hM⟩
    let g : ℕ → Icc (-M) M := fun n => ⟨f n, abs_le.mp (hM n)⟩
    have : Nonempty (Icc (-M) M) := ⟨g 0⟩
    obtain ⟨p, hp, hs⟩ := exists_nat_bool_continuous_surjective_of_compact (Icc (-M) M)
    choose u hu using fun n => hs (g n)
    obtain ⟨A, hA, x, hx⟩ := h u
    refine ⟨A, hA, (p x : ℝ), real_tendsto_iff.1 ?_⟩
    have ht : Tendsto g (cofinite ⊓ 𝓟 A) (𝓝 (p x)) := by
      simpa [Function.comp_def, hu] using (hp.tendsto x).comp hx
    exact tendsto_subtype_rng.1 ht

/-- TBE-OP-0944 is equivalent to Vojtáš's question TBE-OP-0047. -/
theorem realReapingNumberEqualsReapingNumber_iff :
    PorterWoodsMonkSetTheory.RealReapingNumberEqualsReapingNumber ↔
      SelectionAndReals.ReapingNumberEqualsSigmaReapingNumber := by
  unfold PorterWoodsMonkSetTheory.RealReapingNumberEqualsReapingNumber
    SelectionAndReals.ReapingNumberEqualsSigmaReapingNumber
  dsimp only
  rw [eq_comm]
  apply Iff.of_eq
  congr 2
  ext κ
  constructor
  · rintro ⟨F, rfl, hF, h⟩
    exact ⟨F, hF, (realReaping_iff hF).1 h, rfl⟩
  · rintro ⟨F, hF, h, rfl⟩
    exact ⟨F, rfl, hF, (realReaping_iff hF).2 h⟩

end TopologyByExample.OpenProblems.Resolved.RealReaping
