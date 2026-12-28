/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Clopen bases from uncountable stratifications

Write `D y α` for the neighbourhood of a point at level `α`. For each neighbourhood `U`
of `x`, some open neighbourhood of `x` meets only sets `D y α` with `y ∈ U`, for a suitable
choice of `α`. Both a stratification and a Nagata assignment give this property.

Iterate this choice countably often and bound the chosen indices by one ordinal `β`.
The intersection is open by additivity. If it meets the intersection of the neighbourhoods
of `y` through level `β`, then it contains `y`. This last property is preserved by arbitrary
unions at a fixed level and makes each such union closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UncountableStratification

open EncyclopediaAndHandbook

variable {κ : Cardinal.{0}} {X : Type} [TopologicalSpace X]

/-- A countable sequence of levels is bounded below an uncountable regular cardinal. -/
private theorem bound (hk : ℵ₀ < κ) (hr : κ.IsRegular) (f : ℕ → κ.ord.ToType) :
    ∃ b, ∀ n, f n ≤ b := by
  by_contra! h
  have hc : IsCofinal (range f) := by
    intro a
    obtain ⟨n, hn⟩ := h a
    exact ⟨_, mem_range_self n, hn.le⟩
  have hle := Order.cof_le hc
  rw [Ordinal.cof_toType, hr.cof_ord] at hle
  exact hk.not_ge (hle.trans (le_aleph0_iff_set_countable.mpr (countable_range _)))

/-- The neighbourhood assignment needed to construct the clopen families. -/
private def RefinesAt (D : X → κ.ord.ToType → Set X) : Prop :=
  ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
    ∃ (a : κ.ord.ToType) (V : Set X), IsOpen V ∧ x ∈ V ∧
      ∀ y, (D y a ∩ V).Nonempty → y ∈ U

/-- The intersection through level `b` of the neighbourhoods of a point. -/
private def through (D : X → κ.ord.ToType → Set X) (b : κ.ord.ToType) (y : X) : Set X :=
  ⋂ a : Iic b, D y a

/-- The family of open sets at one level. -/
private def level (D : X → κ.ord.ToType → Set X) (b : κ.ord.ToType) : Set (Set X) :=
  {B | IsOpen B ∧ ∀ y, (through D b y ∩ B).Nonempty → y ∈ B}

private theorem open_intersection
    (hadd : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U) → IsOpen (⋂₀ 𝒰))
    {ι : Type} (hi : #ι < κ) {U : ι → Set X} (ho : ∀ i, IsOpen (U i)) :
    IsOpen (⋂ i, U i) :=
  hadd (range U) (mk_range_le.trans_lt hi) (by rintro _ ⟨i, rfl⟩; exact ho i)

private theorem closed_at_level
    (hk : ℵ₀ < κ)
    (hadd : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U) → IsOpen (⋂₀ 𝒰))
    {D : X → κ.ord.ToType → Set X} (hd : ∀ y a, IsOpen (D y a) ∧ y ∈ D y a)
    {b : κ.ord.ToType} {B : Set X} (hb : ∀ y, (through D b y ∩ B).Nonempty → y ∈ B) :
    IsClosed B := by
  have hi : #(Iic b) < κ := by
    have he := mk_ord_toType κ
    exact (mk_Iic_lt b (by rw [he, Ordinal.type_toType]) (hk.le.trans he.symm.le)).trans_eq he
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  refine ⟨through D b y, ?_, open_intersection hadd hi (fun a ↦ (hd y a).1),
    mem_iInter.mpr fun a ↦ (hd y a).2⟩
  exact fun z hz hzB ↦ hy (hb y ⟨z, hz, hzB⟩)

