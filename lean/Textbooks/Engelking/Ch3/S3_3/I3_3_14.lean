import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_3.I2_3_36
import Engelking.Ch3.S3_3.I3_3_13
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_1.I3_1_27_a
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the space A(ℵ₀) of Example 1.4.20 (built as in 1.1.8 on a set of cardinality ℵ₀).
-- A type synonym for `ℕ`, so that its topology is not confused with the usual one on `ℕ`.
/-- Engelking 3.3.14. Local construction: the set `ℕ`, regarded as the space `A(ℵ₀)`. -/
def AlexA0 : Type := ℕ

/-- Engelking 3.3.14. Local construction: the accumulation point `x₀ = 0` of `AlexA0`. -/
def AlexA0.x0 : AlexA0 := (0 : ℕ)

/-- Engelking 3.3.14. Local construction: `AlexA0` carries the cofinite-at-a-point topology of
1.1.8, with the point `x₀`. -/
instance : TopologicalSpace AlexA0 := cofiniteAtPoint (0 : ℕ)

-- LOCAL DEF: the space A(𝔠) of Example 1.4.20 (built as in 1.1.8 on a set of cardinality 𝔠).
-- A type synonym for `ℝ`, so that its topology is not confused with the usual one on `ℝ`.
/-- Engelking 3.3.14. Local construction: the set `ℝ`, regarded as the space `A(𝔠)`. -/
def AlexAc : Type := ℝ

/-- Engelking 3.3.14. Local construction: the accumulation point `y₀ = 0` of `AlexAc`. -/
def AlexAc.y0 : AlexAc := (0 : ℝ)

/-- Engelking 3.3.14. Local construction: `AlexAc` carries the cofinite-at-a-point topology of
1.1.8, with the point `y₀`. -/
instance : TopologicalSpace AlexAc := cofiniteAtPoint (0 : ℝ)

-- LOCAL DEF: the space Z of Example 2.3.36, the product `A(ℵ₀) × A(𝔠)` with the point `(x₀, y₀)` removed.
/-- Engelking 3.3.14. Local construction: the set `Z = X × Y ∖ {(x₀, y₀)}` of Example 2.3.36, as a
subset of the product of `AlexA0` and `AlexAc`. -/
def exampleZ' : Set (AlexA0 × AlexAc) := {(AlexA0.x0, AlexAc.y0)}ᶜ

/-- Auxiliary: a cofinite-at-a-point topology is Hausdorff. -/
private theorem cof_t2 {X : Type} (x₀ : X) : @T2Space X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  refine ⟨?_⟩
  intro x y hxy
  by_cases hx : x = x₀
  · refine ⟨{y}ᶜ, {y}, ?_, ?_, mem_compl_singleton_iff.2 hxy, mem_singleton y, disjoint_compl_left⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton y))
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hxy (hx.trans (mem_singleton_iff.1 h)))
  · refine ⟨{x}, {x}ᶜ, ?_, ?_, mem_singleton x, mem_compl_singleton_iff.2 (Ne.symm hxy), disjoint_compl_right⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))

/-- Auxiliary: a cofinite-at-a-point topology is compact. -/
private theorem cof_compact {X : Type} (x₀ : X) : @CompactSpace X (cofiniteAtPoint x₀) := by
  let : TopologicalSpace X := cofiniteAtPoint x₀
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨i0, hi0⟩ := mem_iUnion.1 (hcov (mem_univ x₀))
  have hfin : (U i0)ᶜ.Finite := by
    rcases (isOpen_cofiniteAtPoint_iff x₀ (U i0)).1 (hU i0) with h | h
    · exact absurd hi0 h
    · exact h
  choose g hg using fun x : X => mem_iUnion.1 (hcov (mem_univ x))
  classical
  refine ⟨insert i0 (hfin.toFinset.image g), ?_⟩
  intro y _
  by_cases hy : y ∈ U i0
  · exact mem_iUnion₂.2 ⟨i0, Finset.mem_insert_self _ _, hy⟩
  · exact mem_iUnion₂.2 ⟨g y, Finset.mem_insert_of_mem (Finset.mem_image_of_mem g (hfin.mem_toFinset.2 hy)), hg y⟩

