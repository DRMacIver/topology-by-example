import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_2.I5_2_1
import Engelking.Ch5.S5_2.I5_2_7
open Set Topology
namespace Engelking

universe u

/-- The point `1 / (n + 1)` of the closed unit interval; these points decrease to `0`. -/
private noncomputable def tpt (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    have h0 : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    constructor
    · positivity
    · rw [div_le_one h0]
      linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]⟩

private lemma coe_tpt (n : ℕ) : ((tpt n : unitInterval) : ℝ) = 1 / ((n : ℝ) + 1) := rfl

private lemma tpt_lt_iff (m n : ℕ) :
    ((tpt m : unitInterval) : ℝ) < ((tpt n : unitInterval) : ℝ) ↔ n < m := by
  rw [coe_tpt, coe_tpt, one_div_lt_one_div (by positivity) (by positivity)]
  constructor
  · intro h
    have h' : (n : ℝ) < (m : ℝ) := by linarith
    exact_mod_cast h'
  · intro h
    have h' : (n : ℝ) < (m : ℝ) := by exact_mod_cast h
    linarith

private lemma tendsto_tpt : Filter.Tendsto tpt Filter.atTop (𝓝 (0 : unitInterval)) := by
  rw [tendsto_subtype_rng]
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- The map `x ↦ (x, 0)` is a closed embedding of `X` into `X × I`. -/
private lemma isClosedEmbedding_left_zero (X : Type u) [TopologicalSpace X] :
    IsClosedEmbedding (fun x : X => (x, (0 : unitInterval))) := by
  refine ⟨isEmbedding_prodMkLeft 0, ?_⟩
  have hr : Set.range (fun x : X => (x, (0 : unitInterval))) =
      {p : X × unitInterval | p.2 = 0} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  rw [hr]
  exact isClosed_eq continuous_snd continuous_const

