/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Baire.Lemmas

/-!
# Completely regular pseudocompact spaces are Baire spaces

Let `f n` be dense open sets and `W` a nonempty open set missing `⋂ n, f n`. By regularity choose
nonempty open sets `U 0 = W` and `U (n + 1)` with closure inside `U n ∩ f n`. The closures of the
`U (n + 1)` have empty intersection, so the sets `U (n + 1)` form a locally finite family. By
complete regularity pick continuous `h n : X → [0, 1]` vanishing off `U (n + 1)` and equal to `1`
at some point of it. The locally finite sum `∑ n, n * h n` is continuous and unbounded, which a
pseudocompact space does not allow. No `T₁` axiom is assumed.

Main result: `TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegularSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace PseudocompactSpace

/-- A completely regular pseudocompact space is a Baire space. -/
theorem baireSpace_of_completelyRegularSpace [CompletelyRegularSpace X] [PseudocompactSpace X] :
    BaireSpace X := by
  refine ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro W hW hWne
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  let S := {V : Set X // IsOpen V ∧ V.Nonempty}
  have step : ∀ (n : ℕ) (V : S), ∃ V' : S, closure V'.val ⊆ V.val ∩ f n := by
    intro n V
    obtain ⟨x, hxV, hxf⟩ := (hfd n).inter_open_nonempty V.val V.property.1 V.property.2
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
      ((V.property.1.inter (hfo n)).mem_nhds ⟨hxV, hxf⟩)
    exact ⟨⟨interior t, isOpen_interior, x, mem_interior_iff_mem_nhds.2 ht⟩,
      (closure_minimal interior_subset htc).trans hts⟩
  choose g hg using step
  let U : ℕ → S := fun n => Nat.rec ⟨W, hW, hWne⟩ (fun n V => g n V) n
  have hU : ∀ n, closure (U (n + 1)).val ⊆ (U n).val ∩ f n := fun n => hg n (U n)
  have hanti : Antitone fun n => (U n).val :=
    antitone_nat_of_succ_le fun n => subset_closure.trans ((hU n).trans inter_subset_left)
  -- every point avoids the closure of some `U (n + 1)`
  have hex : ∀ x, ∃ N, x ∉ closure (U (N + 1)).val := by
    intro x
    by_contra h
    push Not at h
    have hxW : x ∈ W := ((hU 0) (h 0)).1
    have hxf : x ∈ ⋂ n, f n := mem_iInter.2 fun n => ((hU n) (h n)).2
    have : x ∈ W ∩ ⋂ n, f n := ⟨hxW, hxf⟩
    rw [hempty] at this
    exact this
  -- bump functions
  have bump : ∀ n, ∃ x ∈ (U (n + 1)).val, ∃ h : X → ℝ, Continuous h ∧ h x = 1 ∧
      (∀ y, 0 ≤ h y) ∧ support h ⊆ (U (n + 1)).val := by
    intro n
    obtain ⟨x, hx⟩ := (U (n + 1)).property.2
    obtain ⟨φ, hφc, hφx, hφK⟩ := CompletelyRegularSpace.completely_regular x _
      (U (n + 1)).property.1.isClosed_compl (fun h => h hx)
    refine ⟨x, hx, fun y => 1 - (φ y : ℝ), continuous_const.sub
      (continuous_subtypeVal.comp hφc), by simp [hφx], fun y => by
        simp only [sub_nonneg]; exact (φ y).property.2, fun y hy => ?_⟩
    by_contra hyU
    exact hy (by simp [hφK hyU])
  choose x hx h hhc hhx hhnn hhs using bump
  let term : ℕ → X → ℝ := fun n y => (n : ℝ) * h n y
  have hlf : LocallyFinite fun n => support (term n) := by
    refine LocallyFinite.subset (f := fun n => (U (n + 1)).val) ?_
      (fun n y hy => hhs n fun h0 => hy (by simp [term, h0]))
    intro y
    obtain ⟨N, hN⟩ := hex y
    refine ⟨(closure (U (N + 1)).val)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hN,
      (finite_lt_nat N).subset fun n hn => ?_⟩
    by_contra hnN
    obtain ⟨z, hz1, hz2⟩ := hn
    exact hz2 (subset_closure (hanti (Nat.succ_le_succ (not_lt.1 hnN)) hz1))
  let F : C(X, ℝ) := ⟨fun y => ∑ᶠ n, term n y,
    continuous_finsum (fun n => continuous_const.mul (hhc n)) hlf⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range F).1
  set m := ⌈M⌉₊ + 1
  have hle : term m (x m) ≤ F (x m) :=
    single_le_finsum m ((hlf.point_finite (x m)).subset fun n hn => hn)
      fun n => mul_nonneg n.cast_nonneg (hhnn n _)
  have hterm : term m (x m) = m := by simp [term, hhx]
  have hFM : F (x m) ≤ M := hM ⟨x m, rfl⟩
  have : (m : ℝ) ≤ M := hterm ▸ hle.trans hFM
  have : ((⌈M⌉₊ : ℕ) : ℝ) + 1 ≤ M := by exact_mod_cast this
  linarith [Nat.le_ceil M]

end PseudocompactSpace

end TopologyByExample
