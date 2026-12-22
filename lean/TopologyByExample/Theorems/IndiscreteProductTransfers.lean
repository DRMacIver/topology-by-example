/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.IndiscreteBlowUps
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CpFan
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.QuotientDimensionOne
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.PointGames
import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.TypeStar

/-!
# Further property transfers for indiscrete products

We prove operator transfer theorems for generic indiscrete products `X × I` and their
standard cardinal instantiations (`IndiscreteDouble`, `IndiscreteCountableProd`,
`IndiscreteContinuumProd`, `IndiscretePowerProd`, `IndiscreteSuperProd`):

1. **Universal weak first countability:** If `X` is sequential and `#(ℕ → X) ≤ #I`, then
   `X × I` is weakly first countable. In particular, `IndiscreteContinuumProd X` is weakly
   first countable for every sequential space of size at most `𝔠`, and `IndiscretePowerProd X`
   and `IndiscreteSuperProd X` are weakly first countable for every sequential space of size
   at most `2^𝔠`.
2. **Vacuous `CollectionwiseHausdorffSpace` and `PseudonormalSpace`:** Every nontrivial
   indiscrete product has no nonempty closed discrete subset (hence is vacuously collectionwise
   Hausdorff), and every uncountable indiscrete product has no nonempty countable closed subset
   (hence is vacuously pseudonormal).
3. **Torsion finite-orbit doubling:** `IndiscreteDouble` preserves `FinitelyManyOrbitsSpace`
   for all spaces and preserves `TorsionHomeomorphismGroup` for `T₀` spaces.
4. **Kolmogorov-invariant transfers:** `R0Space`, `DimAtMostOneSpace`, `FiniteDimensionalSpace`,
   `AsphericalSpace`, `SubmetacompactSpace`, `FanTightness`, `WSpace`, `Alpha.Space` reflection
   (all kinds), and `Alpha.Space .three` equivalence.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

universe u

namespace IndiscreteProd

variable {X I : Type u} [TopologicalSpace X] [TopologicalSpace I] [IndiscreteTopology I]

private theorem isOpen_iff_saturated {U : Set (X × I)} :
    IsOpen U ↔ ∃ V : Set X, IsOpen V ∧ U = V ×ˢ univ := by
  constructor
  · intro hU
    rcases isEmpty_or_nonempty I with hI | hne
    · refine ⟨∅, isOpen_empty, ?_⟩
      ext ⟨_, i⟩
      exact isEmptyElim i
    obtain ⟨i₀⟩ := hne
    refine ⟨{x | (x, i₀) ∈ U}, hU.preimage (continuous_id.prodMk continuous_const), ?_⟩
    ext ⟨x, i⟩
    simp only [mem_prod, mem_ofPred_eq, mem_univ, and_true]
    have hinsep : Inseparable (x, i) (x, i₀) :=
      (Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i i₀)
    exact hinsep.mem_open_iff hU
  · rintro ⟨V, hVo, rfl⟩
    exact hVo.prod isOpen_univ

private theorem isClosed_saturated {C : Set (X × I)} (hC : IsClosed C) {x : X} {i j : I}
    (hx : (x, i) ∈ C) : (x, j) ∈ C := by
  have hinsep : Inseparable (x, i) (x, j) :=
    (Inseparable.refl x).prod
      (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i j)
  exact (hinsep.mem_closed_iff hC).1 hx

