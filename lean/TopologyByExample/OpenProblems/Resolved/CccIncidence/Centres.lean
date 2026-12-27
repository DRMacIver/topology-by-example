/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Outer
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.SpacePic

/-!
# Inner limits below the common height

Every neighbourhood of an inner limit in the β-th closed filter member
is admissible as a test at β. This makes the inner-limit property a
bounded formula over the tables, so there are enough inner limits in the
countable submodel without storing a separate choice of points.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

/-- A centre lies in the filter member. Every neighbourhood test containing it
is eventually respected by the inner tests. -/
def Centre (i β w : ZFSet.{u}) : Prop :=
  T.InCore i β w ∧ ∀ v ∈ T.supports, i ∈ v → ∀ z ∈ T.scheme.sets,
    ZFSet.pair v (ZFSet.pair β z) ∈ T.rules → ZFSet.pair i w ∉ z →
    ∀ u ∈ T.supports, i ∈ u → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
      ∀ r ∈ T.scheme.sets, T.Inner u β n r → ∀ x ∈ aleph1In V,
        ZFSet.pair i x ∈ z → ZFSet.pair i x ∈ r

/-- A bounded formula for an entry of the inner table, with explicit pair witnesses. -/
theorem inner_iff : T.Inner u β n r ↔ ∃ t ∈ T.inner, ∃ s ∈ t, ∃ y ∈ s,
    y = ZFSet.pair u β ∧ ZFSet.pair y (ZFSet.pair n r) ∈ T.inner := by
  refine ⟨fun h ↦ ⟨_, h, _, ZFSet.mem_pair.mpr (.inl rfl), _,
    ZFSet.mem_singleton.mpr rfl, rfl, h⟩, ?_⟩
  rintro ⟨_, -, _, -, _, -, rfl, h⟩
  exact h

/-- A left label and an ordinal below the height have an inner limit below
that same height. -/
theorem centre_below (H : Model V θ K) (ht : T.scheme.tag ∈ K)
    (hc : ∀ β ∈ aleph1In V, ∃ w ∈ aleph1In V, T.Centre i β w)
    (hik : i ∈ K) (hb : β ∈ Model.height V K) :
    ∃ w ∈ Model.height V K, T.Centre i β w := by
  obtain ⟨hbk, hbo⟩ := ZFSet.mem_inter.mp hb
  have hn : ∃ x, x ∈ K := ⟨_, hik⟩
  have ho := H.aleph1 hik
  have hw := H.omega_mem hik
  obtain ⟨hsets, ht⟩ := H.unpair ht
  obtain ⟨hi, ht⟩ := H.unpair ht
  obtain ⟨hr, ht⟩ := H.unpair ht
  obtain ⟨hi', ht⟩ := H.unpair ht
  obtain ⟨hcore, -⟩ := H.unpair ht
  have hu : T.supports ∈ K := TreePoset.model_finSubsets_mem H hi
  have hs : T.scheme.sets ∈ K := hsets
  have hd : BDef K (fun ρ ↦ T.Centre i β (ρ 0)) := by
    unfold Centre InCore
    simp only [T.inner_iff]
    bdef hn
  obtain ⟨w, hk, hwo, h⟩ := pick_bounded H ho (R := T.Centre i β) hd (hc β hbo)
  exact ⟨w, ZFSet.mem_inter.mpr ⟨hk, hwo⟩, h⟩

/-- Select centres in the ground model on any cofinal subset of the height. -/
theorem choose_centres (H : Model V θ K) (ht : T.scheme.tag ∈ K)
    (hc : ∀ β ∈ aleph1In V, ∃ w ∈ aleph1In V, T.Centre i β w)
    (hik : i ∈ K) (ha : A ∈ cofinals V (Model.height V K)) :
    ∃ f ∈ V, ZFSet.IsFunc A (Model.height V K) f ∧
      ∀ β w, ZFSet.pair β w ∈ f → T.Centre i β w := by
  have hd := trans aleph1In_mem H.height_mem
  obtain ⟨hv, hs⟩ := (mem_powersetIn hd).mp (ZFSet.mem_sep.mp ha).1
  have hu := T.supports_mem
  have hi := T.inner_mem
  have hg := T.core_mem
  have hj := H.trans hik
  have hr := T.rules_mem
  have hz := T.scheme.sets_mem
  have ho : aleph1In V ∈ V := aleph1In_mem
  refine Singular.select_rel hv hd ?_ fun β hβ ↦ T.centre_below H ht hc hik (hs hβ)
  unfold Centre InCore Inner
  zfdef

/-- The height of a nonempty elementary submodel is a nonzero limit ordinal. -/
theorem limit_height (H : Model V θ K) (hi : i ∈ K) : IsLimitOrdinal (Model.height V K) := by
  have hd := isOrdinal_aleph1In.mem H.height_mem
  have hw : ZFSet.omega ∈ Model.height V K :=
    ZFSet.mem_inter.mpr ⟨H.omega_mem hi, omega_mem_aleph1In⟩
  refine ⟨hd, fun h ↦ ZFSet.notMem_empty _ (h ▸ hw), fun x hx ↦ ?_⟩
  obtain ⟨hk, ho⟩ := ZFSet.mem_inter.mp hx
  exact ZFSet.mem_inter.mpr ⟨elemSubmodel_insert_mem H.mem H.regular H.omega H.elem.2.2 hk hk,
    isLimitOrdinal_aleph1In.2.2 _ ho⟩

end SpaceData

end TopologyByExample.Forcing.ENS
