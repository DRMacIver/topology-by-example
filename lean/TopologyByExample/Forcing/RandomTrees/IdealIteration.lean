/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.LimitStages
public import TopologyByExample.Forcing.RandomTrees.IdealTrace
public import TopologyByExample.Forcing.RandomTrees.Trace
import TopologyByExample.Forcing.JointProfiles.Profiles
import TopologyByExample.Forcing.OCAZFC.Stages
import TopologyByExample.Forcing.Precaliber.Toolkit
import all TopologyByExample.Forcing.ProperModels.LimitStages

/-!
# The principle for directed ideals after an iteration

Consider a countable support iteration of length `ω₂` over a model of CH whose iterands satisfy the
isomorphism condition. Suppose that at each stage of uncountable cofinality the iterand adds, for
each directed ideal on `ω₁` with an infinite member inside each uncountable set, an uncountable set
all of whose countable subsets belong to the ideal. Then the last model satisfies the principle for
directed ideals: each such ideal in the last model admits an uncountable set of this kind.

The ideal of the last model has a trace of the same kind in the model of some stage of uncountable
cofinality. An uncountable set `X` for the trace serves for the ideal, since each countable subset
of `X` in the last model is contained in `X ∩ δ` for some `δ < ω₁`. No guessing principle is needed.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomTrees

open TransitiveModel MillerReflect ProperIteration StageReflect

/-- For each directed ideal on `ω₁` in the model with an infinite member inside each uncountable
set, the poset adds an uncountable set all of whose countable subsets belong to the ideal. -/
@[expose] def AddsIdealSets (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∀ I, IsDirectedIdeal N.carrier (aleph1In N.carrier) I →
    HasInfiniteMembers N.carrier I →
      ∃ X ∈ (N.extend Q hH).carrier, X ⊆ aleph1In N.carrier ∧
        (∀ γ ∈ aleph1In N.carrier, ∃ ξ ∈ X, γ ∈ ξ) ∧
        ∀ δ ∈ aleph1In N.carrier, X ∩ δ ∈ I

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- A set of ordinals which contains its countable subsets as bounded sets and is a member of `ω₂`
is a limit ordinal. -/
theorem isLimitOrdinal_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N] {α : ZFSet.{u}}
    (ho : ZFSet.IsOrdinal α) (hα : α ∈ N) (h : CountablyBounded N α) : IsLimitOrdinal α := by
  obtain ⟨β, hβ⟩ := OCAZFC.countablyBounded_nonempty h
  refine ⟨ho, fun he ↦ ZFSet.notMem_empty _ (he ▸ hβ), fun x hx ↦ ?_⟩
  have hxN := trans hα hx
  obtain ⟨γ, hγ, hs⟩ := h {x} (singleton_mem hxN) (fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx)
    (CccPrecaliber.isCountableIn_of_finite (singleton_mem hxN)
      ((Set.finite_singleton x).subset fun y hy ↦ ZFSet.mem_singleton.mp hy))
  have hxγ : x ∈ γ := hs (ZFSet.mem_singleton.mpr rfl)
  have hγo := ho.mem hγ
  have hso := ZFSet.isOrdinal_succ (hγo.mem hxγ)
  have hsub : insert x x ⊆ γ := fun y hy ↦ by
    rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
    exacts [hxγ, hγo.isTransitive _ hxγ hy]
  rcases (hso.subset_iff_eq_or_mem hγo).mp hsub with he | he
  exacts [he ▸ hγ, ho.isTransitive _ hγ he]

