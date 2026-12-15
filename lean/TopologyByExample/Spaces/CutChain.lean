/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidenceChain
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Spaces.IncidenceChain

/-!
# A clopen basis without finite covering dimension

Remove the ends from the incidence chain. Colour marked vertices in
one row. For any shrinking of the corresponding finite cover, a free
set supplies one vertex of each colour whose required neighbourhoods
have a common leaf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.CutChain

open IncidenceChain IncidenceChain.Space

/-- The subspace consisting of all vertices and leaves. -/
abbrev Core := {x : IncidenceChain.Space // ∀ e, x ≠ pole e}

private def node (v : Vertex) : Core := ⟨vertex v, fun _ ↦ by simp⟩

instance : Nontrivial Core :=
  ⟨node (0, 0), node (1, 0), by simp [node]⟩

/-- The vertex patches and singleton leaves form a clopen basis. -/
theorem zero : ZeroDimensionalSpace Core := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ ho ↦ ho.isOpen) fun z U hz ho ↦ ?_
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  rcases z with ⟨(x | p | e), he⟩
  · obtain ⟨n, F, C, hf, hx, hc, hs⟩ := (IncidenceChain.op.mp hv).1 x hz
    have h : IsClopen (patch x n F C) := ⟨patch_closed _ _ _ _, patch_open hf hx hc⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl, preimage_mono hs⟩
  · have h : IsClopen ({leaf p} : Set IncidenceChain.Space) := ⟨leaf_closed _, leaf_open _⟩
    exact ⟨_, h.preimage continuous_subtypeVal, rfl,
      preimage_mono (singleton_subset_iff.mpr hz)⟩
  exact (he e rfl).elim

variable {m : ℕ}

