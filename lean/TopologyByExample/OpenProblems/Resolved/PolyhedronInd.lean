/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Polyhedron
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import TopologyByExample.OpenProblems.Resolved.LargeRank
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.ShrinkingLemma

/-!
# Inductive dimensions modulo complexes and polyhedra

If the realization of a complex `K` is an absolute extensor for a normal space, then every closed
system of the space with nerve in `K` has an open swelling with nerve in `K` which covers the space.
If the complex splits, then the dimensions modulo `K` and modulo its realization bound the large
inductive dimension, also in the transfinite case.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open QagtPartQ1 ClosedUnions

variable {m : ℕ} {K : Set (Finset (Fin m))} {X : Type} [TopologicalSpace X]

/-- Functions which separate a closed system with nerve in `K`. -/
theorem exists_system_functions [NormalSpace X] {F : Fin m → Set X}
    (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s ∉ K, ⋂ i ∈ s, F i = ∅) :
    ∃ μ : Fin m → X → ℝ, (∀ i, Continuous (μ i)) ∧ (∀ i x, 0 ≤ μ i x) ∧
      (∀ i, ∀ x ∈ F i, μ i x = 1) ∧ ∀ s ∉ K, ∀ x, ∃ i ∈ s, μ i x = 0 := by
  classical
  have h : ∀ s : Finset (Fin m), ∃ h : Fin m → X → ℝ, (∀ i, Continuous (h i)) ∧
      (∀ i x, 0 ≤ h i x) ∧ (∀ i, ∀ x ∈ F i, h i x = 1) ∧
      (s ∉ K → ∀ x, ∃ i ∈ s, h i x = 0) := by
    intro s
    by_cases hs : s ∈ K
    · exact ⟨fun _ _ ↦ 1, fun _ ↦ continuous_const, fun _ _ ↦ zero_le_one, fun _ _ _ ↦ rfl,
        fun h ↦ (h hs).elim⟩
    obtain ⟨D, hDc, hD, hDF⟩ := exists_iUnion_eq_closed_subset (u := fun i : s ↦ (F i)ᶜ)
      (fun i ↦ (hF i).isOpen_compl) (fun _ ↦ toFinite _) (by
        refine eq_univ_of_forall fun x ↦ ?_
        have hx : x ∉ ⋂ i ∈ s, F i := by simp [hFK s hs]
        simp only [mem_iInter, not_forall] at hx
        obtain ⟨i, hi, hx⟩ := hx
        exact mem_iUnion.2 ⟨⟨i, hi⟩, hx⟩)
    choose u hu0 hu1 hu using fun i : s ↦ exists_continuous_zero_one_of_isClosed (hD i) (hF i)
      (disjoint_left.2 fun x hx hx' ↦ hDF i hx hx')
    refine ⟨fun i x ↦ if hi : i ∈ s then u ⟨i, hi⟩ x else 1, fun i ↦ ?_, fun i x ↦ ?_,
      fun i x hx ↦ ?_, fun _ x ↦ ?_⟩
    · by_cases hi : i ∈ s
      · simpa only [hi, dite_true] using (u ⟨i, hi⟩).continuous
      · simpa only [hi, dite_false] using continuous_const
    · dsimp only
      split_ifs with hi
      exacts [(hu ⟨i, hi⟩ x).1, zero_le_one]
    · dsimp only
      split_ifs with hi
      exacts [hu1 ⟨i, hi⟩ hx, rfl]
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hDc ▸ mem_univ x)
      refine ⟨i, i.property, ?_⟩
      have : u i x = 0 := hu0 i hi
      simpa only [i.property, dite_true] using this
  choose h h1 h2 h3 h4 using h
  refine ⟨fun i x ↦ ∏ s, h s i x, fun i ↦ continuous_finsetProd _ fun s _ ↦ h1 s i,
    fun i x ↦ Finset.prod_nonneg fun s _ ↦ h2 s i x,
    fun i x hx ↦ Finset.prod_eq_one fun s _ ↦ h3 s i x hx, fun s hs x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := h4 s hs x
  exact ⟨i, hi, Finset.prod_eq_zero (Finset.mem_univ s) hx⟩

