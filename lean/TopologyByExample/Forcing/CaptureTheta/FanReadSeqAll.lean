/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadRec

/-!
# Lifting arbitrary `ω`-sequences of extension Borel sets to ground Cantor codes

We prove `exists_cantor_code_seq_of_read_table` for all arities `k : ℕ`:
- `k = 0`: delegates directly to `FanReadAllSeq.exists_cantor_code_seq_k0`.
- `k > 0`: selects countable-rank deterministic Cantor codes `(C_m, E_m, r_m)`
  in `M[G]`, builds a flat maximal-antichain decision table `(D_tab, Y_tab, E_tab)`
  in `M.carrier` via `exists_flat_antichain_table`, builds the recursion table `H`
  in `W₀` via `FanReadRec.exists_read_code_rec`, proves evaluation correctness by
  well-founded induction on `β = apply r_m s ∈ aleph1In M.carrier`, and sets
  `apply C_seq m := childCode W₀ (n + k) f_read D_tab Y_tab E_tab H (aleph1In M.carrier) m ∅`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration

variable {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X f_read z_n R : ZFSet.{u}} {n k : ℕ}

private theorem empty_mem_finSeqs_sa : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩

private theorem def_isCodeEval_sa {W : Set ZFSet.{u}} [TransitiveModel W] {m : ℕ} :
    Definable3 W fun C E r ↦
      ∃ α ∈ aleph1In W, IsCodeEval W (cantorRealsIn W) (zfNat m) C E α r := by
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hmv : zfNat.{u} m ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega m)
  have _ := aleph1In_mem (M := W)
  have hce := def_isCodeEval_pair hcr hmv
  have h : Definable3 W fun C E r ↦
      ∃ α ∈ aleph1In W, ∃ p ∈ W, ∃ q ∈ W,
        p = ZFSet.pair C E ∧ q = ZFSet.pair α r ∧
        ∃ C' ∈ W, ∃ E' ∈ W, ∃ α' ∈ W, ∃ r' ∈ W,
          p = ZFSet.pair C' E' ∧ q = ZFSet.pair α' r' ∧
          IsCodeEval W (cantorRealsIn W) (zfNat m) C' E' α' r' := by
    have hpm : ∀ a ∈ W, ∀ b ∈ W, ZFSet.pair a b ∈ W := fun _ ha _ hb ↦ pair_mem ha hb
    zfdef [hce, hpm]
  refine h.of_iff fun ρ hρ ↦ exists_congr fun α ↦ and_congr_right fun hα ↦ ?_
  constructor
  · rintro ⟨_, _, _, _, hp, hq, _, _, _, _, _, _, _, _, hp', hq', hce'⟩
    have h1 := ZFSet.pair_inj.mp (hp.symm.trans hp')
    have h2 := ZFSet.pair_inj.mp (hq.symm.trans hq')
    rwa [← h1.1, ← h1.2, ← h2.1, ← h2.2] at hce'
  · intro hce'
    have hαm : α ∈ W := TransitiveModel.trans aleph1In_mem hα
    exact ⟨ZFSet.pair (ρ 0) (ρ 1), pair_mem (hρ 0) (hρ 1),
      ZFSet.pair α (ρ 2), pair_mem hαm (hρ 2), rfl, rfl,
      ρ 0, hρ 0, ρ 1, hρ 1, α, hαm, ρ 2, hρ 2, rfl, rfl, hce'⟩

private theorem tag2_ne_0_sa {a : ZFSet.{u}} : ZFSet.pair (zfNat 2) a ≠ zfNat 0 := by
  intro h
  have : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) a := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [h] at this; exact ZFSet.notMem_empty _ this

private theorem tag2_ne_1_sa {a : ZFSet.{u}} : ZFSet.pair (zfNat 2) a ≠ zfNat 1 := by
  intro h
  have : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat 2) a := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  rw [h] at this
  have h0 : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using this
  exact ZFSet.notMem_empty (zfNat 2) (h0 ▸ ZFSet.mem_singleton.mpr rfl)

