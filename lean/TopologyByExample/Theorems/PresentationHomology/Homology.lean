/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Homology.ShortComplex.ModuleCat
public import Mathlib.CategoryTheory.Abelian.Projective.Resolution
public import Mathlib.LinearAlgebra.Dimension.Localization
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.RepresentationTheory.Coinvariants
public import Mathlib.RepresentationTheory.Homological.GroupHomology.Basic
public import Mathlib.RepresentationTheory.Rep.Iso
public import TopologyByExample.Theorems.PresentationHomology.Derivative

/-!
# First and second group homology from a presentation

We construct a projective resolution which is free through dimension two.
After coinvariants the first two differentials are zero and the matrix of
algebraic letter multiplicities, respectively. Over every commutative ring
the cokernel of this matrix computes first group homology, and its kernel
surjects onto second group homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology

/-! ## A projective resolution from a group presentation

In dimensions zero through two use the chains on vertices, edges and lifted faces.
Above these use projective covers of the successive kernels.
-/

section

open CategoryTheory CategoryTheory.Limits MonoidAlgebra

namespace Resolution

section Completion

variable {C : Type*} [Category C] [Abelian C] [EnoughProjectives C]
  {X Y Z A : C} (f : X ⟶ Y) (g : Y ⟶ Z) (z : f ≫ g = 0)

set_option backward.isDefEq.respectTransparency false in
/-- Extend the start of a resolution beyond degree two. -/
def extend : ChainComplex C ℕ :=
  ChainComplex.mk Z Y X g f z (fun S ↦ ⟨_, Projective.d S.f, by simp⟩)

