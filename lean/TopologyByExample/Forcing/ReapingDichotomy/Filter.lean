/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ReapingDichotomy.Chains
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
import TopologyByExample.Forcing.Extension.Decisions
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.ProperForcingAxiom.OpenColouring

/-!
# Reading a chain of ground sets from a filter

Given a name for a strictly increasing ω₁-chain of members of a fixed
ground family, meet the dense sets deciding each entry. Decisions in a
filter can be checked pairwise by taking a generic through a common extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ThinSets TransitiveModel ZFFormula

variable {M : CTM.{u}} {I : ZFSet.{u}}

private theorem exists_chainName (P : ForcingPoset M.carrier) (hi : I ∈ M.carrier)
    (h : ∀ G (hG : IsGeneric P G), ∃ f ∈ (M.extend _ hG).carrier,
      InclusionChain (aleph1In M.carrier) I f) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧
      ∀ G, IsGeneric P G → InclusionChain (aleph1In M.carrier) I (val G τ) := by
  let c : ℕ → ZFSet.{u} := fun
    | 0 => check P.one (aleph1In M.carrier)
    | _ => check P.one I
  have hc (n) : c n ∈ M.carrier := by
    cases n
    · exact check_mem P.one_mem aleph1In_mem
    · exact check_mem P.one_mem hi
  have hn (n) : IsName P.P (c n) := by
    cases n <;> exact isName_check P.one_mem_P _
  obtain ⟨τ, hτ, hτn, hv⟩ :=
      inclusionChain_def.toPureFormula.exists_name_of_forall P hc hn fun G hG ↦ by
    obtain ⟨f, hf, h⟩ := h G hG
    refine ⟨f, hf, ?_⟩
    change InclusionChain (val G (check P.one _)) (val G (check P.one _)) f
    simpa only [val_check hG.one_mem] using h
  refine ⟨τ, hτ, hτn, fun G hG ↦ ?_⟩
  have h' := hv G hG
  change InclusionChain (val G (check P.one _)) (val G (check P.one _)) (val G τ) at h'
  simpa only [val_check hG.one_mem] using h'

/-- A forcing axiom transfers strictly increasing ω₁-chains of members
of a ground family from generic extensions to the ground model. -/
theorem HasFiltersIn.exists_inclusionChain {P : ForcingPoset M.carrier}
    (hF : HasFiltersIn M.carrier P) (hi : I ∈ M.carrier)
    (h : ∀ G (hG : IsGeneric P G), ∃ f ∈ (M.extend _ hG).carrier,
      InclusionChain (aleph1In M.carrier) I f) :
    ∃ f ∈ M.carrier, InclusionChain (aleph1In M.carrier) I f := by
  obtain ⟨τ, hτ, hn, hv⟩ := exists_chainName P hi h
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R (p γ a : ZFSet.{u}) := ForcesMem P p (check P.one (ZFSet.pair γ a)) τ
  have hr : Definable3 M.carrier R := by
    unfold R
    zfdef [definable2_forcesCheckMem P hτ]
  have key {G} (hG : IsGeneric P G) {γ a} (hγ : γ ∈ aleph1In M.carrier) (ha : a ∈ I) :
      ZFSet.pair γ a ∈ val G τ ↔ ∃ p ∈ G, R p γ a := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨hγ, ha⟩
    have hm := trans (prod_mem h1 hi) hx
    simpa only [val_check hG.one_mem] using
      truth_mem hG (check_mem P.one_mem hm) hτ (isName_check P.one_mem_P _) hn
  obtain ⟨H, hH, hHP, hd, hm⟩ := hF.exists_meeting
    (D := fun γ p ↦ ∃ a ∈ I, R p γ a) (by zfdef [hr]) fun γ hγ p hp ↦ by
      obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
      have hf := (hv G hG).1
      obtain ⟨a, he, -⟩ := hf.2 γ hγ
      have ha := (ZFSet.pair_mem_prod.mp (hf.1 he)).2
      obtain ⟨q, hqG, heq⟩ := (key hG hγ ha).mp he
      obtain ⟨r, -, hrp, hrq⟩ := hG.directed hpG hqG
      exact ⟨r, hrp, a, ha, ForcesMem.mono heq hrq⟩
  obtain ⟨f, hf, hff, hs⟩ := exists_selector_of_definable h1 hi
    (P := fun γ a ↦ ∃ p ∈ H, R p γ a) (by zfdef [hr]) fun γ hγ ↦ by
      obtain ⟨p, hp, a, ha, hr⟩ := hm γ hγ
      exact ⟨a, ha, p, hp, hr⟩
  refine ⟨f, hf, hff, fun α hα β hβ hab a ha b hb he he' ↦ ?_⟩
  obtain ⟨p, hp, hpa⟩ := hs α hα
  obtain ⟨q, hq, hqb⟩ := hs β hβ
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) he] at hpa
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) he'] at hqb
  obtain ⟨r, hR, hrp, hrq⟩ := hd p hp q hq
  obtain ⟨G, hG, hrG⟩ := exists_generic M P (hHP hR)
  exact (hv G hG).2 α hα β hβ hab a ha b hb
    ((key hG hα ha).mpr ⟨p, hG.upward hrG (hHP hp) hrp, hpa⟩)
    ((key hG hβ hb).mpr ⟨q, hG.upward hrG (hHP hq) hrq, hqb⟩)

end TopologyByExample.Forcing
