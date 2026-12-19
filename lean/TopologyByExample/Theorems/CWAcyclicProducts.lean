/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.SuspensionSphereGadgets
public import TopologyByExample.Spaces.CWComplexPlaneWitnesses

/-!
# Products with an acyclic factor: homology, fixed points and motions

* **Mayer–Vietoris in degree one.** If `X = U ∪ V` with `U`, `V` open, `H₁(U) = H₁(V) = 0` and
  `U ∩ V` path connected, then `H₁(X) = 0`. Applied to the two cones of a suspension, this gives
  `H₁(ΣX × B) = 0` whenever `H₁(B) = 0`.
* **Products with a space with one 4-cell attached to a 2-sphere.** If `Y` is obtained from a
  2-sphere by attaching a 4-cell and `B` is path connected with `H_n(B; R) = 0` for `n ≥ 1`, then
  `H_n(Y × B; R)` is `R` in degrees 0, 2, 4 and vanishes otherwise: the cover of `Y` by the
  punctured space and the open cell, multiplied by `B`, together with the splitting of the
  homology of a product with a sphere. With `H₁(B; ℤ) = 0` alone, `H₁(Y × B; ℤ) = 0`.
* **Products with the complex projective plane.** For `B` a rationally acyclic compact
  CW-complex the Lefschetz number of every self-map of `ℂP² × B` is `1 + d + d²` (the trace
  identity in degree four), so `ℂP² × B` has the fixed-point property.
* **A motion of the complex projective plane.** Shears of `ℂ³` give an isotopy from the identity
  moving any given point, so point stabilizers of `B × ℂP²` have finitely many orbits when `B`
  has finitely many isotopy representatives.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory Function
open scoped unitInterval

namespace TopologyByExample.AcyclicProducts

open CWComplexes CWManifolds SphereGadgets ComplexPlane

/-! ### Mayer–Vietoris in degree one -/

section MV

variable (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y]

/-- If `U ∩ V` is path connected, every class of `H₁` comes from the two pieces. -/
theorem mvOut_one_surjective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V) (hc : U ∪ V = univ)
    [PathConnectedSpace (U ∩ V : Set Y)] : Surjective (mayerVietorisOut R U V 1) := by
  intro z
  apply (mayerVietoris_exact_right R hu hv hc 0 z).mp
  have hz := (mayerVietoris_exact_left R hu hv hc 0
    (mayerVietorisBoundary R hu hv hc 0 z)).mpr ⟨z, rfl⟩
  have hf := congrArg Prod.fst hz
  rw [mayerVietorisIn_apply, Prod.fst_zero] at hf
  have ha := congrArg (singularHomologyZeroAug R U) hf
  simp only [singularHomologyZeroAug_naturality, map_zero] at ha
  apply (pathConnectedSingularHomologyZeroEquiv R).injective
  rw [pathConnectedSingularHomologyZeroEquiv_apply, map_zero, ha]

/-- **Mayer–Vietoris in degree one.** Two open pieces with vanishing first homology and path
connected intersection cover a space with vanishing first homology. -/
theorem h1_subsingleton_of_cover {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) [PathConnectedSpace (U ∩ V : Set Y)]
    [Subsingleton (SingularHomology R U 1)] [Subsingleton (SingularHomology R V 1)] :
    Subsingleton (SingularHomology R Y 1) :=
  (mvOut_one_surjective R hu hv hc).subsingleton

private theorem mv_surjective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) [PathConnectedSpace (U ∩ V : Set Y)] (n : ℕ)
    (hn : n ≠ 0 → Subsingleton (SingularHomology R (U ∩ V : Set Y) n)) :
    Surjective (mayerVietorisOut R U V (n + 1)) := by
  by_cases h : n = 0
  · subst n
    exact mvOut_one_surjective R hu hv hc
  · intro z
    apply (mayerVietoris_exact_right R hu hv hc n z).mp
    have := hn h
    exact Subsingleton.elim _ _

private theorem mv_boundary_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R U n)] [Subsingleton (SingularHomology R V n)]
    [Subsingleton (SingularHomology R U (n + 1))] [Subsingleton (SingularHomology R V (n + 1))] :
    Bijective (mayerVietorisBoundary R hu hv hc n) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, hx⟩ := (mayerVietoris_exact_right R hu hv hc n z).mp hz
    rw [Subsingleton.elim x 0, map_zero] at hx
    exact hx.symm
  · exact fun z ↦ (mayerVietoris_exact_left R hu hv hc n z).mp (Subsingleton.elim _ _)

