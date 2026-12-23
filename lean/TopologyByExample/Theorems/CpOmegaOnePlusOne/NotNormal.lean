/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.CpInterpolation
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Normality, countable paracompactness and size of `C_p([0, ω₁])`

The indicators of the initial segments form an uncountable closed discrete set. If an open set
contains uncountably many of them, its closure contains all indicators from some point on. Hence
`C_p([0, ω₁])` is neither normal nor countably paracompact. A continuous function on `[0, ω₁]` is
constant from some countable ordinal on, so the space has cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CpOrdinal

open OmegaOnePlusOne

private abbrev Q := {f : OnePoint OmegaOne → ℝ // Continuous f}

private theorem mk_omegaOne : #OmegaOne = ℵ₁ := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem exists_finset {O : Set Q} (hO : IsOpen O) {f : Q} (hf : f ∈ O) :
    ∃ G : Finset (OnePoint OmegaOne), ∀ g : Q, (∀ x ∈ G, g.val x = f.val x) → g ∈ O := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨G, A, hA, hG⟩ := isOpen_pi_iff.1 hV f.val hf
  exact ⟨G, fun g hg ↦ hG fun x hx ↦ by rw [hg x hx]; exact (hA x hx).2⟩

/-- An open set containing uncountably many of the indicators has all indicators from some
countable ordinal on in its closure. -/
private theorem exists_forall_mem_closure {S : Set OmegaOne} (hS : ∀ a, ∃ s ∈ S, a ≤ s) {U : Set Q}
    (hU : IsOpen U) (hSU : ∀ s ∈ S, iicIndicator s ∈ U) :
    ∃ β, ∀ γ, β ≤ γ → iicIndicator γ ∈ closure U := by
  classical
  choose s hsS hs using hS
  choose F hF using fun a ↦ exists_finset hU (hSU _ (hsS a))
  let L (a : OmegaOne) : Finset OmegaOne :=
    (F a).preimage (fun x : OmegaOne ↦ homeomorphWithTop.symm (x : WithTop OmegaOne))
      (homeomorphWithTop.symm.injective.comp WithTop.coe_injective).injOn
  obtain ⟨β, hβ⟩ := OpenProblems.Solutions.CpBetaOmegaOne.exists_thinning L
  refine ⟨β, fun γ hγ ↦ mem_closure_iff.2 fun O hO hO' ↦ ?_⟩
  obtain ⟨G, hG⟩ := exists_finset hO hO'
  let K : Finset OmegaOne := G.preimage
    (fun x : OmegaOne ↦ homeomorphWithTop.symm (x : WithTop OmegaOne))
      (homeomorphWithTop.symm.injective.comp WithTop.coe_injective).injOn
  obtain ⟨b, hb⟩ := K.exists_le
  obtain ⟨a, ha, haL⟩ := hβ b γ
  obtain ⟨g, hg⟩ := PointwiseFunctionSpace.exists_interpolant (F a ∪ G).finite_toSet
    fun x ↦ if x ∈ F a then (iicIndicator (s a)).val x else (iicIndicator γ).val x
  refine ⟨⟨g.toFun, g.toContinuousMap.continuous⟩, hG _ fun x hx ↦ ?_, hF a _ fun x hx ↦ ?_⟩
  · refine (hg x (Finset.mem_union_right _ hx)).trans ?_
    split_ifs with h
    · obtain ⟨y, rfl⟩ := homeomorphWithTop.symm.surjective x
      rw [iicIndicator_apply, iicIndicator_apply]
      induction y with
      | top => rw [indicator_of_notMem, indicator_of_notMem] <;> simp
      | coe y =>
        have hyb : y ≤ b := hb y (Finset.mem_preimage.2 hx)
        have hyβ : y ≤ β := by
          by_contra! h'
          exact (haL y (Finset.mem_preimage.2 h) h').not_ge hyb
        have h1 : y ≤ γ := hyβ.trans hγ
        rw [indicator_of_mem, indicator_of_mem]
        · exact WithTop.coe_le_coe.2 h1
        · exact WithTop.coe_le_coe.2 (h1.trans (ha.le.trans (hs a)))
    · rfl
  · exact (hg x (Finset.mem_union_left _ hx)).trans (ite_eq_left hx)

private theorem isClosed_image (S : Set OmegaOne) : IsClosed (iicIndicator '' S) := by
  have h : (iicIndicator '' S)ᶜ = (range iicIndicator)ᶜ ∪ ⋃ i ∈ Sᶜ, isolating i := by
    ext f
    simp only [mem_compl_iff, mem_union, mem_iUnion, exists_prop]
    constructor
    · intro hf
      by_cases h : f ∈ range iicIndicator
      · obtain ⟨i, rfl⟩ := h
        exact Or.inr ⟨i, fun hi ↦ hf ⟨i, hi, rfl⟩, iicIndicator_mem_isolating i⟩
      · exact Or.inl h
    · rintro (h | ⟨i, hi, h⟩) ⟨j, hj, rfl⟩
      · exact h ⟨j, rfl⟩
      · exact hi (eq_of_iicIndicator_mem_isolating h ▸ hj)
  rw [← isOpen_compl_iff, h]
  exact isClosed_range_iicIndicator.isOpen_compl.union
    (isOpen_biUnion fun i _ ↦ isOpen_isolating i)

private theorem iicIndicator_injective : Function.Injective iicIndicator := fun i _ h ↦
  (eq_of_iicIndicator_mem_isolating (h ▸ iicIndicator_mem_isolating i : _ ∈ isolating i)).symm

/-- There are countably many disjoint unbounded sets of countable ordinals. -/
private theorem exists_partition : ∃ p : OmegaOne → ℕ, ∀ n a, ∃ s, p s = n ∧ a ≤ s := by
  have hu : Uncountable OmegaOne := by
    rw [← Cardinal.aleph0_lt_mk_iff, mk_omegaOne]
    exact Cardinal.aleph0_lt_aleph_one
  have hc : #OmegaOne = #(ℕ × OmegaOne) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, aleph0_mul_eq (Cardinal.aleph0_le_mk _)]
  obtain ⟨e⟩ := Cardinal.eq.1 hc
  refine ⟨fun x ↦ (e x).1, fun n a ↦ ?_⟩
  by_contra! h
  have hi : Function.Injective fun x : OmegaOne ↦
      (⟨e.symm (n, x), (h _ (by simp)).le⟩ : Iic a) := fun x y hxy ↦
    congrArg Prod.snd (e.symm.injective (congrArg Subtype.val hxy))
  have := (OmegaOne.countable_Iic a).to_subtype
  exact not_countable hi.countable

private theorem not_normalSpace_Q : ¬ NormalSpace Q := fun _ ↦ by
  obtain ⟨p, hp⟩ := exists_partition
  obtain ⟨U, V, hU, hV, hSU, hSV, hUV⟩ := normal_separation (isClosed_image (p ⁻¹' {0}))
    (isClosed_image (p ⁻¹' {1})) ((disjoint_image_iff iicIndicator_injective).2
      (Disjoint.preimage p (disjoint_singleton.2 zero_ne_one)))
  obtain ⟨β, hβ⟩ := exists_forall_mem_closure (fun a ↦ hp 0 a) hU
    fun s hs ↦ hSU (mem_image_of_mem _ hs)
  obtain ⟨γ, hγ, hβγ⟩ := hp 1 β
  exact (hUV.closure_left hV).le_bot ⟨hβ γ hβγ, hSV (mem_image_of_mem _ hγ)⟩

private theorem not_countablyParacompactSpace_Q : ¬ CountablyParacompactSpace Q := fun h ↦ by
  obtain ⟨p, hp⟩ := exists_partition
  obtain ⟨G, hG, hFG, he⟩ := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.1 h
    (fun n ↦ iicIndicator '' (p ⁻¹' Ici n)) (fun n ↦ isClosed_image _)
    (fun m n hmn ↦ image_mono (preimage_mono (Ici_subset_Ici.2 hmn))) (by
      refine eq_empty_of_forall_notMem fun f hf ↦ ?_
      obtain ⟨i, -, rfl⟩ := mem_iInter.1 hf 0
      obtain ⟨j, hj, hij⟩ := mem_iInter.1 hf (p i + 1)
      rw [iicIndicator_injective hij] at hj
      exact absurd (mem_Ici.1 hj) (Nat.not_succ_le_self _))
  choose β hβ using fun n ↦ exists_forall_mem_closure (S := p ⁻¹' Ici n)
    (fun a ↦ (hp n a).imp fun s hs ↦ ⟨hs.1.ge, hs.2⟩) (hG n)
    fun s hs ↦ hFG n (mem_image_of_mem _ hs)
  obtain ⟨γ, -, hγ⟩ := OmegaOne.exists_gt_and_forall_gt (β 0) β
  exact (he.subset (mem_iInter.2 fun n ↦ hβ n γ (hγ n).le) : _ ∈ (∅ : Set Q))

/-- `C_p([0, ω₁])` is not normal. -/
theorem not_normalSpace_pointwiseFunctionSpace :
    ¬ NormalSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) := fun h ↦
  not_normalSpace_Q ((Homeomorph.normalSpace_iff PointwiseFunctionSpace.homeomorphSubtype).1 h)

/-- `C_p([0, ω₁])` is not countably paracompact. -/
theorem not_countablyParacompactSpace_pointwiseFunctionSpace :
    ¬ CountablyParacompactSpace (PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) := fun h ↦
  not_countablyParacompactSpace_Q
    ((Homeomorph.countablyParacompactSpace_iff PointwiseFunctionSpace.homeomorphSubtype).1 h)

private theorem exists_eventually_const (f : Q) :
    ∃ β : OmegaOne, ∀ x : OmegaOne, β < x →
      f.val (homeomorphWithTop.symm x) = f.val (homeomorphWithTop.symm ⊤) := by
  have hc : Continuous fun y ↦ f.val (homeomorphWithTop.symm y) :=
    f.property.comp homeomorphWithTop.symm.continuous
  have h (n : ℕ) : ∃ a : OmegaOne, ∀ x : OmegaOne, a < x →
      dist (f.val (homeomorphWithTop.symm x)) (f.val (homeomorphWithTop.symm ⊤)) <
        1 / ((n : ℝ) + 1) := by
    have h1 := (hc.tendsto ⊤).eventually (Metric.ball_mem_nhds _ (Nat.one_div_pos_of_nat (n := n)))
    obtain ⟨a, ha, hs⟩ := nhds_top_basis.mem_iff.1 h1
    obtain ⟨a, rfl⟩ := WithTop.ne_top_iff_exists.1 ha.ne
    exact ⟨a, fun x hx ↦ hs (WithTop.coe_lt_coe.2 hx)⟩
  choose a ha using h
  obtain ⟨β, -, hβ⟩ := OmegaOne.exists_gt_and_forall_gt (a 0) a
  refine ⟨β, fun x hx ↦ eq_of_forall_dist_le fun ε hε ↦ ?_⟩
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ((ha n x ((hβ n).trans hx)).trans hn).le

/-- `C_p([0, ω₁])` has cardinality `𝔠`. -/
theorem mk_pointwiseFunctionSpace :
    #(PointwiseFunctionSpace (OnePoint OmegaOne) ℝ) = 𝔠 := by
  rw [Cardinal.mk_congr PointwiseFunctionSpace.homeomorphSubtype.toEquiv]
  refine le_antisymm ?_ ?_
  · choose β hβ using exists_eventually_const
    choose e he using fun b : OmegaOne ↦
      ((OmegaOne.countable_Iic b).exists_eq_range (nonempty_Iic (a := b)))
    let Φ (f : Q) : OmegaOne × ℝ × (ℕ → ℝ) :=
      (β f, f.val (homeomorphWithTop.symm ⊤), fun n ↦ f.val (homeomorphWithTop.symm (e (β f) n)))
    have hΦ : Function.Injective Φ := by
      intro f g h
      have h1 : β f = β g := congrArg Prod.fst h
      have h2 := congrArg (fun z ↦ z.2.1) h
      have h3 := congrArg (fun z ↦ z.2.2) h
      refine Subtype.ext (funext fun y ↦ ?_)
      obtain ⟨y, rfl⟩ := homeomorphWithTop.symm.surjective y
      induction y with
      | top => exact h2
      | coe y =>
        by_cases hy : y ≤ β f
        · obtain ⟨n, rfl⟩ : y ∈ range (e (β f)) := he (β f) ▸ hy
          have h4 := congrFun h3 n
          simp only [Φ, ← h1] at h4
          exact h4
        · rw [hβ f y (not_le.1 hy), hβ g y (h1 ▸ not_le.1 hy)]
          exact h2
    refine (mk_le_of_injective hΦ).trans ?_
    simp only [mk_prod, lift_id, mk_real, mk_pi, prod_const, mk_nat, continuum_power_aleph0,
      mk_omegaOne]
    exact (mul_le_mul' aleph_one_le_continuum le_rfl).trans
      (by simp only [continuum_mul_self, le_refl])
  · rw [← mk_real]
    exact mk_le_of_injective (f := fun r : ℝ ↦ (⟨fun _ ↦ r, continuous_const⟩ : Q))
      fun r s h ↦ congrFun (congrArg Subtype.val h) OnePoint.infty

end TopologyByExample.CpOrdinal
