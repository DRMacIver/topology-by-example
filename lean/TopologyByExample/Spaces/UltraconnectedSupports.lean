/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.FiniteSupportExtension
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.PuncturedPlane
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris
import all TopologyByExample.Theorems.SingularHomologySubdivision
public import TopologyByExample.Theorems.SparseTwin029
public import TopologyByExample.Theorems.WeaklyLindelof

/-!
# Singular homology in ultraconnected extensions by finite supports

We adapt the lower extension and finite-point collapse from Evgenii
Pavlov's solution of TBE-OP-6956. The compact-set argument works also for
singular homology, since a bounding singular chain uses finitely many
compact simplices.

The original construction was written by Codex (OpenAI GPT-6) under the
direction of Evgenii Pavlov. This file was written by Codex (OpenAI's AI
model) working under the direction of David R. MacIver, who reviews it and
is responsible for it.
-/

public section

open Set Topology TopologicalSpace Convexity CategoryTheory
open scoped unitInterval

namespace TopologyByExample

namespace CompactReturns

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private abbrev Simplex (Y : Type*) [TopologicalSpace Y] (n : ℕ) :=
  C(StdSimplex ℝ (Fin (n + 1)), Y)

private noncomputable def send (r : Y → X) {n : ℕ} (s : Simplex Y n) : Simplex X n := by
  classical
  exact if h : Continuous (r ∘ s) then ⟨r ∘ s, h⟩ else
    ContinuousMap.const _ (r (s (Classical.choice inferInstance)))

private theorem send_apply {r : Y → X} {n : ℕ} {s : Simplex Y n} (h : Continuous (r ∘ s)) :
    ⇑(send r s) = r ∘ s := by
  rw [send, dite_eq_left h]
  rfl

variable (R : Type) [CommRing R]

private noncomputable def push (r : Y → X) (n : ℕ) :
    ConcreteChain R Y n →ₗ[R] ConcreteChain R X n := Finsupp.lmapDomain R R (send r)

private theorem on_image {r : Y → X} {i : C(X, Y)} {f : C(X, X)}
    (h : ∀ x, r (i x) = f x) (n : ℕ) (z : ConcreteChain R X n) :
    push R r n (concreteMapChain R i n z) = concreteMapChain R f n z := by
  refine Finsupp.induction_linear z (by simp) (fun u v hu hv ↦ by simp [hu, hv]) fun s t ↦ ?_
  have he : r ∘ i.comp s = f.comp s := funext fun u ↦ h (s u)
  have hs : send r (i.comp s) = f.comp s :=
    DFunLike.coe_injective ((send_apply (he.symm ▸ (f.comp s).continuous)).trans he)
  simp only [push, concreteMapChain_single, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, hs]

private theorem on_boundary {r : Y → X} {n : ℕ} (b : ConcreteChain R Y (n + 1))
    (h : ∀ s ∈ b.support, Continuous (r ∘ s)) :
    concreteBoundary R X n (push R r _ b) = push R r _ (concreteBoundary R Y n b) := by
  rw [← b.sum_single]
  simp only [Finsupp.sum, map_sum]
  refine Finset.sum_congr rfl fun s hs ↦ ?_
  have he (j : Fin (n + 2)) : (send r s).comp (stdFaceMap j) =
      send r (s.comp (stdFaceMap j)) := by
    have hj : Continuous (r ∘ s.comp (stdFaceMap j)) :=
      (h s hs).comp (stdFaceMap j).continuous
    apply DFunLike.coe_injective
    rw [send_apply hj, ContinuousMap.coe_comp, send_apply (h s hs)]
    rfl
  simp only [push, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single, concreteBoundary_single,
    map_sum, map_smul, he]

section

universe u

variable {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]

