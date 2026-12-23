/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Amalgam
public import TopologyByExample.Wip.EightModels.Mixed.Towers.Levels

/-!
# The thread of the states

Let `σ` be a cut at which threads are formed, and let the sets of states of a construction belong to
cuts which converge to `σ`. The conditions below states form a coherent system. So there is a thread
below which the residual conditions are forced. A stronger condition is generic for all members of
the chain of submodels.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A Q : ForcingPoset M.carrier}
  {C H S₂ T W c c' c₀ d h i j p p₀ q q₀ w x y z θ η σ 𝒩 Λ τ 𝒮 : ZFSet.{u}} {m n : ℕ}

/-- Conditions with a bounded prefix and a tail born before `θ`. -/
theorem IsSystem.exists_split (hC : F.IsSystem C) (hσ : σ ∈ F.κ) (hθ : F.Seg θ)
    (h₁ : c ∈ F.conds C θ j) (h₂ : c ∈ F.conds C (insert σ σ) σ) :
    ∃ q h, F.Pre σ q ∧ InH C θ h ∧ c = q ∪ h := by
  obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem hθ.mem).mp h₁
  have hs := insert_subset_κ hσ
  obtain ⟨q', h', hq', hh', he⟩ := (mem_conds hC.mem (insert_mem (trans F.κ_mem hσ)
    (trans F.κ_mem hσ))).mp h₂
  have h₃ := restrict_union hq.1 (hC.isTail hθ.subset hh)
  rw [he, restrict_union hq'.1 (hC.isTail hs hh')] at h₃
  exact ⟨q, h, h₃ ▸ hq', hh, rfl⟩

/-- The conditions whose prefix and tail are bounded by `σ` form a layer. -/
theorem adm_succ (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z) : F.Adm (insert σ σ) σ := by
  have hσo := F.κ_ord.mem hσ
  have hb := hσo.isTransitive _ (F.limit σ hZ).1
  refine ⟨⟨insert_subset_κ hσ, ZFSet.isOrdinal_succ hσo⟩, ⟨F.κ_ord.isTransitive _ hσ, hσo⟩,
    fun x hx ↦ ZFSet.mem_insert_of_mem _ (hb hx), hb, fun h ↦ ?_, fun _ ↦ id⟩
  exact ZFSet.mem_irrefl _ ((F.limit _ h).2 σ (ZFSet.mem_insert _ _))

/-- A sequence of cuts which converges to `σ`. -/
structure Conv (F : Frame M) (σ H : ZFSet.{u}) : Prop where
  mem : H ∈ M.carrier
  cut : ∀ n, F.Cut σ (nth H n)
  mono : ∀ n, nth H n ⊆ nth H (n + 1)
  cofinal : ∀ ν ∈ σ, ∃ n, ν ∈ nth H n

theorem Conv.le (hH : F.Conv σ H) (hnm : n ≤ m) : nth H n ⊆ nth H m := by
  induction m, hnm using Nat.le_induction with
  | base => exact fun _ ↦ id
  | succ m _ ih => exact ih.trans (hH.mono m)

theorem Conv.lt (hH : F.Conv σ H) (h : nth H n ∈ nth H m) : n < m :=
  not_le.mp fun hmn ↦ ZFSet.mem_irrefl _ (hH.le hmn h)

variable (hC : F.IsSystem C) (hA : F.IsPoset C F.κ F.κ A) (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z)
  (hH : F.Conv σ H) (hΛ : ∀ n, nth Λ n = F.conds C (nth H n) j) (hσj : σ ⊆ j)
  (hD : RunData A Q θ T S₂ (F.conds C (insert σ σ) σ) c₀ p₀ 𝒩 Λ τ)
  (hL : IsLevels A Q W T S₂ (F.conds C (insert σ σ) σ) c₀ p₀ 𝒩 Λ τ 𝒮)

