/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.Subgroup.ZPowers.Lemmas
public import Mathlib.GroupTheory.HNNExtension
public import Mathlib.GroupTheory.OrderOfElement
public import TopologyByExample.Theorems.OneRelator.Coefficients
public import TopologyByExample.Theorems.OneRelator.Rewriting
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Group
import Mathlib.Tactic.Ring

/-!
# The Freiheitssatz, root orders and independent relators

Use an HNN extension to embed the group on the interval of levels and
a calculation of derivatives to pull back independence. Power and tilt one
letter to obtain the same results without a zero exponent sum. The proofs
work simultaneously by induction on the original reduced word length.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OneRelator

/-! ## The interval group embeds in the original quotient

Attach a stable letter identifying the free subgroups on the two shift
alphabets. This detects the interval group inside the original quotient
and transfers root orders and the relevant freedom assertion.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u

/-- Simultaneously realize two embeddings as conjugates in an overgroup. -/
theorem realize_conjugacy {K : Type*} {G : Type u} [Group K] [Group G]
    {f g : K →* G} (hf : Injective f) (hg : Injective g) :
    ∃ (H : Type u) (_ : Group H) (e : G →* H) (T : H), Injective e ∧
      ∀ k, e (g k) = T * e (f k) * T⁻¹ := by
  let φ := (MonoidHom.ofInjective hf).symm.trans (MonoidHom.ofInjective hg)
  let H := HNNExtension G _ _ φ
  refine ⟨H, inferInstance, HNNExtension.of, HNNExtension.t, HNNExtension.of_injective φ, ?_⟩
  intro k
  have he : (φ (MonoidHom.ofInjective hf k) : G) = g k := by
    rw [show φ (MonoidHom.ofInjective hf k) = MonoidHom.ofInjective hg k from
      congrArg (MonoidHom.ofInjective hg) ((MonoidHom.ofInjective hf).symm_apply_apply k)]
    rfl
  rw [← he, HNNExtension.equiv_eq_conj]
  rfl

namespace Window

variable {I : Type u} {t m : I} {W : Window t} {r c : FreeGroup I}
    {v : FreeGroup W.Letter}

/-- The map sending the interval generators to conjugates of the original generators. -/
def into (hc : W.subst v = c * r * c⁻¹) : Q v →* Q r :=
  desc ((proj r).comp W.subst) (by
    rw [MonoidHom.comp_apply, hc, map_mul, map_inv, map_mul, proj_self, mul_one,
      mul_inv_cancel])

@[simp] theorem into_proj (hc : W.subst v = c * r * c⁻¹) (z : FreeGroup W.Letter) :
    into hc (proj v z) = proj r (W.subst z) := rfl

variable (hf : ∀ b, Essential v b → FreeAway v b) (hv : W.Captures m v)

include hf hv in
theorem pre_free : Injective ((proj v).comp (FreeGroup.map W.pre)) := by
  obtain ⟨b, hb, hm, hk⟩ := hv.top
  exact (hf b hb).injective W.pre_injective (W.pre_ne_top hm hk)

include hf hv in
theorem post_free : Injective ((proj v).comp (FreeGroup.map W.post)) := by
  obtain ⟨b, hb, hm, hk⟩ := hv.bot
  exact (hf b hb).injective W.post_injective (W.post_ne_bot hm hk)

private theorem hnn_comp {H : Type u} [Group H] (e : Q v →* H) (T : H)
    (he : ∀ s, e (gen v (W.post s)) = T * e (gen v (W.pre s)) * T⁻¹) :
    ∃ f : FreeGroup I →* H, f.comp W.subst = e.comp (proj v) := by
  classical
  let f := FreeGroup.lift fun i ↦
    if h : i = t then T else e (gen v (W.base ⟨i, h⟩))
  refine ⟨f, FreeGroup.ext_hom _ _ ?_⟩
  have ht : f (of t) = T := by simp [f]
  simp only [MonoidHom.comp_apply]
  refine W.induction (fun b ↦ f (W.subst (of b)) = e (gen v b)) ?_ ?_
  · intro i
    simp [f, i.property]
  · intro s
    rw [subst_post, map_mul, map_mul, map_inv, ht, he]
    simp only [mul_left_inj, mul_right_inj]

