/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationPoints
public import TopologyByExample.Theorems.ArtinianStabilizers
public import TopologyByExample.Theorems.SeparationMore

/-!
# Closed sets and separation with indiscrete fibres

Closed discrete kernels use precisely the closed points. In an Alexandrov
space a pair of closed sets can be separated if and only if no point
specialises to points of both sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

variable (h : IndiscreteFibres m p)

include h

/-- A preimage is countable exactly when the set and each of its fibres
are countable. -/
theorem countable_preimage_iff (s : Set X) :
    (p ⁻¹' s).Countable ↔ s.Countable ∧ ∀ x ∈ s, m x ≤ ℵ₀ := by
  constructor
  · intro hc
    refine ⟨by simpa only [image_preimage_eq _ h.surjective] using hc.image p, ?_⟩
    intro x hx
    exact (h.countable_fibre _).mp (hc.mono (preimage_mono (singleton_subset_iff.mpr hx)))
  rintro ⟨hc, hf⟩
  rw [← biUnion_of_singleton s, preimage_iUnion₂]
  exact hc.biUnion fun x hx ↦ (h.countable_fibre _).mpr (hf x hx)

/-- Countability of a point closure can be read off from the fibre sizes
on all its specialisations. -/
theorem countable_closure_iff (y : Y) :
    (closure {y}).Countable ↔ (closure {p y}).Countable ∧ ∀ x, p y ⤳ x → m x ≤ ℵ₀ := by
  rw [h.inducing.closure_eq_preimage_closure_image, image_singleton, h.countable_preimage_iff]
  simp only [specializes_iff_mem_closure]

variable [ArtinianSpace X]

/-- The D-space property holds exactly when each point has a closed
specialisation carrying a singleton fibre. -/
theorem dSpace_iff :
    VanDouwenDSpace Y ↔ ∀ x : X, ∃ z, x ⤳ z ∧ IsClosed ({z} : Set X) ∧ m z = 1 := by
  have : ArtinianSpace Y := h.artinian_iff.mpr inferInstance
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  constructor
  · intro hd x
    obtain ⟨D, hc, hd, he⟩ := hd (fun y ↦ nhdsKer {y}) fun _ ↦
      ⟨subset_nhdsKer (mem_singleton _), isOpen_nhdsKer⟩
    obtain ⟨y, rfl⟩ := h.surjective x
    obtain ⟨z, hz, hy⟩ := mem_iUnion₂.mp (he.symm ▸ mem_univ y)
    exact ⟨p z, (mem_nhdsKer_singleton.mp hy).map h.inducing.continuous,
      (h.isClosed_singleton_iff z).mp
        (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hz) hd hc)⟩
  intro hx N hN
  let D := closedPoints Y
  have : T1Space D := by
    constructor
    intro y
    have hs : IsClosed ({y.val} : Set Y) := y.property
    convert! hs.preimage (continuous_subtypeVal (p := fun z ↦ z ∈ D))
    ext z
    exact Subtype.val_injective.eq_iff.symm
  have : ArtinianSpace D := ArtinianSpace.of_isInducing IsInducing.subtypeVal
  have hf : D.Finite := ArtinianSpace.finite
  have hc : IsClosed D := by
    rw [← biUnion_of_singleton D]
    exact hf.isClosed_biUnion fun _ hz ↦ hz
  refine ⟨D, hc, hf.isDiscrete_of_subset_closedPoints subset_rfl, eq_univ_of_forall fun y ↦ ?_⟩
  obtain ⟨x, hy, h₁⟩ := hx (p y)
  obtain ⟨z, rfl⟩ := h.surjective x
  exact mem_iUnion₂.mpr ⟨z, (h.isClosed_singleton_iff z).mpr h₁,
    (h.inducing.specializes_iff.mp hy).mem_open (hN z).2 (hN z).1⟩

