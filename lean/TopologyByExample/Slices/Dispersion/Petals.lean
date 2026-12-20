/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# A countable bouquet with uniform neighbourhoods

A point in petal i has the corresponding coordinate in slot i and the
basepoint elsewhere. Recording its value once more in a common coordinate
gives the same neighbourhood simultaneously in all petals at the root.
The projections retract onto individual petals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PilotPetals

variable {X : Type*}

/-- The common coordinate and the sequence of petal coordinates. -/
def point (o : X) (i : ℕ) (x : X) : X × (ℕ → X) :=
  (x, fun j ↦ if j = i then x else o)

/-- The bouquet of countably many copies of a pointed space. -/
abbrev Space (o : X) := ↥(⋃ i, range (point o i))

/-- The inclusion of petal i. -/
def petal (o : X) (i : ℕ) (x : X) : Space o :=
  ⟨point o i x, mem_iUnion.mpr ⟨i, mem_range_self x⟩⟩

/-- The common vertex of the petals. -/
def root (o : X) : Space o := petal o 0 o

variable {o : X}

/-- The common coordinate on all petals. -/
def coord (z : Space o) : X := z.val.1

/-- Retraction to the i-th petal, sending all other petals to the basepoint. -/
def proj (i : ℕ) (z : Space o) : X := z.val.2 i

/-- Every point belongs to a petal. -/
theorem cover (z : Space o) : ∃ i, z ∈ range (petal o i) := by
  obtain ⟨i, x, h⟩ := mem_iUnion.mp z.property
  exact ⟨i, x, Subtype.ext h⟩

/-- The common coordinate restricts to the identity on each petal. -/
@[simp] theorem coord_petal (i : ℕ) (x : X) : coord (petal o i x) = x := rfl

/-- The root has common coordinate equal to the basepoint. -/
@[simp] theorem coord_root (o : X) : coord (root o) = o := rfl

/-- Every petal identifies its basepoint with the root. -/
@[simp] theorem petal_root (o : X) (i : ℕ) : petal o i o = root o := by
  apply Subtype.ext
  simp [root, petal, point]

/-- Projection retracts the inclusion of the same petal. -/
@[simp] theorem proj_petal (i : ℕ) (x : X) : proj i (petal o i x) = x := by
  simp [proj, petal, point]

/-- Projection collapses every other petal. -/
@[simp] theorem proj_petal_ne {i j : ℕ} (h : i ≠ j) (x : X) : proj i (petal o j x) = o := by
  simp [proj, petal, point, h]

/-- Projection sends the root to the basepoint. -/
@[simp] theorem proj_root (o : X) (i : ℕ) : proj i (root o) = o := by
  simp [proj, root, petal, point]

/-- Each projection records the basepoint or the common coordinate. -/
theorem proj_cases (i : ℕ) (z : Space o) : proj i z = o ∨ proj i z = coord z := by
  obtain ⟨j, x, rfl⟩ := cover z
  rcases eq_or_ne i j with rfl | hn
  · exact Or.inr (proj_petal _ _)
  exact Or.inl (proj_petal_ne hn _)

/-- Only the root has common coordinate equal to the basepoint. -/
@[simp] theorem coord_eq (z : Space o) : coord z = o ↔ z = root o := by
  obtain ⟨i, x, rfl⟩ := cover z
  exact ⟨fun (h : x = o) ↦ h.symm ▸ petal_root o i, fun h ↦ congrArg coord h⟩

/-- A non-root projection determines the complete point. -/
theorem petal_proj {i : ℕ} {z : Space o} (h : proj i z ≠ o) : petal o i (proj i z) = z := by
  obtain ⟨j, x, rfl⟩ := cover z
  rcases eq_or_ne i j with rfl | hn
  · rw [proj_petal]
  exact (h (proj_petal_ne hn _)).elim

instance (o : X) : Nonempty (Space o) := ⟨root o⟩

instance (o : X) [Nontrivial X] : Nontrivial (Space o) := by
  obtain ⟨x, h⟩ := exists_ne o
  exact ⟨petal o 0 x, root o, fun e ↦ h (congrArg coord e)⟩

variable [TopologicalSpace X]

/-- The common coordinate is continuous. -/
theorem continuous_coord : Continuous (coord (o := o)) :=
  continuous_fst.comp continuous_subtypeVal

/-- Each petal retraction is continuous. -/
theorem continuous_proj (i : ℕ) : Continuous (proj (o := o) i) :=
  (continuous_apply i).comp (continuous_snd.comp continuous_subtypeVal)

/-- Every petal inclusion is continuous. -/
theorem continuous_petal (o : X) (i : ℕ) : Continuous (petal o i) := by
  refine Continuous.subtype_mk (continuous_id.prodMk (continuous_pi fun j ↦ ?_)) _
  by_cases h : j = i
  · simp only [ite_eq_left h]
    exact continuous_id
  · simpa only [point, ite_eq_right h] using (continuous_const (X := X) (y := o))