private theorem mv_inclusion_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology R V n)] [Subsingleton (SingularHomology R (U ∩ V : Set Y) n)]
    (hs : Surjective (mayerVietorisOut R U V n)) :
    Bijective (singularHomologyMap R (mvInclUToX U) n) := by
  constructor
  · have hi : Injective (mayerVietorisOut R U V n) := by
      rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨x, hx⟩ := (mayerVietoris_exact_mid R hu hv hc n z).mp hz
      rw [Subsingleton.elim x 0, map_zero] at hx
      exact hx.symm
    intro x y hxy
    have h : mayerVietorisOut R U V n (x, 0) = mayerVietorisOut R U V n (y, 0) := by
      rw [mayerVietorisOut_apply, mayerVietorisOut_apply, hxy]
    exact congrArg Prod.fst (hi h)
  · intro z
    obtain ⟨⟨x, y⟩, hxy⟩ := hs z
    rw [mayerVietorisOut_apply, Subsingleton.elim y 0, map_zero, add_zero] at hxy
    exact ⟨x, hxy⟩

end MV

/-! ### Product covers -/

section Cover

variable {A B : Type} [TopologicalSpace A] [TopologicalSpace B]

/-- The intersection of two product sets with `univ` in the second factor. -/
def interProdHomeomorph (S T : Set A) :
    ((S ×ˢ (univ : Set B)) ∩ (T ×ˢ univ) : Set (A × B)) ≃ₜ (S ∩ T : Set A) × B where
  toFun x := (⟨x.val.1, x.property.1.1, x.property.2.1⟩, x.val.2)
  invFun p := ⟨(p.1.val, p.2), ⟨p.1.property.1, trivial⟩, ⟨p.1.property.2, trivial⟩⟩
  left_inv := fun ⟨⟨_, _⟩, ⟨_, _⟩, ⟨_, _⟩⟩ ↦ rfl
  right_inv := fun ⟨⟨_, _, _⟩, _⟩ ↦ rfl
  continuous_toFun :=
    (Continuous.subtype_mk (continuous_fst.comp continuous_subtypeVal) _).prodMk
      (continuous_snd.comp continuous_subtypeVal)
  continuous_invFun := Continuous.subtype_mk
    ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd) _

omit [TopologicalSpace A] [TopologicalSpace B] in
theorem prod_univ_cover {S T : Set A} (h : S ∪ T = univ) :
    S ×ˢ (univ : Set B) ∪ T ×ˢ univ = univ := by
  rw [← union_prod, h, univ_prod_univ]

end Cover

/-! ### Suspensions -/

section Suspension

variable (R : Type) [CommRing R] (X B : Type) [TopologicalSpace X] [TopologicalSpace B]
  [CompactSpace X] [T2Space X] [Nonempty X] [PathConnectedSpace X] [PathConnectedSpace B]

/-- `H₁(ΣX × B) = 0` when `H₁(B) = 0` and `X` is path connected: the two cones times `B` are
homotopy equivalent to `B`, and they meet in `X × (0, 1) × B`. -/
theorem suspension_prod_h1 [Subsingleton (SingularHomology R B 1)] :
    Subsingleton (SingularHomology R (CWSuspension X × B) 1) := by
  let U : Set (CWSuspension X × B) := CWSuspension.away 1 ×ˢ univ
  let V : Set (CWSuspension X × B) := CWSuspension.away 0 ×ˢ univ
  have hu : IsOpen U := (CWSuspension.open_away 1).prod isOpen_univ
  have hv : IsOpen V := (CWSuspension.open_away 0).prod isOpen_univ
  have hc : U ∪ V = univ := prod_univ_cover CWSuspension.cover
  have := CWSuspension.lower_contractible (X := X)
  have := CWSuspension.upper_contractible (X := X)
  have eU : ContinuousMap.HomotopyEquiv U B :=
    (prodSetUnivHomeomorph (B := B) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ B)
  have eV : ContinuousMap.HomotopyEquiv V B :=
    (prodSetUnivHomeomorph (B := B) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ B)
  have : Subsingleton (SingularHomology R U 1) :=
    (homotopyEquivSingularHomologyEquiv R eU 1).toEquiv.subsingleton
  have : Subsingleton (SingularHomology R V 1) :=
    (homotopyEquivSingularHomologyEquiv R eV 1).toEquiv.subsingleton
  have : PathConnectedSpace (Ioo (0 : ℝ) 1) :=
    isPathConnected_iff_pathConnectedSpace.mp
      ((convex_Ioo (0 : ℝ) 1).isPathConnected (nonempty_Ioo.mpr zero_lt_one))
  have : PathConnectedSpace
      (CWSuspension.away (X := X) 1 ∩ CWSuspension.away 0 : Set (CWSuspension X)) :=
    CWSuspension.middle.symm.pathConnectedSpace
  have : PathConnectedSpace (U ∩ V : Set (CWSuspension X × B)) :=
    (interProdHomeomorph _ _).symm.pathConnectedSpace
  exact h1_subsingleton_of_cover R hu hv hc

