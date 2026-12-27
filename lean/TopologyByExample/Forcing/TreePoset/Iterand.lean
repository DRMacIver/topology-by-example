/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Guarded
public import TopologyByExample.Forcing.Iteration.Iterand.Uniform
public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.Forcing.TreePoset.Stage

/-!
# The iterand of the tree poset

The countable support iteration of the tree poset. The iterand is the tree poset of the preceding
extension if `ω₁` is preserved, and otherwise the poset with one condition.

* `orderPoset`: the iterand.
* `iterSpec`: the iteration.
* `stage_eval_eq_treePoset`: at the stages which preserve `ω₁` the iterand is the tree poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePoset

open TransitiveModel PPointLimit Iterand

/-- The pair of two empty sets is uniformly definable. -/
theorem uniform_pair_empty : Uniform.{u} fun _ _ ρ ↦ ρ 0 = ZFSet.pair ∅ ∅ := by
  refine (Uniform.bounded (PureDelta0.bex_pair 0 ((PureDelta0.isEmpty 1).and
    (PureDelta0.isEmpty 0)))).of_iff fun _ _ ρ _ ↦ ⟨?_, fun h ↦ ⟨∅, ∅, h, rfl, rfl⟩⟩
  rintro ⟨x, y, h, hx, hy⟩
  exact h.trans (congrArg₂ _ hx hy)

/-- If the order and the largest condition of a poset are given by formulas, then there is a formula
for the order of the poset which is used only if a given set is `ω₁`. -/
theorem Uniform.guarded {Q : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], ForcingPoset V}
    (h : Uniform fun V _ ρ ↦ (Q V).Le (ρ 0) (ρ 1)) (h1 : Uniform fun V _ ρ ↦ ρ 0 = (Q V).one) :
    Uniform fun V _ ρ ↦ (ForcingPoset.guarded (ρ 2 = aleph1In V) (Q V)).Le (ρ 0) (ρ 1) := by
  have h2 : Uniform.{u} fun V _ ρ ↦ ρ 2 = aleph1In V := uniform_aleph1.reindex fun _ ↦ 2
  exact ((h2.and h).or (h2.not.and ((h1.reindex fun _ ↦ 0).and (h1.reindex fun _ ↦ 1)))).of_iff
    fun _ _ _ _ ↦ ForcingPoset.guarded_le_iff.symm

/-- The tree poset if `w` is `ω₁`, and otherwise the poset with one condition. -/
def orderPoset (V : Set ZFSet.{u}) [TransitiveModel V] (w : ZFSet.{u}) : ForcingPoset V :=
  .guarded (w = aleph1In V) (treePoset V)

/-- For the correct value of `ω₁`, `orderPoset` is the tree poset. -/
theorem orderPoset_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] :
    orderPoset V (aleph1In V) = treePoset V := ForcingPoset.guarded_of rfl

/-- A name for the largest condition. -/
def stageOne : ZFSet.{u} := opairName ∅ ∅ ∅

/-- The name of the largest condition is in the model. -/
theorem stageOne_mem {M : Set ZFSet.{u}} [TransitiveModel M] : stageOne.{u} ∈ M :=
  have h0 := empty_mem M
  opairName_mem h0 h0 h0

/-- The value of the name of the largest condition. -/
theorem val_stageOne {G : Set ZFSet.{u}} (h0 : ∅ ∈ G) : val G stageOne.{u} = ZFSet.pair ∅ ∅ := by
  rw [stageOne, val_opairName h0, val_empty]

variable (M : CTM.{u})

/-- The formula for the order of the iterand. Its parameter is the first uncountable ordinal of the
ground model. -/
def orderFormula : OrderFormula M.carrier where
  form V _ ρ := (orderPoset V (ρ 2)).Le (ρ 0) (ρ 1)
  par _ := aleph1In M.carrier
  uniform := uniform_le.guarded uniform_pair_empty
  par_mem _ := aleph1In_mem

/-- **The iterand.** The tree poset of the extension by the preceding forcing. -/
def iterand : Iterand M :=
  (orderFormula M).iterand (one := stageOne) (fun N _ ↦ orderPoset N (aleph1In M.carrier))
    (fun _ _ _ _ _ _ _ _ _ _ _ ↦ Iff.rfl) pool_mem definable_pool isName_pool
    (fun hP _ ↦ mem_pairN.mpr
      ⟨∅, (mem_powN hP (nodeN_mem hP)).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, ∅,
        (mem_powN hP (powN_mem hP (promN_mem hP))).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩, rfl⟩)
    (fun _ _ _ h0 ↦ ForcingPoset.guarded_one.trans (val_stageOne h0).symm)
    fun P ho σ hσ hσn ↦ by
      have hP := P.P_mem
      have h0P : (∅ : ZFSet.{u}) ∈ P.P := ho ▸ P.one_mem_P
      obtain ⟨τ, hτ, hv⟩ := exists_pairN M ho (nodeN_mem hP) (fun _ ↦ isName_nodeN hP h0P)
        (powN_mem hP (promN_mem hP)) (fun _ ↦ isName_powN hP (promN_mem hP) fun _ ↦
          isName_promN hP h0P) hσ hσn
      refine ⟨τ, hτ, fun {G} hG hm ↦ ?_⟩
      rcases ForcingPoset.mem_guarded.mp hm with ⟨h1, hc⟩ | ⟨-, he⟩
      · obtain ⟨a, F, he⟩ := exists_of_mem_conds hc
        obtain ⟨⟨-, ha, -⟩, ⟨-, hF, -⟩, -⟩ := pair_mem_conds.mp (he ▸ hc)
        exact hv G hG a F he
          (fun x hx ↦ covers_nodeN M ho hG h1.symm x (ha hx))
          fun x hx ↦ covers_proms M ho hG h1.symm x (hF hx)
      · exact hv G hG ∅ ∅ he (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim

variable {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ)

/-- The countable support iteration of the tree poset, of any length in the model. -/
def iterSpec : CSIterSpec M κ := (iterand M).spec hκ ho

variable {M} in
/-- At the stages which preserve `ω₁` the iterand is the tree poset. -/
theorem stage_eval_eq_treePoset {β : ZFSet.{u}} (hβ : β ∈ κ) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (iterSpec M hκ ho) (ZFSet.mem_insert_of_mem _ hβ)) K)
    (h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier) :
    (csIterStageQ M (iterSpec M hκ ho) hβ).eval hK = treePoset (M.extend _ hK).carrier :=
  ((iterand M).stage_eval_eq hκ ho hβ hK).trans (ForcingPoset.guarded_of h1.symm)

end TopologyByExample.Forcing.TreePoset
