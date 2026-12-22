/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Families of functions which fill initial segments

Let `f_ξ : ω → ω` for `ξ < ω₁` be given by one function `f` on `ω₁ × ω`. The family is *filling*
if for every uncountable set `S` of indices and every `k` there is `n > k` such that every
`v < n` is `f_ξ(n)` for some `ξ` in `S`. A poset is filling for `f` if in any set of `ℵ₁`
indexed conditions the indices witnessing this can be chosen together with a common extension of
their conditions.

A filling poset forces the family to remain filling. Conversely a ccc poset which forces this is
filling, because some generic filter contains uncountably many of any given `ℵ₁` conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

/-- The function with index `ξ` takes the value `v` at `n`. -/
@[expose] def Val (f ξ n v : ZFSet.{u}) : Prop := ZFSet.pair (ZFSet.pair ξ n) v ∈ f

/-- Every unbounded subset in `N` of the index set `w` has functions taking all values below `n`
at `n`, for arbitrarily large `n`. -/
@[expose] def Fills (N : Set ZFSet.{u}) (w f : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, S ⊆ w → (∀ γ ∈ w, ∃ ξ ∈ S, γ ∈ ξ) → ∀ k ∈ ZFSet.omega,
    ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ v ∈ n, ∃ ξ ∈ S, Val f ξ n v

/-- The version of `Fills` for indexed elements of a set `B` with a relation `X`: the indices
used at `n` belong to elements with a common lower bound. -/
@[expose] def FillsRel (N : Set ZFSet.{u}) (w f B X : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, W ⊆ ZFSet.prod w B → (∀ γ ∈ w, ∃ ξ ∈ w, ∃ η ∈ B, γ ∈ ξ ∧ ZFSet.pair ξ η ∈ W) →
    ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∃ ζ ∈ B, ∀ v ∈ n, ∃ ξ ∈ w, ∃ η ∈ B,
      ZFSet.pair ξ η ∈ W ∧ Val f ξ n v ∧ ZFSet.pair ζ η ∈ X

/-- Every initial segment of a function of the family is an initial segment of functions with
arbitrarily large index. -/
@[expose] def Recurs (w f : ZFSet.{u}) : Prop :=
  ∀ η ∈ w, ∀ N ∈ ZFSet.omega, ∀ γ ∈ w, ∃ ξ ∈ w, γ ∈ ξ ∧
    ∀ n ∈ N, ∀ v ∈ ZFSet.omega, Val f ξ n v → Val f η n v

/-- The relation `Val` is given by a bounded formula. -/
theorem pureDelta0_val (f ξ n v : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Val (ρ f) (ρ ξ) (ρ n) (ρ v)) :=
  (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (ξ + 2) (n + 2) 1).and
    (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ ↦
      ⟨fun ⟨q, w, hqw, hq, hw⟩ ↦ by
        simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
       fun h ↦ ⟨ZFSet.pair (ρ ξ) (ρ n), ρ v, h, rfl, rfl⟩⟩

/-- Membership of a pair in a separated product. -/
theorem pair_mem_pairSep {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B a b : ZFSet.{u}} :
    ZFSet.pair a b ∈ ZFSet.pairSep R A B ↔ a ∈ A ∧ b ∈ B ∧ R a b := by
  rw [ZFSet.mem_pairSep]
  exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨a, ha, b, hb, rfl, h⟩⟩

/-- A separated product is contained in the product. -/
theorem pairSep_subset {R : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}} :
    ZFSet.pairSep R A B ⊆ ZFSet.prod A B := fun z hz ↦ by
  obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩

/-- In a filter, finitely many requirements which hold below some member hold below one. -/
theorem _root_.TopologyByExample.Forcing.IsFilter.exists_forall_lt {M : Set ZFSet.{u}}
    [TransitiveModel M] {P : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsFilter P G)
    {φ : ZFSet.{u} → ZFSet.{u} → Prop} (n : ℕ) (h : ∀ v ∈ zfNat.{u} n, ∃ p ∈ G, φ v p) :
    ∃ r ∈ G, ∀ v ∈ zfNat.{u} n, ∃ p ∈ G, φ v p ∧ P.Le r p := by
  induction n with
  | zero => exact ⟨_, hG.one_mem, fun v hv ↦ (ZFSet.notMem_empty v hv).elim⟩
  | succ n ih =>
    obtain ⟨r, hr, hrn⟩ := ih fun v hv ↦ h v (ZFSet.mem_insert_of_mem _ hv)
    obtain ⟨p, hp, hpn⟩ := h _ (ZFSet.mem_insert _ _)
    obtain ⟨q, hq, hqr, hqp⟩ := hG.directed hr hp
    refine ⟨q, hq, fun v hv ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hv with rfl | hv
    · exact ⟨p, hp, hpn, hqp⟩
    · obtain ⟨p, hp, h, hrp⟩ := hrn v hv
      exact ⟨p, hp, h, hqr.trans hrp⟩

/-- For a definable property of conditions, a member of a generic filter has the property or has
no extension with the property. -/
theorem _root_.TopologyByExample.Forcing.IsGeneric.exists_or_forall_not {M : Set ZFSet.{u}}
    [TransitiveModel M] {P : ForcingPoset M} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {Q : ZFSet.{u} → Prop} (hQ : Definable1 M Q) :
    ∃ q ∈ G, Q q ∨ ∀ r, P.Le r q → ¬ Q r := by
  have hd : Definable1 M (fun q ↦ Q q ∨ ∀ r ∈ P.P, P.Le r q → ¬ Q r) :=
    (DefinablePred.or hQ (DefinablePred.ball_const trans P.P_mem
      ((P.delta0_le 0 1).toDefinable.imp (hQ.reindex (fun _ ↦ 0)).not))).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, h, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd fun q hq _ ↦ by
    by_cases h : ∃ r ∈ P.P, P.Le r q ∧ Q r
    · obtain ⟨r, hr, hrq, h⟩ := h
      exact ⟨r, hr, hrq, .inl h⟩
    · push Not at h
      exact ⟨q, hq, P.le_refl q hq, .inr h⟩
  exact ⟨q, hq, h.imp_right fun h r hr ↦ h r hr.mem_left hr⟩

/-- A filling poset keeps the family filling. -/
theorem fills_of_fillsRel (M : CTM.{u}) (P : ForcingPoset M.carrier) {w f : ZFSet.{u}}
    (hw : w ∈ M.carrier) (hf : f ∈ M.carrier) (h : FillsRel M.carrier w f P.P P.le)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : Fills (M.extend P hG).carrier w f := by
  intro S hS hSw hu k hk
  obtain ⟨E, hE, hmono, hSE⟩ := exists_decisions M P hG hS hw
  have hkM := M.model.trans omega_mem hk
  let Q (r : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, k ∈ n ∧ ∀ v ∈ n, ∃ ξ ∈ w,
    ZFSet.pair r ξ ∈ E ∧ Val f ξ n v
  have hQ : Definable1 M.carrier Q := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ 1, ρ 2 ∈ n ∧ ∀ v ∈ n, ∃ ξ ∈ ρ 3,
        ZFSet.pair (ρ 0) ξ ∈ ρ 4 ∧ Val (ρ 5) ξ n v) :=
      PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.ball 0 (PureDelta0.bex 5
        ((PureDelta0.pair_mem 3 0 7).and (pureDelta0_val 8 0 2 1)))))
    exact (h.toDefinable1 (M := M.carrier) [ZFSet.omega, k, w, E, f]
      (by simp [hkM, hw, hE, hf, omega_mem (M := M.carrier)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, ⟨n, hn, hkn, hv⟩ | hno⟩ := hG.exists_or_forall_not hQ
  · refine ⟨n, hn, hkn, fun v h ↦ ?_⟩
    obtain ⟨ξ, hξ, hqξ, hval⟩ := hv v h
    exact ⟨ξ, (hSE ξ hξ).mpr ⟨q, hq, hqξ⟩, hval⟩
  exfalso
  let R (ξ p : ZFSet.{u}) := P.Le p q ∧ ZFSet.pair p ξ ∈ E
  have hR : Definable2 M.carrier R := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 3 ∧
        ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 4) := (PureDelta0.pair_mem 1 2 3).and (PureDelta0.pair_mem 1 0 4)
    exact (h.toDefinable2 (M := M.carrier) [q, P.le, E]
      (by simp [hE, P.le_mem, M.model.trans P.P_mem (hG.subset hq)])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨n, hn, hkn, ζ, hζ, hv⟩ := h (ZFSet.pairSep R w P.P) (pairSep_mem hR hw P.P_mem)
    pairSep_subset (fun γ hγ ↦ by
      obtain ⟨ξ, hξ, hγξ⟩ := hu γ hγ
      obtain ⟨p, hp, hpξ⟩ := (hSE ξ (hSw hξ)).mp hξ
      obtain ⟨r, hr, hrq, hrp⟩ := hG.directed hq hp
      exact ⟨ξ, hSw hξ, r, hG.subset hr, hγξ,
        pair_mem_pairSep.mpr ⟨hSw hξ, hG.subset hr, hrq, hmono _ _ _ hrp hpξ⟩⟩) k hk
  obtain ⟨ξ, -, η, -, h1, -, h2⟩ := hv k hkn
  refine hno ζ (P.le_trans h2 (pair_mem_pairSep.mp h1).2.2.1) ⟨n, hn, hkn, fun v h ↦ ?_⟩
  obtain ⟨ξ, hξ, η, -, h1, hval, h2⟩ := hv v h
  exact ⟨ξ, hξ, hmono _ _ _ h2 (pair_mem_pairSep.mp h1).2.2.2, hval⟩

/-- Of uncountably many indexed conditions of a ccc poset some generic filter contains
uncountably many. -/
theorem exists_generic_unbounded (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {W : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hu : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, ∃ p ∈ P.P,
      γ ∈ ξ ∧ ZFSet.pair ξ p ∈ W) :
    ∃ G, IsGeneric P G ∧ ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, ∃ p ∈ G,
      γ ∈ ξ ∧ ZFSet.pair ξ p ∈ W := by
  let w := aleph1In M.carrier
  have hw : w ∈ M.carrier := aleph1In_mem
  -- `T q γ`: no condition with index above `γ` is compatible with `q`
  let T (q γ : ZFSet.{u}) := ∀ ξ ∈ w, γ ∈ ξ → ∀ p ∈ P.P, ZFSet.pair ξ p ∈ W → ∀ r ∈ P.P,
    ZFSet.pair r q ∈ P.le → ¬ ZFSet.pair r p ∈ P.le
  have hTd : Definable2 M.carrier T := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ ξ ∈ ρ 2, ρ 1 ∈ ξ → ∀ p ∈ ρ 3,
        ZFSet.pair ξ p ∈ ρ 4 → ∀ r ∈ ρ 3, ZFSet.pair r (ρ 0) ∈ ρ 5 →
          ¬ ZFSet.pair r p ∈ ρ 5) :=
      PureDelta0.ball 2 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 4
        ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 3 8).imp
          (PureDelta0.pair_mem 0 1 8).not)))))
    exact (h.toDefinable2 (M := M.carrier) [w, P.P, W, P.le]
      (by simp [hw, hW, P.P_mem, P.le_mem])).of_iff fun _ _ ↦ Iff.rfl
  let D := ZFSet.sep (fun q ↦ ∃ γ ∈ w, T q γ) P.P
  have hD : D ∈ M.carrier := sep_mem_of_definable
    ((DefinablePred.bex_const trans hw (hTd.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl) P.P_mem
  by_cases hden : ∀ q ∈ P.P, ∃ r ∈ P.P, P.Le r q ∧ r ∈ D
  · exfalso
    obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P hD ZFSet.sep_subset
    obtain ⟨hAM, ha⟩ := (mem_antichainsIn P).mp hA
    obtain ⟨α, hα, hb⟩ := exists_countable_bound hAM (hP A hAM ha) hTd fun a h ↦
      (ZFSet.mem_sep.mp (hAD h)).2
    obtain ⟨ξ, hξ, p, hp, hαξ, hpW⟩ := hu α hα
    obtain ⟨r, hr, hrp, hrD⟩ := hden p hp
    obtain ⟨a, haA, s, hs, hsr, hsa⟩ := hmax r hrD
    obtain ⟨γ, hγ, hT⟩ := hb a haA
    exact hT ξ hξ ((isOrdinal_aleph1In.mem hξ).isTransitive _ hαξ hγ) p hp hpW s hs hsa
      (P.le_trans hsr hrp)
  push Not at hden
  obtain ⟨q, hq, hden⟩ := hden
  obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
  refine ⟨G, hG, fun γ hγ ↦ ?_⟩
  have hQ : Definable1 M.carrier (fun r ↦ ∃ ξ ∈ w, γ ∈ ξ ∧ ∃ p ∈ P.P,
      ZFSet.pair ξ p ∈ W ∧ ZFSet.pair r p ∈ P.le) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ρ 2 ∈ ξ ∧ ∃ p ∈ ρ 3,
        ZFSet.pair ξ p ∈ ρ 4 ∧ ZFSet.pair (ρ 0) p ∈ ρ 5) :=
      PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex 4
        ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 2 0 7))))
    exact (h.toDefinable1 (M := M.carrier) [w, γ, P.P, W, P.le]
      (by simp [hw, hW, P.P_mem, P.le_mem, M.model.trans hw hγ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨r, hr, ⟨ξ, hξ, hγξ, p, hp, hpW, hrp⟩, -⟩ := hG.meets_definable_denseBelow hqG hQ
    fun s hs hsq ↦ by
      have h1 := hden s hs hsq
      have h2 : ¬ T s γ := fun h ↦ h1 (ZFSet.mem_sep.mpr ⟨hs, γ, hγ, h⟩)
      simp only [T] at h2
      push Not at h2
      obtain ⟨ξ, hξ, hγξ, p, hp, hpW, r, hr, hrs, hrp⟩ := h2
      exact ⟨r, hr, hrs, ξ, hξ, hγξ, p, hp, hpW, hrp⟩
  exact ⟨ξ, hξ, p, hG.upward hr hp hrp, hγξ, hpW⟩

/-- A ccc poset is filling if the family is filling in each of its generic extensions. -/
theorem fillsRel_of_fills (M : CTM.{u}) (P : ForcingPoset M.carrier) (hP : HasCCC M.carrier P)
    {f : ZFSet.{u}} (h : ∀ G (hG : IsGeneric P G),
      Fills (M.extend P hG).carrier (aleph1In M.carrier) f) :
    FillsRel M.carrier (aleph1In M.carrier) f P.P P.le := by
  intro W hW hWs hu k hk
  obtain ⟨G, hG, hGu⟩ := exists_generic_unbounded M P hP hW hu
  let N := (M.extend P hG).carrier
  have hs : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw : aleph1In M.carrier ∈ N := hs aleph1In_mem
  have hGN : genericSet P G ∈ N := genericSet_mem_genericExtension P hG.toIsFilter
  let S := ZFSet.sep (fun ξ ↦ ∃ p ∈ genericSet P G, ZFSet.pair ξ p ∈ W) (aleph1In M.carrier)
  have hS : S ∈ N := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ p ∈ ρ 1, ZFSet.pair (ρ 0) p ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    exact sep_mem_of_definable ((h.toDefinable1 (M := N) [genericSet P G, W]
      (by simp [hs hW, hGN])).of_iff
        fun _ _ ↦ Iff.rfl) hw
  obtain ⟨n, hn, hkn, hv⟩ := h G hG S hS ZFSet.sep_subset (fun γ hγ ↦ by
    obtain ⟨ξ, hξ, p, hp, hγξ, hpW⟩ := hGu γ hγ
    exact ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, p, (mem_genericSet hG.subset).mpr hp, hpW⟩, hγξ⟩) k hk
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨r, hr, h⟩ := hG.toIsFilter.exists_forall_lt
    (φ := fun v p ↦ ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ p ∈ W ∧ Val f ξ (zfNat m) v) m
    fun v hvm ↦ by
      obtain ⟨ξ, hξ, hval⟩ := hv v hvm
      obtain ⟨hξ, p, hp, hpW⟩ := ZFSet.mem_sep.mp hξ
      exact ⟨p, (mem_genericSet hG.subset).mp hp, ξ, hξ, hpW, hval⟩
  refine ⟨_, hn, hkn, r, hG.subset hr, fun v hvm ↦ ?_⟩
  obtain ⟨p, hp, ⟨ξ, hξ, hpW, hval⟩, hrp⟩ := h v hvm
  exact ⟨ξ, hξ, p, hG.subset hp, hpW, hval, hrp⟩

/-- The statement for a relation passes from a model to a smaller model. -/
theorem FillsRel.anti {N N' : Set ZFSet.{u}} (h : N ⊆ N') {w f B X : ZFSet.{u}}
    (hf : FillsRel N' w f B X) : FillsRel N w f B X :=
  fun W hW ↦ hf W (h hW)

end Filling

end TopologyByExample.Forcing
