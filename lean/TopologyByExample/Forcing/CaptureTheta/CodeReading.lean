/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.UniformEval
public import TopologyByExample.Forcing.CaptureTheta.LiftUltra

/-!
# Absoluteness and extension lifting of deterministic Borel codes

We prove the exact semantic absoluteness of `CaptureBorelStep.IsCodeEval`
and `HasEval` across any inclusion of transitive models `V ⊆ W`:

1. `isCodeEval_mem_iff`: if `V ⊆ W`, `IsCodeEval V X l C E₁ α₁ r₁`, and
   `IsCodeEval W X l C E₂ α₂ r₂` for a deterministic code `C`, then for every
   node `s ∈ dom E₁ ∩ dom E₂` and every `t ∈ tuples V X l`,
   `t ∈ apply E₁ s ↔ t ∈ apply E₂ s`.
2. `hasEval_mem_iff`: root corollary `t ∈ A₁ ↔ t ∈ A₂` for all
   `t ∈ tuples V X l`.
3. `hasEval_empty_abs`: if `C` is a deterministic code evaluating to `∅` in
   `V`, and `V ⊆ W`, then ANY evaluation of `C` in `W` misses every
   `t ∈ tuples V X l`.
4. `isCodeEval_lift`: every well-founded evaluation `IsCodeEval V X l C E α r`
   in `V` extends canonically to a well-founded evaluation `E' ∈ W` with the
   exact same rank function `r` and domain `dom E`, giving
   `hasEval_lift : HasEval V X l C A → ∃ A' ∈ W, HasEval W X l C A'`.
5. `evalCodeIn`: canonical `W`-evaluation of any `B ∈ borel V X l` obtained
   by choosing a deterministic code `C` for `B` in `V` and lifting it to `W`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X l C E₁ E₂ α₁ α₂ r₁ r₂ A₁ A₂ s t : ZFSet.{u}}

/-- Helper: distinct Borel-code tag numbers. -/
private theorem ctag_ne01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem ctag_ne02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hmem

private theorem ctag_ne12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hmem
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

/-- Helper: `tuples V X l ⊆ tuples W X l` for `V ⊆ W` and `l ∈ ω`. -/
theorem tuples_sub_of_subset (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u}) :
    tuples V X l ⊆ tuples W X l := fun _ ht ↦
  (mem_tuples (hVW hX) hl).mpr ((mem_tuples hX hl).mp ht)

/-- Pointwise absoluteness of `IsCodeEval` between `V ⊆ W` on all `t ∈ tuples V X l`. -/
theorem isCodeEval_mem_iff (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (hdet : IsDetCode C)
    (h₁ : IsCodeEval V X l C E₁ α₁ r₁) (h₂ : IsCodeEval W X l C E₂ α₂ r₂) :
    ∀ s ∈ dom E₁, s ∈ dom E₂ → ∀ t ∈ tuples V X l,
      t ∈ apply E₁ s ↔ t ∈ apply E₂ s := by
  have hmain : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ →
      ∀ t ∈ tuples V X l, t ∈ apply E₁ s ↔ t ∈ apply E₂ s := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs₁ hβ hs₂ t ht
      have htW : t ∈ tuples W X l := tuples_sub_of_subset hVW hX hl ht
      rcases h₁.node s hs₁ with ⟨i, hi, j, hj, k, hk, hC₁, hE₁⟩ |
          ⟨hC₁, hsn₁, hr₁, hE₁⟩ | ⟨hC₁, hsn₁, hE₁⟩
      · rcases h₂.node s hs₂ with ⟨i', _, j', _, k', _, hC₂, hE₂⟩ |
            ⟨hC₂, _, _, _⟩ | ⟨hC₂, _, _⟩
        · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
          obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [hE₁, hE₂]
          change t ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = k) (tuples V X l) ↔
            t ∈ ZFSet.sep (fun u ↦ apply (apply u i) j = k) (tuples W X l)
          simp only [ZFSet.mem_sep, ht, htW, true_and]
        · exact (ctag_ne02 (hdet s _ _ hC₂ hC₁)).elim
        · exact (ctag_ne12 (hdet s _ _ hC₂ hC₁)).elim
      · rcases h₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
            ⟨_, hsn₂, _, hE₂⟩ | ⟨hC₂, _, _⟩
        · exact (ctag_ne02 (hdet s _ _ hC₁ hC₂)).elim
        · rw [hE₁, hE₂]
          change t ∈ tuples V X l \ apply E₁ (snocSeq s (zfNat 0)) ↔
            t ∈ tuples W X l \ apply E₂ (snocSeq s (zfNat 0))
          simp only [ZFSet.mem_sdiff, ht, htW, true_and]
          exact not_congr (ih _ (hβ ▸ hr₁) _ hsn₁ rfl hsn₂ t ht)
        · exact (ctag_ne01 (hdet s _ _ hC₁ hC₂)).elim
      · rcases h₂.node s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
            ⟨hC₂, _, _⟩ | ⟨_, hsn₂, hE₂⟩
        · exact (ctag_ne12 (hdet s _ _ hC₁ hC₂)).elim
        · exact (ctag_ne01 (hdet s _ _ hC₂ hC₁)).elim
        · rw [hE₁, hE₂]
          simp only [ZFSet.mem_sep, ht, htW, true_and]
          exact exists_congr fun k ↦ and_congr_right fun hk ↦
            ih _ (hβ ▸ (hsn₁ k hk).2) _ (hsn₁ k hk).1 rfl (hsn₂ k hk).1 t ht
  exact fun s hs₁ hs₂ t ht ↦ hmain (apply r₁ s) s hs₁ rfl hs₂ t ht