/-- **The principle for directed ideals after an iteration.** -/
theorem idealPrincipleIn_of_limits (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G)
    (hR : ∀ α (hα : α ∈ aleph2In M.carrier), IsLimitOrdinal α → ∀ K
      (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hα)) K),
        aleph1In (M.extend _ hK).carrier = aleph1In M.carrier →
          AddsIdealSets (M.extend _ hK) ((csIterStageQ M S hα).eval hK)) :
    IdealPrincipleIn (M.extend _ hG).carrier := by
  intro I hI hinf
  obtain ⟨D, hD, E, hE, hc⟩ := exists_isCoding M.carrier
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hsN := ground_subset hG
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  obtain ⟨α, hα, hcb, T, hT, hTm, hcl⟩ := exists_closed_family hAll hCH hG
    (prod_mem omega_mem omega_mem) hasInjectionIn_omega_prod_omega
    (codeFamily_mem (hsN hw) (hsN hD) (hsN hE) hI.mem) (fun _ ↦ codeFamily_subset)
    definable_boundsRows definable_infiniteInside
  have hK := generic_upTo hG hα
  have hKN := stage_subset hG hα
  have hMK := ground_stage hG hα
  have h1K : aleph1In (stage hG hα).carrier = aleph1In M.carrier :=
    iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) hK
  obtain ⟨J, -, hJI, hJ, hJi⟩ := hI.exists_trace hKN (h1.trans h1K.symm) (hMK hD) (hMK hE)
    (h1K.symm ▸ hc) hinf hT (h1K.symm ▸ hTm) (h1K.symm ▸ hcl)
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (trans (hsN aleph2In_mem) hα) hcb
  obtain ⟨H, hH, hsub⟩ := exists_step hG hα
  obtain ⟨X, hX, hXw, hXu, hXI⟩ := hR α hα hl _ hK h1K H hH J hJ hJi
  have h1' : aleph1In (stage hG hα).carrier = aleph1In (M.extend _ hG).carrier :=
    h1K.trans h1.symm
  refine ⟨X, hsub hX, fun a ha ↦ h1'.subset (hXw ha), fun γ hγ ↦ hXu γ (h1'.symm.subset hγ),
    fun x hx hxX hxc ↦ ?_⟩
  obtain ⟨δ, hδ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hx
    (fun a ha ↦ h1'.subset (hXw (hxX ha))) hxc
  exact hI.down _ (hJI (hXI δ (h1'.symm.subset hδ))) x hx fun a ha ↦
    ZFSet.mem_inter.mpr ⟨hxX ha, hb a ha⟩

/-- At limit stages the iterand has the properties supplied by the first one. -/
theorem limitMix_stage {A B : CSIterSpec M (aleph2In M.carrier)}
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (h : Supplies A Φ) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hl : IsLimitOrdinal α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (limitMix A B) (ZFSet.mem_insert_of_mem _ hα)) K) :
    Φ (M.extend _ hK) ((csIterStageQ M (limitMix A B) hα).eval hK) := by
  unfold limitMix at hK ⊢
  exact mix_of_mem _ h hα (ZFSet.mem_sep.mpr ⟨hα, hl⟩) hK

/-- **The principle for directed ideals by alternation.** If one iterand adds uncountable sets for
all directed ideals in the models with the same `ω₁`, then using it at limit stages and any other
iterand at the other stages gives the principle for directed ideals in the last model. -/
theorem idealPrincipleIn_limitMix {A B : CSIterSpec M (aleph2In M.carrier)}
    (hA : Supplies A fun N Q ↦ IsPicIn N.carrier Q) (hB : Supplies B fun N Q ↦ IsPicIn N.carrier Q)
    (hAI : Supplies A fun N Q ↦
      aleph1In N.carrier = aleph1In M.carrier → AddsIdealSets N Q) (hCH : CHIn M.carrier)
    (hG : IsGeneric (csIterPoset M (limitMix A B) (ZFSet.mem_insert _ _)) G) :
    IdealPrincipleIn (M.extend _ hG).carrier :=
  idealPrincipleIn_of_limits (S := limitMix A B) (Supplies.stage (supplies_limitMix hA hB)) hCH hG
    fun _ hα hl _ hK ↦ limitMix_stage hAI hα hl hK

end TopologyByExample.Forcing.RandomTrees