include hf hv in
/-- The interval subgroup embeds by the HNN normal form theorem. -/
theorem into_injective (hc : W.subst v = c * r * c⁻¹) : Injective (into hc) := by
  obtain ⟨H, hH, e, T, he, hT⟩ := realize_conjugacy (pre_free hf hv) (post_free hf hv)
  have hstep (s) : e (gen v (W.post s)) = T * e (gen v (W.pre s)) * T⁻¹ := by
    have hs := hT (of s)
    rw [MonoidHom.comp_apply, MonoidHom.comp_apply, FreeGroup.map.of, FreeGroup.map.of] at hs
    exact hs
  obtain ⟨f, h⟩ := hnn_comp e T hstep
  have hr : f r = 1 := by
    have heq := DFunLike.congr_fun h v
    rw [MonoidHom.comp_apply, MonoidHom.comp_apply, hc, map_mul, map_mul, map_inv, proj_self,
      map_one] at heq
    exact mul_left_cancel (a := f c) (by
      rw [mul_one]
      exact (mul_inv_eq_one.mp heq))
  have hcomp : (desc f hr).comp (into hc) = e := by
    apply MonoidHom.ext
    intro q
    obtain ⟨x, rfl⟩ := proj_surjective v q
    exact DFunLike.congr_fun h x
  intro a b hab
  apply he
  rw [← hcomp, MonoidHom.comp_apply, MonoidHom.comp_apply, hab]

include hf hv in
theorem freeAway (ht : expSum t r = 0) (hc : W.subst v = c * r * c⁻¹) :
    FreeAway r m := by
  intro x hx h
  obtain ⟨b, w, hb, hw, hn⟩ := hv.lift x hx (expSum_zero_of_proj ht h)
  have he : proj v w = 1 := into_injective hf hv hc (by rw [into_proj, hw, h, map_one])
  rw [← hw, hf b hb w hn he, map_one]

