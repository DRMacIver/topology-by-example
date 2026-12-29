/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Localize
public import TopologyByExample.Forcing.MeasuredModel.Columns
public import TopologyByExample.Forcing.PointKept.System
import TopologyByExample.Forcing.FiniteNorm.TestCount

/-!
# The good families forcing reads narrow tests

At place `m` the strings have length `k m`. There are at most a fixed iterated exponential
of `2 ^ k m` possible tests, independently of the rate. The logarithmic width estimate for
the good families forcing therefore covers the first `m + 1` outcomes in a column with
`(m + 1) * k m` tests. Merging these lists still gives a narrow test.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionTight PointKept MeasuredModel CreatureQSet

variable {M : CTM.{u}}

private theorem all_tests : ∃ F ∈ M.carrier,
    BoundedIn (Bound M.carrier) F ∧
    ∀ ρ ∈ rates.{u} Num.k, ∀ m a, ZFSet.pair m a ∈ ρ → ZFSet.pair m a ∈ F := by
  have hω := omega_mem (M := M.carrier)
  have hAr := arithClosed_reals (V := M.carrier)
  have hR : rates.{u} Num.k ∈ M.carrier :=
    rates_mem (by arith hAr [Num.primrec_k'])
  let F := ZFSet.pairSep (fun m a ↦ ∃ ρ ∈ rates.{u} Num.k, ZFSet.pair m a ∈ ρ)
    ZFSet.omega ZFSet.omega
  have hF : F ∈ M.carrier := pairSep_mem (by zfdef) hω hω
  have hb : Bound M.carrier (fun j ↦ tower 3 (Num.P j)) :=
    ⟨exists_width_of_primrec (Primrec.nat_iff.mp
      (Num.primrec_tower.comp (.const 3) (Primrec.nat_iff.mpr Num.primrec_P))),
      3, .of_forall fun _ ↦ le_rfl⟩
  refine ⟨F, hF, ⟨_, hb, fun j ↦ ?_⟩, ?_⟩
  · refine (Set.encard_le_encard
      (t := zfNat.{u} '' {a | ∃ e, PointKept.IsTest Num.k e j a}) ?_).trans
      ((Set.encard_image_le _ _).trans (encard_tests j))
    intro a ha
    obtain ⟨_, _, _, _, he, ρ, hρ, h⟩ := ZFSet.mem_pairSep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨m, b, he', ht⟩ := exists_of_mem_rate h
    obtain ⟨hm, rfl⟩ := ZFSet.pair_inj.mp he'
    exact ⟨b, ⟨e, zfNat_injective hm ▸ ht⟩, rfl⟩
  · intro ρ hρ m a h
    obtain ⟨e, rfl⟩ := mem_rates.mp hρ
    obtain ⟨i, j, he, -⟩ := exists_of_mem_rate h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega i, _, zfNat_mem_omega j, rfl,
      _, mem_rates.mpr ⟨e, rfl⟩, h⟩

/-- The good families forcing reads every table of narrow tests at these lengths. -/
theorem readsTables_fkPoset {x : ℕ → Bool} (hx : {i | x i = true} ∈ reals M.carrier) :
    ReadsTables (fkPoset M.carrier) (pointSystem x).A (rates Num.k)
      (fun n ↦ (n + 1) * Num.k n) := by
  obtain ⟨F, hF, hb, hR⟩ := all_tests (M := M)
  obtain ⟨_, hd⟩ := exists_width_of_primrec (V := M.carrier) .succ
  obtain ⟨_, hk⟩ := exists_width_of_primrec (V := M.carrier) (Primrec.nat_iff.mp Num.primrec_k')
  refine ReadsTables.of_cover (hd.mul hk) hR fun G hG U hu hUF ↦ ?_
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  exact (fkPoset_localizes_log (M := M) (N := M) (Set.Subset.refl _) G hG).cover
    (Set.Subset.refl _) hsub hd hk
    (fun n ↦ ⟨n, fun m hm ↦ hm.trans (lt_k m).le⟩) Num.k_pos (fun _ h ↦ h.pow)
    ⟨1, .of_forall fun j ↦ (pow_one _).symm.le⟩ (isIn_pointSystem hx).A hF hb hu hUF

end TopologyByExample.Forcing.FiniteNorm
