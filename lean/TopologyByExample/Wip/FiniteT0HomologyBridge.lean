/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0HomologyGluing
public import TopologyByExample.Wip.FiniteT0LefschetzSpace
public import TopologyByExample.Slices.FiniteT0.Components
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# Rational acyclicity of a finite T₀ space and of its order complex

A finite T₀ space `X` carries the upper-set topology of its specialization order, so by
`TopologyByExample.OrderHomology.quasiIso_comparison` its rational singular homology is the
homology of the order complex of that order (`FiniteT0.orderComplexHomologyIso`). Hence `X` is
rationally acyclic (path connected with vanishing rational homology in positive degrees) exactly
when the augmented rational chain complex of the order complex is exact
(`FiniteT0.rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`). In degree `0` the
comparison is made directly: the order complex of a connected partial order is connected
(`OrderHomology.ker_boundary_zero_le_range`), and conversely.

With the Lefschetz fixed-point theorem for finite partial orders of Baclawski and Björner
(*Fixed points in partially ordered sets*, Adv. Math. 31 (1979), not checked against the source),
this gives the fixed-point
property to every rationally acyclic finite T₀ space
(`FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace`), without the hypothesis `bridge` of
`TopologyByExample.FiniteT0.fixedPointProperty_of_rationallyAcyclic`. See also Barmak, *Algebraic
Topology of Finite Topological Spaces and Applications*, Lecture Notes in Math. 2032 (not checked
against the source).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

universe u

namespace TopologyByExample.OrderHomology

open Lefschetz

variable {P : Type u} [PartialOrder P]

/-- The chain consisting of one point. -/
def pointChain (x : P) : Chain P 1 := ⟨{x}, by simp, by simp⟩

theorem eq_pointChain (s : Chain P 1) : ∃ x, s = pointChain x := by
  obtain ⟨x, hx⟩ := Finset.card_eq_one.mp s.card_eq
  exact ⟨x, Chain.ext hx⟩

/-- The difference of the vertices at the two ends of an edge is a boundary. -/
theorem single_sub_single_mem_range {x y : P} (hxy : x ≤ y) :
    Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x) 1 ∈
      LinearMap.range (boundary P 1) := by
  classical
  rcases eq_or_lt_of_le hxy with rfl | hlt
  · rw [sub_self]
    exact zero_mem _
  have hne : x ≠ y := hlt.ne
  let e : Chain P 2 := ⟨{x, y}, by
    rw [Finset.coe_pair]
    exact IsChain.pair hxy, Finset.card_pair hne⟩
  refine ⟨Finsupp.single e 1, ?_⟩
  rw [boundary_single]
  change ∑ z ∈ ({x, y} : Finset P), sign {x, y} z • vec 1 (({x, y} : Finset P).erase z) = _
  rw [Finset.sum_pair hne, Finset.erase_insert (by simpa using hne),
    Finset.pair_comm, Finset.erase_insert (by simpa using hne.symm), Finset.pair_comm]
  have hx : sign ({x, y} : Finset P) x = 1 := by
    rw [sign_eq_rankIn]
    unfold rankIn
    rw [Finset.card_eq_zero.mpr]
    · rfl
    · refine Finset.filter_eq_empty_iff.mpr fun z hz hzx ↦ ?_
      rcases Finset.mem_insert.mp hz with rfl | hz
      · exact lt_irrefl _ hzx
      · rw [Finset.mem_singleton] at hz
        subst hz
        exact lt_asymm hlt hzx
  have hy : sign ({x, y} : Finset P) y = -1 := by
    rw [sign_eq_rankIn]
    unfold rankIn
    rw [Finset.card_eq_one.mpr ⟨x, ?_⟩]
    · simp
    · ext z
      simp only [Finset.mem_filter, Finset.mem_insert, Finset.mem_singleton]
      constructor
      · rintro ⟨rfl | rfl, h⟩
        · rfl
        · exact absurd h (lt_irrefl _)
      · rintro rfl
        exact ⟨Or.inl rfl, hlt⟩
  rw [hx, hy, one_smul, neg_one_smul, ← sub_eq_add_neg,
    show ({y} : Finset P) = (pointChain y).carrier from rfl, vec_eq_single,
    show ({x} : Finset P) = (pointChain x).carrier from rfl, vec_eq_single]

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- **The order complex of a connected partial order is connected**: every `0`-cycle of the
augmented order complex is a boundary. -/
theorem ker_boundary_zero_le_range [PreconnectedSpace P] :
    LinearMap.ker (boundary P 0) ≤ LinearMap.range (boundary P 1) := by
  intro z hz
  rcases isEmpty_or_nonempty P with hP | ⟨⟨x₀⟩⟩
  · have : z = 0 := Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)
    rw [this]
    exact zero_mem _
  let R := LinearMap.range (boundary P 1)
  let S : Set P := {y | Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x₀) 1 ∈ R}
  have hS : IsClopen S := by
    constructor
    · rw [Topology.IsUpperSet.isClosed_iff_isLower]
      intro y z hzy hy
      have := R.sub_mem hy (single_sub_single_mem_range hzy)
      rwa [sub_sub_sub_cancel_left] at this
    · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro y z hyz hy
      have := R.add_mem (single_sub_single_mem_range hyz) hy
      rwa [sub_add_sub_cancel] at this
  have hS' : S = univ :=
    (isClopen_iff.mp hS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x₀, by simp [S]⟩)
  have key (w : ChainSpace P 1) :
      w - augmentation _ w • Finsupp.single (pointChain x₀) 1 ∈ R := by
    induction w using Finsupp.induction_linear with
    | zero => simp
    | add w w' hw hw' =>
      rw [map_add, add_smul, add_sub_add_comm]
      exact R.add_mem hw hw'
    | single s r =>
      obtain ⟨y, rfl⟩ := eq_pointChain s
      have hy : y ∈ S := hS' ▸ mem_univ y
      have := R.smul_mem r hy
      rw [augmentation_single]
      simpa only [smul_sub, Finsupp.smul_single_one] using this
  have haug : augmentation _ z = 0 := by
    rw [LinearMap.mem_ker, boundary_zero_apply] at hz
    exact (smul_eq_zero.mp hz).resolve_right (by simp)
  have := key z
  rwa [haug, zero_smul, sub_zero] at this


