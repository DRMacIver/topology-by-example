/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Decisions.Reduction
public import TopologyByExample.Forcing.FreeHechler.Souslin
public import TopologyByExample.Forcing.Preservation.Chains
public import TopologyByExample.Forcing.TreeCentred.Levels
public import TopologyByExample.Forcing.TreeCentred.Tail
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.HereditaryRows.Martin
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Relations to be given free sets before adding a coherent branch

From a Souslin tree in the extension, take the auxiliary tree of minimal
decisions in the ground and restrict it to one decision per rank. The order
on the ranks has no uncountable antichain, and its chains stay countable
after adding any generic branch. Likewise a counterexample to the free
or bounded set principle yields a ground relation with no uncountable free
set and with bounded sets still countable after adding any generic branch.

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

/-- Restrict a relation on pairs to one point of each rank. -/
private theorem select_ranks {X R : ZFSet.{u}} (ht : T ∈ M.carrier)
    (hx : X ∈ M.carrier) (_hr : R ∈ M.carrier)
    (h : ∀ i ∈ O, ∃ t ∈ T, ZFSet.pair t i ∈ X)
    (hlt : ∀ s i t j, ZFSet.pair (ZFSet.pair s i) (ZFSet.pair t j) ∈ R → i ∈ j) :
    ∃ f ∈ M.carrier, ZFSet.IsFunc O X f ∧
      (∀ i ∈ O, ∃ s ∈ T, apply f i = ZFSet.pair s i ∧ ZFSet.pair s i ∈ X) ∧
      (∀ x ∈ O, ∀ y ∈ O, apply f x = apply f y → x = y) ∧
      (∀ x ∈ O, ∀ y ∈ O, ZFSet.pair (apply f x) (apply f y) ∈ R → x ∈ y) := by
  obtain ⟨f, hf, hff, he⟩ := exists_selector_of_definable aleph1In_mem hx
    (P := fun x u ↦ ∃ t ∈ T, u = ZFSet.pair t x) (by zfdef) fun x hx ↦ by
      obtain ⟨t, ht, hu⟩ := h x hx
      exact ⟨_, hu, t, ht, rfl⟩
  refine ⟨f, hf, hff, fun x hx ↦ ?_, fun x hx y hy e ↦ ?_, fun x hx y hy hp ↦ ?_⟩
  · obtain ⟨s, hs, e⟩ := he x hx
    exact ⟨s, hs, e, e ▸ apply_mem_codomain hff hx⟩
  · obtain ⟨s, -, hs⟩ := he x hx
    obtain ⟨t, -, ht⟩ := he y hy
    exact (ZFSet.pair_inj.mp (hs.symm.trans (e.trans ht))).2
  obtain ⟨s, -, hs⟩ := he x hx
  obtain ⟨t, -, ht⟩ := he y hy
  rw [hs, ht] at hp
  exact hlt _ _ _ _ hp

/-- A ground tree with no uncountable antichain which stays Aronszajn after
forcing with the coherent Souslin tree. -/
theorem exists_persistent_order (hc : Coherent T)
    (hb : IsGeneric (souslinTreePoset T hT ht) b)
    (h : ExistsBinarySouslinTreeIn (M.extend _ hb).carrier) :
    ∃ D ∈ M.carrier, IsAronszajnOrder M.carrier O D ∧
      KeepsBoundsCountable M.carrier O T (souslinTreePoset T hT ht).le D ∧
      ∀ A ∈ M.carrier, A ⊆ O → ¬ IsCountableIn M.carrier A →
        ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ D := by
  obtain ⟨E, q, R, r, hr⟩ := exists_souslin_reading hc hb h
  have ho := aleph1In_mem (M := M.carrier)
  have hd := r.D_mem
  obtain ⟨G, hg, hq⟩ := exists_generic M (souslinTreePoset T hT ht) r.node
  obtain ⟨f, hf, hff, _, hi, hlt⟩ := select_ranks hT r.X_mem hd
    (fun x hx ↦ by
      obtain ⟨t, htg, hu⟩ := r.exists_node hg hq hx
      exact ⟨t, hg.subset htg, hu⟩) fun _ _ _ _ hp ↦ (mem_specialOrder.mp hp).2.2.1
  let D := ZFSet.pairSep (fun x y ↦ ZFSet.pair (apply f x) (apply f y) ∈ r.D) O O
  have hD : D ∈ M.carrier := pairSep_mem (by zfdef) ho ho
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
      exact ⟨x, hx, y, hy, rfl, hlt x hx y hy hp⟩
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
  have hccc := souslinTreePoset_hasCCC T hT ht
  refine ⟨D, hD, isAronszajnOrder_of_no_antichain hiD hD ha,
    KeepsBoundsCountable.of_generic hccc fun G hg ↦ ?_, ha⟩
  have hv : IndexTree (M.extend _ hg).carrier O D :=
    ⟨hiD.lt, hiD.trans, hiD.tree, hchain (subset_genericExtension _ hg.one_mem) (r.thin hc hg)⟩
  rw [← ccc_aleph1In_eq M _ hccc hg] at hv ⊢
  exact fun _ ↦ hv.countable_bounded

