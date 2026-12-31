/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.CatchStep
public import TopologyByExample.Forcing.RandomTreeIteration.LabelBook

/-!
# Catching with labels at a tower or trace stage

Tower amalgamation uses all earlier stages. At a free stage with countable traces
it suffices to know that the rows still catch at the preceding stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M M₀ : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {D : MixedTower.Code.{u}} {d : EscapeData.{u}} {β r E : ZFSet.{u}}

/-- The successor step shared by the proofs about runs and about unboundedness. -/
theorem MixedTower.catches_step (ok : D.Ok M.carrier) (hd : D.Full M.carrier)
    (ht : IsTower D B) (h : CohenExtension M₀ M d) (hr : r ∈ M.carrier) (he : E ∈ M.carrier)
    (he' : ∀ e ∈ E, e ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hs : Spined M.carrier (aleph1In M.carrier) (ZFSet.prod ZFSet.omega ZFSet.omega) r E)
    (hβ : β ∈ aleph2In M.carrier) (hg : B.Good β)
    (hf : β ∉ D.T → ∀ K, IsGeneric (B.poset (B.index_lt hβ)) K →
      CountableTraces (aleph1In M.carrier) (B.rel hβ K))
    (ih : ∀ γ, ∀ hγ : B.Index γ, γ ⊆ β → ∀ K, ∀ hK : IsGeneric (B.poset hγ) K,
      CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hK).carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) :
    CatchesLabelled (aleph1In M.carrier) d.Z d.F r E (M.extend _ hG).carrier := by
  by_cases hn : β ∈ D.T
  · exact catchesLabelled_tower_succ ok hd ht hβ hn h.data.Z h.data.F (fun _ ↦ h.exists_bound)
      (fun y _ _ hk ↦ h.sdiff_mem hk y) hr he hs ih hG
  have hi := B.index_lt hβ
  have hk := Book.res_generic (B.index_succ hβ) hi (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
  have hm : M.carrier ⊆ (M.extend _ hk).carrier := subset_genericExtension _ hk.one_mem
  exact Book.catchesLabelled_succ h.data.Z h.data.F hβ hg hG hk (hm hr) (hm he)
    (Book.keepsLabels_of_traces hβ hg hk (hf hn _ hk) (prod_mem omega_mem omega_mem)
      h.data.Z h.data.F h.isCountableIn_questions (hm hr) he' (ih β hi (fun _ h ↦ h) _ hk))

end TopologyByExample.Forcing
