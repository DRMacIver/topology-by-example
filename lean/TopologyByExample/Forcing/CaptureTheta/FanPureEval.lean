/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FamilyLimits
public import TopologyByExample.Forcing.CaptureRank.Boolean

/-!
# Pure evaluation transfer for lifted ultrafilter families

This file supplies the core forcing-stability lemmas needed to discharge
`ReadTupleTower.fan_step`'s `hcode_nonpos`, `hcode_pos`, and `hquot`:

1. `value_large_children` and `value_neg_large_children`: pure truth
   `CaptureRank.Value F (At E) s t` (and its negation) always passes to a
   `F.fan s`-large set of immediate successors `snoc s j`.
2. `familyLift_large_transfer_zero` and `familyLift_large_transfer_pos`:
   if in `W₀` every `t ∈ B` has a `F₀.fan v`-large set of `j ∈ ω` with
   `t ∈ apply R j`, then for a lifted family `F₁` in `W₁ ⊇ W₀` and a tuple
   `y ∈ tuples W₁ X k` obeying `hnonpos` over `W₀`, `evalCodeOn W₁ k C_B y`
   implies `Large (F₁.fan v) (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y)`.
3. `exists_hom_subtree`: using `CaptureFan.System.Stem.prune` and the
   transfer lemma above, below every `S ∈ F₁.poset.P` with stem `s` there is
   `S' ≤ S` with stem `s` on which `evalCodeOn W₁ k (code v) y` is constant for
   all `v ∈ S'` extending `s`.
4. `join_chain_descent`: ordinal descent along a `CaptureRank.Chain` for
   `CaptureRank.Add F₀ R` inside `F₁.poset.P`, turning a pure truth witness
   for a countable union into a tree extension witnessing one of the summands.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration Capture.Trace CaptureEvents CaptureFan CaptureRank
open CreatureQSet (lab definable_snoc snoc_mem_model)

/-! ### 1. Pure truth passes to large sets of children -/

private theorem def_evalCodeOn_fpe {W : Set ZFSet.{u}} [TransitiveModel W] (k : ℕ) :
    Definable2 W fun C u ↦ evalCodeOn W k C u := by
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hkv : zfNat.{u} k ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega k)
  have hdef_ev := def_hasEval (V := W) hcr hkv
  have h : Definable2 W fun C u ↦ ∃ C' ∈ W, C' = C ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat k) C' A ∧ u ∈ A := by
    zfdef [hdef_ev]
  exact h.of_iff fun ρ hρ ↦
    ⟨fun ⟨_, _, hC, A, hAm, hE, hu⟩ ↦ ⟨A, hAm, hC ▸ hE, hu⟩,
     fun ⟨A, hAm, hE, hu⟩ ↦ ⟨ρ 0, hρ 0, rfl, A, hAm, hE, hu⟩⟩

/-- If `Value F (At E) s t`, then a `F.fan s`-large set of children `snoc s j`
also satisfy `Value F (At E) (snoc s j) t`. -/
theorem value_large_children {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {E s t : ZFSet.{u}}
    (hv : Value F (At E) s t) :
    Large (F.fan s) (fun j ↦ Value F (At E) (snoc s j) t) := by
  obtain ⟨p, hp, hple, hstem, hoften⟩ := hv
  refine ⟨lab p s, hstem.2.2 s hstem.1 (fun _ h ↦ h), fun j hj ↦ ?_⟩
  obtain ⟨_, hsnoc⟩ := ZFSet.mem_sep.mp hj
  obtain ⟨hq, hst'⟩ := hstem.cone hp hsnoc (subset_snoc s j)
  exact ⟨_, hq.mem_left, hq.trans hple, hst',
    fun r hr hrq ↦ hoften r hr (hrq.trans hq)⟩

/-- If `¬ Value F (At E) s t`, then a `F.fan s`-large set of children `snoc s j`
also satisfy `¬ Value F (At E) (snoc s j) t`. -/
theorem value_neg_large_children {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {T E s t : ZFSet.{u}}
    (hT : T ∈ V) (he : Code F.poset T E) (ht : t ∈ T)
    (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hneg : ¬ Value F (At E) s t) :
    Large (F.fan s) (fun j ↦ ¬ Value F (At E) (snoc s j) t) := by
  have hop := (value_opposite hT he ht hs).mpr hneg
  obtain ⟨a, ha, hall⟩ := value_large_children hop
  refine ⟨a, ha, fun j hj ↦ ?_⟩
  have hjo : j ∈ ZFSet.omega.{u} :=
    ((mem_powersetIn omega_mem).mp ((F.ultra s hs).sub ha)).2 hj
  exact (value_opposite hT he ht (snoc_mem_finSeqs hs hjo)).mp (hall j hj)

/-- Helper: `Large U Q` is equivalent to `ZFSet.sep Q ω ∈ U` whenever
`U` is an ultrafilter and `sep Q ω ∈ V`. -/
theorem large_iff_sep_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {U : ZFSet.{u}} (hU : Narrow.IsUltra V U) {Q : ZFSet.{u} → Prop}
    (hsep : ZFSet.sep Q ZFSet.omega.{u} ∈ V) :
    Large U Q ↔ ZFSet.sep Q ZFSet.omega.{u} ∈ U := by
  have hp : ZFSet.sep Q ZFSet.omega.{u} ∈ powersetIn V ZFSet.omega.{u} :=
    (mem_powersetIn omega_mem).mpr ⟨hsep, ZFSet.sep_subset⟩
  refine ⟨fun ⟨a, ha, hall⟩ ↦ (hU.ultra _ hp).resolve_right fun hcomp ↦ ?_,
    fun h ↦ ⟨_, h, fun _ hj ↦ (ZFSet.mem_sep.mp hj).2⟩⟩
  obtain ⟨j, _, _, hj⟩ := hU.unbounded _ (hU.inter _ ha _ hcomp) ∅ ZFSet.omega_zero
  obtain ⟨hja, hjc⟩ := ZFSet.mem_inter.mp hj
  have hjw : j ∈ ZFSet.omega.{u} := ((mem_powersetIn omega_mem).mp (hU.sub ha)).2 hja
  exact (ZFSet.mem_sdiff.mp hjc).2 (ZFSet.mem_sep.mpr ⟨hjw, hall j hja⟩)

/-! ### 2. `familyLift_large_transfer` -/

private theorem cbMem_fpe (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

/-- Convert any `ω`-sequence `R ∈ funsIn W₀ ω (borel W₀ X (zfNat k))` (`0 < k`)
to an internal `W₀`-sequence of deterministic Cantor codes whose traces on
`tuples W₀ X (zfNat k)` agree with `apply R j`. -/
theorem exists_cantor_codes_for_seq {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X R : ZFSet.{u}} {k : ℕ}
    (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀) (hk : 0 < k)
    (hR : R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat k))) :
    ∃ C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k))),
      ∀ j ∈ ZFSet.omega.{u}, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply C_seq j) A ∧
        A ∩ tuples W₀ X (zfNat k) = apply R j := by
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb : codeBase.{u} (zfNat k) ∈ W₀ := cbMem_fpe W₀ k
  have hpcb : powersetIn W₀ (codeBase (zfNat k)) ∈ W₀ := powersetIn_mem hcb
  have hTx : tuples W₀ X (zfNat k) ∈ W₀ := tuples_mem _ hX _ hkv
  have hBk : borel W₀ X (zfNat k) ∈ W₀ := borel_mem _ hX _ hkv
  obtain ⟨hRm, hRf⟩ := (mem_funsIn omega_mem hBk).mp hR
  have hdef : Definable2 W₀ fun j D ↦
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat k) D A ∧
        ∀ u ∈ W₀, u ∈ apply R j ↔ u ∈ A ∧ u ∈ tuples W₀ X (zfNat k) := by
    zfdef [def_hasEval hcr hkv, def_app, app_mem]
  obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable omega_mem hpcb hdef fun j hj ↦ by
    obtain ⟨D, hDm, A, hAb, hDA, hAe⟩ :=
      exists_cantor_code_of_borel hX hXsub hk (apply_mem_codomain hRf hj)
    have hAm : A ∈ W₀ := TransitiveModel.trans (borel_mem _ hcr _ hkv) hAb
    exact ⟨D, (mem_powersetIn hcb).mpr ⟨hDm, hDA.1⟩, A, hAm, hDA, fun u _ ↦ by
      rw [← hAe, ZFSet.mem_inter]⟩
  refine ⟨C_seq, (mem_funsIn omega_mem hpcb).mpr ⟨hCsm, hCsf⟩, fun j hj ↦ ?_⟩
  obtain ⟨A, hAm, hDA, hiff⟩ := hCsr j hj
  refine ⟨A, hAm, hDA, ZFSet.ext fun u ↦ ?_⟩
  by_cases hu : u ∈ W₀
  · rw [ZFSet.mem_inter]; exact (hiff u hu).symm
  · exact ⟨fun h' ↦ (hu (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h').2)).elim,
      fun h' ↦ (hu (TransitiveModel.trans
        (apply_mem hRm (TransitiveModel.trans omega_mem hj)) h')).elim⟩

