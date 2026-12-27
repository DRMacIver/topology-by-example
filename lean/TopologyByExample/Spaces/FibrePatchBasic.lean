/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchCondensation

/-!
# Compact patches with labels

The code determines the topology of each patch. The label map
is continuous on it. Together these coordinates separate points
whenever the label space is Hausdorff.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology PiNat
open TwinPatches (cyl_mem cyl_clopen)

/-- Points coded by a Cantor coordinate and a label. -/
abbrev Point (Y : Type) := Code × Y

variable {Y : Type} [TopologicalSpace Y]

/-- Continuity of the label in the relative code topology of a patch. -/
def Tracks (P : Set (Point Y)) : Prop :=
  ∀ y ∈ P, ∀ U ∈ 𝓝 y.2, ∃ n, ∀ z ∈ P, z.1 ∈ cylinder y.1 n → z.2 ∈ U

/-- Agreement between two patches at a point of the second. -/
def Agrees (K L : Set (Point Y)) (y : Point Y) : Prop :=
  ∃ n, ∀ z : Point Y, z.1 ∈ cylinder y.1 n → (z ∈ K ↔ z ∈ L)

/-- Data for the patch topology. -/
structure System (Y : Type) [TopologicalSpace Y] where
  /-- A patch containing each point. -/
  patch : Point Y → Set (Point Y)
  mem : ∀ x, x ∈ patch x
  injective : ∀ x, InjOn Prod.fst (patch x)
  compact : ∀ x, IsCompact (Prod.fst '' patch x)
  countable : ∀ x, (patch x).Countable
  tracks : ∀ x, Tracks (patch x)
  agree : ∀ x, ∀ y ∈ patch x, Agrees (patch x) (patch y) y

namespace System

/-- The space determined by a system of coherent patches. -/
@[ext]
structure Space (M : System Y) where
  /-- Coordinates, comprising a Cantor point and a label. -/
  val : Point Y

variable (M : System Y)

/-- The underlying bijection of pairs with points of the space. -/
def point : Point Y ≃ M.Space :=
  ⟨Space.mk, Space.val, fun _ ↦ rfl, fun _ ↦ rfl⟩

/-- The projection which forgets the label. -/
def code (p : M.Space) : Code := p.val.1

/-- The second coordinate of a point. -/
def label (p : M.Space) : Y := p.val.2

/-- The open patch at the indicated point. -/
def sheet (x : Point Y) : Set M.Space := M.point '' M.patch x

/-- Restrict a patch by an initial string of its central code. -/
def cut (x : Point Y) (n : ℕ) : Set M.Space := M.sheet x ∩ M.code ⁻¹' cylinder x.1 n

theorem sheet_mem (x : Point Y) : M.point x ∈ M.sheet x := mem_image_of_mem _ (M.mem x)

theorem cut_mem (x : Point Y) (n : ℕ) : M.point x ∈ M.cut x n :=
  ⟨M.sheet_mem x, self_mem_cylinder x.1 n⟩

theorem cut_anti (x : Point Y) : Antitone (M.cut x) :=
  fun _ _ h ↦ inter_subset_inter_right _ (preimage_mono (cylinder_anti _ h))

instance : TopologicalSpace M.Space where
  IsOpen U := ∀ x, M.point x ∈ U → ∃ n, M.cut x n ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨n, hn⟩ := hu x hx.1
    obtain ⟨m, hm⟩ := hv x hx.2
    exact ⟨max n m, subset_inter ((M.cut_anti x (le_max_left _ _)).trans hn)
      ((M.cut_anti x (le_max_right _ _)).trans hm)⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := hu V hv x hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hv)⟩

theorem open_iff {U : Set M.Space} :
    IsOpen U ↔ ∀ x, M.point x ∈ U → ∃ n, M.cut x n ⊆ U := Iff.rfl

theorem continuous_code : Continuous M.code := by
  refine continuous_def.mpr fun U hu ↦ (M.open_iff).mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := cyl_mem (hu.mem_nhds (show x.1 ∈ U from hx))
  exact ⟨n, fun _ h ↦ hn h.2⟩

theorem continuous_label : Continuous M.label := by
  refine continuous_def.mpr fun U hu ↦ M.open_iff.mpr fun x hx ↦ ?_
  obtain ⟨n, hn⟩ := M.tracks x x (M.mem x) U (hu.mem_nhds hx)
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨z, hz, rfl⟩, hs⟩
  exact hn z hz hs

theorem continuous_val : Continuous (Space.val : M.Space → Code × Y) :=
  M.continuous_code.prodMk M.continuous_label

theorem open_sheet (x : Point Y) : IsOpen (M.sheet x) := by
  refine M.open_iff.mpr fun y hy ↦ ?_
  have hm := (M.point.injective.mem_set_image).mp hy
  obtain ⟨n, hn⟩ := M.agree x y hm
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨z, hz, rfl⟩, hs⟩
  exact mem_image_of_mem _ ((hn z hs).mpr hz)

theorem open_cut (x : Point Y) (n : ℕ) : IsOpen (M.cut x n) :=
  (M.open_sheet x).inter ((cyl_clopen x.1 n).2.preimage M.continuous_code)

end System

end TopologyByExample.FibrePatches