end Suspension

/-! ### Products of a sphere with an acyclic space -/

section SphereAcyclic

variable (R : Type) [CommRing R] (B : Type) [TopologicalSpace B]

theorem extra_subsingleton (hB : ∀ n, n ≠ 0 → Subsingleton (SingularHomology R B n)) :
    ∀ k n, n ≠ k → Subsingleton (SphereProd.Extra R B k n)
  | 0, n, h => hB n h
  | _ + 1, 0, _ => inferInstanceAs (Subsingleton PUnit.{1})
  | k + 1, n + 1, h => extra_subsingleton hB k n (by omega)

/-- The top summand of the splitting is the homology of `B` in degree zero. -/
def extraSelfEquiv [PathConnectedSpace B] : ∀ k : ℕ, SphereProd.Extra R B k k ≃ₗ[R] R
  | 0 => pathConnectedSingularHomologyZeroEquiv R
  | k + 1 => extraSelfEquiv k

variable [PathConnectedSpace B] (hB : ∀ n, n ≠ 0 → Subsingleton (SingularHomology R B n))
include hB

/-- `Sᵏ × B` has the homology of `Sᵏ` when `B` is acyclic. -/
theorem sphere_prod_vanish (k n : ℕ) (h0 : n ≠ 0) (hk : n ≠ k) :
    Subsingleton (SingularHomology R (EuclSphere k × B) n) := by
  obtain ⟨e, -⟩ := SphereProd.splitting R B k n
  have := hB n h0
  have := extra_subsingleton R B hB k n hk
  exact e.symm.toEquiv.subsingleton

/-- The top homology of `Sᵏ × B`, for `B` acyclic. -/
theorem sphere_prod_top (k : ℕ) (hk : k ≠ 0) :
    Nonempty (SingularHomology R (EuclSphere k × B) k ≃ₗ[R] R) := by
  obtain ⟨e, -⟩ := SphereProd.splitting R B k k
  have := hB k hk
  let p : (SingularHomology R B k × SphereProd.Extra R B k k) →ₗ[R] SphereProd.Extra R B k k :=
    LinearMap.snd R _ _
  have hp : Bijective p :=
    ⟨fun x y h ↦ Prod.ext (Subsingleton.elim _ _) h, fun y ↦ ⟨(0, y), rfl⟩⟩
  exact ⟨(e.symm.trans (LinearEquiv.ofBijective p hp)).trans (extraSelfEquiv R B k)⟩

end SphereAcyclic

/-! ### A 4-cell attached to a 2-sphere, times an acyclic space -/

section Attach

variable (R : Type) [CommRing R] {Y : Type} [TopologicalSpace Y] [T2Space Y] {A : Set Y}
  (B : Type) [TopologicalSpace B] [PathConnectedSpace B]

omit [PathConnectedSpace B] in
/-- The homotopy equivalences of the three pieces of the product cover. -/
private theorem pieces (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2) :
    Nonempty (ContinuousMap.HomotopyEquiv (({a.center}ᶜ : Set Y) ×ˢ (univ : Set B) : Set (Y × B))
      (EuclSphere 2 × B)) ∧
    Nonempty (ContinuousMap.HomotopyEquiv ((Aᶜ : Set Y) ×ˢ (univ : Set B) : Set (Y × B)) B) ∧
    Nonempty (ContinuousMap.HomotopyEquiv
      ((({a.center}ᶜ : Set Y) ×ˢ (univ : Set B)) ∩ ((Aᶜ : Set Y) ×ˢ univ) : Set (Y × B))
      (EuclSphere 3 × B)) := by
  have : ContractibleSpace (Aᶜ : Set Y) := a.openCell_contractible
  refine ⟨⟨(prodSetUnivHomeomorph (B := B) _).toHomotopyEquiv.trans
      (homotopyEquivProdRight (a.puncturedHomotopyEquiv.trans e.toHomotopyEquiv))⟩,
    ⟨(prodSetUnivHomeomorph (B := B) _).toHomotopyEquiv.trans
      (prodContractibleSndHomotopyEquiv _ B)⟩,
    ⟨(interProdHomeomorph _ _).toHomotopyEquiv.trans (homotopyEquivProdRight
      (a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
        ((puncturedBallHomotopyEquivSphere 3).trans
          (piSphereHomeomorphEuclSphere 3).toHomotopyEquiv)))⟩⟩

