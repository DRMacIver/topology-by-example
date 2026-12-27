/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Slices.FiniteT0.BundlePart05
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart01
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import TopologyByExample.Theorems.CompactVanishing
public import TopologyByExample.Theorems.PresentationHomology.Derivative
public import TopologyByExample.Theorems.PromotedHurewiczAcyclicProof
public import TopologyByExample.Theorems.PresentationAsphericity.Criteria

/-!
# Asphericity from a presentation of matching deficiency

For either a presentation or the simplicial chains of a poset, injectivity
of the degree-two boundary implies vanishing of second homology. Coordinates
on a simply connected cover compare the two notions and lead to an asphericity
criterion for finite spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology

/-! ## Coordinates of vertices in simply connected covers

For an arbitrary simply connected cover of a poset with its upper topology,
each lifted vertex is determined by its image and a fundamental group element.
The group coordinate changes along comparable pairs by the label of the edge.
-/

section

open Set Function CategoryTheory

open TopologyByExample.FinitePoset.EdgePath

universe u v w

variable {X : Type u} [PartialOrder X] {Y : Type v} [PartialOrder Y]
  {G : Type w} [Group G]

/-- Labelling of a poset, such as a finite subspace of a universal cover,
by vertices and group elements. -/
structure Coordinates (a : Edge X → G) (Y : Type v) [PartialOrder Y] where
  /-- Projection of vertices. -/
  base : Y → X
  /-- Group coordinate in each fibre. -/
  pos : Y → G
  strictMono : StrictMono base
  separates : ∀ {x y}, base x = base y → pos x = pos y → x = y
  step : ∀ {x y}, (h : x < y) → pos y = pos x * a ⟨(base x, base y), strictMono h⟩

namespace Lift

variable {E : Type*} [TopologicalSpace E] [TopologicalSpace X]
    {p : E → X} (hp : IsCoveringMap p)

omit [PartialOrder X] in
include hp in
theorem t0Space [T0Space X] : T0Space E := by
  refine (t0Space_iff_inseparable E).mpr fun x y hxy ↦ ?_
  obtain ⟨U, ho, hx, hi⟩ := hp.isLocalHomeomorph.isLocallyInjective x
  exact hi hx ((hxy.mem_open_iff ho).mp hx) (hxy.map hp.continuous).eq

omit [PartialOrder X] in
include hp in
/-- Compact sets in a cover of a finite space are finite. -/
theorem finite_of_isCompact [Finite X] {C : Set E} (hc : IsCompact C) : C.Finite := by
  choose U ho hm hi using hp.isLocalHomeomorph.isLocallyInjective
  obtain ⟨s, hs⟩ := hc.elim_finite_subcover U ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  exact (s.finite_toSet.biUnion fun x _ ↦ (Set.toFinite _).of_finite_image (hi x)).subset hs

variable [Topology.IsUpperSet X] {x₀ : X} (T : RootedTree x₀)
    [SimplyConnectedSpace E] (b : E)

/-- The common projected class of all paths to a given point of the cover. -/
def toVertex (x : E) : FundamentalGroupoid.mk (p b) ⟶ FundamentalGroupoid.mk (p x) :=
  FundamentalGroupoid.fromPath (.mk ((PathConnectedSpace.somePath b x).map hp.continuous))

omit [PartialOrder X] [Topology.IsUpperSet X] in
private theorem toVertex_comp {x y : E} (γ : Path x y) :
    toVertex hp b x ≫ FundamentalGroupoid.fromPath (.mk (γ.map hp.continuous)) =
      toVertex hp b y := by
  change FundamentalGroupoid.fromPath (.mk
    (((PathConnectedSpace.somePath b x).map hp.continuous).trans (γ.map hp.continuous))) = _
  rw [← Path.map_trans]
  exact (FundamentalGroupoid.fromPath_eq_iff_homotopic _ _).mpr
    ((SimplyConnectedSpace.paths_homotopic _ _).map ⟨p, hp.continuous⟩)

