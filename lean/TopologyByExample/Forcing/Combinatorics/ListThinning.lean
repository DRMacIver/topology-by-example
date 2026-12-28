/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Finite.Powerset
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.Order.Filter.Finite
public import TopologyByExample.Forcing.Cardinals.Finite
public import TopologyByExample.Forcing.CohenSymmetry.Bounds
public import TopologyByExample.Forcing.Combinatorics.Axioms
import Mathlib.Data.Fintype.Powerset

/-!
# Thinning a set of coordinates against bounded lists

Let a transitive model contain an infinite set of coordinates, a family of functions whose values at
each coordinate form separated classes, and a list of boundedly many values for each coordinate. The
set of coordinates can be thinned inside the model so that only boundedly many members of the family
meet the lists infinitely often. For this, each coordinate gets a finite colour at each precision,
which records the initial segments of the members that meet its list, and a diagonal subsequence
makes the colours converge.

A finite bound can be read in the model even if the injection which witnesses it lies outside.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Finite prefix tests for bounded families

A coordinate has a finite colour at each precision. It records the initial
segments of members whose value at that coordinate is on the prescribed
list. We express equality of colours by a bounded formula. -/

namespace AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A : ZFSet.{u}}

/-- A hit at coordinate `m` by some member of `X` agreeing with `x` before `n`.
The graph formulation gives a bounded test even without typing `A`. -/
def Hit (X A n x m : ZFSet.{u}) : Prop :=
  ∃ t ∈ X, (∀ k ∈ n, ∃ i ∈ ZFSet.omega, ZFSet.pair k i ∈ x ∧ ZFSet.pair k i ∈ t) ∧
    ∃ v ∈ ZFSet.omega, ZFSet.pair m v ∈ t ∧
      ∃ B ∈ ran A, ZFSet.pair m B ∈ A ∧ v ∈ B

