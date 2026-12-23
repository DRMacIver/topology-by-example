/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Metacompactness

/-!
# Regularity of countably paracompact metacompact Hausdorff spaces

A countably paracompact metacompact Hausdorff space is regular if its cardinality is below every
measurable cardinal, and also if it has countable tightness.

Fix a point `x`. The closed sets that can be separated from `x` by open sets are closed under
countable unions, and a decreasing sequence of closed sets with empty intersection reaches one of
them. If a closed set is the union of a discrete family of such sets, but is not separated from `x`
itself, these two facts give a free countably complete ultrafilter on the index set. This is
impossible for small spaces. In a countably tight space the ultrafilter glues separating open sets
of initial parts of the family to a separating open set of the whole. A point-finite open cover
reduces an arbitrary closed set to countably many discrete families.

## Main statements

* `TopologyByExample.regularSpace_of_metacompactSpace_of_belowMeasurable`: small spaces.
* `TopologyByExample.regularSpace_of_metacompactSpace_of_countablyTightSpace`: countably tight
  spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace MetacompactRegularity

/-- The set `E` has an open superset whose closure misses `x`. -/
private def Sep (x : X) (E : Set X) : Prop := ∃ O, IsOpen O ∧ E ⊆ O ∧ x ∉ closure O

private theorem Sep.mono {x : X} {E F : Set X} (h : Sep x F) (hEF : E ⊆ F) : Sep x E :=
  let ⟨O, hO, hF, hx⟩ := h
  ⟨O, hO, hEF.trans hF, hx⟩

private theorem Sep.union {x : X} {E F : Set X} (hE : Sep x E) (hF : Sep x F) :
    Sep x (E ∪ F) := by
  obtain ⟨O, hO, hEO, hxO⟩ := hE
  obtain ⟨P, hP, hFP, hxP⟩ := hF
  exact ⟨O ∪ P, hO.union hP, union_subset_union hEO hFP, by simp [closure_union, hxO, hxP]⟩

private theorem sep_empty (x : X) : Sep x ∅ := ⟨∅, isOpen_empty, subset_rfl, by simp⟩

/-- A closed set covered by countably many separated sets is separated. -/
private theorem sep_of_subset_iUnion [CountablyParacompactSpace X] {ι : Type*} [Countable ι]
    {x : X} {E : Set X} (hE : IsClosed E) {F : ι → Set X} (hF : ∀ i, Sep x (F i))
    (hEF : E ⊆ ⋃ i, F i) : Sep x E := by
  choose O hO hFO hxO using hF
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (insert Eᶜ (range O)) ((countable_range O).insert _)
    (by rintro _ (rfl | ⟨i, rfl⟩); exacts [hE.isOpen_compl, hO i])
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y ∈ E
      · obtain ⟨i, hi⟩ := mem_iUnion.1 (hEF hy)
        exact ⟨O i, mem_insert_of_mem _ (mem_range_self i), hFO i hi⟩
      · exact ⟨Eᶜ, mem_insert _ _, hy⟩)
  let W : V → Set X := fun v ↦ {z | z ∈ (v : Set X) ∧ ¬ (v : Set X) ⊆ Eᶜ}
  have hWv (v : V) : W v ⊆ v := fun z hz ↦ hz.1
  refine ⟨⋃ v, W v, isOpen_iUnion fun v ↦ ?_, fun y hy ↦ ?_, ?_⟩
  · by_cases hv : (v : Set X) ⊆ Eᶜ
    · simp [W, hv]
    · simpa [W, hv] using hVo v v.property
  · obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hV ▸ mem_univ y)
    exact mem_iUnion.2 ⟨⟨v, hv⟩, hyv, fun h ↦ h hyv hy⟩
  · rw [(hVf.subset hWv).closure_iUnion]
    intro hx
    obtain ⟨v, hv⟩ := mem_iUnion.1 hx
    obtain ⟨z, -, hvE⟩ := closure_nonempty_iff.1 ⟨x, hv⟩
    obtain ⟨_, rfl | ⟨i, rfl⟩, hvu⟩ := hVU v v.property
    · exact hvE hvu
    · exact hxO i (closure_mono ((hWv v).trans hvu) hv)

