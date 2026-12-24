/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.ConstructionLift
public import TopologyByExample.Forcing.CaptureTheta.ReadTable
public import TopologyByExample.Forcing.CaptureWide.Closed

/-!
# Lifting `ReadTableTower.zero' c` across the wide preparation

In `notes/forcing/eight-models/extensions.md`, the perfect-tree construction
`c : Construction s.ground.carrier` lives in the ground model `s.ground`
(where `DiamondIn` holds), while the wide iteration runs over
`s.middle = s.ground[G_prep]` (a countably closed extension of `s.ground`).

Because `prep (aleph2In_mem) true` is countably closed (`chain_prep`),
`CaptureWide.fixed_closed` and `CaptureWide.closed_after` preserve all
countable subsets, `HasCCC`, Borel sets, positivity, and deterministic
Cantor evaluations across `s.ground ⊆ s.middle` and across every
`extraZero c n`-generic extension `s.ground[G] ⊆ s.middle[G]`.

We construct `baseTowerLift s c : ReadTableTower s.middle c.X` whose
`order n` equals `extraZeroLift s c n` literally!

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureTheta CaptureWide CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}

private theorem defTerm_app {V : Set ZFSet.{u}} [TransitiveModel V]
    {f x : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hf : DefTerm V f) (hx : DefTerm V x) : DefTerm V (fun ρ ↦ apply (f ρ) (x ρ)) :=
  DefTerm.app2 (def_app (V := V)) (fun _ ha _ hb ↦ apply_mem ha hb) hf hx

private theorem defTerm_snoc {V : Set ZFSet.{u}} [TransitiveModel V]
    {s x : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : DefTerm V s) (hx : DefTerm V x) : DefTerm V (fun ρ ↦ snocSeq (s ρ) (x ρ)) :=
  DefTerm.app2 (CaptureBorelStep.def_snocSeq (V := V))
    (fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb) hs hx

/-- Domain of a function restricted to a subset of its domain. -/
private theorem dom_restrict_eq_of_isFunc {A B f γ : ZFSet.{u}}
    (hf : ZFSet.IsFunc A B f) (hγ : γ ⊆ A) :
    dom (restrict f γ) = γ := by
  rw [dom_restrict, dom_eq_of_isFunc hf]
  exact ZFSet.ext fun x ↦ ⟨fun hx ↦ (ZFSet.mem_inter.mp hx).2,
    fun hx ↦ ZFSet.mem_inter.mpr ⟨hγ hx, hx⟩⟩

private theorem apply_restrict_eq {f a x : ZFSet.{u}}
    (hf : IsFunction f) (hx : x ∈ dom f) (hxa : x ∈ a) :
    apply (restrict f a) x = apply f x :=
  apply_eq_of_mem
    ⟨fun z hz ↦ hf.1 z (mem_restrict.mp hz).1,
     fun u v₁ v₂ h1 h2 ↦ hf.2 u v₁ v₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    (mem_restrict.mpr ⟨pair_apply_mem hf hx, ⟨x, hxa, apply f x, rfl⟩⟩)