/-- If the realization is an absolute extensor, closed systems have open swellings which cover the
space. -/
theorem exists_open_system [NormalSpace X] (hK : IsSimplicialComplex m K)
    (hX : IsAbsExtensor X (GeomRealization K)) {F : Fin m → Set X}
    (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s ∉ K, ⋂ i ∈ s, F i = ∅) :
    ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧ (∀ s ∉ K, ⋂ i ∈ s, U i = ∅) ∧
      ⋃ i, U i = univ := by
  classical
  obtain ⟨μ, hμ, hμ0, hμ1, hμK⟩ := exists_system_functions hF hFK
  let S : X → ℝ := fun x ↦ ∑ i, μ i x
  have hS : Continuous S := continuous_finsetSum _ fun i _ ↦ hμ i
  have hSF : ∀ x : (⋃ i, F i : Set X), 0 < S x := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.1 x.property
    refine zero_lt_one.trans_le ((hμ1 i x hi).ge.trans ?_)
    exact Finset.single_le_sum (f := fun i ↦ μ i x) (fun i _ ↦ hμ0 i x) (Finset.mem_univ i)
  obtain ⟨g, hg, hgf⟩ := hX (⋃ i, F i) (isClosed_iUnion_of_finite hF)
    (fun x ↦ ⟨fun i ↦ μ i x / S x, fun i ↦ div_nonneg (hμ0 i x) (hSF x).le, by
      rw [← Finset.sum_div]
      exact div_self (hSF x).ne', Finset.univ.filter fun i ↦ μ i x ≠ 0, by
      by_contra hs
      obtain ⟨i, hi, h⟩ := hμK _ hs x
      exact (Finset.mem_filter.1 hi).2 h, fun i hi ↦ by
      refine Finset.mem_filter.2 ⟨Finset.mem_univ _, fun h ↦ hi ?_⟩
      dsimp only
      rw [h, zero_div]⟩)
    ((continuous_pi fun i ↦ ((hμ i).comp continuous_subtypeVal).div
      (hS.comp continuous_subtypeVal) fun x ↦ (hSF x).ne').subtype_mk _)
  refine ⟨fun i ↦ {x | 0 < (g x).val i}, fun i ↦ ⟨isOpen_lt continuous_const
    ((continuous_apply i).comp (continuous_subtypeVal.comp hg)), fun x hx ↦ ?_⟩, fun s hs ↦ ?_, ?_⟩
  · have hx' : x ∈ ⋃ i, F i := mem_iUnion.2 ⟨i, hx⟩
    change 0 < (g x).val i
    rw [hgf ⟨x, hx'⟩]
    change 0 < μ i x / S x
    rw [hμ1 i x hx]
    exact div_pos one_pos (hSF ⟨x, hx'⟩)
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨-, -, t, ht, hxt⟩ := (g x).property
    refine hs (hK.2.2 t ht s fun i hi ↦ hxt i ?_)
    exact (mem_iInter₂.1 hx i hi : 0 < (g x).val i).ne'
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨h0, h1, -⟩ := (g x).property
    obtain ⟨i, -, hi⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
    exact mem_iUnion.2 ⟨i, lt_of_le_of_ne (h0 i) hi.symm⟩

/-- The step for the whole space and for the empty set. -/
theorem system_step [NormalSpace X] (hK : IsSimplicialComplex m K)
    (hX : IsAbsExtensor X (GeomRealization K)) {S : Set X} (hS : S = ∅ ∨ S = univ)
    (F : Fin m → Set X) (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s ∉ K, ⋂ i ∈ s, S ∩ F i = ∅) :
    ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ S ∩ F i ⊆ U i) ∧
      (∀ s ∉ K, ⋂ i ∈ s, S ∩ U i = ∅) ∧ S \ ⋃ i, U i = ∅ := by
  rcases hS with rfl | rfl
  · refine ⟨fun _ ↦ ∅, fun i ↦ ⟨isOpen_empty, by simp⟩, fun s hs ↦ ?_, by simp⟩
    obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.1 fun h : s = ∅ ↦ hs
      (h ▸ hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (Finset.empty_subset _))
    exact eq_empty_of_forall_notMem fun x hx ↦ (mem_iInter₂.1 hx i hi).1
  · simp only [univ_inter] at hFK ⊢
    obtain ⟨U, h1, h2, h3⟩ := exists_open_system hK hX hF hFK
    exact ⟨U, h1, h2, by simp [h3]⟩

/-- The step for the whole space and for the empty set, for maps. -/
theorem map_step {L : Type} [TopologicalSpace L] (hX : IsAbsExtensor X L) {S : Set X}
    (hS : S = ∅ ∨ S = univ) (F : Set X) (hF : IsClosed F) (f : ↥(S ∩ F) → L) (hf : Continuous f) :
    ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧ (∃ g : ↥(S ∩ U) → L, Continuous g ∧
      ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧ S \ U = ∅ := by
  rcases hS with rfl | rfl
  · exact ⟨∅, isOpen_empty, by simp, ⟨fun x ↦ x.property.1.elim,
      continuous_of_const fun x ↦ x.property.1.elim, fun x hx ↦ hx.1.elim⟩, by simp⟩
  · obtain ⟨g, hg, hgf⟩ := hX (univ ∩ F) (isClosed_univ.inter hF) f hf
    exact ⟨univ, isOpen_univ, subset_univ _, ⟨fun x ↦ g x, hg.comp continuous_subtypeVal,
      fun x hx _ ↦ hgf ⟨x, hx⟩⟩, by simp⟩

/-- Separation of two closed subsets of `S` by open sets such that the rest of `S` satisfies
`T`. -/
@[expose] def Separates (T : Set X → Prop) (S : Set X) : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → ∃ O O' : Set X, IsOpen O ∧ IsOpen O' ∧
    S ∩ A ⊆ O ∧ S ∩ B ⊆ O' ∧ S ∩ (O ∩ O') = ∅ ∧ T (S \ (O ∪ O'))

/-- A splitting of the complex gives separations. -/
theorem sep_of_system {V : Set (Fin m)} (hV : V.Nonempty) (hV' : Vᶜ.Nonempty)
    (hVK : ∀ s ∈ K, (s : Set (Fin m)) ⊆ V ∨ ↑s ⊆ Vᶜ) (hK : IsSimplicialComplex m K)
    {T : Set X → Prop} {S : Set X}
    (h : ∀ F : Fin m → Set X, (∀ i, IsClosed (F i)) → (∀ s ∉ K, ⋂ i ∈ s, S ∩ F i = ∅) →
      ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ S ∩ F i ⊆ U i) ∧
        (∀ s ∉ K, ⋂ i ∈ s, S ∩ U i = ∅) ∧ T (S \ ⋃ i, U i)) : Separates T S := by
  classical
  obtain ⟨v, hv⟩ := hV
  obtain ⟨w, hw⟩ := hV'
  have hvw : v ≠ w := fun h ↦ hw (h ▸ hv)
  intro A B hA hB hAB
  let F : Fin m → Set X := fun i ↦ if i = v then A else if i = w then B else ∅
  have hFv : F v = A := by simp [F]
  have hFw : F w = B := by simp [F, hvw.symm]
  have hFi : ∀ i, i ≠ v → i ≠ w → F i = ∅ := fun i h1 h2 ↦ by simp [F, h1, h2]
  obtain ⟨U, hU, hUK, hT⟩ := h F (fun i ↦ by
    dsimp only [F]
    split_ifs
    exacts [hA, hB, isClosed_empty]) (by
    intro s hs
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hx' : ∀ i ∈ s, x ∈ F i := fun i hi ↦ (mem_iInter₂.1 hx i hi).2
    have hsub : ∀ i ∈ s, i = v ∨ i = w := fun i hi ↦ by
      by_contra! hcon
      exact (hFi i hcon.1 hcon.2 ▸ hx' i hi : x ∈ (∅ : Set X))
    by_cases h1 : v ∈ s
    · by_cases h2 : w ∈ s
      · exact disjoint_left.1 hAB (hFv ▸ hx' v h1) (hFw ▸ hx' w h2)
      · refine hs (hK.2.2 _ (hK.2.1 v) s fun i hi ↦ Finset.mem_singleton.2 ?_)
        exact (hsub i hi).resolve_right fun h ↦ h2 (h ▸ hi)
    · refine hs (hK.2.2 _ (hK.2.1 w) s fun i hi ↦ Finset.mem_singleton.2 ?_)
      exact (hsub i hi).resolve_left fun h ↦ h1 (h ▸ hi))
  refine ⟨⋃ i ∈ V, U i, ⋃ i ∈ Vᶜ, U i, isOpen_biUnion fun i _ ↦ (hU i).1,
    isOpen_biUnion fun i _ ↦ (hU i).1, fun x hx ↦ mem_biUnion hv ((hU v).2 (by rwa [hFv])),
    fun x hx ↦ mem_biUnion hw ((hU w).2 (by rwa [hFw])), ?_, ?_⟩
  · refine eq_empty_of_forall_notMem ?_
    rintro x ⟨hxS, h1, h2⟩
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 h1
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 h2
    have hij : {i, j} ∉ K := fun h ↦ by
      rcases hVK _ h with h | h
      · exact hj (h (by simp))
      · exact h (by simp : i ∈ (({i, j} : Finset (Fin m)) : Set (Fin m))) hi
    refine (hUK _ hij).subset (mem_iInter₂.2 fun k hk ↦ ⟨hxS, ?_⟩)
    rcases Finset.mem_insert.1 hk with rfl | hk
    · exact hxi
    · rwa [Finset.mem_singleton.1 hk]
  · convert hT using 2
    ext x
    simp only [mem_union, mem_iUnion]
    constructor
    · rintro (⟨i, _, h⟩ | ⟨i, _, h⟩) <;> exact ⟨i, h⟩
    · rintro ⟨i, h⟩
      by_cases hi : i ∈ V
      exacts [Or.inl ⟨i, hi, h⟩, Or.inr ⟨i, hi, h⟩]

/-- A splitting of the range into two nonempty open sets gives separations. -/
theorem sep_of_map {L : Type} [TopologicalSpace L] {L₀ L₁ : Set L} (h₀ : IsOpen L₀)
    (h₁ : IsOpen L₁) (hn₀ : L₀.Nonempty) (hn₁ : L₁.Nonempty) (hd : Disjoint L₀ L₁)
    (hu : L₀ ∪ L₁ = univ) {T : Set X → Prop} {S : Set X}
    (h : ∀ F : Set X, IsClosed F → ∀ f : ↥(S ∩ F) → L, Continuous f →
      ∃ U : Set X, IsOpen U ∧ S ∩ F ⊆ U ∧ (∃ g : ↥(S ∩ U) → L, Continuous g ∧
        ∀ (x : X) (hx : x ∈ S ∩ F) (hu : x ∈ S ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧ T (S \ U)) :
    Separates T S := by
  classical
  obtain ⟨p, hp⟩ := hn₀
  obtain ⟨q, hq⟩ := hn₁
  intro A B hA hB hAB
  have hf : Continuous fun x : ↥(S ∩ (A ∪ B)) ↦ if x.val ∈ A then p else q := by
    have h1 : IsClopen {x : ↥(S ∩ (A ∪ B)) | x.val ∈ A} := by
      refine ⟨hA.preimage continuous_subtypeVal, ?_⟩
      convert (hB.preimage (continuous_subtypeVal (p := (· ∈ S ∩ (A ∪ B))))).isOpen_compl using 1
      ext x
      exact ⟨fun h h' ↦ disjoint_left.1 hAB h h', fun h ↦ x.property.2.resolve_right h⟩
    exact Continuous.if (fun x hx ↦ by rw [h1.frontier_eq] at hx; exact hx.elim)
      continuous_const continuous_const
  obtain ⟨U, hU, hSU, ⟨g, hg, hgf⟩, hT⟩ := h (A ∪ B) (hA.union hB) _ hf
  obtain ⟨O, hO, hO'⟩ := isOpen_induced_iff.1 (h₀.preimage hg)
  obtain ⟨Q, hQ, hQ'⟩ := isOpen_induced_iff.1 (h₁.preimage hg)
  have hOg : ∀ x (hx : x ∈ S ∩ U), x ∈ O ↔ g ⟨x, hx⟩ ∈ L₀ := fun x hx ↦ by
    exact (Set.ext_iff.1 hO' ⟨x, hx⟩)
  have hQg : ∀ x (hx : x ∈ S ∩ U), x ∈ Q ↔ g ⟨x, hx⟩ ∈ L₁ := fun x hx ↦ by
    exact (Set.ext_iff.1 hQ' ⟨x, hx⟩)
  refine ⟨O ∩ U, Q ∩ U, hO.inter hU, hQ.inter hU, fun x hx ↦ ?_, fun x hx ↦ ?_, ?_, ?_⟩
  · have hx' : x ∈ S ∩ (A ∪ B) := ⟨hx.1, Or.inl hx.2⟩
    have hxU : x ∈ S ∩ U := ⟨hx.1, hSU hx'⟩
    refine ⟨(hOg x hxU).2 ?_, hxU.2⟩
    rw [hgf x hx' hxU]
    simpa [hx.2] using hp
  · have hx' : x ∈ S ∩ (A ∪ B) := ⟨hx.1, Or.inr hx.2⟩
    have hxU : x ∈ S ∩ U := ⟨hx.1, hSU hx'⟩
    refine ⟨(hQg x hxU).2 ?_, hxU.2⟩
    rw [hgf x hx' hxU]
    simpa [disjoint_right.1 hAB hx.2] using hq
  · refine eq_empty_of_forall_notMem ?_
    rintro x ⟨hxS, ⟨h1, hxU⟩, h2, -⟩
    exact disjoint_left.1 hd ((hOg x ⟨hxS, hxU⟩).1 h1) ((hQg x ⟨hxS, hxU⟩).1 h2)
  · convert hT using 1
    ext x
    refine ⟨fun hx ↦ ⟨hx.1, fun hxU ↦ hx.2 ?_⟩, fun hx ↦ ⟨hx.1, fun h ↦ hx.2 (h.elim And.right
      And.right)⟩⟩
    have : g ⟨x, hx.1, hxU⟩ ∈ L₀ ∪ L₁ := hu ▸ mem_univ _
    exact this.imp (fun h ↦ ⟨(hOg x ⟨hx.1, hxU⟩).2 h, hxU⟩)
      fun h ↦ ⟨(hQg x ⟨hx.1, hxU⟩).2 h, hxU⟩

/-- Separations bound the large inductive dimension. -/
theorem cut_of_sep {R : ℕ → Set X → Prop} (h0 : ∀ S, R 0 S → S = ∅)
    (h : ∀ k S, IsClosed S → R (k + 1) S → Separates (R k) S) :
    ∀ k S, IsClosed S → R k S → Cut k S := by
  intro k
  induction k with
  | zero => exact fun S _ hS ↦ h0 S hS
  | succ k ih =>
    intro S hS hR A B hA hB hAB
    obtain ⟨O, O', hO, hO', hAO, hBO, hd, hT⟩ := h k S hS hR A B hA hB hAB
    refine ⟨S \ O', S \ O, hS.sdiff hO', hS.sdiff hO, fun x hx ↦ ?_,
      disjoint_left.2 fun x hx hxB ↦ hx.2 (hBO ⟨hx.1, hxB⟩),
      disjoint_left.2 fun x hx hxA ↦ hx.2 (hAO ⟨hx.1, hxA⟩),
      (ih _ (hS.sdiff (hO.union hO')) hT).mono ?_⟩
    · by_cases h : x ∈ O'
      · exact Or.inr ⟨hx, fun h' ↦ hd.subset ⟨hx, h', h⟩⟩
      · exact Or.inl ⟨hx, h⟩
    · rintro x ⟨hx, h1, h2⟩
      exact ⟨hx, fun h ↦ h.elim h2.2 h1.2⟩

/-- Separations bound the transfinite large inductive dimension. -/
theorem rank_of_sep {R : Ordinal.{0} → Set X → Prop} (h0 : ∀ S, R 0 S → S = ∅)
    (h : ∀ β S, IsClosed S → 0 < β → R β S → Separates (fun T ↦ ∃ γ < β, R γ T) S) :
    ∀ β S, IsClosed S → R β S → LargeRank.Rank β S := by
  intro β
  induction β using WellFoundedLT.induction with
  | ind β ih =>
    intro S hS hR
    rcases eq_or_ne β 0 with rfl | hβ
    · rw [h0 S hR]
      exact LargeRank.rank_zero_empty
    have hpos := pos_iff_ne_zero.2 hβ
    refine LargeRank.rank_of_step hpos fun F U hF hU hFU ↦ ?_
    obtain ⟨O, O', hO, hO', hAO, hBO, hd, γ, hγ, hT⟩ := h β S hS hpos hR (S ∩ F) (S \ U)
      (hS.inter hF) (hS.sdiff hU) (disjoint_left.2 fun x hx hx' ↦ hx'.2 (hFU hx))
    refine ⟨O ∩ U, hO.inter hU, fun x hx ↦ ⟨hAO ⟨hx.1, hx⟩, hFU hx⟩, inter_subset_right, γ, hγ,
      (ih γ hγ _ (hS.sdiff (hO.union hO')) hT).subset
        (LargeRank.isClosed_boundary hS (hO.inter hU)) ?_⟩
    rintro x ⟨⟨hx, hx'⟩, hn⟩
    have h1 : x ∉ O' := fun h ↦ by
      obtain ⟨y, hy, hyS, hyO, -⟩ := mem_closure_iff.1 hx' O' hO' h
      exact hd.subset ⟨hyS, hyO, hy⟩
    refine ⟨hx, fun h ↦ h.elim (fun h ↦ ?_) h1⟩
    exact h1 (hBO ⟨hx, hx, fun hxU ↦ hn ⟨h, hxU⟩⟩)

end TopologyByExample.OpenProblems.Resolved.Polyhedron