/-- Coordinates have the same colour if the same initial segments witness hits. -/
def Same (X A n m l : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, Hit X A n x m ↔ Hit X A n x l

/-- The existential prefix test is bounded-definable in the model. -/
theorem delta0_hit (hX : X ∈ M) (hA : A ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ Hit X A (ρ i) (ρ j) (ρ k) := by
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  exact Delta0Pred.bex_const ht hX
    ((Delta0Pred.ball ht (i + 1) (Delta0Pred.bex_const ht hw
      ((Delta0Pred.pair_mem ht hn 1 0 (j + 3)).and (Delta0Pred.pair_mem ht hn 1 0 2)))).and
    (Delta0Pred.bex_const ht hw ((Delta0Pred.pair_mem ht hn (k + 2) 0 1).and
      (Delta0Pred.bex_const ht (ran_mem hA)
        ((Delta0Pred.pair_mem_const ht hn hA (k + 3) 0).and (Delta0Pred.mem hn 1 0))))))

/-- The model can test equality of colours without naming any coding function. -/
theorem delta0_same (hX : X ∈ M) (hA : A ∈ M) (i j k : ℕ) :
    Delta0Pred M fun ρ ↦ Same X A (ρ i) (ρ j) (ρ k) :=
  Delta0Pred.ball_const trans hX ((delta0_hit hX hA (i + 1) 0 (j + 1)).iff
    (delta0_hit hX hA (i + 1) 0 (k + 1)))

omit [TransitiveModel M] in
private theorem mem_apply {x m : ZFSet.{u}} :
    x ∈ apply A m ↔ ∃ B ∈ ran A, ZFSet.pair m B ∈ A ∧ x ∈ B := by
  rw [apply, ZFSet.mem_sUnion]
  simp only [ZFSet.mem_sep, and_assoc]

/-- For functions on ω, the graph predicate describes equality on a prefix
followed by a hit on the given list. -/
theorem hit_iff (hsub : X ⊆ omegaFunsIn M) {x m n : ZFSet.{u}}
    (hx : x ∈ X) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Hit X A n x m ↔ ∃ t ∈ X, (∀ k ∈ n, apply t k = apply x k) ∧ apply t m ∈ apply A m := by
  have hf := (mem_omegaFunsIn.mp (hsub hx)).2
  constructor
  · rintro ⟨t, ht, he, v, -, hv, hB⟩
    have hg := (mem_omegaFunsIn.mp (hsub ht)).2
    refine ⟨t, ht, fun k hk ↦ ?_, ?_⟩
    · obtain ⟨i, -, hi, hi'⟩ := he k hk
      exact (apply_eq_of_mem (isFunction_of_isFunc hg) hi').trans
        (apply_eq_of_mem (isFunction_of_isFunc hf) hi).symm
    rw [apply_eq_of_mem (isFunction_of_isFunc hg) hv]
    exact mem_apply.mpr hB
  rintro ⟨t, ht, he, hv⟩
  have hg := (mem_omegaFunsIn.mp (hsub ht)).2
  refine ⟨t, ht, fun k hk ↦ ?_, _, apply_mem_codomain hg hm, graph hg hm, mem_apply.mp hv⟩
  have hk' := isOrdinal_omega.isTransitive _ hn hk
  exact ⟨_, apply_mem_codomain hf hk', graph hf hk', he k hk ▸ graph hg hk'⟩

end AgreementThin

/-! ### A diagonal subsequence in a transitive model

At stage `n`, thin an internal infinite set to satisfy a bounded-definable
relation at precision `n`. Internal recursion followed by taking minima
gives a single internal infinite set satisfying each relation on a tail. -/

namespace AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {S T : ZFSet.{u}}

omit [TransitiveModel M] in
private theorem exists_min (hi : IsInfiniteSubOmega T) :
    ∃ m ∈ T, ∀ k ∈ m, k ∉ T := by
  classical
  have h : ∃ i : ℕ, zfNat i ∈ T := by
    obtain ⟨m, hm, -⟩ := hi.2 _ ZFSet.omega_zero
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hm)
    exact ⟨i, hm⟩
  refine ⟨_, Nat.find_spec h, fun k hk hkT ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hi.1 hkT)
  exact Nat.find_min h (zfNat_mem_iff.mp hk) hkT

private theorem minima (hS : S ∈ M) (hi : IsInfiniteSubOmega S) {f : ZFSet.{u}}
    (hf : f ∈ funsIn M ZFSet.omega (powersetIn M S))
    (hdec : ∀ i j : ℕ, i ≤ j → apply f (zfNat j) ⊆ apply f (zfNat i))
    (hinf : ∀ i : ℕ, IsInfiniteSubOmega (apply f (zfNat i)))
    (hgt : ∀ i : ℕ, ∀ m ∈ apply f (zfNat (i + 1)), zfNat i ∈ m) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∀ n : ℕ, AlmostSubset T (apply f (zfNat (n + 1))) := by
  have hP := powersetIn_mem hS
  obtain ⟨hfm, hff⟩ := (mem_funsIn omega_mem hP).mp hf
  let P (m : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ q ∈ powersetIn M S,
    ZFSet.pair n q ∈ f ∧ m ∈ q ∧ ∀ k ∈ m, k ∉ q
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hd : Definable1 M P :=
    (Delta0Pred.bex_const ht hw (Delta0Pred.bex_const ht hP
      ((Delta0Pred.pair_mem_const ht hn hfm 1 0).and ((Delta0Pred.mem hn 2 0).and
        (Delta0Pred.ball ht 2 (Delta0Pred.mem hn 0 1).not))))).toDefinable
  refine ⟨ZFSet.sep P S, sep_mem_of_definable hd hS, ZFSet.sep_subset,
    ⟨fun _ hm ↦ hi.1 (ZFSet.mem_sep.mp hm).1, fun k hk ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m, hm, hmin⟩ := exists_min (hinf (i + 1))
    have hiP := apply_mem_codomain hff (zfNat_mem_omega (i + 1))
    exact ⟨m, ZFSet.mem_sep.mpr ⟨((mem_powersetIn hS).mp hiP).2 hm, _,
      zfNat_mem_omega (i + 1), _, hiP, graph hff (zfNat_mem_omega _), hm, hmin⟩, hgt i _ hm⟩
  obtain ⟨m, hm, -⟩ := exists_min (hinf (n + 1))
  refine ⟨m, (hinf _).1 hm, fun l hl hml ↦ ?_⟩
  obtain ⟨-, i, hi, q, -, hq, hlq, hmin⟩ := ZFSet.mem_sep.mp hl
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hq
  rcases le_total (n + 1) i with h | h
  · exact hdec _ _ h hlq
  exact (hmin m hml (hdec _ _ h hm)).elim

/-- A countable sequence of bounded-definable tests can all be met on
tails of one internal infinite subset if each test can be met after
thinning an arbitrary internal infinite subset. -/
theorem diagonal {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : ∀ i j k, Delta0Pred M fun ρ ↦ R (ρ i) (ρ j) (ρ k))
    (hS : S ∈ M) (hi : IsInfiniteSubOmega S)
    (hthin : ∀ p ∈ M, p ⊆ S → IsInfiniteSubOmega p → ∀ n ∈ ZFSet.omega,
      ∃ q ∈ M, q ⊆ p ∧ IsInfiniteSubOmega q ∧ (∀ m ∈ q, n ∈ m) ∧
        ∀ m ∈ q, ∀ l ∈ q, R n m l) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∀ n : ℕ, ∃ N : ℕ, ∀ i ≥ N, zfNat i ∈ T → ∀ j ≥ N, zfNat j ∈ T →
        R (zfNat n) (zfNat i) (zfNat j) := by
  let Step (n p q : ZFSet.{u}) := IsInfiniteSubOmega p → q ⊆ p ∧ IsInfiniteSubOmega q ∧
    (∀ m ∈ q, n ∈ m) ∧ ∀ m ∈ q, ∀ l ∈ q, R n m l
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hInf (i : ℕ) : Delta0Pred M (fun ρ ↦ IsInfiniteSubOmega (ρ i)) :=
    (Delta0Pred.ball ht i (Delta0Pred.mem_const hw 0)).and
      (Delta0Pred.ball_const ht hw (Delta0Pred.bex ht (i + 1) (Delta0Pred.mem hn 1 0)))
  have hdef : Definable3 M Step :=
    ((hInf 1).imp ((Delta0Pred.subset ht hn 2 1).and ((hInf 2).and
      ((Delta0Pred.ball ht 2 (Delta0Pred.mem hn 1 0)).and
        (Delta0Pred.ball ht 2 (Delta0Pred.ball ht 3 (hd 2 1 0))))))).toDefinable
  have hsp : S ∈ powersetIn M S := (mem_powersetIn hS).mpr ⟨hS, fun _ h ↦ h⟩
  have hex : ∀ n ∈ ZFSet.omega, ∀ p ∈ powersetIn M S, ∃ q ∈ powersetIn M S, Step n p q := by
    intro n hn p hp
    by_cases h : IsInfiniteSubOmega p
    · obtain ⟨hpm, hps⟩ := (mem_powersetIn hS).mp hp
      obtain ⟨q, hq, hqp, hy⟩ := hthin p hpm hps h n hn
      exact ⟨q, (mem_powersetIn hS).mpr ⟨hq, fun _ hx ↦ hps (hqp hx)⟩, fun _ ↦ ⟨hqp, hy⟩⟩
    exact ⟨p, hp, fun hi ↦ (h hi).elim⟩
  obtain ⟨f, hf, h0, hstep⟩ := exists_omega_chain_of_step (powersetIn_mem hS) hsp hdef hex
  have hinf (i : ℕ) : IsInfiniteSubOmega (apply f (zfNat i)) := by
    induction i with
    | zero => exact h0.symm ▸ hi
    | succ i ih => exact (hstep i ih).2.1
  have hdec (i j : ℕ) (h : i ≤ j) : apply f (zfNat j) ⊆ apply f (zfNat i) := by
    induction j, h using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hstep j (hinf j)).1 h)
  obtain ⟨T, hT, hTS, hTi, htail⟩ :=
    minima hS hi hf hdec hinf fun i ↦ (hstep i (hinf i)).2.2.1
  refine ⟨T, hT, hTS, hTi, fun n ↦ ?_⟩
  obtain ⟨N, hN, he⟩ := htail n
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
  exact ⟨N + 1, fun i hi hiT j hj hjT ↦ (hstep n (hinf n)).2.2.2 _
    (he _ hiT (zfNat_mem_iff.mpr hi)) _ (he _ hjT (zfNat_mem_iff.mpr hj))⟩

