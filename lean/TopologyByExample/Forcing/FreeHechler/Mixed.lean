/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Reading
public import TopologyByExample.Forcing.HereditaryRows.RuleFilters
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# Mixing the free set orders with another class of iterands

Use a free set order at every nonempty thin relation. Supply a default order by
a formula and verify the relevant facts in any model of CH. The iteration then has
presentations at all stages, uses the given orders cofinally and forces the principle
of free or bounded sets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

/-- A stage using the free set order for a nonempty thin relation. -/
@[expose] def FreeStage (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  ∃ S, (S ≠ ∅ ∧ FreePoset.Thin V S) ∧ ∃ e ∈ V, FreePoset.IsCopy (FreePoset.freeParts V S)
    (FreePoset.promises V S) R (aleph1In V) e

/-- Package the presentation of a free set order. -/
theorem FreeStage.present {V : Set ZFSet.{u}} [TransitiveModel V] {R : ZFSet.{u}}
    (h : FreeStage V R) : ∃ z ∈ V, freeHechler.holds V R z := by
  obtain ⟨S, ⟨hne, hs⟩, e, he, hc⟩ := h
  have hA := FreePoset.freeParts_mem hs.mem
  have hp := FreePoset.promises_mem hs.mem
  exact ⟨_, pair_mem (pair_mem hs.mem he) (pair_mem hA hp), _, hs.mem, _, he, _, hA,
    _, hp, rfl, .inr ⟨hne, hs, rfl, rfl, hc⟩⟩

/-- Free set orders can be interleaved with cofinally many default orders given by a formula.
Both kinds of stages must be covered by the same family of presentations. -/
@[expose] def Mixes (M : CTM.{u}) : Prop :=
  ∀ (C : PresentationFamily.{u}) {a : ZFSet.{u}}, a ∈ M.carrier →
    ∀ {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}, PureFormula Φ →
    (∀ {V : Set ZFSet.{u}} [TransitiveModel V], M.carrier ⊆ V → CHIn V →
      ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧ Φ V (FSBook.env R (aleph1In V) a)) →
    (∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R}, M.carrier ⊆ V →
      Φ V (FSBook.env R (aleph1In V) a) →
      StageRule.IsCountablePreorder V R ∧ ∃ z ∈ V, C.holds V R z) →
    (∀ {V : Set ZFSet.{u}} [TransitiveModel V] {R}, FreeStage V R → ∃ z ∈ V, C.holds V R z) →
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hα)) G,
        FreeStage (M.extend _ hg).carrier (B.rel hα G) ∨
        Φ (M.extend _ hg).carrier (FSBook.env (B.rel hα G) (aleph1In (M.extend _ hg).carrier) a)) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hα)) G,
          Φ (M.extend _ hg).carrier (FSBook.env (B.rel hα G) (aleph1In M.carrier) a)) ∧
      ∀ G, ∀ hg : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hg).carrier

/-- Under GCH, iterate free set orders with a cofinal class of defaults. -/
theorem exists_free_mixed (M : CTM.{u}) (hGCH : GCHIn M.carrier) : Mixes M := by
  intro C a ha Φ hΦ create check free
  let O := aleph1In M.carrier
  let d : EscapeData.{u} := ⟨O, ZFSet.prod O {∅}, {∅}, ∅, ∅⟩
  let r : StageRule.{u} := ⟨d, ∅, ∅, False, Φ, a⟩
  have hr : r.In M.carrier := ⟨⟨aleph1In_mem, prod_mem aleph1In_mem singleton_empty_mem,
    singleton_empty_mem, empty_mem _, empty_mem _, isFunc_const _⟩,
    rfl, empty_mem _, empty_mem _, ha⟩
  have hn {V S} (h : r.IsNice V S) : False := by
    obtain ⟨_, -, _, -, -, ⟨h, -⟩ | ⟨h, -⟩⟩ := h
    · obtain ⟨z, hz, -⟩ := h.label.2 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
      exact ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (h.label.1 hz)).2
    · exact h
  obtain ⟨B, hB⟩ := StageRule.exists_book M hGCH hr hΦ fun B α hα G hg ↦ by
    rw [← B.aleph1_stage (B.index_lt hα) hg]
    exact create (B.subset_ext _ hg) (B.chIn_stage (gchIn_implies_chIn hGCH) hα hg)
  have hg := hB.good hr fun α hα G hG h ↦ by
    rw [← B.aleph1_stage (B.index_lt hα) hG] at h
    exact (check (V := (M.extend _ hG).carrier) (B.subset_ext _ hG) h).1
  have cases (α) (hα : α ∈ aleph2In M.carrier) (G) (hG : IsGeneric (B.poset (B.index_lt hα)) G) :
      FreeStage (M.extend _ hG).carrier (B.rel hα G) ∨
      Φ (M.extend _ hG).carrier (FSBook.env (B.rel hα G) (aleph1In (M.extend _ hG).carrier) a) := by
    obtain ⟨F, -, hf⟩ := hB.each α hα
    rcases hf G hG with ⟨h, -⟩ | ⟨hs, hc⟩ | ⟨-, h⟩
    exacts [(hn h).elim, .inl ⟨_, hs, hc⟩, .inr h]
  obtain ⟨A, hA⟩ := B.exists_readings C fun α hα G hG ↦
    (cases α hα G hG).elim free fun h ↦
      (check (V := (M.extend _ hG).carrier) (B.subset_ext _ hG) h).2
  exact ⟨B, A, hA, hg, cases, fun _ hγ ↦ hB.late_default hr hγ, fun _ ↦ hB.freeOrBoundedIn hr hg⟩

end TopologyByExample.Forcing.Book
