/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Specialization
public import Mathlib.Topology.Compactness.Compact

/-!
# Two open wings over a closed base with a pair of poles on each side

Each base point forces both copies of its fibre into every neighbourhood. The
two poles of either side have the whole side as their least neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DoubleRay

/-- The map from either open wing to the closed base. -/
structure Link (W X : Type) [TopologicalSpace W] [TopologicalSpace X] where
  /-- Projection to the base. -/
  map : W → X
  /-- The projection is continuous, closed and has compact fibres. -/
  proper : IsProperMap map
  /-- Every base point has a lift. -/
  onto : Function.Surjective map

/-- Two identical copies of the base. -/
def Link.refl (X : Type) [TopologicalSpace X] : Link X X :=
  ⟨id, isProperMap_id, Function.surjective_id⟩

variable {X W : Type} [TopologicalSpace X] [TopologicalSpace W]

/-- The closed base, two open wings and four poles. -/
inductive Space (q : Link W X)
  /-- A point of the base. -/
  | base (x : X)
  /-- A point on one of the open sides. -/
  | wing (b : Bool) (x : W)
  /-- One of the two poles on a side. -/
  | pole (b i : Bool)

open Space

variable {q : Link W X}

instance : Nonempty (Space q) := ⟨pole false false⟩

/-- All points of a given side, including the poles. -/
def cap (b : Bool) : Set (Space q) := range (wing b) ∪ range (pole b)

/-- A subset of the base together with both copies of its fibre. -/
def band (q : Link W X) (U : Set X) : Set (Space q) := base '' U ∪ ⋃ b, wing b '' (q.map ⁻¹' U)

@[simp] theorem base_notMem_cap {b : Bool} {x : X} : base x ∉ cap (q := q) b := by simp [cap]

@[simp] theorem wing_mem_cap {a b : Bool} {x : W} : wing a x ∈ cap (q := q) b ↔ a = b := by
  simp [cap, eq_comm]

@[simp] theorem pole_mem_cap {a b i : Bool} : pole a i ∈ cap (q := q) b ↔ a = b := by
  cases i <;> simp [cap, eq_comm]

@[simp] theorem base_mem_band {U : Set X} {x : X} : base x ∈ band q U ↔ x ∈ U := by
  simp [band]

@[simp] theorem wing_mem_band {U : Set X} {x : W} {b : Bool} :
    wing b x ∈ band q U ↔ q.map x ∈ U := by simp [band]

@[simp] theorem pole_notMem_band {U : Set X} {b i : Bool} : pole b i ∉ band q U := by
  simp [band]

instance : TopologicalSpace (Space q) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (∀ b, IsOpen (wing b ⁻¹' U)) ∧
    (∀ x, base (q.map x) ∈ U → ∀ b, wing b x ∈ U) ∧ (∀ b i, pole b i ∈ U → cap b ⊆ U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ, fun _ _ _ ↦ trivial,
    fun _ _ _ ↦ subset_univ _⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun b ↦ (hu.2.1 b).inter (hv.2.1 b),
    fun x h b ↦ ⟨hu.2.2.1 x h.1 b, hv.2.2.1 x h.2 b⟩,
    fun b i h ↦ subset_inter (hu.2.2.2 b i h.1) (hv.2.2.2 b i h.2)⟩
  isOpen_sUnion s hs := by
    refine ⟨?_, fun b ↦ ?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U h ↦ (hs U h).2.1 b
    · rintro x ⟨U, h, hx⟩ b
      exact ⟨U, h, (hs U h).2.2.1 x hx b⟩
    · rintro b i ⟨U, h, hp⟩
      exact ((hs U h).2.2.2 b i hp).trans (subset_sUnion_of_mem h)

theorem base_cont : Continuous (base : X → Space q) := continuous_def.mpr fun _ h ↦ h.1

theorem wing_cont (b : Bool) : Continuous (wing b : W → Space q) :=
  continuous_def.mpr fun _ h ↦ h.2.1 b

theorem cap_open (b : Bool) : IsOpen (cap (q := q) b) := by
  refine ⟨?_, fun a ↦ ?_, fun _ h ↦ (base_notMem_cap h).elim, fun a i h ↦ ?_⟩
  · simp [cap, preimage]
  · by_cases ha : a = b <;> simp [preimage, ha]
  · rw [pole_mem_cap.mp h]

theorem band_open {U : Set X} (hu : IsOpen U) : IsOpen (band q U) := by
  refine ⟨?_, fun _ ↦ ?_, fun _ h _ ↦ wing_mem_band.mpr (base_mem_band.mp h),
    fun _ _ h ↦ (pole_notMem_band h).elim⟩
  · simpa [preimage] using hu
  · simpa [preimage] using hu.preimage q.proper.continuous

theorem wing_open (b : Bool) : IsOpenMap (wing b : W → Space q) := by
  intro U hu
  refine ⟨?_, fun a ↦ ?_, ?_, ?_⟩
  · simp [preimage]
  · by_cases h : b = a <;> simp [preimage, h, hu]
  · simp
  · simp

theorem base_emb : IsClosedEmbedding (base : X → Space q) := by
  have emb : IsEmbedding (base : X → Space q) := by
    refine ⟨⟨TopologicalSpace.ext (funext fun U ↦ propext ?_)⟩, fun _ _ h ↦ base.inj h⟩
    rw [isOpen_induced_iff]
    refine ⟨fun h ↦ ⟨band q U, band_open h, ?_⟩, ?_⟩
    · ext
      simp
    · rintro ⟨V, hv, rfl⟩
      exact hv.preimage base_cont
  refine ⟨emb, isOpen_compl_iff.mp ?_⟩
  have e : (range (base : X → Space q))ᶜ = ⋃ b, cap b := by
    ext z
    cases z <;> simp
  rw [e]
  exact isOpen_iUnion cap_open

theorem wing_emb (b : Bool) : IsOpenEmbedding (wing b : W → Space q) :=
  .of_continuous_injective_isOpenMap (wing_cont b)
    (fun _ _ h ↦ (wing.inj h).2) (wing_open b)

theorem cap_sub {V : Set (Space q)} (hv : IsOpen V) {b i : Bool} (h : pole b i ∈ V) :
    cap b ⊆ V := hv.2.2.2 b i h

theorem band_sub {V : Set (Space q)} (hv : IsOpen V) :
    band q (base ⁻¹' V) ⊆ V := by
  rintro _ (⟨x, hx, rfl⟩ | h)
  · exact hx
  obtain ⟨b, x, hx, rfl⟩ := mem_iUnion.mp h
  exact hv.2.2.1 x hx b

theorem wing_base (b : Bool) (x : W) : wing (q := q) b x ⤳ base (q.map x) :=
  specializes_iff_forall_open.mpr fun _ h hx ↦ h.2.2.1 x hx b

theorem spec_pole {b : Bool} {z : Space q} (h : z ∈ cap b) (i : Bool) : z ⤳ pole b i :=
  specializes_iff_forall_open.mpr fun _ ho hp ↦ cap_sub ho hp h

theorem cap_compact (b : Bool) : IsCompact (cap (q := q) b) := by
  have e : cap (q := q) b = nhdsKer {pole b false} := by
    refine Subset.antisymm (fun z hz ↦ ?_)
      ((cap_open b).nhdsKer_subset.mpr (by simp))
    exact mem_nhdsKer_iff_specializes.mpr ⟨_, rfl, spec_pole hz false⟩
  rw [e]
  exact isCompact_singleton.nhdsKer

end TopologyByExample.DoubleRay
