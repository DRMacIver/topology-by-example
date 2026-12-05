import Engelking.Glossary.Ch7
import Engelking.Ch6.S6_2.I6_2_5
import Engelking.Ch6.S6_2.I6_2_7
import Engelking.Ch6.S6_2.I6_2_10
open Set Topology
namespace Engelking

universe u

/-! Helpers. The proof goes through the zero-dimensional (`ind`), strongly zero-dimensional
(`Ind`) and covering (`dim`) conditions: `ind = 0` and `Ind = 0` both amount to clopen separation,
`Ind = 0` gives `dim = 0` by the disjoint functionally open refinements, and `dim = 0` gives clopen
separation back. Lindelöf spaces are used only to pass from zero-dimensional to strongly
zero-dimensional (6.2.7). -/

/-- The level value of any predicate is at least `-1`. -/
private lemma c711_levelValue_ge (P : ℕ → Prop) :
    ((-1 : ℤ) : WithTop ℤ) ≤ levelValue P := by
  classical
  unfold levelValue
  split_ifs with h
  · rw [WithTop.coe_le_coe]
    have := Nat.zero_le (Nat.find h)
    omega
  · exact le_top

/-- For a monotone level predicate, the level value is `0` exactly when level `1` holds and level `0`
fails. -/
private lemma c711_levelValue_eq_zero_iff {P : ℕ → Prop} (hP : Monotone P) :
    levelValue P = ((0 : ℤ) : WithTop ℤ) ↔ P 1 ∧ ¬ P 0 := by
  have h1 := levelValue_le_iff hP 0
  have h2 := levelValue_eq_neg_one_iff P
  have h3 := c711_levelValue_ge P
  simp only [Nat.cast_zero, zero_add] at h1
  constructor
  · intro h
    refine ⟨h1.1 (by rw [h]), fun h0 => ?_⟩
    have := h2.2 h0
    rw [h] at this
    norm_num at this
  · rintro ⟨hP1, hP0⟩
    have hle : levelValue P ≤ ((0 : ℤ) : WithTop ℤ) := h1.2 hP1
    have hne : levelValue P ≠ ((-1 : ℤ) : WithTop ℤ) := fun e => hP0 (h2.1 e)
    generalize levelValue P = x at hle h3 hne ⊢
    induction x using WithTop.recTopCoe with
    | top => simp at hle
    | coe m =>
      have hm1 : (-1 : ℤ) ≤ m := by exact_mod_cast h3
      have hm0 : m ≤ 0 := by exact_mod_cast hle
      have hmne : m ≠ -1 := fun e => hne (by rw [e])
      have hm : m = 0 := by omega
      rw [hm]

private lemma c711_ind_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLEShift 1 X ∧ ¬ IsEmpty X := by
  unfold ind
  rw [c711_levelValue_eq_zero_iff (P := fun k => IndLEShift k X)
    (fun _ _ hab h => indLEShift_of_le hab h)]
  exact Iff.rfl

private lemma c711_Ind_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ IndLargeLEShift 1 X ∧ ¬ IsEmpty X := by
  unfold Ind
  rw [c711_levelValue_eq_zero_iff (P := fun k => IndLargeLEShift k X)
    (fun _ _ hab h => indLargeLEShift_of_le hab h)]
  exact Iff.rfl

private lemma c711_dim_eq_zero_iff (X : Type u) [TopologicalSpace X] :
    dim X = ((0 : ℤ) : WithTop ℤ) ↔ DimLE 0 X ∧ ¬ IsEmpty X := by
  unfold dim
  rw [c711_levelValue_eq_zero_iff (P := fun k : ℕ => DimLE ((k : ℤ) - 1) X)
    (fun _ _ hab h => dimLE_of_le h (by omega))]
  simp only [Nat.cast_one, Nat.cast_zero, sub_self, zero_sub, dimLE_neg_one_iff]

/-- Level `1` of `IndLEShift` is the clopen-neighbourhood condition. -/
private lemma c711_indLEShift_one_iff (X : Type u) [TopologicalSpace X] :
    IndLEShift 1 X ↔ ∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IsClopen U := by
  show (∀ (x : X) (V : Set X), IsNbhd x V →
      ∃ U : Set X, IsNbhd x U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)) ↔ _
  constructor
  · intro h x V hV
    obtain ⟨U, hU, hUV, hfr⟩ := h x V hV
    exact ⟨U, hU, hUV, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr)⟩
  · intro h x V hV
    obtain ⟨U, hU, hUV, hC⟩ := h x V hV
    exact ⟨U, hU, hUV, Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hC)⟩

