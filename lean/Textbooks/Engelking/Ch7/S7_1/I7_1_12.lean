import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_10
open Set Topology
namespace Engelking

universe u

/-! ### Helpers for level values -/

/-- A level value is at least `-1`. -/
private theorem levelValue_ge_neg_one (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    omega
  · exact le_top

/-- A monotone level predicate has level value `0` exactly when `P 1` and not `P 0`. -/
private theorem levelValue_eq_zero_iff {P : ℕ → Prop} (hP : Monotone P) :
    levelValue P = ((0 : ℤ) : WithTop ℤ) ↔ P 1 ∧ ¬ P 0 := by
  have h1 := levelValue_le_iff hP 0
  have h2 := levelValue_eq_neg_one_iff P
  have h3 := levelValue_ge_neg_one P
  simp only [Nat.cast_zero, zero_add] at h1
  constructor
  · intro h
    refine ⟨h1.1 h.le, fun h0 => ?_⟩
    have e := h2.2 h0
    rw [e] at h
    simp at h
  · rintro ⟨hP1, hP0⟩
    have hle : levelValue P ≤ ((0 : ℤ) : WithTop ℤ) := h1.2 hP1
    have hne : levelValue P ≠ ((-1 : ℤ) : WithTop ℤ) := fun he => hP0 (h2.1 he)
    generalize levelValue P = v at hle hne h3 ⊢
    induction v using WithTop.recTopCoe with
    | top => simp at hle
    | coe m =>
      have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h3
      have hm0 : m ≤ 0 := by exact_mod_cast hle
      have hm : m ≠ -1 := fun e => hne (by rw [e])
      have : m = 0 := by omega
      rw [this]

/-! ### Clopen neighbourhood bases -/

/-- A space with a base of clopen sets (and no other assumption) is zero-dimensional in Mathlib's sense. -/
private theorem zeroDimensionalSpace_of_clopen_nbhd {X : Type u} [TopologicalSpace X]
    (h : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V) :
    ZeroDimensionalSpace X := by
  apply zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.2
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun U (hU : IsClopen U) => hU.isOpen) ?_
  intro a u ha hu
  obtain ⟨U, hU, haU, hUu⟩ := h a u hu ha
  exact ⟨U, hU, haU, hUu⟩

/-- Clopen neighbourhood bases give zero-dimensionality (book's sense). -/
private theorem isZeroDimensional_of_clopen_nbhd {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X)
    (h : ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V) :
    IsZeroDimensional X :=
  isZeroDimensional_iff.2 ⟨hne, inferInstance, zeroDimensionalSpace_of_clopen_nbhd h⟩

/-- A zero-dimensional space has clopen neighbourhoods inside every open neighbourhood. -/
private theorem clopen_nbhd_of_isZeroDimensional {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) :
    ∀ (x : X) (V : Set X), IsOpen V → x ∈ V → ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ U ⊆ V := by
  intro x V hV hx
  obtain ⟨-, -, hZd⟩ := isZeroDimensional_iff.1 hZ
  obtain ⟨U, hU, hxU, hUV⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd).exists_subset_of_mem_open hx hV
  exact ⟨U, hU, hxU, hUV⟩

/-- The clopen-neighbourhood description of `ind X = 0`. -/
private theorem ind_eq_zero_iff_isZeroDimensional {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X) : ind X = ((0 : ℤ) : WithTop ℤ) ↔ IsZeroDimensional X := by
  have hmono : Monotone (fun k : ℕ => IndLEShift k X) := fun _ _ hab h => indLEShift_of_le hab h
  unfold ind
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, -⟩
    have h1' : ∀ (x : X) (V : Set X), IsNbhd x V →
        ∃ U, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) := h1
    refine isZeroDimensional_of_clopen_nbhd hne fun x V hV hx => ?_
    obtain ⟨U, ⟨hUo, hxU⟩, hUV, hfr⟩ := h1' x V ⟨hV, hx⟩
    exact ⟨U, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr), hxU, hUV⟩
  · intro hZ
    refine ⟨?_, ?_⟩
    · show ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)
      intro x V hxV
      obtain ⟨U, hU, hxU, hUV⟩ := clopen_nbhd_of_isZeroDimensional hZ x V hxV.1 hxV.2
      exact ⟨U, ⟨hU.isOpen, hxU⟩, hUV, Set.isEmpty_coe_sort.2 hU.frontier_eq⟩
    · show ¬ IsEmpty X
      exact not_isEmpty_iff.2 hne

