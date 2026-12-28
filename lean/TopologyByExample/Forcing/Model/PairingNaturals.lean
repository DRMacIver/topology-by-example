/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Model.OrdinalAddition

/-!
# A pairing function on `ω`

Triangular numbers and Cantor's pairing function on `ω` as sets of a transitive model. It follows
that `ω × ω` injects into `ω` in the model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Step function for triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`. -/
def triStep (_ r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sUnion (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val))

/-- Triangular numbers `tri(n) = n * (n + 1) / 2` on `ω`, via `wfRec`. -/
def tri (n : ZFSet.{u}) : ZFSet.{u} :=
  wfRec triStep n

theorem mem_triStep {x r w : ZFSet.{u}} (hr : IsFunction r) :
    w ∈ triStep x r ↔ ∃ k y, ZFSet.pair k y ∈ r ∧ w ∈ ordAdd y (insert k k) := by
  unfold triStep
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨t, ht, hwt⟩
    obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
    exact ⟨k, apply r k, pair_apply_mem hr hk, hwt⟩
  · rintro ⟨k, y, hky, hw⟩
    refine ⟨ordAdd y (insert k k), ZFSet.mem_range.mpr ⟨⟨k, mem_dom.mpr ⟨y, hky⟩⟩, ?_⟩, hw⟩
    rw [apply_eq_of_mem hr hky]

theorem tri_zfNat (n : ℕ) : tri (zfNat.{u} n) = zfNat.{u} (n * (n + 1) / 2) := by
  induction n using Nat.strongRecOn with
  | ind n ih =>
    unfold tri
    rw [wfRec_eq]
    have hfn : IsFunction (wfRecGraph triStep (zfNat.{u} n)) := by
      refine ⟨fun p hp => ?_, fun a b₁ b₂ h₁ h₂ => ?_⟩
      · obtain ⟨y, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨y, wfRec triStep y, rfl⟩
      · obtain ⟨y₁, _, h1⟩ := mem_wfRecGraph.mp h₁
        obtain ⟨y₂, _, h2⟩ := mem_wfRecGraph.mp h₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        rfl
    cases n with
    | zero =>
      ext w
      rw [mem_triStep hfn]
      simp only [Nat.zero_mul, Nat.zero_div, zfNat, ZFSet.notMem_empty, iff_false,
        not_exists, not_and]
      intro k y hky
      obtain ⟨z, hz, _⟩ := mem_wfRecGraph.mp hky
      exact (ZFSet.notMem_empty _ hz).elim
    | succ n =>
      have htri_le : ∀ k ≤ n, k * (k + 1) / 2 + (k + 1) ≤ n * (n + 1) / 2 + (n + 1) := by
        intro k hk
        have hmul : k * (k + 1) ≤ n * (n + 1) := Nat.mul_le_mul hk (Nat.succ_le_succ hk)
        have hdiv : k * (k + 1) / 2 ≤ n * (n + 1) / 2 := Nat.div_le_div_right hmul
        omega
      have hstep : (n + 1) * (n + 1 + 1) / 2 = n * (n + 1) / 2 + (n + 1) := by
        have h1 : (n + 1) * (n + 1 + 1) = n * (n + 1) + 2 * (n + 1) := by
          rw [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]
          omega
        omega
      ext w
      rw [mem_triStep hfn, hstep]
      constructor
      · rintro ⟨k, y, hky, hw⟩
        obtain ⟨k', hk', hpair⟩ := mem_wfRecGraph.mp hky
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        have hkn : k ∈ ZFSet.omega :=
          isOrdinal_omega.isTransitive.mem_trans hk' (zfNat_mem_omega (n + 1))
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkn
        have hjn : j < n + 1 := zfNat_mem_iff.mp hk'
        have hj_ih : wfRec triStep (zfNat.{u} j) = zfNat.{u} (j * (j + 1) / 2) := ih j hjn
        rw [hj_ih] at hw
        change w ∈ ordAdd (zfNat.{u} (j * (j + 1) / 2)) (zfNat.{u} (j + 1)) at hw
        rw [ordAdd_zfNat] at hw
        exact (zfNat_subset_iff.mpr (htri_le j (by omega))) hw
      · intro hw
        have hn_mem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self n)
        refine ⟨zfNat.{u} n, wfRec triStep (zfNat.{u} n),
          mem_wfRecGraph.mpr ⟨zfNat.{u} n, hn_mem, rfl⟩, ?_⟩
        change w ∈ ordAdd (tri (zfNat.{u} n)) (zfNat.{u} (n + 1))
        rw [ih n (Nat.lt_succ_self n), ordAdd_zfNat]
        exact hw

private theorem triStep_mem {x r : ZFSet.{u}} (_hx : x ∈ M) (hr : r ∈ M) :
    triStep x r ∈ M := by
  unfold triStep
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- Use replacement on `dom r` sending `k ↦ ordAdd (apply r k) (insert k k)`.
  let Q : ZFSet.{u} → ZFSet.{u} → Prop :=
    fun k z => ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧ z = ordAdd y s
  have hApp : Definable2 M (fun k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ ρ 1 = b) ∨
        ((∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∉ r) ∧ ρ 1 = ∅)) :=
      ((Delta0Pred.bex_const hTrans (ran_mem hr)
        ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).and (Delta0Pred.eq hNe 2 0))).or
        ((Delta0Pred.ball_const hTrans (ran_mem hr)
          (Delta0Pred.pair_mem_const hTrans hNe hr 1 0).not).and
          (Delta0Pred.isEmpty hTrans hNe 1))).toDefinable
    -- Note: `apply r k = sUnion { b ∈ ran r | pair k b ∈ r }`; when `r` is arbitrary, just build
    -- `apply r k` directly by `sUnion`:
    have h2 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 1, ∃ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r ∧ z ∈ b) ∧
        (∀ b ∈ ran r, ZFSet.pair (ρ 0) b ∈ r → b ⊆ ρ 1)) :=
      ((Delta0Pred.ball hTrans 1
        (Delta0Pred.bex_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 2 0).and (Delta0Pred.mem hNe 1 0)))).and
        (Delta0Pred.ball_const hTrans (ran_mem hr)
          ((Delta0Pred.pair_mem_const hTrans hNe hr 1 0).imp
            (Delta0Pred.subset hTrans hNe 0 2)))).toDefinable
    refine h2.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨b, hbr, hkb, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd b hbr hkb hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun b hbr hkb z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨hbr, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨b, hbr, hkb, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        exact ⟨b, ZFSet.mem_sep.mpr ⟨hbr, hkb⟩, hzb⟩
  have hQDef : Definable2 M Q :=
    DefinablePred.ex
      ((hApp.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
            (hOA.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))
  have hfun : ∀ k ∈ dom r, ∃! z, z ∈ M ∧ Q k z := by
    intro k hk
    have hkM := hTrans (dom_mem hr) hk
    have hyM := apply_mem hr hkM
    have hsM := TransitiveModel.insert_mem hkM hkM
    refine ⟨ordAdd (apply r k) (insert k k),
      ⟨ordAdd_mem hyM hsM, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩, ?_⟩
    rintro z ⟨_, y, _, rfl, s, _, rfl, rfl⟩
    rfl
  obtain ⟨B, hBM, hB⟩ := TransitiveModel.replacement_of_definable hQDef (dom_mem hr) hfun
  have heq : (ZFSet.range fun k : dom r => ordAdd (apply r k.val) (insert k.val k.val)) = B := by
    ext z
    rw [ZFSet.mem_range, hB]
    constructor
    · rintro ⟨⟨k, hk⟩, rfl⟩
      have hkM := hTrans (dom_mem hr) hk
      have hyM := apply_mem hr hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨ordAdd_mem hyM hsM, k, hk, apply r k, hyM, rfl, insert k k, hsM, rfl, rfl⟩
    · rintro ⟨_, k, hk, y, _, rfl, s, _, rfl, rfl⟩
      exact ⟨⟨k, hk⟩, rfl⟩
  rw [heq]
  exact TransitiveModel.sUnion_mem hBM

private theorem definable3_triStep :
    Definable3 M (fun x r z => z = triStep x r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hOA := definable3_ordAdd (M := M)
  -- `z = triStep x r` via `y = apply r k` jointly definable in `(r, k, y)`.
  have hApp3 : Definable3 M (fun r k y => y = apply r k) := by
    have h1 : DefinablePred M (fun ρ =>
        (∀ z ∈ ρ 2, ∃ p ∈ ρ 0, ∃ u ∈ p, ∃ a ∈ u, ∃ v ∈ p, ∃ b ∈ v,
          p = ZFSet.pair a b ∧ a = ρ 1 ∧ z ∈ b) ∧
        (∀ p ∈ ρ 0, ∀ u ∈ p, ∀ a ∈ u, ∀ v ∈ p, ∀ b ∈ v,
          p = ZFSet.pair a b → a = ρ 1 → b ⊆ ρ 2)) :=
      ((Delta0Pred.ball hTrans 2
        (Delta0Pred.bex hTrans 1
          (Delta0Pred.bex hTrans 0
            (Delta0Pred.bex hTrans 0
              (Delta0Pred.bex hTrans 2
                (Delta0Pred.bex hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).and
                    ((Delta0Pred.eq hNe 2 7).and (Delta0Pred.mem hNe 5 0))))))))).and
        (Delta0Pred.ball hTrans 0
          (Delta0Pred.ball hTrans 0
            (Delta0Pred.ball hTrans 0
              (Delta0Pred.ball hTrans 2
                (Delta0Pred.ball hTrans 0
                  ((Delta0Pred.isPair hTrans hNe 2 0 4).imp
                    ((Delta0Pred.eq hNe 2 6).imp
                      (Delta0Pred.subset hTrans hNe 0 7))))))))).toDefinable
    refine h1.of_iff fun ρ _ => ?_
    unfold apply
    constructor
    · rintro ⟨hfwd, hbwd⟩
      ext z
      rw [ZFSet.mem_sUnion]
      constructor
      · intro hz
        obtain ⟨p, hpr, _, _, a, _, _, _, b, _, hpeq, rfl, hzb⟩ := hfwd z hz
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hpeq ▸ hpr⟩, hpeq ▸ hpr⟩, hzb⟩
      · rintro ⟨b, hb, hzb⟩
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact hbwd (ZFSet.pair (ρ 1) b) hkb {ρ 1} (ZFSet.mem_pair.mpr (Or.inl rfl)) (ρ 1)
          (ZFSet.mem_singleton.mpr rfl) {ρ 1, b} (ZFSet.mem_pair.mpr (Or.inr rfl)) b
          (ZFSet.mem_pair.mpr (Or.inr rfl)) rfl rfl hzb
    · intro heq
      refine ⟨fun z hz => ?_, fun p hpr _ _ a _ _ _ b _ hpeq haeq z hzb => ?_⟩
      · rw [heq, ZFSet.mem_sUnion] at hz
        obtain ⟨b, hb, hzb⟩ := hz
        obtain ⟨_, hkb⟩ := ZFSet.mem_sep.mp hb
        exact ⟨ZFSet.pair (ρ 1) b, hkb, {ρ 1}, ZFSet.mem_pair.mpr (Or.inl rfl), ρ 1,
          ZFSet.mem_singleton.mpr rfl, {ρ 1, b}, ZFSet.mem_pair.mpr (Or.inr rfl), b,
          ZFSet.mem_pair.mpr (Or.inr rfl), rfl, rfl, hzb⟩
      · rw [heq, ZFSet.mem_sUnion]
        have hkb : ZFSet.pair (ρ 1) b ∈ ρ 0 := haeq ▸ hpeq ▸ hpr
        exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ 1, hkb⟩, hkb⟩, hzb⟩
  -- `∃ d ∈ M, d = dom r ∧ (∀ w ∈ z, ∃ k ∈ d, ∃ y ∈ M, y = apply r k ∧ ∃ s ∈ M, s = insert k k ∧
  --   ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧ (∀ k ∈ d, ∀ y ∈ M, y = apply r k → ... → a ⊆ z)`
  have hPart1 : DefinablePred M (fun ρ =>
      ∀ w ∈ ρ 3, ∃ k ∈ ρ 0, ∃ y ∈ M, y = apply (ρ 2) k ∧
        ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) :=
    (DefinablePred.ball hTrans 3
      (DefinablePred.bex hTrans 1
        (DefinablePred.ex
          ((hApp3.reindex (fun | 0 => 5 | 1 => 1 | 2 => 0 | n => n)).and
            (DefinablePred.ex
              ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.and
                (DefinablePred.ex
                  ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
                    (Delta0Pred.mem hNe 4 0).toDefinable)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart2 : DefinablePred M (fun ρ =>
      ∀ k ∈ ρ 0, ∀ y ∈ M, y = apply (ρ 2) k →
        ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 3) :=
    (DefinablePred.ball hTrans 0
      (DefinablePred.all
        ((hApp3.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).imp
          (DefinablePred.all
            ((Delta0Pred.isSucc hTrans hNe 2 0).toDefinable.imp
              (DefinablePred.all
                ((hOA.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).imp
                  (Delta0Pred.subset hTrans hNe 0 7).toDefinable))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFull : DefinablePred M (fun ρ =>
      ∃ d ∈ M, d = dom (ρ 1) ∧
        (∀ w ∈ ρ 2, ∃ k ∈ d, ∃ y ∈ M, y = apply (ρ 1) k ∧
          ∃ s ∈ M, s = insert k k ∧ ∃ a ∈ M, a = ordAdd y s ∧ w ∈ a) ∧
        (∀ k ∈ d, ∀ y ∈ M, y = apply (ρ 1) k →
          ∀ s ∈ M, s = insert k k → ∀ a ∈ M, a = ordAdd y s → a ⊆ ρ 2)) :=
    DefinablePred.ex
      ((Delta0Pred.isDom hTrans hNe 2 0).toDefinable.and (hPart1.and hPart2))
  refine hFull.of_iff fun ρ hρ => ?_
  unfold triStep
  constructor
  · rintro ⟨d, _, rfl, hfwd, hbwd⟩
    ext w
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hw
      obtain ⟨k, hk, y, _, rfl, s, _, rfl, a, _, rfl, hwa⟩ := hfwd w hw
      exact ⟨ordAdd (apply (ρ 1) k) (insert k k), ZFSet.mem_range.mpr ⟨⟨k, hk⟩, rfl⟩, hwa⟩
    · rintro ⟨t, ht, hwt⟩
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact hbwd k hk _ hyM rfl _ hsM rfl _ (ordAdd_mem hyM hsM) rfl hwt
  · intro heq
    refine ⟨dom (ρ 1), dom_mem (hρ 1), rfl, fun w hw => ?_,
      fun k hk y _ hy s _ hs a _ ha w hwa => ?_⟩
    · rw [heq, ZFSet.mem_sUnion] at hw
      obtain ⟨t, ht, hwt⟩ := hw
      obtain ⟨⟨k, hk⟩, rfl⟩ := ZFSet.mem_range.mp ht
      have hkM := hTrans (dom_mem (hρ 1)) hk
      have hyM := apply_mem (hρ 1) hkM
      have hsM := TransitiveModel.insert_mem hkM hkM
      exact ⟨k, hk, _, hyM, rfl, _, hsM, rfl, _, ordAdd_mem hyM hsM, rfl, hwt⟩
    · rw [heq, ZFSet.mem_sUnion]
      refine ⟨a, ZFSet.mem_range.mpr ⟨⟨k, hk⟩, ?_⟩, hwa⟩
      rw [ha, hy, hs]

theorem tri_mem {n : ZFSet.{u}} (hn : n ∈ M) : tri n ∈ M :=
  wfRec_mem (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep hn

theorem definable2_tri : Definable2 M (fun n y => y = tri n) :=
  wfRec_definable (fun _ hx _ hr => triStep_mem hx hr) definable3_triStep

/-- Cantor pairing function `pairNat m n = tri(m + n) + m` on `ω`. -/
def pairNat (m n : ZFSet.{u}) : ZFSet.{u} :=
  ordAdd (tri (ordAdd m n)) m

theorem pairNat_zfNat (m n : ℕ) :
    pairNat (zfNat.{u} m) (zfNat.{u} n) = zfNat.{u} ((m + n) * (m + n + 1) / 2 + m) := by
  unfold pairNat
  rw [ordAdd_zfNat, tri_zfNat, ordAdd_zfNat]

theorem pairNat_mem {m n : ZFSet.{u}} (hm : m ∈ M) (hn : n ∈ M) : pairNat m n ∈ M :=
  ordAdd_mem (tri_mem (ordAdd_mem hm hn)) hm

theorem pairNat_mem_omega {m n : ZFSet.{u}} (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    pairNat m n ∈ ZFSet.omega := by
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hn
  rw [pairNat_zfNat]
  exact zfNat_mem_omega _

theorem pairNat_inj {m₁ n₁ m₂ n₂ : ZFSet.{u}}
    (hm₁ : m₁ ∈ ZFSet.omega) (hn₁ : n₁ ∈ ZFSet.omega)
    (hm₂ : m₂ ∈ ZFSet.omega) (hn₂ : n₂ ∈ ZFSet.omega)
    (heq : pairNat m₁ n₁ = pairNat m₂ n₂) : m₁ = m₂ ∧ n₁ = n₂ := by
  obtain ⟨a₁, rfl⟩ := mem_omega_iff.mp hm₁
  obtain ⟨b₁, rfl⟩ := mem_omega_iff.mp hn₁
  obtain ⟨a₂, rfl⟩ := mem_omega_iff.mp hm₂
  obtain ⟨b₂, rfl⟩ := mem_omega_iff.mp hn₂
  rw [pairNat_zfNat, pairNat_zfNat] at heq
  have hnat := zfNat_injective heq
  have hsum : a₁ + b₁ = a₂ + b₂ := by
    by_contra hne
    have hlt_or : a₁ + b₁ < a₂ + b₂ ∨ a₂ + b₂ < a₁ + b₁ := by omega
    have hbound : ∀ s t, s < t → s * (s + 1) / 2 + s < t * (t + 1) / 2 := by
      intro s t hst
      have hs1 : (s + 1) * (s + 2) / 2 = s * (s + 1) / 2 + (s + 1) := by
        have : (s + 1) * (s + 2) = s * (s + 1) + 2 * (s + 1) := by
          simp only [Nat.mul_add, Nat.add_mul, Nat.one_mul, Nat.mul_one]; omega
        omega
      have hle : (s + 1) * (s + 2) ≤ t * (t + 1) :=
        Nat.mul_le_mul (by omega) (by omega)
      have hdiv : (s + 1) * (s + 2) / 2 ≤ t * (t + 1) / 2 := Nat.div_le_div_right hle
      omega
    rcases hlt_or with h | h
    · have := hbound (a₁ + b₁) (a₂ + b₂) h; omega
    · have := hbound (a₂ + b₂) (a₁ + b₁) h; omega
  have ha : a₁ = a₂ := by rw [hsum] at hnat; omega
  have hb : b₁ = b₂ := by omega
  exact ⟨congrArg zfNat ha, congrArg zfNat hb⟩

theorem definable3_pairNat : Definable3 M (fun m n z => z = pairNat m n) := by
  have hOA := definable3_ordAdd (M := M)
  have hT := definable2_tri (M := M)
  have hDef : DefinablePred M (fun ρ =>
      ∃ s ∈ M, s = ordAdd (ρ 0) (ρ 1) ∧
      ∃ t ∈ M, t = tri s ∧ ρ 2 = ordAdd t (ρ 0)) :=
    DefinablePred.ex
      ((hOA.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hT.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (hOA.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | n => n)))))
  refine hDef.of_iff fun ρ hρ => ?_
  unfold pairNat
  constructor
  · rintro ⟨s, _, rfl, t, _, rfl, hz⟩
    exact hz
  · intro hz
    have hsM := ordAdd_mem (hρ 0) (hρ 1)
    exact ⟨_, hsM, rfl, _, tri_mem hsM, rfl, hz⟩

/-- `ω × ω` injects into `ω` inside `M`. -/
theorem hasInjectionIn_omega_prod_omega :
    HasInjectionIn M (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPN := definable3_pairNat (M := M)
  let f := ZFSet.sep (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n))
    (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)
  have hfM : f ∈ M := by
    have hP : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        ∃ u ∈ M, u = ZFSet.pair m n ∧ ∃ z ∈ M, z = pairNat m n ∧ p = ZFSet.pair u z) :=
      DefinablePred.bex_const hTrans hW
        (DefinablePred.bex_const hTrans hW
          (DefinablePred.ex
            ((Delta0Pred.isPair hTrans hNe 2 1 0).toDefinable.and
              (DefinablePred.ex
                ((hPN.reindex (fun | 0 => 3 | 1 => 2 | 2 => 0 | n => n)).and
                  (Delta0Pred.isPair hTrans hNe 1 0 4).toDefinable)))))
    have hP' : Definable1 M (fun p => ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
        p = ZFSet.pair (ZFSet.pair m n) (pairNat m n)) := by
      refine hP.of_iff fun ρ _ => ?_
      refine exists_congr fun m => and_congr_right fun hm =>
        exists_congr fun n => and_congr_right fun hn => ?_
      have hmM := hTrans hW hm
      have hnM := hTrans hW hn
      constructor
      · rintro ⟨u, _, rfl, z, _, rfl, hp⟩; exact hp
      · intro hp
        exact ⟨_, TransitiveModel.pair_mem hmM hnM, rfl, _, pairNat_mem hmM hnM, rfl, hp⟩
    exact TransitiveModel.sep_mem_of_definable hP'
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW hW) hW)
  have hmem : ∀ p, p ∈ f ↔ ∃ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega,
      p = ZFSet.pair (ZFSet.pair m n) (pairNat m n) := by
    intro p
    simp only [f, ZFSet.mem_sep, and_iff_right_iff_imp]
    rintro ⟨m, hm, n, hn, rfl⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hn⟩, pairNat_mem_omega hm hn⟩
  have hfunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega f := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨m, hm, n, hn, rfl⟩ := ZFSet.mem_prod.mp hx
    refine ⟨pairNat m n, (hmem _).mpr ⟨m, hm, n, hn, rfl⟩, fun y hy => ?_⟩
    obtain ⟨m', _, n', _, hpair⟩ := (hmem _).mp hy
    obtain ⟨hmn, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hmn
    rfl
  refine ⟨f, hfM, hfunc, fun x₁ _ x₂ _ y _ h₁ h₂ => ?_⟩
  obtain ⟨m₁, hm₁, n₁, hn₁, hp₁⟩ := (hmem _).mp h₁
  obtain ⟨m₂, hm₂, n₂, hn₂, hp₂⟩ := (hmem _).mp h₂
  obtain ⟨rfl, hy₁⟩ := ZFSet.pair_inj.mp hp₁
  obtain ⟨rfl, hy₂⟩ := ZFSet.pair_inj.mp hp₂
  obtain ⟨rfl, rfl⟩ := pairNat_inj hm₁ hn₁ hm₂ hn₂ (hy₁.symm.trans hy₂)
  rfl

end TopologyByExample.Forcing
