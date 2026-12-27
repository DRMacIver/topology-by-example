/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.GroupWithZero.Regular
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Data.Finset.Max
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Finsupp.SumProd
public import TopologyByExample.Theorems.PresentationHomology.Derivative
public import TopologyByExample.Theorems.PresentationAsphericity.GroupRing
import Mathlib.LinearAlgebra.Basis.Prod
import Mathlib.RingTheory.Finiteness.Finsupp
import Mathlib.RingTheory.Finiteness.Prod

/-!
# Independence of lifted relators

We use stable finiteness to transfer injectivity of the second differential
across presentations with the same deficiency. An independent periodic chain
argument gives torsion-freeness of the group. Criteria for injectivity use an
integral height function or elements of infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PresentationHomology

/-! ## Injectivity of the lifted boundary under changes of presentation

Two presentations of the same group have edge modules with the same image,
the augmentation ideal. Schanuel's lemma and stable finiteness of the group
ring transfer independence of lifted relators at equal deficiency.
-/

section

open Function MonoidAlgebra

section Linear

variable {R E F M : Type*} [Ring R] [AddCommGroup E] [AddCommGroup F] [AddCommGroup M]
  [Module R E] [Module R F] [Module R M]

/-- Schanuel's isomorphism, written using two lifts between the presentations. -/
def schanuel (d : E →ₗ[R] M) (e : F →ₗ[R] M) (L : F →ₗ[R] E) (K : E →ₗ[R] F)
    (hL : ∀ y, d (L y) = e y) (hK : ∀ x, e (K x) = d x) :
    (d.ker × F) ≃ₗ[R] (e.ker × E) where
  toFun x := (⟨x.2 - K (x.1 + L x.2), by
      rw [LinearMap.mem_ker, map_sub, hK, map_add, LinearMap.mem_ker.mp x.1.prop,
        zero_add, hL, sub_self]⟩, x.1 + L x.2)
  invFun y := (⟨y.2 - L (y.1 + K y.2), by
      rw [LinearMap.mem_ker, map_sub, hL, map_add, LinearMap.mem_ker.mp y.1.prop,
        zero_add, hK, sub_self]⟩, y.1 + K y.2)
  left_inv x := by
    ext <;> simp only [sub_add_cancel, add_sub_cancel_right]
  right_inv y := by
    ext <;> simp only [sub_add_cancel, add_sub_cancel_right]
  map_add' x y := by
    ext <;> simp only [Prod.fst_add, Prod.snd_add, Submodule.coe_add, map_add] <;> abel
  map_smul' c x := by
    ext <;> simp only [Prod.smul_fst, Prod.smul_snd, SetLike.val_smul, RingHom.id_apply,
      map_smul, smul_add, smul_sub, map_add]

/-- A surjective map between a finite free module and a copy of itself is injective. -/
theorem injective_of_free_equiv [IsStablyFiniteRing R] [Module.Finite R E] [Module.Free R E]
    (e : F ≃ₗ[R] E) (f : E →ₗ[R] F) (hf : Surjective f) : Injective f := by
  have hi : Injective (e.toLinearMap.comp f) :=
    Module.End.injective_of_surjective R E (e.surjective.comp hf)
  exact fun _ _ h ↦ hi (congrArg e h)

end Linear

variable {G I J U V : Type*} [Group G]
  {a : I → G} {b : U → G} {r : J → FreeGroup I} {s : V → FreeGroup U}

/-- To lift the edge map of another alphabet, choose a word representing each letter. -/
theorem Presents.lifts (h : Presents a r) (b : U → G) :
    ∃ L : (U →₀ ℤ[G]) →ₗ[ℤ[G]] (I →₀ ℤ[G]), ∀ v, edge ℤ a (L v) = edge ℤ b v := by
  choose l hl using fun y ↦ h.onto (b y)
  refine ⟨Finsupp.linearCombination _ (deriv ℤ a ∘ l), fun v ↦ ?_⟩
  induction v using Finsupp.induction_linear with
  | zero => rw [map_zero, map_zero, map_zero]
  | add _ _ hx hy => rw [map_add, map_add, hx, hy, map_add]
  | single y z =>
    rw [Finsupp.linearCombination_single, Function.comp_apply, map_smul, edge_deriv, hl,
      edge_single, smul_eq_mul]

