/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Laver.AgreementNodeChoice
public import TopologyByExample.Forcing.Laver.AgreementNodeJoin
public import TopologyByExample.Forcing.Laver.AgreementThin

/-!
# Thinning a Laver tree at one node

When a bounded list can be decided by pure extension at each
successor, thin and join the deciding conditions. Apart from a bounded
set of exceptions, each member of the family misses the decisions on
all sufficiently large retained successors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.AgreementNode

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- At one splitting node keep a cofinal set of successors, with a
deciding condition above each retained successor and at most `b`
exceptional members of `X`. The relation `D` codes triples of the form
`(V,(k,a))` consisting of the condition, successor index and list. -/
theorem thin {X T t b B D : ZFSet.{u}}
    (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hT : IsLaverTree M T) (ht : IsLaverStem T t)
    (hb : b ∈ ZFSet.omega) (hB : B ∈ M) (hD : D ∈ M)
    (h : ∀ k ∈ ZFSet.omega, snoc t k ∈ T →
      ∃ V, (laverPoset M).Le V T ∧ IsLaverStem V (snoc t k) ∧
        ∃ a ∈ B, HasInjectionIn M a b ∧ ZFSet.pair V (ZFSet.pair k a) ∈ D) :
    ∃ U, (laverPoset M).Le U T ∧ IsLaverStem U t ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C b ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, N ⊆ k → snoc t k ∈ U →
          ∃ V ∈ laverP M, laverSubtree U (snoc t k) ⊆ V ∧ ∃ a ∈ B,
            ZFSet.pair V (ZFSet.pair k a) ∈ D ∧ apply x k ∉ a := by
  let S := ZFSet.sep (fun k ↦ snoc t k ∈ T) ZFSet.omega
  have hd : Definable1 M (fun k ↦ snoc t k ∈ T) := by
    refine (Delta0Pred.bex_const trans hT.1 (delta0_snoc (trans hT.1 ht.1) 1 0)).toDefinable
      |>.of_iff fun _ _ ↦ ⟨fun ⟨_, hm, he⟩ ↦ (congrArg (· ∈ T) he).mp hm,
        fun h ↦ ⟨_, h, rfl⟩⟩
  have hS : S ∈ M := sep_mem_of_definable hd omega_mem
  have hi : IsInfiniteSubOmega S := by
    refine ⟨ZFSet.sep_subset, fun N hN ↦ ?_⟩
    obtain ⟨k, hk, hNk, hm⟩ := ht.2.2 _ ht.1 (fun _ h ↦ h) _ hN
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hm⟩, hNk⟩
  have hs (k) (hk : k ∈ S) : snoc t k ∈ T := (ZFSet.mem_sep.mp hk).2
  obtain ⟨A, hA, ha, hw⟩ := labels hT ht.1 (trans omega_mem hb) hB hD hS hs
    fun _ hk ↦ h _ (hi.1 hk) (hs _ hk)
  obtain ⟨R, hR, hrs, hri, C, hC, hc, hcb, he⟩ :=
    AgreementThin.thin hX hsub hbd hsep hS hi hA hb fun _ hk ↦ (hw _ hk).1
  obtain ⟨I, hI, F, hF, hf, hg⟩ := conditions hT ht.1 hD hs hA ha
    (fun _ hk ↦ (hw _ hk).2) hR hrs
  have hchild (u) (hu : u ∈ I) : ∃ k ∈ ZFSet.omega, u = snoc t k := by
    obtain ⟨k, hk, hu⟩ := (hI u).mp hu
    exact ⟨k, hri.1 hk, hu⟩
  obtain ⟨hle, hstem, -⟩ := laver_join_succ hT ht.1 hchild (fun N hN ↦ by
    obtain ⟨k, hk, hNk⟩ := hri.2 N hN
    exact ⟨k, hri.1 hk, hNk, (hI _).mpr ⟨k, hk, rfl⟩⟩)
    hF hf (fun _ hu ↦ (hg _ hu).1)
  refine ⟨_, hle, hstem, C, hC, hc, hcb, fun x hx hn ↦ ?_⟩
  obtain ⟨N, hN, hn⟩ := he x hx hn
  refine ⟨N, hN, fun k hk hNk hu ↦ ?_⟩
  obtain ⟨hki, hkf⟩ := subtree_join (hT.2.1 ht.1) hchild hf (fun _ h ↦ (hg _ h).1) hu
  obtain ⟨i, hi, hi', hid⟩ := (hg _ hki).2
  obtain rfl := snoc_inj (hT.2.1 ht.1) hk (hri.1 hi) hi'
  exact ⟨_, apply_mem_codomain hf hki, hkf, _, apply_mem_codomain ha (hrs hi), hid,
    hn _ hi hNk⟩

end TopologyByExample.Forcing.AgreementNode