/-- A decreasing sequence of closed sets with empty intersection has a separated term. -/
private theorem exists_sep_of_iInter_eq_empty [CountablyParacompactSpace X] (x : X)
    {E : ℕ → Set X} (hE : ∀ n, IsClosed (E n)) (ha : Antitone E) (h0 : ⋂ n, E n = ∅) :
    ∃ n, Sep x (E n) := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range fun n ↦ (E n)ᶜ) (countable_range _)
    (by rintro _ ⟨n, rfl⟩; exact (hE n).isOpen_compl)
    (by rw [sUnion_range, ← compl_iInter, h0, compl_empty])
  obtain ⟨N, hN, hNf⟩ := hVf x
  have hk (v : V) : ∃ n, (v : Set X) ⊆ (E n)ᶜ := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVU v v.property
    exact ⟨n, hn⟩
  choose k hk using hk
  obtain ⟨n, hn⟩ := (hNf.image k).bddAbove
  refine ⟨n, ⋃₀ {v ∈ V | ¬ v ⊆ (E n)ᶜ}, isOpen_sUnion fun v hv ↦ hVo v hv.1, fun y hy ↦ ?_, ?_⟩
  · obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hV ▸ mem_univ y)
    exact ⟨v, ⟨hv, fun h ↦ h hyv hy⟩, hyv⟩
  · intro hx
    obtain ⟨z, hzN, v, ⟨hv, hvE⟩, hzv⟩ := mem_closure_iff_nhds.1 hx N hN
    exact hvE ((hk ⟨v, hv⟩).trans (compl_subset_compl.2
      (ha (hn ⟨⟨v, hv⟩, ⟨z, hzv, hzN⟩, rfl⟩))))

section Discrete

variable [CountablyParacompactSpace X] {x : X} {G : Set X} {q : X → X}