set_option linter.longDeclaration false in
/-- Transfer `U₀`-largeness from `W₀` to `W₁` at base arity `n = 0`:
if `B ⊆ { t | Large (fanAt U₀ v) (fun j ↦ t ∈ apply R j) }` in `W₀`, then for
any `y ∈ tuples W₁ X k` obeying `hnonpos`, `evalCodeOn W₁ k C_B y` implies
`Large (liftUltraOfPairs W₁ y (pairOfUltraC W₀ X (fanAt U₀ v) k) k)
  (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y)`. -/
theorem familyLift_large_transfer_zero
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {X S U₀ v R B C_B C_seq y : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : W₀ ⊆ W₁) (hBase : CaptureFrame.Base W₀ X S)
    (hXsub : X ⊆ cantorRealsIn W₀) (hsec : Sections W₀ X)
    (_hU₀m : U₀ ∈ W₀) (hU₀ : IsFamily W₀ U₀)
    (hMeas : ∀ t ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests W₀ X S) (fanAt U₀ t))
    (hk : 0 < k) (hv : v ∈ finSeqs ZFSet.omega.{u})
    (hR : R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat k)))
    (_hB : B ∈ borel W₀ X (zfNat k))
    (hsub : ∀ t ∈ tuples W₀ X (zfNat k), t ∈ B →
      Large (fanAt U₀ v) (fun j ↦ t ∈ apply R j))
    (hC_Bm : C_B ∈ W₀) (hB_ev : ∃ A_B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) C_B A_B ∧ A_B ∩ tuples W₀ X (zfNat k) = B)
    (hCs_mem : C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k))))
    (hCs_ev : ∀ j ∈ ZFSet.omega.{u}, ∃ A_j ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply C_seq j) A_j ∧
      A_j ∩ tuples W₀ X (zfNat k) = apply R j)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat k) C D →
      ¬ Positive W₀ X (zfNat k) D → ¬ evalCodeOn W₁ k C y)
    (hCBy : evalCodeOn W₁ k C_B y) :
    Large (liftUltraOfPairs W₁ y (pairOfUltraC W₀ X (fanAt U₀ v) k) k)
      (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y) := by
  have hX : X ∈ W₀ := hBase.mem_X
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem hkw
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcr₁ : cantorRealsIn W₁ ∈ W₁ := cantorRealsIn_mem
  have hcb_k : codeBase.{u} (zfNat k) ∈ W₀ := cbMem_fpe W₀ k
  have hpcb_k : powersetIn W₀ (codeBase (zfNat k)) ∈ W₀ := powersetIn_mem hcb_k
  have hX₁ : X ∈ W₁ := hW₀W₁ hX
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := fun r hr ↦ by
    obtain ⟨hm, hf⟩ := mem_cantorRealsIn.mp (hXsub hr)
    exact mem_cantorRealsIn.mpr ⟨hW₀W₁ hm, hf⟩
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hBphi : ZFSet.sep (fun t ↦ ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈ fanAt U₀ v)
      (tuples W₀ X (zfNat k)) ∈ borel W₀ X (zfNat k) :=
    borel_phi_mem hBase hsec (hU₀ v hv) (hMeas v hv) k hR
  obtain ⟨C_phi, hCphim, A_phi, hAphib, hCphi_ev, hCphi_eq⟩ :=
    exists_cantor_code_of_borel hX hXsub hk hBphi
  obtain ⟨A_B, -, hAB_ev, hAB_eq⟩ := hB_ev
  have hCpy : evalCodeOn W₁ k C_phi y := by
    refine evalCodeOn_mono_on_X hW₀W₁ hX hXsub hC_Bm hCphim hAB_ev hCphi_ev ?_ hnonpos hy_c hCBy
    intro t ht htA
    have htB : t ∈ B := hAB_eq ▸ ZFSet.mem_inter.mpr ⟨htA, ht⟩
    have hsep_m : ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈ W₀ := by
      have _ := TransitiveModel.trans (tuples_mem _ hX _ hkv) ht
      have _ := ((mem_funsIn omega_mem (borel_mem _ hX _ hkv)).mp hR).1
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) omega_mem
    have hmem_U : ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈ fanAt U₀ v :=
      (large_iff_sep_mem (hU₀ v hv) hsep_m).mp (hsub t ht htB)
    have htphi : t ∈ A_phi ∩ tuples W₀ X (zfNat k) :=
      hCphi_eq.symm ▸ ZFSet.mem_sep.mpr ⟨ht, hmem_U⟩
    exact (ZFSet.mem_inter.mp htphi).1
  have hpr_mem : ZFSet.pair C_seq C_phi ∈ pairOfUltraC W₀ X (fanAt U₀ v) k := by
    unfold pairOfUltraC
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hCs_mem, (mem_powersetIn hcb_k).mpr ⟨hCphim, hCphi_ev.1⟩⟩, ?_, ?_⟩
    · rw [unpack_pair]; intro j hj
      obtain ⟨Aj, hAjm, hAj, -⟩ := hCs_ev j hj
      exact ⟨Aj, hAjm, hAj⟩
    · rw [unpack_pair]
      refine ⟨A_phi, TransitiveModel.trans (borel_mem _ hcr₀ _ hkv) hAphib, hCphi_ev, fun t ht ↦ ?_⟩
      have h1 := congrArg (t ∈ ·) hCphi_eq
      rw [ZFSet.mem_inter, and_iff_left ht] at h1
      rw [Iff.of_eq h1, ZFSet.mem_sep, and_iff_right ht]
      have hse : ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} =
          ZFSet.sep (fun j ↦ evalCodeOn W₀ k (apply C_seq j) t) ZFSet.omega.{u} := by
        ext j; simp only [ZFSet.mem_sep]; refine and_congr_right fun hj ↦ ?_
        obtain ⟨Aj, hAjm, hAj, hAj_eq⟩ := hCs_ev j hj
        have h2 := congrArg (t ∈ ·) hAj_eq
        rw [ZFSet.mem_inter, and_iff_left ht] at h2
        exact ⟨fun htR ↦ ⟨Aj, hAjm, hAj, (Iff.of_eq h2).mpr htR⟩,
          fun ⟨Aj', _, hAj', htAj'⟩ ↦ (Iff.of_eq h2).mp (HasEval.unique hAj' hAj ▸ htAj')⟩
      rw [hse]
  let S_y := ZFSet.sep (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y) ZFSet.omega.{u}
  have hSym : S_y ∈ W₁ := by
    have _ : C_seq ∈ W₁ := hW₀W₁ ((mem_funsIn omega_mem hpcb_k).mp hCs_mem).1
    have _ : y ∈ W₁ := TransitiveModel.trans (tuples_mem _ hcr₁ _ (hW₀W₁ hkv)) hy_c
    have hdef_ev := def_evalCodeOn_fpe (W := W₁) k
    exact sep_mem_of_definable (by zfdef [hdef_ev, def_app, app_mem]) omega_mem
  refine ⟨S_y, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn omega_mem).mpr ⟨hSym, ZFSet.sep_subset⟩,
     ZFSet.pair C_seq C_phi, hpr_mem,
     fun j hj ↦ by rw [unpack_pair, ZFSet.mem_sep, and_iff_right hj],
     by rw [unpack_pair]; exact hCpy⟩,
    fun j hj ↦ (ZFSet.mem_sep.mp hj).2⟩

