import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_13
open Set Topology
namespace Engelking

universe u

/-! Helpers. Functional openness is closed under finite unions and pulls back along continuous maps;
`Ex` turns finite intersections and unions of open sets into intersections and unions, and maps the
empty set to the empty set. -/

private theorem fo17_isOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

private theorem fo17_preimage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) {A : Set Y} (hA : IsFunctionallyOpen A) :
    IsFunctionallyOpen (f ⁻¹' A) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  exact isFunctionallyOpen_iff_exists_real.2 ⟨g ∘ f, hg.comp hf, rfl⟩

private theorem fo17_empty {X : Type u} [TopologicalSpace X] :
    IsFunctionallyOpen (∅ : Set X) :=
  isFunctionallyOpen_iff_exists_real.2 ⟨fun _ => 0, continuous_const, by ext x; simp⟩

private theorem fo17_union {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFunctionallyOpen A) (hB : IsFunctionallyOpen B) : IsFunctionallyOpen (A ∪ B) := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  obtain ⟨h, hh, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hB
  refine isFunctionallyOpen_iff_exists_real.2
    ⟨fun x => g x ^ 2 + h x ^ 2, (hg.pow 2).add (hh.pow 2), ?_⟩
  ext x
  simp only [Set.mem_union, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff]
  constructor
  · rintro (h1 | h1) h0
    · exact h1 (pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg (g x), sq_nonneg (h x)]))
    · exact h1 (pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg (g x), sq_nonneg (h x)]))
  · intro h0
    by_contra hc
    simp only [not_or, not_not] at hc
    apply h0
    rw [hc.1, hc.2]
    norm_num

private theorem ex17_univ {X : Type u} [TopologicalSpace X] : Ex (univ : Set X) = univ := by
  unfold Ex
  simp

private theorem ex17_empty {X : Type u} [TopologicalSpace X] : Ex (∅ : Set X) = ∅ := by
  unfold Ex
  rw [compl_empty, Set.image_univ, denseRange_stoneCechUnit.closure_range]
  simp

