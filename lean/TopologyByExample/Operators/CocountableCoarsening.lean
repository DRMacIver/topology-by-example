/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniqueSequentialLimits
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.CountableDeletionTransfer
import TopologyByExample.Theorems.NormalDimension
import all TopologyByExample.Theorems.PolishSpacesCompactDim

/-!
# A cocountable coarsening at a chosen point

Retain all open sets missing a chosen point and only the cocountable open sets
containing it. On a metrizable space, the resulting topology has the
same convergent sequences and covering dimension at most one. It retains the
homotopy groups and the whole singular simplicial set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver. The extension to noncompact metrizable spaces was written by Codex
under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

universe u

/-- Coarsen at the point specified by `p` when `X` is nonempty. -/
structure CocountableAt (X : Type u) (p : Nonempty X → X) where
  /-- The underlying point of the original space. -/
  val : X

/-- The cocountable coarsening with an arbitrary fixed choice of point. -/
abbrev CocountableCoarsening (X : Type u) := CocountableAt X Classical.choice

namespace CocountableAt

variable {X : Type u} {p : Nonempty X → X}

instance [h : Nonempty X] : Nonempty (CocountableAt X p) := h.map mk

variable [TopologicalSpace X]

instance : TopologicalSpace (CocountableAt X p) where
  IsOpen s := IsOpen (mk ⁻¹' s) ∧ ∀ h : Nonempty X, mk (p h) ∈ s → (mk ⁻¹' s)ᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun a ha ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hs.2 a ha.1).union (ht.2 a ha.2)
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro a ha
      obtain ⟨s, hs, h⟩ := mem_sUnion.mp ha
      exact ((hS s hs).2 a h).mono (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hs)))

/-- The continuous identity from the original space to the coarsening. -/
def includeX (p : Nonempty X → X) : C(X, CocountableAt X p) :=
  ⟨mk, continuous_def.mpr fun _ h ↦ h.1⟩

/-- The coarsening does not change the underlying set. -/
theorem bijective (p : Nonempty X → X) : Bijective (includeX p) :=
  ⟨fun _ _ h ↦ congrArg val h, fun x ↦ ⟨x.val, rfl⟩⟩

/-- Compactness survives coarsening. -/
theorem compact [CompactSpace X] : CompactSpace (CocountableAt X p) :=
  (bijective p).surjective.compactSpace (includeX p).continuous

