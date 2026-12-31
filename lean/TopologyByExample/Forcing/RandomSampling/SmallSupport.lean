/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.SmallSets
public import TopologyByExample.Forcing.Random.CantorReals
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.SplittingCompacta.RandomPart

/-!
# Small supports for random forcing

At most `ℵ₁` antichains and one specified condition can be supported on the
same `ℵ₁` coordinates. When the index set has cardinality greater than `ℵ₁`,
we can choose fresh coordinates for any small family of random variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel SplittingCompacta

variable {X : ZFSet.{u}}
variable {V : Set ZFSet.{u}} [TransitiveModel V] {κ : ZFSet.{u}}

/-- Support a family of antichains of random forcing and one fixed condition on
a small subposet. -/
theorem randomPoset_smallSupport (hκ : κ ∈ V) (hw : ZFSet.omega ⊆ κ)
    {p F : ZFSet.{u}} (hp : p ∈ (randomPoset V κ hκ hw).P)
    (hX : X ∈ V) (hx : SmallIn V X)
    (hF : F ∈ funsIn V X (antichainsIn V (randomPoset V κ hκ hw))) :
    ∃ Z, ∃ hZ : Z ∈ V, ∃ hwZ : ZFSet.omega ⊆ Z, Z ⊆ κ ∧ SmallIn V Z ∧
      p ∈ (randomPoset V Z hZ hwZ).P ∧ ∀ z ∈ X, apply F z ⊆ (randomPoset V Z hZ hwZ).P := by
  let R := randomPoset V κ hκ hw
  have hf := ((mem_funsIn hX (antichainsIn_mem R)).mp hF).2
  obtain ⟨Y, hY, hYκ, hy, hYS⟩ : ∃ Y ∈ V, Y ⊆ κ ∧ SmallIn V Y ∧
      ∀ z ∈ X, ∀ p ∈ apply F z, ∃ e T, p = ZFSet.pair e T ∧ ran e ⊆ Y := by
    obtain ⟨hY, hy⟩ := randomPoset_support_card_le hκ hw hX aleph1In_mem isOrdinal_aleph1In
      omega_subset_aleph1In hx hF
    refine ⟨_, hY, ZFSet.sep_subset, hy, fun z hz q hq ↦ ?_⟩
    have hqP := ((mem_antichainsIn R).mp (apply_mem_codomain hf hz)).2.1 hq
    obtain ⟨e, he, T, hT, rfl, hi, -⟩ := (mem_randomPoset_P hκ hw).mp hqP
    refine ⟨e, T, rfl, fun y h ↦ ?_⟩
    obtain ⟨i, hi'⟩ := mem_ran.mp h
    obtain ⟨hiω, hyκ⟩ := ZFSet.pair_mem_prod.mp (hi.1.1 hi')
    exact ZFSet.mem_sep.mpr ⟨hyκ, z, hz, _, hq, e, he, T, hT, rfl, i, hiω, hi'⟩
  obtain ⟨e, he, T, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hw).mp hp
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hr := ran_mem ((mem_funsIn hω hκ).mp he).1
  have hc := isCountableIn_union hω hr isCountableIn_omega (countable_ran hκ he)
  let Z := Y ∪ (ZFSet.omega ∪ ran e)
  have hZ := union_mem hY (union_mem hω hr)
  have hwZ : ZFSet.omega ⊆ Z := fun _ h ↦
    ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))
  have hZκ : Z ⊆ κ := by
    intro x hx
    obtain h | h := ZFSet.mem_union.mp hx
    · exact hYκ h
    exact (ZFSet.mem_union.mp h).elim (fun h ↦ hw h) (fun h ↦ ran_subset_of_isFunc hi.1 h)
  refine ⟨Z, hZ, hwZ, hZκ, hasInjectionIn_union_aleph1 hY (union_mem hω hr) hy
    (smallIn_of_isCountableIn (union_mem hω hr) hc), ?_, fun z hz q hq ↦ ?_⟩
  · exact (mem_sub_iff hκ hw hZ hwZ hZκ).mpr ⟨hp, e, T, rfl, fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))⟩
  · obtain ⟨e, T, heq, hs⟩ := hYS z hz q hq
    exact (mem_sub_iff hκ hw hZ hwZ hZκ).mpr
      ⟨((mem_antichainsIn R).mp (apply_mem_codomain hf hz)).2.1 hq, e, T, heq, fun _ h ↦
        ZFSet.mem_union.mpr (.inl (hs h))⟩

/-- A small set can be injected into the complement of any other small set in
an index set of size greater than `ℵ₁`. -/
theorem exists_injection_avoiding_small {Z : ZFSet.{u}} (hκ : κ ∈ V) (hu : ¬ SmallIn V κ)
    (hZ : Z ∈ V) (hz : SmallIn V Z) (hX : X ∈ V) (hx : SmallIn V X) :
    ∃ j ∈ V, IsInjection X κ j ∧ ∀ x ∈ X, apply j x ∉ Z := by
  have hd := sdiff_mem hκ hZ
  have hn : ¬ IsCountableIn V (κ \ Z) := fun hc ↦ hu (smallIn_of_cover_two hκ hd hZ
    (smallIn_of_isCountableIn hd hc) hz fun _ h ↦
      or_iff_not_imp_right.mpr fun h' ↦ ZFSet.mem_sdiff.mpr ⟨h, h'⟩)
  obtain ⟨j, hj, hi⟩ := hasInjectionIn_trans hX aleph1In_mem hd hx
    (hasInjectionIn_aleph1_of_not_isCountableIn hd hn)
  exact ⟨j, hj, isInjection_of_subset hi (fun _ h ↦ (ZFSet.mem_sdiff.mp h).1),
    fun _ h ↦ (ZFSet.mem_sdiff.mp (apply_mem_codomain hi.1 h)).2⟩

end TopologyByExample.Forcing