include hf hv in
theorem rootOrders (hc : W.subst v = c * r * c⁻¹) (hv' : RootOrders v) :
    RootOrders r := by
  intro x n hn hx m hm
  have h : (c * x * c⁻¹) ^ n = W.subst v := by rw [conj_pow, hx, hc]
  obtain ⟨w, hw, he⟩ := W.root hn h
  apply hv' hn hw m
  apply into_injective hf hv hc
  rw [map_pow, into_proj, he, map_one, map_mul, map_inv, map_mul, conj_pow, hm, mul_one,
    mul_inv_cancel]

theorem notPower (hc : W.subst v = c * r * c⁻¹) (hr : NotPower r) : NotPower v := by
  intro x n hn hx
  apply hr (c⁻¹ * W.subst x * c⁻¹⁻¹) n hn
  rw [conj_pow, ← map_pow, hx, hc]
  group

end Window

end

/-! ## Independence of a relation under Magnus rewriting

The chain rule maps a formal generator to the derivative of the corresponding
conjugate. The map is injective. Modulo the elementary differences associated
to shifts, only the starting generators are needed. The shift differences
themselves are detected by the free subgroup on the upper generators.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

open TopologyByExample.PresentationHomology
open scoped MonoidAlgebra

universe u v

namespace Window

variable {I : Type u} {G : Type*} [Group G] {t : I} (W : Window t)
    (k : Type v) [CommRing k] (a : I → G)

/-- A free summand on the starting levels. -/
def initial : (Col t →₀ k[G]) →ₗ[k[G]] (W.Letter →₀ k[G]) :=
  Finsupp.lmapDomain _ _ W.base

/-- Elementary differences for adjacent generators. -/
def shifts : (W.Pair →₀ k[G]) →ₗ[k[G]] (W.Letter →₀ k[G]) :=
  Finsupp.linearCombination _ fun s ↦ Finsupp.single (W.post s) 1 -
    MonoidAlgebra.of k G (a t) • Finsupp.single (W.pre s) 1

/-- The starting levels and the shift differences span the module. -/
theorem decompose (x : W.Letter →₀ k[G]) :
    ∃ (u : Col t →₀ k[G]) (v : W.Pair →₀ k[G]), W.initial k u + W.shifts k a v = x := by
  let R := (W.initial (G := G) k).range ⊔ (W.shifts k a).range
  have hb : ∀ b : W.Letter, Finsupp.single b 1 ∈ R := by
    apply W.induction
    · intro i
      exact Submodule.mem_sup_left ⟨Finsupp.single i 1, Finsupp.mapDomain_single⟩
    · intro s
      have hs : Finsupp.single (W.post s) 1 -
          MonoidAlgebra.of k G (a t) • Finsupp.single (W.pre s) 1 ∈ R := by
        refine Submodule.mem_sup_right ⟨Finsupp.single s 1, ?_⟩
        rw [shifts, Finsupp.linearCombination_single, one_smul]
      constructor
      · intro h
        exact (R.sub_mem_iff_left (R.smul_mem _ h)).mp hs
      · intro h
        have h' := (R.sub_mem_iff_right h).mp hs
        have h'' := R.smul_mem (MonoidAlgebra.of k G (a t)⁻¹) h'
        rwa [smul_smul, ← map_mul, inv_mul_cancel, map_one, one_smul] at h''
  have hx : x ∈ R := by
    induction x using Finsupp.induction_linear with
    | zero => exact R.zero_mem
    | add _ _ h h' => exact R.add_mem h h'
    | single b z =>
      rw [← Finsupp.smul_single_one b z]
      exact R.smul_mem z (hb b)
  obtain ⟨_, ⟨u, rfl⟩, _, ⟨v, rfl⟩, h⟩ := Submodule.mem_sup.mp hx
  exact ⟨u, v, h⟩

theorem chain_initial (u : Col t →₀ k[G]) :
    chain k a W.subst (W.initial k u) = Finsupp.mapDomain Subtype.val u := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add _ _ h h' => rw [map_add, map_add, Finsupp.mapDomain_add, h, h']
  | single i y =>
    change chain k a W.subst (Finsupp.mapDomain _ (Finsupp.single i y)) = _
    rw [Finsupp.mapDomain_single, Finsupp.mapDomain_single, ← Finsupp.smul_single_one _ y,
      map_smul, chain_basis, subst_base, deriv_of, Finsupp.smul_single_one]

/-- The images of the upper generators in the ambient group. -/
def upper (s : W.Pair) : G := FreeGroup.lift a (W.subst (of (W.post s)))

private theorem shift_step (s : W.Pair) :
    chain k a W.subst (W.shifts k a (Finsupp.single s 1)) =
      -Finsupp.single t (MonoidAlgebra.of k G (W.upper a s) - 1) := by
  rw [shifts, Finsupp.linearCombination_single, one_smul, map_sub, map_smul,
    chain_basis, chain_basis]
  have h : MonoidAlgebra.of k G (FreeGroup.lift a (of t * W.subst (of (W.pre s)))) *
      MonoidAlgebra.of k G (FreeGroup.lift a (of t))⁻¹ =
      MonoidAlgebra.of k G (W.upper a s) := by
    rw [← map_mul, ← map_inv (FreeGroup.lift a), ← map_mul (FreeGroup.lift a), ← subst_post]
    rfl
  rw [subst_post, deriv_mul, deriv_inv, smul_neg, smul_smul, h, deriv_mul, deriv_of,
    lift_apply_of, Finsupp.smul_single_one, Finsupp.single_sub]
  abel

