/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitTraces
public import TopologyByExample.Forcing.CaptureBorelStep.Destroy
public import TopologyByExample.Forcing.CaptureBorelStep.Link
public import TopologyByExample.Forcing.CaptureBorelStep.TableExists
public import TopologyByExample.Forcing.CaptureTheta.WideBorelRow
public import TopologyByExample.Forcing.CaptureTheta.ReadTable
public import TopologyByExample.Forcing.CaptureFormula.Logic

/-!
# Tree-slot dichotomy: Case 1 (`S`) vs. Case 2 (`C_l ↾ B`)

We prove the complete dichotomy for serving a tree-slot request
`X ⊆ slots (aleph1In M.carrier)` in a model satisfying `TraceCCC`:

1. `exists_cond_forcing_not_ccc_of_prod`: for any two forcing posets `P, Q`
   over `M` with `HasCCC M.carrier Q` and `¬ HasCCC M.carrier (b3ProdPoset P Q)`,
   there exists a condition `B ∈ Q.P` forcing `¬ HasCCC M[G] P` in every
   `Q`-generic extension containing `B` (using nice names for injections into
   `ω` and ccc of `Q` on maximal antichains and fibers).
2. `tree_dichotomy_on_positives`: specializes to `CaptureBranch.Tall` and
   `positiveOrder M.carrier X (zfNat k)`: either every `H.poset × C_k` is ccc
   (Case 1, allowing `CaptureBranch.Link` + `ReadTableTower.tree_step`), or
   some positive trace `B ∈ positives M.carrier X (zfNat k)` forces
   `¬ HasCCC M[G] H.poset` (Case 2, allowing `CaptureBorelStep.Link` +
   `ReadTableTower.shift_borel` + `case2_kills_tree`).
3. `TreeKilledStrong` and `no_tree_wide_strong`: strengthens `no_tree_wide`
   so both `CaptureBranch.Used` (Case 1) and `case2_kills_tree` (Case 2)
   eliminate the target Souslin tree directly.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBranch
open CaptureBorelStep CaptureTheta CaptureIteration CaptureWide CaptureFormula
open TreePoset (Uniform ctbl ctbl_mem mem_ctbl)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {V W : Set ZFSet.{u}}
  [TransitiveModel V] [TransitiveModel W]
  {P Q : ForcingPoset M.carrier} {X Ω π B S L : ZFSet.{u}}

/-! ### 1. Product ccc failure yields a condition forcing failure of ccc -/

/-- Helper: membership of a pair in `b3ProdPoset`. -/
private theorem mem_b3Prod {p q : ZFSet.{u}} :
    ZFSet.pair p q ∈ (b3ProdPoset P Q).P ↔ p ∈ P.P ∧ q ∈ Q.P :=
  ZFSet.pair_mem_prod

/-- Helper: `IsInjection (ρ 0) ZFSet.omega (ρ 1)` as a uniform formula. -/
private theorem uniform_isInj_omega_ts :
    ∃ φ : ZFFormula, ∀ (U : Set ZFSet.{u}) [TransitiveModel U] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ U) →
      (Realize U φ ρ ↔ IsInjection (ρ 0) ZFSet.omega.{u} (ρ 1)) :=
  app₃ CaptureFormula.injection (.var 0) Term.omega (.var 1)

/-- Helper: every internal subset `D ⊆ Q.P` admits a maximal antichain in `M`. -/
private theorem exists_max_anti_sub_ts {Q : ForcingPoset M.carrier} {D : ZFSet.{u}}
    (hDm : D ∈ M.carrier) (hDP : D ⊆ Q.P) :
    ∃ K ∈ M.carrier, K ⊆ D ∧ Q.IsAntichain K ∧
      ∀ r ∈ D, ∃ k ∈ K, Q.Compat r k := by
  obtain ⟨K, hKa, hKs, hKm⟩ := exists_max_antichain_in_subset Q hDm hDP
  obtain ⟨hKmem, hKant⟩ := (mem_antichainsIn Q).mp hKa
  exact ⟨K, hKmem, hKs, hKant, hKm⟩

