/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Relations

public import TopologyByExample.Wip.EightModels.Mixed.Towers.Bounded
public import TopologyByExample.Wip.EightModels.Mixed.Towers.Runs

/-!
# Extension of generic conditions to the stage of a thread

Let `σ` be a cut at which threads are formed. If generic conditions can be extended between the cuts
below `σ`, and for shorter chains of submodels from these cuts to `i`, then they can be extended
from a cut below `σ` to `i`, provided that the conditions in the submodels are bounded by `σ`.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels.Mixed

open TransitiveModel PPointLimit NoNewReals

namespace Frame

variable {M : CTM.{u}} {F : Frame M} {A Q : ForcingPoset M.carrier}
  {C D H N T c i j k p x α θ σ : ZFSet.{u}}

/-- The submodel `N` contains the parameters of the system, and is closed under the operations which
give the layers. -/
structure Par (F : Frame M) (C : ZFSet.{u}) (A : ForcingPoset M.carrier) (N : ZFSet.{u}) :
    Prop where
  κ : F.κ ∈ N
  b : F.b ∈ N
  Z : F.Z ∈ N
  carrier : A.P ∈ N
  le : A.le ∈ N
  tails : ran (ran C) ∈ N
  conds : ∀ i ∈ N, ∀ j ∈ N, F.Seg i → F.Seg j → F.conds C i j ∈ N

/-- The list of the layers of a sequence of cuts. -/
theorem exists_layers (hC : F.IsSystem C) (hσ : F.Seg σ) (hj : j ∈ M.carrier) (hH : H ∈ M.carrier)
    (hHσ : ∀ n, nth H n ⊆ σ) (hHM : ∀ n, nth H n ∈ M.carrier) :
    ∃ Λ ∈ M.carrier, ∀ n, nth Λ n = F.conds C (nth H n) j := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  let B := powersetIn M.carrier (F.conds C σ j)
  have hB : B ∈ M.carrier := powersetIn_mem (conds_mem hC.mem hσ.mem hj)
  let S (k y : ZFSet.{u}) : Prop := y = F.conds C (apply H k) j
  have hS : Definable2 M.carrier S := .eq' (.var 1)
    (defTerm_conds (.const hC.mem) (EightModels.DefTerm.apply (.const hH) (.var 0)) (.const hj))
  let Λ := ZFSet.sep (fun z ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ y ∈ B, z = ZFSet.pair k y ∧ S k y)
    (ZFSet.prod ZFSet.omega B)
  have hΛ : Λ ∈ M.carrier := by
    refine sep_mem_of_definable ?_ (prod_mem hω hB)
    zfdef [hS]
  have hBm (n : ℕ) : F.conds C (nth H n) j ∈ B := by
    refine (mem_powersetIn (conds_mem hC.mem hσ.mem hj)).mpr ⟨conds_mem hC.mem (hHM n) hj,
      fun c hc ↦ ?_⟩
    obtain ⟨q, h, hq, hh, rfl⟩ := (mem_conds hC.mem (hHM n)).mp hc
    exact (mem_conds hC.mem hσ.mem).mpr ⟨q, h, hq, hh.mono (hHσ n), rfl⟩
  have hm {n : ℕ} {y : ZFSet.{u}} : ZFSet.pair (zfNat n) y ∈ Λ ↔ y = F.conds C (nth H n) j := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨-, _, -, _, -, he, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h'
    · rintro rfl
      exact ⟨⟨zfNat_mem_omega n, hBm n⟩, _, zfNat_mem_omega n, _, hBm n, rfl, rfl⟩
  refine ⟨Λ, hΛ, fun n ↦ apply_eq_of_mem ⟨fun z hz ↦ ?_, fun k x y hx hy ↦ ?_⟩ (hm.mpr rfl)⟩
  · obtain ⟨-, k, -, y, -, rfl, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨k, y, rfl⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1
    exact (hm.mp hx).trans (hm.mp hy).symm

variable (hC : F.IsSystem C) (hA : F.IsPoset C F.κ F.κ A) (hσ : σ ∈ F.κ) (hZ : σ ∈ F.Z)

