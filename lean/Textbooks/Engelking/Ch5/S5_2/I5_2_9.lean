import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_2.I5_2_8
open Set Topology
namespace Engelking

universe u

/-- The discrete space `D(ℵ₀)` underlying `A(ℵ₀)` is infinite (it has cardinality `ℵ₀`). -/
private lemma infinite_discreteSpace_aleph0 : Infinite (DiscreteSpace Cardinal.aleph0.{u}) :=
  Cardinal.infinite_iff.2 (le_of_eq (Cardinal.mk_out _).symm)

/-- The accumulation point `x₀ = none` of `A(ℵ₀)`, with its type recorded as `ASpace ℵ₀`. -/
private def x0 : ASpace Cardinal.aleph0.{u} := none

/-- A sequence of distinct isolated points of `A(ℵ₀)`; it converges to the accumulation point
`x₀ = none`. -/
private noncomputable def aEmb (n : ℕ) : ASpace Cardinal.aleph0.{u} :=
  haveI := infinite_discreteSpace_aleph0.{u}
  some (@Infinite.natEmbedding _ infinite_discreteSpace_aleph0.{u} n)

private lemma aEmb_injective : Function.Injective (aEmb.{u}) := fun _ _ hab =>
  (@Infinite.natEmbedding _ infinite_discreteSpace_aleph0.{u}).injective (Option.some_injective _ hab)

private lemma tendsto_aEmb :
    Filter.Tendsto (aEmb.{u}) Filter.atTop (𝓝 x0.{u}) := by
  rw [tendsto_nhds]
  intro U hU hnU
  have hfin : Uᶜ.Finite := by
    rcases (isOpen_aSpace_iff _ _).1 hU with h | h
    · exact absurd hnU h
    · exact h
  have hpre : (aEmb.{u} ⁻¹' Uᶜ).Finite :=
    Set.Finite.preimage (aEmb_injective.{u}.injOn) hfin
  obtain ⟨M, hM⟩ := hpre.bddAbove
  refine Filter.eventually_atTop.2 ⟨M + 1, fun n hn => ?_⟩
  by_contra hcon
  have hmem : n ∈ aEmb.{u} ⁻¹' Uᶜ := hcon
  have hle : n ≤ M := hM hmem
  omega

/-- The set `{p | p.2 = x₀}` is closed in `X × A(ℵ₀)`. -/
private lemma isClosed_right_none (X : Type u) [TopologicalSpace X] :
    IsClosed {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}} := by
  rw [← isOpen_compl_iff]
  have hO : IsOpen {s : ASpace Cardinal.aleph0.{u} | s ≠ x0.{u}} :=
    (isOpen_aSpace_iff _ _).2 (Or.inl (fun h => h rfl))
  have hc : ({p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}})ᶜ =
      Set.univ ×ˢ {s : ASpace Cardinal.aleph0.{u} | s ≠ x0.{u}} := by
    ext p
    simp
  rw [hc]
  exact isOpen_univ.prod hO

/-- The map `x ↦ (x, x₀)` is a closed embedding of `X` into `X × A(ℵ₀)`. -/
private lemma isClosedEmbedding_left_none (X : Type u) [TopologicalSpace X] :
    IsClosedEmbedding (fun x : X => (x, x0.{u})) := by
  refine ⟨isEmbedding_prodMkLeft _, ?_⟩
  have hset : Set.range (fun x : X => (x, x0.{u})) =
      {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}} := by
    ext p
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro hp
      exact ⟨p.1, Prod.ext rfl hp.symm⟩
  exact hset ▸ isClosed_right_none X

