/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import Mathlib.Topology.Separation.Regular
import Mathlib.Tactic

/-!
# Partitions which split along a map

A map `c : G → D` splits partitions if disjoint closed sets of `D` are separated by a covering
`D = P ∪ Q` with `P ∩ Q` closed and zero-dimensional, for which there is a clopen set of `G` mapped
into `P` whose complement is mapped into `Q`. This holds for products of a zero-dimensional space
and a space of large inductive dimension one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Splits

open ClosedUnions

theorem cut_one_iff {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {S : Set X}
    (hS : IsClosed S) : Cut 1 S ↔ IsTotallyDisconnected S := by
  constructor
  · intro h t htS ht x hx y hy
    by_contra hxy
    obtain ⟨P, Q, hP, hQ, hPQ, h1, h2, h3⟩ := h {x} {y} isClosed_singleton isClosed_singleton
      (disjoint_singleton.2 hxy)
    have h4 : S ∩ (P ∩ Q) = ∅ := h3
    have hxP : x ∈ P := (hPQ (htS hx)).resolve_right fun h ↦ h2.le_bot ⟨h, rfl⟩
    have hyQ : y ∈ Q := (hPQ (htS hy)).resolve_left fun h ↦ h1.le_bot ⟨h, rfl⟩
    obtain ⟨z, hz, hz'⟩ := isPreconnected_closed_iff.1 ht P Q hP hQ (htS.trans hPQ) ⟨x, hx, hxP⟩
      ⟨y, hy, hyQ⟩
    exact h4.subset ⟨htS hz, hz'⟩
  · intro h A B hA hB hAB
    have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
    have : TotallyDisconnectedSpace S := totallyDisconnectedSpace_subtype_iff.2 h
    have h1 : IsClosed ((↑) ⁻¹' A : Set S) := hA.preimage continuous_subtypeVal
    have h2 : IsOpen ((↑) ⁻¹' Bᶜ : Set S) := hB.isOpen_compl.preimage continuous_subtypeVal
    have h0 : ((↑) ⁻¹' A : Set S) ⊆ (↑) ⁻¹' Bᶜ := fun x hx hx' ↦ hAB.le_bot ⟨hx, hx'⟩
    obtain ⟨V, hV, hAV, hVB⟩ := exists_clopen_of_closed_subset_open h1 h2 h0
    have hv : IsClosedEmbedding ((↑) : S → X) := hS.isClosedEmbedding_subtypeVal
    refine ⟨(↑) '' V, (↑) '' Vᶜ, hv.isClosedMap _ hV.1, hv.isClosedMap _ hV.compl.1, ?_, ?_, ?_, ?_⟩
    · rw [← image_union, union_compl_self, image_univ, Subtype.range_coe]
    · rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ hxB
      exact hVB hx hxB
    · rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ hxA
      exact hx (hAV hxA)
    · change S ∩ _ = ∅
      rw [← image_inter hv.injective, inter_compl_self, image_empty, inter_empty]

theorem cut_one_of_totallyDisconnected {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TotallyDisconnectedSpace X] {S : Set X} (hS : IsClosed S) : Cut 1 S :=
  (cut_one_iff hS).2 fun _ _ ↦ isTotallyDisconnected_of_totallyDisconnectedSpace univ _
    (subset_univ _)

theorem cut_image {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) {k : ℕ} : ∀ {S : Set X}, Cut k S → Cut k (f '' S) := by
  induction k with
  | zero =>
    intro S h
    rw [show S = ∅ from h, image_empty]
    rfl
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hS, h1, h2, h3⟩ := h _ _ (hA.preimage hf.continuous)
      (hB.preimage hf.continuous) (hAB.preimage f)
    refine ⟨f '' P, f '' Q, hf.isClosedMap _ hP, hf.isClosedMap _ hQ, ?_, ?_, ?_, ?_⟩
    · rw [← image_union]
      exact image_mono hS
    · rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ hxB
      exact h1.le_bot ⟨hx, hxB⟩
    · rw [Set.disjoint_left]
      rintro _ ⟨x, hx, rfl⟩ hxA
      exact h2.le_bot ⟨hx, hxA⟩
    · rw [← image_inter hf.injective, ← image_inter hf.injective]
      exact ih h3

theorem cut_preimage {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedEmbedding f) {k : ℕ} : ∀ {S : Set X}, Cut k (f '' S) → Cut k S := by
  induction k with
  | zero =>
    intro S h
    exact image_eq_empty.1 h
  | succ k ih =>
    intro S h A B hA hB hAB
    obtain ⟨P, Q, hP, hQ, hS, h1, h2, h3⟩ := h _ _ (hf.isClosedMap _ hA) (hf.isClosedMap _ hB)
      ((disjoint_image_iff hf.injective).2 hAB)
    refine ⟨f ⁻¹' P, f ⁻¹' Q, hP.preimage hf.continuous, hQ.preimage hf.continuous,
      fun x hx ↦ hS (mem_image_of_mem f hx), ?_, ?_, ih ?_⟩
    · rw [Set.disjoint_left]
      exact fun x hx hxB ↦ h1.le_bot ⟨hx, mem_image_of_mem f hxB⟩
    · rw [Set.disjoint_left]
      exact fun x hx hxA ↦ h2.le_bot ⟨hx, mem_image_of_mem f hxA⟩
    · rwa [← preimage_inter, image_inter_preimage]

theorem cut_one_biUnion_finset {X ι : Type} [TopologicalSpace X] {S : ι → Set X} (Φ : Finset ι)
    (hS : ∀ i ∈ Φ, IsClosed (S i)) (h : ∀ i ∈ Φ, Cut 1 (S i)) : Cut 1 (⋃ i ∈ Φ, S i) := by
  classical
  induction Φ using Finset.induction_on with
  | empty =>
    intro A B _ _ _
    exact ⟨∅, ∅, isClosed_empty, isClosed_empty, by simp, by simp, by simp, by simp [Cut]⟩
  | insert i Φ _ ih =>
    rw [Finset.set_biUnion_insert]
    refine (h i (Finset.mem_insert_self _ _)).union_one (ih (fun j hj ↦ hS j ?_) fun j hj ↦ h j ?_)
      (hS i (Finset.mem_insert_self _ _))
      (Φ.finite_toSet.isClosed_biUnion fun j hj ↦ hS j (Finset.mem_insert_of_mem hj))
    all_goals exact Finset.mem_insert_of_mem hj

/-- Partitions which split along the map `c`. -/
def SplitCut {G D : Type} [TopologicalSpace G] [TopologicalSpace D] (c : G → D) : Prop :=
  ∀ A B : Set D, IsClosed A → IsClosed B → Disjoint A B → ∃ P Q : Set D, IsClosed P ∧ IsClosed Q ∧
    P ∪ Q = univ ∧ Disjoint P B ∧ Disjoint Q A ∧ Cut 1 (P ∩ Q) ∧
      ∃ R : Set G, IsClopen R ∧ MapsTo c R P ∧ MapsTo c Rᶜ Q

theorem SplitCut.cut {G D : Type} [TopologicalSpace G] [TopologicalSpace D] {c : G → D}
    (h : SplitCut c) : Cut 2 (univ : Set D) := fun A B hA hB hAB ↦ by
  obtain ⟨P, Q, hP, hQ, hPQ, h1, h2, h3, -⟩ := h A B hA hB hAB
  exact ⟨P, Q, hP, hQ, hPQ.ge, h1, h2, by rwa [univ_inter]⟩

/-- A map for which each open set `O` has a clopen set between the preimages of `O` and of its
closure. -/
def Fine {G C : Type} [TopologicalSpace G] [TopologicalSpace C] (γ : G → C) : Prop :=
  ∀ O : Set C, IsOpen O → ∃ R : Set G, IsClopen R ∧ γ ⁻¹' O ⊆ R ∧ MapsTo γ R (closure O)

/-- In a zero-dimensional compact space a property which holds locally with a constant parameter
holds with a locally constant parameter. -/
theorem exists_locallyConstant {D ι : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
    [TotallyDisconnectedSpace D] {p : D → ι → Prop} (h : ∀ d, ∃ i, ∀ᶠ x in 𝓝 d, p x i) :
    ∃ (n : ℕ) (f : D → Fin n) (t : Fin n → ι), IsLocallyConstant f ∧ ∀ d, p d (t (f d)) := by
  classical
  have h1 (d : D) : ∃ i, ∃ V : Set D, IsClopen V ∧ d ∈ V ∧ ∀ x ∈ V, p x i := by
    obtain ⟨i, hi⟩ := h d
    obtain ⟨V, hV, hVo⟩ := exists_isClopen_mem_of_isOpen isOpen_interior
      (mem_interior_iff_mem_nhds.2 hi)
    exact ⟨i, V, hV, hVo.1, fun x hx ↦ interior_subset (hVo.2 hx)⟩
  choose i V hV hdV hpV using h1
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V (fun d ↦ (hV d).2)
    fun d _ ↦ mem_iUnion.2 ⟨d, hdV d⟩
  let e := s.equivFin
  have hex (d : D) : ∃ k : ℕ, ∃ hk : k < s.card, d ∈ V (e.symm ⟨k, hk⟩).val := by
    obtain ⟨x, hx, hdx⟩ := mem_iUnion₂.1 (hs (mem_univ d))
    exact ⟨e ⟨x, hx⟩, (e ⟨x, hx⟩).isLt, by simpa using hdx⟩
  let f : D → Fin s.card := fun d ↦ ⟨Nat.find (hex d), (Nat.find_spec (hex d)).choose⟩
  refine ⟨s.card, f, fun k ↦ i (e.symm k).val, ?_,
    fun d ↦ hpV _ _ (Nat.find_spec (hex d)).choose_spec⟩
  refine (IsLocallyConstant.iff_eventually_eq f).2 fun d ↦ ?_
  have h2 : ∀ᶠ x in 𝓝 d, ∀ k : Fin s.card, (x ∈ V (e.symm k).val ↔ d ∈ V (e.symm k).val) := by
    refine Filter.eventually_all.2 fun k ↦ ?_
    by_cases hd : d ∈ V (e.symm k).val
    · filter_upwards [(hV _).2.mem_nhds hd] with x hx using iff_of_true hx hd
    · filter_upwards [(hV _).compl.2.mem_nhds hd] with x hx using iff_of_false hx hd
  filter_upwards [h2] with x hx
  refine Fin.ext ?_
  change Nat.find (hex x) = Nat.find (hex d)
  congr 1
  funext k
  exact propext (exists_congr fun hk ↦ hx ⟨k, hk⟩)

theorem splitCut_prod {G D E C : Type} [TopologicalSpace G] [TopologicalSpace D]
    [TopologicalSpace E] [TopologicalSpace C] [CompactSpace D] [T2Space D]
    [TotallyDisconnectedSpace D] [CompactSpace C] [T2Space C] (hC : Cut 2 (univ : Set C))
    {m : G → D} (hm : Continuous m) {γ : E → C} (hγ : Fine γ) : SplitCut (Prod.map m γ) := by
  intro A B hA hB hAB
  let p : D → Set C × Set C → Prop := fun d S ↦ IsClosed S.1 ∧ IsClosed S.2 ∧ S.1 ∪ S.2 = univ ∧
    Cut 1 (S.1 ∩ S.2) ∧ (∀ x ∈ S.1, (d, x) ∉ B) ∧ ∀ x ∈ S.2, (d, x) ∉ A
  have hp (d : D) : ∃ S, ∀ᶠ x in 𝓝 d, p x S := by
    have hc : Continuous fun x : C ↦ (d, x) := by fun_prop
    obtain ⟨P, Q, hP, hQ, hPQ, h1, h2, h3⟩ := hC _ _ (hA.preimage hc) (hB.preimage hc)
      (hAB.preimage _)
    have key {S : Set C} (hS : IsClosed S) {F : Set (D × C)} (hF : IsClosed F)
        (h : ∀ x ∈ S, (d, x) ∉ F) : ∀ᶠ y in 𝓝 d, ∀ x ∈ S, (y, x) ∉ F := by
      have h4 := generalized_tube_lemma (isCompact_singleton (x := d)) hS.isCompact hF.isOpen_compl
        (by
          rintro ⟨y, x⟩ ⟨rfl, hx⟩
          exact h x hx)
      obtain ⟨U, V, hU, -, hdU, hSV, hUV⟩ := h4
      filter_upwards [hU.mem_nhds (hdU rfl)] with y hy x hx using hUV ⟨hy, hSV hx⟩
    refine ⟨(P, Q), ?_⟩
    filter_upwards [key hP hB fun x hx hx' ↦ h1.le_bot ⟨hx, hx'⟩,
      key hQ hA fun x hx hx' ↦ h2.le_bot ⟨hx, hx'⟩] with y hy hy'
    exact ⟨hP, hQ, univ_subset_iff.1 hPQ, by rwa [univ_inter] at h3, hy, hy'⟩
  obtain ⟨n, f, t, hf, hft⟩ := exists_locallyConstant hp
  have hcl {S : Fin n → Set C} (hS : ∀ k ∈ range f, IsClosed (S k)) :
      IsClosed {q : D × C | q.2 ∈ S (f q.1)} := by
    have h : {q : D × C | q.2 ∈ S (f q.1)} = ⋃ k ∈ range f, (f ⁻¹' {k}) ×ˢ S k := by
      ext ⟨d, x⟩
      simp only [mem_ofPred_eq, mem_iUnion, mem_prod, mem_preimage, mem_singleton_iff, exists_prop]
      exact ⟨fun h ↦ ⟨_, mem_range_self d, rfl, h⟩, fun ⟨k, _, hk, h⟩ ↦ hk ▸ h⟩
    rw [h]
    exact (toFinite _).isClosed_biUnion fun k hk ↦ (hf.isClosed_fiber k).prod (hS k hk)
  have hcl1 : ∀ k ∈ range f, IsClosed (t k).1 := by
    rintro _ ⟨d, rfl⟩
    exact (hft d).1
  have hcl2 : ∀ k ∈ range f, IsClosed (t k).2 := by
    rintro _ ⟨d, rfl⟩
    exact (hft d).2.1
  choose R hR hRO hRm using fun k : range f ↦ hγ (t k.val).2ᶜ (hcl2 k.val k.property).isOpen_compl
  refine ⟨{q | q.2 ∈ (t (f q.1)).1}, {q | q.2 ∈ (t (f q.1)).2}, hcl (S := fun k ↦ (t k).1) hcl1,
    hcl (S := fun k ↦ (t k).2) hcl2, ?_, ?_, ?_, ?_, {q | q.2 ∈ R ⟨f (m q.1), mem_range_self _⟩},
    ?_, ?_, ?_⟩
  · refine eq_univ_of_forall fun q ↦ ?_
    have h := (hft q.1).2.2.1.ge (mem_univ q.2)
    exact h
  · exact Set.disjoint_left.2 fun q hq hqB ↦ (hft q.1).2.2.2.2.1 _ hq hqB
  · exact Set.disjoint_left.2 fun q hq hqA ↦ (hft q.1).2.2.2.2.2 _ hq hqA
  · refine (cut_one_iff ((hcl (S := fun k ↦ (t k).1) hcl1).inter
      (hcl (S := fun k ↦ (t k).2) hcl2))).2 fun s hs hsc x hx y hy ↦ ?_
    have h1 : x.1 = y.1 := (hsc.image _ continuous_fst.continuousOn).subsingleton
      (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
    refine Prod.ext h1 ?_
    have h2 : ∀ z ∈ s, z.1 = x.1 := fun z hz ↦
      (hsc.image _ continuous_fst.continuousOn).subsingleton
        (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    have h3 := (cut_one_iff ((hft x.1).1.inter (hft x.1).2.1)).1 (hft x.1).2.2.2.1
    refine h3 (Prod.snd '' s) ?_ (hsc.image _ continuous_snd.continuousOn) (mem_image_of_mem _ hx)
      (mem_image_of_mem _ hy)
    rintro _ ⟨z, hz, rfl⟩
    rw [← h2 z hz]
    exact hs hz
  · have hfm : IsLocallyConstant fun d ↦ (⟨f (m d), mem_range_self _⟩ : range f) :=
      (IsLocallyConstant.iff_continuous _).2 ((hf.continuous.comp hm).subtype_mk _)
    have h : {q : G × E | q.2 ∈ R ⟨f (m q.1), mem_range_self _⟩} =
        ⋃ k : range f, ((fun d ↦ (⟨f (m d), mem_range_self _⟩ : range f)) ⁻¹' {k}) ×ˢ R k := by
      ext ⟨d, x⟩
      simp only [mem_ofPred_eq, mem_iUnion, mem_prod, mem_preimage, mem_singleton_iff]
      exact ⟨fun h ↦ ⟨_, rfl, h⟩, fun ⟨k, hk, h⟩ ↦ hk ▸ h⟩
    rw [h]
    exact isClopen_iUnion_of_finite fun k ↦ (hfm.isClopen_fiber k).prod (hR k)
  · intro q hq
    have h := hRm _ hq
    refine closure_minimal ?_ (hft (m q.1)).1 h
    intro x hx
    exact ((hft (m q.1)).2.2.1.ge (mem_univ x)).resolve_right hx
  · intro q hq
    by_contra h
    exact hq (hRO _ h)

end TopologyByExample.OpenProblems.Resolved.Splits
