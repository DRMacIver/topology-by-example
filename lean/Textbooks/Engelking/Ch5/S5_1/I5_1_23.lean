import Engelking.Glossary.Ch5
import Engelking.Ch2.S2_3.I2_3_18
import Engelking.Ch2.S2_3.I2_3_20
import Engelking.Ch5.S5_1.I5_1_22
import Engelking.Ch5.S5_1.I5_1_D_X_M_normal
open Set Topology
namespace Engelking

universe u
universe v

/-! ### Bing's example (5.1.23)

The local constructions below follow the book's notation: `D(𝔠)` is the discrete space of cardinality
`𝔠`, `D` is the two-point discrete space `TwoPoint`, `𝓕` is the family of all mappings `D(𝔠) → D`,
`D^{2^𝔠}` is the product `∏_{f∈𝓕} D_f` with `D_f = D`, and `M` is the image of the diagonal `F`. -/

-- LOCAL DEF: the discrete space `D(𝔠)` of cardinality `𝔠`.
/-- Engelking 5.1.23. LOCAL DEF: the discrete space `D(𝔠)` of cardinality `𝔠`. -/
abbrev BingBase : Type u := DiscreteSpace (Cardinal.continuum.{u})

-- LOCAL DEF: the family `𝓕` of all mappings `D(𝔠) → D` (not necessarily continuous).
/-- Engelking 5.1.23. LOCAL DEF: the family `𝓕` of all mappings `D(𝔠) → D`. -/
abbrev BingFamily : Type u := BingBase → TwoPoint

-- LOCAL DEF: the product `D^{2^𝔠} = ∏_{f∈𝓕} D_f`, with `D_f = D`, with the product topology.
/-- Engelking 5.1.23. LOCAL DEF: the product `∏_{f∈𝓕} D_f`, where each `D_f` is `D`. -/
abbrev BingProduct : Type u := ∀ _f : BingFamily, TwoPoint

/-- Engelking 5.1.23. LOCAL DEF: the value `1` of the two-point space `D`. -/
def bingOne : TwoPoint := true

/-- Engelking 5.1.23. LOCAL DEF: the value `0` of the two-point space `D`. -/
def bingZero : TwoPoint := false

/-- Engelking 5.1.23. LOCAL DEF: the diagonal `F = △_{f∈𝓕} f : D(𝔠) → ∏_{f∈𝓕} D_f`. -/
def bingDiagonal : BingBase → BingProduct :=
  diagonalMap (X := BingBase) (Y := fun _ : BingFamily => TwoPoint) (fun f => f)

/-- Engelking 5.1.23. LOCAL DEF: the subspace `M = F(D(𝔠))` of the product. -/
abbrev bingM : Set BingProduct := Set.range bingDiagonal

-- LOCAL DEF: the indicator `f_A` of a set `A ⊆ D(𝔠)`.
open Classical in
/-- Engelking 5.1.23. LOCAL DEF: the indicator `f_A : D(𝔠) → D` of a set `A ⊆ D(𝔠)`, with `f_A(x) = 1`
for `x ∈ A` and `f_A(x) = 0` for `x ∉ A`. -/
noncomputable def bingIndicator (A : Set BingBase) : BingFamily :=
  fun x => if x ∈ A then bingOne else bingZero

/-- Engelking 5.1.23. LOCAL DEF: the open set `U = p_{f_A}^{-1}(1)` of the product. -/
def bingU (A : Set BingBase) : Set BingProduct :=
  {p | p (bingIndicator A) = bingOne}

/-- Engelking 5.1.23. LOCAL DEF: the open set `V = p_{f_A}^{-1}(0)` of the product. -/
def bingV (A : Set BingBase) : Set BingProduct :=
  {p | p (bingIndicator A) = bingZero}

-- Helper: the two values of `D` are different.
private lemma bingOne_ne_bingZero : bingOne ≠ bingZero := fun h =>
  Bool.noConfusion (show (true : Bool) = false from h)

-- Helper: the indicator of `A` takes the value `1` on `A`.
private lemma bingIndicator_of_mem {A : Set BingBase} {x : BingBase} (h : x ∈ A) :
    bingIndicator A x = bingOne := by
  unfold bingIndicator
  simp [h]