omit [TopologicalSpace P] [Topology.IsUpperSet P] in
theorem boundary_one_single (e : Chain P 2) :
    boundary P 1 (Finsupp.single e 1) =
      Finsupp.single (e.face 0) 1 - Finsupp.single (e.face 1) 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_two, sign_eq_rankIn, sign_eq_rankIn,
    Chain.rank_vertex, Chain.rank_vertex, show e.carrier.erase (e.vertex 0) = (e.face 0).carrier
    from rfl, show e.carrier.erase (e.vertex 1) = (e.face 1).carrier from rfl, vec_eq_single,
    vec_eq_single]
  simp [sub_eq_add_neg]

/-- **A partial order with connected order complex is connected**: if every reduced `0`-cycle of
the order complex is a boundary, the upper-set topology is preconnected. -/
theorem preconnectedSpace_of_ker_boundary_zero_le_range
    (h : LinearMap.ker (boundary P 0) ≤ LinearMap.range (boundary P 1)) : PreconnectedSpace P := by
  classical
  refine preconnectedSpace_iff_clopen.mpr fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨x₀, hx₀⟩ := hne.1
  obtain ⟨x₁, hx₁⟩ := (Set.ne_univ_iff_exists_notMem A).mp hne.2
  have hup : IsUpperSet A := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hA.2
  have hlow : IsLowerSet A := Topology.IsUpperSet.isClosed_iff_isLower.mp hA.1
  let augA : ChainSpace P 1 →ₗ[ℚ] ℚ :=
    Finsupp.linearCombination ℚ fun t ↦ if t.vertex 0 ∈ A then 1 else 0
  have hvertex (x : P) : (pointChain x).vertex 0 = x :=
    Finset.mem_singleton.mp ((pointChain x).vertex_mem 0)
  have hzero : augA ∘ₗ boundary P 1 = 0 := by
    refine Finsupp.lhom_ext' fun e ↦ LinearMap.ext_ring ?_
    simp only [LinearMap.comp_apply, Finsupp.lsingle_apply, LinearMap.zero_apply,
      boundary_one_single, map_sub, augA, Finsupp.linearCombination_single, one_smul,
      Chain.vertex_face, Function.comp_apply]
    have h01 : e.vertex ((0 : Fin 2).succAbove 0) = e.vertex 1 := rfl
    have h10 : e.vertex ((1 : Fin 2).succAbove 0) = e.vertex 0 := rfl
    rw [h01, h10, sub_eq_zero]
    have hle : e.vertex 0 ≤ e.vertex 1 := (e.vertex_strictMono (by decide)).le
    by_cases h0 : e.vertex 0 ∈ A
    · rw [ite_eq_left h0, ite_eq_left (hup hle h0)]
    · rw [ite_eq_right h0, ite_eq_right fun h1 ↦ h0 (hlow hle h1)]
  have hker : Finsupp.single (pointChain x₀) 1 - Finsupp.single (pointChain x₁) 1 ∈
      LinearMap.ker (boundary P 0) := by
    rw [LinearMap.mem_ker, map_sub, boundary_zero_single, boundary_zero_single, sub_self]
  obtain ⟨w, hw⟩ := h hker
  have := congr($hzero w)
  rw [LinearMap.comp_apply, hw, LinearMap.zero_apply, map_sub] at this
  simp only [augA, Finsupp.linearCombination_single, hvertex, one_smul, ite_eq_left hx₀,
    ite_eq_right hx₁, sub_zero, one_ne_zero] at this

