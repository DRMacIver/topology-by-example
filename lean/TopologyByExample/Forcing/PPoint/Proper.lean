/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.Basic
public import TopologyByExample.Forcing.Proper.CountableCover
import TopologyByExample.Forcing.Internal.Selector

/-!
# Generating a P-point in a proper forcing extension

Every internal countable family of sets from the generated filter can be
refined by a family from U that is countable already in the ground model.
Its ground-model pseudointersection works in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The countable covering property suffices for preservation, provided
each new subset of ω contains or misses some old filter member. -/
theorem IsPPointIn.of_cover {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    {U : ZFSet.{u}} (hu : IsPPointIn M U) (hMN : M ⊆ N)
    (hc : ∀ C ∈ N, C ⊆ U → IsCountableIn N C →
      ∃ B ∈ M, IsCountableIn M B ∧ C ⊆ B)
    (hd : ∀ X ∈ N, X ⊆ ZFSet.omega → ∃ A ∈ U, A ⊆ X ∨ A ∩ X = ∅) :
    IsPPointIn N (generatedPPoint N U) := by
  have ht := TransitiveModel.trans (M := N)
  have he := TransitiveModel.nonempty (M := N)
  have hw : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hU := hMN hu.mem
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold generatedPPoint
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.powersetIn_mem hw)
    exact (Delta0Pred.bex_const ht hU (Delta0Pred.subset ht he 0 1)).toDefinable
  · intro X hx
    obtain ⟨-, hs, A, ha, hax⟩ := mem_generatedPPoint.mp hx
    refine ⟨hs, fun n hn ↦ ?_⟩
    obtain ⟨k, hk, hnk⟩ := (hu.infinite ha).2 n hn
    exact ⟨k, hax hk, hnk⟩
  · intro X Y hx hy hs hxy
    obtain ⟨-, -, A, ha, hax⟩ := mem_generatedPPoint.mp hx
    exact mem_generatedPPoint.mpr ⟨hy, hs, A, ha, fun _ h ↦ hxy (hax h)⟩
  · intro X Y hx hy
    obtain ⟨hx, hs, A, ha, hax⟩ := mem_generatedPPoint.mp hx
    obtain ⟨hy, -, B, hb, hby⟩ := mem_generatedPPoint.mp hy
    refine mem_generatedPPoint.mpr ⟨TransitiveModel.inter_mem hx hy,
      fun _ h ↦ hs (ZFSet.mem_inter.mp h).1, _, hu.inter ha hb, fun _ h ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.mem_inter.mp h
    exact ZFSet.mem_inter.mpr ⟨hax h₁, hby h₂⟩
  · intro X hx hs
    obtain ⟨A, ha, hax | hax⟩ := hd X hx hs
    · exact .inl (mem_generatedPPoint.mpr ⟨hx, hs, A, ha, hax⟩)
    refine .inr (mem_generatedPPoint.mpr ⟨TransitiveModel.sdiff_mem hw hx,
      fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, A, ha, fun k hk ↦ ?_⟩)
    refine ZFSet.mem_sdiff.mpr ⟨hu.subset ha hk, fun hkx ↦ ?_⟩
    exact ZFSet.notMem_empty k (hax ▸ ZFSet.mem_inter.mpr ⟨hk, hkx⟩)
  intro C hC hcs hcc
  have hd : Definable2 N (fun X A ↦ A ⊆ X) := (Delta0Pred.subset ht he 1 0).toDefinable
  obtain ⟨f, hf, hF, hs⟩ := exists_selector_of_definable hC hU hd
    (fun _ h ↦ (mem_generatedPPoint.mp (hcs h)).2.2)
  have hr : ran f ⊆ U := by
    intro a h
    obtain ⟨k, hk⟩ := mem_ran.mp h
    exact (ZFSet.pair_mem_prod.mp (hF.1 hk)).2
  have hdom := dom_eq_of_isFunc hF
  have hrc := countable_ran_of_isFunction hf (isFunction_of_isFunc hF) (hdom.symm ▸ hcc)
  obtain ⟨B, hB, hbc, hrb⟩ := hc _ (ran_mem hf) hr hrc
  have hbu := TransitiveModel.inter_mem hB hu.mem
  obtain ⟨Y, hy, hys⟩ := hu.pseudo hbu (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
    (isCountableIn_of_subset hbu hB (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hbc)
  refine ⟨Y, mem_generatedPPoint.mpr
    ⟨hu.mem_model hy |> hMN, hu.subset hy, Y, hy, fun _ h ↦ h⟩, fun X hx ↦ ?_⟩
  have hx' : apply f X ∈ ran f :=
    mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hF) (hdom.symm ▸ hx)⟩
  obtain ⟨n, hn, hk⟩ := hys _ (ZFSet.mem_inter.mpr ⟨hrb hx', hr hx'⟩)
  exact ⟨n, hn, fun k h hnk ↦ hs X hx (hk k h hnk)⟩

/-- A P-point which generates an ultrafilter in a proper forcing extension
generates a P-point there. -/
theorem IsPPointIn.extend {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G : Set ZFSet.{u}} {U : ZFSet.{u}} (hu : IsPPointIn M.carrier U)
    (hp : IsProperIn M.carrier P) (hG : IsGeneric P G)
    (hd : ∀ X ∈ (M.extend P hG).carrier, X ⊆ ZFSet.omega →
      ∃ A ∈ U, A ⊆ X ∨ A ∩ X = ∅) :
    IsPPointIn (M.extend P hG).carrier (generatedPPoint (M.extend P hG).carrier U) :=
  hu.of_cover (subset_genericExtension P hG.one_mem)
    (fun _ hc ↦ proper_countable_cover M P hp hG hu.mem hc) hd

end TopologyByExample.Forcing
