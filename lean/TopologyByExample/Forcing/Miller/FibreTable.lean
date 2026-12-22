/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.FibreBasic
public import TopologyByExample.Forcing.Miller.PrefixBits
import TopologyByExample.Forcing.Miller.ReflectGround

/-!
# Ground traces of possible prefixes

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerApprox

open TransitiveModel

variable (a : Site.{u}) {K : Set ZFSet.{u}} {p i k z x c : ZFSet.{u}}

/-- Even an external subset of a finite ordinal belongs to the ground model. -/
theorem ground_pattern (hi : i ∈ ZFSet.omega) (hz : z ⊆ i) :
    z ∈ powersetIn a.M.carrier i := by
  obtain ⟨y, hy, he⟩ := exists_match a.M hi z
  have hsub := ((mem_powersetIn (trans omega_mem hi)).mp hy).2
  have heq : z = y := ZFSet.ext fun j ↦
    ⟨fun hj ↦ (he j (hz hj)).mp hj, fun hj ↦ (he j (hsub hj)).mpr hj⟩
  exact heq.symm ▸ hy

/-- The table of possible outcomes, with all three arguments bounded
by fixed ground sets. -/
def prefixTable (x k z c : ZFSet.{u}) :=
  k ∈ ZFSet.omega ∧ z ∈ powersetIn a.M.carrier ZFSet.omega ∧ c ∈ a.R.P ∧
    Possible a.R x k z c

/-- The table is definable even in the initial extension. -/
theorem prefixTable_def (hK : IsGeneric a.P K) (hxm : x ∈ a.M.carrier) (hxn : IsName a.R.P x) :
    Definable3 (a.M.extend _ hK).carrier (prefixTable a x) :=
  MillerReflect.lift_def (N := (a.M.extend _ hK).carrier)
    (subset_genericExtension a.P hK.one_mem) omega_mem
    (powersetIn_mem omega_mem) a.R.P_mem (possible_def a.M a.R hxm hxn)

/-- The domain bounds in the table do not exclude any finite pattern. -/
theorem prefixTable_iff (hc : c ∈ a.R.P) (hk : k ∈ ZFSet.omega) (hz : z ⊆ k) :
    prefixTable a x k z c ↔ Possible a.R x k z c := by
  have hm := ((mem_powersetIn (trans omega_mem hk)).mp (ground_pattern a hk hz)).1
  have hs : z ⊆ ZFSet.omega := fun _ h ↦ isOrdinal_omega.isTransitive _ hk (hz h)
  exact ⟨fun h ↦ h.2.2.2, fun h ↦ ⟨hk, (mem_powersetIn omega_mem).mpr ⟨hm, hs⟩, hc, h⟩⟩


/-- A possible prefix extends coherently to every longer finite length. -/
theorem prefixTable_coherent (hK : IsGeneric a.P K)
    (hi : i ∈ ZFSet.omega) (hs : k ⊆ i)
    (hp : prefixTable a x k z c) :
    ∃ y ∈ powersetIn (a.M.extend _ hK).carrier i, prefixTable a x i y c ∧ Match k z y := by
  obtain ⟨_, _, hc, G, hG, hg, hz⟩ := hp
  obtain ⟨y, hy, hmatch⟩ := exists_match a.M hi (val G x)
  obtain ⟨hym, hys⟩ := (mem_powersetIn (trans omega_mem hi)).mp hy
  refine ⟨y, (mem_powersetIn (trans omega_mem hi)).mpr
    ⟨subset_genericExtension a.P hK.one_mem hym, hys⟩,
    (prefixTable_iff a hc hi hys).mpr ⟨G, hG, hg, hmatch⟩,
    fun j hj ↦ (hmatch j (hs hj)).symm.trans (hz j hj)⟩

end TopologyByExample.Forcing.MillerApprox
