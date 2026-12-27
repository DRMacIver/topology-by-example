/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrientationWeight
public import TopologyByExample.Cardinals.CoverReduction
public import TopologyByExample.Cardinals.TinyBundle004
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# Tightness and π-character of the orientation space

A vertex in the closure of a set omitting it forces all possible
outgoing targets to occur among the extra arrows of that set. The same
argument applies to a choice of one different point in each member of a
local π-base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Topology TopologicalSpace

namespace TopologyByExample.OrientationSpace

universe u

open Cardinals

variable {α : Type u}

local notation "V" => OrientationSpace α

variable [Infinite α]

/-- A nonempty open set cannot consist of one point. -/
theorem noIsolated : ¬HasIsolatedPoint V := by
  rintro ⟨x, ho⟩
  obtain ⟨s, hs, hsub⟩ := exists_cylinder ho (mem_singleton x)
  have hi : Function.Injective (plain (α := α)) := fun _ _ ↦ plain.inj
  have hf := ((s.finite_toSet.image Prod.snd).insert x).preimage hi.injOn
  obtain ⟨a, ha⟩ := hf.exists_notMem
  have h := plain_mem_closure (a := a) (consistent_of_mem hs) (fun h ↦ ha (Or.inr h))
  exact ha (Or.inl (closure_minimal hsub isClosed_singleton h))

omit [Infinite α] in
/-- Every point of the closure outside the set requires the full set of targets. -/
theorem mk_le_of_mem_closure {x : V} {A : Set V} (hx : x ∈ closure A) (ha : x ∉ A) :
    #V ≤ max ℵ₀ #A := by
  have hk : ℵ₀ ≤ max ℵ₀ #A := le_max_left ..
  let M := ⋃ y : A, Prod.snd '' (extra y.val : Set (V × V))
  have hm : #M ≤ max ℵ₀ #A := mk_iUnion_le_of_bounds hk (le_max_right ..) fun y ↦
    (le_aleph0_iff_set_countable.mpr ((extra y.val).countable_toSet.image _)).trans hk
  have hu : {x} ∪ M = univ := by
    refine eq_univ_of_forall fun z ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_
    have hc : x ∈ cylinder {(x, z)} := by
      intro p hp
      rw [Finset.mem_singleton.mp hp]
      exact Or.inl ⟨rfl, hn⟩
    obtain ⟨v, hv, hva⟩ := mem_closure_iff.mp hx _ (isOpen_cylinder _) hc
    have hp : (x, z) ∈ extra v := (hv _ (Finset.mem_singleton_self _)).resolve_left
      fun h ↦ ha ((show v = x from h.1.symm) ▸ hva)
    exact mem_iUnion.mpr ⟨⟨v, hva⟩, (x, z), hp, rfl⟩
  have hb := mk_union_le_of_bounds hk
    ((le_aleph0_iff_set_countable.mpr (countable_singleton x)).trans hk) hm
  rwa [hu, mk_univ] at hb

/-- Every nonempty open set has a point other than a prescribed vertex. -/
theorem exists_other {U : Set V} (ho : IsOpen U) (hu : U.Nonempty) (x : V) :
    ∃ y ∈ U, y ≠ x := by
  by_contra! he
  have hx : U = {x} := by
    obtain ⟨y, hy⟩ := hu
    exact Subset.antisymm (fun z hz ↦ he z hz) (singleton_subset_iff.mpr (he y hy ▸ hy))
  exact noIsolated ⟨x, hx ▸ ho⟩

/-- Tightness is the cardinality of the space. -/
theorem tightness_eq : tightness V = #α := by
  refine le_antisymm ((tightness_le_character _).trans ((character_le_weight _).trans weight_le)) ?_
  let x : V := plain (Classical.arbitrary α)
  have hx : x ∈ closure ({x}ᶜ : Set V) := mem_closure_iff.mpr fun U ho hu ↦
    exists_other ho ⟨x, hu⟩ x
  have hk := aleph0_le_tightness V
  obtain ⟨B, hs, hm, hc⟩ := (tightness_le_iff hk).mp le_rfl _ x hx
  exact cardinality.symm.trans_le ((mk_le_of_mem_closure hc (fun hb ↦ hs hb rfl)).trans
    (max_le hk hm))

/-- π-character is also the cardinality of the space. -/
theorem piCharacter_eq : piCharacter V = #α := by
  refine le_antisymm ((piCharacter_le_character _).trans
    ((character_le_weight _).trans weight_le)) ?_
  let x : V := plain (Classical.arbitrary α)
  have hk := aleph0_le_piCharacter V
  obtain ⟨B, ⟨ho, hb⟩, hm⟩ := (piCharacter_le_iff hk).mp le_rfl x
  choose f hf hn using fun b : B ↦ exists_other (ho _ b.property).1 (ho _ b.property).2 x
  have hx : x ∈ closure (range f) := by
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨v, hv, h⟩ := hb U hu hx
    exact ⟨_, h (hf ⟨v, hv⟩), mem_range_self _⟩
  have ha : x ∉ range f := by
    rintro ⟨b, he⟩
    exact hn b he
  exact cardinality.symm.trans_le ((mk_le_of_mem_closure hx ha).trans
    (max_le hk (mk_range_le.trans hm)))

end TopologyByExample.OrientationSpace
