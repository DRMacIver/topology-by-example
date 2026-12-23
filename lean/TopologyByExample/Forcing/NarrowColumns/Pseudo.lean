/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Step
public import TopologyByExample.Forcing.Universe.QSet
import all TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Simultaneous pseudointersections for the possible values of a name

When the tower number exceeds `ℵ₁`, a family of at most `ℵ₁` members of a free
filter has an infinite pseudointersection. Apply Rothberger's argument to the
directed system of its finite intersections. We use this for collections of
possible members of sets named in a forcing of size `ℵ₁`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F : ZFSet.{u}}

private theorem finite_intersections (hF : FreeFilterIn N F) (hFN : F ∈ N)
    {J : Set ZFSet.{u}} (hJ : J.Finite) (hJF : ∀ x ∈ J, x ∈ F) :
    ∃ X ∈ F, ∀ x ∈ J, X ⊆ x := by
  induction J, hJ using Set.Finite.induction_on with
  | empty => exact ⟨_, hF.1, by simp⟩
  | @insert x J _ _ ih =>
    obtain ⟨X, hX, h⟩ := ih fun y hy ↦ hJF y (Set.mem_insert_of_mem _ hy)
    refine ⟨X ∩ x, hF.inter hFN hX (hJF x (Set.mem_insert _ _)), ?_⟩
    rintro y (rfl | hy) n hn
    · exact (ZFSet.mem_inter.mp hn).2
    · exact h y hy (ZFSet.mem_inter.mp hn).1

/-- Under a large tower number, any `ℵ₁` members of a free filter have an infinite
pseudointersection in the model. -/
theorem FreeFilterIn.exists_pseudointersection_aleph1 (hF : FreeFilterIn N F) (hFN : F ∈ N)
    (ht : ¬ TowerNumberEqAleph1In N) {D : ZFSet.{u}} (hD : D ∈ N) (hDF : D ⊆ F)
    (hDc : HasInjectionIn N D (aleph1In N)) :
    ∃ S ∈ N, IsInfiniteSubOmega S ∧ ∀ E ∈ D, AlmostSubset S E := by
  let I := nsvFinSubsetsIn N D
  have hI : I ∈ N := nsvFinSubsetsIn_mem hD
  have hIm (J : ZFSet.{u}) : J ∈ I ↔ J ∈ N ∧ J ⊆ D ∧ IsFiniteIn N J := mem_nsvFinSubsetsIn hD
  have hIc : HasInjectionIn N I (aleph1In N) :=
    hasInjectionIn_nsvFinSubsetsIn hD aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In hDc
  let Z := ZFSet.pairSep (fun J k ↦ ∀ E ∈ J, k ∈ E) I ZFSet.omega
  have hZ : Z ∈ N := pairSep_mem (by zfdef) hI omega_mem
  obtain ⟨S, hS, hSi, hSJ⟩ := exists_pseudoIntersection_of_not_towerNumberEqAleph1In ht hI hIc
    ⟨∅, (hIm ∅).mpr ⟨empty_mem N, ZFSet.empty_subset _, isFiniteIn_empty⟩⟩ hZ
    (fun J hJ m hm ↦ by
      obtain ⟨-, hJD, hJf⟩ := (hIm J).mp hJ
      obtain ⟨X, hX, h⟩ := finite_intersections hF hFN (CohenSymmetry.finite_out hJf)
        fun x hx ↦ hDF (hJD hx)
      obtain ⟨k, hk, hmk⟩ := (hF.2.1 X hX).2 m hm
      exact ⟨k, hF.sub hX hk, hmk, pair_mem_pairSep.mpr ⟨hJ, hF.sub hX hk, fun E hE ↦ h E hE hk⟩⟩)
    (fun J hJ K hK ↦ by
      obtain ⟨hJN, hJD, hJf⟩ := (hIm J).mp hJ
      obtain ⟨hKN, hKD, hKf⟩ := (hIm K).mp hK
      refine ⟨J ∪ K, (hIm _).mpr ⟨union_mem hJN hKN, fun x hx ↦
        (ZFSet.mem_union.mp hx).elim (fun h ↦ hJD h) fun h ↦ hKD h,
        isFiniteIn_union hJN hKN hJf hKf⟩, fun k hk ↦ ?_⟩
      obtain ⟨-, hk, h⟩ := pair_mem_pairSep.mp hk
      exact ⟨pair_mem_pairSep.mpr ⟨hJ, hk, fun x hx ↦ h x (ZFSet.mem_union.mpr (.inl hx))⟩,
        pair_mem_pairSep.mpr ⟨hK, hk, fun x hx ↦ h x (ZFSet.mem_union.mpr (.inr hx))⟩⟩)
  refine ⟨S, ((mem_powersetIn omega_mem).mp hS).1, hSi, fun E hE ↦ ?_⟩
  have hEN := trans hD hE
  obtain ⟨m, hm, h⟩ := hSJ {E} ((hIm _).mpr ⟨singleton_mem hEN,
    fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ hE, by
      simpa using isFiniteIn_insert hEN (empty_mem N) isFiniteIn_empty⟩)
  exact ⟨m, hm, fun k hk hmk ↦
    (pair_mem_pairSep.mp (h k hk hmk)).2.2 E (ZFSet.mem_singleton.mpr rfl)⟩

end TopologyByExample.Forcing.SplittingColumns