/-- The indices of a discrete family with no separated union carry a countably complete
ultrafilter that contains the complement of every set of indices with a separated union. -/
private theorem exists_ultrafilter (hG : ∀ A : Set X, IsClosed (G ∩ q ⁻¹' A)) {A : Set X}
    (hA : ¬ Sep x (G ∩ q ⁻¹' A)) :
    ∃ u : Ultrafilter X, CountableInterFilter (u : Filter X) ∧ A ∈ u ∧
      ∀ C, Sep x (G ∩ q ⁻¹' C) → Cᶜ ∈ u := by
  -- Some set of indices cannot be split into two sets with nonseparated unions.
  obtain ⟨B, hBA, hB, hat⟩ : ∃ B ⊆ A, ¬ Sep x (G ∩ q ⁻¹' B) ∧
      ∀ C ⊆ B, Sep x (G ∩ q ⁻¹' C) ∨ Sep x (G ∩ q ⁻¹' (B \ C)) := by
    by_contra! h
    choose! c hcB hc hc' using h
    let S : ℕ → {B : Set X // B ⊆ A ∧ ¬ Sep x (G ∩ q ⁻¹' B)} := fun n ↦
      n.rec ⟨A, subset_rfl, hA⟩ fun _ B ↦
        ⟨B.val \ c B.val, sdiff_subset.trans B.property.1, hc' B.val B.property.1 B.property.2⟩
    have hS (n : ℕ) : (S (n + 1)).val = (S n).val \ c (S n).val := rfl
    have hSa : Antitone fun n ↦ (S n).val :=
      antitone_nat_of_succ_le fun n ↦ (hS n).trans_subset sdiff_subset
    obtain ⟨n, hn⟩ := exists_sep_of_iInter_eq_empty x
      (E := fun n ↦ G ∩ q ⁻¹' ⋃ m ≥ n, c (S m).val) (fun n ↦ hG _)
      (fun m n hmn ↦ inter_subset_inter_right _ (preimage_mono
        (iUnion₂_subset fun k hk ↦ subset_iUnion₂_of_subset k (hmn.trans hk) subset_rfl)))
      (by
        refine eq_empty_of_forall_notMem fun y hy ↦ ?_
        rw [mem_iInter] at hy
        obtain ⟨m, -, hm⟩ := mem_iUnion₂.1 (hy 0).2
        obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.1 (hy (m + 1)).2
        have hy' : q y ∈ (S m).val \ c (S m).val :=
          hSa hn (hcB _ (S n).property.1 (S n).property.2 hn')
        exact hy'.2 hm)
    exact hc _ (S n).property.1 (S n).property.2 (hn.mono (inter_subset_inter_right _ (preimage_mono
      (subset_iUnion₂_of_subset n le_rfl subset_rfl))))
  have hU {ι : Type} [Countable ι] {s : ι → Set X} (hs : ∀ i, Sep x (G ∩ q ⁻¹' (B \ s i))) :
      Sep x (G ∩ q ⁻¹' (B \ ⋂ i, s i)) := by
    refine sep_of_subset_iUnion (hG _) hs ?_
    rw [sdiff_iInter, preimage_iUnion, inter_iUnion]
  let f : Filter X :=
    { sets := {s | Sep x (G ∩ q ⁻¹' (B \ s))}
      univ_sets := by simpa using sep_empty x
      sets_of_superset := fun {s t} hs hst ↦
        Sep.mono hs (inter_subset_inter_right _ (preimage_mono (sdiff_subset_sdiff_right hst)))
      inter_sets := fun {s t} hs ht ↦ by
        have := Sep.union hs ht
        rwa [← inter_union_distrib_left, ← preimage_union, ← sdiff_inter] at this }
  have hf (s : Set X) : s ∈ f ↔ Sep x (G ∩ q ⁻¹' (B \ s)) := Iff.rfl
  let u : Ultrafilter X := Ultrafilter.ofComplNotMemIff f fun s ↦ by
    rw [hf, hf, Set.sdiff_compl]
    refine ⟨fun h ↦ ?_, fun h h' ↦ hB ?_⟩
    · have := (hat (B ∩ s) inter_subset_left).resolve_left h
      rwa [sdiff_self_inter] at this
    · have := Sep.union h' h
      rwa [← inter_union_distrib_left, ← preimage_union, inter_union_sdiff] at this
  have hu (s : Set X) : s ∈ u ↔ Sep x (G ∩ q ⁻¹' (B \ s)) := Iff.rfl
  refine ⟨u, ⟨fun S hS hSu ↦ ?_⟩, ?_, fun C hC ↦ ?_⟩
  · rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    · obtain ⟨s, rfl⟩ := hS.exists_eq_range hne
      rw [sInter_range]
      exact hU fun n ↦ hSu _ (mem_range_self n)
  · rw [hu, sdiff_eq_empty.2 hBA]
    simpa using sep_empty x
  · rw [hu, Set.sdiff_compl]
    exact hC.mono (inter_subset_inter_right _ (preimage_mono inter_subset_right))

/-- The union of a discrete family of separated sets is separated. -/
private theorem sep_of_discrete (h : BelowMeasurable X ∨ CountablyTightSpace X)
    (hG : ∀ A : Set X, IsClosed (G ∩ q ⁻¹' A)) (hq : ∀ i, Sep x (G ∩ q ⁻¹' {i})) : Sep x G := by
  by_contra hx
  obtain ⟨_, _⟩ := exists_wellFoundedLT X
  -- A set of indices with nonseparated union whose proper initial segments are separated.
  obtain ⟨A, hA, hAi⟩ : ∃ A : Set X, ¬ Sep x (G ∩ q ⁻¹' A) ∧
      ∀ i ∈ A, Sep x (G ∩ q ⁻¹' Iio i) := by
    by_cases hj : ∃ j, ¬ Sep x (G ∩ q ⁻¹' Iio j)
    · obtain ⟨j, hj, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := X))
        {j | ¬ Sep x (G ∩ q ⁻¹' Iio j)} hj
      exact ⟨Iio j, hj, fun i hi ↦ by_contra fun h ↦ hmin i h hi⟩
    · push Not at hj
      exact ⟨univ, by simpa using hx, fun i _ ↦ hj i⟩
  obtain ⟨u, hu, hAu, huC⟩ := exists_ultrafilter hG hA
  rcases h with h | h
  · obtain ⟨i, hi⟩ := h.out u hu
    obtain ⟨j, hj, hj'⟩ := u.nonempty_of_mem (inter_mem hi (huC _ (hq i)))
    exact hj' hj
  · choose! O hO hEO hxO using hAi
    let P : Set X := {z | ∀ᶠ a in (u : Filter X), z ∈ O a}
    have hP {z : X} (hz : z ∈ closure Pᶜ) : z ∉ P := fun hzP ↦ by
      obtain ⟨C, hCP, hC, hzC⟩ := h.out _ _ hz
      have hCu : ∀ᶠ a in (u : Filter X), ∀ c ∈ C, c ∉ O a :=
        (eventually_countable_ball hC).2 fun c hc ↦ Ultrafilter.eventually_not.2 (hCP hc)
      obtain ⟨a, haA, haz, haC⟩ := (Filter.Eventually.and hAu (hzP.and hCu)).exists
      obtain ⟨c, hca, hc⟩ := mem_closure_iff.1 hzC _ (hO a haA) haz
      exact haC c hc hca
    refine hA ⟨P, ?_, ?_, fun hxP ↦ ?_⟩
    · rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
      exact fun z hz ↦ hP hz
    · rintro z ⟨hzG, hzA⟩
      have h1 : (Iio (q z) ∪ {q z})ᶜ ∈ u := huC _ (by
        rw [preimage_union, inter_union_distrib_left]
        exact Sep.union ⟨O (q z), hO _ hzA, hEO _ hzA, hxO _ hzA⟩ (hq (q z)))
      filter_upwards [h1, hAu] with a ha haA
      refine hEO a haA ⟨hzG, ?_⟩
      simp only [mem_compl_iff, mem_union, mem_Iio, mem_singleton_iff, not_or, not_lt] at ha
      exact lt_of_le_of_ne ha.1 (Ne.symm ha.2)
    · obtain ⟨C, hCP, hC, hxC⟩ := h.out _ _ hxP
      have hCu : ∀ᶠ a in (u : Filter X), ∀ c ∈ C, c ∈ O a :=
        (eventually_countable_ball hC).2 fun c hc ↦ hCP hc
      obtain ⟨a, haA, haC⟩ := (Filter.Eventually.and hAu hCu).exists
      exact hxO a haA (closure_mono haC hxC)

end Discrete

/-- Regularity from a point-finite open cover by separated sets. -/
private theorem regularSpace [T2Space X] [CountablyParacompactSpace X] [MetacompactSpace X]
    (h : BelowMeasurable X ∨ CountablyTightSpace X) : RegularSpace X := by
  refine ⟨fun {F x} hF hx ↦ ?_⟩
  suffices hs : Sep x F by
    obtain ⟨O, hO, hFO, hxO⟩ := hs
    exact disjoint_of_disjoint_of_mem disjoint_compl_right (hO.mem_nhdsSet.2 hFO)
      (mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hxO)
        (compl_subset_compl.2 subset_closure))
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    (insert Fᶜ {O : Set X | IsOpen O ∧ x ∉ closure O})
    (by rintro _ (rfl | hO); exacts [hF.isOpen_compl, hO.1])
    (by
      refine eq_univ_of_forall fun y ↦ ?_
      by_cases hy : y ∈ F
      · obtain ⟨O, P, hO, hP, hyO, hxP, hOP⟩ := t2_separation (ne_of_mem_of_not_mem hy hx)
        exact ⟨O, .inr ⟨hO, fun hxO ↦ (hOP.closure_left hP).le_bot ⟨hxO, hxP⟩⟩, hyO⟩
      · exact ⟨Fᶜ, mem_insert _ _, hy⟩)
  -- The members of the cover that contain `y`.
  let m : X → Set (Set X) := fun y ↦ {v ∈ V | y ∈ v}
  have hm (y : X) : (m y).Finite := by
    refine ((hVf y).image Subtype.val).subset ?_
    rintro v ⟨hv, hyv⟩
    exact ⟨⟨v, hv⟩, hyv, rfl⟩
  have hmo (y : X) : ∀ᶠ z in 𝓝 y, m y ⊆ m z := by
    filter_upwards [(biInter_mem (hm y)).2 fun v hv ↦ (hVo v hv.1).mem_nhds hv.2] with z hz v hv
    exact ⟨hv.1, mem_iInter₂.1 hz v hv⟩
  have hpos {y : X} (hy : y ∈ F) : ∃ v ∈ m y, x ∉ closure v := by
    obtain ⟨v, hv, hyv⟩ := mem_sUnion.1 (hV ▸ mem_univ y)
    obtain ⟨_, rfl | hO, hvO⟩ := hVU v hv
    · exact absurd hy (hvO hyv)
    · exact ⟨v, ⟨hv, hyv⟩, fun hxv ↦ hO.2 (closure_mono hvO hxv)⟩
  have hFc (n : ℕ) : IsClosed {y ∈ F | (m y).ncard ≤ n} := by
    refine hF.inter (s₂ := {y | (m y).ncard ≤ n})
      (isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_))
    filter_upwards [hmo y] with z hz
    simp only [mem_compl_iff, mem_ofPred_eq, not_le] at hy ⊢
    exact hy.trans_le (ncard_le_ncard hz (hm z))
  have hsep (n : ℕ) : Sep x {y ∈ F | (m y).ncard ≤ n} := by
    induction n with
    | zero =>
      refine (sep_empty x).mono fun y hy ↦ ?_
      obtain ⟨v, hv, -⟩ := hpos hy.1
      have := (ncard_eq_zero (hm y)).1 (Nat.le_zero.1 hy.2)
      exact (this ▸ hv : v ∈ (∅ : Set (Set X)))
    | succ n ih =>
      obtain ⟨O, hO, hFO, hxO⟩ := ih
      set G : Set X := {y ∈ F | (m y).ncard ≤ n + 1} \ O with hGdef
      have hGc : IsClosed G := (hFc (n + 1)).sdiff hO
      have hGn {y : X} (hy : y ∈ G) : (m y).ncard = n + 1 :=
        le_antisymm hy.1.2 (Nat.lt_of_not_le fun hn ↦ hy.2 (hFO ⟨hy.1.1, hn⟩))
      have hGm {y z : X} (hy : y ∈ G) (hz : z ∈ G) (hyz : m y ⊆ m z) : m y = m z :=
        eq_of_subset_of_ncard_le hyz ((hGn hz).trans (hGn hy).symm).le (hm z)
      -- A representative of the set of points in the same members of the cover.
      have : Nonempty X := ⟨x⟩
      let q : X → X := fun y ↦ Function.invFun m (m y)
      have hq (y : X) : m (q y) = m y := Function.invFun_eq (f := m) ⟨y, rfl⟩
      have hGs : Sep x G := by
        refine sep_of_discrete (q := q) h (fun A ↦ ?_) fun i ↦ ?_
        · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun y hy ↦ ?_)
          by_cases hyG : y ∈ G
          · filter_upwards [hmo y] with z hz hzA
            have hyA : q y ∉ A := fun h ↦ hy ⟨hyG, h⟩
            refine hyA ?_
            change Function.invFun m (m y) ∈ A
            rw [hGm hyG hzA.1 hz]
            exact hzA.2
          · exact mem_of_superset (hGc.isOpen_compl.mem_nhds hyG) fun z hz hzA ↦ hz hzA.1
        · rcases (G ∩ q ⁻¹' {i}).eq_empty_or_nonempty with h0 | ⟨y, hyG, hy⟩
          · exact h0 ▸ sep_empty x
          · obtain ⟨v, hv, hxv⟩ := hpos hyG.1.1
            refine ⟨v, hVo v hv.1, fun z hz ↦ ?_, hxv⟩
            have : m z = m y := by
              rw [← hq z, ← hq y, show q z = i from hz.2, show q y = i from hy]
            exact (this ▸ hv : v ∈ m z).2
      refine (Sep.union ⟨O, hO, subset_rfl, hxO⟩ hGs).mono fun y hy ↦ ?_
      by_cases hyO : y ∈ O
      · exact .inl hyO
      · exact .inr ⟨hy, hyO⟩
  exact sep_of_subset_iUnion hF hsep fun y hy ↦ mem_iUnion.2 ⟨(m y).ncard, hy, le_rfl⟩

end MetacompactRegularity

/-- A countably paracompact metacompact Hausdorff space of cardinality below every measurable
cardinal is regular. -/
theorem regularSpace_of_metacompactSpace_of_belowMeasurable [T2Space X]
    [CountablyParacompactSpace X] [MetacompactSpace X] [h : BelowMeasurable X] :
    RegularSpace X :=
  MetacompactRegularity.regularSpace (.inl h)

/-- A countably tight countably paracompact metacompact Hausdorff space is regular. -/
theorem regularSpace_of_metacompactSpace_of_countablyTightSpace [T2Space X]
    [CountablyParacompactSpace X] [MetacompactSpace X] [h : CountablyTightSpace X] :
    RegularSpace X :=
  MetacompactRegularity.regularSpace (.inr h)

end TopologyByExample