/-- Boundary with codomain restricted to cycles. -/
def Presents.toCycles (h : Presents a r) : (J →₀ ℤ[G]) →ₗ[ℤ[G]] (edge ℤ a).ker :=
  (boundary ℤ a r).codRestrict _ (h.edge_boundary ℤ)

theorem Presents.toCycles_surjective (h : Presents a r) : Surjective h.toCycles := by
  rintro ⟨v, hv⟩
  obtain ⟨w, hw⟩ := (h.exact_one ℤ v).mp hv
  exact ⟨w, Subtype.ext hw⟩

/-- Independence of lifted relators transfers across any isomorphism of the
presented groups if the number of generators minus relations is unchanged. -/
theorem Presents.change [Finite I] [Finite J] [Finite U] [Finite V]
    (h : Presents a r) (h' : Presents b s)
    (hc : Nat.card J + Nat.card U = Nat.card V + Nat.card I)
    (hinj : Injective (boundary ℤ a r)) : Injective (boundary ℤ b s) := by
  let := stablyFinite_groupRing G
  obtain ⟨L, hL⟩ := h.lifts b
  obtain ⟨K, hK⟩ := h'.lifts a
  let d := schanuel _ _ L K hL hK
  let e : (J →₀ ℤ[G]) ≃ₗ[ℤ[G]] (edge ℤ a).ker :=
    LinearEquiv.ofBijective h.toCycles
      ⟨fun _ _ he ↦ hinj (congrArg Subtype.val he), h.toCycles_surjective⟩
  let e₁ := (e.prodCongr (LinearEquiv.refl ℤ[G] (U →₀ ℤ[G]))).trans d
  let := Fintype.ofFinite (J ⊕ U)
  let := Fintype.ofFinite (V ⊕ I)
  let σ : (J ⊕ U) ≃ (V ⊕ I) := Fintype.equivOfCardEq (by
    rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card, Nat.card_sum, Nat.card_sum, hc])
  let e₂ : ((J →₀ ℤ[G]) × (U →₀ ℤ[G])) ≃ₗ[ℤ[G]] ((V →₀ ℤ[G]) × (I →₀ ℤ[G])) :=
    (Finsupp.sumFinsuppLEquivProdFinsupp _).symm.trans
      ((Finsupp.domLCongr σ).trans (Finsupp.sumFinsuppLEquivProdFinsupp _))
  let f := h'.toCycles.prodMap (LinearMap.id (R := ℤ[G]) (M := I →₀ ℤ[G]))
  have hf : Surjective f := by
    rintro ⟨v, z⟩
    obtain ⟨w, hw⟩ := h'.toCycles_surjective v
    exact ⟨(w, z), Prod.ext hw rfl⟩
  have hi := injective_of_free_equiv (e₁.symm.trans e₂) f hf
  intro x y he
  exact congrArg Prod.fst (hi (a₁ := (x, 0)) (a₂ := (y, 0)) (Prod.ext (Subtype.ext he) rfl))

end

/-! ## Injectivity of the lifted boundary forces torsion-freeness

Restrict the partial resolution to a finite cyclic subgroup. A transversal splits
its group ring into free orbits. Exactness of the two periodic maps on each free
module then forces the subgroup order to divide one.
-/

section

open Function MonoidAlgebra

variable {G : Type*} [Group G]

namespace Periodic

variable (H : Subgroup G) [Fintype H]

/-- The orbit sum in the integral group ring. -/
def orbit : ℤ[G] := ∑ x : H, of ℤ G x.val

theorem sub_mul_orbit (x : H) : (of ℤ G x.val - 1) * orbit H = 0 := by
  rw [sub_mul, one_mul, sub_eq_zero, orbit, Finset.mul_sum]
  exact Fintype.sum_equiv (Equiv.mulLeft x) _ _ fun y ↦ (map_mul (of ℤ G) x.val y.val).symm

theorem orbit_mul_sub (x : H) : orbit H * (of ℤ G x.val - 1) = 0 := by
  rw [mul_sub, mul_one, sub_eq_zero, orbit, Finset.sum_mul]
  exact Fintype.sum_equiv (Equiv.mulRight x) _ _ fun y ↦ (map_mul (of ℤ G) y.val x.val).symm