end AgreementThin

/-! ### Finite colours in an internal family

Bounded initial segments take only finitely many values. On an infinite set
of coordinates a colour occurs cofinally, and its entire class lies in the
model by separation. -/

namespace AgreementThin

open TransitiveModel CohenSymmetry Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A S : ZFSet.{u}}

theorem finite_colour (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i) (n : ℕ) (A : ZFSet.{u}) :
    ∃ c : ℕ → Set (Fin n → Fin n), ∀ i j, c i = c j →
      Same X A (zfNat n) (zfNat i) (zfNat j) := by
  let D := {x : ZFSet.{u} // x ∈ X}
  choose r hr using fun (x : D) (k : ℕ) ↦ mem_omega_iff.mp
    (apply_mem_codomain (mem_omegaFunsIn.mp (hsub x.property)).2 (zfNat_mem_omega k))
  have hlt (x : D) (k : Fin n) : r x k < n := by
    have h := hbd _ x.property _ (zfNat_mem_omega k)
    rw [hr, zfNat_subset_iff] at h
    exact lt_of_le_of_lt h k.isLt
  let p (x : D) (k : Fin n) : Fin n := ⟨r x k, hlt x k⟩
  let c (i : ℕ) := {s | ∃ x : D, p x = s ∧ apply x.val (zfNat i) ∈ apply A (zfNat i)}
  have he (i : ℕ) (x : D) :
      Hit X A (zfNat n) x.val (zfNat i) ↔ p x ∈ c i := by
    rw [hit_iff hsub x.property (zfNat_mem_omega i) (zfNat_mem_omega n)]
    constructor
    · rintro ⟨t, ht, htx, hm⟩
      refine ⟨⟨t, ht⟩, funext fun k ↦ Fin.ext ?_, hm⟩
      apply zfNat_injective.{u}
      exact ((hr ⟨t, ht⟩ k).symm.trans (htx _ (zfNat_mem_iff.mpr k.isLt))).trans (hr x k)
    rintro ⟨t, htx, hm⟩
    refine ⟨t.val, t.property, fun k hk ↦ ?_, hm⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
    have h : r t j = r x j := congrArg Fin.val (congrFun htx ⟨j, zfNat_mem_iff.mp hk⟩)
    rw [hr t, hr x, h]
  refine ⟨c, fun i j hij x hx ↦ ?_⟩
  rw [he i ⟨x, hx⟩, he j ⟨x, hx⟩, hij]

omit [TransitiveModel M] in
private theorem recurrent {α : Type*} [Finite α] (hS : IsInfiniteSubOmega S)
    (c : ℕ → α) : ∃ j : ℕ, ∃ᶠ i in atTop, zfNat i ∈ S ∧ c i = c j := by
  classical
  have hex : ∃ a, ∃ᶠ i in atTop, zfNat i ∈ S ∧ c i = a := by
    by_contra h
    have ha : ∀ᶠ i in atTop, ∀ a, ¬(zfNat i ∈ S ∧ c i = a) :=
      eventually_all.mpr fun a ↦ not_frequently.mp fun he ↦ h ⟨a, he⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp ha
    obtain ⟨m, hm, hkm⟩ := hS.2 _ (zfNat_mem_omega k)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hS.1 hm)
    exact hk i (zfNat_mem_iff.mp hkm).le (c i) ⟨hm, rfl⟩
  obtain ⟨a, ha⟩ := hex
  obtain ⟨j, -, rfl⟩ := ha.exists
  exact ⟨j, ha⟩

