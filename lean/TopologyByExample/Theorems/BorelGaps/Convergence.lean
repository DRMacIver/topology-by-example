/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Sharp
public import TopologyByExample.Theorems.BorelGaps.Topology
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# The complexity dichotomy for convergence on countable Fréchet–Urysohn spaces

With analytic topology every point sees either an Fσδ convergence
relation or a complete coanalytic one. This holds simultaneously for
sets and sequences coded using any fixed surjective enumeration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Function Control TallIdeal

variable {X : Type} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- Repeating each bit along the corresponding fibre is continuous. -/
theorem reduces_limitIdeal (x : X) (hf : Surjective f) :
    Reduces (incidence (limitIdeal x)) (codes (convergingFamily x f)) := by
  refine ⟨fun u ↦ u ∘ f, continuous_pi fun n ↦ continuous_apply (f n), ?_⟩
  ext u
  change Converges x {y | u y = true} ↔ Converges x (f '' (f ⁻¹' {y | u y = true}))
  rw [image_preimage_eq _ hf]

/-- A surjective enumeration can always supply fillers for a sequence. -/
theorem reduces_sequences (x : X) (hf : Surjective f) :
    Reduces (codes (convergingFamily x f)) (convergentSequences x f) := by
  apply reduction_to_sequences
  obtain ⟨n, rfl⟩ := hf x
  exact ⟨fun _ ↦ n, tendsto_const_nhds⟩

/-- Hardness of incidence passes to sets of indices and sequences of
indices. Analytic avoidance provides the matching upper bounds. -/
theorem complete_enumeration (hf : Surjective f) (ha : AnalyticSet (codes (avoidingFamily x f)))
    (hc : CompleteCoanalytic (incidence (limitIdeal x))) :
    CompleteCoanalytic (codes (convergingFamily x f)) ∧
      CompleteCoanalytic (convergentSequences x f) := by
  have hu := analytic_compl_sequences_of_analytic_avoidance ha
  have he := (analytic_compl_sequences_iff x f).mp hu
  have h : CompleteCoanalytic (TallIdeal.codes (convergingFamily x f)) :=
    ⟨he, fun A hA ↦ (hc.2 A hA).trans (reduces_limitIdeal x hf)⟩
  exact ⟨h, hu, fun A hA ↦ (h.2 A hA).trans (reduces_sequences x hf)⟩

variable [FrechetUrysohnSpace X]

/-- At a point with analytic avoidance, both ways of coding convergence
are complete coanalytic precisely in the absence of generation. -/
theorem complete_convergence_iff (hf : Surjective f)
    (ha : AnalyticSet (codes (avoidingFamily x f))) :
    (CompleteCoanalytic (codes (convergingFamily x f)) ∧
      CompleteCoanalytic (convergentSequences x f)) ↔ ¬ Generated (limitIdeal x) := by
  have := hf.countable
  refine ⟨fun h hg ↦ h.2.not_analytic (hg.sequences f).analytic, fun hn ↦ ?_⟩
  have he := (bipolar_orth (limitIdeal x)).complete_iff
    (analytic_orth_limitIdeal (analytic_avoidance hf ha))
  rw [show orth (orth (limitIdeal x)) = limitIdeal x from bipolar_limitIdeal _] at he
  apply complete_enumeration hf ha
  apply he.mpr
  intro hg
  apply hn
  have he' : orth (orth (limitIdeal x)) = limitIdeal x := bipolar_limitIdeal _
  simpa only [he'] using hg.dual

/-- With analytic topology, convergence at each point is either Fσδ
or complete coanalytic. The same case holds for sets and sequences. -/
theorem convergence_dichotomy (hf : Surjective f) (ho : AnalyticSet (openCodes f)) (x : X) :
    (Generated (limitIdeal x) ∧ FSigmaDelta (codes (convergingFamily x f)) ∧
      FSigmaDelta (codes (avoidingFamily x f)) ∧ FSigmaDelta (convergentSequences x f)) ∨
    (CompleteCoanalytic (codes (convergingFamily x f)) ∧
      CompleteCoanalytic (convergentSequences x f)) := by
  by_cases hg : Generated (limitIdeal x)
  · exact .inl ⟨hg, hg.positive f, hg.negative f, hg.sequences f⟩
  exact .inr ((complete_convergence_iff hf (analytic_avoidingFamily_of_openCodes (hf x) ho)).mpr hg)

/-- In Fréchet–Urysohn spaces, membership in the full orthogonal
of convergence means finite intersection with a neighbourhood. -/
theorem mem_orth_limitIdeal_iff {A : Set X} :
    A ∈ orth (limitIdeal x) ↔ ∃ V ∈ 𝓝 x, (A ∩ V).Finite := by
  constructor
  · intro h
    obtain ⟨H, hh⟩ := test_iff_finite_deletion.mp h
    exact ⟨_, mem_avoidance.mp hh, H.finite_toSet.subset fun _ hz ↦
      by_contra fun hn ↦ hz.2 ⟨hz.1, hn⟩⟩
  rintro ⟨V, hv, hf⟩ B hb
  refine (hf.union (hb V hv)).subset ?_
  rintro y ⟨hy, hz⟩
  exact or_iff_not_imp_left.mpr fun h ↦ ⟨hz, fun hm ↦ h ⟨hy, hm⟩⟩

open Direct.Hard in
/-- The difficult case is visible inside the space, on an injectively
labelled tree. Each branch misses a neighbourhood up to finitely many
points. On subtrees, convergence detects well-foundedness exactly. -/
theorem convergence_tree_iff (hf : Surjective f)
    (ha : AnalyticSet (codes (avoidingFamily x f))) :
    CompleteCoanalytic (convergentSequences x f) ↔
      ∃ d : List ℕ → X, Injective d ∧
        (∀ p : ℕ → ℕ, ∃ V ∈ 𝓝 x, (range (d ∘ node p) ∩ V).Finite) ∧
        ∀ T : Set (List ℕ), (∀ s m, m :: s ∈ T → s ∈ T) →
          (Converges x (d '' T) ↔ ¬ ∃ p, ∀ n, node p n ∈ T) := by
  have := hf.countable
  have he := (bipolar_orth (limitIdeal x)).tree_iff
    (analytic_orth_limitIdeal (analytic_avoidance hf ha))
  have hb : orth (orth (limitIdeal x)) = limitIdeal x := bipolar_limitIdeal _
  have he' : Generated (orth (limitIdeal x)) ↔ Generated (limitIdeal x) :=
    ⟨fun h ↦ hb ▸ h.dual, fun h ↦ h.dual⟩
  rw [he'] at he
  unfold TreeWitness at he
  simp only [hb, mem_orth_limitIdeal_iff] at he
  rw [show (¬ Generated (limitIdeal x)) ↔ CompleteCoanalytic (convergentSequences x f) from
    ⟨fun hn ↦ ((complete_convergence_iff hf ha).mpr hn).2,
      fun h hg ↦ h.not_analytic (hg.sequences f).analytic⟩] at he
  exact he.symm

end TopologyByExample.Alpha.Transversal.Separation
