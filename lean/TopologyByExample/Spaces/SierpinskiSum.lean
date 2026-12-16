/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GridProperties

/-!
# A hereditarily paracompact scattered space with no countable dispersion set

The witness is the disjoint sum of continuum many Sierpiński spaces: the points are pairs
`(r, b)` with `r : ℝ` and `b : Bool`, and a set is open when it contains `(r, true)` whenever it
contains `(r, false)`. Every point `x` has a smallest open neighbourhood `M x`, with at most two
points, all inside one summand.

* Every subspace is paracompact: the sets `M x` (intersected with the subspace) refine every open
  cover and form a locally finite family, since `M z` meets `M x` only when `x` and `z` lie in the
  same summand.
* It is scattered: in a nonempty set, a point `(r, true)` is isolated if present, and otherwise any
  point `(r, false)` is.
* Removing a countable set leaves a whole summand `{(r, false), (r, true)}`, which is connected,
  so no countable set is a dispersion set.

The declarations are in the namespace `TopologyByExample.SierpinskiSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.SierpinskiSum

/-- A point of the sum of continuum many Sierpiński spaces. -/
@[ext]
structure SP : Type where
  /-- The summand. -/
  idx : ℝ
  /-- Whether the point is the open point of its summand. -/
  top : Bool

/-- A set is open if it contains the open point of every summand it meets in the closed point. -/
instance : TopologicalSpace SP where
  IsOpen U := ∀ r, (⟨r, false⟩ : SP) ∈ U → (⟨r, true⟩ : SP) ∈ U
  isOpen_univ _ _ := mem_univ _
  isOpen_inter _ _ hU hV r h := ⟨hU r h.1, hV r h.2⟩
  isOpen_sUnion _ hS r := fun ⟨u, hu, h⟩ ↦ ⟨u, hu, hS u hu r h⟩

theorem isOpen_iff {U : Set SP} : IsOpen U ↔ ∀ r, (⟨r, false⟩ : SP) ∈ U → (⟨r, true⟩ : SP) ∈ U :=
  Iff.rfl

/-- The smallest open neighbourhood of a point. -/
def M (x : SP) : Set SP := {y | y.idx = x.idx ∧ (x.top = true → y.top = true)}

theorem isOpen_M (x : SP) : IsOpen (M x) := fun _ h ↦ ⟨h.1, fun _ ↦ rfl⟩

theorem mem_M (x : SP) : x ∈ M x := ⟨rfl, id⟩

theorem M_subset {x : SP} {U : Set SP} (hU : IsOpen U) (hx : x ∈ U) : M x ⊆ U := by
  rintro ⟨r, b⟩ ⟨hr, hb⟩
  obtain ⟨xr, xb⟩ := x
  simp only at hr hb
  subst hr
  cases xb with
  | true => simpa [hb rfl] using hx
  | false => cases b with
    | false => exact hx
    | true => exact hU _ hx

instance : HereditarilyParacompactSpace SP := by
  refine ⟨fun S ↦ ⟨fun α s hso hsU ↦ ?_⟩⟩
  refine ⟨S, fun x ↦ Subtype.val ⁻¹' M x.val, fun x ↦ (isOpen_M x.val).preimage
    continuous_subtypeVal, eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x, mem_M x.val⟩, ?_, ?_⟩
  · intro z
    refine ⟨Subtype.val ⁻¹' M z.val, ((isOpen_M z.val).preimage continuous_subtypeVal).mem_nhds
      (mem_M z.val), ?_⟩
    refine Finite.of_finite_image (f := fun x : S ↦ x.val.top) (toFinite _) ?_
    rintro x ⟨y, ⟨hyx, -⟩, hyz, -⟩ x' ⟨y', ⟨hyx', -⟩, hyz', -⟩ h
    exact Subtype.ext (SP.ext (by rw [← hyx, hyz, ← hyz', hyx']) h)
  · intro x
    obtain ⟨a, ha⟩ := mem_iUnion.1 (hsU.symm ▸ mem_univ x : x ∈ ⋃ a, s a)
    obtain ⟨V, hV, hVa⟩ := isOpen_induced_iff.1 (hso a)
    refine ⟨a, fun y hy ↦ ?_⟩
    rw [← hVa] at ha ⊢
    exact M_subset hV ha hy

instance : ScatteredSpace SP := by
  refine ⟨fun s hs ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have key : ∀ z ∈ s, (∀ y ∈ s, y ∈ M z → y = z) → False := fun z hz hiso ↦ by
    obtain ⟨y, ⟨hyM, hys⟩, hyz⟩ :=
      accPt_iff_nhds.1 (hs z hz) _ ((isOpen_M z).mem_nhds (mem_M z))
    exact hyz (hiso y hys hyM)
  by_cases ht : (⟨x.idx, true⟩ : SP) ∈ s
  · refine key _ ht fun y _ hy ↦ SP.ext hy.1 (hy.2 rfl)
  · refine key x hx fun y hys hy ↦ ?_
    obtain ⟨r, b⟩ := y
    obtain ⟨hr, hb⟩ := hy
    simp only at hr hb
    subst hr
    cases b with
    | true => exact (ht hys).elim
    | false =>
      cases hxb : x.top with
      | true => simp [hxb] at hb
      | false => exact SP.ext rfl hxb.symm

theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet SP := by
  rintro ⟨D, hD, hDc⟩
  obtain ⟨r, hr⟩ : ∃ r, r ∉ SP.idx '' D := by
    by_contra h
    push Not at h
    exact not_countable_univ ((hD.image SP.idx).mono fun r _ ↦ h r)
  have hsub : ({⟨r, false⟩, ⟨r, true⟩} : Set SP) ⊆ Dᶜ := by
    rintro y (rfl | rfl) hy <;> exact hr ⟨_, hy, rfl⟩
  have hpre : IsPreconnected ({⟨r, false⟩, ⟨r, true⟩} : Set SP) := by
    have key : ∀ u : Set SP, IsOpen u →
        (({⟨r, false⟩, ⟨r, true⟩} : Set SP) ∩ u).Nonempty → (⟨r, true⟩ : SP) ∈ u := by
      rintro u hu ⟨y, (rfl | rfl), hy⟩
      · exact hu r hy
      · exact hy
    intro u v hu hv _ hsu hsv
    exact ⟨⟨r, true⟩, by simp, key u hu hsu, key v hv hsv⟩
  have := hDc _ hsub hpre (mem_insert _ _) (mem_insert_of_mem _ rfl)
  simp at this

end TopologyByExample.SierpinskiSum
