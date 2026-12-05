import Engelking.Glossary.Ch7
import Engelking.Ch4.S4_3.I4_3_31
import Engelking.Ch7.S7_3.I7_3_App_thm1
import Engelking.Ch7.S7_3.I7_3_App_thm3
import Engelking.Ch7.S7_3.I7_3_App_sperner
open Set Topology
namespace Engelking

/-- A face of a simplex is contained in it. -/
private lemma thm4_face_subset {n : ℕ} {F R : Set (Fin n → ℝ)} (h : IsFaceOf F R) : F ⊆ R := by
  obtain ⟨m, a, _, hR, k, e, _, hF⟩ := h
  rw [hF, hR, simplexSpan_eq_convexHull, simplexSpan_eq_convexHull]
  apply convexHull_mono
  rintro _ ⟨i, rfl⟩
  exact ⟨e i, rfl⟩

/-- A vertex of a simplex lies in it. -/
private lemma thm4_vertex_mem {n : ℕ} {v : Fin n → ℝ} {T : Set (Fin n → ℝ)} (h : IsVertexOf v T) :
    v ∈ T :=
  thm4_face_subset h (mem_singleton v)

/-- The barycentre of a simplex lies in it. -/
private lemma thm4_barycenter_mem {n : ℕ} {F : Set (Fin n → ℝ)} {p : Fin n → ℝ}
    (h : IsBarycenterOfSimplex F p) : p ∈ F := by
  obtain ⟨m, a, _, hF, hp⟩ := h
  rw [hF, hp, mem_simplexSpan_iff_exists_barycentricCoordsOf]
  refine ⟨fun _ => ((m : ℝ) + 1)⁻¹, ?_⟩
  unfold IsBarycentricCoordsOf
  refine ⟨?_, fun j => inv_nonneg.2 (by positivity), rfl⟩
  simp [Finset.sum_const, Finset.card_univ]
  field_simp

/-- Every member of the `l`-th barycentric subdivision of a convex set lies in that set. -/
private lemma thm4_bary_subset {n : ℕ} {S : Set (Fin n → ℝ)} (hS : Convex ℝ S) :
    ∀ l : ℕ, ∀ T ∈ barycentricIterate S l, T ⊆ S := by
  intro l
  induction l with
  | zero =>
    intro T hT
    simp only [barycentricIterate, mem_singleton_iff] at hT
    rw [hT]
  | succ l ih =>
    intro T hT
    simp only [barycentricIterate, mem_ofPred_eq] at hT
    obtain ⟨R, hR, k, F, b, hF, _, hb, hTb⟩ := hT
    have hRS : R ⊆ S := ih R hR
    have hbS : ∀ i, b i ∈ S := fun i =>
      hRS (thm4_face_subset (hF i) (thm4_barycenter_mem (hb i)))
    rw [hTb, simplexSpan_eq_convexHull]
    exact convexHull_min (range_subset_iff.2 hbS) hS

/-- Euclidean distance is continuous on pairs of points. -/
private lemma thm4_continuous_euclideanDist {n : ℕ} :
    Continuous (fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) := by
  unfold euclideanDist
  fun_prop

/-- On a compact set, the Euclidean distances of pairs of points of any subset are bounded. -/
private lemma thm4_dist_bdd {n : ℕ} {S A : Set (Fin n → ℝ)} (hS : IsCompact S) (hA : A ⊆ S) :
    BddAbove ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) '' (A ×ˢ A)) := by
  refine BddAbove.mono (image_mono (prod_mono hA hA)) ?_
  exact (hS.prod hS).bddAbove_image thm4_continuous_euclideanDist.continuousOn

/-- The diameter of a subset of a compact set is bounded uniformly. -/
private lemma thm4_diam_le {n : ℕ} {S A : Set (Fin n → ℝ)} (hS : IsCompact S) (hA : A ⊆ S) :
    diamWith euclideanDist A ≤
      max (sSup ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) '' (S ×ˢ S))) 0 := by
  unfold diamWith
  refine Real.sSup_le ?_ (le_max_right _ _)
  rintro _ ⟨p, hp, rfl⟩
  exact le_max_of_le_left
    (le_csSup (thm4_dist_bdd hS subset_rfl) ⟨p, prod_mono hA hA hp, rfl⟩)

/-- The Euclidean space model of `ℝⁿ`, used so that balls are Euclidean balls. -/
private abbrev thm4_toL {n : ℕ} : (Fin n → ℝ) → EuclideanSpace ℝ (Fin n) := WithLp.toLp 2

