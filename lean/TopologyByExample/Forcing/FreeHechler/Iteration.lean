/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Mixed
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.SouslinFree.Model

/-!
# The free set and Hechler iteration

Use a free set order at nonempty thin relations and Hechler forcing in all other cases.
The empty relation keeps returning, so Hechler stages are cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {O R I W A e : ZFSet.{u}}

/-- Antichains inject into the countable index set of a centring. -/
theorem IsCentring.countable_antichain (h : IsCentring N O R I W) (hA : A ∈ N) (hs : A ⊆ O)
    (ha : ∀ x ∈ A, ∀ y ∈ A, x ≠ y → ¬∃ z ∈ O, ZFSet.pair z x ∈ R ∧ ZFSet.pair z y ∈ R) :
    IsCountableIn N A := by
  have hW := h.mem
  refine isCountableIn_of_injective (R := fun i x ↦ ZFSet.pair i x ∈ W)
    hA h.index_mem h.countable (by zfdef) (fun x hx ↦ h.total x (hs hx)) ?_
  intro i hi x hx y hy hix hiy
  obtain ⟨z, hz, -, hzx, hzy⟩ := h.directed i hi x (hs hx) y (hs hy) hix hiy
  exact Classical.byContradiction fun hxy ↦ ha x hx y hy hxy ⟨z, hz, hzx, hzy⟩

/-- A Hechler copy satisfies the stage rule's default preorder criterion. -/
theorem Hechler.IsCopy.isCountablePreorder (h : Hechler.IsCopy N R (aleph1In N) e)
    (he : e ∈ N) : StageRule.IsCountablePreorder N R :=
  ⟨fun _ ↦ h.refl, fun _ ↦ h.le_zero (omega_subset_aleph1In ZFSet.omega_zero),
    fun _ hx _ hy _ hz ↦ h.trans hx hy hz,
    fun _ ↦ (h.isCentring aleph1In_mem he).countable_antichain⟩

namespace Book

/-- There is an iteration with presentations at all stages, cofinally many Hechler copies and
enough stages with free set orders for free or bounded sets in the final extension. -/
theorem Mixes.hechler {M : CTM.{u}} (h : Mixes M) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hG).carrier := by
  have create {V : Set ZFSet.{u}} [TransitiveModel V] (_ : M.carrier ⊆ V) (hc : CHIn V) :
      ∃ R ∈ V, R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
        Hechler.Raw V (FSBook.env R (aleph1In V) Hechler.FS) := by
    obtain ⟨R, hR, hs, he⟩ := Hechler.exists_isCopy hc
    exact ⟨R, hR, hs, Hechler.raw_iff.mpr he⟩
  obtain ⟨B, A, ha, hg, -, late, hf⟩ := h freeHechler Hechler.FS_mem
    Hechler.pureFormula_raw create (fun {V _ _} _ h ↦ by
      obtain ⟨e, he, hc⟩ := Hechler.raw_iff.mp h
      have hA := Hechler.FS_mem (N := V)
      have hp := funsIn_mem hA omega_mem
      exact ⟨hc.isCountablePreorder he, _, pair_mem (pair_mem (empty_mem _) he) (pair_mem hA hp),
        _, empty_mem _, _, he, _, hA, _, hp, rfl, .inl ⟨rfl, rfl, rfl, hc⟩⟩) FreeStage.present
  refine ⟨B, A, ha, hg, fun γ hγ ↦ ?_, hf⟩
  obtain ⟨α, hα, hγα, h⟩ := late γ hγ
  exact ⟨α, hα, hγα, fun K hK ↦ Hechler.raw_iff.mp (h K hK)⟩

/-- The iteration with Hechler copies over a ground satisfying GCH. -/
theorem exists_free_hechler (M : CTM.{u}) (hGCH : GCHIn M.carrier) :
    ∃ (B : Book M) (A : ZFSet.{u}), B.HasPresentations A ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hG).carrier :=
  (exists_free_mixed M hGCH).hechler

end Book

end TopologyByExample.Forcing