/-- The complement of a cover member containing the chosen point admits a
pairwise disjoint open refinement in the original space. -/
theorem dimAtMostOne [T4Space X] : DimAtMostOneSpace (CocountableAt X p) := by
  constructor
  intro m U ho hc
  rcases isEmpty_or_nonempty X with h | a
  · exact ⟨U, ho, fun _ ↦ Subset.rfl, hc, fun x ↦ isEmptyElim x.val⟩
  have hex (x : X) : ∃ i, mk x ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ _)
  obtain ⟨j, hj⟩ := hex (p a)
  let L := (mk ⁻¹' U j)ᶜ
  have hL : IsClosed L := (ho j).1.isClosed_compl
  have : Countable L := ((ho j).2 a hj).to_subtype
  have : ZeroDimensionalSpace L := PolishSpaces.zeroDimensional_of_completelyRegular_small
    (Cardinal.mk_le_aleph0.trans_lt Cardinal.aleph0_lt_continuum)
  have hcov : L ⊆ ⋃ i, (mk ⁻¹' U i) \ {p a} := by
    intro x hx
    obtain ⟨i, hi⟩ := hex x
    exact mem_iUnion.mpr ⟨i, hi, fun he ↦ hx (by rw [show x = p a from he]; exact hj)⟩
  obtain ⟨G, hGo, hpair, hGs, hcover⟩ :=
    PolishSpaces.normal_open_disjoint_cover_of_closed_zd_lindelof hL
      (fun i ↦ (mk ⁻¹' U i) \ {p a}) (fun i ↦ (ho i).1.sdiff isClosed_singleton) hcov
  let W (i : Fin m) : Set (CocountableAt X p) := (val ⁻¹' G i) ∪ if i = j then U j else ∅
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · have h : IsOpen (val ⁻¹' G i : Set (CocountableAt X p)) :=
      ⟨hGo i, fun _ hm ↦ ((hGs i hm).2 rfl).elim⟩
    apply h.union
    split
    · exact ho j
    · exact isOpen_empty
  · refine union_subset (fun _ hx ↦ (hGs i hx).1) ?_
    split
    · subst i
      exact Subset.rfl
    · exact empty_subset _
  · apply mem_iUnion.mpr
    by_cases hx : x ∈ U j
    · exact ⟨j, Or.inr (by simpa using hx)⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (show x.val ∈ L from hx))
    exact ⟨i, Or.inl hi⟩
  · have sub : {i | x ∈ W i} ⊆ insert j {i | x.val ∈ G i} := by
      intro i hi
      rcases hi with hi | hi
      · exact Or.inr hi
      · by_cases hij : i = j
        · exact Or.inl hij
        · simp [hij] at hi
    have h1 : {i | x.val ∈ G i}.ncard ≤ 1 := by
      apply ncard_le_one_iff_subsingleton.mpr
      exact fun _ hi _ hj ↦ by_contra fun h ↦ disjoint_left.mp (hpair h) hi hj
    exact (ncard_le_ncard sub).trans ((ncard_insert_le _ _).trans (Nat.add_le_add_right h1 1))

section Metric

variable [MetrizableSpace X]

/-- A sequence failing to converge in the original topology has a subsequence
contained in a countable closed set missing the proposed limit. -/
theorem seqContinuous_val : SeqContinuous (val : CocountableAt X p → X) := by
  intro u x hu
  apply tendsto_nhds.mpr
  intro U hU hx
  by_contra h
  obtain ⟨φ, hφ, hout⟩ := extraction_of_frequently_atTop
    (show ∃ᶠ n in atTop, (u n).val ∈ Uᶜ by
      exact not_eventually.mp (show ¬∀ᶠ n in atTop, (u n).val ∈ U from h))
  let v := fun n ↦ (u (φ n)).val
  by_cases hsub : ∃ (y : X) (ψ : ℕ → ℕ), StrictMono ψ ∧ Tendsto (v ∘ ψ) atTop (𝓝 y)
  case neg =>
    have hcl : IsClosed (range v) := isClosed_range_of_not_tendsto
      fun y ψ hψ ht ↦ hsub ⟨y, ψ, hψ, ht⟩
    have ho : IsOpen (val ⁻¹' (range v)ᶜ : Set (CocountableAt X p)) := by
      refine ⟨hcl.isOpen_compl, fun _ _ ↦ ?_⟩
      change (range v)ᶜᶜ.Countable
      simpa using countable_range v
    have hm : x ∈ val ⁻¹' (range v)ᶜ := by
      rintro ⟨n, hn⟩
      exact hout n (show v n ∈ U from hn.symm ▸ hx)
    obtain ⟨n, hn⟩ := ((hu.comp hφ.tendsto_atTop).eventually (ho.mem_nhds hm)).exists
    exact hn (mem_range_self n)
  obtain ⟨y, ψ, hψ, hlim⟩ := hsub
  have hy := hU.isClosed_compl.mem_of_tendsto hlim (.of_forall fun n ↦ hout (ψ n))
  let K := insert y (range (v ∘ ψ))
  have hK : IsClosed K := hlim.isCompact_insert_range.isClosed
  have hco : IsOpen (val ⁻¹' Kᶜ : Set (CocountableAt X p)) := by
    refine ⟨hK.isOpen_compl, fun _ _ ↦ ?_⟩
    change (Kᶜ)ᶜ.Countable
    rw [compl_compl]
    exact (countable_range _).insert _
  have hmiss : x ∈ val ⁻¹' Kᶜ := by
    rintro (he | ⟨n, hn⟩)
    · exact hy (he ▸ hx)
    · exact hout (ψ n) (show (v ∘ ψ) n ∈ U from hn.symm ▸ hx)
  obtain ⟨n, hn⟩ := ((hu.comp (hφ.tendsto_atTop.comp hψ.tendsto_atTop)).eventually
    (hco.mem_nhds hmiss)).exists
  exact hn (Or.inr (mem_range_self n))

/-- The two topologies have exactly the same convergent sequences with their limits. -/
theorem tendsto_iff (u : ℕ → X) (x : X) :
    Tendsto (includeX p ∘ u) atTop (𝓝 (mk x)) ↔ Tendsto u atTop (𝓝 x) :=
  ⟨fun h ↦ seqContinuous_val h, fun h ↦ ((includeX p).continuous.tendsto x).comp h⟩

/-- The coarsening has unique sequential limits. -/
theorem uniqueSequentialLimits : UniqueSequentialLimitsSpace (CocountableAt X p) :=
  ⟨fun hu hv ↦ congrArg mk (tendsto_nhds_unique (seqContinuous_val hu) (seqContinuous_val hv))⟩

/-- Maps from sequential spaces, in particular metrizable spaces, see the original topology. -/
theorem continuous_val_comp {Y : Type*} [TopologicalSpace Y] [SequentialSpace Y]
    {f : Y → CocountableAt X p} (hf : Continuous f) : Continuous (val ∘ f) :=
  SeqContinuous.continuous fun _ _ h ↦ seqContinuous_val (hf.seqContinuous h)

/-- The two topologies admit the same continuous maps from any sequential space. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] [SequentialSpace Y] (f : Y → X) :
    Continuous (includeX p ∘ f) ↔ Continuous f :=
  ⟨fun h ↦ continuous_val_comp h, (includeX p).continuous.comp⟩

/-- The identity induces a bijection on generalized loops. -/
def loopEquiv (p : Nonempty X → X) (x : X) (n : ℕ) :
    GenLoop (Fin n) X x ≃ GenLoop (Fin n) (CocountableAt X p) (mk x) where
  toFun f := ⟨(includeX p).comp f.val, fun t ht ↦ congrArg mk (f.property t ht)⟩
  invFun g := ⟨⟨val ∘ g.val, continuous_val_comp g.val.continuous⟩,
    fun t ht ↦ congrArg val (g.property t ht)⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The bijection on generalized loops descends to homotopy classes. -/
def homotopyEquiv (p : Nonempty X → X) (x : X) (n : ℕ) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n (CocountableAt X p) (mk x) :=
  Quotient.congr (loopEquiv p x n) fun _ _ ↦ by
    constructor
    · exact fun h ↦ ContinuousMap.HomotopicRel.comp_continuousMap h (includeX p)
    · rintro ⟨H⟩
      exact ⟨{ toFun := val ∘ H
               continuous_toFun := continuous_val_comp H.continuous
               map_zero_left := fun t ↦ congrArg val (H.apply_zero t)
               map_one_left := fun t ↦ congrArg val (H.apply_one t)
               prop' := fun t y hy ↦ congrArg val (H.prop' t y hy) }⟩

/-- The identity induces an isomorphism of homotopy groups in all positive degrees. -/
def homotopyMulEquiv (p : Nonempty X → X) (x : X) (n : ℕ) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (CocountableAt X p) (mk x) where
  toEquiv := homotopyEquiv p x (n + 1)
  map_mul' a b := Quotient.inductionOn₂ a b fun f g ↦ by
    simp only [HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))]
    refine Eq.trans ?_ (HomotopyGroup.mul_spec (i := (0 : Fin (n + 1)))
      (p := loopEquiv p x _ f) (q := loopEquiv p x _ g)).symm
    refine congrArg Quotient.mk' (show loopEquiv p x _ (GenLoop.transAt 0 g f) =
      GenLoop.transAt 0 (loopEquiv p x _ g) (loopEquiv p x _ f) from ?_)
    ext t
    change mk ((GenLoop.transAt 0 g f) t) = _
    simp only [GenLoop.transAt, GenLoop.copy, GenLoop.mk_apply, ContinuousMap.coe_mk]
    split <;> rfl

/-- The fundamental groups at corresponding basepoints are isomorphic. -/
def fundamentalEquiv (p : Nonempty X → X) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (CocountableAt X p) (mk x) :=
  (HomotopyGroup.pi1MulEquivFundamentalGroup (X := X) (x := x)).symm.trans
    ((homotopyMulEquiv p x 0).trans HomotopyGroup.pi1MulEquivFundamentalGroup)

open CategoryTheory AlgebraicTopology Convexity

local instance (n : ℕ) : FirstCountableTopology (StdSimplex ℝ (Fin n)) :=
  (StdSimplex.isEmbedding_toFun_comp_weights ℝ (Fin n)).firstCountableTopology

/-- The coarsening induces a bijection on maps from any sequential space. -/
def simplexEquiv (p : Nonempty X → X) (D : Type*) [TopologicalSpace D]
    [SequentialSpace D] : C(D, X) ≃ C(D, CocountableAt X p) where
  toFun f := (includeX p).comp f
  invFun g := ⟨val ∘ g, continuous_val_comp g.continuous⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- The coarsening leaves the singular simplicial set unchanged. -/
def singularIso (p : Nonempty X → X) :
    TopCat.toSSet.obj (TopCat.of X) ≅ TopCat.toSSet.obj (TopCat.of (CocountableAt X p)) :=
  NatIso.ofComponents (fun n ↦ Equiv.toIso
    (((TopCat.of X).toSSetObjEquiv n).trans
      ((simplexEquiv p (StdSimplex ℝ (Fin (n.unop.len + 1)))).trans
        ((TopCat.of _).toSSetObjEquiv n).symm))) (by intros; rfl)

/-- Singular homology agrees in every degree over any commutative coefficient ring. -/
def homEquiv (p : Nonempty X → X) (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R X n ≃ₗ[R] SingularHomology R (CocountableAt X p) n :=
  (HomologicalComplex.homologyMapIso
    (((SSet.chainComplexFunctor (ModuleCat.{u} R)).obj
      (ModuleCat.of R (ULift.{u} R))).mapIso (singularIso p)) n).toLinearEquiv

end Metric

/-- If the chosen point is a countable intersection of open sets, the space is countable. -/
theorem countable_of_gdelta (hg : ∀ x : CocountableAt X p, IsGδ ({x} : Set _)) :
    Countable X := by
  rcases isEmpty_or_nonempty X with h | a
  · infer_instance
  obtain ⟨U, ho, he⟩ := (hg (mk (p a))).eq_iInter_nat
  have hp (n : ℕ) : mk (p a) ∈ U n := mem_iInter.mp (he ▸ mem_singleton _) n
  have hc := countable_iUnion fun n ↦ (ho n).2 a (hp n)
  apply countable_univ_iff.mp
  refine (hc.insert (p a)).mono fun x _ ↦ ?_
  by_cases h : x = p a
  · exact Or.inl h
  · right
    by_contra hn
    have hm : mk x ∈ ⋂ n, U n :=
      mem_iInter.mpr fun n ↦ by_contra fun h' ↦ hn (mem_iUnion.mpr ⟨n, h'⟩)
    exact h (congrArg val (mem_singleton_iff.mp (he.symm ▸ hm)))

/-- Paths survive coarsening. -/
theorem pathConnected [h : PathPreconnectedSpace X] : PathPreconnectedSpace (CocountableAt X p) :=
  ⟨fun x y ↦ (h.joined x.val y.val).map (includeX p).continuous⟩

/-- A network for the original topology remains a network. -/
theorem countableNetwork [h : CountableNetwork X] : CountableNetwork (CocountableAt X p) := by
  obtain ⟨N, hc, hn⟩ := h.out
  refine ⟨⟨(fun s ↦ val ⁻¹' s) '' N, hc.image _, fun x U hU hx ↦ ?_⟩⟩
  obtain ⟨s, hs, hxs, hsU⟩ := hn x.val _ hU.1 hx
  exact ⟨_, ⟨s, hs, rfl⟩, hxs, fun _ hy ↦ hsU hy⟩

variable [MetrizableSpace X]

private theorem countable_of_continuous (h : Continuous (val : CocountableAt X p → X)) :
    Countable X := by
  apply countable_of_gdelta (p := p)
  intro x
  have he : ({x} : Set (CocountableAt X p)) = val ⁻¹' {x.val} := by
    ext y
    exact ⟨fun e ↦ congrArg val e, fun e ↦ congrArg mk e⟩
  rw [he]
  exact isClosed_singleton.isGδ.preimage h

/-- Weak Hausdorffness forces the original topology, hence countability. -/
theorem countable_of_weakHausdorff [CompactSpace X] (h : WeakHausdorffSpace (CocountableAt X p)) :
    Countable X := by
  let := h
  apply countable_of_continuous (p := p)
  refine continuous_iff_isClosed.mpr fun s hs ↦ ?_
  have he : (val ⁻¹' s : Set (CocountableAt X p)) = includeX p '' s := by
    ext y
    exact ⟨fun hy ↦ ⟨y.val, hy, rfl⟩, fun ⟨_, hx, he⟩ ↦ he ▸ hx⟩
  rw [he]
  exact WeakHausdorffSpace.isClosedMap (includeX p).continuous s hs

/-- Sequentiality forces the original topology, hence countability. -/
theorem countable_of_sequential (h : SequentialSpace (CocountableAt X p)) : Countable X :=
  have := h
  countable_of_continuous (p := p) seqContinuous_val.continuous

/-- Every continuous self-map of the coarsening is continuous in the original topology. -/
theorem fixedPoint [h : FixedPointProperty X] : FixedPointProperty (CocountableAt X p) := by
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨x, hx⟩ := h.out _ (continuous_val_comp (hf.comp (includeX p).continuous))
  exact ⟨mk x, congrArg mk hx⟩

/-- In the connected case every continuous self-map has a fixed point. If it moves
the chosen point, its value there is fixed. -/
theorem fixedPoint_of_preconnected [PreconnectedSpace X] [a : Nonempty X] :
    FixedPointProperty (CocountableAt X p) := by
  refine ⟨fun f hf ↦ ?_⟩
  let g := val ∘ f ∘ includeX p
  have hg : Continuous g := continuous_val_comp (hf.comp (includeX p).continuous)
  let x := p a
  by_cases he : g x = x
  · exact ⟨mk x, congrArg mk he⟩
  refine ⟨mk (g x), congrArg mk (show g (g x) = g x from ?_)⟩
  by_contra hne
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation (Ne.symm hne)
  have ho : IsOpen (val ⁻¹' (U \ {x}) : Set (CocountableAt X p)) :=
    ⟨hU.sdiff isClosed_singleton, fun _ hm ↦ (hm.2 rfl).elim⟩
  have hc : (g ⁻¹' (U \ {x}))ᶜ.Countable :=
    (ho.preimage hf).2 a (show g x ∈ U \ {x} from ⟨hu, he⟩)
  apply CountableDeletionTransfer.notCountableOfPreconnected he (hV.preimage hg) ⟨g x, hv⟩
  apply hc.mono
  intro t ht
  exact fun (hz : g t ∈ U \ {x}) ↦ disjoint_left.mp hd hz.1 ht

/-- Path connectedness is unchanged. -/
theorem pathConnected_iff : PathPreconnectedSpace (CocountableAt X p) ↔
    PathPreconnectedSpace X := by
  refine ⟨fun h ↦ ⟨fun x y ↦ ?_⟩, fun _ ↦ pathConnected⟩
  obtain ⟨f⟩ := h.joined (mk x) (mk y)
  exact ⟨⟨⟨val ∘ f, continuous_val_comp f.continuous⟩,
    congrArg val f.source, congrArg val f.target⟩⟩

private theorem pathConnectedSpace_iff : PathConnectedSpace (CocountableAt X p) ↔
    PathConnectedSpace X := by
  constructor
  · intro h
    have := (inferInstance : Nonempty (CocountableAt X p)).map val
    have := (pathConnected_iff (p := p)).mp ⟨h.joined⟩
    exact PathPreconnectedSpace.pathConnectedSpace
  · intro h
    have := (pathConnected_iff (p := p)).mpr ⟨h.joined⟩
    exact PathPreconnectedSpace.pathConnectedSpace

/-- Triviality of all higher homotopy groups is unchanged. -/
theorem aspherical_iff : AsphericalSpace (CocountableAt X p) ↔ AsphericalSpace X := by
  constructor
  · exact fun h ↦ ⟨fun x n hn ↦
      have := h.out (mk x) n hn
      (homotopyEquiv p x n).subsingleton⟩
  · exact fun h ↦ ⟨fun y n hn ↦
      have := h.out y.val n hn
      (homotopyEquiv p y.val n).symm.subsingleton⟩

/-- Fundamental groups are finite simultaneously. -/
theorem finite_iff : FiniteFundamentalGroupSpace (CocountableAt X p) ↔
    FiniteFundamentalGroupSpace X := by
  constructor
  · exact fun h ↦ ⟨fun x ↦
      have := h.out (mk x)
      Finite.of_injective _ (fundamentalEquiv p x).injective⟩
  · exact fun h ↦ ⟨fun y ↦
      have := h.out y.val
      Finite.of_injective _ (fundamentalEquiv p y.val).symm.injective⟩

/-- Torsion in the fundamental groups is unchanged. -/
theorem torsionFreeFundamental_iff : TorsionFreeFundamentalGroupSpace (CocountableAt X p) ↔
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  · refine fun h ↦ ⟨fun x g n hn hg ↦ ?_⟩
    let e := fundamentalEquiv p x
    apply e.injective
    rw [map_one]
    exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])
  · refine fun h ↦ ⟨fun y g n hn hg ↦ ?_⟩
    let e := (fundamentalEquiv p y.val).symm
    apply e.injective
    rw [map_one]
    exact h.out _ (e g) n hn (by rw [← map_pow, hg, map_one])

/-- Commutativity of fundamental groups is unchanged. -/
theorem abelian_iff : AbelianFundamentalGroupSpace (CocountableAt X p) ↔
    AbelianFundamentalGroupSpace X := by
  constructor
  · refine fun h ↦ ⟨fun x a b ↦ ?_⟩
    apply (fundamentalEquiv p x).injective
    rw [map_mul, map_mul]
    exact h.out _ _ _
  · refine fun h ↦ ⟨fun y a b ↦ ?_⟩
    apply (fundamentalEquiv p y.val).symm.injective
    rw [map_mul, map_mul]
    exact h.out _ _ _

/-- Finite generation of fundamental groups is unchanged. -/
theorem fgFundamental_iff : FinitelyGeneratedFundamentalGroupSpace (CocountableAt X p) ↔
    FinitelyGeneratedFundamentalGroupSpace X := by
  constructor
  · refine fun h ↦ ⟨fun x ↦ ?_⟩
    have := h.out (mk x)
    let e := (fundamentalEquiv p x).symm
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  · refine fun h ↦ ⟨fun y ↦ ?_⟩
    have := h.out y.val
    let e := fundamentalEquiv p y.val
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Vanishing of the first integral homology group is unchanged. -/
theorem trivialFirst_iff : TrivialFirstHomologySpace (CocountableAt X p) ↔
    TrivialFirstHomologySpace X :=
  ⟨fun h ↦ have := h.out; ⟨(homEquiv p ℤ 1).toEquiv.subsingleton⟩,
    fun h ↦ have := h.out; ⟨(homEquiv p ℤ 1).symm.toEquiv.subsingleton⟩⟩

/-- Vanishing of reduced integral homology is unchanged. -/
theorem acyclic_iff : AcyclicSpace (CocountableAt X p) ↔ AcyclicSpace X := by
  constructor
  · exact fun h ↦ ⟨pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦
      have := h.vanish n hn
      (homEquiv p ℤ n).toEquiv.subsingleton⟩
  · exact fun h ↦ ⟨pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦
      have := h.vanish n hn
      (homEquiv p ℤ n).symm.toEquiv.subsingleton⟩

/-- Vanishing of reduced rational homology is unchanged. -/
theorem rational_iff : RationallyAcyclicSpace (CocountableAt X p) ↔
    RationallyAcyclicSpace X := by
  constructor
  · exact fun h ↦ ⟨pathConnectedSpace_iff.mp h.pathConnected, fun n hn ↦
      have := h.vanish n hn
      (homEquiv p ℚ n).toEquiv.subsingleton⟩
  · exact fun h ↦ ⟨pathConnectedSpace_iff.mpr h.pathConnected, fun n hn ↦
      have := h.vanish n hn
      (homEquiv p ℚ n).symm.toEquiv.subsingleton⟩

/-- Torsion in integral homology is unchanged. -/
theorem torsionFree_iff : TorsionFreeHomologySpace (CocountableAt X p) ↔
    TorsionFreeHomologySpace X := by
  constructor
  · refine fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩
    let e := homEquiv p ℤ n
    have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
    exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)
  · refine fun h ↦ ⟨fun n y k hk hky ↦ ?_⟩
    let e := (homEquiv p ℤ n).symm
    have h0 : k • e y = 0 := by rw [← map_nsmul, hky, map_zero]
    exact e.injective (by rw [map_zero]; exact h.out n (e y) k hk h0)

/-- Finite generation of total integral homology is unchanged. -/
theorem fg_iff : FinitelyGeneratedHomologySpace (CocountableAt X p) ↔
    FinitelyGeneratedHomologySpace X := by
  constructor
  · rintro ⟨⟨N, hvan⟩, hfin⟩
    refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hvan n hn
      exact (homEquiv p ℤ n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homEquiv p ℤ n).symm
  · rintro ⟨⟨N, hvan⟩, hfin⟩
    refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
    · have := hvan n hn
      exact (homEquiv p ℤ n).symm.toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homEquiv p ℤ n)

/-- A finite alternating sum of rational Betti numbers exists and vanishes simultaneously. -/
theorem euler_iff : EulerCharacteristicZeroSpace (CocountableAt X p) ↔
    EulerCharacteristicZeroSpace X := by
  constructor
  · rintro ⟨N, hvan, hfin, hsum⟩
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (homEquiv p ℚ n).toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homEquiv p ℚ n).symm
    · convert hsum using 2 with n _
      rw [← (homEquiv p ℚ n).finrank_eq]
  · rintro ⟨N, hvan, hfin, hsum⟩
    refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
    · have := hvan n hn
      exact (homEquiv p ℚ n).symm.toEquiv.subsingleton
    · have := hfin n
      exact Module.Finite.equiv (homEquiv p ℚ n)
    · convert hsum using 2 with n _
      rw [(homEquiv p ℚ n).finrank_eq]

end CocountableAt

end TopologyByExample
