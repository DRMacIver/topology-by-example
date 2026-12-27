/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import TopologyByExample.OpenProblems.Resolved.JoinSplit
import TopologyByExample.OpenProblems.Resolved.JoinCoord
import Mathlib.Tactic

/-!
# The large inductive dimension modulo a complex, for subsets

We describe the large inductive dimension modulo a finite simplicial complex by a recursive
condition on subsets of a space. It is compatible with closed embeddings and disjoint unions and is
bounded by the large inductive dimension. A space of finite dimension at least `n` has a closed
subset of dimension equal to `n`. For compact metrizable spaces the dimension is at most the
dimension defined by the joins of the realization.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ComplexInd

open QagtPartQ1 ClosedUnions Polyhedron

variable {m : ℕ} {K : Set (Finset (Fin m))} {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

variable (K) in
/-- The large inductive dimension of `S` modulo `K` is less than `k`. -/
@[expose] def KCut : ℕ → Set X → Prop
  | 0, S => S = ∅
  | k + 1, S => ∀ F : Fin m → Set X, (∀ i, IsClosed (F i)) →
      (∀ s : Finset (Fin m), ∀ x ∈ S, (∀ i ∈ s, x ∈ F i) → s ∈ K) →
      ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ S ∩ F i ⊆ U i) ∧
        (∀ s : Finset (Fin m), ∀ x ∈ S, (∀ i ∈ s, x ∈ U i) → s ∈ K) ∧ KCut k (S \ ⋃ i, U i)

theorem kIndLe_iff (hK : IsSimplicialComplex m K) {n : ℕ} :
    KIndLe n K X ↔ KCut K (n + 1) (univ : Set X) := by
  constructor
  · rintro ⟨R, hR, h0, h⟩
    have key : ∀ k S, R k S → KCut K k S := by
      intro k
      induction k with
      | zero => exact h0
      | succ k ih =>
        intro S hS F hF hFK
        obtain ⟨U, hU, hUK, hd⟩ := h k S hS F hF ((system_iff_mem hK).2 hFK)
        exact ⟨U, hU, (system_iff_mem hK).1 hUK, ih _ hd⟩
    exact key _ _ hR
  · intro h
    refine ⟨KCut K, h, fun S hS ↦ hS, fun k S hS F hF hFK ↦ ?_⟩
    obtain ⟨U, hU, hUK, hd⟩ := hS F hF ((system_iff_mem hK).1 hFK)
    exact ⟨U, hU, (system_iff_mem hK).2 hUK, hd⟩

theorem KCut.succ {k : ℕ} : ∀ {S : Set X}, KCut K k S → KCut K (k + 1) S := by
  induction k with
  | zero =>
    rintro _ rfl F _ _
    exact ⟨fun _ ↦ ∅, fun i ↦ ⟨isOpen_empty, by simp⟩, fun s x hx ↦ hx.elim, by simp [KCut]⟩
  | succ k ih =>
    intro S h F hF hFK
    obtain ⟨U, hU, hUK, hd⟩ := h F hF hFK
    exact ⟨U, hU, hUK, ih hd⟩

theorem KCut.le {k l : ℕ} (hkl : k ≤ l) {S : Set X} (h : KCut K k S) : KCut K l S := by
  induction l, hkl using Nat.le_induction with
  | base => exact h
  | succ l _ ih => exact ih.succ

theorem KCut.mono {k : ℕ} : ∀ {S T : Set X}, KCut K k S → IsClosed T → T ⊆ S → KCut K k T := by
  induction k with
  | zero => exact fun h _ hT ↦ subset_empty_iff.1 (hT.trans (h : _ = ∅).subset)
  | succ k ih =>
    intro S T h hT hTS F hF hFK
    by_cases hm : ∅ ∈ K
    · obtain ⟨U, hU, hUK, hd⟩ := h (fun i ↦ T ∩ F i) (fun i ↦ hT.inter (hF i)) fun s x hx hxs ↦ by
        rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
        · exact hm
        · exact hFK s x (hxs i hi).1 fun i hi ↦ (hxs i hi).2
      exact ⟨U, fun i ↦ ⟨(hU i).1, fun x hx ↦ (hU i).2 ⟨hTS hx.1, hx⟩⟩,
        fun s x hx ↦ hUK s x (hTS hx), ih hd (hT.sdiff (isOpen_iUnion fun i ↦ (hU i).1))
          (sdiff_subset_sdiff_left hTS)⟩
    · have hT0 : T = ∅ := eq_empty_of_forall_notMem fun x hx ↦
        hm (hFK ∅ x hx fun i hi ↦ (Finset.notMem_empty i hi).elim)
      subst hT0
      exact ⟨fun _ ↦ ∅, fun i ↦ ⟨isOpen_empty, by simp⟩, fun s x hx ↦ hx.elim, by
        rw [empty_sdiff]
        exact KCut.le (Nat.zero_le k) rfl⟩

