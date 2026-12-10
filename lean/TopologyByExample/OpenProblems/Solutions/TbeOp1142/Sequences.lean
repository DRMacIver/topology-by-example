/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Baire.CompleteMetrizable

/-!
# Transporting monotone convergent sequences

Second countability forces a graph over the real line to have a strictly increasing convergent
sequence ending on the graph. Transporting such sequences yields continuity from the left.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1142

private theorem increasing_subsequence {u : ℕ → ℝ} {a : ℝ}
    (hu : Tendsto u atTop (𝓝 a)) (hl : ∀ n, u n < a) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ StrictMono (u ∘ φ) := by
  have h k := ((eventually_gt_atTop k).and (hu.eventually (lt_mem_nhds (hl k)))).exists
  choose next hnext hlt using h
  refine ⟨fun n ↦ next^[n] 0, strictMono_nat_of_lt_succ fun n ↦ ?_,
    strictMono_nat_of_lt_succ fun n ↦ ?_⟩
  · rw [Function.iterate_succ_apply']
    exact hnext _
  · simp only [Function.comp_apply, Function.iterate_succ_apply']
    exact hlt _

private theorem exists_increasing_graph {G : Type*} [TopologicalSpace G]
    [SecondCountableTopology G] (r : ℝ → G) :
    ∃ (a : ℝ) (u : ℕ → ℝ), StrictMono u ∧ Tendsto u atTop (𝓝 a) ∧
      Tendsto (r ∘ u) atTop (𝓝 (r a)) := by
  classical
  let graph (x : ℝ) := (x, r x)
  let B := countableBasis (ℝ × G)
  have hc := (countable_countableBasis (ℝ × G)).image fun U ↦ sInf (graph ⁻¹' U)
  obtain ⟨a, ha⟩ : ( ( (fun U ↦ sInf (graph ⁻¹' U)) '' B)ᶜ).Nonempty := by
    rw [nonempty_compl]
    rintro heq
    exact not_countable_univ (α := ℝ) (heq ▸ hc)
  have hac : graph a ∈ closure (graph '' Iio a) := by
    apply (isBasis_countableBasis _).mem_closure_iff.mpr
    intro U hU hmem
    by_contra! hn
    apply ha
    refine ⟨U, hU, ?_⟩
    apply IsLeast.csInf_eq
    refine ⟨hmem, fun x hx ↦ le_of_not_gt fun hxa ↦ ?_⟩
    have hm : graph x ∈ U ∩ graph '' Iio a := ⟨hx, x, hxa, rfl⟩
    simp [hn] at hm
  obtain ⟨z, hz, hlim⟩ := mem_closure_iff_seq_limit.mp hac
  choose u hu heq using hz
  have he : z = graph ∘ u := funext fun n ↦ (heq n).symm
  rw [he] at hlim
  have hleft : Tendsto u atTop (𝓝 a) := continuous_fst.continuousAt.tendsto.comp hlim
  have hright : Tendsto (r ∘ u) atTop (𝓝 (r a)) := continuous_snd.continuousAt.tendsto.comp hlim
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hleft hu
  exact ⟨a, u ∘ φ, hinc, hleft.comp hφ.tendsto_atTop, hright.comp hφ.tendsto_atTop⟩

/-- In a second-countable target, a curve with homogeneous increasing convergent sequences is
left continuous. -/
theorem tendsto_left_of_transport {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G)
    (transport : ∀ {a b : ℝ} {u v : ℕ → ℝ},
      StrictMono u → Tendsto u atTop (𝓝 a) → StrictMono v → Tendsto v atTop (𝓝 b) →
      Tendsto (r ∘ u) atTop (𝓝 (r a)) → Tendsto (r ∘ v) atTop (𝓝 (r b))) (b : ℝ) :
    Tendsto r (𝓝[<] b) (𝓝 (r b)) := by
  obtain ⟨a, u, hi, hu, hr⟩ := exists_increasing_graph r
  by_contra hn
  obtain ⟨s, hs, hf⟩ := not_tendsto_iff_exists_frequently_notMem.mp hn
  obtain ⟨v, hv, hbad⟩ := exists_seq_forall_of_frequently (hf.and_eventually self_mem_nhdsWithin)
  have hv' := hv.mono_right nhdsWithin_le_nhds
  obtain ⟨φ, hφ, hinc⟩ := increasing_subsequence hv' fun n ↦ (hbad n).2
  have h := transport hi hu hinc (hv'.comp hφ.tendsto_atTop) hr
  obtain ⟨n, hmem⟩ := (h.eventually_mem hs).exists
  exact (hbad (φ n)).1 hmem

/-- A left-continuous curve into a second-countable space has an ordinary point of continuity. -/
theorem exists_continuousAt_of_left {G : Type*} [TopologicalSpace G] [SecondCountableTopology G]
    (r : ℝ → G) (hr : ∀ x, Tendsto r (𝓝[<] x) (𝓝 (r x))) : ∃ x, ContinuousAt r x := by
  let B := countableBasis G
  have : Countable B := (countable_countableBasis G).to_subtype
  let F (U : B) := (interior (r ⁻¹' U.val))ᶜ
  have hd : Dense (⋂ U : B, (frontier (F U))ᶜ) := by
    apply dense_iInter_of_isOpen (fun _ ↦ isClosed_frontier.isOpen_compl)
    intro U x
    rw [closure_compl, interior_frontier (isOpen_interior.isClosed_compl)]
    exact id
  obtain ⟨x, hx⟩ := hd.nonempty
  refine ⟨x, fun s hs ↦ ?_⟩
  obtain ⟨U, hU, hxU, hsub⟩ := (isBasis_countableBasis G).mem_nhds_iff.mp hs
  have hnb := hr x ((isOpen_of_mem_countableBasis hU).mem_nhds hxU)
  obtain ⟨a, hax, ha⟩ := (nhdsLT_basis x).mem_iff.mp hnb
  have hc : x ∈ closure (interior (r ⁻¹' U)) := by
    apply closure_mono (interior_maximal ha isOpen_Ioo)
    rw [closure_Ioo hax.ne]
    exact ⟨hax.le, le_rfl⟩
  have hi : x ∈ interior (r ⁻¹' U) := by
    by_contra hn
    apply mem_iInter.mp hx (⟨U, hU⟩ : B)
    change x ∈ frontier (interior (r ⁻¹' U))ᶜ
    rw [frontier_compl]
    exact ⟨hc, by simpa using hn⟩
  exact mem_of_superset (mem_interior_iff_mem_nhds.mp hi) (preimage_mono hsub)

end TopologyByExample.OpenProblems.Solutions.TbeOp1142