/-- Thin a set at one precision to a cofinal monochromatic subset in the model. -/
theorem homogeneous (hX : X ∈ M) (hA : A ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hS : S ∈ M) (hinf : IsInfiniteSubOmega S) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧ (∀ m ∈ T, n ∈ m) ∧
      ∀ m ∈ T, ∀ l ∈ T, Same X A n m l := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨c, hc⟩ := finite_colour hsub hbd n A
  obtain ⟨j, hj⟩ := recurrent hinf c
  let P (m : ZFSet.{u}) := zfNat n ∈ m ∧ Same X A (zfNat n) m (zfNat j)
  have hnat (i : ℕ) : zfNat.{u} i ∈ M := trans omega_mem (zfNat_mem_omega i)
  have hd : Definable1 M P :=
    ((Delta0Pred.const_mem (hnat n) 0).and
      (((delta0_same hX hA 1 2 0).spec (hnat j)).spec (hnat n))).toDefinable
  refine ⟨ZFSet.sep P S, sep_mem_of_definable hd hS, ZFSet.sep_subset,
    ⟨fun _ hm ↦ hinf.1 (ZFSet.mem_sep.mp hm).1, fun k hk ↦ ?_⟩,
    fun _ hm ↦ (ZFSet.mem_sep.mp hm).2.1, fun m hm l hl x hx ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨i, hi, hm, he⟩ := frequently_atTop'.mp hj (max n k)
    exact ⟨zfNat i, ZFSet.mem_sep.mpr ⟨hm, zfNat_mem_iff.mpr (by omega), hc _ _ he⟩,
      zfNat_mem_iff.mpr (by omega)⟩
  exact ((ZFSet.mem_sep.mp hm).2.2 x hx).trans ((ZFSet.mem_sep.mp hl).2.2 x hx).symm