/-- Fundamental group element representing the fibre position of a lifted vertex. -/
def coord (x : E) : FundamentalGroup X x₀ :=
  End.of (T.route (p x) ≫ inv (toVertex hp b x) ≫ inv (T.route (p b)))

private def vertex (u : X) (g : FundamentalGroup X x₀) : E :=
  (hp.monodromy (show Path.Homotopic.Quotient (p b) u from
    inv (T.route (p b)) ≫ inv g.asHom ≫ T.route u) ⟨b, rfl⟩).val

private theorem vertex_coord (x : E) : vertex hp T b (p x) (coord hp T b x) = x := by
  have e : inv (T.route (p b)) ≫ inv (coord hp T b x).asHom ≫ T.route (p x) =
      toVertex hp b x := by
    change inv (T.route (p b)) ≫
      inv (T.route (p x) ≫ inv (toVertex hp b x) ≫ inv (T.route (p b))) ≫ T.route (p x) = _
    simp only [IsIso.inv_comp, IsIso.inv_inv, Category.assoc, IsIso.inv_hom_id_assoc,
      IsIso.inv_hom_id, Category.comp_id]
  unfold vertex
  rw [e]
  exact congrArg Subtype.val (hp.monodromy_map (.mk (PathConnectedSpace.somePath b x)))

variable [TopologicalSpace Y] [Topology.IsUpperSet Y]
    {i : Y → E} (hi : Continuous i) (hii : Injective i)

omit [SimplyConnectedSpace E] in
include hp hi hii in
theorem strictMono : StrictMono (p ∘ i) := by
  intro u v h
  have hs := (Topology.IsUpperSet.specializes_iff_le.mpr h.le).map hi
  refine lt_of_le_of_ne (Topology.IsUpperSet.specializes_iff_le.mp (hs.map hp.continuous)) ?_
  obtain ⟨U, ho, hu, hj⟩ := hp.isLocalHomeomorph.isLocallyInjective (i u)
  exact fun he ↦ h.ne (hii (hj hu (hs.mem_open ho hu) he))

