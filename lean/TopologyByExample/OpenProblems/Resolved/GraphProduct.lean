/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CompleteFive
import TopologyByExample.OpenProblems.Resolved.GraphPaths
import TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# The second symmetric product of a graph which does not embed in four-dimensional space

Let `X` be the complete graph with ten vertices. Its second symmetric product does not embed in
`ℝ⁴`. This answers a question of A. Illanes in the negative.

The graph `X` contains two disjoint copies of the complete graph `K₅`, and the pairs `{x, x'}` with
`x` in the first copy and `x'` in the second one form a copy of `K₅ × K₅`. That this product does
not embed in `ℝ⁴` is a theorem of B. Ummel (*The product of nonplanar complexes does not imbed in
4-space*, 1978); see also M. Skopenkov, *Embedding products of graphs into Euclidean spaces*, 2003.
In the proof given here an embedding `f` would separate the points of the cells of certain chains,
which contradicts the combinatorial lemma of Ky Fan applied to the signs of the coordinates of
`f (x, x') - f (y, y')`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.GraphProduct

open Opit2Ch18To37

/-- The points of the segment between two vertices of a simplex. -/
private def seg (i j : Fin 10) (s : ℝ) (a : Fin 10) : ℝ :=
  (if a = i then 1 - s else 0) + if a = j then s else 0

private theorem continuous_seg (i j : Fin 10) : Continuous (seg i j) := by
  refine continuous_pi fun a ↦ ?_
  unfold seg
  split_ifs <;> fun_prop

private theorem seg_zero (i j : Fin 10) : seg i j 0 = seg i i 0 := by
  funext a
  simp [seg]

private theorem seg_one (i j : Fin 10) : seg i j 1 = seg j j 0 := by
  funext a
  simp [seg]

private theorem seg_swap (i j : Fin 10) (s : ℝ) : seg i j s = seg j i (1 - s) := by
  funext a
  simp only [seg, sub_sub_cancel]
  ring

private theorem seg_ne_zero {i j a : Fin 10} {s : ℝ} (h : seg i j s a ≠ 0) : a = i ∨ a = j := by
  by_contra! h1
  exact h (by simp [seg, h1.1, h1.2])

private theorem seg_pos (i j : Fin 10) (s : ℝ) :
    seg i j s i ≠ 0 ∨ seg i j s j ≠ 0 := by
  by_contra! h
  obtain ⟨h1, h2⟩ := h
  unfold seg at h1 h2
  by_cases h3 : i = j
  · subst h3
    simp at h1
  · simp only [h3, Ne.symm h3, ite_true, ite_false] at h1 h2
    linarith

private theorem seg_interior {i j : Fin 10} {s : ℝ} (hij : i ≠ j) (h0 : s ≠ 0) (h1 : s ≠ 1) :
    seg i j s i ≠ 0 ∧ seg i j s j ≠ 0 := by
  have h2 : 1 - s ≠ 0 := sub_ne_zero.2 h1.symm
  simp [seg, hij, hij.symm, h0, h2]

/-- The complete graph with ten vertices. -/
private def Graph : Set (Fin 10 → ℝ) := ⋃ p : Fin 10 × Fin 10, seg p.1 p.2 '' Icc 0 1

private theorem seg_mem (i j : Fin 10) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : seg i j s ∈ Graph :=
  mem_iUnion.2 ⟨(i, j), s, hs, rfl⟩

private theorem isCompact_graph : IsCompact Graph :=
  isCompact_iUnion fun p ↦ isCompact_Icc.image (continuous_seg p.1 p.2)

private theorem isConnected_graph : IsConnected Graph := by
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have hc : ∀ i j, IsPreconnected (seg i j '' Icc 0 1) := fun i j ↦
    isPreconnected_Icc.image _ (continuous_seg i j).continuousOn
  have hs : ∀ i j, seg i j '' Icc 0 1 ⊆ Graph := fun i j ↦
    subset_iUnion (fun p : Fin 10 × Fin 10 ↦ seg p.1 p.2 '' Icc 0 1) (i, j)
  refine ⟨⟨_, seg_mem 0 0 h0⟩, isPreconnected_of_forall (seg 0 0 0) fun z hz ↦ ?_⟩
  obtain ⟨⟨i, j⟩, hz⟩ := mem_iUnion.1 hz
  exact ⟨seg 0 i '' Icc 0 1 ∪ seg i j '' Icc 0 1, union_subset (hs _ _) (hs _ _),
    .inl ⟨0, h0, seg_zero 0 i⟩, .inr hz,
    (hc _ _).union (seg i i 0) ⟨1, h1, seg_one 0 i⟩ ⟨0, h0, seg_zero i j⟩ (hc _ _)⟩