end AgreementThin

/-! ### Bounding the number of frequent hits

On a diagonal subsequence, all sufficiently long initial segments of
a finite family of frequently hitting branches can be witnessed by hits
at one coordinate. The hereditary separation hypothesis turns these
simultaneous witnesses into different entries on the list. -/

namespace AgreementThin

open TransitiveModel CohenSymmetry Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X A T : ZFSet.{u}}

/-- Frequent hits along `T` by individual members of `X`. -/
def frequent (X A T : ZFSet.{u}) : Set ZFSet.{u} :=
  {x | x ∈ X ∧ ∃ᶠ i : ℕ in atTop, zfNat i ∈ T ∧ apply x (zfNat i) ∈ apply A (zfNat i)}

omit [TransitiveModel M] in
private theorem common_precision
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    {D : Set ZFSet.{u}} (hD : D.Finite) (hd : ∀ x ∈ D, x ∈ X) :
    ∃ n : ℕ, ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ∀ t ∈ X, ∀ u ∈ X,
      (∀ k ∈ zfNat n, apply t k = apply x k) → (∀ k ∈ zfNat n, apply u k = apply y k) →
      ∀ i : ℕ, n ≤ i → apply t (zfNat i) ≠ apply u (zfNat i) := by
  refine Eventually.exists (f := atTop) ((eventually_all_finite hD).mpr fun x hx ↦
    (eventually_all_finite hD).mpr fun y hy ↦ ?_)
  by_cases he : x = y
  · exact Eventually.of_forall fun _ h ↦ (h he).elim
  obtain ⟨k, hk, h⟩ := hsep x (hd x hx) y (hd y hy) he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact (eventually_gt_atTop k).mono fun n hkn _ t ht u hu htx huy i hni ↦
    h t ht u hu (htx _ (zfNat_mem_iff.mpr hkn)) (huy _ (zfNat_mem_iff.mpr hkn))
      _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr (hkn.le.trans hni))