include hC hA hσ hZ

/-- **Extension of generic conditions to the stage of a thread.** -/
theorem extends_thread (hQ : Thin M.carrier Q) (hij : F.Adm i j) (hσi : insert σ σ ⊆ i)
    (hσj : σ ⊆ j) (hT : IsChain M.carrier θ T) (hne : ∃ N, N ∈ T) (hpar : ∀ N ∈ T, F.Par C A N)
    (hiT : ∀ N ∈ T, i ∈ N) (hjT : ∀ N ∈ T, j ∈ N) (hQT : ∀ N ∈ T, Q.P ∈ N ∧ Q.le ∈ N)
    (hα : F.Cut σ α) (hαT : ∀ N ∈ T, α ∈ N) (hD : D ∈ M.carrier) (hDc : IsCountableIn M.carrier D)
    (hDσ : ∀ ν ∈ σ, ∃ x ∈ D, ν ⊆ x) (hDT : ∀ x ∈ D, ∃ N ∈ T, ∃ ζ ∈ N, F.Cut σ ζ ∧ x ∈ ζ)
    (hbd : ∀ N ∈ T, ∀ a ∈ F.conds C i j, a ∈ N → a ∈ F.conds C (insert σ σ) σ)
    (hout : ∀ ζ ζ', F.Cut σ ζ → F.Cut σ ζ' → ζ ⊆ ζ' → ∀ T', IsChain M.carrier θ T' → T' ⊆ T →
      (∀ L ∈ T', ζ ∈ L ∧ ζ' ∈ L) → Extends A Q (F.conds C ζ j) (F.conds C ζ' j) T')
    (hinn : ∀ ζ, F.Cut σ ζ → ∀ T', IsChain M.carrier θ T' → T' ⊆ T → (∀ L ∈ T', ζ ∈ L) →
      ZFSet.rank T' < ZFSet.rank T → Extends A Q (F.conds C ζ j) (F.conds C i j) T') :
    Extends A Q (F.conds C α j) (F.conds C i j) T := by
  intro c₀ hc₀ hg₀ p₀ hp₀ hp₀T k hk hck
  have hσo := F.κ_ord.mem hσ
  have hσs := F.κ_ord.isTransitive _ hσ
  have hσM := trans F.κ_mem hσ
  have hjM := hij.seg'.mem
  have hsα := (hα.adm hσ hij.seg' hσj).seg
  -- the bounded part of the given condition
  obtain ⟨q₀, h₀, hq₀, hh₀, rfl⟩ := (mem_conds hC.mem hsα.mem).mp hc₀
  have hS {η : ZFSet.{u}} (hη : F.Cut σ η) : F.conds C η j ⊆ F.conds C i j :=
    hC.conds_mono (hη.adm hσ hij.seg' hσj).seg hij.seg ((hη.subset hσ).trans hσi) fun _ ↦ id
  obtain ⟨N₁, hN₁⟩ := hne
  have hpU := hbd N₁ hN₁ p₀ hp₀ (hp₀T N₁ hN₁)
  have hB {η : ZFSet.{u}} (hη : F.Cut σ η) := bdd_conds hC hA hσ hZ hij.seg' hσj hη
  have hr := pre_restrict hσ hq₀.1
  have hhs := hh₀.mono (hα.subset hσ)
  have hred := redTo_bounded hC hA hσ hZ hij.seg' hσj hα hq₀ hh₀ hpU (hk.mono hc₀ hck)
  set c₁ := restrict q₀ σ ∪ h₀ with hc₁
  have hc₁U : c₁ ∈ F.conds C (insert σ σ) σ :=
    (mem_conds hC.mem (adm_succ hσ hZ).seg.mem).mpr ⟨_, h₀, hr, hhs, rfl⟩
  have hg₁ (L) (hL : L ∈ T) : PGen A.le (F.conds C α j) Q.P Q.le L c₁ := by
    refine (hg₀ L hL).bound (hB hα) (fun a ha haL ↦ hbd L hL a (hS hα ha) haL) (hT.model L hL)
      hred.1 hc₁U fun y hy hyU hle ↦ ?_
    obtain ⟨s, l, hs, he, hl, h₁, h₂⟩ := exists_glue hC hA hσ hZ hij.seg' hσj hq₀ hhs hyU hle
    obtain ⟨r, l', hr', hl', rfl⟩ := hC.exists_split hσ hsα hy hyU
    have hs' := insert_subset_κ hσ
    have h₃ : l = l' := by
      have h₄ := above_union hr'.1 (hC.isTail hs' (hl'.mono (hα.subset hσ)))
      rw [he, above_union (by
        rw [restrict_union hr'.1 (hC.isTail hs' (hl'.mono (hα.subset hσ)))]
        exact hr'.1) (hC.isTail hs' hl)] at h₄
      exact h₄
    exact ⟨s ∪ l, (mem_conds hC.mem hsα.mem).mpr ⟨s, l, hs, h₃ ▸ hl', rfl⟩, h₁, h₂⟩
  -- the sequences of submodels and of cuts
  let K := ZFSet.sep (F.Cut σ) σ
  have hKm {x : ZFSet.{u}} : x ∈ K ↔ F.Cut σ x :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp And.left)
  have hK : K ∈ M.carrier := sep_mem_of_definable (definable_cut (.const hσM) (.var 0)) hσM
  obtain ⟨d, hd, -⟩ := hDσ F.b (F.limit σ hZ).1
  obtain ⟨𝒩, h𝒩, H, hH, hleast, hH0, hrun, hcof, hHD⟩ := exists_runs hT ⟨N₁, hN₁⟩ hK
    (fun x hx y hy ↦ by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hσo.mem (hKm.mp hx).1) (hσo.mem (hKm.mp hy).1) with
        h | h | h
      · exact .inl ((hσo.mem (hKm.mp hy).1).isTransitive _ h)
      · exact .inl (h ▸ fun _ ↦ id)
      · exact .inr ((hσo.mem (hKm.mp hx).1).isTransitive _ h))
    (hKm.mpr hα) hαT hD hDc hd fun x hx ↦ by
      obtain ⟨N, hN, ζ, hζ, hc, h⟩ := hDT x hx
      exact ⟨N, hN, ζ, hζ, hKm.mpr hc, h⟩
  have hcut (n) : F.Cut σ (nth H n) := hKm.mp (hrun n).2.1
  have hconv : F.Conv σ H := by
    refine ⟨hH, hcut, fun n ↦ (hrun n).2.2.2.2, fun ν hν ↦ ?_⟩
    obtain ⟨x, hx, hνx⟩ := hDσ _ ((F.limit σ hZ).2 ν hν)
    obtain ⟨n, hn⟩ := hHD x hx
    exact ⟨n, (hσo.mem (hcut n).1).isTransitive _ hn (hνx (ZFSet.mem_insert _ _))⟩
  obtain ⟨Λ, hΛM, hΛ⟩ := exists_layers hC ⟨hσs, hσo⟩ hjM hH
    (fun n ↦ hσo.isTransitive _ (hcut n).1) fun n ↦ trans hσM (hcut n).1
  -- the tasks
  obtain ⟨𝓗, h𝓗, h𝓗c, htr⟩ := exists_traces hQ hT
  have hUM := sUnion_mem hT.mem
  have hUc : IsCountableIn M.carrier (ZFSet.sUnion T) :=
    isCountableIn_sUnion_of_isCountableIn hT.mem hT.countable fun N hN ↦ (hT.model N hN).elem.2.1
  obtain ⟨-, -, -, h₁, h₁𝓗, -⟩ := htr Q.one Q.one_mem_P
  obtain ⟨τ, hτ, hτm, hτo⟩ := exists_often (prod_mem hUM h𝓗) (isCountableIn_prod hUM h𝓗 hUc h𝓗c)
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨N₁, hN₁, hαT N₁ hN₁⟩, h₁𝓗⟩)
  have hsub {L : ZFSet.{u}} (n : ℕ) (hL : nth 𝒩 (n + 1) ⊆ L) : nth 𝒩 n ⊆ L :=
    ((hrun n).2.2.2.1.elim (fun h ↦ h ▸ fun _ ↦ id)
      (hT.subset (hrun n).1 (hrun (n + 1)).1)).trans hL
  have hdata : RunData A Q θ T (F.conds C i j) (F.conds C (insert σ σ) σ) c₁ p₀ 𝒩 Λ τ :=
    { U_mem := conds_mem hC.mem (adm_succ hσ hZ).seg.mem hσM
      bdd := fun n ↦ hΛ n ▸ hB (hcut n)
      mem_U := hbd
      c_U := hc₁U
      𝒩_mem := h𝒩
      Λ_mem := hΛM
      τ_mem := hτ
      chain := hT
      mem := fun n ↦ (hrun n).1
      succ := fun n ↦ (hrun n).2.2.2.1
      least := hleast
      param := fun L hL ↦ ⟨(hpar L hL).carrier, (hpar L hL).le,
        (hpar L hL).conds i (hiT L hL) j (hjT L hL) hij.seg hij.seg', (hQT L hL).1, (hQT L hL).2,
          hp₀T L hL⟩
      layer := fun n ↦ hΛ n ▸ ((hcut n).adm hσ hij.seg' hσj).isLayer hC hA
      layer₂ := hij.isLayer hC hA
      mono := fun n ↦ by
        rw [hΛ, hΛ]
        exact hC.conds_mono ((hcut n).adm hσ hij.seg' hσj).seg
          ((hcut (n + 1)).adm hσ hij.seg' hσj).seg (hrun n).2.2.2.2 fun _ ↦ id
      sub := fun n ↦ hΛ n ▸ hS (hcut n)
      Λ_N := fun n ↦ by
        rw [hΛ]
        exact (hpar _ (hrun n).1).conds _ (hrun n).2.2.1 j (hjT _ (hrun n).1)
          ((hcut n).adm hσ hij.seg' hσj).seg hij.seg'
      out := fun n T' hT' hTT hN ↦ by
        rw [hΛ, hΛ]
        exact hout _ _ (hcut n) (hcut (n + 1)) (hrun n).2.2.2.2 T' hT' hTT fun L hL ↦
          ⟨hsub n (hN L hL) (hrun n).2.2.1, hN L hL (hrun (n + 1)).2.2.1⟩
      inn := fun n T' hT' hTT hN hrk ↦ by
        rw [hΛ]
        exact hinn _ (hcut n) T' hT' hTT (fun L hL ↦ hN L hL (hrun n).2.2.1) hrk
      c_mem := by
        rw [hΛ, hH0]
        exact hred.1
      c_gen := by
        rw [hΛ, hH0]
        exact hg₁
      p_mem := hp₀
      red := by
        rw [hΛ, hH0]
        exact ⟨c₁, hred, A.le_refl c₁ (hA.layer_subset hC hsα hred.1)⟩ }
  obtain ⟨c, hc, hcc, hcp, hgen⟩ := exists_pGen_limit hC hA hσ hZ hconv hΛ hσj hdata
    fun N hN u hu ↦ by
      obtain ⟨v, hv, hvu, h, hh, hvh⟩ := htr u hu
      refine ⟨v, hv, hvu, h, hvh N hN, fun E hE ↦ ?_⟩
      obtain ⟨m, hm⟩ := hcof N hN
      obtain ⟨n, hn, he⟩ := hτo _ (ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sUnion.mpr ⟨N, hN, hE⟩, hh⟩) m
      exact ⟨n, he, trans h𝓗 hh, hm (n + 1) (hn.le.trans n.le_succ)⟩
  -- the prefix of the given condition is glued to the result
  obtain ⟨s, l, hs, -, hl, h₂, h₃⟩ := exists_glue hC hA hσ hZ hij.seg' hσj hq₀ hhs hc hcc
  exact ⟨s ∪ l, (mem_conds hC.mem hij.seg.mem).mpr ⟨s, l, hs, hl.mono hσi, rfl⟩, h₃,
    A.le_trans h₂ hcp, fun L hL ↦ (hgen L hL).mono h₂⟩

end Frame

end TopologyByExample.Forcing.EightModels.Mixed