/-- The edges of the complete graph with ten vertices. -/
private abbrev Edge : Type := {p : Fin 10 × Fin 10 // p.1 < p.2}

/-- The embedding of an edge. -/
private def arc (p : Edge) (s : unitInterval) : Graph :=
  ⟨seg p.val.1 p.val.2 s, seg_mem _ _ s.property⟩

private theorem isEmbedding_arc (p : Edge) : IsEmbedding (arc p) := by
  have h : Continuous (arc p) :=
    ((continuous_seg _ _).comp continuous_subtypeVal).subtype_mk _
  refine (h.isClosedEmbedding fun s t hst ↦ ?_).isEmbedding
  have h1 := congrFun (congrArg Subtype.val hst) p.val.2
  exact Subtype.ext (by simpa [arc, seg, p.property.ne'] using h1)

private theorem iUnion_arc : ⋃ p, range (arc p) = univ := by
  refine eq_univ_of_forall fun ⟨z, hz⟩ ↦ mem_iUnion.2 ?_
  obtain ⟨⟨i, j⟩, s, hs, rfl⟩ := mem_iUnion.1 hz
  rcases lt_trichotomy i j with h | h | h
  · exact ⟨⟨(i, j), h⟩, ⟨s, hs⟩, rfl⟩
  · change i = j at h
    subst h
    have h1 : seg i i s = seg i i 0 := by
      funext a
      by_cases ha : a = i <;> simp [seg, ha]
    by_cases h2 : i = 0
    · subst h2
      exact ⟨⟨(0, 1), by decide⟩, 0, Subtype.ext ((seg_zero 0 1).trans h1.symm)⟩
    · exact ⟨⟨(0, i), Fin.pos_of_ne_zero h2⟩, 1, Subtype.ext ((seg_one 0 i).trans h1.symm)⟩
  · refine ⟨⟨(j, i), h⟩, ⟨1 - s, by linarith [hs.2], by linarith [hs.1]⟩, Subtype.ext ?_⟩
    exact (seg_swap i j s).symm

private theorem arc_end {p q : Edge} (hpq : p ≠ q) {s t : unitInterval} (h : arc p s = arc q t) :
    s = 0 ∨ s = 1 := by
  by_contra! h1
  have h2 := seg_interior p.property.ne (fun h ↦ h1.1 (Subtype.ext h)) fun h ↦ h1.2 (Subtype.ext h)
  have h3 : seg p.val.1 p.val.2 s = seg q.val.1 q.val.2 t := congrArg Subtype.val h
  rw [h3] at h2
  have h4 := seg_ne_zero h2.1
  have h5 := seg_ne_zero h2.2
  have h6 := p.property
  have h7 := q.property
  refine hpq (Subtype.ext (Prod.ext ?_ ?_)) <;> omega

private theorem isFiniteGraphSpace : IsFiniteGraphSpace Graph := by
  have : CompactSpace Graph := isCompact_iff_compactSpace.1 isCompact_graph
  have : ConnectedSpace Graph := isConnected_iff_connectedSpace.1 isConnected_graph
  have : Nontrivial Graph :=
    ⟨_, _, (isEmbedding_arc ⟨(0, 1), by decide⟩).injective.ne (zero_ne_one (α := unitInterval))⟩
  let e := Fintype.equivFin Edge
  refine ⟨⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩,
    Fintype.card Edge, fun i ↦ arc (e.symm i), fun i ↦ isEmbedding_arc _, ?_,
    fun i j hij s t h ↦ ?_⟩
  · rw [← iUnion_arc]
    exact e.symm.surjective.iUnion_comp fun p ↦ range (arc p)
  · exact ⟨arc_end (e.symm.injective.ne hij) h, arc_end (e.symm.injective.ne hij.symm) h.symm⟩

/-! ### The two copies of `K₅` -/

/-- The copy of the graph `K₅` whose vertices are given by `j`. -/
private noncomputable def copy (j : Fin 5 → Fin 10) : Paths K5 Graph where
  pt v := ⟨seg (j v) (j v) 0, seg_mem _ _ ⟨le_rfl, zero_le_one⟩⟩
  path e s := ⟨seg (j (fst5 e)) (j (snd5 e)) (projIcc (0 : ℝ) 1 zero_le_one s),
    seg_mem _ _ (projIcc (0 : ℝ) 1 zero_le_one s).property⟩
  cont e := ((continuous_seg _ _).comp
    (continuous_subtypeVal.comp continuous_projIcc)).subtype_mk _
  zero e := Subtype.ext (by
    change seg _ _ (projIcc (0 : ℝ) 1 zero_le_one 0 : ℝ) = _
    rw [projIcc_left]
    exact seg_zero _ _)
  one e := Subtype.ext (by
    change seg _ _ (projIcc (0 : ℝ) 1 zero_le_one 1 : ℝ) = _
    rw [projIcc_right]
    exact seg_one _ _)

private theorem carrier_copy {j : Fin 5 → Fin 10} {x : K5.Cell} {p : Graph}
    (hp : p ∈ (copy j).carrier x) : (∃ a, p.val (j a) ≠ 0) ∧
      ∀ i, p.val i ≠ 0 → ∃ a ∈ verts x, j a = i := by
  rcases x with v | e
  · obtain rfl : p = _ := hp
    refine ⟨⟨v, ?_⟩, fun i hi ↦ ⟨v, List.mem_singleton_self v, ?_⟩⟩
    · rcases seg_pos (j v) (j v) 0 with h | h <;> exact h
    · rcases seg_ne_zero hi with h | h <;> exact h.symm
  · obtain ⟨s, -, rfl⟩ := hp
    refine ⟨?_, fun i hi ↦ ?_⟩
    · rcases seg_pos (j (fst5 e)) (j (snd5 e)) (projIcc (0 : ℝ) 1 zero_le_one s)
        with h | h
      · exact ⟨_, h⟩
      · exact ⟨_, h⟩
    · rcases seg_ne_zero hi with h | h
      · exact ⟨fst5 e, by simp [verts], h.symm⟩
      · exact ⟨snd5 e, by simp [verts], h.symm⟩

private theorem ne_of_disj {j : Fin 5 → Fin 10} (hj : Function.Injective j) {x y : K5.Cell}
    (h : disj x y = true) {p q : Graph} (hp : p ∈ (copy j).carrier x)
    (hq : q ∈ (copy j).carrier y) : p ≠ q := by
  rintro rfl
  obtain ⟨⟨a, ha⟩, h1⟩ := carrier_copy hp
  obtain ⟨b, hb, hb'⟩ := h1 _ ha
  obtain ⟨c, hc, hc'⟩ := (carrier_copy hq).2 _ ha
  have h2 := List.all_eq_true.1 (List.all_eq_true.1 h b hb) c hc
  exact (bne_iff_ne.1 h2) (hj (hb'.trans hc'.symm))

private theorem ne_of_copy {j j' : Fin 5 → Fin 10} (hj : ∀ a b, j a ≠ j' b) {x y : K5.Cell}
    {p q : Graph} (hp : p ∈ (copy j).carrier x) (hq : q ∈ (copy j').carrier y) : p ≠ q := by
  rintro rfl
  obtain ⟨⟨a, ha⟩, -⟩ := carrier_copy hp
  obtain ⟨c, -, hc'⟩ := (carrier_copy hq).2 _ ha
  exact hj a c hc'.symm

/-- There is a finite graph whose second symmetric product does not embed in four-dimensional
space. -/
public theorem op2491 : ¬ IllanesFiniteGraphSecondSymmetricProductEmbedsR4 := by
  intro h
  obtain ⟨e, he⟩ := h Graph isFiniteGraphSpace
  have : CompactSpace Graph := isCompact_iff_compactSpace.1 isCompact_graph
  let i : Fin 5 → Fin 10 := Fin.castAdd 5
  let i' : Fin 5 → Fin 10 := Fin.natAdd 5
  have hi : Function.Injective i := Fin.castAdd_injective 5 5
  have hi' : Function.Injective i' := Fin.natAdd_injective 5 5
  have hii : ∀ a b, i a ≠ i' b := by decide
  let F : Graph × Graph → SymmetricProductSpace Graph 2 := fun z ↦
    SymmetricProducts.tuple ![z.1, z.2]
  have hF : Continuous F := SymmetricProducts.continuous_tuple.comp (by
    refine continuous_pi fun k ↦ ?_
    fin_cases k
    · exact continuous_fst
    · exact continuous_snd)
  have hF2 : ∀ z, SymmetricProducts.pts (F z) = {z.1, z.2} := fun z ↦ by
    rw [SymmetricProducts.pts_tuple, Matrix.range_cons, Matrix.range_cons, Matrix.range_empty,
      union_empty]
    rfl
  refine chains_false (copy i) (copy i') (Φ := e ∘ F) (he.continuous.comp hF)
    (fun k ↦ K5.ch (chain k)) chain_bd chain_eps ?_
  intro k hk t ht p hp p' hp' q hq q' hq' heq
  have h1 : ({p, p'} : Set Graph) = {q, q'} := by
    rw [← hF2 (p, p'), ← hF2 (q, q'), he.injective heq]
  have h2 : p = q := by
    have : p ∈ ({q, q'} : Set Graph) := h1 ▸ mem_insert p {p'}
    exact this.resolve_right (ne_of_copy hii hp hq')
  have h3 : p' = q' := by
    have : p' ∈ ({q, q'} : Set Graph) := h1 ▸ mem_insert_of_mem p rfl
    exact this.resolve_left (ne_of_copy hii hq hp').symm
  rcases Bool.or_eq_true_iff.1 (chain_disjQuad hk ht) with h4 | h4
  · exact ne_of_disj hi h4 hp hq h2
  · exact ne_of_disj hi' h4 hp' hq' h3

end TopologyByExample.OpenProblems.Resolved.GraphProduct
