import Engelking.Glossary.Ch6
import Engelking.Ch1.S1_1.I1_1_10
import Engelking.Ch3.S3_2.I3_2_2
import Engelking.Ch3.S3_2.I3_2_11
import Engelking.Ch6.S6_2.I6_2_1
import Engelking.Ch6.S6_2.I6_2_11
import Engelking.Ch6.S6_2.I6_2_14
import Engelking.Ch6.S6_2.I6_2_17
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary facts

The strategy: the closed subspace `C` of the Cantor cube mapping onto the unit interval `I` (Engelking
3.2.2) is compact and zero-dimensional. A continuous surjection from a compact space onto a Hausdorff
space is closed, hence a quotient mapping. The unit interval is connected, so it is neither
hereditarily disconnected, nor zero-dimensional, nor strongly zero-dimensional. -/

private instance finite_twoPoint : Finite TwoPoint := inferInstanceAs (Finite Bool)

/-- The Cantor cube `D^ℵ₀` is zero-dimensional: products of clopen bases of the two-point factors. -/
private theorem isZeroDimensional_cantorCube_aux :
    IsZeroDimensional (CantorCube.{u} Cardinal.aleph0.{u}) := by
  refine isZeroDimensional_iff.2 ⟨⟨fun _ => (false : TwoPoint)⟩, inferInstance, ?_⟩
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi (T := fun _ : (Cardinal.aleph0.{u}).out => {C : Set TwoPoint | IsClopen C})
      (fun _ => zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 inferInstance))
  rintro S ⟨U, F, hU, rfl⟩
  have hU' : ∀ a ∈ F, IsClopen (U a) := fun a ha => hU a ha
  exact ⟨isClosed_set_pi fun a ha => (hU' a (Finset.mem_coe.1 ha)).isClosed,
    isOpen_set_pi F.finite_toSet fun a ha => (hU' a (Finset.mem_coe.1 ha)).isOpen⟩

/-- An infinite `T₁` space has weight at least `ℵ₀`: a finite base would separate points by finitely
many sets, so the space would be finite. -/
private theorem aleph0_le_weight_aux (Z : Type u) [TopologicalSpace Z] [T1Space Z] [Infinite Z] :
    Cardinal.aleph0 ≤ weight Z := by
  by_contra hlt
  replace hlt := not_le.1 hlt
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := Z)
  rw [← hcard] at hlt
  have hfin : B.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hlt
  have : Finite B := hfin.to_subtype
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  let φ : Z → Set B := fun z => {V : B | z ∈ (V : Set Z)}
  have hinj : Function.Injective φ := by
    intro z w hzw
    by_contra hne
    obtain ⟨V, hV, hzV, hVsub⟩ := hTB.exists_subset_of_mem_open
      (show z ∈ ({w}ᶜ : Set Z) from fun h => hne h) isClosed_singleton.isOpen_compl
    have h1 : (⟨V, hV⟩ : B) ∈ φ z := hzV
    rw [hzw] at h1
    have h2 : w ∈ V := h1
    exact hVsub h2 (Set.mem_singleton w)
  have : Finite Z := Finite.of_injective φ hinj
  exact not_finite Z

/-- The unit interval placed in the universe `u`, of weight `ℵ₀`. -/
private theorem weight_ulift_unitInterval :
    weight (ULift.{u} unitInterval) = Cardinal.aleph0.{u} := by
  apply le_antisymm
  · exact (secondCountable_iff.2 inferInstance : SecondCountable (ULift.{u} unitInterval))
  · have : Infinite unitInterval := (Set.Icc_infinite (zero_lt_one' ℝ)).to_subtype
    exact aleph0_le_weight_aux (ULift.{u} unitInterval)

/-- Engelking 3.2.2 applied to the unit interval: a closed subspace of the Cantor cube maps onto it. -/
private theorem exists_cantor_onto_unitInterval :
    ∃ (C : Set (CantorCube.{u} Cardinal.aleph0.{u})) (f : C → ULift.{u} unitInterval),
      IsClosed C ∧ Continuous f ∧ Function.Surjective f := by
  obtain ⟨C, hC, f, hf, hs⟩ := isContinuousImage_closed_subspace_cantorCube
    (ULift.{u} unitInterval) ⟨inferInstance, inferInstance⟩ Cardinal.aleph0.{u} le_rfl
    weight_ulift_unitInterval
  exact ⟨C, f, hC, hf, hs⟩

/-- A continuous surjection from a compact space onto a Hausdorff space is a quotient mapping. -/
private theorem isQuotientMapping_of_compact {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {Y : Type u} [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) : IsQuotientMapping f :=
  isQuotientMapping_iff.2 ⟨hf, IsClosedMap.isQuotientMap hf.isClosedMap hf hs⟩

/-- A compact Hausdorff zero-dimensional space is strongly zero-dimensional: a finite open cover is
refined by finitely many clopen sets, which we disjointify along a fixed enumeration. -/
private theorem isStronglyZeroDimensional_of_compact {X : Type u} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] (hX : IsZeroDimensional X) : IsStronglyZeroDimensional X := by
  classical
  obtain ⟨hne, ht1, hZ⟩ := isZeroDimensional_iff.1 hX
  have := hZ
  have hBas : TopologicalSpace.IsTopologicalBasis {s : Set X | IsClopen s} := isTopologicalBasis_isClopen
  refine ⟨hne, ⟨ht1, fun x F hF hx => ?_⟩, ?_⟩
  · obtain ⟨f, hf0, hf1, hf01⟩ := exists_continuous_zero_one_of_isClosed
      (isClosed_singleton (x := x)) hF (Set.disjoint_singleton_left.2 hx)
    refine ⟨fun y => ⟨f y, hf01 y⟩, Continuous.subtype_mk f.continuous _, ?_, ?_⟩
    · exact Subtype.ext (by simpa using hf0 (Set.mem_singleton x))
    · intro y hy
      exact Subtype.ext (by simpa using hf1 hy)
  · intro k U hU
    obtain ⟨hcov, hfo⟩ := hU
    have hcov' : ⋃ s, U s = univ := hcov
    have hUo : ∀ s, IsOpen (U s) := by
      intro s
      obtain ⟨g, hg, hgU⟩ := hfo s
      have hcl : IsClosed (U s)ᶜ := by
        rw [hgU]
        exact isClosed_singleton.preimage hg
      exact isClosed_compl_iff.1 hcl
    have hloc : ∀ x : X, ∃ s : Fin k, ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ W ⊆ U s := by
      intro x
      obtain ⟨s, hs⟩ := mem_iUnion.1 (show x ∈ ⋃ s, U s by rw [hcov']; exact mem_univ x)
      obtain ⟨W, hW, hxW, hWU⟩ := hBas.exists_subset_of_mem_open hs (hUo s)
      exact ⟨s, W, hW, hxW, hWU⟩
    choose s W hWc hxW hWU using hloc
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover W (fun x => (hWc x).isOpen)
      (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
    let e := t.equivFin
    let idx : Fin t.card → X := fun j => ((e.symm j : t) : X)
    let L : Fin t.card → Set X := fun j => W (idx j)
    have hLc : ∀ j, IsClopen (L j) := fun j => hWc _
    have hLcov : ∀ x, ∃ j, x ∈ L j := by
      intro x
      have hx : x ∈ ⋃ i ∈ t, W i := ht (mem_univ x)
      obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 hx
      refine ⟨e ⟨i, hi⟩, ?_⟩
      have hidx : idx (e ⟨i, hi⟩) = i := by simp [idx]
      show x ∈ W (idx (e ⟨i, hi⟩))
      rw [hidx]
      exact hxi
    let D : Fin t.card → Set X := fun j =>
      L j ∩ ⋂ i ∈ Finset.univ.filter (fun i : Fin t.card => i < j), (L i)ᶜ
    have hmemD : ∀ j x, x ∈ D j ↔ x ∈ L j ∧ ∀ i : Fin t.card, i < j → x ∉ L i := by
      intro j x
      simp [D]
    have hDo : ∀ j, IsOpen (D j) := fun j =>
      (hLc j).isOpen.inter (isOpen_biInter_finset fun i _ => (hLc i).compl.isOpen)
    have hDcov : ∀ x, ∃ j, x ∈ D j := by
      intro x
      obtain ⟨j0, hj0⟩ := hLcov x
      have hS : (Finset.univ.filter (fun j : Fin t.card => x ∈ L j)).Nonempty :=
        ⟨j0, by simp [hj0]⟩
      refine ⟨(Finset.univ.filter (fun j : Fin t.card => x ∈ L j)).min' hS, ?_⟩
      rw [hmemD]
      refine ⟨?_, fun i hi hxi => ?_⟩
      · have hm := Finset.min'_mem _ hS
        exact (Finset.mem_filter.1 hm).2
      · have hmem : i ∈ Finset.univ.filter (fun j : Fin t.card => x ∈ L j) := by
          simp [hxi]
        exact absurd (Finset.min'_le _ i hmem) (not_le.2 hi)
    have hDdisj : ∀ i j : Fin t.card, i ≠ j → D i ∩ D j = ∅ := by
      intro i j hij
      rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxi, hxj⟩
      rcases lt_or_gt_of_ne hij with h | h
      · exact ((hmemD j x).1 hxj).2 i h ((hmemD i x).1 hxi).1
      · exact ((hmemD i x).1 hxi).2 j h ((hmemD j x).1 hxj).1
    refine ⟨t.card, D, ⟨eq_univ_of_forall fun x => mem_iUnion.2 (hDcov x), hDo⟩, ?_, hDdisj⟩
    intro j
    exact ⟨s (idx j), fun x hx => hWU (idx j) ((hmemD j x).1 hx).1⟩

/-- The unit interval placed in the universe `u` is connected, being a continuous image of `I`. -/
private instance connectedSpace_ulift_unitInterval :
    ConnectedSpace (ULift.{u} unitInterval) :=
  Function.Surjective.connectedSpace Homeomorph.ulift.symm.surjective
    Homeomorph.ulift.symm.continuous

/-- The unit interval (as `ULift`) is not hereditarily disconnected: it is connected and nontrivial. -/
private theorem not_totallyDisconnectedSpace_ulift :
    ¬ TotallyDisconnectedSpace (ULift.{u} unitInterval) := by
  intro h
  have hsub := hereditarilyDisconnected_iff.1 h univ isPreconnected_univ
  have h01 := hsub (mem_univ (ULift.up (0 : unitInterval))) (mem_univ (ULift.up (1 : unitInterval)))
  have := congrArg (fun y : ULift.{u} unitInterval => ((y.down : unitInterval) : ℝ)) h01
  norm_num at this

/-- The unit interval (as `ULift`) is not zero-dimensional: a clopen basic set around `0` inside
`[0, 1/2)` would be the whole connected space. -/
private theorem not_isZeroDimensional_ulift : ¬ IsZeroDimensional (ULift.{u} unitInterval) := by
  rintro ⟨-, -, B, hB, hcl⟩
  have hTB := isBase_iff_isTopologicalBasis.1 hB
  have hU : IsOpen {y : ULift.{u} unitInterval | ((y.down : unitInterval) : ℝ) < 1 / 2} :=
    isOpen_lt (continuous_subtype_val.comp Homeomorph.ulift.continuous) continuous_const
  have h0 : ULift.up (0 : unitInterval) ∈
      {y : ULift.{u} unitInterval | ((y.down : unitInterval) : ℝ) < 1 / 2} := by
    show ((0 : unitInterval) : ℝ) < 1 / 2
    norm_num
  obtain ⟨V, hV, hxV, hVU⟩ := hTB.exists_subset_of_mem_open h0 hU
  have hVu : V = univ := (hcl V hV).eq_univ ⟨_, hxV⟩
  have h1 : ULift.up (1 : unitInterval) ∈ V := by
    rw [hVu]
    exact mem_univ _
  have := hVU h1
  norm_num [Set.mem_ofPred_eq] at this

/-- The unit interval (as `ULift`) is not strongly zero-dimensional: the cover by `{φ < 2/3}` and
`{1/3 < φ}` has no disjoint open refinement, since a disjoint open cover of a connected space has a
member that is the whole space. -/
private theorem not_isStronglyZeroDimensional_ulift :
    ¬ IsStronglyZeroDimensional (ULift.{u} unitInterval) := by
  rintro ⟨-, -, href⟩
  let φ : ULift.{u} unitInterval → ℝ := fun y => ((y.down : unitInterval) : ℝ)
  have hφ : Continuous φ := continuous_subtype_val.comp Homeomorph.ulift.continuous
  let A : Fin 2 → Set (ULift.{u} unitInterval) :=
    ![{y | φ y < 2 / 3}, {y | 1 / 3 < φ y}]
  have hA0 : IsFunctionallyOpen (A 0) := by
    refine isFunctionallyClosed_iff_exists_real.2 ⟨fun y => max 0 (2 / 3 - φ y), ?_, ?_⟩
    · exact continuous_const.max (continuous_const.sub hφ)
    · ext y
      simp only [A, Matrix.cons_val_zero, mem_compl_iff, mem_ofPred_eq, mem_preimage,
        mem_singleton_iff]
      constructor
      · intro h
        exact max_eq_left (by linarith [not_lt.1 h])
      · intro h hlt
        have := le_max_right (0 : ℝ) (2 / 3 - φ y)
        linarith
  have hA1 : IsFunctionallyOpen (A 1) := by
    refine isFunctionallyClosed_iff_exists_real.2 ⟨fun y => max 0 (φ y - 1 / 3), ?_, ?_⟩
    · exact continuous_const.max (hφ.sub continuous_const)
    · ext y
      simp only [A, Matrix.cons_val_one, Matrix.cons_val_zero, mem_compl_iff, mem_ofPred_eq,
        mem_preimage, mem_singleton_iff]
      constructor
      · intro h
        exact max_eq_left (by linarith [not_lt.1 h])
      · intro h hlt
        have := le_max_right (0 : ℝ) (φ y - 1 / 3)
        linarith
  have hcov : ⋃ s, A s = univ := by
    refine eq_univ_of_forall fun y => mem_iUnion.2 ?_
    by_cases hy : φ y < 2 / 3
    · exact ⟨0, show φ y < 2 / 3 from hy⟩
    · exact ⟨1, show 1 / 3 < φ y by linarith [not_lt.1 hy]⟩
  have hfo : ∀ s : Fin 2, IsFunctionallyOpen (A s) := by
    intro s
    fin_cases s
    · exact hA0
    · exact hA1
  obtain ⟨m, V, ⟨hVcov, hVo⟩, hVref, hVdisj⟩ := href 2 A ⟨hcov, hfo⟩
  have hVcov' : ⋃ j, V j = univ := hVcov
  obtain ⟨j0, hj0⟩ := mem_iUnion.1
    (show ULift.up (0 : unitInterval) ∈ ⋃ j, V j by rw [hVcov']; exact mem_univ _)
  have hcompl : IsOpen (V j0)ᶜ := by
    have hEq : (V j0)ᶜ = ⋃ j, ⋃ (_ : j ≠ j0), V j := by
      ext x
      simp only [mem_compl_iff, mem_iUnion, exists_prop]
      constructor
      · intro hx
        have hx' : x ∈ ⋃ j, V j := by rw [hVcov']; exact mem_univ x
        obtain ⟨j, hj⟩ := mem_iUnion.1 hx'
        exact ⟨j, fun hjj => hx (hjj ▸ hj), hj⟩
      · rintro ⟨j, hjne, hxj⟩ hx
        exact Set.eq_empty_iff_forall_notMem.1 (hVdisj j j0 hjne) x ⟨hxj, hx⟩
    rw [hEq]
    exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVo j
  have hclosed : IsClosed (V j0) := isOpen_compl_iff.1 hcompl
  have hcl : IsClopen (V j0) := ⟨hclosed, hVo j0⟩
  have hall : V j0 = univ := hcl.eq_univ ⟨_, hj0⟩
  obtain ⟨s, hs⟩ := hVref j0
  have ha : ULift.up (0 : unitInterval) ∈ A s := hs (by rw [hall]; exact mem_univ _)
  have hb : ULift.up (1 : unitInterval) ∈ A s := hs (by rw [hall]; exact mem_univ _)
  fin_cases s
  · norm_num [A, φ] at hb
  · norm_num [A, φ] at ha

/-- A nonempty-surjectivity helper: the source of a surjection onto `ULift I` is nonempty. -/
private theorem nonempty_of_surj {C : Set (CantorCube.{u} Cardinal.aleph0.{u})}
    {f : C → ULift.{u} unitInterval} (hs : Function.Surjective f) : C.Nonempty := by
  obtain ⟨c, -⟩ := hs (ULift.up (0 : unitInterval))
  exact ⟨c.1, c.2⟩

/-- Engelking 6.2.D.quotient-not-preserved. Hereditary disconnectedness is not preserved by quotient
mappings: there are a hereditarily disconnected space `X`, a space `Y` and a quotient mapping
`f : X → Y` such that `Y` is not hereditarily disconnected. -/
theorem exists_quotient_not_totallyDisconnectedSpace :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      TotallyDisconnectedSpace X ∧ IsQuotientMapping f ∧ ¬ TotallyDisconnectedSpace Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    totallyDisconnectedSpace_of_isZeroDimensional hZ, isQuotientMapping_of_compact hf hs,
    not_totallyDisconnectedSpace_ulift⟩

/-- Engelking 6.2.D.quotient-not-preserved. Zero-dimensionality is not preserved by quotient
mappings: there are a zero-dimensional space `X`, a space `Y` and a quotient mapping `f : X → Y`
such that `Y` is not zero-dimensional. -/
theorem exists_quotient_not_isZeroDimensional :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      IsZeroDimensional X ∧ IsQuotientMapping f ∧ ¬ IsZeroDimensional Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    hZ, isQuotientMapping_of_compact hf hs, not_isZeroDimensional_ulift⟩

/-- Engelking 6.2.D.quotient-not-preserved. Strong zero-dimensionality is not preserved by quotient
mappings: there are a strongly zero-dimensional space `X`, a space `Y` and a quotient mapping
`f : X → Y` such that `Y` is not strongly zero-dimensional. -/
theorem exists_quotient_not_isStronglyZeroDimensional :
    ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
      IsStronglyZeroDimensional X ∧ IsQuotientMapping f ∧ ¬ IsStronglyZeroDimensional Y := by
  obtain ⟨C, f, hC, hf, hs⟩ := exists_cantor_onto_unitInterval
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hZ : IsZeroDimensional C :=
    isZeroDimensional_subtype_of_isZeroDimensional isZeroDimensional_cantorCube_aux C
      (nonempty_of_surj hs)
  exact ⟨C, inferInstance, ULift.{u} unitInterval, inferInstance, f,
    isStronglyZeroDimensional_of_compact hZ, isQuotientMapping_of_compact hf hs,
    not_isStronglyZeroDimensional_ulift⟩

end Engelking