set_option linter.longDeclaration false in
/-- Given a ccc forcing poset `P`, a reading table `f_read ∈ W₀`
(`M.carrier ⊆ W₀ ⊆ M[G]`) reading `P.P` at `z_n ∈ (2^ω)^n` (`0 < n`), and
any internal sequence `R ∈ funsIn M[G] ω (borel M[G] X (zfNat k))`, builds an
internal `W₀`-sequence
`C_seq ∈ funsIn W₀ ω (powersetIn W₀ (codeBase (zfNat (n + k))))` of
deterministic Cantor codes evaluating in `W₀` such that for all `m ∈ ω` and
`y ∈ tuples M[G] X (zfNat k)`:
`y ∈ apply R m ↔ evalCodeOn M[G] (n + k) (apply C_seq m) (concatTuple n k z_n y)`. -/
theorem exists_cantor_code_seq_of_read_table
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀) (hn : 0 < n)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hW₀W : W₀ ⊆ (M.extend P hG).carrier)
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔
      evalCodeOn (M.extend P hG).carrier n (apply f_read q) z_n)
    (hz_W : z_n ∈ tuples (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat n))
    (hR : R ∈ funsIn (M.extend P hG).carrier ZFSet.omega.{u}
      (borel (M.extend P hG).carrier X (zfNat k))) :
    ∃ C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat (n + k)))),
      (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply C_seq m) B) ∧
      (∀ m ∈ ZFSet.omega.{u}, ∀ y ∈ tuples (M.extend P hG).carrier X (zfNat k),
        y ∈ apply R m ↔
          evalCodeOn (M.extend P hG).carrier (n + k) (apply C_seq m) (concatTuple n k z_n y)) := by
  by_cases hk0 : k = 0
  · subst hk0
    exact exists_cantor_code_seq_k0 hccc hMW₀ hX hXsub hn hG hW₀W hf_mem hf_func hf_ev hf_read
      hz_W hR
  have hk_pos : 0 < k := Nat.pos_of_ne_zero hk0
  let W := (M.extend P hG).carrier
  let l := n + k
  have hl_pos : 0 < l := Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)
  have hMW : M.carrier ⊆ W := hMW₀.trans hW₀W
  have hωM : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hω₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have hfsM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hωM
  have hfsW : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem hωW
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hXW : X ∈ W := hW₀W hX
  have hXsubW : X ⊆ cantorRealsIn W := fun r hr ↦ by
    obtain ⟨hrm, hrf⟩ := mem_cantorRealsIn.mp (hXsub hr)
    exact mem_cantorRealsIn.mpr ⟨hW₀W hrm, hrf⟩
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W := TransitiveModel.trans hωW hkw
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_as W₀ n
  have hcb_l : codeBase.{u} (zfNat l) ∈ W₀ := cbMem_as W₀ l
  have hpcb_l : powersetIn W₀ (codeBase (zfNat l)) ∈ W₀ := powersetIn_mem hcb_l
  have hcb_k_W : codeBase.{u} (zfNat k) ∈ W := cbMem_as W k
  have hcl_k_W : codeLabel (zfNat.{u} k) ∈ W := codeLabel_mem_as W k
  have hTc_W : tuples W (cantorRealsIn W) (zfNat k) ∈ W := tuples_mem _ hcrW _ hkv
  have hTx_W : tuples W X (zfNat k) ∈ W := tuples_mem _ hXW _ hkv
  have hcl_k_M : codeLabel (zfNat.{u} k) ∈ M.carrier := codeLabel_mem_as M.carrier k
  have ha1_M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ha1_W : aleph1In W ∈ W := aleph1In_mem
  have ha1_eq : aleph1In W = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hα_m : aleph1In M.carrier ∈ W₀ := hMW₀ ha1_M
  have hα_ord : (aleph1In M.carrier).IsOrdinal := isOrdinal_aleph1In
  let K := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
  let L := ZFSet.prod (codeLabel (zfNat.{u} k)) (aleph1In M.carrier)
  have hKm : K ∈ M.carrier := prod_mem hωM hfsM
  have hLm : L ∈ M.carrier := prod_mem hcl_k_M ha1_M
  have hKW₀ : K ∈ W₀ := hMW₀ hKm
  have hf_sub_l : ∀ q ∈ P.P, apply f_read q ⊆ codeBase (zfNat l) := fun q hq ↦
    ((mem_powersetIn hcb_n).mp (apply_mem_codomain hf_func hq)).2.trans (codeBase_mono_add n k)
  have hf_ev_l : ∀ q ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat l) (apply f_read q) B := fun q hq ↦ by
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    have hBp := hasEval_padRight hcr₀ k hB
    exact ⟨_, hasEval_mem_val hBp, hBp⟩
  have hf_read_l : ∀ q ∈ P.P, ∀ y ∈ tuples W X (zfNat k),
      q ∈ G ↔ evalCodeOn W l (apply f_read q) (concatTuple n k z_n y) := by
    intro q hq y hy
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    obtain ⟨BW, -, hBW⟩ := hasEval_cantor_lift hW₀W
      (apply_mem hf_mem (hMW₀ (TransitiveModel.trans P.P_mem hq))) hB
    have hy_cr := tuples_sub_cantor hXW hXsubW _ hkw hy
    have hcy : concatTuple n k z_n y ∈ tuples W (cantorRealsIn W) (zfNat l) :=
      concatTuple_mem_cantor (W := W) hz_W hy_cr
    rw [evalCodeOn_padRight k hBW hcy,
      dropLast_concatTuple (V := W) hcrW hz_W hy_cr, hf_read q hq]
  have hRk_pair := (mem_funsIn hωW (borel_mem _ hXW _ hkv)).mp hR
  have hRm : R ∈ W := hRk_pair.1
  have hRf : ZFSet.IsFunc ZFSet.omega.{u} (borel W X (zfNat k)) R := hRk_pair.2
  -- Step 1: Select countable-rank Cantor codes `(C_m, (E_m, r_m))` in `W` for each `m ∈ ω`.
  let codC := powersetIn W (codeBase (zfNat k))
  let codE := powersetIn W
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) (powersetIn W (tuples W (cantorRealsIn W) (zfNat k))))
  let codR := powersetIn W (ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In W))
  have hcodC : codC ∈ W := powersetIn_mem hcb_k_W
  have hcodE : codE ∈ W := powersetIn_mem (prod_mem hfsW (powersetIn_mem hTc_W))
  have hcodR : codR ∈ W := powersetIn_mem (prod_mem hfsW ha1_W)
  have hcodT : ZFSet.prod codC (ZFSet.prod codE codR) ∈ W :=
    prod_mem hcodC (prod_mem hcodE hcodR)
  have hdef_tr : Definable2 W fun m tr ↦
      ∃ C ∈ codC, ∃ E ∈ codE, ∃ r ∈ codR,
        tr = ZFSet.pair C (ZFSet.pair E r) ∧
        (∃ α ∈ aleph1In W, IsCodeEval W (cantorRealsIn W) (zfNat k) C E α r) ∧
        (∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y₁ ∈ codeLabel (zfNat k),
          ∀ y₂ ∈ codeLabel (zfNat k), ZFSet.pair s y₁ ∈ C → ZFSet.pair s y₂ ∈ C → y₁ = y₂) ∧
        (∃ A ∈ W, ZFSet.pair ∅ A ∈ E) ∧
        (∀ y ∈ W, y ∈ apply R m ↔ y ∈ apply E ∅ ∧ y ∈ tuples W X (zfNat k)) := by
    have _ := empty_mem W
    have hce_sa := def_isCodeEval_sa (W := W) (m := k)
    zfdef [hce_sa, def_app, app_mem]
  obtain ⟨T_tab, hTm, hTf, hTr⟩ := exists_selector_of_definable hωW hcodT hdef_tr fun m hm ↦ by
    have hBm : apply R m ∈ borel W X (zfNat k) := apply_mem_codomain hRf hm
    obtain ⟨C, hCm, A, -, hEv, hAe⟩ := exists_cantor_code_of_borel hXW hXsubW hk_pos hBm
    have hCsub := hEv.1
    have hdet := hEv.2.1
    obtain ⟨E, hEm, α, hαa1, r, hrm, hce, hd0, hEval⟩ := hasEval_countable_rank hEv
    have hEsub : E ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u})
        (powersetIn W (tuples W (cantorRealsIn W) (zfNat k))) := fun z hz ↦ by
      obtain ⟨s, B, rfl⟩ := hce.eFun.1 z hz
      have hsE : s ∈ dom E := mem_dom.mpr ⟨B, hz⟩
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node s hsE with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
      have hBe : B = apply E s := (apply_eq_of_mem hce.eFun hz).symm
      have hBb : B ∈ borel W (cantorRealsIn W) (zfNat k) := hBe ▸ hce.borel hcrW hkv hEm s hsE
      exact ZFSet.pair_mem_prod.mpr ⟨hsf,
        (mem_powersetIn hTc_W).mpr ⟨hBe ▸ apply_mem hEm (TransitiveModel.trans hfsW hsf),
          borel_sub hcrW hkv hBb⟩⟩
    have hrsub : r ⊆ ZFSet.prod (finSeqs ZFSet.omega.{u}) (aleph1In W) := fun z hz ↦ by
      obtain ⟨s, β, rfl⟩ := hce.rFun.1 z hz
      have hsE : s ∈ dom E := hce.dom_eq.symm ▸ mem_dom.mpr ⟨β, hz⟩
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node s hsE with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
      have hβe : β = apply r s := (apply_eq_of_mem hce.rFun hz).symm
      exact ZFSet.pair_mem_prod.mpr ⟨hsf, hβe ▸ (isOrdinal_aleph1In.isTransitive α hαa1
        (hce.rank_mem s hsE))⟩
    refine ⟨ZFSet.pair C (ZFSet.pair E r),
      ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn hcb_k_W).mpr ⟨hCm, hCsub⟩,
        ZFSet.pair_mem_prod.mpr ⟨(mem_powersetIn (prod_mem hfsW (powersetIn_mem hTc_W))).mpr
          ⟨hEm, hEsub⟩, (mem_powersetIn (prod_mem hfsW ha1_W)).mpr ⟨hrm, hrsub⟩⟩⟩,
      C, (mem_powersetIn hcb_k_W).mpr ⟨hCm, hCsub⟩,
      E, (mem_powersetIn (prod_mem hfsW (powersetIn_mem hTc_W))).mpr ⟨hEm, hEsub⟩,
      r, (mem_powersetIn (prod_mem hfsW ha1_W)).mpr ⟨hrm, hrsub⟩,
      rfl, ⟨α, hαa1, hce⟩,
      fun s _ y₁ _ y₂ _ h1 h2 ↦ hdet s y₁ y₂ h1 h2,
      let ⟨A0, hA0⟩ := mem_dom.mp hd0
      ⟨A0, by rw [← apply_eq_of_mem hce.eFun hA0]; exact apply_mem hEm (empty_mem W), hA0⟩,
      fun y _ ↦ by rw [← hAe, hEval, ZFSet.mem_inter]⟩
  -- Step 2: Flatten `F_flat ⊆ K × L` in `W` and pull a `P`-name `σ ∈ M.carrier`.
  let F_flat := ZFSet.sep (fun p ↦
    ∃ m ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u},
    ∃ lbl ∈ codeLabel (zfNat k), ∃ β ∈ aleph1In M.carrier,
      p = ZFSet.pair (ZFSet.pair m s) (ZFSet.pair lbl β) ∧
      ∃ C ∈ codC, ∃ E ∈ codE, ∃ r ∈ codR,
        apply T_tab m = ZFSet.pair C (ZFSet.pair E r) ∧
        (∃ A ∈ W, ZFSet.pair s A ∈ E) ∧ ZFSet.pair s lbl ∈ C ∧ ZFSet.pair s β ∈ r)
    (ZFSet.prod K L)
  have hFm : F_flat ∈ W := sep_mem_of_definable (by
    have _ := hMW hKm; have _ := hMW hLm; have _ := hMW ha1_M
    zfdef [def_app, app_mem]) (prod_mem (hMW hKm) (hMW hLm))
  have hF_uniq : ∀ x ∈ K, ∀ y₁ ∈ L, ∀ y₂ ∈ L,
      ZFSet.pair x y₁ ∈ F_flat → ZFSet.pair x y₂ ∈ F_flat → y₁ = y₂ := by
    intro x _ y₁ _ y₂ _ h1 h2
    obtain ⟨m₁, hm₁, s₁, hs₁, l₁, hl₁, β₁, -, he1, C₁, hC₁p, E₁, -, r₁, -, ht1, -, hC1m, hr1m⟩ :=
      (ZFSet.mem_sep.mp h1).2
    obtain ⟨m₂, -, s₂, -, l₂, hl₂, β₂, -, he2, C₂, -, E₂, -, r₂, -, ht2, -, hC2m, hr2m⟩ :=
      (ZFSet.mem_sep.mp h2).2
    have hx_p := ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp he1).1.symm.trans (ZFSet.pair_inj.mp he2).1)
    have hy1 := (ZFSet.pair_inj.mp he1).2
    have hy2 := (ZFSet.pair_inj.mp he2).2
    have := hx_p.1; subst this; have := hx_p.2; subst this
    have ht := ZFSet.pair_inj.mp (ht1.symm.trans ht2)
    have ht' := ZFSet.pair_inj.mp ht.2
    have := ht.1; subst this; have := ht'.1; subst this; have := ht'.2; subst this
    obtain ⟨C', -, E', -, r', -, ht', ⟨α, -, hce⟩, hdet, -, -⟩ := hTr m₁ hm₁
    have hte := ZFSet.pair_inj.mp (ht1.symm.trans ht')
    have hte' := ZFSet.pair_inj.mp hte.2
    have := hte.1; subst this; have := hte'.1; subst this; have := hte'.2; subst this
    have hle := hdet s₁ hs₁ l₁ hl₁ l₂ hl₂ hC1m hC2m
    have hbe := hce.rFun.2 s₁ β₁ β₂ hr1m hr2m
    rw [hy1, hy2, hle, hbe]
  obtain ⟨σ, hσm, hσN, hσval⟩ := hFm
  obtain ⟨D_tab, hDM, Y_tab, hYM, E_tab, hEM, hDp, -, hEj, hDf, hDhit⟩ :=
    exists_flat_antichain_table hccc hKm hLm hσm hσN
  -- Step 3: Build the `W₀` recursion table `H` along `aleph1In M.carrier`.
  have hDW₀ : D_tab ∈ W₀ := hMW₀ hDM
  have hYW₀ : Y_tab ∈ W₀ := hMW₀ hYM
  have hEW₀ : E_tab ∈ W₀ := hMW₀ hEM
  have hDP : ∀ x ∈ K, apply D_tab x ⊆ P.P := fun x hx ↦ ((mem_powersetIn P.P_mem).mp (hDp x hx)).2
  obtain ⟨H, hHm, hHf, hH_func, hH_ev, hH_eval⟩ :=
    exists_read_code_rec hn hk_pos hMW₀ hα_m hα_ord hf_mem hDW₀ hYW₀ hEW₀ hf_sub_l hf_ev_l hDP hEj
  -- Helper: forward soundness from `D_tab x ∩ G` to `F_flat`.
  have hsound_G : ∀ m ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ q ∈ apply D_tab (ZFSet.pair m s), q ∈ G →
      ZFSet.pair (ZFSet.pair m s) (apply (apply Y_tab (ZFSet.pair m s)) q) ∈ F_flat := by
    intro m hm s hs q hq hqG
    have hxK : ZFSet.pair m s ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩
    have hxM : ZFSet.pair m s ∈ M.carrier := TransitiveModel.trans hKm hxK
    have h_yL : apply (apply Y_tab (ZFSet.pair m s)) q ∈ L := by
      -- Pull from `hDf` directly via `truth_mem`.
      have hfm_q := hDf _ hxK q hq
      have hmem := (truth_mem hG (check_mem P.one_mem (pair_mem hxM
        (apply_mem (apply_mem hYM hxM) (TransitiveModel.trans (apply_mem hDM hxM) hq)))) hσm
        (isName_check P.one_mem_P _) hσN).mpr ⟨q, hqG, hfm_q⟩
      rw [val_check hG.one_mem _, hσval] at hmem
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hmem).1).2
    have hfm_q := hDf _ hxK q hq
    have hmem := (truth_mem hG (check_mem P.one_mem (pair_mem hxM
      (TransitiveModel.trans hLm h_yL))) hσm (isName_check P.one_mem_P _) hσN).mpr ⟨q, hqG, hfm_q⟩
    rwa [val_check hG.one_mem _, hσval] at hmem
  -- Step 4: Well-founded induction on `β ∈ aleph1In M.carrier`.
  have hind : ∀ β ∈ aleph1In M.carrier, ∀ m ∈ ZFSet.omega.{u},
      ∀ C ∈ codC, ∀ E ∈ codE, ∀ r ∈ codR,
        apply T_tab m = ZFSet.pair C (ZFSet.pair E r) →
      ∀ s ∈ dom E, ZFSet.pair s β ∈ r →
      ∀ y ∈ tuples W X (zfNat k),
        evalCodeOn W l (apply (apply H β) (ZFSet.pair m s)) (concatTuple n k z_n y) ↔
          y ∈ apply E s := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ m hm C hCp E hEp r hRp hTm_eq s hsE hsr y hy
      have hβm : β ∈ W₀ := TransitiveModel.trans hα_m hβ
      have hrm : restrict H β ∈ W₀ := restrict_mem hHm hβm
      obtain ⟨C', -, E', -, r', -, hTm', ⟨α, hαa1, hce⟩, hdet, -, -⟩ := hTr m hm
      have hte := ZFSet.pair_inj.mp (hTm_eq.symm.trans hTm')
      have hte' := ZFSet.pair_inj.mp hte.2
      have := hte.1; subst this; have := hte'.1; subst this; have := hte'.2; subst this
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node s hsE with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (((mem_powersetIn hcb_k_W).mp hCp).2 h)).1
      have hxK : ZFSet.pair m s ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, hsf⟩
      have hy_cr : y ∈ tuples W (cantorRealsIn W) (zfNat k) :=
        tuples_sub_cantor hXW hXsubW _ hkw hy
      have hcy : concatTuple n k z_n y ∈ tuples W (cantorRealsIn W) (zfNat l) :=
        concatTuple_mem_cantor (W := W) hz_W hy_cr
      have hchild_iff : ∀ s' ∈ finSeqs ZFSet.omega.{u},
          (∀ A, ZFSet.pair s' A ∈ E → ∀ β', ZFSet.pair s' β' ∈ r → β' ∈ β) →
          (evalCodeOn W l (childCode W₀ l f_read D_tab Y_tab E_tab (restrict H β) β m s')
            (concatTuple n k z_n y) ↔ s' ∈ dom E ∧ y ∈ apply E s') := by
        intro s' hs'f hlt
        have hx'K : ZFSet.pair m s' ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, hs'f⟩
        have hx'W₀ : ZFSet.pair m s' ∈ W₀ := TransitiveModel.trans hKW₀ hx'K
        have hch_sp := childCode_spec hl_pos hf_mem
          (fun q hq ↦ hf_sub_l q (hDP _ hx'K hq)) (fun q hq ↦ hf_ev_l q (hDP _ hx'K hq))
          (apply_mem hDW₀ hx'W₀) (apply_mem hYW₀ hx'W₀) (apply_mem hEW₀ hx'W₀)
          hrm hβm (TransitiveModel.trans hω₀ hm) (TransitiveModel.trans (hMW₀ hfsM) hs'f)
          (hEj _ hx'K)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβ hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact ((mem_powersetIn hcb_l).mp (apply_mem_codomain (hH_func β' hβ'a) hx'K)).2)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβ hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact hH_ev β' hβ'a _ hx'K)
        rw [hch_sp.2.2.2 W hW₀W _ hcy]
        constructor
        · rintro ⟨q, hqD, lbl', β', hβ'β, hYq, hfq, hHev⟩
          have hqG : q ∈ G := (hf_read_l q (hDP _ hx'K hqD) y hy).mpr hfq
          have hmemF := hsound_G m hm s' hs'f q hqD hqG
          rw [hYq] at hmemF
          obtain ⟨_, _, _, _, _, _, _, -, heqF, _, _, E'', -, r'', -, htF, hs'E'', _, hs'r''⟩ :=
            (ZFSet.mem_sep.mp hmemF).2
          have hx_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1
          have hy_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2
          have := hx_eq.1; subst this; have := hx_eq.2; subst this
          have := hy_eq.1; subst this; have := hy_eq.2; subst this
          have ht_eq := ZFSet.pair_inj.mp (hTm_eq.symm.trans htF)
          have ht_eq' := ZFSet.pair_inj.mp ht_eq.2
          have := ht_eq.1; subst this; have := ht_eq'.1; subst this; have := ht_eq'.2; subst this
          have hβ'a := hα_ord.isTransitive β hβ hβ'β
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β] at hHev
          have hs'dom : s' ∈ dom E := let ⟨A', hA'⟩ := hs'E''; mem_dom.mpr ⟨A', hA'.2⟩
          exact ⟨hs'dom, (ih β' hβ'β hβ'a m hm C hCp E hEp r hRp hTm_eq
            s' hs'dom hs'r'' y hy).mp hHev⟩
        · rintro ⟨hs'E, hys'⟩
          obtain ⟨A', hA'⟩ := mem_dom.mp hs'E
          obtain ⟨β', hs'β'⟩ := mem_dom.mp (hce.dom_eq.symm ▸ hs'E)
          have hβ'β : β' ∈ β := hlt A' hA' β' hs'β'
          have hβ'a := hα_ord.isTransitive β hβ hβ'β
          have hlbl_ex : ∃ lbl ∈ codeLabel (zfNat k), ZFSet.pair s' lbl ∈ C := by
            rcases hce.node s' hs'E with ⟨i, hi, j, hj, b, hb, hC', _⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
            · exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                  ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
                 i, hi, j, hj, b, hb, rfl⟩)), hC'⟩
            · exact ⟨zfNat 0, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), hC'⟩
            · exact ⟨zfNat 1, ZFSet.mem_union.mpr
                (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))), hC'⟩
          obtain ⟨lbl, hlbl, hC'lbl⟩ := hlbl_ex
          have hmemF : ZFSet.pair (ZFSet.pair m s') (ZFSet.pair lbl β') ∈ F_flat :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨hx'K, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩⟩,
              m, hm, s', hs'f, lbl, hlbl, β', hβ'a, rfl,
              C, hCp, E, hEp, r, hRp, hTm_eq,
              ⟨A', by
                rw [← apply_eq_of_mem hce.eFun hA']
                exact apply_mem ((mem_powersetIn (prod_mem hfsW (powersetIn_mem hTc_W))).mp hEp).1
                  (TransitiveModel.trans hfsW hs'f), hA'⟩, hC'lbl, hs'β'⟩
          obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx'K G hG (by simpa [hσval] using hF_uniq _ hx'K)
            (ZFSet.pair lbl β') (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩)
            (by rwa [hσval])
          refine ⟨q, hqD, lbl, β', hβ'β, hYq, (hf_read_l q (hDP _ hx'K hqD) y hy).mp hqG, ?_⟩
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β]
          exact (ih β' hβ'β hβ'a m hm C hCp E hEp r hRp hTm_eq s' hs'E hs'β' y hy).mpr hys'
      have hβ_eq : apply r s = β := apply_eq_of_mem hce.rFun hsr
      have hget_q : ∀ lbl ∈ codeLabel (zfNat k), ZFSet.pair s lbl ∈ C →
          ∃ q ∈ apply D_tab (ZFSet.pair m s), q ∈ G ∧
            apply (apply Y_tab (ZFSet.pair m s)) q = ZFSet.pair lbl β := fun lbl hlbl hC' ↦ by
        have hmemF : ZFSet.pair (ZFSet.pair m s) (ZFSet.pair lbl β) ∈ F_flat :=
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxK, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩⟩,
            m, hm, s, hsf, lbl, hlbl, β, hβ, rfl,
            C, hCp, E, hEp, r, hRp, hTm_eq,
            let ⟨As, hAs⟩ := mem_dom.mp hsE
            ⟨As, by
              rw [← apply_eq_of_mem hce.eFun hAs]
              exact apply_mem ((mem_powersetIn (prod_mem hfsW (powersetIn_mem hTc_W))).mp hEp).1
                (TransitiveModel.trans hfsW hsf), hAs⟩, hC', hsr⟩
        exact hDhit _ hxK G hG (by simpa [hσval] using hF_uniq _ hxK) (ZFSet.pair lbl β)
          (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩) (by rwa [hσval])
      rw [hH_eval W hW₀W β hβ m hm s hsf _ hcy]
      constructor
      · rintro ⟨q, hqD, hfq, hdisj⟩
        have hqG : q ∈ G := (hf_read_l q (hDP _ hxK hqD) y hy).mpr hfq
        have hmemF := hsound_G m hm s hsf q hqD hqG
        rcases hdisj with ⟨hY0, hnot⟩ | ⟨hY1, j, hj, hevj⟩ | ⟨i, hik, j, b, hY2, hcyl⟩
        · rw [hY0] at hmemF
          obtain ⟨_, _, _, _, _, _, _, -, heqF, _, _, E'', -, r'', -, htF, _, hC0, _⟩ :=
            (ZFSet.mem_sep.mp hmemF).2
          have hx_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1
          have hy_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2
          have := hx_eq.1; subst this; have := hx_eq.2; subst this
          have := hy_eq.1; subst this; have := hy_eq.2; subst this
          have ht_eq := ZFSet.pair_inj.mp (hTm_eq.symm.trans htF)
          have ht_eq' := ZFSet.pair_inj.mp ht_eq.2
          have := ht_eq.1; subst this; have := ht_eq'.1; subst this; have := ht_eq'.2; subst this
          obtain ⟨_, -, _, -, _, -, ht'', -, hdetC, -, -⟩ := hTr m hm
          have hte2 := ZFSet.pair_inj.mp (hTm_eq.symm.trans ht'')
          rcases hce.node s hsE with ⟨i, hi, j', hj', b', hb', hC2, _⟩ | ⟨_, hs0E, hr0, hEs⟩ |
              ⟨hC1, _⟩
          · exact (tag2_ne_0_sa (hdetC s hsf _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj', hb'⟩⟩⟩,
               i, hi, j', hj', b', hb', rfl⟩)))
              (zfNat 0) (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))
              (hte2.1 ▸ hC2) (hte2.1 ▸ hC0))).elim
          · have hlt0 : ∀ A, ZFSet.pair (snocSeq s (zfNat 0)) A ∈ E →
                ∀ β', ZFSet.pair (snocSeq s (zfNat 0)) β' ∈ r → β' ∈ β := fun _ _ β' hβ' ↦ by
              rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact hr0
            rw [hchild_iff _ (snocSeq_mem_finSeqs hsf (zfNat_mem_omega 0)) hlt0] at hnot
            rw [hEs, CaptureTraces.mem_neg]
            exact ⟨hy_cr, fun hy0 ↦ hnot ⟨hs0E, hy0⟩⟩
          · have := zfNat_injective (hdetC s hsf (zfNat 0)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) (zfNat 1)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_singleton.mpr rfl)))) (hte2.1 ▸ hC0) (hte2.1 ▸ hC1)); omega
        · rw [hY1] at hmemF
          obtain ⟨_, _, _, _, _, _, _, -, heqF, _, _, E'', -, r'', -, htF, _, hC1, _⟩ :=
            (ZFSet.mem_sep.mp hmemF).2
          have hx_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1
          have hy_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2
          have := hx_eq.1; subst this; have := hx_eq.2; subst this
          have := hy_eq.1; subst this; have := hy_eq.2; subst this
          have ht_eq := ZFSet.pair_inj.mp (hTm_eq.symm.trans htF)
          have ht_eq' := ZFSet.pair_inj.mp ht_eq.2
          have := ht_eq.1; subst this; have := ht_eq'.1; subst this; have := ht_eq'.2; subst this
          obtain ⟨_, -, _, -, _, -, ht'', -, hdetC, -, -⟩ := hTr m hm
          have hte2 := ZFSet.pair_inj.mp (hTm_eq.symm.trans ht'')
          rcases hce.node s hsE with ⟨i, hi, j', hj', b', hb', hC2, _⟩ | ⟨hC0, _⟩ | ⟨_, hsn, hEs⟩
          · exact (tag2_ne_1_sa (hdetC s hsf _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj', hb'⟩⟩⟩,
               i, hi, j', hj', b', hb', rfl⟩)))
              (zfNat 1) (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_singleton.mpr rfl)))) (hte2.1 ▸ hC2) (hte2.1 ▸ hC1))).elim
          · have := zfNat_injective (hdetC s hsf (zfNat 0)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) (zfNat 1)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_singleton.mpr rfl)))) (hte2.1 ▸ hC0) (hte2.1 ▸ hC1)); omega
          · have hltj : ∀ A, ZFSet.pair (snocSeq s j) A ∈ E →
                ∀ β', ZFSet.pair (snocSeq s j) β' ∈ r → β' ∈ β := fun _ _ β' hβ' ↦ by
              rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact (hsn j hj).2
            rw [hchild_iff _ (snocSeq_mem_finSeqs hsf hj) hltj] at hevj
            rw [hEs, ZFSet.mem_sep]
            exact ⟨hy_cr, j, hj, hevj.2⟩
        · rw [hY2] at hmemF
          obtain ⟨_, _, _, _, _, _, _, -, heqF, _, _, E'', -, r'', -, htF, _, hC2, _⟩ :=
            (ZFSet.mem_sep.mp hmemF).2
          have hx_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1
          have hy_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2
          have := hx_eq.1; subst this; have := hx_eq.2; subst this
          have := hy_eq.1; subst this; have := hy_eq.2; subst this
          have ht_eq := ZFSet.pair_inj.mp (hTm_eq.symm.trans htF)
          have ht_eq' := ZFSet.pair_inj.mp ht_eq.2
          have := ht_eq.1; subst this; have := ht_eq'.1; subst this; have := ht_eq'.2; subst this
          obtain ⟨_, -, _, -, _, -, ht'', -, hdetC, -, -⟩ := hTr m hm
          have hte2 := ZFSet.pair_inj.mp (hTm_eq.symm.trans ht'')
          have hlbl2 : ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair (zfNat j) (zfNat b)))
              ∈ codeLabel (zfNat k) := ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
              ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hik,
                ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega b⟩⟩⟩,
             zfNat i, zfNat_mem_iff.mpr hik, zfNat j, zfNat_mem_omega j,
             zfNat b, zfNat_mem_omega b, rfl⟩))
          rcases hce.node s hsE with ⟨i', hi', j', hj', b', hb', hC2', hEs⟩ | ⟨hC0, _⟩ | ⟨hC1, _⟩
          · have heq := hdetC s hsf _ hlbl2 _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hj', hb'⟩⟩⟩,
               i', hi', j', hj', b', hb', rfl⟩))) (hte2.1 ▸ hC2) (hte2.1 ▸ hC2')
            have hp1 := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heq).2
            have hp2 := ZFSet.pair_inj.mp hp1.2
            rw [hEs, cylSet, ZFSet.mem_sep]
            refine ⟨hy_cr, ?_⟩
            rw [← hp1.1, ← hp2.1, ← hp2.2]
            rwa [apply_concatTuple_add' hik] at hcyl
          · exact (tag2_ne_0_sa (hdetC s hsf _ hlbl2 (zfNat 0)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) (hte2.1 ▸ hC2)
              (hte2.1 ▸ hC0))).elim
          · exact (tag2_ne_1_sa (hdetC s hsf _ hlbl2 (zfNat 1)
              (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_singleton.mpr rfl)))) (hte2.1 ▸ hC2) (hte2.1 ▸ hC1))).elim
      · intro hyEs
        rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC2, hEs⟩ | ⟨hC0, hs0E, hr0, hEs⟩ |
            ⟨hC1, hsn, hEs⟩
        · have hlbl2 : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat k) :=
            ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
               i, hi, j, hj, b, hb, rfl⟩))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl2 hC2
          obtain ⟨im, rfl⟩ :=
            mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hi)
          obtain ⟨jm, rfl⟩ := mem_omega_iff.mp hj
          obtain ⟨bm, rfl⟩ := mem_omega_iff.mp hb
          have hik : im < k := zfNat_mem_iff.mp hi
          rw [hEs, cylSet, ZFSet.mem_sep] at hyEs
          refine ⟨q, hqD, (hf_read_l q (hDP _ hxK hqD) y hy).mp hqG,
            .inr (.inr ⟨im, hik, jm, bm, hYq, ?_⟩)⟩
          rw [apply_concatTuple_add' hik]; exact hyEs.2
        · obtain ⟨q, hqD, hqG, hYq⟩ := hget_q (zfNat 0)
            (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))) hC0
          have hlt0 : ∀ A, ZFSet.pair (snocSeq s (zfNat 0)) A ∈ E →
              ∀ β', ZFSet.pair (snocSeq s (zfNat 0)) β' ∈ r → β' ∈ β := fun _ _ β' hβ' ↦ by
            rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact hr0
          rw [hEs, CaptureTraces.mem_neg] at hyEs
          refine ⟨q, hqD, (hf_read_l q (hDP _ hxK hqD) y hy).mp hqG, .inl ⟨hYq, ?_⟩⟩
          rw [hchild_iff _ (snocSeq_mem_finSeqs hsf (zfNat_mem_omega 0)) hlt0]
          exact fun ⟨_, hm⟩ ↦ hyEs.2 hm
        · obtain ⟨q, hqD, hqG, hYq⟩ := hget_q (zfNat 1)
            (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))
            hC1
          rw [hEs, ZFSet.mem_sep] at hyEs
          obtain ⟨-, j, hj, hyj⟩ := hyEs
          have hltj : ∀ A, ZFSet.pair (snocSeq s j) A ∈ E →
              ∀ β', ZFSet.pair (snocSeq s j) β' ∈ r → β' ∈ β := fun _ _ β' hβ' ↦ by
            rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact (hsn j hj).2
          refine ⟨q, hqD, (hf_read_l q (hDP _ hxK hqD) y hy).mp hqG, .inr (.inl ⟨hYq, j, hj, ?_⟩)⟩
          rw [hchild_iff _ (snocSeq_mem_finSeqs hsf hj) hltj]
          exact ⟨(hsn j hj).1, hyj⟩
  -- Step 5: Set `apply C_seq m := childCode ... H (aleph1In M.carrier) m ∅`.
  have hdef_Cseq : Definable2 W₀ fun m C ↦
      IsChildPred W₀ l f_read D_tab Y_tab E_tab (ZFSet.pair H (aleph1In M.carrier))
        (ZFSet.pair m ∅) C := by
    have hdef_ch : Definable3 W₀ (IsChildPred W₀ l f_read D_tab Y_tab E_tab) :=
      def_childCode_rel (W₀ := W₀) hl_pos hf_mem hDW₀ hYW₀ hEW₀
    have _ := pair_mem hHm hα_m
    have _ := empty_mem W₀
    have _ : ∀ a ∈ W₀, ∀ b ∈ W₀, ZFSet.pair a b ∈ W₀ := fun _ ha _ hb ↦ pair_mem ha hb
    zfdef [hdef_ch]
  have hCseq_sp : ∀ m ∈ ZFSet.omega.{u},
      let C := childCode W₀ l f_read D_tab Y_tab E_tab H (aleph1In M.carrier) m ∅
      C ∈ W₀ ∧ C ⊆ codeBase (zfNat l) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat l) C B) ∧
      ∀ y ∈ tuples W X (zfNat k),
        y ∈ apply R m ↔ evalCodeOn W l C (concatTuple n k z_n y) := by
    intro m hm
    have hxK : ZFSet.pair m ∅ ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, empty_mem_finSeqs_sa⟩
    have hxW₀ : ZFSet.pair m ∅ ∈ W₀ := TransitiveModel.trans hKW₀ hxK
    have hsp := childCode_spec hl_pos hf_mem
      (fun q hq ↦ hf_sub_l q (hDP _ hxK hq)) (fun q hq ↦ hf_ev_l q (hDP _ hxK hq))
      (apply_mem hDW₀ hxW₀) (apply_mem hYW₀ hxW₀) (apply_mem hEW₀ hxW₀)
      hHm hα_m (TransitiveModel.trans hω₀ hm) (empty_mem W₀) (hEj _ hxK)
      (fun β' hβ' ↦ ((mem_powersetIn hcb_l).mp (apply_mem_codomain (hH_func β' hβ') hxK)).2)
      (fun β' hβ' ↦ hH_ev β' hβ' _ hxK)
    refine ⟨hsp.1, hsp.2.1, hsp.2.2.1, fun y hy ↦ ?_⟩
    obtain ⟨C, hCp, E, hEp, r, hRp, hTm_eq, ⟨α, hαa1, hce⟩, -, ⟨A0, hA0⟩, hReq⟩ := hTr m hm
    have hcy : concatTuple n k z_n y ∈ tuples W (cantorRealsIn W) (zfNat l) :=
      concatTuple_mem_cantor (W := W) hz_W (tuples_sub_cantor hXW hXsubW _ hkw hy)
    rw [hsp.2.2.2 W hW₀W _ hcy]
    have hRm_iff : y ∈ apply R m ↔ y ∈ apply E ∅ := by
      have := hReq y (TransitiveModel.trans hTx_W hy)
      rwa [and_iff_left hy] at this
    rw [hRm_iff]
    constructor
    · intro hy0
      have h0E : ∅ ∈ dom E := mem_dom.mpr ⟨A0, hA0.2⟩
      obtain ⟨β', h0β'⟩ := mem_dom.mp (hce.dom_eq.symm ▸ h0E)
      have hβ'a : β' ∈ aleph1In M.carrier := by
        rw [← ha1_eq, ← apply_eq_of_mem hce.rFun h0β']
        exact isOrdinal_aleph1In.isTransitive α hαa1 (hce.rank_mem ∅ h0E)
      have hlbl_ex : ∃ lbl ∈ codeLabel (zfNat k), ZFSet.pair ∅ lbl ∈ C := by
        rcases hce.node ∅ h0E with ⟨i, hi, j, hj, b, hb, hC', _⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
        · exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
              ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
             i, hi, j, hj, b, hb, rfl⟩)), hC'⟩
        · exact ⟨zfNat 0, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), hC'⟩
        · exact ⟨zfNat 1, ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))), hC'⟩
      obtain ⟨lbl, hlbl, hC'lbl⟩ := hlbl_ex
      have hmemF : ZFSet.pair (ZFSet.pair m ∅) (ZFSet.pair lbl β') ∈ F_flat :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxK, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩⟩,
          m, hm, ∅, empty_mem_finSeqs_sa, lbl, hlbl, β', hβ'a, rfl,
          C, hCp, E, hEp, r, hRp, hTm_eq, ⟨A0, hA0.1, hA0.2⟩, hC'lbl, h0β'⟩
      obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hxK G hG (by simpa [hσval] using hF_uniq _ hxK)
        (ZFSet.pair lbl β')
        (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) (by rwa [hσval])
      exact ⟨q, hqD, lbl, β', hβ'a, hYq, (hf_read_l q (hDP _ hxK hqD) y hy).mp hqG,
        (hind β' hβ'a m hm C hCp E hEp r hRp hTm_eq ∅ h0E h0β' y hy).mpr hy0⟩
    · rintro ⟨q, hqD, lbl', β', hβ'a, hYq, hfq, hHev⟩
      have hqG : q ∈ G := (hf_read_l q (hDP _ hxK hqD) y hy).mpr hfq
      have hmemF := hsound_G m hm ∅ empty_mem_finSeqs_sa q hqD hqG
      rw [hYq] at hmemF
      obtain ⟨_, _, _, _, _, _, _, -, heqF, _, _, E'', -, r'', -, htF, h0E'', _, h0r''⟩ :=
        (ZFSet.mem_sep.mp hmemF).2
      have hx_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1
      have hy_eq := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2
      have := hx_eq.1; subst this; have := hx_eq.2; subst this
      have := hy_eq.1; subst this; have := hy_eq.2; subst this
      have ht_eq := ZFSet.pair_inj.mp (hTm_eq.symm.trans htF)
      have ht_eq' := ZFSet.pair_inj.mp ht_eq.2
      have := ht_eq.1; subst this; have := ht_eq'.1; subst this; have := ht_eq'.2; subst this
      have h0dom : ∅ ∈ dom E := let ⟨A', hA'⟩ := h0E''; mem_dom.mpr ⟨A', hA'.2⟩
      exact (hind β' hβ'a m hm C hCp E hEp r hRp hTm_eq ∅ h0dom h0r'' y hy).mp hHev
  have hCseq_eq : ∀ m ∈ ZFSet.omega.{u}, ∀ D ∈ W₀,
      (∀ w ∈ W₀, w ∈ D ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat l) ∧ ∃ j ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat l),
            ((∃ a ∈ apply D_tab (ZFSet.pair m ∅), ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m ∅) ∧
              ∃ h ∈ W₀, ∃ β ∈ W₀, ZFSet.pair H (aleph1In M.carrier) = ZFSet.pair h β ∧
                ((∃ lbl ∈ W₀, ∃ β' ∈ β, apply (apply Y_tab (ZFSet.pair m ∅)) a = ZFSet.pair lbl β' ∧
                    ∃ P_a ∈ W₀,
                      (apply f_read a ⊆ codeBase (zfNat l) ∧
                       apply (apply h β') (ZFSet.pair m ∅) ⊆ codeBase (zfNat l) ∧
                       P_a = pairInterCode W₀ l (apply f_read a)
                         (apply (apply h β') (ZFSet.pair m ∅))) ∧
                      ZFSet.pair t y ∈ P_a) ∨
                 ((¬ ∃ lbl ∈ W₀, ∃ β' ∈ β,
                     apply (apply Y_tab (ZFSet.pair m ∅)) a = ZFSet.pair lbl β') ∧
                    ZFSet.pair t y ∈ emptyCode W₀ l))) ∨
             ((¬ ∃ a ∈ apply D_tab (ZFSet.pair m ∅),
                 ZFSet.pair a j ∈ apply E_tab (ZFSet.pair m ∅)) ∧
                ZFSet.pair t y ∈ emptyCode W₀ l)) ∧
            w = ZFSet.pair (consSeq j t) y)) →
      D = childCode W₀ l f_read D_tab Y_tab E_tab H (aleph1In M.carrier) m ∅ := by
    intro m hm D hDm hrel
    have hxK : ZFSet.pair m ∅ ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, empty_mem_finSeqs_sa⟩
    have hxW₀ : ZFSet.pair m ∅ ∈ W₀ := TransitiveModel.trans hKW₀ hxK
    exact (childCode_eq_of_rel hl_pos hf_mem
      (fun q hq ↦ hf_sub_l q (hDP _ hxK hq)) (fun q hq ↦ hf_ev_l q (hDP _ hxK hq))
      (apply_mem hDW₀ hxW₀) (apply_mem hYW₀ hxW₀) (apply_mem hEW₀ hxW₀)
      hHm hα_m (TransitiveModel.trans hω₀ hm) (empty_mem W₀) (hEj _ hxK)
      (fun β' hβ' ↦ ((mem_powersetIn hcb_l).mp (apply_mem_codomain (hH_func β' hβ') hxK)).2)
      (fun β' hβ' ↦ hH_ev β' hβ' _ hxK) hDm).mp hrel
  obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable hω₀ hpcb_l hdef_Cseq
    fun m hm ↦ by
      have hxK : ZFSet.pair m ∅ ∈ K := ZFSet.pair_mem_prod.mpr ⟨hm, empty_mem_finSeqs_sa⟩
      have hxW₀ : ZFSet.pair m ∅ ∈ W₀ := TransitiveModel.trans hKW₀ hxK
      obtain ⟨hCm, hCsub, -, -⟩ := hCseq_sp m hm
      refine ⟨childCode W₀ l f_read D_tab Y_tab E_tab H (aleph1In M.carrier) m ∅,
        (mem_powersetIn hcb_l).mpr ⟨hCm, hCsub⟩,
        (childCode_eq_of_rel hl_pos hf_mem
          (fun q hq ↦ hf_sub_l q (hDP _ hxK hq)) (fun q hq ↦ hf_ev_l q (hDP _ hxK hq))
          (apply_mem hDW₀ hxW₀) (apply_mem hYW₀ hxW₀) (apply_mem hEW₀ hxW₀)
          hHm hα_m (TransitiveModel.trans hω₀ hm) (empty_mem W₀) (hEj _ hxK)
          (fun β' hβ' ↦ ((mem_powersetIn hcb_l).mp (apply_mem_codomain (hH_func β' hβ') hxK)).2)
          (fun β' hβ' ↦ hH_ev β' hβ' _ hxK) hCm).mpr rfl⟩
  refine ⟨C_seq, (mem_funsIn hω₀ hpcb_l).mpr ⟨hCsm, hCsf⟩,
    fun m hm ↦ ?_, fun m hm y hy ↦ ?_⟩
  · have heq := hCseq_eq m hm _ (apply_mem hCsm (TransitiveModel.trans hω₀ hm)) (hCsr m hm)
    rw [heq]; exact (hCseq_sp m hm).2.2.1
  · have heq := hCseq_eq m hm _ (apply_mem hCsm (TransitiveModel.trans hω₀ hm)) (hCsr m hm)
    rw [heq]; exact (hCseq_sp m hm).2.2.2 y hy

end TopologyByExample.Forcing.CaptureTheta
