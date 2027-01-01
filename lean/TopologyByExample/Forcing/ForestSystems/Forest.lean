/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.SouslinThin
public import TopologyByExample.Forcing.TreePoset.Nodes
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The forest of side nodes

Tag each side node with its ground-model Souslin tree and order comparable nodes within that tree.
Every chain lies in one component. Each component has a point outside any given countable set
which is incomparable with all points in a prescribed finite subset of the forest.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel TreePoset PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T S A x y c d : ZFSet.{u}}

/-- The disjoint union of the side nodes of the ground-model Souslin trees. -/
noncomputable def forestNodes (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun T x ↦ x ∈ T ∧ ∃ n ∈ ZFSet.omega, ZFSet.pair n (zfNat 1) ∈ x)
    (trees V) (binPairs V)

/-- The order of side nodes in the same component. -/
noncomputable def forestOrder (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep NodeLe (forestNodes V) (forestNodes V)

theorem pair_mem_forestNodes :
    ZFSet.pair T x ∈ forestNodes V ↔ T ∈ trees V ∧ x ∈ sideNodes T := by
  rw [forestNodes, pair_mem_pairSep, sideNodes, ZFSet.mem_sep]
  exact ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦
    ⟨h.1, (pair_mem_pairSep.mp ((pair_mem_nodes (V := V)).mpr ⟨h.1, h.2.1⟩)).2.1, h.2⟩⟩

/-- Every forest node is a tagged side node. -/
theorem mem_forestNodes :
    c ∈ forestNodes V ↔ ∃ T ∈ trees V, ∃ x ∈ sideNodes T, c = ZFSet.pair T x := by
  constructor
  · intro hc
    obtain ⟨T, -, x, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hc
    exact ⟨_, (pair_mem_forestNodes.mp hc).1, _, (pair_mem_forestNodes.mp hc).2, rfl⟩
  · rintro ⟨T, hT, x, hx, rfl⟩
    exact pair_mem_forestNodes.mpr ⟨hT, hx⟩

theorem forestNodes_subset : forestNodes V ⊆ nodes V := by
  intro c hc
  obtain ⟨T, hT, x, hx, rfl⟩ := mem_forestNodes.mp hc
  exact pair_mem_nodes.mpr ⟨hT, sideNodes_subset hx⟩

theorem forestNodes_mem : forestNodes V ∈ V := by
  unfold forestNodes
  have hω : ZFSet.omega ∈ V := omega_mem
  have h1 : zfNat.{u} 1 ∈ V := zfNat_mem 1
  exact pairSep_mem (by zfdef) trees_mem binPairs_mem

theorem forestOrder_mem : forestOrder V ∈ V :=
  pairSep_mem (pureDelta0_nodeLe 0 1).toDefinablePred forestNodes_mem forestNodes_mem

theorem mem_forestOrder :
    ZFSet.pair c d ∈ forestOrder V ↔ c ∈ forestNodes V ∧ d ∈ forestNodes V ∧ NodeLe c d :=
  pair_mem_pairSep

/-- Untag the nodes of the component belonging to `T`. -/
noncomputable def forestSection (T A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ZFSet.pair T x ∈ A) (sideNodes T)

theorem forestSection_mem (hT : T ∈ V) (hA : A ∈ V) : forestSection T A ∈ V :=
  sep_mem_of_definable (by zfdef) (sideNodes_mem hT)

theorem mem_forestSection :
    x ∈ forestSection T A ↔ x ∈ sideNodes T ∧ ZFSet.pair T x ∈ A :=
  ZFSet.mem_sep

private theorem injection_of_definable {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V)
    {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 V P)
    (htotal : ∀ a ∈ A, ∃ b ∈ B, P a b ∧ ∀ b' ∈ B, P a b' → b' = b)
    (hinj : ∀ a ∈ A, ∀ a' ∈ A, ∀ b ∈ B, P a b → P a' b → a = a') :
    HasInjectionIn V A B := by
  refine ⟨ZFSet.pairSep P A B, pairSep_mem hP hA hB, ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩,
    fun a ha a' ha' b hb h₁ h₂ ↦ hinj a ha a' ha' b hb (pair_mem_pairSep.mp h₁).2.2
      (pair_mem_pairSep.mp h₂).2.2⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨b, hb, h, huniq⟩ := htotal a ha
    exact ⟨b, pair_mem_pairSep.mpr ⟨ha, hb, h⟩, fun b' hb' ↦
      huniq b' (pair_mem_pairSep.mp hb').2.1 (pair_mem_pairSep.mp hb').2.2⟩

theorem isCountableIn_forestSection (hT : T ∈ V) (hA : A ∈ V) (hc : IsCountableIn V A) :
    IsCountableIn V (forestSection T A) := by
  have hB := forestSection_mem hT hA
  refine hasInjectionIn_trans hB hA omega_mem ?_ hc
  refine injection_of_definable hB hA (P := fun x c ↦ c = ZFSet.pair T x) (by zfdef)
    (fun x hx ↦ ⟨_, (mem_forestSection.mp hx).2, rfl, fun _ _ h ↦ h⟩) ?_
  exact fun _ _ _ _ _ _ h₁ h₂ ↦ (ZFSet.pair_inj.mp (h₁.symm.trans h₂)).2

/-- Countability of one component is unchanged by removing the common tag. -/
theorem isCountableIn_of_forestSection (hT : T ∈ V) (hA : A ∈ V)
    (hcomponent : ∀ c ∈ A, ∃ x ∈ sideNodes T, c = ZFSet.pair T x)
    (hc : IsCountableIn V (forestSection T A)) : IsCountableIn V A := by
  have hB := forestSection_mem hT hA
  refine hasInjectionIn_trans hA hB omega_mem ?_ hc
  refine injection_of_definable hA hB (P := fun c x ↦ c = ZFSet.pair T x) (by zfdef) ?_
    (fun _ _ _ _ _ _ h₁ h₂ ↦ h₁.trans h₂.symm)
  intro c hc
  obtain ⟨x, hx, rfl⟩ := hcomponent c hc
  exact ⟨x, mem_forestSection.mpr ⟨hx, hc⟩, rfl, fun y _ h ↦ (ZFSet.pair_inj.mp h).2.symm⟩

/-- A chain and the predecessors of a node stay in a single component. -/
theorem isThinTree_forest : IsThinTree V (forestNodes V) (forestOrder V) where
  mem := forestNodes_mem
  rel_mem := forestOrder_mem
  refl c hc := by
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_forestNodes.mp hc
    exact mem_forestOrder.mpr ⟨hc, hc, nodeLe_pair.mpr ⟨rfl, fun _ h ↦ h⟩⟩
  trans _ hc _ _ _ he hcd hde := mem_forestOrder.mpr ⟨hc, he,
    (mem_forestOrder.mp hcd).2.2.trans (mem_forestOrder.mp hde).2.2⟩
  tree c hc d hd e he hce hde := by
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_forestNodes.mp hc
    obtain ⟨S, hS, y, hy, rfl⟩ := mem_forestNodes.mp hd
    obtain ⟨U, hU, z, hz, rfl⟩ := mem_forestNodes.mp he
    obtain ⟨rfl, hxz⟩ := nodeLe_pair.mp (mem_forestOrder.mp hce).2.2
    obtain ⟨rfl, hyz⟩ := nodeLe_pair.mp (mem_forestOrder.mp hde).2.2
    obtain ⟨hU₁, hU₂⟩ := mem_trees.mp hU
    have ht := (isRoomy_sideNodes hU₁ hU₂).toIsThinTree
    exact (ht.tree x hx y hy z hz (pair_mem_inclusionOn.mpr ⟨hx, hz, hxz⟩)
      (pair_mem_inclusionOn.mpr ⟨hy, hz, hyz⟩)).imp
      (fun h ↦ mem_forestOrder.mpr
        ⟨hc, hd, nodeLe_pair.mpr ⟨rfl, (pair_mem_inclusionOn.mp h).2.2⟩⟩)
      (fun h ↦ mem_forestOrder.mpr
        ⟨hd, hc, nodeLe_pair.mpr ⟨rfl, (pair_mem_inclusionOn.mp h).2.2⟩⟩)
  below c hc := by
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_forestNodes.mp hc
    obtain ⟨hTV, hTS⟩ := mem_trees.mp hT
    let A := ZFSet.sep (fun d ↦ ZFSet.pair d (ZFSet.pair T x) ∈ forestOrder V) (forestNodes V)
    have hR : forestOrder V ∈ V := forestOrder_mem
    have hxV := TransitiveModel.trans (sideNodes_mem hTV) hx
    have hA : A ∈ V := sep_mem_of_definable (by zfdef) forestNodes_mem
    refine isCountableIn_of_forestSection hTV hA ?_ ?_
    · intro d hd
      obtain ⟨S, -, y, hy, rfl⟩ := mem_forestNodes.mp (ZFSet.mem_sep.mp hd).1
      obtain ⟨rfl, -⟩ := nodeLe_pair.mp (mem_forestOrder.mp (ZFSet.mem_sep.mp hd).2).2.2
      exact ⟨y, hy, rfl⟩
    have hS := sideNodes_mem hTV
    have hI := inclusionOn_mem hS
    refine isCountableIn_of_subset (forestSection_mem hTV hA)
      (sep_mem_of_definable (by zfdef) hS) ?_ ((isRoomy_sideNodes hTV hTS).below x hx)
    intro y hy
    obtain ⟨hy, hyA⟩ := mem_forestSection.mp hy
    exact ZFSet.mem_sep.mpr ⟨hy, pair_mem_inclusionOn.mpr
      ⟨hy, hx, (nodeLe_pair.mp (mem_forestOrder.mp (ZFSet.mem_sep.mp hyA).2).2.2).2⟩⟩
  chain A hA hsub hchain := by
    by_cases hn : A = ∅
    · subst A
      exact isCountableIn_empty
    have hn' : ∃ c, c ∈ A := by
      by_contra! h
      exact hn ((ZFSet.eq_empty _).mpr h)
    obtain ⟨c, hc⟩ := hn'
    obtain ⟨T, hT, x, -, rfl⟩ := mem_forestNodes.mp (hsub hc)
    obtain ⟨hTV, hTS⟩ := mem_trees.mp hT
    refine isCountableIn_of_forestSection hTV hA ?_ ?_
    · intro d hd
      obtain ⟨S, -, y, hy, rfl⟩ := mem_forestNodes.mp (hsub hd)
      have he : T = S := (hchain _ hc _ hd).elim
        (fun h ↦ (nodeLe_pair.mp (mem_forestOrder.mp h).2.2).1)
        (fun h ↦ (nodeLe_pair.mp (mem_forestOrder.mp h).2.2).1.symm)
      subst S
      exact ⟨y, hy, rfl⟩
    refine (isRoomy_sideNodes hTV hTS).chain _ (forestSection_mem hTV hA) ZFSet.sep_subset ?_
    intro y hy z hz
    obtain ⟨hy, hyA⟩ := mem_forestSection.mp hy
    obtain ⟨hz, hzA⟩ := mem_forestSection.mp hz
    exact (hchain _ hyA _ hzA).imp
      (fun h ↦ pair_mem_inclusionOn.mpr ⟨hy, hz, (nodeLe_pair.mp (mem_forestOrder.mp h).2.2).2⟩)
      (fun h ↦ pair_mem_inclusionOn.mpr ⟨hz, hy, (nodeLe_pair.mp (mem_forestOrder.mp h).2.2).2⟩)

/-- Any specified component has an element outside a countable set and incomparable with a
prescribed finite set of points of the forest. -/
theorem isRoomy_forestComponent (hT : T ∈ trees V) {Q : ZFSet.{u}}
    (hQ : Q ∈ V) (hc : IsCountableIn V Q) {F : Set ZFSet.{u}} (hF : F.Finite)
    (hsub : ∀ c ∈ F, c ∈ forestNodes V) :
    ∃ x ∈ sideNodes T, ZFSet.pair T x ∉ Q ∧ ∀ c ∈ F,
      ZFSet.pair (ZFSet.pair T x) c ∉ forestOrder V ∧
        ZFSet.pair c (ZFSet.pair T x) ∉ forestOrder V := by
  obtain ⟨hTV, hTS⟩ := mem_trees.mp hT
  let E : Set ZFSet.{u} := {x | ZFSet.pair T x ∈ F}
  have hinj : Function.Injective (ZFSet.pair T) := fun _ _ h ↦ (ZFSet.pair_inj.mp h).2
  have hE : E.Finite := hF.preimage hinj.injOn
  obtain ⟨x, hx, hout, hfree⟩ := (isRoomy_sideNodes hTV hTS).room _ (forestSection_mem hTV hQ)
    (isCountableIn_forestSection hTV hQ hc) E hE
    fun x hx ↦ (pair_mem_forestNodes.mp (hsub _ hx)).2
  refine ⟨x, hx, fun h ↦ hout (mem_forestSection.mpr ⟨hx, h⟩), fun c hc ↦ ?_⟩
  obtain ⟨S, hS, y, hy, rfl⟩ := mem_forestNodes.mp (hsub c hc)
  constructor <;> intro hc'
  · obtain ⟨rfl, hxy⟩ := nodeLe_pair.mp (mem_forestOrder.mp hc').2.2
    exact (hfree y hc).1 (pair_mem_inclusionOn.mpr ⟨hx, hy, hxy⟩)
  · obtain ⟨rfl, hyx⟩ := nodeLe_pair.mp (mem_forestOrder.mp hc').2.2
    exact (hfree y hc).2 (pair_mem_inclusionOn.mpr ⟨hy, hx, hyx⟩)

assert_standard_axioms isThinTree_forest
assert_standard_axioms isRoomy_forestComponent

end TopologyByExample.Forcing.CompactLSpaces