/-- Any finite group of frequent hitters along a diagonal subsequence
injects into the common width of the lists. -/
theorem width {b : ZFSet.{u}} (hsub : X ⊆ omegaFunsIn M)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hi : IsInfiniteSubOmega T)
    (hdiag : ∀ n : ℕ, ∃ N : ℕ, ∀ i ≥ N, zfNat i ∈ T → ∀ j ≥ N, zfNat j ∈ T →
      Same X A (zfNat n) (zfNat i) (zfNat j))
    (hw : ∀ m ∈ T, HasInjectionIn M (apply A m) b)
    {D : Set ZFSet.{u}} (hD : D.Finite) (hd : D ⊆ frequent X A T) :
    ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D {i | i ∈ b} ∧ Set.InjOn f D := by
  obtain ⟨n, hn⟩ := common_precision hsep hD fun _ h ↦ (hd h).1
  obtain ⟨N, hN⟩ := hdiag n
  obtain ⟨m, hm, hj⟩ := hi.2 _ (zfNat_mem_omega (max n N))
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (hi.1 hm)
  have hnj := (le_max_left n N).trans (zfNat_mem_iff.mp hj).le
  have hNj := (le_max_right n N).trans (zfNat_mem_iff.mp hj).le
  have hex : ∀ x ∈ D, ∃ t ∈ X, (∀ k ∈ zfNat n, apply t k = apply x k) ∧
      apply t (zfNat j) ∈ apply A (zfNat j) := by
    intro x hx
    have hxX := (hd hx).1
    obtain ⟨i, hi, hit, he⟩ := frequently_atTop.mp (hd hx).2 N
    apply (hit_iff hsub hxX (zfNat_mem_omega j) (zfNat_mem_omega n)).mp
    apply (hN i hi hit j hNj hm x hxX).mp
    exact (hit_iff hsub hxX (zfNat_mem_omega i) (zfNat_mem_omega n)).mpr
      ⟨x, hxX, fun _ _ ↦ rfl, he⟩
  choose! t ht he hl using hex
  obtain ⟨g, -, hg, hg'⟩ := hw _ hm
  exact ⟨fun x ↦ apply g (apply (t x) (zfNat j)), fun x hx ↦ apply_mem_codomain hg (hl x hx),
    fun x hx y hy h ↦ by
      by_contra hne
      change apply g (apply (t x) (zfNat j)) = apply g (apply (t y) (zfNat j)) at h
      apply hn x hx y hy hne _ (ht x hx) _ (ht y hy) (he x hx) (he y hy) _ hnj
      exact hg' _ (hl x hx) _ (hl y hy) _ (apply_mem_codomain hg (hl y hy))
        (h ▸ graph hg (hl x hx)) (graph hg (hl y hy))⟩

end AgreementThin

/-! ### Realising a finite bound in a transitive model

An external family whose finite subfamilies all inject into a fixed finite
ordinal is itself finite. Both the family and an injection are realised in
the model as soon as the individual members belong to it. -/

namespace AgreementThin

open TransitiveModel CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M]

omit [TransitiveModel M] in
private theorem finite_of_bounded {C B : Set ZFSet.{u}} (hB : B.Finite)
    (h : ∀ D : Set ZFSet.{u}, D.Finite → D ⊆ C →
      ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D B ∧ Set.InjOn f D) : C.Finite := by
  by_contra hc
  obtain ⟨s, hs, hs'⟩ := Set.Infinite.exists_subset_card_eq hc (hB.toFinset.card + 1)
  obtain ⟨f, hf, hi⟩ := h s s.finite_toSet hs
  have hle : s.card ≤ hB.toFinset.card :=
    Finset.card_le_card_of_injOn f (by simpa using hf) hi
  omega

