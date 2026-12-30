/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle002
import all TopologyByExample.Spaces.LeafBundle002
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Consequences of the lower traces in Rudin's construction

If disjoint closed sets have lower traces intersecting countably,
continuous maps to second-countable regular Hausdorff spaces are
constant on all but countably many lower fibres. Closed discrete sets
also meet only countably many lower fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold TopologicalSpace

universe u

variable {X : Type u} [TopologicalSpace X] {p : D → X}

/-- Trace on the axis of the part parametrised by the lower square. -/
def lowerTrace (p : D → X) (S : Set X) := trace true (p ⁻¹' S)

/-- The separation condition shared by Rudin's two atlases. -/
def SmallIntersections (p : D → X) : Prop :=
  ∀ {S T : Set X}, IsClosed S → IsClosed T → Disjoint S T →
    (lowerTrace p S ∩ lowerTrace p T).Countable

omit [TopologicalSpace X] in
/-- A point on a lower fibre contributes its abscissa to the trace. -/
theorem mem_lowerTrace {S : Set X} {d : D} (h : p d ∈ S) : d.1 ∈ lowerTrace p S :=
  subset_closure (show axis d.1 ∈ place true '' (p ⁻¹' S) from ⟨_, h, rfl⟩)

/-- A continuous map to a second-countable space in which distinct
points have neighbourhoods with disjoint closures varies on at most
countably many fibres. -/
theorem SmallIntersections.constant (h : SmallIntersections p)
    {Y : Type*} [TopologicalSpace Y] [T25Space Y] [SecondCountableTopology Y]
    {f : X → Y} (hf : Continuous f) :
    {x : I | ∃ y z : I, f (p (x, y)) ≠ f (p (x, z))}.Countable := by
  let B := countableBasis Y
  let J := {a : B × B // Disjoint (closure a.1.val) (closure a.2.val)}
  let : Countable B := (countable_countableBasis Y).to_subtype
  have hs (a : J) :=
    h ((isClosed_closure (s := a.val.1.val)).preimage hf)
      ((isClosed_closure (s := a.val.2.val)).preimage hf) (a.property.preimage f)
  refine (countable_iUnion hs).mono ?_
  rintro x ⟨y, z, hn⟩
  obtain ⟨U, hy, ho, V, hz, hv, hd⟩ := exists_open_nhds_disjoint_closure hn
  obtain ⟨u, hu, hyu, hU⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hy ho
  obtain ⟨v, hv, hzv, hV⟩ := (isBasis_countableBasis Y).exists_subset_of_mem_open hz hv
  let a : J := ⟨(⟨u, hu⟩, ⟨v, hv⟩), hd.mono (closure_mono hU) (closure_mono hV)⟩
  exact mem_iUnion.mpr ⟨a, mem_lowerTrace (d := (x, y)) (subset_closure hyu),
    mem_lowerTrace (d := (x, z)) (subset_closure hzv)⟩

/-- In a separable space with genuine lower fibres this prevents a
continuous injection into a metrizable space. -/
theorem SmallIntersections.no_metric [SeparableSpace X]
    (h : SmallIntersections p) (hp : Injective p) : ¬ SubmetrizableSpace X := by
  have aux {Y : Type u} [TopologicalSpace Y] [MetrizableSpace Y] {f : X → Y}
      (hf : Continuous f) (hs : Surjective f) (hi : Injective f) : False := by
    have : SeparableSpace Y := hs.denseRange.separableSpace hf
    let _ := metrizableSpaceMetric Y
    let t : I := ⟨1 / 4, by constructor <;> norm_num⟩
    have htm : t ≠ mid := by
      intro he
      have := congrArg Subtype.val he
      norm_num [t, mid] at this
    have hc : (univ : Set I).Countable := by
      refine (h.constant hf).mono fun x _ ↦ ?_
      exact ⟨t, mid, fun he ↦ htm (congrArg Prod.snd (hp (hi he)))⟩
    rw [← Cardinal.le_aleph0_iff_set_countable, Cardinal.mk_univ,
      Cardinal.mk_Ioo_real zero_lt_one] at hc
    exact Cardinal.aleph0_lt_continuum.not_ge hc
  intro hs
  obtain ⟨t, ht, hm⟩ := hs.exists_metrizable_le
  exact @aux X t hm id (continuous_id_of_le ht) surjective_id injective_id

/-- A closed discrete set meets only countably many lower fibres.
Split off countably many points which already have its full trace. -/
theorem SmallIntersections.countable_projection (h : SmallIntersections p) (hp : Injective p)
    {A : Set X} (hc : IsClosed A) (hd : IsDiscrete A) :
    (Prod.fst '' (p ⁻¹' A)).Countable := by
  by_cases ht : (lowerTrace p A).Countable
  · refine ht.mono ?_
    rintro _ ⟨d, hd, rfl⟩
    exact mem_lowerTrace hd
  obtain ⟨u, hu, he⟩ := trace_sequence (b := true) (s := p ⁻¹' A) ht
  let S := p '' range u
  let T := A \ S
  have hs : S ⊆ A := image_subset_iff.mpr hu
  have hst := h (isClosed_of_subset_discrete_closed hs hd hc)
    (isClosed_of_subset_discrete_closed (show T ⊆ A from sdiff_subset) hd hc)
    disjoint_sdiff_right
  have hT : (lowerTrace p T).Countable := by
    have hts : lowerTrace p T ⊆ lowerTrace p S := by
      have htA : lowerTrace p T ⊆ lowerTrace p A :=
        preimage_mono (closure_mono (image_mono (preimage_mono sdiff_subset)))
      exact htA.trans (he.trans (preimage_mono (closure_mono (image_mono
        (subset_preimage_image p (range u))))))
    exact hst.mono (subset_inter hts subset_rfl)
  refine ((countable_range (Prod.fst ∘ u)).union hT).mono ?_
  rintro _ ⟨d, hd, rfl⟩
  by_cases h : p d ∈ S
  · obtain ⟨_, ⟨n, rfl⟩, hn⟩ := h
    exact Or.inl ⟨n, congrArg Prod.fst (hp hn)⟩
  exact Or.inr (mem_lowerTrace (p := p) (S := T) ⟨hd, h⟩)

/-- If each fibre and the complement of the lower square have
Lindelöf neighbourhoods as subspaces, the whole space has countable extent. -/
theorem SmallIntersections.extent (h : SmallIntersections p) (hp : Injective p)
    (K : Option I → Set X) (hk : ∀ i, IsLindelof (K i))
    (hs : ∀ d, p d ∈ K (some d.1)) (hu : ∀ x, x ∈ K none ∨ x ∈ range p) :
    ∀ A : Set X, ¬ A.Countable → ∃ x, AccPt x (𝓟 A) := by
  refine countableExtent_iff.mpr fun A hc hd ↦ ?_
  let R := Prod.fst '' (p ⁻¹' A)
  let : Countable R := (h.countable_projection hp hc hd).to_subtype
  let L := K none ∪ ⋃ x : R, K (some x.val)
  have hl : IsLindelof L := (hk none).union (isLindelof_iUnion fun _ ↦ hk _)
  have ha : A ⊆ L := by
    intro x hx
    rcases hu x with h | ⟨d, rfl⟩
    · exact Or.inl h
    exact Or.inr (mem_iUnion.mpr ⟨⟨d.1, d, hx, rfl⟩, hs d⟩)
  have hlA := hl.inter_right hc
  rw [inter_eq_self_of_subset_right ha] at hlA
  exact hlA.countable_of_isDiscrete hd

end TopologyByExample.RudinDiagonal
