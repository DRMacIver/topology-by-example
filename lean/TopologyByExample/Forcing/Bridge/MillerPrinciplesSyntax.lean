/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax
import TopologyByExample.Forcing.Layer007

/-!
# Closed sentences for the Miller principles

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSyntax

open PureDelta0 SparseAgreementIn TransitiveModel

/-- A condition on a transitive set and six sets. -/
public abbrev Body :=
  Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop

private def Expanded (E : Body.{u}) (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ κ ∈ T, PureFormula.AlephAt T w κ ∧
    ∃ P ∈ T, (∀ x ∈ T, x ∈ P ↔ x ⊆ w) ∧
    ∃ W ∈ T, (∀ f ∈ T, f ∈ W ↔ ZFSet.IsFunc w w f) ∧
    ∃ S ∈ T, (∀ a ∈ T, a ∈ S ↔ ZFSet.IsFunc w P a) ∧
    ∃ Q ∈ T, (∀ B ∈ T, B ∈ Q ↔ B ⊆ W) ∧ E T w κ P W S Q

/-- The condition `E` is given by a pure formula. -/
@[expose] public def Expressible (E : Body.{u}) : Prop :=
  PureFormula fun T ρ ↦ E T (ρ 5) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0)

private theorem expanded_def {E : Body.{u}} (hE : Expressible E) :
    PureFormula (fun T _ ↦ Expanded E T) := by
  have q := (PureFormula.all ((mem 0 1).iff (subset 0 3)).toPureFormula).and
    (show PureFormula _ from hE)
  have s := (PureFormula.all ((mem 0 1).iff (isFunc 5 3 0)).toPureFormula).and (PureFormula.ex q)
  have w := (funs_def 3 0).and (PureFormula.ex s)
  have p := (PureFormula.all ((mem 0 1).iff (subset 0 3)).toPureFormula).and (PureFormula.ex w)
  exact PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and (PureFormula.ex p))))

private theorem identify {T : Set ZFSet.{u}} [TransitiveModel T]
    {P : ZFSet.{u} → Prop} {A B : ZFSet.{u}} (ha : A ∈ T)
    (h : ∀ x ∈ T, x ∈ A ↔ P x) (hb : ∀ x, x ∈ B ↔ x ∈ T ∧ P x) : A = B := by
  ext x
  rw [hb]
  exact ⟨fun hx ↦ ⟨trans ha hx, (h _ (trans ha hx)).mp hx⟩,
    fun ⟨hx, hp⟩ ↦ (h _ hx).mpr hp⟩

/-- The condition `E` for `ω`, `ω₁`, the sets of naturals, the functions on `ω`, the sequences of
sets of naturals and the families of functions of the model `T`. -/
@[expose] public def Interpreted (E : Body.{u}) (T : Set ZFSet.{u}) [TransitiveModel T] : Prop :=
  E T ZFSet.omega (aleph1In T) (powersetIn T ZFSet.omega) (omegaFunsIn T)
    (funsIn T ZFSet.omega (powersetIn T ZFSet.omega)) (powersetIn T (omegaFunsIn T))

private theorem expanded_iff (E : Body.{u}) (T : Set ZFSet.{u}) [TransitiveModel T] :
    Expanded E T ↔ Interpreted E T := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have hp := powersetIn_mem hw
  have hf : omegaFunsIn T ∈ T := omegaFunsIn_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, P, hP, ep, W, hW, ew, S, hS, es, Q, hQ, eq, h⟩
    have ek : κ = aleph1In T := eq_cardSuccIn_of_char hw ho hn hm
    rw [ek] at h
    rw [identify hP ep (fun _ ↦ mem_powersetIn hw)] at h es
    rw [identify hW ew (fun _ ↦ mem_omegaFunsIn)] at h eq
    rw [identify hS es (fun _ ↦ mem_funsIn hw hp), identify hQ eq (fun _ ↦ mem_powersetIn hf)] at h
    exact h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hβ ↦ hasInjectionIn_of_mem_cardSuccIn hw hβ⟩,
      _, hp, fun _ hx ↦ by rw [mem_powersetIn hw, and_iff_right hx],
      _, hf, fun _ hx ↦ by rw [mem_omegaFunsIn, and_iff_right hx],
      _, funsIn_mem hw hp, fun _ hx ↦ by rw [mem_funsIn hw hp, and_iff_right hx],
      _, powersetIn_mem hf, fun _ hx ↦ by rw [mem_powersetIn hf, and_iff_right hx], h⟩

public theorem closed {E : Body.{0}} (hE : Expressible E)
    (P : ∀ T : Set ZFSet.{0}, ∀ [TransitiveModel T], Prop)
    (hp : ∀ (T : Set ZFSet.{0}) [TransitiveModel T], Interpreted E T ↔ P T) :
    ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ P M) := by
  obtain ⟨φ, hφ⟩ := (expanded_def hE).exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded E M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans
    ((expanded_iff E M).trans (hp M))

