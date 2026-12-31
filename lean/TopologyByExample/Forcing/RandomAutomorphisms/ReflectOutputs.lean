/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.OutputCodes
import TopologyByExample.Forcing.RandomAutomorphisms.CommonCoordinates

/-!
# Reflecting clopen names to a closed stage

Choose a stage of uncountable cofinality closed for the enumeration of names and the
two functions giving the outputs. The codes below the stage are evaluated identically
there and at the end. These names suffice to list all the reals of that stage, so the
restricted action on clopen names is a function in the stage model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.Book Forcing.MillerReflect Forcing.FSFrame IndependentSplitting TrivialAutomorphisms

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  {V U : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel U]
  {κ a F α β E s D f g z : ZFSet.{u}}

private theorem mem_outputs_of_mem (hκ : κ ∈ U) (hs : U ⊆ V) (hz : z ∈ U)
    (ho : z ∈ outputs V κ) : z ∈ outputs U κ := by
  obtain ⟨e, -, hi, r, hr, rfl⟩ := (mem_outputs (hs hκ)).mp ho
  have he := fst_mem_of_mem hz
  have hr' := snd_mem_of_mem hz
  rw [pairFst_pair] at he
  rw [pairSnd_pair] at hr'
  exact (mem_outputs hκ).mpr ⟨_, he, hi, _,
    (mem_powersetIn omega_mem).mpr ⟨hr', ((mem_powersetIn omega_mem).mp hr).2⟩, rfl⟩

private theorem exists_restriction (h : GroundMap V κ a F) (hκ : κ ∈ U)
    (hs : U ⊆ V) (hα : α ∈ U) (hE : E ∈ U) (hgs : s ∈ U)
    (hD : D ∈ U) (hf : f ∈ U) (hg : g ∈ U)
    (hreal : ∀ r ∈ powersetIn U ZFSet.omega, ∃ i ∈ α, realAt E s i = r)
    (hout : ∀ i ∈ α, outputAt κ E s D f g i = apply F (realAt E s i)) :
    ∃ L, GroundMap U κ a L ∧ ∀ r ∈ powersetIn U ZFSet.omega, apply L r = apply F r := by
  have hm {r} (hr : r ∈ powersetIn U ZFSet.omega) : r ∈ powersetIn V ZFSet.omega :=
    let ⟨hr, hsub⟩ := (mem_powersetIn omega_mem).mp hr
    (mem_powersetIn omega_mem).mpr ⟨hs hr, hsub⟩
  obtain ⟨L, hL, hLf, hLv⟩ := exists_selector_of_definable (powersetIn_mem omega_mem)
    (outputs_mem hκ)
    (P := fun r z ↦ ∃ i ∈ α, realAt E s i = r ∧ outputAt κ E s D f g i = z)
    (.bex' (.const hα) (.and (.eq' (defTerm_realAt hE hgs (.var 0)) (.var 1))
      (.eq' (defTerm_outputAt hκ hE hgs hD hf hg (.var 0)) (.var 2)))) fun r hr ↦ by
      obtain ⟨i, hi, rfl⟩ := hreal r hr
      have hiU := trans hα hi
      have hO := (defTerm_outputAt hκ hE hgs hD hf hg (.const hiU)).mem
        (fun _ ↦ ∅) fun _ ↦ empty_mem U
      refine ⟨_, mem_outputs_of_mem hκ hs hO ?_, i, hi, rfl, rfl⟩
      rw [hout i hi]
      exact apply_mem_codomain h.func (hm hr)
  have he (r) (hr : r ∈ powersetIn U ZFSet.omega) : apply L r = apply F r := by
    obtain ⟨i, hi, rfl, hv⟩ := hLv r hr
    exact hv.symm.trans (hout i hi)
  refine ⟨L, ⟨hL, hLf, ?_⟩, he⟩
  intro r hr t ht heq
  rw [he _ hr, he _ ht, h.congr _ (hm hr) _ (hm ht) heq]

private theorem closure_under (hf : f ∈ V)
    (hff : ZFSet.IsFunc (aleph2In V) (aleph2In V) f) :
    ClosureTest V (fun x y ↦ ∀ i ∈ x, ∃ j ∈ y, ZFSet.pair i j ∈ f) :=
  ClosureTest.of_bound (R := fun i j ↦ ZFSet.pair i j ∈ f) (by zfdef)
    fun i hi ↦ ⟨_, apply_mem_codomain hff hi, (pair_mem_iff_eq_apply hff hi).mpr rfl⟩

/-- Every ground map of the last model restricts internally to an arbitrarily late
stage of uncountable cofinality. -/
theorem exists_restriction_stage [Book.Ccc B] (hG : IsGeneric (B.poset B.index_top) G)
    (hκ : κ ∈ M.carrier) (hGCH : GCHIn M.carrier) (hCH : CHIn M.carrier)
    (h : GroundMap (St hG B.index_top) κ a F) (hβ : β ∈ aleph2In M.carrier) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), β ∈ α ∧ CountablyBounded M.carrier α ∧
      ∃ L, GroundMap (St hG (B.index_lt hα)) κ a L ∧
        ∀ r ∈ powersetIn (St hG (B.index_lt hα)) ZFSet.omega, apply L r = apply F r := by
  obtain ⟨E, hE⟩ := exists_realNames hGCH
  obtain ⟨D, f, g, hc⟩ := exists_outputCodes hG hκ hE h
  have hP := (hE.closureTest hCH).and
    ((closure_under hc.memF hc.funcF).and (closure_under hc.memG hc.funcG))
  obtain ⟨α, hα, hβα, hb, hcl⟩ := hP.exists_closed hβ
  have hs := ground_subset hG (B.index_lt hα)
  have hαs := isOrdinal_aleph2In.isTransitive _ hα
  have hr : ClosedFor (RealClosed M.carrier E) α := hcl.mono fun _ _ h ↦ h.1
  refine ⟨α, hα, hβα, hb, exists_restriction h (hs hκ)
    (st_mono hG B.index_top (B.index_lt hα) hαs)
    (hs (trans aleph2In_mem hα)) (hs hE.mem) (gs_mem hG (B.index_lt hα))
    (hs hc.memD) (hs hc.memF) (hs hc.memG) ?_ ?_⟩
  · intro r hr'
    obtain ⟨hrM, hrs⟩ := (mem_powersetIn omega_mem).mp hr'
    exact hE.exists_realAt_stage hG hα hb hr hrM hrs
  · intro i hi
    obtain ⟨γ, -, hiγ, -, hf, hg⟩ := hcl i hi
    obtain ⟨j, hj, hij⟩ := hf i hiγ
    obtain ⟨k, hk, hik⟩ := hg i hiγ
    obtain rfl := (pair_mem_iff_eq_apply hc.funcF (hαs hi)).mp hij
    obtain rfl := (pair_mem_iff_eq_apply hc.funcG (hαs hi)).mp hik
    rw [hE.realAt_stage hG hα hr hi, ← hc.value i (hαs hi), outputAt, outputAt,
      hE.realAt_stage hG hα hr hj, hE.realAt_stage hG hα hr hk]

end TopologyByExample.RandomAutomorphisms
