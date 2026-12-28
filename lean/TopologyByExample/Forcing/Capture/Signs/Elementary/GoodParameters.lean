/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Elementary.GoodModels
import TopologyByExample.Forcing.Boolean.Elementary.Size
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Model.ListSets
import TopologyByExample.Forcing.Souslin.TreeSize

/-!
# Choosing a model with a generic pattern and prescribed parameters

A name for a parameter in the prepared ground can be included in
the original elementary model. Take the ambient hereditary size large
enough for this name and the fixed parameters of the preparation.
The lifted model contains the parameter itself.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.GuidedIter

open TransitiveModel Elementary CapturePatterns CaptureWide

variable {M : CTM.{u}} {D θ A x σ : ZFSet.{u}} {hD : D ∈ M.carrier}
  {G : Set ZFSet.{u}} {hg : IsGeneric (prep hD true) G}

/-- The common first uncountable ordinal cut of the two models. -/
def GoodModel.height (a : GoodModel M hD hg θ) := a.K₀ ∩ aleph1In M.carrier

/-- Include an arbitrary parameter in the prepared model. -/
theorem exists_goodModel_mem (hg : IsGeneric (prep hD true) G)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (hx : x ∈ (M.extend _ hg).carrier) :
    ∃ θ, ∃ a : GoodModel M hD hg θ, a.height ∈ σ ∧ x ∈ a.K := by
  obtain ⟨τ, hτ, hn, rfl⟩ := hx
  let P := prep hD true
  let Q := distinguished hD
  let L := [powersetIn M.carrier P.P, D, P.le, P.one, Q.P, Q.le,
    assignments M.carrier D true, gDot P.P P.one, τ]
  have hm : ∀ x ∈ L, x ∈ M.carrier := by
    simp [L, hD, powersetIn_mem P.P_mem, P.le_mem, P.one_mem, Q.P_mem,
      Q.le_mem, assignments_mem hD, gDot_mem P, hτ]
  obtain ⟨θ, ht, hr, hf, hl⟩ := exists_regular_uncountable_cardinal_with
    (TransitiveModel.foldr_insert_mem L hm)
  have hθ : HThetaSize M.carrier θ := ⟨ht, hr, hf⟩
  have h (x) (hx : x ∈ L) : x ∈ HThetaSpace M.carrier θ :=
    hθ.down hl ((mem_foldr_insert L x).mpr hx)
  obtain ⟨a, ha, hd⟩ := exists_goodModel_at M hD hg hθ
    (h _ (by simp [L, P])) (h _ (by simp [L])) (h _ (by simp [L, P]))
    (h _ (by simp [L, P])) (h _ (by simp [L, Q])) (h _ (by simp [L, Q]))
    (h _ (by simp [L])) (h _ (by simp [L, P])) (singleton_mem hτ)
    (fun _ hy ↦ (ZFSet.mem_singleton.mp hy).symm ▸ h τ (by simp [L]))
    (isCountableIn_singleton hτ) hσ hst
  refine ⟨θ, a, hd, ?_⟩
  rw [a.eq_submodel]
  exact (mem_genericSubmodel_iff P hg.one_mem).mpr
    ⟨τ, ha (ZFSet.mem_singleton.mpr rfl), hn, rfl⟩

/-- Include all members of a countable set in the prepared model. -/
theorem exists_goodModel_countable (hg : IsGeneric (prep hD true) G)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (ha : A ∈ (M.extend _ hg).carrier) (hc : IsCountableIn (M.extend _ hg).carrier A) :
    ∃ θ, ∃ a : GoodModel M hD hg θ, a.height ∈ σ ∧ A ⊆ a.K := by
  obtain ⟨θ, a, hd, hx⟩ := exists_goodModel_mem hg hσ hst ha
  exact ⟨θ, a, hd, a.hK.countable_sub hx hc⟩

namespace GoodModel

variable (a : GoodModel M hD hg θ)

theorem height_mem : a.height ∈ aleph1In M.carrier := a.hK₀.inter_aleph1_isOrdinal.2

/-- A parameter in the original elementary model occurs in the lift. -/
theorem ground (hx : x ∈ a.K₀) : x ∈ a.K := ((a.inter_ground x).mpr hx).1

/-- The lift has exactly the old trace on any ground set. -/
theorem trace (ha : A ∈ M.carrier) : a.K ∩ A = a.K₀ ∩ A := by
  ext y
  rw [ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun ⟨hy, hy'⟩ ↦ ⟨(a.inter_ground _).mp ⟨hy, trans ha hy'⟩, hy'⟩,
    fun ⟨hy, hy'⟩ ↦ ⟨a.ground hy, hy'⟩⟩

/-- Preparation does not change the height. -/
theorem height_eq : a.K ∩ aleph1In (M.extend _ hg).carrier = a.height := by
  rw [(fixed_closed (chain_prep hD) hg).aleph1]
  exact a.trace aleph1In_mem

/-- The assignment covers exactly the coordinates of the lifted model. -/
theorem dom_eq : dom a.t = a.K ∩ D := by
  rw [a.ht_dom, a.trace hD]
  exact ZFSet.ext fun _ ↦ ZFSet.mem_inter.trans (and_comm.trans ZFSet.mem_inter.symm)

end GoodModel

end TopologyByExample.Forcing.GuidedIter
