/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module


public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Order.Filter.Curry

/-!
# A grid with row and column limit points

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped OnePoint

/-- An uncountable discrete set of column indices. -/
inductive Col
  /-- The column with real index x. -/
  | mk (x : ℝ)

instance : TopologicalSpace Col := ⊥
instance : DiscreteTopology Col := discreteTopology_bot _
instance : Uncountable Col :=
  (show Surjective (fun c : Col ↦ match c with | .mk x => x) from fun x ↦ ⟨.mk x, rfl⟩).uncountable

/-- The two-element group of sheet labels. -/
abbrev Sheet := Multiplicative (Fin 2)

/-- Each level has two possible twists. -/
abbrev Level := ℕ × Sheet

/-- The prescribed compactification. -/
abbrev Box := OnePoint ℕ × OnePoint Col × OnePoint Level

/-- The orbit space contains the grid and its row and column ends. -/
inductive Place
  /-- An isolated grid point. -/
  | node (r : ℕ) (c : Col) (l : Level)
  /-- A row end. -/
  | row (r : ℕ)
  /-- A column end. -/
  | col (c : Col)

/-- Inclusion of the orbit space into the prescribed compactification. -/
@[expose] def base : Place → Box
  | .node r c l => (r, c, l)
  | .row r => (r, ∞, ∞)
  | .col c => (∞, c, ∞)

instance : TopologicalSpace Place := induced base inferInstance

/-- The prescribed compactification induces the topology of the orbit space. -/
theorem base_embedding : IsEmbedding base := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro p q h
  cases p <;> cases q <;> simp_all [base, Prod.mk.injEq]

/-- The isolated grid is already dense in the prescribed compactification. -/
theorem base_dense : Dense (range base) := by
  have disc (I : Type) [TopologicalSpace I] [DiscreteTopology I] [Infinite I] :
      NoncompactSpace I := ⟨fun h ↦ infinite_univ (isCompact_iff_finite.mp h)⟩
  have := disc Col
  have := disc Level
  have h := (OnePoint.denseRange_coe (X := ℕ)).prodMap
    ((OnePoint.denseRange_coe (X := Col)).prodMap (OnePoint.denseRange_coe (X := Level)))
  apply Dense.mono _ h
  rintro _ ⟨⟨r, c, l⟩, rfl⟩
  exact ⟨.node r c l, rfl⟩

/-- Attach a sheet label to a finite coordinate and leave infinity at infinity. -/
@[expose] def tag {I : Type} (s : Sheet) : OnePoint I → OnePoint (I × Sheet) :=
  OnePoint.map (fun i ↦ (i, s))

/-- Attaching a fixed sheet is continuous on a one-point compactification. -/
theorem continuous_tag {I : Type} [TopologicalSpace I] [DiscreteTopology I] (s : Sheet) :
    Continuous (tag (I := I) s) := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  simpa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
    (show Injective (fun i : I ↦ (i, s)) from fun _ _ h ↦ congrArg Prod.fst h).tendsto_cofinite

/-- At infinity a varying finite sheet label does not affect convergence. -/
theorem tendsto_tag_infty {I A : Type} [TopologicalSpace I] [DiscreteTopology I] {l : Filter A}
    {f : A → OnePoint I} (h : Tendsto f l (𝓝 ∞)) (s : A → Sheet) :
    Tendsto (fun a ↦ tag (s a) (f a)) l (𝓝 ∞) := by
  intro U hU
  have each (g : Sheet) : ∀ᶠ a in l, tag g (f a) ∈ U :=
    (((continuous_tag g).tendsto ∞).comp h) hU
  exact (eventually_all.mpr each).mono fun a ha ↦ ha (s a)

/-- Finite coordinates going to the cofinite filter tend to the added point. -/
theorem coe_infty {I : Type} [TopologicalSpace I] [DiscreteTopology I] :
    Tendsto ((↑) : I → OnePoint I) cofinite (𝓝 ∞) := by
  simpa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
    (OnePoint.tendsto_coe_infty (X := I))

/-- Fixed-twist levels tend to infinity. -/
theorem level_infty (d : Sheet) : Tendsto (fun n : ℕ ↦ ((n, d) : Level) : ℕ → OnePoint Level)
    atTop (𝓝 ∞) := by
  have h := (show Injective (fun n : ℕ ↦ (n, d)) from fun _ _ e ↦ congrArg Prod.fst e)
  simpa [Nat.cofinite_eq_atTop, Function.comp_def] using coe_infty.comp h.tendsto_cofinite

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