/-- A bound on all finite subfamilies by one finite ordinal is witnessed
by an injection internal to the model. -/
theorem realise_bounded {C : Set ZFSet.{u}} {b : ZFSet.{u}}
    (hC : C ⊆ M) (hb : b ∈ ZFSet.omega)
    (h : ∀ D : Set ZFSet.{u}, D.Finite → D ⊆ C →
      ∃ f : ZFSet.{u} → ZFSet.{u}, Set.MapsTo f D {i | i ∈ b} ∧ Set.InjOn f D) :
    ∃ c ∈ M, (∀ x, x ∈ c ↔ x ∈ C) ∧ HasInjectionIn M c b := by
  have hf : Set.Finite {i | i ∈ b} := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hb
    refine ((Set.finite_lt_nat n).image zfNat).subset ?_
    intro i hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
    exact ⟨i, zfNat_mem_iff.mp hi, rfl⟩
  have hfin := finite_of_bounded hf h
  obtain ⟨f, hf, hi⟩ := h C hfin (Set.Subset.refl _)
  obtain ⟨c, hc, -, he⟩ := exists_isFiniteIn_of_finite hfin hC
  have hgraph := hfin.image fun x ↦ ZFSet.pair x (f x)
  have hbM : b ∈ M := trans omega_mem hb
  obtain ⟨g, hg, -, hge⟩ := exists_isFiniteIn_of_finite hgraph (by
    rintro _ ⟨x, hx, rfl⟩
    exact pair_mem (hC hx) (trans hbM (hf hx)))
  have hu (x y : ZFSet.{u}) (hxy : ZFSet.pair x y ∈ g) : y = f x := by
    obtain ⟨a, -, ha⟩ := (hge _).mp hxy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ha
    rfl
  refine ⟨c, hc, he, g, hg, ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨f x, ?_, hu x⟩⟩, ?_⟩
  · obtain ⟨x, hx, rfl⟩ := (hge _).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨(he x).mpr hx, hf hx⟩
  · exact (hge _).mpr ⟨x, (he _).mp hx, rfl⟩
  exact fun x hx y hy z _ hxz hyz ↦
    hi ((he _).mp hx) ((he _).mp hy) ((hu x z hxz).symm.trans (hu y z hyz))

end AgreementThin

/-! ### Internal thinning against bounded lists

Thin a set of coordinates so that only boundedly many members of a
family with separated coordinate classes meet a prescribed list infinitely often.
All choices of sets and the injection witnessing the bound belong to
the given transitive model. -/

namespace AgreementThin

open TransitiveModel Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X S A : ZFSet.{u}}

/-- Suppose distinct members of `X` admit a separating coordinate such
that their entire coordinate classes differ at all later coordinates.
A list of width at most `b` then has at most `b` frequent hitters after
passing to an infinite subset of the coordinates in the model. -/
theorem thin {b : ZFSet.{u}} (hX : X ∈ M) (hsub : X ⊆ omegaFunsIn M)
    (hbd : ∀ x ∈ X, ∀ i ∈ ZFSet.omega, apply x i ⊆ i)
    (hsep : ∀ x ∈ X, ∀ y ∈ X, x ≠ y → ∃ k ∈ ZFSet.omega, ∀ t ∈ X, ∀ u ∈ X,
      apply t k = apply x k → apply u k = apply y k →
      ∀ i ∈ ZFSet.omega, k ⊆ i → apply t i ≠ apply u i)
    (hS : S ∈ M) (hinf : IsInfiniteSubOmega S) (hA : A ∈ M) (hb : b ∈ ZFSet.omega)
    (hw : ∀ m ∈ S, HasInjectionIn M (apply A m) b) :
    ∃ T ∈ M, T ⊆ S ∧ IsInfiniteSubOmega T ∧
      ∃ C ∈ M, C ⊆ X ∧ HasInjectionIn M C b ∧
        ∀ x ∈ X, x ∉ C → ∃ N ∈ ZFSet.omega, ∀ m ∈ T, N ⊆ m → apply x m ∉ apply A m := by
  obtain ⟨T, hT, hTS, hTi, hd⟩ := diagonal (R := Same X A) (delta0_same hX hA) hS hinf
    fun _ hp _ hi _ hn ↦ homogeneous hX hA hsub hbd hp hi hn
  have hC : frequent X A T ⊆ M := fun _ h ↦ trans hX h.1
  obtain ⟨C, hcm, he, hc⟩ := realise_bounded hC hb
    fun _ ↦ width hsub hsep hTi hd (fun _ hm ↦ hw _ (hTS hm))
  refine ⟨T, hT, hTS, hTi, C, hcm, fun _ h ↦ ((he _).mp h).1, hc, fun x hx hxC ↦ ?_⟩
  have hv : ¬ ∃ᶠ i : ℕ in atTop, zfNat i ∈ T ∧ apply x (zfNat i) ∈ apply A (zfNat i) :=
    fun h ↦ hxC ((he x).mpr ⟨hx, h⟩)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hv)
  refine ⟨_, zfNat_mem_omega N, fun m hm hnm hhit ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hTi.1 hm)
  exact hN i (zfNat_subset_iff.mp hnm) ⟨hm, hhit⟩

