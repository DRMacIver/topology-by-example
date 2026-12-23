/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadSeq

/-!
# Countable ranks for deterministic Borel codes and `exists_cantor_code_seq_of_read_table`

We prove:
1. `hasEval_countable_rank`: every `HasEval V X (zfNat l) C A` admits a
   witness `IsCodeEval V X (zfNat l) C E α r` with `α ∈ aleph1In V`
   (by collapsing the countable ordinal set `ran r` into `aleph1In V`).
2. `exists_cantor_code_seq_of_read_table`: given a ccc forcing poset `P`,
   a reading table `f_read ∈ W₀` (`M.carrier ⊆ W₀ ⊆ M[G]`) at `z_n ∈ (2^ω)^n`
   (`0 < n`), and any `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))`, builds
   `C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` evaluating
   in `W₀` on Cantor space such that for all `m ∈ ω` and
   `y ∈ tuples M[G] X (zfNat k)`:
   `y ∈ apply R m ↔ evalCodeOn M[G] (n + k) (apply C_seq m) (concatTuple n k z_n y)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X f_read z_n R : ZFSet.{u}} {n k l : ℕ}

/-! ### 1. Helpers -/

private theorem cbMem_rl (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

private theorem isOrdinal_sUnion_rl {O : ZFSet.{u}} (hO : ∀ a ∈ O, a.IsOrdinal) :
    (ZFSet.sUnion O).IsOrdinal := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
  refine ⟨fun x hx y hy ↦ ?_, fun x hx y hy z hz ↦ ?_⟩
  · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
    exact ZFSet.mem_sUnion.mpr ⟨a, ha, (hO a ha).isTransitive x hxa hy⟩
  · obtain ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
    exact ((hO a ha).mem hxa).isTransitive y hy hz

private theorem ord_mem_aleph1_of_cnt {α : ZFSet.{u}} (hαm : α ∈ V)
    (hord : α.IsOrdinal) (hcnt : IsCountableIn V α) : α ∈ aleph1In V := by
  rcases hord.mem_trichotomous (isOrdinal_aleph1In (M := V)) with hlt | heq | hgt
  · exact hlt
  · exact (not_isCountableIn_aleph1In (heq ▸ hcnt)).elim
  · have hsub : aleph1In V ⊆ α := fun x hx ↦ hord.isTransitive _ hgt hx
    exact (not_isCountableIn_aleph1In
      (isCountableIn_of_subset aleph1In_mem hαm hsub hcnt)).elim

private theorem sUnion_ord_mem_aleph1 {O : ZFSet.{u}} (hOm : O ∈ V)
    (hOord : ∀ a ∈ O, a ∈ aleph1In V) (hOcnt : IsCountableIn V O) :
    ZFSet.sUnion O ∈ aleph1In V := by
  have hord : (ZFSet.sUnion O).IsOrdinal :=
    isOrdinal_sUnion_rl fun a ha ↦ isOrdinal_aleph1In.mem (hOord a ha)
  let O' := O ∪ ZFSet.omega.{u}
  have hO'm : O' ∈ V := union_mem hOm omega_mem
  have hO'cnt : IsCountableIn V O' := isCountableIn_union hOm omega_mem hOcnt isCountableIn_omega
  have hprod : HasInjectionIn V (ZFSet.prod O' ZFSet.omega.{u}) O' :=
    hasInjectionIn_trans (prod_mem hO'm omega_mem)
      (prod_mem omega_mem omega_mem) hO'm
      (by
        obtain ⟨e, heM, heI⟩ := hO'cnt
        have hdef : Definable2 V fun p q ↦ ∃ a ∈ O', ∃ b ∈ ZFSet.omega.{u},
            p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e a) b := by
          zfdef [def_app, app_mem]
        have hf : ZFSet.IsFunc (ZFSet.prod O' ZFSet.omega.{u})
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
            (ZFSet.pairSep (fun p q ↦ ∃ a ∈ O', ∃ b ∈ ZFSet.omega.{u},
              p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e a) b)
              (ZFSet.prod O' ZFSet.omega.{u}) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
          refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
          exact ⟨ZFSet.pair (apply e a) b, Filling.pair_mem_pairSep.mpr
            ⟨hp, ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain heI.1 ha, hb⟩, a, ha, b, hb, rfl, rfl⟩,
            fun q hq ↦ by
              obtain ⟨a', -, b', -, he, rfl⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩
        exact ⟨_, pairSep_mem hdef (prod_mem hO'm omega_mem) (prod_mem omega_mem omega_mem), hf,
          fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ by
            obtain ⟨a₁, ha₁, b₁, hb₁, rfl, hq1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
            obtain ⟨a₂, ha₂, b₂, hb₂, rfl, hq2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
            obtain ⟨hea, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
            have ha := heI.2 a₁ ha₁ a₂ ha₂ _ (apply_mem_codomain heI.1 ha₁)
              (pair_apply_mem (isFunction_of_isFunc heI.1) ((dom_eq_of_isFunc heI.1).symm ▸ ha₁))
              (hea ▸ pair_apply_mem (isFunction_of_isFunc heI.1)
                ((dom_eq_of_isFunc heI.1).symm ▸ ha₂))
            rw [ha]⟩)
      (hasInjectionIn_trans (prod_mem omega_mem omega_mem) omega_mem hO'm
        hasInjectionIn_omega_prod_omega
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))
  let F := ZFSet.pairSep (fun x y ↦ x = y) O' O'
  have hFM : F ∈ V := pairSep_mem (by zfdef) hO'm hO'm
  have hFf : ZFSet.IsFunc O' O' F :=
    ⟨Filling.pairSep_subset, fun x hx ↦
      ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.symm⟩⟩
  have hFapp : ∀ x ∈ O', apply F x = x := fun x hx ↦
    apply_eq_of_mem (isFunction_of_isFunc hFf) (Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩)
  have hran : ran F = O' := ZFSet.ext fun x ↦
    ⟨fun hx ↦ by
        obtain ⟨a, ha⟩ := mem_ran.mp hx
        exact (ZFSet.pair_mem_prod.mp (hFf.1 ha)).2,
     fun hx ↦ mem_ran.mpr ⟨x, Filling.pair_mem_pairSep.mpr ⟨hx, hx, rfl⟩⟩⟩
  have hS_inj : HasInjectionIn V (ZFSet.sUnion O') O' := by
    have h := hasInjectionIn_sUnion_of_indexed_countable hO'm hprod hFM
      (isFunction_of_isFunc hFf) (dom_eq_of_isFunc hFf) fun a ha ↦ by
        rw [hFapp a ha]
        rcases ZFSet.mem_union.mp ha with h1 | h2
        · exact isCountableIn_of_mem_aleph1In (hOord a h1)
        · exact isCountableIn_of_subset (TransitiveModel.trans (M := V) omega_mem h2) omega_mem
            (fun _ h ↦ isOrdinal_omega.isTransitive a h2 h) isCountableIn_omega
    rwa [hran] at h
  have hcnt : IsCountableIn V (ZFSet.sUnion O) :=
    isCountableIn_of_subset (sUnion_mem hOm) (sUnion_mem hO'm)
      (fun x hx ↦ let ⟨a, ha, hxa⟩ := ZFSet.mem_sUnion.mp hx
        ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_union.mpr (.inl ha), hxa⟩)
      (hasInjectionIn_trans (sUnion_mem hO'm) hO'm omega_mem hS_inj hO'cnt)
  exact ord_mem_aleph1_of_cnt (sUnion_mem hOm) hord hcnt

private theorem succ_mem_aleph1 {α : ZFSet.{u}} (hα : α ∈ aleph1In V) :
    insert α α ∈ aleph1In V :=
  isLimitOrdinal_aleph1In.2.2 α hα

private theorem mem_pair_lr {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-! ### 2. Collapsing a deterministic code evaluation rank into `aleph1In V` -/

/-- Every `HasEval V X (zfNat l) C A` admits a witness `IsCodeEval` whose rank
bound `α` lies in `aleph1In V` (via Mostowski collapse of the countable set `ran r`). -/
theorem hasEval_countable_rank {C A : ZFSet.{u}}
    (he : HasEval V X (zfNat l) C A) :
    ∃ E ∈ V, ∃ α ∈ aleph1In V, ∃ r ∈ V,
      IsCodeEval V X (zfNat l) C E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = A := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := he
  have hdomE : dom E ∈ V := dom_mem hEm
  have hdom_fin : dom E ⊆ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
    rcases hce.node s hs with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
      exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
  have hdom_cnt : IsCountableIn V (dom E) :=
    isCountableIn_of_subset hdomE (finSeqs_mem_of_mem omega_mem)
      hdom_fin isCountableIn_finSeqs_omega
  have hr_func : ZFSet.IsFunc (dom E) α r :=
    ⟨fun z hz ↦ by
        obtain ⟨s, y, rfl⟩ := hce.rFun.1 z hz
        have hs : s ∈ dom E := hce.dom_eq.symm ▸ mem_dom.mpr ⟨y, hz⟩
        have hy : y = apply r s := (apply_eq_of_mem hce.rFun hz).symm
        exact ZFSet.pair_mem_prod.mpr ⟨hs, hy ▸ hce.rank_mem s hs⟩,
     fun s hs ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp (hce.dom_eq.symm ▸ hs)
        exact ⟨y, hy, fun y' hy' ↦ hce.rFun.2 s y' y hy' hy⟩⟩
  let S := ran r
  have hSm : S ∈ V := ran_mem hrm
  have hSsub : S ⊆ α := fun β hβ ↦ by
    obtain ⟨s, hs⟩ := mem_ran.mp hβ
    exact (ZFSet.pair_mem_prod.mp (hr_func.1 hs)).2
  have hScnt : IsCountableIn V S := countable_range hdomE hdom_cnt hrm hr_func
  -- Mostowski collapse `π : α → aleph1In V` on `S`: `π(β) = { π(γ) | γ ∈ β ∩ S }`.
  have h1m : aleph1In V ∈ V := aleph1In_mem
  have h0_a1 : (∅ : ZFSet.{u}) ∈ aleph1In V :=
    ord_mem_aleph1_of_cnt (empty_mem V) ZFSet.isOrdinal_empty isCountableIn_empty
  have hdef_col : Definable3 V fun β f y ↦
      ∀ z ∈ V, z ∈ y ↔ ∃ γ ∈ β, γ ∈ S ∧ z = apply f γ := by
    zfdef [def_app, app_mem]
  -- Wait: use `exists_recursion_of_definable` with `h_ord` baked into `R` so `y` is
  -- always proved to be an ordinal by `ZFSet.inductionOn`!
  have hord_collapse : ∀ {T : ZFSet.{u}}, (∀ a ∈ T, a.IsOrdinal ∧
      ∀ b ∈ a, b ∈ T) → T.IsOrdinal := by
    intro T hT
    exact (ZFSet.isOrdinal_iff_forall_mem_isTransitive).mpr
      ⟨fun a ha b hb ↦ (hT a ha).2 b hb, fun a ha ↦ (hT a ha).1.isTransitive⟩
  -- For `γ ∈ β ∩ S`, `apply π γ ∈ aleph1In V` by `hπf`, and transitivity follows by induction!
  obtain ⟨π, hπm, hπf, hπr⟩ := exists_recursion_of_definable hαm hce.ord h1m h0_a1 hdef_col
  have hπ_prop : ∀ β ∈ α,
      (∀ z, z ∈ apply π β ↔ ∃ γ ∈ β, γ ∈ S ∧ z = apply π γ) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ
      have hβm := TransitiveModel.trans hαm hβ
      have hSβ_cnt : IsCountableIn V (β ∩ S) :=
        isCountableIn_of_subset (inter_mem hβm hSm) hSm (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hScnt
      let Y := ZFSet.sep (fun z ↦ ∃ γ ∈ β, γ ∈ S ∧ z = apply (restrict π β) γ) (aleph1In V)
      have hYm : Y ∈ V := sep_mem_of_definable (by
        have _ := restrict_mem hπm hβm; zfdef [def_app, app_mem]) h1m
      have hY_eq : ∀ z, z ∈ Y ↔ ∃ γ ∈ β, γ ∈ S ∧ z = apply π γ := fun z ↦ by
        simp only [Y, ZFSet.mem_sep]
        constructor
        · rintro ⟨_, γ, hγ, hγS, rfl⟩
          exact ⟨γ, hγ, hγS, apply_restrict (isFunction_of_isFunc hπf)
            ((dom_eq_of_isFunc hπf).symm ▸ hce.ord.isTransitive β hβ hγ) hγ⟩
        · rintro ⟨γ, hγ, hγS, rfl⟩
          have hγa := hce.ord.isTransitive β hβ hγ
          have hre := apply_restrict (isFunction_of_isFunc hπf)
            ((dom_eq_of_isFunc hπf).symm ▸ hγa) hγ
          exact ⟨apply_mem_codomain hπf hγa, γ, hγ, hγS, hre.symm⟩
      have hY_ord : Y.IsOrdinal := hord_collapse fun a ha ↦ by
        obtain ⟨γ, hγ, _, rfl⟩ := (hY_eq a).mp ha
        have hγa := hce.ord.isTransitive β hβ hγ
        refine ⟨isOrdinal_aleph1In.mem (apply_mem_codomain hπf hγa), fun b hb ↦ ?_⟩
        obtain ⟨δ, hδγ, hδS, rfl⟩ := (ih γ hγ hγa b).mp hb
        exact (hY_eq _).mpr ⟨δ, (hce.ord.mem hβ).isTransitive γ hγ hδγ, hδS, rfl⟩
      have hY_cnt : IsCountableIn V Y := by
        have hrel_g : Definable2 V fun γ z ↦ z = apply π γ := by zfdef [def_app, app_mem]
        obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable (inter_mem hβm hSm) h1m hrel_g
          fun γ hγ ↦ ⟨apply π γ,
            apply_mem_codomain hπf (hce.ord.isTransitive β hβ (ZFSet.mem_inter.mp hγ).1), rfl⟩
        have hsub_r : Y ⊆ ran g := fun z hz ↦ by
          obtain ⟨γ, hγ, hγS, rfl⟩ := (hY_eq z).mp hz
          have hγi : γ ∈ β ∩ S := ZFSet.mem_inter.mpr ⟨hγ, hγS⟩
          exact mem_ran.mpr ⟨γ, hgr γ hγi ▸ pair_apply_mem (isFunction_of_isFunc hgf)
            ((dom_eq_of_isFunc hgf).symm ▸ hγi)⟩
        exact isCountableIn_of_subset hYm (ran_mem hgm) hsub_r
          (countable_range (inter_mem hβm hSm) hSβ_cnt hgm hgf)
      have hsat := hπr β hβ ⟨Y, ord_mem_aleph1_of_cnt hYm hY_ord hY_cnt, fun z _ ↦ by
        rw [hY_eq z]
        exact exists_congr fun γ ↦ and_congr_right fun hγ ↦ and_congr_right fun _ ↦ by
          rw [apply_restrict (isFunction_of_isFunc hπf)
            ((dom_eq_of_isFunc hπf).symm ▸ hce.ord.isTransitive β hβ hγ) hγ]⟩
      intro z
      by_cases hzv : z ∈ V
      · exact (hsat z hzv).trans (exists_congr fun γ ↦ and_congr_right fun hγ ↦
          and_congr_right fun _ ↦ by
            rw [apply_restrict (isFunction_of_isFunc hπf)
              ((dom_eq_of_isFunc hπf).symm ▸ hce.ord.isTransitive β hβ hγ) hγ])
      · exact ⟨fun h1 ↦ (hzv (TransitiveModel.trans (apply_mem hπm hβm) h1)).elim,
          fun ⟨γ, hγ, _, hze⟩ ↦ (hzv (hze ▸ apply_mem hπm
            (TransitiveModel.trans hαm (hce.ord.isTransitive β hβ hγ)))).elim⟩
  -- Build `r' := π ∘ r` and `α' := succ (sUnion (ran r'))`.
  have hrel_r' : Definable2 V fun s γ ↦ γ = apply π (apply r s) := by
    zfdef [def_app, app_mem]
  obtain ⟨r', hr'm, hr'f, hr'eq⟩ := exists_selector_of_definable hdomE h1m hrel_r'
    fun s hs ↦ ⟨apply π (apply r s), apply_mem_codomain hπf (hce.rank_mem s hs), rfl⟩
  let α' := insert (ZFSet.sUnion (ran r')) (ZFSet.sUnion (ran r'))
  have hr'_ran_m : ran r' ∈ V := ran_mem hr'm
  have hr'_ran_sub : ∀ β ∈ ran r', β ∈ aleph1In V := fun β hβ ↦ by
    obtain ⟨s, hs⟩ := mem_ran.mp hβ
    exact (ZFSet.pair_mem_prod.mp (hr'f.1 hs)).2
  have hsU_a1 : ZFSet.sUnion (ran r') ∈ aleph1In V :=
    sUnion_ord_mem_aleph1 hr'_ran_m hr'_ran_sub
      (countable_range hdomE hdom_cnt hr'm hr'f)
  have hα'm : α' ∈ aleph1In V := succ_mem_aleph1 hsU_a1
  have hπ_mono : ∀ β₁ ∈ α, ∀ β₂ ∈ α, β₁ ∈ β₂ → β₁ ∈ S → apply π β₁ ∈ apply π β₂ :=
    fun β₁ h₁ β₂ h₂ hlt hS₁ ↦ (hπ_prop β₂ h₂ _).mpr ⟨β₁, hlt, hS₁, rfl⟩
  refine ⟨E, hEm, α', hα'm, r', hr'm,
    ⟨isOrdinal_aleph1In.mem hα'm, hce.eFun, isFunction_of_isFunc hr'f,
     dom_eq_of_isFunc hr'f,
     fun s hs ↦ ?_,
     fun s hs ↦ ?_⟩, hd0, hA⟩
  · have hmem_ran : apply r' s ∈ ran r' :=
      mem_ran.mpr ⟨s, pair_apply_mem (isFunction_of_isFunc hr'f)
        ((dom_eq_of_isFunc hr'f).symm ▸ hs)⟩
    have hsub_sU : apply r' s ⊆ ZFSet.sUnion (ran r') := fun x hx ↦
      ZFSet.mem_sUnion.mpr ⟨apply r' s, hmem_ran, hx⟩
    rcases (isOrdinal_aleph1In.mem (hr'_ran_sub _ hmem_ran)).mem_trichotomous
      (isOrdinal_aleph1In.mem hsU_a1) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact heq ▸ ZFSet.mem_insert _ _
    · exact (ZFSet.mem_irrefl _ (hsub_sU hgt)).elim
  rcases hce.node s hs with h1 | ⟨hC, hsn, hr, hEs⟩ | ⟨hC, hsn, hEs⟩
  · exact .inl h1
  · exact .inr (.inl ⟨hC, hsn, by
      rw [hr'eq _ hsn, hr'eq s hs]
      exact hπ_mono _ (hce.rank_mem _ hsn) _ (hce.rank_mem s hs) hr
        (mem_ran.mpr ⟨_, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsn)⟩), hEs⟩)
  · exact .inr (.inr ⟨hC, fun m hm ↦ ⟨(hsn m hm).1, by
      rw [hr'eq _ (hsn m hm).1, hr'eq s hs]
      exact hπ_mono _ (hce.rank_mem _ (hsn m hm).1) _ (hce.rank_mem s hs) (hsn m hm).2
        (mem_ran.mpr ⟨_, pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ (hsn m hm).1)⟩)⟩, hEs⟩)

end TopologyByExample.Forcing.CaptureTheta
