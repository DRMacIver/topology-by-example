/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.WellOrdered
public import TopologyByExample.Forcing.Internal.PerfectSequential
import TopologyByExample.Forcing.Cardinals.CountableGeneration

/-!
# Countable binary cubes in ZF

The finitely supported points witness separability. Enumerating the coordinates
gives nested finite tests which witness first countability and separate any two
separated sets. None of this requires a countable choice of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel
open Internal (Map)

variable {M : Set ZFSet.{u}} [TransitiveZF M] {I e n x U S T : ZFSet.{u}}

/-- Finitely supported points are dense in any binary cube. -/
theorem finite_dense (hI : I ∈ M) (x : ZFSet.{u}) :
    Internal.Adherent (opens M I) (finSubsetsIn M I) x := by
  intro U hU h
  obtain ⟨F, hf, he⟩ := ((mem_opens hI).mp hU).2 x h
  have hG := mem_finSubsetsIn_of_subset (G := x ∩ F) hI hf (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  refine ⟨_, hG, he _ ((mem_powersetIn hI).mpr
    ⟨mem_of_mem_finSubsetsIn hI hG, subset_of_mem_finSubsetsIn hI hG⟩) ?_⟩
  exact fun i hi ↦ ZFSet.mem_inter.trans (and_iff_left hi)

/-- The construction with finite supports gives a countable dense set for countable indices. -/
theorem separable_of_countable (hI : I ∈ M) (hc : IsCountableIn M I) :
    Internal.Separable M (powersetIn M I) (opens M I) := by
  refine ⟨_, (mem_powersetIn (powersetIn_mem hI)).mpr ⟨finSubsetsIn_mem hI, ?_⟩,
    isCountableIn_finSubsetsIn hI hc, fun x _ ↦ finite_dense hI x⟩
  exact fun _ h ↦ (mem_powersetIn hI).mpr
    ⟨mem_of_mem_finSubsetsIn hI h, subset_of_mem_finSubsetsIn hI h⟩

/-- Coordinates whose index is below a given natural number. -/
def below (I e n : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun i ↦ apply e i ∈ n) I

theorem below_finite (hI : I ∈ M) (he : e ∈ M) (hi : IsInjection I ZFSet.omega e)
    (hn : n ∈ ZFSet.omega) : below I e n ∈ finSubsetsIn M I :=
  Internal.finite_initial hI he hi hn

/-- Initial segments eventually contain any prescribed finite set. -/
theorem below_cofinal (hI : I ∈ M) (hi : IsInjection I ZFSet.omega e)
    {F : ZFSet.{u}} (hf : F ∈ finSubsetsIn M I) : ∃ n ∈ ZFSet.omega, F ⊆ below I e n := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨G, hg, hmem⟩ := exists_mem_finSubsetsIn hw
    ((finite_of_mem_finSubsetsIn hI hf).image (apply e)) (by
      rintro _ ⟨i, h, rfl⟩
      exact apply_mem_codomain hi.1 (subset_of_mem_finSubsetsIn hI hf h))
  obtain ⟨n, hn, hn'⟩ := finSubset_omega_bounded hg
  exact ⟨n, hn, fun i h ↦ ZFSet.mem_sep.mpr
    ⟨subset_of_mem_finSubsetsIn hI hf h, hn' _ ((hmem _).mpr ⟨i, h, rfl⟩)⟩⟩

theorem exists_below (hI : I ∈ M) (hi : IsInjection I ZFSet.omega e)
    (hU : U ∈ opens M I) (h : x ∈ U) :
    ∃ n ∈ ZFSet.omega, ∀ y ∈ powersetIn M I, Agrees (below I e n) y x → y ∈ U := by
  obtain ⟨F, hf, hF⟩ := ((mem_opens hI).mp hU).2 x h
  obtain ⟨n, hn, hs⟩ := below_cofinal hI hi hf
  exact ⟨n, hn, fun y hy ha ↦ hF y hy fun i h ↦ ha i (hs h)⟩

theorem firstCountable_of_countable (hI : I ∈ M) (hc : IsCountableIn M I) :
    Internal.FirstCountable M (powersetIn M I) (opens M I) := by
  obtain ⟨e, he, hi⟩ := hc
  intro x hx
  obtain ⟨B, hb, hbc, hB⟩ := Map.countable_image omega_mem isCountableIn_omega (opens_mem hI)
    (fun n ↦ cylinder M I (below I e n) x)
    (fun _ hn ↦ cylinder_open hI (below_finite hI he hi hn) hx)
    (by unfold cylinder Agrees below; in_model)
  refine ⟨B, hb, hbc, fun U hu ↦ ?_, fun U hu hxU ↦ ?_⟩
  · obtain ⟨n, -, rfl⟩ := (hB U).mp hu
    exact self_mem_cylinder _ hx
  · obtain ⟨n, hn, hs⟩ := exists_below hI hi hu hxU
    exact ⟨_, (hB _).mpr ⟨n, hn, rfl⟩, fun _ h ↦ hs _ (mem_cylinder.mp h).1 (mem_cylinder.mp h).2⟩

/-- The union of all prefix cylinders meeting S and missing T. -/
private def side (M : Set ZFSet.{u}) [TransitiveZF M] (I e S T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ n ∈ ZFSet.omega, (∃ s ∈ S, Agrees (below I e n) s x) ∧
    ∀ t ∈ T, ¬ Agrees (below I e n) t x) (powersetIn M I)

private theorem side_open (hI : I ∈ M) (he : e ∈ M) (hi : IsInjection I ZFSet.omega e)
    (hs : S ∈ M) (ht : T ∈ M) : side M I e S T ∈ opens M I := by
  refine (mem_opens hI).mpr ⟨⟨?_, ZFSet.sep_subset⟩, fun x hx ↦ ?_⟩
  · unfold side Agrees below
    in_model
  · obtain ⟨-, n, hn, ⟨s, hS, ha⟩, hb⟩ := ZFSet.mem_sep.mp hx
    refine ⟨_, below_finite hI he hi hn, fun y hy h ↦ ZFSet.mem_sep.mpr
      ⟨hy, n, hn, ⟨s, hS, fun i hi ↦ (ha i hi).trans (h i hi).symm⟩,
        fun t ht ha ↦ hb t ht fun i hi ↦ (ha i hi).trans (h i hi)⟩⟩

private theorem subset_side (hI : I ∈ M) (hi : IsInjection I ZFSet.omega e)
    (hs : S ⊆ powersetIn M I) (ht : T ⊆ powersetIn M I)
    (hn : ∀ x ∈ S, ¬ Internal.Adherent (opens M I) T x) : S ⊆ side M I e S T := by
  intro x hx
  have h := hn x hx
  unfold Internal.Adherent at h
  push Not at h
  obtain ⟨U, hu, hxU, hmiss⟩ := h
  obtain ⟨n, hn, h⟩ := exists_below hI hi hu hxU
  exact ZFSet.mem_sep.mpr ⟨hs hx, n, hn, ⟨x, hx, fun _ _ ↦ Iff.rfl⟩,
    fun t hT ha ↦ hmiss t hT (h t (ht hT) ha)⟩

/-- Nested prefix tests separate the two sides without a simultaneous selection. -/
theorem completelyNormal_of_countable (hI : I ∈ M) (hc : IsCountableIn M I) :
    Internal.CompletelyNormal M (powersetIn M I) (opens M I) := by
  obtain ⟨e, he, hi⟩ := hc
  intro S hs T ht hT hS
  obtain ⟨hs, hs'⟩ := (mem_powersetIn (powersetIn_mem hI)).mp hs
  obtain ⟨ht, ht'⟩ := (mem_powersetIn (powersetIn_mem hI)).mp ht
  refine ⟨_, side_open hI he hi hs ht, _, side_open hI he hi ht hs,
    subset_side hI hi hs' ht' hS, subset_side hI hi ht' hs' hT, fun x hx hy ↦ ?_⟩
  obtain ⟨-, n, hn, ⟨s, hS, ha⟩, hb⟩ := ZFSet.mem_sep.mp hx
  obtain ⟨-, m, hm, ⟨t, hT, hc⟩, hd⟩ := ZFSet.mem_sep.mp hy
  rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hm) with h | rfl | h
  · refine hb t hT fun i hi ↦ hc i ?_
    exact ZFSet.mem_sep.mpr ((ZFSet.mem_sep.mp hi).imp_right
      ((isOrdinal_omega.mem hm).isTransitive _ h ·))
  · exact hb t hT hc
  · refine hd s hS fun i hi ↦ ha i ?_
    exact ZFSet.mem_sep.mpr ((ZFSet.mem_sep.mp hi).imp_right
      ((isOrdinal_omega.mem hn).isTransitive _ h ·))

/-- Only ZF is used for the sequential compactness of countable binary cubes. -/
theorem seqCompact_of_countable (hI : I ∈ M) (hc : IsCountableIn M I) :
    Internal.SeqCompact M (powersetIn M I) (opens M I) :=
  Internal.FirstCountable.seqCompact (S := cube hI) (firstCountable_of_countable hI hc)
    fun U hu _ ↦ compact_of_wellOrderable hI (hc.wellOrderable hI) U hu

/-- Property J implies countable tightness of Cantor space. -/
theorem J_cantor (h : Internal.J M) :
    Internal.CountablyTight M (powersetIn M ZFSet.omega) (opens M ZFSet.omega) :=
  h.on (cube omega_mem) (compact_of_ordinal omega_mem isOrdinal_omega) (hausdorff omega_mem)
    (separable_of_countable omega_mem isCountableIn_omega)
    (completelyNormal_of_countable omega_mem isCountableIn_omega)

end TopologyByExample.Forcing.InternalCube