/-- Engelking 5.2.8. A space `X` is normal and countably paracompact if and only if the product
`X × I` of `X` with the closed unit interval `I` is normal. -/
theorem isNormalSpace_and_isCountablyParacompact_iff_prod_unitInterval_isNormalSpace
    (X : Type u) [TopologicalSpace X] :
    (IsNormalSpace X ∧ IsCountablyParacompact X) ↔ IsNormalSpace (X × unitInterval) := by
  constructor
  · rintro ⟨hX, hXp⟩
    -- the book's first part: Lemma 5.2.7 with the compact second countable factor `I`
    have hY : Engelking.IsCompactSpace (ULift.{u} unitInterval) :=
      Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩
    have hY2 : Engelking.SecondCountable (ULift.{u} unitInterval) :=
      Engelking.secondCountable_iff.2 inferInstance
    have hprod := isNormalSpace_prod_of_isCountablyParacompact_isCompact hX hXp hY hY2
    have hT4 : T4Space (X × ULift.{u} unitInterval) := isNormalSpace_iff_t4Space.1 hprod
    -- transport along the homeomorphism `X × ULift I ≃ₜ X × I`
    have h : X × ULift.{u} unitInterval ≃ₜ X × unitInterval :=
      Homeomorph.prodCongr (Homeomorph.refl X) (Homeomorph.ulift : ULift.{u} unitInterval ≃ₜ unitInterval)
    exact isNormalSpace_iff_t4Space.2 (Homeomorph.t4Space h)
  · intro hXI
    have hT4 : T4Space (X × unitInterval) := isNormalSpace_iff_t4Space.1 hXI
    -- normality of `X` from the closed copy `X × {0}`
    have hT4X : T4Space X := (isClosedEmbedding_left_zero X).t4Space
    have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 hT4X
    have : T2Space X := inferInstance
    refine ⟨hXn, ?_⟩
    -- use condition (iv) of Theorem 5.2.1
    have h4 : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
        ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
      intro F hFa hFc hFe
      -- the closed set `A` (closure of the union of the `F i × {1/(i+1)}`) and the closed set
      -- `B = X × {0}`
      have hdisj : closure (⋃ n, F n ×ˢ ({tpt n} : Set unitInterval)) ∩
          {p : X × unitInterval | p.2 = 0} = ∅ := by
        refine Set.eq_empty_iff_forall_notMem.2 ?_
        rintro ⟨x, s⟩ ⟨hcl, hs⟩
        have hs0 : s = 0 := hs
        subst hs0
        have hmem : ∀ N, x ∈ F N := by
          intro N
          have hcl' : x ∈ closure (F N) := by
            rw [mem_closure_iff]
            intro U' hU' hxU'
            have hO : IsOpen (U' ×ˢ ((Subtype.val : unitInterval → ℝ) ⁻¹'
                Set.Iio ((tpt N : unitInterval) : ℝ))) :=
              hU'.prod (isOpen_Iio.preimage continuous_subtype_val)
            have h0 : (x, (0 : unitInterval)) ∈ U' ×ˢ ((Subtype.val : unitInterval → ℝ) ⁻¹'
                Set.Iio ((tpt N : unitInterval) : ℝ)) := by
              refine ⟨hxU', ?_⟩
              show ((0 : unitInterval) : ℝ) < ((tpt N : unitInterval) : ℝ)
              rw [coe_tpt]
              exact (by positivity : (0 : ℝ) < 1 / ((N : ℝ) + 1))
            obtain ⟨⟨y, s⟩, ⟨hyU, hs⟩, hyA⟩ := mem_closure_iff.1 hcl _ hO h0
            obtain ⟨n, hn⟩ := mem_iUnion.1 hyA
            have hyFn : y ∈ F n := hn.1
            have hsn : s = tpt n := hn.2
            have hs' : ((s : unitInterval) : ℝ) < ((tpt N : unitInterval) : ℝ) := hs
            rw [hsn] at hs'
            have hlt : N < n := (tpt_lt_iff n N).1 hs'
            exact ⟨y, hyU, hFa (le_of_lt hlt) hyFn⟩
          rwa [(hFc N).closure_eq] at hcl'
        have hx : x ∈ ⋂ i, F i := mem_iInter.2 hmem
        rw [hFe] at hx
        exact absurd hx (Set.notMem_empty x)
      -- separate `A` and `B` by disjoint open sets `U ⊇ A`, `V ⊇ B`
      obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := hXI.2
        (closure (⋃ n, F n ×ˢ ({tpt n} : Set unitInterval)))
        {p : X × unitInterval | p.2 = 0} isClosed_closure
        (isClosed_eq continuous_snd continuous_const) hdisj
      refine ⟨fun n => (fun x : X => (x, tpt n)) ⁻¹' U, fun n => hU.preimage (by fun_prop), ?_, ?_⟩
      · intro n x hx
        exact hAU (subset_closure (mem_iUnion.2 ⟨n, mk_mem_prod hx (mem_singleton _)⟩))
      · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
        have hcl : ∀ n, (x, tpt n) ∈ closure U := fun n =>
          (show Continuous fun y : X => (y, tpt n) by fun_prop).closure_preimage_subset U
            (mem_iInter.1 hx n)
        have hlim : Filter.Tendsto (fun n : ℕ => (x, tpt n)) Filter.atTop
            (𝓝 (x, (0 : unitInterval))) :=
          tendsto_const_nhds.prodMk_nhds tendsto_tpt
        have h0 : (x, (0 : unitInterval)) ∈ closure U :=
          isClosed_closure.mem_of_tendsto hlim (Filter.Eventually.of_forall hcl)
        have h1 : (x, (0 : unitInterval)) ∈ V :=
          hBV (show (x, (0 : unitInterval)) ∈ {p : X × unitInterval | p.2 = 0} from rfl)
        exact Set.disjoint_left.1 (Disjoint.closure_left (disjoint_iff_inter_eq_empty.2 hUV) hV) h0 h1
    exact ((countablyParacompact_tfae (X := X)).out 4 1).1 h4

end Engelking