/-- If `X` is sequential and `#(ℕ → X) ≤ #I`, then `X × I` is weakly first countable. -/
theorem weak_of_sequential [SequentialSpace X] (hcard : #(ℕ → X) ≤ #I) :
    RadialMore.Weak (X × I) := by
  classical
  rcases isEmpty_or_nonempty X with hX | hneX
  · refine ⟨fun p _ ↦ isEmptyElim p.1, fun p _ ↦ isEmptyElim p.1, fun p ↦ isEmptyElim p.1, ?_⟩
    intro U
    refine ⟨fun _ p _ ↦ isEmptyElim p.1, fun _ ↦ ?_⟩
    have : U = ∅ := eq_empty_of_forall_notMem fun p _ ↦ isEmptyElim p.1
    rw [this]
    exact isOpen_empty
  obtain ⟨x₀⟩ := hneX
  have hneSeq : Nonempty (ℕ → X) := ⟨fun _ ↦ x₀⟩
  obtain ⟨e⟩ := (Cardinal.le_def _ _).1 hcard
  let φ : I → (ℕ → X) := invFun e
  have hφ_surj : Surjective φ := fun s ↦ ⟨e s, leftInverse_invFun e.injective s⟩
  let B : (X × I) → ℕ → Set (X × I) := fun p n ↦
    if Tendsto (φ p.2) atTop (𝓝 p.1) then
      ({p.1} ∪ φ p.2 '' Ici n) ×ˢ univ
    else
      {p.1} ×ˢ univ
  refine ⟨B, fun ⟨x, i⟩ n ↦ ?_, fun ⟨x, i⟩ m n hmn ↦ ?_, fun U ↦ ⟨fun hUo ⟨x, i⟩ hxi ↦ ?_, ?_⟩⟩
  · dsimp only [B]
    split
    · exact ⟨Or.inl rfl, trivial⟩
    · exact ⟨rfl, trivial⟩
  · dsimp only [B]
    split
    · exact prod_mono (union_subset_union_right _ (image_mono (Ici_subset_Ici.mpr hmn))) Subset.rfl
    · exact Subset.rfl
  · obtain ⟨V, hVo, rfl⟩ := isOpen_iff_saturated.mp hUo
    have hxV : x ∈ V := hxi.1
    dsimp only [B]
    split
    · rename_i ht
      obtain ⟨N, hN⟩ := eventually_atTop.mp (ht.eventually (hVo.mem_nhds hxV))
      refine ⟨N, prod_mono (union_subset (singleton_subset_iff.mpr hxV) ?_) Subset.rfl⟩
      rintro _ ⟨m, hm, rfl⟩
      exact hN m hm
    · exact ⟨0, prod_mono (singleton_subset_iff.mpr hxV) Subset.rfl⟩
  · intro hU
    have hsat : ∀ {x : X} {i j : I}, (x, i) ∈ U → (x, j) ∈ U := by
      intro x i j hxi
      obtain ⟨n, hn⟩ := hU (x, i) hxi
      apply hn
      dsimp only [B]
      split
      · exact ⟨Or.inl rfl, trivial⟩
      · exact ⟨rfl, trivial⟩
    let V : Set X := {x | ∃ i : I, (x, i) ∈ U}
    have hUV : U = V ×ˢ univ := by
      ext ⟨x, i⟩
      exact ⟨fun h ↦ ⟨⟨i, h⟩, trivial⟩, fun ⟨⟨j, hj⟩, _⟩ ↦ hsat hj⟩
    rw [hUV]
    have hVo : IsOpen V := by
      rw [← isClosed_compl_iff]
      refine IsSeqClosed.isClosed fun s x hs ht ↦ ?_
      by_contra hnx
      have hxV : x ∈ V := not_not.mp hnx
      obtain ⟨i, hi⟩ := hφ_surj s
      obtain ⟨j, hj⟩ := hxV
      have hxi : (x, i) ∈ U := hsat hj
      obtain ⟨n, hn⟩ := hU (x, i) hxi
      have ht' : Tendsto (φ i) atTop (𝓝 x) := hi.symm ▸ ht
      have hsnV : s n ∈ V := by
        refine ⟨i, hn ?_⟩
        dsimp only [B]
        rw [ite_eq_left ht']
        exact ⟨Or.inr ⟨n, mem_Ici.mpr le_rfl, congrFun hi n⟩, trivial⟩
      exact hs n hsnV
    exact hVo.prod isOpen_univ

/-- Every nontrivial indiscrete product has no nonempty closed discrete subset and is
therefore vacuously collectionwise Hausdorff. -/
theorem collectionwiseHausdorff [Nontrivial I] : CollectionwiseHausdorffSpace (X × I) := by
  refine ⟨fun D hDc hDd ↦ ?_⟩
  have hDe : D = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro ⟨x, i⟩ hxi
    obtain ⟨j, hji⟩ := exists_ne i
    have hxj : (x, j) ∈ D := isClosed_saturated hDc hxi
    have : DiscreteTopology D := isDiscrete_iff_discreteTopology.mp hDd
    obtain ⟨U, hUo, hUD⟩ := isOpen_induced_iff.mp (isOpen_discrete ({⟨(x, i), hxi⟩} : Set D))
    have hxiU : (x, i) ∈ U := by
      have : (⟨(x, i), hxi⟩ : D) ∈ (Subtype.val : D → X × I) ⁻¹' U := by
        rw [hUD]; exact mem_singleton _
      exact this
    have hinsep : Inseparable (x, i) (x, j) :=
      (Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance i j)
    have hxjU : (x, j) ∈ U := (hinsep.mem_open_iff hUo).1 hxiU
    have heq : (⟨(x, j), hxj⟩ : D) = ⟨(x, i), hxi⟩ := by
      have : (⟨(x, j), hxj⟩ : D) ∈ ({⟨(x, i), hxi⟩} : Set D) := by
        rw [← hUD]; exact hxjU
      exact mem_singleton_iff.mp this
    exact hji (congrArg (fun p : D ↦ p.val.2) heq)
  subst hDe
  exact ⟨fun x ↦ x.property.elim, fun x ↦ x.property.elim, fun x ↦ x.property.elim,
    fun x ↦ x.property.elim⟩

/-- Every uncountable indiscrete product has no nonempty countable closed subset and is
therefore vacuously pseudonormal. -/
theorem pseudonormal (hI : ¬ Countable I) : PseudonormalSpace (X × I) := by
  refine ⟨fun s t hsc hcl _ _ ↦ ?_⟩
  have hse : s = ∅ := by
    apply eq_empty_of_forall_notMem
    rintro ⟨x, i⟩ hxi
    have : Countable s := hsc.to_subtype
    have hinj : Injective (fun j : I ↦ (⟨(x, j), isClosed_saturated hcl hxi⟩ : s)) :=
      fun _ _ h ↦ congrArg (fun p : s ↦ p.val.2) h
    exact hI (hinj.countable)
  rw [hse]
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ t, empty_disjoint _⟩

section NonemptyFactor

variable [Nonempty I]

/-- `X × I` is `R₀` iff `X` is `R₀`. -/
theorem r0Space_iff : R0Space (X × I) ↔ R0Space X := by
  rw [← KolmogorovQuotient.t1Space_iff_r0Space (X := X × I),
    ← KolmogorovQuotient.t1Space_iff_r0Space (X := X)]
  exact Homeomorph.t1Space_iff (separationQuotientProdIndiscreteEquiv X I)

/-- `X × I` has covering dimension at most one iff `X` does. -/
theorem dimAtMostOneSpace_iff : DimAtMostOneSpace (X × I) ↔ DimAtMostOneSpace X := by
  have h1 : DimAtMostOneSpace (SeparationQuotient (X × I)) ↔ DimAtMostOneSpace (X × I) :=
    ⟨fun h ↦ ⟨(KolmogorovQuotient.coveringDimLe_iff (X := X × I)).mp h.out⟩,
     fun h ↦ ⟨(KolmogorovQuotient.coveringDimLe_iff (X := X × I)).mpr h.out⟩⟩
  have h2 : DimAtMostOneSpace (SeparationQuotient X) ↔ DimAtMostOneSpace X :=
    ⟨fun h ↦ ⟨(KolmogorovQuotient.coveringDimLe_iff (X := X)).mp h.out⟩,
     fun h ↦ ⟨(KolmogorovQuotient.coveringDimLe_iff (X := X)).mpr h.out⟩⟩
  exact h1.symm.trans ((Homeomorph.dimAtMostOneSpace_iff
    (separationQuotientProdIndiscreteEquiv X I)).trans h2)

/-- `X × I` is finite-dimensional iff `X` is. -/
theorem finiteDimensionalSpace_iff :
    FiniteDimensionalSpace (X × I) ↔ FiniteDimensionalSpace X := by
  have h1 : FiniteDimensionalSpace (SeparationQuotient (X × I)) ↔
      FiniteDimensionalSpace (X × I) :=
    ⟨fun ⟨n, hn⟩ ↦ ⟨n, (KolmogorovQuotient.coveringDimLe_iff (X := X × I)).mp hn⟩,
     fun ⟨n, hn⟩ ↦ ⟨n, (KolmogorovQuotient.coveringDimLe_iff (X := X × I)).mpr hn⟩⟩
  have h2 : FiniteDimensionalSpace (SeparationQuotient X) ↔ FiniteDimensionalSpace X :=
    ⟨fun ⟨n, hn⟩ ↦ ⟨n, (KolmogorovQuotient.coveringDimLe_iff (X := X)).mp hn⟩,
     fun ⟨n, hn⟩ ↦ ⟨n, (KolmogorovQuotient.coveringDimLe_iff (X := X)).mpr hn⟩⟩
  exact h1.symm.trans ((Homeomorph.finiteDimensionalSpace_iff
    (separationQuotientProdIndiscreteEquiv X I)).trans h2)

/-- `X × I` is aspherical iff `X` is. -/
theorem asphericalSpace_iff : AsphericalSpace (X × I) ↔ AsphericalSpace X := by
  rw [← KolmogorovQuotient.asphericalSpace_iff (X := X × I),
    ← KolmogorovQuotient.asphericalSpace_iff (X := X)]
  exact CWComplexes.asphericalSpace_iff_of_homotopyEquiv
    (separationQuotientProdIndiscreteEquiv X I).toHomotopyEquiv

/-- `X × I` is submetacompact iff `X` is. -/
theorem submetacompactSpace_iff : SubmetacompactSpace (X × I) ↔ SubmetacompactSpace X := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
  constructor
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    obtain ⟨V, hVref, hVpf⟩ := h.refineCover ((fun u ↦ u ×ˢ univ) '' U)
      (by rintro _ ⟨u, hu, rfl⟩; exact (hUo u hu).prod isOpen_univ)
      (by
        ext ⟨x, i⟩
        simp only [mem_sUnion, mem_image, mem_univ, iff_true]
        obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ x)
        exact ⟨u ×ˢ univ, ⟨u, hu, rfl⟩, hxu, trivial⟩)
    let W (n : ℕ) : Set (Set X) := (fun v : Set (X × I) ↦ {x | (x, i₀) ∈ v}) '' V n
    refine ⟨W, fun n ↦ ⟨?_, ?_, ?_⟩, fun x ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact ((hVref n).isOpen v hv).preimage (continuous_id.prodMk continuous_const)
    · ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp ((hVref n).cover.symm ▸ mem_univ (x, i₀))
      exact ⟨{y | (y, i₀) ∈ v}, ⟨v, hv, rfl⟩, hxv⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := (hVref n).refines v hv
      exact ⟨u, hu, fun x hx ↦ (hvu hx).1⟩
    · obtain ⟨n, hn⟩ := hVpf (x, i₀)
      refine ⟨n, ?_⟩
      have himg : {w ∈ W n | x ∈ w} ⊆ (fun v : Set (X × I) ↦ {y | (y, i₀) ∈ v}) ''
          {v ∈ V n | (x, i₀) ∈ v} := by
        rintro _ ⟨⟨v, hv, rfl⟩, hxv⟩
        exact ⟨v, ⟨hv, hxv⟩, rfl⟩
      exact (hn.image _).subset himg
  · intro h
    refine ⟨fun U hUo hUcov ↦ ?_⟩
    let U' : Set (Set X) := (fun u : Set (X × I) ↦ {x | (x, i₀) ∈ u}) '' U
    have hU'o : ∀ u' ∈ U', IsOpen u' := by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage (continuous_id.prodMk continuous_const)
    have hU'cov : ⋃₀ U' = univ := by
      ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ (x, i₀))
      exact ⟨{y | (y, i₀) ∈ u}, ⟨u, hu, rfl⟩, hxu⟩
    obtain ⟨V, hVref, hVpf⟩ := h.refineCover U' hU'o hU'cov
    let W (n : ℕ) : Set (Set (X × I)) := (fun v : Set X ↦ v ×ˢ univ) '' V n
    refine ⟨W, fun n ↦ ⟨?_, ?_, ?_⟩, fun ⟨x, i⟩ ↦ ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact ((hVref n).isOpen v hv).prod isOpen_univ
    · ext ⟨x, i⟩
      simp only [mem_sUnion, mem_univ, iff_true]
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp ((hVref n).cover.symm ▸ mem_univ x)
      exact ⟨v ×ˢ univ, ⟨v, hv, rfl⟩, hxv, trivial⟩
    · rintro _ ⟨v, hv, rfl⟩
      obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := (hVref n).refines v hv
      refine ⟨u, hu, fun ⟨y, j⟩ ⟨hyv, _⟩ ↦ ?_⟩
      obtain ⟨V₀, hV₀o, rfl⟩ := isOpen_iff_saturated.mp (hUo u hu)
      exact ⟨(hvu hyv).1, trivial⟩
    · obtain ⟨n, hn⟩ := hVpf x
      refine ⟨n, ?_⟩
      have himg : {w ∈ W n | (x, i) ∈ w} ⊆ (fun v : Set X ↦ v ×ˢ univ) '' {v ∈ V n | x ∈ v} := by
        rintro _ ⟨⟨v, hv, rfl⟩, hxv, _⟩
        exact ⟨v, ⟨hv, hxv⟩, rfl⟩
      exact (hn.image _).subset himg

