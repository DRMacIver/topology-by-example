/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.Spaces.LadderSystemSquareSet
import Mathlib.Topology.Order.SuccPred
import Mathlib.Topology.Order.IsLUB

/-!
# Tall's two questions about first-countable nonparacompact spaces

A square sequence gives a stationary subspace of ω₂ consisting of points of countable
cofinality. On bounded segments every open cover admits a locally constant choice of a member
through each point. Stationarity extends this conclusion to small covers. A version for small
families of closed sets also puts disjoint closed sets in the product with ω₁ + 1 into disjoint
open sets. The cover by bounded initial segments has no locally finite open refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace Cardinal Order

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.TallStationary

open DowkerAlephTwo CardinalInvariantsAndPartitions

universe u

/-- Use the order topology on the ordinals below ω₂. -/
local instance : TopologicalSpace Omega2 := Preorder.topology _
local instance : OrderTopology Omega2 := ⟨rfl⟩
/-- Successors for the well-order on the ordinals below ω₂. -/
local instance : SuccOrder Omega2 := .ofLinearWellFoundedLT _

variable {S : Set Omega2}

private def Short (S : Set Omega2) : Prop :=
  ∀ x : S, ∃ f : ℕ → Omega2, (∀ n, f n < x.val) ∧ ∀ b < x.val, ∃ n, b < f n

private theorem segment {x : S} (h : Short S) {U : Set S} (hx : U ∈ 𝓝 x) :
    ∃ b < x.val, ∀ y : S, b < y.val → y.val ≤ x.val → y ∈ U := by
  obtain ⟨f, hf, _⟩ := h x
  obtain ⟨V, hv, hs⟩ := (mem_nhds_subtype _ _ _).mp hx
  obtain ⟨b, hb, hsub⟩ := exists_Ioc_subset_of_mem_nhds hv ⟨_, hf 0⟩
  exact ⟨b, hb, fun _ hy hy' ↦ hs (hsub ⟨hy, hy'⟩)⟩

private theorem first_countable (h : Short S) : FirstCountableTopology S := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨f, hf, hcof⟩ := h x
  suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ Subtype.val ⁻¹' Ioc (f n) x.val) from this.isCountablyGenerated
  refine ⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩
  · obtain ⟨b, hb, hs⟩ := segment h hu
    obtain ⟨n, hn⟩ := hcof b hb
    exact ⟨n, trivial, fun y hy ↦ hs y (hn.trans hy.1) hy.2⟩
  rintro ⟨n, -, hn⟩
  exact mem_of_superset ((SuccOrder.isOpen_Ioc.preimage continuous_subtypeVal).mem_nhds
    (show x.val ∈ Ioc (f n) x.val from ⟨hf n, le_rfl⟩)) hn

private theorem not_paracompact (h : Short S) (hs : IsStationary S) :
    ¬ ParacompactSpace S := by
  classical
  intro hp
  let U (b : Omega2) := (Subtype.val : S → Omega2) ⁻¹' Iic b
  have hc : ⋃ b, U b = Set.univ := iUnion_eq_univ_iff.mpr fun x ↦ ⟨x.val, le_refl x.val⟩
  obtain ⟨v, hv, hc', hl, hr⟩ := precise_refinement U
    (fun _ ↦ SuccOrder.isOpen_Iic.preimage continuous_subtypeVal) hc
  choose i hi using iUnion_eq_univ_iff.mp hc'
  choose b hb hb' using fun x ↦ segment h ((hv (i x)).mem_nhds (hi x))
  let r (a : Omega2) := if ha : a ∈ S then b ⟨a, ha⟩ else a
  have hd (a : Omega2) (ha : a ∈ S) : r a < a := by
    simpa only [r, dite_eq_left ha] using hb ⟨a, ha⟩
  obtain ⟨c, hst⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne' hs hd
  obtain ⟨a, ha, hca⟩ := hs (isClub_Ioi c)
  let x : S := ⟨a, ha⟩
  obtain ⟨m, hm⟩ := (hl.point_finite x).bddAbove
  obtain ⟨d, ⟨hd', he⟩, hd''⟩ := hst (isClub_Ioi (max a m))
  let y : S := ⟨d, hd'⟩
  have he' : b y = c := by
    simpa only [r, dite_eq_left hd'] using (show r d = c from he)
  change max a m < d at hd''
  obtain ⟨had, hmd⟩ := max_lt_iff.mp hd''
  have hvx : x ∈ v (i y) := hb' y x (he' ▸ hca) had.le
  exact hmd.not_ge ((show d ≤ i y from hr _ (hi y)).trans (hm hvx))

