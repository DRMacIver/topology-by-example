/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import TopologyByExample.OpenProblems.Solutions.TbeOp3592

/-!
# TBE-OP-3978: closures of feebly compact subgroups of regular paratopological groups

We prove `proved : TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup`: if `N` is a
feebly compact subgroup of a regular `T₁` paratopological group `G`, then the closure of `N` in
`G` is a subgroup.

The closure of any subgroup is closed under multiplication. For inverses: `N` is a regular feebly
compact paratopological group, hence a topological group (a theorem of Banakh and Ravsky; here we
use the library's form of Reznichenko's theorem for `Δ`-nonmeager groups). The usual separated
sequence argument shows that every identity neighbourhood of `N` has finitely many left translates
covering `N`. Given `x ∈ closure N` and an open `O ∋ x⁻¹`, regularity of `G` gives a closed identity
neighbourhood `C` with `C x⁻¹ ⊆ O`; finitely many closed translates `t C` (`t ∈ N`) cover `N`, hence
its closure, so `t⁻¹ x ∈ C` for some `t` and `t⁻¹ ∈ O ∩ N`. The regular case is thus a short
argument from published results. The Hausdorff case is a separate catalogue problem.

The proof was found and formalized by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by
Claude agents and by Lean. No published source recording this answer was found; the result is not
claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologyByExample.SeparateContinuity

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3978

private theorem finite_translate_cover {H : Type*} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (hH : HasOpenAccumulation H) {U : Set H} (hU : U ∈ 𝓝 1) :
    ∃ F : Finset H, ∀ x : H, ∃ t ∈ F, t⁻¹ * x ∈ U := by
  classical
  by_contra! h
  obtain ⟨g, _, hg⟩ := exists_seq_of_forall_finset_exists (fun _ : H => True)
    (fun a b => a⁻¹ * b ∉ U) fun F _ => by
      obtain ⟨x, hx⟩ := h F
      exact ⟨x, trivial, hx⟩
  have h₁ : Continuous (fun p : H × H => p.1⁻¹ * p.2) := continuous_fst.inv.mul continuous_snd
  obtain ⟨W, hWo, hW1, hW⟩ := exists_nhds_square
    (h₁.tendsto' ((1 : H), 1) 1 (by simp) hU)
  have h₂ : Continuous (fun p : H × H => p.1 * p.2⁻¹) := continuous_fst.mul continuous_snd.inv
  obtain ⟨V, hVo, hV1, hV⟩ := exists_nhds_square
    (h₂.tendsto' ((1 : H), 1) 1 (by simp) (hWo.mem_nhds hW1))
  let L (t : H) := (fun y : H => t⁻¹ * y) ⁻¹' V
  have ho (t : H) : IsOpen (L t) := hVo.preimage (continuous_const.mul continuous_id)
  have ht (t : H) : t ∈ L t := by simpa [L] using hV1
  obtain ⟨p, hp⟩ := hH (fun n => L (g n)) (fun n => ho _) (fun n => ⟨_, ht _⟩)
  have hits (k : ℕ) : ∃ n ≥ k, p⁻¹ * g n ∈ W := by
    obtain ⟨n, hkn, y, hpy, hny⟩ := hp (L p) ((ho p).mem_nhds (ht p)) k
    have hmem := hV (show (p⁻¹ * y, (g n)⁻¹ * y) ∈ V ×ˢ V from ⟨hpy, hny⟩)
    refine ⟨n, hkn, ?_⟩
    change p⁻¹ * y * ((g n)⁻¹ * y)⁻¹ ∈ W at hmem
    simpa [mul_assoc] using hmem
  obtain ⟨n, _, hn⟩ := hits 0
  obtain ⟨m, hm, hm'⟩ := hits (n + 1)
  apply hg n m hm
  have hmem := hW (show (p⁻¹ * g n, p⁻¹ * g m) ∈ W ×ˢ W from ⟨hn, hm'⟩)
  change (p⁻¹ * g n)⁻¹ * (p⁻¹ * g m) ∈ U at hmem
  simpa [mul_assoc] using hmem

/-- The closure of a feebly compact subgroup of a regular T₁ paratopological group
is closed under multiplication and inversion. -/
public theorem proved :
    RecentProgress3Part2.TkachenkoClosureFeeblyCompactSubgroupRegularParatopIsSubgroup := by
  intro G _ _ N hmul hreg _ hfc x hx y hy
  let : ContinuousMul G := ⟨hmul⟩
  refine ⟨N.toSubmonoid.topologicalClosure.mul_mem hx hy, ?_⟩
  have hN := TbeOp3592.hasOpenAccumulation_of_isFeeblyCompact hfc
  let : ContinuousMul N := ⟨((continuous_subtypeVal.comp continuous_fst).mul
    (continuous_subtypeVal.comp continuous_snd)).subtype_mk _⟩
  let : IsTopologicalGroup N :=
    isTopologicalGroup_of_deltaNonmeager_of_continuousMul hN.deltaNonmeager
  apply mem_closure_iff.mpr
  intro O hOo hxO
  have h1 : (fun z : G => z * x⁻¹) ⁻¹' O ∈ 𝓝 1 :=
    (hOo.preimage (continuous_id.mul continuous_const)).mem_nhds (by simpa using hxO)
  obtain ⟨C, hC, hCc, hCO⟩ := exists_mem_nhds_isClosed_subset h1
  have hCN : ((↑) : N → G) ⁻¹' C ∈ 𝓝 1 := continuous_subtypeVal.continuousAt hC
  obtain ⟨F, hF⟩ := finite_translate_cover hN hCN
  let T (t : N) := (fun z : G => (t : G)⁻¹ * z) ⁻¹' C
  have hc : IsClosed (⋃ t ∈ F, T t) :=
    isClosed_biUnion_finset fun t _ => hCc.preimage (continuous_const.mul continuous_id)
  have hsub : (N : Set G) ⊆ ⋃ t ∈ F, T t := by
    intro z hz
    obtain ⟨t, ht, htz⟩ := hF ⟨z, hz⟩
    exact mem_iUnion₂.mpr ⟨t, ht, htz⟩
  obtain ⟨t, _, htx⟩ := mem_iUnion₂.mp (closure_minimal hsub hc hx)
  have hmem := hCO htx
  change (t : G)⁻¹ * x * x⁻¹ ∈ O at hmem
  exact ⟨(t : G)⁻¹, by simpa [mul_assoc] using hmem, N.inv_mem t.property⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3978
