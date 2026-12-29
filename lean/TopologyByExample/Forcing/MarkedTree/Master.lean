/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MarkedTree.Successor
import TopologyByExample.Forcing.LaverHitting.Successor
import TopologyByExample.Forcing.ProperPreservation.Stages

/-!
# Masters in reflecting frames

The marked ancestor requirement is a condition on the choice of the initial
submodel. It need not hold for all submodels. In a reflecting frame it is
preserved together with the isomorphism condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MarkedTree

open TransitiveModel

open PPointLimit PPointLimit.Setup RandomGuess ProperIteration

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)}
  {θ N N' h i j δ A q q' k l β w B p v s γ : ZFSet.{u}}
  {hk : k ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hl : l ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}
  {hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)}

open PartitionForcing PartitionTight

variable {T : ZFSet.{u}}

/-- An iteration of orders preserving the marked tree. -/
def AllStable (S : CSIterSpec M (aleph2In M.carrier)) (T : ZFSet.{u}) : Prop :=
  ∀ γ (hγ : γ ∈ aleph2In M.carrier), ∀ G (hG : IsGeneric (P S (ZFSet.mem_insert_of_mem _ hγ)) G),
    aleph1In (M.extend _ hG).carrier = aleph1In M.carrier →
    Stable T ((csIterStageQ M S hγ).eval hG)

/-- The local condition on submodels used to begin the induction. -/
def Reflecting (V : Set ZFSet.{u}) [TransitiveModel V] (T N : ZFSet.{u}) : Prop :=
  Reflects N (Model.height V N) (ancestors T (Model.height V N))

/-- The frame contains the tree and its height has the desired reflection property. -/
structure Special (S : CSIterSpec M (aleph2In M.carrier)) (T θ N N' h i j : ZFSet.{u}) : Prop
    extends Frame S θ N N' h i j where
  card : aleph1In M.carrier ∈ N
  tree : T ∈ N
  reflects : Reflecting M.carrier T N

namespace Special

variable (C : Special S T θ N N' h i j)

include C

theorem model : Model M.carrier θ N := ⟨C.iso.mem, C.iso.regular, C.iso.large, C.iso.left⟩

theorem context : Context S θ N N' h i j (Model.height M.carrier N)
    (ancestors T (Model.height M.carrier N)) :=
  ⟨C.toFrame, C.card, C.model.height_mem, ancestors_mem (C.model.trans C.tree)
    (trans aleph1In_mem C.model.height_mem), fun _ hx ↦
      (ZFSet.mem_inter.mp (mem_ancestors.mp hx).1).1⟩

theorem extends_stage (hS : AllStable S T) (hβi : β ⊆ i) (hβN : β ∈ N) :
    Extends S N h i (Model.height M.carrier N) (ancestors T (Model.height M.carrier N)) hβ := by
  refine stage_induction_of_limit (C := fun b hb ↦ b ⊆ i → b ∈ N →
    Extends S N h i (Model.height M.carrier N) (ancestors T (Model.height M.carrier N)) hb)
    ?_ ?_ S β hβ hβi hβN
  · intro b hb hs ih hbi hbN
    have hbg := hbi (ZFSet.mem_insert _ _)
    have hm := LaverHitting.predecessor C.model hbN
    intro k q p hk
    exact extends_succ (hs := hs) C.context rfl C.tree hb hbg hm hbN (hS b hb) (ih
      (C.ord_i.isTransitive _ hbg) hm) hk
  · intro b hb hl ih hbi hbN k q p hk
    exact Limit.extends_limit (hβ := hb) C.context hbi hbN hl (fun l h hlt ↦ ih l hlt h
      (((csIter_isOrdinal S hb).isTransitive _ hlt).trans hbi)) hk

private theorem zero (h0 : (∅ : ZFSet.{u}) ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    IsNGenericIn M.carrier (P S h0) N ∅ ∧
    Paired S N h i (Model.height M.carrier N) (ancestors T (Model.height M.carrier N)) h0 ∅ := by
  have hm := C.model
  have hne : ∃ a, a ∈ N := ⟨_, C.card⟩
  have he : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 hne
  have he' : (∅ : ZFSet.{u}) ∈ N' :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega C.iso.right.2.2 ⟨_, C.right_mem⟩
  have hp : ∅ ∈ (P S h0).P := (P S h0).one_mem_P
  refine ⟨⟨hp, ?_⟩, ?_, ?_⟩
  · intro D _ _ hd v hv
    obtain ⟨p, hpD, hpv⟩ := hd _ hv.mem_left
    have hpN : p ∈ N := (stage_zero hpv.mem_left).symm ▸ he
    exact ⟨p, ZFSet.mem_inter.mpr ⟨hpD, hpN⟩, p, hpv.mem_left, hpv, .refl hpv.mem_left⟩
  · intro D hD p hP hd v _ hv _
    obtain rfl := stage_zero hP
    have hκ := C.card
    have hX : ZFSet.sep (fun a ↦ ZFSet.pair ∅ a ∈ D) (aleph1In M.carrier) ∈ N :=
      sep_mem_model hm hκ (by bdef hne)
    obtain ⟨a, ha, hz⟩ := C.reflects _ hX (ZFSet.mem_sep.mpr ⟨hm.height_mem, hd⟩)
    exact ⟨a, ha, ∅, hp, (ZFSet.mem_sep.mp hz).2, v, hv.mem_left, .refl hv.mem_left, hv⟩
  intro γ hγ _ _ hs
  obtain rfl : γ = ∅ := (ZFSet.eq_empty γ).mpr fun x hx ↦ ZFSet.notMem_empty x (hs hx)
  intro a _ ha v _ hva
  obtain rfl := stage_zero (S := S) (h := h0) ha
  rwa [C.fix ∅ he he']

/-- Below the common cut, there are generic conditions that move the filter
and preserve reflection. -/
theorem exists_paired (hS : AllStable S T) (hβi : β ⊆ i) (hβN : β ∈ N)
    (hp : p ∈ (P S hβ).P) (hpN : p ∈ N) :
    ∃ r, (P S hβ).Le r p ∧ IsNGenericIn M.carrier (P S hβ) N r ∧
      Paired S N h i (Model.height M.carrier N) (ancestors T (Model.height M.carrier N)) hβ r := by
  have h0 := ProperPreservation.zero_stage S
  have he : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem C.iso.mem C.iso.regular C.iso.omega
    C.iso.left.2.2 ⟨_, hβN⟩
  obtain ⟨hg, hm⟩ := C.zero h0
  obtain ⟨r, hr, hrm⟩ := C.extends_stage hS hβi hβN h0 (ZFSet.empty_subset _) he hg hm hpN hp
  refine ⟨r, hr.2.2 _ hr.2.1.1 (.refl hr.2.1.1) ?_, hr.2.1, hrm⟩
  rw [stage_zero (res_mem h0 hp)]
  exact (P S hβ).le_one _ hr.2.1.1

end Special

end TopologyByExample.Forcing.MarkedTree
