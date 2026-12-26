/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Basic

/-!
# Sequential selection for the reindexed space

Composition with the point bijection transports escaping lists.
Composition with the column map transports neighbourhoods back.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IncidenceTable.View

open TransitiveModel

open StageReflection

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y U : ZFSet.{u}}
  (s : View V Y U)

variable {δ A B f c w : ZFSet.{u}}

/-- A list of point ordinals maps to the corresponding original points. -/
abbrev liftList (A f : ZFSet.{u}) := compFunc A (aleph1In V) Y f s.e

/-- Escaping lists still escape, by injectivity of the reindexing. -/
theorem escapes (he : ENS.Escapes V δ A f) :
    Escapes Y δ A (s.liftList A f) := by
  intro y hy
  obtain ⟨x, hx, rfl⟩ := s.onto hy
  obtain ⟨ε, hε, hu⟩ := he x hx
  refine ⟨ε, hε, fun β hβ h h' ↦ ?_⟩
  obtain ⟨_, _, z, hz, hfz, hez⟩ := pair_mem_compFunc.mp h'
  obtain rfl := s.bij.1.2 _ hz _ hx _ (s.point hx) hez (edge s.bij.1.1 hx)
  exact hu _ hβ h hfz

/-- Read a list of column indices as a list of basic sets. -/
abbrev liftOpen (B c : ZFSet.{u}) := compFunc B (aleph1In V) s.D c s.d

/-- Return a cofinal list of shrinking neighbourhoods on the new point set. -/
theorem neighbourhoods (hf : ZFSet.IsFunc A (aleph1In V) f) (hw : w ∈ aleph1In V)
    (h : Expansion (aleph1In V) Y U δ B (s.liftList A f) (apply s.e w) c) :
    ENS.Neighbourhoods δ B f w (s.liftOpen B c) s.D := by
  have hd : ZFSet.IsFunc (aleph1In V) s.D s.d := retarget s.func (fun _ h ↦ h)
  refine ⟨isFunc_compFunc h.1 hd, ?_, ?_⟩
  · intro β _ x hfx C hc
    obtain ⟨hβ, hx⟩ := ZFSet.pair_mem_prod.mp (hf.1 hfx)
    obtain ⟨_, _, i, hi, hci, hd'⟩ := pair_mem_compFunc.mp hc
    rw [← apply_eq_of_mem (isFunction_of_isFunc hd) hd']
    exact (s.read i hi x hx).mpr (h.2.1 _ (ZFSet.pair_mem_prod.mp (h.1.1 hci)).1 _
      (s.point hx) (pair_mem_compFunc.mpr ⟨hβ, s.point hx, _, hx, hfx, edge s.bij.1.1 hx⟩)
      _ hi hci)
  intro C hc hcw
  obtain ⟨j, hj, rfl⟩ := s.index hc
  obtain ⟨ε, hε, hu⟩ := h.2.2 _ hj ((s.read _ hj _ hw).mp hcw)
  refine ⟨_, hε, fun β hβ hεβ W hW ↦ ?_⟩
  obtain ⟨_, _, i, hi, hci, hd'⟩ := pair_mem_compFunc.mp hW
  rw [← apply_eq_of_mem (isFunction_of_isFunc hd) hd']
  exact s.sub hi hj (hu _ hβ hεβ _ hi hci)

/-- Sequential selection is preserved by this change of point set. -/
theorem selection (h : Selection V (aleph1In V) Y U) : ENS.Selection V s.D := by
  intro δ hδ hl A ha f hm hf he
  have hd := trans aleph1In_mem hδ
  obtain ⟨ha', hu⟩ := ZFSet.mem_sep.mp ha
  obtain ⟨ham, has⟩ := (mem_powersetIn hd).mp ha'
  have hm' := compFunc_mem ham aleph1In_mem s.points hm s.em
  obtain ⟨B, hb, hc, hs, y, hy, c, hcm, hex⟩ := h _ hδ hl _ ham ⟨has, hu⟩ _ hm'
    (isFunc_compFunc hf s.bij.1.1) (s.escapes he)
  obtain ⟨w, hw, rfl⟩ := s.onto hy
  exact ⟨B, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hd).mpr ⟨hb, hc.1⟩, hc.2⟩,
    hs, w, hw, _, compFunc_mem hb aleph1In_mem s.mem hcm s.dm, s.neighbourhoods hf hw hex⟩

/-- The hypotheses required by the simultaneous space forcing. -/
theorem basic (hi : aleph1In V ⊆ Y) (hb : Base (aleph1In V) Y U)
    (h : Selection V (aleph1In V) Y U) : ENS.BasicSpace V s.D :=
  ⟨fun _ ↦ s.subset, s.refine_base hb, s.shrink hb, s.noncompact hb hi, s.selection h⟩

end TopologyByExample.Forcing.IncidenceTable.View