private theorem basis_at_point
    (hk : ℵ₀ < κ) (hr : κ.IsRegular)
    (hadd : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U) → IsOpen (⋂₀ 𝒰))
    {D : X → κ.ord.ToType → Set X} (h : RefinesAt D)
    (x : X) (U : Set X) (hx : x ∈ U) (ho : IsOpen U) :
    ∃ B ∈ ⋃ b, level D b, x ∈ B ∧ B ⊆ U := by
  let N := {V : Set X // IsOpen V ∧ x ∈ V}
  have step (W : N) : ∃ (a : κ.ord.ToType) (V : N),
      ∀ y, (D y a ∩ V.val).Nonempty → y ∈ W.val := by
    obtain ⟨a, V, hv, hxv, hV⟩ := h x W W.property.1 W.property.2
    exact ⟨a, ⟨V, hv, hxv⟩, hV⟩
  choose index next hn using step
  let W : ℕ → N := fun n ↦ next^[n] ⟨U, ho, hx⟩
  let B := ⋂ n, (W n).val
  obtain ⟨b, hb⟩ := bound hk hr (fun n ↦ index (W n))
  have hB : IsOpen B := open_intersection hadd (mk_nat.trans_lt hk) fun n ↦ (W n).property.1
  refine ⟨B, mem_iUnion.mpr ⟨b, hB, ?_⟩, mem_iInter.mpr fun n ↦ (W n).property.2,
    iInter_subset (fun n ↦ (W n).val) 0⟩
  rintro y ⟨z, hz, hzB⟩
  refine mem_iInter.mpr fun n ↦ hn (W n) y ⟨z, mem_iInter.mp hz ⟨_, hb n⟩, ?_⟩
  have hs : z ∈ (W (n + 1)).val := mem_iInter.mp hzB (n + 1)
  rwa [show W (n + 1) = next (W n) from Function.iterate_succ_apply' _ _ _] at hs

private theorem mZero_of_refines (hk : ℵ₀ < κ) (hr : κ.IsRegular) (ht : T1Space X)
    (hadd : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U) → IsOpen (⋂₀ 𝒰))
    (D : X → κ.ord.ToType → Set X) (hd : ∀ y a, IsOpen (D y a) ∧ y ∈ D y a)
    (h : RefinesAt D) : IsKappaM0 κ X := by
  have hc (b) (B) (hb : B ∈ level D b) : IsClopen B :=
    ⟨closed_at_level hk hadd hd hb.2, hb.1⟩
  refine ⟨ht, κ.ord.ToType, level D, (mk_ord_toType _).le, hc, ?_,
    isTopologicalBasis_of_isOpen_of_nhds ?_ (basis_at_point hk hr hadd h)⟩
  · intro b J
    have hu : IsClosed (⋃ i ∈ J, (i : level D b).val) := by
      apply closed_at_level hk hadd hd (b := b)
      rintro y ⟨z, hz, hzu⟩
      obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.mp hzu
      exact mem_iUnion₂.mpr ⟨i, hi, i.property.2 y ⟨z, hz, hzi⟩⟩
    rw [hu.closure_eq]
    exact iUnion_congr fun i ↦ iUnion_congr fun _ ↦
      (hc b i i.property).isClosed.closure_eq.symm
  · intro B hB
    obtain ⟨b, hb⟩ := mem_iUnion.mp hB
    exact (hc b B hb).isOpen

/-- Every uncountable regular stratification in the sense of the catalogue yields
a basis of clopen sets in closure-preserving levels. -/
public theorem mZero_of_stratifiable (hk : ℵ₀ < κ) (hr : κ.IsRegular)
    (h : IsKappaStratifiable κ X) : IsKappaM0 κ X := by
  obtain ⟨ht, hadd, G, ho, hmono, he⟩ := h
  refine mZero_of_refines hk hr ht hadd (fun y ↦ G {y})
    (fun y a ↦ ⟨(ho _ isClosed_singleton a).1, (ho _ isClosed_singleton a).2 rfl⟩) ?_
  intro x U hu hx
  have hn : x ∉ ⋂ a, closure (G Uᶜ a) := by
    rw [he _ hu.isClosed_compl]
    exact not_not.mpr hx
  simp only [mem_iInter, not_forall] at hn
  obtain ⟨a, ha⟩ := hn
  refine ⟨a, (closure (G Uᶜ a))ᶜ, isClosed_closure.isOpen_compl, ha, ?_⟩
  rintro y ⟨z, hz, hnz⟩
  by_contra hy
  exact hnz (subset_closure
    (hmono _ _ isClosed_singleton hu.isClosed_compl (singleton_subset_iff.mpr hy) a hz))

private theorem regular_of_mZero (h : IsKappaM0 κ X) : RegularSpace X := by
  obtain ⟨_, I, B, _, hc, _, hb⟩ := h
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hu
  obtain ⟨V, hv, hx, hsub⟩ := hb.mem_nhds_iff.mp hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  exact ⟨V, (hc i V hi).isOpen.mem_nhds hx, (hc i V hi).isClosed, hsub⟩

/-- TBE-OP-3809. The clopen basis witnesses the M₁ property. -/
public theorem op3809 : OmegaMuMThreeEqualsMOne := by
  intro κ hk hr X _ h
  have hm := mZero_of_stratifiable hk hr h
  have hreg := regular_of_mZero hm
  obtain ⟨ht, I, B, hi, hc, hp, hb⟩ := hm
  exact ⟨hreg, ht, I, B, hi, fun i U hu ↦ (hc i U hu).isOpen, hp, hb⟩

/-- TBE-OP-4102. The same basis is a closed quasi-base. -/
public theorem op4102 : OmegaMuMThreeImpliesMTwo := by
  intro κ hk hr X _ h
  have hm := mZero_of_stratifiable hk hr h
  have hreg := regular_of_mZero hm
  obtain ⟨ht, I, B, hi, hc, hp, hb⟩ := hm
  refine ⟨hreg, ht, I, B, hi, fun i U hu ↦ (hc i U hu).isClosed, hp, ?_⟩
  intro x U hu hx
  obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx hu
  obtain ⟨i, hi⟩ := mem_iUnion.mp hv
  exact ⟨i, V, hi, (hc i V hi).isOpen.interior_eq.symm ▸ hxv, hsub⟩

/-- TBE-OP-4542. The extra strong zero-dimensionality hypothesis is unnecessary. -/
public theorem op4542 : StronglyZeroDimOmegaMuStratifiableIsMZero :=
  fun _ hk hr _ _ _ ↦ mZero_of_stratifiable hk hr

/-- TBE-OP-4543. Use the smaller neighbourhoods in the Nagata assignment. -/
public theorem op4543 : UncountableRegularOmegaMuNagataIsMZero := by
  rintro κ hk hr X _ ⟨ht, hadd, U, V, ho, hb, hi⟩
  refine mZero_of_refines hk hr ht hadd V (fun y a ↦ (ho y a).2.2) ?_
  intro x W hw hx
  obtain ⟨a, ha⟩ := hb x W hw hx
  refine ⟨a, V x a, (ho x a).2.2.1, (ho x a).2.2.2, ?_⟩
  rintro y ⟨z, hy, hxz⟩
  exact ha (hi x y a ⟨z, hxz, hy⟩)

end TopologyByExample.OpenProblems.Resolved.UncountableStratification