set_option linter.longDeclaration false in
/-- Transfer `U₀`-largeness from `W₀` (`M.carrier ⊆ W_base ⊆ W₀ = M[G]`) to
`W₁ ⊇ W₀` at positive arity `n > 0` (`k > 0`) using
`FanReadSeqAll.exists_cantor_code_seq_of_read_table` and
`DetCodeSub.exists_substFirstCode`. -/
theorem familyLift_large_transfer_pos
    {W_base W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W_base] [TransitiveModel W₀]
    [TransitiveModel W₁]
    {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    {X S U₀ f_read z_n z_nk v R B C_B C_seq y : ZFSet.{u}} {n k : ℕ}
    (hccc : HasCCC M.carrier P) (hMWb : M.carrier ⊆ W_base)
    (hG : IsGeneric P G) (hWbW₀ : W_base ⊆ W₀) (hW₀_eq : W₀ = (M.extend P hG).carrier)
    (hW₀W₁ : W₀ ⊆ W₁)
    (hBase : CaptureFrame.Base W_base X S)
    (hXsub : X ⊆ cantorRealsIn W_base) (hsec : Sections W_base X)
    (hU₀m : U₀ ∈ W_base) (hU₀ : IsFamily W_base U₀)
    (hMeas : ∀ t ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests W_base X S) (fanAt U₀ t))
    (hn : 0 < n) (hk : 0 < k) (hv : v ∈ finSeqs ZFSet.omega.{u})
    (hf_mem : f_read ∈ W_base)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W_base (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ D ∈ W_base, HasEval W_base (cantorRealsIn W_base) (zfNat n) (apply f_read q) D)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔ evalCodeOn W₀ n (apply f_read q) z_n)
    (hz_n : z_n ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n))
    (_hz_nk : z_nk ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (n + k)))
    (hconcat : concatTuple n k z_n y = z_nk)
    (hnonpos_0 : ∀ C D, C ∈ W_base → HasEval W_base X (zfNat n) C D →
      ¬ Positive W_base X (zfNat n) D → ¬ evalCodeOn W₀ n C z_n)
    (hcov_0 : ∀ A ∈ powersetIn W₀ ZFSet.omega.{u},
      ∃ R' ∈ funsIn W_base ZFSet.omega.{u} (borel W_base X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ W_base, ∃ D ∈ W_base, HasEval W_base (cantorRealsIn W_base) (zfNat n) C D ∧
            D ∩ tuples W_base X (zfNat n) = apply R' m ∧ evalCodeOn W₀ n C z_n)
    (hR : R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat k)))
    (_hB : B ∈ borel W₀ X (zfNat k))
    (hsub : ∀ t ∈ tuples W₀ X (zfNat k), t ∈ B →
      Large (fanAt (familyLift W₀ z_n (pairOfUltraFam W_base X U₀ n) n) v)
        (fun j ↦ t ∈ apply R j))
    (hC_Bm : C_B ∈ W₀) (hB_ev : ∃ A_B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) C_B A_B ∧ A_B ∩ tuples W₀ X (zfNat k) = B)
    (hCs_mem : C_seq ∈ funsIn W₀ ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat k))))
    (hCs_ev : ∀ j ∈ ZFSet.omega.{u}, ∃ A_j ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat k) (apply C_seq j) A_j ∧
      A_j ∩ tuples W₀ X (zfNat k) = apply R j)
    (hy : y ∈ tuples W₁ X (zfNat k))
    (hnonpos_1 : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat k) C D →
      ¬ Positive W₀ X (zfNat k) D → ¬ evalCodeOn W₁ k C y)
    (hCBy : evalCodeOn W₁ k C_B y) :
    Large (liftUltraOfPairs W₁ z_nk (pairOfUltraC W_base X (fanAt U₀ v) (n + k)) (n + k))
      (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y) := by
  have hX : X ∈ W_base := hBase.mem_X
  have hX₀ : X ∈ W₀ := hWbW₀ hX
  have hX₁ : X ∈ W₁ := hW₀W₁ hX₀
  have hXsub₀ : X ⊆ cantorRealsIn W₀ := hXsub.trans (cantorRealsIn_sub_of_subset hWbW₀)
  have hXsub₁ : X ⊆ cantorRealsIn W₁ := hXsub₀.trans (cantorRealsIn_sub_of_subset hW₀W₁)
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hnkw : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + k)
  have hnv : zfNat.{u} n ∈ W_base := TransitiveModel.trans (M := W_base) omega_mem hnw
  have hkv : zfNat.{u} k ∈ W_base := TransitiveModel.trans (M := W_base) omega_mem hkw
  have hnkv : zfNat.{u} (n + k) ∈ W_base := TransitiveModel.trans (M := W_base) omega_mem hnkw
  have hcr_b : cantorRealsIn W_base ∈ W_base := cantorRealsIn_mem
  have hcr₁ : cantorRealsIn W₁ ∈ W₁ := cantorRealsIn_mem
  have hcb_nk : codeBase.{u} (zfNat (n + k)) ∈ W_base := cbMem_fpe W_base (n + k)
  have hpcb_nk : powersetIn W_base (codeBase (zfNat (n + k))) ∈ W_base := powersetIn_mem hcb_nk
  have hcb_k : codeBase.{u} (zfNat k) ∈ W₀ := cbMem_fpe W₀ k
  have hpcb_k : powersetIn W₀ (codeBase (zfNat k)) ∈ W₀ := powersetIn_mem hcb_k
  have hy_c : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) :=
    tuples_sub_cantor hX₁ hXsub₁ _ hkw hy
  have hW_ext : W_base ⊆ (M.extend P hG).carrier := hW₀_eq ▸ hWbW₀
  have hR_ext : R ∈ funsIn (M.extend P hG).carrier ZFSet.omega.{u}
      (borel (M.extend P hG).carrier X (zfNat k)) := hW₀_eq ▸ hR
  have hz_ext : z_n ∈ tuples (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat n) := hW₀_eq ▸ hz_n
  have hfr_ext : ∀ q ∈ P.P, q ∈ G ↔
      evalCodeOn (M.extend P hG).carrier n (apply f_read q) z_n := by
    intro q hq; rw [hf_read q hq]
    have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ C x, evalCodeOn V₁ n C x ↔ evalCodeOn V₂ n C x := by
      intro V₁ V₂ _ _ he; subst he; intros; exact Iff.rfl
    exact htr W₀ (M.extend P hG).carrier hW₀_eq _ _
  -- Step 1: Lift `R` to a `W_base`-sequence `D_seq` of arity `n + k`.
  obtain ⟨D_seq, hDsm_p, hDs_ev, hDs_iff_ext⟩ :=
    exists_cantor_code_seq_of_read_table hccc hMWb hX hXsub hn hG hW_ext
      hf_mem hf_func hf_ev hfr_ext hz_ext hR_ext
  have hDs_iff : ∀ j ∈ ZFSet.omega.{u}, ∀ t ∈ tuples W₀ X (zfNat k),
      t ∈ apply R j ↔ evalCodeOn W₀ (n + k) (apply D_seq j) (concatTuple n k z_n t) := by
    intro j hj t ht
    have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ C x, evalCodeOn V₁ (n + k) C x ↔ evalCodeOn V₂ (n + k) C x := by
      intro V₁ V₂ _ _ he; subst he; intros; exact Iff.rfl
    exact (hDs_iff_ext j hj t (hW₀_eq ▸ ht)).trans
      (htr (M.extend P hG).carrier W₀ hW₀_eq.symm _ _)
  obtain ⟨hDsm, hDsf⟩ := (mem_funsIn omega_mem hpcb_nk).mp hDsm_p
  -- Step 2: Trace `D_seq` onto `tuples W_base X (n + k)` and apply `borel_phi_mem`.
  have hBnk_b : borel W_base X (zfNat (n + k)) ∈ W_base := borel_mem _ hX _ hnkv
  have hdef_R0 : Definable2 W_base fun j B' ↦
      ∃ A ∈ W_base, HasEval W_base (cantorRealsIn W_base) (zfNat (n + k)) (apply D_seq j) A ∧
        ∀ u ∈ W_base, u ∈ B' ↔ u ∈ A ∧ u ∈ tuples W_base X (zfNat (n + k)) := by
    have _ : tuples W_base X (zfNat (n + k)) ∈ W_base := tuples_mem _ hX _ hnkv
    zfdef [def_hasEval hcr_b hnkv, def_app (V := W_base), app_mem (V := W_base)]
  obtain ⟨R₀, hR₀m, hR₀f, hR₀r⟩ :=
    exists_selector_of_definable omega_mem hBnk_b hdef_R0 fun j hj ↦ by
    obtain ⟨A, hAm, hAE⟩ := hDs_ev j hj
    exact ⟨A ∩ tuples W_base X (zfNat (n + k)),
      HasEval.borel hX hnkv (hasEval_trace hX hXsub hAE),
      A, hAm, hAE, fun _ _ ↦ ZFSet.mem_inter⟩
  have hR₀_mem : R₀ ∈ funsIn W_base ZFSet.omega.{u} (borel W_base X (zfNat (n + k))) :=
    (mem_funsIn omega_mem hBnk_b).mpr ⟨hR₀m, hR₀f⟩
  have hBphi : ZFSet.sep (fun u ↦
      ZFSet.sep (fun j ↦ u ∈ apply R₀ j) ZFSet.omega.{u} ∈ fanAt U₀ v)
      (tuples W_base X (zfNat (n + k))) ∈ borel W_base X (zfNat (n + k)) :=
    borel_phi_mem hBase hsec (hU₀ v hv) (hMeas v hv) (n + k) hR₀_mem
  obtain ⟨D_phi, hDphim, A_phi, hAphib, hDphi_ev, hDphi_eq⟩ :=
    exists_cantor_code_of_borel hX hXsub (Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)) hBphi
  -- Step 3: Substitute `z_n` into `D_phi` in `W₀` to get `C_phi` of arity `k`.
  obtain ⟨_, -, hDphi_₀⟩ := hasEval_cantor_lift hWbW₀ hDphim hDphi_ev
  obtain ⟨C_phi, hCphim, -, B_phi, _, hCphi_ev, hCphi_iff⟩ :=
    exists_substFirstCode hk (hWbW₀ hDphim) hz_n hDphi_₀
  -- Step 4: Verify `B ⊆ B_phi` on `tuples W₀ X k`, hence `evalCodeOn W₁ k C_phi y`.
  have hznm : z_n ∈ W₀ :=
    TransitiveModel.trans (M := W₀) (tuples_mem _ cantorRealsIn_mem _ (hWbW₀ hnv)) hz_n
  have hULf : IsFamily W₀ (familyLift W₀ z_n (pairOfUltraFam W_base X U₀ n) n) :=
    familyLift_isFamily hWbW₀ hBase hXsub hsec hU₀m hU₀ hMeas hn hz_n hnonpos_0 hcov_0
  have hfan_eq : fanAt (familyLift W₀ z_n (pairOfUltraFam W_base X U₀ n) n) v =
      liftUltraOfPairs W₀ z_n (pairOfUltraC W_base X (fanAt U₀ v) n) n := by
    rw [fanAt_familyLift hznm (hWbW₀ (pairOfUltraFam_mem hX hU₀m n)) n hv,
      apply_pairOfUltraFam hX hU₀m n hv]
  have hU_lift_v : Narrow.IsUltra W₀
      (liftUltraOfPairs W₀ z_n (pairOfUltraC W_base X (fanAt U₀ v) n) n) := by
    have := hULf v hv; rwa [hfan_eq] at this
  have hU_v_iff_Dphi : ∀ t ∈ tuples W₀ X (zfNat k),
      Large (fanAt (familyLift W₀ z_n (pairOfUltraFam W_base X U₀ n) n) v)
        (fun j ↦ t ∈ apply R j) →
      t ∈ B_phi := by
    intro t ht hlarge
    have ht₀ : t ∈ tuples W_base X (zfNat k) := by rwa [← tuples_ext hWbW₀ hX hkw]
    have ht₀_cr : t ∈ tuples W_base (cantorRealsIn W_base) (zfNat k) :=
      tuples_sub_cantor hX hXsub (zfNat k) hkw ht₀
    have ht_cr : t ∈ tuples W₀ (cantorRealsIn W₀) (zfNat k) :=
      tuples_sub_cantor hX₀ hXsub₀ (zfNat k) hkw ht
    have hsep_t : ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈ W₀ := by
      have _ := TransitiveModel.trans (tuples_mem _ hX₀ _ (hWbW₀ hkv)) ht
      have _ := ((mem_funsIn omega_mem (borel_mem _ hX₀ _ (hWbW₀ hkv))).mp hR).1
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) omega_mem
    have hmem_lift : ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈
        liftUltraOfPairs W₀ z_n (pairOfUltraC W_base X (fanAt U₀ v) n) n :=
      (large_iff_sep_mem hU_lift_v hsep_t).mp (hfan_eq ▸ hlarge)
    have hsub_iff : ∀ u w,
        (u ∈ tuples W_base X (zfNat n) ∧ w ∈ tuples W_base X (zfNat (n + k)) ∧
          (∀ i ∈ zfNat n, apply w i = apply u i) ∧
          (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
            ZFSet.pair i i' ∈ shiftNat n k → apply w i' = apply t i)) ↔
        (u ∈ tuples W_base X (zfNat n) ∧ w = concatTuple n k u t) := fun u w ↦
      and_congr_right fun hu ↦ by
        have hct := concatTuple_mem_tuples hX hu ht₀
        constructor
        · rintro ⟨hw, h1, h2⟩
          exact func_ext ((mem_tuples hX hnkw).mp hw) ((mem_tuples hX hnkw).mp hct) fun i hi ↦ by
            obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnkw hi)
            have hjl := zfNat_mem_iff.mp hi
            by_cases hjn : j < n
            · rw [h1 _ (zfNat_mem_iff.mpr hjn), apply_concatTuple_lt' hjn]
            · have hjk : j - n < k := by omega
              have hjeq : n + (j - n) = j := by omega
              rw [h2 _ (zfNat_mem_iff.mpr hjk) _ hi
                  (mem_shiftNat.mpr ⟨j - n, hjk, rfl, congrArg zfNat hjeq.symm⟩),
                show zfNat.{u} j = zfNat (n + (j - n)) from congrArg zfNat hjeq.symm,
                apply_concatTuple_add' hjk]
        · rintro rfl
          exact ⟨hct, fun i hi ↦ by
              obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnw hi)
              exact apply_concatTuple_lt' (zfNat_mem_iff.mp hi),
            fun i hi i' _ hsh ↦ by
              obtain ⟨j, hjk, rfl, rfl⟩ := mem_shiftNat.mp hsh
              exact apply_concatTuple_add' hjk⟩
    have hsn : shiftNat.{u} n k ∈ W_base := shiftNat_mem W_base n k
    have ht₀_m : t ∈ W_base := TransitiveModel.trans (tuples_mem _ hX _ hkv) ht₀
    have hdef_sub : Definable2 W_base fun u w ↦
        u ∈ tuples W_base X (zfNat n) ∧ w ∈ tuples W_base X (zfNat (n + k)) ∧
        (∀ i ∈ zfNat n, apply w i = apply u i) ∧
        (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
          ZFSet.pair i i' ∈ shiftNat n k → apply w i' = apply t i) := by
      have _ : tuples W_base X (zfNat n) ∈ W_base := tuples_mem _ hX _ hnv
      have _ : tuples W_base X (zfNat (n + k)) ∈ W_base := tuples_mem _ hX _ hnkv
      zfdef [def_app (V := W_base), app_mem (V := W_base)]
    have hcb_n : codeBase.{u} (zfNat n) ∈ W_base := cbMem_fpe W_base n
    have hpcb_n : powersetIn W_base (codeBase (zfNat n)) ∈ W_base := powersetIn_mem hcb_n
    have hdef_sl : Definable2 W_base fun j E ↦
        ∃ A ∈ W_base, ∃ B' ∈ W_base,
          HasEval W_base (cantorRealsIn W_base) (zfNat (n + k)) (apply D_seq j) A ∧
          HasEval W_base (cantorRealsIn W_base) (zfNat n) E B' ∧
          ∀ u ∈ tuples W_base X (zfNat n), ∀ w ∈ tuples W_base X (zfNat (n + k)),
            (u ∈ tuples W_base X (zfNat n) ∧ w ∈ tuples W_base X (zfNat (n + k)) ∧
              (∀ i ∈ zfNat n, apply w i = apply u i) ∧
              (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
                ZFSet.pair i i' ∈ shiftNat n k → apply w i' = apply t i)) →
            (u ∈ B' ↔ w ∈ A) := by
      have _ : tuples W_base X (zfNat n) ∈ W_base := tuples_mem _ hX _ hnv
      have _ : tuples W_base X (zfNat (n + k)) ∈ W_base := tuples_mem _ hX _ hnkv
      zfdef [def_hasEval hcr_b hnkv, def_hasEval hcr_b hnv, def_app, app_mem, hdef_sub]
    obtain ⟨D_t, hDtm, hDtf, hDtr⟩ := exists_selector_of_definable omega_mem hpcb_n hdef_sl
      fun j hj ↦ by
        obtain ⟨Aj, hAjm, hAj⟩ := hDs_ev j hj
        have hDj_m : apply D_seq j ∈ W_base :=
          TransitiveModel.trans hpcb_nk (apply_mem_codomain hDsf hj)
        obtain ⟨Ej, hEjm, hEjs, Bj, hBjm, hBj, hiffj⟩ :=
          exists_substLastCode hn hDj_m ht₀_cr hAj
        refine ⟨Ej, (mem_powersetIn hcb_n).mpr ⟨hEjm, hEjs⟩, Aj, hAjm, Bj, hBjm, hAj, hBj,
          fun u hu w hw hrel ↦ ?_⟩
        obtain ⟨-, rfl⟩ := (hsub_iff u w).mp hrel
        have h1 := hiffj W_base Set.Subset.rfl u (tuples_sub_cantor hX hXsub (zfNat n) hnw hu)
        rwa [evalCodeOn_iff_of_hasEval hBj, evalCodeOn_iff_of_hasEval hAj] at h1
    obtain ⟨Dpt, hDptm, hDpts, Bpt, hBptm, hBpt, hiff_p⟩ :=
      exists_substLastCode hn hDphim ht₀_cr hDphi_ev
    have hD_rep : ∀ j ∈ ZFSet.omega.{u},
        j ∈ ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ↔
          evalCodeOn W₀ n (apply D_t j) z_n := fun j hj ↦ by
      rw [ZFSet.mem_sep, and_iff_right hj, hDs_iff j hj t ht]
      obtain ⟨Aj, _, Bj, _, hAj, hBj, hBA⟩ := hDtr j hj
      have hDj_m := TransitiveModel.trans hpcb_nk (apply_mem_codomain hDsf hj)
      have hDtj_m := TransitiveModel.trans hpcb_n (apply_mem_codomain hDtf hj)
      obtain ⟨Ej, hEjm, -, Bj', -, hBj', hiffj⟩ :=
        exists_substLastCode hn hDj_m ht₀_cr hAj
      have hagree : ∀ u ∈ tuples W_base X (zfNat n), u ∈ Bj ↔ u ∈ Bj' := fun u hu ↦ by
        have h1 := hiffj W_base Set.Subset.rfl u (tuples_sub_cantor hX hXsub (zfNat n) hnw hu)
        rw [evalCodeOn_iff_of_hasEval hBj', evalCodeOn_iff_of_hasEval hAj] at h1
        exact (hBA u hu _ (concatTuple_mem_tuples hX hu ht₀) ((hsub_iff u _).mpr ⟨hu, rfl⟩)).trans
          h1.symm
      rw [← hiffj W₀ hWbW₀ z_n hz_n]
      exact evalCodeOn_eq_of_agree_on_X hWbW₀ hX hXsub hEjm hDtj_m hBj' hBj
        (fun u hu ↦ (hagree u hu).symm) hnonpos_0 hz_n
    have hpr_t : ZFSet.pair D_t Dpt ∈ pairOfUltraC W_base X (fanAt U₀ v) n := by
      unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨(mem_funsIn omega_mem hpcb_n).mpr ⟨hDtm, hDtf⟩,
         (mem_powersetIn hcb_n).mpr ⟨hDptm, hDpts⟩⟩,
        fun j hj ↦ by
          rw [unpack_pair]; obtain ⟨_, _, Bj, hBjm, _, hBj, _⟩ := hDtr j hj
          exact ⟨Bj, hBjm, hBj⟩,
        by
          rw [unpack_pair]
          refine ⟨Bpt, hBptm, hBpt, fun u hu ↦ ?_⟩
          have hct := concatTuple_mem_tuples hX hu ht₀
          have h1 : u ∈ Bpt ↔ concatTuple n k u t ∈ A_phi := by
            have := hiff_p W_base Set.Subset.rfl u (tuples_sub_cantor hX hXsub (zfNat n) hnw hu)
            rwa [evalCodeOn_iff_of_hasEval hBpt, evalCodeOn_iff_of_hasEval hDphi_ev] at this
          rw [h1, show concatTuple n k u t ∈ A_phi ↔ concatTuple n k u t ∈
              ZFSet.sep (fun w ↦ ZFSet.sep (fun j ↦ w ∈ apply R₀ j) ZFSet.omega.{u} ∈ fanAt U₀ v)
                (tuples W_base X (zfNat (n + k))) from by
            rw [← hDphi_eq, ZFSet.mem_inter, and_iff_left hct], ZFSet.mem_sep, and_iff_right hct]
          have hse : ZFSet.sep (fun j ↦ concatTuple n k u t ∈ apply R₀ j) ZFSet.omega.{u} =
              ZFSet.sep (fun j ↦ evalCodeOn W_base n (apply D_t j) u) ZFSet.omega.{u} := by
            ext j; simp only [ZFSet.mem_sep]; refine and_congr_right fun hj ↦ ?_
            obtain ⟨Aj₀, _, hAj₀, hR₀_eq⟩ := hR₀r j hj
            obtain ⟨Aj₁, _, Bj₁, _, hAj₁, hBj₁, hBA⟩ := hDtr j hj
            have h2 : concatTuple n k u t ∈ apply R₀ j ↔ concatTuple n k u t ∈ Aj₁ := by
              have := hR₀_eq _ (TransitiveModel.trans (tuples_mem _ hX _ hnkv) hct)
              rw [and_iff_left hct] at this; rwa [← HasEval.unique hAj₀ hAj₁]
            rw [h2, ← hBA u hu _ hct ((hsub_iff u _).mpr ⟨hu, rfl⟩),
              ← evalCodeOn_iff_of_hasEval hBj₁]
          rw [hse]⟩
    have hDpt_ev : evalCodeOn W₀ n Dpt z_n := by
      by_contra hneg
      obtain ⟨_, -, hBpt₀⟩ := hasEval_cantor_lift hWbW₀ hDptm hBpt
      have hneg_ev : evalCodeOn W₀ n (negCode Dpt) z_n :=
        (evalCodeOn_negCode hBpt₀ hz_n).mpr hneg
      have hdef_nc : Definable2 W_base fun j E ↦
          apply D_t j ⊆ codeBase (zfNat n) ∧ E = negCode (apply D_t j) := by
        zfdef [def_negCode_sub (V := W_base) n, def_app, app_mem]
      obtain ⟨D_nt, hDntm, hDntf, hDntr⟩ := exists_selector_of_definable omega_mem hpcb_n hdef_nc
        fun j hj ↦ by
          obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hDtr j hj
          have hDtjm := TransitiveModel.trans hpcb_n (apply_mem_codomain hDtf hj)
          exact ⟨negCode (apply D_t j),
            (mem_powersetIn hcb_n).mpr ⟨negCode_mem hDtjm, (hasEval_negCode hcr_b hBj).1⟩,
            hBj.1, rfl⟩
      have hpr_nt : ZFSet.pair D_nt (negCode Dpt) ∈ pairOfUltraC W_base X (fanAt U₀ v) n := by
        unfold pairOfUltraC
        have hTcn := tuples_mem _ hcr_b _ hnv
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨(mem_funsIn omega_mem hpcb_n).mpr ⟨hDntm, hDntf⟩,
           (mem_powersetIn hcb_n).mpr ⟨negCode_mem hDptm, (hasEval_negCode hcr_b hBpt).1⟩⟩,
          fun j hj ↦ by
            rw [unpack_pair, (hDntr j hj).2]
            obtain ⟨_, _, Bj, hBjm, _, hBj, _⟩ := hDtr j hj
            exact ⟨_, sdiff_mem hTcn hBjm, hasEval_negCode hcr_b hBj⟩,
          by
            rw [unpack_pair]
            refine ⟨_, sdiff_mem hTcn hBptm, hasEval_negCode hcr_b hBpt, fun u hu ↦ ?_⟩
            have huc := tuples_sub_cantor hX hXsub (zfNat n) hnw hu
            rw [ZFSet.mem_sdiff, and_iff_right huc]
            dsimp only []
            have hpr_t' := hpr_t; unfold pairOfUltraC at hpr_t'
            obtain ⟨-, -, Bpt', -, hBpt', hBiff⟩ := ZFSet.mem_sep.mp hpr_t'
            rw [unpack_pair] at hBpt' hBiff
            have hBeq := HasEval.unique hBpt' hBpt
            have hcs : ZFSet.sep (fun j ↦ evalCodeOn W_base n (apply D_nt j) u) ZFSet.omega.{u} =
                ZFSet.omega.{u} \
                  ZFSet.sep (fun j ↦ evalCodeOn W_base n (apply D_t j) u) ZFSet.omega.{u} := by
              ext j; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
              refine ⟨fun ⟨hj, hev⟩ ↦ ?_, fun ⟨hj, hno⟩ ↦ ?_⟩
              · rw [(hDntr j hj).2] at hev
                obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hDtr j hj
                exact ⟨hj, fun ⟨_, hc⟩ ↦ (evalCodeOn_negCode hBj huc).mp hev hc⟩
              · refine ⟨hj, ?_⟩
                rw [(hDntr j hj).2]
                obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hDtr j hj
                exact (evalCodeOn_negCode hBj huc).mpr fun hc ↦ hno ⟨hj, hc⟩
            rw [hcs]
            have hAp : ZFSet.sep (fun j ↦ evalCodeOn W_base n (apply D_t j) u) ZFSet.omega.{u} ∈
                powersetIn W_base ZFSet.omega.{u} :=
              (mem_powersetIn omega_mem).mpr ⟨sep_mem_of_definable (by
                have _ := TransitiveModel.trans hTcn huc
                have _ := hDtm
                unfold evalCodeOn; zfdef [def_hasEval hcr_b hnv, def_app, app_mem]) omega_mem,
                ZFSet.sep_subset⟩
            exact ⟨fun hnot ↦ ((hU₀ v hv).ultra _ hAp).resolve_left fun hm ↦
                hnot (hBeq ▸ (hBiff u hu).mpr hm),
              fun hm hIn ↦ by
                have hI := (hU₀ v hv).inter _ ((hBiff u hu).mp (hBeq ▸ hIn)) _ hm
                obtain ⟨j, _, _, hj⟩ := (hU₀ v hv).unbounded _ hI ∅ ZFSet.omega_zero
                exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hj).2).2
                  (ZFSet.mem_inter.mp hj).1⟩⟩
      have hcomp_in : ZFSet.omega.{u} \ ZFSet.sep (fun j ↦ t ∈ apply R j) ZFSet.omega.{u} ∈
          liftUltraOfPairs W₀ z_n (pairOfUltraC W_base X (fanAt U₀ v) n) n :=
        ZFSet.mem_sep.mpr ⟨(mem_powersetIn omega_mem).mpr
          ⟨sdiff_mem omega_mem hsep_t, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
          ZFSet.pair D_nt (negCode Dpt), hpr_nt, fun j hj ↦ by
            rw [unpack_pair, (hDntr j hj).2, ZFSet.mem_sdiff, and_iff_right hj, hD_rep j hj]
            obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hDtr j hj
            obtain ⟨_, -, hBj₀⟩ := hasEval_cantor_lift hWbW₀
              (TransitiveModel.trans hpcb_n (apply_mem_codomain hDtf hj)) hBj
            exact (evalCodeOn_negCode hBj₀ hz_n).symm,
          by rw [unpack_pair]; exact hneg_ev⟩
      obtain ⟨j, _, _, hj⟩ := hU_lift_v.unbounded _ (hU_lift_v.inter _ hmem_lift _ hcomp_in)
        ∅ ZFSet.omega_zero
      exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hj).2).2 (ZFSet.mem_inter.mp hj).1
    have hev_nk : evalCodeOn W₀ (n + k) D_phi (concatTuple n k z_n t) :=
      (hiff_p W₀ hWbW₀ z_n hz_n).mp hDpt_ev
    exact (evalCodeOn_iff_of_hasEval hCphi_ev).mp ((hCphi_iff W₀ Set.Subset.rfl t ht_cr).mpr hev_nk)
  obtain ⟨A_B, -, hAB_ev, hAB_eq⟩ := hB_ev
  have hCpy : evalCodeOn W₁ k C_phi y :=
    evalCodeOn_mono_on_X hW₀W₁ hX₀ hXsub₀ hC_Bm hCphim hAB_ev hCphi_ev
      (fun t ht htA ↦ hU_v_iff_Dphi t ht (hsub t ht (hAB_eq ▸ ZFSet.mem_inter.mpr ⟨htA, ht⟩)))
      hnonpos_1 hy_c hCBy
  have hDphi_znk : evalCodeOn W₁ (n + k) D_phi z_nk := by
    rw [← hconcat]; exact (hCphi_iff W₁ hW₀W₁ y hy_c).mp hCpy
  -- Step 5: Pair `(D_seq, D_phi)` in `pairOfUltraC W_base X (fanAt U₀ v) (n+k)`.
  have hpr_nk : ZFSet.pair D_seq D_phi ∈ pairOfUltraC W_base X (fanAt U₀ v) (n + k) := by
    unfold pairOfUltraC
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hDsm_p, (mem_powersetIn hcb_nk).mpr ⟨hDphim, hDphi_ev.1⟩⟩,
      fun j hj ↦ by rw [unpack_pair]; exact hDs_ev j hj,
      by
        rw [unpack_pair]
        refine ⟨A_phi, TransitiveModel.trans (borel_mem _ hcr_b _ hnkv) hAphib, hDphi_ev,
          fun u hu ↦ ?_⟩
        have h1 := congrArg (u ∈ ·) hDphi_eq
        rw [ZFSet.mem_inter, and_iff_left hu] at h1
        rw [Iff.of_eq h1, ZFSet.mem_sep, and_iff_right hu]
        have hse : ZFSet.sep (fun j ↦ u ∈ apply R₀ j) ZFSet.omega.{u} =
            ZFSet.sep (fun j ↦ evalCodeOn W_base (n + k) (apply D_seq j) u) ZFSet.omega.{u} := by
          ext j; simp only [ZFSet.mem_sep]; refine and_congr_right fun hj ↦ ?_
          obtain ⟨Aj, hAjm, hAj, hR₀_eq⟩ := hR₀r j hj
          have h2 := hR₀_eq u (TransitiveModel.trans (tuples_mem _ hX _ hnkv) hu)
          rw [and_iff_left hu] at h2
          exact h2.trans ⟨fun huA ↦ ⟨Aj, hAjm, hAj, huA⟩,
            fun ⟨Aj', _, hAj', huA'⟩ ↦ HasEval.unique hAj' hAj ▸ huA'⟩
        rw [hse]⟩
  have hD_iff_C : ∀ j ∈ ZFSet.omega.{u},
      evalCodeOn W₁ k (apply C_seq j) y ↔ evalCodeOn W₁ (n + k) (apply D_seq j) z_nk := by
    intro j hj
    obtain ⟨Aj, -, hAj⟩ := hDs_ev j hj
    have hDj_m := TransitiveModel.trans hpcb_nk (apply_mem_codomain hDsf hj)
    obtain ⟨_, -, hAj₀⟩ := hasEval_cantor_lift hWbW₀ hDj_m hAj
    obtain ⟨Dj', hDj'm, -, Bj', -, hBj', hiffj⟩ :=
      exists_substFirstCode hk (hWbW₀ hDj_m) hz_n hAj₀
    obtain ⟨Ej, -, hEj, hEj_eq⟩ := hCs_ev j hj
    have hCjm := TransitiveModel.trans hpcb_k
      (apply_mem_codomain ((mem_funsIn omega_mem hpcb_k).mp hCs_mem).2 hj)
    have hagree : ∀ t ∈ tuples W₀ X (zfNat k), t ∈ Ej ↔ t ∈ Bj' := fun t ht ↦ by
      have ht_c := tuples_sub_cantor hX₀ hXsub₀ (zfNat k) hkw ht
      have h1 := congrArg (t ∈ ·) hEj_eq
      rw [ZFSet.mem_inter, and_iff_left ht] at h1
      rw [Iff.of_eq h1, hDs_iff j hj t ht, ← hiffj W₀ Set.Subset.rfl t ht_c,
        evalCodeOn_iff_of_hasEval hBj']
    rw [evalCodeOn_eq_of_agree_on_X hW₀W₁ hX₀ hXsub₀ hCjm hDj'm hEj hBj' hagree hnonpos_1 hy_c,
      hiffj W₁ hW₀W₁ y hy_c, hconcat]
  let S_y := ZFSet.sep (fun j ↦ evalCodeOn W₁ k (apply C_seq j) y) ZFSet.omega.{u}
  have hSym : S_y ∈ W₁ := by
    have _ : C_seq ∈ W₁ := hW₀W₁ ((mem_funsIn omega_mem hpcb_k).mp hCs_mem).1
    have _ : y ∈ W₁ := TransitiveModel.trans (tuples_mem _ hcr₁ _ (hW₀W₁ (hWbW₀ hkv))) hy_c
    have hdef_ev : Definable2 W₁ fun C u ↦ evalCodeOn W₁ k C u := def_evalCodeOn_fpe k
    exact sep_mem_of_definable (by zfdef [hdef_ev, def_app, app_mem]) omega_mem
  refine ⟨S_y, ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn omega_mem).mpr ⟨hSym, ZFSet.sep_subset⟩,
     ZFSet.pair D_seq D_phi, hpr_nk,
     fun j hj ↦ by rw [unpack_pair, ZFSet.mem_sep, and_iff_right hj, hD_iff_C j hj],
     by rw [unpack_pair]; exact hDphi_znk⟩,
    fun j hj ↦ (ZFSet.mem_sep.mp hj).2⟩