set_option linter.longDeclaration false in
/-- Any `HasEval W X (zfNat n) C B` witness (with `FixedCounts V W`, `C ∈ V`,
`X ∈ V`, and `X ⊆ cantorRealsIn V`) yields both a Cantor evaluation `A₀ ∈ V`
and an exact `X`-trace evaluation `HasEval V X (zfNat n) C B` in `V`. -/
private theorem hasEval_descend {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hfix : FixedCounts V W) {n : ℕ} {X C B : ZFSet.{u}}
    (hXV : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) (hCV : C ∈ V)
    (hev : HasEval W X (zfNat n) C B) :
    (∃ A₀ ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C A₀) ∧
    HasEval V X (zfNat n) C B := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem hnw
  have hcrV : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hωV : ZFSet.omega.{u} ∈ V := omega_mem
  have hfinV : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hωV
  have hdom_sub : ∀ {E α r : ZFSet.{u}}, IsCodeEval W X (zfNat n) C E α r →
      dom E ⊆ finSeqs ZFSet.omega.{u} := by
    intro E α r hce w hw
    rcases hce.node w hw with ⟨_, _, _, _, _, _, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hev.1 hC)).1
  obtain ⟨hCsub, hdet, E, hEW, α, hαW, r, hrW, hce, hd0, hBeq⟩ := hev
  have hdom_W : dom E ⊆ finSeqs ZFSet.omega.{u} := hdom_sub hce
  have hfin_cnt : IsCountableIn V (finSeqs ZFSet.omega.{u}) :=
    isCountableIn_finSeqs_omega
  have hdom_cntW : IsCountableIn W (dom E) :=
    isCountableIn_of_subset (dom_mem hEW) (hfix.sub hfinV) hdom_W (hfix.up hfin_cnt)
  have hdom_V : dom E ∈ V := hfix.old _ hfinV (dom E) (dom_mem hEW) hdom_W hdom_cntW
  have hdom_cntV : IsCountableIn V (dom E) := hfix.down hdom_V hdom_cntW
  let Step (s t : ZFSet.{u}) : Prop :=
    (ZFSet.pair s (zfNat 0) ∈ C ∧ t = snocSeq s (zfNat 0)) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧ ∃ m ∈ ZFSet.omega.{u}, t = snocSeq s m)
  have hStep_d : Definable2 V Step := by
    have _ := hCV; have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans hωV (zfNat_mem_omega 0)
    have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans hωV (zfNat_mem_omega 1)
    have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
      fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
    unfold Step; zfdef [CaptureBorelStep.def_snocSeq, hsn]
  have hwf : ∀ S ⊆ dom E, S.Nonempty → ∃ s ∈ S, ∀ t ∈ S, ¬ Step s t := by
    intro S hS ⟨s₀, hs₀⟩
    obtain ⟨β, hβ, hmin⟩ : ∃ β ∈ α, (∃ s ∈ S, apply r s = β) ∧
        ∀ γ ∈ β, ¬ ∃ s ∈ S, apply r s = γ := by
      let T : Set ZFSet.{u} := { β | ∃ s ∈ S, apply r s = β }
      have hTne : T.Nonempty := ⟨apply r s₀, s₀, hs₀, rfl⟩
      let β := ZFSet.mem_wf.min T hTne
      have hβT := ZFSet.mem_wf.min_mem T hTne
      obtain ⟨s, hs, hsr⟩ := hβT
      have hrk := hce.rank_mem s (hS hs)
      exact ⟨β, by rwa [hsr] at hrk, ⟨s, hs, hsr⟩,
        fun γ hγ hγT ↦ ZFSet.mem_wf.not_lt_min T hγT hγ⟩
    obtain ⟨s, hs, hsr⟩ := hmin.1
    refine ⟨s, hs, fun t ht hst ↦ hmin.2 (apply r t) ?_ ⟨t, ht, rfl⟩⟩
    rw [← hsr]
    rcases hce.node s (hS hs) with ⟨_, _, _, _, _, _, hC, _⟩ | ⟨hC, _, hlt, _⟩ | ⟨hC, hch, _⟩
    · rcases hst with ⟨h0, _⟩ | ⟨h1, _⟩
      · have := hdet s _ _ h0 hC
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · have := hdet s _ _ h1 hC
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
    · rcases hst with ⟨_, rfl⟩ | ⟨h1, _⟩
      · exact hlt
      · have := hdet s _ _ hC h1
        have := zfNat_injective this; omega
    · rcases hst with ⟨h0, _⟩ | ⟨_, m, hm, rfl⟩
      · have := hdet s _ _ h0 hC
        have := zfNat_injective this; omega
      · exact (hch m hm).2
  obtain ⟨α₀, r₀, hα₀V, hα₀_ord, hr₀V, hr₀_f, hr₀_lt⟩ :
      ∃ α₀ r₀, α₀ ∈ V ∧ α₀.IsOrdinal ∧ r₀ ∈ V ∧ ZFSet.IsFunc (dom E) α₀ r₀ ∧
        ∀ s ∈ dom E, ∀ t ∈ dom E, Step s t → apply r₀ t ∈ apply r₀ s := by
    let D := dom E
    let F_rec (h : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.sep (fun s ↦ ∀ t ∈ D, Step s t → ∃ γ ∈ dom h, t ∈ apply h γ) D
    have hF_mem : ∀ h ∈ V, F_rec h ∈ V := fun h hh ↦ by
      have _ := hdom_V; have _ := hh
      exact sep_mem_of_definable (by zfdef [hStep_d, def_app, app_mem]) hdom_V
    have hF_def : Definable3 V fun _ h y ↦ y = F_rec h := by
      have _ := hdom_V
      have h1 : Definable3 V fun _ h y ↦ ∀ s ∈ V, s ∈ y ↔
          s ∈ D ∧ ∀ t ∈ D, Step s t → ∃ γ ∈ dom h, t ∈ apply h γ := by
        zfdef [hStep_d, def_app, app_mem]
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun hall ↦ ZFSet.ext fun s ↦ by
            by_cases hs : s ∈ V
            · exact (hall s hs).trans (ZFSet.mem_sep (p := fun s ↦
                ∀ t ∈ D, Step s t → ∃ γ ∈ dom (ρ 1), t ∈ apply (ρ 1) γ)).symm
            · exact ⟨fun h1 ↦ (hs (TransitiveModel.trans (hρ 2) h1)).elim,
                fun h1 ↦ (hs (TransitiveModel.trans (hF_mem _ (hρ 1)) h1)).elim⟩,
          fun he s _ ↦ by rw [he, ZFSet.mem_sep]⟩
    have h0_mem : (∅ : ZFSet.{u}) ∈ powersetIn V D :=
      (mem_powersetIn hdom_V).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
    obtain ⟨seq, hseqV, hseqF, hseq_raw⟩ := exists_recursion_of_definable aleph1In_mem
      isOrdinal_aleph1In (powersetIn_mem hdom_V) h0_mem hF_def
    have hseq_eq : ∀ γ ∈ aleph1In V, apply seq γ = F_rec (restrict seq γ) := fun γ hγ ↦
      hseq_raw γ hγ ⟨F_rec (restrict seq γ),
        (mem_powersetIn hdom_V).mpr ⟨hF_mem _ (restrict_mem hseqV
          (TransitiveModel.trans aleph1In_mem hγ)), ZFSet.sep_subset⟩, rfl⟩
    have hmem_aleph1 : ∀ {α : ZFSet.{u}}, α ∈ V → α.IsOrdinal → IsCountableIn V α →
        α ∈ aleph1In V := by
      intro α hαV hαo hαc
      rcases (isOrdinal_aleph1In (M := V)).mem_trichotomous hαo with h1 | h1 | h1
      · exact (not_isCountableIn_aleph1In (M := V)
          (isCountableIn_of_subset aleph1In_mem hαV (hαo.isTransitive _ h1) hαc)).elim
      · exact (not_isCountableIn_aleph1In (M := V) (h1 ▸ hαc)).elim
      · exact h1
    have hsucc_aleph1 : ∀ {α : ZFSet.{u}}, α ∈ aleph1In V → insert α α ∈ aleph1In V := by
      intro α hα
      have hαV : α ∈ V := TransitiveModel.trans aleph1In_mem hα
      have hαo : α.IsOrdinal := (isOrdinal_aleph1In (M := V)).mem hα
      have hins_eq : insert α α = {α} ∪ α := ZFSet.ext fun x ↦ by
        simp [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
      refine hmem_aleph1 (insert_mem hαV hαV)
        (ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
          ⟨fun x hx y hy ↦ (ZFSet.mem_insert_iff.mp hx).elim
              (fun h ↦ ZFSet.mem_insert_of_mem _ (h ▸ hy))
              (fun h ↦ ZFSet.mem_insert_of_mem _ (hαo.isTransitive x h hy)),
           fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hαo) (fun h ↦ hαo.mem h)⟩)
        (hins_eq ▸ isCountableIn_union (singleton_mem hαV) hαV
          (isCountableIn_of_hasInjectionIn (singleton_mem hαV) omega_mem
            (by
              refine ⟨ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {α} ZFSet.omega.{u},
                pairSep_mem (by
                  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
                  zfdef) (singleton_mem hαV) omega_mem,
                ⟨Filling.pairSep_subset, fun x hx ↦ ⟨zfNat 0,
                  Filling.pair_mem_pairSep.mpr ⟨hx, zfNat_mem_omega 0, rfl⟩,
                  fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
                fun x₁ hx₁ x₂ hx₂ _ _ _ _ ↦
                  (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩)
            isCountableIn_omega)
          (isCountableIn_of_mem_aleph1In (M := V) hα))
    have hseq_mem_iff : ∀ {γ s}, γ ∈ aleph1In V →
        (s ∈ apply seq γ ↔ s ∈ D ∧ ∀ t ∈ D, Step s t → ∃ δ ∈ γ, t ∈ apply seq δ) := by
      intro γ s hγ
      rw [hseq_eq γ hγ, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ forall₂_congr fun t _ ↦ imp_congr Iff.rfl ?_
      rw [dom_restrict_eq_of_isFunc hseqF ((isOrdinal_aleph1In (M := V)).isTransitive _ hγ)]
      exact exists_congr fun δ ↦ and_congr_right fun hδ ↦ by
        rw [apply_restrict_eq (isFunction_of_isFunc hseqF)
          ((dom_eq_of_isFunc hseqF).symm ▸ (isOrdinal_aleph1In (M := V)).isTransitive _ hγ hδ) hδ]
    have hcover : ∀ s ∈ D, ∃ γ ∈ aleph1In V, s ∈ apply seq γ := by
      by_contra hbad; push Not at hbad
      let S := ZFSet.sep (fun s ↦ ∀ γ ∈ aleph1In V, s ∉ apply seq γ) D
      have hSne : S.Nonempty := by
        obtain ⟨s, hsD, hs⟩ := hbad; exact ⟨s, ZFSet.mem_sep.mpr ⟨hsD, hs⟩⟩
      obtain ⟨s, hsS, hmin⟩ := hwf S ZFSet.sep_subset hSne
      have hsD := (ZFSet.mem_sep.mp hsS).1
      have hno := (ZFSet.mem_sep.mp hsS).2
      have hch_ex : ∀ t ∈ D, Step s t → ∃ γ ∈ aleph1In V, t ∈ apply seq γ := by
        intro t ht hst
        by_contra hnt; push Not at hnt
        exact hmin t (ZFSet.mem_sep.mpr ⟨ht, hnt⟩) hst
      let C_s := ZFSet.sep (Step s) D
      have hCsV : C_s ∈ V := by
        have _ := TransitiveModel.trans hdom_V hsD
        exact sep_mem_of_definable (by zfdef [hStep_d]) hdom_V
      have hCs_cnt : IsCountableIn V C_s :=
        isCountableIn_of_subset hCsV hdom_V ZFSet.sep_subset hdom_cntV
      have hdef_min : Definable2 V fun t γ ↦ γ ∈ aleph1In V ∧ t ∈ apply seq γ := by
        have _ := hseqV; have _ : aleph1In V ∈ V := aleph1In_mem
        zfdef [def_app, app_mem]
      obtain ⟨bfn, hbfnV, hbfnF, hbfnS⟩ :=
        exists_selector_of_definable hCsV aleph1In_mem hdef_min fun t ht ↦ by
          obtain ⟨γ, hγ, htg⟩ := hch_ex t (ZFSet.sep_subset ht) (ZFSet.mem_sep.mp ht).2
          exact ⟨γ, hγ, hγ, htg⟩
      have hU_sub : ZFSet.sUnion (ran bfn) ⊆ aleph1In V := fun x hx ↦ by
        obtain ⟨y, hy, hxy⟩ := ZFSet.mem_sUnion.mp hx
        obtain ⟨t, ht⟩ := mem_ran.mp hy
        have hyΩ := (ZFSet.pair_mem_prod.mp (hbfnF.1 ht)).2
        exact isOrdinal_aleph1In.isTransitive y hyΩ hxy
      have hU_ord : (ZFSet.sUnion (ran bfn)).IsOrdinal :=
        ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
          ⟨fun a ha b hb ↦ by
              obtain ⟨y, hy, hay⟩ := ZFSet.mem_sUnion.mp ha
              have hyo := isOrdinal_aleph1In.mem
                (let ⟨t, ht⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hbfnF.1 ht)).2)
              exact ZFSet.mem_sUnion.mpr ⟨y, hy, hyo.isTransitive a hay hb⟩,
           fun a ha ↦ isOrdinal_aleph1In.mem (hU_sub ha)⟩
      have hU_cnt : IsCountableIn V (ZFSet.sUnion (ran bfn)) :=
        isCountableIn_sUnion_of_isCountableIn (ran_mem hbfnV)
          (countable_range hCsV hCs_cnt hbfnV hbfnF)
          fun y hy ↦ isCountableIn_of_mem_aleph1In
            (let ⟨t, ht⟩ := mem_ran.mp hy; (ZFSet.pair_mem_prod.mp (hbfnF.1 ht)).2)
      have hU_mem : ZFSet.sUnion (ran bfn) ∈ aleph1In V :=
        hmem_aleph1 (sUnion_mem (ran_mem hbfnV)) hU_ord hU_cnt
      have hβ1_mem := hsucc_aleph1 hU_mem
      have hβ2_mem := hsucc_aleph1 hβ1_mem
      have hs_in : s ∈ apply seq
          (insert (insert (ZFSet.sUnion (ran bfn)) (ZFSet.sUnion (ran bfn)))
            (insert (ZFSet.sUnion (ran bfn)) (ZFSet.sUnion (ran bfn)))) := by
        rw [hseq_mem_iff hβ2_mem]
        refine ⟨hsD, fun t ht hst ↦ ?_⟩
        have htc : t ∈ C_s := ZFSet.mem_sep.mpr ⟨ht, hst⟩
        have hγ := (hbfnS t htc).1
        have htg := (hbfnS t htc).2
        have hγ_sub : apply bfn t ⊆ ZFSet.sUnion (ran bfn) := fun x hx ↦
          ZFSet.mem_sUnion.mpr ⟨apply bfn t, mem_ran.mpr ⟨t, graph hbfnF htc⟩, hx⟩
        have hγ_lt : apply bfn t ∈ insert (ZFSet.sUnion (ran bfn)) (ZFSet.sUnion (ran bfn)) := by
          rcases hU_ord.mem_trichotomous (isOrdinal_aleph1In.mem hγ) with h | h | h
          · exact (ZFSet.mem_irrefl _ (hγ_sub h)).elim
          · rw [h]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ h
        exact ⟨apply bfn t, ZFSet.mem_insert_of_mem _ hγ_lt, htg⟩
      exact hno _ hβ2_mem hs_in
    let r_raw := ZFSet.pairSep (fun s γ ↦ γ ∈ aleph1In V ∧ s ∈ apply seq γ ∧
      ∀ δ ∈ γ, s ∉ apply seq δ) D (aleph1In V)
    have hr_rawV : r_raw ∈ V := by
      have _ := hseqV; have _ : aleph1In V ∈ V := aleph1In_mem
      exact pairSep_mem (by zfdef [def_app, app_mem]) hdom_V aleph1In_mem
    have hr_rawF : ZFSet.IsFunc D (aleph1In V) r_raw := by
      refine ⟨Filling.pairSep_subset, fun s hs ↦ ?_⟩
      let T : Set ZFSet.{u} := { γ | γ ∈ aleph1In V ∧ s ∈ apply seq γ }
      have hTne : T.Nonempty := hcover s hs
      let γ := ZFSet.mem_wf.min T hTne
      have hγT := ZFSet.mem_wf.min_mem T hTne
      refine ⟨γ, Filling.pair_mem_pairSep.mpr ⟨hs, hγT.1, hγT.1, hγT.2, fun δ hδ hsd ↦
        ZFSet.mem_wf.not_lt_min T ⟨isOrdinal_aleph1In.isTransitive γ hγT.1 hδ, hsd⟩ hδ⟩,
        fun γ' hγ' ↦ ?_⟩
      have hspec := (Filling.pair_mem_pairSep.mp hγ').2.2
      rcases (isOrdinal_aleph1In.mem hγT.1).mem_trichotomous (isOrdinal_aleph1In.mem hspec.1)
        with h1 | h1 | h1
      · exact (hspec.2.2 γ h1 hγT.2).elim
      · exact h1.symm
      · exact (ZFSet.mem_wf.not_lt_min T ⟨hspec.1, hspec.2.1⟩ h1).elim
    refine ⟨aleph1In V, r_raw, aleph1In_mem, isOrdinal_aleph1In, hr_rawV, hr_rawF, ?_⟩
    intro s hs t ht hst
    have hsr : apply r_raw s ∈ aleph1In V := apply_mem_codomain hr_rawF hs
    have htr : apply r_raw t ∈ aleph1In V := apply_mem_codomain hr_rawF ht
    have hsm := (Filling.pair_mem_pairSep.mp (graph hr_rawF hs)).2.2
    have htm := (Filling.pair_mem_pairSep.mp (graph hr_rawF ht)).2.2
    obtain ⟨δ, hδ, htδ⟩ := ((hseq_mem_iff hsr).mp hsm.2.1).2 t ht hst
    rcases (isOrdinal_aleph1In.mem htr).mem_trichotomous
        (isOrdinal_aleph1In.mem (isOrdinal_aleph1In.isTransitive _ hsr hδ)) with h1 | h1 | h1
    · exact (isOrdinal_aleph1In.mem hsr).isTransitive _ hδ h1
    · rw [h1]; exact hδ
    · exact (htm.2.2 δ h1 htδ).elim
  let D := dom E
  have hbuild_for : ∀ {Y : ZFSet.{u}}, Y ∈ V →
      ∃ E₀ ∈ V, IsCodeEval V Y (zfNat n) C E₀ α₀ r₀ ∧ dom E₀ = D := by
    intro Y hYV
    have hTV : tuples V Y (zfNat n) ∈ V := tuples_mem _ hYV _ hnm
    let stepE (β : ZFSet.{u}) (h : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.pairSep (fun s A ↦
        apply r₀ s = β ∧
        ((∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            A = cylSet V Y (zfNat n) i j b) ∨
         (ZFSet.pair s (zfNat 0) ∈ C ∧
            A = tuples V Y (zfNat n) \ apply (apply h (apply r₀ (snocSeq s (zfNat 0))))
              (snocSeq s (zfNat 0))) ∨
         (ZFSet.pair s (zfNat 1) ∈ C ∧
            A = ZFSet.sep (fun v ↦ ∃ m ∈ ZFSet.omega.{u},
              v ∈ apply (apply h (apply r₀ (snocSeq s m))) (snocSeq s m))
              (tuples V Y (zfNat n)))))
        D (powersetIn V (tuples V Y (zfNat n)))
    let amb := powersetIn V (ZFSet.prod D (powersetIn V (tuples V Y (zfNat n))))
    have hambV : amb ∈ V := powersetIn_mem (prod_mem hdom_V (powersetIn_mem hTV))
    have hstep_mem : ∀ h ∈ V, stepE (dom h) h ∈ amb := by
      intro h hh
      have _ := hh; have _ := hCV; have _ := hdom_V; have _ := hTV; have _ := hr₀V
      have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 1)
      have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 2)
      have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
        fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
      have hdom_d : Definable2 V fun β h' ↦ ∀ x ∈ V, x ∈ β ↔
          ∃ y ∈ V, ZFSet.pair x y ∈ h' := by zfdef
      have hdom_eq : Definable2 V fun β h' ↦ β = dom h' :=
        hdom_d.of_iff fun ρ hρ ↦
          ⟨fun hall ↦ ZFSet.ext fun x ↦ by
              by_cases hx : x ∈ V
              · exact (hall x hx).trans (mem_dom.trans ⟨fun ⟨y, hy⟩ ↦
                  ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
                  fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩).symm
              · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (hx (TransitiveModel.trans (dom_mem (hρ 1)) h1)).elim⟩,
            fun he x _ ↦ by rw [he, mem_dom]; exact ⟨fun ⟨y, hy⟩ ↦
              ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
              fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩⟩
      have hcyl_s : Definable2 V fun A s ↦
          ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
            A = cylSet V Y (zfNat n) i j b := by
        have h1 : Definable2 V fun A s ↦
            ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∀ v ∈ V, v ∈ A ↔ v ∈ tuples V Y (zfNat n) ∧ apply (apply v i) j = b := by
          zfdef [def_app, app_mem]
        exact h1.of_iff fun ρ hρ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
          exists_congr fun j ↦ and_congr_right fun _ ↦
          exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun hall ↦ ZFSet.ext fun v ↦ by
              by_cases hv : v ∈ V
              · exact (hall v hv).trans
                  (ZFSet.mem_sep (p := fun t ↦ apply (apply t i) j = b)).symm
              · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (hv (TransitiveModel.trans
                    (cylSet_mem_V hYV hnm (TransitiveModel.trans hnm hi)
                      (TransitiveModel.trans hωV ‹j ∈ ZFSet.omega.{u}›)
                      (TransitiveModel.trans hωV ‹b ∈ ZFSet.omega.{u}›)) h1)).elim⟩,
            fun he v _ ↦ by rw [he]; unfold cylSet; exact ZFSet.mem_sep⟩
      have hneg_eq : Definable2 V fun A R ↦ A = tuples V Y (zfNat n) \ R :=
        (by zfdef : Definable2 V fun A R ↦ ∀ v ∈ V, v ∈ A ↔
            v ∈ tuples V Y (zfNat n) ∧ v ∉ R).of_iff fun ρ hρ ↦
          ⟨fun hall ↦ ZFSet.ext fun v ↦ by
              by_cases hv : v ∈ V
              · exact (hall v hv).trans ZFSet.mem_sdiff.symm
              · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (hv (TransitiveModel.trans (sdiff_mem hTV (hρ 1)) h1)).elim⟩,
            fun he v _ ↦ by rw [he, ZFSet.mem_sdiff]⟩
      have hu_eq : Definable2 V fun A s ↦
          A = ZFSet.sep (fun v ↦ ∃ m ∈ ZFSet.omega.{u},
            v ∈ apply (apply h (apply r₀ (snocSeq s m))) (snocSeq s m))
            (tuples V Y (zfNat n)) :=
        (by zfdef [CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem] :
          Definable2 V fun A s ↦ ∀ v ∈ V, v ∈ A ↔
            v ∈ tuples V Y (zfNat n) ∧ ∃ m ∈ ZFSet.omega.{u},
              v ∈ apply (apply h (apply r₀ (snocSeq s m))) (snocSeq s m)).of_iff fun ρ hρ ↦
          ⟨fun hall ↦ ZFSet.ext fun v ↦ by
              by_cases hv : v ∈ V
              · exact (hall v hv).trans
                  (ZFSet.mem_sep (p := fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                    v ∈ apply (apply h (apply r₀ (snocSeq (ρ 1) m))) (snocSeq (ρ 1) m))).symm
              · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (hv (TransitiveModel.trans hTV (ZFSet.sep_subset h1))).elim⟩,
            fun he v _ ↦ by rw [he, ZFSet.mem_sep]⟩
      exact (mem_powersetIn (prod_mem hdom_V (powersetIn_mem hTV))).mpr
        ⟨pairSep_mem (by zfdef [hdom_eq, hcyl_s, hneg_eq, hu_eq,
          CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem])
          hdom_V (powersetIn_mem hTV), Filling.pairSep_subset⟩
    have hstep_def : Definable3 V fun _ h y ↦ y = stepE (dom h) h := by
      have _ := hCV; have _ := hdom_V; have _ := hTV; have _ := hr₀V
      have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 1)
      have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) hωV (zfNat_mem_omega 2)
      have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
        fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
      have hdom_eq : Definable2 V fun β h' ↦ β = dom h' :=
        (by zfdef : Definable2 V fun β h' ↦ ∀ x ∈ V, x ∈ β ↔
            ∃ y ∈ V, ZFSet.pair x y ∈ h').of_iff fun ρ hρ ↦
          ⟨fun hall ↦ ZFSet.ext fun x ↦ by
              by_cases hx : x ∈ V
              · exact (hall x hx).trans (mem_dom.trans ⟨fun ⟨y, hy⟩ ↦
                  ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
                  fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩).symm
              · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
                  fun h1 ↦ (hx (TransitiveModel.trans (dom_mem (hρ 1)) h1)).elim⟩,
            fun he x _ ↦ by rw [he, mem_dom]; exact ⟨fun ⟨y, hy⟩ ↦
              ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨x, hy⟩), hy⟩,
              fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩⟩
      obtain ⟨z0, hz0_eq, hz0⟩ : ∃ z, z = zfNat.{u} 0 ∧ z ∈ V :=
        ⟨_, rfl, TransitiveModel.trans hωV (zfNat_mem_omega 0)⟩
      obtain ⟨z1, hz1_eq, hz1⟩ : ∃ z, z = zfNat.{u} 1 ∧ z ∈ V :=
        ⟨_, rfl, TransitiveModel.trans hωV (zfNat_mem_omega 1)⟩
      obtain ⟨z2, hz2_eq, hz2⟩ : ∃ z, z = zfNat.{u} 2 ∧ z ∈ V :=
        ⟨_, rfl, TransitiveModel.trans hωV (zfNat_mem_omega 2)⟩
      obtain ⟨zn, hzn_eq, hzn⟩ : ∃ z, z = zfNat.{u} n ∧ z ∈ V := ⟨_, rfl, hnm⟩
      have h1 : Definable3 V fun _ h y ↦ ∀ z ∈ V, z ∈ y ↔
          ∃ s ∈ D, ∃ A ∈ powersetIn V (tuples V Y zn),
            z = ZFSet.pair s A ∧ apply r₀ s = dom h ∧
            ((∃ i ∈ zn, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair s (ZFSet.pair z2 (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                ∀ v ∈ V, v ∈ A ↔ v ∈ tuples V Y zn ∧ apply (apply v i) j = b) ∨
             (ZFSet.pair s z0 ∈ C ∧
                ∀ v ∈ V, v ∈ A ↔ v ∈ tuples V Y zn ∧
                  v ∉ apply (apply h (apply r₀ (snocSeq s z0))) (snocSeq s z0)) ∨
             (ZFSet.pair s z1 ∈ C ∧
                ∀ v ∈ V, v ∈ A ↔ v ∈ tuples V Y zn ∧
                  ∃ m ∈ ZFSet.omega.{u},
                    v ∈ apply (apply h (apply r₀ (snocSeq s m))) (snocSeq s m))) := by
        have hTV' : tuples V Y zn ∈ V := hzn_eq ▸ hTV
        have hpTV' : powersetIn V (tuples V Y zn) ∈ V := powersetIn_mem hTV'
        unfold Definable3
        refine DefinablePred.all' (DefinablePred.iff
          (DefinablePred.mem' (.var 0) (.var 3))
          (DefinablePred.bex' (DefTerm.const hdom_V)
            (DefinablePred.bex' (DefTerm.const hpTV')
              (DefinablePred.and
                (DefinablePred.eq' (.var 2) (DefTerm.pair (.var 1) (.var 0)))
                (DefinablePred.and
                  (DefinablePred.eq'
                    (defTerm_app (DefTerm.const hr₀V) (.var 1)) (DefTerm.dom (.var 4)))
                  (DefinablePred.or
                    (DefinablePred.bex' (DefTerm.const hzn)
                      (DefinablePred.bex' (DefTerm.const hωV)
                        (DefinablePred.bex' (DefTerm.const hωV)
                          (DefinablePred.and
                            (DefinablePred.mem'
                              (DefTerm.pair (.var 4)
                                (DefTerm.pair (DefTerm.const hz2)
                                  (DefTerm.pair (.var 2) (DefTerm.pair (.var 1) (.var 0)))))
                              (DefTerm.const hCV))
                            (DefinablePred.all' (DefinablePred.iff
                              (DefinablePred.mem' (.var 0) (.var 4))
                              (DefinablePred.and
                                (DefinablePred.mem' (.var 0) (DefTerm.const hTV'))
                                (DefinablePred.eq'
                                  (defTerm_app
                                    (defTerm_app (.var 0) (.var 3)) (.var 2))
                                  (.var 1)))))))))
                    (DefinablePred.or
                      (DefinablePred.and
                        (DefinablePred.mem'
                          (DefTerm.pair (.var 1) (DefTerm.const hz0)) (DefTerm.const hCV))
                        (DefinablePred.all' (DefinablePred.iff
                          (DefinablePred.mem' (.var 0) (.var 1))
                          (DefinablePred.and
                            (DefinablePred.mem' (.var 0) (DefTerm.const hTV'))
                            (DefinablePred.not (DefinablePred.mem' (.var 0)
                              (defTerm_app
                                (defTerm_app (.var 5)
                                  (defTerm_app (DefTerm.const hr₀V)
                                    (defTerm_snoc (.var 2) (DefTerm.const hz0))))
                                (defTerm_snoc (.var 2) (DefTerm.const hz0)))))))))
                      (DefinablePred.and
                        (DefinablePred.mem'
                          (DefTerm.pair (.var 1) (DefTerm.const hz1)) (DefTerm.const hCV))
                        (DefinablePred.all' (DefinablePred.iff
                          (DefinablePred.mem' (.var 0) (.var 1))
                          (DefinablePred.and
                            (DefinablePred.mem' (.var 0) (DefTerm.const hTV'))
                            (DefinablePred.bex' (DefTerm.const hωV)
                              (DefinablePred.mem' (.var 1)
                                (defTerm_app
                                  (defTerm_app (.var 6)
                                    (defTerm_app (DefTerm.const hr₀V)
                                      (defTerm_snoc (.var 3) (.var 0))))
                                  (defTerm_snoc (.var 3) (.var 0))))))))))))))))
      subst hz0_eq hz1_eq hz2_eq hzn_eq
      exact h1.of_iff fun ρ hρ ↦
        ⟨fun hall ↦ ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ V
            · refine (hall z hz).trans ?_
              simp only [stepE, ZFSet.mem_pairSep]
              refine exists_congr fun s ↦ and_congr_right fun _ ↦
                exists_congr fun A ↦ and_congr_right fun hAp ↦
                and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
              have hAm := ((mem_powersetIn hTV).mp hAp).1
              exact or_congr
                (exists_congr fun i ↦ and_congr_right fun hi ↦
                  exists_congr fun j ↦ and_congr_right fun _ ↦
                  exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                    ⟨fun h ↦ ZFSet.ext fun v ↦ by
                        by_cases hv : v ∈ V
                        · exact (h v hv).trans
                            (ZFSet.mem_sep (p := fun t ↦ apply (apply t i) j = b)).symm
                        · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                            fun h1 ↦ (hv (TransitiveModel.trans hTV (ZFSet.sep_subset h1))).elim⟩,
                      fun h v _ ↦ by rw [h]; exact ZFSet.mem_sep⟩)
                (or_congr
                  (and_congr_right fun _ ↦
                    ⟨fun h ↦ ZFSet.ext fun v ↦ by
                        by_cases hv : v ∈ V
                        · exact (h v hv).trans ZFSet.mem_sdiff.symm
                        · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                            fun h1 ↦ (hv (TransitiveModel.trans hTV
                              (ZFSet.mem_sdiff.mp h1).1)).elim⟩,
                      fun h v _ ↦ by rw [h, ZFSet.mem_sdiff]⟩)
                  (and_congr_right fun _ ↦
                    ⟨fun h ↦ ZFSet.ext fun v ↦ by
                        by_cases hv : v ∈ V
                        · exact (h v hv).trans
                            (ZFSet.mem_sep (p := fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                              v ∈ apply (apply (ρ 1) (apply r₀ (snocSeq s m)))
                                (snocSeq s m))).symm
                        · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                            fun h1 ↦ (hv (TransitiveModel.trans hTV (ZFSet.sep_subset h1))).elim⟩,
                      fun h v _ ↦ by rw [h]; exact ZFSet.mem_sep⟩))
            · have hsm := ((mem_powersetIn (prod_mem hdom_V (powersetIn_mem hTV))).mp
                (hstep_mem (ρ 1) (hρ 1))).1
              exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 2) h1)).elim,
                fun h1 ↦ (hz (TransitiveModel.trans hsm h1)).elim⟩,
          fun he z _ ↦ by
            rw [he]; simp only [stepE, ZFSet.mem_pairSep]
            refine exists_congr fun s ↦ and_congr_right fun _ ↦
              exists_congr fun A ↦ and_congr_right fun hAp ↦
              and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
            have hAm := ((mem_powersetIn hTV).mp hAp).1
            exact or_congr
              (exists_congr fun i ↦ and_congr_right fun _ ↦
                exists_congr fun j ↦ and_congr_right fun _ ↦
                exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  ⟨fun h v _ ↦ by rw [h]; unfold cylSet; exact ZFSet.mem_sep,
                   fun h ↦ ZFSet.ext fun v ↦ by
                     by_cases hv : v ∈ V
                     · exact (h v hv).trans
                         (ZFSet.mem_sep (p := fun t ↦ apply (apply t i) j = b)).symm
                     · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                         fun h1 ↦ (hv (TransitiveModel.trans hTV (ZFSet.sep_subset h1))).elim⟩⟩)
              (or_congr
                (and_congr_right fun _ ↦
                  ⟨fun h v _ ↦ by rw [h, ZFSet.mem_sdiff],
                   fun h ↦ ZFSet.ext fun v ↦ by
                     by_cases hv : v ∈ V
                     · exact (h v hv).trans ZFSet.mem_sdiff.symm
                     · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                         fun h1 ↦ (hv (TransitiveModel.trans hTV
                           (ZFSet.mem_sdiff.mp h1).1)).elim⟩⟩)
                (and_congr_right fun _ ↦
                  ⟨fun h v _ ↦ by rw [h, ZFSet.mem_sep],
                   fun h ↦ ZFSet.ext fun v ↦ by
                     by_cases hv : v ∈ V
                     · exact (h v hv).trans
                         (ZFSet.mem_sep (p := fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                           v ∈ apply (apply (ρ 1) (apply r₀ (snocSeq s m)))
                             (snocSeq s m))).symm
                     · exact ⟨fun h1 ↦ (hv (TransitiveModel.trans hAm h1)).elim,
                         fun h1 ↦ (hv (TransitiveModel.trans hTV (ZFSet.sep_subset h1))).elim⟩⟩))⟩
    have h0_amb : (∅ : ZFSet.{u}) ∈ amb :=
      (mem_powersetIn (prod_mem hdom_V (powersetIn_mem hTV))).mpr
        ⟨empty_mem V, ZFSet.empty_subset _⟩
    obtain ⟨tbl, htblV, htblF, htbl_raw⟩ :=
      exists_recursion_of_definable hα₀V hα₀_ord hambV h0_amb hstep_def
    have htbl_eq : ∀ β ∈ α₀, apply tbl β = stepE (dom (restrict tbl β)) (restrict tbl β) :=
      fun β hβ ↦ htbl_raw β hβ ⟨stepE (dom (restrict tbl β)) (restrict tbl β),
        hstep_mem _ (restrict_mem htblV (TransitiveModel.trans hα₀V hβ)), rfl⟩
    let E₀ := ZFSet.sUnion (ran tbl)
    have hE₀V : E₀ ∈ V := sUnion_mem (ran_mem htblV)
    have hE₀_mem_iff : ∀ {s A}, ZFSet.pair s A ∈ E₀ ↔
        ∃ β ∈ α₀, ZFSet.pair s A ∈ apply tbl β := fun {s A} ↦ by
      rw [ZFSet.mem_sUnion]; constructor
      · rintro ⟨y, hy, hp⟩
        obtain ⟨β, hβ⟩ := mem_ran.mp hy
        exact ⟨β, (ZFSet.pair_mem_prod.mp (htblF.1 hβ)).1,
          (apply_eq_of_mem (isFunction_of_isFunc htblF) hβ).symm ▸ hp⟩
      · rintro ⟨β, hβ, hp⟩
        exact ⟨apply tbl β, mem_ran.mpr ⟨β, graph htblF hβ⟩, hp⟩
    have hE₀_uniq : ∀ {s A β}, β ∈ α₀ → ZFSet.pair s A ∈ apply tbl β → apply r₀ s = β := by
      intro s A β hβ hp
      rw [htbl_eq β hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive β hβ)] at hp
      exact (Filling.pair_mem_pairSep.mp hp).2.2.1
    have hE₀_fn : IsFunction E₀ := by
      refine ⟨fun z hz ↦ by
          obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
          obtain ⟨β, hβ⟩ := mem_ran.mp hy
          have hy_sub := ((mem_powersetIn (prod_mem hdom_V (powersetIn_mem hTV))).mp
            (ZFSet.pair_mem_prod.mp (htblF.1 hβ)).2).2
          obtain ⟨s, _, A, _, rfl⟩ := ZFSet.mem_prod.mp (hy_sub hzy)
          exact ⟨s, A, rfl⟩,
        fun s A₁ A₂ h1 h2 ↦ by
          obtain ⟨β₁, hβ₁, hp₁⟩ := hE₀_mem_iff.mp h1
          obtain ⟨β₂, hβ₂, hp₂⟩ := hE₀_mem_iff.mp h2
          have hb : β₁ = β₂ := (hE₀_uniq hβ₁ hp₁).symm.trans (hE₀_uniq hβ₂ hp₂)
          subst hb
          rw [htbl_eq β₁ hβ₁,
            dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive β₁ hβ₁)] at hp₁ hp₂
          have hc1 := (Filling.pair_mem_pairSep.mp hp₁).2.2.2
          have hc2 := (Filling.pair_mem_pairSep.mp hp₂).2.2.2
          rcases hc1 with ⟨i₁, _, j₁, _, b₁, _, hC₁, rfl⟩ | ⟨hC₁, rfl⟩ | ⟨hC₁, rfl⟩ <;>
          rcases hc2 with ⟨i₂, _, j₂, _, b₂, _, hC₂, rfl⟩ | ⟨hC₂, rfl⟩ | ⟨hC₂, rfl⟩
          · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
            obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'; rfl
          · have := hdet s _ _ hC₂ hC₁
            have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
              this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            simp [zfNat] at hm
          · have := hdet s _ _ hC₂ hC₁
            have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
              this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
            exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
          · have := hdet s _ _ hC₁ hC₂
            have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
              this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            simp [zfNat] at hm
          · rfl
          · have := zfNat_injective (hdet s _ _ hC₁ hC₂); omega
          · have := hdet s _ _ hC₁ hC₂
            have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
              this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
            have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
            exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
          · have := zfNat_injective (hdet s _ _ hC₁ hC₂); omega
          · rfl⟩
    have hE₀_app : ∀ {s β}, s ∈ D → β ∈ α₀ → apply r₀ s = β →
        apply E₀ s = apply (apply tbl β) s := by
      intro s β hs hβ hsr
      have hval_ex : ∃ A ∈ powersetIn V (tuples V Y (zfNat n)),
          apply r₀ s = β ∧
          ((∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              A = cylSet V Y (zfNat n) i j b) ∨
           (ZFSet.pair s (zfNat 0) ∈ C ∧
              A = tuples V Y (zfNat n) \
                apply (apply (restrict tbl β) (apply r₀ (snocSeq s (zfNat 0))))
                  (snocSeq s (zfNat 0))) ∨
           (ZFSet.pair s (zfNat 1) ∈ C ∧
              A = ZFSet.sep (fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                v ∈ apply (apply (restrict tbl β) (apply r₀ (snocSeq s m))) (snocSeq s m))
                (tuples V Y (zfNat n)))) := by
        rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩
        · exact ⟨_, (mem_powersetIn hTV).mpr
            ⟨cylSet_mem_V hYV hnm (TransitiveModel.trans hnm hi)
              (TransitiveModel.trans hωV hj) (TransitiveModel.trans hωV hb),
              ZFSet.sep_subset⟩, hsr, .inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩⟩
        · refine ⟨_, (mem_powersetIn hTV).mpr
              ⟨sdiff_mem hTV ?_, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
            hsr, .inr (.inl ⟨hC, rfl⟩)⟩
          have h1 := apply_mem (restrict_mem htblV (TransitiveModel.trans hα₀V hβ))
            (apply_mem hr₀V (CaptureBorelStep.snocSeq_mem (TransitiveModel.trans hdom_V hs)
              (TransitiveModel.trans hωV (zfNat_mem_omega 0))))
          exact apply_mem h1 (CaptureBorelStep.snocSeq_mem (TransitiveModel.trans hdom_V hs)
            (TransitiveModel.trans hωV (zfNat_mem_omega 0)))
        · refine ⟨_, (mem_powersetIn hTV).mpr ⟨?_, ZFSet.sep_subset⟩, hsr, .inr (.inr ⟨hC, rfl⟩)⟩
          have _ := hTV; have _ := hr₀V; have _ := hωV
          have _ := restrict_mem htblV (TransitiveModel.trans hα₀V hβ)
          have hsn : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
            fun _ ha _ hb ↦ CaptureBorelStep.snocSeq_mem ha hb
          have hd_u : Definable1 V fun v ↦ ∃ m ∈ ZFSet.omega.{u},
              v ∈ apply (apply (restrict tbl β) (apply r₀ (snocSeq s m))) (snocSeq s m) := by
            have hsV : s ∈ V := TransitiveModel.trans hdom_V hs
            zfdef [CaptureBorelStep.def_snocSeq, hsn, def_app, app_mem]
          exact sep_mem_of_definable hd_u hTV
      obtain ⟨A, hAp, hspec⟩ := hval_ex
      have hp : ZFSet.pair s A ∈ apply tbl β := by
        rw [htbl_eq β hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive β hβ)]
        exact Filling.pair_mem_pairSep.mpr ⟨hs, hAp, hspec⟩
      have h1 : apply E₀ s = A := apply_eq_of_mem hE₀_fn (hE₀_mem_iff.mpr ⟨β, hβ, hp⟩)
      have h2 : apply (apply tbl β) s = A := apply_eq_of_mem
        ⟨fun z hz ↦ by
            rw [htbl_eq β hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive β hβ)] at hz
            obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
            exact ⟨a, b, rfl⟩,
          fun a b₁ b₂ h1 h2 ↦ hE₀_fn.2 a b₁ b₂
            (hE₀_mem_iff.mpr ⟨β, hβ, h1⟩) (hE₀_mem_iff.mpr ⟨β, hβ, h2⟩)⟩ hp
      exact h1.trans h2.symm
    have hdom_E₀ : dom E₀ = D := ZFSet.ext fun s ↦ by
      constructor
      · intro hs; obtain ⟨A, hA⟩ := mem_dom.mp hs
        obtain ⟨β, hβ, hp⟩ := hE₀_mem_iff.mp hA
        rw [htbl_eq β hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive β hβ)] at hp
        exact (Filling.pair_mem_pairSep.mp hp).1
      · intro hs
        have hβ := apply_mem_codomain hr₀_f hs
        have : ∃ A ∈ powersetIn V (tuples V Y (zfNat n)),
            apply r₀ s = apply r₀ s ∧
            ((∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
                A = cylSet V Y (zfNat n) i j b) ∨
             (ZFSet.pair s (zfNat 0) ∈ C ∧
                A = tuples V Y (zfNat n) \
                  apply (apply (restrict tbl (apply r₀ s)) (apply r₀ (snocSeq s (zfNat 0))))
                    (snocSeq s (zfNat 0))) ∨
             (ZFSet.pair s (zfNat 1) ∈ C ∧
                A = ZFSet.sep (fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                  v ∈ apply (apply (restrict tbl (apply r₀ s)) (apply r₀ (snocSeq s m)))
                    (snocSeq s m))
                  (tuples V Y (zfNat n)))) := by
          rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hC, _⟩ | ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩
          · exact ⟨_, (mem_powersetIn hTV).mpr
              ⟨cylSet_mem_V hYV hnm (TransitiveModel.trans hnm hi)
                (TransitiveModel.trans hωV hj) (TransitiveModel.trans hωV hb),
                ZFSet.sep_subset⟩, rfl, .inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩⟩
          · refine ⟨_, (mem_powersetIn hTV).mpr
                ⟨sdiff_mem hTV ?_, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
              rfl, .inr (.inl ⟨hC, rfl⟩)⟩
            have h1 := apply_mem (restrict_mem htblV (TransitiveModel.trans hα₀V hβ))
              (apply_mem hr₀V (CaptureBorelStep.snocSeq_mem (TransitiveModel.trans hdom_V hs)
                (TransitiveModel.trans hωV (zfNat_mem_omega 0))))
            exact apply_mem h1 (CaptureBorelStep.snocSeq_mem (TransitiveModel.trans hdom_V hs)
              (TransitiveModel.trans hωV (zfNat_mem_omega 0)))
          · refine ⟨_, (mem_powersetIn hTV).mpr ⟨?_, ZFSet.sep_subset⟩, rfl, .inr (.inr ⟨hC, rfl⟩)⟩
            have _ := hTV; have _ := hr₀V; have _ := hωV
            have _ := restrict_mem htblV (TransitiveModel.trans hα₀V hβ)
            have hsV : s ∈ V := TransitiveModel.trans hdom_V hs
            have hrV : restrict tbl (apply r₀ s) ∈ V :=
              restrict_mem htblV (TransitiveModel.trans hα₀V hβ)
            exact sep_mem_of_definable (by
              have hd_u : Definable1 V fun v ↦ ∃ m ∈ ZFSet.omega.{u},
                  v ∈ apply (apply (restrict tbl (apply r₀ s)) (apply r₀ (snocSeq s m)))
                    (snocSeq s m) :=
                DefinablePred.bex' (DefTerm.const hωV)
                  (DefinablePred.mem' (.var 1)
                    (defTerm_app
                      (defTerm_app (DefTerm.const hrV)
                        (defTerm_app (DefTerm.const hr₀V)
                          (defTerm_snoc (DefTerm.const hsV) (.var 0))))
                      (defTerm_snoc (DefTerm.const hsV) (.var 0))))
              exact hd_u) hTV
        obtain ⟨A, hAp, hspec⟩ := this
        refine mem_dom.mpr ⟨A, hE₀_mem_iff.mpr ⟨apply r₀ s, hβ, ?_⟩⟩
        rw [htbl_eq _ hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive _ hβ)]
        exact Filling.pair_mem_pairSep.mpr ⟨hs, hAp, hspec⟩
    refine ⟨E₀, hE₀V, ⟨hα₀_ord, hE₀_fn, isFunction_of_isFunc hr₀_f,
      (dom_eq_of_isFunc hr₀_f).trans hdom_E₀.symm,
      fun s hs ↦ apply_mem_codomain hr₀_f (show s ∈ D from hdom_E₀ ▸ hs),
      fun s hs ↦ ?_⟩, hdom_E₀⟩
    have hsD : s ∈ D := hdom_E₀ ▸ hs
    have hβ := apply_mem_codomain hr₀_f hsD
    have hmem_s : ZFSet.pair s (apply E₀ s) ∈ apply tbl (apply r₀ s) := by
      have hp := pair_apply_mem hE₀_fn hs
      obtain ⟨β', hβ', hp'⟩ := hE₀_mem_iff.mp hp
      have := hE₀_uniq hβ' hp'; subst this; exact hp'
    rw [htbl_eq _ hβ, dom_restrict_eq_of_isFunc htblF (hα₀_ord.isTransitive _ hβ)] at hmem_s
    rcases (Filling.pair_mem_pairSep.mp hmem_s).2.2.2 with
        ⟨i, hi, j, hj, b, hb, hC, hBeq⟩ | ⟨hC, hBeq⟩ | ⟨hC, hBeq⟩
    · exact .inl ⟨i, hi, j, hj, b, hb, hC, hBeq⟩
    · have hch : snocSeq s (zfNat 0) ∈ D := by
        rcases hce.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨_, hsn, _, _⟩ | ⟨hC', _, _⟩
        · have := hdet s _ _ hC hC'
          have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          simp [zfNat] at hm
        · exact hsn
        · have := zfNat_injective (hdet s _ _ hC hC'); omega
      have hlt : apply r₀ (snocSeq s (zfNat 0)) ∈ apply r₀ s :=
        hr₀_lt s hsD _ hch (.inl ⟨hC, rfl⟩)
      refine .inr (.inl ⟨hC, hdom_E₀.symm ▸ hch, hlt, ?_⟩)
      rw [hBeq, apply_restrict_eq (isFunction_of_isFunc htblF)
          ((dom_eq_of_isFunc htblF).symm ▸ hα₀_ord.isTransitive _ hβ hlt) hlt,
        ← hE₀_app hch (hα₀_ord.isTransitive _ hβ hlt) rfl]; rfl
    · have hch : ∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ D := fun m hm ↦ by
        rcases hce.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨hC', _, _, _⟩ | ⟨_, hsn, _⟩
        · have := hdet s _ _ hC hC'
          have hm' : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
            this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
          have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm'
          exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
        · have := zfNat_injective (hdet s _ _ hC' hC); omega
        · exact (hsn m hm).1
      have hlt : ∀ m ∈ ZFSet.omega.{u}, apply r₀ (snocSeq s m) ∈ apply r₀ s := fun m hm ↦
        hr₀_lt s hsD _ (hch m hm) (.inr ⟨hC, m, hm, rfl⟩)
      refine .inr (.inr ⟨hC, fun m hm ↦ ⟨hdom_E₀.symm ▸ hch m hm, hlt m hm⟩, ?_⟩)
      rw [hBeq]; ext v; simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
      rw [apply_restrict_eq (isFunction_of_isFunc htblF)
          ((dom_eq_of_isFunc htblF).symm ▸ hα₀_ord.isTransitive _ hβ (hlt m hm)) (hlt m hm),
        ← hE₀_app (hch m hm) (hα₀_ord.isTransitive _ hβ (hlt m hm)) rfl]
  obtain ⟨Ec, hEcV, hce_c, hdom_c⟩ := hbuild_for hcrV
  obtain ⟨Ex, hExV, hce_x, hdom_x⟩ := hbuild_for hXV
  have hEx_eq : ∀ β ∈ α₀, ∀ s ∈ D, apply r₀ s = β → apply Ex s = apply E s := by
    have htup_eq : tuples V X (zfNat n) = tuples W X (zfNat n) := by
      ext t; rw [mem_tuples hXV hnw, mem_tuples (hfix.sub hXV) hnw]
    intro β
    induction β using ZFSet.mem_wf.induction with
    | h β ih =>
      intro _ s hs hsr
      rcases hce_x.node s (hdom_x.symm ▸ hs) with
          ⟨i₁, hi₁, j₁, hj₁, b₁, hb₁, hC₁, hA₁⟩ |
          ⟨hC₁, hsn₁, hlt₁, hA₁⟩ | ⟨hC₁, hch₁, hA₁⟩ <;>
      rcases hce.node s hs with
          ⟨i₂, hi₂, j₂, hj₂, b₂, hb₂, hC₂, hA₂⟩ |
          ⟨hC₂, hsn₂, _, hA₂⟩ | ⟨hC₂, hch₂, hA₂⟩
      · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
        obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rw [hA₁, hA₂, cylSet, cylSet, htup_eq]
      · have := hdet s _ _ hC₂ hC₁
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · have := hdet s _ _ hC₂ hC₁
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
      · have := hdet s _ _ hC₁ hC₂
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        simp [zfNat] at hm
      · rw [hA₁, hA₂, htup_eq, ih _ (hsr ▸ hlt₁) (hα₀_ord.isTransitive β (hsr ▸ apply_mem_codomain
          hr₀_f hs) (hsr ▸ hlt₁)) _ hsn₂ rfl]
      · have := zfNat_injective (hdet s _ _ hC₁ hC₂); omega
      · have := hdet s _ _ hC₁ hC₂
        have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
          this ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
        have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
        exact (ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)).elim
      · have := zfNat_injective (hdet s _ _ hC₂ hC₁); omega
      · rw [hA₁, hA₂]; ext v; rw [ZFSet.mem_sep, ZFSet.mem_sep, htup_eq]
        refine and_congr_right fun _ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦ ?_
        rw [ih _ (hsr ▸ (hch₁ m hm).2)
          (hα₀_ord.isTransitive β (hsr ▸ apply_mem_codomain hr₀_f hs) (hsr ▸ (hch₁ m hm).2))
          _ (hch₂ m hm).1 rfl]
  have hB_eq' : apply Ex ∅ = B := by
    rw [hEx_eq (apply r₀ ∅) (apply_mem_codomain hr₀_f hd0) ∅ hd0 rfl, hBeq]
  have _ := hXsub
  exact ⟨⟨apply Ec ∅, apply_mem hEcV (empty_mem V),
      hCsub, hdet, Ec, hEcV, α₀, hα₀V, r₀, hr₀V, hce_c, hdom_c.symm ▸ hd0, rfl⟩,
    ⟨hCsub, hdet, Ex, hExV, α₀, hα₀V, r₀, hr₀V, hce_x, hdom_x.symm ▸ hd0, hB_eq'⟩⟩

/-- `codeBase (zfNat n)` is countable in any transitive model `V`. -/
private theorem codeBase_countable {V : Set ZFSet.{u}} [TransitiveModel V] (n : ℕ) :
    IsCountableIn V (codeBase.{u} (zfNat n)) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans hω (zfNat_mem_omega n)
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hpm := prod_mem hω (prod_mem hnm (prod_mem hω hω))
  have hsep_m : ZFSet.sep (fun z ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈ V := by
    have hd : Definable1 V fun z ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u},
        ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
      zfdef
    exact sep_mem_of_definable hd hpm
  have hlbl_m : codeLabel.{u} (zfNat n) ∈ V :=
    union_mem (insert_mem h0m (singleton_mem h1m)) hsep_m
  have hlbl_c : IsCountableIn V (codeLabel.{u} (zfNat n)) := by
    have h01 : IsCountableIn V (insert (zfNat.{u} 0) {zfNat.{u} 1}) :=
      isCountableIn_of_subset (insert_mem h0m (singleton_mem h1m)) hω
        (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ zfNat_mem_omega 0)
          (fun h ↦ (ZFSet.mem_singleton.mp h) ▸ zfNat_mem_omega 1)) isCountableIn_omega
    have hω_sub := hasInjectionIn_of_subset hω (fun _ h ↦ h)
    have h2 : HasInjectionIn V (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ZFSet.omega.{u} :=
      CapturePatterns.size_product 0 hω (prod_mem hnm (prod_mem hω hω)) hω_sub
        (CapturePatterns.size_product 0 hnm (prod_mem hω hω)
          (hasInjectionIn_of_subset hnm fun x hx ↦ by
            obtain ⟨j, rfl⟩ := index_cases hx; exact zfNat_mem_omega j.val)
          (CapturePatterns.size_product 0 hω hω hω_sub hω_sub))
    exact isCountableIn_union (insert_mem h0m (singleton_mem h1m)) hsep_m h01
      (isCountableIn_of_hasInjectionIn hsep_m hω
        (hasInjectionIn_trans hsep_m hpm hω
          (hasInjectionIn_of_subset hsep_m ZFSet.sep_subset) h2)
        isCountableIn_omega)
  exact CapturePatterns.size_product 0 (finSeqs_mem_of_mem hω) hlbl_m
    isCountableIn_finSeqs_omega hlbl_c

/-- Helper: `HasCCC` transport across `extraZeroLift`. -/
private theorem lift_hasProjection_cast {M : CTM.{u}} {N : CTM.{u}}
    (hMN : M.carrier ⊆ N.carrier) {P Q : ForcingPoset M.carrier} {g : ZFSet.{u}}
    (hπ : HasProjection P Q g) :
    HasProjection (P.lift hMN) (Q.lift hMN) g :=
  ⟨hMN hπ.mem, hπ.func, hπ.map_one, hπ.mono, hπ.onto, hπ.lift⟩

/-- Helper: generic filter for `P.lift` over `s.middle` is generic for `P` over `s.ground`. -/
theorem generic_down_ground {P : ForcingPoset s.ground.carrier}
    {G : Set ZFSet.{u}} (hG : IsGeneric (P.lift s.ground_sub) G) :
    IsGeneric P G :=
  ⟨⟨hG.subset, hG.one_mem, hG.upward, hG.directed⟩,
    fun D hDm hDd ↦ hG.meets_dense D (s.ground_sub hDm) hDd⟩

set_option linter.longDeclaration false in
/-- Lift `ReadTableTower.zero' c` from `s.ground` to `s.middle`, obtaining a
`ReadTableTower s.middle c.X` with `order n = extraZeroLift s c n`! -/
def baseTowerLift (s : WideSource.{u}) (c : Construction s.ground.carrier) :
    ReadTableTower s.middle c.X :=
  let T₀ := ReadTableTower.zero' c
  have hsub := s.ground_sub
  have hfix : FixedCounts s.ground.carrier s.middle.carrier :=
    fixed_closed (chain_prep aleph2In_mem) s.generic
  have hfix_n : ∀ (n : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (extraZeroLift s c n) G),
      FixedCounts (s.ground.extend (extraZero c n) (generic_down_ground hG)).carrier
        (s.middle.extend (extraZeroLift s c n) hG).carrier := by
    intro n G hG
    obtain ⟨hP_gen, hcomm⟩ :=
      prod_generic_comm s.ground (prep aleph2In_mem true) (extraZero c n)
        s.generic (extraZeroLift s c n) rfl rfl rfl hG
    have hnn := closed_after (chain_prep aleph2In_mem) (extraZero_ccc c n) hP_gen
    obtain ⟨hQ_gen, heq⟩ :=
      hcomm ((prep aleph2In_mem true).lift (subset_genericExtension _ hP_gen.one_mem)) rfl rfl rfl
    have hsub_n : (s.ground.extend (extraZero c n) hP_gen).carrier ⊆
        (s.middle.extend (extraZeroLift s c n) hG).carrier := by
      have h1 : (s.middle.extend (extraZeroLift s c n) hG).carrier =
          ((s.ground.extend (extraZero c n) hP_gen).extend
            ((prep aleph2In_mem true).lift (subset_genericExtension _ hP_gen.one_mem))
            hQ_gen).carrier := heq
      rw [h1]; exact subset_genericExtension _ hQ_gen.one_mem
    exact ⟨hsub_n, fun A hA X hX hXs hXc ↦
      hnn _ hQ_gen A hA X (heq.subset hX) hXs (by
        have hcast : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
            W₁ = W₂ → IsCountableIn W₁ X → IsCountableIn W₂ X := by
          intro _ _ _ _ h; subst h; exact id
        exact hcast heq hXc)⟩
  { order := fun n ↦ extraZeroLift s c n
    ccc := fun n ↦ extraZeroLift_ccc s c n
    forget := fun n k ↦ forgetZero c n k
    proj := fun n k ↦ extraZeroLift_hasProjection s c n k
    embed := T₀.embed
    embed_mem := T₀.embed_mem
    embed_mono := T₀.embed_mono
    embed_add := T₀.embed_add
    embed_def := fun n k ↦ by
      have hPm := (extraZeroLift s c n).P_mem
      have hPkm := (extraZeroLift s c (n + k)).P_mem
      have hnm : zfNat.{u} n ∈ s.middle.carrier :=
        TransitiveModel.trans omega_mem (zfNat_mem_omega n)
      have hnkm : zfNat.{u} (n + k) ∈ s.middle.carrier :=
        TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k))
      have hfm : forgetZero c n k ∈ s.middle.carrier := hsub (forgetZero_mem c n k)
      have hrm : rndBinSeqs.{u} ∈ s.middle.carrier :=
        hsub (TransitiveModel.trans c.forest.mem c.forest.full)
      have hspec : ∀ p ∈ (extraZero c n).P, ∀ q ∈ (extraZero c (n + k)).P,
          q = padRight n k p ↔
            apply (forgetZero c n k) q = p ∧
            ∀ i ∈ zfNat (n + k), zfNat n ⊆ i → apply q i = rndBinSeqs := by
        intro p hp q hq
        have hpf := c.forest.mem_power.mp hp
        have hqf := c.forest.mem_power.mp hq
        have hpr := padRight_func c (k := k) hpf
        constructor
        · rintro rfl
          refine ⟨?_, fun i hi hni ↦ ?_⟩
          · rw [apply_forgetZero c hq]
            refine func_ext (dropLast_func hpr) hpf fun i hi ↦ ?_
            obtain ⟨j, rfl⟩ := index_cases hi
            rw [apply_dropLast hpr hi]
            have h1 := tuple_apply
              (f := fun s : Fin (n + k) ↦
                if s.val < n then apply p (zfNat s.val) else rndBinSeqs)
              ⟨j.val, by omega⟩
            change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
              if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) =
              apply p (zfNat j.val)
            rw [h1]; simp [j.isLt]
          · obtain ⟨j, rfl⟩ := index_cases hi
            have hnj : ¬ j.val < n := fun hlt ↦
              ZFSet.mem_irrefl (zfNat j.val) (hni (index_mem (⟨j.val, hlt⟩ : Fin n)))
            have h1 := tuple_apply
              (f := fun s : Fin (n + k) ↦
                if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
            change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
              if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) = rndBinSeqs
            rw [h1]; simp [hnj]
        · rintro ⟨hfg, htail⟩
          rw [apply_forgetZero c hq] at hfg
          refine func_ext hqf hpr fun i hi ↦ ?_
          obtain ⟨j, rfl⟩ := index_cases hi
          have h1 := tuple_apply
            (f := fun s : Fin (n + k) ↦
              if s.val < n then apply p (zfNat s.val) else rndBinSeqs) j
          change apply q (zfNat j.val) =
            apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
              if s.val < n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val)
          rw [h1]
          by_cases hlt : j.val < n
          · simp only [hlt, ↓reduceIte]
            have hjm : zfNat j.val ∈ zfNat n := index_mem (⟨j.val, hlt⟩ : Fin n)
            have := congrArg (fun f ↦ apply f (zfNat j.val)) hfg
            rwa [apply_dropLast hqf hjm] at this
          · simp only [hlt, ↓reduceIte]
            refine htail _ hi fun x hx ↦ ?_
            obtain ⟨m, rfl⟩ := index_cases hx
            exact index_mem (⟨m.val, by omega⟩ : Fin j.val)
      obtain ⟨zn, hzn_eq, hzn⟩ : ∃ z, z = zfNat.{u} n ∧ z ∈ s.middle.carrier := ⟨_, rfl, hnm⟩
      obtain ⟨znk, hznk_eq, hznk⟩ :
          ∃ z, z = zfNat.{u} (n + k) ∧ z ∈ s.middle.carrier := ⟨_, rfl, hnkm⟩
      have h1 : Definable2 s.middle.carrier fun p q ↦ p ∈ (extraZero c n).P ∧
          q ∈ (extraZero c (n + k)).P ∧
          apply (forgetZero c n k) q = p ∧
          ∀ i ∈ znk, zn ⊆ i → apply q i = rndBinSeqs := by
        unfold Definable2
        exact DefinablePred.and (DefinablePred.mem' (.var 0) (DefTerm.const hPm))
          (DefinablePred.and (DefinablePred.mem' (.var 1) (DefTerm.const hPkm))
            (DefinablePred.and
              (DefinablePred.eq' (defTerm_app (DefTerm.const hfm) (.var 1)) (.var 0))
              (DefinablePred.ball' (DefTerm.const hznk)
                (DefinablePred.imp (DefinablePred.subset' (DefTerm.const hzn) (.var 0))
                  (DefinablePred.eq' (defTerm_app (.var 2) (.var 0)) (DefTerm.const hrm))))))
      subst hzn_eq hznk_eq
      exact h1.of_iff fun ρ _ ↦
        ⟨fun ⟨hp, hq, hfg, htail⟩ ↦ ⟨hp, (hspec _ hp _ hq).mpr ⟨hfg, htail⟩⟩,
         fun ⟨hp, hq⟩ ↦ by
           have hqP : ρ 1 ∈ (extraZero c (n + k)).P := hq ▸ padRight_mem c hp
           exact ⟨hp, hqP, (hspec _ hp _ hqP).mp hq⟩⟩
    forget_embed := fun n k p hp ↦ T₀.forget_embed n k p hp
    pull_cone := fun n k q p hq hp hle ↦ T₀.pull_cone n k q p hq hp hle
    quotient := fun n G hG k ↦ by
      have hG₀ := generic_down_ground hG
      obtain ⟨e, heM, hef, hcomp⟩ := T₀.quotient n G hG₀ k
      have hfix_g := hfix_n n G hG
      have hpos_eq : positives (s.middle.extend (extraZeroLift s c n) hG).carrier c.X (zfNat k) =
          positives (s.ground.extend (extraZero c n) hG₀).carrier c.X (zfNat k) := by
        ext A; rw [mem_positives, mem_positives,
          hfix_g.borel_eq (subset_genericExtension _ hG₀.one_mem c.mem_X) (zfNat_mem_omega k),
          hfix_g.positive_iff (subset_genericExtension _ hG₀.one_mem c.mem_X) (zfNat_mem_omega k)]
      refine ⟨e, hfix_g.sub heM, hpos_eq.symm ▸ hef, fun A hA B hB hc ↦ ?_⟩
      rw [hpos_eq] at hA hB
      exact (hfix_g.positive_iff (subset_genericExtension _ hG₀.one_mem c.mem_X)
        (zfNat_mem_omega k)).mpr (hcomp A hA B hB hc)
    X_mem := hsub c.mem_X
    X_sub_cantor := T₀.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hsub)
    z_name := T₀.z_name
    z_isName := fun n ↦ ⟨hsub (T₀.z_isName n).mem, (T₀.z_isName n).isName⟩
    z_mem_tuples := fun n G hG ↦
      cantor_tuples_sub (hfix_n n G hG).sub n (T₀.z_mem_tuples n G (generic_down_ground hG))
    z_dropLast := fun n k G hG ↦ T₀.z_dropLast n k G (generic_down_ground hG)
    code_nonpos_false := fun n k G₀ hG₀ C B hCm hCB hnp G₁ hG₁ hproj ↦ by
      have hfix_0 := hfix_n n G₀ hG₀
      have hfix_1 := hfix_n (n + k) G₁ hG₁
      have hCG₀ : C ∈ (s.ground.extend (extraZero c n) (generic_down_ground hG₀)).carrier :=
        hfix_0.old _ (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
          C hCm (fun _ h ↦ hCB.1 h)
          (isCountableIn_of_subset hCm
            (hfix_0.sub (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))))
            (fun _ h ↦ hCB.1 h) (hfix_0.up (codeBase_countable k)))
      have hG₀' := generic_down_ground hG₀
      have hG₁' := generic_down_ground hG₁
      have hB_borel := hCB.borel (hfix_0.sub (subset_genericExtension _ hG₀'.one_mem c.mem_X))
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
      have hB_ground : B ∈ borel (s.ground.extend (extraZero c n) hG₀').carrier c.X (zfNat k) :=
        (hfix_0.borel_eq (subset_genericExtension _ hG₀'.one_mem c.mem_X)
          (zfNat_mem_omega k)) ▸ hB_borel
      have hB_np := mt (hfix_0.positive_iff (subset_genericExtension _ hG₀'.one_mem c.mem_X)
        (zfNat_mem_omega k)).mpr hnp
      have hX0 := subset_genericExtension _ hG₀'.one_mem c.mem_X
      have hXs0 := T₀.X_sub_cantor.trans
        (cantorRealsIn_sub_of_subset (W := (s.ground.extend (extraZero c n) hG₀').carrier)
          (subset_genericExtension _ hG₀'.one_mem))
      obtain ⟨⟨A₀, hA₀m, hEv₀⟩, hEvX₀⟩ := hasEval_descend hfix_0 hX0 hXs0 hCG₀ hCB
      have hno := T₀.code_nonpos_false n k G₀ hG₀' C B hCG₀ hEvX₀ hB_np G₁ hG₁' hproj
      intro hev
      have h0n_sub : (s.ground.extend (extraZero c n) hG₀').carrier ⊆
          (s.ground.extend (extraZero c (n + k)) hG₁').carrier := by
        have h1 := projImage_ext_sub (T₀.proj n k) hG₁'
        have hcast : ∀ {H₁ H₂ : Set ZFSet.{u}} (h : H₁ = H₂)
            (h1 : IsGeneric (T₀.order n) H₁) (h2 : IsGeneric (T₀.order n) H₂),
            (s.ground.extend (T₀.order n) h1).carrier =
            (s.ground.extend (T₀.order n) h2).carrier := by
          intro _ _ h _ _; subst h; rfl
        exact (hcast hproj (projImage_generic (T₀.proj n k) hG₁') hG₀').symm.subset.trans h1
      obtain ⟨AG₀, hAG₀, hevG₀⟩ := hasEval_cantor_lift h0n_sub hCG₀ hEv₀
      obtain ⟨AG₁, hAG₁, hevG₁⟩ := hasEval_cantor_lift hfix_1.sub (h0n_sub hCG₀) hevG₀
      exact hno ((evalCodeOn_abs hfix_1.sub
        (dropFirst_mem_tuples cantorRealsIn_mem (T₀.z_mem_tuples (n + k) G₁ hG₁'))
        ⟨AG₀, hAG₀, hevG₀⟩ ⟨AG₁, hAG₁, hevG₁⟩).mpr hev)
    code_pos_mem_quotient := fun n k G₀ hG₀ C B hCm hCB hpos ↦ by
      have hfix_0 := hfix_n n G₀ hG₀
      have hG₀' := generic_down_ground hG₀
      have hcb_k : codeBase.{u} (zfNat k) ∈ (s.ground.extend (extraZero c n) hG₀').carrier :=
        codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
      have hCG₀ : C ∈ (s.ground.extend (extraZero c n) hG₀').carrier :=
        hfix_0.old _ hcb_k C hCm (fun _ h ↦ hCB.1 h)
          (isCountableIn_of_subset hCm (hfix_0.sub hcb_k)
            (fun _ h ↦ hCB.1 h) (hfix_0.up (codeBase_countable k)))
      have hB_pos := (hfix_0.positive_iff (subset_genericExtension _ hG₀'.one_mem c.mem_X)
        (zfNat_mem_omega k)).mp hpos
      have hX0 := subset_genericExtension _ hG₀'.one_mem c.mem_X
      have hXs0 := T₀.X_sub_cantor.trans
        (cantorRealsIn_sub_of_subset (W := (s.ground.extend (extraZero c n) hG₀').carrier)
          (subset_genericExtension _ hG₀'.one_mem))
      obtain ⟨⟨A₀, hA₀m, hEv₀⟩, hEvX₀⟩ := hasEval_descend hfix_0 hX0 hXs0 hCG₀ hCB
      obtain ⟨r, hrQ, hr_hit⟩ := T₀.code_pos_mem_quotient n k G₀ hG₀' C B hCG₀ hEvX₀ hB_pos
      refine ⟨r, hrQ, fun G₁ hG₁ hrG₁ hproj ↦ ?_⟩
      have hfix_1 := hfix_n (n + k) G₁ hG₁
      have hG₁' := generic_down_ground hG₁
      have hev₀ := hr_hit G₁ hG₁' hrG₁ hproj
      have h0n_sub : (s.ground.extend (extraZero c n) hG₀').carrier ⊆
          (s.ground.extend (extraZero c (n + k)) hG₁').carrier := by
        have h1 := projImage_ext_sub (T₀.proj n k) hG₁'
        have hcast : ∀ {H₁ H₂ : Set ZFSet.{u}} (h : H₁ = H₂)
            (h1 : IsGeneric (T₀.order n) H₁) (h2 : IsGeneric (T₀.order n) H₂),
            (s.ground.extend (T₀.order n) h1).carrier =
            (s.ground.extend (T₀.order n) h2).carrier := by
          intro _ _ h _ _; subst h; rfl
        exact (hcast hproj (projImage_generic (T₀.proj n k) hG₁') hG₀').symm.subset.trans h1
      obtain ⟨AG₀, hAG₀, hevG₀⟩ := hasEval_cantor_lift h0n_sub hCG₀ hEv₀
      obtain ⟨AG₁, hAG₁, hevG₁⟩ := hasEval_cantor_lift hfix_1.sub (h0n_sub hCG₀) hevG₀
      exact (evalCodeOn_abs hfix_1.sub
        (dropFirst_mem_tuples cantorRealsIn_mem (T₀.z_mem_tuples (n + k) G₁ hG₁'))
        ⟨AG₀, hAG₀, hevG₀⟩ ⟨AG₁, hAG₁, hevG₁⟩).mp hev₀
    forget_add_zero := fun m q hq ↦ T₀.forget_add_zero m q hq
    forget_comp := fun m n k q hq ↦ T₀.forget_comp m n k q hq
    read_cond := fun n hn p hp G₀ hG₀ ↦ by
      have hG₀' := generic_down_ground hG₀
      obtain ⟨C, hCM₀, hCsub, ⟨A, hAM₀, hev⟩, hread⟩ := T₀.read_cond n hn p hp G₀ hG₀'
      have hfix_0 := hfix_n 0 G₀ hG₀
      obtain ⟨A', hA'W₀, hev'⟩ := hasEval_cantor_lift hfix_0.sub hCM₀ hev
      refine ⟨C, hfix_0.sub hCM₀, hCsub, ⟨A', hA'W₀, hev'⟩, fun G hG hproj ↦ ?_⟩
      have hfix_n' := hfix_n n G hG
      have hG' : IsGeneric (T₀.order n) G := generic_down_ground hG
      have hproj' : projImage (T₀.order 0) (T₀.forget 0 n) G = G₀ := hproj
      rw [hread G hG' hproj']
      have h0n_sub : (s.ground.extend (extraZero c 0) hG₀').carrier ⊆
          (s.ground.extend (extraZero c n) hG').carrier := by
        have hG0n : IsGeneric (T₀.order (0 + n)) G := by simpa [Nat.zero_add] using hG'
        have h1 := projImage_ext_sub (T₀.proj 0 n) hG0n
        have hcast1 : ∀ {H₁ H₂ : Set ZFSet.{u}} (h : H₁ = H₂)
            (h1 : IsGeneric (T₀.order 0) H₁) (h2 : IsGeneric (T₀.order 0) H₂),
            (s.ground.extend (T₀.order 0) h1).carrier =
            (s.ground.extend (T₀.order 0) h2).carrier := by
          intro _ _ h _ _; subst h; rfl
        have hcast2 : ∀ {a b : ℕ} (he : a = b) (h1 : IsGeneric (T₀.order a) G)
            (h2 : IsGeneric (T₀.order b) G),
            (s.ground.extend (T₀.order a) h1).carrier =
            (s.ground.extend (T₀.order b) h2).carrier := by
          intro _ _ he _ _; subst he; rfl
        exact (hcast1 (by simpa [Nat.zero_add] using hproj') _ hG₀').symm.subset.trans
          (h1.trans (hcast2 (Nat.zero_add n) hG0n hG').subset)
      obtain ⟨AG, hAG, hevG⟩ := hasEval_cantor_lift h0n_sub hCM₀ hev
      obtain ⟨AW, hAW, hevW⟩ := hasEval_cantor_lift hfix_n'.sub (h0n_sub hCM₀) hevG
      exact evalCodeOn_abs hfix_n'.sub (T₀.z_mem_tuples n G hG') ⟨AG, hAG, hevG⟩ ⟨AW, hAW, hevW⟩
    read_tab := fun n hn G₀ hG₀ ↦ by
      have hG₀' := generic_down_ground hG₀
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T₀.read_tab n hn G₀ hG₀'
      have hfix_0 := hfix_n 0 G₀ hG₀
      have hcb₀ : codeBase.{u} (zfNat n) ∈ (s.ground.extend (extraZero c 0) hG₀').carrier :=
        codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      have hcbW : codeBase.{u} (zfNat n) ∈ (s.middle.extend (extraZeroLift s c 0) hG₀).carrier :=
        hfix_0.sub hcb₀
      refine ⟨f_read, hfix_0.sub hfM,
        ⟨fun z hz ↦ by
            obtain ⟨p, hp, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
            obtain ⟨hCM, hCsub⟩ := (mem_powersetIn hcb₀).mp hCp
            exact ZFSet.pair_mem_prod.mpr ⟨hp, (mem_powersetIn hcbW).mpr ⟨hfix_0.sub hCM, hCsub⟩⟩,
          hfF.2⟩,
        fun q hq ↦ by
          obtain ⟨A, _, hev⟩ := hfEv q hq
          have hCq := apply_mem hfM
            (subset_genericExtension _ hG₀'.one_mem
              (TransitiveModel.trans (extraZero c n).P_mem hq))
          obtain ⟨A', hA', hev'⟩ := hasEval_cantor_lift hfix_0.sub hCq hev
          exact ⟨A', hA', hev'⟩,
        fun G hG hproj q hq ↦ by
          have hG' : IsGeneric (T₀.order n) G := generic_down_ground hG
          have hproj' : projImage (T₀.order 0) (T₀.forget 0 n) G = G₀ := hproj
          have hfix_n' := hfix_n n G hG
          rw [hfRead G hG' hproj' q hq]
          obtain ⟨A, _, hev⟩ := hfEv q hq
          have hCq := apply_mem hfM
            (subset_genericExtension _ hG₀'.one_mem
              (TransitiveModel.trans (extraZero c n).P_mem hq))
          have h0n_sub : (s.ground.extend (extraZero c 0) hG₀').carrier ⊆
              (s.ground.extend (extraZero c n) hG').carrier := by
            have hG0n : IsGeneric (T₀.order (0 + n)) G := by simpa [Nat.zero_add] using hG'
            have h1 := projImage_ext_sub (T₀.proj 0 n) hG0n
            have hcast1 : ∀ {H₁ H₂ : Set ZFSet.{u}} (h : H₁ = H₂)
                (h1 : IsGeneric (T₀.order 0) H₁) (h2 : IsGeneric (T₀.order 0) H₂),
                (s.ground.extend (T₀.order 0) h1).carrier =
                (s.ground.extend (T₀.order 0) h2).carrier := by
              intro _ _ h _ _; subst h; rfl
            have hcast2 : ∀ {a b : ℕ} (he : a = b) (h1 : IsGeneric (T₀.order a) G)
                (h2 : IsGeneric (T₀.order b) G),
                (s.ground.extend (T₀.order a) h1).carrier =
                (s.ground.extend (T₀.order b) h2).carrier := by
              intro _ _ he _ _; subst he; rfl
            exact (hcast1 (by simpa [Nat.zero_add] using hproj') _ hG₀').symm.subset.trans
              (h1.trans (hcast2 (Nat.zero_add n) hG0n hG').subset)
          obtain ⟨AG, hAG, hevG⟩ := hasEval_cantor_lift h0n_sub hCq hev
          obtain ⟨AW, hAW, hevW⟩ := hasEval_cantor_lift hfix_n'.sub (h0n_sub hCq) hevG
          exact evalCodeOn_abs hfix_n'.sub (T₀.z_mem_tuples n G hG')
            ⟨AG, hAG, hevG⟩ ⟨AW, hAW, hevW⟩⟩ }

end TopologyByExample.Forcing.CaptureWideModels
