/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.PPoint
public import TopologyByExample.Forcing.Miller.IterSuccessor
public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.PPoint.CH

/-!
# A reaping family from a preserved ground-model P-point

At each successor, passing to the generated ultrafilter twice is enough
to recover the original ground family as a base. Properness keeps the
cardinal bound on that family unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open PPointLimit TransitiveModel

variable {M : CTM.{u}} {U : ZFSet.{u}}

/-- Generation of an ultrafilter by its original base is transitive. -/
theorem IsPPointIn.generates_of_generated {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W]
    (h : IsPPointIn W (generatedPPoint W (generatedPPoint V U))) :
    Generates W U := by
  intro x hx hsub
  rcases h.dichotomy hx hsub with hx | hx
  · obtain ⟨a, ha, hs⟩ := (mem_generatedPPoint.mp hx).2.2
    obtain ⟨b, hb, ht⟩ := (mem_generatedPPoint.mp ha).2.2
    exact ⟨b, hb, .inl fun _ hk ↦ hs (ht hk)⟩
  obtain ⟨a, ha, hs⟩ := (mem_generatedPPoint.mp hx).2.2
  obtain ⟨b, hb, ht⟩ := (mem_generatedPPoint.mp ha).2.2
  refine ⟨b, hb, .inr ?_⟩
  ext i
  simp only [ZFSet.notMem_empty, iff_false, ZFSet.mem_inter]
  exact fun hi ↦ (ZFSet.mem_sdiff.mp (hs (ht hi.1))).2 hi.2

/-- The empty iteration has no new subsets of ω. -/
theorem csIter_pPoint_zero {κ : ZFSet.{u}} (S : CSIterSpec M κ)
    (hu : IsPPointIn M.carrier U) (h₀ : (∅ : ZFSet.{u}) ∈ insert κ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M S h₀) G) :
    Generates (M.extend _ hG).carrier U := by
  have eq (p : ZFSet.{u}) : p ∈ ({∅} : ZFSet.{u}) ↔ p ∈ G := by
    rw [ZFSet.mem_singleton]
    refine ⟨fun e ↦ e.symm ▸ (show (∅ : ZFSet.{u}) ∈ G from hG.one_mem), fun hp ↦ ?_⟩
    have h := (mem_csIterP S h₀).mp (hG.subset hp)
    ext z
    simp only [ZFSet.notMem_empty, iff_false]
    intro hz
    obtain ⟨γ, v, rfl⟩ := h.2.1.1 z hz
    exact ZFSet.notMem_empty γ (h.2.2.1 (mem_dom.mpr ⟨v, hz⟩))
  rintro x ⟨τ, hτ, _, rfl⟩ hx
  have hm := val_mem_of_transitiveModel (singleton_mem (empty_mem M.carrier)) eq hτ
  rcases hu.dichotomy hm hx with h | h
  · exact ⟨_, h, .inl fun _ hk ↦ hk⟩
  refine ⟨_, h, .inr ?_⟩
  ext i
  simp only [ZFSet.notMem_empty, iff_false, ZFSet.mem_inter]
  exact fun hi ↦ (ZFSet.mem_sdiff.mp hi.1).2 hi.2

/-- The successor step in the Miller iteration. -/
theorem millerIter_pPoint_succ (hu : IsPPointIn M.carrier U)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hs : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (he : Earlier (millerIterSpec M) hs U)
    {J : Set ZFSet.{u}} (hJ : IsGeneric (csIterPoset M (millerIterSpec M) hs) J) :
    Generates (M.extend _ hJ).carrier U := by
  let S := millerIterSpec M
  have hi := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hK := csIter_generic_restrict S hi hs (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hJ
  have hp := csIter_isProper_of_shelahIH S hi
    (csIter_shelah_extension S (millerIterSpec_allProper M) hi)
  have hk := hu.extend hp hK (he α (ZFSet.mem_insert _ _) _ hK)
  obtain ⟨H, hH, heq⟩ := millerIter_succ_split M hα hs hJ
  rw [heq]
  exact (hk.extend_miller hH).generates_of_generated

/-- Under CH the old base has cardinality at most ℵ₁ in any proper
extension, so preservation gives a small reaping family. -/
theorem IsPPointIn.reaping (hu : IsPPointIn M.carrier U) (hCH : CHIn M.carrier)
    {Q : ForcingPoset M.carrier} (hp : IsProperIn M.carrier Q)
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G)
    (hg : Generates (M.extend _ hG).carrier U) : MillerReapingIn (M.extend _ hG).carrier := by
  have hs := subset_genericExtension Q hG.one_mem
  refine ⟨U, hs hu.mem, ?_, fun _ h ↦ hu.infinite h, fun x hx ↦ ?_⟩
  · have hw : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
    have hu' : U ⊆ powersetIn M.carrier ZFSet.omega :=
      fun _ h ↦ (mem_powersetIn hw).mpr ⟨hu.mem_model h, hu.subset h⟩
    obtain ⟨f, hf, hfun⟩ := hasInjectionIn_trans hu.mem (powersetIn_mem hw) aleph1In_mem
      (hasInjectionIn_of_subset hu.mem hu') hCH
    rw [proper_preserves_aleph1 M Q hp hG]
    exact ⟨f, hs hf, hfun⟩
  · obtain ⟨hm, hx⟩ := (mem_powersetIn (show ZFSet.omega.{u} ∈ (M.extend _ hG).carrier from
      TransitiveModel.omega_mem)).mp hx
    exact hg x hm hx

end TopologyByExample.Forcing
