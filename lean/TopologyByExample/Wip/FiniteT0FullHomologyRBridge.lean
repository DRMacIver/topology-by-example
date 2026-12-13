/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullHomologyRGluing
public import TopologyByExample.Slices.FiniteT0.HomologyBridge

/-!
# Homology of finite T₀ spaces from the order complex, with any coefficients

A finite T₀ space `X` carries the upper-set topology of its specialization order, so by
`TopologyByExample.OrderHomologyR.quasiIso_comparison` its singular homology with coefficients in
a commutative ring `R` is the homology of the order complex of that order
(`FiniteT0.ringOrderComplexHomologyIso`). Vanishing of a homology group in positive degree is
therefore a statement about the boundary maps of the order complex
(`OrderHomologyR.subsingleton_singularHomology_succ_iff`), and, for a nontrivial ring, `X` is
`R`-acyclic (path connected with vanishing homology in positive degrees) exactly when the
augmented chain complex of the order complex with coefficients in `R` is exact
(`FiniteT0.acyclicOver_iff_specializationOrderComplexAcyclicOver`). With `R = ℤ` this
characterises the project's integral acyclicity (`FiniteT0.acyclicSpace_iff_int`); with `R = ℚ` it
recovers the rational statement of `TopologyByExample.Slices.FiniteT0.HomologyBridge`
(`FiniteT0.rationallyAcyclicSpace_iff_rat`).

In degree `0` the comparison is made directly: a connected partial order has a connected order
complex (`OrderHomologyR.ker_boundary_zero_le_range`), and conversely over a nontrivial ring.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open CategoryTheory Set Topology

universe u

namespace TopologyByExample.OrderHomologyR

open TopologyByExample.FiniteT0.Lefschetz (Chain)
open OrderHomology (pointChain eq_pointChain)

variable (R : Type) [CommRing R] {P : Type u} [PartialOrder P]

/-- The difference of the vertices at the two ends of an edge is a boundary. -/
theorem single_sub_single_mem_range {x y : P} (hxy : x ≤ y) :
    Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x) 1 ∈
      LinearMap.range (boundary R P 1) := by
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
  change ∑ z ∈ ({x, y} : Finset P), sign R {x, y} z • vec R 1 (({x, y} : Finset P).erase z) = _
  rw [Finset.sum_pair hne, Finset.erase_insert (by simpa using hne),
    Finset.pair_comm, Finset.erase_insert (by simpa using hne.symm), Finset.pair_comm]
  have hx : sign R ({x, y} : Finset P) x = 1 := by
    unfold sign
    rw [Finset.card_eq_zero.mpr, pow_zero]
    refine Finset.filter_eq_empty_iff.mpr fun z hz hzx ↦ ?_
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact lt_irrefl _ hzx
    · rw [Finset.mem_singleton] at hz
      subst hz
      exact lt_asymm hlt hzx
  have hy : sign R ({x, y} : Finset P) y = -1 := by
    unfold sign
    rw [Finset.card_eq_one.mpr ⟨x, ?_⟩, pow_one]
    ext z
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

theorem boundary_one_single (e : Chain P 2) :
    boundary R P 1 (Finsupp.single e 1) =
      Finsupp.single (e.face 0) 1 - Finsupp.single (e.face 1) 1 := by
  classical
  rw [boundary_single, Chain.sum_carrier, Fin.sum_univ_two, sign_eq_rankIn, sign_eq_rankIn,
    Chain.rank_vertex, Chain.rank_vertex, show e.carrier.erase (e.vertex 0) = (e.face 0).carrier
    from rfl, show e.carrier.erase (e.vertex 1) = (e.face 1).carrier from rfl, vec_eq_single,
    vec_eq_single]
  simp [sub_eq_add_neg]

variable [TopologicalSpace P] [Topology.IsUpperSet P]

