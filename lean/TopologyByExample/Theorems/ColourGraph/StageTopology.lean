/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ColourGraph.Prescriptions
public import TopologyByExample.Theorems.PSpaces

/-!
# Countable cylinder topologies on active coordinates

Initial coordinates distinguish points. At any stage the topology
is Hausdorff with a clopen base, and countable intersections of
open sets are open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

variable {I J X : Type}

variable (a : I → X → Bool) (f : J → X → Bool)

/-- The topology of countable prescriptions on initial and active coordinates. -/
@[instance_reducible] def stage (L : Set J) : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ P : Pattern I J, P.Countable ∧ Uses P L ∧
    x ∈ box a f P ∧ box a f P ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨∅,countable_empty,fun _ h ↦ h.elim,fun _ h ↦ h.elim,subset_univ _⟩
  isOpen_inter := by
    intro U V hu hv x hx
    obtain ⟨P,hp,hl,hx',hs⟩ := hu x hx.1
    obtain ⟨Q,hq,hm,hy',ht⟩ := hv x hx.2
    exact ⟨P ∪ Q,hp.union hq,fun q h ↦ h.elim (hl q) (hm q),fun q h ↦ h.elim (hx' q) (hy' q),
      fun _ h ↦ ⟨hs (box_anti subset_union_left h),ht (box_anti subset_union_right h)⟩⟩
  isOpen_sUnion := by
    intro S hs x hx
    obtain ⟨U,hu,hx⟩ := mem_sUnion.mp hx
    obtain ⟨P,hp,hl,hx',ht⟩ := hs U hu x hx
    exact ⟨P,hp,hl,hx',ht.trans (subset_sUnion_of_mem hu)⟩

variable {a f} {L M : Set J} {U : Set X} {x : X}

/-- Find a countable cylinder around a point of an open set. -/
theorem exists_box (ho : IsOpen[stage a f L] U) (hx : x ∈ U) :
    ∃ P : Pattern I J, P.Countable ∧ Uses P L ∧ x ∈ box a f P ∧ box a f P ⊆ U :=
  ho x hx

/-- Countable prescriptions on available coordinates define open sets. -/
theorem box_open {P : Pattern I J} (hp : P.Countable) (hl : Uses P L) :
    IsOpen[stage a f L] (box a f P) :=
  fun _ h ↦ ⟨P,hp,hl,h,Subset.rfl⟩

/-- Activating additional coordinates preserves openness. -/
theorem stage_mono (h : L ⊆ M) (ho : IsOpen[stage a f L] U) : IsOpen[stage a f M] U := by
  intro x hx
  obtain ⟨P,hp,hl,hx',ht⟩ := exists_box ho hx
  exact ⟨P,hp,hl.mono h,hx',ht⟩

/-- Only the values of the active coordinates affect a cylinder. -/
theorem box_congr {g : J → X → Bool} (he : EqOn f g L)
    {P : Pattern I J} (hp : Uses P L) : box a f P = box a g P := by
  have hv (q : (I ⊕ J) × Bool) (hq : q ∈ P) : Sum.elim a f q.1 = Sum.elim a g q.1 := by
    rcases q with ⟨i | j,b⟩
    · rfl
    exact he (hp _ hq)
  ext x
  exact forall_congr' fun q ↦ forall_congr' fun hq ↦ by rw [hv q hq]

/-- The stage topology ignores the values of inactive coordinates. -/
theorem stage_congr (a : I → X → Bool) {g : J → X → Bool} (he : EqOn f g L) :
    stage a f L = stage a g L := by
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor <;> intro ho x hx
  · obtain ⟨P,hp,hl,hx',ht⟩ := exists_box ho hx
    exact ⟨P,hp,hl,box_congr he hl ▸ hx',box_congr he hl ▸ ht⟩
  obtain ⟨P,hp,hl,hx',ht⟩ := exists_box ho hx
  exact ⟨P,hp,hl,box_congr he.symm hl ▸ hx',box_congr he.symm hl ▸ ht⟩

/-- The countable union of countable coordinate sets is still countable. -/
theorem stage_pSpace (a : I → X → Bool) (f : J → X → Bool) (L : Set J) :
    @PSpace X (stage a f L) := by
  let := stage a f L
  refine ⟨fun U hu ↦ ?_⟩
  obtain ⟨V,hv,rfl⟩ := hu.eq_iInter_nat
  intro x hx
  choose P hp hl hX hs using fun n ↦ exists_box (hv n) (mem_iInter.mp hx n)
  refine ⟨⋃ n, P n,countable_iUnion hp,?_,?_,?_⟩
  · intro q hq
    obtain ⟨n,hn⟩ := mem_iUnion.mp hq
    exact hl n q hn
  · intro q hq
    obtain ⟨n,hn⟩ := mem_iUnion.mp hq
    exact hX n q hn
  exact fun _ h ↦ mem_iInter.mpr fun n ↦ hs n (box_anti (subset_iUnion P n) h)

end TopologyByExample.ColourGraph