/-- `H₁(Y × B; R) = 0` when `H₁(B; R) = 0`, for `Y` a 2-sphere with a 4-cell attached. -/
theorem attach_prod_h1 (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2)
    (hB : Subsingleton (SingularHomology R B 1))
    (hS : Subsingleton (SingularHomology R (EuclSphere 2 × B) 1)) :
    Subsingleton (SingularHomology R (Y × B) 1) := by
  obtain ⟨⟨eu⟩, ⟨ev⟩, ⟨ei⟩⟩ := pieces B a e
  let U : Set (Y × B) := ({a.center}ᶜ : Set Y) ×ˢ univ
  let V : Set (Y × B) := (Aᶜ : Set Y) ×ˢ univ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.prod isOpen_univ
  have hv : IsOpen V := a.isClosed_A.isOpen_compl.prod isOpen_univ
  have hc : U ∪ V = univ := by
    refine prod_univ_cover (eq_univ_of_forall fun x ↦ ?_)
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  have := euclSphere_pathConnected 2
  have : PathConnectedSpace (U ∩ V : Set (Y × B)) := pathConnectedSpace_of_homotopyEquiv ei
  have : Subsingleton (SingularHomology R U 1) :=
    (homotopyEquivSingularHomologyEquiv R eu 1).toEquiv.subsingleton
  have : Subsingleton (SingularHomology R V 1) :=
    (homotopyEquivSingularHomologyEquiv R ev 1).toEquiv.subsingleton
  exact h1_subsingleton_of_cover R hu hv hc

/-- **Homology of `Y × B`** for `Y` a 2-sphere with a 4-cell attached and `B` acyclic. -/
theorem attach_prod_coefficients (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2)
    (hB : ∀ n, n ≠ 0 → Subsingleton (SingularHomology R B n)) :
    Nonempty (SingularHomology R (Y × B) 2 ≃ₗ[R] R) ∧
      Nonempty (SingularHomology R (Y × B) 4 ≃ₗ[R] R) ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology R (Y × B) n) := by
  obtain ⟨⟨eu⟩, ⟨ev⟩, ⟨ei⟩⟩ := pieces B a e
  let U : Set (Y × B) := ({a.center}ᶜ : Set Y) ×ˢ univ
  let V : Set (Y × B) := (Aᶜ : Set Y) ×ˢ univ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl.prod isOpen_univ
  have hv : IsOpen V := a.isClosed_A.isOpen_compl.prod isOpen_univ
  have hc : U ∪ V = univ := by
    refine prod_univ_cover (eq_univ_of_forall fun x ↦ ?_)
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  have := euclSphere_pathConnected 2
  have : PathConnectedSpace (U ∩ V : Set (Y × B)) := pathConnectedSpace_of_homotopyEquiv ei
  have hzU (n : ℕ) (h0 : n ≠ 0) (h2 : n ≠ 2) : Subsingleton (SingularHomology R U n) := by
    have := sphere_prod_vanish R B hB 2 n h0 h2
    exact (homotopyEquivSingularHomologyEquiv R eu n).toEquiv.subsingleton
  have hzV (n : ℕ) : Subsingleton (SingularHomology R V (n + 1)) := by
    have := hB (n + 1) (Nat.succ_ne_zero n)
    exact (homotopyEquivSingularHomologyEquiv R ev (n + 1)).toEquiv.subsingleton
  have hzI (n : ℕ) (h0 : n ≠ 0) (h3 : n ≠ 3) :
      Subsingleton (SingularHomology R (U ∩ V : Set (Y × B)) n) := by
    have := sphere_prod_vanish R B hB 3 n h0 h3
    exact (homotopyEquivSingularHomologyEquiv R ei n).toEquiv.subsingleton
  have hs (n : ℕ) (h3 : n ≠ 3) : Surjective (mayerVietorisOut R U V (n + 1)) :=
    mv_surjective R hu hv hc n fun h0 ↦ hzI n h0 h3
  refine ⟨?_, ?_, ?_⟩
  · have := hzI 2 (by decide) (by decide)
    have := hzV 1
    have hb := mv_inclusion_bijective R hu hv hc 2 (hs 1 (by decide))
    obtain ⟨f⟩ := sphere_prod_top R B hB 2 (by decide)
    exact ⟨(LinearEquiv.ofBijective (singularHomologyMap R (mvInclUToX U) 2).hom hb).symm.trans
      ((homotopyEquivSingularHomologyEquiv R eu 2).trans f)⟩
  · have := hzU 3 (by decide) (by decide)
    have := hzU 4 (by decide) (by decide)
    have := hzV 2
    have := hzV 3
    obtain ⟨f⟩ := sphere_prod_top R B hB 3 (by decide)
    exact ⟨((LinearEquiv.ofBijective _ (mv_boundary_bijective R hu hv hc 3)).trans
      (homotopyEquivSingularHomologyEquiv R ei 3)).trans f⟩
  · rintro (_ | n) h0 h2 h4
    · exact (h0 rfl).elim
    have := hzU (n + 1) h0 h2
    have := hzV n
    exact (hs n (by omega)).subsingleton