private theorem avoid (g : Fin m → ℝ → Vertex) (hi : ∀ i, Function.Injective (g i))
    (F : Fin m → ℝ → Set Vertex) (hf : ∀ i x, (F i x).Finite)
    (hn : ∀ i x, g i x ∉ F i x) :
    ∃ r : Fin m → ℝ, ∀ i j, g j (r j) ∉ F i (r i) := by
  let D (x : ℝ) := (⋃ i, ⋃ j, g j ⁻¹' F i x) \ {x}
  have hd (x : ℝ) : (D x).Finite := (finite_iUnion fun i ↦
    finite_iUnion fun j ↦ (hf i x).preimage (hi j).injOn).sdiff
  obtain ⟨S, _, hs, hfree⟩ := free_set univ not_countable_univ D hd (by simp [D])
  have : Infinite S := Set.infinite_coe_iff.mpr (fun h ↦ hs h.countable)
  let r := Infinite.natEmbedding S
  refine ⟨fun i ↦ (r i).val, fun i j h ↦ ?_⟩
  by_cases he : i = j
  · subst j
    exact hn i _ h
  exact disjoint_left.mp (hfree _ (r i).property)
    ⟨mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, h⟩⟩,
      fun hy ↦ he (Fin.ext (r.injective (Subtype.ext hy)).symm)⟩ (r j).property

open Cardinal in
private theorem colours (m : ℕ) :
    ∃ g : Fin m → ℝ → Vertex, (∀ i r, (g i r).1 = 0) ∧
      (∀ i, Function.Injective (g i)) ∧ ∀ i j x y, g i x = g j y → i = j := by
  obtain ⟨e⟩ := Cardinal.eq.mp (show #(ℝ × ℝ) = #ℝ by simp [mk_prod])
  refine ⟨fun i r ↦ (0, e (i.val, r)), fun _ _ ↦ rfl,
    fun i x y h ↦ (Prod.mk.inj (e.injective (congrArg Prod.snd h))).2,
    fun i j x y h ↦ Fin.ext ?_⟩
  exact Nat.cast_injective (R := ℝ) (Prod.mk.inj (e.injective (congrArg Prod.snd h))).1

private theorem common (g : Fin m → ℝ → Vertex) (hg : ∀ i r, (g i r).1 = 0)
    (hi : ∀ i, Function.Injective (g i)) (V : Fin m → Set Core) (ho : ∀ i, IsOpen (V i))
    (hv : ∀ i r, node (g i r) ∈ V i) : ∃ z : Core, ∀ i, z ∈ V i := by
  choose W hw he using fun i ↦ isOpen_induced_iff.mp (ho i)
  have hm (i r) : vertex (g i r) ∈ W i := by
    have h := hv i r
    rw [← he] at h
    exact h
  choose d F C hf hn hc hs using fun i r ↦ (IncidenceChain.op.mp (hw i)).1 _ (hm i r)
  obtain ⟨r, hr⟩ := avoid g hi F hf hn
  obtain ⟨t, ht⟩ := outside (countable_iUnion fun i ↦ hc i (r i))
  let S := range (fun i ↦ g i (r i))
  let p : Leaf := ⟨0, Finset.univ.sup (fun i ↦ d i (r i)), S, fun _ ↦ t⟩
  refine ⟨⟨leaf p, fun _ ↦ by simp⟩, fun i ↦ ?_⟩
  rw [← he]
  refine hs i (r i) ⟨?_, Finset.le_sup (f := fun i ↦ d i (r i)) (Finset.mem_univ i),
    mem_range_self i, disjoint_left.mpr ?_, fun h ↦ ht (mem_iUnion.mpr ⟨i, h⟩)⟩
  · simp [hg, p]
  rintro _ h ⟨j, rfl⟩
  exact hr i j h

/-- For each positive finite size there is an open cover whose every open
shrinking that covers the space has a common point. -/
theorem forced (m : ℕ) [NeZero m] :
    ∃ U : Fin m → Set Core, (∀ i, IsOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ V : Fin m → Set Core, (∀ i, IsOpen (V i)) → (∀ i, V i ⊆ U i) →
        (⋃ i, V i) = univ → ∃ z : Core, ∀ i, z ∈ V i := by
  obtain ⟨g, hg, hi, sep⟩ := colours m
  let D (i : Fin m) := {z | ∃ j r, i ≠ j ∧ z = vertex (g j r)}
  refine ⟨fun i ↦ Subtype.val ⁻¹' (D i)ᶜ, fun i ↦ ?_, eq_univ_of_forall fun z ↦ ?_, ?_⟩
  · refine (row_closed (A := D i) ?_).isOpen_compl.preimage continuous_subtypeVal
    rintro _ ⟨j, r, _, rfl⟩
    exact ⟨(g j r).2, congrArg vertex (Prod.ext (hg j r).symm rfl)⟩
  · by_cases h : z.val ∈ D 0
    · obtain ⟨i, x, _, h⟩ := h
      refine mem_iUnion.mpr ⟨i, ?_⟩
      rintro ⟨j, y, hn, he⟩
      exact hn (sep i j x y (vertex.inj (h.symm.trans he)))
    exact mem_iUnion.mpr ⟨0, h⟩
  intro V ho hs hv
  refine common g hg hi V ho fun i r ↦ ?_
  obtain ⟨j, h⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (node (g i r)) : node (g i r) ∈ ⋃ j, V j)
  have he : j = i := by_contra fun hn ↦ hs j h ⟨i, r, hn, rfl⟩
  exact he ▸ h

/-- The multiplicity of finite open covers cannot be bounded under shrinking. -/
theorem not_finite_dimensional : ¬ FiniteDimensionalSpace Core := by
  intro h
  obtain ⟨n, hn⟩ := h.out
  obtain ⟨U, hu, hc, hf⟩ := forced (n + 2)
  obtain ⟨V, ho, hs, hv, hm⟩ := hn _ U hu hc
  obtain ⟨z, hz⟩ := hf V ho hs hv
  have hle := hm z
  rw [show {i | z ∈ V i} = univ from eq_univ_of_forall hz] at hle
  simp at hle

end TopologyByExample.CutChain