/-- `X × I` has fan tightness `r` iff `X` does. -/
theorem fanTightness_iff {r : CoverGames.Size} : FanTightness r (X × I) ↔ FanTightness r X := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
  have hcl : ∀ (S : Set (X × I)) (x : X) (i : I),
      (x, i) ∈ closure S ↔ x ∈ closure (Prod.fst '' S) := by
    intro S x i
    rw [mem_closure_iff, mem_closure_iff]
    constructor
    · intro h U hUo hxU
      obtain ⟨⟨y, j⟩, hyU, hyS⟩ := h (U ×ˢ univ) (hUo.prod isOpen_univ) ⟨hxU, trivial⟩
      exact ⟨y, hyU.1, ⟨(y, j), hyS, rfl⟩⟩
    · intro h U hUo hxiU
      obtain ⟨V, hVo, rfl⟩ := isOpen_iff_saturated.mp hUo
      obtain ⟨y, hyV, ⟨⟨_, j⟩, hyS, rfl⟩⟩ := h V hVo hxiU.1
      exact ⟨(_, j), ⟨hyV, trivial⟩, hyS⟩
  constructor
  · intro h
    refine ⟨fun x S hS ↦ ?_⟩
    obtain ⟨B, hBsub, hBr, hBcl⟩ := h.out (x, i₀) (fun n ↦ S n ×ˢ {i₀}) fun n ↦ by
      rw [hcl]
      have himg : Prod.fst '' (S n ×ˢ ({i₀} : Set I)) = S n := by
        ext y
        simp
      rw [himg]
      exact hS n
    refine ⟨fun n ↦ Prod.fst '' B n, fun n ↦ ?_, fun n ↦ ?_, ?_⟩
    · rintro _ ⟨p, hp, rfl⟩
      exact (hBsub n hp).1
    · exact CoverGames.Size.allows_image (hBr n) Prod.fst
    · have hcl' := (hcl _ x i₀).mp hBcl
      rwa [image_iUnion] at hcl'
  · intro h
    refine ⟨fun ⟨x, i⟩ S hS ↦ ?_⟩
    obtain ⟨B, hBsub, hBr, hBcl⟩ := h.out x (fun n ↦ Prod.fst '' S n)
      fun n ↦ (hcl (S n) x i).mp (hS n)
    classical
    choose w hwS hwfst using fun n (y : B n) ↦ hBsub n y.property
    let B' (n : ℕ) : Set (X × I) := range (w n)
    have himg (n : ℕ) : Prod.fst '' B' n = B n := by
      ext y
      constructor
      · rintro ⟨_, ⟨⟨z, hz⟩, rfl⟩, rfl⟩
        rwa [hwfst n ⟨z, hz⟩]
      · intro hy
        exact ⟨w n ⟨y, hy⟩, mem_range_self _, hwfst n ⟨y, hy⟩⟩
    refine ⟨B', fun n _ hp ↦ ?_, fun n ↦ CoverGames.Size.allows_range (hBr n) (w n), ?_⟩
    · obtain ⟨y, rfl⟩ := hp
      exact hwS n y
    · rw [hcl, image_iUnion]
      simpa only [himg] using hBcl