end Attach

/-! ### Products with the complex projective plane -/

section Plane

attribute [local instance] plane_t2 plane_compact plane_path plane_cw

variable (B : Type) [TopologicalSpace B] [PathConnectedSpace B]

/-- The homology of `ℂP² × B` for `B` acyclic over `R`. -/
theorem plane_prod_coefficients (R : Type) [CommRing R]
    (hB : ∀ n, n ≠ 0 → Subsingleton (SingularHomology R B n)) :
    Nonempty (SingularHomology R (Plane × B) 2 ≃ₗ[R] R) ∧
      Nonempty (SingularHomology R (Plane × B) 4 ≃ₗ[R] R) ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology R (Plane × B) n) := by
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  exact attach_prod_coefficients R B a g hB

/-- `H₁(ℂP² × B) = 0` when `H₁(B) = 0`. -/
theorem plane_prod_trivialFirst [TrivialFirstHomologySpace B] :
    TrivialFirstHomologySpace (Plane × B) := by
  obtain ⟨e⟩ := line_sphere
  let g := lineEquiv.symm.trans e
  obtain ⟨a⟩ := plane_attach plane_t2 g
  have := trivialFirstHomology_sphere_prod B 0
  exact ⟨attach_prod_h1 ℤ B a g TrivialFirstHomologySpace.out TrivialFirstHomologySpace.out⟩

/-- `ℂP² × B` has torsion-free homology when `B` is acyclic. -/
theorem plane_prod_torsionFree [AcyclicSpace B] : TorsionFreeHomologySpace (Plane × B) := by
  obtain ⟨⟨f₂⟩, ⟨f₄⟩, hz⟩ := plane_prod_coefficients B ℤ fun n h ↦
    AcyclicSpace.vanish n (Nat.pos_of_ne_zero h)
  refine ⟨fun n x k hk hx ↦ ?_⟩
  by_cases h0 : n = 0
  · subst n
    exact singularHomology_zero_torsionFree x k hk hx
  by_cases hn : n = 2 ∨ n = 4
  · have hf : Nonempty (SingularHomology ℤ (Plane × B) n ≃ₗ[ℤ] ℤ) := by
      rcases hn with rfl | rfl
      · exact ⟨f₂⟩
      · exact ⟨f₄⟩
    obtain ⟨f⟩ := hf
    have he : k • f x = 0 := by rw [← map_nsmul, hx, map_zero]
    rw [nsmul_eq_mul] at he
    apply f.injective
    rw [map_zero]
    exact (mul_eq_zero.mp he).resolve_left (Nat.cast_ne_zero.mpr hk)
  · have := hz n h0 (fun h ↦ hn (.inl h)) (fun h ↦ hn (.inr h))
    exact Subsingleton.elim _ _

private theorem trace_zero_degree {X : Type} [TopologicalSpace X] [PathConnectedSpace X]
    (f : C(X, X)) : tr f 0 = 1 := by
  let e := pathConnectedSingularHomologyZeroEquiv (X := X) ℚ
  have : Module.Finite ℚ (SingularHomology ℚ X 0) := Module.Finite.equiv e.symm
  have h₀ : (singularHomologyMap ℚ f 0).hom = LinearMap.id :=
    LinearMap.ext fun x ↦ e.injective (singularHomologyZeroAug_naturality ℚ f x)
  rw [tr, h₀, LinearMap.trace_id, e.finrank_eq, Module.finrank_self, Nat.cast_one]

private theorem trace_vanish {X : Type} [TopologicalSpace X] (f : C(X, X)) (n : ℕ)
    (h : Subsingleton (SingularHomology ℚ X n)) : tr f n = 0 := by
  have hz : (singularHomologyMap ℚ f n).hom = 0 := LinearMap.ext fun _ ↦ Subsingleton.elim _ _
  rw [tr, hz, map_zero]

variable [RationallyAcyclicSpace B]