theorem chain_shifts (v : W.Pair →₀ k[G]) :
    chain k a W.subst (W.shifts k a v) = -Finsupp.single t (edge k (W.upper a) v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add v w hv hw =>
    rw [map_add, map_add, hv, hw, map_add, Finsupp.single_add, neg_add]
  | single s y =>
    rw [edge_single, ← Finsupp.smul_single_one s y, map_smul, map_smul, shift_step,
      smul_neg, Finsupp.smul_single, smul_eq_mul]

/-- Injectivity of the derivative change of basis. No finite-alphabet hypothesis
is needed, even for unbounded columns. -/
theorem chain_injective (hu : Injective (FreeGroup.lift (W.upper a))) :
    Injective (chain k a W.subst) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨u, v, rfl⟩ := W.decompose k a x
  rw [map_add, chain_initial, chain_shifts, ← sub_eq_add_neg, sub_eq_zero] at hx
  have he : (Finsupp.mapDomain Subtype.val u) t = 0 := by
    clear hx
    induction u using Finsupp.induction_linear with
    | zero => simp
    | add _ _ h h' => rw [Finsupp.mapDomain_add, Finsupp.add_apply, h, h', zero_add]
    | single j y =>
      rw [Finsupp.mapDomain_single, Finsupp.single_eq_of_ne (Ne.symm j.property)]
  rw [hx, Finsupp.single_eq_same] at he
  have hv : v = 0 := (injective_iff_map_eq_zero _).mp (edge_injective k _ hu) _ he
  rw [he, Finsupp.single_zero] at hx
  have hu : u = 0 := Finsupp.mapDomain_injective Subtype.val_injective
    (hx.trans Finsupp.mapDomain_zero.symm)
  rw [hu, hv, map_zero, map_zero, add_zero]

variable {W k} {r c : FreeGroup I} {v : FreeGroup W.Letter} {m : I}

/-- Rewriting preserves independence when freedom gives the relevant subgroup
embeddings in the interval group. -/
theorem independent (hf : ∀ b, Essential v b → FreeAway v b) (hv : W.Captures m v)
    (hc : W.subst v = c * r * c⁻¹) (hi : Independent k v) : Independent k r := by
  have he : FreeGroup.lift (W.upper (gen r)) =
      (into hc).comp ((proj v).comp (FreeGroup.map W.post)) := by
    refine FreeGroup.ext_hom _ _ fun s ↦ ?_
    rw [lift_apply_of, upper, lift_gen, MonoidHom.comp_apply, MonoidHom.comp_apply,
      FreeGroup.map.of, into_proj]
  have hj : Injective (FreeGroup.lift (W.upper (gen r))) := by
    rw [he]
    exact (into_injective hf hv hc).comp (post_free hf hv)
  intro z hz
  have hw : z * MonoidAlgebra.of k (Q r) (proj r c)⁻¹ = 0 := by
    apply hi.extend (into_injective hf hv hc)
    apply W.chain_injective k _ hj
    rw [map_smul, chain_rule k _ _ (b := into hc ∘ gen v) (by
      intro j
      rw [lift_gen]
      rfl), hc, deriv_conj k (show FreeGroup.lift (gen r) r = 1 by simp), lift_gen,
      smul_smul, mul_assoc, ← map_mul, inv_mul_cancel, map_one, mul_one, hz, map_zero]
  have h := congrArg (· * MonoidAlgebra.of k (Q r) (proj r c)) hw
  rwa [mul_assoc, ← map_mul, inv_mul_cancel, map_one, mul_one, zero_mul] at h

/-- The simultaneous induction step in the exponent-zero case. -/
theorem resultAt (ht : expSum t r = 0) (hv : W.Captures m v)
    (hc : W.subst v = c * r * c⁻¹) (h : Result k v) : ResultAt k r m := by
  have hf : ∀ b, Essential v b → FreeAway v b := fun b hb ↦ (h b hb).free
  obtain ⟨b, hb, _, _⟩ := hv.top
  exact ⟨freeAway hf hv ht hc, rootOrders hf hv hc (h b hb).orders,
    fun hr ↦ independent hf hv hc ((h b hb).indep (notPower hc hr))⟩

