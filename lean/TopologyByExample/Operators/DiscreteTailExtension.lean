/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DispersionTail
import Mathlib.Tactic.TypeStar

/-!
# The discrete tail extension

Delete the apex of the dispersion tail space. The closed copy of the
original space is a retract. The complement consists of isolated points
in countably many rows, and every subset of a row is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample

/-- The extension by isolated rows, realised as the complement of the
dispersion point in the dispersion tail construction. -/
abbrev DiscreteTailExtension (X : Type*) :=
  ↥({DispersionTail.apex}ᶜ : Set (DispersionTail X))

namespace DiscreteTailExtension

variable {X : Type*}

/-- Original point in the extension. -/
def root (x : X) : DiscreteTailExtension X := ⟨.lim x, by simp⟩

/-- Isolated point in row n over x. -/
def leaf (x : X) (n : ℕ) : DiscreteTailExtension X := ⟨.iso x n, by simp⟩

/-- Projection onto the original space. -/
def proj : DiscreteTailExtension X → X
  | ⟨.lim x, _⟩ => x
  | ⟨.iso x _, _⟩ => x
  | ⟨.apex, h⟩ => False.elim (h rfl)

/-- The projection retracts onto the roots. -/
theorem leftInverse : LeftInverse (proj (X := X)) root := fun _ ↦ rfl

/-- Every point is a root or a leaf. -/
theorem induction {P : DiscreteTailExtension X → Prop} (z : DiscreteTailExtension X)
    (root : ∀ x, P (root x)) (leaf : ∀ x n, P (leaf x n)) : P z := by
  rcases z with ⟨(⟨x, n⟩ | ⟨x⟩ | _), h⟩
  · exact leaf x n
  · exact root x
  exact (h rfl).elim

/-- Roots are distinct from leaves. -/
theorem root_ne_leaf (x y : X) (n : ℕ) : root x ≠ leaf y n := by
  intro h
  cases congrArg Subtype.val h

/-- The row and the label of a leaf are determined by the point. -/
theorem leaf_inj {x y : X} {n m : ℕ} (h : leaf x n = leaf y m) : x = y ∧ n = m :=
  DispersionTail.iso.inj (congrArg Subtype.val h)

/-- All points except the leaves in the first n rows. -/
def tail (n : ℕ) : Set (DiscreteTailExtension X) :=
  {z | ∀ x k, z = leaf x k → n ≤ k}

/-- Every tail contains the roots. -/
theorem root_mem_tail (x : X) (n : ℕ) : root x ∈ tail n :=
  fun y k he ↦ (root_ne_leaf x y k he).elim

/-- A leaf belongs to a tail precisely when its row is late enough. -/
theorem leaf_mem_tail {x : X} {n k : ℕ} : leaf x k ∈ tail n ↔ n ≤ k :=
  ⟨fun h ↦ h x k rfl, fun h _ _ he ↦ (leaf_inj he).2 ▸ h⟩

variable [TopologicalSpace X]

/-- The root section is a closed embedding. -/
theorem embedding : IsClosedEmbedding (root : X → DiscreteTailExtension X) :=
  IsClosedEmbedding.of_comp IsEmbedding.subtypeVal DispersionTail.isClosedEmbedding_lim

/-- Open sets contain a uniform tail over a neighbourhood of each of their roots. -/
theorem isOpen_iff {U : Set (DiscreteTailExtension X)} :
    IsOpen U ↔ ∀ x, root x ∈ U → ∃ V : Set X, IsOpen V ∧ x ∈ V ∧
      ∃ n, proj ⁻¹' V ∩ tail n ⊆ U := by
  have hm (z : DiscreteTailExtension X) : z.val ∈ Subtype.val '' U ↔ z ∈ U :=
    Subtype.val_injective.mem_set_image
  constructor
  · intro hu x hx
    have ho : IsOpen (Subtype.val '' U) :=
      DispersionTail.isClosed_singleton_apex.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _ hu
    obtain ⟨V, hv, hxv, hr, n, hl⟩ := (DispersionTail.isOpen_iff.mp ho).1 x
      ((hm _).mpr hx)
    refine ⟨V, hv, hxv, n, ?_⟩
    intro z hz
    induction z using induction with
    | root y => exact (hm _).mp (hr y hz.1)
    | leaf y k => exact (hm _).mp (hl y hz.1 k (leaf_mem_tail.mp hz.2))
  intro hu
  have ho : IsOpen (Subtype.val '' U) := by
    refine DispersionTail.isOpen_iff.mpr ⟨?_, ?_⟩
    · intro x hx
      obtain ⟨V, hv, hxv, n, hs⟩ := hu x ((hm _).mp hx)
      exact ⟨V, hv, hxv, fun y hy ↦ (hm (root y)).mpr (hs ⟨hy, root_mem_tail _ _⟩),
        n, fun y hy k hk ↦ (hm (leaf y k)).mpr (hs ⟨hy, leaf_mem_tail.mpr hk⟩)⟩
    rintro ⟨z, _, he⟩
    exact (z.property he).elim
  exact (show Subtype.val ⁻¹' (Subtype.val '' U) = U from Set.ext hm) ▸
    ho.preimage continuous_subtypeVal

/-- Every tail is open. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n : Set (DiscreteTailExtension X)) :=
  isOpen_iff.mpr fun x _ ↦ ⟨univ, isOpen_univ, mem_univ x, n, inter_subset_right⟩