/-- A projection onto orbit representatives gives this identity on each free orbit. -/
def Split (M : Type*) [AddCommGroup M] [Module ℤ[G] M] : Prop :=
  ∃ P : M →ₗ[ℤ] M, ∀ v, (∑ x : H, of ℤ G x.val⁻¹ • P (of ℤ G x.val • v)) = v

/-- A right transversal supplies a splitting of the regular representation. -/
theorem split_regular : Split H ℤ[G] := by
  classical
  obtain ⟨T, hT, _⟩ := H.exists_isComplement_right 1
  let P := extend ℤ fun x : G ↦ if x ∈ T then of ℤ G x else 0
  refine ⟨P, fun v ↦ ?_⟩
  induction v using MonoidAlgebra.induction_linear with
  | zero => simp only [smul_zero, map_zero, Finset.sum_const_zero]
  | add v w hv hw =>
    simp only [smul_add, map_add, Finset.sum_add_distrib, hv, hw]
  | single g c =>
    obtain ⟨x, hx, hu⟩ := hT.existsUnique_mul_mem_right g
    rw [Fintype.sum_eq_single x]
    · unfold P
      rw [smul_eq_mul, smul_eq_mul, of_apply ℤ G x.val, single_mul_single, one_mul, extend_single,
        ite_eq_left hx, of_apply, of_apply, smul_single', mul_one, single_mul_single, one_mul,
        inv_mul_cancel_left]
    · intro y hy
      unfold P
      rw [smul_eq_mul (of ℤ G y.val), of_apply ℤ G y.val, single_mul_single, extend_single,
        ite_eq_right (mt (hu y) hy), smul_zero, smul_zero]

/-- Arbitrary direct sums inherit the splitting. -/
theorem split_free (I : Type*) : Split H (I →₀ ℤ[G]) := by
  obtain ⟨P, hP⟩ := split_regular H
  refine ⟨Finsupp.mapRange.linearMap P, fun v ↦ ?_⟩
  ext i : 1
  rw [Finsupp.finsetSum_apply]
  exact hP (v i)

variable {g : G} (hg : IsOfFinOrder g)

include hg in
theorem divide {x : G} (hx : x ∈ Subgroup.zpowers g) :
    ∃ z : ℤ[G], of ℤ G x - 1 = (of ℤ G g - 1) * z := by
  obtain ⟨n, rfl⟩ := hg.mem_powers_iff_mem_zpowers.mpr hx
  clear hx
  dsimp only
  induction n with
  | zero => exact ⟨0, by rw [pow_zero, map_one, sub_self, mul_zero]⟩
  | succ n ih =>
    obtain ⟨z, hz⟩ := ih
    exact ⟨z * of ℤ G g + 1, by rw [pow_succ, map_mul, mul_add, ← mul_assoc, ← hz, mul_one,
      sub_mul, one_mul, sub_add_sub_cancel]⟩

variable [Fintype (Subgroup.zpowers g)] {M : Type*} [AddCommGroup M] [Module ℤ[G] M]

include hg in
/-- An invariant vector is an orbit sum. -/
theorem from_orbit (hs : Split (Subgroup.zpowers g) M) {v : M}
    (hv : (of ℤ G g - 1) • v = 0) : ∃ w, orbit (Subgroup.zpowers g) • w = v := by
  obtain ⟨P, hp⟩ := hs
  refine ⟨P v, ?_⟩
  have he (x : Subgroup.zpowers g) : of ℤ G x.val • v = v := by
    obtain ⟨n, hn⟩ := hg.mem_powers_iff_mem_zpowers.mpr x.prop
    rw [← hn, map_pow]
    rw [sub_smul, one_smul, sub_eq_zero] at hv
    clear hn
    induction n with
    | zero => rw [pow_zero, one_smul]
    | succ n ih => rw [pow_succ, mul_smul, hv, ih]
  have hpv := hp v
  simp only [he] at hpv
  refine Eq.trans ?_ hpv
  rw [orbit, Finset.sum_smul]
  exact Fintype.sum_equiv (Equiv.inv _) _ _ fun x ↦ by
    change of ℤ G x.val • P v = of ℤ G x.val⁻¹⁻¹ • P v
    rw [inv_inv]