/-- `b` is an unbounded subset of `w`. -/
@[expose] public def InfiniteAt (w b : ZFSet.{u}) : Prop :=
  b ⊆ w ∧ ∀ k ∈ w, ∃ n ∈ b, k ∈ n

public theorem infinite_def (w b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ InfiniteAt (ρ w) (ρ b)) :=
  (subset b w).and (ball w (bex (b + 1) (mem 1 0)))

private theorem disjoint_def (b x : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ b ∩ ρ x = ∅) := by
  refine (ball b (mem 0 (x + 1)).not).of_iff fun ρ ↦ ?_
  constructor
  · intro h
    ext y
    rw [ZFSet.mem_inter]
    exact ⟨fun ⟨hb, hx⟩ ↦ (h _ hb hx).elim, fun hy ↦ (ZFSet.notMem_empty _ hy).elim⟩
  exact fun he y hy hx ↦ ZFSet.notMem_empty y (he ▸ ZFSet.mem_inter.mpr ⟨hy, hx⟩)

private def Reaping : Body.{u} := fun T w κ P _ _ _ ↦
  ∃ B ∈ T, HasInjectionIn T B κ ∧ (∀ b ∈ B, InfiniteAt w b) ∧
    ∀ x ∈ P, ∃ b ∈ B, b ⊆ x ∨ b ∩ x = ∅

private theorem reaping_def : Expressible Reaping.{u} :=
  PureFormula.ex ((PureFormula.hasInjectionIn 0 5).and
    ((ball 0 (infinite_def 7 0)).and (ball 4 (bex 1 ((subset 0 1).or
      (disjoint_def 0 1))))).toPureFormula)