/-- Collectionwise Hausdorffness is equivalent to uniqueness of a closed
specialisation with singleton fibre whenever such a point exists. -/
theorem collectionwiseHausdorff_iff :
    CollectionwiseHausdorffSpace Y ↔ ∀ x y z : X, x ⤳ y → x ⤳ z →
      IsClosed ({y} : Set X) → m y = 1 → IsClosed ({z} : Set X) → m z = 1 → y = z := by
  have : ArtinianSpace Y := h.artinian_iff.mpr inferInstance
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  constructor
  · intro _ x y z hxy hxz hy hm hz hn
    obtain ⟨u, rfl⟩ := h.surjective x
    obtain ⟨v, rfl⟩ := h.surjective y
    obtain ⟨w, rfl⟩ := h.surjective z
    exact congrArg p (PointStabilizers.unique_closed
      ((h.isClosed_singleton_iff v).mpr ⟨hy, hm⟩) ((h.isClosed_singleton_iff w).mpr ⟨hz, hn⟩)
      (h.inducing.specializes_iff.mp hxy) (h.inducing.specializes_iff.mp hxz))
  intro hu
  constructor
  intro D hc hd
  refine ⟨fun i ↦ nhdsKer {i.val}, fun _ ↦ isOpen_nhdsKer,
    fun _ ↦ subset_nhdsKer (mem_singleton _), fun i j hij ↦ disjoint_left.mpr ?_⟩
  intro x hxi hxj
  obtain ⟨hi, hm⟩ := (h.isClosed_singleton_iff i.val).mp
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc)
  obtain ⟨hj, hn⟩ := (h.isClosed_singleton_iff j.val).mp
    (isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr j.property) hd hc)
  have he := hu (p x) (p i) (p j) ((mem_nhdsKer_singleton.mp hxi).map h.inducing.continuous)
    ((mem_nhdsKer_singleton.mp hxj).map h.inducing.continuous) hi hm hj hn
  apply hij
  apply Subtype.ext
  have hy : i.val ∈ p ⁻¹' {p j.val} := he
  rwa [(h.preimage_singleton_iff _).mpr hn, mem_singleton_iff] at hy

/-- Pseudonormality tests pairs of principal closed sets with one side
countable, taking the fibre sizes into account. -/
theorem pseudonormal_iff :
    PseudonormalSpace Y ↔ ∀ x y z : X, x ⤳ y → x ⤳ z → (closure {y}).Countable →
      (∀ a, y ⤳ a → m a ≤ ℵ₀) → ∃ w, y ⤳ w ∧ z ⤳ w := by
  have : ArtinianSpace Y := h.artinian_iff.mpr inferInstance
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  constructor
  · intro hp x y z hxy hxz hc hm
    obtain ⟨u, rfl⟩ := h.surjective x
    obtain ⟨v, rfl⟩ := h.surjective y
    obtain ⟨w, rfl⟩ := h.surjective z
    by_contra hn
    have hd : Disjoint (closure {v}) (closure {w}) := by
      refine disjoint_left.mpr fun a hv hw ↦ hn ⟨p a,
        (specializes_iff_mem_closure.mpr hv).map h.inducing.continuous,
        (specializes_iff_mem_closure.mpr hw).map h.inducing.continuous⟩
    obtain ⟨U, V, ho, hv, hs, ht, he⟩ := hp.out ((h.countable_closure_iff v).mpr ⟨hc, hm⟩)
      isClosed_closure isClosed_closure hd
    exact disjoint_left.mp he ((h.inducing.specializes_iff.mp hxy).mem_open ho
      (hs (subset_closure (mem_singleton v)))) ((h.inducing.specializes_iff.mp hxz).mem_open hv
      (ht (subset_closure (mem_singleton w))))
  intro hp
  constructor
  intro s t hc hs ht hd
  refine ⟨nhdsKer s, nhdsKer t, isOpen_nhdsKer, isOpen_nhdsKer, subset_nhdsKer,
    subset_nhdsKer, disjoint_left.mpr ?_⟩
  intro x hxs hxt
  obtain ⟨y, hy, hxy⟩ := mem_nhdsKer_iff_specializes.mp hxs
  obtain ⟨z, hz, hxz⟩ := mem_nhdsKer_iff_specializes.mp hxt
  have he := (h.countable_closure_iff y).mp
    (hc.mono (closure_minimal (singleton_subset_iff.mpr hy) hs))
  obtain ⟨w, hyw, hzw⟩ := hp (p x) (p y) (p z) (hxy.map h.inducing.continuous)
    (hxz.map h.inducing.continuous) he.1 he.2
  obtain ⟨u, rfl⟩ := h.surjective w
  exact disjoint_left.mp hd ((h.inducing.specializes_iff.mp hyw).mem_closed hs hy)
    ((h.inducing.specializes_iff.mp hzw).mem_closed ht hz)

end TopologyByExample.IndiscreteFibres
