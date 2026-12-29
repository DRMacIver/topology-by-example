/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarNodes.Book
public import TopologyByExample.Forcing.PersistentTrees.Schedule
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Two cofinal choices of centred orders

When no free set is required, distinguish the empty proposal from a
nonempty one. Both occur cofinally because neither the empty relation
nor a single loop can represent a tree.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PnRows CanjarQSet TreePoset

variable {mode : FreeScope} {M : CTM.{u}} {T : ForcingPoset M.carrier} {B : Book M}
  {P Q : Set ZFSet.{u} → ZFSet.{u} → Prop}

/-- A uniform requirement on the iterand can ignore the listed proposal. -/
theorem CanjarQSet.CentredChoice.companion (h : CentredChoice M P) :
    Book.CompanionFormula M fun V _ R _ ↦ P V R := by
  obtain ⟨p, hp, Φ, hΦ, he⟩ := h.formula
  refine ⟨p, hp, fun V _ R _ O c ↦ Φ V (FSBook.env R O c), ?_, fun V _ hv R _ ↦ he V hv R⟩
  have eq (ρ : ℕ → ZFSet.{u}) :
      (ρ ∘ fun | 0 => 0 | 1 => 2 | _ => 3 : ℕ → ZFSet.{u}) =
        FSBook.env (ρ 0) (ρ 2) (ρ 3) := by
    funext n
    match n with
    | 0 | 1 | _ + 2 => rfl
  simpa only [eq] using (Uniform.of_pure hΦ).reindex (fun | 0 => 0 | 1 => 2 | _ => 3)

namespace PersistentTrees

/-- Choose `P` for the empty proposal and `Q` for all other default stages. -/
@[expose] def Alternate (P Q : Set ZFSet.{u} → ZFSet.{u} → Prop)
    (V : Set ZFSet.{u}) (R S : ZFSet.{u}) : Prop :=
  (S = ∅ → P V R) ∧ (S ≠ ∅ → Q V R)

theorem Alternate.formula (hp : CentredChoice M P) (hq : CentredChoice M Q) :
    Book.CompanionFormula M (fun V _ ↦ Alternate P Q V) := by
  obtain ⟨p, hp, Φ, hΦ, he⟩ := hp.companion
  obtain ⟨q, hq, Ψ, hΨ, hf⟩ := hq.companion
  let A (V : Set ZFSet.{u}) [TransitiveModel V] (R S O t : ZFSet.{u}) :=
    ∃ p ∈ V, ∃ q ∈ V, t = ZFSet.pair p q ∧
      (S = ∅ → Φ V R S O p) ∧ (S ≠ ∅ → Ψ V R S O q)
  refine ⟨_, pair_mem hp hq, A, ?_, fun V _ hv R S ↦ ?_⟩
  · unfold A
    uform_auto [hΦ, hΨ]
  unfold A Alternate
  dsimp only at he hf ⊢
  rw [← he V hv R S, ← hf V hv R S]
  constructor
  · rintro ⟨p', _, q', _, e, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h
  exact fun h ↦ ⟨_, hv hp, _, hv hq, rfl, h⟩

/-- Interleave the two choices with all required free sets. -/
theorem Alternate.exists_book (mode : FreeScope) (T : ForcingPoset M.carrier) (hg : GCHIn M.carrier)
    (hp : CentredChoice M P) (hq : CentredChoice M Q) :
    ∃ B : Book M, PersistentBook mode B T (fun V _ ↦ Alternate P Q V) := by
  refine PersistentBook.exists_book mode T hg (formula hp hq) fun hv he hCH S _ ↦ ?_
  rw [he]
  by_cases hs : S = ∅
  · obtain ⟨R, hr, hc, h⟩ := hp.order hv he hCH
    exact ⟨R, hr, hc, fun _ ↦ h, fun h ↦ (h hs).elim⟩
  obtain ⟨R, hr, hc, h⟩ := hq.order hv he hCH
  exact ⟨R, hr, hc, fun h ↦ (hs h).elim, fun _ ↦ h⟩

/-- The choice is made at every interpretation of some arbitrarily late stage. -/
@[expose] def Often (B : Book M) (P : Set ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
    ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K, P (M.extend _ hK).carrier (B.rel hα K)

variable (h : PersistentBook mode B T (fun V _ ↦ Alternate P Q V))

include h in
theorem often_left : Often B P := by
  intro γ hγ
  obtain ⟨α, hα, hγα, h⟩ := h.late_default (empty_mem _) (ZFSet.empty_subset _)
    (fun _ _ _ ↦ ZFSet.notMem_empty _) γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).1 rfl⟩

include h in
theorem often_right : Often B Q := by
  intro γ hγ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have he := empty_mem M.carrier
  obtain ⟨α, hα, hγα, h⟩ := h.late_default (singleton_mem (pair_mem he he))
    (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ZFSet.pair_mem_prod.mpr ⟨h0, h0⟩)
    (fun _ _ h e ↦ ZFSet.notMem_empty _ ((ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp e)).2 ▸ h))
    γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ (h K hK).2 fun e ↦
    ZFSet.notMem_empty _ (e.subset (ZFSet.mem_singleton.mpr rfl))⟩

assert_standard_axioms Alternate.exists_book

end PersistentTrees

end TopologyByExample.Forcing
