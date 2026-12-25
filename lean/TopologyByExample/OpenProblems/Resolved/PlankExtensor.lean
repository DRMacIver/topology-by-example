/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Polyhedra as extensors for spaces with attached blocks

Let a compact Hausdorff space be the union of a closed subspace and of a disjoint family of open and
closed sets such that every neighbourhood of the subspace contains all but finitely many of them. A
polyhedron which is an absolute extensor for all these sets is one for the whole space. This applies
to products of a convergent sequence and a space, and to closed subsets of a space with attached
products.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Attach

open TopologyByExample.OpenProblems.QagtPartQ1

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- An extensor extends functions which are continuous on a closed subset of a closed set. -/
theorem exists_extension_on {S L : Type} [TopologicalSpace S] [TopologicalSpace L] {C F : Set S}
    (hC : IsAbsExtensor C L) (hF : IsClosed F) {f : S → L} (hf : ContinuousOn f F) :
    ∃ g : S → L, ContinuousOn g C ∧ EqOn g f (F ∩ C) := by
  classical
  have h1 : ContinuousOn (fun x : C ↦ f x.val) ((↑) ⁻¹' F) :=
    hf.comp continuous_subtypeVal.continuousOn fun _ hx ↦ hx
  obtain ⟨g, hg, hgf⟩ := hC _ (hF.preimage continuous_subtypeVal) _
    (continuousOn_iff_continuous_domRestrict.1 h1)
  refine ⟨fun x ↦ if h : x ∈ C then g ⟨x, h⟩ else f x, ?_, fun x hx ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    convert hg using 1
    exact funext fun x ↦ dite_eq_left x.property
  · exact (dite_eq_left hx.2).trans (hgf ⟨⟨x, hx.2⟩, hx.1⟩)

/-- Extension over a closed set and a null family of open and closed sets. -/
theorem isAbsExtensor_of_null (hK : IsSimplicialComplex m K) {S ι : Type} [TopologicalSpace S]
    [NormalSpace S] {S₀ : Set S} (hS₀ : IsClosed S₀) {C : ι → Set S} (hC : ∀ i, IsClopen (C i))
    (hd : ∀ i j, ∀ x ∈ C i, x ∈ C j → i = j) (hc : ∀ x, x ∈ S₀ ∨ ∃ i, x ∈ C i)
    (hn : ∀ O : Set S, IsOpen O → S₀ ⊆ O → {i | ¬ C i ⊆ O}.Finite)
    (h₀ : IsAbsExtensor S₀ (GeomRealization K)) (h : ∀ i, IsAbsExtensor (C i) (GeomRealization K)) :
    IsAbsExtensor S (GeomRealization K) := by
  classical
  intro F hF f hf
  let f' : S → GeomRealization K := fun x ↦
    if h : x ∈ F then f ⟨x, h⟩ else Polyhedron.vert hK ⟨0, hK.1⟩
  have hf'f : ∀ x : F, f' x.val = f x := fun x ↦ dite_eq_left x.property
  have hf' : ContinuousOn f' F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hf'f
  obtain ⟨g₀, hg₀, hg₀f⟩ := exists_extension_on h₀ hF hf'
  -- extend over the closed set and a neighbourhood
  let f₁ : S → GeomRealization K := fun x ↦ if x ∈ S₀ then g₀ x else f' x
  have h1 : EqOn f₁ g₀ S₀ := fun x hx ↦ ite_eq_left hx
  have h2 : EqOn f₁ f' F := fun x hx ↦ by
    by_cases hx' : x ∈ S₀
    · exact (ite_eq_left hx').trans (hg₀f ⟨hx, hx'⟩)
    · exact ite_eq_right hx'
  have hf₁ : ContinuousOn f₁ (F ∪ S₀) :=
    (hf'.congr h2).union_of_isClosed (hg₀.congr h1) hF hS₀
  obtain ⟨φ, O, hφ, hO, hFO, hφO, hφf⟩ := Polyhedron.exists_nhds_extension hK (hF.union hS₀)
    (continuousOn_iff_continuous_domRestrict.1 hf₁)
  have hfin := hn O hO (subset_union_right.trans hFO)
  choose g hg hgf using fun i ↦ exists_extension_on (h i) hF hf'
  let G : S → GeomRealization K := fun x ↦
    if h : ∃ i, x ∈ C i ∧ ¬ C i ⊆ O then g h.choose x else
      if hx : φ x ∈ GeomRealization K then ⟨φ x, hx⟩ else Polyhedron.vert hK ⟨0, hK.1⟩
  have hG1 : ∀ i, ¬ C i ⊆ O → EqOn G (g i) (C i) := by
    intro i hi x hx
    have h : ∃ i, x ∈ C i ∧ ¬ C i ⊆ O := ⟨i, hx, hi⟩
    refine (dite_eq_left h).trans ?_
    rw [hd _ _ x h.choose_spec.1 hx]
  have hO' : ∀ x, (¬ ∃ i, x ∈ C i ∧ ¬ C i ⊆ O) → x ∈ O := by
    intro x hx
    rcases hc x with h | ⟨i, hi⟩
    · exact hFO (Or.inr h)
    · exact not_not.1 fun h ↦ hx ⟨i, hi, fun h' ↦ h (h' hi)⟩
  have hG2 : ∀ x (hx : ¬ ∃ i, x ∈ C i ∧ ¬ C i ⊆ O), G x = ⟨φ x, hφO x (hO' x hx)⟩ := by
    intro x hx
    exact (dite_eq_right hx).trans (dite_eq_left _)
  refine ⟨G, continuous_iff_continuousAt.2 fun x ↦ ?_, fun x ↦ ?_⟩
  · by_cases hx : ∃ i, x ∈ C i ∧ ¬ C i ⊆ O
    · obtain ⟨i, hxi, hi⟩ := hx
      have h3 := (hC i).isOpen.mem_nhds hxi
      exact ((hg i).continuousAt h3).congr (mem_of_superset h3 fun y hy ↦ (hG1 i hi hy).symm)
    · let W : Set S := (⋃ i ∈ {i | ¬ C i ⊆ O}, C i)ᶜ
      have hW : IsOpen W := (hfin.isClosed_biUnion fun i _ ↦ (hC i).isClosed).isOpen_compl
      have hWx : ∀ y, y ∈ W ↔ ¬ ∃ i, y ∈ C i ∧ ¬ C i ⊆ O := fun y ↦ by
        simp only [W, mem_compl_iff, mem_iUnion, mem_ofPred_eq, exists_prop, and_comm]
      have h3 := hW.mem_nhds ((hWx x).2 hx)
      have h4 : ContinuousOn G W := by
        rw [continuousOn_iff_continuous_domRestrict]
        have : Continuous fun y : W ↦
            (⟨φ y.val, hφO _ (hO' _ ((hWx _).1 y.property))⟩ : GeomRealization K) :=
          (hφ.comp continuous_subtypeVal).subtype_mk _
        convert this using 1
        exact funext fun y ↦ hG2 _ ((hWx _).1 y.property)
      exact h4.continuousAt h3
  · refine Eq.trans ?_ (hf'f x)
    by_cases hx : ∃ i, x.val ∈ C i ∧ ¬ C i ⊆ O
    · obtain ⟨i, hxi, hi⟩ := hx
      exact (hG1 i hi hxi).trans (hgf i ⟨x.property, hxi⟩)
    · rw [hG2 _ hx]
      exact (Subtype.ext (hφf ⟨x.val, Or.inl x.property⟩)).trans (h2 x.property)

theorem isAbsExtensor_congr {S T L : Type} [TopologicalSpace S] [TopologicalSpace T]
    [TopologicalSpace L] (e : S ≃ₜ T) (h : IsAbsExtensor S L) : IsAbsExtensor T L :=
  CircleExtensor.isAbsExtensor_of_isClosedEmbedding e.symm.isClosedEmbedding h

/-- The product of a convergent sequence and a compact space. -/
theorem isAbsExtensor_sequence_prod (hK : IsSimplicialComplex m K) {Y : Type} [TopologicalSpace Y]
    [CompactSpace Y] [T2Space Y] (hY : IsAbsExtensor Y (GeomRealization K)) :
    IsAbsExtensor (OnePoint ℕ × Y) (GeomRealization K) := by
  have hfib : ∀ z : OnePoint ℕ, IsAbsExtensor ↥(Prod.fst ⁻¹' {z} : Set (OnePoint ℕ × Y))
      (GeomRealization K) := fun z ↦ by
    have he : Continuous fun x : (Prod.fst ⁻¹' {z} : Set (OnePoint ℕ × Y)) ↦ x.val.2 := by fun_prop
    have : CompactSpace ↥(Prod.fst ⁻¹' {z} : Set (OnePoint ℕ × Y)) :=
      isCompact_iff_compactSpace.1 (isClosed_singleton.preimage continuous_fst).isCompact
    exact CircleExtensor.isAbsExtensor_of_isClosedEmbedding (he.isClosedEmbedding fun x y h ↦
      Subtype.ext (Prod.ext (x.property.trans y.property.symm) h)) hY
  refine isAbsExtensor_of_null hK (S₀ := Prod.fst ⁻¹' {OnePoint.infty})
    (C := fun n : ℕ ↦ Prod.fst ⁻¹' {(n : OnePoint ℕ)}) (isClosed_singleton.preimage continuous_fst)
    (fun n ↦ IsClopen.preimage ⟨isClosed_singleton, ?_⟩ continuous_fst) ?_ ?_ ?_ (hfib _)
    fun n ↦ hfib _
  · simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))
  · intro i j x hi hj
    exact OnePoint.coe_injective ((show x.1 = _ from hi).symm.trans hj)
  · rintro ⟨z, y⟩
    induction z using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe n => exact Or.inr ⟨n, rfl⟩
  · intro O hO h
    obtain ⟨u, v, hu, -, h1, h2, h3⟩ := generalized_tube_lemma
      (isCompact_singleton (x := (OnePoint.infty : OnePoint ℕ))) (isCompact_univ (X := Y)) hO
      fun x hx ↦ h hx.1
    have h4 := (OnePoint.isOpen_iff_of_mem (h1 rfl)).1 hu
    refine h4.2.finite_of_discrete.subset fun n hn hnu ↦ hn ?_
    rintro ⟨z, y⟩ (rfl : z = n)
    exact h3 ⟨by simpa using hnu, h2 (mem_univ y)⟩

variable {B Y : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B] [TopologicalSpace Y]
  [CompactSpace Y] [T2Space Y]

/-- Closed subsets of a space with attached products. -/
theorem isAbsExtensor_plank_subset (hK : IsSimplicialComplex m K) {S : Set (Plank B Y)}
    (hS : IsClosed S) (h₀ : IsAbsExtensor ↥(base (plankMap B Y) ⁻¹' S) (GeomRealization K))
    (h : ∀ i, IsAbsExtensor ↥(block (plankMap B Y) i ⁻¹' S) (GeomRealization K)) :
    IsAbsExtensor S (GeomRealization K) := by
  have hg := continuous_plankMap B Y
  have := compactSpace hg
  have := t2Space (g := plankMap B Y)
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  have himg : ∀ {T : Type} [TopologicalSpace T] {e : T → Plank B Y} (he : IsClosedEmbedding e),
      IsAbsExtensor ↥(e ⁻¹' S) (GeomRealization K) →
      IsAbsExtensor ↥((↑) ⁻¹' range e : Set S) (GeomRealization K) := by
    intro T _ e he h
    have := he.isEmbedding.t2Space
    have hcl : IsClosed ((↑) ⁻¹' range e : Set S) :=
      he.isClosed_range.preimage continuous_subtypeVal
    have : CompactSpace ↥((↑) ⁻¹' range e : Set S) := isCompact_iff_compactSpace.1 hcl.isCompact
    let r := he.isEmbedding.toHomeomorph.symm
    have hr : ∀ x, e (r x) = x.val := fun x ↦
      congrArg Subtype.val (he.isEmbedding.toHomeomorph.apply_symm_apply x)
    let j : ↥((↑) ⁻¹' range e : Set S) → ↥(e ⁻¹' S) := fun x ↦
      ⟨r ⟨x.val.val, x.property⟩, by rw [mem_preimage, hr]; exact x.val.property⟩
    have hj : Continuous j := (r.continuous.comp
      ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)).subtype_mk _
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (hj.isClosedEmbedding fun x y hxy ↦
      Subtype.ext (Subtype.ext ?_)) h
    have h1 : r ⟨x.val.val, x.property⟩ = r ⟨y.val.val, y.property⟩ := congrArg Subtype.val hxy
    exact (Subtype.mk.injEq _ _ _ _).mp (r.injective h1)
  refine isAbsExtensor_of_null hK (S₀ := (↑) ⁻¹' range (base (plankMap B Y)))
    (C := fun i ↦ (↑) ⁻¹' range (block (plankMap B Y) i))
    (isClosedEmbedding_base.isClosed_range.preimage continuous_subtypeVal)
    (fun i ↦ (isClopen_range_block hg i).preimage continuous_subtypeVal) ?_ ?_ ?_
    (himg isClosedEmbedding_base h₀) fun i ↦ himg (isClosedEmbedding_block hg i) (h i)
  · rintro i j x ⟨p, hp⟩ ⟨q, hq⟩
    exact block_index _ (hp.trans hq.symm)
  · intro x
    rcases cases _ x.val with ⟨b, hb⟩ | ⟨i, p, hp⟩
    · exact Or.inl ⟨b, hb.symm⟩
    · exact Or.inr ⟨i, p, hp.symm⟩
  · intro O hO h'
    obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
    obtain ⟨E, hE⟩ := exists_finset_of_base_subset (hO'.union hS.isOpen_compl) fun b ↦ by
      by_cases hb : base (plankMap B Y) b ∈ S
      · exact Or.inl (h' (show (⟨_, hb⟩ : S) ∈ _ from ⟨b, rfl⟩))
      · exact Or.inr hb
    refine E.finite_toSet.subset fun i hi ↦ ?_
    by_contra hiE
    refine hi ?_
    rintro ⟨_, hx⟩ ⟨p, rfl⟩
    exact (hE i hiE p).resolve_right fun h ↦ h hx

end TopologyByExample.OpenProblems.Resolved.Attach