set_option linter.longDeclaration false in
/-- If `Q` has ccc in `M` and `b3ProdPoset P Q` fails ccc in `M`, then there
exists a condition `B ∈ Q.P` forcing `¬ HasCCC M[G] P` in every `Q`-generic
extension containing `B`. -/
theorem exists_cond_forcing_not_ccc_of_prod
    (hQ : HasCCC M.carrier Q) (hnot : ¬ HasCCC M.carrier (b3ProdPoset P Q)) :
    ∃ B ∈ Q.P, ∀ G, ∀ hG : IsGeneric Q G, B ∈ G →
      ¬ HasCCC (M.extend Q hG).carrier (P.lift (subset_genericExtension Q hG.one_mem)) := by
  classical
  simp only [HasCCC, not_forall] at hnot
  obtain ⟨A, hAm, hAanti, hAunc⟩ := hnot
  have hPm : P.P ∈ M.carrier := P.P_mem
  have hQm : Q.P ∈ M.carrier := Q.P_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  -- `Q`-name `τ := { (check Q.one p, q) | (p, q) ∈ A }`.
  let τ := ZFSet.pairSep (fun x q ↦ ∃ p ∈ P.P, x = check Q.one p ∧ ZFSet.pair p q ∈ A)
    (dom (check Q.one P.P)) Q.P
  have hchk := definable2_check (M := M.carrier) Q.one_mem
  have hτ_mem : τ ∈ M.carrier :=
    pairSep_mem (by zfdef [hchk]) (dom_mem (check_mem Q.one_mem hPm)) hQm
  have hτ_name : IsName Q.P τ := isName_iff.mpr fun z hz ↦ by
    obtain ⟨x, _, q, hq, rfl, p, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ⟨check Q.one p, q, rfl, hq, isName_check Q.one_mem_P p⟩
  have hval_τ : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q G) (p : ZFSet.{u}),
      p ∈ val G τ ↔ ∃ q ∈ G, ZFSet.pair p q ∈ A := by
    intro G hG p
    rw [mem_val]
    constructor
    · rintro ⟨σ, q, hmem, hqG, rfl⟩
      obtain ⟨_, _, p', _, rfl, hpair⟩ := Filling.pair_mem_pairSep.mp hmem
      rw [val_check hG.one_mem p']
      exact ⟨q, hqG, hpair⟩
    · rintro ⟨q, hqG, hpair⟩
      have hpP : p ∈ P.P := (mem_b3Prod.mp (hAanti.1 hpair)).1
      exact ⟨check Q.one p, q,
        Filling.pair_mem_pairSep.mpr
          ⟨mem_dom.mpr ⟨Q.one, mem_check.mpr ⟨p, hpP, rfl⟩⟩, hG.subset hqG, p, hpP, rfl, hpair⟩,
        hqG, val_check hG.one_mem p⟩
  have hτ_anti : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric Q G),
      val G τ ⊆ P.P ∧ ∀ p₁ ∈ val G τ, ∀ p₂ ∈ val G τ, p₁ ≠ p₂ →
        ¬ P.Compat p₁ p₂ := by
    intro G hG
    refine ⟨fun p hp ↦ ?_, fun p₁ hp₁ p₂ hp₂ hne ⟨r, hr, hr₁, hr₂⟩ ↦ ?_⟩
    · obtain ⟨q, _, hpair⟩ := (hval_τ G hG p).mp hp
      exact (mem_b3Prod.mp (hAanti.1 hpair)).1
    · obtain ⟨q₁, hq₁G, h₁⟩ := (hval_τ G hG p₁).mp hp₁
      obtain ⟨q₂, hq₂G, h₂⟩ := (hval_τ G hG p₂).mp hp₂
      obtain ⟨q, hqG, hqq₁, hqq₂⟩ := hG.directed hq₁G hq₂G
      have hp₁P : p₁ ∈ P.P := (mem_b3Prod.mp (hAanti.1 h₁)).1
      have hp₂P : p₂ ∈ P.P := (mem_b3Prod.mp (hAanti.1 h₂)).1
      have hne_pair : ZFSet.pair p₁ q₁ ≠ ZFSet.pair p₂ q₂ :=
        fun h ↦ hne (ZFSet.pair_inj.mp h).1
      exact hAanti.2 _ h₁ _ h₂ hne_pair
        ⟨ZFSet.pair r q, mem_b3Prod.mpr ⟨hr, hG.subset hqG⟩,
          b3ProdPoset_le_iff.mpr ⟨hr, hG.subset hqG, hp₁P, hG.subset hq₁G, hr₁, hqq₁⟩,
          b3ProdPoset_le_iff.mpr ⟨hr, hG.subset hqG, hp₂P, hG.subset hq₂G, hr₂, hqq₂⟩⟩
  -- Uniform formulas for `IsCountableIn` and `IsInjection _ ω _`.
  obtain ⟨φ_cnt, hφ_cnt⟩ : Uniform.{u} fun U _ ρ ↦ IsCountableIn U (ρ 0) :=
    TreePoset.uniform_countable
  obtain ⟨φ_inj, hφ_inj⟩ := uniform_isInj_omega_ts.{u}
  let ρ_τ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then τ else ∅
  have hρ_τm : ∀ i, ρ_τ i ∈ M.carrier := fun | 0 => hτ_mem | _ + 1 => empty_mem M.carrier
  have hρ_τN : ∀ i, IsName Q.P (ρ_τ i) := fun | 0 => hτ_name | _ + 1 => isName_empty Q.P
  by_cases hex : ∃ B ∈ Q.P, Forces Q φ_cnt.not B ρ_τ
  · obtain ⟨B, hBP, hf⟩ := hex
    refine ⟨B, hBP, fun G hG hBG hccc ↦ ?_⟩
    have htr := (forces_iff_forall_generic M Q φ_cnt.not hBP hρ_τm hρ_τN).mp hf G hG hBG
    change ¬ Realize (M.extend Q hG).carrier φ_cnt (val G ∘ ρ_τ) at htr
    rw [hφ_cnt (M.extend Q hG).carrier (val G ∘ ρ_τ)
      fun i ↦ ⟨ρ_τ i, hρ_τm i, hρ_τN i, rfl⟩] at htr
    simp only [Function.comp_apply, ρ_τ, ite_true] at htr
    exact htr (hccc (val G τ) ⟨τ, hτ_mem, hτ_name, rfl⟩ (hτ_anti G hG))
  · exfalso
    push Not at hex
    -- Pool of nice `Q`-names for subsets of `P.P × ω`.
    let domP := dom (check Q.one (ZFSet.prod P.P ZFSet.omega.{u}))
    let niceInj := powersetIn M.carrier (ZFSet.prod domP Q.P)
    have hdomPm : domP ∈ M.carrier := dom_mem (check_mem Q.one_mem (prod_mem hPm hωm))
    have hnice_m : niceInj ∈ M.carrier := powersetIn_mem (prod_mem hdomPm hQm)
    have hnice_name : ∀ σ ∈ niceInj, σ ∈ M.carrier ∧ IsName Q.P σ := fun σ hσ ↦ by
      obtain ⟨hσm, hσs⟩ := (mem_powersetIn (prod_mem hdomPm hQm)).mp hσ
      refine ⟨hσm, isName_iff.mpr fun z hz ↦ ?_⟩
      obtain ⟨x, hx, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hσs hz)
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      obtain ⟨w, -, hxw⟩ := mem_check.mp hy
      have hxe : x = check Q.one w := (ZFSet.pair_inj.mp hxw).1
      rw [hxe]
      exact ⟨check Q.one w, r, rfl, hr, isName_check Q.one_mem_P w⟩
    -- Replace any `Q`-name `f` forced by `q` to inject `τ` into `ω` by a nice name in `niceInj`.
    let ψ_pm : ZFFormula := .ex (.and (ZFFormula.isPair 1 2 0) (.mem 0 3))
    have hψ_pm : ∀ (U : Set ZFSet.{u}) [TransitiveModel U] (ρ : ℕ → ZFSet.{u}),
        (∀ i, ρ i ∈ U) → (Realize U ψ_pm ρ ↔ ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      fun U _ ρ hρ ↦ by
        have hUtr : IsTransitiveClass U := fun _ _ hx hy ↦ trans hx hy
        simp only [ψ_pm, realize_ex, realize_and, realize_mem]
        exact ⟨fun ⟨pr, hpr, heq, hm⟩ ↦ (ZFFormula.realize_isPair hUtr hpr).mp heq ▸ hm,
          fun hm ↦ ⟨ZFSet.pair (ρ 0) (ρ 1), pair_mem (hρ 0) (hρ 1),
            (ZFFormula.realize_isPair hUtr (pair_mem (hρ 0) (hρ 1))).mpr rfl, hm⟩⟩
    have hreplace : ∀ q ∈ Q.P, ∀ f ∈ M.carrier, IsName Q.P f →
        (∀ G, IsGeneric Q G → q ∈ G → IsInjection (val G τ) ZFSet.omega.{u} (val G f)) →
        ∃ σ ∈ niceInj,
          Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ else ∅) := by
      intro q hqP f hfm hfN hall
      let σ := ZFSet.pairSep (fun x r ↦ ∃ p ∈ P.P, ∃ n ∈ ZFSet.omega.{u},
        x = check Q.one (ZFSet.pair p n) ∧
        ∀ G, IsGeneric Q G → r ∈ G → ZFSet.pair p n ∈ val G f) domP Q.P
      have hmem_def : Definable3 M.carrier fun p n r ↦
          r ∈ Q.P ∧ ∀ G, IsGeneric Q G → r ∈ G → ZFSet.pair p n ∈ val G f := by
        have hfd := definable3_forces_two Q ψ_pm 1 (fun _ ↦ f) (fun _ ↦ hfm)
        have hd : Definable3 M.carrier fun p n r ↦ r ∈ Q.P ∧
            ∃ cp ∈ M.carrier, cp = check Q.one p ∧
            ∃ cn ∈ M.carrier, cn = check Q.one n ∧
            Forces Q ψ_pm r (fun i ↦ if i = 0 then cp else if i = 1 then cn
              else if i < 1 + 2 then f else ∅) := by
          zfdef [hchk, hfd]
        refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hrP ↦ ?_
        let r := ρ 2; let p := ρ 0; let n := ρ 1
        let ρ' : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check Q.one p
          else if i = 1 then check Q.one n else if i < 1 + 2 then f else ∅
        have hρ'm : ∀ i, ρ' i ∈ M.carrier := fun
          | 0 => check_mem Q.one_mem (hρ 0)
          | 1 => check_mem Q.one_mem (hρ 1)
          | 2 => hfm
          | _ + 3 => empty_mem _
        have hρ'N : ∀ i, IsName Q.P (ρ' i) := fun
          | 0 => isName_check Q.one_mem_P p
          | 1 => isName_check Q.one_mem_P n
          | 2 => hfN
          | _ + 3 => isName_empty _
        constructor
        · rintro ⟨_, _, rfl, _, _, rfl, hfr⟩ G hG hrG
          have htr := (forces_iff_forall_generic M Q ψ_pm hrP hρ'm hρ'N).mp hfr G hG hrG
          have := (hψ_pm (M.extend Q hG).carrier (val G ∘ ρ')
            fun i ↦ ⟨ρ' i, hρ'm i, hρ'N i, rfl⟩).mp htr
          simpa [ρ', val_check hG.one_mem] using this
        · intro hG_all
          refine ⟨check Q.one p, check_mem Q.one_mem (hρ 0), rfl,
            check Q.one n, check_mem Q.one_mem (hρ 1), rfl, ?_⟩
          refine (forces_iff_forall_generic M Q ψ_pm hrP hρ'm hρ'N).mpr fun G hG hrG ↦ ?_
          refine (hψ_pm (M.extend Q hG).carrier (val G ∘ ρ')
            fun i ↦ ⟨ρ' i, hρ'm i, hρ'N i, rfl⟩).mpr ?_
          simpa [ρ', val_check hG.one_mem] using hG_all G hG hrG
      have hσ_mem : σ ∈ niceInj := by
        refine (mem_powersetIn (prod_mem hdomPm hQm)).mpr ⟨?_, Filling.pairSep_subset⟩
        have hps_def : Definable2 M.carrier fun x r ↦ ∃ p ∈ P.P, ∃ n ∈ ZFSet.omega.{u},
            x = check Q.one (ZFSet.pair p n) ∧
            (r ∈ Q.P ∧ ∀ G, IsGeneric Q G → r ∈ G → ZFSet.pair p n ∈ val G f) := by
          have hp_m : Definable3 M.carrier fun x p n ↦ x = check Q.one (ZFSet.pair p n) := by
            have h1 : Definable3 M.carrier fun x p n ↦
                ∃ pr ∈ M.carrier, pr = ZFSet.pair p n ∧ x = check Q.one pr := by
              zfdef [hchk]
            exact h1.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hx⟩ ↦ by rw [he] at hx; exact hx,
              fun hx ↦ ⟨ZFSet.pair (ρ 1) (ρ 2), pair_mem (hρ 1) (hρ 2), rfl, hx⟩⟩
          zfdef [hp_m, hmem_def]
        have hσ_eq : σ = ZFSet.pairSep (fun x r ↦ ∃ p ∈ P.P, ∃ n ∈ ZFSet.omega.{u},
            x = check Q.one (ZFSet.pair p n) ∧
            (r ∈ Q.P ∧ ∀ G, IsGeneric Q G → r ∈ G → ZFSet.pair p n ∈ val G f)) domP Q.P := by
          ext z; simp only [σ, ZFSet.mem_pairSep]
          exact exists_congr fun x ↦ and_congr_right fun _ ↦
            exists_congr fun r ↦ and_congr_right fun hr ↦
            and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_right fun _ ↦
            exists_congr fun n ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ (and_iff_right hr).symm
        rw [hσ_eq]; exact pairSep_mem hps_def hdomPm hQm
      have hσN := (hnice_name σ hσ_mem).2
      have hσm := (hnice_name σ hσ_mem).1
      let ρσ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then τ else if i = 1 then σ else ∅
      have hρσm : ∀ i, ρσ i ∈ M.carrier := fun | 0 => hτ_mem | 1 => hσm | _ + 2 => empty_mem _
      have hρσN : ∀ i, IsName Q.P (ρσ i) := fun | 0 => hτ_name | 1 => hσN | _ + 2 => isName_empty _
      refine ⟨σ, hσ_mem, (forces_iff_forall_generic M Q φ_inj hqP hρσm hρσN).mpr fun G hG hqG ↦ ?_⟩
      change Realize (M.extend Q hG).carrier φ_inj (val G ∘ ρσ)
      rw [hφ_inj (M.extend Q hG).carrier (val G ∘ ρσ) fun i ↦ ⟨ρσ i, hρσm i, hρσN i, rfl⟩]
      have hval_eq : val G σ = val G f := by
        ext z
        constructor
        · intro hz
          obtain ⟨x, r, hxr, hrG, rfl⟩ := mem_val.mp hz
          obtain ⟨_, _, p, _, n, _, rfl, hall'⟩ := Filling.pair_mem_pairSep.mp hxr
          rw [val_check hG.one_mem]; exact hall' G hG hrG
        · intro hz
          have hf_inj := hall G hG hqG
          obtain ⟨p, hpτ, n, hnω, rfl⟩ := ZFSet.mem_prod.mp (hf_inj.1.1 hz)
          have hpP := (hτ_anti G hG).1 hpτ
          let ρ' : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check Q.one p
            else if i = 1 then check Q.one n else if i < 1 + 2 then f else ∅
          have hρ'm : ∀ i, ρ' i ∈ M.carrier := fun
            | 0 => check_mem Q.one_mem (trans hPm hpP)
            | 1 => check_mem Q.one_mem (trans hωm hnω)
            | 2 => hfm
            | _ + 3 => empty_mem _
          have hρ'N : ∀ i, IsName Q.P (ρ' i) := fun
            | 0 => isName_check Q.one_mem_P p
            | 1 => isName_check Q.one_mem_P n
            | 2 => hfN
            | _ + 3 => isName_empty _
          have htr : Realize (M.extend Q hG).carrier ψ_pm (val G ∘ ρ') :=
            (hψ_pm (M.extend Q hG).carrier (val G ∘ ρ')
              fun i ↦ ⟨ρ' i, hρ'm i, hρ'N i, rfl⟩).mpr
              (by simpa [ρ', val_check hG.one_mem] using hz)
          obtain ⟨r, hrG, hrf⟩ := (truth_lemma hG ψ_pm hρ'm hρ'N).mp htr
          refine mem_val.mpr ⟨check Q.one (ZFSet.pair p n), r,
            Filling.pair_mem_pairSep.mpr
              ⟨mem_dom.mpr ⟨Q.one, mem_check.mpr ⟨ZFSet.pair p n,
                  ZFSet.pair_mem_prod.mpr ⟨hpP, hnω⟩, rfl⟩⟩,
                hG.subset hrG, p, hpP, n, hnω, rfl, fun G' hG' hrG' ↦ by
                  have htr' := (forces_iff_forall_generic M Q ψ_pm (hG.subset hrG) hρ'm hρ'N).mp
                    hrf G' hG' hrG'
                  change Realize (M.extend Q hG').carrier ψ_pm (val G' ∘ ρ') at htr'
                  have := (hψ_pm (M.extend Q hG').carrier (val G' ∘ ρ')
                    fun i ↦ ⟨ρ' i, hρ'm i, hρ'N i, rfl⟩).mp htr'
                  simpa [ρ', val_check hG'.one_mem] using this⟩,
            hrG, val_check hG.one_mem _⟩
      simpa [ρσ, hval_eq] using hall G hG hqG
    -- Now `D := { q ∈ Q.P | ∃ σ ∈ niceInj, Forces Q φ_inj q (τ, σ) }` is dense in `Q`.
    have hD_def : Definable1 M.carrier fun q ↦
        q ∈ Q.P ∧ ∃ σ ∈ niceInj,
          Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ else ∅) := by
      have hf := definable3_forces_two Q φ_inj 1 (fun _ ↦ τ) (fun _ ↦ hτ_mem)
      have h1 : Definable1 M.carrier fun q ↦
          q ∈ Q.P ∧ ∃ σ ∈ niceInj,
            Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ
              else if i < 1 + 2 then τ else ∅) := by
        zfdef [hf]
      -- Use a clean 1-parameter `Forces` helper via `definable3_forces_two`!
      have hf0 := definable3_forces_two Q φ_inj 0 (fun _ ↦ ∅) (fun _ ↦ empty_mem M.carrier)
      have h2 : Definable1 M.carrier fun q ↦
          q ∈ Q.P ∧ ∃ σ ∈ niceInj,
            Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ
              else if i < 0 + 2 then ∅ else ∅) := by
        zfdef [hf0]
      exact h2.of_iff fun ρ _ ↦ by
        refine and_congr_right fun _ ↦ exists_congr fun σ ↦ and_congr_right fun _ ↦ ?_
        have heq : (fun i : ℕ ↦ if i = 0 then τ else if i = 1 then σ
            else if i < 0 + 2 then ∅ else ∅) =
          (fun i : ℕ ↦ if i = 0 then τ else if i = 1 then σ else ∅) := by
          ext i; by_cases h0 : i = 0 <;> by_cases h1 : i = 1 <;> simp [h0, h1]
        rw [heq]
    let D := ZFSet.sep (fun q ↦ q ∈ Q.P ∧ ∃ σ ∈ niceInj,
      Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ else ∅)) Q.P
    have hDm : D ∈ M.carrier := sep_mem_of_definable hD_def hQm
    have hD_dense : Q.IsDense D := by
      intro q hq
      obtain ⟨G, hG, hqG⟩ := exists_generic M Q hq
      have hcntG : IsCountableIn (M.extend Q hG).carrier (val G τ) := by
        by_contra hnc
        have htr : Realize (M.extend Q hG).carrier φ_cnt.not (val G ∘ ρ_τ) := by
          change ¬ Realize (M.extend Q hG).carrier φ_cnt (val G ∘ ρ_τ)
          rw [hφ_cnt (M.extend Q hG).carrier (val G ∘ ρ_τ)
            fun i ↦ ⟨ρ_τ i, hρ_τm i, hρ_τN i, rfl⟩]
          simpa [ρ_τ] using hnc
        obtain ⟨r, hrG, hrf⟩ :=
          (truth_lemma hG φ_cnt.not hρ_τm hρ_τN).mp htr
        exact hex r (hG.subset hrG) hrf
      obtain ⟨fG, ⟨f, hfm, hfN, rfl⟩, hinjG⟩ := hcntG
      let ρ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then τ else if i = 1 then f else ∅
      have hρm : ∀ i, ρ i ∈ M.carrier := fun | 0 => hτ_mem | 1 => hfm | _ + 2 => empty_mem _
      have hρN : ∀ i, IsName Q.P (ρ i) := fun | 0 => hτ_name | 1 => hfN | _ + 2 => isName_empty _
      have htr : Realize (M.extend Q hG).carrier φ_inj (val G ∘ ρ) := by
        rw [hφ_inj (M.extend Q hG).carrier (val G ∘ ρ) fun i ↦ ⟨ρ i, hρm i, hρN i, rfl⟩]
        simpa [ρ] using hinjG
      obtain ⟨r₁, hr₁G, hr₁f⟩ := (truth_lemma hG φ_inj hρm hρN).mp htr
      obtain ⟨r, hrG, hrq, hrr₁⟩ := hG.directed hqG hr₁G
      obtain ⟨σ, hσm, hσf⟩ := hreplace r (hG.subset hrG) f hfm hfN fun G' hG' hrG' ↦ by
        have hr₁G' := hG'.upward hrG' (hG.subset hr₁G) hrr₁
        have htr' := (forces_iff_forall_generic M Q φ_inj (hG.subset hr₁G) hρm hρN).mp
          hr₁f G' hG' hr₁G'
        change Realize (M.extend Q hG').carrier φ_inj (val G' ∘ ρ) at htr'
        rw [hφ_inj (M.extend Q hG').carrier (val G' ∘ ρ) fun i ↦ ⟨ρ i, hρm i, hρN i, rfl⟩] at htr'
        simpa [ρ] using htr'
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hG.subset hrG, hG.subset hrG, σ, hσm, hσf⟩, hrq⟩
    obtain ⟨M₀, hM₀m, hM₀D, hM₀anti, hM₀max⟩ := exists_max_anti_sub_ts hDm ZFSet.sep_subset
    have hM₀cnt : IsCountableIn M.carrier M₀ := hQ M₀ hM₀m hM₀anti
    -- Select a nice name `apply F_map q ∈ niceInj` for every `q ∈ M₀`.
    have hsel_def : Definable2 M.carrier fun q σ ↦
        σ ∈ niceInj ∧
        Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ else ∅) := by
      have hf0 := definable3_forces_two Q φ_inj 0 (fun _ ↦ ∅) (fun _ ↦ empty_mem M.carrier)
      have h2 : Definable2 M.carrier fun q σ ↦
          σ ∈ niceInj ∧
            Forces Q φ_inj q (fun i ↦ if i = 0 then τ else if i = 1 then σ
              else if i < 0 + 2 then ∅ else ∅) := by
        zfdef [hf0]
      exact h2.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ by
        have heq : (fun i : ℕ ↦ if i = 0 then τ else if i = 1 then ρ 1
            else if i < 0 + 2 then ∅ else ∅) =
          (fun i : ℕ ↦ if i = 0 then τ else if i = 1 then ρ 1 else ∅) := by
          ext i; by_cases h0 : i = 0 <;> by_cases h1 : i = 1 <;> simp [h0, h1]
        rw [heq]
    obtain ⟨F_map, hFm, hFf, hFdef⟩ := exists_selector_of_definable hM₀m hnice_m hsel_def
      fun q hq ↦ by
        obtain ⟨_, _, σ, hσm, hσf⟩ := ZFSet.mem_sep.mp (hM₀D hq)
        exact ⟨σ, hσm, hσm, hσf⟩
    -- Define `P₀` using countable maximal antichains `K_{q, n}` for each `(q, n) ∈ M₀ × ω`.
    let R_set (q n : ZFSet.{u}) := ZFSet.sep (fun r ↦ Q.Le r q ∧
      ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
      ∃ r' ∈ Q.P, Q.Le r r' ∧
        ZFSet.pair (check Q.one (ZFSet.pair p n)) r' ∈ apply F_map q) Q.P
    have hcpn_def : Definable3 M.carrier fun p n x ↦ x = check Q.one (ZFSet.pair p n) := by
      have h1 : Definable3 M.carrier fun p n x ↦
          ∃ pr ∈ M.carrier, pr = ZFSet.pair p n ∧ x = check Q.one pr := by
        zfdef [hchk]
      exact h1.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, he, hx⟩ ↦ by rw [he] at hx; exact hx,
        fun hx ↦ ⟨ZFSet.pair (ρ 0) (ρ 1), pair_mem (hρ 0) (hρ 1), rfl, hx⟩⟩
    have hR_def : Definable3 M.carrier fun q n r ↦
        r ∈ Q.P ∧ Q.Le r q ∧
        ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
        ∃ r' ∈ Q.P, Q.Le r r' ∧
          ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
            ZFSet.pair x r' ∈ apply F_map q := by
      zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
    have hR_mem : ∀ q ∈ M₀, ∀ n ∈ ZFSet.omega.{u}, R_set q n ∈ M.carrier := fun q hq n hn ↦ by
      have _ := trans hM₀m hq; have _ := trans hωm hn
      have hd : Definable1 M.carrier fun r ↦ r ∈ Q.P ∧ Q.Le r q ∧
          ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
          ∃ r' ∈ Q.P, Q.Le r r' ∧
            ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
              ZFSet.pair x r' ∈ apply F_map q := by
        zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
      have hsub : R_set q n = ZFSet.sep (fun r ↦ r ∈ Q.P ∧ Q.Le r q ∧
          ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
          ∃ r' ∈ Q.P, Q.Le r r' ∧
            ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
              ZFSet.pair x r' ∈ apply F_map q) Q.P := by
        ext r; simp only [R_set, ZFSet.mem_sep]
        refine and_congr_right fun hr ↦ ⟨fun h ↦ ⟨hr, ?_⟩, fun h ↦ ?_⟩
        · obtain ⟨h1, p, hp, h2, r', hr', h3, h4⟩ := h
          exact ⟨h1, p, hp, h2, r', hr', h3,
            check Q.one (ZFSet.pair p n),
            check_mem Q.one_mem (pair_mem (trans hPm hp) (trans hωm hn)), rfl, h4⟩
        · obtain ⟨_, h1, p, hp, h2, r', hr', h3, _, _, he, h4⟩ := h
          exact ⟨h1, p, hp, h2, r', hr', h3, he ▸ h4⟩
      rw [hsub]; exact sep_mem_of_definable hd hQm
    -- Selector picking a countable maximal antichain `K ∈ ctbl M.carrier Q.P` in `R_set q n`.
    let GoodK (pr K : ZFSet.{u}) := ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
      pr = ZFSet.pair q n ∧ K ⊆ R_set q n ∧ Q.IsAntichain K ∧
      ∀ r ∈ R_set q n, ∃ k ∈ K, Q.Compat r k
    have hGoodK_def : Definable2 M.carrier GoodK := by
      have hcompat : Definable2 M.carrier Q.Compat := (Q.delta0_compat 0 1).toDefinable
      have hanti_d : Definable1 M.carrier Q.IsAntichain := by
        unfold ForcingPoset.IsAntichain ForcingPoset.Incompat; zfdef [hcompat]
      have hGoodK_eq : Definable2 M.carrier fun pr K ↦ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
          pr = ZFSet.pair q n ∧
          (∀ r ∈ K, r ∈ Q.P ∧ Q.Le r q ∧
            ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
            ∃ r' ∈ Q.P, Q.Le r r' ∧
              ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                ZFSet.pair x r' ∈ apply F_map q) ∧
          Q.IsAntichain K ∧
          ∀ r ∈ Q.P, (Q.Le r q ∧
            ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
            ∃ r' ∈ Q.P, Q.Le r r' ∧
              ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                ZFSet.pair x r' ∈ apply F_map q) → ∃ k ∈ K, Q.Compat r k := by
        zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem, hcompat, hanti_d]
      exact hGoodK_eq.of_iff fun ρ _ ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
        exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦ by
          have hmem_R : ∀ r, r ∈ R_set q n ↔ r ∈ Q.P ∧ Q.Le r q ∧
              ∃ p ∈ P.P, (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
              ∃ r' ∈ Q.P, Q.Le r r' ∧
                ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                  ZFSet.pair x r' ∈ apply F_map q := fun r ↦ by
            simp only [R_set, ZFSet.mem_sep]
            exact and_congr_right fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun p ↦ and_congr_right fun hp ↦
              and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦ ⟨fun hm ↦ ⟨_, check_mem Q.one_mem
                (pair_mem (trans hPm hp) (trans hωm hn)), rfl, hm⟩,
                fun ⟨_, _, he, hm⟩ ↦ he ▸ hm⟩
          exact and_congr
            (forall₂_congr fun r _ ↦ (hmem_R r).symm)
            (and_congr_right fun _ ↦
              ⟨fun h r hr ↦ let ⟨hrP, hrest⟩ := (hmem_R r).mp hr; h r hrP hrest,
               fun h r hrP hrest ↦ h r ((hmem_R r).mpr ⟨hrP, hrest⟩)⟩)
    have hdom_qn := prod_mem hM₀m hωm
    obtain ⟨K_map, hKm, hKf, hKdef⟩ := exists_selector_of_definable hdom_qn (ctbl_mem hQm)
      hGoodK_def fun pr hpr ↦ by
        obtain ⟨q, hq, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
        obtain ⟨K, hKmem, hKs, hKant, hKmax⟩ :=
          exists_max_anti_sub_ts (hR_mem q hq n hn) ZFSet.sep_subset
        exact ⟨K, (mem_ctbl hQm).mpr ⟨hKmem, hKs.trans ZFSet.sep_subset, hQ K hKmem hKant⟩,
          q, hq, n, hn, rfl, hKs, hKant, hKmax⟩
    -- Union `P₀ := { p ∈ P.P | ∃ q ∈ M₀, ∃ n ∈ ω, ∃ r ∈ K_map(q, n), witness }` is countable!
    let HitP (q n r p : ZFSet.{u}) :=
      p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
      ∃ r' ∈ Q.P, Q.Le r r' ∧
        ZFSet.pair (check Q.one (ZFSet.pair p n)) r' ∈ apply F_map q
    have hHit_def : ∀ q n, q ∈ M.carrier → n ∈ M.carrier →
        Definable2 M.carrier fun r p ↦ HitP q n r p := fun q n _ _ ↦ by
      have hd : Definable2 M.carrier fun r p ↦
          p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
          ∃ r' ∈ Q.P, Q.Le r r' ∧
            ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
              ZFSet.pair x r' ∈ apply F_map q := by
        zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
      exact hd.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ and_congr_right fun _ ↦
        exists_congr fun r' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
         fun hm ↦ ⟨_, check_mem Q.one_mem (pair_mem (trans hPm hp) ‹n ∈ M.carrier›), rfl, hm⟩⟩
    have hHit_uniq : ∀ q ∈ M₀, ∀ n ∈ ZFSet.omega.{u}, ∀ r ∈ R_set q n,
        ∀ p₁ p₂, HitP q n r p₁ → HitP q n r p₂ → p₁ = p₂ := by
      intro q hq n hn r hr p₁ p₂ h₁ h₂
      obtain ⟨hrP, hrq, -⟩ := ZFSet.mem_sep.mp hr
      obtain ⟨G, hG, hrG⟩ := exists_generic M Q hrP
      have hqG := hG.upward hrG (hM₀anti.1 hq) hrq
      obtain ⟨hσm, hσf⟩ := hFdef q hq
      obtain ⟨hσm', hσN⟩ := hnice_name _ hσm
      let ρσ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then τ else if i = 1 then apply F_map q else ∅
      have hρσm : ∀ i, ρσ i ∈ M.carrier := fun | 0 => hτ_mem | 1 => hσm' | _ + 2 => empty_mem _
      have hρσN : ∀ i, IsName Q.P (ρσ i) := fun | 0 => hτ_name | 1 => hσN | _ + 2 => isName_empty _
      have htr := (forces_iff_forall_generic M Q φ_inj (hM₀anti.1 hq) hρσm hρσN).mp
        hσf G hG hqG
      have hinj := (hφ_inj (M.extend Q hG).carrier (val G ∘ ρσ)
        fun i ↦ ⟨ρσ i, hρσm i, hρσN i, rfl⟩).mp htr
      simp only [Function.comp_apply, ρσ, ite_true,
        show (1 : ℕ) = 0 ↔ False by decide, ite_false] at hinj
      have hmem_of : ∀ p, HitP q n r p →
          p ∈ val G τ ∧ ZFSet.pair p n ∈ val G (apply F_map q) := by
        rintro p ⟨-, ⟨s, hs, hpsA, hrs⟩, r', hr', hrr', hpr'⟩
        refine ⟨(hval_τ G hG p).mpr ⟨s, hG.upward hrG hs hrs, hpsA⟩, ?_⟩
        exact mem_val.mpr ⟨check Q.one (ZFSet.pair p n), r', hpr', hG.upward hrG hr' hrr',
          val_check hG.one_mem _⟩
      obtain ⟨hp₁τ, hp₁f⟩ := hmem_of p₁ h₁
      obtain ⟨hp₂τ, hp₂f⟩ := hmem_of p₂ h₂
      exact hinj.2 p₁ hp₁τ p₂ hp₂τ n hn hp₁f hp₂f
    let P₀ := ZFSet.sep (fun p ↦ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
      ∃ r ∈ apply K_map (ZFSet.pair q n), HitP q n r p) P.P
    have hHit_d3 : Definable1 M.carrier fun p ↦
        p ∈ P.P ∧ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
        ∃ r ∈ apply K_map (ZFSet.pair q n), HitP q n r p := by
      have hd : Definable1 M.carrier fun p ↦
          p ∈ P.P ∧ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
          ∃ r ∈ apply K_map (ZFSet.pair q n),
          p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
          ∃ r' ∈ Q.P, Q.Le r r' ∧
            ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
              ZFSet.pair x r' ∈ apply F_map q := by
        zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
      exact hd.of_iff fun ρ _ ↦ and_congr_right fun hp ↦
        exists_congr fun q ↦ and_congr_right fun _ ↦
        exists_congr fun n ↦ and_congr_right fun hn ↦
        exists_congr fun r ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun r' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
         fun hm ↦ ⟨_, check_mem Q.one_mem (pair_mem (trans hPm hp) (trans hωm hn)), rfl, hm⟩⟩
    have hP₀_mem : P₀ ∈ M.carrier := by
      have hsub : P₀ = ZFSet.sep (fun p ↦ p ∈ P.P ∧ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
          ∃ r ∈ apply K_map (ZFSet.pair q n), HitP q n r p) P.P := by
        ext p; simp only [P₀, ZFSet.mem_sep]; exact and_congr_right fun hp ↦ (and_iff_right hp).symm
      rw [hsub]; exact sep_mem_of_definable hHit_d3 hPm
    have hP₀_cnt : IsCountableIn M.carrier P₀ := by
      have hqn_cnt : IsCountableIn M.carrier (ZFSet.prod M₀ ZFSet.omega.{u}) :=
        isCountableIn_prod hM₀m hωm hM₀cnt isCountableIn_omega
      let slice (pr : ZFSet.{u}) := ZFSet.sep (fun p ↦ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
        pr = ZFSet.pair q n ∧ ∃ r ∈ apply K_map pr, HitP q n r p) P₀
      have hslice_def : Definable2 M.carrier fun pr S ↦ S = slice pr := by
        have hd : Definable2 M.carrier fun pr S ↦ ∀ p ∈ M.carrier, p ∈ S ↔
            p ∈ P₀ ∧ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
              pr = ZFSet.pair q n ∧ ∃ r ∈ apply K_map pr,
              p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
              ∃ r' ∈ Q.P, Q.Le r r' ∧
                ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                  ZFSet.pair x r' ∈ apply F_map q := by
          zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
        exact hd.of_iff fun ρ hρ ↦ by
          have hsm : slice (ρ 0) ∈ M.carrier := by
            have hd1 : Definable1 M.carrier fun p ↦ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
                ρ 0 = ZFSet.pair q n ∧ ∃ r ∈ apply K_map (ρ 0),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                    ZFSet.pair x r' ∈ apply F_map q := by
              have _ := hρ 0
              zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
            have heq : slice (ρ 0) = ZFSet.sep (fun p ↦ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
                ρ 0 = ZFSet.pair q n ∧ ∃ r ∈ apply K_map (ρ 0),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                    ZFSet.pair x r' ∈ apply F_map q) P₀ := by
              ext p; simp only [slice, ZFSet.mem_sep]
              refine and_congr_right fun hp ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
                exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦
                exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun hpP ↦
                and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ ⟨fun hm ↦ ⟨_, check_mem Q.one_mem
                  (pair_mem (trans hPm hpP) (trans hωm hn)), rfl, hm⟩,
                  fun ⟨_, _, he, hm⟩ ↦ he ▸ hm⟩
            rw [heq]; exact sep_mem_of_definable hd1 hP₀_mem
          have hiff_mem : ∀ p, p ∈ slice (ρ 0) ↔
              p ∈ P₀ ∧ ∃ q ∈ M₀, ∃ n ∈ ZFSet.omega.{u},
                ρ 0 = ZFSet.pair q n ∧ ∃ r ∈ apply K_map (ρ 0),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n) ∧
                    ZFSet.pair x r' ∈ apply F_map q := fun p ↦ by
            rw [ZFSet.mem_sep]
            refine and_congr_right fun _ ↦ exists_congr fun q ↦ and_congr_right fun _ ↦
              exists_congr fun n ↦ and_congr_right fun hn ↦ and_congr_right fun _ ↦
              exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun hpP ↦
              and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦ ⟨fun hm ↦ ⟨_, check_mem Q.one_mem
                (pair_mem (trans hPm hpP) (trans hωm hn)), rfl, hm⟩,
                fun ⟨_, _, he, hm⟩ ↦ he ▸ hm⟩
          refine ⟨fun hall ↦ ZFSet.ext fun p ↦ ?_, fun he p _ ↦ by
            rw [he]; exact hiff_mem p⟩
          by_cases hp : p ∈ M.carrier
          · exact (hall p hp).trans (hiff_mem p).symm
          · exact ⟨fun h ↦ (hp (trans (hρ 1) h)).elim, fun h ↦ (hp (trans hsm h)).elim⟩
      have hslice_cnt : ∀ pr ∈ ZFSet.prod M₀ ZFSet.omega.{u},
          IsCountableIn M.carrier (slice pr) := by
        intro pr hpr
        obtain ⟨q, hq, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
        obtain ⟨q₁, _, n₁, _, heq, hKsub₁, -, -⟩ := hKdef (ZFSet.pair q n) hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        have hKC := (mem_ctbl hQm).mp (apply_mem_codomain hKf hpr)
        let f_def : Definable2 M.carrier fun r p ↦ HitP q n r p :=
          hHit_def q n (trans hM₀m hq) (trans hωm hn)
        let S_pair := ZFSet.pairSep (fun r p ↦ HitP q n r p)
          (apply K_map (ZFSet.pair q n)) P₀
        have hSm : S_pair ∈ M.carrier := pairSep_mem f_def hKC.1 hP₀_mem
        have hSf : IsFunction S_pair := ⟨fun z hz ↦ by
            obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
          fun r p₁ p₂ h₁ h₂ ↦ by
            obtain ⟨hrK, -, hp₁⟩ := Filling.pair_mem_pairSep.mp h₁
            obtain ⟨-, -, hp₂⟩ := Filling.pair_mem_pairSep.mp h₂
            exact hHit_uniq q hq n hn r (hKsub₁ hrK) p₁ p₂ hp₁ hp₂⟩
        have hsurj : slice (ZFSet.pair q n) ⊆ ran S_pair := by
          intro p hp
          obtain ⟨hpP₀, q', hq', n', hn', heq, r, hrK, hhit⟩ := ZFSet.mem_sep.mp hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          exact mem_ran.mpr ⟨r, Filling.pair_mem_pairSep.mpr ⟨hrK, hpP₀, hhit⟩⟩
        have hdom_sub : dom S_pair ⊆ apply K_map (ZFSet.pair q n) := fun r hr ↦ by
          obtain ⟨p, hp⟩ := mem_dom.mp hr; exact (Filling.pair_mem_pairSep.mp hp).1
        have hdom_cnt := isCountableIn_of_subset (dom_mem hSm) hKC.1 hdom_sub hKC.2.2
        have hS_func : ZFSet.IsFunc (dom S_pair) (ran S_pair) S_pair :=
          ⟨fun z hz ↦ by
              obtain ⟨r, p, rfl⟩ := hSf.1 z hz
              exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨p, hz⟩, mem_ran.mpr ⟨r, hz⟩⟩,
           fun r hr ↦ by
              obtain ⟨p, hp⟩ := mem_dom.mp hr
              exact ⟨p, hp, fun p' hp' ↦ hSf.2 r p' p hp' hp⟩⟩
        have hsm : slice (ZFSet.pair q n) ∈ M.carrier := by
          have _ := trans hM₀m hq; have _ := trans hωm hn
          have hd1 : Definable1 M.carrier fun p ↦ ∃ q' ∈ M₀, ∃ n' ∈ ZFSet.omega.{u},
              ZFSet.pair q n = ZFSet.pair q' n' ∧ ∃ r ∈ apply K_map (ZFSet.pair q n),
              HitP q' n' r p := by
            have hd2 : Definable1 M.carrier fun p ↦ ∃ q' ∈ M₀, ∃ n' ∈ ZFSet.omega.{u},
                ZFSet.pair q n = ZFSet.pair q' n' ∧ ∃ r ∈ apply K_map (ZFSet.pair q n),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n') ∧
                    ZFSet.pair x r' ∈ apply F_map q' := by
              zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
            exact hd2.of_iff fun ρ _ ↦ exists_congr fun q' ↦ and_congr_right fun _ ↦
              exists_congr fun n' ↦ and_congr_right fun hn' ↦ and_congr_right fun _ ↦
              exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun hpP ↦
              and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
              and_congr_right fun _ ↦ ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
                fun hm ↦ ⟨_, check_mem Q.one_mem
                  (pair_mem (trans hPm hpP) (trans hωm hn')), rfl, hm⟩⟩
          exact sep_mem_of_definable hd1 hP₀_mem
        exact isCountableIn_of_subset hsm (ran_mem hSm) hsurj
          (countable_range (dom_mem hSm) hdom_cnt hSm hS_func)
      obtain ⟨e, hem, hef, hedef⟩ := exists_selector_of_definable hdom_qn (powersetIn_mem hP₀_mem)
        hslice_def fun pr hpr ↦ by
          obtain ⟨q, hq, n, hn, rfl⟩ := ZFSet.mem_prod.mp hpr
          have _ := trans hM₀m hq; have _ := trans hωm hn
          have hsm : slice (ZFSet.pair q n) ∈ M.carrier := by
            have hd1 : Definable1 M.carrier fun p ↦ ∃ q' ∈ M₀, ∃ n' ∈ ZFSet.omega.{u},
                ZFSet.pair q n = ZFSet.pair q' n' ∧ ∃ r ∈ apply K_map (ZFSet.pair q n),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n') ∧
                    ZFSet.pair x r' ∈ apply F_map q' := by
              zfdef [CapturePatterns.le_def Q, hcpn_def, def_app, app_mem]
            have heq : slice (ZFSet.pair q n) =
                ZFSet.sep (fun p ↦ ∃ q' ∈ M₀, ∃ n' ∈ ZFSet.omega.{u},
                ZFSet.pair q n = ZFSet.pair q' n' ∧ ∃ r ∈ apply K_map (ZFSet.pair q n),
                p ∈ P.P ∧ (∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ Q.Le r s) ∧
                ∃ r' ∈ Q.P, Q.Le r r' ∧
                  ∃ x ∈ M.carrier, x = check Q.one (ZFSet.pair p n') ∧
                    ZFSet.pair x r' ∈ apply F_map q') P₀ := by
              ext p; simp only [slice, ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun q' ↦ and_congr_right fun _ ↦
                exists_congr fun n' ↦ and_congr_right fun hn' ↦ and_congr_right fun _ ↦
                exists_congr fun r ↦ and_congr_right fun _ ↦ and_congr_right fun hpP ↦
                and_congr_right fun _ ↦ exists_congr fun r' ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ ⟨fun hm ↦ ⟨_, check_mem Q.one_mem
                  (pair_mem (trans hPm hpP) (trans hωm hn')), rfl, hm⟩,
                  fun ⟨_, _, he, hm⟩ ↦ he ▸ hm⟩
            rw [heq]; exact sep_mem_of_definable hd1 hP₀_mem
          exact ⟨slice (ZFSet.pair q n), (mem_powersetIn hP₀_mem).mpr ⟨hsm, ZFSet.sep_subset⟩, rfl⟩
      have hP₀_sub : P₀ ⊆ ZFSet.sUnion (ran e) := by
        intro p hp
        obtain ⟨_, q, hq, n, hn, r, hrK, hhit⟩ := ZFSet.mem_sep.mp hp
        have hpr : ZFSet.pair q n ∈ ZFSet.prod M₀ ZFSet.omega.{u} :=
          ZFSet.pair_mem_prod.mpr ⟨hq, hn⟩
        have hps : p ∈ slice (ZFSet.pair q n) :=
          ZFSet.mem_sep.mpr ⟨hp, q, hq, n, hn, rfl, r, hrK, hhit⟩
        exact ZFSet.mem_sUnion.mpr ⟨slice (ZFSet.pair q n),
          mem_ran.mpr ⟨ZFSet.pair q n, hedef _ hpr ▸ graph hef hpr⟩, hps⟩
      exact isCountableIn_of_subset hP₀_mem (sUnion_mem (ran_mem hem)) hP₀_sub
        (isCountableIn_sUnion_of_isCountableIn (ran_mem hem)
          (countable_range hdom_qn hqn_cnt hem hef) fun S hS ↦ by
            obtain ⟨pr, hpr⟩ := mem_ran.mp hS
            have hprD := (ZFSet.pair_mem_prod.mp (hef.1 hpr)).1
            have hSeq : S = slice pr := by
              rw [← apply_eq_of_mem (isFunction_of_isFunc hef) hpr]; exact hedef pr hprD
            exact hSeq ▸ hslice_cnt pr hprD)
    -- Every `(p, s) ∈ A` has `p ∈ P₀`.
    have hA_dom_sub : ∀ p s, ZFSet.pair p s ∈ A → p ∈ P₀ := by
      intro p s hpsA
      obtain ⟨hpP, hsQ⟩ := mem_b3Prod.mp (hAanti.1 hpsA)
      obtain ⟨d, hdD, hds⟩ := hD_dense s hsQ
      obtain ⟨q, hqM₀, s₁, hs₁Q, hs₁d, hs₁q⟩ := hM₀max d hdD
      have hs₁s : Q.Le s₁ s := hs₁d.trans hds
      obtain ⟨G, hG, hs₁G⟩ := exists_generic M Q hs₁Q
      have hsG := hG.upward hs₁G hsQ hs₁s
      have hqG := hG.upward hs₁G (hM₀anti.1 hqM₀) hs₁q
      obtain ⟨hσm, hσf⟩ := hFdef q hqM₀
      obtain ⟨hσm', hσN⟩ := hnice_name _ hσm
      let ρσ : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then τ else if i = 1 then apply F_map q else ∅
      have hρσm : ∀ i, ρσ i ∈ M.carrier := fun | 0 => hτ_mem | 1 => hσm' | _ + 2 => empty_mem _
      have hρσN : ∀ i, IsName Q.P (ρσ i) := fun | 0 => hτ_name | 1 => hσN | _ + 2 => isName_empty _
      have htr := (forces_iff_forall_generic M Q φ_inj (hM₀anti.1 hqM₀) hρσm hρσN).mp
        hσf G hG hqG
      have hinj := (hφ_inj (M.extend Q hG).carrier (val G ∘ ρσ)
        fun i ↦ ⟨ρσ i, hρσm i, hρσN i, rfl⟩).mp htr
      simp only [Function.comp_apply, ρσ, ite_true,
        show (1 : ℕ) = 0 ↔ False by decide, ite_false] at hinj
      have hpτ : p ∈ val G τ := (hval_τ G hG p).mpr ⟨s, hsG, hpsA⟩
      obtain ⟨n, hpn, -⟩ := hinj.1.2 p hpτ
      have hnω : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hinj.1.1 hpn)).2
      obtain ⟨x, r', hxr', hr'G, hxv⟩ := mem_val.mp hpn
      have hσsub := ((mem_powersetIn (prod_mem hdomPm hQm)).mp hσm).2
      obtain ⟨hxm_d, hrm'⟩ := ZFSet.pair_mem_prod.mp (hσsub hxr')
      obtain ⟨y, hy⟩ := mem_dom.mp hxm_d
      obtain ⟨w, -, hxw⟩ := mem_check.mp hy
      have hx_eq : x = check Q.one w := (ZFSet.pair_inj.mp hxw).1
      rw [hx_eq, val_check hG.one_mem] at hxv
      subst hxv
      rw [hx_eq] at hxr'
      obtain ⟨r, hrG, hrs₁, hrr'⟩ := hG.directed hs₁G hr'G
      have hrR : r ∈ R_set q n := ZFSet.mem_sep.mpr
        ⟨hG.subset hrG, hrs₁.trans hs₁q, p, hpP,
         ⟨s, hsQ, hpsA, hrs₁.trans hs₁s⟩, r', hrm', hrr', hxr'⟩
      have hpr_qn : ZFSet.pair q n ∈ ZFSet.prod M₀ ZFSet.omega.{u} :=
        ZFSet.pair_mem_prod.mpr ⟨hqM₀, hnω⟩
      obtain ⟨q₁, _, n₁, _, heq, hKsub, -, hKmax⟩ := hKdef (ZFSet.pair q n) hpr_qn
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨k, hkK, t, htQ, htr, htk⟩ := hKmax r hrR
      obtain ⟨-, -, p₀, hp₀P, ⟨s₀, hs₀Q, hp₀s₀, hks₀⟩, r₀, hr₀Q, hkr₀, hp₀r₀⟩ :=
        ZFSet.mem_sep.mp (hKsub hkK)
      have htR : t ∈ R_set q n := ZFSet.mem_sep.mpr
        ⟨htQ, htk.trans (ZFSet.mem_sep.mp (hKsub hkK)).2.1, p, hpP,
         ⟨s, hsQ, hpsA, htr.trans (hrs₁.trans hs₁s)⟩, r', hrm', htr.trans hrr', hxr'⟩
      have hhit_p₀ : HitP q n k p₀ :=
        ⟨hp₀P, ⟨s₀, hs₀Q, hp₀s₀, hks₀⟩, r₀, hr₀Q, hkr₀, hp₀r₀⟩
      have hhit_p_t : HitP q n t p :=
        ⟨hpP, ⟨s, hsQ, hpsA, htr.trans (hrs₁.trans hs₁s)⟩, r', hrm', htr.trans hrr', hxr'⟩
      have hhit_p₀_t : HitP q n t p₀ :=
        ⟨hp₀P, ⟨s₀, hs₀Q, hp₀s₀, htk.trans hks₀⟩, r₀, hr₀Q, htk.trans hkr₀, hp₀r₀⟩
      have heq_p : p = p₀ := hHit_uniq q hqM₀ n hnω t htR p p₀ hhit_p_t hhit_p₀_t
      subst heq_p
      exact ZFSet.mem_sep.mpr ⟨hp₀P, q, hqM₀, n, hnω, k, hkK, hhit_p₀⟩
    -- Each fiber `F_p := { s ∈ Q.P | (p, s) ∈ A }` is an antichain of `Q`, hence countable.
    let fib (p : ZFSet.{u}) := ZFSet.sep (fun s ↦ ZFSet.pair p s ∈ A) Q.P
    have hfib_cnt : ∀ p ∈ P₀, IsCountableIn M.carrier (fib p) := fun p hp ↦ by
      have _ := trans hP₀_mem hp
      have hfm : fib p ∈ M.carrier := sep_mem_of_definable (by zfdef) hQm
      refine hQ (fib p) hfm
        ⟨fun _ hs ↦ (ZFSet.mem_sep.mp hs).1, fun s₁ hs₁ s₂ hs₂ hne ⟨s, hs, h₁, h₂⟩ ↦ ?_⟩
      have hpP₀ := (ZFSet.mem_sep.mp hp).1
      exact hAanti.2 _ (ZFSet.mem_sep.mp hs₁).2 _ (ZFSet.mem_sep.mp hs₂).2
        (fun h ↦ hne (ZFSet.pair_inj.mp h).2)
        ⟨ZFSet.pair p s, mem_b3Prod.mpr ⟨hpP₀, hs⟩,
          b3ProdPoset_le_iff.mpr ⟨hpP₀, hs, hpP₀, (ZFSet.mem_sep.mp hs₁).1,
            P.le_refl p hpP₀, h₁⟩,
          b3ProdPoset_le_iff.mpr ⟨hpP₀, hs, hpP₀, (ZFSet.mem_sep.mp hs₂).1,
            P.le_refl p hpP₀, h₂⟩⟩
    -- Therefore `A = ⋃_{p ∈ P₀} ({p} × fib p)` is countable in `M`, contradicting `hAunc`!
    let block (p : ZFSet.{u}) := ZFSet.sep (fun z ↦ ∃ s ∈ fib p, z = ZFSet.pair p s) A
    have hblock_def : Definable2 M.carrier fun p B ↦ B = block p := by
      have hd : Definable2 M.carrier fun p B ↦
          ∀ z ∈ M.carrier, z ∈ B ↔ z ∈ A ∧ ∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ z = ZFSet.pair p s := by
        zfdef
      exact hd.of_iff fun ρ hρ ↦ by
        have hbm : block (ρ 0) ∈ M.carrier := by
          have _ := hρ 0
          have h1 : Definable1 M.carrier fun z ↦
              ∃ s ∈ Q.P, ZFSet.pair (ρ 0) s ∈ A ∧ z = ZFSet.pair (ρ 0) s := by zfdef
          have heq : block (ρ 0) = ZFSet.sep (fun z ↦
              ∃ s ∈ Q.P, ZFSet.pair (ρ 0) s ∈ A ∧ z = ZFSet.pair (ρ 0) s) A := by
            ext z; simp only [block, fib, ZFSet.mem_sep, and_assoc]
          rw [heq]; exact sep_mem_of_definable h1 hAm
        have hiff_b : ∀ z, z ∈ block (ρ 0) ↔
            z ∈ A ∧ ∃ s ∈ Q.P, ZFSet.pair (ρ 0) s ∈ A ∧ z = ZFSet.pair (ρ 0) s := fun z ↦ by
          simp only [block, fib, ZFSet.mem_sep, and_assoc]
        refine ⟨fun hall ↦ ZFSet.ext fun z ↦ ?_, fun he z _ ↦ by
          rw [he]; exact hiff_b z⟩
        by_cases hz : z ∈ M.carrier
        · exact (hall z hz).trans (hiff_b z).symm
        · exact ⟨fun h ↦ (hz (trans (hρ 1) h)).elim, fun h ↦ (hz (trans hbm h)).elim⟩
    obtain ⟨eb, hebm, hebf, hebdef⟩ := exists_selector_of_definable hP₀_mem (powersetIn_mem hAm)
      hblock_def fun p hp ↦ by
        have _ := trans hP₀_mem hp
        have hbm : block p ∈ M.carrier := by
          have h1 : Definable1 M.carrier fun z ↦
              ∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ z = ZFSet.pair p s := by zfdef
          have heq : block p = ZFSet.sep (fun z ↦
              ∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ z = ZFSet.pair p s) A := by
            ext z; simp only [block, fib, ZFSet.mem_sep, and_assoc]
          rw [heq]; exact sep_mem_of_definable h1 hAm
        exact ⟨block p, (mem_powersetIn hAm).mpr ⟨hbm, ZFSet.sep_subset⟩, rfl⟩
    have hA_sub : A ⊆ ZFSet.sUnion (ran eb) := by
      intro z hz
      obtain ⟨p, hp, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hAanti.1 hz)
      have hpP₀ := hA_dom_sub p s hz
      have hzb : ZFSet.pair p s ∈ block p :=
        ZFSet.mem_sep.mpr ⟨hz, s, ZFSet.mem_sep.mpr ⟨hs, hz⟩, rfl⟩
      exact ZFSet.mem_sUnion.mpr ⟨block p,
        mem_ran.mpr ⟨p, hebdef p hpP₀ ▸ graph hebf hpP₀⟩, hzb⟩
    refine hAunc (isCountableIn_of_subset hAm (sUnion_mem (ran_mem hebm)) hA_sub
      (isCountableIn_sUnion_of_isCountableIn (ran_mem hebm)
        (countable_range hP₀_mem hP₀_cnt hebm hebf) fun B hB ↦ ?_))
    obtain ⟨p, hp⟩ := mem_ran.mp hB
    have hpP₀ := (ZFSet.pair_mem_prod.mp (hebf.1 hp)).1
    have hBeq : B = block p := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hebf) hp]; exact hebdef p hpP₀
    rw [hBeq]
    have _ := trans hP₀_mem hpP₀
    have hbm : block p ∈ M.carrier := by
      have h1 : Definable1 M.carrier fun z ↦
          ∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ z = ZFSet.pair p s := by zfdef
      have heq : block p = ZFSet.sep (fun z ↦
          ∃ s ∈ Q.P, ZFSet.pair p s ∈ A ∧ z = ZFSet.pair p s) A := by
        ext z; simp only [block, fib, ZFSet.mem_sep, and_assoc]
      rw [heq]; exact sep_mem_of_definable h1 hAm
    have hfm : fib p ∈ M.carrier := sep_mem_of_definable (by zfdef) hQm
    let proj_s := ZFSet.pairSep (fun z s ↦ z = ZFSet.pair p s) (block p) (fib p)
    have hp_m : proj_s ∈ M.carrier := pairSep_mem (by zfdef) hbm hfm
    have hp_f : ZFSet.IsFunc (block p) (fib p) proj_s :=
      ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨-, s, hs, rfl⟩ := ZFSet.mem_sep.mp hz
        exact ⟨s, Filling.pair_mem_pairSep.mpr ⟨hz, hs, rfl⟩,
          fun s' hs' ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp hs').2.2.symm).2⟩⟩
    obtain ⟨g, hgm, hg_inj⟩ := hfib_cnt p hpP₀
    let comp_g := ZFSet.pairSep (fun z n ↦ ZFSet.pair (apply proj_s z) n ∈ g)
      (block p) ZFSet.omega.{u}
    have hcg_m : comp_g ∈ M.carrier := pairSep_mem (by zfdef [def_app, app_mem]) hbm hωm
    have hcg_f : ZFSet.IsFunc (block p) ZFSet.omega.{u} comp_g :=
      ⟨Filling.pairSep_subset, fun z hz ↦ by
        have hsz := apply_mem_codomain hp_f hz
        obtain ⟨n, hn, hu⟩ := hg_inj.1.2 _ hsz
        exact ⟨n, Filling.pair_mem_pairSep.mpr ⟨hz, (ZFSet.pair_mem_prod.mp (hg_inj.1.1 hn)).2, hn⟩,
          fun n' hn' ↦ hu n' (Filling.pair_mem_pairSep.mp hn').2.2⟩⟩
    refine ⟨comp_g, hcg_m, hcg_f, fun z₁ hz₁ z₂ hz₂ n _ h₁ h₂ ↦ ?_⟩
    have hs₁ := apply_mem_codomain hp_f hz₁
    have hs₂ := apply_mem_codomain hp_f hz₂
    have heq_s := hg_inj.2 _ hs₁ _ hs₂ n (ZFSet.pair_mem_prod.mp (hg_inj.1.1
      (Filling.pair_mem_pairSep.mp h₁).2.2)).2
      (Filling.pair_mem_pairSep.mp h₁).2.2 (Filling.pair_mem_pairSep.mp h₂).2.2
    obtain ⟨-, s₁, hs₁f, rfl⟩ := ZFSet.mem_sep.mp hz₁
    obtain ⟨-, s₂, hs₂f, rfl⟩ := ZFSet.mem_sep.mp hz₂
    have ha₁ : apply proj_s (ZFSet.pair p s₁) = s₁ :=
      apply_eq_of_mem (isFunction_of_isFunc hp_f)
        (Filling.pair_mem_pairSep.mpr ⟨hz₁, hs₁f, rfl⟩)
    have ha₂ : apply proj_s (ZFSet.pair p s₂) = s₂ :=
      apply_eq_of_mem (isFunction_of_isFunc hp_f)
        (Filling.pair_mem_pairSep.mpr ⟨hz₂, hs₂f, rfl⟩)
    rw [ha₁, ha₂] at heq_s
    rw [heq_s]

/-- Dichotomy between Case 1 (`∀ k, HasCCC M (H.poset × C_k)`) and Case 2
(`∃ k, ∃ B ∈ positives M X k, ∀ G' ∋ B, ¬ HasCCC M[G'] H.poset`) for any
`CaptureBranch.Tall` tree in a model satisfying `TraceCCC`. -/
theorem tree_dichotomy_on_positives {hx : X ∈ M.carrier}
    (htr : TraceCCC M.carrier X)
    (H : Tall M.carrier Ω π) :
    (∀ k : ℕ, (hk : Positive M.carrier X (zfNat k) (tuples M.carrier X (zfNat k))) →
      HasCCC M.carrier (b3ProdPoset H.poset
        (positiveOrder hx (trans omega_mem (zfNat_mem_omega k)) hk))) ∨
    (∃ k : ℕ, ∃ hk : Positive M.carrier X (zfNat k) (tuples M.carrier X (zfNat k)),
      ∃ B ∈ positives M.carrier X (zfNat k),
        ∀ G', ∀ hG' : IsGeneric
            (positiveOrder hx (trans omega_mem (zfNat_mem_omega k)) hk) G',
          B ∈ G' →
          ¬ HasCCC (M.extend _ hG').carrier
            (H.poset.lift (subset_genericExtension _ hG'.one_mem))) := by
  by_cases h1 : ∀ k : ℕ, (hk : Positive M.carrier X (zfNat k) (tuples M.carrier X (zfNat k))) →
      HasCCC M.carrier (b3ProdPoset H.poset
        (positiveOrder hx (trans omega_mem (zfNat_mem_omega k)) hk))
  · exact .inl h1
  · push Not at h1
    obtain ⟨k, hk, hnot⟩ := h1
    have hQ := positiveOrder_ccc hx (zfNat_mem_omega k) hk htr
    obtain ⟨B, hBP, hforce⟩ := exists_cond_forcing_not_ccc_of_prod hQ hnot
    exact .inr ⟨k, hk, B, hBP, hforce⟩

/-! ### 2. Strengthened `no_tree_wide` accommodating Case 2 directly -/

/-- A tree-slot request `X` has been eliminated between `V` and `W` if either
`V` forced a generic branch (`CaptureBranch.Used`, Case 1) or no binary Souslin
tree in `W` admits a numbering by `decode V (aleph1In W) X` (Case 2 via
`CaptureBorelStep.case2_kills_tree`). -/
def TreeKilledStrong (V W : Set ZFSet.{u}) [TransitiveModel V] [TransitiveModel W]
    (X : ZFSet.{u}) : Prop :=
  Used V W X ∨
    ∀ S L, IsBinarySouslinTreeIn W S →
      Numbered W S L (decode V (aleph1In W) X) → False

/-- Wide tree-elimination theorem: serves both Case 1 (`CaptureBranch.Used`)
and Case 2 (`CaptureBorelStep.case2_kills_tree`) uniformly. -/
theorem no_tree_wide_strong (hit : ∀ X ∈ W, X ⊆ slots (aleph1In W) →
    ∃ V : Set ZFSet.{u}, ∃ _ : TransitiveModel V, V ⊆ W ∧ aleph1In W = aleph1In V ∧
      X ∈ V ∧ TreeKilledStrong V W X) : ¬ ExistsBinarySouslinTreeIn W := by
  rintro ⟨S, hSM, hS⟩
  obtain ⟨L, hL⟩ := exists_level_labels hSM hS
  obtain ⟨π, H⟩ := hL.numbered
  let X := encode (aleph1In W) π
  obtain ⟨V, _, hVW, ho, hXV, hkill⟩ := hit X (encode_mem aleph1In_mem H.table) encode_sub
  have hΩ : aleph1In W ∈ V := ho.symm ▸ aleph1In_mem
  have hd : Numbered W S L (decode V (aleph1In W) X) := by
    rw [← decode_eq hΩ hXV hVW]
    exact H.decoded
  rcases hkill with hused | hno
  · have hh := hd.tall.descend hVW ho (decode_mem hΩ hXV)
    have he : effective V (aleph1In V) X = decode V (aleph1In W) X := by
      rw [← ho, effective, ite_eq_left hh]
    have hfail {Ω τ : ZFSet.{u}} (P : CaptureGuides.Levels V Ω τ) (h₁ : Ω = aleph1In W)
        (h₂ : τ = decode V (aleph1In W) X) (G) (hg : IsGeneric (CaptureBranch.order P) G)
        (hg' : genericSet (CaptureBranch.order P) G ∈ W) : False := by
      subst Ω τ
      exact hd.destroys hg hg'
    obtain ⟨G, hg, hg'⟩ := hused
    exact hfail _ ho.symm he _ hg hg'
  · exact hno S L hS hd

end TopologyByExample.Forcing.CaptureWideModels
