/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PolyhedronCocycle
import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic

/-!
# Systems of sets and maps to polyhedra

A map of a closed set to a polyhedron extends to a compact Hausdorff space when a map of the whole
space is given whose values lie, on the closed set, in common simplices with the values of the map.
Hence a polyhedron is an absolute extensor for a compact Hausdorff space whenever every system of
closed sets which obeys the complex has a covering by neighbourhoods which obeys the complex.
Conversely, extensions of maps to open sets give extensions of systems with the same complement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open TopologyByExample.OpenProblems.QagtPartQ1 Cocycle

variable {m : ℕ} {K : Set (Finset (Fin m))} {S : Type} [TopologicalSpace S]

/-- Two points of a common simplex are joined by a segment. -/
theorem segment_mem {s : Finset (Fin m)} (hs : s ∈ K) {x y : Fin m → ℝ} (hx : x ∈ face s)
    (hy : y ∈ face s) (t : unitInterval) :
    (1 - (t : ℝ)) • x + (t : ℝ) • y ∈ GeomRealization K :=
  face_subset hs (convex_face s hx hy (sub_nonneg.2 t.property.2) t.property.1 (by ring))

/-- A map which is contiguous to the restriction of a map of the whole space extends. -/
theorem exists_extension_of_contiguous [CompactSpace S] [T2Space S]
    (hK : IsSimplicialComplex m K) {A : Set S} (hA : IsClosed A)
    {f : A → GeomRealization K} (hf : Continuous f) {g : S → GeomRealization K}
    (hg : Continuous g)
    (h : ∀ x : A, ∃ s ∈ K, supp (f x).val ⊆ s ∧ supp (g x.val).val ⊆ s) :
    ∃ G : S → GeomRealization K, Continuous G ∧ ∀ x : A, G x.val = f x := by
  classical
  -- the homotopy on the closed set and the map on the top
  let C : Set (S × unitInterval) := (Prod.fst ⁻¹' A) ∪ Prod.snd ⁻¹' {1}
  have hC₁ : IsClosed (Prod.fst ⁻¹' A : Set (S × unitInterval)) := hA.preimage continuous_fst
  have hC₂ : IsClosed (Prod.snd ⁻¹' {1} : Set (S × unitInterval)) :=
    isClosed_singleton.preimage continuous_snd
  let H : S × unitInterval → Fin m → ℝ := fun p ↦
    if hp : p.1 ∈ A then (1 - (p.2 : ℝ)) • (f ⟨p.1, hp⟩).val + (p.2 : ℝ) • (g p.1).val
    else (g p.1).val
  have hH₁ : ContinuousOn H (Prod.fst ⁻¹' A) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have h1 : Continuous fun p : (Prod.fst ⁻¹' A : Set (S × unitInterval)) ↦
        (1 - (p.val.2 : ℝ)) • (f ⟨p.val.1, p.property⟩).val + (p.val.2 : ℝ) • (g p.val.1).val := by
      have h2 : Continuous fun p : (Prod.fst ⁻¹' A : Set (S × unitInterval)) ↦
          (f ⟨p.val.1, p.property⟩).val := continuous_subtypeVal.comp
        (hf.comp ((continuous_fst.comp continuous_subtypeVal).subtype_mk _))
      have h3 : Continuous fun p : (Prod.fst ⁻¹' A : Set (S × unitInterval)) ↦
          (g p.val.1).val := continuous_subtypeVal.comp (hg.comp (by fun_prop))
      have h4 : Continuous fun p : (Prod.fst ⁻¹' A : Set (S × unitInterval)) ↦ (p.val.2 : ℝ) := by
        fun_prop
      exact ((continuous_const.sub h4).smul h2).add (h4.smul h3)
    convert h1 using 1
    exact funext fun p ↦ dite_eq_left p.property
  have hH₂' : ∀ p : S × unitInterval, p.2 = 1 → H p = (g p.1).val := by
    rintro ⟨x, t⟩ rfl
    by_cases hx : x ∈ A
    · exact (dite_eq_left hx).trans (by simp)
    · exact dite_eq_right hx
  have hH₂ : ContinuousOn H (Prod.snd ⁻¹' {1}) :=
    ((continuous_subtypeVal.comp (hg.comp continuous_fst)).continuousOn).congr
      fun p hp ↦ hH₂' p hp
  have hHm : ∀ p ∈ C, H p ∈ GeomRealization K := by
    rintro ⟨x, t⟩ hp
    by_cases hx : x ∈ A
    · obtain ⟨s, hs, h1, h2⟩ := h ⟨x, hx⟩
      have : H (x, t) = _ := dite_eq_left hx
      rw [this]
      exact segment_mem hs (mem_face_iff.2 h1) (mem_face_iff.2 h2) t
    · have : H (x, t) = _ := dite_eq_right hx
      rw [this]
      exact (g x).property
  obtain ⟨φ, O, hφ, hO, hCO, hφO, hφH⟩ := exists_nhds_extension hK (hC₁.union hC₂)
    (f := fun p ↦ ⟨H p.val, hHm _ p.property⟩)
    ((continuousOn_iff_continuous_domRestrict.1 (hH₁.union_of_isClosed hH₂ hC₁ hC₂)).subtype_mk _)
  obtain ⟨V, W, hV, -, hAV, hW, hVW⟩ := generalized_tube_lemma hA.isCompact
    (isCompact_univ (X := unitInterval)) hO fun p hp ↦ hCO (Or.inl hp.1)
  obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed hA hV.isClosed_compl
    (disjoint_left.2 fun x hx h ↦ h (hAV hx))
  let v : S → unitInterval := fun x ↦ ⟨u x, hu x⟩
  have hv : Continuous v := u.continuous.subtype_mk _
  have hmem : ∀ x, (x, v x) ∈ O := fun x ↦ by
    by_cases hx : x ∈ V
    · exact hVW ⟨hx, hW (mem_univ _)⟩
    · exact hCO (Or.inr (Subtype.ext (hu1 hx)))
  refine ⟨fun x ↦ ⟨φ (x, v x), hφO _ (hmem x)⟩, (hφ.comp (by fun_prop)).subtype_mk _,
    fun x ↦ Subtype.ext ?_⟩
  have hv0 : v x.val = 0 := Subtype.ext (hu0 x.property)
  change φ (x.val, v x.val) = _
  rw [hv0, hφH ⟨(x.val, 0), Or.inl x.property⟩]
  exact (dite_eq_left x.property).trans (by simp)

/-- A map to a polyhedron from a finite open cover. -/
theorem exists_map_of_cover [NormalSpace S] {U : Fin m → Set S} (hU : ∀ i, IsOpen (U i))
    (hc : ⋃ i, U i = univ) (hUK : ∀ s : Finset (Fin m), ∀ x, (∀ i ∈ s, x ∈ U i) → s ∈ K) :
    ∃ g : S → GeomRealization K, Continuous g ∧ ∀ x, ∀ i ∈ supp (g x).val, x ∈ U i := by
  obtain ⟨ρ, hρ⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite isClosed_univ U hU
    (locallyFinite_of_finite _) hc.ge
  have h1 : ∀ x i, ρ i x ≠ 0 → x ∈ U i := fun x i h ↦ hρ i (subset_tsupport _ h)
  refine ⟨fun x ↦ ⟨fun i ↦ ρ i x, fun i ↦ ρ.nonneg i x, ?_, supp fun i ↦ ρ i x,
    hUK _ x fun i hi ↦ h1 x i (mem_supp.1 hi), fun i hi ↦ mem_supp.2 hi⟩, ?_,
    fun x i hi ↦ h1 x i (mem_supp.1 hi)⟩
  · rw [← finsum_eq_sum_of_fintype]
    exact ρ.sum_eq_one (mem_univ x)
  · exact (continuous_pi fun i ↦ (ρ i).continuous).subtype_mk _

/-- The closed sets of a map to a polyhedron. -/
@[expose] def level {A : Set S} (f : A → GeomRealization K) (i : Fin m) : Set S :=
  {x | ∃ h : x ∈ A, 1 / (2 * (m : ℝ)) ≤ (f ⟨x, h⟩).val i}

theorem isClosed_level {A : Set S} (hA : IsClosed A) {f : A → GeomRealization K}
    (hf : Continuous f) (i : Fin m) : IsClosed (level f i) := by
  have h1 : IsClosed {x : A | 1 / (2 * (m : ℝ)) ≤ (f x).val i} := isClosed_le continuous_const
    ((continuous_apply i).comp (continuous_subtypeVal.comp hf))
  convert hA.isClosedEmbedding_subtypeVal.isClosedMap _ h1 using 1
  ext x
  exact ⟨fun ⟨h, h'⟩ ↦ ⟨⟨x, h⟩, h', rfl⟩, fun ⟨y, h', h⟩ ↦ h ▸ ⟨y.property, h'⟩⟩

omit [TopologicalSpace S] in
theorem level_subset_supp (hK : IsSimplicialComplex m K) {A : Set S} {f : A → GeomRealization K}
    {i : Fin m} {x : S} (hx : x ∈ A) (h : x ∈ level f i) : i ∈ supp (f ⟨x, hx⟩).val := by
  obtain ⟨_, h⟩ := h
  have : (0 : ℝ) < m := by exact_mod_cast hK.1
  exact mem_supp.2 ((by positivity : (0 : ℝ) < 1 / (2 * m)).trans_le h).ne'

omit [TopologicalSpace S] in
theorem level_mem (hK : IsSimplicialComplex m K) {A : Set S} {f : A → GeomRealization K}
    {s : Finset (Fin m)} {x : S} (h : ∀ i ∈ s, x ∈ level f i) : s ∈ K := by
  rcases s.eq_empty_or_nonempty with rfl | ⟨i, hi⟩
  · exact hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (by simp)
  · obtain ⟨hx, -⟩ := h i hi
    exact hK.2.2 _ (supp_mem hK (f ⟨x, hx⟩)) _ fun j hj ↦ level_subset_supp hK hx (h j hj)

/-- A map with values in the same simplices whose supports are controlled by the closed sets. -/
theorem exists_truncation (hK : IsSimplicialComplex m K) {A : Set S} {f : A → GeomRealization K}
    (hf : Continuous f) : ∃ f' : A → GeomRealization K, Continuous f' ∧
      ∀ x : A, ∀ i ∈ supp (f' x).val, x.val ∈ level f i := by
  have hm : (0 : ℝ) < m := by exact_mod_cast hK.1
  let e : ℝ := 1 / (2 * m)
  let c : Fin m → A → ℝ := fun i x ↦ max ((f x).val i - e) 0
  have hc : ∀ i, Continuous (c i) := fun i ↦ (((continuous_apply i).comp
    (continuous_subtypeVal.comp hf)).sub continuous_const).max continuous_const
  have hc0 : ∀ i x, 0 ≤ c i x := fun i x ↦ le_max_right _ _
  have hsum : ∀ x, 0 < ∑ i, c i x := fun x ↦ by
    have h1 : ∑ i, ((f x).val i - e) ≤ ∑ i, c i x := Finset.sum_le_sum fun i _ ↦ le_max_left _ _
    rw [Finset.sum_sub_distrib, (f x).property.2.1, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul] at h1
    have h2 : (m : ℝ) * e = 1 / 2 := by simp only [e]; field_simp
    linarith
  have hcl : ∀ i x, c i x ≠ 0 → x.val ∈ level f i := fun i x h ↦ by
    refine ⟨x.property, ?_⟩
    by_contra h'
    refine h (max_eq_right ?_)
    exact (sub_neg.2 (not_le.1 h')).le
  have hdiv : ∀ x i, c i x / ∑ j, c j x ≠ 0 → c i x ≠ 0 := fun x i h h' ↦ h (by rw [h', zero_div])
  refine ⟨fun x ↦ ⟨fun i ↦ c i x / ∑ j, c j x, fun i ↦ div_nonneg (hc0 i x) (hsum x).le, ?_,
    supp (f x).val, supp_mem hK _, fun i hi ↦ level_subset_supp hK x.property
      (hcl i x (hdiv x i hi))⟩, ?_, fun x i hi ↦ hcl i x (hdiv x i (mem_supp.1 hi))⟩
  · rw [← Finset.sum_div, div_self (hsum x).ne']
  · exact (continuous_pi fun i ↦ (hc i).div (continuous_finsetSum _ fun j _ ↦ hc j)
      fun x ↦ (hsum x).ne').subtype_mk _

/-- A polyhedron is an absolute extensor when the systems of closed sets have open coverings. -/
theorem isAbsExtensor_of_systems [CompactSpace S] [T2Space S] (hK : IsSimplicialComplex m K)
    (h : ∀ F : Fin m → Set S, (∀ i, IsClosed (F i)) →
      (∀ s : Finset (Fin m), ∀ x, (∀ i ∈ s, x ∈ F i) → s ∈ K) →
      ∃ U : Fin m → Set S, (∀ i, IsOpen (U i) ∧ F i ⊆ U i) ∧
        (∀ s : Finset (Fin m), ∀ x, (∀ i ∈ s, x ∈ U i) → s ∈ K) ∧ ⋃ i, U i = univ) :
    IsAbsExtensor S (GeomRealization K) := by
  classical
  intro A hA f hf
  obtain ⟨f', hf', hff'⟩ := exists_truncation hK hf
  obtain ⟨U, hU, hUK, hUc⟩ := h (level f) (isClosed_level hA hf) fun s x hx ↦ level_mem hK hx
  obtain ⟨g, hg, hgU⟩ := exists_map_of_cover (fun i ↦ (hU i).1) hUc hUK
  obtain ⟨G, hG, hGf⟩ := exists_extension_of_contiguous hK hA hf' hg fun x ↦
    ⟨Finset.univ.filter fun i ↦ x.val ∈ U i, hUK _ x.val fun i hi ↦ (Finset.mem_filter.1 hi).2,
      fun i hi ↦ Finset.mem_filter.2 ⟨Finset.mem_univ _, (hU i).2 (hff' x i hi)⟩,
      fun i hi ↦ Finset.mem_filter.2 ⟨Finset.mem_univ _, hgU _ i hi⟩⟩
  exact exists_extension_of_contiguous hK hA hf hG fun x ↦
    ⟨supp (f x).val, supp_mem hK _, Finset.Subset.rfl, fun i hi ↦ by
      rw [hGf] at hi
      exact level_subset_supp hK x.property (hff' x i hi)⟩

/-- Extensions of maps to open sets give extensions of systems with the same complement. -/
theorem system_step_of_map [NormalSpace S] (hK : IsSimplicialComplex m K) {R : Set S}
    (hR : IsClosed R) {T : Set S → Prop}
    (h : ∀ F : Set S, IsClosed F → ∀ f : ↥(R ∩ F) → GeomRealization K, Continuous f →
      ∃ U : Set S, IsOpen U ∧ R ∩ F ⊆ U ∧ (∃ g : ↥(R ∩ U) → GeomRealization K, Continuous g ∧
        ∀ (x : S) (hx : x ∈ R ∩ F) (hu : x ∈ R ∩ U), g ⟨x, hu⟩ = f ⟨x, hx⟩) ∧ T (R \ U))
    (F : Fin m → Set S) (hF : ∀ i, IsClosed (F i)) (hFK : ∀ s ∉ K, ⋂ i ∈ s, R ∩ F i = ∅) :
    ∃ U : Fin m → Set S, (∀ i, IsOpen (U i) ∧ R ∩ F i ⊆ U i) ∧
      (∀ s ∉ K, ⋂ i ∈ s, R ∩ U i = ∅) ∧ T (R \ ⋃ i, U i) := by
  classical
  obtain ⟨μ, hμ, hμ0, hμ1, hμK⟩ := exists_system_functions (K := K)
    (fun i ↦ hR.inter (hF i)) hFK
  have hpos : ∀ x : ↥(R ∩ ⋃ i, F i), 0 < ∑ i, μ i x.val := fun x ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 x.property.2
    have h1 := Finset.single_le_sum (fun j _ ↦ hμ0 j x.val) (Finset.mem_univ i)
    rw [hμ1 i x.val ⟨x.property.1, hi⟩] at h1
    exact one_pos.trans_le h1
  let f : ↥(R ∩ ⋃ i, F i) → GeomRealization K := fun x ↦
    ⟨fun i ↦ μ i x.val / ∑ j, μ j x.val, fun i ↦ div_nonneg (hμ0 i _) (hpos x).le, by
      rw [← Finset.sum_div, div_self (hpos x).ne'], supp fun i ↦ μ i x.val, by
      by_contra hs
      obtain ⟨i, hi, h0⟩ := hμK _ hs x.val
      exact mem_supp.1 hi h0, fun i hi ↦ mem_supp.2 fun h0 ↦ hi (by simp [h0])⟩
  have hf : Continuous f := (continuous_pi fun i ↦ ((hμ i).comp continuous_subtypeVal).div
    (continuous_finsetSum _ fun j _ ↦ (hμ j).comp continuous_subtypeVal)
    fun x ↦ (hpos x).ne').subtype_mk _
  obtain ⟨U, hU, hFU, ⟨g, hg, hgf⟩, hT⟩ := h _ (isClosed_iUnion_of_finite hF) f hf
  choose O hO hOg using fun i ↦ isOpen_induced_iff.1 (isOpen_lt continuous_const
    ((continuous_apply i).comp (continuous_subtypeVal.comp hg)) : IsOpen {x | 0 < (g x).val i})
  have hOg' : ∀ i (x : ↥(R ∩ U)), x.val ∈ O i ↔ 0 < (g x).val i := fun i x ↦
    Set.ext_iff.1 (hOg i) x
  refine ⟨fun i ↦ O i ∩ U, fun i ↦ ⟨(hO i).inter hU, fun x hx ↦ ?_⟩, fun s hs ↦ ?_, ?_⟩
  · have hx1 : x ∈ R ∩ ⋃ i, F i := ⟨hx.1, mem_iUnion.2 ⟨i, hx.2⟩⟩
    have hx2 : x ∈ R ∩ U := ⟨hx.1, hFU hx1⟩
    refine ⟨(hOg' i ⟨x, hx2⟩).2 ?_, hx2.2⟩
    rw [hgf x hx1 hx2]
    refine div_pos ?_ (hpos ⟨x, hx1⟩)
    rw [hμ1 i x hx]
    exact one_pos
  · refine eq_empty_of_forall_notMem fun x hx ↦ hs ?_
    rcases s.eq_empty_or_nonempty with rfl | ⟨i₀, hi₀⟩
    · exact hK.2.2 _ (hK.2.1 ⟨0, hK.1⟩) _ (by simp)
    have h1 := fun i hi ↦ mem_iInter₂.1 hx i hi
    have hx2 : x ∈ R ∩ U := ⟨(h1 i₀ hi₀).1, (h1 i₀ hi₀).2.2⟩
    exact hK.2.2 _ (supp_mem hK (g ⟨x, hx2⟩)) _ fun i hi ↦
      mem_supp.2 ((hOg' i ⟨x, hx2⟩).1 (h1 i hi).2.1).ne'
  · convert hT using 1
    ext x
    refine and_congr_right fun hxR ↦ not_congr ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
    · obtain ⟨i, hi⟩ := mem_iUnion.1 hx
      exact hi.2
    · obtain ⟨i, hi⟩ := supp_nonempty (g ⟨x, hxR, hx⟩)
      refine mem_iUnion.2 ⟨i, (hOg' i ⟨x, hxR, hx⟩).2 ?_, hx⟩
      exact ((g ⟨x, hxR, hx⟩).property.1 i).lt_of_ne (mem_supp.1 hi).symm

end TopologyByExample.OpenProblems.Resolved.Polyhedron