/-- Level `1` of `IndLargeLEShift` is clopen separation of closed sets from open sets. -/
private lemma c711_indLargeLEShift_one_iff (X : Type u) [TopologicalSpace X] :
    IndLargeLEShift 1 X ↔ ∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ P : Set X, IsClopen P ∧ A ⊆ P ∧ P ⊆ V := by
  show (∀ (A V : Set X), IsClosed A → IsOpen V → A ⊆ V →
      ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ U ⊆ V ∧ IsEmpty ↥(frontier U)) ↔ _
  constructor
  · intro h A V hA hV hAV
    obtain ⟨U, hUo, hAU, hUV, hfr⟩ := h A V hA hV hAV
    exact ⟨U, isClopen_iff_frontier_eq_empty.2 (Set.isEmpty_coe_sort.1 hfr), hAU, hUV⟩
  · intro h A V hA hV hAV
    obtain ⟨P, hP, hAP, hPV⟩ := h A V hA hV hAV
    exact ⟨P, hP.isOpen, hAP, hPV, Set.isEmpty_coe_sort.2 (isClopen_iff_frontier_eq_empty.1 hP)⟩

/-- Clopen separation gives a zero-dimensional space. -/
private lemma c711_isZeroDimensional_of_indLEShift_one {X : Type u} [TopologicalSpace X]
    (hne : Nonempty X) (ht1 : T1Space X) (h : IndLEShift 1 X) : IsZeroDimensional X := by
  have hc := (c711_indLEShift_one_iff X).1 h
  refine ⟨hne, ht1, {s : Set X | IsClopen s},
    isBase_iff_forall_isNbhd.2 ⟨fun U hU => (show IsClopen U from hU).isOpen, fun x V hV => ?_⟩,
    fun U hU => hU⟩
  obtain ⟨U, hU, hUV, hUc⟩ := hc x V hV
  exact ⟨U, show IsClopen U from hUc, hU.2, hUV⟩

/-- With `T₁`, clopen separation of closed sets from open sets gives level `1` of `IndLEShift`. -/
private lemma c711_indLEShift_one_of_indLargeLEShift_one {X : Type u} [TopologicalSpace X]
    (ht1 : T1Space X) (h : IndLargeLEShift 1 X) : IndLEShift 1 X := by
  have := ht1
  rw [c711_indLargeLEShift_one_iff] at h
  rw [c711_indLEShift_one_iff]
  intro x V hV
  obtain ⟨P, hP, hxP, hPV⟩ :=
    h {x} V isClosed_singleton hV.1 (Set.singleton_subset_iff.2 hV.2)
  exact ⟨P, ⟨hP.isOpen, hxP (Set.mem_singleton x)⟩, hPV, hP⟩

/-- A functionally open set is open. -/
private lemma c711_isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 hA
  exact isOpen_compl_singleton.preimage hg

/-- A clopen set is functionally open. -/
private lemma c711_isFunctionallyOpen_of_isClopen {X : Type u} [TopologicalSpace X] {C : Set X}
    (hC : IsClopen C) : IsFunctionallyOpen C := by
  rw [isFunctionallyOpen_iff_exists_real]
  refine ⟨C.indicator (fun _ => (1 : ℝ)), hC.continuous_indicator continuous_const, ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [hx]
  · simp [hx]

/-- In an order-`0` family, distinct members are disjoint. -/
private lemma c711_disjoint_of_orderLE_zero {S : Type*} {X : Type u} [TopologicalSpace X]
    {A : S → Set X} (h : OrderLE A 0) {i j : S} (hij : i ≠ j) : A i ∩ A j = ∅ := by
  classical
  ext x
  simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
  intro hi hj
  have hmem : x ∈ ⋂ s ∈ ({i, j} : Finset S), A s := by
    simp only [mem_iInter, Finset.mem_insert, Finset.mem_singleton]
    rintro s (rfl | rfl)
    · exact hi
    · exact hj
  have hE := h {i, j} (by rw [Finset.card_pair hij]; norm_num)
  rw [hE] at hmem
  exact hmem

/-- A strongly zero-dimensional space has `dim ≤ 0`: each member of a disjoint open refinement is
clopen, hence functionally open. -/
private lemma c711_dimLE_zero_of_isStronglyZeroDimensional {X : Type u} [TopologicalSpace X]
    (hSZ : IsStronglyZeroDimensional X) : DimLE 0 X := by
  obtain ⟨-, -, href⟩ := hSZ
  intro k U hU
  obtain ⟨m, V, hVcov, hVref, hVdisj⟩ := href k U hU
  have hcov : ⋃ i, V i = univ := hVcov.1
  have hclo : ∀ i, IsClopen (V i) := by
    intro i
    refine ⟨?_, hVcov.2 i⟩
    have hcompl : (V i)ᶜ = ⋃ j, ⋃ (_ : j ≠ i), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        have hx' : x ∈ ⋃ j, V j := by rw [hcov]; exact mem_univ x
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx'
        refine ⟨j, ?_, hj⟩
        rintro rfl
        exact hx hj
      · rintro ⟨j, hji, hxj⟩ hxi
        have hemp := hVdisj j i hji
        have hxint : x ∈ V j ∩ V i := ⟨hxj, hxi⟩
        rw [hemp] at hxint
        exact hxint
    rw [← isOpen_compl_iff, hcompl]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVcov.2 j
  refine ⟨m, V, ⟨hVcov.1, fun i => c711_isFunctionallyOpen_of_isClopen (hclo i)⟩, hVref, ?_⟩
  intro F hF
  ext x
  simp only [mem_iInter, mem_empty_iff_false, iff_false]
  intro hx
  have h1 : 1 < F.card := by omega
  obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.1 h1
  have hxint : x ∈ V a ∩ V b := ⟨hx a ha, hx b hb⟩
  rw [hVdisj a b hab] at hxint
  exact hxint

