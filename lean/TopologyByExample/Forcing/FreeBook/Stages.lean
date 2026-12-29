/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.Rule
public import TopologyByExample.Forcing.FreeHechler.Mixed
public import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.HereditaryRows.FreeCopy
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# An iteration following the prepared schedule

The schedule is fixed in the ground model. Conditional choice at a stage is made in the
extension so that both the common relation and its copy may depend on the generic filter.
The continuum hypothesis at proper initial stages suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel FreePoset IndependentSplitting

variable {M : CTM.{u}} {B : Book M} {D J a : ZFSet.{u}}
  {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- The table at each stage is available for every choice of the earlier iterands. -/
@[expose] def Available (M : CTM.{u}) (D : ZFSet.{u}) : Prop :=
  ∀ (B : Book M) α (hα : α ∈ aleph2In M.carrier) G (hg : IsGeneric (B.poset (B.index_lt hα)) G),
    ∃ U, Thin (M.extend _ hg).carrier U ∧
      Covers (M.extend _ hg).carrier (apply D α) (genericSet (B.poset (B.index_lt hα)) G) U

/-- Each bounded decision table is present at all sufficiently late stages. -/
@[expose] def Lists (M : CTM.{u}) (D : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph2In M.carrier, ∀ x ∈ M.carrier,
    x ⊆ ZFSet.prod (fsDomain M.carrier α)
      (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) →
    ∃ δ ∈ aleph2In M.carrier, ∀ β ∈ aleph2In M.carrier, δ ∈ β → x ∈ apply D β

theorem Prepared.exists_tables (h : Prepared M) :
    ∃ D ∈ M.carrier, Lists M D ∧ Available M D := by
  obtain ⟨D, hd, hl, ha⟩ := h
  refine ⟨D, hd, hl, fun B α hα G hg ↦ ?_⟩
  obtain ⟨U, hu, h⟩ := ha α hα (B.poset (B.index_lt hα)) rfl
    (fsIter_hasCCC M B.mem B.func α (B.index_lt hα)) G hg
  refine ⟨U, hu, fun x hx S _ hS ↦ h x hx S ?_⟩
  rw [B.aleph1_stage (B.index_lt hα) hg] at hS
  simpa only [mem_genericSet hg.subset] using hS

/-- Each stage uses the rule for the current table and the schedule `J`. -/
@[expose] def Follows (B : Book M) (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop)
    (D J a : ZFSet.{u}) : Prop :=
  ∀ α (hα : α ∈ aleph2In M.carrier) G (hg : IsGeneric (B.poset (B.index_lt hα)) G),
    Rule Φ (M.extend _ hg).carrier (B.rel hα G) (genericSet (B.poset (B.index_lt hα)) G) α D J a

private theorem exists_choice {V : Set ZFSet.{u}} [TransitiveModel V] {G α : ZFSet.{u}}
    (hc : CHIn V) (ha : ∃ U, Thin V U ∧ Covers V (apply D α) G U) (J : ZFSet.{u})
    (hd : ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Default Φ V R a) :
    ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Rule Φ V R G α D J a := by
  obtain ⟨R, hr, hs, h⟩ := hd
  by_cases hj : apply J α = ∅
  · exact ⟨R, hr, hs, .inl ⟨hj, h⟩⟩
  obtain ⟨U, hu, hU⟩ := ha
  by_cases he : U = ∅
  · exact ⟨R, hr, hs, .inr ⟨hj, U, hu.mem, hu, hU, .inl ⟨he, h⟩⟩⟩
  obtain ⟨Q, hq, hqs, h⟩ := hu.exists_isCopy hc
  exact ⟨Q, hq, hqs, .inr ⟨hj, U, hu.mem, hu, hU, .inr ⟨he, h⟩⟩⟩

theorem Available.exists_book (h : Available M D) (hc : CHIn M.carrier)
    (hd : D ∈ M.carrier) (hj : J ∈ M.carrier) (ha : a ∈ M.carrier) (hΦ : PureFormula Φ)
    (create : ∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V → CHIn V →
      ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Default Φ V R a) :
    ∃ B : Book M, Follows B Φ D J a := by
  obtain ⟨Ψ, hΨ, hs⟩ := exists_rule hΦ
  obtain ⟨B, hB⟩ := exists_generic_book M hΨ (pair_mem hd (pair_mem hj ha)) fun B α hα G hg ↦ by
    have he := B.subset_ext _ hg
    have hch := B.chIn_stage hc hα hg
    obtain ⟨R, hr, hrw, hrule⟩ := exists_choice hch (h B α hα G hg) J (create he hch)
    rw [← B.aleph1_stage (B.index_lt hα) hg]
    exact ⟨R, hr, hrw, (hs _ _ _ _ _ _ _ hr (genericSet_mem_genericExtension _ hg.toIsFilter)
      (he (trans aleph2In_mem hα)) (he hd) (he hj) (he ha)).mpr hrule⟩
  refine ⟨B, fun α hα G hg ↦ ?_⟩
  have he := B.subset_ext _ hg
  have h' := hB α hα G hg
  rw [← B.aleph1_stage (B.index_lt hα) hg] at h'
  exact (hs (M.extend _ hg).carrier _ _ _ _ _ _ (B.rel_mem_ext hα hg)
    (genericSet_mem_genericExtension _ hg.toIsFilter)
    (he (trans aleph2In_mem hα)) (he hd) (he hj) (he ha)).mp h'

theorem Rule.cases {V : Set ZFSet.{u}} [TransitiveModel V] {R G α : ZFSet.{u}}
    (h : Rule Φ V R G α D J a) : Book.FreeStage V R ∨ Default Φ V R a := by
  rcases h with ⟨-, h⟩ | ⟨-, U, -, hu, -, ⟨-, h⟩ | ⟨hne, h⟩⟩
  exacts [.inr h, .inr h, .inl ⟨U, ⟨hne, hu⟩, h⟩]

theorem Follows.good (h : Follows B Φ D J a)
    (check : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R}, M.carrier ⊆ V →
      Default Φ V R a → StageRule.IsCountablePreorder V R)
    (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier) :
    B.Good α := by
  apply (B.good_iff hα).mpr
  intro G hg
  have hp : StageRule.IsCountablePreorder (M.extend _ hg).carrier (B.rel hα G) := by
    rcases (h α hα G hg).cases with ⟨U, ⟨-, hu⟩, e, he, h⟩ | hd
    case inr => exact check (B.subset_ext _ hg) hd
    exact ⟨fun _ ↦ h.refl, fun _ ↦ h.le_zero, fun _ hx _ hy _ hz ↦ h.trans hx hy hz,
      fun _ ht hs ↦ h.countable_antichain hu he ht hs⟩
  have hs : B.rel hα G ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    B.rel_subset hα G
  rw [← B.aleph1_stage (B.index_lt hα) hg] at hs ⊢
  refine ⟨hp.refl, hp.top, fun _ _ _ hab hbc ↦ ?_, hp.countable⟩
  obtain ⟨ha, hb⟩ := ZFSet.pair_mem_prod.mp (hs hab)
  exact hp.trans _ ha _ hb _ (ZFSet.pair_mem_prod.mp (hs hbc)).2 hab hbc

end TopologyByExample.Forcing.FreeBook