-- Helper: the indicator of `A` takes the value `0` off `A`.
private lemma bingIndicator_of_not_mem {A : Set BingBase} {x : BingBase} (h : x ∉ A) :
    bingIndicator A x = bingZero := by
  unfold bingIndicator
  simp [h]

-- Helper: evaluation at a coordinate is continuous, so its level sets over the discrete `D` are open.
private lemma isOpen_eval_eq (g : BingFamily) (c : TwoPoint) :
    IsOpen {p : BingProduct | p g = c} := by
  have h : IsOpen ((fun p : BingProduct => p g) ⁻¹' ({c} : Set TwoPoint)) :=
    IsOpen.preimage (continuous_apply g) (isOpen_discrete _)
  exact h

/-- Engelking 5.1.23 (the diagonal `F` is a homeomorphic embedding; the book cites Theorem 2.3.20). -/
theorem bingDiagonal_isEmbedding : Topology.IsEmbedding bingDiagonal := by
  have hsep : FamilySeparatesPoints (fun g : BingFamily => g) := fun x y hxy =>
    ⟨bingIndicator {x}, by
      show bingIndicator {x} x ≠ bingIndicator {x} y
      rw [bingIndicator_of_mem (mem_singleton x),
        bingIndicator_of_not_mem (fun h => hxy (mem_singleton_iff.1 h).symm)]
      exact bingOne_ne_bingZero⟩
  have hsepc : FamilySeparatesPointsAndClosedSets (fun g : BingFamily => g) := by
    intro x F hF hxF
    refine ⟨bingIndicator {x}, fun hmem => ?_⟩
    have hsub : (fun g : BingFamily => g) (bingIndicator {x}) '' F ⊆ {bingZero} := by
      rintro _ ⟨y, hy, rfl⟩
      exact mem_singleton_iff.2 (bingIndicator_of_not_mem (fun h => hxF ((mem_singleton_iff.1 h) ▸ hy)))
    have hcl := closure_minimal hsub (isClosed_discrete _)
    have h1 : bingIndicator {x} x = bingOne := bingIndicator_of_mem (mem_singleton x)
    have h2 : bingIndicator {x} x ∈ ({bingZero} : Set TwoPoint) := hcl hmem
    exact bingOne_ne_bingZero (h1.symm.trans (mem_singleton_iff.1 h2))
  exact isEmbedding_diagonalMap_of_familySeparatesPointsAndClosedSets (fun g : BingFamily => g)
    (fun _ => continuous_of_discreteTopology) hsep hsepc

/-- Engelking 5.1.23 (the family `𝓕` has cardinality `2^𝔠`). -/
theorem mk_bingFamily : Cardinal.mk BingFamily = 2 ^ Cardinal.continuum.{u} := by
  have h2 : Cardinal.mk TwoPoint = 2 := Cardinal.mk_bool
  rw [Cardinal.mk_arrow, h2, mk_discreteSpace]
  simp

/-- Engelking 5.1.23 (the sets `U`, `V` built from the indicator of `A = F^{-1}(A₁)` satisfy condition (8)
for the disjoint closed subsets `A₁`, `B₁` of `M`: they are open, `A₁ ⊆ U`, `B₁ ⊆ V`, and `U ∩ V = ∅`). -/
theorem bing_sets_satisfy_eight (A₁ B₁ : Set ↥bingM) (hA₁ : IsClosed A₁) (hB₁ : IsClosed B₁)
    (hAB : Disjoint A₁ B₁) :
    IsOpen (bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) ∧
    IsOpen (bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) ∧
    Subtype.val '' A₁ ⊆ bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∧
    Subtype.val '' B₁ ⊆ bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∧
    bingU (Set.rangeFactorization bingDiagonal ⁻¹' A₁) ∩
      bingV (Set.rangeFactorization bingDiagonal ⁻¹' A₁) = ∅ := by
  -- the closedness hypotheses are not needed for these four facts
  have _ := hA₁
  have _ := hB₁
  -- every point of `M` is the image of some point of `D(𝔠)` under the range factorization
  have hfac : ∀ a : ↥bingM, ∃ x : BingBase, Set.rangeFactorization bingDiagonal x = a := by
    intro a
    obtain ⟨x, hx⟩ := a.2
    exact ⟨x, Subtype.ext hx⟩
  refine ⟨isOpen_eval_eq _ _, isOpen_eval_eq _ _, ?_, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    obtain ⟨x, hx⟩ := hfac a
    subst hx
    exact bingIndicator_of_mem ha
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨x, hx⟩ := hfac b
    subst hx
    exact bingIndicator_of_not_mem (fun hxA => disjoint_left.mp hAB hxA hb)
  · ext p
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro h1 h2
    have h1' : p (bingIndicator (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) = bingOne := h1
    have h2' : p (bingIndicator (Set.rangeFactorization bingDiagonal ⁻¹' A₁)) = bingZero := h2
    exact bingOne_ne_bingZero (h1'.symm.trans h2')

/-- Engelking 5.1.23 (the space `X = D^{2^𝔠}_M` is normal, by Example 5.1.22). -/
theorem bingSpace_isNormalSpace : IsNormalSpace (ModifiedSpace BingProduct bingM) := by
  refine isNormalSpace_modifiedSpace_of_separated_closed_subsets inferInstance
    (fun A₁ B₁ hA hB hAB => ?_)
  obtain ⟨h1, h2, h3, h4, h5⟩ :=
    bing_sets_satisfy_eight A₁ B₁ hA hB (disjoint_iff_inter_eq_empty.2 hAB)
  exact ⟨_, _, h1, h2, h3, h4, h5⟩

-- Helper: a point of `M` lying in `U(\{x₀\})` (the indicator of `{x₀}` is `1` there) is `F(x₀)`.
private lemma eq_of_mem_bingU_singleton {x₀ s : BingBase} (h : bingDiagonal s ∈ bingU {x₀}) :
    s = x₀ := by
  have h' : bingIndicator {x₀} s = bingOne := h
  by_contra hne
  exact bingOne_ne_bingZero (h'.symm.trans
    (bingIndicator_of_not_mem (fun h2 => hne (mem_singleton_iff.1 h2))))

-- Auxiliary statement at an arbitrary universe; the theorem below is an instance of it.
private theorem bing_not_isCollectionwiseNormal_aux :
    ¬ IsCollectionwiseNormal (ModifiedSpace BingProduct.{v} bingM.{v}) := by
  rintro ⟨hT1, hcwn⟩
  -- the one-point subsets `{F(x)}` of `M`
  have hclosed : ∀ x : BingBase.{v},
      IsClosed ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} : Set (ModifiedSpace BingProduct.{v} bingM.{v})) :=
    fun x => isClosed_singleton
  -- this family is discrete in `X_M`
  have hdisc : DiscreteFamily (fun x : BingBase.{v} =>
      ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} : Set (ModifiedSpace BingProduct.{v} bingM.{v}))) := by
    intro y
    by_cases hy : (y : BingProduct.{v}) ∈ bingM.{v}
    · obtain ⟨x₀, hx₀⟩ := hy
      refine ⟨bingU.{v} {x₀}, And.intro ?_ ?_, ?_⟩
      · exact @isOpen_modified_of_isOpen BingProduct.{v} _ bingM.{v} (bingU.{v} {x₀})
          (isOpen_eval_eq (bingIndicator {x₀}) bingOne)
      · rw [← hx₀]
        exact bingIndicator_of_mem (mem_singleton x₀)
      · have hsub : ∀ s : BingBase.{v},
            (bingU.{v} {x₀} ∩ ({toModifiedSpace bingM.{v} (bingDiagonal.{v} s)} :
              Set (ModifiedSpace BingProduct.{v} bingM.{v}))).Nonempty → s = x₀ := by
          rintro s ⟨z, hz1, hz2⟩
          rw [mem_singleton_iff.1 hz2] at hz1
          exact eq_of_mem_bingU_singleton hz1
        intro s hs t ht
        rw [hsub s hs, hsub t ht]
    · refine ⟨(bingM.{v})ᶜ, And.intro (isOpen_subset_compl_modifiedTopology bingM.{v} _ subset_rfl) hy, ?_⟩
      intro s hs t ht
      exfalso
      obtain ⟨z, hz1, hz2⟩ := hs
      rw [mem_singleton_iff.1 hz2] at hz1
      exact hz1 (mem_range_self s)
  obtain ⟨V, hVo, hFV, hVdisc⟩ := hcwn BingBase.{v}
    (fun x : BingBase.{v} => ({toModifiedSpace bingM.{v} (bingDiagonal.{v} x)} :
      Set (ModifiedSpace BingProduct.{v} bingM.{v}))) hclosed hdisc
  -- the sets `V x` are pairwise disjoint: a point in two of them has a neighbourhood meeting both
  have hdisjV : ∀ x x' : BingBase.{v}, x ≠ x' → Disjoint (V x) (V x') := by
    intro x x' hne
    rw [Set.disjoint_left]
    intro z hz hz'
    obtain ⟨W, hW, hsub⟩ := hVdisc z
    exact hne (hsub ⟨z, hW.2, hz⟩ ⟨z, hW.2, hz'⟩)
  -- write each `V x` as `U x ∪ K x` with `U x` open in the product and `K x ⊆ M ᶜ`
  have hex : ∀ x : BingBase.{v}, ∃ U : Set BingProduct.{v}, IsOpen U ∧
      ∃ K : Set BingProduct.{v}, K ⊆ bingMᶜ ∧ V x = U ∪ K := fun x => hVo x
  choose U hUo K hK hVeq using hex
  have hUV : ∀ x, U x ⊆ V x := fun x => by
    rw [hVeq x]
    exact subset_union_left
  -- `F(x)` lies in `U x`, since it lies in `M` and so not in `K x`
  have hmemU : ∀ x : BingBase.{v}, bingDiagonal.{v} x ∈ U x := by
    intro x
    have h1 : toModifiedSpace bingM.{v} (bingDiagonal.{v} x) ∈ V x := hFV x (mem_singleton _)
    rw [hVeq x] at h1
    rcases h1 with h | h
    · exact h
    · exact ((hK x h) (mem_range_self x)).elim
  have hdisjU : ∀ x x' : BingBase.{v}, x ≠ x' → Disjoint (U x) (U x') :=
    fun x x' hne => (hdisjV x x' hne).mono (hUV x) (hUV x')
  -- the factors are lifted to `Type u` so that the Cardinal lemma of 2.3.18 applies; `e` undoes the lift
  have hsepU : Separable (ULift.{v} TwoPoint) := by
    have : Countable (ULift.{v} TwoPoint) := Countable.of_equiv Bool (Equiv.ulift (α := TwoPoint)).symm
    exact Engelking.separable_iff.2 inferInstance
  let e : (∀ _ : BingFamily.{v}, ULift.{v} TwoPoint) ≃ₜ BingProduct.{v} :=
    Homeomorph.piCongrRight (fun _ : BingFamily.{v} => (Homeomorph.ulift : ULift.{v} TwoPoint ≃ₜ TwoPoint))
  have hcount : Countable BingBase.{v} :=
    countable_index_of_pairwise_disjoint_nonempty_open_in_separable_pi.{v} (S := BingFamily.{v})
      (X := fun _ => ULift.{v} TwoPoint) (fun _ => hsepU) (ι := BingBase.{v})
      (fun x : BingBase.{v} => e ⁻¹' U x)
      (fun x : BingBase.{v} => (hUo x).preimage e.continuous)
      (fun x : BingBase.{v} => ⟨e.symm (bingDiagonal.{v} x), by
        simp only [mem_preimage, Homeomorph.apply_symm_apply]
        exact hmemU x⟩)
      (fun x x' hne => (hdisjU x x' hne).preimage e)
  have hle : Cardinal.mk BingBase.{v} ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.mpr hcount
  rw [mk_discreteSpace] at hle
  exact (not_le.mpr Cardinal.aleph0_lt_continuum) hle


/-- Engelking 5.1.23 (the space `X = D^{2^𝔠}_M` is not collectionwise normal). -/
theorem bingSpace_not_isCollectionwiseNormal :
    ¬ IsCollectionwiseNormal (ModifiedSpace BingProduct bingM) :=
  bing_not_isCollectionwiseNormal_aux

end Engelking
