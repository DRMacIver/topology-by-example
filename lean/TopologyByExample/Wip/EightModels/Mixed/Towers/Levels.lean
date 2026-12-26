/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.States
public import TopologyByExample.Forcing.Internal.DependentChoice

/-!
# The sets of states of the construction of generic conditions at a limit

The sequence of the sets of states is an element of the model. Every state has predecessors at all
earlier levels, and it has successors below every extension of its first component. States with
compatible first components have the same residual condition.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P Q : ForcingPoset V}
variable {S₂ T W c c' c₀ d p p' p₀ z θ U 𝒩 Λ τ 𝒮 : ZFSet.{u}} {m n : ℕ}

/-- The sequence `𝒮` consists of the sets of states at all levels. -/
structure IsLevels (P Q : ForcingPoset V) (W T S₂ U c₀ p₀ 𝒩 Λ τ 𝒮 : ZFSet.{u}) : Prop where
  mem : 𝒮 ∈ V
  order : IsStrictWellOrder S₂ W
  zero : ∀ c p, ZFSet.pair c p ∈ nth 𝒮 0 ↔ c = c₀ ∧ p = p₀
  succ : ∀ n c' p', ZFSet.pair c' p' ∈ nth 𝒮 (n + 1) ↔ ∃ c p, ZFSet.pair c p ∈ nth 𝒮 n ∧
    Next P Q W T S₂ U (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n) c p c' p'