/-- For an open `V`, `Ex V` lies in the closure of the image of `V`. -/
private theorem ex17_subset_closure {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {V : Set X} (hV : IsOpen V) : Ex V ⊆ closure (stoneCechUnit '' V) := by
  intro p hp
  rw [mem_closure_iff]
  intro O hO hpO
  obtain ⟨x, hx⟩ :=
    denseRange_stoneCechUnit.exists_mem_open (hO.inter (isOpen_Ex V)) ⟨p, hpO, hp⟩
  have hxV : x ∈ V := by
    have h2 : x ∈ stoneCechUnit ⁻¹' Ex V := hx.2
    rw [stoneCechUnit_preimage_Ex hX hV] at h2
    exact h2
  exact ⟨stoneCechUnit x, hx.1, x, hxV, rfl⟩

/-- `Ex` takes finite intersections of open sets to intersections. -/
private theorem ex17_biInter {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} (F : Finset ι) (V : ι → Set X) (hV : ∀ j, IsOpen (V j)) :
    ⋂ j ∈ F, Ex (V j) = Ex (⋂ j ∈ F, V j) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [ex17_univ]
  | insert a F ha ih =>
    rw [Finset.set_biInter_insert, Finset.set_biInter_insert, ih,
      ex_inter_eq_inter_ex hX (hV a) (isOpen_biInter_finset fun j _ => hV j)]

/-- `Ex` takes finite unions of functionally open sets to unions, and the union stays functionally open. -/
private theorem ex17_finUnion {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} (F : Finset ι) (V : ι → Set X) (hV : ∀ j, IsFunctionallyOpen (V j)) :
    IsFunctionallyOpen (⋃ j ∈ F, V j) ∧ ⋃ j ∈ F, Ex (V j) = Ex (⋃ j ∈ F, V j) := by
  classical
  induction F using Finset.induction_on with
  | empty => simp [fo17_empty, ex17_empty]
  | insert a F ha ih =>
    obtain ⟨h1, h2⟩ := ih
    simp only [Finset.set_biUnion_insert]
    refine ⟨fo17_union (hV a) h1, ?_⟩
    rw [h2, ex_union_eq_union_ex_of_functionallyOpen_or_normal hX (fo17_isOpen (hV a))
      (fo17_isOpen h1) (Or.inl ⟨hV a, h1⟩)]

/-- A finite functionally open cover of `X` induces a cover of `βX` by the sets `Ex V_j`. -/
private theorem ex17_iUnion_univ {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    {ι : Type*} [Fintype ι] (V : ι → Set X) (hV : ∀ j, IsFunctionallyOpen (V j))
    (hcov : ⋃ j, V j = univ) : ⋃ j, Ex (V j) = univ := by
  have h := (ex17_finUnion hX (Finset.univ : Finset ι) V hV).2
  simp only [Finset.mem_univ, Set.iUnion_true] at h
  rw [h, hcov, ex17_univ]

private theorem isNormal17 (X : Type u) [TopologicalSpace X] :
    IsNormalSpace (StoneCech X) :=
  isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- The easy-to-see half: `DimLE n X` gives `DimLE n βX`. -/
private theorem dimLE_stone_of_dimLE {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℤ) (h : DimLE n X) : DimLE n (StoneCech X) := by
  unfold DimLE
  intro k U hU
  obtain ⟨_, W, _, _, hWs, hWo, hWcl⟩ := exists_shrinkings_of_isFunctionallyOpenCover k U hU
  have hW1 : ⋃ i, W i = univ := hWs.1
  have hV'o : ∀ i, IsFunctionallyOpen (stoneCechUnit ⁻¹' (W i)) :=
    fun i => fo17_preimage _ continuous_stoneCechUnit (hWo i)
  have hV'c : ⋃ i, stoneCechUnit ⁻¹' (W i) = univ := by
    rw [← Set.preimage_iUnion, hW1, Set.preimage_univ]
  obtain ⟨m, V, hVo, hVref, hVord⟩ := h k (fun i => stoneCechUnit ⁻¹' (W i)) ⟨hV'c, hV'o⟩
  have hVc : ⋃ j, V j = univ := hVo.1
  have hVf : ∀ j, IsFunctionallyOpen (V j) := fun j => hVo.2 j
  choose c hc using hVref
  have hEU : ∀ j, Ex (V j) ⊆ U (c j) := by
    intro j
    have hsub : stoneCechUnit '' (V j) ⊆ W (c j) := by
      rintro _ ⟨x, hx, rfl⟩
      exact hc j hx
    exact (ex17_subset_closure hX (fo17_isOpen (hVf j))).trans
      ((closure_mono hsub).trans (hWcl (c j)).2.2)
  have hEcov : ⋃ j, Ex (V j) = univ := ex17_iUnion_univ hX V hVf hVc
  obtain ⟨_, G, _, _, hGs, hGo, _⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace
    (isNormal17 X) m (fun j => Ex (V j)) ⟨hEcov, fun j => isOpen_Ex _⟩
  refine ⟨m, G, ⟨hGs.1, hGo⟩, fun j => ⟨c j, (hGs.2 j).trans (hEU j)⟩, ?_⟩
  intro F hF
  have hE : ⋂ j ∈ F, Ex (V j) = ∅ := by
    rw [ex17_biInter hX F V (fun j => fo17_isOpen (hVf j)), hVord F hF, ex17_empty]
  apply Set.eq_empty_of_subset_empty
  have hsub : ⋂ j ∈ F, G j ⊆ ⋂ j ∈ F, Ex (V j) := fun x hx =>
    Set.mem_iInter₂.2 fun j hj => hGs.2 j (Set.mem_iInter₂.1 hx j hj)
  exact hsub.trans hE.subset

/-- The other half: `DimLE n βX` gives `DimLE n X`. -/
private theorem dimLE_of_dimLE_stone {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (n : ℤ) (h : DimLE n (StoneCech X)) : DimLE n X := by
  unfold DimLE
  intro k U hU
  have hEcov : ⋃ i, Ex (U i) = univ := ex17_iUnion_univ hX U (fun i => hU.2 i) hU.1
  obtain ⟨_, G, _, _, hGs, hGo, _⟩ := exists_shrinkings_of_isOpenCover_of_isNormalSpace
    (isNormal17 X) k (fun i => Ex (U i)) ⟨hEcov, fun i => isOpen_Ex _⟩
  have hGc : ⋃ i, G i = univ := hGs.1
  obtain ⟨m, V', hV'o, hV'ref, hV'ord⟩ := h k G ⟨hGc, hGo⟩
  have hV'c : ⋃ j, V' j = univ := hV'o.1
  choose c hc using hV'ref
  refine ⟨m, fun j => stoneCechUnit ⁻¹' (V' j), ?_, ?_, ?_⟩
  · refine ⟨?_, fun j => fo17_preimage _ continuous_stoneCechUnit (hV'o.2 j)⟩
    show ⋃ j, stoneCechUnit ⁻¹' (V' j) = univ
    rw [← Set.preimage_iUnion, hV'c, Set.preimage_univ]
  · intro j
    refine ⟨c j, ?_⟩
    have h1 : stoneCechUnit ⁻¹' (V' j) ⊆ stoneCechUnit ⁻¹' (Ex (U (c j))) :=
      Set.preimage_mono ((hc j).trans (hGs.2 (c j)))
    rw [stoneCechUnit_preimage_Ex hX (fo17_isOpen (hU.2 (c j)))] at h1
    exact h1
  · intro F hF
    apply Set.eq_empty_of_subset_empty
    intro x hx
    have hy : stoneCechUnit x ∈ ⋂ j ∈ F, V' j :=
      Set.mem_iInter₂.2 fun j hj => Set.mem_iInter₂.1 hx j hj
    rw [hV'ord F hF] at hy
    simp at hy

private theorem dim_le_of_forall_dimLE' {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (h : ∀ n : ℤ, DimLE n X → DimLE n Y) : dim Y ≤ dim X := by
  by_cases htop : dim X = ⊤
  · rw [htop]
    exact le_top
  obtain ⟨m, hm⟩ := WithTop.ne_top_iff_exists.1 htop
  have hm1 : -1 ≤ m := by
    have hge : ((-1 : ℤ) : WithTop ℤ) ≤ dim X := by
      unfold dim levelValue
      split_ifs with hh
      · exact WithTop.coe_le_coe.2 (by omega)
      · exact le_top
    rw [← hm] at hge
    exact WithTop.coe_le_coe.1 hge
  rw [← hm]
  rcases (show m = -1 ∨ 0 ≤ m by omega) with rfl | hm0
  · have hXd : DimLE (-1) X := (dim_eq_neg_one_iff X).1 hm.symm
    exact ((dim_eq_neg_one_iff Y).2 (h (-1) hXd)).le
  · have hn : ((m.toNat : ℕ) : ℤ) = m := Int.toNat_of_nonneg hm0
    have hXd : DimLE m X := by
      have := (dim_le_iff X m.toNat).1 (by rw [hn]; exact hm.symm.le)
      rw [hn] at this
      exact this
    have hYd : DimLE ((m.toNat : ℕ) : ℤ) Y := by
      rw [hn]
      exact h m hXd
    have := (dim_le_iff Y m.toNat).2 hYd
    rw [hn] at this
    exact this

/-- Engelking 7.1.17. For every Tychonoff space `X`, the covering dimension of its Stone-Čech
compactification `βX` equals the covering dimension of `X`. -/
theorem dim_stoneCech_eq_dim {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    dim (StoneCech X) = dim X := by
  apply le_antisymm
  · exact dim_le_of_forall_dimLE' (fun n h => dimLE_stone_of_dimLE hX n h)
  · exact dim_le_of_forall_dimLE' (X := StoneCech X) (Y := X)
      (fun n h => dimLE_of_dimLE_stone hX n h)

end Engelking