/-- All members of `b` above some number belong to `a`. -/
@[expose] public def AlmostAt (w b a : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ n ∈ b, k ∈ n → n ∈ a

public theorem almost_def (w b a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ AlmostAt (ρ w) (ρ b) (ρ a)) :=
  bex w (ball (b + 1) ((mem 1 0).imp (mem 0 (a + 2))))

private def IntervalsAt (w f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ w, ∃ n ∈ w, k ⊆ n ∧ ∀ v ∈ w, ZFSet.pair n v ∈ f →
    ∀ i ∈ w, n ⊆ i → i ⊆ v → i ∈ a

private theorem intervals_def (w f a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IntervalsAt (ρ w) (ρ f) (ρ a)) :=
  ball w (bex (w + 1) ((subset 1 0).and (ball (w + 2)
    ((pair_mem 1 0 (f + 3)).imp (ball (w + 3)
      ((subset 2 0).imp ((subset 0 1).imp (mem 0 (a + 4)))))))))

private def Grouping : Body.{u} := fun T w κ P W _ _ ↦
  ∀ D ∈ T, HasInjectionIn T D κ →
    (∀ d ∈ D, d ⊆ P ∧ ∀ f ∈ W, ∃ a ∈ d, IntervalsAt w f a) →
    ∃ b ∈ T, InfiniteAt w b ∧ ∀ d ∈ D, ∃ a ∈ d, AlmostAt w b a

private theorem grouping_def : Expressible Grouping.{u} :=
  PureFormula.all ((PureFormula.hasInjectionIn 0 5).imp
    ((ball 0 ((subset 0 5).and (ball 4 (bex 1 (intervals_def 9 1 0))))).toPureFormula.imp
      (PureFormula.ex ((infinite_def 7 0).and (ball 1 (bex 0
        (almost_def 9 2 0)))).toPureFormula)))

private theorem grouping_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    Interpreted Grouping T ↔ MillerGroupingIn T := by
  refine forall_congr' fun D ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
    imp_congr ?_ Iff.rfl
  refine forall_congr' fun d ↦ imp_congr_right fun _ ↦ and_congr_right fun _ ↦
    forall_congr' fun f ↦ imp_congr_right fun hf ↦ exists_congr fun a ↦
    and_congr_right fun _ ↦ forall_congr' fun k ↦ imp_congr_right fun _ ↦
    exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦ ?_
  exact output_iff (mem_omegaFunsIn.mp hf).2 hn
    (fun v ↦ ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ v → i ∈ a)

private def HitAt (w P d x a b n : ZFSet.{u}) : Prop :=
  ∀ u ∈ w, ZFSet.pair n u ∈ b → ∀ v ∈ w, ZFSet.pair n v ∈ d →
    ∀ y ∈ P, ZFSet.pair n y ∈ a → u ∈ v ∧ ∀ i ∈ u, (i ∈ x ↔ i ∈ y)

private theorem hit_def (w P d x a b n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      HitAt (ρ w) (ρ P) (ρ d) (ρ x) (ρ a) (ρ b) (ρ n)) :=
  ball w ((pair_mem (n + 1) 0 (b + 1)).imp
    (ball (w + 1) ((pair_mem (n + 2) 0 (d + 2)).imp
      (ball (P + 2) ((pair_mem (n + 3) 0 (a + 3)).imp
        ((mem 2 1).and (ball 2 ((mem 0 (x + 4)).iff (mem 0 1)))))))))

private def Approximation : Body.{u} := fun T w κ P W S Q ↦
  ∀ F ∈ T, ZFSet.IsFunc S Q F →
    (∀ a ∈ S, ∀ B ∈ Q, ZFSet.pair a B ∈ F → HasInjectionIn T B κ) →
    ∃ d ∈ W, ∀ x ∈ P, ∃ a ∈ S, ∀ B ∈ Q, ZFSet.pair a B ∈ F →
      ∀ b ∈ B, ∃ n ∈ w, HitAt w P d x a b n

private theorem approximation_def : Expressible Approximation.{u} :=
  PureFormula.all ((isFunc 2 1 0).toPureFormula.imp
    ((PureFormula.ball 2 (PureFormula.ball 2
      ((pair_mem 1 0 2).toPureFormula.imp (PureFormula.hasInjectionIn 0 7)))).imp
      (bex 3 (ball 5 (bex 4 (ball 4 ((pair_mem 1 0 4).imp
        (ball 0 (bex 11 (hit_def 12 10 5 4 3 1 0)))))))).toPureFormula))

public theorem value_iff {x y f i : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) (hi : i ∈ x)
    (P : ZFSet.{u} → Prop) :
    (∀ v ∈ y, ZFSet.pair i v ∈ f → P v) ↔ P (apply f i) := by
  refine ⟨fun h ↦ h _ (apply_mem_codomain hf hi) ?_, fun h v _ hv ↦ ?_⟩
  · exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
  exact (apply_eq_of_mem (isFunction_of_isFunc hf) hv) ▸ h

private theorem hit_iff {w P d x a b n : ZFSet.{u}} (hd : ZFSet.IsFunc w w d)
    (ha : ZFSet.IsFunc w P a) (hb : ZFSet.IsFunc w w b) (hn : n ∈ w) :
    HitAt w P d x a b n ↔
      apply b n ∈ apply d n ∧ ∀ i ∈ apply b n, (i ∈ x ↔ i ∈ apply a n) := by
  unfold HitAt
  rw [value_iff hb hn, value_iff hd hn, value_iff ha hn]

private theorem approximation_iff (T : Set ZFSet.{u}) [TransitiveModel T] :
    Interpreted Approximation T ↔ MillerApproximationIn T := by
  have hw : ZFSet.omega.{u} ∈ T := omega_mem
  have hp := powersetIn_mem hw
  have hf : omegaFunsIn T ∈ T := omegaFunsIn_mem
  unfold Interpreted Approximation MillerApproximationIn
  refine forall_congr' fun F ↦ imp_congr_right fun _ ↦ imp_congr_right fun hF ↦ imp_congr ?_ ?_
  · exact forall_congr' fun a ↦ imp_congr_right fun ha ↦
      value_iff hF ha (fun B ↦ HasInjectionIn T B (aleph1In T))
  refine exists_congr fun d ↦ and_congr_right fun hd ↦ forall_congr' fun x ↦
    imp_congr_right fun _ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦ ?_
  rw [value_iff hF ha]
  have hsub := ((mem_powersetIn hf).mp (apply_mem_codomain hF ha)).2
  exact forall_congr' fun b ↦ imp_congr_right fun hb ↦ exists_congr fun n ↦
    and_congr_right fun hn ↦ hit_iff (mem_omegaFunsIn.mp hd).2
      ((mem_funsIn hw hp).mp ha).2 (mem_omegaFunsIn.mp (hsub hb)).2 hn

end TopologyByExample.Forcing.MillerSyntax

namespace TopologyByExample.Forcing

open MillerSyntax

/-- A closed sentence for internal reaping by at most ℵ₁ infinite sets. -/
public theorem MillerReapingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerReapingIn M) :=
  closed reaping_def MillerReapingIn (fun _ ↦ Iff.rfl)

/-- A closed sentence for the internal grouping principle. -/
public theorem MillerGroupingIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerGroupingIn M) :=
  closed grouping_def MillerGroupingIn grouping_iff

/-- A closed sentence for approximation by matching finite prefixes. -/
public theorem MillerApproximationIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ MillerApproximationIn M) :=
  closed approximation_def MillerApproximationIn approximation_iff

end TopologyByExample.Forcing
