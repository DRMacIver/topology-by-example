/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarQSet.Book
public import TopologyByExample.Forcing.FilledTowers.Book
public import TopologyByExample.Forcing.FilledTowers.Order
public import TopologyByExample.Forcing.QSetIteration.Bookkeeping
import TopologyByExample.Forcing.FilledTowers.FreeBook
import TopologyByExample.Forcing.FilledTowers.NiceBook
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Tower forcings and ultrafilter posets

Let `A` be an increasing family of functions which is unbounded with labels. We combine tower
forcings with the posets given by ultrafilters which keep the family unbounded with labels. Over a
model of the continuum hypothesis these posets can be used at all stages which are not used by
tower forcings. Over a model of GCH the iteration can also use all nice relations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel CanjarIteration CanjarQSet

variable {D : Code.{u}} {M₀ M : CTM.{u}} {d : EscapeData.{u}} {A I : ZFSet.{u}}

/-- Over a model of CH there is an iteration which uses tower forcings at the stages in `D.T` and
labelled stages at all others, as long as the family is unbounded with labels. -/
theorem exists_canjar_book (h : Input M₀ M d A) (hCH : CHIn M.carrier)
    (ok : D.Ok M.carrier) :
    ∃ B : Book M, IsTower D B ∧
      ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T → CompatibleAt B d A hβ := by
  obtain ⟨Ψ, hΨ, p, hp, h, hex⟩ := h.exists_formula hCH
  obtain ⟨B, ht, hB⟩ := exists_free_book ok hΨ hp (empty_mem M.carrier)
    (fun α F h ↦ (ZFSet.notMem_empty _ h).elim) (A := fun _ _ _ ↦ True) (by
      have h : Definable1 M.carrier fun α : ZFSet.{u} ↦ α ∈ aleph2In M.carrier := 
        ((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [aleph2In M.carrier]
          (by simp [aleph2In_mem])).of_iff fun _ _ ↦ Iff.rfl
      have h' : Definable1 M.carrier fun F : ZFSet.{u} ↦ F ∈ fsNicePreorders M.carrier :=
        ((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [fsNicePreorders M.carrier]
          (by simp [fsNicePreorders_mem])).of_iff fun _ _ ↦ Iff.rfl
      exact ((h.reindex fun _ ↦ 0).and (h'.reindex fun _ ↦ 2)).of_iff fun _ _ ↦
        ⟨fun h ↦ ⟨h.1, h.2, trivial⟩, fun h ↦ ⟨h.1, h.2.1⟩⟩) hex
  exact ⟨B, ht, fun β hβ hT ↦ (h B β hβ).mpr ((hB β hβ hT).resolve_left fun h ↦
    ZFSet.notMem_empty _ h.1).2⟩

/-- Over a model of GCH there is an iteration with tower forcings at the stages which are not
successors, and nice relations and labelled stages at the others. It returns to every name of a
nice relation, and labelled stages occur at arbitrarily late steps. -/
theorem exists_nice_canjar_book (h : Input M₀ M d A) (hGCH : GCHIn M.carrier)
    (ok : D.Ok M.carrier) (hDT : D.T = limitStages M.carrier) (hI : I ∈ M.carrier) (s : Prop) :
    ∃ B : Book M, IsTower D B ∧
      (∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ D.T →
        (∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
          Nice d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s (M.extend _ hK).carrier
            (B.rel hβ K)) ∨ CompatibleAt B d A hβ) ∧
      B.Returns d (b3FinSubsetsIn M.carrier (aleph1In M.carrier)) I s ∧
      ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier,
        γ ∈ α ∧ CompatibleAt B d A hα := by
  obtain ⟨Ψ, hΨ, p, hp, h', hex⟩ := h.exists_formula (gchIn_implies_chIn hGCH)
  obtain ⟨B, ht, hB, hR, hB'⟩ := exists_nice_or_book hGCH s (h.niceParams_mem hI) h.index ok hDT hΨ
    hp hex
  refine ⟨B, ht, fun β hβ hT ↦ (hB β hβ hT).imp_right (h' B β hβ).mpr, hR, fun γ hγ ↦ ?_⟩
  obtain ⟨α, hα, hγα, h⟩ := hB' γ hγ
  exact ⟨α, hα, hγα, (h' B α hα).mpr h⟩

end TopologyByExample.Forcing.MixedTower