private theorem zero_iff (i : C(A, B)) (n : ℕ) (x : SingularHomology R A n)
    (z : (concreteSingularChainComplex R A).cycles n)
    (hz : (concreteSingularChainComplex R A).homologyπ n z =
      (singularHomologyIsoConcrete R A n).hom x) :
    singularHomologyMap R i n x = 0 ↔
      ∃ b : ConcreteChain R B (n + 1), concreteBoundary R B n b =
        concreteMapChain R i n ((concreteSingularChainComplex R A).iCycles n z) := by
  let K := concreteSingularChainComplex R A
  let L := concreteSingularChainComplex R B
  let g := concreteSingularChainMap R i
  let e := singularHomologyIsoConcrete R B n
  have hm := (ModuleCat.mono_iff_injective (e.hom ≫ L.homologyι n)).mp inferInstance
  rw [← hm.eq_iff, map_zero, ← ConcreteCategory.comp_apply,
    ← Category.assoc, singularHomologyMap, singularHomologyIsoConcrete_naturality,
    Category.assoc, ConcreteCategory.comp_apply, ← hz]
  change (K.homologyπ n ≫ HomologicalComplex.homologyMap g n ≫ L.homologyι n) z = 0 ↔ _
  rw [← Category.assoc, HomologicalComplex.homologyπ_naturality, Category.assoc,
    HomologicalComplex.homology_π_ι, ← Category.assoc, HomologicalComplex.cyclesMap_i,
    Category.assoc]
  change (L.sc n).pOpcycles ((g.f n) (K.iCycles n z)) = 0 ↔ _
  rw [ShortComplex.moduleCat_pOpcycles_eq_zero_iff, chainComplex_sc_f_eq]
  let a := eqToHom (congrArg L.X (by simp : (ComplexShape.down ℕ).prev n = n + 1))
  change (∃ w, (a ≫ L.d (n + 1) n) w = (g.f n) (K.iCycles n z)) ↔ _
  have hd : L.d (n + 1) n = ModuleCat.ofHom (concreteBoundary R B n) :=
    concreteSingularChainComplex_d_succ _ _ _
  rw [hd]
  constructor
  · rintro ⟨w, hw⟩
    exact ⟨a w, hw⟩
  rintro ⟨w, hw⟩
  obtain ⟨t, ht⟩ := (ModuleCat.epi_iff_surjective a).mp inferInstance w
  exact ⟨t, by rw [ConcreteCategory.comp_apply, ht]; exact hw⟩

/-- If a map has left inverses up to homotopy continuous on any prescribed
compact set, it is injective on homology in every degree. -/
theorem injective (i : C(A, B)) (h : ∀ K : Set B, IsCompact K → ∃ r : B → A,
    ContinuousOn r K ∧ ∃ f : C(A, A), (ContinuousMap.id A).Homotopic f ∧ ∀ x, r (i x) = f x)
    (n : ℕ) : Function.Injective (singularHomologyMap R i n) := by
  apply (injective_iff_map_eq_zero _).mpr
  intro x hx
  obtain ⟨z, hz⟩ := (ModuleCat.epi_iff_surjective
    ((concreteSingularChainComplex R A).homologyπ n)).mp inferInstance
      ((singularHomologyIsoConcrete R A n).hom x)
  obtain ⟨b, hb⟩ := (zero_iff R i n x z hz).mp hx
  let K := ⋃ s ∈ b.support, range s
  have hk : IsCompact K :=
    b.support.finite_toSet.isCompact_biUnion fun s _ ↦ isCompact_range s.continuous
  obtain ⟨r, hr, f, hf, he⟩ := h K hk
  have hm : singularHomologyMap R f n x = 0 := by
    apply (zero_iff R f n x z hz).mpr
    refine ⟨push R r _ b, ?_⟩
    rw [on_boundary, hb, on_image R he]
    intro s hs
    exact hr.comp_continuous s.continuous fun t ↦ mem_iUnion₂.mpr ⟨s, hs, mem_range_self t⟩
  rwa [← singularHomologyMap_congr_homotopic R hf, singularHomologyMap_id] at hm

end

end CompactReturns


namespace FiniteSupportExtension

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def extend (e : X ≃ₜ Y) : FiniteSupportExtension X → FiniteSupportExtension Y
  | base x => base (e x)
  | vertex s => vertex (s.map e.toEquiv.toEmbedding)