private lemma thm4_dist_toL {n : ℕ} (x y : Fin n → ℝ) :
    dist (thm4_toL x) (thm4_toL y) = euclideanDist x y := by
  rw [EuclideanSpace.dist_eq, euclideanDist]
  congr 1
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Real.dist_eq, sq_abs]

/-- Summing over the image of an injective enumeration equals summing over all indices, provided the
function vanishes off the range. -/
private lemma thm4_sum_range {M : Type*} [AddCommMonoid M] {m k : ℕ} (e : Fin (k + 1) → Fin (m + 1))
    (he : Function.Injective e) (f : Fin (m + 1) → M) (hf : ∀ j, j ∉ Set.range e → f j = 0) :
    ∑ i, f (e i) = ∑ j, f j := by
  have h1 : ∑ i, f (e i) = ∑ j ∈ Finset.univ.image e, f j :=
    (Finset.sum_image (fun x _ y _ h => he h)).symm
  rw [h1]
  apply Finset.sum_subset (Finset.subset_univ _)
  intro j _ hj
  exact hf j (fun ⟨i, hi⟩ => hj (Finset.mem_image.2 ⟨i, Finset.mem_univ _, hi⟩))

/-- A point with barycentric coordinates supported on the range of an injective index map lies in the
face spanned by those vertices. -/
private lemma thm4_mem_comp_of_supp {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    {e : Fin (k + 1) → Fin (m + 1)} (he : Function.Injective e) {x : Fin n → ℝ} {t : Fin (m + 1) → ℝ}
    (ht : IsBarycentricCoordsOf a x t) (hsupp : ∀ j, j ∉ Set.range e → t j = 0) :
    x ∈ simplexSpan (a ∘ e) := by
  rw [simplexSpan, Set.mem_ofPred_eq]
  refine ⟨fun i => t (e i), ?_, fun i => ht.2.1 _, ?_⟩
  · exact (thm4_sum_range e he t hsupp).trans ht.1
  · rw [ht.2.2]
    exact (thm4_sum_range e he (fun j => t j • a j) (fun j hj => by simp [hsupp j hj])).symm

/-- Conversely, if `x` lies in the face spanned by `a ∘ e`, its barycentric coordinates with respect to `a`
vanish off the range of `e`. -/
private lemma thm4_supp_of_mem_comp {n m k : ℕ} (a : Fin (m + 1) → (Fin n → ℝ)) (ha : IsLinIndepPoints a)
    {e : Fin (k + 1) → Fin (m + 1)} {x : Fin n → ℝ} {t : Fin (m + 1) → ℝ}
    (ht : IsBarycentricCoordsOf a x t) (hx : x ∈ simplexSpan (a ∘ e)) :
    ∀ j, j ∉ Set.range e → t j = 0 := by
  obtain ⟨s, hs1, hs0, hxs⟩ := hx
  obtain ⟨u, hu⟩ : ∃ u : Fin (m + 1) → ℝ, u = fun j => ∑ i, if e i = j then s i else 0 := ⟨_, rfl⟩
  have hu_sum : ∑ j, u j = 1 := by
    simp only [hu]
    rw [Finset.sum_comm]
    simpa using hs1
  have hu_nonneg : ∀ j, 0 ≤ u j := fun j => by
    simp only [hu]
    exact Finset.sum_nonneg fun i _ => by
      split_ifs
      · exact hs0 i
      · exact le_refl 0
  have hu_comb : x = ∑ j, u j • a j := by
    rw [hxs]
    simp only [hu, Finset.sum_smul, ite_smul, zero_smul]
    rw [Finset.sum_comm]
    simp
  have hu_bary : IsBarycentricCoordsOf a x u := by
    unfold IsBarycentricCoordsOf
    exact ⟨hu_sum, hu_nonneg, hu_comb⟩
  have htu : t = u := IsBarycentricCoordsOf.unique ha ht hu_bary
  intro j hj
  rw [htu, hu]
  apply Finset.sum_eq_zero
  intro i _
  split_ifs with h
  · exact absurd ⟨i, h⟩ hj
  · rfl

/-- Engelking 7.3.App.thm4. Knaster-Kuratowski-Mazurkiewicz type covering theorem. Let `a` be linearly
independent vertices `a₀, …, a_m` of `ℝⁿ`, with simplex `S = simplexSpan a`. Let `F₀, …, F_m` be closed
subsets of `S`. If for every face of `S`, spanned by vertices `a ∘ e` for an injective index map `e`, the face
is contained in the union of the sets `F (e j)`, then the intersection of all the `F i` is nonempty. -/
theorem nonempty_iInter_of_closed_of_faces_subset_union {n m : ℕ} (a : Fin (m + 1) → (Fin n → ℝ))
    (ha : IsLinIndepPoints a) (F : Fin (m + 1) → Set (Fin n → ℝ))
    (hsub : ∀ i, F i ⊆ simplexSpan a)
    (hclosed : ∀ i, IsClosed ((fun x : simplexSpan a => (x : Fin n → ℝ)) ⁻¹' F i))
    (hface : ∀ (k : ℕ) (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e →
      simplexSpan (a ∘ e) ⊆ ⋃ j, F (e j)) :
    (⋂ i, F i).Nonempty := by
  classical
  by_contra hne
  have hempty : ⋂ i, F i = ∅ := Set.not_nonempty_iff_eq_empty.1 hne
  have hScomp : IsCompact (simplexSpan a) := isCompact_simplexSpan_of_isLinIndepPoints a ha
  have hS1 : IsSimplex (simplexSpan a) := ⟨m, a, ha, rfl⟩
  have hSconv : Convex ℝ (simplexSpan a) := by
    rw [simplexSpan_eq_convexHull]
    exact convex_convexHull ℝ _
  -- each `F i` is compact, hence closed in `ℝⁿ`
  have hFcomp : ∀ i, IsCompact (F i) := by
    intro i
    have : CompactSpace (simplexSpan a) := isCompact_iff_compactSpace.mp hScomp
    have hFi : F i = Subtype.val '' ((fun x : simplexSpan a => (x : Fin n → ℝ)) ⁻¹' F i) := by
      ext y
      constructor
      · intro hy
        exact ⟨⟨y, hsub i hy⟩, hy, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact hx
    rw [hFi]
    exact (hclosed i).isCompact.image continuous_subtype_val
  have hφcont : Continuous (thm4_toL (n := n)) := PiLp.continuous_toLp 2 (fun _ : Fin n => ℝ)
  have hφinj : Function.Injective (thm4_toL (n := n)) := WithLp.toLp_injective 2
  -- the open cover of the simplex by complements of the (compact) sets `F i`
  have hcover : thm4_toL '' simplexSpan a ⊆ ⋃ i, (thm4_toL '' F i)ᶜ := by
    rintro _ ⟨x, hx, rfl⟩
    by_contra hcon
    have hxall : ∀ i, x ∈ F i := by
      intro i
      by_contra hxi
      exact hcon (mem_iUnion.2 ⟨i, fun hmem => by
        obtain ⟨y, hy, hyx⟩ := hmem
        exact hxi (hφinj hyx ▸ hy)⟩)
    have hmem : x ∈ ⋂ i, F i := mem_iInter.2 hxall
    rw [hempty] at hmem
    simp at hmem
  have hCcomp : IsCompact (thm4_toL '' simplexSpan a) := hScomp.image hφcont
  have hopen : ∀ i, IsOpen (thm4_toL '' F i)ᶜ := fun i =>
    (((hFcomp i).image hφcont).isClosed).isOpen_compl
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric hCcomp hopen hcover
  -- a mesh below `δ`
  obtain ⟨l, hl⟩ := exists_simplicialMesh_barycentricIterate_lt (simplexSpan a) hS1 δ hδ
  obtain ⟨P, hP⟩ : ∃ P, P = barycentricIterate (simplexSpan a) l := ⟨_, rfl⟩
  rw [← hP] at hl
  have hPsub : ∀ T ∈ P, T ⊆ simplexSpan a := by
    rw [hP]
    exact thm4_bary_subset hSconv l
  have hdiam : ∀ T ∈ P, ∀ x ∈ T, ∀ y ∈ T, euclideanDist x y < δ := by
    intro T hT x hx y hy
    have hbdd : BddAbove ((fun T : Set (Fin n → ℝ) => diamWith euclideanDist T) '' P) := by
      refine ⟨max (sSup ((fun p : (Fin n → ℝ) × (Fin n → ℝ) => euclideanDist p.1 p.2) ''
        (simplexSpan a ×ˢ simplexSpan a))) 0, fun x hx' => ?_⟩
      obtain ⟨T', hT', rfl⟩ := hx'
      exact thm4_diam_le hScomp (hPsub T' hT')
    have h1 : diamWith euclideanDist T ≤ simplicialMesh P :=
      le_csSup hbdd ⟨T, hT, rfl⟩
    have h2 : euclideanDist x y ≤ diamWith euclideanDist T :=
      le_csSup (thm4_dist_bdd hScomp (hPsub T hT)) ⟨(x, y), ⟨hx, hy⟩, rfl⟩
    exact lt_of_le_of_lt (h2.trans h1) hl
  -- the vertices of the subdivision, and the Sperner labelling
  obtain ⟨V, hVdef⟩ : ∃ V : Set (Fin n → ℝ), V = {v | ∃ S' ∈ P, IsVertexOf v S'} := ⟨_, rfl⟩
  have hVmem : ∀ v, v ∈ V ↔ ∃ S' ∈ P, IsVertexOf v S' := fun v => by
    rw [hVdef, Set.mem_ofPred_eq]
  have hVS : ∀ v ∈ V, v ∈ simplexSpan a := by
    intro v hv
    obtain ⟨T, hT, hvT⟩ := (hVmem v).1 hv
    exact hPsub T hT (thm4_vertex_mem hvT)
  have key : ∀ v ∈ V, ∃ i, v ∈ F i ∧
      ∀ k (e : Fin (k + 1) → Fin (m + 1)), Function.Injective e → v ∈ simplexSpan (a ∘ e) →
        i ∈ Set.range e := by
    intro v hv
    obtain ⟨t, ht⟩ := (mem_simplexSpan_iff_exists_barycentricCoordsOf a v).1 (hVS v hv)
    obtain ⟨J, hJ⟩ : ∃ J : Finset (Fin (m + 1)), J = Finset.univ.filter (fun j => t j ≠ 0) :=
      ⟨_, rfl⟩
    have hmemJ : ∀ j, j ∈ J ↔ t j ≠ 0 := by
      intro j
      rw [hJ, Finset.mem_filter]
      simp
    have hJne : J.Nonempty := by
      by_contra hne'
      rw [Finset.not_nonempty_iff_eq_empty] at hne'
      have h0 : ∀ j, t j = 0 := fun j => by
        by_contra hj
        have hjJ : j ∈ J := (hmemJ j).2 hj
        rw [hne'] at hjJ
        simp at hjJ
      have hsum := ht.1
      simp [h0] at hsum
    obtain ⟨k, hk⟩ : ∃ k, J.card = k + 1 := ⟨J.card - 1, by
      have := Finset.card_pos.2 hJne
      omega⟩
    obtain ⟨e, he⟩ : ∃ e : Fin (k + 1) → Fin (m + 1), e = J.orderEmbOfFin hk := ⟨_, rfl⟩
    have hinj : Function.Injective e := by
      rw [he]
      exact (J.orderEmbOfFin hk).injective
    have hrange : Set.range e = (J : Set (Fin (m + 1))) := by
      rw [he]
      exact Finset.range_orderEmbOfFin J hk
    have hsupp : ∀ j, j ∉ Set.range e → t j = 0 := by
      intro j hj
      by_contra h
      apply hj
      rw [hrange]
      exact (hmemJ j).2 h
    have hvE : v ∈ simplexSpan (a ∘ e) := thm4_mem_comp_of_supp a hinj ht hsupp
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 (hface k e hinj hvE)
    refine ⟨e j, hj, fun k' e' hinj' hvE' => ?_⟩
    have hmem : e j ∈ Set.range e := ⟨j, rfl⟩
    rw [hrange] at hmem
    have htne : t (e j) ≠ 0 := (hmemJ (e j)).1 hmem
    have hsupp' : ∀ i, i ∉ Set.range e' → t i = 0 := thm4_supp_of_mem_comp a ha ht hvE'
    by_contra hnot
    exact htne (hsupp' (e j) hnot)
  choose! h hF hh using key
  have hodd := sperner_card_fullyLabelled_odd a ha P hP V hVdef h
    (fun k e hinj v hv hve => hh v hv k e hinj hve)
  obtain ⟨r, hr⟩ := hodd
  have hne2 : {S' : Set (Fin n → ℝ) | S' ∈ P ∧ ∀ j : Fin (m + 1), ∃ v, IsVertexOf v S' ∧ h v = j}.Nonempty :=
    Set.nonempty_of_ncard_ne_zero (by rw [hr]; omega)
  obtain ⟨T, hTP, hlab⟩ := hne2
  obtain ⟨v0, hv0, _⟩ := hlab 0
  -- Lebesgue number applied at a vertex of the fully labelled simplex
  obtain ⟨i, hi⟩ := hleb (thm4_toL v0) (mem_image_of_mem _ (hPsub T hTP (thm4_vertex_mem hv0)))
  obtain ⟨v, hv, hvh⟩ := hlab i
  have hvV : v ∈ V := (hVmem v).2 ⟨T, hTP, hv⟩
  have hvF : v ∈ F i := hvh ▸ hF v hvV
  have hmemball : thm4_toL v ∈ Metric.ball (thm4_toL v0) δ := by
    rw [Metric.mem_ball, dist_comm, thm4_dist_toL]
    exact hdiam T hTP v0 (thm4_vertex_mem hv0) v (thm4_vertex_mem hv)
  exact hi hmemball (mem_image_of_mem _ hvF)

end Engelking