include hg in
/-- A vector with zero orbit sum is a translate difference. -/
theorem from_sub (hs : Split (Subgroup.zpowers g) M) {v : M}
    (hv : orbit (Subgroup.zpowers g) • v = 0) : ∃ w, (of ℤ G g - 1) • w = v := by
  obtain ⟨P, hp⟩ := hs
  choose z hz using fun x : Subgroup.zpowers g ↦ divide hg (x⁻¹).prop
  refine ⟨∑ x : Subgroup.zpowers g, z x • P (of ℤ G x.val • v), ?_⟩
  rw [orbit, Finset.sum_smul] at hv
  have hm := congrArg P hv
  rw [map_sum, map_zero] at hm
  simp only [Finset.smul_sum, ← mul_smul, ← hz, Subgroup.coe_inv, sub_smul, one_smul,
    Finset.sum_sub_distrib, hp, hm, sub_zero]

end Periodic

open Periodic

/-- A presentation whose lifted relators are independent over the integral group
ring presents a torsion-free group. -/
theorem Presents.eq_one_of_isOfFinOrder {I J : Type*} {a : I → G} {r : J → FreeGroup I}
    (h : Presents a r) (hinj : Injective (boundary ℤ a r)) {g : G} (hg : IsOfFinOrder g) :
    g = 1 := by
  let H := Subgroup.zpowers g
  let := Fintype.ofEquiv _ (finEquivZPowers hg)
  let x : H := ⟨g, Subgroup.mem_zpowers g⟩
  let u : ℤ[G] := of ℤ G g - 1
  have hu : aug ℤ u = 0 := by
    rw [show u = of ℤ G g - 1 from rfl, map_sub, aug_of, map_one, sub_self]
  obtain ⟨v, hv⟩ := (h.edge_exact ℤ u).mp hu
  have hNv : edge ℤ a (orbit H • v) = 0 := by
    rw [map_smul, hv]
    exact orbit_mul_sub H x
  obtain ⟨w, hw⟩ := (h.exact_one ℤ _).mp hNv
  have huw : u • w = 0 := by
    apply hinj
    rw [map_smul, hw, map_zero, ← mul_smul, show u * orbit H = 0 from sub_mul_orbit H x,
      zero_smul]
  obtain ⟨q, hq⟩ := from_orbit hg (split_free H _) huw
  have hh : orbit H • (v - boundary ℤ a r q) = 0 := by
    rw [smul_sub, ← map_smul, hq, hw, sub_self]
  obtain ⟨t, ht⟩ := from_sub hg (split_free H _) hh
  have hz : u • (1 - edge ℤ a t) = 0 := by
    rw [smul_sub, smul_eq_mul, mul_one, ← map_smul, ht, map_sub, h.edge_boundary ℤ, hv,
      sub_zero, sub_self]
  obtain ⟨z, hZ⟩ := from_orbit hg (split_regular H) hz
  have haug := (h.edge_exact ℤ _).mpr ⟨t, rfl⟩
  have e := congrArg (aug ℤ) hZ
  rw [smul_eq_mul, map_mul, map_sub, haug, sub_zero, map_one, orbit, map_sum] at e
  simp only [aug_of, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one] at e
  have hd : (Fintype.card H : ℤ) ∣ 1 := ⟨_, e.symm⟩
  have h1 : Fintype.card H = 1 := Nat.eq_one_of_dvd_one (by exact_mod_cast hd)
  have : Subsingleton H := Fintype.card_le_one_iff_subsingleton.mp h1.le
  exact congrArg Subtype.val (Subsingleton.elim x 1)

end

/-! ## Detecting independence of lifted relators

A regular term in a derivative allows elimination. We give criteria from an
integral weight, from infinite order, and from triangular systems of such terms.
-/

section

open Function MonoidAlgebra

variable {G : Type*} [Group G] {k : Type*} [CommRing k]

theorem right_regular_unit (g : G) : IsRightRegular (of k G g) := by
  refine isRightRegular_iff_left_eq_zero_of_mul.mpr fun x hx ↦ ?_
  have h := congrArg (· * of k G g⁻¹) hx
  rwa [mul_assoc, ← map_mul, mul_inv_cancel, map_one, mul_one, zero_mul] at h

