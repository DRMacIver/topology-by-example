/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Heights
public import TopologyByExample.Forcing.FreeHechler.Name
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Changing one bit outside a submodel

Only prescribe a condition on the left. Then every bit outside the model, after the
agreed initial stage, can be changed. A condition from the model on the left still belongs
to both filters. The distinction matters if an obstruction requires a condition outside
the model, as in the separation principle.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Elementary ForcingPoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {θ K x : ZFSet.{u}}

/-- Membership of a ground parameter in the value of a name agrees if both the parameter
and the name are in the elementary model. -/
theorem Elementary.ForcingModel.mem_eval_iff (h : ForcingModel P θ K)
    (hc : HasCCC M.carrier P) (hg : IsGeneric P G) (hh : IsGeneric P H)
    (hm : ∀ p ∈ K, p ∈ G → p ∈ H) {τ : P.Name} (ht : τ.code ∈ K) (hx : x ∈ K) :
    x ∈ τ.eval hg ↔ x ∈ τ.eval hh := by
  obtain ⟨b, he, hf⟩ := h.exists_bridge hc hg hh hm
  have hx' := ((genericSubmodel_inter_ground M P h.toElemModel h.power h.points h.order h.one
    hg (h.generic hc hg)).mpr hx).1
  have ht' := (mem_genericSubmodel_iff P hg.one_mem).mpr ⟨_, ht, τ.isName, rfl⟩
  have e := b.mem hx' ht'
  rwa [hf x hx, he _ ht τ.isName] at e

/-- If an elementary submodel contains an injection then it recognises its arguments. -/
theorem Elementary.ElemModel.argument {V : Set ZFSet.{u}} [TransitiveModel V]
    {I J e : ZFSet.{u}} (k : ElemModel V θ K) (hi : I ∈ K) (he : e ∈ K)
    (hf : IsInjection I J e) (hx : x ∈ I) (hv : apply e x ∈ K) : x ∈ K := by
  refine k.unique (PureDelta0.pair_mem 0 1 2) [apply e x, e] (by simp [he, hv])
    (k.down (k.member hi) hx) fun y _ ↦ ?_
  change ZFSet.pair y (apply e x) ∈ e ↔ y = x
  have h := pair_apply_mem_of_isFunc hf.1 hx
  exact ⟨fun hy ↦ hf.2 y (ZFSet.pair_mem_prod.mp (hf.1.1 hy)).1 x hx _
    (apply_mem_codomain hf.1 hx) hy h, fun hy ↦ hy ▸ h⟩

namespace Book

variable {B : Book M} {A γ p e : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- One bit at each countable ordinal from the stages listed by `e`. -/
noncomputable def testName (B : Book M) (he : e ∈ M.carrier) : (B.poset B.index_top).Name :=
  let P := B.poset B.index_top
  (P.checkName aleph1In_mem).separate
    (fun | 0 => P.checkName he | _ + 1 => B.bitName)
    (Φ := fun _ _ ρ ↦ apply (ρ 1) (ρ 0) ∈ ρ 2) (by uform_auto)

/-- The test set is the preimage of the positive bits along the chosen sequence. -/
theorem mem_testName (he : e ∈ M.carrier) (hg : IsGeneric (B.poset B.index_top) G) :
    x ∈ (B.testName he).eval hg ↔ x ∈ W ∧ apply e x ∈ B.bitName.eval hg := by
  rw [testName, Name.eval_separate, Name.eval_checkName, ZFSet.mem_sep]
  change x ∈ W ∧ apply (((B.poset B.index_top).checkName he).eval hg) x ∈ B.bitName.eval hg ↔ _
  rw [Name.eval_checkName]

/-- Lift a name at a stage to a name whose value is fixed by that initial segment. -/
theorem early_name (hg : IsGeneric (B.poset B.index_top) G) (hγ : B.Index γ)
    (hx : x ∈ (M.extend _ (res_generic B.index_top hγ (B.index_subset hγ) hg)).carrier) :
    ∃ τ : (B.poset B.index_top).Name, ∀ L, ∀ hl : IsGeneric (B.poset B.index_top) L,
      B.res L γ = B.res G γ → τ.eval hl = x := by
  obtain ⟨σ, hσ, hn, rfl⟩ := hx
  refine ⟨⟨σ, hσ, isName_of_subset (domain_mono B.index_top hγ (B.index_subset hγ)) hn⟩,
    fun L hl he ↦ ?_⟩
  change val L σ = _
  exact val_eq_of_inter_eq he hn

/-- Prescribing a condition on only one side removes all finite exceptions. -/
theorem HasPresentations.opposite (h : B.HasPresentations A) (k : B.Submodel A θ K)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β) (hγ : B.Index γ)
    (hg : IsGeneric (B.poset B.index_top) G) (hp : p ∈ G) (he : e ∈ M.carrier)
    (hi : IsInjection W (ZFSet.sep (γ ⊆ ·) (aleph2In M.carrier)) e)
    (hek : e ∈ K) (hx : x ∈ W) (hxk : x ∉ K) :
    ∃ L R, ∃ hl : IsGeneric (B.poset B.index_top) L, ∃ hr : IsGeneric (B.poset B.index_top) R,
      p ∈ L ∧ B.res L γ = B.res G γ ∧ B.res R γ = B.res G γ ∧ (∀ q ∈ K, q ∈ L → q ∈ R) ∧
        ¬ (x ∈ (B.testName he).eval hl ↔ x ∈ (B.testName he).eval hr) := by
  have hs := B.index_subset hγ
  let L := B.res G γ
  have hl := res_generic B.index_top hγ hs hg
  have hm := restrict_mem_res B.index_top hγ hs hg hp
  have ht : B.Flips K γ ∅ γ L L := fun _ hβ ↦
    ⟨fun _ _ _ ↦ Iff.rfl, fun hs ↦ (ZFSet.mem_irrefl _ (hs hβ)).elim⟩
  have ha : B.Aligned A ∅ := fun _ _ _ hx ↦ (ZFSet.notMem_empty _ hx).elim
  have h0 := empty_mem_fsDomain (B.index_mem B.index_top)
  obtain ⟨U, V, hu, hv, e₁, e₂, hm1, -, t⟩ := (h.coupling k ha good γ).extend B.index_top hγ
    (fun _ h ↦ h) hs hl hl ht (hg.subset hp) h0 (.inr (.inl rfl)) hm
    (by rw [restrict_empty_left]; exact hl.one_mem)
  refine ⟨U, V, hu, hv, hm1, e₁, e₂,
    k.transfer B.index_top hu hv (fun _ hβ h i hi ↦ ((t _ hβ).1 h i hi).mp), ?_⟩
  obtain ⟨hβ, hsub⟩ := ZFSet.mem_sep.mp (apply_mem_codomain hi.1 hx)
  rw [mem_testName he hu, mem_testName he hv, and_iff_right hx, and_iff_right hx,
    B.mem_bitName hu hβ, B.mem_bitName hv hβ]
  exact (t _ hβ).2 hsub (fun h ↦ hxk (k.argument k.first hek hi hx h))
    (by rw [dom_empty]; exact ZFSet.notMem_empty _)

end Book
end TopologyByExample.Forcing
