/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Bounds.Agreement
public import TopologyByExample.Forcing.Proper.ChainCondition
public import TopologyByExample.Forcing.ProperIteration.Lift
public import TopologyByExample.Forcing.TreePoset.Iso

/-!
# A graph between horizontal lifts

Read the graph of the isomorphism on the names which are available
on both sides. The graph makes sense even at a cut outside the two
models. At these cuts we use its inclusions into larger graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePairing

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q : ForcingPoset V}
  {E K N : ZFSet.{u}}
  {a b c g h p u x y θ τ σ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CaptureStages CaptureIteration ProperIteration

open NoNewReals (names mem_names)

variable {P Q : ForcingPoset M.carrier}

/-- Images of pairs of names at one cut. -/
def graph (P : ForcingPoset M.carrier) (K N h : ZFSet.{u}) (G : Set ZFSet.{u}) :=
  ZFSet.pairSep (fun x y ↦ ∃ τ ∈ names P K, ∃ σ ∈ names P N, ZFSet.pair τ σ ∈ h ∧
    x = val G τ ∧ y = val G σ) (genericSubmodel P K G) (genericSubmodel P N G)

/-- These pairs are available in the extension. -/
theorem graph_mem (hg : IsGeneric P G) (hk : K ∈ M.carrier) (hn : N ∈ M.carrier)
    (hh : h ∈ M.carrier) : graph P K N h G ∈ (M.extend P hg).carrier := by
  have hs : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hx := hs (name_set P hk)
  have hy := hs (name_set P hn)
  have hu := hs hh
  obtain ⟨E, he, hv⟩ := CSIter.valuation_graph (M := (M.extend P hg).carrier)
    (genericSet_mem_genericExtension P hg.toIsFilter)
    (fun _ ↦ mem_genericSet hg.subset) (union_mem hx hy)
  refine pairSep_mem ?_ (genericSubmodel_mem P hk hg) (genericSubmodel_mem P hn hg)
  have hd : Definable2 (M.extend P hg).carrier (fun x y ↦
      ∃ τ ∈ names P K, ∃ σ ∈ names P N, ZFSet.pair τ σ ∈ h ∧
        ZFSet.pair τ x ∈ E ∧ ZFSet.pair σ y ∈ E) := by zfdef
  refine hd.of_iff fun ρ _ ↦ ?_
  exact exists_congr fun τ ↦ and_congr_right fun ht ↦ exists_congr fun σ ↦
    and_congr_right fun hu' ↦
    and_congr_right fun _ ↦ and_congr (hv _ (ZFSet.mem_union.mpr (.inl ht)) _)
      (hv _ (ZFSet.mem_union.mpr (.inr hu')) _)

/-- A pair of lifts is in the graph exactly when names for them correspond. -/
theorem mem_graph (hg : IsGeneric P G) :
    ZFSet.pair x y ∈ graph P K N h G ↔
      ∃ τ ∈ names P K, ∃ σ ∈ names P N, ZFSet.pair τ σ ∈ h ∧ x = val G τ ∧ y = val G σ := by
  rw [graph, pair_mem_pairSep]
  refine ⟨fun h ↦ h.2.2, fun h ↦ ⟨?_, ?_, h⟩⟩
  · obtain ⟨_, ht, _, _, _, he, _⟩ := h
    exact (mem_genericSubmodel_iff _ hg.one_mem).mpr
      ⟨_, (mem_names.mp ht).1, (mem_names.mp ht).2, he.symm⟩
  obtain ⟨_, _, _, ht, _, _, he⟩ := h
  exact (mem_genericSubmodel_iff _ hg.one_mem).mpr
    ⟨_, (mem_names.mp ht).1, (mem_names.mp ht).2, he.symm⟩

/-- The graphs increase with the cut. -/
theorem graph_sub (c : Cut P Q) (hg : IsGeneric Q G) (K N h : ZFSet.{u}) :
    graph P K N h (part P G) ⊆ graph Q K N h G := by
  intro p hp
  obtain ⟨x, hx, y, hy, rfl, τ, ht, σ, hs, hu, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hp
  obtain ⟨hτ, hv⟩ := CaptureStages.lift (G := G) c (mem_names.mp ht).2
  obtain ⟨hσ, hw⟩ := CaptureStages.lift (G := G) c (mem_names.mp hs).2
  exact (mem_graph hg).mpr ⟨_, mem_names.mpr ⟨(mem_names.mp ht).1, hτ⟩,
    _, mem_names.mpr ⟨(mem_names.mp hs).1, hσ⟩, hu, hv, hw⟩

/-- A subgraph of an isomorphism has the same values wherever defined. -/
theorem apply_sub (H₀ : IsoPair V θ K N h) (hs : g ⊆ h)
    (hx : ZFSet.pair x y ∈ g) : apply g x = apply h x := by
  have hf : IsFunction g :=
    ⟨fun _ hu ↦ (isFunction_of_isFunc H₀.iso.1.1.1).1 _ (hs hu),
      fun _ _ _ hu hv ↦ (isFunction_of_isFunc H₀.iso.1.1.1).2 _ _ _ (hs hu) (hs hv)⟩
  rw [apply_eq_of_mem hf hx, apply_eq_of_mem (isFunction_of_isFunc H₀.iso.1.1.1) (hs hx)]

/-- Agreement of the two generic traces gives an isomorphism on the lifts. -/
theorem iso_graph (hg : IsGeneric P G) (hc : HasCCC M.carrier P)
    (H₀ : IsoPair M.carrier θ K N h) (hk : Knows P θ K) (hn : Knows P θ N)
    (hp : apply h P.P = P.P) (hl : apply h P.le = P.le)
    (he : ∀ p ∈ P.P, p ∈ K → (p ∈ G ↔ apply h p ∈ G)) :
    IsoPair (M.extend P hg).carrier θ (genericSubmodel P K G) (genericSubmodel P N G)
      (graph P K N h G) := by
  obtain ⟨hm, hv⟩ := genericSubmodel_iso_eq_and_mem M P H₀.mem H₀.regular H₀.omega
    hk.pow H₀.left H₀.right H₀.iso hk.points hk.order hp hl
    (HasCCC.isNGenericIn hc hk.toModel hk.points hk.order P.one_mem_P)
    (HasCCC.isNGenericIn hc hn.toModel hn.points hn.order P.one_mem_P) hg hg.one_mem he
  have h₁ := hk.lift hc hg
  have h₂ := hn.lift hc hg
  let g := graph P K N h G
  have hpair {x y} : ZFSet.pair x y ∈ g ↔
      ∃ τ ∈ K, IsName P.P τ ∧ x = val G τ ∧ y = val G (apply h τ) := by
    rw [mem_graph hg]
    constructor
    · rintro ⟨τ, ht, σ, -, hh, rfl, rfl⟩
      exact ⟨_, (mem_names.mp ht).1, (mem_names.mp ht).2, rfl,
        congrArg _ (H₀.pair_mem_iff.mp hh).2.symm⟩
    rintro ⟨τ, ht, hv', rfl, rfl⟩
    exact ⟨_, mem_names.mpr ⟨ht, hv'⟩, _, mem_names.mpr ⟨H₀.image ht, hm _ ht hv'⟩,
      H₀.pair_mem ht, rfl, rfl⟩
  have hf : ZFSet.IsFunc (genericSubmodel P K G) (genericSubmodel P N G) g := by
    refine ⟨?_, fun x hx ↦ ?_⟩
    · intro p hp'
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp'
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    obtain ⟨τ, ht, hu, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hx
    refine ⟨_, hpair.mpr ⟨_, ht, hu, rfl, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨σ, hs, hw, eq, rfl⟩ := hpair.mp hy
    exact (hv _ hs _ ht hw hu).1.mp eq.symm
  have ha (τ) (ht : τ ∈ K) (hu : IsName P.P τ) : apply g (val G τ) = val G (apply h τ) :=
    apply_eq_of_mem (isFunction_of_isFunc hf) (hpair.mpr ⟨_, ht, hu, rfl, rfl⟩)
  refine ⟨h₁.mem, h₁.regular, h₁.large, h₁.elem, h₂.elem, graph_mem hg H₀.left.1 H₀.right.1
    H₀.map_mem, ⟨⟨hf, ?_⟩, hf, ?_⟩, ?_⟩
  · intro x _ x' _ y _ h₁' h₂'
    obtain ⟨τ, ht, hu, rfl, rfl⟩ := hpair.mp h₁'
    obtain ⟨σ, hs, hw, rfl, eq⟩ := hpair.mp h₂'
    exact (hv _ ht _ hs hu hw).1.mpr eq
  · intro y hy
    obtain ⟨σ, hs, hw, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hy
    obtain ⟨τ, ht, rfl⟩ := H₀.preimage hs
    have hu := (H₀.isName_iff hk.points hp ht).mpr hw
    exact ⟨_, (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨_, ht, hu, rfl⟩,
      hpair.mpr ⟨_, ht, hu, rfl, rfl⟩⟩
  intro x hx y hy
  obtain ⟨τ, ht, hu, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hx
  obtain ⟨σ, hs, hw, rfl⟩ := (mem_genericSubmodel_iff _ hg.one_mem).mp hy
  rw [ha _ ht hu, ha _ hs hw]
  exact (hv _ ht _ hs hu hw).2

end TopologyByExample.Forcing.CapturePairing
