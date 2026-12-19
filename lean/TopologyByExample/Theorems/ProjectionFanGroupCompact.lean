/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFan
import Mathlib.Topology.Separation.Connected

/-!
# Compact sets in filtered stars

Suppose every infinite set of arms has an infinite subset that a
filter member misses. A compact set meets only finitely many arms
outside any common neighbourhood of the marked point. Indeed, the
missed arms outside that neighbourhood lie off an open set containing
the centre. The remaining compact set admits a finite cover by
punctured arms.

For compact connected nontrivial arms the centre is then the only
point without a compact neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.IndependentProjection.Fan

open Space

variable {ι X : Type} {F : Filter ι} {P : Set X} {o : X} [TopologicalSpace X]

private def cone (A : Set ι) (V : Set X) : Set (Space F P o) := {z | match z with
  | hub => True
  | pt i y => i ∈ A ∨ y.val ∈ V}

omit [TopologicalSpace X] in
private theorem mem_cone {V : Set X} (ho : o ∈ V) (A : Set ι) (i : ι) (x : X) :
    (arm i x : Space F P o) ∈ cone A V ↔ i ∈ A ∨ x ∈ V := by
  by_cases h : x = o
  · subst x
    simp [cone, ho]
  rw [arm_ne _ h]
  rfl

private theorem cone_open {A : Set ι} (ha : A ∈ F) {V : Set X} (hv : IsOpen V) (ho : o ∈ V) :
    IsOpen (cone A V : Set (Space F P o)) := by
  refine ⟨fun i ↦ ?_, fun _ ↦ ⟨⟨V, hv.mem_nhds ho, fun i x hx ↦
    (mem_cone ho A i x).mpr (.inr hx)⟩, ?_⟩⟩
  · by_cases h : i ∈ A
    · convert isOpen_univ (X := X) using 1
      ext x
      simp [mem_cone ho, h]
    convert hv using 1
    ext x
    simp [mem_cone ho, h]
  filter_upwards [ha] with i hi
  exact fun x _ ↦ (mem_cone ho A i x).mpr (.inl hi)

variable [T1Space X]

theorem open_punctured_arm (i : ι) : IsOpen (range (pt i : _ → Space F P o)) := by
  convert open_arm (F := F) (P := P) (o := o) i (isOpen_compl_singleton (x := o))
    (by simp) using 1
  ext z
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x.val, x.prop, arm_ne _ x.prop⟩
  rintro ⟨x, hx, rfl⟩
  exact ⟨⟨x, hx⟩, (arm_ne _ hx).symm⟩

/-- A compact set missing the centre has finite support. -/
theorem finite_arms {K : Set (Space F P o)} (hk : IsCompact K) (hh : hub ∉ K) :
    {i | ∃ y, pt i y ∈ K}.Finite := by
  classical
  have hc : K ⊆ ⋃ i, range (pt i : _ → Space F P o) := by
    rintro (_ | ⟨i, y⟩) hz
    · exact (hh hz).elim
    exact mem_iUnion.mpr ⟨i, mem_range_self y⟩
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover _ open_punctured_arm hc
  apply s.finite_toSet.subset
  rintro i ⟨y, hy⟩
  obtain ⟨j, hj, z, he⟩ := mem_iUnion₂.mp (hs hy)
  exact (pt.inj he).1 ▸ hj

variable (hsmall : ∀ D : Set ι, D.Infinite → ∃ A ∈ F, (D \ A).Infinite)

include hsmall in
/-- Away from a common neighbourhood of the centre, a compact set has
finite support even when the set contains the centre. -/
theorem finite_far {K : Set (Space F P o)} (hk : IsCompact K) {V : Set X} (hv : IsOpen V)
    (ho : o ∈ V) : {i | ∃ y, pt i y ∈ K ∧ y.val ∉ V}.Finite := by
  by_contra hinf
  obtain ⟨A, ha, hA⟩ := hsmall _ hinf
  have h := finite_arms (hk.inter_right (cone_open ha hv ho).isClosed_compl)
    (fun ht ↦ ht.2 trivial)
  apply hA
  apply h.subset
  rintro i ⟨⟨y, hy, hn⟩, hi⟩
  exact ⟨y, hy, fun h ↦ Or.elim h hi hn⟩

variable [Infinite ι] [Nontrivial X] [ConnectedSpace X]

include hsmall in
theorem hub_not_compact_neighbourhood {K : Set (Space F P o)} (hk : IsCompact K) :
    K ∉ 𝓝 (hub : Space F P o) := by
  intro hu
  obtain ⟨U, hU, hu, hh⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hm⟩ := (hu.2 hh).1
  obtain ⟨x, hx, hne⟩ := mem_closure_iff_nhds.mp (dense_compl_singleton o o) V hv
  change x ≠ o at hne
  have hf := finite_far hsmall hk (isOpen_compl_singleton (x := x)) (show o ≠ x from hne.symm)
  apply infinite_univ (α := ι)
  refine hf.subset fun i _ ↦ ⟨⟨x, hne⟩, ?_, fun hn ↦ hn rfl⟩
  rw [← arm_ne i hne]
  exact hU (hm i hx)

variable [CompactSpace X]

include hsmall in
/-- The centre is fixed because every other point has a compact neighbourhood. -/
theorem homeo_hub (e : Space F P o ≃ₜ Space F P o) : e hub = hub := by
  cases he : e hub with
  | hub => rfl
  | pt i y =>
    exfalso
    have hk : IsCompact (range (arm i : X → Space F P o)) := isCompact_range (continuous_arm i)
    apply hub_not_compact_neighbourhood hsmall (hk.image e.symm.continuous)
    have h : range (pt i : _ → Space F P o) ⊆ range (arm i) := by
      rintro _ ⟨z, rfl⟩
      exact ⟨_, arm_ne _ z.prop⟩
    have hn : range (arm i) ∈ 𝓝 (e hub) :=
      mem_of_superset ((open_punctured_arm i).mem_nhds ⟨y, he.symm⟩) h
    exact mem_of_superset (e.continuous.continuousAt.preimage_mem_nhds hn)
      (fun z hz ↦ ⟨e z, hz, e.symm_apply_apply z⟩)

end TopologyByExample.IndependentProjection.Fan