/-- Engelking 5.2.9. If the product of a space `X` with the space `A(ℵ₀)` is normal, then `X` is
normal and countably paracompact. This is the strengthening of Theorem 5.2.8 noted in the remark,
with the closed unit interval replaced by `A(ℵ₀)`, which the remark says is enough. -/
theorem isNormalSpace_and_isCountablyParacompact_of_isNormalSpace_prod_aSpace
    {X : Type u} [TopologicalSpace X]
    (h : IsNormalSpace (X × ASpace Cardinal.aleph0.{u})) :
    IsNormalSpace X ∧ IsCountablyParacompact X := by
  have hT4 : T4Space (X × ASpace Cardinal.aleph0.{u}) := isNormalSpace_iff_t4Space.1 h
  -- normality of `X` from the closed copy `X × {x₀}`
  have hT4X : T4Space X := (isClosedEmbedding_left_none X).t4Space
  have hXn : IsNormalSpace X := isNormalSpace_iff_t4Space.2 hT4X
  refine ⟨hXn, ?_⟩
  -- use condition (iv) of Theorem 5.2.1
  have h4 : ∀ F : ℕ → Set X, Antitone F → (∀ i, IsClosed (F i)) → ⋂ i, F i = ∅ →
      ∃ W : ℕ → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, F i ⊆ W i) ∧ ⋂ i, closure (W i) = ∅ := by
    intro F hFa hFc hFe
    -- the closed set `A` (closure of the union of the `F i × {a i}`) and the closed set
    -- `B = X × {x₀}`
    have hdisj : closure (⋃ n, F n ×ˢ ({aEmb.{u} n} : Set (ASpace Cardinal.aleph0.{u}))) ∩
        {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}} = ∅ := by
      refine Set.eq_empty_iff_forall_notMem.2 ?_
      rintro ⟨x, s⟩ ⟨hcl, hs⟩
      have hs0 : s = x0.{u} := hs
      subst hs0
      have hmem : ∀ N, x ∈ F N := by
        intro N
        have hcl' : x ∈ closure (F N) := by
          rw [mem_closure_iff]
          intro U' hU' hxU'
          have hOS : IsOpen ((aEmb.{u} '' Set.Iio N)ᶜ : Set (ASpace Cardinal.aleph0.{u})) :=
            (isOpen_aSpace_iff _ _).2 (Or.inr (by
              rw [compl_compl]
              exact (Set.finite_Iio N).image aEmb.{u}))
          have hnone : x0.{u} ∉ (aEmb.{u} '' Set.Iio N) := by
            rintro ⟨k, _, hk⟩
            exact Option.some_ne_none _ hk
          have h0 : (x, x0.{u}) ∈
              U' ×ˢ (aEmb.{u} '' Set.Iio N)ᶜ := ⟨hxU', hnone⟩
          obtain ⟨⟨y, s⟩, ⟨hyU, hs⟩, hyA⟩ := mem_closure_iff.1 hcl _ (hU'.prod hOS) h0
          obtain ⟨n, hn⟩ := mem_iUnion.1 hyA
          have hyFn : y ∈ F n := hn.1
          have hsn : s = aEmb.{u} n := hn.2
          have hlt : N ≤ n := by
            by_contra hlt
            have hlt' : n < N := not_le.1 hlt
            exact hs (by rw [hsn]; exact ⟨n, hlt', rfl⟩)
          exact ⟨y, hyU, hFa hlt hyFn⟩
        rwa [(hFc N).closure_eq] at hcl'
      have hx : x ∈ ⋂ i, F i := mem_iInter.2 hmem
      rw [hFe] at hx
      exact absurd hx (Set.notMem_empty x)
    -- separate `A` and `B` by disjoint open sets `U ⊇ A`, `V ⊇ B`
    obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := h.2
      (closure (⋃ n, F n ×ˢ ({aEmb.{u} n} : Set (ASpace Cardinal.aleph0.{u}))))
      {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}} isClosed_closure
      (isClosed_right_none X) hdisj
    refine ⟨fun n => (fun x : X => (x, aEmb.{u} n)) ⁻¹' U, fun n => hU.preimage (by fun_prop),
      ?_, ?_⟩
    · intro n x hx
      exact hAU (subset_closure (mem_iUnion.2 ⟨n, mk_mem_prod hx (mem_singleton _)⟩))
    · refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
      have hcl : ∀ n, (x, aEmb.{u} n) ∈ closure U := fun n =>
        (show Continuous fun y : X => (y, aEmb.{u} n) by fun_prop).closure_preimage_subset U
          (mem_iInter.1 hx n)
      have hlim : Filter.Tendsto (fun n : ℕ => (x, aEmb.{u} n)) Filter.atTop
          (𝓝 (x, x0.{u})) :=
        tendsto_const_nhds.prodMk_nhds tendsto_aEmb
      have h0 : (x, x0.{u}) ∈ closure U :=
        isClosed_closure.mem_of_tendsto hlim (Filter.Eventually.of_forall hcl)
      have h1 : (x, x0.{u}) ∈ V :=
        hBV (show (x, x0.{u}) ∈
          {p : X × ASpace Cardinal.aleph0.{u} | p.2 = x0.{u}} from rfl)
      exact Set.disjoint_left.1 (Disjoint.closure_left (disjoint_iff_inter_eq_empty.2 hUV) hV)
        h0 h1
  exact ((countablyParacompact_tfae (X := X)).out 4 1).1 h4

end Engelking
