/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Proposals
public import TopologyByExample.Forcing.HereditaryRows.UniformCompanions
import TopologyByExample.Forcing.Iteration.FiniteSupport.ForcingAxiom

/-!
# Iterating labelled orders while keeping an unbounded family

Schedule each listed request at arbitrarily late stages. At a stage
where the family is unbounded the full order preserves it, so the
selected order preserves it too. The finite support preservation
theorem now applies at every stage, including the last.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

variable {M : CTM.{u}} {A : ZFSet.{u}} {B : Book M}

local notation "W" => aleph1In M.carrier

/-- At a stage with ground family `A`, select an order for the proposal `S`. -/
@[expose] def Request (M : CTM.{u}) (A : ZFSet.{u}) (V : Set ZFSet.{u}) (R S : ZFSet.{u}) : Prop :=
  Selects V (aleph1In M.carrier) ZFSet.omega A R S

/-- The bookkeeping rule uses one ground model parameter. -/
theorem companion_formula (ha : A ∈ M.carrier) :
    Book.CompanionFormula M (fun V _ ↦ Request M A V) := by
  refine ⟨_, pair_mem omega_mem ha,
    fun V _ R S O p ↦ ∃ w a, p = ZFSet.pair w a ∧ Selects V O w a R S,
    TreePoset.Uniform.of_pure (PureFormula.bex_pair 3 (pure_selects 4 1 0 2 3)), ?_⟩
  intro V _ _ R S
  constructor
  · rintro ⟨w, a, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, _, rfl, h⟩

/-- The two properties of the iteration used at later stages. -/
structure Schedule (M : CTM.{u}) (A : ZFSet.{u}) (B : Book M) : Prop where
  /-- All requests occur arbitrarily late. -/
  late : B.SchedulesCompanions (fun V _ ↦ Request M A V)
  /-- Every iterand preserves the unbounded family. -/
  kept : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      KeepingOrder (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega A (B.rel hα K)

/-- A single finite support iteration realises the schedule. -/
theorem exists_schedule (hg : GCHIn M.carrier) (ha : A ∈ M.carrier)
    (hi : Increasing W A) (hu : Unbounded M.carrier W A) :
    ∃ B : Book M, Schedule M A B := by
  obtain ⟨B, hl, h⟩ := Book.exists_companions_of_formula M hg (companion_formula ha)
    fun {_} _ _ he _ S hs hss ↦ by
      rw [he] at hss ⊢
      exact exists_selection hs (O := ZFSet.omega) (B := A) hss
  have step (α) (hα : α ∈ aleph2In M.carrier) K
      (hK : IsGeneric (B.poset (B.index_lt hα)) K)
      (u : Unbounded (M.extend _ hK).carrier W A) :
      KeepingOrder (M.extend _ hK).carrier W ZFSet.omega A (B.rel hα K) := by
    obtain ⟨S, -, hs⟩ := h α hα K hK
    have hw := subset_genericExtension _ hK.one_mem (aleph1In_mem (M := M.carrier))
    exact (hs.2 _ (prod_mem hw hw) (fun _ h ↦ h)
      (keepingOrder_full hw (omega_subset_aleph1In ZFSet.omega_zero) u)).1
  have u := unbounded_of_keepingOrder M B.mem B.func ha hi hu
    fun α hα _ K hK ↦ step α hα K hK
  exact ⟨B, hl, fun α hα K hK ↦ step α hα K hK (u α (B.index_lt hα) K hK)⟩

/-- All the selected names are used by the iteration. -/
theorem Schedule.good (h : Schedule M A B) {α} (hα : α ∈ aleph2In M.carrier) : B.Good α :=
  FSFrame.cccPreorders_good B.mem aleph2In_mem isOrdinal_aleph2In B.func hα (B.name_mem hα)
    fun K hK ↦ (h.kept _ hα K hK).toBoundedPreorder

/-- The family is still unbounded at the end of the iteration. -/
theorem Schedule.unbounded (h : Schedule M A B) (ha : A ∈ M.carrier) (hi : Increasing W A)
    (hu : Unbounded M.carrier W A) {G} (hG : IsGeneric (B.poset B.index_top) G) :
    Unbounded (M.extend _ hG).carrier W A :=
  unbounded_of_keepingOrder M B.mem B.func ha hi hu (fun _ hα _ K hK _ ↦ h.kept _ hα K hK)
    _ B.index_top G hG

end TopologyByExample.Forcing.RandomFree