/-- A finite support invariant under a nonperiodic translation is empty. -/
theorem right_regular_difference {g : G} (hg : ¬ IsOfFinOrder g) :
    IsRightRegular (of k G g - 1) := by
  refine isRightRegular_iff_left_eq_zero_of_mul.mpr fun x hx ↦ ?_
  rw [mul_sub, mul_one, sub_eq_zero] at hx
  ext y
  by_contra hn
  have he (n : ℕ) : x * of k G (g ^ n) = x := by
    induction n with
    | zero => rw [pow_zero, map_one, mul_one]
    | succ n ih => rw [pow_succ, map_mul, ← mul_assoc, ih, hx]
  have hs (n : ℕ) : y * g ^ n ∈ x.coeff.support := by
    rw [Finsupp.mem_support_iff]
    have hh := congrArg (fun w : k[G] ↦ w.coeff (y * g ^ n)) (he n)
    rw [of_apply, coeff_mul_single_apply, mul_inv_cancel_right, mul_one] at hh
    exact hh ▸ (show x.coeff y ≠ 0 from hn)
  let f (n : ℕ) := (⟨_, hs n⟩ : x.coeff.support)
  have hf : Injective f :=
    fun _ _ h ↦ injective_pow_iff_not_isOfFinOrder.mpr hg
      (mul_left_cancel (congrArg Subtype.val h))
  exact Infinite.not_finite (Finite.of_injective f hf)

/-- The unsigned two-term variant follows by squaring the translation. -/
theorem right_regular_sum {g : G} (hg : ¬ IsOfFinOrder g) :
    IsRightRegular (of k G g + 1) := by
  have h : ¬ IsOfFinOrder (g ^ 2) := by
    intro hf
    obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp hf
    exact hg (isOfFinOrder_iff_pow_eq_one.mpr ⟨2 * n, by omega, by rw [pow_mul, he]⟩)
  apply IsRightRegular.of_mul (a := of k G g - 1)
  have he : (of k G g + 1) * (of k G g - 1) = of k G (g ^ 2) - 1 := by
    rw [map_pow, pow_two, mul_sub, add_mul, one_mul, mul_one, add_comm _ 1,
      add_sub_add_right_eq_sub]
  rw [he]
  exact right_regular_difference h

/-- A unique highest-weight term prevents cancellation of the product. -/
theorem right_regular_of_peak [IsDomain k] (x : k[G]) (w : G → ℤ)
    (hw : ∀ a b, w (a * b) = w a + w b)
    {p : G} (hp : p ∈ x.coeff.support) (hmax : ∀ g ∈ x.coeff.support, g ≠ p → w g < w p) :
    IsRightRegular x := by
  classical
  refine isRightRegular_iff_left_eq_zero_of_mul.mpr fun y hy ↦ ?_
  by_contra hn
  have hs : y.coeff.support.Nonempty := Finsupp.support_nonempty_iff.mpr (by
    intro hz
    exact hn (MonoidAlgebra.coeff_inj.mp hz))
  obtain ⟨q, hq, hqmax⟩ := Finset.exists_max_image y.coeff.support w hs
  have hh : (y * x).coeff (q * p) = y.coeff q * x.coeff p := by
    rw [coeff_mul, Finsupp.sum, Finset.sum_eq_single_of_mem q hq]
    · rw [Finsupp.sum, Finset.sum_eq_single_of_mem p hp, ite_eq_left rfl]
      exact fun g _ hg ↦ ite_eq_right (mt mul_left_cancel hg)
    · intro g hg hgq
      rw [Finsupp.sum]
      refine Finset.sum_eq_zero fun b hb ↦ ite_eq_right fun he ↦ ?_
      have hbp : b ≠ p := fun he' ↦ hgq (mul_right_cancel (he'.symm ▸ he))
      have ht := congrArg w he
      rw [hw, hw] at ht
      have := hqmax g hg
      have := hmax b hb hbp
      omega
  rw [hy, coeff_zero, Finsupp.zero_apply] at hh
  exact (mul_ne_zero (Finsupp.mem_support_iff.mp hq)
    (Finsupp.mem_support_iff.mp hp)) hh.symm

variable {I J : Type*} (a : I → G) (r : J → FreeGroup I)

