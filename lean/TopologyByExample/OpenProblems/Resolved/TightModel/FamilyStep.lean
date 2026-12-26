/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PullSyntax

/-!
# The step of the level recursion

Prescribe the initial family, then require maximality and inclusion
of all tests inherited from the preceding levels.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

variable {γ c : ZFSet.{u}}

/-- Specification for the next family H, starting from L. -/
def Next (c L γ f H : ZFSet.{u}) :=
  D.Full (level D.T γ) (apply c γ) H ∧ (γ = ∅ → H = L) ∧
    ∀ X ∈ V, D.Inherited γ c f X → X ∈ H

/-- The recursion predicate is definable. -/
theorem def_next (hc : c ∈ V) (hl : L ∈ V) : Definable3 V (D.Next c L) := by
  unfold Next
  zfdef [D.def_full, D.def_level, D.def_inherited hc, Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha ↦ D.level_at ha

/-- The step always has a solution along a correct initial segment. -/
theorem next_exists (hm : Merging D.T) (hy : y ∈ D.Y) (hc : c ∈ V)
    (hl : D.Full (level D.T ∅) (apply c ∅) L) (ha : apply c γ ∈ level D.T γ)
    (hf : f ∈ V) (he : D.Earlier γ c f) : ∃ H, D.Next c L γ f H := by
  by_cases h : γ = ∅
  · subst γ
    exact ⟨L, hl, fun _ ↦ rfl, fun _ _ ⟨_, h, _⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩
  have hg := trans aleph1In_mem (D.ht_level ha)
  have ht := D.tests_mem (D.level_at hg) (apply_mem hc hg)
  let X := ZFSet.sep (D.Inherited γ c f) (D.tests (level D.T γ) (apply c γ))
  have hx : X ∈ V := sep_mem_of_definable (by zfdef [D.def_inherited hc]) ht
  have hs (x) : x ∈ X ↔ D.Inherited γ c f x :=
    ⟨fun h ↦ (ZFSet.mem_sep.mp h).2, fun h ↦ ZFSet.mem_sep.mpr ⟨D.inherited_test hm he ha h, h⟩⟩
  obtain ⟨H, hh, hp⟩ := D.extend_earlier hm he ha hy hx hs
  refine ⟨H, hh, fun h' ↦ (h h').elim, ?_⟩
  rintro _ _ ⟨α, hα, w, hw, F, hF, rfl⟩
  exact hp α hα w hw F hF

/-- Common range bound for all level families. -/
def options :=
  powersetIn V (powersetIn V (ZFSet.prod D.T (powersetIn V (ZFSet.prod D.T D.Y))))

/-- The range bound belongs to the model. -/
theorem options_mem : D.options ∈ V :=
  powersetIn_mem (powersetIn_mem (prod_mem D.tree (powersetIn_mem (prod_mem D.tree D.names))))

/-- Every maximal family belongs to this bound. -/
theorem full_option (ha : α ∈ aleph1In V) (hh : D.Full (level D.T α) a H) :
    H ∈ D.options := by
  have hp := prod_mem D.tree D.names
  have hr := prod_mem D.tree (powersetIn_mem hp)
  refine (mem_powersetIn (powersetIn_mem hr)).mpr ⟨hh.mem, fun F hf ↦
    (mem_powersetIn hr).mpr ⟨trans hh.mem hf, fun p h ↦ ?_⟩⟩
  have hsub := ((mem_powersetIn (prod_mem D.tree (D.rows_mem ha))).mp
    (ZFSet.mem_sep.mp (hh.sub hf)).1).2
  obtain ⟨t, ht, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hsub h)
  refine ZFSet.pair_mem_prod.mpr ⟨ht, (mem_powersetIn hp).mpr
    ⟨trans (D.rows_mem ha) hz, fun q hq ↦ ?_⟩⟩
  obtain ⟨v, hv, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((D.row_func ha hz).1 hq)
  exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hv).1, hy⟩

end Chart

end TopologyByExample.Forcing.LevelSelection
