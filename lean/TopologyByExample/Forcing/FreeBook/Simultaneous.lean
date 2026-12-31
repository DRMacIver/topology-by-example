/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Flip

/-!
# Changing bits outside finitely many elementary submodels

At a coordinate belonging to some of the submodels, choose one with largest height among
them. Agreement on the conditions it sees at this coordinate then includes all the conditions
seen at this coordinate by the other submodels. Off the union, a single submodel suffices to
get opposite bits. This allows the old successor argument to be used unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book

variable {M : CTM.{u}} {B : Book M} {S : Set ZFSet.{u}} {A α β r p : ZFSet.{u}}
  {G H : Set ZFSet.{u}}

/-- A finite nonempty family of submodels containing the presentation data. -/
structure Family (B : Book M) (A : ZFSet.{u}) (S : Set ZFSet.{u}) : Prop where
  /-- There are finitely many models. -/
  finite : S.Finite
  /-- There is a model to use even at coordinates outside the union. -/
  inhabited : S.Nonempty
  /-- Each member is a submodel of the iteration. -/
  models : ∀ K ∈ S, ∃ θ, B.Submodel A θ K

private theorem Family.choose (h : Family B A S) (β : ZFSet.{u}) :
    ∃ K ∈ S, ∀ L ∈ S, β ∈ L → β ∈ K ∧ L ∩ aleph1In M.carrier ⊆ K ∩ aleph1In M.carrier := by
  let T := {K ∈ S | β ∈ K}
  by_cases ht : T.Nonempty
  · obtain ⟨K, ⟨hk, hb⟩, hmax⟩ := Set.exists_max_image T
      (fun K ↦ ZFSet.rank (K ∩ aleph1In M.carrier)) (h.finite.sep _) ht
    obtain ⟨_, k⟩ := h.models K hk
    refine ⟨K, hk, fun L hl hb' ↦ ⟨hb, ?_⟩⟩
    obtain ⟨_, l⟩ := h.models L hl
    exact (k.inter_aleph1_isOrdinal.1.notMem_iff_subset l.inter_aleph1_isOrdinal.1).mp
      fun h ↦ (hmax L ⟨hl, hb'⟩).not_gt (ZFSet.rank_lt_of_mem h)
  obtain ⟨K, hk⟩ := h.inhabited
  exact ⟨K, hk, fun L hl hb ↦ (ht ⟨L, hl, hb⟩).elim⟩

private def Together (B : Book M) (S : Set ZFSet.{u}) (r α : ZFSet.{u})
    (G H : Set ZFSet.{u}) : Prop :=
  ∀ β ∈ α, (∀ K ∈ S, β ∈ K → ∀ i ∈ K ∩ aleph1In M.carrier,
      i ∈ B.coord G β ↔ i ∈ B.coord H β) ∧
    ((∀ K ∈ S, β ∉ K) → β ∉ dom r → ¬ (B.StageBit G β ↔ B.StageBit H β))

private theorem of_res (hα : B.Index α) (hβ : B.Index β) (hs : β ⊆ α)
    (hg : IsGeneric (B.poset hα) G) (hh : IsGeneric (B.poset hα) H)
    (h : Together B S r β (B.res G β) (B.res H β)) : Together B S r β G H := by
  intro δ hδ
  have hi := B.index_of_mem hβ hδ
  have ht := B.subset_of_mem hβ hδ
  have he := h _ hδ
  unfold StageBit at he
  rw [coord_res hα hβ hs hg hδ, coord_res hα hβ hs hh hδ, res_res hβ hi ht, res_res hβ hi ht]
    at he
  exact he

private theorem Family.coupling (hS : Family B A S) (h : B.HasPresentations A)
    (ha : B.Aligned A r) (good : ∀ β ∈ aleph2In M.carrier, B.Good β) :
    B.Coupling ∅ (Together B S r) (fun α p q ↦ p = ∅ ∨ q = ∅ ∨ p = q ∧ p = restrict r α) where
  single _ _ _ _ := ⟨.inr (.inl rfl), .inl rfl⟩
  narrow := by
    obtain ⟨K, hk⟩ := hS.inhabited
    obtain ⟨_, k⟩ := hS.models K hk
    exact (h.coupling k ha good ∅).narrow
  step β hβ _ G H hg hh ht p hp q hq he hpg hqh := by
    obtain ⟨K, hk, hmax⟩ := hS.choose β
    obtain ⟨_, k⟩ := hS.models K hk
    have ht' : B.Flips K β r β G H := fun δ hδ ↦ ⟨(ht _ hδ).1 K hk,
      fun hs ↦ (ZFSet.mem_irrefl _ (hs hδ)).elim⟩
    obtain ⟨L, R, hl, hr, el, er, hpl, hqr, t⟩ := (h.coupling k ha good β).step β hβ
      (fun _ h ↦ h) G H hg hh ht' p hp q hq he hpg hqh
    refine ⟨L, R, hl, hr, el, er, hpl, hqr, fun δ hδ ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
    · obtain ⟨h1, h2⟩ := t _ (ZFSet.mem_insert _ _)
      refine ⟨fun N hn hb i hi ↦ ?_, fun h ↦ h2 (fun _ h ↦ h) (h K hk)⟩
      obtain ⟨hb', hs⟩ := hmax _ hn hb
      exact h1 hb' i (hs hi)
    exact of_res (B.index_succ hβ) (B.index_lt hβ) (subset_insert_self β)
      hl hr (by rwa [el, er]) _ hδ
  limit _ hα _ hlim _ _ hg hh ht β hβ := by
    obtain ⟨δ, hδ, hs, h⟩ := ht _ (hlim _ hβ)
    exact of_res hα (B.index_of_mem hα hδ) (B.subset_of_mem hα hδ) hg hh h _
      (hs (ZFSet.mem_insert _ _))

/-- Through any given condition there are two generic filters agreeing on the conditions of
every submodel of the family, with all but finitely many bits opposite off their union. -/
theorem Family.flip (hS : Family B A S) (h : B.HasPresentations A)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β)
    (hp : p ∈ fsDomain M.carrier (aleph2In M.carrier)) :
    ∃ G H, IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) H ∧
      p ∈ G ∧ p ∈ H ∧ (∀ K ∈ S, ∀ q ∈ K, q ∈ G ↔ q ∈ H) ∧
      ∃ D : Set ZFSet.{u}, D.Finite ∧ ∀ β ∈ aleph2In M.carrier,
        (∀ K ∈ S, β ∉ K) → β ∉ D → ¬ (B.StageBit G β ↔ B.StageBit H β) := by
  obtain ⟨r, hr, hle, ha⟩ := h.align B.index_top hp
  have h0 : B.Index ∅ := B.index_lt (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  obtain ⟨L, hl, hm⟩ := exists_generic M (B.poset h0)
    (restrict_mem_domain B.index_top h0 (ZFSet.empty_subset _) hr)
  obtain ⟨G, H, hg, hh, -, -, hm1, hm2, t⟩ := (hS.coupling h ha good).extend
    B.index_top h0 (ZFSet.empty_subset _) (ZFSet.empty_subset _) hl hl
    (fun _ he ↦ (ZFSet.notMem_empty _ he).elim) hr hr
    (.inr (.inr ⟨rfl, (restrict_eq_self_of_mem_fsDomain aleph2In_mem hr).symm⟩)) hm hm
  refine ⟨G, H, hg, hh, hg.upward hm1 hp hle, hh.upward hm2 hp hle, fun K hk q hq ↦ ?_,
    {x | x ∈ dom r}, IsFiniteIn.finite ((mem_fsDomain aleph2In_mem).mp hr).2.2.2,
    fun _ hβ ↦ (t _ hβ).2⟩
  obtain ⟨_, k⟩ := hS.models _ hk
  exact ⟨k.transfer B.index_top hg hh (fun _ hβ h i hi ↦ ((t _ hβ).1 _ hk h i hi).mp) _ hq,
    k.transfer B.index_top hh hg (fun _ hβ h i hi ↦ ((t _ hβ).1 _ hk h i hi).mpr) _ hq⟩

end TopologyByExample.Forcing.FreeBook