end Window

end

/-! ## Creating a zero exponent by powering and a Nielsen change

When two generators have nonzero exponent sums A and C, power the second by
A and change the first by a right factor involving the second. This cancels
the second exponent sum and preserves the hypotheses and conclusions needed
by the simultaneous induction.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u v

variable {I : Type u} {t m : I} {r : FreeGroup I}

namespace Root

/-- The quotient homomorphism associated to a substitution. -/
def push (σ : FreeGroup I →* FreeGroup I) (r : FreeGroup I) : Q r →* Q (σ r) :=
  desc ((proj (σ r)).comp σ) (proj_self _)

@[simp] theorem push_proj (σ : FreeGroup I →* FreeGroup I) (r x : FreeGroup I) :
    push σ r (proj r x) = proj (σ r) (σ x) := rfl

theorem push_injective {σ τ : FreeGroup I →* FreeGroup I} (h : LeftInverse τ σ)
    (r : FreeGroup I) : Injective (push σ r) := by
  let f := (proj r).comp τ
  have hf : f (σ r) = 1 := by rw [show f = _ from rfl, MonoidHom.comp_apply, h, proj_self]
  intro x y he
  obtain ⟨x, rfl⟩ := proj_surjective r x
  obtain ⟨y, rfl⟩ := proj_surjective r y
  have e := congrArg (desc f hf) he
  rw [push_proj, push_proj, desc_proj, desc_proj] at e
  exact (congrArg (proj r) (h x)).symm.trans (e.trans (congrArg (proj r) (h y)))

theorem notPower_map {σ τ : FreeGroup I →* FreeGroup I} (h : LeftInverse τ σ)
    (hr : NotPower r) : NotPower (σ r) := by
  intro x n hn hx
  exact hr (τ x) n hn (by rw [← map_pow, hx, h])

open Classical in
/-- A Nielsen substitution by a power. -/
def tilt (t m : I) (b : ℤ) : FreeGroup I →* FreeGroup I :=
  FreeGroup.lift fun j ↦ if j = m then of m * of t ^ b else of j

@[simp] theorem tilt_self (t m : I) (b : ℤ) :
    tilt t m b (of m) = of m * of t ^ b := by simp [tilt]

theorem tilt_ne {j : I} (hj : j ≠ m) (b : ℤ) : tilt t m b (of j) = of j := by simp [tilt, hj]

theorem tilt_left (ht : m ≠ t) (b : ℤ) : LeftInverse (tilt t m (-b)) (tilt t m b) := by
  have h : (tilt t m (-b)).comp (tilt t m b) = MonoidHom.id _ := by
    refine FreeGroup.ext_hom _ _ fun j ↦ ?_
    by_cases hj : j = m
    · subst j
      rw [MonoidHom.comp_apply, tilt_self, map_mul, map_zpow, tilt_ne ht.symm, tilt_self,
        zpow_neg, inv_mul_cancel_right, MonoidHom.id_apply]
    · simp [tilt_ne hj]
  exact fun x ↦ DFunLike.congr_fun h x

/-- Composite of powering and a Nielsen substitution. -/
def adjust (t m : I) (A B : ℤ) := (tilt t m B).comp (power t A)

theorem adjust_self (ht : m ≠ t) (A B : ℤ) : adjust t m A B (of t) = of t ^ A := by
  rw [adjust, MonoidHom.comp_apply, power_self, map_zpow, tilt_ne ht.symm]

theorem adjust_other (ht : m ≠ t) (A B : ℤ) :
    adjust t m A B (of m) = of m * of t ^ B := by
  rw [adjust, MonoidHom.comp_apply, power_ne t ht, tilt_self]

theorem adjust_ne {j : I} (ht : j ≠ t) (hm : j ≠ m) (A B : ℤ) :
    adjust t m A B (of j) = of j := by
  rw [adjust, MonoidHom.comp_apply, power_ne t ht, tilt_ne hm]