/-- **The order complex of a connected partial order is connected**: every reduced `0`-cycle of
the order complex is a boundary, over any ring. -/
theorem ker_boundary_zero_le_range [PreconnectedSpace P] :
    LinearMap.ker (boundary R P 0) ≤ LinearMap.range (boundary R P 1) := by
  intro z hz
  rcases isEmpty_or_nonempty P with hP | ⟨⟨x₀⟩⟩
  · have : z = 0 := Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0)
    rw [this]
    exact zero_mem _
  let B := LinearMap.range (boundary R P 1)
  let S : Set P := {y | Finsupp.single (pointChain y) 1 - Finsupp.single (pointChain x₀) 1 ∈ B}
  have hS : IsClopen S := by
    constructor
    · rw [Topology.IsUpperSet.isClosed_iff_isLower]
      intro y z hzy hy
      have := B.sub_mem hy (single_sub_single_mem_range R hzy)
      rwa [sub_sub_sub_cancel_left] at this
    · rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
      intro y z hyz hy
      have := B.add_mem (single_sub_single_mem_range R hyz) hy
      rwa [sub_add_sub_cancel] at this
  have hS' : S = univ :=
    (isClopen_iff.mp hS).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨x₀, by simp [S]⟩)
  have key (w : ChainSpace R P 1) :
      w - augmentation R _ w • Finsupp.single (pointChain x₀) 1 ∈ B := by
    induction w using Finsupp.induction_linear with
    | zero => simp
    | add w w' hw hw' =>
      rw [map_add, add_smul, add_sub_add_comm]
      exact B.add_mem hw hw'
    | single s r =>
      obtain ⟨y, rfl⟩ := eq_pointChain s
      have hy : y ∈ S := hS' ▸ mem_univ y
      have := B.smul_mem r hy
      rw [augmentation_single]
      simpa only [smul_sub, Finsupp.smul_single_one] using this
  have haug : augmentation R _ z = 0 := (boundary_zero_eq_zero_iff R z).mp hz
  have := key z
  rwa [haug, zero_smul, sub_zero] at this

/-- **A partial order with connected order complex is connected**: over a nontrivial ring, if
every reduced `0`-cycle of the order complex is a boundary, the upper-set topology is
preconnected. -/
theorem preconnectedSpace_of_ker_boundary_zero_le_range [Nontrivial R]
    (h : LinearMap.ker (boundary R P 0) ≤ LinearMap.range (boundary R P 1)) :
    PreconnectedSpace P := by
  classical
  refine preconnectedSpace_iff_clopen.mpr fun A hA ↦ ?_
  by_contra hne
  push Not at hne
  obtain ⟨x₀, hx₀⟩ := hne.1
  obtain ⟨x₁, hx₁⟩ := (Set.ne_univ_iff_exists_notMem A).mp hne.2
  have hup : IsUpperSet A := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hA.2
  have hlow : IsLowerSet A := Topology.IsUpperSet.isClosed_iff_isLower.mp hA.1
  let augA : ChainSpace R P 1 →ₗ[R] R :=
    Finsupp.linearCombination R fun t ↦ if t.vertex 0 ∈ A then 1 else 0
  have hvertex (x : P) : (pointChain x).vertex 0 = x :=
    Finset.mem_singleton.mp ((pointChain x).vertex_mem 0)
  have hzero : augA ∘ₗ boundary R P 1 = 0 := by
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
      LinearMap.ker (boundary R P 0) := by
    rw [LinearMap.mem_ker, map_sub, boundary_zero_single, boundary_zero_single, sub_self]
  obtain ⟨w, hw⟩ := h hker
  have := congr($hzero w)
  rw [LinearMap.comp_apply, hw, LinearMap.zero_apply, map_sub] at this
  simp only [augA, Finsupp.linearCombination_single, hvertex, smul_eq_mul, mul_one, mul_zero,
    ite_eq_left hx₀, ite_eq_right hx₁, sub_zero] at this
  exact one_ne_zero this

theorem subsingleton_singularHomology_of_exactAt {X : Type u} [TopologicalSpace X] {n : ℕ}
    (h : (concreteSingularChainComplex R X).ExactAt n) :
    Subsingleton (SingularHomology R X n) := by
  rw [HomologicalComplex.exactAt_iff_isZero_homology] at h
  exact ModuleCat.subsingleton_of_isZero (h.of_iso (singularHomologyIsoConcrete R X n))