/-- The projection is continuous. -/
theorem continuous_proj : Continuous (proj : DiscreteTailExtension X → X) :=
  continuous_def.mpr fun V hv ↦ isOpen_iff.mpr fun _ hx ↦ ⟨V, hv, hx, 0, inter_subset_left⟩

/-- A leaf is isolated. -/
theorem open_leaf (x : X) (n : ℕ) : IsOpen ({leaf x n} : Set (DiscreteTailExtension X)) :=
  isOpen_iff.mpr fun y he ↦ (root_ne_leaf y x n he).elim

/-- Any set of leaves in one row is closed. -/
theorem closed_row_subset (n : ℕ) {A : Set (DiscreteTailExtension X)}
    (h : A ⊆ range fun x ↦ leaf x n) : IsClosed A := by
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun x _ ↦
    ⟨univ, isOpen_univ, mem_univ x, n + 1, ?_⟩)
  intro z hz ha
  obtain ⟨y, rfl⟩ := h ha
  exact Nat.not_succ_le_self n (leaf_mem_tail.mp hz.2)

/-- Leaf singletons are clopen. -/
theorem clopen_leaf (x : X) (n : ℕ) : IsClopen ({leaf x n} : Set (DiscreteTailExtension X)) :=
  ⟨closed_row_subset n (singleton_subset_iff.mpr (mem_range_self _)), open_leaf x n⟩

/-- All points outside the retract are isolated. -/
theorem open_off_root (z : DiscreteTailExtension X) (hz : z ∉ range root) :
    IsOpen ({z} : Set (DiscreteTailExtension X)) := by
  induction z using induction with
  | root x => exact (hz (mem_range_self _)).elim
  | leaf x n => exact open_leaf x n

/-- At each original point the leaves over that point give a convergent sequence. -/
theorem tendsto_leaf (x : X) : Tendsto (leaf x) atTop (𝓝 (root x)) := by
  refine tendsto_nhds.mpr fun U hu hx ↦ ?_
  obtain ⟨V, _, hv, n, hs⟩ := isOpen_iff.mp hu x hx
  exact (eventually_ge_atTop n).mono fun k hk ↦ hs ⟨hv, leaf_mem_tail.mpr hk⟩

/-- Every nonempty open set meets the leaves. -/
theorem exists_leaf {U : Set (DiscreteTailExtension X)} (hu : IsOpen U) (h : U.Nonempty) :
    ∃ x n, leaf x n ∈ U := by
  obtain ⟨z, hz⟩ := h
  induction z using induction with
  | leaf x n => exact ⟨x, n, hz⟩
  | root x => exact ⟨x, ((tendsto_leaf x).eventually (hu.mem_nhds hz)).exists⟩

/-- The complement of the roots is dense. -/
theorem dense_leaves : Dense (range (root : X → DiscreteTailExtension X))ᶜ := by
  refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
  obtain ⟨x, n, hx⟩ := exists_leaf hu hn
  exact ⟨_, hx, fun ⟨y, he⟩ ↦ root_ne_leaf y x n he⟩

/-- The roots form a Gδ. -/
theorem isGδ_roots : IsGδ (range (root : X → DiscreteTailExtension X)) := by
  have he : range (root : X → DiscreteTailExtension X) = ⋂ n, tail n := by
    ext z
    induction z using induction with
    | root x => exact iff_of_true (mem_range_self _) (mem_iInter.mpr (root_mem_tail x))
    | leaf x k =>
      exact iff_of_false (fun ⟨y, h⟩ ↦ root_ne_leaf y x k h)
        (fun h ↦ Nat.not_succ_le_self _ (leaf_mem_tail.mp (mem_iInter.mp h (k + 1))))
  rw [he]
  exact IsGδ.iInter_of_isOpen isOpen_tail

end DiscreteTailExtension

end TopologyByExample