/-- A counterexample to free or bounded sets after adding a branch gives
a ground relation with no uncountable free set whose bounded sets stay
countable in every branch extension. -/
theorem exists_persistent_relation (hc : Coherent T)
    (hb : IsGeneric (souslinTreePoset T hT ht) b)
    (h : ¬ FreeOrBoundedIn (M.extend _ hb).carrier) :
    ∃ D ∈ M.carrier, HighPairs O D ∧
      KeepsBoundsCountable M.carrier O T (souslinTreePoset T hT ht).le D ∧
      ∀ A ∈ M.carrier, A ⊆ O → ¬ IsCountableIn M.carrier A →
        ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ D := by
  obtain ⟨X, hx, R, hr, hthin, hex, hlt, hfree⟩ := exists_bounded_decisions hc hb h
  obtain ⟨f, hf, hff, he, hi, hlt⟩ := select_ranks hT hx hr hex hlt
  have ho := aleph1In_mem (M := M.carrier)
  let D := ZFSet.pairSep (fun x y ↦ ZFSet.pair (apply f x) (apply f y) ∈ R) O O
  have hd : D ∈ M.carrier := pairSep_mem (by zfdef) ho ho
  have ha (A) (hA : A ∈ M.carrier) (hs : A ⊆ O) (hn : ¬ IsCountableIn M.carrier A) :
      ∃ x ∈ A, ∃ y ∈ A, ZFSet.pair x y ∈ D := by
    obtain ⟨x, hx, y, hy, h⟩ := hfree f hf he A hA hs hn
    exact ⟨x, hx, y, hy, pair_mem_pairSep.mpr ⟨hs hx, hs hy, h⟩⟩
  refine ⟨D, hd, ⟨fun p hp ↦ ?_, fun γ hγ ↦ ?_⟩,
    KeepsBoundsCountable.of_generic (souslinTreePoset_hasCCC T hT ht) ?_, ha⟩
  · obtain ⟨x, hx, y, hy, rfl, h⟩ := ZFSet.mem_pairSep.mp hp
    exact ⟨x, hx, y, hy, rfl, hlt x hx y hy h⟩
  · have hA : ZFSet.sep (fun x ↦ γ ∈ x) O ∈ M.carrier :=
      sep_mem_of_definable (by have := trans ho hγ; zfdef) ho
    obtain ⟨x, hx, y, hy, hp⟩ := ha _ hA ZFSet.sep_subset
      ((unbounded_aleph1_iff_not_isCountableIn hA ZFSet.sep_subset).mp fun δ hδ ↦ by
        obtain ⟨x, hx, hγx, hδx⟩ := exists_mem_aleph1In_above hγ hδ
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, hγx⟩, hδx⟩)
    exact ⟨x, ZFSet.sep_subset hx, y, ZFSet.sep_subset hy, (ZFSet.mem_sep.mp hx).2, hp⟩
  intro G hg A hA hao hbound
  have hv : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  refine countable_of_image (hv hf) (hv hx) hff hi hA (fun _ hi ↦ hao hi)
    fun Y hy hyx hY ↦ (hthin G hg).bounded Y hy hyx fun c hcf _ hc ↦ ?_
  choose! idx hidx hfi using fun z (hz : z ∈ c) ↦ hY z (hc z hz)
  obtain ⟨a, ham, haf, hai⟩ := exists_isFiniteIn_of_finite (M := (M.extend _ hg).carrier)
    (hcf.image idx) fun _ ⟨z, hz, e⟩ ↦ e ▸ trans hA (hidx z hz)
  have has : a ⊆ A := fun i hi ↦ by
    obtain ⟨z, hz, rfl⟩ := (hai i).mp hi
    exact hidx z hz
  obtain ⟨j, hj, h⟩ := hbound a ham ((finitePartIn_iff ham).mpr ⟨has, haf.finite⟩)
  refine ⟨apply f j, apply_mem_codomain hff hj, fun z hz ↦ ?_⟩
  have he := (pair_mem_pairSep.mp (h _ ((hai _).mpr ⟨z, hz, rfl⟩)).2).2.2
  rwa [hfi z hz] at he

assert_standard_axioms exists_persistent_order
assert_standard_axioms exists_persistent_relation

end TopologyByExample.Forcing.CoherentTree