/-- The common coordinate gives the inverse on each petal. -/
theorem embedding_petal (o : X) (i : ℕ) : IsEmbedding (petal o i) :=
  .of_leftInverse (f := coord) (fun _ ↦ rfl) continuous_coord (continuous_petal o i)

/-- Open subsets missing the basepoint remain open on inclusion into one petal. -/
theorem open_image (i : ℕ) {U : Set X} (hu : IsOpen U) (hn : o ∉ U) :
    IsOpen (petal o i '' U) := by
  have e : petal o i '' U = proj i ⁻¹' U := by
    ext z
    constructor
    · rintro ⟨x, hx, rfl⟩
      rwa [mem_preimage, proj_petal]
    intro h
    exact ⟨_, h, petal_proj (fun he ↦ hn (he ▸ show proj i z ∈ U from h))⟩
  rw [e]
  exact hu.preimage (continuous_proj i)

/-- Every neighbourhood of the root contains a common neighbourhood in every petal. -/
theorem uniform_open {U : Set (Space o)} (hu : IsOpen U) (hr : root o ∈ U) :
    ∃ V : Set X, IsOpen V ∧ o ∈ V ∧ coord ⁻¹' V ⊆ U := by
  have ht : Tendsto id (comap (coord (o := o)) (𝓝 o)) (𝓝 (root o)) := by
    apply tendsto_subtype_rng.mpr
    refine Tendsto.prodMk_nhds tendsto_comap (tendsto_pi_nhds.mpr fun i ↦ ?_)
    change Tendsto (proj (o := o) i) _ (𝓝 (proj i (root o)))
    rw [proj_root]
    intro S hs
    refine mem_comap.mpr ⟨S, hs, fun z hz ↦ ?_⟩
    change proj i z ∈ S
    rcases proj_cases i z with h | h
    · rw [h]; exact mem_of_mem_nhds hs
    · rw [h]; exact hz
  obtain ⟨V, hv, hs⟩ := mem_comap.mp (ht (hu.mem_nhds hr))
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hv
  exact ⟨W, ho, hx, (preimage_mono hw).trans hs⟩

/-- If the root moves, a fixed point on the target petal must be genuine. -/
theorem fixedPointProperty (o : X) (h : FixedPointProperty X) :
    FixedPointProperty (Space o) := by
  constructor
  intro f hf
  by_cases hr : f (root o) = root o
  · exact ⟨_, hr⟩
  obtain ⟨i, x, hx⟩ := cover (f (root o))
  obtain ⟨y, hy⟩ := h.out (proj i ∘ f ∘ petal o i)
    ((continuous_proj i).comp (hf.comp (continuous_petal o i)))
  change proj i (f (petal o i y)) = y at hy
  have hn : y ≠ o := by
    intro e
    subst y
    rw [petal_root, ← hx, proj_petal] at hy
    exact hr (hx.symm.trans (hy.symm ▸ petal_root o i))
  exact ⟨petal o i y, (petal_proj (hy.trans_ne hn)).symm.trans
    (congrArg (petal o i) hy)⟩

/-- Deleting any point other than the root preserves connectedness if every
punctured petal is connected. -/
theorem punctured [PreconnectedSpace X] (h : ∀ x : X, IsPreconnected ({x}ᶜ : Set X))
    (z : Space o) (hn : z ≠ root o) : IsPreconnected ({z}ᶜ : Set (Space o)) := by
  let A (i : ℕ) := petal o i ⁻¹' ({z}ᶜ : Set (Space o))
  have ha (i : ℕ) : IsPreconnected (A i) := by
    by_cases hz : z ∈ range (petal o i)
    · obtain ⟨x, rfl⟩ := hz
      unfold A
      rw [preimage_compl, ← image_singleton, (embedding_petal o i).injective.preimage_image]
      exact h x
    · have he : A i = univ := eq_univ_of_forall fun x he ↦ hz ⟨x, he⟩
      rw [he]
      exact isPreconnected_univ
  have he : ({z}ᶜ : Set (Space o)) = ⋃ i, petal o i '' A i := by
    ext w
    constructor
    · intro hw
      obtain ⟨i, x, rfl⟩ := cover w
      exact mem_iUnion.mpr ⟨i, x, hw, rfl⟩
    · intro hw
      obtain ⟨i, x, hx, rfl⟩ := mem_iUnion.mp hw
      exact hx
  rw [he]
  refine isPreconnected_iUnion ⟨root o, mem_iInter.mpr fun i ↦ ?_⟩
    (fun i ↦ (ha i).image _ (continuous_petal o i).continuousOn)
  exact ⟨o, fun e ↦ hn (e.symm.trans (petal_root o i)), petal_root o i⟩

end TopologyByExample.PilotPetals
