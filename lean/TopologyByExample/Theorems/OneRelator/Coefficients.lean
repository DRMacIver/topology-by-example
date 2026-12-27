/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationHomology.Derivative
public import TopologyByExample.Theorems.OneRelator.Support
import Mathlib.Tactic.Group

/-!
# Adjoining roots and changing coefficients

Permutation representations describe a substitution that powers one letter.
Coset decomposition and the chain rule allow independent translates of a
relator boundary to be transferred along such changes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OneRelator

/-! ## Adjoining roots to generators in free presentations

A permutation action on the product of a residue space and a group realizes
roots of arbitrary elements without identifying any elements of that group.
A second action shows that powering one generator in a free word reflects
proper powers if another generator has nonzero exponent sum.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

universe u v

variable {I : Type u} {G : Type v} [Group G] {A : ℤ}
    (ha : A ≠ 0) (t : I)

namespace Root

/-- Residue classes, represented by Euclidean remainders. -/
abbrev Phase (A : ℤ) := {k : ℤ // k % A = k}

/-- The phase at which all generators act. -/
def origin (A : ℤ) : Phase A := ⟨0, rfl⟩

/-- Move by an integer, carrying the quotient to the group coordinate. -/
def move (A : ℤ) (g : G) (n : ℤ) (p : Phase A × G) : Phase A × G :=
  (⟨(p.1.val + n) % A, Int.emod_emod ..⟩, g ^ ((p.1.val + n) / A) * p.2)

include ha in
private theorem move_add (g : G) (n m : ℤ) (p : Phase A × G) :
    move A g (n + m) p = move A g n (move A g m p) := by
  let k := p.1.val
  have he : k + (n + m) = ((k + m) % A + n) + ((k + m) / A) * A := by
    have := Int.emod_add_ediv_mul (k + m) A
    omega
  apply Prod.ext
  · apply Subtype.ext
    change (k + (n + m)) % A = _
    rw [he, Int.add_mul_emod_self_right]
    rfl
  · change g ^ ((k + (n + m)) / A) * p.2 = _
    rw [he, Int.add_mul_ediv_right _ _ ha, zpow_add, mul_assoc]
    rfl

include ha in
private theorem div_zero (k : Phase A) : k.val / A = 0 := by
  have h := Int.emod_add_mul_ediv k.val A
  rw [k.property] at h
  exact (mul_eq_zero.mp (show A * (k.val / A) = 0 by omega)).resolve_left ha

include ha in
private theorem move_zero (g : G) (p : Phase A × G) : move A g 0 p = p := by
  apply Prod.ext
  · exact Subtype.ext (by simpa [move] using p.1.property)
  · simp [move, div_zero ha p.1]

/-- A jump by an integer, accumulating a factor of g whenever the phase wraps. -/
def jump (ha : A ≠ 0) (g : G) (n : ℤ) : Equiv.Perm (Phase A × G) where
  toFun := move A g n
  invFun := move A g (-n)
  left_inv p := by rw [← move_add ha, neg_add_cancel, move_zero ha]
  right_inv p := by rw [← move_add ha, add_neg_cancel, move_zero ha]

theorem jump_add (g : G) (n m : ℤ) :
    jump ha g (n + m) = jump ha g n * jump ha g m := by
  ext p : 1
  exact move_add ha g n m p

theorem jump_zpow (g : G) (n : ℤ) : (jump ha g 1) ^ n = jump ha g n := by
  induction n using Int.induction_on with
  | zero =>
    ext p : 1
    rw [zpow_zero]
    exact (move_zero ha g p).symm
  | succ n ih => rw [zpow_add, zpow_one, ih, jump_add]
  | pred n ih =>
    apply mul_right_cancel (b := jump ha g 1)
    rw [zpow_sub, zpow_one, ih, inv_mul_cancel_right, ← jump_add, sub_add_cancel]

theorem jump_full (g : G) (p : Phase A × G) :
    (jump ha g 1 ^ A) p = (p.1, g * p.2) := by
  rw [jump_zpow]
  change move A g A p = _
  apply Prod.ext
  · exact Subtype.ext (by simpa [move] using p.1.property)
  · change g ^ ((p.1.val + A) / A) * p.2 = g * p.2
    have he : (p.1.val + A) / A = p.1.val / A + 1 := by
      simpa using Int.add_mul_ediv_right p.1.val 1 ha
    rw [he, div_zero ha p.1, zero_add, zpow_one]

/-- A left translation chosen in each phase. -/
def translate (v : Phase A → G) : Equiv.Perm (Phase A × G) where
  toFun p := (p.1, v p.1 * p.2)
  invFun p := (p.1, (v p.1)⁻¹ * p.2)
  left_inv p := by simp
  right_inv p := by simp

/-- The faithful translation action, the same in all phases. -/
def uniform (A : ℤ) : G →* Equiv.Perm (Phase A × G) where
  toFun g := translate (fun _ ↦ g)
  map_one' := Equiv.ext fun p ↦ by simp [translate]
  map_mul' g h := Equiv.ext fun p ↦ by simp [translate, mul_assoc]

theorem uniform_injective (A : ℤ) : Injective (uniform (G := G) A) := by
  intro g h he
  simpa [uniform, translate] using DFunLike.congr_fun he (origin A, 1)

open Classical in
/-- Power the specified generator of a free group. -/
def power (A : ℤ) : FreeGroup I →* FreeGroup I :=
  FreeGroup.lift fun j ↦ if j = t then of t ^ A else of j

@[simp] theorem power_self : power t A (of t) = of t ^ A := by simp [power]

theorem power_ne {j : I} (h : j ≠ t) : power t A (of j) = of j := by simp [power, h]

open Classical in
/-- Representation with a chosen root for the distinguished generator. -/
def unpower (ha : A ≠ 0) (f : FreeGroup I →* G) :
    FreeGroup I →* Equiv.Perm (Phase A × G) :=
  FreeGroup.lift fun j ↦ if j = t then jump ha (f (of t)) 1 else uniform A (f (of j))

theorem unpower_power (f : FreeGroup I →* G) (x : FreeGroup I) :
    unpower t ha f (power t A x) = uniform A (f x) := by
  suffices he : (unpower t ha f).comp (power t A) = (uniform A).comp f from
    DFunLike.congr_fun he _
  apply FreeGroup.ext_hom
  intro i
  by_cases hi : i = t
  · subst i
    rw [MonoidHom.comp_apply, power_self, map_zpow, MonoidHom.comp_apply]
    have ht : unpower t ha f (of t) = jump ha (f (of t)) 1 := by simp [unpower]
    rw [ht]
    exact Equiv.ext (jump_full ha _)
  · simp [unpower, hi, power_ne]

include ha in
theorem power_injective : Injective (power t A) := by
  intro x y h
  apply uniform_injective A
  exact (unpower_power ha t (MonoidHom.id _) x).symm.trans
    ((congrArg (unpower t ha (MonoidHom.id _)) h).trans (unpower_power ha t _ _))

/-- The homomorphism to the one-relator group obtained by powering one generator. -/
def inclusion (A : ℤ) (r : FreeGroup I) : Q r →* Q (power t A r) :=
  desc ((proj (power t A r)).comp (power t A)) (proj_self _)

@[simp] theorem inclusion_proj (r x : FreeGroup I) :
    inclusion t A r (proj r x) = proj (power t A r) (power t A x) := rfl

include ha in
theorem inclusion_injective (r : FreeGroup I) : Injective (inclusion t A r) := by
  let f := unpower t ha (proj r)
  have h : f (power t A r) = 1 := by rw [show f = _ from rfl, unpower_power, proj_self, map_one]
  intro x y he
  obtain ⟨x, rfl⟩ := proj_surjective r x
  obtain ⟨y, rfl⟩ := proj_surjective r y
  have hh := congrArg (desc f h) he
  rw [inclusion_proj, inclusion_proj, desc_proj, desc_proj] at hh
  apply uniform_injective A
  rw [← unpower_power ha t, ← unpower_power ha t]
  exact hh

/-- The original word acts on phase zero. On the other phases retain only
the distinguished letter. -/
def visible (A : ℤ) (x : FreeGroup I) (j : Phase A) : FreeGroup I :=
  if j = origin A then x else of t ^ expSum t x

theorem visible_mul (x y : FreeGroup I) (j : Phase A) :
    visible t A (x * y) j = visible t A x j * visible t A y j := by
  simp only [visible, expSum_mul, zpow_add]
  split <;> rfl

/-- The diagonal action used to detect roots. -/
def diagonal (A : ℤ) : FreeGroup I →* Equiv.Perm (Phase A × FreeGroup I) where
  toFun x := translate (visible t A x)
  map_one' := by
    refine Equiv.ext fun ⟨j, w⟩ ↦ ?_
    change (j, visible t A 1 j * w) = (j, w)
    simp [visible]
  map_mul' x y := by
    refine Equiv.ext fun ⟨j, w⟩ ↦ ?_
    change (j, visible t A (x * y) j * w) = (j, visible t A x j * (visible t A y j * w))
    rw [visible_mul, mul_assoc]

open Classical in
/-- A rooted action that distinguishes the phase of the unchanged generators. -/
def marked (ha : A ≠ 0) : FreeGroup I →* Equiv.Perm (Phase A × FreeGroup I) :=
  FreeGroup.lift fun i ↦ if i = t then jump ha (of t) 1 else diagonal t A (of i)

theorem marked_power (x : FreeGroup I) :
    marked t ha (power t A x) = diagonal t A x := by
  suffices he : (marked t ha).comp (power t A) = diagonal t A from DFunLike.congr_fun he x
  apply FreeGroup.ext_hom
  intro j
  by_cases hj : j = t
  · subst j
    have ht : marked t ha (of t) = jump ha (of t) 1 := by simp [marked]
    rw [MonoidHom.comp_apply, power_self, map_zpow, ht]
    refine Equiv.ext fun ⟨j, w⟩ ↦ ?_
    rw [jump_full]
    simp [diagonal, translate, visible]
  · simp [marked, hj, power_ne]

private def right (A : ℤ) (x : G) : Equiv.Perm (Phase A × G) where
  toFun p := (p.1, p.2 * x)
  invFun p := (p.1, p.2 * x⁻¹)
  left_inv p := by simp
  right_inv p := by simp

private theorem marked_right (w x : FreeGroup I) :
    Commute (marked t ha w) (right A x) := by
  induction w with
  | one => rw [map_one]; exact Commute.one_left _
  | of j =>
    by_cases hj : j = t
    · subst j
      have ht : marked t ha (of t) = jump ha (of t) 1 := by simp [marked]
      rw [ht]
      exact Equiv.ext fun p ↦ Prod.ext rfl (mul_assoc _ _ _).symm
    · have h : marked t ha (of j) = diagonal t A (of j) := by simp [marked, hj]
      rw [h]
      exact Equiv.ext fun p ↦ Prod.ext rfl (mul_assoc _ _ _).symm
  | inv_of _ h => rw [map_inv]; exact h.inv_left
  | mul _ _ h h' => rw [map_mul]; exact h.mul_left h'

private theorem marked_at_zero (w x : FreeGroup I) :
    marked t ha w (origin A, x) =
      ((marked t ha w (origin A, 1)).1, (marked t ha w (origin A, 1)).2 * x) := by
  have h := DFunLike.congr_fun (marked_right ha t w x).eq (origin A, 1)
  simpa [right] using h

/-- A root preserves the distinguished phase, by comparison of exponent sums. -/
private theorem marked_fixed {w x : FreeGroup I} {m : I} (hm : m ≠ t)
    (hx : expSum m x ≠ 0) {n : ℕ} (he : w ^ n = power t A x) :
    (marked t ha w (origin A, 1)).1 = origin A := by
  let P := marked t ha w
  have hw : P ^ n = diagonal t A x := by rw [show P = marked t ha w from rfl, ← map_pow,
    he, marked_power]
  have hc : Commute P (diagonal t A x) := by rw [← hw]; exact Commute.self_pow _ _
  have hh := DFunLike.congr_fun hc.eq (origin A, 1)
  have hx' : diagonal t A x (origin A, 1) = (origin A, x) := by
    simp [diagonal, translate, visible]
  rw [Equiv.Perm.mul_apply, Equiv.Perm.mul_apply, hx', marked_at_zero ha t w] at hh
  by_contra hne
  let q := P (origin A, 1)
  have h : q.2 * x = visible t A x q.1 * q.2 := congrArg Prod.snd hh
  rw [visible, ite_eq_right (show q.1 ≠ origin A from hne)] at h
  have hs := congrArg (expSum m) h
  rw [expSum_mul, expSum_mul, expSum_zpow, expSum_ne hm.symm, mul_zero] at hs
  omega

private theorem marked_powers (w : FreeGroup I)
    (hf : (marked t ha w (origin A, 1)).1 = origin A) (n : ℕ) :
    (marked t ha w ^ n) (origin A, 1) =
      (origin A, (marked t ha w (origin A, 1)).2 ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', Equiv.Perm.mul_apply, ih, marked_at_zero, hf, pow_succ']

include ha in
/-- Powering a generator reflects proper powers in a word with nonzero
exponent sum at another generator. -/
theorem notPower {x : FreeGroup I} {m : I} (hm : m ≠ t) (hx : expSum m x ≠ 0)
    (h : NotPower x) : NotPower (power t A x) := by
  intro w n hn he
  have hf := marked_fixed ha t hm hx he
  apply h (marked t ha w (origin A, 1)).2 n hn
  have hs := marked_powers ha t w hf n
  rw [← map_pow, he, marked_power] at hs
  simpa [diagonal, translate, visible] using hs.symm

end Root

end

/-! ## Changing groups and changing free alphabets in Fox derivatives

Taking coefficients on any left coset commutes with right multiplication
by a subgroup-ring element. This transfers independence of a lifted relation
and independence of the edge columns of a free subgroup. A substitution
of words gives the usual chain rule.
-/

section

open Set Function
open FreeGroup hiding map_one map_inv map_mul map

open TopologyByExample.PresentationHomology
open scoped MonoidAlgebra

universe u v w

variable {I : Type u} {J : Type v} {G H : Type*} [Group G] [Group H]
    (k : Type w) [CommRing k]

section Cosets

variable {f : G →* H} (hf : Injective f) (s : H)

/-- Coefficients along one left coset of a subgroup. -/
def extract : k[H] →+ k[G] :=
  MonoidAlgebra.comapDomainAddMonoidHom (fun g ↦ s * f g)
    (fun _ _ h ↦ hf (mul_left_cancel h))

@[simp] theorem extract_apply (x : k[H]) (g : G) :
    (extract k hf s x).coeff g = x.coeff (s * f g) := rfl

/-- Right multiplication by a subgroup-ring element operates within each coset. -/
theorem extract_mul (x : k[H]) (y : k[G]) :
    extract k hf s (x * MonoidAlgebra.mapDomain f y) = extract k hf s x * y := by
  induction y using MonoidAlgebra.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [MonoidAlgebra.mapDomain_add, mul_add, map_add, ha, hb, mul_add]
  | single g c =>
    apply MonoidAlgebra.coeff_injective
    ext h
    rw [MonoidAlgebra.mapDomain_single, extract_apply, MonoidAlgebra.coeff_mul_single_apply,
      MonoidAlgebra.coeff_mul_single_apply, extract_apply, map_mul f, map_inv f, mul_assoc]

theorem zero_of_extract {x : k[H]} (hx : ∀ u, extract k hf u x = 0) : x = 0 := by
  apply MonoidAlgebra.coeff_injective
  ext h
  simpa using congrArg (fun a : k[G] ↦ a.coeff 1) (hx h)

theorem extract_edge (a : I → G) (x : I →₀ k[H]) :
    edge k a (Finsupp.mapRange.addMonoidHom (extract k hf s) x) =
      extract k hf s (edge k (f ∘ a) x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, map_add, hx, hy, map_add]
  | single i y =>
    change edge k a (Finsupp.mapRange _ (map_zero (extract k hf s)) (Finsupp.single i y)) = _
    rw [Finsupp.mapRange_single, edge_single, edge_single, ← extract_mul k hf s y]
    have h : MonoidAlgebra.mapDomain f (MonoidAlgebra.of k G (a i) - 1) =
        MonoidAlgebra.of k H ((f ∘ a) i) - 1 := by
      change MonoidAlgebra.mapDomainRingHom k f _ = _
      rw [map_sub, map_one, MonoidAlgebra.of_apply, MonoidAlgebra.of_apply,
        MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single]
      rfl
    rw [h]

theorem edge_free : Injective (edge k (FreeGroup.of : I → FreeGroup I)) := by
  have hp : Presents (FreeGroup.of : I → FreeGroup I) (fun _ : Empty ↦ 1) := by
    refine ⟨by rw [FreeGroup.lift_of_eq_id]; exact surjective_id, fun x ↦ ?_⟩
    have he : Set.range (fun _ : Empty ↦ (1 : FreeGroup I)) = ∅ := by
      ext; simp
    rw [he, Subgroup.normalClosure_empty, Subgroup.mem_bot, lift_of_apply]
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨v, rfl⟩ := (hp.exact_one k x).mp hx
  rw [Subsingleton.elim v 0, map_zero]

/-- Edges labelled by a free family have no finite nonzero cycle. -/
theorem edge_injective (a : I → H) (ha : Injective (FreeGroup.lift a)) :
    Injective (edge k a) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  ext i : 1
  refine zero_of_extract k ha fun s ↦ ?_
  have he : FreeGroup.lift a ∘ FreeGroup.of = a := by ext; simp
  have hw := extract_edge k ha s FreeGroup.of x
  rw [he, hx, map_zero] at hw
  have hu := (injective_iff_map_eq_zero _).mp (edge_free k) _ hw
  exact DFunLike.congr_fun hu i

end Cosets

section Change

variable (a : I → G) (b : I → H) (f : G →* H)

theorem map_domain_deriv (hf : ∀ i, f (a i) = b i) (x : FreeGroup I) (i : I) :
    MonoidAlgebra.mapDomain f (deriv k a x i) = deriv k b x i := by
  have he : f.comp (FreeGroup.lift a) = FreeGroup.lift b :=
    FreeGroup.ext_hom _ _ fun j ↦ by simp [hf]
  have ho (g) : MonoidAlgebra.mapDomain f (MonoidAlgebra.of k G g) =
      MonoidAlgebra.of k H (f g) := by
    rw [MonoidAlgebra.of_apply, MonoidAlgebra.of_apply, MonoidAlgebra.mapDomain_single]
  induction x with
  | one => simp
  | of j =>
    classical
    simp only [deriv_of, Finsupp.single_apply]
    split <;> simp
  | inv_of j hj =>
    rw [deriv_inv, deriv_inv, Finsupp.neg_apply, Finsupp.neg_apply, Finsupp.smul_apply,
      Finsupp.smul_apply, smul_eq_mul, smul_eq_mul]
    change MonoidAlgebra.mapDomainRingHom k f _ = _
    rw [map_neg, MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_mul, hj,
      ho, map_inv, ← MonoidHom.comp_apply, he]
  | mul x y hx hy =>
    rw [deriv_mul, deriv_mul, Finsupp.add_apply, Finsupp.add_apply, Finsupp.smul_apply,
      Finsupp.smul_apply, smul_eq_mul, smul_eq_mul, MonoidAlgebra.mapDomain_add,
      MonoidAlgebra.mapDomain_mul, hx, hy, ho, ← MonoidHom.comp_apply f, he]

/-- Substituting words sends each basis vector to the derivative of that word. -/
def chain (a : I → G) (σ : FreeGroup J →* FreeGroup I) :
    (J →₀ k[G]) →ₗ[k[G]] (I →₀ k[G]) :=
  Finsupp.linearCombination _ fun j ↦ deriv k a (σ (of j))

theorem chain_basis (σ : FreeGroup J →* FreeGroup I) (j : J) :
    chain k a σ (Finsupp.single j 1) = deriv k a (σ (of j)) := by
  rw [chain, Finsupp.linearCombination_single, one_smul]

theorem chain_rule (σ : FreeGroup J →* FreeGroup I) {b : J → G}
    (hb : ∀ j, FreeGroup.lift a (σ (of j)) = b j) (x : FreeGroup J) :
    chain k a σ (deriv k b x) = deriv k a (σ x) := by
  have he : (FreeGroup.lift a).comp σ = FreeGroup.lift b :=
    FreeGroup.ext_hom _ _ fun j ↦ by simpa using hb j
  have hw (w : FreeGroup J) : FreeGroup.lift a (σ w) = FreeGroup.lift b w :=
    DFunLike.congr_fun he w
  induction x with
  | one => simp
  | of j => rw [deriv_of, chain_basis]
  | inv_of j h => rw [map_inv, deriv_inv, deriv_inv, map_neg, map_smul, h, hw]
  | mul x y hx hy => rw [map_mul, deriv_mul, deriv_mul, map_add, map_smul, hx, hy, hw]

end Change

/-- No finite linear dependence among the translates of the lifted relator. -/
def Independent (r : FreeGroup I) : Prop :=
  ∀ z : k[Q r], z • deriv k (gen r) r = 0 → z = 0

/-- A single relation gives a presentation in the indexed notation of the
presentation resolution. -/
theorem presents (r : FreeGroup I) : Presents (gen r) (fun _ : Unit ↦ r) where
  onto := by rw [lift_gen]; exact proj_surjective _
  exact x := by
    rw [lift_gen, range_const]
    exact PresentedGroup.mk_eq_one_iff

variable {k} {r : FreeGroup I}

/-- Independence in the ambient group follows by taking coefficients on each
coset of the embedded one-relator group. -/
theorem Independent.extend (hr : Independent k r) {f : Q r →* H} (hf : Injective f)
    {z : k[H]} (hz : z • deriv k (f ∘ gen r) r = 0) : z = 0 := by
  refine zero_of_extract k hf fun s ↦ hr _ ?_
  ext i : 1
  rw [Finsupp.smul_apply, smul_eq_mul, ← extract_mul, map_domain_deriv k _ _ f
    (fun i ↦ show f (gen r i) = (f ∘ gen r) i from rfl)]
  have he : z * deriv k (f ∘ gen r) r i = 0 := DFunLike.congr_fun hz i
  rw [he, map_zero, Finsupp.zero_apply]

/-- Independence descends under a substitution inducing an embedding of quotients. -/
theorem Independent.pullback {σ : FreeGroup I →* FreeGroup J}
    (h : Independent k (σ r)) {f : Q r →* Q (σ r)} (hf : Injective f)
    (he : ∀ i, f (gen r i) = proj (σ r) (σ (of i))) : Independent k r := by
  intro z hz
  apply MonoidAlgebra.mapDomain_injective hf
  rw [MonoidAlgebra.mapDomain_zero]
  apply h
  have hh (i) : FreeGroup.lift (gen (σ r)) (σ (of i)) = (f ∘ gen r) i := by
    rw [lift_gen, ← he]
    rfl
  rw [← chain_rule k _ _ hh, ← map_smul]
  suffices MonoidAlgebra.mapDomain f z • deriv k (f ∘ gen r) r = 0 by rw [this, map_zero]
  ext i : 1
  rw [Finsupp.smul_apply, smul_eq_mul, ← map_domain_deriv k (gen r) (f ∘ gen r)
    f (fun _ ↦ rfl), ← MonoidAlgebra.mapDomain_mul]
  have hw : z * deriv k (gen r) r i = 0 := DFunLike.congr_fun hz i
  rw [hw, MonoidAlgebra.mapDomain_zero, Finsupp.zero_apply]

/-- Independence of the derivative implies injectivity of the presentation
boundary indexed by one relator. -/
theorem Independent.injective (h : Independent k r) :
    Injective (boundary k (gen r) (fun _ : Unit ↦ r)) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have he : x = Finsupp.single () (x ()) := by
    refine Finsupp.ext fun i ↦ ?_
    cases i
    rw [Finsupp.single_eq_same]
  rw [he, boundary_single] at hx
  rw [he, h _ hx, Finsupp.single_zero]

/-- Simultaneous claims for a fixed omitted letter. -/
structure ResultAt (k : Type w) [CommRing k] (r : FreeGroup I) (i : I) : Prop where
  free : FreeAway r i
  orders : RootOrders r
  indep : NotPower r → Independent k r

/-- Simultaneous claims in the induction on relator length. -/
def Result (k : Type w) [CommRing k] (r : FreeGroup I) : Prop :=
  ∀ i, Essential r i → ResultAt k r i

end

end TopologyByExample.OneRelator