include hi in
private theorem coord_step {u v : Y} (h : u < v) (h' : p (i u) < p (i v)) :
    coord hp T b (i v) =
      coord hp T b (i u) * edgeLoop T ⟨(p (i u), p (i v)), h'⟩ := by
  let γ : Path (i v) (i u) := (chartPath u h.le le_rfl).map hi
  have hγ : range (γ.map hp.continuous) ⊆ Ici (p (i u)) := by
    rintro _ ⟨t, rfl⟩
    exact Topology.IsUpperSet.specializes_iff_le.mp
      ((Topology.IsUpperSet.specializes_iff_le.mpr
        (range_chartPath_subset u h.le le_rfl (mem_range_self t))).map
          (hp.continuous.comp hi))
  have e := toVertex_comp hp b γ
  rw [fromPath_eq_chartArrow _ _ hγ] at e
  apply End.ext
  simp only [coord, edgeLoop, End.mul_asHom, Category.assoc, IsIso.inv_hom_id_assoc]
  simp only [← e, IsIso.inv_comp, Category.assoc, IsIso.hom_inv_id_assoc]

/-- Every poset injecting continuously into the simply connected cover admits the
standard coordinates for the given identification of the fundamental group. -/
def coordinates (e : FundamentalGroup X x₀ ≃* G) : Coordinates (e ∘ edgeLoop T) Y where
  base := p ∘ i
  pos x := e (coord hp T b (i x))
  strictMono := strictMono hp hi hii
  separates := by
    intro x y hx hy
    apply hii
    rw [← vertex_coord hp T b (i x), ← vertex_coord hp T b (i y)]
    change p (i x) = p (i y) at hx
    rw [hx, e.injective hy]
  step h := by
    rw [coord_step hp T b hi h (strictMono hp hi hii h), map_mul]
    rfl

end Lift

end

/-! ## The order boundary as a lifted presentation boundary

In coordinates on the lifted poset, the three edges in the boundary of a triangle
are exactly the three terms in the derivative of its relator. The comparison injects
two-chains and gives a vanishing theorem for the integral second homology of any
finite subspace of a universal cover.
-/

section

open Set Function CategoryTheory MonoidAlgebra

open TopologyByExample.FinitePoset.EdgePath
open TopologyByExample.FiniteT0.Lefschetz (Chain)
open TopologyByExample.OrderHomologyR (ChainSpace)

universe u v w

variable {X : Type u} [PartialOrder X] {Y : Type v} [PartialOrder Y]
    {G : Type w} [Group G] (k : Type) [CommRing k]
    {a : Edge X → G} (D : Coordinates a Y)

/-- A poset of height at most two, so that its order complex has no cells
above degree two. -/
def HeightTwo (X : Type*) [PartialOrder X] : Prop :=
  ∀ x y z t : X, x < y → y < z → z < t → False

/-- The oriented simplicial boundary of a triangle. -/
theorem boundary_two (s : Chain Y 3) : OrderHomologyR.boundary k Y 2 (Finsupp.single s 1) =
    Finsupp.single (s.face 0) 1 - Finsupp.single (s.face 1) 1 + Finsupp.single (s.face 2) 1 := by
  classical
  rw [OrderHomologyR.boundary_single, Chain.sum_carrier, Fin.sum_univ_three]
  have h (i : Fin 3) : s.carrier.erase (s.vertex i) = (s.face i).carrier := rfl
  simp only [OrderHomologyR.sign_eq_rankIn, Chain.rank_vertex, h, OrderHomologyR.vec_eq_single,
    Nat.reduceAdd, Fin.isValue, Fin.coe_ofNat_eq_mod, Nat.reduceMod, pow_zero,
    pow_one, neg_smul, one_smul, neg_sq, one_pow, sub_eq_add_neg]

/-- The derivative of a triangle relator labels the first and third edges
at the initial vertex and the second edge at the next vertex. -/
theorem triangle_deriv (ha : IsCocycle a) {x y z : X} (h : x < y) (h' : y < z) :
    deriv k a (triangleRelator ⟨(x, y, z), h, h'⟩) =
      Finsupp.single ⟨(x, y), h⟩ 1 +
      Finsupp.single ⟨(y, z), h'⟩ (of k G (a ⟨(x, y), h⟩)) -
      Finsupp.single ⟨(x, z), h.trans h'⟩ 1 := by
  simp only [triangleRelator, deriv_mul, deriv_inv, deriv_of, map_mul (FreeGroup.lift a),
    FreeGroup.lift_apply_of, ha x y z h h', smul_neg, smul_smul, ← map_mul (of k G),
    mul_inv_cancel, map_one, one_smul, sub_eq_add_neg]
  rw [Finsupp.smul_single_one]

namespace Coordinates

/-- Projecting an oriented edge. -/
def pair (s : Chain Y 2) : Edge X :=
  ⟨(D.base (s.vertex 0), D.base (s.vertex 1)), D.strictMono (s.vertex_strictMono (by decide))⟩

/-- Projecting an oriented triangle. -/
def triple (s : Chain Y 3) : Triangle X :=
  ⟨(D.base (s.vertex 0), D.base (s.vertex 1), D.base (s.vertex 2)),
    D.strictMono (s.vertex_strictMono (by decide)), D.strictMono (s.vertex_strictMono (by decide))⟩

theorem triple_injective {s t : Chain Y 3} (he : D.triple s = D.triple t)
    (hp : D.pos (s.vertex 0) = D.pos (t.vertex 0)) : s = t := by
  classical
  have h₀ := D.separates (congrArg (fun q ↦ q.val.1) he) hp
  have h (i : Fin 3) (hi : 0 < i) (hbase : D.base (s.vertex i) = D.base (t.vertex i)) :
      s.vertex i = t.vertex i := by
    apply D.separates hbase
    rw [D.step (s.vertex_strictMono hi), D.step (t.vertex_strictMono hi), hp]
    apply congrArg (fun q ↦ D.pos (t.vertex 0) * a q)
    exact Subtype.ext (Prod.ext (congrArg D.base h₀) hbase)
  have hv : s.vertex = t.vertex := by
    funext i
    fin_cases i
    · exact h₀
    · exact h 1 (by decide) (congrArg (fun q ↦ q.val.2.1) he)
    · exact h 2 (by decide) (congrArg (fun q ↦ q.val.2.2) he)
  apply Chain.ext
  rw [Chain.carrier_eq_image, Chain.carrier_eq_image, hv]

/-- Map to the module of lifted edges. -/
def onEdges : ChainSpace k Y 2 →ₗ[k] (Edge X →₀ k[G]) :=
  Finsupp.linearCombination _ fun s ↦ Finsupp.single (D.pair s) (of k G (D.pos (s.vertex 0)))

variable {x₀ : X}

/-- Map to the module of lifted relators, which on the triangles records their
projected vertices and the starting group coordinate. -/
def onTriangles : ChainSpace k Y 3 →ₗ[k] ((Triangle X ⊕ {v // v ≠ x₀}) →₀ k[G]) :=
  Finsupp.linearCombination _ fun s ↦
    Finsupp.single (.inl (D.triple s)) (of k G (D.pos (s.vertex 0)))

theorem onTriangles_coeff (c : ChainSpace k Y 3) (s : Chain Y 3) :
    ((D.onTriangles k (x₀ := x₀) c) (.inl (D.triple s))).coeff (D.pos (s.vertex 0)) = c s := by
  classical
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv =>
    rw [map_add, Finsupp.add_apply, coeff_add, Finsupp.add_apply, hu, hv, Finsupp.add_apply]
  | single t r =>
    simp only [onTriangles, Finsupp.linearCombination_single, Finsupp.smul_apply, coeff_smul,
      Finsupp.single_apply, smul_eq_mul]
    by_cases he : t = s
    · subst t
      simp [MonoidAlgebra.of]
    by_cases ht : D.triple t = D.triple s
    · have hp : D.pos (t.vertex 0) ≠ D.pos (s.vertex 0) := fun hp ↦
        he (D.triple_injective ht hp)
      simp [MonoidAlgebra.of, he, ht, hp]
    · simp [he, ht]

theorem onTriangles_injective : Injective (D.onTriangles k (x₀ := x₀)) := by
  intro u v h
  ext s
  rw [← D.onTriangles_coeff k (x₀ := x₀), h, D.onTriangles_coeff k]

variable [DecidableLT X] (T : RootedTree x₀)

/-- Comparison of the simplicial and presentation boundaries on generators. -/
theorem compare_single (ha : IsCocycle a) (s : Chain Y 3) :
    boundary k a T.relator (D.onTriangles k (Finsupp.single s 1)) =
      D.onEdges k (OrderHomologyR.boundary k Y 2 (Finsupp.single s 1)) := by
  rw [onTriangles, Finsupp.linearCombination_single, one_smul, boundary_single, RootedTree.relator,
    triple, triangle_deriv k ha
      (D.strictMono (s.vertex_strictMono (show (0 : Fin 3) < 1 by decide)))
      (D.strictMono (s.vertex_strictMono (show (1 : Fin 3) < 2 by decide))), boundary_two]
  simp only [map_add, map_sub, onEdges, Finsupp.linearCombination_single, one_smul, pair,
    Chain.vertex_face, comp_apply, smul_add, smul_sub, Finsupp.smul_single, smul_eq_mul,
    mul_one, ← map_mul (of k G)]
  rw [← D.step (s.vertex_strictMono (show (0 : Fin 3) < 1 by decide))]
  rw [add_comm, add_sub_right_comm]
  rfl

/-- A two-cycle in the poset maps to a relation among lifted relators. -/
theorem compare (ha : IsCocycle a) (c : ChainSpace k Y 3) :
    boundary k a T.relator (D.onTriangles k c) =
      D.onEdges k (OrderHomologyR.boundary k Y 2 c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add u v hu hv => simp only [map_add, hu, hv]
  | single s r =>
    rw [← Finsupp.smul_single_one s r, map_smul, LinearMap.map_smul_of_tower, map_smul, map_smul,
      D.compare_single k T ha]

include D in
theorem injective_two (ha : IsCocycle a) (hinj : Injective (boundary k a T.relator)) :
    Injective (OrderHomologyR.boundary k Y 2) := by
  intro u v he
  apply D.onTriangles_injective k (x₀ := x₀)
  apply hinj
  rw [D.compare k T ha, D.compare k T ha, he]

omit [DecidableLT X] in
include D in
/-- A two-dimensional base gives the same dimension bound on every lifted poset. -/
theorem empty_chain (h : HeightTwo X) (m : ℕ) : IsEmpty (Chain Y (m + 4)) := by
  have hd (s : Chain Y (m + 4)) := D.strictMono.comp s.vertex_strictMono
  refine ⟨fun s ↦ h _ _ _ _ (hd s (a := ⟨0, by omega⟩) (b := ⟨1, by omega⟩) ?_)
    (hd s (b := ⟨2, by omega⟩) ?_) (hd s (b := ⟨3, by omega⟩) ?_)⟩ <;> exact Nat.lt_succ_self _

include D in
theorem exact_succ_succ (ha : IsCocycle a) (hinj : Injective (boundary k a T.relator))
    (h : HeightTwo X) (m : ℕ) : (OrderHomologyR.orderChainComplex k Y).ExactAt (m + 2) := by
  cases m with
  | zero =>
    let K := OrderHomologyR.orderChainComplex k Y
    rw [HomologicalComplex.exactAt_iff' _ 3 2 1 (by simp) (by simp),
      ShortComplex.moduleCat_exact_iff_ker_sub_range]
    change LinearMap.ker (K.d 2 1).hom ≤ LinearMap.range (K.d 3 2).hom
    rw [show K.d 2 1 = _ from OrderHomologyR.orderChainComplex_d k Y 1, ModuleCat.hom_ofHom,
      LinearMap.ker_eq_bot.mpr (D.injective_two k T ha hinj)]
    exact bot_le
  | succ m =>
    have := D.empty_chain h m
    exact OrderHomologyR.exactAt_of_subsingleton k (m + 3)
      (inferInstanceAs (Subsingleton (ChainSpace k Y (m + 4))))

include D in
/-- Lifted independence kills all higher homology of a finite lifted poset. -/
theorem subsingleton_homology [TopologicalSpace Y] [Topology.IsUpperSet Y] [Finite Y]
    (ha : IsCocycle a) (hinj : Injective (boundary k a T.relator))
    (h : HeightTwo X) (m : ℕ) : Subsingleton (SingularHomology k Y (m + 2)) := by
  exact ModuleCat.isZero_iff_subsingleton.mp
    ((OrderHomologyR.homologyIsoSingularHomology k Y (m + 2)).isZero_iff.mp
      (D.exact_succ_succ k T ha hinj h m).isZero_homology)

end Coordinates

end

/-! ## Asphericity from an efficient presentation

For a connected finite poset of height at most two, any presentation of the
fundamental group with the right deficiency and independent lifted relators suffices
for asphericity. This works even if the isomorphism of fundamental groups does not
come from a prescribed comparison of complexes.
-/

section

open Function Set

open TopologyByExample.FinitePoset.EdgePath

universe u v w

variable {X : Type u} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {G : Type w} [Group G] {x₀ : X} (T : RootedTree x₀)
    (e : FundamentalGroup X x₀ ≃* G)

theorem edgeLoop_cocycle : IsCocycle (e ∘ edgeLoop T) := by
  intro x y z h h'
  simp only [comp_apply, ← map_mul, isCocycle_edgeLoop T x y z h h']

variable [DecidableLT X]

theorem edgeLoop_presents : Presents (e ∘ edgeLoop T) T.relator := by
  have he : (e ∘ edgeLoop T) =
      fun i ↦ ((fundamentalGroupMulEquiv T).symm.trans e) (PresentedGroup.of i) := by
    funext i
    exact congrArg e (fundamentalGroupMulEquiv_symm_gen T i).symm
  rw [he]
  exact presents_of_mulEquiv _ _

variable [Finite X] [T0Space X]

/-- If the edge presentation has injective boundary then every simply connected
covering of the height-two space is acyclic. -/
theorem acyclic_cover (h : HeightTwo X)
    (hinj : Injective (boundary ℤ (e ∘ edgeLoop T) T.relator))
    {E : Type v} [TopologicalSpace E] [SimplyConnectedSpace E] {p : E → X} (hp : IsCoveringMap p) :
    AcyclicSpace E where
  pathConnected := inferInstance
  vanish n hn := by
    match n with
    | 0 => omega
    | 1 => exact (simplyConnected_trivialFirstHomology (X := E)).out
    | m + 2 =>
      refine CompactVanishing.vanish ℤ (m + 1) fun C hc ↦ ⟨C, Subset.rfl, ?_⟩
      obtain ⟨b⟩ := (inferInstance : PathConnectedSpace E).nonempty
      have := Lift.t0Space hp
      have := (Lift.finite_of_isCompact hp hc).to_subtype
      let := specializationOrder C
      let := FiniteT0.isUpperSet_specializationOrder C
      let D := Lift.coordinates hp T b (continuous_subtypeVal (p := (· ∈ C)))
        Subtype.val_injective e
      exact D.subsingleton_homology ℤ T (edgeLoop_cocycle T e) hinj h m

/-- The criterion applied directly to the edge presentation. -/
theorem aspherical_of_edgeLoop [PathConnectedSpace X] (h : HeightTwo X)
    (hinj : Injective (boundary ℤ (e ∘ edgeLoop T) T.relator)) : AsphericalSpace X := by
  let U := FinitePoset.regularUniversalCoverOfFiniteT0 x₀
  have := U.simplyConnectedSpace
  have hp := U.isQuotientCoveringMap.isCoveringMap
  have := hurewiczAcyclic U.TotalSpace (acyclic_cover T e h hinj hp) inferInstance
  exact CWComplexes.isCoveringMap_aspherical_of_aspherical hp U.isQuotientCoveringMap.surjective

include e in
omit [DecidableLT X] in
/-- A path-connected finite poset of height at most two is aspherical if its
fundamental group has a presentation with independent lifted relators and with
one minus its deficiency equal to the Euler characteristic of the order complex. -/
theorem Presents.aspherical [PathConnectedSpace X]
    {I J : Type*} [Finite I] [Finite J] {a : I → G} {r : J → FreeGroup I}
    (ha : Presents a r) (hinj : Injective (boundary ℤ a r)) (h : HeightTwo X)
    (hc : Nat.card J + Nat.card (Edge X) =
      Nat.card (Triangle X) + (Nat.card X - 1) + Nat.card I) :
    AsphericalSpace X := by
  classical
  obtain ⟨S⟩ := nonempty_rootedTree x₀
  refine aspherical_of_edgeLoop S e h (ha.change (edgeLoop_presents S e) ?_ hinj)
  let := Fintype.ofFinite X
  rw [Nat.card_sum, Nat.card_eq_fintype_card (α := {v : X // v ≠ x₀}),
    Fintype.card_subtype_compl (fun v ↦ v = x₀), Fintype.card_subtype_eq,
    ← Nat.card_eq_fintype_card]
  exact hc

end

end TopologyByExample.PresentationHomology
