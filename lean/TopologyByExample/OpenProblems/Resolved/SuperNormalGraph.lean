/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakMinimal
public import TopologyByExample.OpenProblems.RecentProgress3Part1
import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0322

/-!
# A closed super-normal subgroup which is not minimal

Take the inverse image of the graph of (x,y) ↦ (y,0) in the Heisenberg
group. Its centralizer contains the analogous graph of (x,y) ↦ (0,x).
These two graphs span the pairs of rows and columns. On the first graph
the second half of the discrete row can be erased by an injective
homomorphism. This makes unit vectors converge which were separated
from the identity by their discrete rows.

This answers Dikranjan and Megrelishvili, *Minimality Conditions in
Topological Groups*, Question 3.4, p. 244.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.WeakPair

open RecentProgress3Part1

private def graph : Subgroup G where
  carrier := {g | g.e = (g.d.2, 0)}
  one_mem' := rfl
  mul_mem' := by
    intro x y hx hy
    change x.e = (x.d.2, 0) at hx
    change y.e = (y.d.2, 0) at hy
    change x.e + y.e = (x.d.2 + y.d.2, 0)
    rw [hx, hy]
    exact Prod.ext rfl (zero_add _)
  inv_mem' := by
    intro x hx
    change x.e = (x.d.2, 0) at hx
    change -x.e = (-x.d.2, 0)
    rw [hx]
    exact Prod.ext rfl neg_zero

private theorem closed_graph : IsClosed (graph : Set G) := by
  have he : (graph : Set G) = {g : G | weak g.e = weak (g.d.2, 0)} := by
    ext g
    exact ⟨fun h ↦ congrArg weak h, fun h ↦ separates (congrFun h)⟩
  rw [he]
  exact isClosed_eq cont_e
    ((show Continuous (fun d : D ↦ weak (d.2, 0)) from continuous_of_discreteTopology).comp cont_d)

private theorem super_graph : IsSuperNormalSubgroup graph := by
  intro g
  let c : G := ⟨(g.e.2, g.d.2 - g.e.1), (0, g.e.2), 0⟩
  refine ⟨g * c⁻¹, ?_, c, ?_, (inv_mul_cancel_right g c).symm⟩
  · change g.e + -c.e = (g.d.2 + -c.d.2, 0)
    apply Prod.ext
    · change g.e.1 + -(0 : V) = g.d.2 + -(g.d.2 - g.e.1)
      abel
    · exact add_neg_cancel _
  · intro x hx
    change x.e = (x.d.2, 0) at hx
    have he : pair c.d x.e = pair x.d c.e := by
      rw [hx]
      simp [pair, c, dot_zero, dot_comm g.e.2]
    rw [mul_mk, mul_mk, he, add_comm c.d, add_comm c.e, add_comm c.z]

private def erase : graph →* G where
  toFun g := ⟨(g.val.d.1, 0), g.val.e, g.val.z⟩
  map_one' := rfl
  map_mul' g h := by
    have he : h.val.e = (h.val.d.2, 0) := h.property
    change G.mk ((g.val * h.val).d.1, 0) (g.val * h.val).e (g.val * h.val).z =
      G.mk (g.val.d.1, 0) g.val.e g.val.z * G.mk (h.val.d.1, 0) h.val.e h.val.z
    simp [mul_mk, he, pair, dot_zero, Prod.mk_add_mk]

private theorem erase_cont : Continuous erase := by
  have hc : Continuous (fun x : graph ↦ x.val) := continuous_subtypeVal
  have h := (show Continuous (fun d : D ↦ (d.1, (0 : V))) from
    continuous_of_discreteTopology).comp (cont_d.comp hc)
  have ht := h.prodMk ((cont_e.comp hc).prodMk (cont_z.comp hc))
  exact emb.continuous_iff.mpr ht

private theorem erase_inj : Injective erase := by
  intro x y h
  have hd : x.val.d.1 = y.val.d.1 := congrArg (fun g ↦ g.d.1) h
  have he := congrArg G.e h
  have hz := congrArg G.z h
  change x.val.e = y.val.e at he
  change x.val.z = y.val.z at hz
  have h₂ : x.val.d.2 = y.val.d.2 := by
    rw [show x.val.e = (x.val.d.2, 0) from x.property,
      show y.val.e = (y.val.d.2, 0) from y.property] at he
    exact (Prod.mk.inj he).1
  exact Subtype.ext (G.mk.injEq .. |>.mpr ⟨Prod.ext hd h₂, he, hz⟩)

private theorem graph_nonminimal : ¬ IsMinimalGroup graph := by
  intro h
  have he := Solutions.TbeOp0322.isEmbedding_of_minimal h erase erase_cont erase_inj
  let seq (n : ℕ) : graph := ⟨⟨(0, spike n), (spike n, 0), 0⟩, rfl⟩
  have ht : Tendsto seq cofinite (𝓝 1) := by
    apply he.tendsto_nhds_iff.mpr
    rw [map_one]
    exact tendsto_left
  have hc : Continuous (fun x : graph ↦ x.val) := continuous_subtypeVal
  have hd : Tendsto (fun n ↦ (seq n).val.d) cofinite (𝓝 0) :=
    (cont_d.comp hc).continuousAt.tendsto.comp ht
  obtain ⟨n, hn⟩ := (hd.eventually ((isOpen_discrete ({0} : Set D)).mem_nhds
    (mem_singleton _))).exists
  have hz : spike n = 0 := congrArg Prod.snd (show (seq n).val.d = 0 from hn)
  have : (1 : B) = 0 := by simpa [spike] using DFunLike.congr_fun hz n
  exact one_ne_zero this

/-- TBE-OP-2862 fails for the graph subgroup of the weak-column group. -/
public theorem op2862 : ¬ ClosedSuperNormalSubgroupOfMinimalGroupIsMinimal := by
  intro h
  exact graph_nonminimal (h G graph minimal closed_graph super_graph)

end TopologyByExample.OpenProblems.Resolved.WeakPair