private theorem continuous_extend (e : X ≃ₜ Y) : Continuous (extend e) := by
  apply continuous_def.mpr
  intro U hu
  refine ⟨hu.1.preimage e.continuous, ?_⟩
  intro F hf z hz
  apply hu.2 (F.map e.toEquiv.toEmbedding) hf
  cases z with
  | base x =>
    change support (base (e x)) ⊆ _
    rw [support_base, Finset.singleton_subset_iff]
    exact Finset.mem_map_of_mem _ (hz (Finset.mem_singleton_self _))
  | vertex t =>
    exact Finset.map_subset_map.mpr hz

/-- Transport a finite support extension by mapping each support along a homeomorphism. -/
def congr (e : X ≃ₜ Y) : FiniteSupportExtension X ≃ₜ FiniteSupportExtension Y where
  toFun := extend e
  invFun := extend e.symm
  left_inv := by
    rintro (x | s)
    · simp [extend]
    apply congrArg vertex
    ext x
    simp
  right_inv := by
    rintro (y | s)
    · simp [extend]
    apply congrArg vertex
    ext y
    simp
  continuous_toFun := continuous_extend e
  continuous_invFun := continuous_extend e.symm

/-- Any two points specialise to the vertex indexed by the union of their supports. -/
theorem ultraconnected : UltraconnectedSpace (FiniteSupportExtension X) := inferInstance

