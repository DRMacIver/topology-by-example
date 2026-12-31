/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Cardinality
public import TopologyByExample.Forcing.Iteration.FiniteSupport
public import TopologyByExample.Forcing.RandomSouslin.Cross

/-!
# Finite sets of probably unrelated points

For a name for a relation on `ω₁`, a finite sequence of countable ordinals is acceptable
if, for each term `a`, some condition below `p₀` of more than half its measure forces
that no smaller term is related to `a`. We express the excess above half in the ground
model and thin families of such sequences so that each term is constant or tends to infinity.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

section Thin

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Finitely many countable ordinals lie in every point above some countable ordinal. -/
theorem exists_bound_finset {ι : Type*} (F : Finset ι) (d : ι → ZFSet.{u})
    (hd : ∀ i ∈ F, d i ∈ aleph1In M) :
    ∃ δ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, δ ∈ ξ → ∀ i ∈ F, d i ∈ ξ := by
  induction F using Finset.cons_induction with
  | empty => exact ⟨_, omega_mem_aleph1In, by simp⟩
  | cons i F _ ih =>
    obtain ⟨α, hα, h⟩ := ih fun j hj ↦ hd j (Finset.mem_cons_of_mem hj)
    have hβ := hd i (Finset.mem_cons_self _ _)
    refine ⟨α ∪ d i, union_mem_of_isOrdinal isOrdinal_aleph1In hα hβ, fun ξ hξ hu j hj ↦ ?_⟩
    have ho := isOrdinal_aleph1In.mem hξ
    have hsub : α ∪ d i ⊆ ξ := ho.isTransitive _ hu
    have hlt (β : ZFSet.{u}) (hβ : β ∈ aleph1In M) (hs : β ⊆ α ∪ d i) : β ∈ ξ := by
      rcases (isOrdinal_aleph1In.mem hβ).mem_trichotomous ho with h | h | h
      · exact h
      · exact (ZFSet.mem_irrefl _ (hs (h.symm ▸ hu))).elim
      · exact (ZFSet.mem_irrefl _ (hsub (hs h))).elim
    rcases Finset.mem_cons.mp hj with rfl | hj
    · exact hlt _ hβ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
    · exact h ξ hξ (hlt α hα fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) j hj

/-- The function `h` is constant on `J` or tends to infinity there. -/
@[expose] def ConstantOrUnbounded (M : Set ZFSet.{u}) [TransitiveModel M] (h J : ZFSet.{u}) :
    Prop :=
  (∃ c, ∀ ξ ∈ J, apply h ξ = c) ∨
    ∀ γ ∈ aleph1In M, ∃ δ ∈ aleph1In M, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply h ξ

private theorem ConstantOrUnbounded.mono {h J K : ZFSet.{u}} (hJ : ConstantOrUnbounded M h J)
    (hK : K ⊆ J) : ConstantOrUnbounded M h K :=
  hJ.imp (fun ⟨c, h⟩ ↦ ⟨c, fun ξ hξ ↦ h ξ (hK hξ)⟩) fun h γ hγ ↦
    let ⟨δ, hδ, h⟩ := h γ hγ; ⟨δ, hδ, fun ξ hξ ↦ h ξ (hK hξ)⟩

