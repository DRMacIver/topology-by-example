/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# Strategies in the ground model

Consider a game of length `ω` in which one player chooses members of a set `Y` and the other
answers by changing a state in `X` and announcing a member of `Z`. If the second player can always
continue then a transitive model contains a strategy, as a function from finite sequences of
moves to announcements. Against each sequence of moves in the model it gives a sequence of
states which is also in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The transition of a play at stage `n`, read from a function `F`. -/
private def Trans (I V F n x y j : ZFSet.{u}) : Prop :=
  ∃ i ∈ I, ∃ v ∈ V, v = ZFSet.pair x y ∧ i = ZFSet.pair n v ∧ ZFSet.pair i j ∈ F

private theorem trans_def {I V F : ZFSet.{u}} (hI : I ∈ M) (hV : V ∈ M) (hF : F ∈ M)
    (a b c d : ℕ) : DefinablePred M (fun ρ ↦ Trans I V F (ρ a) (ρ b) (ρ c) (ρ d)) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  exact (DefinablePred.bex_const ht hI (DefinablePred.bex_const ht hV
    ((Delta0Pred.isPair ht hn (b + 2) (c + 2) 0).and
      ((Delta0Pred.isPair ht hn (a + 2) 0 1).and
        (Delta0Pred.pair_mem_const ht hn hF 1 (d + 2)))).toDefinable)).of_iff fun _ _ ↦ Iff.rfl

/-- The sequence `r` records the states of the play against `σ`, ending with the
announcement `z`. -/
private def Run (X Y Z I V J F x₀ σ z : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ r ∈ finSeqs X, n ∈ dom σ ∧ (∀ m ∈ dom σ, m ∈ n ∨ m = n) ∧
    (∃ e ∈ ZFSet.omega, e = ∅ ∧ ZFSet.pair e x₀ ∈ r) ∧
    (∀ k ∈ n, ∃ x ∈ X, ∃ y ∈ Y, ∃ x' ∈ X, ∃ z' ∈ Z, ∃ j ∈ J, ∃ k' ∈ ZFSet.omega,
      k' = insert k k ∧ j = ZFSet.pair x' z' ∧ ZFSet.pair k x ∈ r ∧ ZFSet.pair k y ∈ σ ∧
        ZFSet.pair k' x' ∈ r ∧ Trans I V F k x y j) ∧
    ∃ x ∈ X, ∃ y ∈ Y, ∃ x' ∈ X, ∃ j ∈ J, j = ZFSet.pair x' z ∧ ZFSet.pair n x ∈ r ∧
      ZFSet.pair n y ∈ σ ∧ Trans I V F n x y j

private theorem run_def {X Y Z I V J F x₀ : ZFSet.{u}} (hX : X ∈ M) (hY : Y ∈ M) (hZ : Z ∈ M)
    (hI : I ∈ M) (hV : V ∈ M) (hJ : J ∈ M) (hF : F ∈ M) (hx : x₀ ∈ M) :
    Definable2 M (Run X Y Z I V J F x₀) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : DefinablePred M (fun ρ ↦ ∃ e ∈ ZFSet.omega, e = ∅ ∧ ZFSet.pair e x₀ ∈ ρ 0) :=
    (DefinablePred.bex_const ht hw (((PureDelta0.isEmpty 0).toDefinablePred).and
      (((Delta0Pred.pair_mem ht hn 1 0 2).spec hx).toDefinable))).of_iff fun _ _ ↦ Iff.rfl
  have h2 : DefinablePred M (fun ρ ↦ ∀ m ∈ dom (ρ 2), m ∈ ρ 1 ∨ m = ρ 1) :=
    (PureDelta0.ball_dom 2 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).toDefinablePred
  have h3 : DefinablePred M (fun ρ ↦ ∀ k ∈ ρ 1, ∃ x ∈ X, ∃ y ∈ Y, ∃ x' ∈ X, ∃ z' ∈ Z, ∃ j ∈ J,
      ∃ k' ∈ ZFSet.omega, k' = insert k k ∧ j = ZFSet.pair x' z' ∧ ZFSet.pair k x ∈ ρ 0 ∧
        ZFSet.pair k y ∈ ρ 2 ∧ ZFSet.pair k' x' ∈ ρ 0 ∧ Trans I V F k x y j) :=
    (DefinablePred.ball ht 1 (DefinablePred.bex_const ht hX (DefinablePred.bex_const ht hY
      (DefinablePred.bex_const ht hX (DefinablePred.bex_const ht hZ (DefinablePred.bex_const ht hJ
        (DefinablePred.bex_const ht hw
          (((PureDelta0.isSucc 6 0).and ((PureDelta0.isPair 3 2 1).and
            ((PureDelta0.pair_mem 6 5 7).and ((PureDelta0.pair_mem 6 4 9).and
              (PureDelta0.pair_mem 0 3 7))))).toDefinablePred.and
                (trans_def hI hV hF 6 5 4 1))))))))).of_iff fun ρ _ ↦ by
      simp only [envCons_zero, envCons_succ, and_assoc]
  have h4 : DefinablePred M (fun ρ ↦ ∃ x ∈ X, ∃ y ∈ Y, ∃ x' ∈ X, ∃ j ∈ J,
      j = ZFSet.pair x' (ρ 3) ∧ ZFSet.pair (ρ 1) x ∈ ρ 0 ∧ ZFSet.pair (ρ 1) y ∈ ρ 2 ∧
        Trans I V F (ρ 1) x y j) :=
    (DefinablePred.bex_const ht hX (DefinablePred.bex_const ht hY (DefinablePred.bex_const ht hX
      (DefinablePred.bex_const ht hJ (((PureDelta0.isPair 1 7 0).and
        ((PureDelta0.pair_mem 5 3 4).and (PureDelta0.pair_mem 5 2 6))).toDefinablePred.and
          (trans_def hI hV hF 5 3 2 0)))))).of_iff fun ρ _ ↦ by
      simp only [envCons_zero, envCons_succ, and_assoc]
  exact (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht (finSeqs_mem_of_mem hX)
    ((PureDelta0.mem_dom 1 2).toDefinablePred.and (h2.and (h1.and (h3.and h4)))))).of_iff
      fun _ _ ↦ Iff.rfl

