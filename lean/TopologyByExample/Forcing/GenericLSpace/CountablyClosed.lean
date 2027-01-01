/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.GenericLSpace.GroundModel
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.FreeBranches.Reflection
import TopologyByExample.Forcing.GenericLSpace.NodeSystems

/-!
# Preserving the nodes of a compact L-space by countably closed forcing

A failure of tightness is witnessed by a triple for each countable ordinal,
subject to pairwise prohibitions. Countable closure reflects this family.
The catching property for the tasks uses just the preservation of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.IsCountablyClosedIn

open TransitiveModel Runs Approximation SubOstaszewski GenericLSpace
open TopologyByExample.Forcing.CompactLSpaces

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {J O C L R S : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

/-- Countably closed forcing preserves tightness of a ground approximation system. -/
theorem preserves_tight (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (h : IsApprox M.carrier J O C L R) (ht : IsTight M.carrier J O L R) :
    IsTight (M.extend P hg).carrier J O L R := by
  intro E hE hs
  rw [countablyClosed_aleph1In_eq M _ hc hg]
  by_contra hn
  have hw : W ∈ M.carrier := aleph1In_mem
  have hJ := h.label_mem
  have hL := h.left_mem
  have hO := h.obj_mem
  have hR := h.right_mem
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension _ hg.one_mem
  let A := ZFSet.sep (fun d ↦ ∃ o ∈ E, ∃ β ∈ W, ∃ t ∈ J,
    d = ZFSet.pair o (ZFSet.pair β t) ∧ ∀ x ∈ E, ¬ Tr L x β t) R
  have hA : A ∈ (M.extend P hg).carrier := by
    have hw' := hsub hw
    have hJ' := hsub hJ
    have hL' := hsub hL
    exact sep_mem_of_definable (by unfold Tr; zfdef) (hsub hR)
  have of_mem {o β t} (ha : Tr A o β t) : o ∈ E ∧ ∀ x ∈ E, ¬ Tr L x β t := by
    obtain ⟨-, o', ho', β', -, t', -, he, hf⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨rfl, e⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨ho', hf⟩
  let request (β d : ZFSet.{u}) := ∃ o ∈ O, ∃ t ∈ J, d = ZFSet.pair o (ZFSet.pair β t)
  have hu (β) (hβ : β ∈ W) : ∃ d ∈ R, request β d ∧ d ∈ A := by
    have hbad : ¬ IsGood J L R E β := fun h' ↦ hn ⟨β, hβ, h'⟩
    unfold IsGood at hbad
    push Not at hbad
    obtain ⟨t, hJt, ⟨o, ho, hr⟩, hf⟩ := hbad
    exact ⟨_, hr, ⟨_, hs ho, _, hJt, rfl⟩, ZFSet.mem_sep.mpr ⟨hr, o, ho, β, hβ, t, hJt, rfl, hf⟩⟩
  let test (c : ZFSet.{u}) := ∀ o ∈ O, ∀ β ∈ W, ∀ t ∈ J, Tr c o β t →
    ∀ x ∈ O, ∀ γ ∈ W, ∀ s ∈ J, Tr c x γ s → ¬ Tr L x β t
  have htst (c) (_ : c ∈ finSubsetsIn M.carrier R)
      (hs : ∀ z ∈ c, ∃ d ∈ R, d ∈ A ∧ d = z) : test c := by
    have sub : c ⊆ A := fun z hz ↦ let ⟨_, _, hd, he⟩ := hs z hz; he ▸ hd
    exact fun _ _ _ _ _ _ h₁ _ _ _ _ _ _ h₂ ↦ (of_mem (sub h₁)).2 _ (of_mem (sub h₂)).1
  obtain ⟨Y, hy, hys, hyu, hyt⟩ := FreeBranches.reflect_family hc hg hR hR
    (R := request) (T := Eq) (L := test) (by unfold request; zfdef) (by zfdef)
    (by unfold test Tr; zfdef) hA hu htst
  let F := ZFSet.sep (fun o ↦ ∃ β ∈ W, ∃ t ∈ J, Tr Y o β t) O
  have hf : F ∈ M.carrier := sep_mem_of_definable (by unfold Tr; zfdef) hO
  obtain ⟨β, hβ, hgood⟩ := ht F hf ZFSet.sep_subset
  obtain ⟨_, hr, ⟨o, ho, t, ht, rfl⟩, h⟩ := hyu β hβ
  have hd := h _ hr rfl
  obtain ⟨x, hx, hl⟩ := hgood t ht ⟨o, ZFSet.mem_sep.mpr ⟨ho, β, hβ, t, ht, hd⟩, hr⟩
  obtain ⟨hx, γ, hγ, s, hsj, hs⟩ := ZFSet.mem_sep.mp hx
  have hpair := insert_mem_finSubsetsIn hy hd (singleton_mem_finSubsetsIn hy hs)
  exact hyt _ (mem_finSubsetsIn_of_finite hR (finite_of_mem_finSubsetsIn hy hpair)
    ((subset_of_mem_finSubsetsIn hy hpair).trans hys)) (subset_of_mem_finSubsetsIn hy hpair)
    o ho β hβ t ht (ZFSet.mem_insert _ _) x hx γ hγ s hsj
    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)) hl

