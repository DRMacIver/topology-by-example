/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0HomologyCone
public import TopologyByExample.Slices.FiniteT0.McCordGluing

/-!
# Order chains compute the singular homology of a finite space

For a finite partial order `P` with the upper-set topology, the comparison chain map
`OrderHomology.comparison P` from the rational chain complex of the order complex of `P` to the
singular chain complex of `P` is a quasi-isomorphism (`OrderHomology.quasiIso_comparison`): the
singular rational homology of a finite T₀ space is the simplicial homology of the order complex of
its specialization order.

The proof is McCord's local-to-global argument (*Singular homology groups and homotopy groups of
finite topological spaces*, Duke Math. J. 33 (1966), not checked against the source), done at the
level of chains, by induction on upper sets `W`. If `a` is minimal in `W` and `W ≠ ↑a`, the open
sets `A = ↑a` and `B = W \ {a}` cover `W`, and every chain of `W` lies in `A` or in `B`. The order
complex then has a Mayer–Vietoris short exact sequence on the nose (`orderMVShortComplex`), which
the comparison maps to the singular Mayer–Vietoris sequence of `{A, B}`-small chains
(`mvComparison`). The five lemma and the small-chains theorem
(`TopologyByExample.isIso_smallChainInclusion_homology`) reduce the claim for `W` to `A`, `B` and
`A ∩ B`; the principal upper set `A` is the base case
(`TopologyByExample.Wip.FiniteT0HomologyCone`).

The argument mirrors `TopologyByExample.McCord.quasiIso_of_principalOpen` in
`TopologyByExample.Slices.FiniteT0.McCordGluing`; the helpers `prodChainMap` and
`prodChainMap_quasiIso` below are copies of private declarations of that file.

## Main results

