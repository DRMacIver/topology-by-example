/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.Algebra.Order.Field

/-!
# Contracting a map by a curve with simultaneous limits

If a single curve tends to every value of a map, traversing it from
infinity contracts the map. When every point of the target is a limit,
each subspace with nonempty interior inherits a tail of the curve and
therefore contracts as well.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CommonLimit

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {g : C(ℝ, X)}

/-- A curve converging to all values of a map contracts it by running
backwards from infinity. -/
theorem nullhomotopic (f : C(Y, X)) (h : ∀ y, Tendsto g atTop (𝓝 (f y))) :
    f.Nullhomotopic := by
  let H (z : I × Y) := if z.1 = 0 then f z.2 else g (z.1.val)⁻¹
  have hc : Continuous H := by
    rw [continuous_iff_continuousAt]
    rintro ⟨t, y⟩
    have ht : Continuous (fun z : I × Y ↦ z.1.val) := continuous_subtypeVal.comp continuous_fst
    by_cases h₀ : t = 0
    · subst t
      rw [ContinuousAt, tendsto_nhds]
      intro U hu hy
      have hm : U ∈ 𝓝 (f y) := hu.mem_nhds (by simpa [H] using hy)
      have he := ((h y).comp tendsto_inv_nhdsGT_zero).eventually hm
      rw [eventually_nhdsWithin_iff] at he
      have hs := (f.continuous.comp continuous_snd).tendsto ((0 : I), y)
      filter_upwards [(ht.tendsto ((0 : I), y)).eventually he, hs.eventually hm]
        with z hz hy'
      change H z ∈ U
      unfold H
      split
      · exact hy'
      next hn => exact hz (z.1.property.1.lt_of_ne fun e ↦ hn (Subtype.ext e.symm))
    have hn : t.val ≠ 0 := fun e ↦ h₀ (Subtype.ext e)
    have hg : ContinuousAt (fun z : I × Y ↦ g (z.1.val)⁻¹) (t, y) :=
      g.continuous.continuousAt.comp (ht.continuousAt.inv₀ hn)
    apply hg.congr
    filter_upwards [(continuous_fst.tendsto (t, y)).eventually (eventually_ne_nhds h₀)]
      with z hz
    exact (ite_eq_right hz).symm
  refine ⟨g 1, ⟨{
    toContinuousMap := ⟨H, hc⟩
    map_zero_left := fun y ↦ by simp [H]
    map_one_left := fun y ↦ by simp [H]
  }⟩⟩

variable (h : ∀ x, Tendsto g atTop (𝓝 x))
include h

/-- Simultaneous convergence to every point gives a contraction. -/
theorem contractible : ContractibleSpace X :=
  (contractible_iff_id_nullhomotopic X).mpr (nullhomotopic (.id X) h)

/-- Two nonempty open sets both contain a tail of the curve. -/
theorem hyperconnected : PreirreducibleSpace X := by
  apply PreirreducibleSpace.of_forall_nonempty_inter
  rintro U V hu hv ⟨x, hx⟩ ⟨y, hy⟩
  obtain ⟨t, ht⟩ := ((h x).eventually (hu.mem_nhds hx) |>.and
    ((h y).eventually (hv.mem_nhds hy))).exists
  exact ⟨g t, ht⟩

/-- Restricting a tail of the curve works in any subspace with nonempty interior. -/
theorem exists_curve {S : Set X} (hs : (interior S).Nonempty) :
    ∃ k : C(ℝ, S), ∀ x, Tendsto k atTop (𝓝 x) := by
  obtain ⟨x, hx⟩ := hs
  obtain ⟨b, hb⟩ := ((h x).eventually (mem_interior_iff_mem_nhds.mp hx)).exists_forall_of_atTop
  let k : C(ℝ, S) := ⟨fun t ↦ ⟨g (max t b), hb _ (le_max_right _ _)⟩,
    (g.continuous.comp (continuous_id.max continuous_const)).subtype_mk _⟩
  refine ⟨k, fun y ↦ tendsto_subtype_rng.mpr ?_⟩
  apply (h y.val).congr'
  filter_upwards [eventually_ge_atTop b] with t ht
  exact congrArg g (max_eq_left ht).symm

/-- Every subspace with nonempty interior is contractible. -/
theorem contractible_of_interior {S : Set X} (hs : (interior S).Nonempty) :
    ContractibleSpace S := by
  obtain ⟨k, hk⟩ := exists_curve h hs
  exact contractible hk

/-- In particular, open contractible sets form a neighbourhood basis. -/
theorem localContractible : LocalHomotopy.LocalContractible X := by
  intro x U hu
  obtain ⟨S, hs, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨S, ho.mem_nhds hx, ho, hs, contractible_of_interior h ⟨x, ho.interior_eq.ge hx⟩⟩

end TopologyByExample.CommonLimit