variable [Finite P]

/-- **Vanishing of a homology group of a finite space in positive degree** is exactness of the
order complex there: `H_{m+1}(P; R) = 0` exactly when every `(m + 1)`-cycle of the order complex
is a boundary. -/
theorem subsingleton_singularHomology_succ_iff (m : ℕ) :
    Subsingleton (SingularHomology R P (m + 1)) ↔
      LinearMap.ker (boundary R P (m + 1)) ≤ LinearMap.range (boundary R P (m + 2)) := by
  have := quasiIso_comparison R P
  constructor
  · intro h
    exact ker_le_range_of_exactAt R ((quasiIsoAt_iff_exactAt' (comparison R P) (m + 1)
      (exactAt_concreteSingularChainComplex R (m + 1) h)).mp inferInstance)
  · intro h
    have hex : (orderChainComplex R P).ExactAt (m + 1) := by
      rw [HomologicalComplex.exactAt_iff' _ (m + 2) (m + 1) m (by simp) (by simp),
        ShortComplex.moduleCat_exact_iff_ker_sub_range]
      change LinearMap.ker ((orderChainComplex R P).d (m + 1) m).hom ≤
        LinearMap.range ((orderChainComplex R P).d (m + 2) (m + 1)).hom
      rwa [orderChainComplex_d, orderChainComplex_d, ModuleCat.hom_ofHom, ModuleCat.hom_ofHom]
    exact subsingleton_singularHomology_of_exactAt R
      ((quasiIsoAt_iff_exactAt (comparison R P) (m + 1) hex).mp inferInstance)

/-- **Acyclicity of a finite space over a nontrivial ring is acyclicity of its order complex.**
A finite partial order with the upper-set topology is path connected with vanishing homology with
coefficients in `R` in positive degrees exactly when the augmented chain complex of its order
complex with coefficients in `R` is exact. -/
theorem acyclicOver_iff_orderComplexAcyclic [Nontrivial R] :
    (PathConnectedSpace P ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R P n)) ↔
      OrderComplexAcyclic R P := by
  constructor
  · rintro ⟨hpc, hvan⟩
    refine ⟨fun y ↦ ?_, ?_⟩
    · obtain ⟨x⟩ := PathConnectedSpace.nonempty (X := P)
      refine ⟨y default • Finsupp.single (pointChain x) 1, ?_⟩
      rw [map_smul, boundary_zero_single]
      refine Finsupp.ext fun s ↦ ?_
      rw [Subsingleton.elim s default]
      simp
    · rintro (_ | m)
      · exact ker_boundary_zero_le_range R
      · exact (subsingleton_singularHomology_succ_iff R m).mp (hvan (m + 1) (by omega))
  · intro h
    have : Nonempty P := by
      by_contra hP
      rw [not_nonempty_iff] at hP
      obtain ⟨w, hw⟩ := h.surjective_boundary_zero (Finsupp.single default 1)
      rw [show w = 0 from Finsupp.ext fun s ↦ isEmptyElim (s.vertex 0), map_zero] at hw
      have := congr($hw default)
      simp at this
    have : PreconnectedSpace P :=
      preconnectedSpace_of_ker_boundary_zero_le_range R (h.ker_le_range 0)
    have : PathPreconnectedSpace P := pathPreconnectedSpace_iff_preconnectedSpace.mpr inferInstance
    refine ⟨PathPreconnectedSpace.pathConnectedSpace, fun n hn ↦ ?_⟩
    obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le' hn
    exact (subsingleton_singularHomology_succ_iff R m).mpr (h.ker_le_range (m + 1))

end TopologyByExample.OrderHomologyR

namespace TopologyByExample.FiniteT0

open OrderHomologyR

