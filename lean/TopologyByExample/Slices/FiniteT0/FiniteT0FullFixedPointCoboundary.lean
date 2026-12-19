/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02

/-!
# Simple connectivity from coboundary labellings

Let `X` be a partial order with the upper set topology. An edge labelling `L` of `X` with values
in a group `G` satisfying the triangle condition is a *coboundary* if there is `φ : X → G` with
`L(a, b) = φ(a)⁻¹ φ(b)` for every `a < b`. If every such labelling, into every group, is a
coboundary, and `X` is nonempty and connected, then `X` is simply connected.

The proof applies the hypothesis to the universal labelling by the generators of the edge-path
group. The tree relators force `φ` to be constant along the spanning tree, hence constant, so
every generator is trivial and the edge-path group, which presents the fundamental group, is
trivial.

## Main results

* `TopologyByExample.FinitePoset.EdgePath.CocyclesAreCoboundaries`: the hypothesis above.
* `TopologyByExample.FinitePoset.EdgePath.subsingleton_edgePathGroup`
* `TopologyByExample.FinitePoset.EdgePath.simplyConnectedSpace_of_cocyclesAreCoboundaries`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open CategoryTheory Set Topology

namespace TopologyByExample.FinitePoset.EdgePath

universe u

variable (X : Type u) [PartialOrder X]

/-- Every edge labelling satisfying the triangle condition, into any group, is a coboundary. -/
def CocyclesAreCoboundaries : Prop :=
  ∀ (G : Type u) [Group G] (L : Edge X → G), IsCocycle L →
    ∃ φ : X → G, ∀ e : Edge X, L e = (φ e.val.1)⁻¹ * φ e.val.2

variable {X}

/-- If every cocycle is a coboundary, the edge-path group of any rooted spanning tree is
trivial. -/
theorem subsingleton_edgePathGroup (h : CocyclesAreCoboundaries X) {x₀ : X}
    (T : RootedTree x₀) [DecidableLT X] : Subsingleton (EdgePathGroup T) := by
  obtain ⟨φ, hφ⟩ := h _ (gen T) (isCocycle_gen T)
  have hconst (v : X) : φ v = φ x₀ := by
    induction v using (measure T.depth).wf.induction with
    | _ v ih =>
    by_cases hv : v = x₀
    · rw [hv]
    have hrel := gen_edge T v hv
    rw [hφ] at hrel
    have hpar : φ v = φ (T.parent v) := by
      unfold RootedTree.edge at hrel
      split_ifs at hrel
      · exact (inv_mul_eq_one.mp hrel).symm
      · exact inv_mul_eq_one.mp hrel
    rw [hpar]
    exact ih _ (T.depth_lt v hv)
  have hgen (e : Edge X) : gen T e = 1 := by
    rw [hφ, hconst e.val.1, hconst e.val.2, inv_mul_cancel]
  have hhom : MonoidHom.id (EdgePathGroup T) = 1 :=
    PresentedGroup.ext fun e ↦ by simpa using hgen e
  refine ⟨fun a b ↦ ?_⟩
  have ha := DFunLike.congr_fun hhom a
  have hb := DFunLike.congr_fun hhom b
  simp only [MonoidHom.id_apply, MonoidHom.one_apply] at ha hb
  rw [ha, hb]

variable [TopologicalSpace X] [Topology.IsUpperSet X]

/-- A nonempty connected partial order with the upper set topology in which every cocycle is a
coboundary is simply connected. -/
theorem simplyConnectedSpace_of_cocyclesAreCoboundaries [Nonempty X] [PreconnectedSpace X]
    (h : CocyclesAreCoboundaries X) : SimplyConnectedSpace X := by
  classical
  have hpc : PathPreconnectedSpace X :=
    FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  have : PathConnectedSpace X := ⟨inferInstance, hpc.joined⟩
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨this, fun x γ ↦ ?_⟩
  let T := (nonempty_rootedTree x).some
  have := subsingleton_edgePathGroup h T
  have hsub : Subsingleton (FundamentalGroup X x) := (fundamentalGroupMulEquiv T).subsingleton
  have heq := congrArg FundamentalGroup.toPath
    (Subsingleton.elim (FundamentalGroup.fromPath ⟦γ⟧) (FundamentalGroup.fromPath ⟦Path.refl x⟧))
  exact Quotient.exact heq

end TopologyByExample.FinitePoset.EdgePath