end AgreementThin

/-! ### Finite lists descend to the ground model

For a list contained in a finite ordinal, any witness to the
width bound yields a ground-model witness, even if the original list
and the injection were given in an extension. -/

namespace AgreementSlalom

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

variable {k b a : ZFSet.{u}}

/-- Possible lists when the next generic entry is `k` and the width
bound is `b`. -/
def lists (M : Set ZFSet.{u}) [TransitiveModel M] (k b : ZFSet.{u}) : Set ZFSet.{u} :=
  {a | a ∈ powersetIn M ZFSet.omega ∧ a ⊆ insert k k ∧ HasInjectionIn M a b}

/-- The family of possible lists is externally finite. -/
theorem finite_lists (hk : k ∈ ZFSet.omega) : (lists M k b).Finite := by
  have hf : Set.Finite {x | x ∈ insert k k} := by
    obtain ⟨n, he⟩ := mem_omega_iff.mp (ZFSet.omega_succ hk)
    rw [he]
    refine ((Set.finite_lt_nat n).image zfNat).subset ?_
    intro x hx
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
    exact ⟨i, zfNat_mem_iff.mp hx, rfl⟩
  let f (a : ZFSet.{u}) := {x | x ∈ a}
  refine hf.powerset.of_injOn (f := f) ?_ ?_
  · intro a ha
    exact Set.mem_powerset (fun _ hx ↦ ha.2.1 hx)
  exact fun _ _ _ _ he ↦ ZFSet.ext (Set.ext_iff.mp he)

/-- Lists bounded by `k` and of width at most `b` descend from any
model containing a witnessing injection into the finite ordinal `b`. -/
theorem mem_lists {N : Set ZFSet.{u}} (hk : k ∈ ZFSet.omega)
    (hb : b ∈ ZFSet.omega) (ha : a ⊆ insert k k) (hi : HasInjectionIn N a b) :
    a ∈ lists M k b := by
  obtain ⟨f, -, hf⟩ := hi
  have hw : a ⊆ ZFSet.omega := fun _ hx ↦
    isOrdinal_omega.isTransitive _ (ZFSet.omega_succ hk) (ha hx)
  have hm : {x | x ∈ a} ⊆ M := fun _ hx ↦ trans omega_mem (hw hx)
  obtain ⟨c, hc, he, hcb⟩ := AgreementThin.realise_bounded hm hb fun _ _ hd ↦
    ⟨apply f, fun _ hx ↦ apply_mem_codomain hf.1 (hd hx),
      fun _ hx _ hy h ↦ hf.apply_inj (hd hx) (hd hy) h⟩
  have hca : c = a := ZFSet.ext he
  subst c
  exact ⟨(mem_powersetIn omega_mem).mpr ⟨hc, hw⟩, ha, hcb⟩

end AgreementSlalom

end TopologyByExample.Forcing
