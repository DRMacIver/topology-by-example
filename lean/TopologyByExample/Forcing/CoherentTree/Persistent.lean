/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Reduction
public import TopologyByExample.Forcing.Preservation.Chains
public import TopologyByExample.Forcing.TreeCentred.Levels
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# An Aronszajn order to destroy before adding a coherent branch

From a Souslin tree in the extension, take the auxiliary tree of minimal
decisions in the ground and restrict it to one decision per rank. The order
on the ranks has no uncountable antichain, and its chains stay countable
after adding any generic branch.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel SouslinPair PnRows

private theorem countable_of_image {V : Set ZFSet.{u}} [TransitiveModel V]
    {A O X f : ZFSet.{u}} (hf : f ∈ V) (hx : X ∈ V) (hff : ZFSet.IsFunc O X f)
    (hi : ∀ x ∈ O, ∀ y ∈ O, apply f x = apply f y → x = y)
    (hA : A ∈ V) (hs : ∀ x ∈ A, x ∈ O)
    (h : ∀ Y ∈ V, Y ⊆ X → (∀ y ∈ Y, ∃ x ∈ A, apply f x = y) → IsCountableIn V Y) :
    IsCountableIn V A := by
  let Y := ZFSet.sep (fun y ↦ ∃ x ∈ A, apply f x = y) X
  have hy : Y ∈ V := sep_mem_of_definable (by zfdef) hx
  have hc := h Y hy ZFSet.sep_subset fun _ hy ↦ (ZFSet.mem_sep.mp hy).2
  refine countable_of_relation hA hy hc (R := fun x y ↦ apply f x = y) (by zfdef)
    (fun x h ↦ ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff (hs x h), x, h, rfl⟩, rfl⟩)
    fun x hx y hy _ _ h1 h2 ↦ hi _ (hs x hx) _ (hs y hy) (h1.trans h2.symm)

variable {M : CTM.{u}} {T : ZFSet.{u}} {hT : T ∈ M.carrier}
  {ht : IsBinarySouslinTreeIn M.carrier T} {b : Set ZFSet.{u}}

local notation "O" => aleph1In M.carrier

/-- A ground tree with no uncountable antichain which stays Aronszajn after
forcing with the coherent Souslin tree. -/
theorem exists_persistent_order (hc : Coherent T)
    (hb : IsGeneric (souslinTreePoset T hT ht) b)
    (h : ExistsBinarySouslinTreeIn (M.extend _ hb).carrier) :
    ∃ D ∈ M.carrier, IsAronszajnOrder M.carrier O D ∧
      KeepsChainsCountable M.carrier O T (souslinTreePoset T hT ht).le D ∧
      ∀ A ∈ M.carrier, A ⊆ O → ¬ IsCountableIn M.carrier A →
        ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ D := by
  obtain ⟨E, q, R, r, hr⟩ := exists_souslin_reading hc hb h
  have ho := aleph1In_mem (M := M.carrier)
  have hd := r.D_mem
  obtain ⟨G, hg, hq⟩ := exists_generic M (souslinTreePoset T hT ht) r.node
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable ho r.X_mem
    (P := fun x u ↦ ∃ t ∈ T, u = ZFSet.pair t x) (by zfdef) fun x hx ↦ by
      obtain ⟨t, htg, hu⟩ := r.exists_node hg hq hx
      exact ⟨_, hu, t, hg.subset htg, rfl⟩
  have hi (x) (hx : x ∈ O) (y) (hy : y ∈ O) (hxy : apply f x = apply f y) : x = y := by
    obtain ⟨s, -, hs⟩ := he x hx
    obtain ⟨t, -, ht⟩ := he y hy
    exact (ZFSet.pair_inj.mp (hs.symm.trans (hxy.trans ht))).2
  let D := ZFSet.pairSep (fun x y ↦ ZFSet.pair (apply f x) (apply f y) ∈ r.D) O O
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef) ho ho
  have hlt {x y : ZFSet.{u}} (hx : x ∈ O) (hy : y ∈ O)
      (hp : ZFSet.pair (apply f x) (apply f y) ∈ r.D) : x ∈ y := by
    obtain ⟨s, -, hs⟩ := he x hx
    obtain ⟨t, -, ht⟩ := he y hy
    rw [hs, ht] at hp
    exact (mem_specialOrder.mp hp).2.2.1
  have hchain {V : Set ZFSet.{u}} [TransitiveModel V] (hv : M.carrier ⊆ V)
      (ht : ThinOrder V r.X r.D) (A) (hA : A ∈ V) (hs : ∀ x ∈ A, x ∈ O)
      (h : ∀ x ∈ A, ∀ y ∈ A, x ∈ y → ZFSet.pair x y ∈ D) : IsCountableIn V A := by
    refine countable_of_image (hv hf) (hv r.X_mem) hff hi hA hs fun Y hy hyx he ↦
      ht.chain Y hy hyx fun u hu v hv hne ↦ ?_
    obtain ⟨x, hx, rfl⟩ := he _ hu
    obtain ⟨y, hy, rfl⟩ := he _ hv
    rcases (isOrdinal_aleph1In.mem (hs _ hx)).mem_trichotomous
        (isOrdinal_aleph1In.mem (hs _ hy)) with e | rfl | e
    exacts [.inl (pair_mem_pairSep.mp (h x hx y hy e)).2.2, (hne rfl).elim,
      .inr (pair_mem_pairSep.mp (h y hy x hx e)).2.2]
  have hiD : IndexTree M.carrier O D := by
    refine ⟨fun z hz ↦ ?_, fun x hx y _ z hz hxy hyz ↦ ?_, fun x hx y hy z _ hxz hyz ↦ ?_,
      hchain (fun _ h ↦ h) hr.toThinOrder⟩
    · obtain ⟨x, hx, y, hy, rfl, hp⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨x, hx, y, hy, rfl, hlt hx hy hp⟩
    · exact pair_mem_pairSep.mpr ⟨hx, hz, hr.trans _ _ _ (pair_mem_pairSep.mp hxy).2.2
        (pair_mem_pairSep.mp hyz).2.2⟩
    rcases hr.tree _ _ _ (pair_mem_pairSep.mp hxz).2.2 (pair_mem_pairSep.mp hyz).2.2
      with e | e | e
    exacts [.inl (hi _ hx _ hy e), .inr (.inl (pair_mem_pairSep.mpr ⟨hx, hy, e⟩)),
      .inr (.inr (pair_mem_pairSep.mpr ⟨hy, hx, e⟩))]
  have ha (A) (hA : A ∈ M.carrier) (hs : A ⊆ O) (hn : ¬ IsCountableIn M.carrier A) :
      ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ D := by
    by_contra! hno
    refine hn (countable_of_image hf r.X_mem hff hi hA (fun _ h ↦ hs h) fun Y hy hyx he ↦
      hr.ccc Y hy hyx fun u hu v hv ↦ ?_)
    obtain ⟨x, hx, rfl⟩ := he _ hu
    obtain ⟨y, hy, rfl⟩ := he _ hv
    exact fun h ↦ hno _ hx _ hy (pair_mem_pairSep.mpr ⟨hs hx, hs hy, h⟩)
  exact ⟨D, hD, isAronszajnOrder_of_no_antichain hiD hD ha,
    KeepsChainsCountable.of_generic (souslinTreePoset_hasCCC T hT ht) fun G hg ↦
      hchain (subset_genericExtension _ hg.one_mem) (r.thin hc hg), ha⟩

assert_standard_axioms exists_persistent_order

end TopologyByExample.Forcing.CoherentTree
