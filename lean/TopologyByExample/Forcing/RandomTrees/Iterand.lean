/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTrees.Definable
public import TopologyByExample.Forcing.RandomTrees.Stage
public import TopologyByExample.Forcing.TreePoset.Iterand

/-!
# The iterand of the poset for all good ideals

The countable support iteration of the poset for all good ideals. The iterand is this poset in the
preceding extension if `ω₁` is preserved, and otherwise the poset with one condition.

* `idealOrderPoset`: the iterand.
* `idealSpec`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel PPointLimit TreePoset Iterand

/-- The poset for all good ideals if `w` is `ω₁`, and otherwise the poset with one condition. -/
def idealOrderPoset (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V :=
  .guarded (w = aleph1In V) (idealPoset V)

/-- For the correct value of `ω₁`, `idealOrderPoset` is the poset for all good ideals. -/
theorem idealOrderPoset_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] :
    idealOrderPoset V (aleph1In V) = idealPoset V := ForcingPoset.guarded_of rfl

variable (M : CTM.{u})

/-- The formula for the order of the iterand. Its parameter is the first uncountable ordinal of the
ground model. -/
def idealFormula : OrderFormula M.carrier where
  form V _ ρ := (idealOrderPoset V (ρ 2)).Le (ρ 0) (ρ 1)
  par _ := aleph1In M.carrier
  uniform := uniform_idealLe.guarded uniform_pair_empty
  par_mem _ := aleph1In_mem

/-- **The iterand.** The poset for all good ideals of the extension by the preceding forcing. -/
def idealIterand : Iterand M :=
  (idealFormula M).iterand (one := stageOne) (fun N _ ↦ idealOrderPoset N (aleph1In M.carrier))
    (fun _ _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl) idealPool_mem definable_idealPool isName_idealPool
    (fun hP _ ↦ mem_pairN.mpr
      ⟨∅, (mem_powN hP (pointN_mem hP)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, ∅,
        (mem_powN hP (promiseN_mem hP)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, rfl⟩)
    (fun _ _ _ h0 ↦ ForcingPoset.guarded_one.trans (val_stageOne h0).symm)
    fun P ho σ hσ hσn ↦ by
      have hP := P.P_mem
      have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      obtain ⟨τ, hτ, hv⟩ := exists_pairN M ho (pointN_mem hP) (fun _ ↦ isName_pointN hP h0P)
        (promiseN_mem hP) (fun _ ↦ isName_promiseN hP h0P) hσ hσn
      refine ⟨τ, hτ, fun {G} hG hm ↦ ?_⟩
      rcases ForcingPoset.mem_guarded.mp hm with ⟨h1, hc⟩ | ⟨-, he⟩
      · obtain ⟨a, F, he⟩ := exists_of_mem_idealConds hc
        obtain ⟨⟨-, ha, -⟩, ⟨-, hF, -⟩, -⟩ := mem_idealConds.mp (he ▸ hc)
        exact hv G hG a F he (fun x hx ↦ covers_pointN M ho hG h1.symm x (ha hx))
          fun x hx ↦ covers_promiseN M ho hG h1.symm x (hF hx)
      · exact hv G hG ∅ ∅ he (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- The countable support iteration of the poset for all good ideals, of any length in the
model. -/
def idealSpec {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) : CSIterSpec M κ :=
  (idealIterand M).spec hκ ho

end TopologyByExample.Forcing.RandomTrees