/-! ### The large inductive dimension and clopen separations -/

/-- The clopen-separation description of `Ind X = 0`. -/
private theorem Ind_eq_zero_iff_large {X : Type u} [TopologicalSpace X] (hne : Nonempty X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsClopen U := by
  have hmono : Monotone (fun k : ℕ => IndLargeLEShift k X) :=
    fun _ _ hab h => indLargeLEShift_of_le hab h
  unfold Ind
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, -⟩ A V hA hV hAV
    have h1' : ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U) := h1
    obtain ⟨U, hU, hAU, hUV, hfr⟩ := h1' A V hA hV hAV
    exact ⟨U, hU, hAU, hUV, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr)⟩
  · intro h
    refine ⟨?_, ?_⟩
    · show ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
        ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)
      intro A V hA hV hAV
      obtain ⟨U, hU, hAU, hUV, hcl⟩ := h A V hA hV hAV
      exact ⟨U, hU, hAU, hUV, Set.isEmpty_coe_sort.2 hcl.frontier_eq⟩
    · show ¬ IsEmpty X
      exact not_isEmpty_iff.2 hne

/-- In a `T1` space, `Ind X = 0` gives a clopen base. -/
private theorem isZeroDimensional_of_Ind_eq_zero {X : Type u} [TopologicalSpace X] [T1Space X]
    (hne : Nonempty X) (h : Ind X = ((0 : ℤ) : WithTop ℤ)) : IsZeroDimensional X :=
  isZeroDimensional_of_clopen_nbhd hne fun x V hV hx => by
    obtain ⟨U, -, hxU, hUV, hcl⟩ :=
      (Ind_eq_zero_iff_large hne).1 h {x} V isClosed_singleton hV (singleton_subset_iff.2 hx)
    exact ⟨U, hcl, singleton_subset_iff.1 hxU, hUV⟩