theorem exact_succ (h : (ShortComplex.mk f g z).Exact) (n : ℕ) :
    (extend f g z).ExactAt (n + 1) := by
  rw [HomologicalComplex.exactAt_iff' _ (n + 1 + 1) (n + 1) n (by simp) (by simp)]
  simp only [HomologicalComplex.sc', HomologicalComplex.shortComplexFunctor', extend,
    ChainComplex.mk, ChainComplex.of_d]
  match n with
  | 0 => exact h
  | 1 => apply exact_d_f
  | n + 2 => apply exact_d_f

theorem projective [Projective X] [Projective Y] [Projective Z] (n : ℕ) :
    Projective ((extend f g z).X n) := by
  obtain (_ | _ | _ | _ | n) := n
  · exact ‹Projective Z›
  · exact ‹Projective Y›
  · exact ‹Projective X›
  · apply Projective.projective_over
  · apply Projective.projective_over

variable [Projective X] [Projective Y] [Projective Z]

set_option backward.isDefEq.respectTransparency false in
/-- A projective resolution retaining the given first three projective objects. -/
def complete (h : (ShortComplex.mk f g z).Exact) (a : Z ⟶ A) (za : g ≫ a = 0)
    (ha : (ShortComplex.mk g a za).Exact) [Epi a] : ProjectiveResolution A where
  complex := extend f g z
  projective := projective f g z
  π := (ChainComplex.toSingle₀Equiv _ _).symm ⟨a, by simp [extend, za]⟩
  quasiIso := ⟨fun n ↦ by
    cases n with
    | zero =>
      rw [ChainComplex.quasiIsoAt₀_iff, ShortComplex.quasiIso_iff_of_zeros']
      · dsimp
        refine (ShortComplex.exact_and_epi_g_iff_of_iso ?_).2 ⟨ha, inferInstance⟩
        exact ShortComplex.isoMk (Iso.refl _) (Iso.refl _) (Iso.refl _)
          (by simp [extend]) (by simp)
      all_goals rfl
    | succ n =>
      rw [quasiIsoAt_iff_exactAt' _ _ (ChainComplex.exactAt_succ_single_obj _ _)]
      exact exact_succ f g z h n⟩

end Completion

variable {I J G : Type} [Group G] (k : Type) [CommRing k] (a : I → G) (r : J → FreeGroup I)

theorem free_action (g : G) (v : I →₀ k[G]) :
    Representation.free k G I g v = of k G g • v := by
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, smul_zero]
  | add _ _ hv hw => rw [map_add, hv, hw, smul_add]
  | single i x =>
    induction x using MonoidAlgebra.induction_linear with
    | zero => simp
    | add _ _ hx hy => rw [Finsupp.single_add, map_add, smul_add, hx, hy]
    | single h c =>
      rw [Representation.free_single_single, Finsupp.smul_single, smul_eq_mul, of_apply,
        single_mul_single, one_mul]

theorem regular_action (g : G) (x : k[G]) :
    Representation.leftRegular k G g x = of k G g * x := by
  induction x using MonoidAlgebra.induction_linear with
  | zero => rw [map_zero, mul_zero]
  | add _ _ hx hy => rw [map_add, mul_add, hx, hy]
  | single h c =>
    rw [Representation.ofMulAction_single, of_apply, single_mul_single, one_mul, smul_eq_mul]

/-- Equivariant differential on lifted faces. -/
def d₂ : Rep.free k G J ⟶ Rep.free k G I :=
  Rep.ofHom ⟨(boundary k a r).restrictScalars k, fun g ↦ by
    apply LinearMap.ext
    intro v
    change boundary k a r (Representation.free k G J g v) =
      Representation.free k G I g (boundary k a r v)
    rw [free_action, map_smul, free_action]⟩

/-- Equivariant differential on oriented edges. -/
def d₁ : Rep.free k G I ⟶ Rep.leftRegular k G :=
  Rep.ofHom ⟨(edge k a).restrictScalars k, fun g ↦ by
    apply LinearMap.ext
    intro v
    change edge k a (Representation.free k G I g v) =
      Representation.leftRegular k G g (edge k a v)
    rw [free_action, map_smul, regular_action, smul_eq_mul]⟩

/-- Equivariant augmentation. -/
def ε : Rep.leftRegular k G ⟶ Rep.trivial k G k :=
  Rep.ofHom ⟨(aug k).toLinearMap, fun g ↦ by
    apply LinearMap.ext
    intro x
    change aug k (Representation.leftRegular k G g x) = aug k x
    rw [regular_action, map_mul, aug_of, one_mul]⟩

instance : Epi (ε (G := G) k) :=
  (Rep.epi_iff_surjective _).2 fun c ↦ ⟨single (1 : G) c, aug_single ..⟩

variable {a r}

theorem comp_edge (h : Presents a r) : d₂ k a r ≫ d₁ k a = 0 := by
  refine Rep.hom_ext (DFunLike.ext _ _ fun v ↦ ?_)
  exact h.edge_boundary k v

theorem comp_aug (h : Presents a r) : d₁ k a ≫ ε k = 0 := by
  refine Rep.hom_ext (DFunLike.ext _ _ fun v ↦ ?_)
  exact (h.edge_exact k _).2 ⟨v, rfl⟩

theorem exact_edge (h : Presents a r) :
    (ShortComplex.mk _ _ (comp_edge k h)).Exact := by
  rw [← ShortComplex.exact_map_iff_of_faithful _ (forget₂ (Rep k G) (ModuleCat k)),
    ShortComplex.moduleCat_exact_iff]
  exact fun v hv ↦ (h.exact_one k v).1 hv

theorem exact_aug (h : Presents a r) :
    (ShortComplex.mk _ _ (comp_aug k h)).Exact := by
  rw [← ShortComplex.exact_map_iff_of_faithful _ (forget₂ (Rep k G) (ModuleCat k)),
    ShortComplex.moduleCat_exact_iff]
  exact fun v hv ↦ (h.edge_exact k v).1 hv

end Resolution

open Resolution

/-- The Fox resolution of the trivial representation through dimension two,
completed by projective syzygies above dimension two. -/
def resolution {I J G : Type} [Group G] (k : Type) [CommRing k]
    {a : I → G} {r : J → FreeGroup I} (h : Presents a r) :
    ProjectiveResolution (Rep.trivial k G k) :=
  complete _ _ (comp_edge k h) (exact_edge k h) _ (comp_aug k h) (exact_aug k h)

end

/-! ## Exponent sums compute the presentation differential after coinvariants

The canonical basis of the free module descends under coinvariants. At a lifted
relator this operation forgets its initial group element and records the algebraic
multiplicity of every letter.
-/

section

open CategoryTheory MonoidAlgebra

variable {I J G : Type} [Group G] (k : Type) [CommRing k]

/-- Algebraic multiplicities of generators, counting a letter and its inverse with
opposite signs. -/
def exponents (x : FreeGroup I) : I →₀ k :=
  (FreeGroup.lift (fun i : I ↦ Multiplicative.ofAdd (Finsupp.single i (1 : k))) x).toAdd

@[simp] theorem exponents_of (i : I) : exponents k (FreeGroup.of i) = Finsupp.single i 1 := by
  rw [exponents, FreeGroup.lift_apply_of]
  rfl

@[simp] theorem exponents_one : exponents k (1 : FreeGroup I) = 0 := by
  rw [exponents, map_one]
  rfl

@[simp] theorem exponents_mul (x y : FreeGroup I) :
    exponents k (x * y) = exponents k x + exponents k y := by
  rw [exponents, map_mul]
  rfl

@[simp] theorem exponents_inv (x : FreeGroup I) :
    exponents k x⁻¹ = -exponents k x := by
  rw [exponents, map_inv]
  rfl

/-- Columns are the signed exponent sums of the relators. -/
def exponentMap (r : J → FreeGroup I) : (J →₀ k) →ₗ[k] (I →₀ k) :=
  Finsupp.linearCombination k (exponents k ∘ r)

/-- Apply augmentation in every coordinate. -/
def forgetPosition : (I →₀ k[G]) →ₗ[k] (I →₀ k) :=
  Finsupp.mapRange.linearMap (aug k).toLinearMap

@[simp] theorem forgetPosition_single (i : I) (x : k[G]) :
    forgetPosition k (Finsupp.single i x) = Finsupp.single i (aug k x) :=
  by rw [forgetPosition, Finsupp.mapRange.linearMap_apply, Finsupp.mapRange_single]; rfl

theorem forgetPosition_smul (y : k[G]) (v : I →₀ k[G]) :
    forgetPosition k (y • v) = aug k y • forgetPosition k v := by
  ext i
  change aug k (y * v i) = aug k y * aug k (v i)
  rw [map_mul]

/-- Augmenting the derivative gives the exponent vector. -/
theorem forgetPosition_deriv (a : I → G) (x : FreeGroup I) :
    forgetPosition k (deriv k a x) = exponents k x := by
  induction x with
  | one => rw [deriv_one, map_zero, exponents_one]
  | of i => rw [deriv_of, forgetPosition_single, map_one, exponents_of]
  | inv_of _ hx =>
    rw [deriv_inv, map_neg, forgetPosition_smul, aug_of, one_smul, hx, exponents_inv]
  | mul _ _ hx hy =>
    rw [deriv_mul, map_add, forgetPosition_smul, aug_of, one_smul, hx, hy, exponents_mul]

namespace Resolution

open Representation

/-- Coinvariants of the regular representation are given by augmentation. -/
def regularIso : (Rep.coinvariantsFunctor k G).obj (Rep.leftRegular k G) ≅ ModuleCat.of k k :=
  let ρ := Representation.leftRegular k G
  let f := Coinvariants.lift ρ (aug k).toLinearMap (fun g ↦ LinearMap.ext fun v ↦ by
    change aug k (Representation.leftRegular k G g v) = aug k v
    rw [regular_action, map_mul, aug_of, one_mul])
  let i := Coinvariants.mk ρ ∘ₗ Algebra.linearMap k k[G]
  (LinearEquiv.ofLinearMap f i (LinearMap.ext fun c ↦ by
      change aug k (single (1 : G) c) = c
      rw [aug_single])
    (Coinvariants.hom_ext (LinearMap.ext fun x ↦ by
      induction x using MonoidAlgebra.induction_linear with
      | zero => simp only [map_zero]
      | add x y hx hy => rw [map_add, map_add, hx, hy]
      | single g c =>
        change Coinvariants.mk ρ (single 1 (aug k (single g c))) = Coinvariants.mk ρ (single g c)
        rw [aug_single, ← Coinvariants.mk_self_apply ρ g (single 1 c), regular_action, of_apply,
          single_mul_single, one_mul, mul_one]))).toModuleIso

/-- The canonical basis descends to the coinvariants of a free module. -/
def freeIso (I : Type) :
    (Rep.coinvariantsFunctor k G).obj (Rep.free k G I) ≅ ModuleCat.of k (I →₀ k) :=
  ((coinvariantsFinsuppLEquiv (Representation.leftRegular k G) I).trans
    (Finsupp.mapRange.linearEquiv (regularIso (G := G) k).toLinearEquiv)).toModuleIso

theorem freeIso_mk (v : I →₀ k[G]) :
    (freeIso k I).hom (Coinvariants.mk (Representation.free k G I) v) = forgetPosition k v := by
  induction v using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add _ _ hv hw => rw [map_add, map_add, hv, hw, map_add]
  | single i x =>
    change Finsupp.mapRange.linearEquiv (regularIso (G := G) k).toLinearEquiv
      (coinvariantsToFinsupp _ _ (Coinvariants.mk _ (Finsupp.single i x))) = _
    rw [coinvariantsToFinsupp_mk_single, forgetPosition_single,
      Finsupp.mapRange.linearEquiv_apply, Finsupp.mapRange_single]
    rfl

variable (a : I → G) (r : J → FreeGroup I)

/-- The first boundary on coinvariants vanishes. -/
theorem map_edge : (Rep.coinvariantsFunctor k G).map (d₁ k a) = 0 := by
  apply (cancel_mono (regularIso k).hom).mp
  apply Rep.coinvariantsFunctor_hom_ext
  apply ModuleCat.hom_ext
  refine Finsupp.lhom_ext' fun i ↦ LinearMap.ext fun x ↦ ?_
  change aug k (edge k a (Finsupp.single i x)) = 0
  rw [edge_single, map_mul, map_sub, aug_of, map_one, sub_self, mul_zero]

/-- The second boundary on coinvariants is the exponent-sum matrix. -/
theorem map_boundary : (Rep.coinvariantsFunctor k G).map (d₂ k a r) ≫ (freeIso k I).hom =
    (freeIso k J).hom ≫ ModuleCat.ofHom (exponentMap k r) := by
  apply Rep.coinvariantsFunctor_hom_ext
  apply ModuleCat.hom_ext
  refine Finsupp.lhom_ext' fun j ↦ LinearMap.ext fun x ↦ ?_
  change (freeIso k I).hom (Coinvariants.mk (Representation.free k G I)
      (boundary k a r (Finsupp.single j x))) =
    exponentMap k r ((freeIso k J).hom
      (Coinvariants.mk (Representation.free k G J) (Finsupp.single j x)))
  rw [freeIso_mk, freeIso_mk, boundary_single, forgetPosition_smul,
    forgetPosition_deriv, forgetPosition_single, exponentMap, Finsupp.linearCombination_single]
  rfl

end Resolution

end

/-! ## Second group homology from the exponent sums of a presentation

For every commutative coefficient ring the exponent-sum matrix has cokernel the
first group homology, and its kernel maps onto the second group homology. If the
derivatives of the lifted relators are independent this last map is an isomorphism.
-/

section

open CategoryTheory CategoryTheory.Limits MonoidalCategory Function

open Resolution

variable {I J G : Type} [Group G] (k : Type) [CommRing k] {a : I → G} {r : J → FreeGroup I}

namespace Resolution

/-- The presentation resolution, after passing to coinvariants. -/
abbrev coinv (h : Presents a r) : ChainComplex (ModuleCat k) ℕ :=
  ((Rep.coinvariantsFunctor k G).mapHomologicalComplex _).obj (resolution k h).complex

/-- The coinvariant complex computes ordinary group homology. -/
def compare (h : Presents a r) (n : ℕ) :
    groupHomology (Rep.trivial k G k) n ≅ (coinv k h).homology n := by
  let F := Rep.coinvariantsFunctor k G
  let e : ((Rep.coinvariantsTensor k G).obj (𝟙_ (Rep k G))) ≅ F :=
    NatIso.ofComponents (fun V ↦ F.mapIso (λ_ V)) (fun {V W} f ↦ by
      change F.map ((𝟙_ (Rep k G)) ◁ f) ≫ F.map (λ_ W).hom =
        F.map (λ_ V).hom ≫ F.map f
      rw [← F.map_comp, ← F.map_comp, leftUnitor_naturality])
  let e' := (NatIso.mapHomologicalComplex e (ComplexShape.down ℕ)).app (resolution k h).complex
  exact groupHomologyIso _ _ (resolution k h) ≪≫ HomologicalComplex.homologyMapIso e' n

/-- Cycles in dimension two are the kernel of the exponent matrix. -/
def cyclesTwo (h : Presents a r) :
    (coinv k h).cycles 2 ≅ ModuleCat.of k (exponentMap k r).ker :=
  (coinv k h).cyclesIsoSc' 3 2 1 (by simp) (by simp) ≪≫
    ((coinv k h).sc' 3 2 1).cyclesIsoKernel ≪≫
    kernel.mapIso _ (ModuleCat.ofHom (exponentMap k r)) (freeIso (G := G) k J)
      (freeIso (G := G) k I) (map_boundary k a r) ≪≫ ModuleCat.kernelIsoKer _

/-- All edges are cycles in the coinvariant complex. -/
theorem edge_zero (h : Presents a r) : ((coinv k h).sc' 2 1 0).g = 0 :=
  map_edge k a

/-- When the derivative is injective, even after extending to a full projective
resolution there are no boundaries in degree two. -/
theorem no_boundaries (h : Presents a r) (hinj : Injective (boundary k a r)) :
    ((coinv k h).sc' 3 2 1).f = 0 := by
  let K := (resolution k h).complex
  have hm : Mono (K.d 2 1) := (Rep.mono_iff_injective _).2 hinj
  have hz : K.d 3 2 = 0 := by
    rw [← cancel_mono (K.d 2 1), HomologicalComplex.d_comp_d, zero_comp]
  exact (congrArg (Rep.coinvariantsFunctor k G).map hz).trans (Functor.map_zero ..)

end Resolution

/-- First group homology is the cokernel of the exponent-sum matrix. -/
def firstIso (h : Presents a r) :
    groupHomology (Rep.trivial k G k) 1 ≅ ModuleCat.of k ((I →₀ k) ⧸ (exponentMap k r).range) :=
  compare k h 1 ≪≫ (coinv k h).homologyIsoSc' 2 1 0 (by simp) (by simp) ≪≫
    ((coinv k h).sc' 2 1 0).asIsoHomologyι (edge_zero k h) ≪≫
    ((coinv k h).sc' 2 1 0).opcyclesIsoCokernel ≪≫
    cokernel.mapIso _ (ModuleCat.ofHom (exponentMap k r)) (freeIso (G := G) k J)
      (freeIso (G := G) k I) (map_boundary k a r) ≪≫ ModuleCat.cokernelIsoRangeQuotient _

/-- The Hopf surjection from the kernel of the exponent-sum matrix. -/
def second (h : Presents a r) : (exponentMap k r).ker →ₗ[k] groupHomology (Rep.trivial k G k) 2 :=
  ((cyclesTwo k h).inv ≫ (coinv k h).homologyπ 2 ≫ (compare k h 2).inv).hom

theorem second_surjective (h : Presents a r) : Surjective (second k h) :=
  (ModuleCat.epi_iff_surjective ((cyclesTwo k h).inv ≫ (coinv k h).homologyπ 2 ≫
    (compare k h 2).inv)).mp inferInstance

/-- If the lifted boundary is injective, the kernel of the exponent-sum matrix gives
the entire second group homology without further quotienting. -/
def secondIso (h : Presents a r) (hinj : Injective (boundary k a r)) :
    ModuleCat.of k (exponentMap k r).ker ≅ groupHomology (Rep.trivial k G k) 2 :=
  (cyclesTwo k h).symm ≪≫ (coinv k h).cyclesIsoSc' 3 2 1 (by simp) (by simp) ≪≫
    ((coinv k h).sc' 3 2 1).asIsoHomologyπ (no_boundaries k h hinj) ≪≫
    ((coinv k h).homologyIsoSc' 3 2 1 (by simp) (by simp)).symm ≪≫ (compare k h 2).symm

variable [Finite I] [Finite J] [IsDomain k]

open Module

/-- The rank of the kernel, including the case of the integers. The additive
formula keeps the deficiency calculation valid without truncated subtraction. -/
theorem finrank_ker (h : Presents a r) :
    finrank k (exponentMap k r).ker + Nat.card I =
      Nat.card J + finrank k (groupHomology (Rep.trivial k G k) 1) := by
  let := Fintype.ofFinite I
  let := Fintype.ofFinite J
  let d := exponentMap k r
  have hI := d.range.rank_quotient_add_rank
  have hJ := d.rank_range_add_rank_ker
  have hi : finrank k ((I →₀ k) ⧸ d.range) + finrank k d.range = Fintype.card I := by
    rw [finrank, finrank, ← Cardinal.toNat_add (rank_lt_aleph0 _ _) (rank_lt_aleph0 _ _), hI]
    exact finrank_finsupp_self ..
  have hj : finrank k d.range + finrank k d.ker = Fintype.card J := by
    have hlt : Module.rank k d.ker < Cardinal.aleph0 :=
      (Submodule.rank_le _).trans_lt (rank_lt_aleph0 _ _)
    rw [finrank, finrank, ← Cardinal.toNat_add (rank_lt_aleph0 _ _) hlt, hJ]
    exact finrank_finsupp_self ..
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card, (firstIso k h).toLinearEquiv.finrank_eq]
  change finrank k d.ker + Fintype.card I =
    Fintype.card J + finrank k ((I →₀ k) ⧸ d.range)
  omega

/-- The presentation bound on second group homology, valid over a Noetherian
domain and in particular over any field. -/
theorem finrank_second_le [IsNoetherianRing k] (h : Presents a r) :
    finrank k (groupHomology (Rep.trivial k G k) 2) + Nat.card I ≤
      Nat.card J + finrank k (groupHomology (Rep.trivial k G k) 1) := by
  rw [← finrank_ker k h]
  exact Nat.add_le_add_right (LinearMap.finrank_le_finrank_of_surjective (second_surjective k h)) _

/-- Equality holds for presentations with injective lifted boundary. -/
theorem finrank_second_eq (h : Presents a r) (hinj : Injective (boundary k a r)) :
    finrank k (groupHomology (Rep.trivial k G k) 2) + Nat.card I =
      Nat.card J + finrank k (groupHomology (Rep.trivial k G k) 1) := by
  rw [← (secondIso k h hinj).toLinearEquiv.finrank_eq]
  exact finrank_ker k h

/-- Over a principal ideal domain the bound controls the total number of
generators of second group homology, including generators needed for torsion. -/
theorem exists_free_surjection [IsPrincipalIdealRing k] (h : Presents a r) :
    ∃ n, n + Nat.card I = Nat.card J + finrank k (groupHomology (Rep.trivial k G k) 1) ∧
      ∃ f : (Fin n →₀ k) →ₗ[k] groupHomology (Rep.trivial k G k) 2, Surjective f := by
  let e := (Module.finBasis k (exponentMap k r).ker).repr.symm
  exact ⟨_, finrank_ker k h, (second k h).comp e.toLinearMap,
    (second_surjective k h).comp e.surjective⟩

end

end TopologyByExample.PresentationHomology