open Classical in
/-- Explicit exponents for the sparse substitution. -/
def sparse (t m : I) (A B : ℤ) (j : I) : ℤ := if j = t then A else if j = m then B else 0

theorem sparse_adjust (ht : m ≠ t) (A B : ℤ) :
    spread t (sparse t m A B) = adjust t m A B := by
  refine FreeGroup.ext_hom _ _ fun j ↦ ?_
  by_cases hj : j = t
  · subst j
    simp [sparse, adjust_self ht]
  rw [spread_ne t hj]
  by_cases hm : j = m
  · subst j
    simp [sparse, ht, adjust_other ht]
  · simp [sparse, hj, hm, adjust_ne hj hm]

theorem expSum_adjust (ht : m ≠ t) (A B : ℤ) (x : FreeGroup I) :
    expSum t (adjust t m A B x) = A * expSum t x + B * expSum m x := by
  induction x with
  | one => simp
  | of j =>
    by_cases hj : j = t
    · subst j
      simp [adjust_self ht, expSum_ne ht.symm]
    by_cases hm : j = m
    · subst j
      simp [adjust_other ht, expSum_ne ht]
    simp [adjust_ne hj hm, expSum_ne hj, expSum_ne hm]
  | inv_of _ h => rw [map_inv, expSum_inv, h, expSum_inv, expSum_inv]; ring
  | mul _ _ h h' => rw [map_mul, expSum_mul, h, h', expSum_mul, expSum_mul]; ring

theorem expSum_adjust_m (ht : m ≠ t) (A B : ℤ) (x : FreeGroup I) :
    expSum m (adjust t m A B x) = expSum m x := by
  induction x with
  | one => simp
  | of j =>
    by_cases hj : j = t
    · subst j
      simp [adjust_self ht, expSum_ne ht.symm]
    by_cases hm : j = m
    · subst j
      simp [adjust_other ht, expSum_ne ht.symm]
    rw [adjust_ne hj hm]
  | inv_of _ h => rw [map_inv, expSum_inv, h, expSum_inv]
  | mul _ _ h h' => rw [map_mul, expSum_mul, h, h', expSum_mul]

theorem adjust_zero (ht : m ≠ t) (x : FreeGroup I) :
    expSum t (adjust t m (expSum m x) (-expSum t x) x) = 0 := by
  rw [expSum_adjust ht]
  ring

theorem adjust_away (ht : m ≠ t) (A B : ℤ) {x : FreeGroup I} (hx : ¬ Occurs x m) :
    adjust t m A B x = power t A x ∧ ¬ Occurs (adjust t m A B x) m := by
  have he : adjust t m A B x = power t A x := by
    refine hom_congr _ _ fun j hj ↦ ?_
    by_cases h : j = t
    · subst j
      rw [adjust_self ht, power_self]
    have hm : j ≠ m := by rintro rfl; exact hx hj
    rw [adjust_ne h hm, power_ne t h]
  refine ⟨he, not_occurs_of_erase ?_⟩
  rw [he]
  refine hom_congr ((erase m).comp (power t A)) (power t A) fun j hj ↦ ?_
  rw [MonoidHom.comp_apply]
  by_cases h : j = t
  · subst j
    rw [power_self, map_zpow, erase_of_ne ht.symm]
  have hm : j ≠ m := by rintro rfl; exact hx hj
  rw [power_ne t h, erase_of_ne hm]

theorem adjust_injective (ht : m ≠ t) {A : ℤ} (ha : A ≠ 0) (B : ℤ) (x : FreeGroup I) :
    Injective (push (adjust t m A B) x) := by
  have h : push (adjust t m A B) x =
      (push (tilt t m B) (power t A x)).comp (inclusion t A x) := by
    refine MonoidHom.ext fun q ↦ ?_
    obtain ⟨x, rfl⟩ := proj_surjective _ q
    rfl
  rw [h]
  exact (push_injective (tilt_left ht B) _).comp (inclusion_injective ha t _)