/-- A strongly zero-dimensional space has `Ind X = 0` (Urysohn function plus a two-set functionally open
cover). -/
private theorem Ind_eq_zero_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    [NormalSpace X] (hS : IsStronglyZeroDimensional X) : Ind X = ((0 : ℤ) : WithTop ℤ) := by
  obtain ⟨hne, -, hsd⟩ := hS
  rw [Ind_eq_zero_iff_large hne]
  intro A V hA hV hAV
  have hdisj : Disjoint Vᶜ A := Set.disjoint_left.2 fun x hxV hxA => hxV (hAV hxA)
  obtain ⟨f, hf0, hf1, -⟩ := exists_continuous_zero_one_of_isClosed hV.isClosed_compl hA hdisj
  have hf0' : ∀ x, x ∉ V → f x = 0 := fun x hx => by simpa using hf0 hx
  have hf1' : ∀ x, x ∈ A → f x = 1 := fun x hx => by simpa using hf1 hx
  obtain ⟨P, hPdef⟩ : ∃ P : Set X, P = (⇑f) ⁻¹' {0}ᶜ := ⟨_, rfl⟩
  obtain ⟨Q, hQdef⟩ : ∃ Q : Set X, Q = (fun x => f x - 1) ⁻¹' {0}ᶜ := ⟨_, rfl⟩
  have hPmem : ∀ x, x ∈ P ↔ f x ≠ 0 := fun x => by rw [hPdef]; exact Iff.rfl
  have hQmem : ∀ x, x ∈ Q ↔ f x ≠ 1 := fun x => by
    rw [hQdef]
    show f x - 1 ≠ 0 ↔ f x ≠ 1
    exact sub_ne_zero
  have hP : IsFunctionallyOpen P :=
    isFunctionallyOpen_iff_exists_real.2 ⟨⇑f, f.continuous, hPdef⟩
  have hQ : IsFunctionallyOpen Q :=
    isFunctionallyOpen_iff_exists_real.2 ⟨fun x => f x - 1, (f.continuous).sub continuous_const, hQdef⟩
  have hcov : IsFunctionallyOpenCover ![P, Q] := by
    refine ⟨?_, fun s => ?_⟩
    · rw [isCover_iff_forall_exists]
      intro x
      by_cases hx : f x = 0
      · exact ⟨1, by simpa using (hQmem x).2 (by rw [hx]; norm_num)⟩
      · exact ⟨0, by simpa using (hPmem x).2 hx⟩
    · fin_cases s
      · exact hP
      · exact hQ
  obtain ⟨m, W, ⟨hWcov, hWo⟩, hWref, hWdisj⟩ := hsd 2 _ hcov
  have hcov' : ∀ x, ∃ i, x ∈ W i := isCover_iff_forall_exists.1 hWcov
  have hside : ∀ i, W i ⊆ P ∨ W i ⊆ Q := fun i => by
    obtain ⟨s, hs⟩ := hWref i
    fin_cases s
    · exact Or.inl hs
    · exact Or.inr hs
  have hPV : ∀ x, x ∈ P → x ∈ V := fun x hx => by
    by_contra hxV
    exact (hPmem x).1 hx (hf0' x hxV)
  obtain ⟨U, hUdef⟩ : ∃ U : Set X, U = ⋃ (i : Fin m) (_ : W i ⊆ P), W i := ⟨_, rfl⟩
  have hUo : IsOpen U := by
    rw [hUdef]
    exact isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  have hUc : IsClosed U := by
    rw [← isOpen_compl_iff]
    have hcompl : Uᶜ = ⋃ (i : Fin m) (_ : ¬ W i ⊆ P), W i := by
      ext x
      simp only [hUdef, mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov' x
        exact ⟨j, fun hjP => hx ⟨j, hjP, hj⟩, hj⟩
      · rintro ⟨i, hiP, hxi⟩ ⟨k, hkP, hxk⟩
        by_cases hik : i = k
        · subst hik
          exact hiP hkP
        · have hmem : x ∈ W i ∩ W k := ⟨hxi, hxk⟩
          rw [hWdisj i k hik] at hmem
          simp at hmem
    rw [hcompl]
    exact isOpen_iUnion fun i => isOpen_iUnion fun _ => hWo i
  have hAU : A ⊆ U := by
    intro x hxA
    obtain ⟨i, hxi⟩ := hcov' x
    rcases hside i with hiP | hiQ
    · rw [hUdef]
      exact mem_iUnion.2 ⟨i, mem_iUnion.2 ⟨hiP, hxi⟩⟩
    · exfalso
      have h1 : f x = 1 := hf1' x hxA
      have hxQ := (hQmem x).1 (hiQ hxi)
      exact hxQ h1
  have hUV : U ⊆ V := by
    intro x hx
    rw [hUdef] at hx
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    obtain ⟨hiP, hxi⟩ := mem_iUnion.1 hi
    exact hPV x (hiP hxi)
  exact ⟨U, hUo, hAU, hUV, ⟨hUc, hUo⟩⟩

/-! ### Dimension zero and functionally open sets -/

/-- A clopen set is functionally open. -/
private theorem isFunctionallyOpen_of_isClopen {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsClopen U) : IsFunctionallyOpen U := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨U.indicator (fun _ => (1 : ℝ)), hU.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ U <;> simp [hx]

/-- A functionally open set is open. -/
private theorem isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsFunctionallyOpen U) : IsOpen U := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hU
  exact isOpen_compl_singleton.preimage hg

/-- In a pairwise disjoint open cover each member is clopen. -/
private theorem isClopen_of_disjoint_open_cover {X : Type u} [TopologicalSpace X] {m : ℕ}
    {V : Fin m → Set X} (hcov : IsCover V) (hVo : ∀ i, IsOpen (V i))
    (hdisj : ∀ i j, i ≠ j → V i ∩ V j = ∅) (i : Fin m) : IsClopen (V i) := by
  have hcov' := isCover_iff_forall_exists.1 hcov
  have hcl : IsOpen (V i)ᶜ := by
    have hc : (V i)ᶜ = ⋃ (j : Fin m) (_ : j ≠ i), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        obtain ⟨j, hj⟩ := hcov' x
        refine ⟨j, ?_, hj⟩
        rintro rfl
        exact hx hj
      · rintro ⟨j, hji, hxj⟩ hxi
        have hmem : x ∈ V i ∩ V j := ⟨hxi, hxj⟩
        rw [hdisj i j (Ne.symm hji)] at hmem
        simp at hmem
    rw [hc]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j
  exact ⟨isOpen_compl_iff.1 hcl, hVo i⟩

/-- `dim X = 0` in terms of the level predicates. -/
private theorem dim_eq_zero_iff_dimLE {X : Type u} [TopologicalSpace X] :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X ∧ ¬ DimLE (-1) X := by
  have hmono : Monotone (fun k : ℕ => DimLE ((k : ℤ) - 1) X) :=
    fun _ _ hab h => dimLE_of_le h (by omega)
  unfold dim
  rw [levelValue_eq_zero_iff hmono]
  constructor
  · rintro ⟨h1, h0⟩
    refine ⟨?_, ?_⟩
    · have h1' : DimLE (((1 : ℕ) : ℤ) - 1) X := h1
      simpa using h1'
    · have h0' : ¬ DimLE (((0 : ℕ) : ℤ) - 1) X := h0
      simpa using h0'
  · rintro ⟨h1, h0⟩
    refine ⟨?_, ?_⟩
    · show DimLE (((1 : ℕ) : ℤ) - 1) X
      simpa using h1
    · show ¬ DimLE (((0 : ℕ) : ℤ) - 1) X
      simpa using h0

/-- For a non-empty Tychonoff space in which all finite covers have disjoint refinements,
`dim X = 0` holds, and conversely. -/
private theorem dim_eq_zero_iff_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] (hne : Nonempty X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ IsStronglyZeroDimensional X := by
  rw [dim_eq_zero_iff_dimLE]
  have hT : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  constructor
  · rintro ⟨hD, -⟩
    refine ⟨hne, hT, fun k U hU => ?_⟩
    obtain ⟨m, V, hV, href, hord⟩ := hD k U hU
    refine ⟨m, V, ⟨hV.1, fun s => isOpen_of_isFunctionallyOpen (hV.2 s)⟩, href, fun i j hij => ?_⟩
    have := hord {i, j} (by rw [Finset.card_pair hij]; norm_num)
    simpa using this
  · intro hS
    obtain ⟨-, -, hsd⟩ := hS
    refine ⟨fun k U hU => ?_, fun hD => not_isEmpty_iff.2 hne ((dimLE_neg_one_iff X).1 hD)⟩
    obtain ⟨m, V, ⟨hVcov, hVo⟩, href, hdisj⟩ := hsd k U hU
    have hcl := isClopen_of_disjoint_open_cover hVcov hVo hdisj
    refine ⟨m, V, ⟨hVcov, fun i => isFunctionallyOpen_of_isClopen (hcl i)⟩, href, ?_⟩
    intro F hF
    have hF1 : 1 < F.card := by omega
    obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 hF1
    apply Set.eq_empty_of_subset_empty
    intro x hx
    have hxa : x ∈ V a := mem_iInter₂.1 hx a ha
    have hxb : x ∈ V b := mem_iInter₂.1 hx b hb
    have hmem : x ∈ V a ∩ V b := ⟨hxa, hxb⟩
    rw [hdisj a b hab] at hmem
    exact hmem

/-! ### The theorems -/

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the small inductive
dimension `ind X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the regularity that `ind` needs. -/
theorem ind_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, -⟩ := isParacompact_iff.1 hpc
  have := hT2
  rw [ind_eq_zero_iff_isZeroDimensional hne]
  exact (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the large inductive
dimension `Ind X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the normality that `Ind` needs. -/
theorem Ind_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hpc
  have := hT2
  have := hPC
  constructor
  · intro h
    have hZ := isZeroDimensional_of_Ind_eq_zero hne h
    exact (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).2 hZ
  · intro h
    have hZ := (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).1 h
    have hS := (isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).1 hZ
    have : NormalSpace X := inferInstance
    exact Ind_eq_zero_of_isStronglyZeroDimensional hS

/-- Engelking 7.1.12. For a non-empty locally compact paracompact space `X`, the covering
dimension `dim X` is `0` exactly when `X` is hereditarily disconnected. The Hausdorff part of
paracompactness gives the Tychonoff property that `dim` needs. -/
theorem dim_eq_zero_iff_totallyDisconnectedSpace_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (hlc : IsLocallyCompactSpace X) (hpc : IsParacompact X) :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hPC⟩ := isParacompact_iff.1 hpc
  have := hT2
  have := hPC
  have : NormalSpace X := inferInstance
  exact (dim_eq_zero_iff_isStronglyZeroDimensional hne).trans
    (((isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm).trans
      (totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact hne hlc hpc).symm)

end Engelking