/-- The Lefschetz number of a self-map of `ℂP² × B`, for `B` rationally acyclic. -/
theorem plane_prod_number (f : C(Plane × B, Plane × B)) :
    Lefschetz.number f = 1 + tr f 2 + (tr f 2) ^ 2 := by
  obtain ⟨⟨f₂⟩, ⟨f₄⟩, hv⟩ := plane_prod_coefficients B ℚ fun n h ↦
    RationallyAcyclicSpace.vanish n (Nat.pos_of_ne_zero h)
  have h₂ : Module.finrank ℚ (SingularHomology ℚ (Plane × B) 2) = 1 :=
    f₂.finrank_eq.trans (Module.finrank_self ℚ)
  have h₄ : Module.finrank ℚ (SingularHomology ℚ (Plane × B) 4) = 1 :=
    f₄.finrank_eq.trans (Module.finrank_self ℚ)
  obtain ⟨e⟩ := line_sphere
  have := euclSphere_pathConnected 1
  have := pathConnectedSpace_of_homotopyEquiv e.toHomotopyEquiv
  have := singularHomology_euclSphere_subsingleton ℚ 2 (by decide) 1 (by decide) (by decide)
  have h₁ : Subsingleton (SingularHomology ℚ Line 1) :=
    (homotopyEquivSingularHomologyEquiv ℚ e.toHomotopyEquiv 1).toEquiv.subsingleton
  obtain ⟨μ, o, hl, hr⟩ := polynomial
  let b₀ : B := Classical.arbitrary B
  let i : C(Line, Plane × B) := ⟨fun x ↦ (incl x, b₀), by fun_prop⟩
  let μ' : C(Line × Line, Plane × B) := ⟨fun p ↦ (μ p, b₀), by fun_prop⟩
  have hfi : (ContinuousMap.fst : C(Plane × B, Plane)).comp i = incl := rfl
  have hci (x : SingularHomology ℚ Line 2) : singularHomologyMap ℚ incl 2 x =
      singularHomologyMap ℚ ContinuousMap.fst 2 (singularHomologyMap ℚ i 2 x) := by
    rw [← hfi, singularHomologyMap_comp]
    rfl
  have hinj : Injective (singularHomologyMap ℚ i 2) := by
    intro x y hxy
    apply (plane_homology.1).1
    rw [hci, hci, hxy]
  have hL : Module.finrank ℚ (SingularHomology ℚ Line 2) = 1 :=
    ((Homeomorph.singularHomologyEquiv ℚ e 2).trans
      (singularHomologyEuclSphereTopEquiv ℚ 2 (by decide))).finrank_eq.trans
      (Module.finrank_self ℚ)
  have : Module.Finite ℚ (SingularHomology ℚ Line 2) :=
    Module.finite_of_finrank_pos (by omega)
  have : Module.Finite ℚ (SingularHomology ℚ (Plane × B) 2) :=
    Module.finite_of_finrank_pos (by omega)
  have hi : Surjective (singularHomologyMap ℚ i 2) :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank (hL.trans h₂.symm)).mp hinj
  have hs := trace_square h₁ h₂ h₄ i hi μ' o (fun x ↦ by simp [μ', i, hl x])
    (fun x ↦ by simp [μ', i, hr x]) f
  rw [Lefschetz.number_eq_sum f 4 (fun n hn ↦ hv n (by omega) (by omega) (by omega))]
  change (∑ n ∈ Finset.range (4 + 1), (-1 : ℚ) ^ n * tr f n) = _
  rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ,
    Finset.sum_range_succ, Finset.sum_range_one, trace_zero_degree,
    trace_vanish f 1 (hv 1 (by decide) (by decide) (by decide)),
    trace_vanish f 3 (hv 3 (by decide) (by decide) (by decide)), hs]
  ring

/-- **`ℂP² × B` has the fixed-point property** for `B` a rationally acyclic compact CW-complex:
its Lefschetz numbers `1 + d + d²` never vanish. -/
theorem plane_prod_fixedPoint [CompactSpace B] [CWComplexSpace B] :
    FixedPointProperty (Plane × B) := by
  have : CWComplexSpace (Plane × B) := prod_cwComplex_of_locallyCompact_left
  refine ⟨fun f hf ↦ Lefschetz.lefschetz ⟨f, hf⟩ ?_⟩
  rw [plane_prod_number]
  exact ne_of_gt (by nlinarith [sq_nonneg (2 * tr (X := Plane × B) ⟨f, hf⟩ 2 + 1)])

end Plane

/-! ### A motion of the complex projective plane -/

section Motion

/-- An isotopy, starting at a homeomorphism fixing `x`, that moves `x`. -/
def IsMotion {X : Type*} [TopologicalSpace X] (x : X) (g : I → X ≃ₜ X) : Prop :=
  Continuous (fun z : I × X ↦ g z.1 z.2) ∧ g 0 x = x ∧ g 1 x ≠ x

theorem IsMotion.prod_right {A X : Type*} [TopologicalSpace A] [TopologicalSpace X] {x : X}
    {g : I → X ≃ₜ X} (h : IsMotion x g) (a : A) :
    IsMotion (a, x) (fun t ↦ (Homeomorph.refl A).prodCongr (g t)) := by
  refine ⟨?_, ?_, ?_⟩
  · have : Continuous fun z : I × (A × X) ↦ g z.1 z.2.2 :=
      h.1.comp (continuous_fst.prodMk (continuous_snd.comp continuous_snd))
    exact (continuous_fst.comp continuous_snd).prodMk this
  · simp [h.2.1]
  · simp [h.2.2]

/-- The shear `(v₀, v₁, v₂) ↦ (v₀, v₁ + t v₀, v₂)`. -/
def shear (t : ℂ) : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ) where
  toFun v := ![v 0, v 1 + t * v 0, v 2]
  invFun v := ![v 0, v 1 - t * v 0, v 2]
  map_add' v w := by ext i; fin_cases i <;> simp; ring
  map_smul' a v := by ext i; fin_cases i <;> simp; ring
  left_inv v := by ext i; fin_cases i <;> simp
  right_inv v := by ext i; fin_cases i <;> simp