/-! ### 3. Pruning to a homogeneous subtree in `F₁` -/

/-- Below every `S ∈ F₁.poset.P` with stem `s` there is `S' ≤ S` with stem `s`
on which `evalCodeOn W₁ k (apply P_code v) y` is constant for all `v ∈ S'`
extending `s`. -/
theorem exists_hom_subtree
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {F₁ : CaptureFan.System W₁} {P_code y S s : ZFSet.{u}} {k : ℕ}
    (hW₀W₁ : W₀ ⊆ W₁) (hPcm : P_code ∈ W₀) (hym : y ∈ W₁)
    (hS : S ∈ F₁.poset.P) (hstem : F₁.Stem S s)
    (htransfer_pos : ∀ v ∈ finSeqs ZFSet.omega.{u},
      evalCodeOn W₁ k (apply P_code v) y →
      Large (F₁.fan v) (fun j ↦ evalCodeOn W₁ k (apply P_code (snoc v j)) y))
    (htransfer_neg : ∀ v ∈ finSeqs ZFSet.omega.{u},
      ¬ evalCodeOn W₁ k (apply P_code v) y →
      Large (F₁.fan v) (fun j ↦ ¬ evalCodeOn W₁ k (apply P_code (snoc v j)) y)) :
    ∃ S' ∈ F₁.poset.P, F₁.poset.Le S' S ∧ F₁.Stem S' s ∧
      ∀ v ∈ S', s ⊆ v →
        (evalCodeOn W₁ k (apply P_code v) y ↔ evalCodeOn W₁ k (apply P_code s) y) := by
  have _ : P_code ∈ W₁ := hW₀W₁ hPcm
  have hcr₁ : cantorRealsIn W₁ ∈ W₁ := cantorRealsIn_mem
  have hkv : zfNat.{u} k ∈ W₁ := TransitiveModel.trans (M := W₁) omega_mem (zfNat_mem_omega k)
  have hdef_ev : Definable2 W₁ fun C u ↦ evalCodeOn W₁ k C u := def_evalCodeOn_fpe k
  let Q (v : ZFSet.{u}) : Prop := evalCodeOn W₁ k (apply P_code v) y
  have hdef_Q : Definable1 W₁ Q := by
    unfold Q
    have h : Definable1 W₁ fun v ↦ ∃ C ∈ W₁, C = apply P_code v ∧ evalCodeOn W₁ k C y := by
      zfdef [def_app (V := W₁), app_mem (V := W₁), hdef_ev]
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, h'⟩ ↦ by dsimp only; rwa [← he],
       fun h' ↦ ⟨_, apply_mem (hW₀W₁ hPcm) (hρ 0), rfl, h'⟩⟩
  have hdef_step : Definable2 W₁ fun v j ↦ Q v ↔ Q (snoc v j) := by
    zfdef [hdef_Q, definable_snoc, snoc_mem_model]
  obtain ⟨S', hle, hstem', hkeep⟩ := hstem.prune hS hdef_step fun v hv _ ↦ by
    have hv_fin : v ∈ finSeqs ZFSet.omega.{u} := (F₁.mem_poset.mp hS).1.2.1 hv
    by_cases hQv : Q v
    · obtain ⟨a, ha, hall⟩ := htransfer_pos v hv_fin hQv
      exact ⟨a, ha, fun j hj _ ↦ iff_of_true hQv (hall j hj)⟩
    · obtain ⟨a, ha, hall⟩ := htransfer_neg v hv_fin hQv
      exact ⟨a, ha, fun j hj _ ↦ iff_of_false hQv (hall j hj)⟩
  refine ⟨S', hle.mem_left, hle, hstem', fun v hv hsv ↦ ?_⟩
  exact hstem'.induct hle.mem_left (P := fun u ↦ Q u ↔ Q s) Iff.rfl
    (fun u hu hsu heq j hj hsn ↦ (hkeep u hu hsu j hj hsn).symm.trans heq)
    hv hsv

