/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointProfiles.SouslinFree
public import TopologyByExample.Forcing.FreePoints.Collapse
public import TopologyByExample.Forcing.FreePoints.Reflect

/-!
# Free sets of points at the limit stages of an iteration

Let the ground model satisfy the continuum hypothesis, and consider a countable support iteration
of length `ω₂` whose iterands satisfy the isomorphism condition. Suppose that at each limit stage
the iterand adds an uncountable free set of points to every point family of the stage. Then every
point family of the last model has an uncountable free set of points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration StageReflect MillerReflect RowHitting UniverseProfile

/-- If the continuum hypothesis holds, then the poset adds an uncountable free set of points to
every point family. -/
@[expose] def AddsFreeSets (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  CHIn N.carrier → ∀ T ∈ N.carrier, ∀ F ∈ N.carrier, IsPointFamilyIn N.carrier T F →
    ∀ H (hH : IsGeneric Q H), ∃ D ∈ (N.extend Q hH).carrier,
      D ⊆ T ∧ ¬ IsCountableIn (N.extend Q hH).carrier D ∧ IsFreeIn D

variable {M : CTM.{u}}

/-- At every limit stage the iterand has the property `Φ`. -/
@[expose] def AtLimits (S : CSIterSpec M (aleph2In M.carrier))
    (Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop) : Prop :=
  ∀ β (hβ : β ∈ aleph2In M.carrier), IsLimitOrdinal β → ∀ K
    (hK : IsGeneric (csIterPoset M S (ZFSet.mem_insert_of_mem _ hβ)) K),
      Φ (M.extend _ hK) ((csIterStageQ M S hβ).eval hK)

/-- Ordinals whose countable subsets are bounded are limit ordinals. -/
private theorem isLimitOrdinal_of_countablyBounded {N : Set ZFSet.{u}} [TransitiveModel N]
    {α : ZFSet.{u}} (ho : α.IsOrdinal) (hα : α ∈ N) (h : CountablyBounded N α) :
    IsLimitOrdinal α := by
  refine ⟨ho, ?_, fun x hx ↦ ?_⟩
  · rintro rfl
    obtain ⟨β, hβ, -⟩ := h ∅ (empty_mem _) (ZFSet.empty_subset _)
      (hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _))
    exact ZFSet.notMem_empty _ hβ
  · have hxN := trans hα hx
    obtain ⟨β, hβ, hb⟩ := h {x} (singleton_mem hxN) (fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hx)
      (isCountableIn_singleton hxN)
    have hxβ := hb (ZFSet.mem_singleton.mpr rfl)
    have hβo := ho.mem hβ
    have hs : insert x x ⊆ β := fun y hy ↦ by
      rcases ZFSet.mem_insert_iff.mp hy with rfl | hy
      exacts [hxβ, hβo.isTransitive _ hxβ hy]
    rcases ((ZFSet.isOrdinal_succ (ho.mem hx)).subset_iff_eq_or_mem hβo).mp hs with he | he
    · exact he ▸ hβ
    · exact ho.isTransitive _ hβ he

variable {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

/-- **Point families after an iteration.** If the iterand at each limit stage adds an uncountable
free set of points to every point family of the stage, then every point family of the last model has
an uncountable free set of points. -/
theorem ProperIteration.AllPic.pointFamiliesFreeIn_of_atLimits (hAll : AllPic S)
    (hCH : CHIn M.carrier) (h : AtLimits S AddsFreeSets)
    (hG : IsGeneric (csIterPoset M S (ZFSet.mem_insert _ _)) G) :
    PointFamiliesFreeIn (M.extend _ hG).carrier := by
  refine hAll.pointFamiliesFreeIn hCH hG fun α hα hb T hT F hF hTF ↦ ?_
  have hK := generic_upTo hG hα
  have hl := isLimitOrdinal_of_countablyBounded (isOrdinal_aleph2In.mem hα)
    (ground_subset hG (trans (M := M.carrier) aleph2In_mem hα)) hb
  obtain ⟨H, hH, hsub⟩ := exists_step hG hα
  obtain ⟨D, hD, hDT, hc, hf⟩ := h α hα hl _ hK
    (csIter_ch S hCH hAll hα hK) T hT F hF hTF H hH
  refine ⟨D, hsub hD, hDT, fun hDc ↦ ?_, hf⟩
  have h1 := proper_preserves_aleph1 (M.extend _ hK) _ (hAll.proper α hα _ hK) hH
  have h2 := iter_aleph1 hAll.proper (ZFSet.mem_insert_of_mem _ hα) hK
  have h3 := iter_aleph1 hAll.proper (ZFSet.mem_insert _ _) hG
  obtain ⟨e, he, hei⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hD hc
  have he' : HasInjectionIn (M.extend _ hG).carrier
      (aleph1In (M.extend _ hG).carrier) D :=
    ⟨e, hsub he, (h3.trans (h1.trans h2).symm) ▸ hei⟩
  exact not_isCountableIn_aleph1In
    (hasInjectionIn_trans aleph1In_mem (hsub hD) omega_mem he' hDc)

assert_standard_axioms ProperIteration.AllPic.pointFamiliesFreeIn_of_atLimits

end TopologyByExample.Forcing