/-- A triangular sequence of regular coefficients proves independence of
the derivatives, even for infinitely many indexed relations. -/
theorem boundary_injective_of_pivots (ord : J → ℕ)
    (h : ∀ j, ∃ i, IsRightRegular (deriv k a (r j) i) ∧
      ∀ l, ord j ≤ ord l → l ≠ j → deriv k a (r l) i = 0) :
    Injective (boundary k a r) := by
  classical
  rw [injective_iff_map_eq_zero]
  intro x hx
  by_contra hn
  obtain ⟨j, hj, hmin⟩ := Finset.exists_min_image x.support ord
    (Finsupp.support_nonempty_iff.mpr hn)
  obtain ⟨i, hi, hzero⟩ := h j
  apply Finsupp.mem_support_iff.mp hj
  apply hi.mul_right_eq_zero_iff.mp
  have he := congrArg (fun v : I →₀ k[G] ↦ v i) hx
  rw [boundary, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.finsetSum_apply,
    Finset.sum_eq_single_of_mem j hj] at he
  · exact he
  · intro l hl hlj
    rw [Finsupp.smul_apply, hzero l (hmin l hl) hlj, smul_zero]

/-- In a one-relator presentation one regular derivative suffices. -/
theorem boundary_injective_of_one [Unique J] (i : I)
    (h : IsRightRegular (deriv k a (r default) i)) : Injective (boundary k a r) := by
  refine boundary_injective_of_pivots a r (fun _ ↦ 0) fun j ↦
    ⟨i, ?_, fun l _ hl ↦ (hl (Subsingleton.elim _ _)).elim⟩
  rwa [Subsingleton.elim j default]

theorem deriv_mul_apply (x y : FreeGroup I) (i : I) : deriv k a (x * y) i =
    deriv k a x i + of k G (FreeGroup.lift a x) * deriv k a y i := by
  rw [deriv_mul, Finsupp.add_apply, Finsupp.smul_apply, smul_eq_mul]

theorem deriv_inv_apply (x : FreeGroup I) (i : I) : deriv k a x⁻¹ i =
    -(of k G (FreeGroup.lift a x)⁻¹ * deriv k a x i) := by
  rw [deriv_inv, Finsupp.neg_apply, Finsupp.smul_apply, smul_eq_mul]

/-- If two words avoid a letter and the first has infinite order, conjugating
that word by a word with regular derivative preserves regularity of that entry. -/
theorem conjugate_entry {u v w : FreeGroup I} {i : I}
    (hu : IsRightRegular (deriv k a u i))
    (hv : ¬ IsOfFinOrder (FreeGroup.lift a v))
    (hvi : deriv k a v i = 0) (hwi : deriv k a w i = 0) :
    IsRightRegular (deriv k a (u⁻¹ * v * u * w) i) := by
  have he : deriv k a (u⁻¹ * v * u * w) i =
      of k G (FreeGroup.lift a u)⁻¹ * (of k G (FreeGroup.lift a v) - 1) * deriv k a u i := by
    rw [deriv_mul_apply, hwi, mul_zero, add_zero, deriv_mul_apply, deriv_mul_apply, hvi,
      mul_zero, add_zero, deriv_inv_apply, map_mul, map_inv (FreeGroup.lift a), map_mul,
      mul_sub, mul_one, sub_mul, neg_add_eq_sub]
  rw [he]
  exact ((right_regular_unit _).mul (right_regular_difference hv)).mul hu

/-- In particular conjugation by a distinguished generator converts a
nonperiodic word avoiding that generator to one with regular derivative. -/
theorem conjugate_generator {v : FreeGroup I} {i : I}
    (hv : ¬ IsOfFinOrder (FreeGroup.lift a v)) (hvi : deriv k a v i = 0) :
    IsRightRegular (deriv k a ((FreeGroup.of i)⁻¹ * v * FreeGroup.of i) i) := by
  rw [deriv_mul_apply, deriv_mul_apply, hvi, mul_zero, add_zero, deriv_inv_apply,
    deriv_of, Finsupp.single_eq_same, mul_one, mul_one, map_mul, map_inv (FreeGroup.lift a),
    map_mul, neg_add_eq_sub]
  have h := (right_regular_unit (k := k) (FreeGroup.lift a (FreeGroup.of i))⁻¹).mul
    (right_regular_difference hv)
  rwa [mul_sub, mul_one] at h

end

end TopologyByExample.PresentationHomology
