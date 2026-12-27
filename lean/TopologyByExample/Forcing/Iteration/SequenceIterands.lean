/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
import TopologyByExample.Forcing.Iteration.SequenceNames

/-!
# The chain condition for iterations of posets of sets of finite sequences

Let every condition of every iterand be a set of finite sequences of natural numbers. The lifted
isomorphism of two generic submodels fixes the checked name of the set of all finite sequences and
the names of its members, so it fixes the conditions. Hence the iteration satisfies the isomorphism
condition, and over a model of the continuum hypothesis it has the `ℵ₂`-chain condition. The chain
condition of an iteration passes to its initial stages.

The argument generalizes the one for the Laver iteration by Gemini (Google's AI model) and Codex
(OpenAI's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem iso_reflects_name {θ N₁ N₂ h P σ : ZFSet.{u}}
    (ht : θ ∈ M) (hr : IsRegularCardinalIn M θ) (hw : ZFSet.omega ∈ θ)
    (h₁ : IsCountableElemSubmodel M N₁ (heredCardLtIn M θ))
    (h₂ : IsCountableElemSubmodel M N₂ (heredCardLtIn M θ)) (hi : IsMemIso N₁ N₂ h)
    (hp : P ∈ N₁) (he : apply h P = P) (hs : σ ∈ N₁)
    (hn : IsName P (apply h σ)) : IsName P σ := by
  obtain ⟨φ, hφ⟩ := exists_formula_isName_heredCardLtIn (M := M)
  let ρ : ℕ → ZFSet.{u} := fun | 0 => P | _ => σ
  have hm : ∀ j, ρ j ∈ N₁ := by
    rintro (_ | _)
    · exact hp
    · exact hs
  have hm' (j) : apply h (ρ j) ∈ N₂ := apply_mem_codomain hi.1.1.1 (hm j)
  have hh := (hφ ht hr hw (he ▸ h₂.2.2.1 (hm' 0) : P ∈ heredCardLtIn M θ)
    (h₂.2.2.1 (hm' 1)) (fun j ↦ apply h (ρ j)) he rfl (fun j ↦ h₂.2.2.1 (hm' j))).mpr hn
  exact (hφ ht hr hw (h₁.2.2.1 hp) (h₁.2.2.1 hs) ρ rfl rfl
    (fun j ↦ h₁.2.2.1 (hm j))).mp ((h₁.2.2.2 φ ρ hm).mp
      ((hi.realize_iff φ ρ hm).mpr ((h₂.2.2.2 φ _ hm').mpr hh)))

/-- An iteration of posets of subsets of the full tree satisfies
the stage isomorphism requirement in the chain condition theorem. -/
theorem csIterStageIsoFixed_of_finSeqs (N : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec N κ)
    (hs : ∀ γ (hγ : γ ∈ κ) {K : Set ZFSet.{u}}
      (hK : IsGeneric (csIterPoset N spec (ZFSet.mem_insert_of_mem κ hγ)) K),
      ∀ T ∈ ((csIterStageQ N spec hγ).eval hK).P, T ⊆ finSeqs ZFSet.omega) :
    CSIterStageIsoFixed N spec := by
  intro γ hγ K hK θ N₁ N₂ h ht hr hw hpow h₁ h₂ hi hfix hp hl hep hel
    hgen hagree τ hτ hτn hτp
  obtain ⟨r, hrK, hg₁, hg₂⟩ := hgen
  let P := csIterPoset N spec (ZFSet.mem_insert_of_mem κ hγ)
  let H := (N.extend P hK).carrier
  let F := finSeqs ZFSet.omega.{u}
  have ho : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  have hm (x) (hx : x ∈ N₁) := apply_mem_codomain hi.1.1.1 hx
  have hp₂ : csIterP N spec γ ∈ N₂ := hep ▸ hm _ hp
  have hl₂ : csIterLe N spec γ ∈ N₂ := hel ▸ hm _ hl
  obtain ⟨hF₁, hc₁⟩ := elemSubmodel_check_finSeqs ht hr hw h₁ ⟨_, hp⟩
  obtain ⟨hF₂, hc₂⟩ := elemSubmodel_check_finSeqs ht hr hw h₂ ⟨_, hp₂⟩
  obtain ⟨hname, hval⟩ := genericSubmodel_iso_eq_and_mem N P ht hr hw hpow
    h₁ h₂ hi hp hl hep hel hg₁ hg₂ hK hrK hagree
  have hsub := hs γ hγ hK _ hτp
  have htrace (x) (hx : x ∈ genericSubmodel P N₂ K) (hxt : x ∈ val K (apply h τ)) :
      x ∈ F := by
    obtain ⟨σ, hσ, hn, rfl⟩ := (mem_genericSubmodel_iff P hK.one_mem).mp hx
    obtain ⟨π, hπ, he⟩ := hi.1.2.2 σ hσ
    have heq := apply_eq_of_mem (isFunction_of_isFunc hi.1.1.1) he
    subst σ
    have hπn := iso_reflects_name ht hr hw h₁ h₂ hi hp hep hπ hn
    have hπt := (hval π hπ τ hτ hπn hτn).2.mpr hxt
    have hπF : val K π ∈ val K (check ∅ F) := by rw [val_check ho]; exact hsub hπt
    have h' := (hval π hπ (check ∅ F) hF₁ hπn (isName_check P.one_mem_P _)).2.mp hπF
    rw [hfix _ hF₁ hF₂, val_check ho] at h'
    exact h'
  have hsub' : val K (apply h τ) ⊆ F := by
    have hg := elemSubmodel_generic_extension N P ht hr hw hpow h₂ hp₂ hl₂ hg₂ hK hrK
    have ht' : θ ∈ H := subset_genericExtension P hK.one_mem ht
    have hr' := isRegularCardinalIn_of_mem_heredCardLtIn N P ht hr hw (h₁.2.2.1 hp) hK
    have htH := heredCardLtIn_isTransitive ht' hr'.1
    have hv : val K (apply h τ) ∈ genericSubmodel P N₂ K :=
      (mem_genericSubmodel_iff P hK.one_mem).mpr ⟨_, hm _ hτ, hname _ hτ hτn, rfl⟩
    have hF : F ∈ genericSubmodel P N₂ K := (mem_genericSubmodel_iff P hK.one_mem).mpr
      ⟨check ∅ F, hF₂, isName_check P.one_mem_P _, val_check ho F⟩
    let φ : ZFFormula := .not (.ex (.and (.mem 0 1) (.not (.mem 0 2))))
    let ρ : ℕ → ZFSet.{u} := fun | 0 => val K (apply h τ) | _ => F
    have hρ : ∀ i, ρ i ∈ genericSubmodel P N₂ K := by
      rintro (_ | _)
      · exact hv
      · exact hF
    have h' := hg.2.2.2 φ ρ hρ
    simp only [φ, ρ, realize_not, realize_ex, realize_and, realize_mem, envCons_zero,
      envCons_succ, Set.mem_ofPred_eq, not_exists, not_and, not_not] at h'
    exact fun x hx ↦ h'.mp htrace x (htH _ (hg.2.2.1 hv) hx) hx
  have hf (x) (hx : x ∈ F) : x ∈ val K (apply h τ) ↔ x ∈ val K τ := by
    have h' := (hval (check ∅ x) (hc₁ x hx) τ hτ (isName_check P.one_mem_P _) hτn).2
    rw [hfix _ (hc₁ x hx) (hc₂ x hx), val_check ho] at h'
    exact h'.symm
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (hf x (hsub' hx)).mp hx, fun hx ↦ (hf x (hsub hx)).mpr hx⟩

/-- The ℵ₂-chain condition of a countable-support iteration passes
to every initial stage. -/
theorem csIter_stage_hasAleph2CC {N : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec N κ)
    (hcc : HasAleph2CC N.carrier (csIterPoset N spec (ZFSet.mem_insert κ κ)))
    {γ : ZFSet.{u}} (hγ : γ ∈ insert κ κ) :
    HasAleph2CC N.carrier (csIterPoset N spec hγ) := by
  have hγM := csIter_mem_M spec hγ
  have hκ := ZFSet.mem_insert κ κ
  have hres {p} (hp : p ∈ (csIterPoset N spec hγ).P) : restrict p γ = p := by
    have h := (mem_csIterP spec hγ).mp hp
    refine ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ ?_⟩
    obtain ⟨i, x, rfl⟩ := h.2.1.1 _ hz
    exact mem_restrict.mpr ⟨hz, i, h.2.2.1 (mem_dom.mpr ⟨x, hz⟩), x, rfl⟩
  intro A hm ha
  apply hcc A hm
  refine ⟨fun _ hp ↦ csIterP_mono spec hγM spec.κ_mem (csIter_subset_kappa spec hγ)
    (ha.1 hp), ?_⟩
  rintro p hp q hq hne ⟨u, -, hl, hr⟩
  have hl' := csIter_le_restrict spec hγ hκ hl
  have hr' := csIter_le_restrict spec hγ hκ hr
  rw [hres (ha.1 hp)] at hl'
  rw [hres (ha.1 hq)] at hr'
  exact ha.2 p hp q hq hne ⟨_, hl'.mem_left, hl', hr'⟩

end TopologyByExample.Forcing
