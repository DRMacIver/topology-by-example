/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsAxesRecursion
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Matrix topologies from a family of supports with heights

On side b every row and every support of height at least b is
admissible. A support of smaller height is a test. No infinite
row-finite set is admissible on all sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Axes

open TopologyByExample.Alpha.Matrix Crossed
open PowerMatrices (Near)

variable {I : Type} (P : Supports I)

/-- Side b only protects supports of height at least b. -/
def tests (b : ℕ) : Set (Set D) :=
  {A | RowFinite A ∧ ∀ j : ℕ × I, b ≤ j.1 → (A ∩ P j).Finite}

/-- A copy of the matrix with the topology of a particular side. -/
def Side (_P : Supports I) (_b : ℕ) := D

/-- The matrix topology given by the tests on this side. -/
instance (b : ℕ) : TopologicalSpace (Side P b) := grid (tests P b)
/-- Each side has countably many cells. -/
instance (b : ℕ) : Countable (Side P b) := inferInstanceAs (Countable D)
/-- Deleting a single cell from an open set leaves it open. -/
instance (b : ℕ) : T1Space (Side P b) where
  t1 := fun {x} ↦ isOpen_compl_iff.mp fun _ _ _ ↦
    (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

/-- A nonzero point is isolated. -/
theorem isolated {b : ℕ} {x : Side P b} (h : x ≠ origin) : IsOpen {x} :=
  fun hx ↦ (h (Eq.symm hx)).elim

/-- The standard rows are admissible on every side. -/
theorem rows_pass (b n : ℕ) : Avoids (tests P b) (row n) :=
  fun _ h ↦ h.1 n

/-- Every old set is admissible on the appropriate side. -/
theorem old_pass {b : ℕ} {A : Set D} (ha : Old P b A) : Avoids (tests P b) A := by
  rcases ha with ha | ⟨n, rfl⟩ | ⟨j, hj, rfl⟩
  · exact fun _ _ ↦ ha.inter_of_left _
  · exact rows_pass P _ _
  intro C hc
  rw [inter_comm]
  exact hc.2 j hj

variable {P} (H : Complete P)

include H in
/-- A support of lower height is a test. -/
theorem Complete.low {b : ℕ} {j : ℕ × I} (hj : j.1 < b) : P j ∈ tests P b :=
  ⟨H.rows j, fun _ hi ↦ H.ad fun he ↦ (hj.trans_le hi).ne (congrArg Prod.fst he)⟩

include H in
/-- A common admissible row-finite set must be finite. -/
theorem Complete.separate {A : Set D} (ha : RowFinite A)
    (hp : ∀ b, Avoids (tests P b) A) : A.Finite := by
  rcases H.cover A ha with ⟨T, ht, hf⟩ | ⟨i, hi⟩
  · obtain ⟨m, hm⟩ := (ht.image Prod.fst).bddAbove
    have hg : (⋃ j ∈ T, A ∩ P j).Finite :=
      ht.biUnion fun j hj ↦ hp (m + 1) _ (H.low
        (Nat.lt_succ_of_le (hm (mem_image_of_mem _ hj))))
    apply (hf.union hg).subset
    intro d hd
    by_cases h : d ∈ ⋃ j ∈ T, P j
    · obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp h
      exact .inr (mem_iUnion₂.mpr ⟨j, hj, hd, h⟩)
    exact .inl ⟨hd, h⟩
  exact (hi (hp 1 _ (H.low (j := (0, i)) Nat.zero_lt_one))).elim

private theorem near_mem {b : ℕ} (x : Side P b) {C : Set D}
    (h : ∀ A, Avoids (tests P b) A → (A ∩ C).Finite) : {y | Near C x y} ∈ 𝓝 x := by
  have ho : IsOpen {y : Side P b | Near C x y} := by
    intro hx A ha
    have he : x = origin := hx.elim Eq.symm And.left
    exact (h A ha).subset fun _ hy ↦
      ⟨hy.1, by_contra fun hn ↦ hy.2 (.inr ⟨he, hn⟩)⟩
  exact ho.mem_nhds (.inl rfl)

include H in
/-- Coded requests at a coordinate are neighbourhood conditions on that side. -/
theorem Complete.request {b : ℕ} (x : Side P b) (t : (ℕ × I) ⊕ D) :
    {y : Side P b | Near (t.elim (tagged P true) (fun d ↦ {d})) (pack b x) (pack b y)}
      ∈ 𝓝 x := by
  let C := t.elim (tagged P true) (fun d ↦ {d})
  have hf (A) (ha : Avoids (tests P b) A) : (A ∩ pack b ⁻¹' C).Finite := by
    rcases t with j | d
    · by_cases hj : j.1 < b
      · exact (ha _ (H.low hj)).subset fun y h ↦ ⟨h.1, by
          simpa only [unpack_pack] using show unpack (pack b y) ∈ P j from h.2.1⟩
      refine (finite_singleton origin).subset fun y h ↦ ?_
      by_contra hy
      exact hj ((tag_pack b (show y ≠ origin from hy)) ▸
        (show j.1 < tag (pack b y) from h.2.2))
    have hi : Injective (pack b) := LeftInverse.injective (unpack_pack b)
    exact ((finite_singleton d).preimage hi.injOn).inter_of_right _
  refine mem_of_superset (near_mem x hf) fun y hy ↦ ?_
  rcases hy with he | ⟨he, hh⟩
  · exact .inl (congrArg (pack b) he)
  exact .inr ⟨(congrArg (pack b) he).trans rfl, hh⟩

end TopologyByExample.Alpha.Axes
