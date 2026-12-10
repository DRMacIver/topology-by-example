/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.OpenProblems.Solutions.TbeOp3680.Model
public import TopologyByExample.OpenProblems.Solutions.TbeOp3680.Winding

/-!
# TBE-OP-3680: a compact scattered bipartite graph with no continuous three-coloring

We prove `disproved : ¬ StepransCompactScatteredClosedGraphThreeClopenColoring`. The space is
countable, compact and metrizable; its second derived set consists of two points and its third
derived set is empty.

An open coloring identifies the colors on the two cofinal stacks simultaneously across every
base vertex, and identifies the colors at the far ends of the left and right horizontal
rays simultaneously across all levels. The resulting finite odd walk contradicts the winding
invariant for three colors.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public noncomputable section

open Set Function Filter Topology
open scoped OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3680

private theorem level_tendsto (s : Bool) : Tendsto (level s) atTop (𝓝 ∞) := by
  apply OnePoint.tendsto_coe_infty.comp
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, ← Nat.cofinite_eq_atTop]
  exact (show Injective (fun n : ℕ => (s, n)) from fun _ _ h => (Prod.mk.inj h).2).tendsto_cofinite

private theorem ends_agree {A : Type} [TopologicalSpace A] [CompactSpace A]
    (f : Ends × A → Fin 3) (hf : Continuous f) :
    ∃ n, ∀ a, f (level false n, a) = f (level true n, a) := by
  let U := {p : Ends × A | f p = f (∞, p.2)}
  have ho : IsOpen U := (isOpen_discrete {z : Fin 3 × Fin 3 | z.1 = z.2}).preimage
    (hf.prodMk (hf.comp (continuous_const.prodMk continuous_snd)))
  have hsub : ({∞} : Set Ends) ×ˢ (univ : Set A) ⊆ U := by
    rintro ⟨e, a⟩ ⟨he, -⟩
    exact congrArg (fun l => f (l, a)) (mem_singleton_iff.mp he)
  obtain ⟨V, W, hV, _, hv, hw, h⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ ho hsub
  have ht (s : Bool) : ∀ᶠ n in atTop, level s n ∈ V :=
    level_tendsto s (hV.mem_nhds (hv (mem_singleton _)))
  obtain ⟨n, hL, hR⟩ := ((ht false).and (ht true)).exists
  refine ⟨n, fun a => ?_⟩
  exact (h (a := (level false n, a)) ⟨hL, hw (mem_univ a)⟩).trans
    (h (a := (level true n, a)) ⟨hR, hw (mem_univ a)⟩).symm

private theorem no_coloring (g : Vertex → Fin 3) (hg : Continuous g)
    (hp : ∀ a b, (a, b) ∈ graph → g a ≠ g b) : False := by
  let F (l : Ends) (b : Base) := g (layer l b)
  have cf : Continuous (fun p : Ends × Base => F p.1 p.2) := hg.comp continuous_inl
  obtain ⟨K, hK⟩ := ends_agree _ cf
  have cc : Continuous (fun p : Ends × (Ends × Bool) => F p.2.1 (p.1, p.2.2)) :=
    cf.comp ((continuous_fst.comp continuous_snd).prodMk
      (continuous_fst.prodMk (continuous_snd.comp continuous_snd)))
  obtain ⟨N, hN⟩ := ends_agree _ cc
  refine no_winding_coloring (fun a b => (a, b) ∈ baseEdges) (ray false) (ray true)
    (ray_edge false) (ray_edge true) bridge_edge (fun n => F (level false n))
    (fun n => F (level true n)) (g apex) (fun _ _ h => hp _ _ (floor_edge h)) ?_ ?_
    (fun b => hp _ _ (apex_edge b)) K N (funext hK) ?_ ?_
  · intro n a b h
    exact ⟨hp _ _ (band_edges h false n).1, hp _ _ (band_edges h false n).2⟩
  · intro n a b h
    exact ⟨hp _ _ (band_edges h true n).1, hp _ _ (band_edges h true n).2⟩
  · exact fun k => hN (level false k, bit N)
  · exact fun k => hN (level true k, bit N)

/-- The compact scattered Hausdorff graph constructed from the two stacks is abstractly
bipartite and admits no partition into three open independent sets. -/
theorem disproved :
    ¬ Opit1SetTheoretic.StepransCompactScatteredClosedGraphThreeClopenColoring := by
  classical
  intro h
  have hsc : TopologyByExample.ScatteredSpace Vertex := inferInstance
  obtain ⟨U, V, W, hoU, hoV, hoW, dUV, dUW, dVW, cov, indU, indV, indW⟩ :=
    @h Vertex inferInstance inferInstance inferInstance hsc graph closed_graph graph_bipartite
  let g (x : Vertex) : Fin 3 := if x ∈ U then 0 else if x ∈ V then 1 else 2
  have eqs (x : Vertex) : (g x = 0 ↔ x ∈ U) ∧ (g x = 1 ↔ x ∈ V) ∧ (g x = 2 ↔ x ∈ W) := by
    have hx : x ∈ U ∪ V ∪ W := cov.symm ▸ mem_univ x
    rcases hx with (hx | hx) | hx
    · simp [g, hx, disjoint_left.mp dUV hx, disjoint_left.mp dUW hx]
    · simp [g, hx, disjoint_left.mp dUV.symm hx, disjoint_left.mp dVW hx]
    · simp [g, hx, disjoint_left.mp dUW.symm hx, disjoint_left.mp dVW.symm hx]
  apply no_coloring g
  · apply continuous_discrete_rng.mpr
    intro i
    fin_cases i
    · exact (show g ⁻¹' {0} = U from ext fun x => (eqs x).1) ▸ hoU
    · exact (show g ⁻¹' {1} = V from ext fun x => (eqs x).2.1) ▸ hoV
    · exact (show g ⁻¹' {2} = W from ext fun x => (eqs x).2.2) ▸ hoW
  · intro x y hxy he
    have H (i : Fin 3) (hx : g x = i) (hy : g y = i) : False := by
      fin_cases i
      · exact indU _ ((eqs x).1.mp hx) _ ((eqs y).1.mp hy) hxy
      · exact indV _ ((eqs x).2.1.mp hx) _ ((eqs y).2.1.mp hy) hxy
      · exact indW _ ((eqs x).2.2.mp hx) _ ((eqs y).2.2.mp hy) hxy
    exact H (g y) he rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp3680