* `OrderHomology.orderMVShortExact`: the Mayer–Vietoris sequence of order complexes is exact.
* `OrderHomology.quasiIso_comparison_of_cover`: the gluing step.
* `OrderHomology.quasiIso_comparison`: the comparison is a quasi-isomorphism.
* `OrderHomology.homologyIsoSingularHomology`: `Hₙ` of the order complex is `Hₙ(P; ℚ)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Convexity Set Topology

universe u

/-! ### Chains inside a subset -/

namespace TopologyByExample.Lefschetz.Chain

variable {P : Type u} [PartialOrder P] {k : ℕ}

theorem map_injective {Q : Type u} [PartialOrder Q] (f : P ↪o Q) :
    Function.Injective (map f : Chain P k → Chain Q k) := fun _ _ h ↦
  Chain.ext (Finset.map_injective f.toEmbedding (congrArg Chain.carrier h))

open Classical in
/-- A chain of `P` contained in `U`, as a chain of `U`. -/
def restrict (s : Chain P k) (U : Set P) (h : ∀ x ∈ s.carrier, x ∈ U) : Chain U k where
  carrier := s.carrier.subtype (· ∈ U)
  isChain := fun x hx y hy hne ↦
    s.isChain (Finset.mem_subtype.mp hx) (Finset.mem_subtype.mp hy) fun h ↦ hne (Subtype.ext h)
  card_eq := by rw [Finset.card_subtype, Finset.filter_true_of_mem h, s.card_eq]

theorem map_restrict (s : Chain P k) (U : Set P) (h : ∀ x ∈ s.carrier, x ∈ U) :
    (s.restrict U h).map (OrderEmbedding.subtype (· ∈ U)) = s := by
  classical
  exact Chain.ext (Finset.subtype_map_of_mem h)

end TopologyByExample.Lefschetz.Chain

namespace TopologyByExample.OrderHomology

open Lefschetz

variable {P : Type u} [PartialOrder P]

/-- The inclusion of a subset, as an order embedding. -/
abbrev inclSub (U : Set P) : U ↪o P := OrderEmbedding.subtype (· ∈ U)

/-- The inclusion of `U ∩ V` into `U`, as an order embedding. -/
def inclInterLeft (U V : Set P) : ↥(U ∩ V) ↪o U :=
  OrderEmbedding.ofMapLEIff (Set.inclusion inter_subset_left) fun _ _ ↦ Iff.rfl

/-- The inclusion of `U ∩ V` into `V`, as an order embedding. -/
def inclInterRight (U V : Set P) : ↥(U ∩ V) ↪o V :=
  OrderEmbedding.ofMapLEIff (Set.inclusion inter_subset_right) fun _ _ ↦ Iff.rfl

theorem inclInterLeft_trans (U V : Set P) :
    (inclInterLeft U V).trans (inclSub U) = inclSub (U ∩ V) := RelEmbedding.ext fun _ ↦ rfl

theorem inclInterRight_trans (U V : Set P) :
    (inclInterRight U V).trans (inclSub V) = inclSub (U ∩ V) := RelEmbedding.ext fun _ ↦ rfl

theorem mapChainSpace_comp {Q R : Type u} [PartialOrder Q] [PartialOrder R] (f : P ↪o Q)
    (g : Q ↪o R) (k : ℕ) :
    mapChainSpace g k ∘ₗ mapChainSpace f k = mapChainSpace (f.trans g) k := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [mapChainSpace_single, Chain.map_map]

theorem mapChainSpace_injective {Q : Type u} [PartialOrder Q] (f : P ↪o Q) (k : ℕ) :
    Function.Injective (mapChainSpace f k) :=
  Finsupp.mapDomain_injective (Chain.map_injective f)

/-- A chain-space vector comes from `U` exactly when all the chains in its support lie in `U`. -/
theorem mem_range_mapChainSpace_inclSub {U : Set P} {k : ℕ} {z : ChainSpace P k} :
    z ∈ LinearMap.range (mapChainSpace (inclSub U) k) ↔
      ∀ s ∈ z.support, ∀ x ∈ s.carrier, x ∈ U := by
  classical
  constructor
  · rintro ⟨a, rfl⟩ s hs x hx
    obtain ⟨t, -, rfl⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support hs)
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.mp hx
    exact y.property
  · intro h
    refine ⟨Finsupp.comapDomain (Chain.map (inclSub U)) z (Chain.map_injective _).injOn, ?_⟩
    refine Finsupp.mapDomain_comapDomain _ (Chain.map_injective _) z fun s hs ↦ ?_
    exact ⟨s.restrict U (h s hs), Chain.map_restrict s U (h s hs)⟩

/-! ### The Mayer–Vietoris sequence of order complexes -/

variable (U V : Set P)

/-- The first map of the Mayer–Vietoris sequence of order complexes, `c ↦ (c, -c)`. -/
def orderMVIn : orderChainComplex ↥(U ∩ V) ⟶
    prodChainComplex (orderChainComplex U) (orderChainComplex V) :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace (inclInterLeft U V) (n + 1)).prod
      (-mapChainSpace (inclInterRight U V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ Prod.ext ?_ ?_)
    · change ((orderChainComplex U).d (n + 1) n).hom _ =
        mapChainSpace (inclInterLeft U V) (n + 1) (((orderChainComplex _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
      exact congr($(boundary_comp_mapChainSpace (inclInterLeft U V) (n + 1)) c)
    · change ((orderChainComplex V).d (n + 1) n).hom (-_) =
        -mapChainSpace (inclInterRight U V) (n + 1) (((orderChainComplex _).d (n + 1) n).hom c)
      rw [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom,
        map_neg]
      exact congr(-$(boundary_comp_mapChainSpace (inclInterRight U V) (n + 1)) c)

/-- The second map of the Mayer–Vietoris sequence of order complexes, `(a, b) ↦ a + b`. -/
def orderMVOut : prodChainComplex (orderChainComplex U) (orderChainComplex V) ⟶
    orderChainComplex P :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom ((mapChainSpace (inclSub U) (n + 1)).coprod
      (mapChainSpace (inclSub V) (n + 1)))) fun n ↦ by
    refine ModuleCat.hom_ext (LinearMap.ext fun ab ↦ ?_)
    change ((orderChainComplex P).d (n + 1) n).hom (mapChainSpace (inclSub U) (n + 2) ab.1 +
        mapChainSpace (inclSub V) (n + 2) ab.2) =
      mapChainSpace (inclSub U) (n + 1) (((orderChainComplex U).d (n + 1) n).hom ab.1) +
        mapChainSpace (inclSub V) (n + 1) (((orderChainComplex V).d (n + 1) n).hom ab.2)
    rw [orderChainComplex_d, orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
      ModuleCat.hom_ofHom, ModuleCat.hom_ofHom, map_add]
    exact congr($(boundary_comp_mapChainSpace (inclSub U) (n + 1)) ab.1 +
      $(boundary_comp_mapChainSpace (inclSub V) (n + 1)) ab.2)

/-- The Mayer–Vietoris short complex of order chain complexes
`0 ⟶ C(U ∩ V) ⟶ C(U) × C(V) ⟶ C(P) ⟶ 0`. -/
abbrev orderMVShortComplex : ShortComplex (ChainComplex (ModuleCat.{u} ℚ) ℕ) where
  X₁ := orderChainComplex ↥(U ∩ V)
  X₂ := prodChainComplex (orderChainComplex U) (orderChainComplex V)
  X₃ := orderChainComplex P
  f := orderMVIn U V
  g := orderMVOut U V
  zero := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change mapChainSpace (inclSub U) (n + 1) (mapChainSpace (inclInterLeft U V) (n + 1) c) +
      mapChainSpace (inclSub V) (n + 1) (-mapChainSpace (inclInterRight U V) (n + 1) c) = 0
    rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
      mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]

theorem orderMV_f_apply (n : ℕ) (c : ChainSpace ↥(U ∩ V) (n + 1)) :
    (orderMVShortComplex U V).f.f n c =
      (mapChainSpace (inclInterLeft U V) (n + 1) c,
        -mapChainSpace (inclInterRight U V) (n + 1) c) := rfl

theorem orderMV_g_apply (n : ℕ) (a : ChainSpace U (n + 1)) (b : ChainSpace V (n + 1)) :
    (orderMVShortComplex U V).g.f n (a, b) =
      mapChainSpace (inclSub U) (n + 1) a + mapChainSpace (inclSub V) (n + 1) b := rfl

/-- The Mayer–Vietoris sequence of order complexes is short exact when every chain lies in `U` or
in `V`. -/
theorem orderMVShortExact
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V)) :
    (orderMVShortComplex U V).ShortExact := by
  classical
  apply HomologicalComplex.shortExact_of_degreewise_shortExact
  intro n
  apply ModuleCat.shortComplex_shortExact
  · rintro ⟨a, b⟩
    change (orderMVShortComplex U V).g.f n (a, b) = 0 ↔
      (a, b) ∈ Set.range ((orderMVShortComplex U V).f.f n)
    rw [orderMV_g_apply]
    constructor
    · intro hab
      have hz : mapChainSpace (inclSub U) (n + 1) a ∈
          LinearMap.range (mapChainSpace (inclSub (U ∩ V)) (n + 1)) := by
        rw [mem_range_mapChainSpace_inclSub]
        intro s hs x hx
        refine ⟨mem_range_mapChainSpace_inclSub.mp ⟨a, rfl⟩ s hs x hx, ?_⟩
        rw [eq_neg_of_add_eq_zero_left hab, ← map_neg] at hs
        exact mem_range_mapChainSpace_inclSub.mp ⟨-b, rfl⟩ s hs x hx
      obtain ⟨c, hc⟩ := hz
      refine ⟨c, ?_⟩
      rw [orderMV_f_apply]
      apply Prod.ext
      · apply mapChainSpace_injective (inclSub U)
        rw [← hc, ← inclInterLeft_trans U V, ← mapChainSpace_comp]
        rfl
      · change -mapChainSpace (inclInterRight U V) (n + 1) c = b
        rw [neg_eq_iff_eq_neg]
        apply mapChainSpace_injective (inclSub V)
        have h1 : mapChainSpace (inclSub V) (n + 1)
            (mapChainSpace (inclInterRight U V) (n + 1) c) =
            mapChainSpace (inclSub (U ∩ V)) (n + 1) c := by
          rw [← inclInterRight_trans U V, ← mapChainSpace_comp]
          rfl
        rw [h1, hc, map_neg]
        exact eq_neg_of_add_eq_zero_left hab
    · rintro ⟨c, hc⟩
      have hc' : (mapChainSpace (inclInterLeft U V) (n + 1) c,
          -mapChainSpace (inclInterRight U V) (n + 1) c) = (a, b) := hc
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hc'
      rw [map_neg, ← LinearMap.comp_apply, ← LinearMap.comp_apply, mapChainSpace_comp,
        mapChainSpace_comp, inclInterLeft_trans, inclInterRight_trans, add_neg_cancel]
  · intro c c' h
    have h1 := congrArg Prod.fst h
    change ((orderMVShortComplex U V).f.f n c).1 = ((orderMVShortComplex U V).f.f n c').1 at h1
    rw [orderMV_f_apply, orderMV_f_apply] at h1
    exact mapChainSpace_injective _ _ h1
  · intro z
    change ∃ ab, (orderMVShortComplex U V).g.f n ab = z
    induction z using Finsupp.induction_linear with
    | zero => exact ⟨0, map_zero _⟩
    | add z z' hz hz' =>
      obtain ⟨ab, rfl⟩ := hz
      obtain ⟨ab', rfl⟩ := hz'
      exact ⟨ab + ab', map_add _ _ _⟩
    | single s r =>
      rcases hcov (n + 1) s with h | h
      · refine ⟨(Finsupp.single (s.restrict U h) r, 0), ?_⟩
        rw [orderMV_g_apply, map_zero, add_zero, mapChainSpace_single, Chain.map_restrict]
      · refine ⟨(0, Finsupp.single (s.restrict V h) r), ?_⟩
        rw [orderMV_g_apply, map_zero, zero_add, mapChainSpace_single, Chain.map_restrict]

/-! ### Products of chain maps

The next two declarations copy private declarations of
`TopologyByExample.Slices.FiniteT0.McCordGluing`. -/

section Prod

variable {K L K' L' : ChainComplex (ModuleCat.{u} ℚ) ℕ}

/-- The product of two chain maps. -/
def prodChainMap (f : K ⟶ K') (g : L ⟶ L') : prodChainComplex K L ⟶ prodChainComplex K' L' where
  f n := ModuleCat.ofHom ((f.f n).hom.prodMap (g.f n).hom)
  comm' i j _ := by
    apply ModuleCat.hom_ext
    apply LinearMap.ext
    rintro ⟨a, b⟩
    exact Prod.ext (congrArg (fun m : K.X i ⟶ K'.X j ↦ m a) (f.comm i j))
      (congrArg (fun m : L.X i ⟶ L'.X j ↦ m b) (g.comm i j))

/-- The product of two quasi-isomorphisms is a quasi-isomorphism. -/
theorem prodChainMap_quasiIso (f : K ⟶ K') (g : L ⟶ L') [QuasiIso f] [QuasiIso g] :
    QuasiIso (prodChainMap f g) := by
  rw [quasiIso_iff]
  intro n
  rw [quasiIsoAt_iff_isIso_homologyMap]
  let e := (prodChainComplexHomologyEquiv K L n).trans
    (((asIso (HomologicalComplex.homologyMap f n)).toLinearEquiv.prodCongr
      (asIso (HomologicalComplex.homologyMap g n)).toLinearEquiv).trans
        (prodChainComplexHomologyEquiv K' L' n).symm)
  suffices he : HomologicalComplex.homologyMap (prodChainMap f g) n =
      ModuleCat.ofHom e.toLinearMap by
    rw [he]
    exact (LinearEquiv.toModuleIso e).isIso_hom
  apply ModuleCat.hom_ext
  apply LinearMap.ext
  intro x
  apply (prodChainComplexHomologyEquiv K' L' n).injective
  change (_, _) = (prodChainComplexHomologyEquiv K' L' n) (e x)
  simp only [e, LinearEquiv.trans_apply, LinearEquiv.apply_symm_apply,
    LinearEquiv.prodCongr_apply, Iso.toLinearEquiv_apply, asIso_hom]
  apply Prod.ext
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainFst K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainFst K L) n ≫
        HomologicalComplex.homologyMap f n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl
  · change (_ ≫ HomologicalComplex.homologyMap (prodChainSnd K' L') n) x =
      (HomologicalComplex.homologyMap (prodChainSnd K L) n ≫
        HomologicalComplex.homologyMap g n) x
    rw [← HomologicalComplex.homologyMap_comp, ← HomologicalComplex.homologyMap_comp]
    rfl

end Prod

/-! ### Comparing the two Mayer–Vietoris sequences -/

section Compare

variable [TopologicalSpace P] [Topology.IsUpperSet P]

theorem compareChain_naturality {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (f : P ↪o Q) (hf : Continuous f) (n : ℕ) :
    compareChain Q n ∘ₗ mapChainSpace f (n + 1) =
      concreteMapChain ℚ ⟨f, hf⟩ n ∘ₗ compareChain P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [compareChain_single, mapChainSpace_single, concreteMapChain_single, comp_simplex f hf]

theorem continuous_orderEmbedding {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (f : P ↪o Q) : Continuous f :=
  Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone

theorem range_simplex_subset {n : ℕ} (s : Chain P (n + 1)) :
    Set.range (simplex s) ⊆ s.carrier := by
  rintro _ ⟨t, rfl⟩
  exact s.vertex_mem _

/-- The simplex of a chain lying in `U` or in `V` is `{U, V}`-small. -/
theorem isSmallSimplex_simplex
    (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))
    {n : ℕ} (s : Chain P (n + 1)) : IsSmallSimplex U V (simplex s) :=
  (hcov (n + 1) s).imp (fun h ↦ (range_simplex_subset s).trans h)
    (fun h ↦ (range_simplex_subset s).trans h)

variable (hcov : ∀ k (s : Chain P k), (∀ x ∈ s.carrier, x ∈ U) ∨ (∀ x ∈ s.carrier, x ∈ V))

/-- In degree `n`, the comparison into `{U, V}`-small singular chains. -/
def smallCompareChain (n : ℕ) : ChainSpace P (n + 1) →ₗ[ℚ] SmallChain ℚ U V n :=
  Finsupp.lmapDomain ℚ ℚ fun s ↦ ⟨simplex s, isSmallSimplex_simplex U V hcov s⟩

theorem smallChainIncl_comp_smallCompareChain (n : ℕ) :
    smallChainIncl ℚ U V n ∘ₗ smallCompareChain U V hcov n = compareChain P n := by
  refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
  simp [smallChainIncl, smallCompareChain, compareChain_single]

/-- The comparison chain map into `{U, V}`-small singular chains. -/
def smallComparison : orderChainComplex P ⟶ smallSingularChainComplex ℚ U V :=
  ChainComplex.ofHom (fun n ↦ ModuleCat.ofHom (smallCompareChain U V hcov n)) fun n ↦ by
    rw [orderChainComplex_d, smallSingularChainComplex_d_succ]
    refine ModuleCat.hom_ext (LinearMap.ext fun c ↦ smallChainIncl_injective ℚ U V n ?_)
    change smallChainIncl ℚ U V n (smallBoundary ℚ U V n (smallCompareChain U V hcov (n + 1) c)) =
      smallChainIncl ℚ U V n (smallCompareChain U V hcov n (boundary P (n + 1) c))
    rw [← LinearMap.comp_apply (smallChainIncl ℚ U V n), smallChainIncl_comp_smallBoundary,
      LinearMap.comp_apply, ← LinearMap.comp_apply (smallChainIncl ℚ U V (n + 1)),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply (smallChainIncl ℚ U V n),
      smallChainIncl_comp_smallCompareChain, ← LinearMap.comp_apply,
      concreteBoundary_comp_compareChain, LinearMap.comp_apply]

theorem smallComparison_comp_inclusion :
    smallComparison U V hcov ≫ smallChainInclusion ℚ U V = comparison P :=
  HomologicalComplex.hom_ext _ _ fun n ↦
    ModuleCat.hom_ext (smallChainIncl_comp_smallCompareChain U V hcov n)

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_f_apply (n : ℕ) (c : ConcreteChain ℚ ↥(U ∩ V) n) :
    (mayerVietorisShortComplex ℚ U V).f.f n c =
      (concreteMapChain ℚ (mvInclUVToU U V) n c, -concreteMapChain ℚ (mvInclUVToV U V) n c) := by
  apply Prod.ext
  · change concreteMapChain ℚ (mvInclUVToU U V) n c - 0 = _
    rw [sub_zero]
  · change 0 - concreteMapChain ℚ (mvInclUVToV U V) n c = _
    rw [zero_sub]

omit [PartialOrder P] [Topology.IsUpperSet P] in
theorem singularMV_g_apply (n : ℕ) (a : ConcreteChain ℚ U n) (b : ConcreteChain ℚ V n) :
    (mayerVietorisShortComplex ℚ U V).g.f n (a, b) =
      smallMapFromU ℚ U V n a + smallMapFromV ℚ U V n b := rfl

/-- The comparison maps the Mayer–Vietoris sequence of order complexes to the singular one. -/
def mvComparison : orderMVShortComplex U V ⟶ mayerVietorisShortComplex ℚ U V where
  τ₁ := comparison ↥(U ∩ V)
  τ₂ := prodChainMap (comparison U) (comparison V)
  τ₃ := smallComparison U V hcov
  comm₁₂ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext fun c ↦ ?_)
    change (mayerVietorisShortComplex ℚ U V).f.f n (compareChain _ n c) =
      (prodChainMap (comparison U) (comparison V)).f n ((orderMVShortComplex U V).f.f n c)
    rw [orderMV_f_apply, singularMV_f_apply]
    refine Prod.ext ?_ ?_
    · exact congr($(compareChain_naturality (inclInterLeft U V)
        (continuous_orderEmbedding _) n) c).symm
    · change -_ = compareChain V n (-_)
      rw [map_neg]
      exact congr(-$(compareChain_naturality (inclInterRight U V)
        (continuous_orderEmbedding _) n) c).symm
  comm₂₃ := by
    refine HomologicalComplex.hom_ext _ _ fun n ↦ ModuleCat.hom_ext (LinearMap.ext ?_)
    rintro ⟨a, b⟩
    change (mayerVietorisShortComplex ℚ U V).g.f n (compareChain U n a, compareChain V n b) =
      smallCompareChain U V hcov n ((orderMVShortComplex U V).g.f n (a, b))
    rw [orderMV_g_apply, singularMV_g_apply, map_add]
    symm
    congr 1
    · change (smallCompareChain U V hcov n ∘ₗ mapChainSpace (inclSub U) (n + 1)) a =
        (smallMapFromU ℚ U V n ∘ₗ compareChain U n) a
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromU, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub U) continuous_subtypeVal s).symm
    · change (smallCompareChain U V hcov n ∘ₗ mapChainSpace (inclSub V) (n + 1)) b =
        (smallMapFromV ℚ U V n ∘ₗ compareChain V n) b
      congr 1
      refine Finsupp.lhom_ext' fun s ↦ LinearMap.ext_ring ?_
      simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, mapChainSpace_single,
        compareChain_single, smallCompareChain, smallMapFromV, Finsupp.lmapDomain_apply,
        Finsupp.mapDomain_single]
      congr 2
      exact (comp_simplex (inclSub V) continuous_subtypeVal s).symm

include hcov in
/-- **Gluing.** If every chain lies in one of two open sets `U` and `V`, and the comparison is a
quasi-isomorphism for `U`, `V` and `U ∩ V`, then it is one for the whole space. -/
theorem quasiIso_comparison_of_cover (hU : IsOpen U) (hV : IsOpen V)
    (hu : QuasiIso (comparison U)) (hv : QuasiIso (comparison V))
    (huv : QuasiIso (comparison ↥(U ∩ V))) : QuasiIso (comparison P) := by
  have hUV : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    rcases hcov 1 ⟨{x}, by simp, by simp⟩ with h | h
    · exact Or.inl (h x (Finset.mem_singleton_self x))
    · exact Or.inr (h x (Finset.mem_singleton_self x))
  have h3 : QuasiIso (smallComparison U V hcov) :=
    HomologicalComplex.HomologySequence.quasiIso_τ₃ (mvComparison U V hcov)
      (orderMVShortExact U V hcov) (mayerVietorisShortExact ℚ U V) huv
      (prodChainMap_quasiIso _ _)
  have hincl : QuasiIso (smallChainInclusion ℚ U V) := by
    rw [quasiIso_iff]
    intro n
    exact (quasiIsoAt_iff_isIso_homologyMap _ _).2
      (isIso_smallChainInclusion_homology ℚ hU hV hUV n)
  rw [← smallComparison_comp_inclusion U V hcov]
  infer_instance

end Compare

/-! ### Transport, the empty case and induction over upper sets -/

section Induction

theorem isIso_orderChainMap_of_orderIso {Q : Type u} [PartialOrder Q] (e : P ≃o Q) :
    IsIso (orderChainMap e.toOrderEmbedding) := by
  have h1 : e.toOrderEmbedding.trans e.symm.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.symm_apply_apply x
  have h2 : e.symm.toOrderEmbedding.trans e.toOrderEmbedding = RelEmbedding.refl (· ≤ ·) :=
    RelEmbedding.ext fun x ↦ e.apply_symm_apply x
  exact ⟨⟨orderChainMap e.symm.toOrderEmbedding,
    by rw [orderChainMap_comp, h1, orderChainMap_refl],
    by rw [orderChainMap_comp, h2, orderChainMap_refl]⟩⟩

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- The comparison is a quasi-isomorphism for `P` if it is one for an order-isomorphic `Q`. -/
theorem quasiIso_comparison_of_orderIso {Q : Type u} [PartialOrder Q] [TopologicalSpace Q]
    [Topology.IsUpperSet Q] (e : P ≃o Q) (h : QuasiIso (comparison Q)) :
    QuasiIso (comparison P) := by
  have hc : Continuous e.toOrderEmbedding := continuous_orderEmbedding _
  have hc' : Continuous e.symm.toOrderEmbedding := continuous_orderEmbedding _
  let he : P ≃ₜ Q := { e.toEquiv with continuous_toFun := hc, continuous_invFun := hc' }
  have hq : QuasiIso (concreteSingularChainMap ℚ ⟨e.toOrderEmbedding, hc⟩) :=
    McCord.quasiIso_concreteSingularChainMap_of_homotopyEquiv ℚ he.toHomotopyEquiv
  have := isIso_orderChainMap_of_orderIso e
  have : QuasiIso (comparison P ≫ concreteSingularChainMap ℚ ⟨e.toOrderEmbedding, hc⟩) := by
    rw [comparison_naturality e.toOrderEmbedding hc]
    infer_instance
  exact quasiIso_of_comp_right (comparison P) (concreteSingularChainMap ℚ ⟨_, hc⟩)

theorem exactAt_of_subsingleton {K : ChainComplex (ModuleCat.{u} ℚ) ℕ} (n : ℕ)
    (h : Subsingleton (K.X n)) : K.ExactAt n := by
  rw [HomologicalComplex.exactAt_iff, ShortComplex.moduleCat_exact_iff]
  intro x _
  exact ⟨0, h.elim _ _⟩

/-- The comparison is a quasi-isomorphism for the empty partial order. -/
theorem quasiIso_comparison_of_isEmpty [IsEmpty P] : QuasiIso (comparison P) := by
  rw [quasiIso_iff]
  intro n
  have h1 : Subsingleton ((orderChainComplex P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)⟩
  have h2 : Subsingleton ((concreteSingularChainComplex ℚ P).X n) :=
    ⟨fun a b ↦ Finsupp.ext fun σ ↦ isEmptyElim (σ default)⟩
  rw [quasiIsoAt_iff_exactAt _ _ (exactAt_of_subsingleton n h1)]
  exact exactAt_of_subsingleton n h2

/-- A subset `A` of `W`, seen inside `W`, is order-isomorphic to `A`. -/
def subtypeWithin {A W : Set P} (h : A ⊆ W) : ↥(Subtype.val ⁻¹' A : Set W) ≃o ↥A where
  toFun x := ⟨x.val.val, x.property⟩
  invFun x := ⟨⟨x.val, h x.property⟩, x.property⟩
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := Iff.rfl

variable [Finite P]

/-- The comparison is a quasi-isomorphism on every upper set. -/
theorem quasiIso_comparison_upperSet (W : Set P) (hW : IsUpperSet W) :
    QuasiIso (comparison W) := by
  classical
  induction W using (measure (Set.ncard : Set P → ℕ)).wf.induction with
  | h W ih =>
    by_cases hw : W.Nonempty
    · obtain ⟨a, ha⟩ := exists_minimal_of_wellFoundedLT (fun x ↦ x ∈ W) hw
      by_cases h_eq : W = Ici a
      · subst h_eq
        exact quasiIso_comparison_of_bot (a := ⟨a, le_rfl⟩) fun x ↦ x.property
      let B : Set P := W \ {a}
      have hB : IsUpperSet B := by
        intro x y hxy hx
        refine ⟨hW hxy hx.1, fun hy ↦ hx.2 ?_⟩
        have hy' : y = a := hy
        have hxa : x ≤ a := hy' ▸ hxy
        exact le_antisymm hxa (ha.2 hx.1 hxa)
      have hBW : B ⊆ W := sdiff_subset
      have hABW : Ici a ∩ B ⊆ W := inter_subset_right.trans hBW
      have hltB : B ⊂ W := ⟨hBW, fun h ↦ (h ha.1).2 rfl⟩
      have hltAB : Ici a ∩ B ⊂ W := (inter_subset_right : Ici a ∩ B ⊆ B).trans_ssubset hltB
      let A' : Set W := Subtype.val ⁻¹' Ici a
      let B' : Set W := Subtype.val ⁻¹' B
      have hA' : IsOpen A' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        ((IsUpperSet.Ici a).preimage (Subtype.mono_coe _))
      have hB' : IsOpen B' := Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        (hB.preimage (Subtype.mono_coe _))
      refine quasiIso_comparison_of_cover A' B' (fun k s ↦ ?_) hA' hB' ?_ ?_ ?_
      · by_cases has : (⟨a, ha.1⟩ : W) ∈ s.carrier
        · left
          intro x hx
          rcases s.isChain.total has hx with h | h
          · exact h
          · change a ≤ x.val
            exact le_of_eq (le_antisymm (show x.val ≤ a from h) (ha.2 x.property h)).symm
        · right
          intro x hx
          refine ⟨x.property, fun hxa ↦ has ?_⟩
          have : x = ⟨a, ha.1⟩ := Subtype.ext hxa
          rwa [← this]
      · exact quasiIso_comparison_of_bot (a := ⟨⟨a, ha.1⟩, le_rfl⟩) fun x ↦ x.property
      · exact quasiIso_comparison_of_orderIso (subtypeWithin (A := B) hBW)
          (ih B (ncard_lt_ncard hltB) hB)
      · exact quasiIso_comparison_of_orderIso (subtypeWithin (A := Ici a ∩ B) hABW)
          (ih (Ici a ∩ B) (ncard_lt_ncard hltAB) ((IsUpperSet.Ici a).inter hB))
    · have he : W = ∅ := not_nonempty_iff_eq_empty.mp hw
      subst he
      exact quasiIso_comparison_of_isEmpty

variable (P) in
/-- **The order complex computes singular homology.** For a finite partial order with the
upper-set topology, the comparison chain map from order chains to singular chains is a
quasi-isomorphism. -/
theorem quasiIso_comparison : QuasiIso (comparison P) :=
  quasiIso_comparison_of_orderIso OrderIso.Set.univ.symm
    (quasiIso_comparison_upperSet univ isUpperSet_univ)

variable (P) in
/-- The rational homology of the order complex of a finite partial order is the rational singular
homology of its upper-set topology. -/
def homologyIsoSingularHomology (n : ℕ) :
    (orderChainComplex P).homology n ≅ SingularHomology ℚ P n :=
  have := quasiIso_comparison P
  isoOfQuasiIsoAt (comparison P) n ≪≫ (singularHomologyIsoConcrete ℚ P n).symm

end Induction

end TopologyByExample.OrderHomology
