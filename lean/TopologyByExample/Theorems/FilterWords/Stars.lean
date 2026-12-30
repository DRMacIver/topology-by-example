/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FilterTree
public import TopologyByExample.Theorems.Collectionwise

/-!
# Clopen stars and monotone normality of filter trees

There is no countability restriction on the alphabet. The
essential feature is that two intersecting stars contain at
least one of the other's roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FilterTree

variable {ι : Type} {F : Filter ι}

/-- A free filter omits each individual letter in some member. -/
def OmitsPoints (F : Filter ι) := ∀ a, ∀ᶠ b in F, b ≠ a

/-- A star contains its centre. -/
theorem centre (s : Tree F) (A : Set ι) : s ∈ star s A := mem_insert _ _

/-- Every point of the star extends its centre. -/
theorem star_subset_cone (s : Tree F) (A : Set ι) : star s A ⊆ cone s := by
  rintro y (rfl | hy)
  · exact self_mem_cone _
  obtain ⟨a,-,ha⟩ := mem_iUnion₂.mp hy
  exact cone_subset (ext_mem_cone a s) ha

/-- A star contains every intermediate node from its centre
to a member of the star. -/
theorem intermediate {s t z : Tree F} {A : Set ι}
    (hz : z ∈ star s A) (ht : z ∈ cone t) (h : List.length s ≤ List.length t) :
    t ∈ star s A := by
  have hs : t ∈ cone s := List.suffix_of_suffix_length_le (star_subset_cone _ _ hz) ht h
  by_cases he : t = s
  · exact he.symm ▸ centre _ _
  obtain ⟨a,ha⟩ := exists_ext hs he
  rcases hz with rfl | hz
  · exact (self_notMem_cone_ext _ _ (cone_subset ha ht)).elim
  obtain ⟨b,hb,hz⟩ := mem_iUnion₂.mp hz
  have hab := eq_of_mem_cone_ext (cone_subset ha ht) hz
  exact Or.inr (mem_iUnion₂.mpr ⟨a,hab.symm ▸ hb,ha⟩)

/-- Intersecting stars satisfy cross-membership. -/
theorem cross {s t : Tree F} {A B : Set ι} (h : (star s A ∩ star t B).Nonempty) :
    s ∈ star t B ∨ t ∈ star s A := by
  obtain ⟨z,hz,hz'⟩ := h
  rcases le_total (List.length s) (List.length t) with hl | hl
  · exact Or.inr (intermediate hz (star_subset_cone t B hz') hl)
  exact Or.inl (intermediate hz' (star_subset_cone s A hz) hl)

/-- The largest set of letters whose entire child cones lie in a set. -/
def allowed (s : Tree F) (U : Set (Tree F)) := {a | cone (ext a s) ⊆ U}

/-- An open neighbourhood allows a filter-large set of letters. -/
theorem allowed_mem {s : Tree F} {U : Set (Tree F)} (ho : IsOpen U) (hs : s ∈ U) :
    allowed s U ∈ F := isOpen_iff.mp ho s hs

/-- Any star using only allowed letters lies inside the neighbourhood. -/
theorem star_subset {s : Tree F} {A : Set ι} {U : Set (Tree F)} (hs : s ∈ U)
    (ha : A ⊆ allowed s U) : star s A ⊆ U := by
  rintro x (rfl | hx)
  · exact hs
  obtain ⟨a,h,hx⟩ := mem_iUnion₂.mp hx
  exact ha h hx

/-- Omitting individual letters suffices to make points closed. -/
theorem t1 (h : OmitsPoints F) : T1Space (Tree F) := by
  refine ⟨fun t ↦ isOpen_compl_iff.mp (isOpen_iff.mpr fun s hs ↦ ?_)⟩
  by_cases ht : t ∈ cone s
  · obtain ⟨a,ha⟩ := exists_ext ht (Ne.symm hs)
    filter_upwards [h a] with b hb x hx
    rintro rfl
    exact hb (eq_of_mem_cone_ext hx ha)
  exact Eventually.of_forall fun b x hx h' ↦ ht
    (show t ∈ cone s from h' ▸ cone_subset (ext_mem_cone b s) hx)

/-- The largest stars inside open sets witness monotone normality. -/
theorem monotonically_normal (h : OmitsPoints F) : MonotonicallyNormalSpace (Tree F) := by
  have := t1 h
  exact ⟨fun s U ↦ star s (allowed s U),
    fun _ _ ho hs ↦ ⟨isOpen_star _ (allowed_mem ho hs),centre _ _⟩,
    fun _ _ _ hs _ _ _ ht hm ↦ (cross hm).imp (fun h' ↦ star_subset ht Subset.rfl h')
      (fun h' ↦ star_subset hs Subset.rfl h')⟩

/-- Every star is closed, even if its set of labels is small. -/
theorem closed_star (h : OmitsPoints F) (s : Tree F) (A : Set ι) : IsClosed (star s A) := by
  have := t1 h
  refine isOpen_compl_iff.mp (isOpen_iff.mpr fun t ht ↦ ?_)
  have hn : t ∈ ({s} : Set (Tree F))ᶜ := fun e ↦ ht (e.symm ▸ centre _ _)
  filter_upwards [allowed_mem isClosed_singleton.isOpen_compl hn] with b hb z hz
  intro hs
  have hm : z ∈ star t (allowed t {s}ᶜ) := Or.inr (mem_iUnion₂.mpr ⟨b,hb,hz⟩)
  exact (star_subset hn Subset.rfl ((cross ⟨z,hs,hm⟩).resolve_right ht)) rfl

/-- Cones are clopen. -/
theorem clopen_cone (h : OmitsPoints F) (s : Tree F) : IsClopen (cone s) := by
  refine ⟨?_,isOpen_cone _⟩
  have he : cone s = star s univ := by
    refine subset_antisymm (fun t ht ↦ ?_) (star_subset_cone _ _)
    by_cases h' : t = s
    · exact Or.inl h'
    obtain ⟨a,ha⟩ := exists_ext ht h'
    exact Or.inr (mem_iUnion₂.mpr ⟨a,trivial,ha⟩)
  exact he.symm ▸ closed_star h s univ

end TopologyByExample.FilterTree