theorem KCut.of_image {e : Y → X} (he : IsClosedEmbedding e) {k : ℕ} :
    ∀ {S : Set Y}, KCut K k (e '' S) → KCut K k S := by
  induction k with
  | zero => exact fun h ↦ image_eq_empty.1 h
  | succ k ih =>
    intro S h F hF hFK
    obtain ⟨U, hU, hUK, hd⟩ := h (fun i ↦ e '' F i) (fun i ↦ he.isClosedMap _ (hF i)) (by
      rintro s _ ⟨x, hx, rfl⟩ hxs
      exact hFK s x hx fun i hi ↦ he.injective.mem_set_image.1 (hxs i hi))
    refine ⟨fun i ↦ e ⁻¹' U i, fun i ↦ ⟨(hU i).1.preimage he.continuous, fun x hx ↦
      (hU i).2 ⟨mem_image_of_mem e hx.1, mem_image_of_mem e hx.2⟩⟩,
      fun s x hx ↦ hUK s (e x) (mem_image_of_mem e hx), ih ?_⟩
    rwa [← preimage_iUnion, image_sdiff_preimage]

theorem KCut.image {e : Y → X} (he : IsClosedEmbedding e) {k : ℕ} :
    ∀ {S : Set Y}, KCut K k S → KCut K k (e '' S) := by
  induction k with
  | zero => exact fun h ↦ image_eq_empty.2 h
  | succ k ih =>
    intro S h F hF hFK
    obtain ⟨U, hU, hUK, hd⟩ := h (fun i ↦ e ⁻¹' F i) (fun i ↦ (hF i).preimage he.continuous)
      fun s x hx ↦ hFK s (e x) (mem_image_of_mem e hx)
    choose O hO hOU using fun i ↦ he.isInducing.isOpen_iff.1 (hU i).1
    have hOU' : ∀ i x, e x ∈ O i ↔ x ∈ U i := fun i x ↦ Set.ext_iff.1 (hOU i) x
    refine ⟨O, fun i ↦ ⟨hO i, ?_⟩, ?_, ?_⟩
    · rintro _ ⟨⟨x, hx, rfl⟩, hxF⟩
      exact (hOU' i x).2 ((hU i).2 ⟨hx, hxF⟩)
    · rintro s _ ⟨x, hx, rfl⟩ hxs
      exact hUK s x hx fun i hi ↦ (hOU' i x).1 (hxs i hi)
    · have : e '' S \ ⋃ i, O i = e '' (S \ ⋃ i, U i) := by
        rw [← image_sdiff_preimage, preimage_iUnion]
        simp only [hOU]
      rw [this]
      exact ih hd

theorem KCut.disjoint_union [NormalSpace X] {k : ℕ} : ∀ {S T : Set X}, KCut K k S → KCut K k T →
    IsClosed S → IsClosed T → Disjoint S T → KCut K k (S ∪ T) := by
  induction k with
  | zero => exact fun h h' _ _ _ ↦ union_empty_iff.2 ⟨h, h'⟩
  | succ k ih =>
    intro S T h h' hS hT hST F hF hFK
    obtain ⟨U, hU, hUK, hd⟩ := h F hF fun s x hx ↦ hFK s x (Or.inl hx)
    obtain ⟨U', hU', hUK', hd'⟩ := h' F hF fun s x hx ↦ hFK s x (Or.inr hx)
    obtain ⟨V, V', hV, hV', hSV, hTV, hVV⟩ := normal_separation hS hT hST
    have h1 : ∀ i, ∀ x ∈ S, x ∈ U i ∩ V ∪ U' i ∩ V' ↔ x ∈ U i := fun i x hx ↦
      ⟨fun h ↦ h.elim (fun h ↦ h.1) fun h ↦ (disjoint_left.1 hVV (hSV hx) h.2).elim,
        fun h ↦ Or.inl ⟨h, hSV hx⟩⟩
    have h2 : ∀ i, ∀ x ∈ T, x ∈ U i ∩ V ∪ U' i ∩ V' ↔ x ∈ U' i := fun i x hx ↦
      ⟨fun h ↦ h.elim (fun h ↦ (disjoint_left.1 hVV h.2 (hTV hx)).elim) fun h ↦ h.1,
        fun h ↦ Or.inr ⟨h, hTV hx⟩⟩
    refine ⟨fun i ↦ U i ∩ V ∪ U' i ∩ V', fun i ↦ ⟨((hU i).1.inter hV).union ((hU' i).1.inter hV'),
      ?_⟩, ?_, ?_⟩
    · rintro x ⟨hx | hx, hxF⟩
      · exact (h1 i x hx).2 ((hU i).2 ⟨hx, hxF⟩)
      · exact (h2 i x hx).2 ((hU' i).2 ⟨hx, hxF⟩)
    · rintro s x (hx | hx) hxs
      · exact hUK s x hx fun i hi ↦ (h1 i x hx).1 (hxs i hi)
      · exact hUK' s x hx fun i hi ↦ (h2 i x hx).1 (hxs i hi)
    · have : (S ∪ T) \ ⋃ i, (U i ∩ V ∪ U' i ∩ V') = (S \ ⋃ i, U i) ∪ (T \ ⋃ i, U' i) := by
        ext x
        simp only [mem_sdiff, mem_union, mem_iUnion, not_exists]
        constructor
        · rintro ⟨hx | hx, h⟩
          · exact Or.inl ⟨hx, fun i hi ↦ h i ((h1 i x hx).2 hi)⟩
          · exact Or.inr ⟨hx, fun i hi ↦ h i ((h2 i x hx).2 hi)⟩
        · rintro (⟨hx, h⟩ | ⟨hx, h⟩)
          · exact ⟨Or.inl hx, fun i hi ↦ h i ((h1 i x hx).1 hi)⟩
          · exact ⟨Or.inr hx, fun i hi ↦ h i ((h2 i x hx).1 hi)⟩
      rw [this]
      exact ih hd hd' (hS.sdiff (isOpen_iUnion fun i ↦ (hU i).1))
        (hT.sdiff (isOpen_iUnion fun i ↦ (hU' i).1)) (hST.mono sdiff_subset sdiff_subset)

/-- The dimension modulo a complex is at most the large inductive dimension. -/
theorem kCut_of_cut [NormalSpace X] (hK : IsSimplicialComplex m K) {k : ℕ} :
    ∀ {S : Set X}, IsClosed S → Cut k S → KCut K k S := by
  classical
  induction k with
  | zero => exact fun _ h ↦ h
  | succ k ih =>
    intro S hS h F hF hFK
    obtain ⟨μ, hμ, -, hμ1, hμK⟩ := exists_system_functions (K := K) (fun i ↦ hS.inter (hF i))
      ((system_iff_mem hK).2 hFK)
    let U : Fin m → Set X := fun i ↦ {x | μ i x ≠ 0}
    have hU : ∀ i, IsOpen (U i) := fun i ↦ isOpen_ne.preimage (hμ i)
    have hFU : ∀ i, S ∩ F i ⊆ U i := fun i x hx ↦ by
      change μ i x ≠ 0
      rw [hμ1 i x hx]
      exact one_ne_zero
    have hUK : ∀ s : Finset (Fin m), ∀ x, (∀ i ∈ s, x ∈ U i) → s ∈ K := fun s x hx ↦ by
      by_contra hs
      obtain ⟨i, hi, h0⟩ := hμK s hs x
      exact hx i hi h0
    obtain ⟨P, Q, hP, hQ, hPQ, hPB, hQA, hd⟩ := h (⋃ i, S ∩ F i) (⋃ i, U i)ᶜ
      (isClosed_iUnion_of_finite fun i ↦ hS.inter (hF i)) (isOpen_iUnion hU).isClosed_compl
      (disjoint_left.2 fun x hx hx' ↦ hx' (iUnion_mono hFU hx))
    let v : Fin m := ⟨0, hK.1⟩
    let U' : Fin m → Set X := fun i ↦ U i \ Q ∪ if i = v then Pᶜ else ∅
    have hPU : ∀ x ∈ P, ∀ i, x ∈ U' i → x ∈ U i ∧ x ∉ Q := fun x hx i hi ↦ by
      rcases hi with hi | hi
      · exact hi
      · by_cases hiv : i = v
        · rw [ite_eq_left hiv] at hi
          exact (hi hx).elim
        · rw [ite_eq_right hiv] at hi
          exact hi.elim
    refine ⟨U', fun i ↦ ⟨((hU i).sdiff hQ).union ?_, fun x hx ↦ Or.inl ⟨hFU i hx,
      disjoint_right.1 hQA (mem_iUnion.2 ⟨i, hx⟩)⟩⟩, fun s x hx hxs ↦ ?_, ?_⟩
    · split_ifs
      exacts [hP.isOpen_compl, isOpen_empty]
    · by_cases hxP : x ∈ P
      · exact hUK s x fun i hi ↦ (hPU x hxP i (hxs i hi)).1
      · refine hK.2.2 {v} (hK.2.1 v) s fun i hi ↦ Finset.mem_singleton.2 ?_
        rcases hxs i hi with h1 | h1
        · exact (h1.2 ((hPQ hx).resolve_left hxP)).elim
        · by_contra hiv
          rw [ite_eq_right hiv] at h1
          exact h1
    · have hUo : IsOpen (⋃ i, U' i) := isOpen_iUnion fun i ↦ ((hU i).sdiff hQ).union (by
        split_ifs
        exacts [hP.isOpen_compl, isOpen_empty])
      refine ih (hS.sdiff hUo) (hd.mono fun x hx ↦ ⟨hx.1, ?_⟩)
      have hxP : x ∈ P := by
        by_contra hxP
        exact hx.2 (mem_iUnion.2 ⟨v, Or.inr (by rwa [ite_eq_left rfl])⟩)
      refine ⟨hxP, ?_⟩
      by_contra hxQ
      obtain ⟨i, hi⟩ := mem_iUnion.1 (not_not.1 (disjoint_left.1 hPB hxP))
      exact hx.2 (mem_iUnion.2 ⟨i, Or.inl ⟨hi, hxQ⟩⟩)

/-- A closed subset with a given dimension. -/
theorem exists_closed {n : ℕ} (hn : ¬ KCut K n (univ : Set X)) : ∀ l, KCut K l (univ : Set X) →
    ∃ Y : Set X, IsClosed Y ∧ KCut K (n + 1) Y ∧ ¬ KCut K n Y := by
  suffices h : ∀ l (Y : Set X), IsClosed Y → ¬ KCut K n Y → KCut K l Y →
      ∃ Y : Set X, IsClosed Y ∧ KCut K (n + 1) Y ∧ ¬ KCut K n Y from
    fun l ↦ h l _ isClosed_univ hn
  intro l
  induction l with
  | zero => exact fun Y _ h h' ↦ (h (KCut.le (Nat.zero_le n) h')).elim
  | succ l ih =>
    intro Y hY h h'
    by_cases h1 : KCut K (n + 1) Y
    · exact ⟨Y, hY, h1, h⟩
    change ¬ ∀ F : Fin m → Set X, _ at h1
    push Not at h1
    obtain ⟨F, hF, hFK, h2⟩ := h1
    obtain ⟨U, hU, hUK, hd⟩ := h' F hF hFK
    exact ih _ (hY.sdiff (isOpen_iUnion fun i ↦ (hU i).1)) (h2 U hU hUK) hd

/-! ### Metrizable spaces -/

theorem iterated_nice {L : Type} [tL : TopologicalSpace L] [Nonempty L] [CompactSpace L]
    [MetrizableSpace L] (hL : NbhdExtensor.NbhdExt L) (n : ℕ) :
    Nonempty (IteratedJoin n L) ∧ @CompactSpace _ (iteratedJoinTop L tL n) ∧
      @MetrizableSpace _ (iteratedJoinTop L tL n) ∧
      @NbhdExtensor.NbhdExt _ (iteratedJoinTop L tL n) := by
  induction n with
  | zero => exact ⟨‹_›, ‹_›, ‹_›, hL⟩
  | succ n ih =>
    let _ := iteratedJoinTop L tL n
    obtain ⟨h1, h2, h3, h4⟩ := ih
    exact ⟨⟨JoinCoord.mk (Classical.arbitrary L) (Classical.arbitrary _) 0⟩,
      inferInstanceAs (CompactSpace (TopJoin L (IteratedJoin n L))), JoinCoord.metrizableSpace,
      NbhdExtensor.nbhdExt_join hL h4⟩

/-- For compact metrizable spaces the inductive dimension is at most the dimension defined by the
joins. -/
theorem lIndLe_of_lDimLe [CompactSpace X] [MetrizableSpace X] {L : Type} [tL : TopologicalSpace L]
    [Nonempty L] [CompactSpace L] [MetrizableSpace L] (hL : NbhdExtensor.NbhdExt L) {n : ℕ}
    (h : LDimLe n L X) : LIndLe n L X := by
  classical
  refine ⟨fun k S ↦ IsClosed S ∧ match k with
    | 0 => S = ∅
    | j + 1 => LDimLe j L S, ⟨isClosed_univ, ?_⟩, fun S hS ↦ hS.2, ?_⟩
  · let _ := iteratedJoinTop L tL n
    exact Attach.isAbsExtensor_congr (Homeomorph.Set.univ X).symm h
  rintro k S ⟨hS, hd⟩ F hF f hf
  have : CompactSpace S := isCompact_iff_compactSpace.1 hS.isCompact
  let f₀ : ↥(Subtype.val ⁻¹' F : Set S) → L := fun x ↦ f ⟨x.val.val, x.val.property, x.property⟩
  have hf₀ : Continuous f₀ :=
    hf.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _)
  have hF' : IsClosed (Subtype.val ⁻¹' F : Set S) := hF.preimage continuous_subtypeVal
  cases k with
  | zero =>
    obtain ⟨g, hg, hgf⟩ := hd _ hF' f₀ hf₀
    exact ⟨univ, isOpen_univ, subset_univ _, ⟨fun x ↦ g ⟨x.val, x.property.1⟩,
      hg.comp (continuous_subtypeVal.subtype_mk _),
      fun x hx _ ↦ hgf ⟨⟨x, hx.1⟩, hx.2⟩⟩, by
        rw [sdiff_univ]
        exact ⟨isClosed_empty, rfl⟩⟩
  | succ j =>
    let _ := iteratedJoinTop L tL j
    obtain ⟨h1, h2, h3, h4⟩ := iterated_nice hL j
    let φ : S → L := fun x ↦
      if hx : x ∈ (Subtype.val ⁻¹' F : Set S) then f₀ ⟨x, hx⟩ else Classical.arbitrary L
    have hφ : ∀ x : ↥(Subtype.val ⁻¹' F : Set S), φ x = f₀ x := fun x ↦ dite_eq_left x.property
    obtain ⟨U, φ₁, hU, hFU, hφ₁, hφφ⟩ := hL S _ φ hF' (by
      rw [continuousOn_iff_continuous_domRestrict]
      convert hf₀ using 1
      exact funext hφ)
    obtain ⟨E, g, hE, hFE, hg, hgφ, hEL⟩ := JoinSplit.exists_split h4 hd hF' hU hFU hφ₁
    have hE' : IsClosed (Subtype.val '' E : Set X) :=
      hS.isClosedEmbedding_subtypeVal.isClosedMap _ hE
    have hmem : ∀ (x : X) (hx : x ∈ S), x ∉ (Subtype.val '' E : Set X) → (⟨x, hx⟩ : S) ∈ Eᶜ :=
      fun x hx h hxE ↦ h ⟨_, hxE, rfl⟩
    refine ⟨(Subtype.val '' E)ᶜ, hE'.isOpen_compl, ?_, ⟨fun x ↦ g ⟨x.val, x.property.1⟩, ?_, ?_⟩,
      ?_⟩
    · rintro x hx ⟨y, hy, rfl⟩
      exact disjoint_left.1 hFE hx.2 hy
    · exact hg.comp_continuous (continuous_subtypeVal.subtype_mk _)
        fun x ↦ hmem x.val x.property.1 x.property.2
    · intro x hx _
      exact (hgφ hx.2).trans ((hφφ hx.2).trans (hφ ⟨⟨x, hx.1⟩, hx.2⟩))
    · have hS' : S \ (Subtype.val '' E)ᶜ = Subtype.val '' E := by
        rw [sdiff_compl]
        exact inter_eq_right.2 (by rintro _ ⟨x, -, rfl⟩; exact x.property)
      rw [hS']
      exact ⟨hE', Attach.isAbsExtensor_congr
        (Topology.IsEmbedding.subtypeVal.homeomorphImage E) hEL⟩

theorem kCut_of_lDimLe [CompactSpace X] [MetrizableSpace X] (hK : IsSimplicialComplex m K) {n : ℕ}
    (h : LDimLe n (GeomRealization K) X) : KCut K (n + 1) (univ : Set X) := by
  have : Nonempty (GeomRealization K) := ⟨vert hK ⟨0, hK.1⟩⟩
  exact (kIndLe_iff hK).1 (kIndLe_of_lIndLe hK (lIndLe_of_lDimLe
    (NbhdExtensor.nbhdExt_of_isANRCompact (isANRCompact_geomRealization hK)) h))

end TopologyByExample.OpenProblems.Resolved.ComplexInd