/-- The first `n` terms of an infinite sequence are a finite sequence. -/
theorem prefix_mem_finSeqs {A s : ZFSet.{u}} (hs : ZFSet.IsFunc ZFSet.omega A s) (n : ℕ) :
    ZFSet.IsFunc (zfNat n) A (restrict s (zfNat n)) ∧ restrict s (zfNat n) ∈ finSeqs A := by
  have h : ZFSet.IsFunc (zfNat n) A (restrict s (zfNat n)) := by
    refine ⟨fun p hp ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨hp, i, hi, y, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hs.1 hp)).2⟩
    · obtain ⟨y, hy, hu⟩ := hs.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩, fun z hz ↦ hu z (pair_mem_restrict.mp hz).1⟩
  exact ⟨h, mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, h⟩⟩

private theorem pair_mem_iff {A B s : ZFSet.{u}} (hs : ZFSet.IsFunc A B s) {i y : ZFSet.{u}}
    (hi : i ∈ A) : ZFSet.pair i y ∈ s ↔ y = apply s i :=
  ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hs) h).symm, fun h ↦ h ▸
    pair_apply_mem (isFunction_of_isFunc hs) ((dom_eq_of_isFunc hs).symm ▸ hi)⟩

/-- A strategy for a game in which every move can be answered. The number of the stage, the
state, the move, the next state and the announcement are the arguments of `S` in that order. -/
theorem exists_strategy {X Y Z x₀ : ZFSet.{u}} (hX : X ∈ M) (hY : Y ∈ M) (hZ : Z ∈ M)
    (hx₀ : x₀ ∈ X) (hne : ∃ z, z ∈ Z)
    {S : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hS : DefinablePred M (fun ρ ↦ S (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)))
    (h : ∀ n ∈ ZFSet.omega, ∀ x ∈ X, ∀ y ∈ Y, ∃ x' ∈ X, ∃ z ∈ Z, S n x y x' z) :
    ∃ W ∈ M, ZFSet.IsFunc (finSeqs Y) Z W ∧
      ∀ s ∈ M, ZFSet.IsFunc ZFSet.omega Y s → ∃ t ∈ M, ZFSet.IsFunc ZFSet.omega X t ∧
        apply t ∅ = x₀ ∧ ∀ k : ℕ, S (zfNat k) (apply t (zfNat k)) (apply s (zfNat k))
          (apply t (zfNat (k + 1))) (apply W (restrict s (zfNat (k + 1)))) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let V := ZFSet.prod X Y
  let I := ZFSet.prod ZFSet.omega V
  let J := ZFSet.prod X Z
  have hV : V ∈ M := prod_mem hX hY
  have hI : I ∈ M := prod_mem hw hV
  have hJ : J ∈ M := prod_mem hX hZ
  let P (i j : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ x ∈ X, ∃ y ∈ Y, ∃ x' ∈ X, ∃ z ∈ Z, ∃ v ∈ V,
    v = ZFSet.pair x y ∧ i = ZFSet.pair n v ∧ j = ZFSet.pair x' z ∧ S n x y x' z
  have hP : Definable2 M P := (DefinablePred.bex_const ht hw (DefinablePred.bex_const ht hX
    (DefinablePred.bex_const ht hY (DefinablePred.bex_const ht hX (DefinablePred.bex_const ht hZ
      (DefinablePred.bex_const ht hV (((PureDelta0.isPair 4 3 0).and ((PureDelta0.isPair 5 0 6).and
        (PureDelta0.isPair 2 1 7))).toDefinablePred.and
          (hS.reindex (fun | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | _ => 1))))))))).of_iff
            fun ρ _ ↦ by
      simp only [P, Function.comp_apply, envCons_zero, envCons_succ, and_assoc]
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hI hJ hP fun i hi ↦ by
    obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp hi
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hv
    obtain ⟨x', hx', z, hz, hs⟩ := h n hn x hx y hy
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx', hz⟩, n, hn, x, hx, y, hy, x', hx', z, hz, _, hv,
      rfl, rfl, rfl, hs⟩
  have hT {n x y j : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ X) (hy : y ∈ Y) :
      Trans I V F n x y j ↔ j = apply F (ZFSet.pair n (ZFSet.pair x y)) := by
    have hv : ZFSet.pair x y ∈ V := ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
    have hi : ZFSet.pair n (ZFSet.pair x y) ∈ I := ZFSet.pair_mem_prod.mpr ⟨hn, hv⟩
    rw [← pair_mem_iff hFf hi]
    exact ⟨fun ⟨_, _, _, _, hv, hi, h⟩ ↦ by rwa [← hv, ← hi], fun h ↦ ⟨_, hi, _, hv, rfl, rfl, h⟩⟩
  have hTS {n x y x' z : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hx : x ∈ X) (hy : y ∈ Y)
      (h : Trans I V F n x y (ZFSet.pair x' z)) : S n x y x' z := by
    have hi : ZFSet.pair n (ZFSet.pair x y) ∈ I :=
      ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩
    obtain ⟨n₁, -, x₁, -, y₁, -, x₂, -, z₂, -, v, -, rfl, h1, h2, hs⟩ := hFs _ hi
    rw [← (hT hn hx hy).mp h] at h2
    obtain ⟨rfl, hv⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hv
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact hs
  let Q := Run X Y Z I V J F x₀
  have hx₀M := ht hX hx₀
  have hQ : Definable2 M Q := run_def hX hY hZ hI hV hJ hF hx₀M
  have hQ' : Definable2 M (fun σ z ↦ Q σ z ∨ ∀ z' ∈ Z, ¬ Q σ z') :=
    hQ.or ((DefinablePred.ball_const ht hZ
      (hQ.reindex (fun | 0 => 1 | _ => 0)).not).of_iff fun _ _ ↦ Iff.rfl)
  obtain ⟨W, hW, hWf, hWs⟩ := exists_selector_of_definable (finSeqs_mem_of_mem hY) hZ hQ'
    fun σ _ ↦ by
      by_cases hz : ∃ z ∈ Z, Q σ z
      · exact hz.imp fun _ h ↦ ⟨h.1, .inl h.2⟩
      · exact hne.imp fun _ h ↦ ⟨h, .inr fun z' h' hq ↦ hz ⟨z', h', hq⟩⟩
  refine ⟨W, hW, hWf, fun s hs hsf ↦ ?_⟩
  let R (k x x' : ZFSet.{u}) := ∃ y ∈ Y, ∃ z ∈ Z, ∃ j ∈ J, j = ZFSet.pair x' z ∧
    ZFSet.pair k y ∈ s ∧ Trans I V F k x y j
  have hR : Definable3 M R := (DefinablePred.bex_const ht hY (DefinablePred.bex_const ht hZ
    (DefinablePred.bex_const ht hJ ((PureDelta0.isPair 5 1 0).toDefinablePred.and
      ((Delta0Pred.pair_mem_const ht hn hs 3 2).toDefinable.and
        (trans_def hI hV hF 3 4 2 0)))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨t, htM, htf, ht0, htR⟩ := exists_sequence_of_definable hX hx₀ hR fun k hk x hx ↦ by
    have hy := apply_mem_codomain hsf hk
    have hj := apply_mem_codomain hFf (ZFSet.pair_mem_prod.mpr
      ⟨hk, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩)
    obtain ⟨x', hx', z, hz, he⟩ := ZFSet.mem_prod.mp hj
    exact ⟨x', hx', _, hy, z, hz, _, hj, he, (pair_mem_iff hsf hk).mpr rfl, (hT hk hx hy).mpr rfl⟩
  refine ⟨t, htM, htf, ht0, fun n ↦ ?_⟩
  have hnw := zfNat_mem_omega.{u} n
  have htX (k : ℕ) : apply t (zfNat k) ∈ X := apply_mem_codomain htf (zfNat_mem_omega k)
  have hsY (k : ℕ) : apply s (zfNat k) ∈ Y := apply_mem_codomain hsf (zfNat_mem_omega k)
  have hstep (k : ℕ) : ∃ z ∈ Z, Trans I V F (zfNat k) (apply t (zfNat k)) (apply s (zfNat k))
      (ZFSet.pair (apply t (zfNat (k + 1))) z) := by
    obtain ⟨y, -, z, hz, j, -, rfl, hy, h⟩ := htR _ (zfNat_mem_omega k)
    rw [(pair_mem_iff hsf (zfNat_mem_omega k)).mp hy] at h
    exact ⟨z, hz, h⟩
  let σ := restrict s (zfNat (n + 1))
  obtain ⟨hσf, hσ⟩ := prefix_mem_finSeqs hsf (n + 1)
  have hσd : dom σ = zfNat (n + 1) := dom_eq_of_isFunc hσf
  have hσs {k : ℕ} (hk : k ≤ n) {y : ZFSet.{u}} :
      ZFSet.pair (zfNat k) y ∈ σ ↔ y = apply s (zfNat k) := by
    rw [pair_mem_restrict, pair_mem_iff hsf (zfNat_mem_omega k)]
    exact and_iff_left (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk))
  have hex : ∃ z ∈ Z, Q σ z := by
    obtain ⟨z, hz, hzT⟩ := hstep n
    obtain ⟨-, hr⟩ := prefix_mem_finSeqs htf (n + 1)
    have hrt {k : ℕ} (hk : k ≤ n) : ZFSet.pair (zfNat k) (apply t (zfNat k)) ∈
        restrict t (zfNat (n + 1)) := pair_mem_restrict.mpr
      ⟨(pair_mem_iff htf (zfNat_mem_omega k)).mpr rfl, zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk)⟩
    refine ⟨z, hz, _, hnw, _, hr, hσd ▸ zfNat_mem_iff.mpr n.lt_succ_self, fun m hm ↦ ?_,
      ⟨_, ZFSet.omega_zero, rfl, by simpa only [zfNat, ht0] using hrt (Nat.zero_le n)⟩,
      fun k hk ↦ ?_, _, htX n, _, hsY n, _, htX (n + 1), _,
      ZFSet.pair_mem_prod.mpr ⟨htX _, hz⟩, rfl, hrt le_rfl, (hσs le_rfl).mpr rfl, hzT⟩
    · rw [hσd] at hm
      exact (ZFSet.mem_insert_iff.mp hm).symm
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnw hk)
      have hm := zfNat_mem_iff.mp hk
      obtain ⟨z', hz', hT'⟩ := hstep m
      exact ⟨_, htX m, _, hsY m, _, htX (m + 1), z', hz', _,
        ZFSet.pair_mem_prod.mpr ⟨htX _, hz'⟩, _, zfNat_mem_omega (m + 1), rfl, rfl, hrt hm.le,
        (hσs hm.le).mpr rfl, hrt hm, hT'⟩
  have hrun := (hWs σ hσ).resolve_right fun hno ↦ by
    obtain ⟨z, hz, h⟩ := hex
    exact hno z hz h
  obtain ⟨m, hm, r, hr, hmd, hmax, ⟨e, -, rfl, h0⟩, hk, x, hx, y, hy, x', hx', j, hj, rfl, h1,
    h2, h3⟩ := hrun
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain rfl : m = n := by
    rw [hσd] at hmd hmax
    have hle := Nat.le_of_lt_succ (zfNat_mem_iff.mp hmd)
    rcases hmax (zfNat n) (zfNat_mem_iff.mpr n.lt_succ_self) with h | h
    · exact le_antisymm hle (zfNat_mem_iff.mp h).le
    · exact (zfNat_injective h).symm
  obtain ⟨a, -, hrf⟩ := mem_finSeqs.mp hr
  have hrF := isFunction_of_isFunc hrf
  have hrt (k : ℕ) (hkm : k ≤ m) : ZFSet.pair (zfNat k) (apply t (zfNat k)) ∈ r := by
    induction k with
    | zero => simpa only [zfNat, ht0] using h0
    | succ k ih =>
      obtain ⟨x, hx, y, hy, x', -, z', -, j, -, k', -, rfl, rfl, h1, h2, h3, h4⟩ :=
        hk _ (zfNat_mem_iff.mpr hkm)
      obtain rfl := hrF.2 _ _ _ h1 (ih (Nat.le_of_succ_le hkm))
      obtain rfl := (hσs (Nat.le_of_succ_le hkm)).mp h2
      obtain ⟨z, -, hz⟩ := hstep k
      have he := ((hT (zfNat_mem_omega k) hx hy).mp h4).trans
        ((hT (zfNat_mem_omega k) hx hy).mp hz).symm
      rw [← (ZFSet.pair_inj.mp he).1]
      exact h3
  obtain rfl := hrF.2 _ _ _ h1 (hrt m le_rfl)
  obtain rfl := (hσs le_rfl).mp h2
  obtain ⟨z, -, hz⟩ := hstep m
  have he := ((hT hnw hx hy).mp h3).trans ((hT hnw hx hy).mp hz).symm
  rw [(ZFSet.pair_inj.mp he).1] at h3
  exact hTS hnw hx hy h3

end TopologyByExample.Forcing