end TopologyByExample.OrderHomology

namespace TopologyByExample.FiniteT0

open Lefschetz OrderHomology

variable (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The rational homology of the order complex of the specialization order of a finite T₀ space
is its rational singular homology. -/
def orderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex X (specializationOrder X)).homology n ≅ SingularHomology ℚ X n :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  homologyIsoSingularHomology X n

/-- **Rational acyclicity of a finite T₀ space is rational acyclicity of the order complex of its
specialization order.** -/
theorem specializationOrderComplexAcyclic_of_rationallyAcyclic [h : RationallyAcyclicSpace X] :
    SpecializationOrderComplexAcyclic X := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have := quasiIso_comparison X
  have := h.pathConnected
  refine ⟨fun y ↦ ?_, ?_⟩
  · obtain ⟨x⟩ := PathConnectedSpace.nonempty (X := X)
    refine ⟨y default • Finsupp.single (pointChain x) 1, ?_⟩
    rw [map_smul, boundary_zero_single]
    refine Finsupp.ext fun s ↦ ?_
    rw [Subsingleton.elim s default]
    simp
  · rintro (_ | m)
    · exact ker_boundary_zero_le_range
    · have hex : (orderChainComplex X).ExactAt (m + 1) :=
        (quasiIsoAt_iff_exactAt' (comparison X) (m + 1)
          (exactAt_concreteSingularChainComplex (m + 1) (h.vanish (m + 1) (by omega)))).mp
          inferInstance
      rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff_ker_sub_range] at hex
      change LinearMap.ker ((orderChainComplex X).d (m + 1) m).hom ≤
        LinearMap.range ((orderChainComplex X).d (m + 2) (m + 1)).hom at hex
      rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom,
        ModuleCat.hom_ofHom] at hex

/-- Conversely, a finite T₀ space whose specialization order has a rationally acyclic order
complex is rationally acyclic. -/
theorem rationallyAcyclicSpace_of_specializationOrderComplexAcyclic
    (h : SpecializationOrderComplexAcyclic X) : RationallyAcyclicSpace X := by
  let := specializationOrder X
  have := isUpperSet_specializationOrder X
  have := quasiIso_comparison X
  have h' : OrderComplexAcyclic X := h
  have : Nonempty X := by
    by_contra hX
    rw [not_nonempty_iff] at hX
    obtain ⟨w, hw⟩ := h'.surjective_boundary_zero (Finsupp.single default 1)
    rw [show w = 0 from Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0), map_zero] at hw
    have := congr($hw default)
    simp at this
  have : PreconnectedSpace X := preconnectedSpace_of_ker_boundary_zero_le_range (h'.ker_le_range 0)
  have : PathPreconnectedSpace X := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
  refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
  have hL : (concreteSingularChainComplex ℚ X).ExactAt (m + 1) :=
    (quasiIsoAt_iff_exactAt (comparison X) (m + 1) (exactAt_orderChainComplex_succ h' m)).mp
      inferInstance
  rw [HomologicalComplex.exactAt_iff_isZero_homology] at hL
  exact ModuleCat.subsingleton_of_isZero (hL.of_iso (singularHomologyIsoConcrete ℚ X (m + 1)))

/-- **A finite T₀ space is rationally acyclic exactly when the order complex of its
specialization order is.** -/
theorem rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic :
    RationallyAcyclicSpace X ↔ SpecializationOrderComplexAcyclic X :=
  ⟨fun _ ↦ specializationOrderComplexAcyclic_of_rationallyAcyclic X,
    rationallyAcyclicSpace_of_specializationOrderComplexAcyclic X⟩

/-- **Rationally acyclic finite T₀ spaces have the fixed-point property.** -/
theorem fixedPointProperty_of_rationallyAcyclicSpace [RationallyAcyclicSpace X] :
    FixedPointProperty X :=
  fixedPointProperty_of_specializationOrderComplexAcyclic X
    (specializationOrderComplexAcyclic_of_rationallyAcyclic X)

assert_standard_axioms TopologyByExample.OrderHomology.quasiIso_comparison
assert_standard_axioms orderComplexHomologyIso
assert_standard_axioms rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic
assert_standard_axioms fixedPointProperty_of_rationallyAcyclicSpace

end TopologyByExample.FiniteT0
