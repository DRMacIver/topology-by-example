/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# TBE-OP-3250: a paratopological group with a compact set of countable character and no perfect
map onto a metrizable space

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008), Open Problem
6.4.8 (first part), p. 365, ask whether a paratopological group containing a nonempty compact set
of countable character must admit a perfect map onto a metrizable space. The book itself was not
consulted (apart from short search snippets, which show the same wording); the wording used is
the one quoted in M. Tkachenko, *Report on solutions to open problems from the book "Topological
groups and related structures"*, Questions Answers Gen. Topology 37 (2019), 47–64, item 37, p. 55
(read), which lists this part of the problem as open.

The Sorgenfrey line, as an additive group, answers the question as worded in the negative; for
the question as printed the answer is elementary. It is
a Tychonoff paratopological group, and the singleton `{0}` is a compact set with the countable
neighbourhood base `[0, 1/(n+1))`. A perfect map `f` from the Sorgenfrey line onto a metrizable
space `M` cannot exist: together with the continuous identity map to the real line it gives an
injective proper map into `M × ℝ`, hence a closed embedding, and the Sorgenfrey line is not
metrizable. That the Sorgenfrey line admits no perfect map onto a metrizable space is stated in
M. Patrakeev, *Metrizable images of the Sorgenfrey line*, Topology Proc. 45 (2015), 253–269,
Remark 24 (arXiv:1401.2289v2, p. 13; read), with a different proof. The use of the Sorgenfrey line
for this problem was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

/-- The Sorgenfrey line admits no perfect map onto a metrizable space. -/
theorem not_exists_isPerfectMap_metrizable {M : Type*} [TopologicalSpace M] [MetrizableSpace M]
    {f : ℝₗ → M} (hf : OpenProblems.IsPerfectMap f) : False := by
  obtain ⟨hc, hcl, -, hfib⟩ := hf
  have hp : IsProperMap f := isProperMap_iff_isClosedMap_and_compact_fibers.2 ⟨hc, hcl, hfib⟩
  let γ : ℝₗ → ℝₗ × ℝ := fun x => (x, toReal x)
  have hγc : Continuous γ := continuous_id.prodMk continuous_toReal
  have hγ : IsProperMap γ := isProperMap_of_comp_of_t2 hγc continuous_fst isProperMap_id
  have hg : IsProperMap (Prod.map f id ∘ γ) := (hp.prodMap isProperMap_id).comp hγ
  have hinj : Function.Injective (Prod.map f id ∘ γ) := fun x y h =>
    toReal.injective (congrArg Prod.snd h)
  have he : IsClosedEmbedding (Prod.map f id ∘ γ) :=
    .of_continuous_injective_isClosedMap hg.continuous hinj hg.isClosedMap
  exact not_metrizableSpace he.isEmbedding.metrizableSpace

end TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3250

open TopologyByExample.OpenProblems TopologyByExample.SorgenfreyLine

/-- TBE-OP-3250 (Arhangel'skii–Tkachenko 2008, Open Problem 6.4.8, first part): the multiplicative
copy of the Sorgenfrey line is a Tychonoff paratopological group in which `{1}` has a countable
neighbourhood base, but it admits no perfect map onto a metrizable space. -/
theorem disproved :
    ¬ ArhangelskiiTkachenkoGroups2.ParatopologicalGroupCompactCountableCharPerfectToMetric := by
  intro h
  have hpg : IsParatopologicalGroup (Multiplicative ℝₗ) :=
    (continuous_add : Continuous fun p : ℝₗ × ℝₗ => p.1 + p.2)
  have ht : T35Space (Multiplicative ℝₗ) := inferInstanceAs (T35Space ℝₗ)
  have hK : ∃ (K : Set ℝₗ) (U : ℕ → Set ℝₗ), IsCompact K ∧ K.Nonempty ∧
      (∀ n, IsOpen (U n) ∧ K ⊆ U n) ∧ ∀ W : Set ℝₗ, IsOpen W → K ⊆ W → ∃ n, U n ⊆ W := by
    refine ⟨{0}, fun n => Ico 0 (0 + ((n + 1 : ℕ) : ℝₗ)⁻¹), isCompact_singleton,
      singleton_nonempty _, fun n => ⟨isOpen_Ico _ _, ?_⟩, fun W hW h0 => ?_⟩
    · simp only [singleton_subset_iff, mem_Ico, le_refl, true_and, zero_add]
      positivity
    · obtain ⟨n, -, hn⟩ := (nhds_basis_Ico_inv_pnat (0 : ℝₗ)).mem_iff.1
        (hW.mem_nhds (h0 rfl))
      refine ⟨(n : ℕ).pred, ?_⟩
      have : (n : ℕ).pred + 1 = n := Nat.succ_pred_eq_of_pos n.pos
      simpa only [this] using hn
  obtain ⟨M, _, f, hM, hf⟩ := h (Multiplicative ℝₗ) hpg ht hK
  exact not_exists_isPerfectMap_metrizable (M := M) (f := f) hf

end TopologyByExample.OpenProblems.Solutions.TbeOp3250