/-! ### 4. Ordinal descent along a `CaptureRank.Chain` for countable unions -/

/-- Ordinal descent along a `CaptureRank.Chain` generated by `CaptureRank.Add F₀ R`:
if `evalCodeOn W₁ k (P_chain β s) y` holds for some `β ∈ α₀` (`α₀` an ordinal)
and `S ∈ F₁.poset.P` has stem `s`, then there exists `S' ≤ S` in `F₁.poset.P`
with stem `s'` and some `j ∈ ω` such that `evalCodeOn W₁ k (P_base j s') y`. -/
theorem join_chain_descent
    {W₁ : Set ZFSet.{u}} [TransitiveModel W₁]
    {F₁ : CaptureFan.System W₁} {α₀ y : ZFSet.{u}} {k : ℕ}
    (hord : α₀.IsOrdinal)
    (P_chain : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (P_base : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hstep : ∀ β ∈ α₀, ∀ v ∈ finSeqs ZFSet.omega.{u},
      evalCodeOn W₁ k (P_chain β v) y →
      (∃ j ∈ ZFSet.omega.{u}, evalCodeOn W₁ k (P_base j v) y) ∨
      (∃ γ ∈ β, Large (F₁.fan v) (fun l ↦ evalCodeOn W₁ k (P_chain γ (snoc v l)) y)))
    {β S s : ZFSet.{u}} (hβ : β ∈ α₀) (hS : S ∈ F₁.poset.P) (hstem : F₁.Stem S s)
    (hev : evalCodeOn W₁ k (P_chain β s) y) :
    ∃ S' ∈ F₁.poset.P, F₁.poset.Le S' S ∧ ∃ s', F₁.Stem S' s' ∧
      ∃ j ∈ ZFSet.omega.{u}, evalCodeOn W₁ k (P_base j s') y := by
  revert S s
  induction β using ZFSet.inductionOn with
  | h β ih =>
    intro S s hS hstem hev
    have hs_fin : s ∈ finSeqs ZFSet.omega.{u} := (F₁.mem_poset.mp hS).1.2.1 hstem.1
    rcases hstep β hβ s hs_fin hev with ⟨j, hj, hbj⟩ | ⟨γ, hγβ, a, ha, hall⟩
    · exact ⟨S, hS, F₁.poset.le_refl S hS, s, hstem, j, hj, hbj⟩
    · have hlab : lab S s ∈ F₁.fan s := hstem.2.2 s hstem.1 (fun _ h ↦ h)
      obtain ⟨l, _, _, hl⟩ := (F₁.ultra s hs_fin).unbounded _
        ((F₁.ultra s hs_fin).inter _ ha _ hlab) ∅ ZFSet.omega_zero
      obtain ⟨hla, hllab⟩ := ZFSet.mem_inter.mp hl
      obtain ⟨_, hsnoc⟩ := ZFSet.mem_sep.mp hllab
      obtain ⟨hSl, hstem_l⟩ := hstem.cone hS hsnoc (subset_snoc s l)
      obtain ⟨S', hS', hle', s', hstem', j, hj, hbj⟩ :=
        ih γ hγβ (hord.isTransitive β hβ hγβ) hSl.mem_left hstem_l (hall l hla)
      exact ⟨S', hS', hle'.trans hSl, s', hstem', j, hj, hbj⟩

end TopologyByExample.Forcing.CaptureTheta
