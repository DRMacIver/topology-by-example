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

Let `p₀` force a relation on `ω₁` to be a Souslin relation. A finite sequence of countable ordinals
is acceptable if for each of its terms `a` some condition below `p₀`, of more than half its measure
by a definite amount, forces that no smaller term is related to `a`.

Any family in the model of acceptable sequences, no two of which have an acceptable common
extension, is countable. An uncountable family can be thinned out so that the sequences have the
same length and the same excess of measure, and each term is constant or tends to infinity. For
two sequences far apart, the failure of the common extension gives a term of the first and a term
of the second whose relation has measure bounded below, which is impossible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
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

private theorem slack_iff {s : ZFSet.{u}} (hp₀ : p₀ ∈ P.P) (k : ℕ) :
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

private theorem definable2_slack (hE : E ∈ M.carrier) (hp₀ : p₀ ∈ P.P) :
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
private theorem exists_terms {A F : ZFSet.{u}} (hA : A ∈ M.carrier)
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

/-- If two acceptable sequences have no acceptable common extension, and the terms of the second
which are not terms of the first exceed all terms of the first, then the relation of two terms has
large measure. -/
private theorem exists_large (h₀ : IsForcedRelation M P p₀ E) {s t : ZFSet.{u}} {k n : ℕ}
    (hs : s ∈ finSeqs (aleph1In M.carrier)) (ht : t ∈ finSeqs (aleph1In M.carrier))
    (hsk : Slack m p₀ E s (zfNat k)) (htk : Slack m p₀ E t (zfNat k)) (x : ℕ → ZFSet.{u})
    (hx : ∀ a, a ∈ ran s ↔ ∃ i < n, a = x i)
    (hlt : ∀ a ∈ ran t, a ∉ ran s → ∀ b ∈ ran s, b ∈ a)
    (hno : ∀ v, Acceptable m p₀ E v → ran s ⊆ ran v → ¬ ran t ⊆ ran v) :
    ∃ a ∈ ran t, a ∉ ran s ∧ ∃ i < n, x i ∉ ran t ∧ ∃ r, P.Le r p₀ ∧
      ZFSet.pair r (ZFSet.pair (x i) a) ∈ E ∧
        m.μ.real (m.c p₀) ≤ (4 * k * (n + 1) : ℕ) * m.μ.real (m.c r) := by
  classical
  have hp₀ := h₀.mem_P
  have hμ := m.pos p₀ hp₀
  rw [slack_iff m hp₀] at hsk htk
  have hsW : ∀ a ∈ ran s, a ∈ aleph1In M.carrier := fun a ha ↦ by
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp hs
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have htW : ∀ a ∈ ran t, a ∈ aleph1In M.carrier := fun a ha ↦ by
    obtain ⟨_, -, hf⟩ := mem_finSeqs.mp ht
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
  have hsf := finite_ran_of_mem_finSeqs hs
  have htf := finite_ran_of_mem_finSeqs ht
  obtain ⟨v, hv, hvr⟩ := exists_finSeq_ran (hsf.toFinset ∪ htf.toFinset)
    (A := aleph1In M.carrier) (by
      intro a ha
      rcases Finset.mem_union.mp ha with h | h
      · exact hsW a (by simpa using h)
      · exact htW a (by simpa using h))
  have hvr' (a : ZFSet.{u}) : a ∈ ran v ↔ a ∈ ran s ∨ a ∈ ran t := by simp [hvr]
  have hbad : ∃ a ∈ ran v, ∀ p, P.Le p p₀ → m.μ.real (m.c p₀) < 2 * m.μ.real (m.c p) →
      ∃ a' ∈ ran v, a' ∈ a ∧ ¬ Perp P (fun q ↦ ZFSet.pair q (ZFSet.pair a' a) ∈ E) p := by
    by_contra h
    push Not at h
    exact hno v (acceptable_of_lt m hp₀ hv h) (fun a h ↦ (hvr' a).mpr (.inl h))
      fun a h ↦ (hvr' a).mpr (.inr h)
  obtain ⟨a, hav, hbad⟩ := hbad
  have hk {p : ZFSet.{u}} (hp : P.Le p p₀)
      (h : (k + 1) * m.μ.real (m.c p₀) ≤ 2 * k * m.μ.real (m.c p)) :
      0 < (k : ℝ) ∧ m.μ.real (m.c p₀) < 2 * m.μ.real (m.c p) := by
    have h1 := m.pos p hp.mem_left
    have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    constructor
    · by_contra hk
      have : (k : ℝ) = 0 := le_antisymm (not_lt.mp hk) h2
      rw [this] at h
      nlinarith
    · by_contra hlt
      push Not at hlt
      nlinarith
  by_cases has : a ∈ ran s
  · -- a term of the first sequence has only terms of the first sequence below it
    obtain ⟨p, hp, hm, h⟩ := hsk a has
    obtain ⟨a', ha', haa, hn⟩ := hbad p hp (hk hp hm).2
    refine (hn (h a' ?_ haa)).elim
    by_contra h'
    exact ZFSet.mem_asymm haa (hlt a' (((hvr' a').mp ha').resolve_left h') h' a has)
  have hat := ((hvr' a).mp hav).resolve_left has
  obtain ⟨p, hp, hm, h⟩ := htk a hat
  obtain ⟨hk0, -⟩ := hk hp hm
  let S (i : ℕ) (q : ZFSet.{u}) : Prop := ZFSet.pair q (ZFSet.pair (x i) a) ∈ E
  have hS (i : ℕ) : IsRegularSet P (S i) := h₀.regular _
  let I := (Finset.range n).filter fun i ↦ x i ∉ ran t
  have hsmall : m.μ.real (m.c p \ ⋃ i ∈ I, m.event (S i)) ≤ m.μ.real (m.c p₀) / 2 := by
    by_contra hbig
    push Not at hbig
    obtain ⟨p', hp', hperp, hm'⟩ := m.exists_le_perp hS I hp.mem_left (by positivity) hbig
    obtain ⟨a', ha', haa, hn⟩ := hbad p' (hp'.trans hp) (by linarith)
    by_cases hat' : a' ∈ ran t
    · exact hn ((h₀.regular _).perp.down _ _ hp' (h a' hat' haa))
    · obtain ⟨i, hi, rfl⟩ := (hx a').mp (((hvr' a').mp ha').resolve_right hat')
      exact hn (hperp i (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, hat'⟩))
  have hn0 : (0 : ℝ) < n + 1 := by positivity
  have hex : ∃ i ∈ I, m.μ.real (m.c p₀) / (2 * k * (n + 1)) <
      m.μ.real (m.c p ∩ m.event (S i)) := by
    by_contra hno
    push Not at hno
    have h1 : m.μ.real (m.c p) ≤ m.μ.real (m.c p \ ⋃ i ∈ I, m.event (S i)) +
        ∑ i ∈ I, m.μ.real (m.c p ∩ m.event (S i)) := by
      refine (measureReal_mono (fun x hx ↦ ?_) (measure_ne_top _ _)).trans
        ((measureReal_union_le _ (⋃ i ∈ I, m.c p ∩ m.event (S i))).trans
          (add_le_add_right (measureReal_biUnion_finset_le _ _) _))
      by_cases hxi : x ∈ ⋃ i ∈ I, m.event (S i)
      · obtain ⟨i, hi, hxi⟩ := Set.mem_iUnion₂.mp hxi
        exact .inr (Set.mem_iUnion₂.mpr ⟨i, hi, hx, hxi⟩)
      · exact .inl ⟨hx, hxi⟩
    have h2 : ∑ i ∈ I, m.μ.real (m.c p ∩ m.event (S i)) ≤
        n * (m.μ.real (m.c p₀) / (2 * k * (n + 1))) := by
      refine (Finset.sum_le_card_nsmul _ _ _ hno).trans ?_
      rw [nsmul_eq_mul]
      gcongr
      exact (Finset.card_filter_le _ _).trans (Finset.card_range n).le
    have h3 : n * (m.μ.real (m.c p₀) / (2 * k * (n + 1))) < m.μ.real (m.c p₀) / (2 * k) := by
      rw [← mul_div_assoc, div_lt_div_iff₀ (by positivity) (by positivity)]
      nlinarith [mul_pos hk0 hμ]
    have h4 : m.μ.real (m.c p₀) / 2 + m.μ.real (m.c p₀) / (2 * k) ≤ m.μ.real (m.c p) := by
      rw [div_add_div _ _ (by norm_num) (by positivity), div_le_iff₀ (by positivity)]
      nlinarith
    linarith
  obtain ⟨i, hi, hlarge⟩ := hex
  obtain ⟨hi, hit⟩ := Finset.mem_filter.mp hi
  obtain ⟨r, hrp, hr, hrm⟩ := m.exists_le_half (hS i) hp.mem_left (lt_trans (by positivity) hlarge)
  refine ⟨a, hat, has, i, Finset.mem_range.mp hi, hit, r, hrp.trans hp, hr, ?_⟩
  have h5 : m.μ.real (m.c p₀) / (2 * k * (n + 1)) < 2 * m.μ.real (m.c r) := by linarith
  rw [div_lt_iff₀ (by positivity)] at h5
  push_cast
  linarith

/-- A family in the model of acceptable sequences without acceptable common extensions is
countable. -/
theorem isCountableIn_of_acceptable (h₀ : IsForcedRelation M P p₀ E) (hP : HasCCC M.carrier P)
    {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hAa : ∀ s ∈ A, Acceptable m p₀ E s)
    (hno : ∀ s ∈ A, ∀ t ∈ A, s ≠ t → ∀ v, Acceptable m p₀ E v → ran s ⊆ ran v → ¬ ran t ⊆ ran v) :
    IsCountableIn M.carrier A := by
  classical
  by_contra hunc
  obtain ⟨F, hF, hFf, hFi⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  let W := aleph1In M.carrier
  have hW : W ∈ M.carrier := aleph1In_mem
  have hAs : A ⊆ finSeqs W := fun s hs ↦ (hAa s hs).1
  have hFn := isFunction_of_isFunc hFf
  have hval (ξ : ZFSet.{u}) (hξ : ξ ∈ W) : ZFSet.pair ξ (apply F ξ) ∈ F ∧ apply F ξ ∈ A := by
    have := pair_apply_mem hFn (by rwa [dom_eq_of_isFunc hFf])
    exact ⟨this, (ZFSet.pair_mem_prod.mp (hFf.1 this)).2⟩
  -- the same length and the same excess
  have hcount : IsCountableIn M.carrier ZFSet.omega := isCountableIn_omega
  have hd1 : Definable2 M.carrier (fun ξ n ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ dom t = n) :=
    (DefinablePred.bex_const trans hA
      ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable.and
      (pureDelta0_dom_eq 0 2).toDefinablePred)).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hJ₁⟩ := isCofinalAleph1In_aleph1In.exists_fibre hW (fun _ h ↦ h) omega_mem hcount
    hd1 fun ξ hξ ↦ by
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (hAs (hval ξ hξ).2)
      exact ⟨n, hn, _, (hval ξ hξ).2, (hval ξ hξ).1, dom_eq_of_isFunc hf⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have hnM := trans (M := M.carrier) omega_mem hn
  set J₁ := ZFSet.sep (fun ξ ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ dom t = zfNat n) W with hJ₁d
  have hJ₁M : J₁ ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.reindex hd1 (fun | 0 => 1 | _ => 0)).spec hnM |>.of_iff fun _ _ ↦ Iff.rfl) hW
  have hd2 : Definable2 M.carrier (fun ξ k ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ Slack m p₀ E t k) :=
    (DefinablePred.bex_const trans hA
      ((Delta0Pred.pair_mem_const trans nonempty hF 1 0).toDefinable.and
      ((definable2_slack m h₀.mem h₀.mem_P).reindex (fun | 0 => 0 | _ => 2)))).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨k, hk, hJ₂⟩ := hJ₁.exists_fibre hJ₁M ZFSet.sep_subset omega_mem hcount hd2 fun ξ hξ ↦ by
    obtain ⟨h1, h2⟩ := hval ξ (ZFSet.sep_subset hξ)
    obtain ⟨-, k, hk, h⟩ := hAa _ h2
    exact ⟨k, hk, _, h2, h1, h⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  have hkM := trans (M := M.carrier) omega_mem hk
  set J₂ := ZFSet.sep (fun ξ ↦ ∃ t ∈ A, ZFSet.pair ξ t ∈ F ∧ Slack m p₀ E t (zfNat k)) J₁ with hJ₂d
  have hJ₂M : J₂ ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.reindex hd2 (fun | 0 => 1 | _ => 0)).spec hkM |>.of_iff fun _ _ ↦ Iff.rfl) hJ₁M
  have hJ₂s : J₂ ⊆ W := fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)
  -- each term is constant or tends to infinity
  choose f hfM hff hfa using fun i ↦ exists_terms hA hAs hF hFf i
  obtain ⟨J, hJ, hJJ, hJu, hJset⟩ := hJ₂.exists_settled_all hJ₂M hJ₂s f hfM hff n
  have hJs : J ⊆ W := fun _ h ↦ hJ₂s (hJJ h)
  have hslack (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : Slack m p₀ E (apply F ξ) (zfNat k) := by
    obtain ⟨-, t, -, h, ht⟩ := ZFSet.mem_sep.mp (hJJ hξ)
    exact (apply_eq_of_mem hFn h).symm ▸ ht
  have hran (ξ : ZFSet.{u}) (hξ : ξ ∈ J) (a : ZFSet.{u}) :
      a ∈ ran (apply F ξ) ↔ ∃ i < n, a = apply (f i) ξ := by
    obtain ⟨-, t, -, h, ht⟩ := ZFSet.mem_sep.mp (ZFSet.sep_subset (hJJ hξ))
    have hd : dom (apply F ξ) = zfNat n := (apply_eq_of_mem hFn h).symm ▸ ht
    obtain ⟨_, hl, hf⟩ := mem_finSeqs.mp (hAs (hval ξ (hJs hξ)).2)
    rw [mem_ran]
    constructor
    · rintro ⟨i, hi⟩
      have hid : i ∈ zfNat n := hd ▸ mem_dom.mpr ⟨a, hi⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hid hn)
      exact ⟨i, zfNat_mem_iff.mp hid, (hfa i ξ (hJs hξ) a hi).symm⟩
    · rintro ⟨i, hi, rfl⟩
      obtain ⟨a, ha⟩ := mem_dom.mp (hd ▸ zfNat_mem_iff.mpr hi :
        zfNat i ∈ dom (apply F ξ))
      exact ⟨zfNat i, (hfa i ξ (hJs hξ) a ha).symm ▸ ha⟩
  let I := (Finset.range n).filter fun i ↦ ∀ γ ∈ W, ∃ δ ∈ W, ∀ ξ ∈ J, δ ∈ ξ → γ ∈ apply (f i) ξ
  have hconst (i : ℕ) (hi : i < n) (hiI : i ∉ I) : ∀ ξ ∈ J, ∀ η ∈ J,
      apply (f i) ξ = apply (f i) η := by
    obtain ⟨c, h⟩ := (hJset i hi).resolve_right fun h ↦
      hiI (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr hi, h⟩)
    exact fun ξ hξ η hη ↦ (h ξ hξ).trans (h η hη).symm
  obtain ⟨U, hU, hJU⟩ := exists_isUniformUltrafilterIn hJu hJ hJs
  let R := 4 * k * (n + 1)
  -- far apart sequences give a relation of large measure
  have hfar (ξ : ZFSet.{u}) (hξ : ξ ∈ J) : ∃ δ ∈ W, ∀ η ∈ J, δ ∈ η → ∃ i ∈ I ×ˢ I,
      Part m E (f i.1) (f i.2) R p₀ ξ η := by
    have hfW (i : ℕ) : apply (f i) ξ ∈ W := (ZFSet.pair_mem_prod.mp ((hff i).1
      (pair_apply_mem (isFunction_of_isFunc (hff i))
        ((dom_eq_of_isFunc (hff i)).symm ▸ hJs hξ)))).2
    have hb (i : ℕ × ℕ) : ∃ δ ∈ W, i.2 ∈ I → ∀ η ∈ J, δ ∈ η →
        apply (f i.1) ξ ∈ apply (f i.2) η := by
      by_cases hi : i.2 ∈ I
      · obtain ⟨δ, hδ, h⟩ := (Finset.mem_filter.mp hi).2 _ (hfW i.1)
        exact ⟨δ, hδ, fun _ ↦ h⟩
      · exact ⟨_, omega_mem_aleph1In, fun h ↦ (hi h).elim⟩
    choose d hdW hd using hb
    obtain ⟨δ, hδ, hb⟩ := exists_bound_finset (M := M.carrier)
      (insert ξ ((Finset.range n ×ˢ Finset.range n).image d)) id (by
        intro x hx
        rcases Finset.mem_insert.mp hx with rfl | hx
        · exact hJs hξ
        · obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx
          exact hdW i)
    refine ⟨δ, hδ, fun η hη hδη ↦ ?_⟩
    have hb := hb η (hJs hη) hδη
    have hξη : ξ ∈ η := hb ξ (Finset.mem_insert_self _ _)
    have hd' (i j : ℕ) (hi : i < n) (hj : j ∈ I) : apply (f i) ξ ∈ apply (f j) η :=
      hd (i, j) hj η hη (hb _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem d
        (Finset.mk_mem_product (Finset.mem_range.mpr hi) (Finset.mem_filter.mp hj).1))))
    have h1 := hval ξ (hJs hξ)
    have h2 := hval η (hJs hη)
    have hne : apply F ξ ≠ apply F η := fun he ↦ by
      have := hFi ξ (hJs hξ) η (hJs hη) _ h1.2 h1.1 (he ▸ h2.1)
      exact ZFSet.mem_irrefl _ (this ▸ hξη)
    have hnotin (a : ZFSet.{u}) (ha : a ∉ ran (apply F ξ)) (j : ℕ) (hj : j < n)
        (he : a = apply (f j) η) : j ∈ I := by
      by_contra hjI
      exact ha ((hran ξ hξ a).mpr ⟨j, hj, he.trans (hconst j hj hjI η hη ξ hξ)⟩)
    obtain ⟨a, ha, has, i, hi, hit, r, hr, hrE, hrm⟩ := exists_large m h₀ (n := n) (hAs h1.2)
      (hAs h2.2) (hslack ξ hξ) (hslack η hη) (fun i ↦ apply (f i) ξ) (hran ξ hξ)
      (fun a ha has b hb ↦ by
        obtain ⟨j, hj, he⟩ := (hran η hη a).mp ha
        obtain ⟨i, hi, rfl⟩ := (hran ξ hξ b).mp hb
        exact he ▸ hd' i j hi (hnotin a has j hj he))
      (hno _ h1.2 _ h2.2 hne)
    obtain ⟨j, hj, rfl⟩ := (hran η hη a).mp ha
    have hiI : i ∈ I := by
      by_contra hiI
      exact hit ((hran η hη _).mpr ⟨i, hi, hconst i hi hiI ξ hξ η hη⟩)
    exact ⟨(i, j), Finset.mk_mem_product hiI (hnotin _ has j hj rfl), r, hr.mem_left, hr,
      (cr_iff (hff i) (hff j) (hJs hξ) (hJs hη)).mpr hrE, h₀.mem_P, hr.mem_left,
      by rwa [Nat.cast_one, one_mul]⟩
  -- one pair of terms works for unboundedly many `ξ` and almost all `η`
  let K (i : ℕ × ℕ) := ZFSet.sep (fun ξ ↦ Most m E (f i.1) (f i.2) U R p₀ ξ) J
  have hK (i : ℕ × ℕ) : K i ∈ M.carrier := sep_mem_of_definable
    ((definable2_most m h₀.mem (hfM i.1) (hfM i.2) hU.mem R).spec
      (trans P.P_mem h₀.mem_P) |>.of_iff fun _ _ ↦ Iff.rfl) hJ
  obtain ⟨i, hi, hKu⟩ := hJu.exists_of_finite hJs (I ×ˢ I) K fun ξ hξ ↦ by
    by_contra hnone
    push Not at hnone
    let N (i : ℕ × ℕ) := ZFSet.sep (fun η ↦ ¬ Part m E (f i.1) (f i.2) R p₀ ξ η) W
    have hN (i : ℕ × ℕ) (hi : i ∈ I ×ˢ I) : N i ∈ U := by
      have hd : Definable1 M.carrier (fun η ↦ Part m E (f i.1) (f i.2) R p₀ ξ η) :=
        (((definable3_part m h₀.mem (hfM i.1) (hfM i.2) R).spec
          (trans P.P_mem h₀.mem_P)).spec (trans hJ hξ)).of_iff fun _ _ ↦ Iff.rfl
      refine (hU.ultra (N i) (sep_mem_of_definable (hd.not.of_iff fun _ _ ↦ Iff.rfl) hW)
        ZFSet.sep_subset).resolve_right fun h ↦ hnone i hi (ZFSet.mem_sep.mpr
          ⟨hξ, _, h, fun η hη ↦ ?_⟩)
      obtain ⟨hη, hη'⟩ := ZFSet.mem_sdiff.mp hη
      by_contra hp
      exact hη' (ZFSet.mem_sep.mpr ⟨hη, hp⟩)
    obtain ⟨δ, hδ, h⟩ := hfar ξ hξ
    obtain ⟨η, -, hδη, hηF⟩ := hU.exists_common (insert J ((I ×ˢ I).image N)) id (fun A hA ↦ by
      rcases Finset.mem_insert.mp hA with rfl | hA
      · exact hJU
      · obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp hA
        exact hN i hi) hδ
    obtain ⟨i, hi, h⟩ := h η (hηF J (Finset.mem_insert_self _ _)) hδη
    exact (ZFSet.mem_sep.mp (show η ∈ N i from
      hηF _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem N hi)))).2 h
  have hKJ : K i ⊆ J := ZFSet.sep_subset
  have hiI := (Finset.mem_product.mp hi).1
  refine h₀.false_of_large m hP (hfM i.1) (hff i.1) (hfM i.2) (hff i.2) hU (hK i)
    (fun _ h ↦ hJs (hKJ h)) hKu (fun γ hγ ↦ ?_) R fun ξ hξ ↦ ?_
  · obtain ⟨δ, hδ, h⟩ := (Finset.mem_filter.mp hiI).2 γ hγ
    exact ⟨δ, hδ, fun ξ hξ ↦ h ξ (hKJ hξ)⟩
  · obtain ⟨hξJ, V, hV, h⟩ := ZFSet.mem_sep.mp hξ
    refine ⟨V, hV, fun η hη ↦ ?_⟩
    obtain ⟨r, -, hr, hc, -, -, hm⟩ := h η hη
    exact ⟨r, hr, (cr_iff (hff i.1) (hff i.2) (hJs hξJ) (hU.subset V hV hη)).mp hc,
      by rwa [Nat.cast_one, one_mul] at hm⟩

end TopologyByExample.Forcing
