/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Data.Finsupp.Single
public import Mathlib.Topology.Separation.CompletelyRegular
import Mathlib.Data.Finsupp.Encodable

/-!
# A paratopological group with prescribed leading indices

Following the leading-term construction in Deklan Webster's solution of
TBE-OP-4190, label the coordinates of the free abelian group by the
points of a countable space other than a distinguished root. From a
point x one moves to y by increasing the first coordinate where they
differ. Permitting the indices labelled by a neighbourhood of the root
gives clopen neighbourhoods of x. This formulation lets us recover the
original space from any dense set when all nonroot points are isolated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Leading

variable {X : Type*} {r : X}

/-- Integer vectors with finitely many nonzero coordinates, indexed by
an enumeration of the points different from the root. -/
def Group (_e : ℕ ≃ {x : X // x ≠ r}) := ℕ →₀ ℤ

variable {e : ℕ ≃ {x : X // x ≠ r}}

instance : AddCommGroup (Group e) := inferInstanceAs (AddCommGroup (ℕ →₀ ℤ))
instance : Countable (Group e) := inferInstanceAs (Countable (ℕ →₀ ℤ))
instance : Nontrivial (Group e) := inferInstanceAs (Nontrivial (ℕ →₀ ℤ))

/-- The entries of an integer vector. -/
def coord (x : Group e) (i : ℕ) : ℤ := (show ℕ →₀ ℤ from x) i

/-- The first difference is at n, and the entry increases. -/
def Step (x y : Group e) (n : ℕ) : Prop :=
  (∀ i < n, coord x i = coord y i) ∧ coord x n < coord y n

variable {x y z : Group e} {n m : ℕ}

/-- A strict increase separates its endpoints. -/
theorem Step.ne (h : Step x y n) : x ≠ y := by
  rintro rfl
  exact lt_irrefl _ h.2

/-- The index of the first difference is unique. -/
theorem Step.unique (h : Step x y n) (g : Step x y m) : n = m :=
  le_antisymm (le_of_not_gt fun h' ↦ g.2.ne (h.1 _ h'))
    (le_of_not_gt fun h' ↦ h.2.ne (g.1 _ h'))

/-- Two successive increases combine at the earlier of their two indices. -/
theorem Step.trans (h : Step x y n) (g : Step y z m) : Step x z (min n m) := by
  refine ⟨fun i hi ↦ (h.1 i (hi.trans_le (min_le_left _ _))).trans
    (g.1 i (hi.trans_le (min_le_right _ _))), ?_⟩
  rcases lt_trichotomy n m with hl | rfl | hl
  · rw [min_eq_left hl.le, ← g.1 n hl]
    exact h.2
  · rw [min_self]
    exact h.2.trans g.2
  rw [min_eq_right hl.le, h.1 m hl]
  exact g.2

/-- The first difference is translation invariant. -/
theorem Step.shift (h : Step x y n) (a : Group e) : Step (x + a) (y + a) n := by
  have he (b : Group e) (i : ℕ) : coord (b + a) i = coord b i + coord a i := rfl
  exact ⟨fun i hi ↦ by rw [he, he, h.1 i hi], by rw [he, he]; exact add_lt_add_left h.2 _⟩

/-- A basic set from x with permitted labels V. -/
def basic (x : Group e) (V : Set X) : Set (Group e) :=
  {y | y = x ∨ ∃ n, (e n).val ∈ V ∧ Step x y n}

variable {U V : Set X}

/-- A basic set contains its centre. -/
theorem self_mem (x : Group e) (V : Set X) : x ∈ basic x V := .inl rfl

/-- Increasing the set of permitted labels enlarges a basic set. -/
theorem basic_mono (x : Group e) (h : U ⊆ V) : basic x U ⊆ basic x V := by
  rintro y (rfl | ⟨n, hn, hs⟩)
  · exact self_mem _ _
  exact .inr ⟨n, h hn, hs⟩

/-- Two successive moves with permitted labels again have a permitted label. -/
theorem basic_trans (h : y ∈ basic x V) (g : z ∈ basic y V) : z ∈ basic x V := by
  rcases h with rfl | ⟨n, hn, hs⟩
  · exact g
  rcases g with rfl | ⟨m, hm, ht⟩
  · exact .inr ⟨n, hn, hs⟩
  refine .inr ⟨min n m, ?_, hs.trans ht⟩
  rcases min_choice n m with h | h <;> rw [h] <;> assumption

/-- The same labels are permitted after translation. -/
theorem basic_shift (h : y ∈ basic x V) (a : Group e) : y + a ∈ basic (x + a) V := by
  rcases h with rfl | ⟨n, hn, hs⟩
  · exact self_mem _ _
  exact .inr ⟨n, hn, hs.shift a⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Group e) where
  IsOpen A := ∀ x ∈ A, ∃ V ∈ 𝓝 r, basic x V ⊆ A
  isOpen_univ _ _ := ⟨univ, univ_mem, subset_univ _⟩
  isOpen_inter _ _ ha hb x hx := by
    obtain ⟨U, hu, hU⟩ := ha x hx.1
    obtain ⟨V, hv, hV⟩ := hb x hx.2
    exact ⟨U ∩ V, inter_mem hu hv, subset_inter ((basic_mono _ inter_subset_left).trans hU)
      ((basic_mono _ inter_subset_right).trans hV)⟩
  isOpen_sUnion _ h x hx := by
    obtain ⟨A, ha, hA⟩ := mem_sUnion.mp hx
    obtain ⟨V, hv, hV⟩ := h _ ha x hA
    exact ⟨V, hv, hV.trans (subset_sUnion_of_mem ha)⟩

/-- A neighbourhood of the root gives an open set in the group. -/
theorem basic_open (x : Group e) (hv : V ∈ 𝓝 r) : IsOpen (basic x V) :=
  fun _ hy ↦ ⟨V, hv, fun _ hz ↦ basic_trans hy hz⟩

/-- A basic neighbourhood of a point. -/
theorem basic_mem (x : Group e) (hv : V ∈ 𝓝 r) : basic x V ∈ 𝓝 x :=
  (basic_open x hv).mem_nhds (self_mem _ _)

/-- These neighbourhoods give a local base. -/
theorem basic_inside {A : Set (Group e)} (h : A ∈ 𝓝 x) : ∃ V ∈ 𝓝 r, basic x V ⊆ A := by
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp h
  obtain ⟨V, hv, hV⟩ := ho x hx
  exact ⟨V, hv, hV.trans hw⟩

instance : ContinuousAdd (Group e) := by
  refine ⟨continuous_def.mpr fun A ha ↦ isOpen_prod_iff.mpr fun x y hxy ↦ ?_⟩
  obtain ⟨V, hv, hV⟩ := ha (x + y) hxy
  refine ⟨_, _, basic_open x hv, basic_open y hv, self_mem _ _, self_mem _ _, ?_⟩
  rintro ⟨z, w⟩ ⟨hz, hw⟩
  apply hV
  change z + w ∈ basic (x + y) V
  refine basic_trans (basic_shift hz y) ?_
  rw [add_comm z y, add_comm z w]
  exact basic_shift hw z

/-- The coordinatewise sum is continuous for the leading-index topology. -/
theorem addition (e : ℕ ≃ {x : X // x ≠ r}) :
    Continuous (fun p : Group e × Group e ↦ p.1 + p.2) := continuous_add

/-- Translations act transitively. -/
theorem homogeneous (e : ℕ ≃ {x : X // x ≠ r}) : HomogeneousSpace (Group e) :=
  ⟨fun x y ↦ ⟨Homeomorph.addLeft (y - x), sub_add_cancel y x⟩⟩

variable [T1Space X]

/-- A finite initial segment can be held fixed by excluding its labels. -/
theorem prefix_mem (x : Group e) (n : ℕ) :
    {y | ∀ i ≤ n, coord x i = coord y i} ∈ 𝓝 x := by
  let F := (fun i ↦ (e i).val) '' Iic n
  have hf : Fᶜ ∈ 𝓝 r := ((finite_Iic n).image _).isClosed.isOpen_compl.mem_nhds
    (by rintro ⟨i, _, hi⟩; exact (e i).property hi)
  refine mem_of_superset (basic_mem x hf) ?_
  rintro y (rfl | ⟨m, hm, hs⟩) i hi
  · rfl
  exact hs.1 i (hi.trans_lt (lt_of_not_ge fun h ↦ hm (mem_image_of_mem _ h)))

omit [TopologicalSpace X] [T1Space X] in
private theorem differs (h : y ≠ x) : ∃ n, coord x n ≠ coord y n := by
  by_contra! he
  exact h.symm (Finsupp.ext he)

instance : T1Space (Group e) := by
  refine ⟨fun {x} ↦ isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)⟩
  obtain ⟨n, hn⟩ := differs (show y ≠ x from hy)
  exact mem_of_superset (prefix_mem y n) fun z hz (he : z = x) ↦
    hn (he ▸ (hz n le_rfl).symm)

/-- Away from the centre, both the direction and the first differing
coordinate are locally constant. -/
theorem stable (h : y ≠ x) :
    ∀ᶠ z in 𝓝 y, z ≠ x ∧ ∀ n, Step x z n ↔ Step x y n := by
  obtain ⟨k, hk⟩ := differs h
  filter_upwards [prefix_mem y k] with z hz
  have hk' : coord x k ≠ coord z k := hk.trans_eq (hz k le_rfl)
  refine ⟨fun he ↦ hk' (by rw [he]), fun n ↦ ?_⟩
  rcases le_or_gt n k with hn | hn
  · unfold Step
    simp only [← hz n hn]
    exact and_congr_left' (forall_congr' fun i ↦ forall_congr' fun hi ↦ by
      rw [hz i (hi.le.trans hn)])
  exact iff_of_false (fun a ↦ hk' (a.1 k hn)) (fun a ↦ hk (a.1 k hn))

/-- The local base consists of clopen sets. -/
theorem basic_clopen (x : Group e) (hv : V ∈ 𝓝 r) : IsClopen (basic x V) := by
  refine ⟨isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_), basic_open x hv⟩
  have h : y ≠ x := by rintro rfl; exact hy (self_mem _ _)
  filter_upwards [stable h] with z hz
  rintro (rfl | ⟨n, hn, he⟩)
  · exact hz.1 rfl
  exact hy (.inr ⟨n, hn, (hz.2 _).mp he⟩)

instance : ZeroDimensionalSpace (Group e) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u :=
    {A | ∃ x : Group e, ∃ V ∈ 𝓝 r, A = basic x V}) ?_ ?_
  · rintro _ ⟨x, V, hv, rfl⟩
    exact basic_clopen x hv
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x A hx ha ↦ ?_
  · rintro _ ⟨x, V, hv, rfl⟩
    exact basic_open x hv
  obtain ⟨V, hv, ht⟩ := ha x hx
  exact ⟨_, ⟨x, V, hv, rfl⟩, self_mem x V, ht⟩

end TopologyByExample.Alpha.Leading