/-- The sequence of the sets of states exists. -/
theorem RunData.exists_isLevels (hD : RunData P Q θ T S₂ U c₀ p₀ 𝒩 Λ τ) :
    ∃ W 𝒮, IsLevels P Q W T S₂ U c₀ p₀ 𝒩 Λ τ 𝒮 := by
  have hS := hD.layer₂.mem
  obtain ⟨W, hW, hWo⟩ := exists_strictWellOrder_mem (M := V) hS
  let B := ZFSet.prod S₂ S₂
  have hB : B ∈ V := prod_mem hS hS
  have h𝒩 := hD.𝒩_mem
  have hΛ := hD.Λ_mem
  have hτ := hD.τ_mem
  let R (k X z : ZFSet.{u}) : Prop := ∃ c ∈ V, ∃ p ∈ V, ∃ c' ∈ V, ∃ p' ∈ V, ZFSet.pair c p ∈ X ∧
    z = ZFSet.pair c' p' ∧ Next P Q W T S₂ U (apply Λ k) (apply Λ (insert k k))
      (apply 𝒩 (insert k k)) (apply τ k) c p c' p'
  have hR : Definable3 V R := by
    have ha {f : ZFSet.{u}} (hf : f ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :=
      EightModels.DefTerm.apply (.const hf) ht
    refine .ex' (.ex' (.ex' (.ex' (.and (.mem' (.pair (.var 3) (.var 2)) (.var 5)) (.and
      (.eq' (.var 6) (.pair (.var 1) (.var 0))) ?_)))))
    exact definable_next P Q hW hD.chain.mem hS hD.U_mem (ha hΛ (.var 4)) (ha hΛ (.succ (.var 4)))
      (ha h𝒩 (.succ (.var 4))) (ha hτ (.var 4)) (.var 3) (.var 2) (.var 1) (.var 0)
  let St (k X Y : ZFSet.{u}) : Prop := ∀ z ∈ B, z ∈ Y ↔ R k X z
  have hSt : Definable3 V St := by
    refine .ball' (.const hB) (.iff (.mem' (.var 0) (.var 3)) (hR.app (.var 1) (.var 2) (.var 0)))
  have h₀ : {ZFSet.pair c₀ p₀} ∈ powersetIn V B := by
    have hm : ZFSet.pair c₀ p₀ ∈ B := ZFSet.pair_mem_prod.mpr ⟨hD.sub 0 hD.c_mem, hD.p_mem⟩
    exact (mem_powersetIn hB).mpr ⟨singleton_mem (trans hB hm), fun z hz ↦
      (ZFSet.mem_singleton.mp hz) ▸ hm⟩
  obtain ⟨𝒮, h𝒮, hf, hz, hs⟩ := exists_sequence_of_definable (powersetIn_mem hB) h₀ hSt
    fun k hk X hX ↦ by
      refine ⟨ZFSet.sep (R k X) B, (mem_powersetIn hB).mpr ⟨sep_mem_of_definable
        (hR.app (.const (trans omega_mem hk)) (.const (trans (powersetIn_mem hB) hX)) (.var 0)) hB,
          ZFSet.sep_subset⟩, fun z hz ↦ ?_⟩
      rw [ZFSet.mem_sep]
      exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩
  have hsub (n : ℕ) : nth 𝒮 n ⊆ B :=
    ((mem_powersetIn hB).mp (apply_mem_codomain hf (zfNat_mem_omega n))).2
  refine ⟨W, 𝒮, h𝒮, hWo, fun c p ↦ ?_, fun n c' p' ↦ ?_⟩
  · change _ ∈ apply 𝒮 ∅ ↔ _
    rw [hz, ZFSet.mem_singleton, ZFSet.pair_inj]
  · have h := hs (zfNat n) (zfNat_mem_omega n)
    constructor
    · intro hz
      obtain ⟨c, -, p, -, c₁, -, p₁, -, hcp, he, hn⟩ := (h _ (hsub (n + 1) hz)).mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨c, p, hcp, hn⟩
    · rintro ⟨c, p, hcp, hn⟩
      obtain ⟨hs', -⟩ := hn.isState
      have hm : ZFSet.pair c' p' ∈ B := ZFSet.pair_mem_prod.mpr ⟨hD.sub _ hs'.c_mem, hs'.p_mem⟩
      have h₁ := of_pair_mem (trans hB (hsub n hcp))
      have h₂ := of_pair_mem (trans hB hm)
      exact (h _ hm).mpr ⟨c, h₁.1, p, h₁.2, c', h₂.1, p', h₂.2, hcp, rfl, hn⟩

variable (hD : RunData P Q θ T S₂ U c₀ p₀ 𝒩 Λ τ) (hL : IsLevels P Q W T S₂ U c₀ p₀ 𝒩 Λ τ 𝒮)

include hD hL

/-- The members of the levels are states. -/
theorem IsLevels.isState (h : ZFSet.pair c p ∈ nth 𝒮 n) :
    IsState P Q T S₂ U (nth Λ n) (nth 𝒩 n) c p := by
  cases n with
  | zero =>
    obtain ⟨rfl, rfl⟩ := (hL.zero c p).mp h
    refine ⟨hD.c_U, hD.c_mem, hD.p_mem, (hD.param _ (hD.mem 0)).2.2.2.2.2,
      fun L hL _ ↦ hD.c_gen L hL,
      fun L hL hL0 ↦ (ZFSet.mem_irrefl _ (hD.least L hL hL0)).elim, hD.red⟩
  | succ n =>
    obtain ⟨_, _, -, h⟩ := (hL.succ n c p).mp h
    exact h.isState.1

/-- Every extension of the first component of a state has a successor of the state below it. -/
theorem IsLevels.up (h : ZFSet.pair c p ∈ nth 𝒮 n) (hd : d ∈ nth Λ n) (hdU : d ∈ U)
    (hdc : P.Le d c) : ∃ c' p', ZFSet.pair c' p' ∈ nth 𝒮 (n + 1) ∧ P.Le c' d := by
  obtain ⟨c', p', hc, x, hx, hxd, h'⟩ := hD.exists_next hL.order (hL.isState hD h) hd hdU hdc
  exact ⟨c', p', (hL.succ n c' p').mpr ⟨c, p, h, x, hx, P.le_trans hxd hdc, h'⟩, hc⟩

/-- States have successors at all later levels. -/
theorem IsLevels.up_le (h : ZFSet.pair c p ∈ nth 𝒮 n) (hd : d ∈ nth Λ n) (hdU : d ∈ U)
    (hdc : P.Le d c) (hnm : n < m) : ∃ c' p', ZFSet.pair c' p' ∈ nth 𝒮 m ∧ P.Le c' d := by
  induction m, hnm using Nat.le_induction with
  | base => exact hL.up hD h hd hdU hdc
  | succ m _ ih =>
    obtain ⟨c₁, p₁, h₁, h₂⟩ := ih
    have hs := hL.isState hD h₁
    obtain ⟨c', p', h₃, h₄⟩ := hL.up hD h₁ hs.c_mem hs.c_U
      (P.le_refl c₁ ((hD.layer m).subset hs.c_mem))
    exact ⟨c', p', h₃, P.le_trans h₄ h₂⟩

/-- Predecessors of states. -/
theorem IsLevels.down (hnm : n ≤ m) (h : ZFSet.pair c' p' ∈ nth 𝒮 m) :
    ∃ c p, ZFSet.pair c p ∈ nth 𝒮 n ∧ P.Le c' c ∧ P.Le p' p := by
  induction m, hnm using Nat.le_induction generalizing c' p' with
  | base =>
    have hs := hL.isState hD h
    exact ⟨c', p', h, P.le_refl c' ((hD.layer n).subset hs.c_mem),
      P.le_refl p' (hD.layer₂.subset hs.p_mem)⟩
  | succ m _ ih =>
    obtain ⟨c₁, p₁, h₁, hn⟩ := (hL.succ m c' p').mp h
    obtain ⟨-, h₂, h₃, -⟩ := hn.isState
    obtain ⟨c, p, h₄, h₅, h₆⟩ := ih h₁
    exact ⟨c, p, h₄, P.le_trans h₂ h₅, P.le_trans h₃ h₆⟩

omit hD in
/-- **Compatible states have the same residual condition.** -/
theorem IsLevels.unique (hS : ∀ n, IsLayer P (nth Λ n)) (h : ZFSet.pair c p ∈ nth 𝒮 n)
    (h' : ZFSet.pair c' p' ∈ nth 𝒮 n) (hz : P.Le z c) (hz' : P.Le z c') : p = p' := by
  induction n generalizing c p c' p' with
  | zero => rw [((hL.zero c p).mp h).2, ((hL.zero c' p').mp h').2]
  | succ n ih =>
    obtain ⟨c₁, p₁, h₁, x₁, hx₁, h₂, h₃, -, -, h₄, -⟩ := (hL.succ n c p).mp h
    obtain ⟨c₂, p₂, h₅, x₂, hx₂, h₆, h₇, -, -, h₈, -⟩ := (hL.succ n c' p').mp h'
    have hz₁ := P.le_trans hz h₄
    have hz₂ := P.le_trans hz' h₈
    obtain rfl := ih h₁ h₅ (P.le_trans hz₁ h₂) (P.le_trans hz₂ h₆)
    exact h₃.unique hL.order (hS n) h₇ hx₁ hx₂ hz₁ hz₂

omit hD in
/-- The task at `n` is done by the residual conditions of the states at `n + 1`. -/
theorem IsLevels.task (h : ZFSet.pair c p ∈ nth 𝒮 (n + 1)) :
    TaskOK P Q S₂ (nth 𝒩 (n + 1)) (nth τ n) p :=
  let ⟨_, _, _, hn⟩ := (hL.succ n c p).mp h
  hn.isState.2.2.2

/-- **Generic conditions at a limit.** If below the condition `c` the residual conditions of all
levels are forced, and all tasks are treated, then `c` is generic for all members of the chain. -/
theorem IsLevels.pGen (hc : ∀ d ∈ S₂, P.Le d c → ∀ n, ∃ c' p', ZFSet.pair c' p' ∈ nth 𝒮 n ∧
      ∃ y ∈ S₂, P.Le y d ∧ P.Le y p')
    (ht : ∀ N ∈ T, ∀ u ∈ Q.P, ∃ v ∈ Q.P, Q.Le v u ∧ ∃ h, Tr Q v h N ∧ ∀ E ∈ N, ∃ n,
      nth τ n = ZFSet.pair E h ∧ h ∈ V ∧ (N = nth 𝒩 (n + 1) ∨ N ∈ nth 𝒩 (n + 1))) :
    ∀ N ∈ T, PGen P.le S₂ Q.P Q.le N c := by
  intro N hN E hE hEd d hd hdc u hu
  obtain ⟨v, hv, hvu, h, hvh, hn⟩ := ht N hN u hu
  obtain ⟨n, hτ, hhV, hNn⟩ := hn E hE
  obtain ⟨c', p', hs, y, hy, hyd, hyp⟩ := hc d hd hdc (n + 1)
  rcases hNn with rfl | hNn
  · obtain ⟨a, -, x, -, h₁, h₂, h₃, h₄⟩ := hL.task hs E (trans (hD.chain.model _ hN).elem.1 hE) h
      hhV hτ hE hEd ⟨v, hv, hvh⟩
    obtain ⟨_, _, he, -, hx⟩ := hEd.1 _ h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨y, hy, hyd, v, hv, hvu, _, h₁, h₂, a, x, rfl, P.le_trans hyp h₃,
      (hvh x hx ((hD.chain.model _ hN).unpair h₂).2).1.mpr h₄⟩
  · obtain ⟨d', hd', h₁, u', hu', h₂, h₃⟩ := (hL.isState hD hs).p_gen N hN hNn E hE hEd y hy hyp
      u hu
    exact ⟨d', hd', P.le_trans h₁ hyd, u', hu', h₂, h₃⟩

end TopologyByExample.Forcing.EightModels.Mixed