/-- An uncountable discrete space gives an extension which is not weakly Lindelöf. -/
theorem not_weaklyLindelof (hx : ¬Countable X) [DiscreteTopology X] :
    ¬WeaklyLindelofSpace (FiniteSupportExtension X) := by
  classical
  let U (F : Finset X) := {x : FiniteSupportExtension X | (support x : Set X) ⊆ F}
  have hu (F) : IsOpen (U F) := isOpen_support_subset (isOpen_discrete _)
  have hc : ⋃₀ range U = univ := by
    exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨_, mem_range_self (support x), Subset.rfl⟩
  intro h
  obtain ⟨V, hv, hct, hd⟩ := h.out (range U) (by rintro _ ⟨F, rfl⟩; exact hu F) hc
  have hi (u : Set (FiniteSupportExtension X)) (hh : u ∈ V) : (base ⁻¹' u).Countable := by
    obtain ⟨F, rfl⟩ := hv hh
    exact F.finite_toSet.countable.mono fun x hx ↦ hx (Finset.mem_singleton_self x)
  apply hx
  apply countable_univ_iff.mp
  refine (hct.biUnion hi).mono fun x _ ↦ ?_
  have ho := isOpenEmbedding_base.isOpenMap _ (isOpen_discrete ({x} : Set X))
  obtain ⟨y, ⟨z, hz, rfl⟩, hy⟩ :=
    mem_closure_iff.mp (hd (base x)) _ ho (mem_image_of_mem _ (mem_singleton _))
  obtain rfl : z = x := hz
  obtain ⟨u, hu, hx⟩ := mem_sUnion.mp hy
  exact mem_iUnion₂.mpr ⟨u, hu, hx⟩

private theorem move [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b x : X) : ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ f x = b := by
  classical
  by_cases h : x = b
  · exact ⟨_, .refl _, h⟩
  obtain ⟨V, hV, hv, hc⟩ := hl x Set.univ Filter.univ_mem
  let inc : C(V, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hn : inc.Nullhomotopic := hc.comp_right ⟨Subtype.val, continuous_subtypeVal⟩
  obtain ⟨a, ⟨H⟩⟩ := hn
  obtain ⟨p⟩ := PathConnectedSpace.joined a b
  let G : inc.Homotopy (ContinuousMap.const V b) := H.trans p.toHomotopyConst
  obtain ⟨K, hk, hkc, hs⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem hv (isClosed_singleton.isOpen_compl.mem_nhds (show x ∉ {b} from h)))
  obtain ⟨φ, hφ, h₀, h₁⟩ := CompletelyRegularSpace.completely_regular x (interior K)ᶜ
    isOpen_interior.isClosed_compl (not_not.mpr (mem_interior_iff_mem_nhds.mpr hk))
  let τ (z : I × X) := z.1 * unitInterval.symm (φ z.2)
  have hτ : Continuous τ :=
    continuous_fst.mul (unitInterval.continuous_symm.comp (hφ.comp continuous_snd))
  let g (z : I × X) : X := if hy : z.2 ∈ K then G (τ z, ⟨z.2, (hs hy).1⟩) else z.2
  have hg : Continuous g := by
    let A := (Prod.snd : I × X → X) ⁻¹' K
    let B := (Prod.snd : I × X → X) ⁻¹' (interior K)ᶜ
    have hA : ContinuousOn g A := by
      refine continuousOn_iff_continuous_domRestrict.mpr ?_
      let m : A → V := fun z ↦ ⟨z.val.2, (hs z.property).1⟩
      have hm : Continuous m := continuous_subtypeVal.snd.subtype_mk _
      refine (G.continuous.comp ((hτ.comp continuous_subtypeVal).prodMk hm)).congr ?_
      intro z
      change G (τ z.val, m z) = g z.val
      unfold g
      rw [dite_eq_left (show z.val.2 ∈ K from z.property)]
    have hB : ContinuousOn g B := by
      apply continuous_snd.continuousOn.congr
      intro z hz
      unfold g
      split
      · have ht : φ z.2 = 1 := h₁ hz
        simp only [τ, ht, unitInterval.symm_one, mul_zero]
        exact G.map_zero_left _
      · rfl
    have he : A ∪ B = univ := eq_univ_of_forall fun z ↦
      (em (z.2 ∈ interior K)).imp (fun h ↦ show z.2 ∈ K from interior_subset h) id
    have hh := hA.union_of_isClosed hB (hkc.preimage continuous_snd)
      (isOpen_interior.isClosed_compl.preimage continuous_snd)
    exact continuousOn_univ.mp (he ▸ hh)
  let f : C(X, X) := ⟨fun y ↦ g (1, y), hg.comp (continuous_const.prodMk continuous_id)⟩
  refine ⟨f, ⟨{
    toContinuousMap := ⟨g, hg⟩
    map_zero_left := ?_
    map_one_left := fun _ ↦ rfl
    prop' := ?_ }⟩, ?_⟩
  · intro y
    change g (0, y) = y
    unfold g
    split
    · simp only [τ, zero_mul]
      exact G.map_zero_left _
    · rfl
  · intro t y hy
    have ey : y = b := hy
    subst y
    change g (t, b) = b
    unfold g
    exact dite_eq_right (show b ∉ K from fun hb ↦ (hs hb).2 rfl)
  · change g (1, x) = b
    simp only [g, dite_eq_left (mem_of_mem_nhds hk), τ, h₀, unitInterval.symm_zero, mul_one]
    exact G.map_one_left _

/-- A finite subset of a path connected normal Hausdorff LC space can be
collapsed to a point by a map homotopic to the identity relative to that point. -/
theorem collapse [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (b : X) {S : Set X} (hs : S.Finite) :
    ∃ f : C(X, X), (ContinuousMap.id X).HomotopicRel f {b} ∧ ∀ x ∈ S, f x = b := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨_, .refl _, by simp⟩
  | @insert x S _ _ ih =>
    obtain ⟨f, hf, he⟩ := ih
    obtain ⟨g, ⟨H⟩, hg⟩ := move hl b (f x)
    have hb : f b = b := (hf.fst_eq_snd (mem_singleton b)).symm
    have hgb : g b = b := (H.fst_eq_snd (mem_singleton b)).symm
    refine ⟨g.comp f, hf.trans ⟨{
      toHomotopy := H.toHomotopy.compContinuousMap f
      prop' := ?_ }⟩, ?_⟩
    · rintro t _ rfl
      exact H.prop' t _ hb
    · rintro y (rfl | hy)
      · exact hg
      · exact (congrArg g (he _ hy)).trans hgb


/-- Embedding the original space induces injections on all singular homology groups. -/
theorem injective [T4Space X] [PathConnectedSpace X] (hl : LocallyContractibleSpace X)
    (R : Type) [CommRing R] (n : ℕ) :
    Function.Injective (singularHomologyMap R
      (⟨base, continuous_base⟩ : C(X, FiniteSupportExtension X)) n) := by
  apply CompactReturns.injective
  intro K hk
  let b := Classical.choice (inferInstance : Nonempty X)
  obtain ⟨A, ha⟩ := exists_chart hk
  obtain ⟨f, ⟨H⟩, he⟩ := collapse hl b A.finite_toSet
  let r : FiniteSupportExtension X → X
    | base x => f x
    | vertex _ => b
  refine ⟨r, continuousOn_iff.mpr ?_, f, ⟨H.toHomotopy⟩, fun _ ↦ rfl⟩
  intro z hz U hu h
  have ho := hu.preimage f.continuous
  cases z with
  | base x =>
    refine ⟨base '' (f ⁻¹' U), isOpenEmbedding_base.isOpenMap _ ho,
      mem_image_of_mem base (show x ∈ f ⁻¹' U from h), ?_⟩
    rintro _ ⟨⟨y, hy, rfl⟩, _⟩
    exact hy
  | vertex F =>
    change b ∈ U at h
    have hp : (F : Set X) ⊆ f ⁻¹' U := by
      intro x hx
      change f x ∈ U
      exact (he x ((vertex_mem_chart.mp (ha hz)) hx)).symm ▸ h
    refine ⟨_, isOpen_support_subset ho, hp, ?_⟩
    rintro (x | t) ht
    · exact ht.1 (Finset.mem_singleton_self x)
    exact h

section

variable [T1Space X] [NormalSpace X] [Nonempty X] [PathPreconnectedSpace X]

/-- Torsion-free homology of the extension implies torsion-free homology of the original space. -/
theorem torsionFree (hl : LocallyContractibleSpace X)
    (h : TorsionFreeHomologySpace (FiniteSupportExtension X)) : TorsionFreeHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply injective hl ℤ n
  rw [map_zero]
  exact h.out _ _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- Trivial first homology of the extension implies trivial first homology of the original space. -/
theorem trivialFirst (hl : LocallyContractibleSpace X)
    (h : TrivialFirstHomologySpace (FiniteSupportExtension X)) : TrivialFirstHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  have := h.out
  exact ⟨(injective hl ℤ 1).subsingleton⟩

/-- Finite generation of total homology passes back to the original space. -/
theorem fg (hl : LocallyContractibleSpace X)
    (h : FinitelyGeneratedHomologySpace (FiniteSupportExtension X)) :
    FinitelyGeneratedHomologySpace X := by
  have : PathConnectedSpace X := PathPreconnectedSpace.pathConnectedSpace
  obtain ⟨⟨N, hv⟩, hf⟩ := h
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hv n hn
    exact (injective hl ℤ n).subsingleton
  have := hf n
  exact Module.Finite.of_injective (singularHomologyMap ℤ
    (⟨base, continuous_base⟩ : C(X, FiniteSupportExtension X)) n).hom (injective hl ℤ n)

end

end FiniteSupportExtension

/-- Finite compact tests force all intersections of open sets to be open. -/
theorem alexandrov_of_anticompact_k1 {X : Type*} [TopologicalSpace X] [h : AnticompactSpace X]
    [CompactlyCoherentSpace X] : AlexandrovDiscrete X := by
  constructor
  intro S hS
  refine CompactlyCoherentSpace.isOpen_iff.mpr fun K hk ↦ ?_
  have : Finite K := h.finite_of_isCompact _ hk
  rw [preimage_sInter]
  exact isOpen_iInter₂ fun U hu ↦ (hS U hu).preimage continuous_subtypeVal

end TopologyByExample
