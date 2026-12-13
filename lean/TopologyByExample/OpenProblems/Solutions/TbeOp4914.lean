/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Implications
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# TBE-OP-4914: countable sober locally compact spaces are second countable

We prove `proved : SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent`: every
countable, sober, locally compact space is second countable, with no coherence assumption.

Fix a point `x` and enumerate the space as `e 0, e 1, …`. Let `V n` be the whole space if
`x ∈ closure {e n}` and the complement of `closure {e n}` otherwise; each `V n` is an open
neighbourhood of `x`. Saturating a compact neighbourhood keeps it compact and inside any open set
containing it, so every neighbourhood of `x` contains a compact saturated one. Choose compact
saturated neighbourhoods `K (n + 1) ⊆ K n ∩ V n`. Every point outside an open neighbourhood `O`
of `x` is some `e n` with `x ∉ closure {e n}`, and it is not in `K (n + 1)`; so `⋂ n, K n ⊆ O`.
Sober spaces are well-filtered, so some `K n ⊆ O`. Hence the `K n` form a countable
neighbourhood basis at `x`, and a countable first-countable space is second countable.

The argument and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean. The agents know of no published source recording this result; it is
not claimed to be new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4914

private theorem nhds_countablyGenerated {X : Type*} [TopologicalSpace X] [Countable X]
    [LocallyCompactSpace X] [WellFilteredSpace X] (x : X) : (𝓝 x).IsCountablyGenerated := by
  classical
  let : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let V (n : ℕ) : Set X := if e n ⤳ x then univ else (closure {e n})ᶜ
  have hV (n : ℕ) : V n ∈ 𝓝 x := by
    dsimp only [V]
    split_ifs with hn
    · exact univ_mem
    · exact isClosed_closure.isOpen_compl.mem_nhds (fun hx ↦ hn (specializes_iff_mem_closure.2 hx))
  let C := {K : Set X // K ∈ 𝓝 x ∧ IsCompact K ∧ IsSaturated K}
  have shrink (U : Set X) (hU : U ∈ 𝓝 x) : ∃ K : C, K.val ⊆ U := by
    obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨K, hk, hKO, hc⟩ := LocallyCompactSpace.local_compact_nhds x O (hO.mem_nhds hx)
    refine ⟨⟨saturation K, mem_of_superset hk (subset_saturation K),
      IsCompact.saturation hc, isSaturated_saturation K⟩, ?_⟩
    exact fun y hy ↦ hOU (hy O ⟨hO, hKO⟩)
  let K : ℕ → C :=
    Nat.rec (shrink univ univ_mem).choose fun n prev ↦
      (shrink (prev.val ∩ V n) (inter_mem prev.property.1 (hV n))).choose
  have step (n : ℕ) : (K (n + 1)).val ⊆ (K n).val ∩ V n :=
    (shrink _ (inter_mem (K n).property.1 (hV n))).choose_spec
  have anti : Antitone (fun n ↦ (K n).val) :=
    antitone_nat_of_succ_le fun n ↦ (step n).trans inter_subset_left
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ (K n).val) := by
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hu
      let 𝒦 := range (fun n ↦ (K n).val)
      have hcap : ⋂₀ 𝒦 ⊆ O := by
        intro y hy
        obtain ⟨n, rfl⟩ := he y
        by_contra hout
        have hn : ¬ e n ⤳ x := fun h ↦ hout (h.mem_open hO hx)
        have hyV := (step n (hy _ ⟨n + 1, rfl⟩)).2
        have hnot : e n ∉ closure {e n} := by simpa [V, hn] using hyV
        exact hnot (subset_closure (mem_singleton _))
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
        (range_nonempty _) anti.directed_ge.directedOn_range
        (fun _ ⟨k, h⟩ ↦ h ▸ (K k).property.2) O hO hcap
      exact ⟨n, trivial, hn.trans hOU⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset (K n).property.1 hn
  exact hb.isCountablyGenerated

/-- Every countable sober locally compact space is second countable. -/
public theorem proved :
    FrontierMined.SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent := by
  intro X _ _ _ _
  let : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  let : FirstCountableTopology X := ⟨nhds_countablyGenerated⟩
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp4914