/-- A normal space with `dim ≤ 0` has level `1` of `IndLargeLEShift`: a Urysohn function separates
`A` from the complement of `V`; the two functionally open sets `{g ≠ 0}` and `{g ≠ 1}` form a cover,
and the disjoint refinement splits into a clopen set between `A` and `V`. -/
private lemma c711_indLargeLEShift_one_of_dimLE_zero {X : Type u} [TopologicalSpace X]
    [NormalSpace X] (hD : DimLE 0 X) : IndLargeLEShift 1 X := by
  rw [c711_indLargeLEShift_one_iff]
  intro A V hA hV hAV
  have hdisjAV : Disjoint Vᶜ A := Set.disjoint_left.2 fun x hxV hxA => hxV (hAV hxA)
  obtain ⟨g, hg0, hg1, -⟩ :=
    exists_continuous_zero_one_of_isClosed (isClosed_compl_iff.2 hV) hA hdisjAV
  have hg0' : ∀ x, x ∉ V → g x = 0 := fun x hx => by simpa using hg0 hx
  have hg1' : ∀ x, x ∈ A → g x = 1 := fun x hx => by simpa using hg1 hx
  let U0 : Set X := (g : X → ℝ) ⁻¹' {0}ᶜ
  let U1 : Set X := (g : X → ℝ) ⁻¹' {1}ᶜ
  have hU0o : IsFunctionallyOpen U0 := isFunctionallyOpen_iff_exists_real.2 ⟨g, g.continuous, rfl⟩
  have hU1o : IsFunctionallyOpen U1 :=
    isFunctionallyOpen_iff_exists_real.2
      ⟨fun x => g x - 1, g.continuous.sub continuous_const, by ext x; simp [U1, sub_eq_zero]⟩
  have hcovU : IsCover ![U0, U1] := by
    refine isCover_iff_forall_exists.2 fun x => ?_
    by_cases hx : g x = 0
    · exact ⟨1, show g x ≠ 1 by rw [hx]; norm_num⟩
    · exact ⟨0, show g x ≠ 0 from hx⟩
  have hUo : ∀ i : Fin 2, IsFunctionallyOpen (![U0, U1] i) := by
    intro i
    fin_cases i
    · exact hU0o
    · exact hU1o
  obtain ⟨m, W, hWcov, hWref, hWord⟩ := hD 2 ![U0, U1] ⟨hcovU, hUo⟩
  have hcovW : ⋃ i, W i = univ := hWcov.1
  have hWo : ∀ i, IsOpen (W i) := fun i => c711_isOpen_of_isFunctionallyOpen (hWcov.2 i)
  have hsplit : ∀ i, W i ⊆ U0 ∨ W i ⊆ U1 := by
    intro i
    obtain ⟨s, hs⟩ := hWref i
    fin_cases s
    · exact Or.inl hs
    · exact Or.inr hs
  have hdisj : ∀ i j, i ≠ j → W i ∩ W j = ∅ := fun i j hij =>
    c711_disjoint_of_orderLE_zero hWord hij
  classical
  let S : Set (Fin m) := {i | W i ⊆ U0}
  have hcover : univ ⊆ (⋃ i ∈ S, W i) ∪ (⋃ i ∈ Sᶜ, W i) := by
    intro x _
    have hx : x ∈ ⋃ i, W i := by rw [hcovW]; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    by_cases hiS : W i ⊆ U0
    · exact Or.inl (mem_iUnion₂.2 ⟨i, hiS, hi⟩)
    · exact Or.inr (mem_iUnion₂.2 ⟨i, hiS, hi⟩)
  have hPQ : Disjoint (⋃ i ∈ S, W i) (⋃ i ∈ Sᶜ, W i) := by
    refine Set.disjoint_left.2 fun x hxP hxQ => ?_
    obtain ⟨i, hiS, hxi⟩ := mem_iUnion₂.1 hxP
    obtain ⟨j, hjS, hxj⟩ := mem_iUnion₂.1 hxQ
    have hij : i ≠ j := fun h => hjS (h ▸ hiS)
    have hx : x ∈ W i ∩ W j := ⟨hxi, hxj⟩
    rw [hdisj i j hij] at hx
    exact hx
  have hPclopen : IsClopen (⋃ i ∈ S, W i) :=
    isClopen_of_disjoint_cover_open hcover
      (isOpen_biUnion fun i _ => hWo i) (isOpen_biUnion fun i _ => hWo i) hPQ
  refine ⟨⋃ i ∈ S, W i, hPclopen, ?_, ?_⟩
  · intro a ha
    by_contra hP
    have hQ : a ∈ ⋃ i ∈ Sᶜ, W i := (hcover (mem_univ a)).resolve_left hP
    obtain ⟨j, hjS, haj⟩ := mem_iUnion₂.1 hQ
    have hjU1 : W j ⊆ U1 := (hsplit j).resolve_left hjS
    have haU1 : a ∈ U1 := hjU1 haj
    have hne : g a ≠ 1 := haU1
    exact hne (hg1' a ha)
  · intro x hx
    obtain ⟨i, hiS, hxi⟩ := mem_iUnion₂.1 hx
    have hsub : W i ⊆ U0 := hiS
    have hxU0 : x ∈ U0 := hsub hxi
    have hne : g x ≠ 0 := hxU0
    by_contra hxV
    exact hne (hg0' x hxV)

/-- Engelking 7.1.11. For a Lindelöf space `X`, the small inductive dimension `ind X` is `0`
exactly when the large inductive dimension `Ind X` is `0`. The hypothesis `IsRegularSpace X` is the
book's standing requirement for `ind` (and, for a Lindelöf space, is exactly what makes `Ind` and `dim`
defined as well). -/
theorem isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ Ind X = ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hreg
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hN : NormalSpace X := inferInstance
  rw [c711_ind_eq_zero_iff, c711_Ind_eq_zero_iff]
  constructor
  · rintro ⟨hI, hne⟩
    have hZ : IsZeroDimensional X :=
      c711_isZeroDimensional_of_indLEShift_one (not_isEmpty_iff.1 hne) ht1 hI
    have hSZ : IsStronglyZeroDimensional X :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hX
    exact ⟨c711_indLargeLEShift_one_of_dimLE_zero (c711_dimLE_zero_of_isStronglyZeroDimensional hSZ), hne⟩
  · rintro ⟨hI, hne⟩
    exact ⟨c711_indLEShift_one_of_indLargeLEShift_one ht1 hI, hne⟩

/-- Engelking 7.1.11. For a Lindelöf space `X`, the large inductive dimension `Ind X` is `0`
exactly when the covering dimension `dim X` is `0`. The hypothesis `IsRegularSpace X` is the
book's scope: `Ind` needs a normal space and `dim` needs a Tychonoff space, and a Lindelöf space
is normal (resp. Tychonoff) exactly when it is regular. -/
theorem isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    Ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) := by
  have hreg : IsRegularSpace X := hX.1
  have ht1 : T1Space X := (isRegularSpace_iff.1 hreg).1
  have hT3 : T3Space X := isRegularSpace_iff_t3Space.1 hreg
  have hLs : LindelofSpace X := (isLindelofSpace_iff_mathlib.1 hX).2
  have hN : NormalSpace X := inferInstance
  rw [c711_Ind_eq_zero_iff, c711_dim_eq_zero_iff]
  constructor
  · rintro ⟨hI, hne⟩
    have hZ : IsZeroDimensional X :=
      c711_isZeroDimensional_of_indLEShift_one (not_isEmpty_iff.1 hne) ht1
        (c711_indLEShift_one_of_indLargeLEShift_one ht1 hI)
    have hSZ : IsStronglyZeroDimensional X :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZ hX
    exact ⟨c711_dimLE_zero_of_isStronglyZeroDimensional hSZ, hne⟩
  · rintro ⟨hD, hne⟩
    exact ⟨c711_indLargeLEShift_one_of_dimLE_zero hD, hne⟩

/-- Engelking 7.1.11. For a Lindelöf space `X`, the small inductive dimension `ind X` is `0`
exactly when the covering dimension `dim X` is `0`. This follows from the two equivalences above
and is stated for convenience. The hypothesis `IsRegularSpace X` is the book's scope, as in the
two equivalences above. -/
theorem isLindelofSpace_ind_eq_zero_iff_dim_eq_zero {X : Type u} [TopologicalSpace X]
    (hX : IsLindelofSpace X) :
    ind X = ((0 : ℤ) : WithTop ℤ) ↔ dim X = ((0 : ℤ) : WithTop ℤ) :=
  (isLindelofSpace_ind_eq_zero_iff_Ind_eq_zero hX).trans
    (isLindelofSpace_Ind_eq_zero_iff_dim_eq_zero hX)

end Engelking