/-- `X × I` is a `W`-space iff `X` is. -/
theorem wSpace_iff : WSpace (X × I) ↔ WSpace X := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
  have hnhds : ∀ (x : X) (i : I), 𝓝 (x, i) = (𝓝 x) ×ˢ ⊤ := fun x i ↦ by
    rw [nhds_prod_eq, IndiscreteTopology.nhds_eq i]
  constructor
  · intro h
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨U, hU, hwin⟩ := h.out (x, i₀)
    refine ⟨fun n hist ↦ {y | (y, i₀) ∈ U n (fun k ↦ (hist k, i₀))}, fun n hist ↦ ?_,
      fun s hs ↦ ?_⟩
    · exact (continuous_id.prodMk continuous_const).continuousAt.preimage_mem_nhds (hU n _)
    · have ht := hwin (fun n ↦ (s n, i₀)) fun n ↦ hs n
      exact (continuous_fst.tendsto (x, i₀)).comp ht
  · intro h
    refine ⟨fun ⟨x, i⟩ ↦ ?_⟩
    obtain ⟨U, hU, hwin⟩ := h.out x
    refine ⟨fun n hist ↦ U n (fun k ↦ (hist k).1) ×ˢ univ, fun n hist ↦ ?_, fun s hs ↦ ?_⟩
    · rw [hnhds]
      exact Filter.prod_mem_prod (hU n _) Filter.univ_mem
    · have ht : Tendsto (fun n ↦ (s n).1) atTop (𝓝 x) := hwin (fun n ↦ (s n).1) fun n ↦ (hs n).1
      rw [hnhds, Filter.tendsto_prod_iff']
      exact ⟨ht, tendsto_top⟩

omit [IndiscreteTopology I] in
/-- `Alpha.Space k` reflects along `X × I → X` for every `k`. -/
theorem alpha_of_prod {k : Alpha.Kind} [h : Alpha.Space k (X × I)] : Alpha.Space k X := by
  obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
  let emb : X → X × I := fun x ↦ (x, i₀)
  have hemb : IsEmbedding emb := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ congrArg Prod.fst h⟩
    ext U
    constructor
    · intro hUo
      exact ⟨U ×ˢ univ, hUo.prod isOpen_univ, by ext x; simp [emb]⟩
    · rintro ⟨W, hWo, rfl⟩
      exact hWo.preimage (continuous_id.prodMk continuous_const)
  refine ⟨fun x s hs hdisj ↦ ?_⟩
  have hs' : ∀ n, (emb '' s n).Countable ∧ (emb '' s n).Infinite ∧
      Alpha.Converges (emb x) (emb '' s n) := by
    intro n
    refine ⟨(hs n).1.image emb, (hs n).2.1.image hemb.injective.injOn, fun U hU ↦ ?_⟩
    have hpre := (hs n).2.2 (emb ⁻¹' U) (hemb.continuous.continuousAt.preimage_mem_nhds hU)
    have heq : emb '' s n \ U = emb '' (s n \ emb ⁻¹' U) := by
      ext p
      simp only [Set.mem_sdiff, mem_image]
      constructor
      · rintro ⟨⟨a, ha, rfl⟩, hna⟩; exact ⟨a, ⟨ha, hna⟩, rfl⟩
      · rintro ⟨a, ⟨ha, hna⟩, rfl⟩; exact ⟨⟨a, ha, rfl⟩, hna⟩
    rw [heq]
    exact hpre.image emb
  have hdisj' : k = .half → Pairwise (Disjoint on fun n ↦ emb '' s n) := fun hk i j hij ↦
    disjoint_image_of_injective hemb.injective (hdisj hk hij)
  obtain ⟨A, hAsub, hAc, hAinf, hAconv, hAcap⟩ := h.out (emb x) (fun n ↦ emb '' s n) hs' hdisj'
  have hAimg : emb '' (emb ⁻¹' A) = A := by
    apply image_preimage_eq_of_subset
    refine hAsub.trans (iUnion_subset fun n ↦ image_subset_range emb (s n))
  refine ⟨emb ⁻¹' A, ?_, hAc.preimage hemb.injective, ?_, ?_, ?_⟩
  · intro a ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hAsub ha)
    obtain ⟨b, hb, hba⟩ := hn
    exact mem_iUnion.mpr ⟨n, hemb.injective hba ▸ hb⟩
  · intro hfin
    exact hAinf (hAimg ▸ hfin.image emb)
  · intro U hU
    obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
    have hfin := hAconv (W ×ˢ univ) ((IsOpen.prod hWo isOpen_univ).mem_nhds ⟨hxW, trivial⟩)
    refine (hfin.preimage hemb.injective.injOn).subset fun a ha ↦ ?_
    exact ⟨ha.1, fun hW ↦ ha.2 (hWU hW.1)⟩
  · rw [← hAimg] at hAcap
    cases k <;> simp only [Alpha.Captures, ← image_sdiff hemb.injective,
      ← image_inter hemb.injective] at hAcap ⊢
    · exact fun n ↦ (hAcap n).of_finite_image hemb.injective.injOn
    · exact hAcap.mono fun n hn ↦ Set.Finite.of_finite_image hn hemb.injective.injOn
    · exact fun n ↦ Set.Infinite.of_image emb (hAcap n)
    · exact hAcap.mono fun n hn ↦ Set.Infinite.of_image emb hn
    · exact hAcap.mono fun n hn ↦ image_nonempty.mp hn

/-- `Alpha.Space .three` transfers in both directions across `X × I`. -/
theorem alpha_three_iff : Alpha.Space .three (X × I) ↔ Alpha.Space .three X := by
  classical
  refine ⟨fun h ↦ @alpha_of_prod X I _ _ _ .three h, fun h ↦ ⟨fun ⟨x, i₀⟩ s hs _ ↦ ?_⟩⟩
  let t (n : ℕ) : Set X := Prod.fst '' s n
  by_cases hfin : {n : ℕ | (t n).Finite}.Infinite
  · have hfibre : ∀ n ∈ {n : ℕ | (t n).Finite},
        ∃ y ∈ t n, {p ∈ s n | p.1 = y}.Infinite := by
      intro n hn
      by_contra! hall
      have hdecomp : s n = ⋃ y ∈ t n, {p ∈ s n | p.1 = y} := by
        ext p
        simp only [mem_iUnion, mem_ofPred_eq, exists_prop, t, mem_image]
        exact ⟨fun hp ↦ ⟨p.1, ⟨p, hp, rfl⟩, hp, rfl⟩, fun ⟨_, _, hp, _⟩ ↦ hp⟩
      exact (hs n).2.1 (hdecomp ▸ hn.biUnion fun y hy ↦ hall y hy)
    choose y hy_mem hy_inf using hfibre
    let F (n : ℕ) : Set (X × I) := if hn : n ∈ {n : ℕ | (t n).Finite} then
      {p ∈ s n | p.1 = y n hn} else ∅
    let A : Set (X × I) := ⋃ n, F n
    have hFsub (n : ℕ) : F n ⊆ s n := by
      dsimp only [F]
      split
      · exact fun _ hp ↦ hp.1
      · exact empty_subset _
    have hAsub : A ⊆ ⋃ n, s n := iUnion_mono hFsub
    have hAc : A.Countable := countable_iUnion fun n ↦ (hs n).1.mono (hFsub n)
    obtain ⟨n₀, hn₀⟩ := hfin.nonempty
    have hAinf : A.Infinite := by
      refine (hy_inf n₀ hn₀).mono ?_
      refine subset_iUnion_of_subset n₀ ?_
      dsimp only [F]
      rw [dite_eq_left hn₀]
    have hAconv : Alpha.Converges (x, i₀) A := by
      intro U hU
      obtain ⟨W, hWU, hWo, hxiW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, rfl⟩ := isOpen_iff_saturated.mp hWo
      have hsubU : A ⊆ V ×ˢ univ := by
        refine iUnion_subset fun n ↦ ?_
        dsimp only [F]
        split
        · rename_i hn
          have hyV : y n hn ∈ V := by
            by_contra hnyV
            have hdiff : {p ∈ s n | p.1 = y n hn} ⊆ s n \ (V ×ˢ univ) := by
              rintro p ⟨hp, hpy⟩
              exact ⟨hp, fun hpV ↦ hnyV (hpy ▸ hpV.1)⟩
            exact hy_inf n hn (((hs n).2.2 (V ×ˢ univ)
              ((hVo.prod isOpen_univ).mem_nhds hxiW)).subset hdiff)
          rintro p ⟨_, hpy⟩
          exact ⟨hpy ▸ hyV, trivial⟩
        · exact empty_subset _
      exact finite_empty.subset fun p hp ↦ (hp.2 (hWU (hsubU hp.1))).elim
    have hAcap : Alpha.Captures s A .three := by
      refine hfin.mono fun n hn ↦ ?_
      refine (hy_inf n hn).mono fun p hp ↦ ?_
      refine ⟨hp.1, mem_iUnion.mpr ⟨n, ?_⟩⟩
      dsimp only [F]
      rw [dite_eq_left hn]
      exact hp
    exact ⟨A, hAsub, hAc, hAinf, hAconv, hAcap⟩
  · have hfin' : {n : ℕ | (t n).Finite}.Finite := not_infinite.mp hfin
    obtain ⟨N, hN⟩ := hfin'.bddAbove
    have ht_inf (n : ℕ) : (t (N + 1 + n)).Infinite := by
      intro hlt
      have := hN hlt
      omega
    have ht_props (n : ℕ) : (t (N + 1 + n)).Countable ∧ (t (N + 1 + n)).Infinite ∧
        Alpha.Converges x (t (N + 1 + n)) := by
      refine ⟨(hs _).1.image Prod.fst, ht_inf n, fun U hU ↦ ?_⟩
      obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
      have hfinW := (hs (N + 1 + n)).2.2 (W ×ˢ univ)
        ((hWo.prod isOpen_univ).mem_nhds ⟨hxW, trivial⟩)
      have hsub : t (N + 1 + n) \ U ⊆ Prod.fst '' (s (N + 1 + n) \ (W ×ˢ univ)) := by
        rintro y ⟨⟨p, hp, rfl⟩, hnyU⟩
        exact ⟨p, ⟨hp, fun hpW ↦ hnyU (hWU hpW.1)⟩, rfl⟩
      exact (hfinW.image Prod.fst).subset hsub
    obtain ⟨B, hBsub, hBc, hBinf, hBconv, hBcap⟩ :=
      h.out x (fun n ↦ t (N + 1 + n)) ht_props (fun hc ↦ by cases hc)
    have : Countable B := hBc.to_subtype
    have : Infinite B := hBinf.to_subtype
    let _ : Encodable B := Encodable.ofCountable B
    obtain ⟨eqv⟩ : Nonempty (ℕ ≃ B) := ⟨(Denumerable.ofEncodableOfInfinite B).eqv.symm⟩
    let e : ℕ → X := fun m ↦ (eqv m).val
    have he_inj : Injective e := Subtype.val_injective.comp eqv.injective
    have he_range : range e = B := by
      ext y
      constructor
      · rintro ⟨m, rfl⟩; exact (eqv m).property
      · intro hy; exact ⟨eqv.symm ⟨y, hy⟩, by simp [e]⟩
    let K : Set ℕ := {n | (t (N + 1 + n) ∩ B).Infinite}
    have hKinf : K.Infinite := hBcap
    let enumK : ℕ ↪ K := hKinf.natEmbedding
    let good (k m : ℕ) : Prop := k ≤ m ∧ e m ∈ t (N + 1 + (enumK k).val)
    have hpick : ∀ k m, good k m → ∃ p ∈ s (N + 1 + (enumK k).val), p.1 = e m :=
      fun _ _ hgm ↦ hgm.2
    choose p hp_mem hp_fst using hpick
    let A : Set (X × I) := {q | ∃ (k m : ℕ) (hgm : good k m), p k m hgm = q}
    have hAsub : A ⊆ ⋃ n, s n := by
      rintro q ⟨k, m, hgm, rfl⟩
      exact mem_iUnion.mpr ⟨N + 1 + (enumK k).val, hp_mem k m hgm⟩
    have hAc : A.Countable := by
      let f : ℕ × ℕ → Set (X × I) := fun z ↦
        if hgm : good z.1 z.2 then {p z.1 z.2 hgm} else ∅
      have hsub : A ⊆ ⋃ z : ℕ × ℕ, f z := by
        rintro q ⟨k, m, hgm, rfl⟩
        exact mem_iUnion.mpr ⟨(k, m), by dsimp only [f]; rw [dite_eq_left hgm]; rfl⟩
      refine (countable_iUnion fun z ↦ ?_).mono hsub
      dsimp only [f]
      split
      · exact countable_singleton _
      · exact countable_empty
    have hmeet (k : ℕ) : (s (N + 1 + (enumK k).val) ∩ A).Infinite := by
      have hinj : (e '' {m : ℕ | good k m}).Infinite := by
        have htail : ((t (N + 1 + (enumK k).val) ∩ B) \ (e '' Iio k)).Infinite :=
          (enumK k).property.sdiff ((finite_Iio k).image e)
        refine htail.mono ?_
        rintro y ⟨⟨hyt, hyB⟩, hnot⟩
        have hyB' : y ∈ range e := he_range.symm ▸ hyB
        obtain ⟨m, rfl⟩ := hyB'
        refine ⟨m, ⟨?_, hyt⟩, rfl⟩
        by_contra hlt
        exact hnot ⟨m, Nat.lt_of_not_ge hlt, rfl⟩
      refine Set.Infinite.of_image Prod.fst (hinj.mono ?_)
      rintro _ ⟨m, hgm, rfl⟩
      exact ⟨p k m hgm, ⟨hp_mem k m hgm, k, m, hgm, rfl⟩, hp_fst k m hgm⟩
    have hAinf : A.Infinite := (hmeet 0).mono inter_subset_right
    have hAconv : Alpha.Converges (x, i₀) A := by
      intro U hU
      obtain ⟨W, hWU, hWo, hxiW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, rfl⟩ := isOpen_iff_saturated.mp hWo
      have hBV : (B \ V).Finite := hBconv V (hVo.mem_nhds hxiW.1)
      have hbad : {m : ℕ | e m ∉ V}.Finite := by
        have hsub : {m : ℕ | e m ∉ V} ⊆ e ⁻¹' (B \ V) :=
          fun m hm ↦ ⟨(eqv m).property, hm⟩
        exact (hBV.preimage he_inj.injOn).subset hsub
      obtain ⟨M, hM⟩ := hbad.bddAbove
      let Fpairs : Set (ℕ × ℕ) := Iic M ×ˢ Iic M
      have hFfin : Fpairs.Finite := (finite_Iic M).prod (finite_Iic M)
      let f : ℕ × ℕ → Set (X × I) := fun z ↦
        if hgm : good z.1 z.2 then {p z.1 z.2 hgm} else ∅
      have hsub : A \ U ⊆ ⋃ z ∈ Fpairs, f z := by
        rintro q ⟨⟨k, m, hgm, rfl⟩, hnqU⟩
        have hmV : e m ∉ V := by
          intro hmV
          apply hnqU
          apply hWU
          exact ⟨(hp_fst k m hgm).symm ▸ hmV, trivial⟩
        have hmM : m ≤ M := hM hmV
        have hkM : k ≤ M := hgm.1.trans hmM
        exact mem_iUnion₂.mpr ⟨(k, m), ⟨hkM, hmM⟩, by dsimp only [f]; rw [dite_eq_left hgm]; rfl⟩
      refine (hFfin.biUnion fun z _ ↦ ?_).subset hsub
      dsimp only [f]
      split
      · exact finite_singleton _
      · exact finite_empty
    have hAcap : Alpha.Captures s A .three := by
      have himg : (range (fun k : ℕ ↦ N + 1 + (enumK k).val)).Infinite :=
        infinite_range_of_injective fun a b hab ↦
          enumK.injective (Subtype.ext (Nat.add_left_cancel hab))
      refine himg.mono ?_
      rintro _ ⟨k, rfl⟩
      exact hmeet k
    exact ⟨A, hAsub, hAc, hAinf, hAconv, hAcap⟩

end NonemptyFactor

end IndiscreteProd

namespace IndiscreteDouble

variable {X : Type u} [TopologicalSpace X]

/-- `IndiscreteDouble X` has finitely many homeomorphism orbits whenever `X` does. -/
theorem finitelyManyOrbitsSpace [h : FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (IndiscreteDouble X) := by
  let q : Quotient (homeoOrbitSetoid X) → Quotient (homeoOrbitSetoid (IndiscreteDouble X)) :=
    Quotient.lift (fun x ↦ Quotient.mk _ (x, IndiscreteBool.mk false)) fun x y ⟨e, he⟩ ↦ by
      apply Quotient.sound
      refine ⟨e.prodCongr (Homeomorph.refl IndiscreteBool), ?_⟩
      simp [he]
  have hq_surj : Surjective q := by
    intro z
    obtain ⟨⟨x, b⟩, rfl⟩ := Quotient.exists_rep z
    refine ⟨Quotient.mk _ x, Quotient.sound ?_⟩
    cases b with
    | mk bv =>
      cases bv
      · exact ⟨Homeomorph.refl _, rfl⟩
      · let sw : IndiscreteBool.{u} ≃ₜ IndiscreteBool.{u} :=
          { toFun := fun c ↦ ⟨!c.val⟩
            invFun := fun c ↦ ⟨!c.val⟩
            left_inv := fun ⟨c⟩ ↦ by cases c <;> rfl
            right_inv := fun ⟨c⟩ ↦ by cases c <;> rfl
            continuous_toFun := by
              rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := IndiscreteBool.{u}),
                induced_top]
            continuous_invFun := by
              rw [continuous_iff_le_induced, IndiscreteTopology.eq_top (α := IndiscreteBool.{u}),
                induced_top] }
        exact ⟨(Homeomorph.refl X).prodCongr sw, rfl⟩
  have := h.out
  exact ⟨Finite.of_surjective q hq_surj⟩

/-- For a `T₀` space with torsion homeomorphism group, `IndiscreteDouble X` also has torsion
homeomorphism group: every autohomeomorphism projects to an autohomeomorphism of `X` of
finite order `n`, and its `n`-th iterate acts as a permutation on each two-point fibre. -/
theorem torsionHomeomorphismGroup [T0Space X] [h : TorsionHomeomorphismGroup X] :
    TorsionHomeomorphismGroup (IndiscreteDouble X) := by
  refine ⟨fun f ↦ ?_⟩
  let b0 : IndiscreteBool.{u} := ⟨false⟩
  have hfst : ∀ x : X, ∀ b₁ b₂ : IndiscreteBool.{u}, (f (x, b₁)).1 = (f (x, b₂)).1 := by
    intro x b₁ b₂
    have hinsep : Inseparable (x, b₁) (x, b₂) :=
      (Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b₁ b₂)
    exact ((hinsep.map f.continuous).map continuous_fst).eq
  have hfst_symm : ∀ x : X, ∀ b₁ b₂ : IndiscreteBool.{u},
      (f.symm (x, b₁)).1 = (f.symm (x, b₂)).1 := by
    intro x b₁ b₂
    have hinsep : Inseparable (x, b₁) (x, b₂) :=
      (Inseparable.refl x).prod
        (TopologicalSpace.indiscrete_iff_forall_inseparable.1 inferInstance b₁ b₂)
    exact ((hinsep.map f.symm.continuous).map continuous_fst).eq
  let g : X ≃ₜ X :=
    { toFun := fun x ↦ (f (x, b0)).1
      invFun := fun x ↦ (f.symm (x, b0)).1
      left_inv := fun x ↦ by
        have h1 := hfst_symm (f (x, b0)).1 b0 (f (x, b0)).2
        simpa using h1.trans (congrArg Prod.fst (f.symm_apply_apply (x, b0)))
      right_inv := fun x ↦ by
        have h1 := hfst (f.symm (x, b0)).1 b0 (f.symm (x, b0)).2
        simpa using h1.trans (congrArg Prod.fst (f.apply_symm_apply (x, b0)))
      continuous_toFun :=
        continuous_fst.comp (f.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (f.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  have hproj (p : IndiscreteDouble X) : (f p).1 = g p.1 := hfst p.1 p.2 b0
  have hiter (k : ℕ) (p : IndiscreteDouble X) : (f^[k] p).1 = g^[k] p.1 := by
    induction k generalizing p with
    | zero => rfl
    | succ k ih =>
      simp only [Function.iterate_succ_apply]
      rw [ih (f p), hproj p]
  obtain ⟨n, hn_pos, hgn⟩ := h.out g
  refine ⟨2 * n, by omega, funext fun p ↦ ?_⟩
  let fn := f^[n]
  have hfn_fst (q : IndiscreteDouble X) : (fn q).1 = q.1 := by
    rw [hiter n q, hgn]; rfl
  have hfn_inj : Injective fn := f.injective.iterate n
  have htwo : fn (fn p) = p := by
    generalize ha : (fn (p.1, ⟨false⟩)).2 = a
    generalize hb : (fn (p.1, ⟨true⟩)).2 = b
    have hab : a ≠ b := by
      intro heq
      have hpair : fn (p.1, ⟨false⟩) = fn (p.1, ⟨true⟩) :=
        Prod.ext ((hfn_fst (p.1, ⟨false⟩)).trans (hfn_fst (p.1, ⟨true⟩)).symm)
          (ha.trans (heq.trans hb.symm))
      have := hfn_inj hpair
      exact Bool.false_ne_true (congrArg (fun q : IndiscreteDouble X ↦ q.2.val) this)
    rcases p with ⟨x, ⟨bv⟩⟩
    dsimp only at ha hb
    cases bv <;> rcases a with ⟨av⟩ <;> rcases b with ⟨bv'⟩ <;> cases av <;> cases bv'
    · exact (hab rfl).elim
    · have h1 : fn (x, ⟨false⟩) = (x, ⟨false⟩) := Prod.ext (hfn_fst _) ha
      simp [h1]
    · have h1 : fn (x, ⟨false⟩) = (x, ⟨true⟩) := Prod.ext (hfn_fst _) ha
      have h2 : fn (x, ⟨true⟩) = (x, ⟨false⟩) := Prod.ext (hfn_fst _) hb
      rw [h1, h2]
    · exact (hab rfl).elim
    · exact (hab rfl).elim
    · have h2 : fn (x, ⟨true⟩) = (x, ⟨true⟩) := Prod.ext (hfn_fst _) hb
      simp [h2]
    · have h1 : fn (x, ⟨false⟩) = (x, ⟨true⟩) := Prod.ext (hfn_fst _) ha
      have h2 : fn (x, ⟨true⟩) = (x, ⟨false⟩) := Prod.ext (hfn_fst _) hb
      rw [h2, h1]
    · exact (hab rfl).elim
  have h2n : f^[2 * n] p = fn (fn p) := by
    rw [show 2 * n = n + n by omega, Function.iterate_add_apply]
  exact h2n.trans htwo

end IndiscreteDouble

namespace IndiscreteContinuumProd

variable {X : Type u} [TopologicalSpace X]

/-- The continuum indiscrete product of a sequential space of cardinality at most `𝔠`
is weakly first countable. -/
theorem weak_of_sequential [SequentialSpace X] (hcard : #X ≤ continuum) :
    RadialMore.Weak (IndiscreteContinuumProd X) := by
  refine IndiscreteProd.weak_of_sequential ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_aleph0,
    mk_indiscreteReal]
  calc
    #X ^ ℵ₀ ≤ continuum ^ ℵ₀ := Cardinal.power_le_power_right hcard
    _ = continuum := Cardinal.continuum_power_aleph0

/-- Clause form for operator transfer checking. -/
theorem weak_of_sequential_clause :
    ¬ SequentialSpace X ∨ ¬ #X ≤ continuum ∨ RadialMore.Weak (IndiscreteContinuumProd X) := by
  by_cases h1 : SequentialSpace X
  · by_cases h2 : #X ≤ continuum
    · exact Or.inr (Or.inr (weak_of_sequential h2))
    · exact Or.inr (Or.inl h2)
  · exact Or.inl h1

/-- The continuum indiscrete product is always pseudonormal. -/
theorem pseudonormal : PseudonormalSpace (IndiscreteContinuumProd X) :=
  IndiscreteProd.pseudonormal not_countable_indiscreteReal

end IndiscreteContinuumProd

namespace IndiscretePowerProd

variable {X : Type u} [TopologicalSpace X]

/-- The power-of-continuum indiscrete product of a sequential space of cardinality at most `2^𝔠`
is weakly first countable. -/
theorem weak_of_sequential [SequentialSpace X] (hcard : #X ≤ 2 ^ continuum) :
    RadialMore.Weak (IndiscretePowerProd X) := by
  refine IndiscreteProd.weak_of_sequential ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_aleph0,
    mk_indiscretePowerReal]
  calc
    #X ^ ℵ₀ ≤ (2 ^ continuum) ^ ℵ₀ := Cardinal.power_le_power_right hcard
    _ = 2 ^ (continuum * ℵ₀) := Cardinal.power_mul.symm
    _ = 2 ^ continuum := by rw [Cardinal.mul_eq_left Cardinal.aleph0_le_continuum
        Cardinal.aleph0_le_continuum Cardinal.aleph0_ne_zero]

/-- Clause form for operator transfer checking. -/
theorem weak_of_sequential_clause :
    ¬ SequentialSpace X ∨ ¬ #X ≤ 2 ^ continuum ∨ RadialMore.Weak (IndiscretePowerProd X) := by
  by_cases h1 : SequentialSpace X
  · by_cases h2 : #X ≤ 2 ^ continuum
    · exact Or.inr (Or.inr (weak_of_sequential h2))
    · exact Or.inr (Or.inl h2)
  · exact Or.inl h1

/-- The power-of-continuum indiscrete product is always pseudonormal. -/
theorem pseudonormal : PseudonormalSpace (IndiscretePowerProd X) :=
  IndiscreteProd.pseudonormal not_countable_indiscretePowerReal

end IndiscretePowerProd

namespace IndiscreteSuperProd

variable {X : Type u} [TopologicalSpace X]

/-- The double-power-of-continuum indiscrete product of a sequential space of cardinality
at most `2^𝔠` is weakly first countable. -/
theorem weak_of_sequential [SequentialSpace X] (hcard : #X ≤ 2 ^ continuum) :
    RadialMore.Weak (IndiscreteSuperProd X) := by
  refine IndiscreteProd.weak_of_sequential ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.lift_uzero, Cardinal.lift_aleph0,
    mk_indiscreteSuperReal]
  calc
    #X ^ ℵ₀ ≤ (2 ^ continuum) ^ ℵ₀ := Cardinal.power_le_power_right hcard
    _ = 2 ^ (continuum * ℵ₀) := Cardinal.power_mul.symm
    _ = 2 ^ continuum := by rw [Cardinal.mul_eq_left Cardinal.aleph0_le_continuum
        Cardinal.aleph0_le_continuum Cardinal.aleph0_ne_zero]
    _ ≤ 2 ^ (2 ^ continuum) := (Cardinal.cantor _).le

/-- Clause form for operator transfer checking. -/
theorem weak_of_sequential_clause :
    ¬ SequentialSpace X ∨ ¬ #X ≤ 2 ^ continuum ∨ RadialMore.Weak (IndiscreteSuperProd X) := by
  by_cases h1 : SequentialSpace X
  · by_cases h2 : #X ≤ 2 ^ continuum
    · exact Or.inr (Or.inr (weak_of_sequential h2))
    · exact Or.inr (Or.inl h2)
  · exact Or.inl h1

/-- The double-power-of-continuum indiscrete product is always pseudonormal. -/
theorem pseudonormal : PseudonormalSpace (IndiscreteSuperProd X) :=
  IndiscreteProd.pseudonormal not_countable_indiscreteSuperReal

end IndiscreteSuperProd

end TopologyByExample