include hC hA hσ in
/-- The order between conditions with bounded prefixes. -/
theorem IsPoset.le_pre {q' h' : ZFSet.{u}} (hq' : F.Pre σ q') (hh' : InH C (insert σ σ) h')
    (hq : F.Pre σ q) (hh : InH C (insert σ σ) h) :
    A.Le (q' ∪ h') (q ∪ h) ↔ F.LE C h' q' h q :=
  hA.le_iff' hC hq'.1 (hh'.mono (insert_subset_κ hσ)) hq.1 (hh.mono (insert_subset_κ hσ))

include hC hA hσ hZ in
/-- Extensions of bounded conditions can be bounded. -/
theorem IsPoset.exists_bounded (hx : x ∈ F.conds C (insert σ σ) σ)
    (hy : y ∈ F.conds C (insert σ σ) σ) (hzx : A.Le z x) (hzy : A.Le z y) :
    ∃ q h, F.Pre σ q ∧ InH C (insert σ σ) h ∧ A.Le (q ∪ h) x ∧ A.Le (q ∪ h) y := by
  obtain ⟨k, hk, h₁, h₂⟩ := ((adm_succ hσ hZ).isLayer hC hA).red z x y hx hy hzx hzy
  obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mp hk.1
  exact ⟨q, h, hq, hh, h₁, h₂⟩

include hC hA hσ hZ hH hΛ hσj hD hL in
/-- **The conditions below states have a lower bound.** Every extension of it is compatible with
the first components of states of arbitrarily high level. -/
theorem exists_thread_states : ∃ q h, F.Pre σ q ∧ InH C (insert σ σ) h ∧
    ∀ x ∈ F.conds C (insert σ σ) σ, A.Le x (q ∪ h) → ∀ ν ∈ σ, ∃ n, ν ∈ nth H n ∧ ∃ c p,
      ZFSet.pair c p ∈ nth 𝒮 n ∧ ∃ y ∈ F.conds C (insert σ σ) σ, A.Le y x ∧ A.Le y c := by
  have hσo := F.κ_ord.mem hσ
  have hσs := F.κ_ord.isTransitive _ hσ
  have hσM := trans F.κ_mem hσ
  have hO := orders_κ hC
  have hs (n : ℕ) := (hH.cut n).subset hσ
  have hseg (n : ℕ) : F.Seg (nth H n) :=
    ⟨(hs n).trans (insert_subset_κ hσ), hσo.mem (hH.cut n).1⟩
  have hU {q h : ZFSet.{u}} (hq : F.Pre σ q) (hh : InH C (insert σ σ) h) :
      q ∪ h ∈ F.conds C (insert σ σ) σ :=
    (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mpr ⟨q, h, hq, hh, rfl⟩
  have hSn {n : ℕ} {q h : ZFSet.{u}} (hq : F.Pre σ q) (hh : InH C (nth H n) h) :
      q ∪ h ∈ nth Λ n := by
    rw [hΛ]
    exact (mem_conds hC.mem (hseg n).mem).mpr ⟨q, h, ⟨hq.1, hq.2.trans hσj⟩, hh, rfl⟩
  have hst {n : ℕ} {c p : ZFSet.{u}} (h : ZFSet.pair c p ∈ nth 𝒮 n) :
      ∃ q h, F.Pre σ q ∧ InH C (nth H n) h ∧ c = q ∪ h := by
    have h := hL.isState hD h
    exact hC.exists_split hσ (hseg n) (hΛ n ▸ h.c_mem) h.c_U
  have hle {q' h' q h : ZFSet.{u}} (hq' : F.Pre σ q') (hh' : InH C (insert σ σ) h')
      (hq : F.Pre σ q) (hh : InH C (insert σ σ) h) := hA.le_pre hC hσ hq' hh' hq hh
  obtain ⟨q₀, h₀, hq₀, hh₀, rfl⟩ := hst ((hL.zero _ _).mpr ⟨rfl, rfl⟩)
  let Inc (p : ZFSet.{u}) : Prop := ∀ t ∈ F.P.P, F.P.Le t p → ¬ F.P.Le t q₀
  have hinc {p p' : ZFSet.{u}} (h : Inc p) (hp : F.P.Le p' p) : Inc p' :=
    fun t ht htp ↦ h t ht (htp.trans hp)
  let R (k h q : ZFSet.{u}) : Prop := InH C (apply H k) h ∧ F.Pre σ q ∧ (Inc q ∨
    ∃ c ∈ M.carrier, ∃ p ∈ M.carrier, ZFSet.pair c p ∈ apply 𝒮 k ∧ A.Le (q ∪ h) c)
  let Φ (z : ZFSet.{u}) : Prop := ∃ h ∈ M.carrier, ∃ q ∈ M.carrier, ∃ k ∈ ZFSet.omega,
    z = ZFSet.pair (apply H k) (ZFSet.pair h q) ∧ R k h q
  let N := ZFSet.prod σ (ZFSet.prod (tails C σ) F.P.P)
  have hN : N ∈ M.carrier := prod_mem hσM (prod_mem (tails_mem hC.mem hσM) F.P.P_mem)
  have hΦ : Definable1 M.carrier Φ := by
    have hc := DefTerm.const (V := M.carrier) hC.mem
    have hle := definable_le F.P
    have hap := EightModels.DefTerm.apply (.const hH.mem) (.var (V := M.carrier) 0)
    refine .ex' (.ex' (.bex' (.const omega_mem) (.and (.eq' (.var 3) (.pair hap (.pair (.var 2)
      (.var 1)))) (.and (definable_inH.app hc hap (.var 2)) (.and (definable_pre (.const hσM)
        (.var 1)) (.or ?_ (.ex' (.ex' (.and (.mem' (.pair (.var 1) (.var 0))
          (EightModels.DefTerm.apply (.const hL.mem) (.var 2))) ((definable_le A).app
            (defTerm_union (.var 3) (.var 4)) (.var 1)))))))))))
    exact .ball' (.const F.P.P_mem) (.imp (hle.app (.var 0) (.var 2)) (.not (hle.app (.var 0)
      (.const (trans F.P.P_mem hq₀.1)))))
  let D := ZFSet.sep Φ N
  let J := ZFSet.sep (fun θ ↦ ∃ k ∈ ZFSet.omega, θ = apply H k) σ
  have hJ {θ : ZFSet.{u}} : θ ∈ J ↔ ∃ n : ℕ, θ = nth H n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, k, hk, rfl⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, rfl⟩
    · rintro ⟨n, rfl⟩
      exact ⟨(hH.cut n).1, _, zfNat_mem_omega n, rfl⟩
  have hJM : J ∈ M.carrier := by
    refine sep_mem_of_definable ?_ hσM
    exact .bex' (.const omega_mem) (.eq' (.var 1)
      (EightModels.DefTerm.apply (.const hH.mem) (.var 0)))
  let Rn (n : ℕ) (h q : ZFSet.{u}) : Prop := InH C (nth H n) h ∧ F.Pre σ q ∧ (Inc q ∨
    ∃ c p, ZFSet.pair c p ∈ nth 𝒮 n ∧ A.Le (q ∪ h) c)
  have hmem {θ h q : ZFSet.{u}} : ZFSet.pair θ (ZFSet.pair h q) ∈ D ↔
      ∃ n : ℕ, θ = nth H n ∧ Rn n h q := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, h', -, q', -, k, hk, he, H₁, H₂, H₃⟩
      obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨n, rfl, H₁, H₂, H₃.imp_right fun ⟨c, _, p, _, h⟩ ↦ ⟨c, p, h⟩⟩
    · rintro ⟨n, rfl, H₁, H₂, H₃⟩
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨(hH.cut n).1, ZFSet.pair_mem_prod.mpr
        ⟨mem_tails.mpr (H₁.mono (hσo.isTransitive _ (hH.cut n).1)), H₂.1⟩⟩, h, H₁.mem hC.mem, q,
          trans F.P.P_mem H₂.1, _, zfNat_mem_omega n, rfl, H₁, H₂,
            H₃.imp_right fun ⟨c, p, h, h'⟩ ↦ ?_⟩
      have hm := of_pair_mem (trans (apply_mem hL.mem (trans omega_mem (zfNat_mem_omega n))) h)
      exact ⟨c, hm.1, p, hm.2, h, h'⟩
  have hdown {n : ℕ} {h q h' q' : ZFSet.{u}} (hR : Rn n h q) (hh' : InH C (nth H n) h')
      (hq' : F.Pre σ q') (h₁ : F.LE C h' q' h q) : Rn n h' q' :=
    ⟨hh', hq', hR.2.2.imp (hinc · h₁.1) fun ⟨c, p, h₂, h₃⟩ ↦ ⟨c, p, h₂, A.le_trans
      ((hle hq' (hh'.mono (hs n)) hR.2.1 (hR.1.mono (hs n))).mpr h₁) h₃⟩⟩
  have hcoh : F.IsCoherent C σ J D := by
    refine ⟨sep_mem_of_definable hΦ hN, hJM, fun θ hθ ↦ ?_, fun ν hν ↦ ?_, fun θ hθ h q hz ↦ ?_,
      fun θ hθ h q h' q' hz hh' hq' h₁ ↦ ?_, fun θ hθ θ' hθ' hlt h q hz ↦ ?_,
      fun θ hθ θ' hθ' hlt h q h' q' hh hq hz h₁ ↦ ?_, _, hJ.mpr ⟨0, rfl⟩, fun q hq ↦ ?_⟩
    · obtain ⟨n, rfl⟩ := hJ.mp hθ
      exact hH.cut n
    · obtain ⟨n, hn⟩ := hH.cofinal ν hν
      exact ⟨_, hJ.mpr ⟨n, rfl⟩, hn⟩
    · obtain ⟨n, rfl, h₁, h₂, -⟩ := hmem.mp hz
      exact ⟨h₁, h₂⟩
    · obtain ⟨n, rfl, h₂⟩ := hmem.mp hz
      exact hmem.mpr ⟨n, rfl, hdown h₂ hh' hq' h₁⟩
    · obtain ⟨n, rfl, hh, hq, h₁⟩ := hmem.mp hz
      obtain ⟨m, rfl⟩ := hJ.mp hθ'
      have hnm := hH.lt hlt
      have hhκ := (hh.mono (hs n)).mono (insert_subset_κ hσ)
      rcases h₁ with h₁ | ⟨c, p, h₁, h₂⟩
      · exact ⟨h, q, hmem.mpr ⟨m, rfl, hh.mono (hH.le hnm.le), hq, .inl h₁⟩, LE.refl hC hhκ hq.1⟩
      · obtain ⟨c', p', h₃, h₄⟩ := hL.up_le hD h₁ (hSn hq hh) (hU hq (hh.mono (hs n))) h₂ hnm
        obtain ⟨q', h', hq', hh', rfl⟩ := hst h₃
        exact ⟨h', q', hmem.mpr ⟨m, rfl, hh', hq', .inr ⟨_, _, h₃, A.le_refl _ h₄.mem_left⟩⟩,
          (hle hq' (hh'.mono (hs m)) hq (hh.mono (hs n))).mp h₄⟩
    · obtain ⟨n, rfl⟩ := hJ.mp hθ
      obtain ⟨m, rfl, hh', hq', h₂⟩ := hmem.mp hz
      have hnm := hH.lt hlt
      rcases h₂ with h₂ | ⟨c, p, h₂, h₃⟩
      · exact ⟨h, q', hmem.mpr ⟨n, rfl, hh, hq', .inl h₂⟩, LE.of_le hC
          ((hh.mono (hs n)).mono (insert_subset_κ hσ)) h₁.1⟩
      · obtain ⟨c', p', h₄, h₅, -⟩ := hL.down hD hnm.le h₂
        obtain ⟨q₁, h₁', hq₁, hh₁, rfl⟩ := hst h₄
        obtain ⟨k, r, hk, h₆, h₇⟩ := exists_rd hC hσ (hH.cut n) (hh'.mono (hs m)) hq' hh hh₁ hq hq₁
          h₁ ((hle hq' (hh'.mono (hs m)) hq₁ (hh₁.mono (hs n))).mp (A.le_trans h₃ h₅))
        exact ⟨k, r, hmem.mpr ⟨n, rfl, hk.1, hk.2.1, .inr ⟨_, _, h₄, (hle hk.2.1
          (hk.1.mono (hs n)) hq₁ (hh₁.mono (hs n))).mpr h₇⟩⟩, h₆⟩
    · by_cases h : Inc q
      · exact ⟨∅, q, hmem.mpr ⟨0, rfl, inH_empty, hq, .inl h⟩, F.P.le_refl _ hq.1⟩
      · simp only [Inc, not_forall, not_not] at h
        obtain ⟨t, ht, h₁, h₂⟩ := h
        have hr₁ := F.restrict_mono _ _ h₁ σ hσ
        have hr₂ := F.restrict_mono _ _ h₂ σ hσ
        rw [hq.restrict_eq] at hr₁
        rw [hq₀.restrict_eq] at hr₂
        have ht' := pre_restrict hσ ht
        have hh₀' := hh₀.mono (hs 0)
        exact ⟨h₀, _, hmem.mpr ⟨0, rfl, hh₀, ht', .inr ⟨_, _, (hL.zero _ _).mpr ⟨rfl, rfl⟩,
          (hle ht' hh₀' hq₀ hh₀').mpr (LE.of_le hC (hh₀'.mono (insert_subset_κ hσ)) hr₂)⟩⟩, hr₁⟩
  obtain ⟨h, hh, hlow⟩ := hcoh.exists_lower hC hσ hZ
  refine ⟨q₀, h, hq₀, hh, fun x hx hxc ν hν ↦ ?_⟩
  obtain ⟨q, h', hq, hh', rfl⟩ := (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mp hx
  have h₁ := (hle hq hh' hq₀ hh).mp hxc
  obtain ⟨θ, -, hνθ, k, p, hkp, h₂, q₂, hh₂, h₃, h₄⟩ := hlow h' q hh' hq.1 h₁.2 ν hν
  obtain ⟨n, rfl, hk, hp, h₅⟩ := hmem.mp hkp
  obtain ⟨c, p', h₅, h₆⟩ := h₅.resolve_left fun h ↦ h q₂ h₄.1.mem_left h₄.1 (h₃.1.trans h₁.1)
  have hq₂ := pre_restrict hσ h₃.1.mem_left
  exact ⟨n, hνθ, c, p', h₅, _, hU hq₂ hh₂, (hle hq₂ hh₂ hq hh').mpr (h₃.pre hC hσ hh₂ hh' hq),
    A.le_trans ((hle hq₂ hh₂ hp (hk.mono (hs n))).mpr (h₄.pre hC hσ hh₂ (hk.mono (hs n)) hp)) h₆⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