/-- Root-level absoluteness of `HasEval` across `V ⊆ W`. -/
theorem hasEval_mem_iff (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h₁ : HasEval V X l C A₁) (h₂ : HasEval W X l C A₂) :
    ∀ t ∈ tuples V X l, t ∈ A₁ ↔ t ∈ A₂ := by
  obtain ⟨_, hdet, E₁, _, α₁, _, r₁, _, he₁, hd₁, hA₁⟩ := h₁
  obtain ⟨_, _, E₂, _, α₂, _, r₂, _, he₂, hd₂, hA₂⟩ := h₂
  rw [← hA₁, ← hA₂]
  exact isCodeEval_mem_iff hVW hX hl hdet he₁ he₂ ∅ hd₁ hd₂

/-- Every deterministic code evaluating to `∅` in `V` still misses all
`t ∈ tuples V X l` under any evaluation in `W ⊇ V`. -/
theorem hasEval_empty_abs (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    (h₁ : HasEval V X l C ∅) (h₂ : HasEval W X l C A₂) :
    ∀ t ∈ tuples V X l, t ∉ A₂ := fun t ht h ↦
  ZFSet.notMem_empty t ((hasEval_mem_iff hVW hX hl h₁ h₂ t ht).mpr h)

set_option linter.longDeclaration false in
/-- Well-founded evaluation lift: every `IsCodeEval V X l C E α r` in `V`
extends canonically to an evaluation `E' ∈ W` in any `W ⊇ V` with the exact
same rank function `r` and domain `dom E`. -/
theorem isCodeEval_lift (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {C E α r : ZFSet.{u}} (hdet : IsDetCode C)
    (hCm : C ∈ V) (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
    (he : IsCodeEval V X l C E α r) :
    ∃ E' ∈ W, IsCodeEval W X l C E' α r ∧ dom E' = dom E := by
  let D := dom E
  let U := tuples W X l
  have hDm : D ∈ W := hVW (dom_mem hEm)
  have hXW : X ∈ W := hVW hX
  have hlW : l ∈ W := hVW (TransitiveModel.trans omega_mem hl)
  have hCW : C ∈ W := hVW hCm
  have hrW : r ∈ W := hVW hrm
  have hαW : α ∈ W := hVW hαm
  have hUW : U ∈ W := tuples_mem _ hXW _ hlW
  have hPW : powersetIn W U ∈ W := powersetIn_mem hUW
  let Below (β : ZFSet.{u}) := ZFSet.sep (fun s ↦ apply r s ∈ β) D
  let NodeOk (g s : ZFSet.{u}) : Prop :=
    (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
      apply g s = cylSet W X l i j k) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧
      snocSeq s (zfNat 0) ∈ dom g ∧
      apply g s = CaptureTraces.neg U (apply g (snocSeq s (zfNat 0)))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ k ∈ ZFSet.omega.{u}, snocSeq s k ∈ dom g) ∧
      apply g s = ZFSet.sep
        (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s k)) U)
  let EvalOn (β g : ZFSet.{u}) : Prop :=
    ZFSet.IsFunc (Below β) (powersetIn W U) g ∧ ∀ s ∈ Below β, NodeOk g s
  -- Uniqueness of `EvalOn` on any common domain point
  have huniq : ∀ {β₁ β₂ g₁ g₂}, EvalOn β₁ g₁ → EvalOn β₂ g₂ →
      ∀ s ∈ Below β₁, s ∈ Below β₂ → apply g₁ s = apply g₂ s := by
    intro β₁ β₂ g₁ g₂ h₁ h₂
    have hm : ∀ γ, ∀ s ∈ Below β₁, apply r s = γ → s ∈ Below β₂ →
        apply g₁ s = apply g₂ s := by
      intro γ
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        intro s hs₁ hγ hs₂
        have hsD : s ∈ D := (ZFSet.mem_sep.mp hs₁).1
        rcases he.node s hsD with ⟨_, _, _, _, _, _, hC, _⟩ |
            ⟨hC, hsnD, hr, _⟩ | ⟨hC, hsnD, _⟩
        · rcases h₁.2 s hs₁ with ⟨i₁, _, j₁, _, k₁, _, hC₁, he₁⟩ |
              ⟨hC₁, _, _⟩ | ⟨hC₁, _, _⟩
          · rcases h₂.2 s hs₂ with ⟨i₂, _, j₂, _, k₂, _, hC₂, he₂⟩ |
                ⟨hC₂, _, _⟩ | ⟨hC₂, _, _⟩
            · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
              obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
              rw [he₁, he₂]
            · exact (ctag_ne02 (hdet s _ _ hC₂ hC₁)).elim
            · exact (ctag_ne12 (hdet s _ _ hC₂ hC₁)).elim
          · exact (ctag_ne02 (hdet s _ _ hC₁ hC)).elim
          · exact (ctag_ne12 (hdet s _ _ hC₁ hC)).elim
        · rcases h₁.2 s hs₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨_, hsn₁, he₁⟩ | ⟨hC₁, _, _⟩
          · exact (ctag_ne02 (hdet s _ _ hC hC₁)).elim
          · rcases h₂.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                ⟨_, hsn₂, he₂⟩ | ⟨hC₂, _, _⟩
            · exact (ctag_ne02 (hdet s _ _ hC hC₂)).elim
            · rw [dom_eq_of_isFunc h₁.1] at hsn₁
              rw [dom_eq_of_isFunc h₂.1] at hsn₂
              rw [he₁, he₂, ih _ (hγ ▸ hr) _ hsn₁ rfl hsn₂]
            · exact (ctag_ne01 (hdet s _ _ hC hC₂)).elim
          · exact (ctag_ne01 (hdet s _ _ hC hC₁)).elim
        · rcases h₁.2 s hs₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨hC₁, _, _⟩ | ⟨_, hsn₁, he₁⟩
          · exact (ctag_ne12 (hdet s _ _ hC hC₁)).elim
          · exact (ctag_ne01 (hdet s _ _ hC₁ hC)).elim
          · rcases h₂.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                ⟨hC₂, _, _⟩ | ⟨_, hsn₂, he₂⟩
            · exact (ctag_ne12 (hdet s _ _ hC hC₂)).elim
            · exact (ctag_ne01 (hdet s _ _ hC₂ hC)).elim
            · rw [he₁, he₂]
              refine ZFSet.ext fun t ↦ ?_
              simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
              have h1k := (dom_eq_of_isFunc h₁.1) ▸ hsn₁ k hk
              have h2k := (dom_eq_of_isFunc h₂.1) ▸ hsn₂ k hk
              rw [ih _ (hγ ▸ (hsnD k hk).2) _ h1k rfl h2k]
    exact fun s hs₁ hs₂ ↦ hm (apply r s) s hs₁ rfl hs₂
  -- Helper: given `g ∈ W` valid on `Below β`, compute the unique value `v` for `s ∈ D` of rank `β`.
  have hval_at : ∀ {β g}, g ∈ W → EvalOn β g → ∀ s ∈ D, apply r s = β →
      ∃ v ∈ powersetIn W U,
        (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
          v = cylSet W X l i j k) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧ v = CaptureTraces.neg U (apply g (snocSeq s (zfNat 0)))) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          v = ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s k)) U) := by
    intro β g hgm hg s hsD _
    rcases he.node s hsD with ⟨i, hi, j, hj, k, hk, hC, _⟩ |
        ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩
    · refine ⟨cylSet W X l i j k, (mem_powersetIn hUW).mpr ⟨?_, ZFSet.sep_subset⟩,
        .inl ⟨i, hi, j, hj, k, hk, hC, rfl⟩⟩
      exact sep_mem_of_definable (by
        have him : i ∈ W := TransitiveModel.trans hlW hi
        have hjm : j ∈ W := TransitiveModel.trans omega_mem hj
        have hkm : k ∈ W := TransitiveModel.trans omega_mem hk
        zfdef [def_app, app_mem]) hUW
    · refine ⟨CaptureTraces.neg U (apply g (snocSeq s (zfNat 0))),
        (mem_powersetIn hUW).mpr ⟨sdiff_mem hUW (apply_mem hgm
          (snocSeq_mem (TransitiveModel.trans hDm hsD)
            (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))), ZFSet.sep_subset⟩,
        .inr (.inl ⟨hC, rfl⟩)⟩
    · refine ⟨ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s k)) U,
        (mem_powersetIn hUW).mpr ⟨sep_mem_of_definable (by
          have hsm := TransitiveModel.trans hDm hsD
          have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
          zfdef [def_app, app_mem, def_snocSeq, hsn_m]) hUW, ZFSet.sep_subset⟩,
        .inr (.inr ⟨hC, rfl⟩)⟩
  -- Definability of `EvalOn` inside `W`.
  have hNodeOk_def : Definable2 W fun g s ↦ NodeOk g s := by
    have hdef : Definable2 W fun g s ↦
        (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
          ∀ t ∈ W, t ∈ apply g s ↔ t ∈ U ∧ apply (apply t i) j = k) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ dom g ∧
          ∀ t ∈ W, t ∈ apply g s ↔ t ∈ U ∧ t ∉ apply g (snocSeq s (zfNat 0))) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          (∀ k ∈ ZFSet.omega.{u}, snocSeq s k ∈ dom g) ∧
          ∀ t ∈ W, t ∈ apply g s ↔
            t ∈ U ∧ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s k)) := by
      have h0 : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
      have h1 : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have h2 : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
      have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
      zfdef [def_app, app_mem, def_snocSeq, hsn_m, def_dom, dom_mem]
    refine hdef.of_iff fun ρ hρ ↦ ?_
    have hgs : apply (ρ 0) (ρ 1) ∈ W := apply_mem (hρ 0) (hρ 1)
    refine or_congr ?_ (or_congr ?_ ?_)
    · refine exists_congr fun i ↦ and_congr_right fun _ ↦
        exists_congr fun j ↦ and_congr_right fun _ ↦
        exists_congr fun k ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ W
          · exact (hall t ht).trans (by
              unfold cylSet; exact ⟨fun h ↦ ZFSet.mem_sep.mpr h, fun h ↦ ZFSet.mem_sep.mp h⟩)
          · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hgs h')).elim,
              fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩,
        fun he t _ ↦ by rw [he]; unfold cylSet; exact ZFSet.mem_sep⟩
    · refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ W
          · exact (hall t ht).trans ZFSet.mem_sdiff.symm
          · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hgs h')).elim,
              fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sdiff.mp h').1)).elim⟩,
        fun he t _ ↦ by rw [he]; exact ZFSet.mem_sdiff⟩
    · refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
          by_cases ht : t ∈ W
          · exact (hall t ht).trans ⟨fun h ↦ ZFSet.mem_sep.mpr h, fun h ↦ ZFSet.mem_sep.mp h⟩
          · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hgs h')).elim,
              fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩,
        fun he t _ ↦ by rw [he]; exact ZFSet.mem_sep⟩
  have hEvalOn_def : Definable2 W EvalOn := by
    have hd : Definable2 W fun β g ↦
        (∀ z ∈ g, ∃ s ∈ D, apply r s ∈ β ∧ ∃ v ∈ powersetIn W U, z = ZFSet.pair s v) ∧
        (∀ s ∈ D, apply r s ∈ β → ∃ v ∈ powersetIn W U, ZFSet.pair s v ∈ g ∧
          ∀ v' ∈ powersetIn W U, ZFSet.pair s v' ∈ g → v' = v) ∧
        ∀ s ∈ D, apply r s ∈ β → NodeOk g s := by
      zfdef [def_app, app_mem, hNodeOk_def]
    refine hd.of_iff fun ρ _ ↦ ?_
    refine ⟨fun ⟨hsub, htot, hok⟩ ↦ ⟨⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩, fun s hs ↦ ?_⟩,
      fun ⟨⟨hsub, htot⟩, hok⟩ ↦ ⟨fun z hz ↦ ?_, fun s hs hr ↦ ?_, fun s hs hr ↦ ?_⟩⟩
    · obtain ⟨s, hs, hr, v, hv, rfl⟩ := hsub z hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hs, hr⟩, hv⟩
    · obtain ⟨hsD, hr⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨v, _, hpair, huniq'⟩ := htot s hsD hr
      exact ⟨v, hpair, fun v' hv' ↦ by
        obtain ⟨_, _, _, _, hv_p, he'⟩ := hsub _ hv'
        exact huniq' v' ((ZFSet.pair_inj.mp he').2 ▸ hv_p) hv'⟩
    · exact hok s (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs).2
    · obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
      exact ⟨s, (ZFSet.mem_sep.mp hs).1, (ZFSet.mem_sep.mp hs).2, v, hv, rfl⟩
    · obtain ⟨v, hpair, huniq'⟩ := htot s (ZFSet.mem_sep.mpr ⟨hs, hr⟩)
      exact ⟨v, (ZFSet.pair_mem_prod.mp (hsub hpair)).2, hpair, fun v' _ hv' ↦ huniq' v' hv'⟩
    · exact hok s (ZFSet.mem_sep.mpr ⟨hs, hr⟩)
  -- Transfinite recursion on ordinals `β` inside `W`.
  have hBound : powersetIn W (ZFSet.prod D (powersetIn W U)) ∈ W :=
    powersetIn_mem (prod_mem hDm hPW)
  have hex_eval : ∀ β ∈ W, β.IsOrdinal → ∃ g ∈ W, EvalOn β g := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβW hβOrd
      have hBelow_sub : ∀ γ ∈ β, Below γ ⊆ Below β := fun γ hγ s hs ↦
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).1, hβOrd.isTransitive γ hγ (ZFSet.mem_sep.mp hs).2⟩
      obtain ⟨seq, hseqW, hseqF, hseqR⟩ :=
        exists_selector_of_definable hβW hBound hEvalOn_def fun γ hγ ↦ by
          obtain ⟨g, hgW, hgOn⟩ := ih γ hγ (TransitiveModel.trans hβW hγ) (hβOrd.mem hγ)
          exact ⟨g, (mem_powersetIn (prod_mem hDm hPW)).mpr
            ⟨hgW, fun z hz ↦ by
              obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgOn.1.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hv⟩⟩, hgOn⟩
      let g₀ := ZFSet.sUnion (ran seq)
      have hg₀W : g₀ ∈ W := sUnion_mem (ran_mem hseqW)
      have hg₀_sub : g₀ ⊆ ZFSet.prod (Below β) (powersetIn W U) := by
        intro z hz
        obtain ⟨g, hgR, hzg⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨γ, hγp⟩ := mem_ran.mp hgR
        have hγβ := (ZFSet.pair_mem_prod.mp (hseqF.1 hγp)).1
        have hgOn := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγp) ▸ hseqR γ hγβ
        obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgOn.1.1 hzg)
        exact ZFSet.pair_mem_prod.mpr ⟨hBelow_sub γ hγβ hs, hv⟩
      have hg₀_fn : IsFunction g₀ := by
        refine ⟨fun z hz ↦ by
            obtain ⟨s, _, v, _, rfl⟩ := ZFSet.mem_prod.mp (hg₀_sub hz); exact ⟨s, v, rfl⟩,
          fun s v₁ v₂ h1 h2 ↦ ?_⟩
        obtain ⟨g₁, hg₁R, h1'⟩ := ZFSet.mem_sUnion.mp h1
        obtain ⟨g₂, hg₂R, h2'⟩ := ZFSet.mem_sUnion.mp h2
        obtain ⟨γ₁, hγ₁p⟩ := mem_ran.mp hg₁R
        obtain ⟨γ₂, hγ₂p⟩ := mem_ran.mp hg₂R
        have hγ₁β := (ZFSet.pair_mem_prod.mp (hseqF.1 hγ₁p)).1
        have hγ₂β := (ZFSet.pair_mem_prod.mp (hseqF.1 hγ₂p)).1
        have hg₁On := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγ₁p) ▸ hseqR γ₁ hγ₁β
        have hg₂On := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγ₂p) ▸ hseqR γ₂ hγ₂β
        have hs₁ : s ∈ Below γ₁ := (ZFSet.pair_mem_prod.mp (hg₁On.1.1 h1')).1
        have hs₂ : s ∈ Below γ₂ := (ZFSet.pair_mem_prod.mp (hg₂On.1.1 h2')).1
        have heq := huniq hg₁On hg₂On s hs₁ hs₂
        exact (apply_eq_of_mem (isFunction_of_isFunc hg₁On.1) h1').symm.trans
          (heq.trans (apply_eq_of_mem (isFunction_of_isFunc hg₂On.1) h2'))
      have hg₀_app : ∀ {γ} (hγ : γ ∈ β) {s} (hs : s ∈ Below γ),
          apply g₀ s = apply (apply seq γ) s := fun {γ} hγ {s} hs ↦ by
        have hgOn := hseqR γ hγ
        have hpair : ZFSet.pair s (apply (apply seq γ) s) ∈ apply seq γ :=
          pair_apply_mem (isFunction_of_isFunc hgOn.1) ((dom_eq_of_isFunc hgOn.1).symm ▸ hs)
        have hmem_g₀ : ZFSet.pair s (apply (apply seq γ) s) ∈ g₀ :=
          ZFSet.mem_sUnion.mpr ⟨apply seq γ,
            mem_ran.mpr ⟨γ, pair_apply_mem (isFunction_of_isFunc hseqF)
              ((dom_eq_of_isFunc hseqF).symm ▸ hγ)⟩, hpair⟩
        exact apply_eq_of_mem hg₀_fn hmem_g₀
      by_cases hsucc : ∃ γ ∈ β, β = insert γ γ
      · obtain ⟨γ, hγβ, rfl⟩ := hsucc
        let Slice := ZFSet.sep (fun s ↦ apply r s = γ) D
        have hSliceW : Slice ∈ W := sep_mem_of_definable (by
          have hγm := TransitiveModel.trans hβW hγβ
          zfdef [def_app, app_mem]) hDm
        have hval_def : Definable2 W fun s v ↦
            (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔ t ∈ U ∧ apply (apply t i) j = k) ∨
            (ZFSet.pair s (zfNat 0) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔ t ∈ U ∧ t ∉ apply g₀ (snocSeq s (zfNat 0))) ∨
            (ZFSet.pair s (zfNat 1) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔
                t ∈ U ∧ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply g₀ (snocSeq s k)) := by
          have h0 : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
          have h1 : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have h2 : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
          zfdef [def_app, app_mem, def_snocSeq, hsn_m]
        have hgγOn := hseqR γ hγβ
        have hgγW : apply seq γ ∈ W := apply_mem hseqW (TransitiveModel.trans hβW hγβ)
        obtain ⟨h, hW, hF, hR⟩ := exists_selector_of_definable hSliceW hPW hval_def fun s hs ↦ by
          obtain ⟨hsD, hrs⟩ := ZFSet.mem_sep.mp hs
          obtain ⟨v, hvP, hcase⟩ := hval_at hgγW hgγOn s hsD hrs
          refine ⟨v, hvP, ?_⟩
          rcases hcase with ⟨i, hi, j, hj, k, hk, hC, rfl⟩ | ⟨hC, rfl⟩ | ⟨hC, rfl⟩
          · exact .inl ⟨i, hi, j, hj, k, hk, hC, fun _ _ ↦ ZFSet.mem_sep⟩
          · refine .inr (.inl ⟨hC, fun t _ ↦ ?_⟩)
            rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨_, hsnD, hr, _⟩ | ⟨hC', _, _⟩
            · exact (ctag_ne02 (hdet s _ _ hC hC')).elim
            · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsnD, hrs ▸ hr⟩
              rw [hg₀_app hγβ hsnB]; exact ZFSet.mem_sdiff
            · exact (ctag_ne01 (hdet s _ _ hC hC')).elim
          · refine .inr (.inr ⟨hC, fun t _ ↦ ?_⟩)
            rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨hC', _, _⟩ | ⟨_, hsnD, _⟩
            · exact (ctag_ne12 (hdet s _ _ hC hC')).elim
            · exact (ctag_ne01 (hdet s _ _ hC' hC)).elim
            · simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
              have hsnB : snocSeq s k ∈ Below γ :=
                ZFSet.mem_sep.mpr ⟨(hsnD k hk).1, hrs ▸ (hsnD k hk).2⟩
              rw [hg₀_app hγβ hsnB]
        let g := apply seq γ ∪ h
        have hdisj : ∀ s, s ∈ Below γ → s ∉ Slice := fun s hs hS ↦
          ZFSet.mem_irrefl γ ((ZFSet.mem_sep.mp hS).2 ▸ (ZFSet.mem_sep.mp hs).2)
        have hBelow_succ : Below (insert γ γ) = Below γ ∪ Slice := ZFSet.ext fun s ↦ by
          simp only [Below, Slice, ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.mem_union]
          tauto
        have hg_func : ZFSet.IsFunc (Below (insert γ γ)) (powersetIn W U) g := by
          refine ⟨fun z hz ↦ ?_, fun s hs ↦ ?_⟩
          · rcases ZFSet.mem_union.mp hz with hz1 | hz2
            · obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgγOn.1.1 hz1)
              exact ZFSet.pair_mem_prod.mpr
                ⟨hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hs), hv⟩
            · obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz2)
              exact ZFSet.pair_mem_prod.mpr
                ⟨hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inr hs), hv⟩
          · rcases ZFSet.mem_union.mp (hBelow_succ ▸ hs) with hs1 | hs2
            · obtain ⟨v, hv, hu⟩ := hgγOn.1.2 s hs1
              refine ⟨v, ZFSet.mem_union.mpr (.inl hv), fun v' hv' ↦ ?_⟩
              rcases ZFSet.mem_union.mp hv' with h1 | h2
              · exact hu v' h1
              · exact (hdisj s hs1 (ZFSet.pair_mem_prod.mp (hF.1 h2)).1).elim
            · obtain ⟨v, hv, hu⟩ := hF.2 s hs2
              refine ⟨v, ZFSet.mem_union.mpr (.inr hv), fun v' hv' ↦ ?_⟩
              rcases ZFSet.mem_union.mp hv' with h1 | h2
              · exact (hdisj s (ZFSet.pair_mem_prod.mp (hgγOn.1.1 h1)).1 hs2).elim
              · exact hu v' h2
        have hg_app_old : ∀ {s}, s ∈ Below γ → apply g s = apply (apply seq γ) s := fun {s} hs ↦
          apply_eq_of_mem (isFunction_of_isFunc hg_func)
            (ZFSet.mem_union.mpr (.inl
              (pair_apply_mem (isFunction_of_isFunc hgγOn.1)
                ((dom_eq_of_isFunc hgγOn.1).symm ▸ hs))))
        have hg_app_new : ∀ {s}, s ∈ Slice → apply g s = apply h s := fun {s} hs ↦
          apply_eq_of_mem (isFunction_of_isFunc hg_func)
            (ZFSet.mem_union.mpr (.inr
              (pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hs))))
        refine ⟨g, union_mem hgγW hW, hg_func, fun s hs ↦ ?_⟩
        rcases ZFSet.mem_union.mp (hBelow_succ ▸ hs) with hs1 | hs2
        · rcases hgγOn.2 s hs1 with ⟨i, hi, j, hj, k, hk, hC, hv⟩ |
              ⟨hC, hsn, hv⟩ | ⟨hC, hsn, hv⟩
          · exact .inl ⟨i, hi, j, hj, k, hk, hC, by rw [hg_app_old hs1, hv]⟩
          · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn
            exact .inr (.inl ⟨hC, (dom_eq_of_isFunc hg_func).symm ▸
                hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB),
              by rw [hg_app_old hs1, hg_app_old hsnB, hv]⟩)
          · refine .inr (.inr ⟨hC, fun k hk ↦ ?_, ?_⟩)
            · have hsnB : snocSeq s k ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn k hk
              exact (dom_eq_of_isFunc hg_func).symm ▸
                hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB)
            · rw [hg_app_old hs1, hv]
              refine ZFSet.ext fun t ↦ ?_
              simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
              have hsnB : snocSeq s k ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn k hk
              rw [hg_app_old hsnB]
        · have hsD : s ∈ D := (ZFSet.mem_sep.mp hs2).1
          have hrs : apply r s = γ := (ZFSet.mem_sep.mp hs2).2
          have hhsP : apply h s ∈ powersetIn W U := apply_mem_codomain hF hs2
          have hhsW : apply h s ∈ W := TransitiveModel.trans hPW hhsP
          rcases hR s hs2 with ⟨i, hi, j, hj, k, hk, hC, hiff⟩ |
              ⟨hC, hiff⟩ | ⟨hC, hiff⟩
          · refine .inl ⟨i, hi, j, hj, k, hk, hC, ?_⟩
            rw [hg_app_new hs2]
            exact ZFSet.ext fun t ↦ by
              by_cases ht : t ∈ W
              · exact (hiff t ht).trans (by
                  unfold cylSet; exact ⟨fun h ↦ ZFSet.mem_sep.mpr h, fun h ↦ ZFSet.mem_sep.mp h⟩)
              · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hhsW h')).elim,
                  fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩
          · rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨_, hsnD, hr, _⟩ | ⟨hC', _, _⟩
            · exact (ctag_ne02 (hdet s _ _ hC hC')).elim
            · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsnD, hrs ▸ hr⟩
              refine .inr (.inl ⟨hC, (dom_eq_of_isFunc hg_func).symm ▸
                  hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB), ?_⟩)
              rw [hg_app_new hs2, hg_app_old hsnB, ← hg₀_app hγβ hsnB]
              exact ZFSet.ext fun t ↦ by
                by_cases ht : t ∈ W
                · exact (hiff t ht).trans ZFSet.mem_sdiff.symm
                · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hhsW h')).elim,
                    fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sdiff.mp h').1)).elim⟩
            · exact (ctag_ne01 (hdet s _ _ hC hC')).elim
          · rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨hC', _, _⟩ | ⟨_, hsnD, _⟩
            · exact (ctag_ne12 (hdet s _ _ hC hC')).elim
            · exact (ctag_ne01 (hdet s _ _ hC' hC)).elim
            · refine .inr (.inr ⟨hC, fun k hk ↦ ?_, ?_⟩)
              · have hsnB : snocSeq s k ∈ Below γ :=
                  ZFSet.mem_sep.mpr ⟨(hsnD k hk).1, hrs ▸ (hsnD k hk).2⟩
                exact (dom_eq_of_isFunc hg_func).symm ▸
                  hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB)
              · rw [hg_app_new hs2]
                refine ZFSet.ext fun t ↦ by
                  by_cases ht : t ∈ W
                  · refine (hiff t ht).trans ?_
                    simp only [ZFSet.mem_sep]
                    refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
                    have hsnB : snocSeq s k ∈ Below γ :=
                      ZFSet.mem_sep.mpr ⟨(hsnD k hk).1, hrs ▸ (hsnD k hk).2⟩
                    rw [hg_app_old hsnB, ← hg₀_app hγβ hsnB]
                  · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hhsW h')).elim,
                      fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩
      · have hlim : ∀ γ ∈ β, insert γ γ ∈ β := fun γ hγ ↦ by
          have hsub : insert γ γ ⊆ β := fun x hx ↦
            (ZFSet.mem_insert_iff.mp hx).elim (fun e ↦ e ▸ hγ)
              (fun h ↦ hβOrd.isTransitive γ hγ h)
          exact ((ZFSet.isOrdinal_succ (hβOrd.mem hγ)).eq_or_mem_of_subset hβOrd hsub).resolve_left
            fun e ↦ hsucc ⟨γ, hγ, e.symm⟩
        have hg₀_func : ZFSet.IsFunc (Below β) (powersetIn W U) g₀ := by
          refine ⟨hg₀_sub, fun s hs ↦ ?_⟩
          obtain ⟨hsD, hrs⟩ := ZFSet.mem_sep.mp hs
          let γ := insert (apply r s) (apply r s)
          have hγβ : γ ∈ β := hlim _ hrs
          have hsγ : s ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsD, ZFSet.mem_insert _ _⟩
          have hgγOn := hseqR γ hγβ
          have hpair : ZFSet.pair s (apply (apply seq γ) s) ∈ apply seq γ :=
            pair_apply_mem (isFunction_of_isFunc hgγOn.1) ((dom_eq_of_isFunc hgγOn.1).symm ▸ hsγ)
          have hmem : ZFSet.pair s (apply (apply seq γ) s) ∈ g₀ :=
            ZFSet.mem_sUnion.mpr ⟨apply seq γ,
              mem_ran.mpr ⟨γ, pair_apply_mem (isFunction_of_isFunc hseqF)
                ((dom_eq_of_isFunc hseqF).symm ▸ hγβ)⟩, hpair⟩
          exact ⟨apply (apply seq γ) s, hmem, fun v' hv' ↦ hg₀_fn.2 s v' _ hv' hmem⟩
        refine ⟨g₀, hg₀W, hg₀_func, fun s hs ↦ ?_⟩
        obtain ⟨hsD, hrs⟩ := ZFSet.mem_sep.mp hs
        let γ := insert (apply r s) (apply r s)
        have hγβ : γ ∈ β := hlim _ hrs
        have hsγ : s ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsD, ZFSet.mem_insert _ _⟩
        have hgγOn := hseqR γ hγβ
        rcases hgγOn.2 s hsγ with ⟨i, hi, j, hj, k, hk, hC, hv⟩ |
            ⟨hC, hsn, hv⟩ | ⟨hC, hsn, hv⟩
        · exact .inl ⟨i, hi, j, hj, k, hk, hC, by rw [hg₀_app hγβ hsγ, hv]⟩
        · have hsnγ : snocSeq s (zfNat 0) ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn
          exact .inr (.inl ⟨hC, (dom_eq_of_isFunc hg₀_func).symm ▸ hBelow_sub γ hγβ hsnγ,
            by rw [hg₀_app hγβ hsγ, hg₀_app hγβ hsnγ, hv]⟩)
        · refine .inr (.inr ⟨hC, fun k hk ↦ ?_, ?_⟩)
          · have hsnγ : snocSeq s k ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn k hk
            exact (dom_eq_of_isFunc hg₀_func).symm ▸ hBelow_sub γ hγβ hsnγ
          · rw [hg₀_app hγβ hsγ, hv]
            refine ZFSet.ext fun t ↦ ?_
            simp only [ZFSet.mem_sep]
            refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
            have hsnγ : snocSeq s k ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn k hk
            rw [hg₀_app hγβ hsnγ]
  obtain ⟨E', hE'W, hE'on⟩ := hex_eval α hαW he.ord
  have hBelow_eq : Below α = D := ZFSet.ext fun s ↦ by
    rw [ZFSet.mem_sep]
    exact ⟨And.left, fun hs ↦ ⟨hs, he.rank_mem s hs⟩⟩
  have hdom_eq : dom E' = D := by
    rw [dom_eq_of_isFunc hE'on.1, hBelow_eq]
  refine ⟨E', hE'W, ⟨he.ord, isFunction_of_isFunc hE'on.1, he.rFun,
    by rw [hdom_eq, he.dom_eq], by rw [hdom_eq]; exact he.rank_mem, fun s hs ↦ ?_⟩, hdom_eq⟩
  have hsD : s ∈ D := hdom_eq ▸ hs
  have hsB : s ∈ Below α := hBelow_eq.symm ▸ hsD
  rcases hE'on.2 s hsB with h | ⟨hC, hsn, heq⟩ | ⟨hC, hsn, heq⟩
  · exact .inl h
  · have hsnD : snocSeq s (zfNat 0) ∈ D := hBelow_eq ▸ ((dom_eq_of_isFunc hE'on.1) ▸ hsn)
    rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
        ⟨_, _, hr, _⟩ | ⟨hC', _, _⟩
    · exact (ctag_ne02 (hdet s _ _ hC hC')).elim
    · exact .inr (.inl ⟨hC, hdom_eq.symm ▸ hsnD, hr, heq⟩)
    · exact (ctag_ne01 (hdet s _ _ hC hC')).elim
  · refine .inr (.inr ⟨hC, fun k hk ↦ ?_, heq⟩)
    have hsnk : snocSeq s k ∈ D := hBelow_eq ▸ ((dom_eq_of_isFunc hE'on.1) ▸ hsn k hk)
    rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
        ⟨hC', _, _⟩ | ⟨_, hsn', _⟩
    · exact (ctag_ne12 (hdet s _ _ hC hC')).elim
    · exact (ctag_ne01 (hdet s _ _ hC' hC)).elim
    · exact ⟨hdom_eq.symm ▸ hsnk, (hsn' k hk).2⟩

/-- Root-level evaluation lift: every deterministic Borel code evaluated in
`V` also admits an evaluation in any larger transitive model `W ⊇ V`. -/
theorem hasEval_lift (hVW : V ⊆ W) (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u})
    {C A : ZFSet.{u}} (hCm : C ∈ V) (he : HasEval V X l C A) :
    ∃ A' ∈ W, HasEval W X l C A' ∧ ∀ t ∈ tuples V X l, t ∈ A ↔ t ∈ A' := by
  obtain ⟨hsub, hdet, E, hEm, α, hαm, r, hrm, hce, hroot, hA⟩ := he
  obtain ⟨E', hE'W, hce', hdom⟩ :=
    isCodeEval_lift hVW hX hl hdet hCm hEm hαm hrm hce
  have hroot' : (∅ : ZFSet.{u}) ∈ dom E' := hdom.symm ▸ hroot
  have hA'W : apply E' ∅ ∈ W := apply_mem hE'W (empty_mem W)
  have hhe' : HasEval W X l C (apply E' ∅) :=
    ⟨hsub, hdet, E', hE'W, α, hVW hαm, r, hVW hrm, hce', hroot', rfl⟩
  exact ⟨apply E' ∅, hA'W, hhe', hasEval_mem_iff hVW hX hl ⟨hsub, hdet, E, hEm, α, hαm, r, hrm,
    hce, hroot, hA⟩ hhe'⟩

end TopologyByExample.Forcing.CaptureTheta