private theorem IsCofinalAleph1In.exists_settled {J h : ZFSet.{u}} (hJ : IsCofinalAleph1In M J)
    (hJM : J ∈ M) (hJs : J ⊆ aleph1In M) (hh : h ∈ M)
    (hf : ZFSet.IsFunc (aleph1In M) (aleph1In M) h) :
    ∃ K ∈ M, K ⊆ J ∧ IsCofinalAleph1In M K ∧ ConstantOrUnbounded M h K := by
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hhi := isFunction_of_isFunc hf
  have hp (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : ZFSet.pair ξ (apply h ξ) ∈ h :=
    pair_apply_mem hhi ((dom_eq_of_isFunc hf).symm ▸ hJs hξ)
  by_cases hc : ∃ c ∈ aleph1In M, IsCofinalAleph1In M
      (ZFSet.sep (fun ξ ↦ ZFSet.pair ξ c ∈ h) J)
  · obtain ⟨c, hc, hu⟩ := hc
    refine ⟨_, sep_mem_of_definable ?_ hJM, ZFSet.sep_subset, hu, .inl ⟨c, fun ξ hξ ↦
      apply_eq_of_mem hhi (ZFSet.mem_sep.mp hξ).2⟩⟩
    exact ((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [c, h]
      (by simp [hh, trans hW hc])).of_iff fun _ _ ↦ Iff.rfl
  · refine ⟨J, hJM, fun _ h ↦ h, hJ, .inr fun γ hγ ↦ ?_⟩
    push Not at hc
    have hγ' := isLimitOrdinal_aleph1In.2.2 γ hγ
    obtain ⟨δ, hδ, hb⟩ := exists_countable_bound (trans hW hγ')
      (isCountableIn_of_mem_aleph1In hγ')
      (R := fun c δ ↦ ∀ ξ ∈ J, ZFSet.pair ξ c ∈ h → δ ∉ ξ) (by
        have hd : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ZFSet.pair ξ (ρ 0) ∈ ρ 3 →
            ¬ ρ 1 ∈ ξ) :=
          PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp (PureDelta0.mem 2 0).not)
        exact (hd.toDefinable2 (M := M) [J, h] (by simp [hJM, hh])).of_iff fun _ _ ↦ Iff.rfl)
      fun c hc' ↦ by
        have := hc c ((isOrdinal_aleph1In.isTransitive _ hγ') hc')
        simp only [IsCofinalAleph1In] at this
        push Not at this
        obtain ⟨δ, hδ, h⟩ := this
        exact ⟨δ, hδ, fun ξ hξ hc ↦ h ξ (ZFSet.mem_sep.mpr ⟨hξ, hc⟩)⟩
    refine ⟨δ, hδ, fun ξ hξ hδξ ↦ ?_⟩
    have hv := (ZFSet.pair_mem_prod.mp (hf.1 (hp ξ hξ))).2
    have hn : apply h ξ ∉ insert γ γ := fun hm ↦ by
      obtain ⟨ε, hε, h⟩ := hb _ hm
      exact h ξ hξ (hp ξ hξ) (mem_aleph1In_trans (hJs hξ) hε hδξ)
    rcases (isOrdinal_aleph1In.mem hγ).mem_trichotomous (isOrdinal_aleph1In.mem hv) with h | h | h
    · exact h
    · exact (hn (h ▸ ZFSet.mem_insert _ _)).elim
    · exact (hn (ZFSet.mem_insert_of_mem _ h)).elim

theorem IsCofinalAleph1In.exists_settled_all {J : ZFSet.{u}} (hJ : IsCofinalAleph1In M J)
    (hJM : J ∈ M) (hJs : J ⊆ aleph1In M) (h : ℕ → ZFSet.{u}) (hh : ∀ i, h i ∈ M)
    (hf : ∀ i, ZFSet.IsFunc (aleph1In M) (aleph1In M) (h i)) (n : ℕ) :
    ∃ K ∈ M, K ⊆ J ∧ IsCofinalAleph1In M K ∧ ∀ i < n, ConstantOrUnbounded M (h i) K := by
  induction n with
  | zero => exact ⟨J, hJM, fun _ h ↦ h, hJ, by simp⟩
  | succ n ih =>
    obtain ⟨K, hK, hKJ, hKu, hKs⟩ := ih
    obtain ⟨L, hL, hLK, hLu, hLs⟩ := hKu.exists_settled hK (fun _ h ↦ hJs (hKJ h)) (hh n) (hf n)
    refine ⟨L, hL, fun _ h ↦ hKJ (hLK h), hLu, fun i hi ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h | rfl
    · exact (hKs i h).mono hLK
    · exact hLs

end Thin

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (m : MeasureRep.{u, v} M.carrier P)
  {p₀ E : ZFSet.{u}}

/-- For each term `a` of `s` some condition below `p₀`, with excess of measure given by `k`, forces
that no smaller term is related to `a`. -/
@[expose] def Slack (p₀ E s k : ZFSet.{u}) : Prop :=
  ∀ a ∈ ran s, ∃ p ∈ P.P, P.Le p p₀ ∧ (p₀ ∈ P.P ∧ p ∈ P.P ∧ ∃ i j : ℕ,
    insert k k = zfNat i ∧ k = zfNat j ∧
      (i : ℝ) * m.μ.real (m.c p₀) ≤ (2 : ℕ) * j * m.μ.real (m.c p)) ∧
    ∀ a' ∈ ran s, a' ∈ a → ∀ q ∈ P.P, P.Le q p → ¬ ZFSet.pair q (ZFSet.pair a' a) ∈ E

/-- The acceptable finite sequences of countable ordinals. -/
@[expose] def Acceptable (p₀ E s : ZFSet.{u}) : Prop :=
  s ∈ finSeqs (aleph1In M.carrier) ∧ ∃ k ∈ ZFSet.omega, Slack m p₀ E s k

variable {m} in
/-- An acceptable sequence is a finite sequence of countable ordinals. -/
theorem Acceptable.mem_finSeqs {s : ZFSet.{u}} (hs : Acceptable m p₀ E s) :
    s ∈ finSeqs (aleph1In M.carrier) := hs.1

/-- The real inequality encoded by the natural number parameter in the model. -/
theorem slack_iff {s : ZFSet.{u}} (hp₀ : p₀ ∈ P.P) (k : ℕ) :
    Slack m p₀ E s (zfNat k) ↔ ∀ a ∈ ran s, ∃ p, P.Le p p₀ ∧
      (k + 1) * m.μ.real (m.c p₀) ≤ 2 * k * m.μ.real (m.c p) ∧
        ∀ a' ∈ ran s, a' ∈ a → Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p := by
  refine forall₂_congr fun a _ ↦ ⟨?_, ?_⟩
  · rintro ⟨p, hp, hpp, ⟨-, -, i, j, hi, hj, h⟩, hk⟩
    obtain rfl := zfNat_injective hj
    obtain rfl : k + 1 = i := zfNat_injective hi
    exact ⟨p, hpp, by exact_mod_cast h, fun a' ha' haa ↦ ⟨hp, hk a' ha' haa⟩⟩
  · rintro ⟨p, hpp, h, hk⟩
    exact ⟨p, hpp.mem_left, hpp, ⟨hp₀, hpp.mem_left, k + 1, k, rfl, rfl, by exact_mod_cast h⟩,
      fun a' ha' haa ↦ (hk a' ha' haa).2⟩

/-- Slack is definable in the sequence and in the integer measuring the excess. -/
theorem definable2_slack (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
    Definable2 M.carrier (Slack m p₀ E) := by
  have hr (i j : ℕ) : DefinablePred M.carrier (fun ρ ↦ ρ i ∈ ran (ρ j)) :=
    ((PureDelta0.bex_ran j (PureDelta0.eq 0 (i + 1))).of_iff fun ρ ↦
      ⟨fun ⟨x, hx, h⟩ ↦ (show x = ρ i from h) ▸ hx, fun h ↦ ⟨_, h, rfl⟩⟩).toDefinablePred
  have h1 : DefinablePred M.carrier (fun ρ ↦ ∃ z, z ∈ M.carrier ∧
      z = ZFSet.pair (ρ 1) (ρ 3) ∧ ZFSet.pair (ρ 0) z ∈ E) :=
    DefinablePred.ex ((PureDelta0.isPair 2 4 0).toDefinablePred.and
      (Delta0Pred.pair_mem_const trans nonempty hE 1 0).toDefinable)
  have h2 : DefinablePred M.carrier (fun ρ ↦ ∀ a' ∈ M.carrier, a' ∈ ran (ρ 3) → a' ∈ ρ 1 →
      ∀ q ∈ P.P, P.Le q (ρ 0) → ¬ ∃ z, z ∈ M.carrier ∧ z = ZFSet.pair a' (ρ 1) ∧
        ZFSet.pair q z ∈ E) :=
    DefinablePred.all ((hr 0 4).imp ((PureDelta0.mem 0 2).toDefinablePred.imp
      (DefinablePred.ball_const trans P.P_mem ((P.delta0_le 0 2).toDefinable.imp h1.not))))
  have h3 : DefinablePred M.carrier (fun ρ ↦ ∃ c ∈ ZFSet.omega, c = insert (ρ 4) (ρ 4) ∧
      (ρ 2 ∈ P.P ∧ ρ 0 ∈ P.P ∧ ∃ i j : ℕ, c = zfNat i ∧ ρ 4 = zfNat j ∧
        (i : ℝ) * m.μ.real (m.c (ρ 2)) ≤ (2 : ℕ) * j * m.μ.real (m.c (ρ 0)))) :=
    DefinablePred.bex_const trans omega_mem ((PureDelta0.isInsert 5 5 0).toDefinablePred.and
      ((m.compare 2).reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | _ => 5)))
  have h : DefinablePred M.carrier (fun ρ ↦ ∀ a ∈ M.carrier, a ∈ ran (ρ 1) → ∃ p ∈ P.P,
      P.Le p (ρ 0) ∧ (∃ c ∈ ZFSet.omega, c = insert (ρ 2) (ρ 2) ∧
        (ρ 0 ∈ P.P ∧ p ∈ P.P ∧ ∃ i j : ℕ, c = zfNat i ∧ ρ 2 = zfNat j ∧
          (i : ℝ) * m.μ.real (m.c (ρ 0)) ≤ (2 : ℕ) * j * m.μ.real (m.c p))) ∧
      ∀ a' ∈ M.carrier, a' ∈ ran (ρ 1) → a' ∈ a → ∀ q ∈ P.P, P.Le q p →
        ¬ ∃ z, z ∈ M.carrier ∧ z = ZFSet.pair a' a ∧ ZFSet.pair q z ∈ E) :=
    DefinablePred.all ((hr 0 2).imp (DefinablePred.bex_const trans P.P_mem
      ((P.delta0_le 0 2).toDefinable.and (h3.and h2))))
  refine (h.spec (trans P.P_mem hp₀)).of_iff fun ρ hρ ↦ ?_
  have hmem (a : ZFSet.{u}) (ha : a ∈ ran (ρ 0)) : a ∈ M.carrier := trans (ran_mem (hρ 0)) ha
  refine ⟨fun h a ha ↦ ?_, fun h a _ ha ↦ ?_⟩
  · obtain ⟨p, hp, hpp, ⟨c, -, hc, h1, h2, i, j, hi, hj, hm⟩, hk⟩ := h a (hmem a ha) ha
    refine ⟨p, hp, hpp, ⟨h1, h2, i, j, hc.symm.trans hi, hj, hm⟩, fun a' ha' haa q hq hqp h ↦ ?_⟩
    exact hk a' (hmem a' ha') ha' haa q hq hqp
      ⟨_, pair_mem (hmem a' ha') (hmem a ha), rfl, h⟩
  · obtain ⟨p, hp, hpp, ⟨h1, h2, i, j, hi, hj, hm⟩, hk⟩ := h a ha
    refine ⟨p, hp, hpp, ⟨_, zfNat_mem_omega i, hi.symm, h1, h2, i, j, rfl, hj, hm⟩, ?_⟩
    rintro a' - ha' haa q hq hqp ⟨_, -, rfl, h⟩
    exact hk a' ha' haa q hq hqp h

/-- Acceptability is definable in the model. -/
theorem definable1_acceptable (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
    Definable1 M.carrier (Acceptable m p₀ E) :=
  ((DefinablePred.mem_const (finSeqs_mem_of_mem aleph1In_mem) 0).and
    (DefinablePred.bex_const trans omega_mem ((definable2_slack m hE hp₀).reindex
      (fun | 0 => 1 | _ => 0)))).of_iff fun _ _ ↦ Iff.rfl

/-- A sequence is acceptable if for each term `a` some condition below `p₀` of more than half its
measure forces that no smaller term is related to `a`. -/
theorem acceptable_of_lt {s : ZFSet.{u}} (hp₀ : p₀ ∈ P.P)
    (hs : s ∈ finSeqs (aleph1In M.carrier)) (h : ∀ a ∈ ran s, ∃ p, P.Le p p₀ ∧
      m.μ.real (m.c p₀) < 2 * m.μ.real (m.c p) ∧
        ∀ a' ∈ ran s, a' ∈ a → Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p) :
    Acceptable m p₀ E s := by
  classical
  have hex (a : ZFSet.{u}) : ∃ k : ℕ, a ∈ ran s → ∀ l, k ≤ l → ∃ p, P.Le p p₀ ∧
      (l + 1) * m.μ.real (m.c p₀) ≤ 2 * l * m.μ.real (m.c p) ∧
        ∀ a' ∈ ran s, a' ∈ a → Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p := by
    by_cases ha : a ∈ ran s
    swap
    · exact ⟨0, fun h ↦ (ha h).elim⟩
    obtain ⟨p, hp, hm, hk⟩ := h a ha
    obtain ⟨k, hk'⟩ := exists_nat_gt (m.μ.real (m.c p₀) /
      (2 * m.μ.real (m.c p) - m.μ.real (m.c p₀)))
    rw [div_lt_iff₀ (by linarith)] at hk'
    refine ⟨k, fun _ l hl ↦ ⟨p, hp, ?_, hk⟩⟩
    have hl : (k : ℝ) ≤ l := by exact_mod_cast hl
    nlinarith
  choose k hk using hex
  let F := (finite_ran_of_mem_finSeqs hs).toFinset
  refine ⟨hs, _, zfNat_mem_omega (F.sup k), (slack_iff m hp₀ _).mpr fun a ha ↦
    hk a ha _ (Finset.le_sup (by simpa [F] using ha))⟩

/-- For each term `a` of an acceptable sequence some condition of at least half the measure of `p₀`
forces that no smaller term is related to `a`. -/
theorem Acceptable.exists_perp {s : ZFSet.{u}} (hs : Acceptable m p₀ E s) (hp₀ : p₀ ∈ P.P)
    {a : ZFSet.{u}} (ha : a ∈ ran s) : ∃ p, P.Le p p₀ ∧
      m.μ.real (m.c p₀) ≤ 2 * m.μ.real (m.c p) ∧
        ∀ a' ∈ ran s, a' ∈ a → Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p := by
  obtain ⟨-, k, hk, h⟩ := hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨p, hp, hm, h⟩ := (slack_iff m hp₀ k).mp h a ha
  refine ⟨p, hp, ?_, h⟩
  have h0 := m.pos p₀ hp₀
  have h1 := m.pos p hp.mem_left
  have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
  by_contra hlt
  push Not at hlt
  nlinarith

/-- The `i`-th terms of a family of finite sequences, as a function on `ω₁`. -/
theorem exists_finSeqs_terms {A F : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hAs : A ⊆ finSeqs (aleph1In M.carrier)) (hF : F ∈ M.carrier)
    (hFf : ZFSet.IsFunc (aleph1In M.carrier) A F) (i : ℕ) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (aleph1In M.carrier) h ∧
      ∀ ξ ∈ aleph1In M.carrier, ∀ a, ZFSet.pair (zfNat i) a ∈ apply F ξ → apply h ξ = a := by
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have h0 : ∅ ∈ W := isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In (zfNat_mem_omega 0)
  have hi : zfNat.{u} i ∈ M.carrier := trans omega_mem (zfNat_mem_omega i)
  let R (ξ a : ZFSet.{u}) := ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ (ZFSet.pair (zfNat i) a ∈ t ∨
    ((¬ ∃ b ∈ W, ZFSet.pair (zfNat i) b ∈ t) ∧ a = ∅))
  have hR : Definable2 M.carrier R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 2, ZFSet.pair (ρ 0) t ∈ ρ 3 ∧
        (ZFSet.pair (ρ 4) (ρ 1) ∈ t ∨ ((¬ ∃ b ∈ ρ 5, ZFSet.pair (ρ 4) b ∈ t) ∧ ρ 1 = ρ 6))) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and ((PureDelta0.pair_mem 5 2 0).or
        ((PureDelta0.bex 6 (PureDelta0.pair_mem 6 0 1)).not.and (PureDelta0.eq 2 7))))
    exact (h.toDefinable2 (M := M.carrier) [A, F, zfNat i, W, ∅]
      (by simp [hA, hF, hi, hW, empty_mem M.carrier])).of_iff fun _ _ ↦ Iff.rfl
  have hFi := isFunction_of_isFunc hFf
  have hval (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : ZFSet.pair ξ (apply F ξ) ∈ F ∧ apply F ξ ∈ A := by
    have := pair_apply_mem hFi (by rwa [dom_eq_of_isFunc hFf])
    exact ⟨this, (ZFSet.pair_mem_prod.mp (hFf.1 this)).2⟩
  have hfun (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : IsFunction (apply F ξ) ∧ ∀ i a,
      ZFSet.pair i a ∈ apply F ξ → a ∈ W := by
    obtain ⟨n, -, hn⟩ := mem_finSeqs.mp (hAs (hval ξ hξ).2)
    exact ⟨isFunction_of_isFunc hn, fun i a h ↦ (ZFSet.pair_mem_prod.mp (hn.1 h)).2⟩
  have hu (ξ a b : ZFSet.{u}) (hξ : ξ ∈ W) (ha : R ξ a) (hb : R ξ b) : a = b := by
    obtain ⟨t, -, ht, ha⟩ := ha
    obtain ⟨t', -, ht', hb⟩ := hb
    obtain rfl := hFi.2 _ _ _ ht ht'
    obtain rfl := hFi.2 _ _ _ ht (hval ξ hξ).1
    rcases ha with ha | ⟨ha, rfl⟩ <;> rcases hb with hb | ⟨hb, rfl⟩
    · exact (hfun ξ hξ).1.2 _ _ _ ha hb
    · exact (hb ⟨a, (hfun ξ hξ).2 _ _ ha, ha⟩).elim
    · exact (ha ⟨b, (hfun ξ hξ).2 _ _ hb, hb⟩).elim
    · rfl
  have hf : ZFSet.IsFunc W W (ZFSet.pairSep R W W) := by
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · have : ∃ a ∈ W, R ξ a := by
        by_cases h : ∃ b ∈ W, ZFSet.pair (zfNat i) b ∈ apply F ξ
        · obtain ⟨b, hb, h⟩ := h
          exact ⟨b, hb, _, (hval ξ hξ).2, (hval ξ hξ).1, .inl h⟩
        · exact ⟨∅, h0, _, (hval ξ hξ).2, (hval ξ hξ).1, .inr ⟨h, rfl⟩⟩
      obtain ⟨a, ha, h⟩ := this
      exact ⟨a, pair_mem_pairSep.mpr ⟨hξ, ha, h⟩, fun b hb ↦
        hu ξ b a hξ (pair_mem_pairSep.mp hb).2.2 h⟩
  exact ⟨_, pairSep_mem hR hW hW, hf, fun ξ hξ a h ↦ apply_eq_of_mem (isFunction_of_isFunc hf)
    (pair_mem_pairSep.mpr ⟨hξ, (hfun ξ hξ).2 _ _ h, _, (hval ξ hξ).2, (hval ξ hξ).1, .inl h⟩)⟩

end TopologyByExample.Forcing
