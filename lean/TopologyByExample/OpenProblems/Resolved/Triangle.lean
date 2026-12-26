/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.Frames
import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Swellings of triples of closed sets in a space with attached blocks

Let three closed sets without common point be given in the space obtained from the square by
attaching the products of convergent sequences and the square. They have open neighbourhoods without
common point whose union has a complement of covering dimension at most one.

In the square such neighbourhoods are obtained from a neighbourhood `W` of the three sets with
one-dimensional boundary, by adding the exterior of `W` to one of them. In all but finitely many
blocks the preimages can be enlarged so that they cover the block: at a limit point on the boundary
of `W` one of the three sets is enlarged by a neighbourhood of this point.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Triangle

open Attach Polyhedron

/-- Open neighbourhoods of three closed sets, together with a frame. -/
structure Frame (M : Type) [TopologicalSpace M] (F : Fin 3 → Set M) where
  /-- The neighbourhoods without common point. -/
  V : Fin 3 → Set M
  /-- The frame. -/
  W : Set M
  isOpen_V : ∀ j, IsOpen (V j)
  system : ∀ x, ∃ j, x ∉ V j
  isOpen_W : IsOpen W
  subset_V : ∀ j, F j ⊆ V j
  subset_W : ∀ j, F j ⊆ W
  closure_subset : closure W ⊆ ⋃ j, V j
  dim_frontier : TopologyByExample.CoveringDimLe (frontier W) 1

namespace Frame

variable {M : Type} [TopologicalSpace M] {F : Fin 3 → Set M}

/-- The neighbourhoods whose union omits only the boundary of the frame. -/
def U (D : Frame M F) (j : Fin 3) : Set M := D.V j ∩ D.W ∪ {x | j = 2 ∧ x ∈ (closure D.W)ᶜ}

variable (D : Frame M F)

theorem isOpen_U (j : Fin 3) : IsOpen (D.U j) := by
  refine ((D.isOpen_V j).inter D.isOpen_W).union ?_
  by_cases h : j = 2
  · simp only [h, true_and]
    exact isClosed_closure.isOpen_compl
  · simp [h]

theorem subset_U (j : Fin 3) : F j ⊆ D.U j := fun _ hx ↦ Or.inl ⟨D.subset_V j hx, D.subset_W j hx⟩

theorem mem_U_of_mem_W {x : M} (hx : x ∈ D.W) (j : Fin 3) : x ∈ D.U j ↔ x ∈ D.V j :=
  ⟨fun h ↦ h.elim And.left fun h ↦ (h.2 (subset_closure hx)).elim, fun h ↦ Or.inl ⟨h, hx⟩⟩

theorem mem_U_of_notMem_closure {x : M} (hx : x ∉ closure D.W) (j : Fin 3) :
    x ∈ D.U j ↔ j = 2 :=
  ⟨fun h ↦ h.elim (fun h ↦ (hx (subset_closure h.2)).elim) And.left, fun h ↦ Or.inr ⟨h, hx⟩⟩

theorem notMem_U_of_mem_frontier {x : M} (hx : x ∈ frontier D.W) (j : Fin 3) : x ∉ D.U j := by
  rintro (h | h)
  · exact hx.2 (by rw [D.isOpen_W.interior_eq]; exact h.2)
  · exact h.2 hx.1

theorem trichotomy (x : M) : x ∈ D.W ∨ x ∉ closure D.W ∨ x ∈ frontier D.W := by
  by_cases h : x ∈ D.W
  · exact Or.inl h
  by_cases h' : x ∈ closure D.W
  · exact Or.inr (Or.inr ⟨h', by rwa [D.isOpen_W.interior_eq]⟩)
  · exact Or.inr (Or.inl h')

theorem system_U (x : M) : ∃ j, x ∉ D.U j := by
  rcases D.trichotomy x with h | h | h
  · obtain ⟨j, hj⟩ := D.system x
    exact ⟨j, fun h' ↦ hj ((D.mem_U_of_mem_W h j).1 h')⟩
  · exact ⟨0, fun h' ↦ absurd ((D.mem_U_of_notMem_closure h 0).1 h') (by decide)⟩
  · exact ⟨0, D.notMem_U_of_mem_frontier h 0⟩