private theorem alexA0_t2 : T2Space AlexA0 := cof_t2 (0 : ℕ)
private theorem alexA0_compact : CompactSpace AlexA0 := cof_compact (0 : ℕ)
private theorem alexAc_t2 : T2Space AlexAc := cof_t2 (0 : ℝ)
private theorem alexAc_compact : CompactSpace AlexAc := cof_compact (0 : ℝ)

/-- Auxiliary: an open subset of a compact Hausdorff space is locally compact (Engelking's sense). -/
private theorem isLocallyCompact_of_isOpen_compact {P : Type*} [TopologicalSpace P]
    [CompactSpace P] [T2Space P] {Z : Set P} (hZ : IsOpen Z) : IsLocallyCompactSpace ↥Z := by
  have : WeaklyLocallyCompactSpace P := inferInstance
  have : LocallyCompactSpace P := WeaklyLocallyCompactSpace.locallyCompactSpace
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 hZ.locallyCompactSpace

/-- Engelking 3.3.14. Every discrete space is locally compact. -/
theorem isLocallyCompactSpace_of_discreteTopology {X : Type u} [TopologicalSpace X]
    [DiscreteTopology X] : IsLocallyCompactSpace X := by
  intro x
  refine ⟨{x}, ⟨isOpen_discrete _, mem_singleton x⟩, ?_⟩
  rw [(isClosed_discrete _).closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩

/-- Engelking 3.3.14. The real line is locally compact. -/
theorem isLocallyCompactSpace_real : IsLocallyCompactSpace ℝ :=
  isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Engelking 3.3.14. The real line is homeomorphic to the open interval `(-1, 1)`. -/
theorem homeomorphic_real_Ioo_neg_one_one : Homeomorphic ℝ ↥(Ioo (-1 : ℝ) 1) :=
  homeomorphic_iff_nonempty.2 ⟨(orderIsoIooNegOneOne ℝ).toHomeomorph⟩

/-- Engelking 3.3.14. The open interval `(-1, 1)` is an open subspace of `[-1, 1]`. -/
theorem isOpen_Ioo_neg_one_one_in_Icc :
    IsOpen (Subtype.val ⁻¹' Ioo (-1 : ℝ) 1 : Set ↥(Icc (-1 : ℝ) 1)) :=
  isOpen_Ioo.preimage continuous_subtype_val

/-- Engelking 3.3.14. The closed interval `[-1, 1]` is a compact space. -/
theorem isCompactSpace_Icc_neg_one_one : IsCompactSpace ↥(Icc (-1 : ℝ) 1) :=
  isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_Icc⟩

/-- Engelking 3.3.14. Euclidean `n`-space `ℝⁿ` is locally compact, for every `n`. -/
theorem isLocallyCompactSpace_fin_pi_real (n : ℕ) : IsLocallyCompactSpace (Fin n → ℝ) :=
  isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Auxiliary: the point `ω₁` of the ordinal space `W`. -/
private noncomputable def ordW1 : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

/-- Auxiliary: `W₀` is open in `W`, being the complement of the point `ω₁`. -/
private theorem isOpen_ordinalW0_aux : IsOpen ordinalW0 := by
  have := ordinalW_t2Space
  have h : ordinalW0 = {ordW1}ᶜ := by
    ext x
    constructor
    · intro h hx
      exact h (congrArg Subtype.val (mem_singleton_iff.1 hx))
    · intro h hx
      exact h (mem_singleton_iff.2 (Subtype.ext hx))
  rw [h]
  exact isOpen_compl_singleton

/-- Engelking 3.3.14. The space `W₀` of all countable ordinal numbers is locally compact. -/
theorem isLocallyCompactSpace_ordinalW0 : IsLocallyCompactSpace ↥ordinalW0 := by
  have := ordinalW_t2Space
  have hc := isCompactSpace_iff.1 ordinalW_isCompactSpace
  have := hc.2
  exact isLocallyCompact_of_isOpen_compact isOpen_ordinalW0_aux

/-- Engelking 3.3.14. The product `A(ℵ₀) × A(𝔠)` is a compact space. -/
theorem isCompactSpace_alexA0_prod_alexAc : IsCompactSpace (AlexA0 × AlexAc) := by
  have := alexA0_t2
  have := alexAc_t2
  have := alexA0_compact
  have := alexAc_compact
  exact isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is an open subset of `A(ℵ₀) × A(𝔠)`. -/
theorem isOpen_exampleZ : IsOpen exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  unfold exampleZ'
  exact isOpen_compl_singleton

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is locally compact. -/
theorem isLocallyCompactSpace_exampleZ : IsLocallyCompactSpace ↥exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  have := alexA0_compact
  have := alexAc_compact
  exact isLocallyCompact_of_isOpen_compact isOpen_exampleZ

/-- Engelking 3.3.14. The space `Z` of Example 2.3.36 is not normal. This makes `Z` an example of a
non-normal locally compact space. -/
theorem not_isNormalSpace_exampleZ' : ¬ IsNormalSpace ↥exampleZ' := by
  have := alexA0_t2
  have := alexAc_t2
  have : Infinite AlexA0 := inferInstanceAs (Infinite ℕ)
  rintro ⟨-, hN⟩
  have memZ : ∀ (a : AlexA0) (b : AlexAc), (a, b) ∈ exampleZ' ↔
      ¬ (a = AlexA0.x0 ∧ b = AlexAc.y0) := by
    intro a b
    unfold exampleZ'
    simp [Prod.ext_iff]
  -- the two disjoint closed sets: the points over `y₀`, and the points over `x₀`
  have hAc : IsClosed {z : ↥exampleZ' | z.1.2 = AlexAc.y0} :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtype_val)
  have hBc : IsClosed {z : ↥exampleZ' | z.1.1 = AlexA0.x0} :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtype_val)
  have hdisj : {z : ↥exampleZ' | z.1.2 = AlexAc.y0} ∩
      {z : ↥exampleZ' | z.1.1 = AlexA0.x0} = ∅ := by
    ext z
    simp only [Set.mem_inter_iff, Set.mem_ofPred_eq, Set.mem_empty_iff_false, iff_false,
      not_and]
    intro h1 h2
    exact z.2 (Prod.ext h2 h1)
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hN _ _ hAc hBc hdisj
  obtain ⟨O, hO, hOU⟩ := isOpen_induced_iff.1 hU
  obtain ⟨O', hO', hOV⟩ := isOpen_induced_iff.1 hV
  have memU : ∀ z : ↥exampleZ', z ∈ U ↔ z.1 ∈ O := fun z => by rw [← hOU]; rfl
  have memV : ∀ z : ↥exampleZ', z ∈ V ↔ z.1 ∈ O' := fun z => by rw [← hOV]; rfl
  -- Every point `(x, y₀)` with `x ≠ x₀` lies in `U`.
  have hA_mem : ∀ x : AlexA0, x ≠ AlexA0.x0 → (x, AlexAc.y0) ∈ O := by
    intro x hx
    have hzZ : (x, AlexAc.y0) ∈ exampleZ' := (memZ x _).2 fun h => hx h.1
    have hmem := hAU (show (⟨(x, AlexAc.y0), hzZ⟩ : ↥exampleZ') ∈
      {z : ↥exampleZ' | z.1.2 = AlexAc.y0} from rfl)
    exact (memU _).1 hmem
  -- Boxes around these points; the `v`-sides have finite complement.
  have hbox : ∀ x : AlexA0, ∃ (u : Set AlexA0) (v : Set AlexAc), vᶜ.Finite ∧
      (x ≠ AlexA0.x0 → IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ AlexAc.y0 ∈ v ∧ u ×ˢ v ⊆ O) := by
    intro x
    by_cases hx : x = AlexA0.x0
    · exact ⟨univ, univ, by simp, fun h => absurd hx h⟩
    · obtain ⟨u, v, hu, hv, hxu, hyv, hsub⟩ := isOpen_prod_iff.1 hO _ _ (hA_mem x hx)
      refine ⟨u, v, ?_, fun _ => ⟨hu, hv, hxu, hyv, hsub⟩⟩
      rcases (isOpen_cofiniteAtPoint_iff (0 : ℝ) v).1 hv with h | h
      · exact absurd hyv h
      · exact h
  choose u v hvfin huv using hbox
  -- The bad values of `y` form a countable set; choose `y ≠ y₀` outside it.
  have : Countable AlexA0 := inferInstanceAs (Countable ℕ)
  have hcount : (⋃ x : AlexA0, ((v x)ᶜ ∪ {AlexAc.y0})).Countable :=
    Set.countable_iUnion fun x => ((hvfin x).union (Set.finite_singleton _)).countable
  obtain ⟨y, hy⟩ : ∃ y : AlexAc, y ∉ ⋃ x : AlexA0, ((v x)ᶜ ∪ {AlexAc.y0}) := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    exact Cardinal.not_countable_real (Set.Countable.mono (fun t _ => hcon t) hcount)
  have hy0 : y ≠ AlexAc.y0 := fun h =>
    hy (mem_iUnion.2 ⟨AlexA0.x0, Or.inr (mem_singleton_iff.2 h)⟩)
  have hyv : ∀ x : AlexA0, y ∈ v x := fun x => by
    by_contra h
    exact hy (mem_iUnion.2 ⟨x, Or.inl h⟩)
  -- Hence the points `(x, y)` with `x ≠ x₀` all lie in `O`.
  have hrow : ∀ x : AlexA0, x ≠ AlexA0.x0 → (x, y) ∈ O := fun x hx =>
    (huv x hx).2.2.2.2 (Set.mk_mem_prod (huv x hx).2.2.1 (hyv x))
  -- The point `(x₀, y)` lies in `V`; its box meets the row over `y`.
  have hzB : (AlexA0.x0, y) ∈ exampleZ' := (memZ _ _).2 fun h => hy0 h.2
  have hBy := hBV (show (⟨(AlexA0.x0, y), hzB⟩ : ↥exampleZ') ∈
    {z : ↥exampleZ' | z.1.1 = AlexA0.x0} from rfl)
  obtain ⟨u', v', hu', hv', hinf, hyy, hsub'⟩ := isOpen_prod_iff.1 hO' _ _ ((memV _).1 hBy)
  have hfin' : u'ᶜ.Finite := by
    rcases (isOpen_cofiniteAtPoint_iff (0 : ℕ) u').1 hu' with h | h
    · exact absurd hinf h
    · exact h
  obtain ⟨x, hxu', hx0⟩ : ∃ x ∈ u', x ≠ AlexA0.x0 := by
    by_contra hcon
    push Not at hcon
    have hsub : ({AlexA0.x0}ᶜ : Set AlexA0) ⊆ u'ᶜ := fun x hx hxu => hx (hcon x hxu)
    exact (Set.Infinite.mono hsub (Set.finite_singleton AlexA0.x0).infinite_compl) hfin'
  have hzZ : ((x, y) : AlexA0 × AlexAc) ∈ exampleZ' := (memZ _ _).2 fun h => hy0 h.2
  have hxO : (x, y) ∈ O := hrow x hx0
  have hxO' : (x, y) ∈ O' := hsub' (Set.mk_mem_prod hxu' hyy)
  have hboth : (⟨(x, y), hzZ⟩ : ↥exampleZ') ∈ U ∩ V :=
    ⟨(memU _).2 hxO, (memV _).2 hxO'⟩
  rw [hUV] at hboth
  exact hboth

end Engelking