/-- A countably closed extension retains all three properties of the generic nodes. -/
theorem preserves_nodes (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (h : IsGroundNodes M.carrier S) (hs : IsSplittingNodes M.carrier S)
    (ha : CatchesTasks M.carrier S) :
    IsGroundNodes (M.extend P hg).carrier S ∧ IsSplittingNodes (M.extend P hg).carrier S ∧
      CatchesTasks (M.extend P hg).carrier S := by
  let V := (M.extend P hg).carrier
  have hw : W ∈ M.carrier := aleph1In_mem
  have hω := omega_mem (M := M.carrier)
  have he : aleph1In V = W := countablyClosed_aleph1In_eq M _ hc hg
  have hsub : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have ht (b) (hb : b ∈ W) :
      IsTight V (finSeqs ZFSet.omega) (objects M.carrier S b)
        (lefts M.carrier S b) (rights M.carrier S b) :=
    hc.preserves_tight hg (isApprox h.mem (trans hw hb) hs.coherent) (h.tight b hb)
  obtain ⟨p, hp, hpt, ha⟩ := ha
  have hωω := prod_mem hω hω
  have hcc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) :=
    isCountableIn_prod hω hω (hasInjectionIn_refl hω) (hasInjectionIn_refl hω)
  have hfit (e) (he : e ∈ W) : ∃ F ∈ M.carrier, IsExhaustion M.carrier F e ∧
      ∀ k ∈ ZFSet.omega, Catches W (fitRows S W ZFSet.omega F (finSets M.carrier) p e)
        (starts M.carrier k) V := by
    obtain ⟨F, hF, hf, hcatch⟩ := ha e he
    exact ⟨F, hF, hf, fun k hk ↦ (hcatch k hk).of_no_new hsub hw hωω
      (fitRows_mem h.mem hF finSets_mem hp (trans hw he))
      (fun _ hx ↦ subset_of_mem_starts hx)
      (fun _ hx ↦ hc.mem_of_subset_countable hg hωω hcc hx)⟩
  have h0 : (∅ : ZFSet.{u}) ∈ W := omega_subset_aleph1In ZFSet.omega_zero
  refine ⟨⟨hsub h.mem, isLSpaceNodes_of_catches h hsub he (ht ∅ h0) hp hpt ?_, ?_, ?_⟩,
    hs.mono hsub he, p, hsub hp, ?_, ?_⟩
  · intro e he
    obtain ⟨F, hF, hf, hcatch⟩ := hfit e he
    exact ⟨F, hF, hf, hcatch ∅ ZFSet.omega_zero⟩
  · rw [he]
    exact h.twin
  · rw [he]
    intro b hb
    rw [objects_congr he, lefts_congr he, rights_congr he]
    exact ht b hb
  · rw [finSets_congr he]
    exact hpt.mono hsub he
  rw [he, finSets_congr he]
  intro e he'
  obtain ⟨F, hF, hf, hcatch⟩ := hfit e he'
  refine ⟨F, hsub hF, hf.mono_model he, fun k hk ↦ ?_⟩
  unfold starts
  rw [(hc.sequences hg).powersetIn_eq omega_mem_aleph1In hωω hcc]
  exact hcatch k hk

end TopologyByExample.Forcing.IsCountablyClosedIn
