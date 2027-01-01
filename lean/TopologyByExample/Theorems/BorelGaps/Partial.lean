/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Thinning.Box
public import TopologyByExample.Theorems.BorelGaps.Enumeration
public import TopologyByExample.Theorems.Transversal.Analytic
public import TopologyByExample.Theorems.Transversal.Reflection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Finite deletions suffice on countable Fréchet–Urysohn spaces with analytic topology

The orthogonal of the convergence ideal is then analytic. The
containment criterion gives a stronger version of the partial
transversal dichotomy even on overlapping rows.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Alpha.Transversal.Separation

open MeasureTheory Function TallIdeal

variable {X : Type} [TopologicalSpace X] {x : X} {f : ℕ → X}

/-- A local analytic avoidance test on a Fréchet–Urysohn space turns
failure of infinite capture into failure of hits after finite deletions
in each row. No disjointness or infinitude is needed. -/
theorem cofinite_thinning [FrechetUrysohnSpace X] (hf : Surjective f)
    (ha : AnalyticSet (codes (avoidingFamily x f))) (s : ℕ → Set X)
    (hs : ∀ n, Converges x (s n))
    (hn : ¬ ∃ A, Converges x A ∧ Captures s A .three) :
    ∃ t : ℕ → Set X, (∀ n, t n ⊆ s n ∧ (s n \ t n).Finite) ∧
      ∀ A, Converges x A → ¬ Captures t A .four := by
  have := hf.countable
  let I := orth (limitIdeal x)
  have hi : Bipolar I := bipolar_orth _
  have he : orth I = limitIdeal x := bipolar_limitIdeal _
  have hc := presented_of_analytic ⟨_, hi.finite_mem finite_empty⟩
    (analytic_orth_limitIdeal (analytic_avoidance hf ha))
  have ht := hi.cofinite_thinning hc s
  rw [he] at ht
  obtain ⟨t, hp, hq⟩ := ht hs fun A hA ↦ by
    by_contra hi
    apply hn
    exact ⟨A, hA, by simpa only [Captures, Set.Infinite, inter_comm A] using hi⟩
  refine ⟨t, hp, fun A ha h ↦ h ?_⟩
  simpa only [inter_comm A] using hq A ha

/-- The partial dichotomy follows from analytic avoidance. -/
theorem partialAt_of_analytic_avoidance [FrechetUrysohnSpace X] (hf : Surjective f)
    (ha : AnalyticSet (codes (avoidingFamily x f))) : PartialAt x := by
  intro s hs _ h
  by_contra hn
  obtain ⟨t, ht, hh⟩ := cofinite_thinning hf ha s (fun n ↦ (hs n).2.2) hn
  have hi (n) : (t n).Infinite := by
    intro h
    exact (hs n).2.1 (((ht n).2.union h).subset fun _ hz ↦
      or_iff_not_imp_right.mpr fun hn ↦ ⟨hz, hn⟩)
  obtain ⟨A, ha, hc⟩ := h t (fun n ↦ (ht n).1) hi
  exact hh A ha hc

/-- One analytic topology gives both dichotomies at once, even when
convergence itself is complete coanalytic. -/
theorem dichotomies_of_analytic_topology [FrechetUrysohnSpace X] (hf : Surjective f)
    (ho : AnalyticSet (openCodes f)) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X :=
  ⟨full_of_analytic_openCodes hf ho, ⟨fun x ↦ partialAt_of_analytic_avoidance hf
    (analytic_avoidingFamily_of_openCodes (hf x) ho)⟩⟩

/-- Countable Fréchet–Urysohn subspaces with analytic topologies
suffice. No condition on convergence in the ambient space is needed. -/
theorem dichotomies_of_analytic_subspaces
    (h : ∀ D : Set X, D.Countable → D.Nonempty →
      FrechetUrysohnSpace D ∧ ∃ e : ℕ → D, Surjective e ∧ AnalyticSet (openCodes e)) :
    FullTransversalDichotomy X ∧ PartialTransversalDichotomy X := by
  have aux (D : Set X) (hd : D.Countable) :
      FullTransversalDichotomy D ∧ PartialTransversalDichotomy D := by
    rcases D.eq_empty_or_nonempty with rfl | hn
    · exact ⟨⟨fun x ↦ x.property.elim⟩, ⟨fun x ↦ x.property.elim⟩⟩
    obtain ⟨hf, e, he, ha⟩ := h D hd hn
    exact dichotomies_of_analytic_topology he ha
  exact ⟨Transversal.countable.full.mpr fun D h ↦ (aux D h).1,
    Transversal.countable.partialDichotomy.mpr fun D h ↦ (aux D h).2⟩

end TopologyByExample.Alpha.Transversal.Separation
