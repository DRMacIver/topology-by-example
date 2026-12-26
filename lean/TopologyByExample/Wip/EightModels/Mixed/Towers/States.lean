/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

/-!
# States of the construction of generic conditions at a limit

A state at `n` is a pair of a condition of the layer `S n` which is generic for the later members of
the chain, and a residual condition in `N n` which is generic for the earlier ones. The first
component of a state decides the next residual condition. We prove that every state has a successor.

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
variable {E L N S S' S₂ T W c c' c₀ d h k p p' p₀ v w x x' z θ U 𝒩 Λ τ : ZFSet.{u}}

/-- Candidates remain candidates below stronger conditions. -/
theorem Cand.mono (h : Cand P Q T S₂ S S' N w p x p') (hx : P.Le x' x) :
    Cand P Q T S₂ S S' N w p x' p' := by
  obtain ⟨h₁, h₂, h₃, h₄, h₅, r, h₆, h₇, k, h₈, h₉, h₁₀⟩ := h
  exact ⟨h₁, h₂, h₃, h₄, h₅, r, h₆, h₇, k, h₈, h₉, P.le_trans hx h₁₀⟩

/-- Every nonempty set of elements of a well-ordered set has a least element. -/
theorem exists_least_of_wellOrder {A R : ZFSet.{u}} (hR : IsStrictWellOrder A R)
    {B : Set ZFSet.{u}} (hB : ∀ x ∈ B, x ∈ A) (hne : ∃ x, x ∈ B) :
    ∃ x ∈ B, ∀ y ∈ B, ZFSet.pair y x ∉ R := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨⟨m, hmA⟩, hm, hmin⟩ := hR.2.2.2.2.has_min {z | z.val ∈ B} ⟨⟨x, hB x hx⟩, hx⟩
  exact ⟨m, hm, fun y hy ↦ hmin ⟨y, hB y hy⟩ hy⟩

/-- Compatible conditions decide the same residual condition. -/
theorem Decides.unique {p₁ p₂ x₁ x₂ : ZFSet.{u}} (hW : IsStrictWellOrder S₂ W) (hS : IsLayer P S)
    (h₁ : Decides P Q W T S₂ S S' N w p x₁ p₁) (h₂ : Decides P Q W T S₂ S S' N w p x₂ p₂)
    (hx₁ : x₁ ∈ S) (hx₂ : x₂ ∈ S) (hz₁ : P.Le z x₁) (hz₂ : P.Le z x₂) : p₁ = p₂ := by
  obtain ⟨x, hx, h₃, h₄⟩ := hS.red z x₁ x₂ hx₁ hx₂ hz₁ hz₂
  rcases hW.2.2.2.1 p₁ h₁.1.2.1 p₂ h₂.1.2.1 with h | h | h
  · exact (h₂.2 p₁ h₁.1.2.1 h x hx.1 h₄ (h₁.1.mono h₃)).elim
  · exact h
  · exact (h₁.2 p₂ h₂.1.2.1 h x hx.1 h₃ (h₂.1.mono h₄)).elim

/-- The bounded part of a condition decides the same residual condition. -/
theorem Decides.bound {x₀ : ZFSet.{u}} (h : Decides P Q W T S₂ S S' N w p x p') (hB : Bdd P U S)
    (hU : ∀ k ∈ S, k ∈ N → k ∈ U) (hx₀ : x₀ ∈ U)
    (h₁ : ∀ a ∈ S, a ∈ U → P.Le x a → P.Le x₀ a)
    (h₂ : ∀ y ∈ S, y ∈ U → P.Le y x₀ → ∃ z ∈ S, P.Le z y ∧ P.Le z x) (hx₀S : x₀ ∈ S) :
    Decides P Q W T S₂ S S' N w p x₀ p' := by
  obtain ⟨⟨h₃, h₄, h₅, h₆, h₇, r, h₈, h₉, k, hk, hkr, hxk⟩, h⟩ := h
  refine ⟨⟨h₃, h₄, h₅, h₆, h₇, r, h₈, h₉, k, hk, hkr, h₁ k hkr.1 (hU k hkr.1 hk) hxk⟩,
    fun p₁ hp₁ hpp x' hx' hxx hc ↦ ?_⟩
  obtain ⟨a₃, a₄, a₅, a₆, a₇, r₁, a₈, a₉, k₁, hk₁, hkr₁, hxk₁⟩ := hc
  obtain ⟨x₁, hx₁, hx₁U, -, h₁₀, -⟩ := hB x' hx'
  obtain ⟨z, hz, h₁₁, h₁₂⟩ := h₂ x₁ hx₁ hx₁U (h₁₀ x₀ hx₀S hx₀ hxx)
  exact h p₁ hp₁ hpp z hz h₁₂ ⟨a₃, a₄, a₅, a₆, a₇, r₁, a₈, a₉, k₁, hk₁, hkr₁,
    P.le_trans h₁₁ (h₁₀ k₁ hkr₁.1 (hU k₁ hkr₁.1 hk₁) hxk₁)⟩

/-- The bounded part of a generic condition is generic. -/
theorem PGen.bound {c₁ : ZFSet.{u}} (h : PGen P.le S Q.P Q.le L c) (hB : Bdd P U S)
    (hU : ∀ k ∈ S, k ∈ L → k ∈ U) (hL : Model V θ L) (hc₁S : c₁ ∈ S) (hc₁ : c₁ ∈ U)
    (h₂ : ∀ y ∈ S, y ∈ U → P.Le y c₁ → ∃ z ∈ S, P.Le z y ∧ P.Le z c) :
    PGen P.le S Q.P Q.le L c₁ := by
  intro E hE hEd d hd hdc u hu
  obtain ⟨d₀, hd₀, hd₀U, -, h₃, h₄⟩ := hB d hd
  obtain ⟨z, hz, hzd, hzc⟩ := h₂ d₀ hd₀ hd₀U (h₃ c₁ hc₁S hc₁ hdc)
  obtain ⟨d', hd', hdz, u', hu', huu, e, he, heL, a, w, rfl, hda, huw⟩ := h E hE hEd z hz hzc u hu
  obtain ⟨_, _, he', ha, -⟩ := hEd.1 _ he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨d₁, hd₁, hd₁U, -, h₅, -⟩ := hB d' hd'
  obtain ⟨y, hy, h₆, h₇⟩ := h₄ d₁ hd₁ hd₁U (h₅ d₀ hd₀ hd₀U (P.le_trans hdz hzd))
  exact ⟨y, hy, h₇, u', hu', huu, _, he, heL, a, w, rfl, P.le_trans h₆
    (h₅ a ha (hU a ha (hL.unpair heL).1) hda), huw⟩

/-- The pair of `c` and `p` is a state. -/
structure IsState (P Q : ForcingPoset V) (T S₂ U S N c p : ZFSet.{u}) : Prop where
  c_U : c ∈ U
  c_mem : c ∈ S
  p_mem : p ∈ S₂
  p_N : p ∈ N
  c_gen : ∀ L ∈ T, N ⊆ L → PGen P.le S Q.P Q.le L c
  p_gen : ∀ L ∈ T, L ∈ N → PGen P.le S₂ Q.P Q.le L p
  red : ∃ k, RedTo P.P P.le S k p ∧ P.Le c k

variable (hD : RunData P Q θ T S₂ U c₀ p₀ 𝒩 Λ τ)

/-- The successor of a state is a state. -/
theorem Next.isState {n : ℕ} (h : Next P Q W T S₂ U (nth Λ n) (nth Λ (n + 1))
    (nth 𝒩 (n + 1)) (nth τ n) c p c' p') :
    IsState P Q T S₂ U (nth Λ (n + 1)) (nth 𝒩 (n + 1)) c' p' ∧ P.Le c' c ∧ P.Le p' p ∧
      TaskOK P Q S₂ (nth 𝒩 (n + 1)) (nth τ n) p' := by
  obtain ⟨x, hx, hxc, ⟨⟨h₁, h₂, h₃, h₄, h₅, -⟩, -⟩, h₆, hU, h₇, h₈, k, -, h₉⟩ := h
  exact ⟨⟨hU, h₆, h₂, h₁, h₈, h₄, k, h₉⟩, P.le_trans h₇ hxc, h₃, h₅⟩

include hD

/-- **Every state has a successor** below any given extension of its first component. -/
theorem RunData.exists_next (hW : IsStrictWellOrder S₂ W) {n : ℕ}
    (hs : IsState P Q T S₂ U (nth Λ n) (nth 𝒩 n) c p) (hd : d ∈ nth Λ n) (hdU : d ∈ U)
    (hdc : P.Le d c) :
    ∃ c' p', P.Le c' d ∧ Next P Q W T S₂ U (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n)
      d p c' p' := by
  have hNT := hD.mem (n + 1)
  have hN := hD.chain.model _ hNT
  obtain ⟨h₁, h₂, h₃, h₄, h₅, -⟩ := hD.param _ hNT
  have hsub : nth 𝒩 n ⊆ nth 𝒩 (n + 1) := (hD.succ n).elim (fun h ↦ h ▸ fun _ ↦ id)
    (hD.chain.subset (hD.mem n) hNT)
  obtain ⟨k, hk, hck⟩ := hs.red
  -- the members of the chain in the next submodel which are not earlier
  let T' := ZFSet.sep (fun L ↦ nth 𝒩 n ⊆ L) (T ∩ nth 𝒩 (n + 1))
  have hT' {L : ZFSet.{u}} : L ∈ T' ↔ (L ∈ T ∧ L ∈ nth 𝒩 (n + 1)) ∧ nth 𝒩 n ⊆ L := by
    rw [ZFSet.mem_sep, ZFSet.mem_inter]
  have hself (x : ZFSet.{u}) : x ∉ x := ZFSet.mem_irrefl x
  have hT'N : T' ∈ nth 𝒩 (n + 1) := by
    rcases hD.succ n with h | h
    · refine hN.finite_mem h₁ (Set.finite_empty.subset fun L hL ↦ ?_) fun L hL ↦ (hT'.mp hL).1.2
      obtain ⟨⟨-, h₆⟩, h₇⟩ := hT'.mp hL
      exact hself L (h₇ (h ▸ h₆))
    · exact hN.sep (hD.chain.coherent _ hNT) (PureDelta0.subset 1 0) [nth 𝒩 n] (by simpa using h)
        fun _ _ ↦ Iff.rfl
  have hT'c : IsChain V θ T' := by
    have h := (hD.chain.below hNT).part (P := fun L ↦ nth 𝒩 n ⊆ L) (PureDelta0.subset 1 0) [nth 𝒩 n]
      (by simpa using (hD.chain.model _ (hD.mem n)).elem.1) (fun _ ↦ Iff.rfl) fun L hL hP ↦ ?_
    · exact h
    · obtain ⟨hLT, hLN⟩ := ZFSet.mem_inter.mp hL
      rcases hD.chain.total _ (hD.mem n) L hLT with h | h | h
      · exact .inl (by simpa using h)
      · refine .inr fun K hK hKL hP' ↦ hself K (hP' (h.symm ▸ hKL))
      · exact (hself L (hP h)).elim
  -- the first candidate
  have hex : ∃ x ∈ nth Λ n, P.Le x d ∧ ∃ p', Cand P Q T S₂ (nth Λ n) (nth Λ (n + 1))
      (nth 𝒩 (n + 1)) (nth τ n) p x p' := by
    have key {E v : ZFSet.{u}} (hE : E ∈ nth 𝒩 (n + 1)) (hEd : DenseP P.le S₂ Q.P Q.le E)
        (hv : v ∈ Q.P) := exists_step hN (hsub (hD.Λ_N n)) (hD.Λ_N (n + 1)) h₃ h₁ h₂ h₄ h₅
      (hD.layer n) (hD.layer (n + 1)) hD.layer₂ (hD.mono n) hT'N hE hEd hd
      ((hs.c_gen _ hNT hsub).mono hdc) (fun L hL ↦ (hs.c_gen L (hT'.mp hL).1.1
        (hT'.mp hL).2).mono hdc) hs.p_mem (hsub hs.p_N) (fun L hL ↦ (hT'.mp hL).2 hs.p_N) hk
        (P.le_trans hdc hck) (hD.inn n T' hT'c (fun L hL ↦ (hT'.mp hL).1.1) (fun L hL ↦
          (hT'.mp hL).2) (ZFSet.rank_lt_of_mem hNT |>.trans' (ZFSet.rank_lt_of_mem hT'N))) hv
    have hold {p' : ZFSet.{u}} (hp' : P.Le p' p) (h : ∀ L ∈ T', PGen P.le S₂ Q.P Q.le L p') :
        ∀ L ∈ T, L ∈ nth 𝒩 (n + 1) → PGen P.le S₂ Q.P Q.le L p' := by
      intro L hLT hLN
      rcases hD.chain.total _ (hD.mem n) L hLT with h' | h' | h'
      · exact h L (hT'.mpr ⟨⟨hLT, hLN⟩, hD.chain.subset (hD.mem n) hLT h'⟩)
      · exact h L (hT'.mpr ⟨⟨hLT, hLN⟩, h' ▸ fun _ ↦ id⟩)
      · exact (hs.p_gen L hLT h').mono hp'
    by_cases ht : ∃ E h, nth τ n = ZFSet.pair E h ∧ E ∈ nth 𝒩 (n + 1) ∧
        DenseP P.le S₂ Q.P Q.le E ∧ ∃ v ∈ Q.P, Tr Q v h (nth 𝒩 (n + 1))
    · obtain ⟨E, h, he, hE, hEd, v, hv, hvh⟩ := ht
      obtain ⟨x, hx, hxd, p', hp'N, hp', hpp, hg, ⟨_, heE, heN, a, w, rfl, hpa, v', hvv, hvw⟩,
        r, hrN, hr, k', hk'N, hk', hxk⟩ := key hE hEd hv
      refine ⟨x, hx, hxd, p', hp'N, hp', hpp, hold hpp hg, fun E' _ h' _ he' _ _ _ ↦ ?_, r, hrN,
        hr, k', hk'N, hk', hxk⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
      have hw := hvw.mem_right
      have haw := hN.trans heN
      have hawV := of_pair_mem haw
      exact ⟨a, hawV.1, w, hawV.2, heE, heN, hpa, (hvh w hw (hN.unpair heN).2).2 v' hvv.mem_left
        hvv hvw⟩
    · have hE := TreePoset.model_prod_mem hN h₃ h₄
      obtain ⟨x, hx, hxd, p', hp'N, hp', hpp, hg, -, r, hrN, hr, k', hk'N, hk', hxk⟩ :=
        key hE ⟨fun e he ↦ by
          obtain ⟨a, ha, w, hw, rfl⟩ := ZFSet.mem_prod.mp he
          exact ⟨a, w, rfl, ha, hw⟩, fun a ha w hw ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hw⟩, a, w,
            rfl, P.le_refl a (hD.layer₂.subset ha), Q.le_refl w hw⟩⟩ Q.one_mem_P
      exact ⟨x, hx, hxd, p', hp'N, hp', hpp, hold hpp hg, fun E' _ h' _ he' h₁ h₂ h₃ ↦
        (ht ⟨E', h', he', h₁, h₂, h₃⟩).elim, r, hrN, hr, k', hk'N, hk', hxk⟩
  obtain ⟨p', hp', hmin⟩ : ∃ p', (∃ x ∈ nth Λ n, P.Le x d ∧
      Cand P Q T S₂ (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n) p x p') ∧
      ∀ p₁ ∈ S₂, ZFSet.pair p₁ p' ∈ W → ¬ ∃ x ∈ nth Λ n, P.Le x d ∧
        Cand P Q T S₂ (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n) p x p₁ := by
    obtain ⟨x, hx, hxd, p₁, hp₁⟩ := hex
    obtain ⟨p', hp', hm⟩ := exists_least_of_wellOrder hW
      (B := {p' | p' ∈ S₂ ∧
      ∃ x ∈ nth Λ n, P.Le x d ∧ Cand P Q T S₂ (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1))
        (nth τ n) p x p'}) (fun _ h ↦ h.1)
        ⟨p₁, hp₁.2.1, x, hx, hxd, hp₁⟩
    exact ⟨p', hp'.2, fun p₁ hp₁ h h' ↦ hm p₁ ⟨hp₁, h'⟩ h⟩
  obtain ⟨x, hx, hxd, hc⟩ := hp'
  have hdec : Decides P Q W T S₂ (nth Λ n) (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n) p x p' :=
    ⟨hc, fun p₁ hp₁ h x' hx' hxx h' ↦ hmin p₁ hp₁ h ⟨x', hx', P.le_trans hxx hxd, h'⟩⟩
  obtain ⟨x, hx, hxU, hxd, hdec⟩ : ∃ x ∈ nth Λ n, x ∈ U ∧ P.Le x d ∧ Decides P Q W T S₂ (nth Λ n)
      (nth Λ (n + 1)) (nth 𝒩 (n + 1)) (nth τ n) p x p' := by
    obtain ⟨x₀, hx₀, hx₀U, -, h₆, h₇⟩ := hD.bdd n x hx
    exact ⟨x₀, hx₀, hx₀U, h₆ d hd hdU hxd, hdec.bound (hD.bdd n) (fun k hk hkN ↦ hD.mem_U _ hNT k
      (hD.sub n hk) hkN) hx₀U h₆ h₇ hx₀⟩
  obtain ⟨-, -, -, -, -, r, hrN, hr, k', hk', hk'r, hxk⟩ := hdec.1
  -- the later members of the chain
  have hNV := hN.elem.1
  let T₁ := ZFSet.sep (fun L ↦ nth 𝒩 (n + 1) ⊆ L) T
  have hT₁ {L : ZFSet.{u}} : L ∈ T₁ ↔ L ∈ T ∧ nth 𝒩 (n + 1) ⊆ L := ZFSet.mem_sep
  have hT₁c : IsChain V θ T₁ := by
    refine hD.chain.part (PureDelta0.subset 1 0) [nth 𝒩 (n + 1)] (by simpa using hNV)
      (fun _ ↦ Iff.rfl) fun L hLT hP ↦ ?_
    rcases hD.chain.total _ hNT L hLT with h | h | h
    · exact .inl (by simpa using h)
    · refine .inr fun K hK hKL hP' ↦ hself K (hP' (h.symm ▸ hKL))
    · exact (hself L (hP h)).elim
  obtain ⟨c', hc', hcx, hcr, hg⟩ := hD.out n T₁ hT₁c (fun L hL ↦ (hT₁.mp hL).1)
    (fun L hL ↦ (hT₁.mp hL).2) x hx (fun L hL ↦ (hs.c_gen L (hT₁.mp hL).1
      (hsub.trans (hT₁.mp hL).2)).mono (P.le_trans hxd hdc)) r hr.1
        (fun L hL ↦ (hT₁.mp hL).2 hrN) k' hk'r hxk
  obtain ⟨c₁, hc₁, hc₁U, -, h₆, h₇⟩ := hD.bdd (n + 1) c' hc'
  have hc₁x := h₆ x (hD.mono n hx) hxU hcx
  exact ⟨c₁, p', P.le_trans hc₁x hxd, x, hx, hxd, hdec, hc₁, hc₁U, hc₁x,
    fun L hL hNL ↦ (hg L (hT₁.mpr ⟨hL, hNL⟩)).bound (hD.bdd (n + 1)) (fun a ha haL ↦
      hD.mem_U L hL a (hD.sub _ ha) haL) (hD.chain.model L hL) hc₁ hc₁U h₇, r, hr.1, hr,
        h₆ r hr.1 (hD.mem_U _ hNT r (hD.sub _ hr.1) hrN) hcr⟩

end TopologyByExample.Forcing.EightModels.Mixed