variable (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The order complex of the specialization order of a T₀ space is acyclic over `R`: its
augmented chain complex with coefficients in `R` is exact. -/
def SpecializationOrderComplexAcyclicOver : Prop :=
  @OrderComplexAcyclic R _ X (specializationOrder X)

/-- The homology of the order complex of the specialization order of a finite T₀ space with
coefficients in `R` is its singular homology with coefficients in `R`. -/
def ringOrderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex R _ X (specializationOrder X)).homology n ≅ SingularHomology R X n :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  homologyIsoSingularHomology R X n

/-- The integral homology of the order complex of the specialization order of a finite T₀ space
is its integral singular homology. -/
def intOrderComplexHomologyIso (n : ℕ) :
    (@orderChainComplex ℤ _ X (specializationOrder X)).homology n ≅ SingularHomology ℤ X n :=
  ringOrderComplexHomologyIso ℤ X n

/-- For a finite T₀ space, `H_{m+1}(X; R) = 0` exactly when every `(m + 1)`-cycle of the order
complex of the specialization order is a boundary. -/
theorem subsingleton_singularHomology_succ_iff (m : ℕ) :
    Subsingleton (SingularHomology R X (m + 1)) ↔
      LinearMap.ker (@boundary R _ X (specializationOrder X) (m + 1)) ≤
        LinearMap.range (@boundary R _ X (specializationOrder X) (m + 2)) :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  OrderHomologyR.subsingleton_singularHomology_succ_iff R m

/-- **A finite T₀ space is acyclic over a nontrivial ring `R` exactly when the order complex of
its specialization order is.** -/
theorem acyclicOver_iff_specializationOrderComplexAcyclicOver [Nontrivial R] :
    (PathConnectedSpace X ∧ ∀ n, 1 ≤ n → Subsingleton (SingularHomology R X n)) ↔
      SpecializationOrderComplexAcyclicOver R X :=
  letI := specializationOrder X
  haveI := isUpperSet_specializationOrder X
  acyclicOver_iff_orderComplexAcyclic R

/-- **A finite T₀ space is (integrally) acyclic exactly when the order complex of its
specialization order is acyclic over `ℤ`.** -/
theorem acyclicSpace_iff_int :
    AcyclicSpace X ↔ SpecializationOrderComplexAcyclicOver ℤ X := by
  rw [← acyclicOver_iff_specializationOrderComplexAcyclicOver]
  exact ⟨fun h ↦ ⟨h.pathConnected, h.vanish⟩, fun h ↦ ⟨h.1, h.2⟩⟩

omit [Finite X] in
/-- Over `ℚ`, acyclicity of the order complex is the rational acyclicity of
`TopologyByExample.Slices.FiniteT0.LefschetzSpace`. -/
theorem specializationOrderComplexAcyclicOver_rat_iff :
    SpecializationOrderComplexAcyclicOver ℚ X ↔ SpecializationOrderComplexAcyclic X :=
  @orderComplexAcyclic_rat_iff X (specializationOrder X)

/-- The rational statement `rationallyAcyclicSpace_iff_specializationOrderComplexAcyclic`,
recovered as a special case. -/
theorem rationallyAcyclicSpace_iff_rat :
    RationallyAcyclicSpace X ↔ SpecializationOrderComplexAcyclic X := by
  rw [← specializationOrderComplexAcyclicOver_rat_iff,
    ← acyclicOver_iff_specializationOrderComplexAcyclicOver]
  exact ⟨fun h ↦ ⟨h.pathConnected, h.vanish⟩, fun h ↦ ⟨h.1, h.2⟩⟩

assert_standard_axioms TopologyByExample.OrderHomologyR.quasiIso_comparison
assert_standard_axioms TopologyByExample.OrderHomologyR.homologyIsoSingularHomology
assert_standard_axioms ringOrderComplexHomologyIso
assert_standard_axioms acyclicOver_iff_specializationOrderComplexAcyclicOver
assert_standard_axioms acyclicSpace_iff_int
assert_standard_axioms rationallyAcyclicSpace_iff_rat

end TopologyByExample.FiniteT0