/-- The full induction claim descends before powering and the Nielsen change. -/
theorem pull_result {k : Type v} [CommRing k] (ht : m ≠ t) (hm : expSum m r ≠ 0)
    (B : ℤ) (h : ResultAt k (adjust t m (expSum m r) B r) m) : ResultAt k r m := by
  refine ⟨?_, rootOrders_of_expSum hm, ?_⟩
  · intro x hx he
    obtain ⟨eq, hn⟩ := adjust_away ht (expSum m r) B hx
    apply power_injective hm t
    rw [map_one, ← eq]
    apply h.free _ hn
    rw [← push_proj, he, map_one]
  · intro hnp
    have hn := notPower_map (tilt_left ht B) (notPower hm t ht hm hnp)
    exact (h.indep hn).pullback (adjust_injective ht hm B r) (fun _ ↦ rfl)

end Root

end

/-! ## Magnus induction for one-relator groups

We prove freedom after dropping an essential generator, exact orders for
roots of the defining relation, and independence of all translates of its
lifted boundary in the absence of a proper power. The simultaneous induction
is on the reduced length, allowing arbitrary changes of alphabet.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

open TopologyByExample.PresentationHomology
open scoped MonoidAlgebra

universe u v

variable {I : Type u} {r : FreeGroup I} {m : I}
    (k : Type v) [CommRing k]

private theorem single_letter (hs : ∀ i, Occurs r i → i = m) :
    r = of m ^ expSum m r := by
  classical
  let f := FreeGroup.lift (fun i ↦ Multiplicative.ofAdd (if i = m then (1 : ℤ) else 0))
  have he : r = ((zpowersHom _ (of m)).comp f) r := by
    refine hom_congr (MonoidHom.id _) _ fun i hi ↦ ?_
    rw [MonoidHom.id_apply, hs i hi, MonoidHom.comp_apply]
    change of m = of m ^ expSum m (of m)
    rw [expSum_self, zpow_one]
  exact he

private theorem independent_letter (m : I) : Independent k (of m) := by
  intro z hz
  rw [deriv_of, Finsupp.smul_single_one] at hz
  exact Finsupp.single_eq_zero.mp hz

private theorem independent_inv (m : I) : Independent k (of m)⁻¹ := by
  intro z hz
  have he : proj (of m)⁻¹ (of m) = 1 := by
    have h := proj_self (of m)⁻¹
    rw [map_inv, inv_eq_one] at h
    exact h
  rw [deriv_inv, deriv_of, lift_gen, he, inv_one, map_one, one_smul, smul_neg,
    Finsupp.smul_single_one, neg_eq_zero] at hz
  exact Finsupp.single_eq_zero.mp hz

private theorem result_single (hm : Essential r m) (hs : ∀ i, Occurs r i → i = m) :
    ResultAt k r m := by
  have he := single_letter hs
  have hz : expSum m r ≠ 0 := by
    intro h
    exact hm.ne_one (he.trans (by rw [h, zpow_zero]))
  refine ⟨?_, rootOrders_of_expSum hz, ?_⟩
  · have hr : erase m r = 1 := by
      conv_lhs => rw [he]
      rw [map_zpow, erase_self, one_zpow]
    intro w hw h
    have h' := congrArg (desc (erase m) hr) h
    rwa [desc_proj, erase_fix hw, map_one] at h'
  · intro hn
    have h₁ : expSum m r < 2 := by
      by_contra! h
      apply hn (of m) (expSum m r).toNat (by omega)
      rw [← zpow_natCast, Int.toNat_of_nonneg (by omega), ← he]
    have h₂ : -2 < expSum m r := by
      by_contra! h
      apply hn (of m)⁻¹ (-expSum m r).toNat (by omega)
      rw [← zpow_natCast, Int.toNat_of_nonneg (by omega), zpow_neg, inv_zpow, inv_inv, ← he]
    rcases (show expSum m r = 1 ∨ expSum m r = -1 by omega) with h | h
    · rw [h, zpow_one] at he
      rw [he]
      exact independent_letter k m
    · rw [h, zpow_neg_one] at he
      rw [he]
      exact independent_inv k m

