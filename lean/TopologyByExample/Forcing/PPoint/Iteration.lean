/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.PPoint.CH
public import TopologyByExample.Forcing.PPoint.LimitPreservation
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.PartitionForcing.Iterate

/-!
# P-points along countable support iterations

Let all iterands of a countable support iteration be proper, and let each of them preserve all
P-points of the model over which it is used. Then the iteration preserves the P-points of the
ground model. At a successor stage pass to the generated ultrafilter twice: the original base still
generates it. Limit stages are a theorem of Blass and Shelah.

If the ground model satisfies the continuum hypothesis, then a preserved P-point is a reaping
family of size at most `ℵ₁` in every proper extension.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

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

namespace ProperIteration

open PartitionForcing

/-- Each P-point of the ground model generates an ultrafilter in all generic extensions. -/
@[expose] def PreservesPPoints (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ U, IsPPointIn N.carrier U → ∀ H (hH : IsGeneric Q H), Generates (N.extend Q hH).carrier U

/-- **P-points in iterations.** If all iterands of a countable support iteration are proper and
preserve P-points, then every P-point of the ground model generates an ultrafilter in the models of
all stages. -/
theorem csIter_generates {κ U : ZFSet.{u}} {S : CSIterSpec M κ} (hprop : CSIterAllProper M S)
    (hS : ∀ γ (hγ : γ ∈ κ) K (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem κ hγ)) K),
      PreservesPPoints (M.extend _ hK) ((csIterStageQ M S hγ).eval hK))
    (hu : IsPPointIn M.carrier U) :
    ∀ β (hβ : β ∈ insert κ κ) (G : Set ZFSet.{u}) (hG : IsGeneric (csIterPoset M S hβ) G),
      Generates (M.extend _ hG).carrier U := by
  refine stage_induction (fun h _ hG ↦ csIter_pPoint_zero S hu h hG)
    (fun γ hγ h ih J hJ ↦ ?_) (fun β hβ hne hl ih G hG ↦ csIter_pPoint_limit S
      hprop hu hβ hne hl (fun k hk _ hK ↦ ih k hk _ _ hK) hG) S
  obtain ⟨K, hK, H, hH, he⟩ := exists_split hγ h hJ
  rw [he]
  have hp := csIter_isProper_of_shelahIH S (ZFSet.mem_insert_of_mem _ hγ)
    (csIter_shelah_extension S hprop (ZFSet.mem_insert_of_mem _ hγ))
  have hk := hu.extend hp hK (ih K hK)
  exact (hk.extend (hprop γ hγ K hK) hH (hS γ hγ K hK _ hk H hH)).generates_of_generated

end ProperIteration

end TopologyByExample.Forcing
