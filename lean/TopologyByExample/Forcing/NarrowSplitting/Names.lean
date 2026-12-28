/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.NarrowColumns.Shadows
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting the value of a name by splitting its possible values

For a name for an infinite set of naturals, at most ℵ₁ sets of possible
members need be tested. If a ground-model set splits all infinite tests,
genericity ensures that it splits the interpretation of the name.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel KeptPair

/-- Any simultaneous splitter for the infinite shadows splits the named real. -/
theorem FewTraces.split_tests {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {H : Set ZFSet.{u}} {A : ZFSet.{u}} (ht : FewTraces N.carrier Q)
    (hcc : HasCCC N.carrier Q) (hH : IsGeneric Q H) (hA : A ∈ (N.extend Q hH).carrier)
    (hi : IsInfiniteSubOmega A) :
    ∃ D ∈ N.carrier, D ⊆ powersetIn N.carrier ZFSet.omega ∧
      HasInjectionIn N.carrier D (aleph1In N.carrier) ∧
      ∀ X ∈ N.carrier, (∀ E ∈ D, IsInfiniteSubOmega E →
        IsInfiniteSubOmega (E ∩ X) ∧ IsInfiniteSubOmega (E \ X)) →
        IsInfiniteSubOmega (A ∩ X) ∧ IsInfiniteSubOmega (A \ X) := by
  have hw : ZFSet.omega.{u} ∈ N.carrier := omega_mem
  obtain ⟨R, hR, -, hRc, ha⟩ := exists_countable_name hcc hH hw hA hi.1
    (isCountableIn_of_subset hA omega_mem hi.1 isCountableIn_omega)
  obtain ⟨D, hD, hDF, hDc, h⟩ := ht.exists_shadows hR hRc (powersetIn_mem hw)
  have hP := Q.P_mem
  have hl := Q.le_mem
  refine ⟨D, hD, hDF, hDc, fun X hX hsplit ↦ ?_⟩
  have meet (T : ZFSet.{u}) (hT : T ∈ N.carrier)
      (hET : ∀ E ∈ D, IsInfiniteSubOmega E → IsInfiniteSubOmega (E ∩ T)) :
      IsInfiniteSubOmega (A ∩ T) := by
    refine ⟨fun _ hn ↦ hi.1 (ZFSet.mem_inter.mp hn).1, fun m hm ↦ ?_⟩
    have hmN := trans hw hm
    obtain ⟨s, hs, n, hn, hmn, a, haP, han, hsa⟩ := IsGeneric.meets_of_refinements hH
      (F := fun s ↦ ∃ n ∈ T, m ∈ n ∧ ∃ a ∈ Q.P, ZFSet.pair a n ∈ R ∧ ZFSet.pair s a ∈ Q.le)
      (by zfdef) fun p hp ↦ by
        have hsh := shadow_mem hw hR hRc (hH.subset hp)
        have hsp : A ⊆ shadow Q ZFSet.omega R p := by
          intro n hn
          obtain ⟨a, haH, han⟩ := (ha n).mp hn
          exact ZFSet.mem_sep.mpr ⟨hi.1 hn, a, hH.subset haH, han, hH.compat haH hp⟩
        have hFp := (mem_powersetIn hw).mpr ⟨((mem_cntSubsetsIn hw).mp hsh).1,
          ZFSet.sep_subset⟩
        have hinf : IsInfiniteSubOmega (shadow Q ZFSet.omega R p) := by
          refine ⟨ZFSet.sep_subset, fun l hl ↦ ?_⟩
          obtain ⟨n, hn, hln⟩ := hi.2 l hl
          exact ⟨n, hsp hn, hln⟩
        obtain ⟨n, hn, hmn⟩ := (hET _ (h p (hH.subset hp) hFp) hinf).2 m hm
        obtain ⟨hn', hnT⟩ := ZFSet.mem_inter.mp hn
        obtain ⟨-, a, haP, han, s, hs, hsa, hsp⟩ := ZFSet.mem_sep.mp hn'
        exact ⟨s, hs, hsp, _, hnT, hmn, a, haP, han, hsa⟩
    exact ⟨n, ZFSet.mem_inter.mpr ⟨(ha n).mpr ⟨a, hH.upward hs haP hsa, han⟩, hn⟩, hmn⟩
  have eq (E : ZFSet.{u}) (he : IsInfiniteSubOmega E) :
      E \ X = E ∩ (ZFSet.omega \ X) := by
    ext n
    rw [ZFSet.mem_inter, ZFSet.mem_sdiff, ZFSet.mem_sdiff]
    exact and_congr_right fun hn ↦ (and_iff_right (he.1 hn)).symm
  rw [eq A hi]
  refine ⟨meet X hX fun E hE hi ↦ (hsplit E hE hi).1,
    meet _ (sdiff_mem hw hX) fun E hE hi ↦ ?_⟩
  rw [← eq E hi]
  exact (hsplit E hE hi).2

end TopologyByExample.Forcing.SplittingColumns