theorem mem_frontier_of_forall {x : M} (h : ∀ j, x ∉ D.U j) : x ∈ frontier D.W := by
  rcases D.trichotomy x with h' | h' | h'
  · obtain ⟨j, hj⟩ := mem_iUnion.1 (D.closure_subset (subset_closure h'))
    exact (h j ((D.mem_U_of_mem_W h' j).2 hj)).elim
  · exact (h 2 ((D.mem_U_of_notMem_closure h' 2).2 rfl)).elim
  · exact h'

/-- Along a convergent sequence the neighbourhoods can be enlarged to a covering. -/
theorem exists_sequence_cover {a : (ℕ → M) × M} (ha : Tendsto a.1 atTop (𝓝 a.2)) :
    ∃ G : Fin 3 → Set (OnePoint ℕ), (∀ j, IsOpen (G j)) ∧ (∀ j, seqMap a ⁻¹' D.U j ⊆ G j) ∧
      (∀ z, ∃ j, z ∉ G j) ∧ ∀ z, ∃ j, z ∈ G j := by
  have hs := continuous_seqMap ha
  obtain ⟨i, C, hC, hCV, hcC⟩ : ∃ (i : Fin 3) (C : Set M), IsOpen C ∧ C ⊆ D.V i ∧
      (a.2 ∈ C ∨ a.2 ∉ frontier D.W) := by
    by_cases h : a.2 ∈ frontier D.W
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (D.closure_subset h.1)
      exact ⟨i, D.V i, D.isOpen_V i, Subset.rfl, Or.inl hi⟩
    · exact ⟨0, ∅, isOpen_empty, empty_subset _, Or.inr h⟩
  let G : Fin 3 → Set (OnePoint ℕ) := fun j ↦ seqMap a ⁻¹' D.U j ∪
    ({z | j = i ∧ seqMap a z ∈ C} ∪
      (↑) '' {n : ℕ | j = 0 ∧ a.1 n ∈ frontier D.W ∧ a.1 n ∉ C})
  have h3 : ∀ {z j}, z ∈ ((↑) '' {n : ℕ | j = (0 : Fin 3) ∧ a.1 n ∈ frontier D.W ∧ a.1 n ∉ C} :
      Set (OnePoint ℕ)) → j = 0 ∧ seqMap a z ∈ frontier D.W ∧ seqMap a z ∉ C := by
    rintro _ j ⟨n, hn, rfl⟩
    exact hn
  refine ⟨G, fun j ↦ ((D.isOpen_U j).preimage hs).union (IsOpen.union ?_ ?_),
    fun j ↦ subset_union_left, fun z ↦ ?_, fun z ↦ ?_⟩
  · by_cases h : j = i
    · simp only [h, true_and]
      exact hC.preimage hs
    · simp [h]
  · exact OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete _)
  · rcases D.trichotomy (seqMap a z) with h | h | h
    · obtain ⟨j, hj⟩ := D.system (seqMap a z)
      refine ⟨j, ?_⟩
      rintro (h' | ⟨rfl, h'⟩ | h')
      · exact hj ((D.mem_U_of_mem_W h j).1 h')
      · exact hj (hCV h')
      · exact (h3 h').2.1.2 (by rwa [D.isOpen_W.interior_eq])
    · obtain ⟨j, hj2, hji⟩ : ∃ j : Fin 3, j ≠ 2 ∧ j ≠ i :=
        (by decide : ∀ i : Fin 3, ∃ j : Fin 3, j ≠ 2 ∧ j ≠ i) i
      refine ⟨j, ?_⟩
      rintro (h' | ⟨h', -⟩ | h')
      · exact hj2 ((D.mem_U_of_notMem_closure h j).1 h')
      · exact hji h'
      · exact h (h3 h').2.1.1
    · by_cases hz : seqMap a z ∈ C
      · obtain ⟨j, hji⟩ := exists_ne i
        refine ⟨j, ?_⟩
        rintro (h' | ⟨h', -⟩ | h')
        · exact D.notMem_U_of_mem_frontier h j h'
        · exact hji h'
        · exact (h3 h').2.2 hz
      · refine ⟨1, ?_⟩
        rintro (h' | ⟨-, h'⟩ | h')
        · exact D.notMem_U_of_mem_frontier h 1 h'
        · exact hz h'
        · exact absurd (h3 h').1 (by decide)
  · by_cases h : ∃ j, seqMap a z ∈ D.U j
    · obtain ⟨j, hj⟩ := h
      exact ⟨j, Or.inl hj⟩
    push Not at h
    have hfr := D.mem_frontier_of_forall h
    by_cases hz : seqMap a z ∈ C
    · exact ⟨i, Or.inr (Or.inl ⟨rfl, hz⟩)⟩
    induction z using OnePoint.rec with
    | infty => exact (hcC.elim hz fun h ↦ h hfr).elim
    | coe n => exact ⟨0, Or.inr (Or.inr ⟨n, ⟨rfl, hfr, hz⟩, rfl⟩)⟩

end Frame

/-- Frames exist in compact metrizable spaces of small inductive dimension at most two. -/
theorem exists_frame {M : Type} [TopologicalSpace M] [CompactSpace M]
    [TopologicalSpace.MetrizableSpace M] (h : SmallInductiveDimLe 2 M) {F : Fin 3 → Set M}
    (hF : ∀ j, IsClosed (F j)) (hF' : ∀ x, ∃ j, x ∉ F j) : Nonempty (Frame M F) := by
  obtain ⟨μ, hμ, hμ0, hμ1, hμK⟩ := exists_system_functions
    (K := {s : Finset (Fin 3) | s ≠ Finset.univ}) hF (by
      intro s hs
      obtain rfl : s = Finset.univ := not_not.1 hs
      refine eq_empty_of_forall_notMem fun x hx ↦ ?_
      obtain ⟨j, hj⟩ := hF' x
      exact hj (mem_iInter₂.1 hx j (Finset.mem_univ j)))
  have hV : ∀ j, IsOpen {x | 0 < μ j x} := fun j ↦ isOpen_lt continuous_const (hμ j)
  have hFV : ∀ j, F j ⊆ {x | 0 < μ j x} := fun j x hx ↦ by
    change 0 < μ j x
    rw [hμ1 j x hx]
    exact one_pos
  obtain ⟨W, hW, hFW, hWV, hd⟩ := Frames.exists_frame h (isClosed_iUnion_of_finite hF)
    (isOpen_iUnion hV) (iUnion_mono hFV)
  refine ⟨⟨fun j ↦ {x | 0 < μ j x}, W, hV, fun x ↦ ?_, hW, hFV,
    fun j ↦ (subset_iUnion F j).trans hFW, hWV, hd⟩⟩
  obtain ⟨j, -, hj⟩ := hμK Finset.univ (fun h ↦ h rfl) x
  exact ⟨j, fun h : 0 < μ j x ↦ h.ne' hj⟩

/-- The square. -/
abbrev Sqr : Type := unitInterval × unitInterval

/-- Swellings of triples of closed sets without common point. -/
theorem exists_swelling {F : Fin 3 → Set (Plank Sqr Sqr)} (hF : ∀ j, IsClosed (F j))
    (hF' : ∀ x, ∃ j, x ∉ F j) : ∃ U : Fin 3 → Set (Plank Sqr Sqr), (∀ j, IsOpen (U j)) ∧
      (∀ j, F j ⊆ U j) ∧ (∀ x, ∃ j, x ∉ U j) ∧
      TopologyByExample.CoveringDimLe ↥(⋃ j, U j)ᶜ 1 := by
  classical
  have := compactSpace (continuous_plankMap Sqr Sqr)
  have hgc := continuous_plankMap Sqr Sqr
  let g := plankMap Sqr Sqr
  obtain ⟨D⟩ := exists_frame Frames.small_square (F := fun j ↦ base g ⁻¹' F j)
    (fun j ↦ (hF j).preimage (continuous_base g)) fun x ↦ hF' _
  have := Frames.metrizableSpace_sequence
  have hblock : ∀ i, Nonempty (Frame (OnePoint ℕ × Sqr) fun j ↦ block g i ⁻¹' F j) := fun i ↦
    exists_frame Frames.small_sequence_square (fun j ↦ (hF j).preimage (continuous_block hgc i))
      fun x ↦ hF' _
  let Di := fun i ↦ (hblock i).some
  choose G hG hGU hGs hGc using fun i : Seqs Sqr ↦ D.exists_sequence_cover i.1.property
  choose O E hO hOU _ hE using fun j ↦ exists_uniform_nhds (g := g) (hF j).isOpen_compl
    (D.isOpen_U j).isClosed_compl fun b hb h ↦ hb (D.subset_U j h)
  let E' : Finset (Seqs Sqr) := Finset.univ.biUnion E
  have hE' : ∀ i ∉ E', ∀ j p, block g i p ∈ F j → g i p ∈ D.U j := by
    intro i hi j p hp
    by_contra h
    refine hE j i (fun h' ↦ hi (Finset.mem_biUnion.2 ⟨j, Finset.mem_univ _, h'⟩)) p (hOU j h) hp
  let T : Seqs Sqr → Fin 3 → Set (OnePoint ℕ × Sqr) := fun i j ↦
    if i ∈ E' then (Di i).U j else Prod.fst ⁻¹' G i j
  have hTo : ∀ i j, IsOpen (T i j) := fun i j ↦ by
    by_cases h : i ∈ E'
    · simpa only [T, h, ite_true] using (Di i).isOpen_U j
    · simpa only [T, h, ite_false] using (hG i j).preimage continuous_fst
  let U : Fin 3 → Set (Plank Sqr Sqr) := fun j ↦
    base g '' D.U j ∪ ⋃ i, block g i '' T i j
  have hUb : ∀ j b, base g b ∈ U j ↔ b ∈ D.U j := by
    refine fun j b ↦ ⟨?_, fun h ↦ Or.inl ⟨b, h, rfl⟩⟩
    rintro (⟨c, hc, h⟩ | h)
    · rwa [← base_injective g h]
    · obtain ⟨i, p, -, hp⟩ := mem_iUnion.1 h
      exact (block_ne_base g i p b hp).elim
  have hUi : ∀ j i p, block g i p ∈ U j ↔ p ∈ T i j := by
    refine fun j i p ↦ ⟨?_, fun h ↦ Or.inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)⟩
    rintro (⟨c, hc, h⟩ | h)
    · exact (block_ne_base g i p c h.symm).elim
    · obtain ⟨i', p', hp', h⟩ := mem_iUnion.1 h
      obtain rfl := block_index g h
      rwa [← block_injective g i' h]
  have hUo : ∀ j, IsOpen (U j) := by
    refine fun j ↦ (isOpen_iff hgc).2 ⟨fun i ↦ ?_, fun b hb ↦ ?_⟩
    · have : block g i ⁻¹' U j = T i j := Set.ext (hUi j i)
      rw [this]
      exact hTo i j
    · refine ⟨D.U j, E', D.isOpen_U j, (hUb j b).1 hb, fun c hc ↦ (hUb j c).2 hc,
        fun i hi p hp ↦ ?_⟩
      rw [hUi]
      simp only [T, hi, ite_false]
      exact hGU i j hp
  refine ⟨U, hUo, fun j z hz ↦ ?_, fun z ↦ ?_, ?_⟩
  · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
    · exact (hUb j b).2 (D.subset_U j hz)
    · rw [hUi]
      by_cases hi : i ∈ E'
      · simp only [T, hi, ite_true]
        exact (Di i).subset_U j hz
      · simp only [T, hi, ite_false]
        exact hGU i j (hE' i hi j p hz)
  · rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
    · obtain ⟨j, hj⟩ := D.system_U b
      exact ⟨j, fun h ↦ hj ((hUb j b).1 h)⟩
    · by_cases hi : i ∈ E'
      · obtain ⟨j, hj⟩ := (Di i).system_U p
        refine ⟨j, fun h ↦ hj ?_⟩
        simpa only [T, hi, ite_true] using (hUi j i p).1 h
      · obtain ⟨j, hj⟩ := hGs i p.1
        refine ⟨j, fun h ↦ hj ?_⟩
        have h' := (hUi j i p).1 h
        simp only [T, hi, ite_false] at h'
        exact h'
  · refine Frames.coveringDimLe_of_subset_iUnion (isOpen_iUnion hUo).isClosed_compl
      (fun o : Option E' ↦ o.elim (base g '' frontier D.W)
        fun i ↦ block g i '' frontier (Di i).W) (fun o ↦ ?_) (fun z hz ↦ ?_) fun o ↦ ?_
    · rcases o with _ | i
      · exact isClosedEmbedding_base.isClosedMap _ isClosed_frontier
      · exact (isClosedEmbedding_block hgc _).isClosedMap _ isClosed_frontier
    · have hz' : ∀ j, z ∉ U j := fun j h ↦ hz (mem_iUnion.2 ⟨j, h⟩)
      rcases cases g z with ⟨b, rfl⟩ | ⟨i, p, rfl⟩
      · refine mem_iUnion.2 ⟨none, b, D.mem_frontier_of_forall fun j h ↦ hz' j ((hUb j b).2 h), rfl⟩
      · by_cases hi : i ∈ E'
        · refine mem_iUnion.2 ⟨some ⟨i, hi⟩, p,
            (Di i).mem_frontier_of_forall fun j h ↦ hz' j ?_, rfl⟩
          rw [hUi]
          simpa only [T, hi, ite_true] using h
        · obtain ⟨j, hj⟩ := hGc i p.1
          refine (hz' j ?_).elim
          rw [hUi]
          simp only [T, hi, ite_false]
          exact hj
    · rcases o with _ | i
      · exact Frames.coveringDimLe_image isClosedEmbedding_base.isEmbedding D.dim_frontier
      · exact Frames.coveringDimLe_image (isClosedEmbedding_block hgc _).isEmbedding
          (Di i).dim_frontier

end TopologyByExample.OpenProblems.Resolved.Triangle
