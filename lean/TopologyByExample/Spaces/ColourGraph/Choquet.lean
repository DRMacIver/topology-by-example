/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Example
public import TopologyByExample.Theorems.PointGames

/-!
# A winning tactic in the strong Choquet game

Choose a supported horizontal cylinder about the marked point and a
closed vertical neighbourhood. Finite plays keep the combined horizontal
prescription consistent. Compactness supplies the final colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- The union of supported prescriptions is good whenever every pair
has a common solution. -/
theorem good_of_compatible {P : ℕ → Pattern Marker Stage}
    (hp : ∀ n, construction.Good univ (P n))
    (hc : ∀ n m, (construction.realize (P n) ∩ construction.realize (P m)).Nonempty) :
    construction.Good univ (⋃ n, P n) := by
  refine ⟨countable_iUnion (fun n ↦ (hp n).countable),?_,?_,?_⟩
  · intro q hq
    obtain ⟨n,hn⟩ := mem_iUnion.mp hq
    exact (hp n).uses q hn
  · intro k b c hb hc'
    obtain ⟨n,hn⟩ := mem_iUnion.mp hb
    obtain ⟨m,hm⟩ := mem_iUnion.mp hc'
    obtain ⟨x,hx,hy⟩ := hc n m
    exact (hx _ hn).symm.trans (hy _ hm)
  intro j hj
  obtain ⟨n,hn⟩ := mem_iUnion.mp hj
  exact (hp n).supported.retain (subset_iUnion _ n) hn

/-- The replies used by the tactic: traces of a supported horizontal prescription and a
closed vertical set. -/
private def reply (V : Set Space) : Prop :=
  ∃ (P : Pattern Marker Stage) (K : Set unitInterval),
    construction.Good univ P ∧ IsClosed K ∧ V = graph.rect (construction.realize P) K

private theorem move (x : Space) (U : Set Space) (hu : U ∈ 𝓝 x) :
    ∃ V ∈ 𝓝 x, V ⊆ U ∧ reply V := by
  obtain ⟨W,hw,ho,hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨H,K,hh,hk,hm,hs⟩ := graph.rectangle ho hx
  obtain ⟨P,hp,hx',hs'⟩ := construction.neighbourhood isLowerSet_univ hh
    (show graph.base x ∈ H from hm.1)
  obtain ⟨T,ht,hc,ht'⟩ := exists_mem_nhds_isClosed_subset
    (hk.mem_nhds (show graph.value x ∈ K from hm.2))
  have hH : @IsOpen Base inferInstance (construction.realize P) :=
    box_open hp.countable hp.uses
  have hb := (hH.preimage graph.continuous_base).mem_nhds
    (show x ∈ graph.base ⁻¹' construction.realize P from hx')
  exact ⟨_,inter_mem hb (graph.continuous_value.continuousAt.preimage_mem_nhds ht),
    fun _ h ↦ hw (hs ⟨hs' h.1,ht' h.2⟩),P,T,hp,hc,rfl⟩

/-- The responder wins the strong Choquet game using only the current
marked neighbourhood. -/
theorem strongly_choquet : StronglyChoquetSpace Space := by
  refine StronglyChoquetSpace.tactic (fun _ _ _ V ↦ reply V) (fun _ ↦ move) ?_
  intro x U hu hant play
  choose V hv hs hr ht using play
  choose P K hp hk he using hr
  have hm {n m : ℕ} (hn : n < m) :
      x m ∈ graph.rect (construction.realize (P n)) (K n) := by
    rw [← he n]
    exact ht n (hant hn (mem_of_mem_nhds (hu m)))
  have hP := good_of_compatible hp (fun n m ↦
    ⟨graph.base (x (max n m + 1)),(hm (Nat.lt_succ_of_le (le_max_left _ _))).1,
      (hm (Nat.lt_succ_of_le (le_max_right _ _))).1⟩)
  have hK (n : ℕ) : (K n).Nonempty := ⟨_,(hm (Nat.lt_succ_self n)).2⟩
  have hmono (n : ℕ) : K (n+1) ⊆ K n := by
    intro t hmem
    obtain ⟨d,hd,hcol⟩ := construction_independent.fill t isLowerSet_univ (hp (n+1))
    let y := projection.symm d
    have hy : graph.value y = t := hcol
    have hy' : y ∈ V (n+1) := by
      rw [he]
      exact ⟨hd,show graph.value y ∈ K (n+1) from hy.symm ▸ hmem⟩
    have hy'' := ht n (hs (n+1) hy')
    rw [he] at hy''
    exact hy ▸ (show graph.value y ∈ K n from hy''.2)
  obtain ⟨t,hmem⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    K hmono hK (hk 0).isCompact hk
  obtain ⟨d,hd,hcol⟩ := construction_independent.fill t isLowerSet_univ hP
  let y := projection.symm d
  have hy : graph.value y = t := hcol
  refine ⟨y,fun n ↦ hs n ?_⟩
  rw [he]
  exact ⟨box_anti (subset_iUnion P n) hd,
    show graph.value y ∈ K n from hy.symm ▸ mem_iInter.mp hmem n⟩

end TopologyByExample.ColourGraph
