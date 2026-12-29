/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Blocks.Skeleton
public import TopologyByExample.Theorems.CWFixedPoints.Graph.Reach
public import TopologyByExample.Theorems.CWFixedPoints.Blocks.GapFrontier

/-!
# How a cell meets an exposed subinterval of an edge

Off a closed set already covered by other cells, a subinterval of an
edge is relatively open in the graph together with that set. Thus every
nonconstant attaching map meeting the exposed subinterval gives a
nonconstant lifted path there.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Skeleton

variable {X S : Type} [TopologicalSpace X] [T2Space X] [TopologicalSpace S]
  (G : Skeleton X) (e : G.E)

theorem closed_remove {U : Set ℝ} (ho : IsOpen U) (hs : U ⊆ Ioo (0 : ℝ) 1) :
    IsClosed (G.space \ G.edge e '' U) := by
  classical
  let F (a : G.E) := if a = e then I \ U else (I : Set ℝ)
  have he : G.space \ G.edge e '' U = G.points ∪ ⋃ a, G.edge a '' F a := by
    ext x
    constructor
    · rintro ⟨h, hn⟩
      rcases h with h | h
      · exact Or.inl h
      obtain ⟨a, t, ht, rfl⟩ := mem_iUnion.mp h
      refine Or.inr (mem_iUnion.mpr ⟨a, t, ?_, rfl⟩)
      unfold F
      split
      · rename_i h
        subst a
        exact ⟨ht, fun he ↦ hn (mem_image_of_mem _ he)⟩
      exact ht
    rintro (h | h)
    · refine ⟨G.point h, ?_⟩
      rintro ⟨t, ht, rfl⟩
      exact G.away _ _ (hs ht) h
    obtain ⟨a, t, ht, rfl⟩ := mem_iUnion.mp h
    have hi : t ∈ I := by unfold F at ht; split at ht <;> first | exact ht | exact ht.1
    refine ⟨G.on_edge _ hi, ?_⟩
    rintro ⟨s, hs', he⟩
    obtain ⟨rfl, rfl⟩ := G.unique (hs hs') hi he
    simp only [F, ite_true] at ht
    exact ht.2 hs'
  rw [he]
  refine G.finite.isClosed.union (isClosed_iUnion_of_finite fun a ↦ ?_)
  have h : IsCompact (F a) := by
    unfold F
    split
    · exact isCompact_Icc.diff ho
    exact isCompact_Icc
  exact (h.image (G.edge a).continuous).isClosed

variable {w : C(S, X)} {A : Set X} {U : Set ℝ}

theorem open_lift (ha : IsClosed A) (hw : range w ⊆ G.space ∪ A)
    (ho : IsOpen U) (hs : U ⊆ Ioo (0 : ℝ) 1) (hd : Disjoint U (G.edge e ⁻¹' A)) :
    IsOpen (w ⁻¹' (G.edge e '' U)) := by
  have he : w ⁻¹' (G.edge e '' U) = w ⁻¹' (A ∪ (G.space \ G.edge e '' U))ᶜ := by
    ext x
    constructor
    · intro hx h
      rcases h with h | h
      · obtain ⟨t, ht, he⟩ := hx
        exact disjoint_left.mp hd ht (show G.edge e t ∈ A from he.symm ▸ h)
      exact h.2 hx
    intro hx
    by_contra hn
    rcases hw (mem_range_self x) with h | h
    · exact hx (Or.inr ⟨h, hn⟩)
    exact hx (Or.inl h)
  rw [he]
  exact (ha.union (G.closed_remove e ho hs)).isOpen_compl.preimage w.continuous

theorem runs [PreconnectedSpace S] [LocallyPathConnectedSpace S]
    (ha : IsClosed A) (hw : range w ⊆ G.space ∪ A) (hn : (range w).Nontrivial)
    (ho : IsOpen U) (hs : U ⊆ Ioo (0 : ℝ) 1) (hd : Disjoint U (G.edge e ⁻¹' A))
    (hit : (U ∩ (G.edge e ⁻¹' range w)).Nonempty) : Runs (G.edge e) w U := by
  obtain ⟨t, ht, s, he⟩ := hit
  have hp : w s ∈ G.edge e '' U := ⟨t, ht, he.symm⟩
  let V := (A ∪ (G.space \ G.edge e '' U))ᶜ
  have hv : V ∈ 𝓝 (w s) := by
    apply (ha.union (G.closed_remove e ho hs)).isOpen_compl.mem_nhds
    rintro (h | h)
    · exact disjoint_left.mp hd ht (show G.edge e t ∈ A from he ▸ h)
    exact h.2 hp
  obtain ⟨z, hz, hv⟩ := varying_path hn (mem_range_self s) hv
  have hmem (u : I) : w (z u) ∈ G.edge e '' U := by
    by_contra h
    exact hv u (Or.inr ⟨(hw (mem_range_self _)).resolve_right
      (fun he ↦ hv u (Or.inl he)), h⟩)
  have hr : range (w.comp z) ⊆ range (fun t : Ioo (0 : ℝ) 1 ↦ G.edge e t.val) := by
    rintro _ ⟨u, rfl⟩
    obtain ⟨t, ht, he⟩ := hmem u
    exact ⟨⟨t, hs ht⟩, he⟩
  obtain ⟨b, hb⟩ := lift_embedded (G.embedding e) hr
  let p : C(I, ℝ) := ⟨fun u ↦ (b u).val, by fun_prop⟩
  refine ⟨p, z, fun h ↦ hz ((hb 0).symm.trans ((congrArg (G.edge e) h).trans (hb 1))),
    ?_, fun u ↦ (hb u).symm⟩
  intro u
  obtain ⟨v, hv, he⟩ := hmem u
  change (b u).val ∈ U
  exact G.inj _ (hs hv) (b u).property (he.trans (hb u).symm) ▸ hv

end TopologyByExample.FixedPointIndex.Skeleton