theorem shear_apply (t : ℂ) (v : Fin 3 → ℂ) : shear t v = ![v 0, v 1 + t * v 0, v 2] := rfl

theorem continuous_smul_plane (f : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ)) :
    Continuous (fun x : Plane ↦ f • x) :=
  Projectivization.continuous_map (f := f.toLinearMap) f.injective
    f.toLinearMap.continuous_of_finiteDimensional

/-- The projective transformation induced by a linear automorphism. -/
def planeHomeo (f : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ)) : Plane ≃ₜ Plane :=
  ⟨MulAction.toPerm f, continuous_smul_plane f, continuous_smul_plane f⁻¹⟩

theorem planeHomeo_apply (f : (Fin 3 → ℂ) ≃ₗ[ℂ] (Fin 3 → ℂ)) (x : Plane) :
    planeHomeo f x = f • x := rfl

theorem continuous_shear : Continuous fun z : I × Plane ↦ planeHomeo (shear (z.1 : ℝ)) z.2 := by
  refine Projectivization.isQuotientMap_mk'.continuous_lift_prod_right ?_
  have hc : Continuous fun p : I × {v : Fin 3 → ℂ // v ≠ 0} ↦ shear ((p.1 : ℝ) : ℂ) p.2.val := by
    have hv : Continuous fun p : I × {v : Fin 3 → ℂ // v ≠ 0} ↦ (p.2.val : Fin 3 → ℂ) :=
      continuous_subtypeVal.comp continuous_snd
    have ht : Continuous fun p : I × {v : Fin 3 → ℂ // v ≠ 0} ↦ ((p.1 : ℝ) : ℂ) :=
      Complex.continuous_ofReal.comp (continuous_subtypeVal.comp continuous_fst)
    have hc (j : Fin 3) : Continuous fun p : I × {v : Fin 3 → ℂ // v ≠ 0} ↦ p.2.val j :=
      (continuous_apply j).comp hv
    simp only [shear_apply]
    apply continuous_pi
    intro j
    fin_cases j
    · exact hc 0
    · exact (hc 1).add (ht.mul (hc 0))
    · exact hc 2
  have h := Projectivization.continuous_mk (K := ℂ) hc
    (fun p ↦ (shear _).map_ne_zero_iff.mpr p.2.property)
  refine h.congr fun p ↦ ?_
  change _ = shear _ • Projectivization.mk' ℂ p.2
  rw [Projectivization.mk'_eq_mk, Projectivization.smul_mk]
  rfl

theorem shear_zero (x : Plane) : planeHomeo (shear ((0 : I) : ℝ)) x = x := by
  induction x using Projectivization.ind with
  | h v hv =>
    rw [planeHomeo_apply, Projectivization.smul_mk]
    congr 1
    change shear _ v = v
    ext i
    fin_cases i <;> simp [shear_apply]

/-- The base point `[1 : 0 : 0]`. -/
def basePoint : Plane := Projectivization.mk ℂ (Pi.single 0 1) (by simp)

theorem shear_one : planeHomeo (shear ((1 : I) : ℝ)) basePoint ≠ basePoint := by
  rw [basePoint, planeHomeo_apply, Projectivization.smul_mk, Ne, Projectivization.mk_eq_mk_iff]
  rintro ⟨a, ha⟩
  have h := congrFun ha 1
  simp [shear_apply] at h

/-- Every point of the complex projective plane is moved by an isotopy of the plane. -/
theorem exists_isMotion_plane (s : Plane) : ∃ g : I → Plane ≃ₜ Plane, IsMotion s g := by
  obtain ⟨h, hh⟩ := plane_homogeneous.out basePoint s
  refine ⟨fun t ↦ (h.symm.trans (planeHomeo (shear (t : ℝ)))).trans h, ?_, ?_, ?_⟩
  · have : Continuous fun z : I × Plane ↦ planeHomeo (shear (z.1 : ℝ)) (h.symm z.2) :=
      continuous_shear.comp (continuous_fst.prodMk (h.symm.continuous.comp continuous_snd))
    exact h.continuous.comp this
  · simp only [Homeomorph.trans_apply, ← hh, Homeomorph.symm_apply_apply, shear_zero]
  · simp only [Homeomorph.trans_apply, ← hh, Homeomorph.symm_apply_apply]
    exact fun he ↦ shear_one (h.injective he)

end Motion

/-! ### Stabilizers of products, with a motion of the second factor -/

section Stabilizer

variable {B M : Type} [TopologicalSpace B] [TopologicalSpace M] [CompactSpace B] [T2Space B]
  [CompactSpace M] [T2Space M]

/-- **Stabilizers of products.** Finitely many isotopy representatives of `B`, finitely many
stabilizer orbits of `s₁` in `M` and an isotopy of `M` moving `s₁` give finitely many stabilizer
orbits of `(b₁, s₁)`. -/
theorem finiteStabilizerOrbits_prod_of_motion (hB : HasFiniteIsotopyReps B) {s₁ : M}
    (hM : FiniteStabilizerOrbits s₁) {g : I → M ≃ₜ M} (hg : IsMotion s₁ g) (b₁ : B) :
    FiniteStabilizerOrbits (b₁, s₁) := by
  obtain ⟨R, hR, hRx⟩ := hB
  obtain ⟨S, hS, hSx⟩ := hM
  have stepA : ∀ b s, s ≠ s₁ → ∃ a ∈ R ×ˢ S, ∃ f : B × M ≃ₜ B × M,
      f (b₁, s₁) = (b₁, s₁) ∧ f a = (b, s) := by
    intro b s hs
    obtain ⟨a₂, ha₂, φ, hφ₁, hφa⟩ := hSx s
    obtain ⟨r, hr, H, hHc, hH₀, hH₁⟩ := hRx b
    obtain ⟨l, hl₀, hl₁⟩ := exists_unit_fun (Ne.symm hs)
    have hc : Continuous fun q : B × M ↦ H (l q.2) q.1 :=
      hHc.comp ((l.continuous.comp continuous_snd).prodMk continuous_fst)
    refine ⟨(r, a₂), ⟨hr, ha₂⟩,
      ((Homeomorph.refl B).prodCongr φ).trans (fiberHomeo (fun s ↦ H (l s)) hc), ?_, ?_⟩
    · simp only [Homeomorph.trans_apply, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
        Prod.map, hφ₁, fiberHomeo_apply, hl₀, hH₀, id]
    · simp only [Homeomorph.trans_apply, Homeomorph.coe_prodCongr, Homeomorph.refl_apply,
        Prod.map, hφa, fiberHomeo_apply, hl₁, hH₁, id]
  let g' : I → M ≃ₜ M := fun t ↦ (g t).trans (g 0).symm
  have hg'c : Continuous fun q : I × M ↦ g' q.1 q.2 :=
    (g 0).symm.continuous.comp hg.1
  have hg'₀ (s : M) : g' 0 s = s := by simp [g']
  let s₂ := (g' 1).symm s₁
  have hs₂ : s₂ ≠ s₁ := by
    intro h
    have h₁ : g' 1 s₂ = s₁ := by simp [s₂]
    rw [h] at h₁
    have h₂ : g 1 s₁ = g 0 s₁ := by
      simp only [g', Homeomorph.trans_apply] at h₁
      exact (Homeomorph.symm_apply_eq _).mp h₁
    rw [hg.2.1] at h₂
    exact hg.2.2 h₂
  refine ⟨R ×ˢ S ∪ {(b₁, s₁)}, (hR.prod hS).union (finite_singleton _), ?_⟩
  rintro ⟨b, s⟩
  by_cases hs : s = s₁
  · subst hs
    by_cases hb : b = b₁
    · subst hb
      exact ⟨(b, s), Or.inr rfl, Homeomorph.refl _, rfl, rfl⟩
    obtain ⟨a, ha, f, hf₁, hfa⟩ := stepA b s₂ hs₂
    obtain ⟨m, hm₀, hm₁⟩ := exists_unit_fun (Ne.symm hb)
    have hc : Continuous fun q : B × M ↦ g' (m q.1) q.2 :=
      hg'c.comp ((m.continuous.comp continuous_fst).prodMk continuous_snd)
    refine ⟨a, Or.inl ha, f.trans (fiberHomeo' (fun b ↦ g' (m b)) hc), ?_, ?_⟩
    · simp only [Homeomorph.trans_apply, hf₁, fiberHomeo'_apply, hm₀, hg'₀]
    · simp only [Homeomorph.trans_apply, hfa, fiberHomeo'_apply, hm₁, s₂,
        Homeomorph.apply_symm_apply]
  · obtain ⟨a, ha, f, hf₁, hfa⟩ := stepA b s hs
    exact ⟨a, Or.inl ha, f, hf₁, hfa⟩

end Stabilizer

end TopologyByExample.AcyclicProducts