private theorem club_of_open {U : Set S} (hu : IsOpen U) :
    ∃ (D : Set Omega2) (b : Omega2), IsClub D ∧
      ∀ x : S, x.val ∈ D → x ∈ U → ∀ y : S, b < y.val → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  by_cases hc : IsCofinal Vᶜ
  · obtain ⟨b⟩ := (inferInstance : Nonempty Omega2)
    refine ⟨Vᶜ, b, ⟨?_, hc⟩, fun _ hx hx' ↦ (hx hx').elim⟩
    intro d hd hn _ a ha
    exact hv.isClosed_compl.closure_subset (closure_mono hd (ha.mem_closure hn))
  unfold IsCofinal at hc
  push Not at hc
  obtain ⟨b, hb⟩ := hc
  refine ⟨Set.univ, b, .univ, fun _ _ _ y hy ↦ ?_⟩
  by_contra hn
  exact hy.asymm (hb _ hn)

/-- Any small family of opens has a point whose memberships persist along a tail. -/
private theorem common_tail {ι : Type u} (hs : IsStationary S)
    (hi : lift.{0} #ι < lift.{u} (Order.cof Omega2)) {U : ι → Set S}
    (hu : ∀ i, IsOpen (U i)) :
    ∃ (x : S) (b : Omega2), ∀ i, x ∈ U i → ∀ y : S, b < y.val → y ∈ U i := by
  choose D b hd hb using fun i ↦ club_of_open (hu i)
  obtain ⟨a, ha, h⟩ := hs (IsClub.iInter aleph0_lt_cof_omega2.ne' hi hd)
  have hl : #(range b) < Order.cof Omega2 := by
    rw [← lift_lt.{0,u}]
    exact mk_range_le_lift.trans_lt hi
  have hn : ¬ IsCofinal (range b) := fun hc ↦ hl.not_ge (Order.cof_le hc)
  unfold IsCofinal at hn
  push Not at hn
  obtain ⟨m, hm⟩ := hn
  exact ⟨⟨a, ha⟩, m, fun i hx y hy ↦ hb i _ (mem_iInter.mp h i) hx y
    ((hm _ (mem_range_self i)).trans hy)⟩

/-- Bounded segments without a last point split into open pieces of smaller height. -/
private def Cuts (S : Set Omega2) : Prop :=
  ∀ γ, γ ∉ S → ∃ q : S → Omega2, ∀ x : S, x.val < γ →
    x.val ≤ q x ∧ q x < γ ∧ ∀ᶠ y in 𝓝 x, q y = q x

private def Selects {ι : Type*} (U : ι → Set S) (f : S → ι) (x : S) : Prop :=
  x ∈ U (f x) ∧ ∀ᶠ y in 𝓝 x, f y = f x

private theorem paste {ι : Type*} {U : ι → Set S} {f : S → ι}
    {b : Omega2} {i : ι} {x : S}
    (hf : x.val ≤ b → Selects U f x) (hi : b < x.val → x ∈ U i) :
    Selects U (fun y ↦ if y.val ≤ b then f y else i) x := by
  by_cases h : x.val ≤ b
  · obtain ⟨hu, he⟩ := hf h
    refine ⟨by simpa only [ite_eq_left h] using hu, ?_⟩
    have hn : ∀ᶠ y : S in 𝓝 x, y.val ≤ b :=
      (SuccOrder.isOpen_Iic.preimage continuous_subtypeVal).mem_nhds (show x.val ∈ Iic b from h)
    filter_upwards [hn, he] with y hy hy'
    simp only [ite_eq_left hy, ite_eq_left h, hy']
  refine ⟨by simpa only [ite_eq_right h] using hi (lt_of_not_ge h), ?_⟩
  have hn : ∀ᶠ y : S in 𝓝 x, b < y.val :=
    (isOpen_Ioi.preimage continuous_subtypeVal).mem_nhds (show x.val ∈ Ioi b from lt_of_not_ge h)
  filter_upwards [hn] with y hy
  simp only [ite_eq_right hy.not_ge, ite_eq_right h]

private theorem choose_bounded {ι : Type*} (h : Short S) (hc : Cuts S)
    {U : ι → Set S} (ho : ∀ i, IsOpen (U i)) (hu : ∀ x, ∃ i, x ∈ U i)
    (i₀ : ι) (γ : Omega2) :
    ∃ f : S → ι, ∀ x : S, x.val ≤ γ → Selects U f x := by
  classical
  induction γ using WellFoundedLT.induction with
  | ind γ ih =>
    by_cases hγ : γ ∈ S
    · obtain ⟨i, hi⟩ := hu ⟨γ, hγ⟩
      obtain ⟨b, hb, he⟩ := segment h ((ho i).mem_nhds hi)
      obtain ⟨f, hf⟩ := ih b hb
      exact ⟨fun y ↦ if y.val ≤ b then f y else i, fun x hx ↦
        paste (hf x) (fun hy ↦ he x hy hx)⟩
    obtain ⟨q, hq⟩ := hc γ hγ
    have hprev (δ : Omega2) :
        ∃ f : S → ι, δ < γ → ∀ x : S, x.val ≤ δ → Selects U f x := by
      by_cases hl : δ < γ
      · obtain ⟨f, hf⟩ := ih δ hl
        exact ⟨f, fun _ ↦ hf⟩
      exact ⟨fun _ ↦ i₀, fun h' ↦ (hl h').elim⟩
    choose f hf using hprev
    refine ⟨fun x ↦ f (q x) x, fun x hx ↦ ?_⟩
    obtain ⟨hle, hlt, he⟩ := hq x (lt_of_le_of_ne hx (fun h' ↦ hγ (h' ▸ x.property)))
    obtain ⟨hmem, hlocal⟩ := hf (q x) hlt x hle
    refine ⟨hmem, ?_⟩
    filter_upwards [he, hlocal] with y hy hy'
    exact (congrArg (fun δ ↦ f δ y) hy).trans hy'

private theorem choose_global {ι : Type*} (h : Short S) (hc : Cuts S)
    {U : ι → Set S} (ho : ∀ i, IsOpen (U i)) (hu : ∀ x, ∃ i, x ∈ U i)
    (i : ι) (b : Omega2) (ht : ∀ x : S, b < x.val → x ∈ U i) :
    ∃ f : S → ι, ∀ x, Selects U f x := by
  obtain ⟨f, hf⟩ := choose_bounded h hc ho hu i b
  exact ⟨fun y ↦ if y.val ≤ b then f y else i, fun x ↦ paste (hf x) (ht x)⟩

private theorem refine_small (h : Short S) (hc : Cuts S) (hs : IsStationary S)
    (𝒰 : Set (Set S)) (hn : #𝒰 ≤ ℵ₁) (ho : ∀ U ∈ 𝒰, IsOpen U) (hu : ⋃₀ 𝒰 = Set.univ) :
    ∃ 𝒱 : Set (Set S), (∀ V ∈ 𝒱, IsOpen V ∧ ∃ U ∈ 𝒰, V ⊆ U) ∧
      ⋃₀ 𝒱 = Set.univ ∧ LocallyFinite (fun v : 𝒱 ↦ v.val) := by
  have hsmall : lift.{0} #𝒰 < lift.{0} (Order.cof Omega2) := by
    rw [lift_id, lift_id, cof_omega2]
    exact hn.trans_lt (lt_succ _)
  let U (i : 𝒰) := i.val
  have hU (i : 𝒰) : IsOpen (U i) := ho _ i.property
  have hcov (x : S) : ∃ i, x ∈ U i := by
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hu]; trivial)
    exact ⟨⟨v, hv⟩, hx⟩
  obtain ⟨x, b, ht⟩ := common_tail hs hsmall hU
  obtain ⟨i, hi⟩ := hcov x
  obtain ⟨f, hf⟩ := choose_global h hc hU hcov i b (ht i hi)
  let V (i : 𝒰) := {y | f y = i}
  have hv (i : 𝒰) : IsOpen (V i) := by
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    change f y = i at hy
    subst i
    exact (hf y).2
  refine ⟨range V, ?_, ?_, LocallyFinite.on_range ?_⟩
  · rintro _ ⟨j, rfl⟩
    refine ⟨hv j, U j, j.property, fun y hy ↦ ?_⟩
    change f y = j at hy
    subst j
    exact (hf y).1
  · exact eq_univ_of_forall fun y ↦ mem_sUnion.mpr ⟨V (f y), mem_range_self _, rfl⟩
  intro y
  refine ⟨V (f y), (hf y).2, (finite_singleton (f y)).subset ?_⟩
  rintro j ⟨z, hz, hz'⟩
  exact (show f z = j from hz).symm.trans hz'