private theorem step_zero {t : I} {n : ℕ}
    (ih : ∀ (J : Type u) (x : FreeGroup J), len x < n → Result k x)
    (ht : expSum t r = 0) (hm : Essential r m)
    (hl : len (scan t r (0, 1)).2 < n) : ResultAt k r m := by
  obtain ⟨W, v, c, hv, hl', hc⟩ := Window.exists_rewriting ht hm
  exact Window.resultAt ht hv hc (ih _ v (hl'.trans_lt hl))

/-- Simultaneous induction for all nontrivial relators. -/
theorem result (r : FreeGroup I) : Result k r := by
  classical
  induction hn : len r using Nat.strong_induction_on generalizing I with
  | ind n ih =>
    intro m hm
    have ih' (J : Type u) (x : FreeGroup J) (h : len x < n) : Result k x :=
      ih (len x) h x rfl
    by_cases hs : ∀ i, Occurs r i → i = m
    · exact result_single k hm hs
    by_cases h₀ : ∃ t, Occurs r t ∧ expSum t r = 0
    · obtain ⟨t, ht, hz⟩ := h₀
      apply step_zero k ih' hz hm
      have h := len_scan_lt t (fun j ↦ if j = t then 1 else 0) ht
      rwa [spread_id, MonoidHom.id_apply, hn] at h
    push Not at hs
    obtain ⟨t, ht, htm⟩ := hs
    have hm' : m ≠ t := htm.symm
    have ha : expSum m r ≠ 0 := fun h ↦ h₀ ⟨m, hm.occurs, h⟩
    apply Root.pull_result hm' ha (-expSum t r)
    refine step_zero k ih' (Root.adjust_zero hm' r) (essential_of_expSum ?_) ?_
    · rwa [Root.expSum_adjust_m hm']
    · have h := len_scan_lt t (Root.sparse t m (expSum m r) (-expSum t r)) ht
      rwa [Root.sparse_adjust hm', hn] at h

/-- Magnus's Freiheitssatz for each letter of a cyclically reduced relation. -/
theorem freiheitssatz (hc : Cyclic r) (hm : Occurs r m) : FreeAway r m :=
  (result ℤ r m (essential_of_cyclic hc hm)).free

/-- Freiheitssatz in the form of a free generating family. -/
theorem freiheitssatz_injective (hm : Essential r m) :
    Injective ((proj r).comp (FreeGroup.map (Subtype.val : Col m → I))) :=
  (result ℤ r m hm).free.injective Subtype.val_injective (fun j ↦ j.property)

/-- Every root of a nontrivial defining word has exactly the prescribed order
in the one-relator group. -/
theorem order_root (hr : r ≠ 1) {x : FreeGroup I} {n : ℕ} (hn : n ≠ 0)
    (hx : x ^ n = r) : orderOf (proj r x) = n := by
  obtain ⟨i, hi⟩ := exists_essential hr
  refine Nat.dvd_antisymm (orderOf_dvd_iff_pow_eq_one.mpr ?_)
    ((result ℤ r i hi).orders hn hx _ (pow_orderOf_eq_one _))
  rw [← map_pow, hx, proj_self]

/-- A nontrivial relator which is not a proper power has independent translates
of its boundary over any commutative coefficient ring. -/
theorem independent (hr : r ≠ 1) (h : NotPower r) : Independent k r := by
  obtain ⟨i, hi⟩ := exists_essential hr
  exact (result k r i hi).indep h

/-- The degree-two differential of the presentation resolution is injective. -/
theorem boundary_injective (hr : r ≠ 1) (h : NotPower r) :
    Injective (boundary k (gen r) (fun _ : Unit ↦ r)) :=
  (independent k hr h).injective

end

end TopologyByExample.OneRelator