variable {K : Type u} [TopologicalSpace K] [CompactSpace K]

private theorem tube {F : Set (S × K)} (hf : IsClosed F) {U : Set K} (hu : IsOpen U) :
    IsOpen {x : S | ∀ y : K, (x, y) ∈ F → y ∈ U} := by
  have ht := (isClosedMap_fst_of_compactSpace _
    (hf.inter (hu.isClosed_compl.preimage continuous_snd))).isOpen_compl
  convert ht using 1
  ext x
  simp only [mem_ofPred_eq, mem_compl_iff, mem_image, Prod.exists, mem_inter_iff, mem_preimage]
  grind

omit [CompactSpace K] in
private theorem union_fibers {V : S → Set K} (ho : ∀ x, IsOpen (V x)) {f : S → S}
    (hl : ∀ x, ∀ᶠ y in 𝓝 x, f y = f x) : IsOpen {p : S × K | p.2 ∈ V (f p.1)} := by
  refine isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  have he := (continuous_fst.tendsto p).eventually (hl p.1)
  have hn := (continuous_snd.tendsto p).eventually ((ho (f p.1)).eventually_mem hp)
  filter_upwards [he, hn] with q hq hq'
  change f q.1 = f p.1 at hq
  exact (show q.2 ∈ V (f q.1) by rw [hq]; exact hq')

private theorem product_normal [T2Space K] (h : Short S) (hc : Cuts S) (hs : IsStationary S)
    (hk : lift.{0} #(K ⊕ K) < lift.{u} (Order.cof Omega2)) : NormalSpace (S × K) := by
  refine ⟨fun F G hf hg hd ↦ ?_⟩
  have sep (x : S) := normal_separation (hf.preimage (continuous_const.prodMk continuous_id))
    (hg.preimage (continuous_const.prodMk continuous_id))
    (show Disjoint (Prod.mk x ⁻¹' F) (Prod.mk x ⁻¹' G) from hd.preimage _)
  unfold SeparatedNhds at sep
  choose U V hu hv hfu hgv hd' using sep
  let W (x : S) := {z : S | ∀ y, (z, y) ∈ F → y ∈ U x} ∩
    {z : S | ∀ y, (z, y) ∈ G → y ∈ V x}
  have ho (x : S) : IsOpen (W x) := (tube hf (hu x)).inter (tube hg (hv x))
  have hw (x : S) : ∃ i, x ∈ W i := ⟨x, fun _ hy ↦ hfu x hy, fun _ hy ↦ hgv x hy⟩
  let A : K ⊕ K → Set S := Sum.elim (fun y ↦ {x | (x, y) ∉ F}) (fun y ↦ {x | (x, y) ∉ G})
  have ha (i : K ⊕ K) : IsOpen (A i) := by
    cases i with
    | inl y => exact hf.isOpen_compl.preimage (continuous_id.prodMk continuous_const)
    | inr y => exact hg.isOpen_compl.preimage (continuous_id.prodMk continuous_const)
  obtain ⟨a, b, ht⟩ := common_tail hs hk ha
  have htail (x : S) (hx : b < x.val) : x ∈ W a := by
    constructor
    · intro y hy
      apply hfu a
      by_contra hn
      exact ht (.inl y) hn x hx hy
    intro y hy
    apply hgv a
    by_contra hn
    exact ht (.inr y) hn x hx hy
  obtain ⟨f, hf'⟩ := choose_global h hc ho hw a b htail
  have hl (x : S) := (hf' x).2
  exact ⟨_, _, union_fibers hu hl, union_fibers hv hl, fun p hp ↦ (hf' p.1).1.1 p.2 hp,
    fun p hp ↦ (hf' p.1).1.2 p.2 hp,
    disjoint_left.mpr fun p hp hq ↦ disjoint_left.mp (hd' (f p.1)) hp hq⟩

private theorem omega_one_bound :
    let K := Iic (Ordinal.omega 1 : Ordinal.{0})
    lift.{0} #(K ⊕ K) < lift.{1} (Order.cof Omega2) := by
  dsimp
  rw [mk_sum, lift_id, ← Iio_succ, Ordinal.cardinalMk_Iio,
    succ_eq_add_one, Ordinal.card_add_one, Ordinal.card_omega, cof_omega2,
    Cardinal.add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _)),
    ← lift_add, Cardinal.add_eq_self (aleph0_le_aleph _), lift_uzero, lift_lt]
  exact lt_succ _

open LadderSystems SquareSequence

private theorem square_cuts {C : Omega2 → Set Omega2} (hC : IsSquareSeq C)
    (he : ∀ γ, {a ∈ S | a < γ ∧ IsAcc (C γ) a}.Subsingleton) : Cuts S := by
  intro γ _
  by_cases hh : ∃ x : S, x.val < γ
  · obtain ⟨x₀, hx₀⟩ := hh
    have threshold : ∃ a < γ, ∀ x : S, x.val < γ → IsAcc (C γ) x.val → x.val ≤ a := by
      by_cases hm : ∃ z : S, z.val < γ ∧ IsAcc (C γ) z.val
      · obtain ⟨z, hz, hz'⟩ := hm
        exact ⟨z.val, hz, fun x hx hx' ↦
          (he γ ⟨x.property, hx, hx'⟩ ⟨z.property, hz, hz'⟩).le⟩
      exact ⟨x₀.val, hx₀, fun x hx hx' ↦ (hm ⟨x, hx, hx'⟩).elim⟩
    obtain ⟨a, ha, ha'⟩ := threshold
    refine ⟨fun x ↦ SquareSequence.nxt C (max x.val a) γ, fun x hx ↦ ?_⟩
    have hm := max_lt hx ha
    refine ⟨(le_max_left _ _).trans (SquareSequence.le_nxt hC hm),
      SquareSequence.nxt_lt C hm, ?_⟩
    by_cases hl : x.val ≤ a
    · have hn : ∀ᶠ y : S in 𝓝 x, y.val ≤ a :=
        (SuccOrder.isOpen_Iic.preimage continuous_subtypeVal).mem_nhds (show x.val ∈ Iic a from hl)
      filter_upwards [hn] with y hy
      rw [max_eq_right hl, max_eq_right hy]
    have hn : ¬ IsAcc (C γ) x.val := fun h ↦ hl (ha' x hx h)
    unfold IsAcc at hn
    push Not at hn
    obtain ⟨b, hb, hg⟩ := hn
    have hnear : ∀ᶠ y : S in 𝓝 x, y.val ∈ Ioc b x.val :=
      (SuccOrder.isOpen_Ioc.preimage continuous_subtypeVal).mem_nhds
        (show x.val ∈ Ioc b x.val from ⟨hb, le_rfl⟩)
    filter_upwards [hnear] with y hy
    refine nxt_eq_of_empty hC (max_le_max hy.2 le_rfl) hm ?_
    intro c hc hle
    rw [max_eq_left (le_of_not_ge hl)]
    exact not_lt.mpr (hg _ hc (hy.1.trans_le ((le_max_left _ _).trans hle)))
  exact ⟨Subtype.val, fun x hx ↦ (hh ⟨x, hx⟩).elim⟩

private theorem square_example (h : SquareOmegaOne) :
    ∃ S : Set Omega2, Short S ∧ Cuts S ∧ IsStationary S := by
  obtain ⟨C, hC⟩ := h
  obtain ⟨S, hl, hs, he⟩ := LadderSystems.Square.stationary_sparse hC
  refine ⟨S, fun x ↦ ?_, square_cuts hC he, hs⟩
  obtain ⟨s⟩ := hl x.property
  exact ⟨s.rung, s.below, s.cofinal⟩

/-- The positive consistency direction of Tall's Question F3 (TBE-OP-3666). -/
theorem small_covers (h : SquareOmegaOne) :
    FirstCountableAlephOneParacompactNotParacompact := by
  obtain ⟨S, hl, hc, hs⟩ := square_example h
  exact ⟨S, inferInstance, inferInstance, inferInstance, first_countable hl,
    refine_small hl hc hs, not_paracompact hl hs⟩

/-- The positive consistency direction of Tall's Question F2 (TBE-OP-4246). -/
theorem normal_product (h : SquareOmegaOne) :
    FirstCountableProductOmegaOnePlusOneNormalNotParacompact := by
  obtain ⟨S, hl, hc, hs⟩ := square_example h
  have : CompactSpace (Iic (Ordinal.omega 1 : Ordinal.{0})) := by
    apply isCompact_iff_compactSpace.mp
    rw [← Icc_bot]
    exact isCompact_Icc
  exact ⟨S, inferInstance, inferInstance, inferInstance, first_countable hl,
    product_normal hl hc hs omega_one_bound, not_paracompact hl hs⟩

end TopologyByExample.OpenProblems.Resolved.TallStationary
