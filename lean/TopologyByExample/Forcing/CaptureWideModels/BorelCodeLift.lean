/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelSeqBuild
public import TopologyByExample.Forcing.CaptureTheta.SubstTail
public import TopologyByExample.Forcing.CaptureTheta.FanReadSeqAll
public import TopologyByExample.Forcing.CaptureTheta.FanCodeSeq

/-!
# Code-level variable renaming, constant tail substitution, and positivity transfer

Because `x_n = val G_n (T.z_name n)` lies in `W_n \ W₀`, we evaluate the
stage-0 guide operator `BorelGuideLiftSeq.Φ_tab` at `x_n` using deterministic
Cantor Borel codes (`evalCodeOn`) rather than raw membership in `W₀`-sets:

1. `generic_of_quotientPoset_generic`: any generic filter `H` for
   `quotientPoset P Q g hπ hG₀` over `M[G₀]` is generic for `Q` over `M`
   with `projImage P g H = G₀`.
2. `reindexCodeOf`, `hasEval_reindexCodeOf`, and `evalCodeOn_reindexCodeOf`:
   structural variable renaming on `codeBase` preserving `HasEval` and
   computing preimage under `reindexTuple`.
3. `exists_substConstTailCode`: substitutes a fixed ground Cantor `l`-tuple
   `z ∈ tuples V (cantorRealsIn V) (zfNat l)` into the last `l` coordinates
   of a code `C` on `n + l` (`0 < n`) via `CaptureTheta.hasEval_substTailCode`.
4. `pos_of_mem_Φ_ext`: transfers pointwise fiber positivity from
   `L.pos_of_mem_Φ` in `W₀` to `Positive W_n X (zfNat l)` in `W_n` using
   `HasPosExt.pos_ext_swap`, `T.read_tab`, `T.code_nonpos_false`, and
   `T.code_pos_mem_quotient`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureBorelStep CaptureIteration

/-! ### 1. Helpers -/

/-- Two generic filters for `P` with `G₁ ⊆ G₂` coincide. -/
private theorem generic_eq_of_subset {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G₁ G₂ : Set ZFSet.{u}} (h1 : IsGeneric P G₁) (h2 : IsGeneric P G₂)
    (hsub : G₁ ⊆ G₂) : G₁ = G₂ := by
  ext p; refine ⟨fun h ↦ hsub h, fun hp2 ↦ ?_⟩
  have hpP : p ∈ P.P := h2.subset hp2
  let D := ZFSet.sep (fun q ↦ P.Le q p ∨ ¬ P.Compat q p) P.P
  have hDm : D ∈ M.carrier := by
    have _ := P.P_mem; have _ := P.le_mem
    have _ : p ∈ M.carrier := TransitiveModel.trans P.P_mem hpP
    have hc : Definable1 M.carrier fun q ↦ P.Compat q p := by
      unfold ForcingPoset.Compat; zfdef [CapturePatterns.le_def P]
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, hc]) P.P_mem
  have hDd : P.IsDense D := fun q hq ↦ by
    by_cases hc : P.Compat q p
    · obtain ⟨w, hw, hwq, hwp⟩ := hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, .inl hwp⟩, hwq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, P.le_refl q hq⟩
  obtain ⟨q, hq1, hqD⟩ := h1.meets_dense D hDm hDd
  rcases (ZFSet.mem_sep.mp hqD).2 with hqp | hnc
  · exact h1.upward hq1 hpP hqp
  · obtain ⟨w, hw2, hwq, hwp⟩ := h2.directed (hsub hq1) hp2
    exact (hnc ⟨w, h2.subset hw2, hwq, hwp⟩).elim

/-- Any generic filter `H` for `quotientPoset P Q g hπ hG₀` over `M[G₀]` is
generic for `Q` over `M` and satisfies `projImage P g H = G₀`. -/
theorem generic_of_quotientPoset_generic {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    {g : ZFSet.{u}} (hπ : HasProjection P Q g)
    {G₀ H : Set ZFSet.{u}} (hG₀ : IsGeneric P G₀)
    (hH : IsGeneric (quotientPoset P Q g hπ hG₀) H) :
    ∃ hHQ : IsGeneric Q H, projImage P g H = G₀ ∧
      ((M.extend P hG₀).extend (quotientPoset P Q g hπ hG₀) hH).carrier =
        (M.extend Q hHQ).carrier := by
  let QP := quotientPoset P Q g hπ hG₀
  have hQsub : ∀ q ∈ H, q ∈ Q.P := fun q hq ↦
    ((mem_quotientCarrier (hπ := hπ) hG₀).mp (hH.subset hq)).1
  have hfil : IsFilter Q H :=
    ⟨hQsub, hH.one_mem,
     fun p q hp hq hpq ↦ by
       obtain ⟨hpQ, hgp⟩ := (mem_quotientCarrier (hπ := hπ) hG₀).mp (hH.subset hp)
       have hgq : apply g q ∈ G₀ :=
         hG₀.upward hgp (apply_mem_codomain hπ.func hq) (hπ.mono p hpQ q hq hpq)
       have hqQP : q ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr ⟨hq, hgq⟩
       exact hH.upward hp hqQP ((quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hpq, hH.subset hp, hqQP⟩),
     fun p q hp hq ↦ by
       obtain ⟨r, hr, h1, h2⟩ := hH.directed hp hq
       exact ⟨r, hr, ((quotientPoset_le (hπ := hπ) hG₀).mp h1).1,
         ((quotientPoset_le (hπ := hπ) hG₀).mp h2).1⟩⟩
  have hsub : M.carrier ⊆ (M.extend P hG₀).carrier := subset_genericExtension P hG₀.one_mem
  have hHQ : IsGeneric Q H := ⟨hfil, fun D hDM hDd ↦ by
    let D' := D ∩ QP.P
    have hD'm : D' ∈ (M.extend P hG₀).carrier :=
      inter_mem (hsub hDM) (quotientCarrier_mem P Q g hπ hG₀)
    have hD'd : QP.IsDense D' := fun q hq ↦ by
      obtain ⟨hqQ, hgq⟩ := (mem_quotientCarrier (hπ := hπ) hG₀).mp hq
      let S := ZFSet.sep (fun p ↦ ∃ d ∈ D, Q.Le d q ∧ p = apply g d) P.P
      have hSm : S ∈ M.carrier := by
        have _ := hDM; have _ := Q.P_mem; have _ := Q.le_mem; have _ := hπ.mem
        have _ : q ∈ M.carrier := TransitiveModel.trans Q.P_mem hqQ
        exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Q, def_app, app_mem]) P.P_mem
      have hSd : P.IsDenseBelow (apply g q) S := fun p hp hpq ↦ by
        obtain ⟨q', hq'Q, hq'q, hq'p⟩ := hπ.lift q hqQ p hp hpq
        obtain ⟨d, hdD, hdq'⟩ := hDd q' hq'Q
        have hdQ : d ∈ Q.P := hdq'.mem_left
        have hgd : apply g d ∈ P.P := apply_mem_codomain hπ.func hdQ
        exact ⟨apply g d, ZFSet.mem_sep.mpr ⟨hgd, d, hdD, hdq'.trans hq'q, rfl⟩,
          (hπ.mono d hdQ q' hq'Q hdq').trans hq'p⟩
      obtain ⟨p, hpG, hpS, _⟩ := hG₀.meets_denseBelow hgq hSm hSd
      obtain ⟨_, d, hdD, hdq, rfl⟩ := ZFSet.mem_sep.mp hpS
      have hdQP : d ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr ⟨hdq.mem_left, hpG⟩
      exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdQP⟩,
        (quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hdq, hdQP, hq⟩⟩
    obtain ⟨d, hdH, hdD'⟩ := hH.meets_dense D' hD'm hD'd
    exact ⟨d, hdH, (ZFSet.mem_inter.mp hdD').1⟩⟩
  have hproj : projImage P g H = G₀ := by
    have hsubG : projImage P g H ⊆ G₀ := fun p hp ↦ by
      obtain ⟨hpP, q, hqH, hle⟩ := hp
      exact hG₀.upward ((mem_quotientCarrier (hπ := hπ) hG₀).mp (hH.subset hqH)).2 hpP hle
    exact generic_eq_of_subset (projImage_generic hπ hHQ) hG₀ hsubG
  have hext : ((M.extend P hG₀).extend QP hH).carrier = (M.extend Q hHQ).carrier := by
    obtain ⟨hK, heq⟩ := quotient_generic_of_proj hπ hHQ
    have hcast : ∀ {G₁ G₂ : Set ZFSet.{u}} (h : G₁ = G₂)
        (h1 : IsGeneric P G₁) (h2 : IsGeneric P G₂)
        (hk1 : IsGeneric (quotientPoset P Q g hπ h1) H)
        (hk2 : IsGeneric (quotientPoset P Q g hπ h2) H),
        ((M.extend P h1).extend (quotientPoset P Q g hπ h1) hk1).carrier =
        ((M.extend P h2).extend (quotientPoset P Q g hπ h2) hk2).carrier := by
      intro _ _ h _ _ _ _; subst h; rfl
    exact (hcast hproj.symm hG₀ (projImage_generic hπ hHQ) hH hK).trans heq
  exact ⟨hHQ, hproj, hext⟩

/-- Helper: `pairInterCode V n C₁ C₂ ∈ V`. -/
theorem pairInterCode_mem_bcl {V : Set ZFSet.{u}} [TransitiveModel V]
    {n : ℕ} {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ V) (hC₂ : C₂ ∈ V) :
    pairInterCode V n C₁ C₂ ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans hω (zfNat_mem_omega n)
  have hpcb : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem (codeBase_mem hnm)
  have _ : negCode C₁ ∈ V := negCode_mem hC₁
  have _ : negCode C₂ ∈ V := negCode_mem hC₂
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  exact negCode_mem (unionCode_mem n (pairSep_mem (by zfdef) hω hpcb))

/-- Helper: transport `HasEval` across equal transitive models. -/
private theorem cast_hasEval_bcl {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂]
    (h : W₁ = W₂) {k : ℕ} {C A : ZFSet.{u}} :
    HasEval W₁ (cantorRealsIn W₁) (zfNat k) C A ↔
      HasEval W₂ (cantorRealsIn W₂) (zfNat k) C A := by
  subst h; rfl

/-- Helper: `tuples V X l ⊆ tuples W X l` for `V ⊆ W`. -/
private theorem tuples_sub_of_sub_bcl {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {X l : ZFSet.{u}} (hX : X ∈ V) (hl : l ∈ ZFSet.omega.{u}) :
    tuples V X l ⊆ tuples W X l := fun _ hz ↦
  (mem_tuples (hVW hX) hl).mpr ((mem_tuples hX hl).mp hz)

/-- Helper: disjointness of the three code-label tags. -/
private theorem zfNat0_ne_zfNat1_bcl : (zfNat.{u} 0 : ZFSet.{u}) ≠ zfNat 1 :=
  fun h ↦ by have := zfNat_injective h; omega

private theorem zfNat0_ne_pair2_bcl {w : ZFSet.{u}} :
    (zfNat.{u} 0 : ZFSet.{u}) ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem zfNat1_ne_pair2_bcl {w : ZFSet.{u}} :
    (zfNat.{u} 1 : ZFSet.{u}) ≠ ZFSet.pair (zfNat 2) w := fun h ↦ by
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

/-- Helper: every node of `IsCodeEval` lies in `finSeqs ω`. -/
private theorem dom_sub_finSeqs_bcl {V : Set ZFSet.{u}} [TransitiveModel V]
    {X l C E α r s : ZFSet.{u}} (hCsub : C ⊆ codeBase l)
    (hce : IsCodeEval V X l C E α r) (hs : s ∈ dom E) :
    s ∈ finSeqs ZFSet.omega.{u} := by
  rcases hce.node s hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩
  · exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1
  · exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1
  · exact (ZFSet.pair_mem_prod.mp (hCsub hc)).1

/-- Helper: membership of a code node pair in `codeBase`. -/
private theorem mem_codeBase_of_bcl {l s y : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u})
    (hy : y = zfNat 0 ∨ y = zfNat 1 ∨
      ∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) :
    ZFSet.pair s y ∈ codeBase l := by
  refine ZFSet.pair_mem_prod.mpr ⟨hs, ?_⟩
  rcases hy with rfl | rfl | ⟨i, hi, j, hj, b, hb, rfl⟩
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
  · exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
        ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
       i, hi, j, hj, b, hb, rfl⟩))

/-! ### 2. Structural variable renaming `reindexCodeOf` -/

/-- Rename every leaf variable index `i < m` in a deterministic Borel code `C`
to `σ i < N`, leaving complement (`0`) and union (`1`) nodes unchanged. -/
def reindexCodeOf (m N : ℕ) (σ : Fin m → Fin N) (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
    (ZFSet.pair s (zfNat 0) ∈ C ∧ w = ZFSet.pair s (zfNat 0)) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧ w = ZFSet.pair s (zfNat 1)) ∨
    ∃ i : Fin m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i.val) (ZFSet.pair j b))) ∈ C ∧
      w = ZFSet.pair s (ZFSet.pair (zfNat 2)
        (ZFSet.pair (zfNat (σ i).val) (ZFSet.pair j b))))
    (codeBase (zfNat N))

/-- Helper: the finite graph `{(i, σ i) | i : Fin m}` belongs to `V`. -/
private theorem finMapGraph_mem_bcl {V : Set ZFSet.{u}} [TransitiveModel V]
    {m N : ℕ} (σ : Fin m → Fin N) :
    (ZFSet.range fun i : Fin m ↦ ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ i).val)) ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let G : ℕ → ZFSet.{u} := fun k ↦
    if h : k < m then ZFSet.pair (zfNat.{u} k) (zfNat.{u} (σ ⟨k, h⟩).val) else ∅
  have hfin : ∀ k : ℕ, ZFSet.range (fun i : Fin k ↦
      if h : i.val < m then ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ ⟨i.val, h⟩).val)
      else ∅) ∈ V := by
    intro k
    induction k with
    | zero =>
      have : (ZFSet.range fun i : Fin 0 ↦
          if h : i.val < m then ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ ⟨i.val, h⟩).val)
          else ∅) = ∅ := by ext z; simp
      rw [this]; exact empty_mem V
    | succ k ih =>
      have heq : (ZFSet.range fun i : Fin (k + 1) ↦
          if h : i.val < m then ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ ⟨i.val, h⟩).val)
          else ∅) =
        insert (G k) (ZFSet.range fun i : Fin k ↦
          if h : i.val < m then ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ ⟨i.val, h⟩).val)
          else ∅) := by
        ext z; simp only [ZFSet.mem_range, ZFSet.mem_insert_iff, G]
        constructor
        · rintro ⟨i, rfl⟩
          rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hlt | he
          · exact .inr ⟨⟨i.val, hlt⟩, rfl⟩
          · exact .inl (by simp [he])
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨k, Nat.lt_succ_self k⟩, rfl⟩
          · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
      rw [heq]; refine insert_mem ?_ ih
      dsimp only [G]; split_ifs with h
      · exact pair_mem (TransitiveModel.trans hω (zfNat_mem_omega k))
          (TransitiveModel.trans hω (zfNat_mem_omega (σ ⟨k, h⟩).val))
      · exact empty_mem V
  have hFeq : (ZFSet.range fun i : Fin m ↦
        ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ i).val)) =
      ZFSet.range (fun i : Fin m ↦
        if h : i.val < m then ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ ⟨i.val, h⟩).val)
        else ∅) := by
    ext z; simp only [ZFSet.mem_range]
    exact exists_congr fun i ↦ by simp [i.isLt]
  rw [hFeq]; exact hfin m

/-- `reindexCodeOf` belongs to `V` whenever `C ∈ V`. -/
theorem reindexCodeOf_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {m N : ℕ} (σ : Fin m → Fin N) {C : ZFSet.{u}} (hCm : C ∈ V) :
    reindexCodeOf m N σ C ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hfs : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hNm : zfNat.{u} N ∈ V := TransitiveModel.trans hω (zfNat_mem_omega N)
  have hcb : codeBase.{u} (zfNat N) ∈ V := codeBase_mem hNm
  let F : ZFSet.{u} :=
    ZFSet.range fun i : Fin m ↦ ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ i).val)
  have hFm : F ∈ V := finMapGraph_mem_bcl σ
  have hdef : Definable1 V fun w ↦ ∃ s ∈ finSeqs ZFSet.omega.{u},
      (ZFSet.pair s (zfNat 0) ∈ C ∧ w = ZFSet.pair s (zfNat 0)) ∨
      (ZFSet.pair s (zfNat 1) ∈ C ∧ w = ZFSet.pair s (zfNat 1)) ∨
      ∃ p ∈ F, ∃ a ∈ V, ∃ b ∈ V, p = ZFSet.pair a b ∧
        ∃ j ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair a (ZFSet.pair j c))) ∈ C ∧
          w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair b (ZFSet.pair j c))) := by
    zfdef
  refine sep_mem_of_definable (hdef.of_iff fun ρ _ ↦ exists_congr fun s ↦
    and_congr_right fun _ ↦ or_congr_right (or_congr_right ?_)) hcb
  constructor
  · rintro ⟨p, hpF, a, _, b, _, rfl, j, hj, c, hc, hmem, hw⟩
    obtain ⟨i, hi⟩ := ZFSet.mem_range.mp hpF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi.symm
    exact ⟨i, j, hj, c, hc, hmem, hw⟩
  · rintro ⟨i, j, hj, c, hc, hmem, hw⟩
    exact ⟨ZFSet.pair (zfNat i.val) (zfNat (σ i).val), ZFSet.mem_range.mpr ⟨i, rfl⟩,
      zfNat i.val, TransitiveModel.trans hω (zfNat_mem_omega i.val),
      zfNat (σ i).val, TransitiveModel.trans hω (zfNat_mem_omega (σ i).val),
      rfl, j, hj, c, hc, hmem, hw⟩

/-- `reindexCodeOf` preserves `HasEval` and evaluates to the preimage under
`reindexTuple N m σ`. -/
theorem hasEval_reindexCodeOf {V : Set ZFSet.{u}} [TransitiveModel V]
    {X C A : ZFSet.{u}} (hX : X ∈ V) {m N : ℕ} (σ : Fin m → Fin N)
    (_hCm : C ∈ V) (hev : HasEval V X (zfNat m) C A) :
    HasEval V X (zfNat N) (reindexCodeOf m N σ C)
      (ZFSet.sep (fun u ↦ reindexTuple N m σ u ∈ A) (tuples V X (zfNat N))) := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := hev
  let C' := reindexCodeOf m N σ C
  have hC'sub : C' ⊆ codeBase (zfNat N) := ZFSet.sep_subset
  have hdet' : IsDetCode C' := fun s y₁ y₂ h1 h2 ↦ by
    obtain ⟨_, s₁, _, hs₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, _, hs₂⟩ := ZFSet.mem_sep.mp h2
    rcases hs₁ with ⟨hc1, e1⟩ | ⟨hc1, e1⟩ | ⟨i₁, j₁, hj₁, b₁, hb₁, hc1, e1⟩ <;>
    rcases hs₂ with ⟨hc2, e2⟩ | ⟨hc2, e2⟩ | ⟨i₂, j₂, hj₂, b₂, hb₂, hc2, e2⟩
    · obtain ⟨hse1, h1e⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, h2e⟩ := ZFSet.pair_inj.mp e2; exact h1e.trans h2e.symm
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat0_ne_zfNat1_bcl (hdet s _ _ (hse1.symm ▸ hc1) (hse2.symm ▸ hc2))).elim
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat0_ne_pair2_bcl (hdet s _ _ (hse1.symm ▸ hc1) (hse2.symm ▸ hc2))).elim
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat0_ne_zfNat1_bcl (hdet s _ _ (hse2.symm ▸ hc2) (hse1.symm ▸ hc1))).elim
    · obtain ⟨_, h1e⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨_, h2e⟩ := ZFSet.pair_inj.mp e2; exact h1e.trans h2e.symm
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat1_ne_pair2_bcl (hdet s _ _ (hse1.symm ▸ hc1) (hse2.symm ▸ hc2))).elim
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat0_ne_pair2_bcl (hdet s _ _ (hse2.symm ▸ hc2) (hse1.symm ▸ hc1))).elim
    · obtain ⟨hse1, _⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, _⟩ := ZFSet.pair_inj.mp e2
      exact (zfNat1_ne_pair2_bcl (hdet s _ _ (hse2.symm ▸ hc2) (hse1.symm ▸ hc1))).elim
    · obtain ⟨hse1, rfl⟩ := ZFSet.pair_inj.mp e1
      obtain ⟨hse2, rfl⟩ := ZFSet.pair_inj.mp e2
      subst hse1; subst hse2
      have he := hdet s _ _ hc1 hc2
      obtain ⟨_, h1'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hi, h2'⟩ := ZFSet.pair_inj.mp h1'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2'
      rw [Fin.ext (zfNat_injective hi)]
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hNm : zfNat.{u} N ∈ V := TransitiveModel.trans hω (zfNat_mem_omega N)
  have hTN : tuples V X (zfNat N) ∈ V := tuples_mem _ hX _ hNm
  let F : ZFSet.{u} :=
    ZFSet.range fun i : Fin m ↦ ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} (σ i).val)
  have hFm : F ∈ V := finMapGraph_mem_bcl σ
  have hdef_re : Definable2 V fun t u ↦
      u ∈ tuples V X (zfNat N) ∧ t = reindexTuple N m σ u := by
    have hmm : zfNat.{u} m ∈ V := TransitiveModel.trans hω (zfNat_mem_omega m)
    have hTm : tuples V X (zfNat m) ∈ V := tuples_mem _ hX _ hmm
    have hd : Definable2 V fun t u ↦
        u ∈ tuples V X (zfNat N) ∧ t ∈ tuples V X (zfNat m) ∧
        ∀ p ∈ F, ∀ a ∈ V, ∀ b ∈ V, p = ZFSet.pair a b → apply t a = apply u b := by
      zfdef [def_app, app_mem]
    refine hd.of_iff fun ρ _ ↦ and_congr_right fun hu ↦ ?_
    constructor
    · rintro ⟨ht, hall⟩
      refine func_ext ((mem_tuples hX (zfNat_mem_omega m)).mp ht)
        ((mem_tuples hX (zfNat_mem_omega m)).mp (reindexTuple_mem_tuples hX σ hu))
        fun idx hidx ↦ ?_
      obtain ⟨i, rfl⟩ := index_cases hidx
      rw [apply_reindexTuple σ (ρ 1) i]
      exact hall (ZFSet.pair (zfNat i.val) (zfNat (σ i).val)) (ZFSet.mem_range.mpr ⟨i, rfl⟩)
        _ (TransitiveModel.trans hω (zfNat_mem_omega i.val))
        _ (TransitiveModel.trans hω (zfNat_mem_omega (σ i).val)) rfl
    · intro he; rw [he]
      refine ⟨reindexTuple_mem_tuples hX σ hu, fun p hp a _ b _ hpe ↦ ?_⟩
      obtain ⟨i, hi⟩ := ZFSet.mem_range.mp hp
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp (hi.trans hpe)
      rw [← h1, ← h2]
      exact apply_reindexTuple σ (ρ 1) i
  have hre_pull : ∀ S ∈ V, ZFSet.sep (fun u ↦ reindexTuple N m σ u ∈ S)
      (tuples V X (zfNat N)) ∈ V := fun S hSm ↦ by
    have hd : Definable1 V fun u ↦ ∃ t ∈ S, u ∈ tuples V X (zfNat N) ∧ t = reindexTuple N m σ u :=
      by zfdef [hdef_re]
    refine (show ZFSet.sep (fun u ↦ reindexTuple N m σ u ∈ S) (tuples V X (zfNat N)) =
        ZFSet.sep (fun u ↦ ∃ t ∈ S, u ∈ tuples V X (zfNat N) ∧ t = reindexTuple N m σ u)
          (tuples V X (zfNat N)) from ZFSet.ext fun u ↦ by
      simp only [ZFSet.mem_sep]
      exact and_congr_right fun hu ↦
        ⟨fun h ↦ ⟨reindexTuple N m σ u, h, hu, rfl⟩, fun ⟨_, ht, _, he⟩ ↦ he ▸ ht⟩) ▸
      sep_mem_of_definable hd hTN
  let E' := ZFSet.pairSep (fun s B ↦ s ∈ dom E ∧
    B = ZFSet.sep (fun u ↦ reindexTuple N m σ u ∈ apply E s) (tuples V X (zfNat N)))
    (dom E) (powersetIn V (tuples V X (zfNat N)))
  have hdomE_m : dom E ∈ V := dom_mem hEm
  have hE'm : E' ∈ V := by
    have hd : Definable2 V fun s B ↦ s ∈ dom E ∧
        ∀ u ∈ V, u ∈ B ↔ u ∈ tuples V X (zfNat N) ∧
          ∃ t ∈ apply E s, u ∈ tuples V X (zfNat N) ∧ t = reindexTuple N m σ u := by
      zfdef [hdef_re, def_app, app_mem]
    refine pairSep_mem (hd.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ ?_)
      hdomE_m (powersetIn_mem hTN)
    have hsm : apply E (ρ 0) ∈ V := apply_mem hEm (TransitiveModel.trans hdomE_m hs)
    have hp := hre_pull (apply E (ρ 0)) hsm
    constructor
    · intro hall; refine ZFSet.ext fun u ↦ ?_
      by_cases hu : u ∈ V
      · rw [hall u hu, ZFSet.mem_sep]
        exact and_congr_right fun htu ↦
          ⟨fun ⟨_, ht, _, he⟩ ↦ he ▸ ht, fun ht ↦ ⟨_, ht, htu, rfl⟩⟩
      · exact ⟨fun h1 ↦ (hu (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hu (TransitiveModel.trans hp h1)).elim⟩
    · intro he u _; rw [he, ZFSet.mem_sep]
      exact and_congr_right fun htu ↦
        ⟨fun ht ↦ ⟨_, ht, htu, rfl⟩, fun ⟨_, ht, _, he⟩ ↦ he ▸ ht⟩
  have hE'f : ZFSet.IsFunc (dom E) (powersetIn V (tuples V X (zfNat N))) E' :=
    ⟨Filling.pairSep_subset, fun s hs ↦ by
      have hsm : apply E s ∈ V := apply_mem hEm (TransitiveModel.trans hdomE_m hs)
      exact ⟨_, Filling.pair_mem_pairSep.mpr ⟨hs,
        (mem_powersetIn hTN).mpr ⟨hre_pull _ hsm, ZFSet.sep_subset⟩, hs, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
  have hE'_app : ∀ s ∈ dom E, apply E' s =
      ZFSet.sep (fun u ↦ reindexTuple N m σ u ∈ apply E s) (tuples V X (zfNat N)) :=
    fun s hs ↦ apply_eq_of_mem (isFunction_of_isFunc hE'f)
      (Filling.pair_mem_pairSep.mpr ⟨hs,
        (mem_powersetIn hTN).mpr ⟨hre_pull _ (apply_mem hEm (TransitiveModel.trans hdomE_m hs)),
          ZFSet.sep_subset⟩, hs, rfl⟩)
  have hdom_eq' : dom E' = dom E := dom_eq_of_isFunc hE'f
  have hce' : IsCodeEval V X (zfNat N) C' E' α r :=
    ⟨hce.ord, isFunction_of_isFunc hE'f, hce.rFun, hce.dom_eq.trans hdom_eq'.symm,
      fun s hs ↦ hce.rank_mem s (hdom_eq' ▸ hs),
      fun s hs ↦ by
        have hsE : s ∈ dom E := hdom_eq' ▸ hs
        have hsm : s ∈ finSeqs ZFSet.omega.{u} := dom_sub_finSeqs_bcl hCsub hce hsE
        rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC1, hE1⟩ |
            ⟨hC1, hsn, hr, hE1⟩ | ⟨hC1, hsn, hE1⟩
        · left
          obtain ⟨i', rfl⟩ := index_cases hi
          refine ⟨zfNat (σ i').val, index_mem (σ i'), j, hj, b, hb,
            ZFSet.mem_sep.mpr ⟨mem_codeBase_of_bcl hsm
              (.inr (.inr ⟨_, index_mem (σ i'), j, hj, b, hb, rfl⟩)),
              s, hsm, .inr (.inr ⟨i', j, hj, b, hb, hC1, rfl⟩)⟩, ?_⟩
          rw [hE'_app s hsE, hE1]
          ext u; simp only [cylSet, ZFSet.mem_sep]
          constructor
          · rintro ⟨hu, _, heq⟩
            exact ⟨hu, by rwa [apply_reindexTuple σ u i'] at heq⟩
          · rintro ⟨hu, heq⟩
            exact ⟨hu, reindexTuple_mem_tuples hX σ hu, by rwa [apply_reindexTuple σ u i']⟩
        · right; left
          refine ⟨ZFSet.mem_sep.mpr ⟨mem_codeBase_of_bcl hsm (.inl rfl),
              s, hsm, .inl ⟨hC1, rfl⟩⟩, hdom_eq'.symm ▸ hsn, hr, ?_⟩
          rw [hE'_app s hsE, hE'_app _ hsn, hE1]
          ext u; simp only [CaptureTraces.neg, ZFSet.mem_sep]
          exact ⟨fun ⟨hu, _, hn⟩ ↦ ⟨hu, fun ⟨_, hm⟩ ↦ hn hm⟩,
            fun ⟨hu, hn⟩ ↦ ⟨hu, reindexTuple_mem_tuples hX σ hu, fun hm ↦ hn ⟨hu, hm⟩⟩⟩
        · right; right
          refine ⟨ZFSet.mem_sep.mpr ⟨mem_codeBase_of_bcl hsm (.inr (.inl rfl)),
              s, hsm, .inr (.inl ⟨hC1, rfl⟩)⟩,
            fun k hk ↦ ⟨hdom_eq'.symm ▸ (hsn k hk).1, (hsn k hk).2⟩, ?_⟩
          rw [hE'_app s hsE, hE1]
          ext u; simp only [ZFSet.mem_sep]
          exact ⟨fun ⟨hu, _, k, hk, hmem⟩ ↦
              ⟨hu, k, hk, by rw [hE'_app _ (hsn k hk).1]; exact ZFSet.mem_sep.mpr ⟨hu, hmem⟩⟩,
            fun ⟨hu, k, hk, hmem⟩ ↦ by
              rw [hE'_app _ (hsn k hk).1] at hmem
              exact ⟨hu, reindexTuple_mem_tuples hX σ hu, k, hk, (ZFSet.mem_sep.mp hmem).2⟩⟩⟩
  refine ⟨hC'sub, hdet', E', hE'm, α, hαm, r, hrm, hce', hdom_eq'.symm ▸ hd0, ?_⟩
  rw [hE'_app ∅ hd0, hA]

/-- Pointwise evaluation equivalence for `reindexCodeOf` in every `W ⊇ V`. -/
theorem evalCodeOn_reindexCodeOf {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {C A u : ZFSet.{u}} {m N : ℕ} (σ : Fin m → Fin N)
    (hCm : C ∈ V) (hev : HasEval V (cantorRealsIn V) (zfNat m) C A)
    (hu : u ∈ tuples W (cantorRealsIn W) (zfNat N)) :
    evalCodeOn W N (reindexCodeOf m N σ C) u ↔
      evalCodeOn W m C (reindexTuple N m σ u) := by
  obtain ⟨A₁, hA₁m, hA₁ev⟩ := hasEval_cantor_lift hVW hCm hev
  have h2 := hasEval_reindexCodeOf (V := W) cantorRealsIn_mem σ (hVW hCm) hA₁ev
  have heq_mem : evalCodeOn W N (reindexCodeOf m N σ C) u ↔
      reindexTuple N m σ u ∈ A₁ := by
    constructor
    · rintro ⟨B, _, hBev, huB⟩
      have he := h2.unique hBev; rw [← he] at huB
      exact (ZFSet.mem_sep.mp huB).2
    · intro hmem
      exact ⟨_, hasEval_mem_val h2, h2, ZFSet.mem_sep.mpr ⟨hu, hmem⟩⟩
  have h2_mem : evalCodeOn W m C (reindexTuple N m σ u) ↔ reindexTuple N m σ u ∈ A₁ :=
    ⟨fun ⟨B, _, hBev, hB⟩ ↦ hA₁ev.unique hBev ▸ hB,
     fun hm ↦ ⟨A₁, hA₁m, hA₁ev, hm⟩⟩
  exact heq_mem.trans h2_mem.symm

/-! ### 3. Constant tail substitution `exists_substConstTailCode` -/

set_option linter.longDeclaration false in
/-- Given a ground Cantor `l`-tuple `z ∈ tuples V (cantorRealsIn V) (zfNat l)`
and a ground code `C` on `n + l` (`0 < n`), produce a ground code `C_z` on `n`
evaluating to `{ u | concatTuple n l u z ∈ eval(C) }` in every extension `W ⊇ V`. -/
theorem exists_substConstTailCode {V : Set ZFSet.{u}} [TransitiveModel V]
    {n l : ℕ} (hn : 0 < n) {C A z : ZFSet.{u}} (hCm : C ∈ V)
    (hev : HasEval V (cantorRealsIn V) (zfNat (n + l)) C A)
    (hz : z ∈ tuples V (cantorRealsIn V) (zfNat l)) :
    ∃ C_z ∈ V, C_z ⊆ codeBase (zfNat n) ∧
      (∃ A_z ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C_z A_z) ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        ∀ u ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n C_z u ↔ evalCodeOn W (n + l) C (concatTuple n l u z) := by
  by_cases hl0 : l = 0
  · subst hl0
    refine ⟨C, hCm, by simpa using hev.1, ⟨A, hasEval_mem_val hev, by simpa using hev⟩,
      fun W _ hVW u hu ↦ ?_⟩
    have hcz : concatTuple n 0 u z = u := func_ext
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + 0))).mp
        (concatTuple_mem_tuples cantorRealsIn_mem hu (cantor_tuples_sub hVW 0 hz)))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hu) fun idx hidx ↦ by
        obtain ⟨q, rfl⟩ := index_cases hidx
        exact apply_concatTuple_lt' q.isLt
    simp [hcz]
  have hl_pos : 0 < l := Nat.pos_of_ne_zero hl0
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hpcb : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcb
  let oneC := negCode (cylCode.{u} 0 0 2)
  let zeroC := cylCode.{u} 0 0 2
  have hone_ev : HasEval V (cantorRealsIn V) (zfNat n) oneC
      (tuples V (cantorRealsIn V) (zfNat n)) := by
    have hc := hasEval_cylCode (V := V) (n := n) hcr hn 0 2
    have heq : tuples V (cantorRealsIn V) (zfNat n) \
        cylSet V (cantorRealsIn V) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 2) =
        tuples V (cantorRealsIn V) (zfNat n) := by
      ext u; simp only [ZFSet.mem_sdiff, cylSet, ZFSet.mem_sep]
      refine ⟨And.left, fun hu ↦ ⟨hu, fun ⟨_, he⟩ ↦ ?_⟩⟩
      have h0n : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
      have huf := (mem_cantorRealsIn.mp
        (apply_mem_codomain ((mem_tuples hcr (zfNat_mem_omega n)).mp hu) h0n)).2
      have hlt := zfNat_mem_iff.mp (he ▸ apply_mem_codomain huf (zfNat_mem_omega 0))
      omega
    exact heq ▸ hasEval_negCode hcr hc
  have hzero_ev : HasEval V (cantorRealsIn V) (zfNat n) zeroC ∅ := by
    have hc := hasEval_cylCode (V := V) (n := n) hcr hn 0 2
    have heq : cylSet V (cantorRealsIn V) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 2) = ∅ := by
      ext u; simp only [cylSet, ZFSet.mem_sep]
      refine ⟨fun ⟨hu, he⟩ ↦ ?_, fun h ↦ (ZFSet.notMem_empty u h).elim⟩
      have h0n : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
      have huf := (mem_cantorRealsIn.mp
        (apply_mem_codomain ((mem_tuples hcr (zfNat_mem_omega n)).mp hu) h0n)).2
      have hlt := zfNat_mem_iff.mp (he ▸ apply_mem_codomain huf (zfNat_mem_omega 0))
      omega
    exact heq ▸ hc
  have hone_m : oneC ∈ V := negCode_mem (cylCode_mem 0 0 2)
  have hzero_m : zeroC ∈ V := cylCode_mem 0 0 2
  have hzm : z ∈ V := TransitiveModel.trans
    (tuples_mem _ hcr _ (TransitiveModel.trans hω (zfNat_mem_omega l))) hz
  have hmk_row : ∀ i ∈ zfNat l,
      ∃ row ∈ funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))),
        ∀ j ∈ ZFSet.omega.{u},
          (apply (apply z i) j = zfNat 1 → apply row j = oneC) ∧
          (apply (apply z i) j ≠ zfNat 1 → apply row j = zeroC) := by
    intro i hi
    have hdef : Definable2 V fun j c ↦
        (apply (apply z i) j = zfNat 1 ∧ c = oneC) ∨
        (apply (apply z i) j ≠ zfNat 1 ∧ c = zeroC) := by
      have _ := TransitiveModel.trans hω (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) hi)
      have _ := TransitiveModel.trans hω (zfNat_mem_omega 1)
      zfdef [def_app, app_mem]
    let row := ZFSet.pairSep (fun j c ↦
        (apply (apply z i) j = zfNat 1 ∧ c = oneC) ∨
        (apply (apply z i) j ≠ zfNat 1 ∧ c = zeroC))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hrm : row ∈ V := pairSep_mem hdef hω hpcb
    have hone_p : oneC ∈ powersetIn V (codeBase (zfNat n)) :=
      (mem_powersetIn hcb).mpr ⟨hone_m, hone_ev.1⟩
    have hzero_p : zeroC ∈ powersetIn V (codeBase (zfNat n)) :=
      (mem_powersetIn hcb).mpr ⟨hzero_m, hzero_ev.1⟩
    have hrf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) row :=
      ⟨Filling.pairSep_subset, fun j hj ↦ by
        by_cases h1 : apply (apply z i) j = zfNat 1
        · exact ⟨oneC, Filling.pair_mem_pairSep.mpr ⟨hj, hone_p, .inl ⟨h1, rfl⟩⟩,
            fun _ hc ↦ (Filling.pair_mem_pairSep.mp hc).2.2.elim And.right
              (fun h2 ↦ (h2.1 h1).elim)⟩
        · exact ⟨zeroC, Filling.pair_mem_pairSep.mpr ⟨hj, hzero_p, .inr ⟨h1, rfl⟩⟩,
            fun _ hc ↦ (Filling.pair_mem_pairSep.mp hc).2.2.elim
              (fun h2 ↦ (h1 h2.1).elim) And.right⟩⟩
    refine ⟨row, (mem_funsIn hω hpcb).mpr ⟨hrm, hrf⟩, fun j hj ↦
      ⟨fun h1 ↦ apply_eq_of_mem (isFunction_of_isFunc hrf)
          (Filling.pair_mem_pairSep.mpr ⟨hj, hone_p, .inl ⟨h1, rfl⟩⟩),
       fun h1 ↦ apply_eq_of_mem (isFunction_of_isFunc hrf)
          (Filling.pair_mem_pairSep.mpr ⟨hj, hzero_p, .inr ⟨h1, rfl⟩⟩)⟩⟩
  have hdef_g : Definable2 V fun i row ↦
      ∀ p ∈ V, p ∈ row ↔ ∃ j ∈ ZFSet.omega.{u},
        (apply (apply z i) j = zfNat 1 ∧ p = ZFSet.pair j oneC) ∨
        (apply (apply z i) j ≠ zfNat 1 ∧ p = ZFSet.pair j zeroC) := by
    have _ := TransitiveModel.trans hω (zfNat_mem_omega 1)
    zfdef [def_app, app_mem]
  obtain ⟨g, hgm, hgf, hg_spec⟩ :=
    exists_selector_of_definable (TransitiveModel.trans hω (zfNat_mem_omega l))
      (funsIn_mem hω hpcb) hdef_g fun i hi ↦ by
        obtain ⟨row, hrow, happ⟩ := hmk_row i hi
        obtain ⟨_, hrf⟩ := (mem_funsIn hω hpcb).mp hrow
        refine ⟨row, hrow, fun p _ ↦ ?_⟩
        constructor
        · intro hp
          obtain ⟨j, hj, c, _, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hp)
          have hce := apply_eq_of_mem (isFunction_of_isFunc hrf) hp
          by_cases h1 : apply (apply z i) j = zfNat 1
          · exact ⟨j, hj, .inl ⟨h1, by rw [← hce, (happ j hj).1 h1]⟩⟩
          · exact ⟨j, hj, .inr ⟨h1, by rw [← hce, (happ j hj).2 h1]⟩⟩
        · rintro ⟨j, hj, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩
          · have : apply row j = oneC := (happ j hj).1 h1
            rw [← this]; exact CaptureVertices.graph hrf hj
          · have : apply row j = zeroC := (happ j hj).2 h1
            rw [← this]; exact CaptureVertices.graph hrf hj
  have hg_app : ∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u},
      (apply (apply z i) j = zfNat 1 → apply (apply g i) j = oneC) ∧
      (apply (apply z i) j ≠ zfNat 1 → apply (apply g i) j = zeroC) := by
    intro i hi j hj
    have hrm := apply_mem_codomain hgf hi
    have hrf := ((mem_funsIn hω hpcb).mp hrm).2
    have hpm : ZFSet.pair j (apply (apply g i) j) ∈ V :=
      pair_mem (TransitiveModel.trans hω hj)
        (apply_mem (TransitiveModel.trans (funsIn_mem hω hpcb) hrm) (TransitiveModel.trans hω hj))
    obtain ⟨j', _, hdisj⟩ := (hg_spec i hi _ hpm).mp (CaptureVertices.graph hrf hj)
    rcases hdisj with ⟨h1, he⟩ | ⟨h1, he⟩
    · obtain ⟨rfl, hc⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun _ ↦ hc, fun hn ↦ (hn h1).elim⟩
    · obtain ⟨rfl, hc⟩ := ZFSet.pair_inj.mp he
      exact ⟨fun h1' ↦ (h1 h1').elim, fun _ ↦ hc⟩
  have hg_ev : ∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u},
      apply (apply g i) j ∈ V ∧
      ∃ B ∈ V, HasEval V (cantorRealsIn V) (zfNat n) (apply (apply g i) j) B := by
    intro i hi j hj
    by_cases h1 : apply (apply z i) j = zfNat 1
    · rw [(hg_app i hi j hj).1 h1]
      exact ⟨hone_m, _, tuples_mem _ hcr _ (TransitiveModel.trans hω (zfNat_mem_omega n)), hone_ev⟩
    · rw [(hg_app i hi j hj).2 h1]
      exact ⟨hzero_m, ∅, empty_mem V, hzero_ev⟩
  have hst := hasEval_substTailCode hn hl_pos hgm hCm hg_ev hev
  refine ⟨substTailCode n l g C, hst.1, hst.2.1, hst.2.2.1, fun W _ hVW u hu ↦ ?_⟩
  rw [hst.2.2.2 W hVW u hu]
  have hum : u ∈ W := TransitiveModel.trans
    (tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hu
  have hbt : bitTuple W n l g u = z := by
    have hbf : ZFSet.IsFunc (zfNat l) (cantorRealsIn W) (bitTuple W n l g u) :=
      (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp
        (bitTuple_mem (n := n) (hVW hgm) hum)
    have hzfW : ZFSet.IsFunc (zfNat l) (cantorRealsIn W) z :=
      (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp (cantor_tuples_sub hVW l hz)
    refine func_ext hbf hzfW fun i hi ↦ ?_
    have h1 := mem_cantorRealsIn.mp (apply_mem_codomain hbf hi)
    have h2 := mem_cantorRealsIn.mp (apply_mem_codomain hzfW hi)
    refine func_ext h1.2 h2.2 fun j hj ↦ ?_
    have hbw : apply (apply (bitTuple W n l g u) i) j ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (apply_mem_codomain h1.2 hj)
    have hbit := apply_bitTuple_iff (W := W) (n := n) (k := l) (hVW hgm) hum hi hj hbw
    have hzj_in : apply (apply z i) j ∈ zfNat 2 := apply_mem_codomain h2.2 hj
    have hzj_cases : apply (apply z i) j = zfNat 0 ∨ apply (apply z i) j = zfNat 1 := by
      rcases ZFSet.mem_insert_iff.mp hzj_in with h | h
      · exact .inr h
      · exact .inl (by simpa [zfNat] using h)
    rcases hzj_cases with h0 | h1e
    · rw [h0]
      have hne : (zfNat.{u} 0 : ZFSet.{u}) ≠ zfNat 1 := zfNat0_ne_zfNat1_bcl
      have hnot : ¬ evalCodeOn W n zeroC u := by
        rintro ⟨B, _, hBev, huB⟩
        have hcylW := hasEval_cylCode (V := W) (n := n) cantorRealsIn_mem hn 0 2
        have hcyl_m : u ∈ cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 2) :=
          hcylW.unique hBev ▸ huB
        have h0_lt : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
        have huf := (mem_cantorRealsIn.mp
          (apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hu)
            h0_lt)).2
        have hlt := zfNat_mem_iff.mp ((ZFSet.mem_sep.mp hcyl_m).2 ▸
          apply_mem_codomain huf (zfNat_mem_omega 0))
        omega
      have hge : apply (apply g i) j = zeroC := (hg_app i hi j hj).2 (by rw [h0]; exact hne)
      have hiff := hbit
      rw [hge] at hiff
      have hb_cases : apply (apply (bitTuple W n l g u) i) j = zfNat 0 ∨
          apply (apply (bitTuple W n l g u) i) j = zfNat 1 := by
        rcases ZFSet.mem_insert_iff.mp (apply_mem_codomain h1.2 hj) with h | h
        · exact .inr h
        · exact .inl (by simpa [zfNat] using h)
      rcases hb_cases with hb0 | hb1
      · exact hb0
      · exfalso
        exact (hiff.mp rfl).elim
          (fun h ↦ hnot h.1) (fun h ↦ hne (h.2.symm.trans hb1))
    · rw [h1e]
      have hge : apply (apply g i) j = oneC := (hg_app i hi j hj).1 h1e
      have hpos : evalCodeOn W n oneC u := by
        have hcylW := hasEval_cylCode (V := W) (n := n) cantorRealsIn_mem hn 0 2
        have hnegW := hasEval_negCode (V := W) cantorRealsIn_mem hcylW
        refine ⟨_, hasEval_mem_val hnegW, hnegW, ZFSet.mem_sdiff.mpr ⟨hu, fun hc ↦ ?_⟩⟩
        have h0_lt : zfNat.{u} 0 ∈ zfNat n := zfNat_mem_iff.mpr hn
        have huf := (mem_cantorRealsIn.mp
          (apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hu)
            h0_lt)).2
        have hlt := zfNat_mem_iff.mp ((ZFSet.mem_sep.mp hc).2 ▸
          apply_mem_codomain huf (zfNat_mem_omega 0))
        omega
      have hiff := hbit
      rw [hge] at hiff
      have hb_cases : apply (apply (bitTuple W n l g u) i) j = zfNat 0 ∨
          apply (apply (bitTuple W n l g u) i) j = zfNat 1 := by
        rcases ZFSet.mem_insert_iff.mp (apply_mem_codomain h1.2 hj) with h | h
        · exact .inr h
        · exact .inl (by simpa [zfNat] using h)
      rcases hb_cases with hb0 | hb1
      · exfalso
        exact (hiff.mp rfl).elim
          (fun h ↦ zfNat0_ne_zfNat1_bcl (hb0.symm.trans h.2)) (fun h ↦ h.1 hpos)
      · exact hb1
  rw [hbt]

/-! ### 4. Name restriction to a quotient carrier and positivity transfer -/

/-- Restriction of a `Q`-name to conditions in `res`, preserving `val H τ`
whenever `H ⊆ res`. -/
private def restrictNameBCL (res τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : { z // z ∈ τ ∧ ∃ σ q, z = ZFSet.pair σ q ∧ q ∈ res } ↦
    let σ := Classical.choose p.property.2
    let q := Classical.choose (Classical.choose_spec p.property.2)
    ZFSet.pair (restrictNameBCL res σ) q
termination_by τ.rank
decreasing_by
  have hp := Classical.choose_spec (Classical.choose_spec p.property.2)
  exact rank_lt_of_pair_mem_left (hp.1 ▸ p.property.1)

private theorem mem_restrictNameBCL {res τ z : ZFSet.{u}} :
    z ∈ restrictNameBCL res τ ↔ ∃ σ q, ZFSet.pair σ q ∈ τ ∧ q ∈ res ∧
      z = ZFSet.pair (restrictNameBCL res σ) q := by
  conv_lhs => unfold restrictNameBCL
  rw [ZFSet.mem_range]; constructor
  · rintro ⟨⟨w, hw, hex⟩, rfl⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    exact ⟨_, _, hsp.1 ▸ hw, hsp.2, rfl⟩
  · rintro ⟨σ, q, hsq, hqr, rfl⟩
    let hex : ∃ σ' q', ZFSet.pair σ q = ZFSet.pair σ' q' ∧ q' ∈ res := ⟨σ, q, rfl, hqr⟩
    have hsp := Classical.choose_spec (Classical.choose_spec hex)
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hsp.1
    exact ⟨⟨ZFSet.pair σ q, hsq, hex⟩, by
      dsimp only
      exact congrArg₂ ZFSet.pair (congrArg (restrictNameBCL res) h1.symm) h2.symm⟩

private theorem restrictNameBCL_isName {res τ : ZFSet.{u}} :
    IsName res (restrictNameBCL res τ) := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    refine isName_iff.mpr fun z hz ↦ ?_
    obtain ⟨σ, q, hsq, hqr, rfl⟩ := mem_restrictNameBCL.mp hz
    exact ⟨restrictNameBCL res σ, q, rfl, hqr,
      ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq) rfl⟩

private def IsResApproxBCL (res F : ZFSet.{u}) : Prop :=
  IsFunction F ∧
  (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧ z = ZFSet.pair (apply F σ) q)

private theorem resApproxBCL_agree {res F : ZFSet.{u}} (hF : IsResApproxBCL res F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) : apply F x = restrictNameBCL res x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    ext z
    rw [hF.2.2 x hx, mem_restrictNameBCL]
    constructor
    · rintro ⟨σ, hσ, q, hqr, hsq, rfl⟩
      rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, q, hsq, hqr, rfl⟩
    · rintro ⟨σ, q, hsq, hqr, rfl⟩
      have hσ : σ ∈ dom x := mem_dom.mpr ⟨q, hsq⟩
      rw [← ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) (hF.2.1 x hx σ hσ) rfl]
      exact ⟨σ, hσ, q, hqr, hsq, rfl⟩

private theorem restrictNameBCL_mem {W : Set ZFSet.{u}} [TransitiveModel W]
    {res τ : ZFSet.{u}} (hres : res ∈ W) (hτ : τ ∈ W) :
    restrictNameBCL res τ ∈ W := by
  have hdom_d : Definable2 W fun a b ↦ a ∈ dom b := by
    have h : Definable2 W fun a b ↦ ∃ y ∈ W, ZFSet.pair a y ∈ b := by zfdef
    exact h.of_iff fun ρ hρ ↦
      ⟨fun ⟨y, _, hy⟩ ↦ mem_dom.mpr ⟨y, hy⟩,
       fun h ↦ by
         obtain ⟨y, hy⟩ := mem_dom.mp h
         exact ⟨y, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hy⟩), hy⟩⟩
  have hdef : Definable1 W (IsResApproxBCL res) := by
    have hfun : Definable1 W IsFunction := by
      have h : Definable1 W fun F ↦
          (∀ z ∈ F, ∃ a ∈ W, ∃ b ∈ W, z = ZFSet.pair a b) ∧
          (∀ a ∈ W, ∀ b₁ ∈ W, ∀ b₂ ∈ W, ZFSet.pair a b₁ ∈ F → ZFSet.pair a b₂ ∈ F → b₁ = b₂) := by
        zfdef
      exact h.of_iff fun ρ hρ ↦ by
        have hF := hρ 0
        have hp_mem : ∀ {z}, z ∈ ρ 0 → ∀ {a b}, z = ZFSet.pair a b → a ∈ W ∧ b ∈ W :=
          fun {z} hz {a b} he ↦ by
            have hm := TransitiveModel.trans hF hz; rw [he] at hm
            exact ⟨TransitiveModel.trans (TransitiveModel.trans hm
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) (ZFSet.mem_insert a {b}),
              TransitiveModel.trans (TransitiveModel.trans hm
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
        constructor
        · rintro ⟨h1, h2⟩
          exact ⟨fun z hz ↦ let ⟨a, _, b, _, he⟩ := h1 z hz; ⟨a, b, he⟩,
            fun a b₁ b₂ h1' h2' ↦
              let ⟨ha, hb₁⟩ := hp_mem h1' rfl; let ⟨_, hb₂⟩ := hp_mem h2' rfl
              h2 a ha b₁ hb₁ b₂ hb₂ h1' h2'⟩
        · rintro ⟨h1, h2⟩
          exact ⟨fun z hz ↦ let ⟨a, b, he⟩ := h1 z hz
              let ⟨ha, hb⟩ := hp_mem hz he; ⟨a, ha, b, hb, he⟩,
            fun a _ b₁ _ b₂ _ h1' h2' ↦ h2 a b₁ b₂ h1' h2'⟩
    have hcl : Definable1 W fun F ↦ ∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F := by
      have h : Definable1 W fun F ↦ ∀ x ∈ W, x ∈ dom F → ∀ σ ∈ W, σ ∈ dom x → σ ∈ dom F := by
        zfdef [hdom_d]
      exact h.of_iff fun ρ hρ ↦
        ⟨fun hh x hx σ hσ ↦ hh x (TransitiveModel.trans (dom_mem (hρ 0)) hx) hx
            σ (TransitiveModel.trans (dom_mem (TransitiveModel.trans (dom_mem (hρ 0)) hx)) hσ) hσ,
         fun hh x _ hx σ _ hσ ↦ hh x hx σ hσ⟩
    have hbody : Definable1 W fun F ↦
        ∀ x ∈ W, x ∈ dom F → ∀ z ∈ W, z ∈ apply F x ↔
          ∃ σ ∈ W, σ ∈ dom x ∧ ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
            ∃ y ∈ W, y = apply F σ ∧ z = ZFSet.pair y q := by
      zfdef [hdom_d, def_app, app_mem]
    refine (hfun.and (hcl.and hbody)).of_iff fun ρ hρ ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
    constructor
    · intro h x hx z
      have hxW := TransitiveModel.trans (dom_mem (hρ 0)) hx
      have hfxW := apply_mem (hρ 0) hxW
      by_cases hzW : z ∈ W
      · rw [h x hxW hx z hzW]
        exact exists_congr fun σ ↦
          ⟨fun ⟨_, hσ, q, hqr, hsq, y, _, hy, hz⟩ ↦ ⟨hσ, q, hqr, hsq, by rwa [← hy]⟩,
           fun ⟨hσ, q, hqr, hsq, hz⟩ ↦
             let hσW := TransitiveModel.trans (dom_mem hxW) hσ
             ⟨hσW, hσ, q, hqr, hsq, apply (ρ 0) σ, apply_mem (hρ 0) hσW, rfl, hz⟩⟩
      · refine ⟨fun h1 ↦ (hzW (TransitiveModel.trans hfxW h1)).elim, ?_⟩
        rintro ⟨σ, hσ, q, hqr, hsq, rfl⟩
        exact (hzW (pair_mem (apply_mem (hρ 0) (TransitiveModel.trans (dom_mem hxW) hσ))
          (TransitiveModel.trans hres hqr))).elim
    · intro h x hxW hx z _
      rw [h x hx z]
      exact exists_congr fun σ ↦
        ⟨fun ⟨hσ, q, hqr, hsq, hz⟩ ↦
            let hσW := TransitiveModel.trans (dom_mem hxW) hσ
            ⟨hσW, hσ, q, hqr, hsq, apply (ρ 0) σ, apply_mem (hρ 0) hσW, rfl, hz⟩,
         fun ⟨_, hσ, q, hqr, hsq, y, _, hy, hz⟩ ↦ ⟨hσ, q, hqr, hsq, by rwa [← hy]⟩⟩
  suffices hEx : ∀ x ∈ W, ∃ F ∈ W, IsResApproxBCL res F ∧ x ∈ dom F by
    obtain ⟨F, hFm, hF, hdom⟩ := hEx τ hτ
    rw [← resApproxBCL_agree hF hdom]
    exact apply_mem hFm (TransitiveModel.trans (dom_mem hFm) hdom)
  intro x
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    intro hxW
    have hD_m : dom x ∈ W := dom_mem hxW
    have hR_def : Definable2 W fun σ F ↦ IsResApproxBCL res F ∧ σ ∈ dom F :=
      ((hdef.reindex (fun _ ↦ 1)).and hdom_d).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨S, hSm, hSspec⟩ := TransitiveModel.collection_of_definable hR_def hD_m fun σ hσ ↦
      ih σ.rank (by rw [← hr]; exact rank_lt_of_mem_dom hσ) σ rfl (TransitiveModel.trans hD_m hσ)
    let U := ZFSet.sUnion (ZFSet.sep (IsResApproxBCL res) S)
    have hUm : U ∈ W := sUnion_mem (sep_mem_of_definable hdef hSm)
    have hUfn : IsFunction U := by
      refine ⟨fun z hz ↦ ?_, fun a b₁ b₂ h1 h2 ↦ ?_⟩
      · obtain ⟨F, hF, hFz⟩ := ZFSet.mem_sUnion.mp hz
        exact (ZFSet.mem_sep.mp hF).2.1.1 z hFz
      · obtain ⟨F₁, hF₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
        obtain ⟨F₂, hF₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
        have h1a := (ZFSet.mem_sep.mp hF₁).2
        have h2a := (ZFSet.mem_sep.mp hF₂).2
        rw [← apply_eq_of_mem h1a.1 h1', ← apply_eq_of_mem h2a.1 h2',
            resApproxBCL_agree h1a (mem_dom.mpr ⟨b₁, h1'⟩),
            resApproxBCL_agree h2a (mem_dom.mpr ⟨b₂, h2'⟩)]
    have hUapp : ∀ {F a : ZFSet.{u}}, F ∈ ZFSet.sep (IsResApproxBCL res) S → a ∈ dom F →
        apply U a = apply F a := fun {F a} hF ha ↦
      apply_eq_of_mem hUfn
        (ZFSet.mem_sUnion.mpr ⟨F, hF, pair_apply_mem (ZFSet.mem_sep.mp hF).2.1 ha⟩)
    have hUcl : ∀ a ∈ dom U, ∀ σ ∈ dom a, σ ∈ dom U := fun a ha σ hσ ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      obtain ⟨F, hF, hFy⟩ := ZFSet.mem_sUnion.mp hy
      obtain ⟨w, hw⟩ := mem_dom.mp ((ZFSet.mem_sep.mp hF).2.2.1 a (mem_dom.mpr ⟨y, hFy⟩) σ hσ)
      exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, hF, hw⟩⟩
    have hD_sub_U : ∀ σ ∈ dom x, σ ∈ dom U := fun σ hσ ↦ by
      obtain ⟨F, hFS, hFa, hσF⟩ := hSspec σ hσ
      obtain ⟨w, hw⟩ := mem_dom.mp hσF
      exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, ZFSet.mem_sep.mpr ⟨hFS, hFa⟩, hw⟩⟩
    let rx := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
      z = ZFSet.pair (apply U σ) q) (ZFSet.prod (ran U) res)
    have hrxm : rx ∈ W := by
      have _ := ran_mem hUm
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem (ran_mem hUm) hres)
    have hrx_eq : ∀ z, z ∈ rx ↔ ∃ σ ∈ dom x, ∃ q ∈ res, ZFSet.pair σ q ∈ x ∧
        z = ZFSet.pair (apply U σ) q := fun z ↦ by
      simp only [rx, ZFSet.mem_sep]
      exact ⟨And.right, fun ⟨σ, hσ, q, hqr, hsq, hz⟩ ↦
        ⟨hz ▸ ZFSet.pair_mem_prod.mpr
          ⟨mem_ran.mpr ⟨σ, pair_apply_mem hUfn (hD_sub_U σ hσ)⟩, hqr⟩,
         σ, hσ, q, hqr, hsq, hz⟩⟩
    have hrx_val : rx = restrictNameBCL res x := by
      ext z; rw [hrx_eq, mem_restrictNameBCL]
      constructor
      · rintro ⟨σ, hσ, q, hqr, hsq, rfl⟩
        obtain ⟨F₀, hF₀S, hF₀a, hσF₀⟩ := hSspec σ hσ
        have hF₀m := ZFSet.mem_sep.mpr ⟨hF₀S, hF₀a⟩
        rw [hUapp hF₀m hσF₀, resApproxBCL_agree hF₀a hσF₀]
        exact ⟨σ, q, hsq, hqr, rfl⟩
      · rintro ⟨σ, q, hsq, hqr, rfl⟩
        have hσ : σ ∈ dom x := mem_dom.mpr ⟨q, hsq⟩
        obtain ⟨F₀, hF₀S, hF₀a, hσF₀⟩ := hSspec σ hσ
        have hF₀m := ZFSet.mem_sep.mpr ⟨hF₀S, hF₀a⟩
        exact ⟨σ, hσ, q, hqr, hsq, by rw [hUapp hF₀m hσF₀, resApproxBCL_agree hF₀a hσF₀]⟩
    let F' := insert (ZFSet.pair x rx) U
    have hF'm : F' ∈ W := insert_mem (pair_mem hxW hrxm) hUm
    have hF'fn : IsFunction F' := by
      refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (fun h ↦ ⟨x, rx, h⟩) (hUfn.1 z),
        fun a b₁ b₂ h1 h2 ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | u1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with e2 | u2
      · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
      · have hax := (ZFSet.pair_inj.mp e1).1; subst hax
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp u2
        have hxa := (ZFSet.mem_sep.mp hF).2
        have h2eq : b₂ = restrictNameBCL res a :=
          (apply_eq_of_mem hxa.1 hFa).symm.trans (resApproxBCL_agree hxa (mem_dom.mpr ⟨b₂, hFa⟩))
        exact (ZFSet.pair_inj.mp e1).2.trans (hrx_val.trans h2eq.symm)
      · have hax := (ZFSet.pair_inj.mp e2).1; subst hax
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp u1
        have hxa := (ZFSet.mem_sep.mp hF).2
        have h1eq : b₁ = restrictNameBCL res a :=
          (apply_eq_of_mem hxa.1 hFa).symm.trans (resApproxBCL_agree hxa (mem_dom.mpr ⟨b₁, hFa⟩))
        exact h1eq.trans (hrx_val.symm.trans (ZFSet.pair_inj.mp e2).2.symm)
      · exact hUfn.2 a b₁ b₂ u1 u2
    have hF'app_U : ∀ {a : ZFSet.{u}}, a ∈ dom U → apply F' a = apply U a := fun {a} ha ↦
      apply_eq_of_mem hF'fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hUfn ha))
    have hF'app_x : apply F' x = rx := apply_eq_of_mem hF'fn (ZFSet.mem_insert _ _)
    refine ⟨F', hF'm, ⟨hF'fn, ?_, ?_⟩, mem_dom.mpr ⟨rx, ZFSet.mem_insert _ _⟩⟩
    · intro a ha σ hσ
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hy with he | hu
      · have hax := (ZFSet.pair_inj.mp he).1; subst hax
        obtain ⟨w, hw⟩ := mem_dom.mp (hD_sub_U σ hσ)
        exact mem_dom.mpr ⟨w, ZFSet.mem_insert_of_mem _ hw⟩
      · obtain ⟨w, hw⟩ := mem_dom.mp (hUcl a (mem_dom.mpr ⟨y, hu⟩) σ hσ)
        exact mem_dom.mpr ⟨w, ZFSet.mem_insert_of_mem _ hw⟩
    · intro a ha z
      obtain ⟨y, hy⟩ := mem_dom.mp ha
      rcases ZFSet.mem_insert_iff.mp hy with he | hu
      · have hax := (ZFSet.pair_inj.mp he).1; subst hax
        rw [hF'app_x, hrx_eq]
        exact exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            by rw [hF'app_U (hD_sub_U σ hσ)]
      · have haU := mem_dom.mpr ⟨y, hu⟩
        obtain ⟨F, hF, hFa⟩ := ZFSet.mem_sUnion.mp hu
        have hxa := (ZFSet.mem_sep.mp hF).2
        have haF := mem_dom.mpr ⟨y, hFa⟩
        rw [hF'app_U haU, hUapp hF haF, hxa.2.2 a haF]
        exact exists_congr fun σ ↦ and_congr_right fun hσ ↦
          exists_congr fun q ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ by
            have hσF := hxa.2.1 a haF σ hσ
            have hσU : σ ∈ dom U := by
              obtain ⟨w, hw⟩ := mem_dom.mp hσF
              exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨F, hF, hw⟩⟩
            rw [hF'app_U hσU, hUapp hF hσF]

private theorem val_restrictNameBCL {res τ : ZFSet.{u}} {H : Set ZFSet.{u}} (hH : H ⊆ res) :
    val H (restrictNameBCL res τ) = val H τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind α ih =>
    ext x
    rw [Forcing.mem_val, Forcing.mem_val]
    constructor
    · rintro ⟨σ', q, hmem, hqH, rfl⟩
      obtain ⟨σ, q', hsq, -, heq⟩ := mem_restrictNameBCL.mp hmem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨σ, q, hsq, hqH,
        (ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq) rfl).symm⟩
    · rintro ⟨σ, q, hsq, hqH, rfl⟩
      exact ⟨restrictNameBCL res σ, q, mem_restrictNameBCL.mpr ⟨σ, q, hsq, hH hqH, rfl⟩,
        hqH, ih σ.rank (by rw [← hr]; exact rank_lt_of_pair_mem_left hsq) rfl⟩

/-- `Uniform` predicate for `ρ 0 = zfNat k` for a fixed natural `k`. -/
private theorem uniform_eq_zfNat_bcl (k : ℕ) : TreePoset.Uniform.{u} fun _ _ ρ ↦
    ρ 0 = zfNat.{u} k := by
  induction k with
  | zero =>
    exact (TreePoset.Uniform.of_iff (by uform : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ x ∈ V, x ∉ ρ 0) fun V _ ρ hρ ↦ by
      constructor
      · intro h; ext x; exact ⟨fun hx ↦ (h x (TransitiveModel.trans (hρ 0) hx) hx).elim,
          fun hx ↦ (ZFSet.notMem_empty x hx).elim⟩
      · rintro he x _; rw [he]; exact ZFSet.notMem_empty x)
  | succ k ih =>
    have h := TreePoset.Uniform.ex (ih.and (by uform : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ x ∈ V, x ∈ ρ 1 ↔ x = ρ 0 ∨ x ∈ ρ 0))
    exact h.of_iff fun V _ ρ hρ ↦ by
      have hk : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      constructor
      · rintro ⟨a, _, ha, hall⟩
        change a = zfNat k at ha
        subst ha; ext x
        by_cases hx : x ∈ V
        · exact (hall x hx).trans (ZFSet.mem_insert_iff).symm
        · exact ⟨fun h1 ↦ (hx (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (hx (TransitiveModel.trans (insert_mem hk hk) h1)).elim⟩
      · intro he; refine ⟨zfNat k, hk, rfl, fun x _ ↦ ?_⟩
        change x ∈ ρ 0 ↔ x = zfNat k ∨ x ∈ zfNat k
        rw [he]; exact ZFSet.mem_insert_iff

/-- `Uniform` predicate for `ρ 0 ∈ cantorRealsIn V`. -/
private theorem uniform_mem_cantorRealsIn_bcl : TreePoset.Uniform.{u} fun V _ ρ ↦
    ρ 0 ∈ cantorRealsIn V := by
  have h2 := uniform_eq_zfNat_bcl.{u} 2
  have hbody : TreePoset.Uniform.{u} fun V _ ρ ↦
      (∀ z ∈ ρ 1, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ρ 0, z = ZFSet.pair j b) ∧
      (∀ j ∈ ZFSet.omega.{u}, ∃ b ∈ ρ 0, ZFSet.pair j b ∈ ρ 1 ∧
        ∀ b' ∈ V, ZFSet.pair j b' ∈ ρ 1 → b' = b) := by
    uform
  exact (TreePoset.Uniform.ex (h2.and hbody)).of_iff fun V _ ρ hρ ↦ by
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    rw [mem_cantorRealsIn]
    constructor
    · rintro ⟨t, _, ht, hsub, htot⟩
      change t = zfNat 2 at ht; subst ht
      refine ⟨hρ 0, fun z hz ↦ ?_, fun j hj ↦ ?_⟩
      · obtain ⟨j, hj, b, hb, rfl⟩ := hsub z hz; exact ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩
      · obtain ⟨b, hb, hjb, hu⟩ := htot j hj
        exact ⟨b, hjb, fun b' hb' ↦
          hu b' (TransitiveModel.trans
            (TransitiveModel.trans (TransitiveModel.trans (hρ 0) hb')
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) hb'⟩
    · rintro ⟨_, hsub, htot⟩
      exact ⟨zfNat 2, h2m, rfl,
        fun z hz ↦ let ⟨j, hj, b, hb, he⟩ := ZFSet.mem_prod.mp (hsub hz)
            ⟨j, hj, b, hb, he⟩,
        fun j hj ↦ let ⟨b, hjb, hu⟩ := htot j hj
          ⟨b, (ZFSet.pair_mem_prod.mp (hsub hjb)).2, hjb, fun b' _ hb' ↦ hu b' hb'⟩⟩

/-- `Uniform` predicate for `ρ 0 ∈ tuples V (cantorRealsIn V) (zfNat k)` for fixed `k`. -/
private theorem uniform_mem_tuples_cantor_bcl (k : ℕ) : TreePoset.Uniform.{u} fun V _ ρ ↦
    ρ 0 ∈ tuples V (cantorRealsIn V) (zfNat k) := by
  have hcm := uniform_mem_cantorRealsIn_bcl.{u}
  have hnk := uniform_eq_zfNat_bcl.{u} k
  have hmem01 : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 1 := ⟨.mem 0 1, fun _ _ _ _ ↦ Iff.rfl⟩
  have hpair : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 2 = ZFSet.pair (ρ 1) (ρ 0) := by uform
  have hpair_in : TreePoset.Uniform.{u} fun _ _ ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2 := by uform
  have hsub : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ z ∈ ρ 0, ∃ a ∈ ρ 1, ∃ b ∈ V, b ∈ cantorRealsIn V ∧ z = ZFSet.pair a b :=
    (TreePoset.Uniform.ex
      ((hmem01.reindex (fun | 0 => 0 | _ => 1)).and
        (TreePoset.Uniform.ex
          ((hmem01.reindex (fun | 0 => 0 | _ => 3)).and
            (TreePoset.Uniform.ex (hcm.and hpair)))).not)).not.of_iff
      fun V _ ρ hρ ↦ by
        constructor
        · intro hh z hz
          have hzm : z ∈ V := TransitiveModel.trans (hρ 0) hz
          exact by_contra fun hn ↦ hh ⟨z, hzm, hz, fun ⟨a, ham, ha, b, hbm, hb, he⟩ ↦
            hn ⟨a, ha, b, hbm, hb, he⟩⟩
        · rintro hall ⟨z, _, hz, hn⟩
          exact hn (let ⟨a, ha, b, hbm, hb, he⟩ := hall z hz
            ⟨a, TransitiveModel.trans (hρ 1) ha, ha, b, hbm, hb, he⟩)
  have htot : TreePoset.Uniform.{u} fun V _ ρ ↦
      ∀ a ∈ ρ 1, ∃ b ∈ V, b ∈ cantorRealsIn V ∧ ZFSet.pair a b ∈ ρ 0 ∧
        ∀ b' ∈ V, ZFSet.pair a b' ∈ ρ 0 → b' = b :=
    (TreePoset.Uniform.ex
      ((hmem01.reindex (fun | 0 => 0 | _ => 2)).and
        (TreePoset.Uniform.ex
          (hcm.and
            ((hpair_in.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).and
              (by uform : TreePoset.Uniform.{u} fun V _ ρ ↦
                ∀ b' ∈ V, ZFSet.pair (ρ 1) b' ∈ ρ 2 → b' = ρ 0)))).not)).not.of_iff
      fun V _ ρ hρ ↦ by
        simp only [envCons]; constructor
        · intro hh a ha
          have ham : a ∈ V := TransitiveModel.trans (hρ 1) ha
          exact by_contra fun hn ↦ hh ⟨a, ham, ha, hn⟩
        · rintro hall ⟨a, _, ha, hn⟩; exact hn (hall a ha)
  have hbody := hsub.and htot
  exact (TreePoset.Uniform.ex (hnk.and (hbody.reindex (fun | 0 => 1 | _ => 0)))).of_iff
    fun V _ ρ hρ ↦ by
      have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      rw [mem_tuples cantorRealsIn_mem (zfNat_mem_omega k)]
      constructor
      · rintro ⟨n, _, hn, h1, h2⟩
        change n = zfNat k at hn; subst hn
        exact ⟨fun z hz ↦ by
            obtain ⟨a, ha, b, _, hb, rfl⟩ := h1 z hz
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          fun a ha ↦ by
            obtain ⟨b, _, _, hab, hu⟩ := h2 a ha
            exact ⟨b, hab, fun b' hb' ↦
              hu b' (TransitiveModel.trans
                (TransitiveModel.trans (TransitiveModel.trans (hρ 0) hb')
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) hb'⟩⟩
      · rintro ⟨h1, h2⟩
        exact ⟨zfNat k, hkm, rfl,
          fun z hz ↦ by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz)
            exact ⟨a, ha, b, (mem_cantorRealsIn.mp hb).1, hb, rfl⟩,
          fun a ha ↦ by
            obtain ⟨b, hab, hu⟩ := h2 a ha
            have hb := (ZFSet.pair_mem_prod.mp (h1 hab)).2
            exact ⟨b, (mem_cantorRealsIn.mp hb).1, hb, hab, fun b' _ hb' ↦ hu b' hb'⟩⟩

/-- Helper: `Uniform` predicate for `Distinct (zfNat k) (ρ 0)` for fixed `k`. -/
private theorem uniform_distinct_bcl (k : ℕ) : TreePoset.Uniform.{u} fun _ _ ρ ↦
    Distinct (zfNat k) (ρ 0) := by
  have hnk := uniform_eq_zfNat_bcl.{u} k
  have hbody : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ i ∈ ρ 0, ∀ j ∈ ρ 0, apply (ρ 1) i = apply (ρ 1) j → i = j := by
    uform [CaptureFormula.Term.value]
  exact (TreePoset.Uniform.ex (hnk.and hbody)).of_iff fun V _ ρ _ ↦ by
    have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
    exact ⟨fun ⟨n, _, hn, h⟩ ↦ hn ▸ h, fun h ↦ ⟨zfNat k, hkm, rfl, h⟩⟩

/-- Helper: `Uniform` predicate for `Avoids (zfNat k) (ρ 0) (ρ 1)` for fixed `k`. -/
private theorem uniform_avoids_bcl (k : ℕ) : TreePoset.Uniform.{u} fun _ _ ρ ↦
    CaptureVertices.Avoids (zfNat k) (ρ 0) (ρ 1) := by
  have hnk := uniform_eq_zfNat_bcl.{u} k
  have hbody : TreePoset.Uniform.{u} fun _ _ ρ ↦
      ∀ i ∈ ρ 0, apply (ρ 1) i ∉ ρ 2 := by
    uform [CaptureFormula.Term.value]
  exact (TreePoset.Uniform.ex (hnk.and hbody)).of_iff fun V _ ρ _ ↦ by
    have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
    exact ⟨fun ⟨n, _, hn, h⟩ ↦ hn ▸ h, fun h ↦ ⟨zfNat k, hkm, rfl, h⟩⟩

/-- Helper: `Uniform` predicate for `apply (ρ 0) (zfNat i) = apply (ρ 1) (zfNat j)`. -/
private theorem uniform_apply_eq_bcl (i j : ℕ) : TreePoset.Uniform.{u} fun _ _ ρ ↦
    apply (ρ 0) (zfNat i) = apply (ρ 1) (zfNat j) := by
  have hi := uniform_eq_zfNat_bcl.{u} i
  have hj := uniform_eq_zfNat_bcl.{u} j
  have hbody : TreePoset.Uniform.{u} fun _ _ ρ ↦
      apply (ρ 2) (ρ 1) = apply (ρ 3) (ρ 0) := by
    uform [CaptureFormula.Term.value]
  exact (TreePoset.Uniform.ex (TreePoset.Uniform.ex
    ((hi.reindex (fun _ ↦ 1)).and ((hj.reindex (fun _ ↦ 0)).and hbody)))).of_iff
    fun V _ ρ _ ↦ by
      have him : zfNat.{u} i ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega i)
      have hjm : zfNat.{u} j ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega j)
      exact ⟨fun ⟨a, _, b, _, ha, hb, h⟩ ↦ by
          change a = zfNat i at ha; change b = zfNat j at hb
          change apply (ρ 0) a = apply (ρ 1) b at h
          rwa [ha, hb] at h,
        fun h ↦ ⟨zfNat i, him, zfNat j, hjm, rfl, rfl, h⟩⟩

/-- Helper: `Uniform` predicate for finite conjunction over `Fin m`. -/
private theorem uniform_forall_fin_bcl {m : ℕ}
    {P : Fin m → ∀ (V : Set ZFSet.{u}), [TransitiveModel V] → (ℕ → ZFSet.{u}) → Prop}
    (hP : ∀ i, TreePoset.Uniform.{u} (P i)) :
    TreePoset.Uniform.{u} fun V _ ρ ↦ ∀ i : Fin m, P i V ρ := by
  induction m with
  | zero => exact ⟨.eq 0 0, fun _ _ _ _ ↦ by simp⟩
  | succ m ih =>
    have h1 := ih (fun i ↦ hP ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
    have h2 := hP ⟨m, Nat.lt_succ_self m⟩
    exact (h1.and h2).of_iff fun _ _ _ _ ↦
      ⟨fun ⟨ha, hb⟩ i ↦ by
          rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt) with hlt | he
          · exact ha ⟨i.val, hlt⟩
          · exact (Fin.ext he : i = ⟨m, Nat.lt_succ_self m⟩) ▸ hb,
       fun hall ↦ ⟨fun i ↦ hall ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩,
          hall ⟨m, Nat.lt_succ_self m⟩⟩⟩

/-- Helper: `Uniform` predicate for `ρ 0 = cantorRealsIn V`. -/
private theorem uniform_eq_cantorRealsIn_bcl : TreePoset.Uniform.{u} fun V _ ρ ↦
    ρ 0 = cantorRealsIn V := by
  have h1 := uniform_mem_cantorRealsIn_bcl.{u}
  have hmem01 : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 1 :=
    ⟨.mem 0 1, fun _ _ _ _ ↦ Iff.rfl⟩
  have hneg := (TreePoset.Uniform.ex
    ((hmem01.not.or h1).and (h1.not.or hmem01)).not).not
  exact hneg.of_iff fun V _ ρ hρ ↦ by
    constructor
    · intro hh; ext x
      by_cases hx : x ∈ V
      · exact by_contra fun hn ↦ hh ⟨x, hx, fun ⟨ha, hb⟩ ↦
          hn ⟨fun h ↦ ha.elim (fun h' ↦ (h' h).elim) id,
              fun h ↦ hb.elim (fun h' ↦ (h' h).elim) id⟩⟩
      · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 0) h)).elim,
          fun h ↦ (hx (mem_cantorRealsIn.mp h).1).elim⟩
    · rintro he ⟨x, _, hn⟩
      exact hn ⟨(by by_cases h : x ∈ ρ 0
                    · exact .inr (by rwa [← he])
                    · exact .inl h),
                (by by_cases h : x ∈ cantorRealsIn V
                    · exact .inr (by change x ∈ ρ 0; rwa [he])
                    · exact .inl h)⟩

/-- For fixed `n, l : ℕ`, `Uniform` predicate asserting no distinct `l`-tuple
`z ∈ B₀` avoiding `E'` satisfies `evalCodeOn (n + l) C (concatTuple n l z_n z)`. -/
private def noWitnessReqBCL (n l : ℕ) : CaptureIteration.Requirement.{u} where
  test := fun V _ z_n B₀E' C _ ↦
    ∃ B₀ ∈ V, ∃ E' ∈ V, B₀E' = ZFSet.pair B₀ E' ∧
      ∀ z ∈ B₀, Distinct (zfNat l) z → CaptureVertices.Avoids (zfNat l) z E' →
        ¬ ∃ t ∈ V, t ∈ tuples V (cantorRealsIn V) (zfNat (n + l)) ∧
          (∀ i : Fin n, apply t (zfNat i.val) = apply z_n (zfNat i.val)) ∧
          (∀ j : Fin l, apply t (zfNat (n + j.val)) = apply z (zfNat j.val)) ∧
          ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat (n + l)) C A ∧ t ∈ A
  uniform := by
    have hcr := uniform_eq_cantorRealsIn_bcl.{u}
    have htup := uniform_mem_tuples_cantor_bcl.{u} (n + l)
    have hdist := uniform_distinct_bcl.{u} l
    have hav := uniform_avoids_bcl.{u} l
    have hnl := uniform_eq_zfNat_bcl.{u} (n + l)
    have hev := CaptureBorelStep.uniform_hasEval.{u}
    have hfin1 : TreePoset.Uniform.{u} fun _ _ ρ ↦
        ∀ i : Fin n, apply (ρ 0) (zfNat i.val) = apply (ρ 1) (zfNat i.val) :=
      uniform_forall_fin_bcl fun i ↦ uniform_apply_eq_bcl i.val i.val
    have hfin2 : TreePoset.Uniform.{u} fun _ _ ρ ↦
        ∀ j : Fin l, apply (ρ 0) (zfNat (n + j.val)) = apply (ρ 1) (zfNat j.val) :=
      uniform_forall_fin_bcl fun j ↦ uniform_apply_eq_bcl (n + j.val) j.val
    have heval : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat (n + l)) (ρ 0) A ∧ ρ 1 ∈ A := by
      have hbody := (hcr.reindex (fun _ ↦ 1)).and
        ((hnl.reindex (fun _ ↦ 2)).and
          ((hev.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).and
            (by uform : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 4 ∈ ρ 0)))
      exact (TreePoset.Uniform.ex (TreePoset.Uniform.ex (TreePoset.Uniform.ex hbody))).of_iff
        fun V _ ρ _ ↦ by
          have hnlm : zfNat.{u} (n + l) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega _)
          constructor
          · rintro ⟨nl, _, c, _, A, hAm, hc, hnl', he, hm⟩
            change c = cantorRealsIn V at hc
            change nl = zfNat (n + l) at hnl'
            change HasEval V c nl (ρ 0) A at he
            subst hc; subst hnl'
            exact ⟨A, hAm, he, hm⟩
          · rintro ⟨A, hAm, he, hm⟩
            exact ⟨zfNat (n + l), hnlm, cantorRealsIn V, cantorRealsIn_mem,
              A, hAm, rfl, rfl, he, hm⟩
    have hinner : TreePoset.Uniform.{u} fun V _ ρ ↦
        ¬ ∃ t ∈ V, t ∈ tuples V (cantorRealsIn V) (zfNat (n + l)) ∧
          (∀ i : Fin n, apply t (zfNat i.val) = apply (ρ 3) (zfNat i.val)) ∧
          (∀ j : Fin l, apply t (zfNat (n + j.val)) = apply (ρ 0) (zfNat j.val)) ∧
          ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat (n + l)) (ρ 5) A ∧ t ∈ A :=
      (TreePoset.Uniform.ex
        (htup.and
          ((hfin1.reindex (fun | 0 => 0 | _ => 4)).and
            ((hfin2.reindex (fun | 0 => 0 | _ => 1)).and
              (heval.reindex (fun | 0 => 6 | _ => 0)))))).not
    have hmem02 : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ρ 2 :=
      ⟨.mem 0 2, fun _ _ _ _ ↦ Iff.rfl⟩
    have hforall : TreePoset.Uniform.{u} fun V _ ρ ↦
        ∀ z ∈ ρ 1, Distinct (zfNat l) z → CaptureVertices.Avoids (zfNat l) z (ρ 0) →
          ¬ ∃ t ∈ V, t ∈ tuples V (cantorRealsIn V) (zfNat (n + l)) ∧
            (∀ i : Fin n, apply t (zfNat i.val) = apply (ρ 2) (zfNat i.val)) ∧
            (∀ j : Fin l, apply t (zfNat (n + j.val)) = apply z (zfNat j.val)) ∧
            ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat (n + l)) (ρ 4) A ∧ t ∈ A :=
      (TreePoset.Uniform.ex
        (hmem02.and
          (hdist.and ((hav.reindex (fun | 0 => 0 | _ => 1)).and hinner.not)))).not.of_iff
        fun V _ ρ hρ ↦ by
          dsimp only [envCons]; constructor
          · intro hh z hz hzd hza hex
            have hzm : z ∈ V := TransitiveModel.trans (hρ 1) hz
            exact hh ⟨z, hzm, hz, hzd, hza, not_not.mpr hex⟩
          · rintro hall ⟨z, _, hz, hzd, hza, hex⟩
            exact hall z hz hzd hza (not_not.mp hex)
    have heq_p : TreePoset.Uniform.{u} fun _ _ ρ ↦ ρ 3 = ZFSet.pair (ρ 1) (ρ 0) := by uform
    exact (TreePoset.Uniform.ex (TreePoset.Uniform.ex
      ((heq_p.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).and
        (hforall.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | _ => 4))))).of_iff
      fun _ _ _ _ ↦ Iff.rfl

/-- Helper: `t = concatTuple n l x y` when it matches on `< n` and `n + < l`. -/
private theorem eq_concatTuple_of_apps {W : Set ZFSet.{u}} [TransitiveModel W]
    {n l : ℕ} {x y t : ZFSet.{u}}
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat l))
    (ht : t ∈ tuples W (cantorRealsIn W) (zfNat (n + l)))
    (h1 : ∀ i : Fin n, apply t (zfNat i.val) = apply x (zfNat i.val))
    (h2 : ∀ j : Fin l, apply t (zfNat (n + j.val)) = apply y (zfNat j.val)) :
    t = concatTuple n l x y := by
  have hct := concatTuple_mem_tuples cantorRealsIn_mem hx hy
  refine func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp ht)
    ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp hct) fun idx hidx ↦ ?_
  obtain ⟨k, rfl⟩ := index_cases hidx
  by_cases hk : k.val < n
  · rw [apply_concatTuple_lt' hk]; exact h1 ⟨k.val, hk⟩
  · have hkeq : k.val = n + (k.val - n) := by omega
    rw [hkeq, apply_concatTuple_add' (by omega)]
    exact h2 ⟨k.val - n, by omega⟩

set_option linter.longDeclaration false in
/-- Code-level positivity transfer from `L.pos_of_mem_Φ` in `W₀` to
`Positive W_n X (zfNat l)` in `W_n` using `HasPosExt.pos_ext_swap`,
`T.read_tab`, `T.code_nonpos_false`, and `T.code_pos_mem_quotient`. -/
theorem pos_of_mem_Φ_ext {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    (hpe : HasPosExt (M.extend (T.order 0) hG₀).carrier X)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    {r C S D U : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier)
    (hCm : C ∈ (M.extend (T.order 0) hG₀).carrier)
    (hCS : HasEval (M.extend (T.order 0) hG₀).carrier
      (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat (n + l)) C S)
    (hDm : D ∈ (M.extend (T.order 0) hG₀).carrier)
    (hDU : HasEval (M.extend (T.order 0) hG₀).carrier
      (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n) D U)
    (hU_eq : U ∩ tuples (M.extend (T.order 0) hG₀).carrier X (zfNat n) =
      apply (apply L.Φ_tab (ZFSet.pair r (zfNat n)))
        (S ∩ tuples (M.extend (T.order 0) hG₀).carrier X (zfNat (n + l))))
    (hDn_true : evalCodeOn (M.extend (T.order n) hG_n).carrier n D (val G_n (T.z_name n))) :
    Positive (M.extend (T.order n) hG_n).carrier X (zfNat l)
      (ZFSet.sep (fun z ↦ evalCodeOn (M.extend (T.order n) hG_n).carrier (n + l) C
        (concatTuple n l (val G_n (T.z_name n)) z)) B₀) := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let W_n := (M.extend (T.order n) hG_n).carrier
  have hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) := by
    simpa [Nat.zero_add] using T.proj 0 n
  have hW₀W : W₀ ⊆ W_n := by
    change (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG_n).carrier
    have hsub := projImage_ext_sub hπ hG_n
    have hcast : ∀ {G₁ G₂ : Set ZFSet.{u}}, G₁ = G₂ →
        ∀ (h1 : IsGeneric (T.order 0) G₁) (h2 : IsGeneric (T.order 0) G₂),
        (M.extend (T.order 0) h1).carrier = (M.extend (T.order 0) h2).carrier := by
      intro _ _ he _ _; subst he; rfl
    exact (hcast hproj.symm hG₀ (projImage_generic hπ hG_n)).symm ▸ hsub
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hx₀ : X ∈ W₀ := hMW₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hlw : zfNat.{u} l ∈ ZFSet.omega.{u} := zfNat_mem_omega l
  have hnlw : zfNat.{u} (n + l) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + l)
  have hnm₀ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem hnw
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem hlw
  have hnlm₀ : zfNat.{u} (n + l) ∈ W₀ := TransitiveModel.trans omega_mem hnlw
  have hB₀sub : B₀ ⊆ tuples W₀ X (zfNat l) := borel_sub hx₀ hlm₀ (mem_positives.mp hB₀).1
  let R := S ∩ tuples W₀ X (zfNat (n + l))
  let Φ := U ∩ tuples W₀ X (zfNat n)
  have hR_eval : HasEval W₀ X (zfNat (n + l)) C R := hasEval_trace hx₀ hXsub₀ hCS
  have hΦ_eval : HasEval W₀ X (zfNat n) D Φ := hasEval_trace hx₀ hXsub₀ hDU
  have hRm : R ∈ borel W₀ X (zfNat (n + l)) := hR_eval.borel hx₀ hnlm₀
  have hΦm : Φ ∈ borel W₀ X (zfNat n) := hΦ_eval.borel hx₀ hnm₀
  intro E hEm hEX hEc
  obtain ⟨E', hE'm₀, hE'X, hE'c₀, hEE'⟩ :=
    ccc_covers_countable_subset (T.order n) (T.ccc n) hG_n T.X_mem hEm hEX hEc
  have hE'm : E' ∈ W₀ := hMW₀ hE'm₀
  have hE'c : IsCountableIn W₀ E' := let ⟨f, hfm, hfi⟩ := hE'c₀; ⟨f, hMW₀ hfm, hfi⟩
  by_contra hno; push Not at hno
  let Q := quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ hG₀
  obtain ⟨hH, hHext⟩ := quotient_generic_of_proj hπ hG_n
  have hH' : IsGeneric Q G_n := by
    have aux : ∀ {G₁ G₂ : Set ZFSet.{u}} (_ : G₁ = G₂)
        (h1 : IsGeneric (T.order 0) G₁) (h2 : IsGeneric (T.order 0) G₂),
        IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h1) G_n →
        IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h2) G_n := by
      intro _ _ he _ _ h; subst he; exact h
    exact aux hproj (projImage_generic hπ hG_n) hG₀ hH
  have hHext' : ((M.extend (T.order 0) hG₀).extend Q hH').carrier = W_n := by
    have aux : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
        (h1 : IsGeneric (T.order 0) G₁) (h2 : IsGeneric (T.order 0) G₂)
        (hk1 : IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h1) G_n)
        (hk2 : IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h2) G_n),
        ((M.extend (T.order 0) h1).extend
          (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h1) hk1).carrier =
        ((M.extend (T.order 0) h2).extend
          (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h2) hk2).carrier := by
      intro _ _ he _ _ _ _; subst he; rfl
    exact (aux hproj.symm hG₀ (projImage_generic hπ hG_n) hH' hH).trans hHext
  let zQ := restrictNameBCL Q.P (T.z_name n)
  have hzQm : zQ ∈ W₀ := restrictNameBCL_mem Q.P_mem (hMW₀ (T.z_isName n).mem)
  have hzQN : IsName Q.P zQ := restrictNameBCL_isName
  have hq_fail : ∃ q ∈ G_n,
      ∀ H₁, ∀ hH₁ : IsGeneric Q H₁, q ∈ H₁ →
        ∀ z ∈ B₀, Distinct (zfNat l) z → CaptureVertices.Avoids (zfNat l) z E' →
          ¬ evalCodeOn ((M.extend (T.order 0) hG₀).extend Q hH₁).carrier (n + l) C
              (concatTuple n l (val H₁ zQ) z) := by
    let p_BE := ZFSet.pair B₀ E'
    have hpBE_m : p_BE ∈ W₀ := pair_mem (TransitiveModel.trans (positives_mem hx₀ hlm₀) hB₀) hE'm
    have hzQ_n : Name Q zQ := ⟨hzQm, hzQN⟩
    have hcBE_n : Name Q (check Q.one p_BE) :=
      ⟨check_mem Q.one_mem hpBE_m, isName_check Q.one_mem_P p_BE⟩
    have hcC_n : Name Q (check Q.one C) :=
      ⟨check_mem Q.one_mem hCm, isName_check Q.one_mem_P C⟩
    have h0_n : Name Q (check Q.one ∅) :=
      ⟨check_mem Q.one_mem (empty_mem W₀), isName_check Q.one_mem_P ∅⟩
    have htest_now : (noWitnessReqBCL n l).test
        ((M.extend (T.order 0) hG₀).extend Q hH').carrier
        (val G_n zQ) (val G_n (check Q.one p_BE)) (val G_n (check Q.one C))
        (val G_n (check Q.one ∅)) := by
      rw [val_check hH'.one_mem, val_check hH'.one_mem, val_restrictNameBCL hH'.subset]
      refine ⟨B₀, hHext'.symm ▸ hW₀W (TransitiveModel.trans (positives_mem hx₀ hlm₀) hB₀),
        E', hHext'.symm ▸ hW₀W hE'm, rfl, ?_⟩
      intro z hzB hzd hza ⟨t, _, htt, h1, h2, A, hAm, hAev, htA⟩
      have hz_t := tuples_sub_of_sub_bcl hW₀W hx₀ hlw (hB₀sub hzB)
      have hx_cr := T.z_mem_tuples n G_n hG_n
      have hy_cr := tuples_sub_cantor (hW₀W hx₀)
        (fun x hx ↦ cantorRealsIn_sub_of_subset hW₀W (hXsub₀ hx)) _ hlw hz_t
      have hcast_t : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {k : ℕ} {u : ZFSet.{u}},
          u ∈ tuples W₁ (cantorRealsIn W₁) (zfNat k) →
          u ∈ tuples W₂ (cantorRealsIn W₂) (zfNat k) := by
        intro W₁ W₂ _ _ he _ _ hu; subst he; exact hu
      have hteq : t = concatTuple n l (val G_n (T.z_name n)) z :=
        eq_concatTuple_of_apps (W := ((M.extend (T.order 0) hG₀).extend Q hH').carrier)
          (hcast_t hHext'.symm hx_cr) (hcast_t hHext'.symm hy_cr) htt h1 h2
      rw [hteq] at htA
      have hAm_W : A ∈ W_n := hHext' ▸ hAm
      exact hno z hz_t hzd (fun i hi hx ↦ hza i hi (hEE' hx))
        (ZFSet.mem_sep.mpr ⟨hzB, A, hAm_W, (cast_hasEval_bcl hHext').mp hAev, htA⟩)
    obtain ⟨q, hqG, hqf⟩ := ((noWitnessReqBCL n l).truth hzQ_n hcBE_n hcC_n h0_n hH').mp htest_now
    refine ⟨q, hqG, fun H₁ hH₁ hqH₁ z hzB hzd hza ⟨A, hAm, hAev, hmem⟩ ↦ ?_⟩
    have ht := ((noWitnessReqBCL n l).forced_iff hzQ_n hcBE_n hcC_n h0_n (hH'.subset hqG)).mp
      hqf H₁ hH₁ hqH₁
    rw [val_check hH₁.one_mem, val_check hH₁.one_mem] at ht
    obtain ⟨B₁, -, E₁, -, hpe1, hno₁⟩ := ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe1
    obtain ⟨hHQ₁, _, hext₁⟩ := generic_of_quotientPoset_generic hπ hG₀ hH₁
    have hW₀W₁ : W₀ ⊆ ((M.extend (T.order 0) hG₀).extend Q hH₁).carrier :=
      subset_genericExtension Q hH₁.one_mem
    have hz_t := tuples_sub_of_sub_bcl hW₀W₁ hx₀ hlw (hB₀sub hzB)
    have hz_cr := tuples_sub_cantor (hW₀W₁ hx₀)
      (fun x hx ↦ cantorRealsIn_sub_of_subset hW₀W₁ (hXsub₀ hx)) _ hlw hz_t
    have hx_cr : val H₁ zQ ∈ tuples ((M.extend (T.order 0) hG₀).extend Q hH₁).carrier
        (cantorRealsIn ((M.extend (T.order 0) hG₀).extend Q hH₁).carrier) (zfNat n) := by
      rw [val_restrictNameBCL hH₁.subset]
      have hcast_t : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂],
          W₁ = W₂ → ∀ {u : ZFSet.{u}},
          u ∈ tuples W₁ (cantorRealsIn W₁) (zfNat n) →
          u ∈ tuples W₂ (cantorRealsIn W₂) (zfNat n) := by
        intro W₁ W₂ _ _ he _ hu; subst he; exact hu
      exact hcast_t hext₁.symm (T.z_mem_tuples n H₁ hHQ₁)
    exact hno₁ z hzB hzd hza ⟨concatTuple n l (val H₁ zQ) z,
      TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem hnlw))
        (concatTuple_mem_tuples cantorRealsIn_mem hx_cr hz_cr),
      concatTuple_mem_tuples cantorRealsIn_mem hx_cr hz_cr,
      fun i ↦ apply_concatTuple_lt' i.isLt,
      fun j ↦ apply_concatTuple_add' j.isLt,
      A, hAm, hAev, hmem⟩
  obtain ⟨q, hqG, hq_for⟩ := hq_fail
  obtain ⟨f_read, hf_m, hf_f, hf_ev, hf_read⟩ := T.read_tab n hn G₀ hG₀
  obtain ⟨S_q, hSq_m, hSq_ev⟩ := hf_ev q (hG_n.subset hqG)
  let C_q := apply f_read q
  have hCq_m : C_q ∈ W₀ :=
    TransitiveModel.trans (powersetIn_mem (codeBase_mem hnm₀))
      (apply_mem_codomain hf_f (hG_n.subset hqG))
  let C_qd := pairInterCode W₀ n C_q D
  have hCqd_m : C_qd ∈ W₀ := pairInterCode_mem_bcl hCq_m hDm
  have hCqd_ev := hasEval_pairInterCode hcr₀ hCq_m hDm hSq_ev hDU
  let Q_set := (S_q ∩ U) ∩ tuples W₀ X (zfNat n)
  have hQ_eval : HasEval W₀ X (zfNat n) C_qd Q_set := hasEval_trace hx₀ hXsub₀ hCqd_ev
  have hQ_b : Q_set ∈ borel W₀ X (zfNat n) := hQ_eval.borel hx₀ hnm₀
  have hQ_pos : Positive W₀ X (zfNat n) Q_set := by
    by_contra hnp
    have hf := evalCodeOn_nonpos_false_zero T n hG₀ hG_n hproj hCqd_m hQ_eval hnp
    apply hf
    have h1 : evalCodeOn W_n n C_q (val G_n (T.z_name n)) :=
      (hf_read G_n hG_n hproj q (hG_n.subset hqG)).mp hqG
    exact (evalCodeOn_pairInterCode_sub hW₀W n hCq_m hDm hSq_ev hDU).mpr ⟨h1, hDn_true⟩
  let RQ := ZFSet.sep (fun t ↦ dropLast n t ∈ Q_set ∧ dropFirst n l t ∈ B₀) R
  have hRQ_b : RQ ∈ borel W₀ X (zfNat (n + l)) := by
    have hpre_Q := borel_reindex hx₀ (Fin.castLE (Nat.le_add_right n l)) hQ_b
    have hpre_B := borel_reindex hx₀ (fun i : Fin l ↦ (⟨n + i.val, by omega⟩ : Fin (n + l)))
      (mem_positives.mp hB₀).1
    have heq : RQ = R ∩ (ZFSet.sep (fun t ↦
          reindexTuple (n + l) n (Fin.castLE (Nat.le_add_right n l)) t ∈ Q_set)
          (tuples W₀ X (zfNat (n + l))) ∩
        ZFSet.sep (fun t ↦
          reindexTuple (n + l) l (fun i : Fin l ↦ ⟨n + i.val, by omega⟩) t ∈ B₀)
          (tuples W₀ X (zfNat (n + l)))) := by
      ext t; simp only [RQ, ZFSet.mem_sep, ZFSet.mem_inter]
      constructor
      · rintro ⟨htR, h1, h2⟩
        have htt := borel_sub hx₀ hnlm₀ hRm htR
        refine ⟨htR, ⟨htt, ?_⟩, ⟨htt, ?_⟩⟩
        · convert h1 using 1
          exact func_ext ((mem_tuples hx₀ hnw).mp (reindexTuple_mem_tuples hx₀ _ htt))
            ((mem_tuples hx₀ hnw).mp (dropLast_mem_tuples hx₀ htt)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]
              exact (apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (index_mem i)).symm
        · convert h2 using 1
          exact func_ext ((mem_tuples hx₀ hlw).mp (reindexTuple_mem_tuples hx₀ _ htt))
            ((mem_tuples hx₀ hlw).mp (dropFirst_mem_tuples hx₀ htt)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]; exact (apply_dropFirst (l := n) (n := l) (i := i)).symm
      · rintro ⟨htR, ⟨htt, h1⟩, ⟨_, h2⟩⟩
        refine ⟨htR, ?_, ?_⟩
        · convert h1 using 1
          exact func_ext ((mem_tuples hx₀ hnw).mp (dropLast_mem_tuples hx₀ htt))
            ((mem_tuples hx₀ hnw).mp (reindexTuple_mem_tuples hx₀ _ htt)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]
              exact apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (index_mem i)
        · convert h2 using 1
          exact func_ext ((mem_tuples hx₀ hlw).mp (dropFirst_mem_tuples hx₀ htt))
            ((mem_tuples hx₀ hlw).mp (reindexTuple_mem_tuples hx₀ _ htt)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]; exact apply_dropFirst (l := n) (n := l) (i := i)
    rw [heq]; exact borel_inter hx₀ hnlm₀ hRm (borel_inter hx₀ hnlm₀ hpre_Q hpre_B)
  have hRQ_pos : Positive W₀ X (zfNat (n + l)) RQ := by
    intro F hFm hFX hFc
    obtain ⟨u, hut, hud, hua, huQ⟩ := hQ_pos F hFm hFX hFc
    have huΦ : u ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R := by
      rw [← hU_eq]
      exact ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_sep.mp huQ).1).2,
        (ZFSet.mem_sep.mp huQ).2⟩
    have hfib := L.pos_of_mem_Φ r hr hRm hut huΦ
    have hur_m : ran u ∈ W₀ := ran_mem (TransitiveModel.trans (tuples_mem _ hx₀ _ hnm₀) hut)
    have hur_c : IsCountableIn W₀ (ran u) :=
      countable_range hnm₀
        (isCountableIn_of_subset hnm₀ omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ hnw h) isCountableIn_omega)
        (TransitiveModel.trans (tuples_mem _ hx₀ _ hnm₀) hut)
        ((mem_tuples hx₀ hnw).mp hut)
    have hur_X : ran u ⊆ X := fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hx₀ hnw).mp hut).1 hi)).2
    obtain ⟨z, hzt, hzd, hza, hzR⟩ := hfib (F ∪ ran u) (union_mem hFm hur_m)
      (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hFX ·) (hur_X ·))
      (isCountableIn_union hFm hur_m hFc hur_c)
    obtain ⟨hzB, hczR⟩ := ZFSet.mem_sep.mp hzR
    have hct := concatTuple_mem_tuples hx₀ hut hzt
    refine ⟨concatTuple n l u z, hct, ?_, ?_,
      ZFSet.mem_sep.mpr ⟨hczR, by rwa [dropLast_concatTuple hx₀ hut hzt],
        by rwa [dropFirst_concatTuple hx₀ hut hzt]⟩⟩
    · intro i hi j hj heq
      obtain ⟨i', rfl⟩ := index_cases hi
      obtain ⟨j', rfl⟩ := index_cases hj
      by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
      · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' h2] at heq
        exact hud _ (zfNat_mem_iff.mpr h1) _ (zfNat_mem_iff.mpr h2) heq
      · exfalso
        rw [apply_concatTuple_lt' h1,
          show j'.val = n + (j'.val - n) by omega, apply_concatTuple_add' (by omega)] at heq
        exact hza _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat i'.val, heq ▸ pair_apply_mem
            (isFunction_of_isFunc ((mem_tuples hx₀ hnw).mp hut))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ hnw).mp hut)).symm ▸ zfNat_mem_iff.mpr h1)⟩)))
      · exfalso
        rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega),
          apply_concatTuple_lt' h2] at heq
        exact hza _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat j'.val, heq.symm ▸ pair_apply_mem
            (isFunction_of_isFunc ((mem_tuples hx₀ hnw).mp hut))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ hnw).mp hut)).symm ▸ zfNat_mem_iff.mpr h2)⟩)))
      · rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega),
          show j'.val = n + (j'.val - n) by omega, apply_concatTuple_add' (by omega)] at heq
        have := zfNat_injective (hzd _ (zfNat_mem_iff.mpr (by omega))
          _ (zfNat_mem_iff.mpr (by omega)) heq)
        congr 1; omega
    · intro i hi hxF
      obtain ⟨i', rfl⟩ := index_cases hi
      by_cases h1 : i'.val < n
      · rw [apply_concatTuple_lt' h1] at hxF; exact hua _ (zfNat_mem_iff.mpr h1) hxF
      · rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega)] at hxF
        exact hza _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inl hxF))
  obtain ⟨F₁, hF₁m, hF₁X, hF₁c, hsw⟩ := hpe.pos_ext_swap hx₀ n l hRQ_b
  obtain ⟨t, htt, htd, hta, htRQ⟩ := hRQ_pos (E' ∪ F₁) (union_mem hE'm hF₁m)
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hE'X ·) (hF₁X ·))
    (isCountableIn_union hE'm hF₁m hE'c hF₁c)
  let u₀ := dropLast n t
  let z₀ := dropFirst n l t
  have hu₀t : u₀ ∈ tuples W₀ X (zfNat n) := dropLast_mem_tuples hx₀ htt
  have hz₀t : z₀ ∈ tuples W₀ X (zfNat l) := dropFirst_mem_tuples hx₀ htt
  have hct_eq : concatTuple n l u₀ z₀ = t := concatTuple_drop hx₀ htt
  have hz₀B : z₀ ∈ B₀ := (ZFSet.mem_sep.mp htRQ).2.2
  have hz₀d : Distinct (zfNat l) z₀ := fun i hi j hj heq ↦ by
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    rw [apply_dropFirst, apply_dropFirst] at heq
    have := zfNat_injective (htd _ (zfNat_mem_iff.mpr (by omega))
      _ (zfNat_mem_iff.mpr (by omega)) heq)
    congr 1; omega
  have hz₀E : CaptureVertices.Avoids (zfNat l) z₀ E' := fun i hi hx ↦ by
    obtain ⟨i', rfl⟩ := index_cases hi
    rw [apply_dropFirst] at hx
    exact hta _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inl hx))
  have hSz_pos : Positive W₀ X (zfNat n)
      (ZFSet.sep (fun u ↦ concatTuple n l u z₀ ∈ RQ) (tuples W₀ X (zfNat n))) := by
    refine (hsw z₀ hz₀t).mpr ⟨u₀, hu₀t, ?_, ?_, ?_, hct_eq.symm ▸ htRQ⟩
    · intro i hi j hj heq
      obtain ⟨i', rfl⟩ := index_cases hi
      obtain ⟨j', rfl⟩ := index_cases hj
      rw [apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (zfNat_mem_iff.mpr i'.isLt),
          apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (zfNat_mem_iff.mpr j'.isLt)] at heq
      exact htd _ (zfNat_mem_iff.mpr (by omega)) _ (zfNat_mem_iff.mpr (by omega)) heq
    · intro i hi hx
      obtain ⟨i', rfl⟩ := index_cases hi
      rw [apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (zfNat_mem_iff.mpr i'.isLt)] at hx
      exact hta _ (zfNat_mem_iff.mpr (by omega)) (ZFSet.mem_union.mpr (.inr hx))
    · intro q' hq' i hi heq
      obtain ⟨q'', rfl⟩ := index_cases hq'
      obtain ⟨i', rfl⟩ := index_cases hi
      rw [apply_dropFirst,
          apply_dropLast ((mem_tuples hx₀ hnlw).mp htt) (zfNat_mem_iff.mpr i'.isLt)] at heq
      have := zfNat_injective (htd _ (zfNat_mem_iff.mpr (by omega))
        _ (zfNat_mem_iff.mpr (by omega)) heq)
      omega
  obtain ⟨C_z, hCzm, _, ⟨A_z, hAzm, hAz_ev⟩, hCz_eval⟩ :=
    exists_substConstTailCode hn hCm hCS (tuples_sub_cantor hx₀ hXsub₀ _ hlw hz₀t)
  let C_hit := pairInterCode W₀ n C_z C_qd
  have hChit_m : C_hit ∈ W₀ := pairInterCode_mem_bcl hCzm hCqd_m
  have hChit_ev := hasEval_pairInterCode hcr₀ hCzm hCqd_m hAz_ev hCqd_ev
  have hChit_eval : HasEval W₀ X (zfNat n) C_hit
      ((A_z ∩ (S_q ∩ U)) ∩ tuples W₀ X (zfNat n)) := hasEval_trace hx₀ hXsub₀ hChit_ev
  have hChit_pos : Positive W₀ X (zfNat n) ((A_z ∩ (S_q ∩ U)) ∩ tuples W₀ X (zfNat n)) := by
    refine positive_mono hSz_pos fun u hu ↦ ?_
    obtain ⟨hut, hczRQ⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨hczR, hdl, _⟩ := ZFSet.mem_sep.mp hczRQ
    rw [dropLast_concatTuple hx₀ hut hz₀t] at hdl
    have hut_cr := tuples_sub_cantor hx₀ hXsub₀ _ hnw hut
    have hev_u : evalCodeOn W₀ n C_z u :=
      (hCz_eval W₀ (fun _ h ↦ h) u hut_cr).mpr
        ⟨S, hasEval_mem_val hCS, hCS, (ZFSet.mem_inter.mp hczR).1⟩
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr
      ⟨by obtain ⟨B, _, hBev, hB⟩ := hev_u; exact hAz_ev.unique hBev ▸ hB,
       (ZFSet.mem_inter.mp hdl).1⟩, hut⟩
  obtain ⟨r_hit, hr_hit, hhit_eval⟩ :=
    T.code_pos_mem_quotient 0 n G₀ hG₀ C_hit _ hChit_m hChit_eval hChit_pos
  have hr_hitQ : r_hit ∈ Q.P := by
    obtain ⟨h1, h2⟩ := (mem_quotientCarrier (hπ := T.proj 0 n) hG₀).mp hr_hit
    exact (mem_quotientCarrier (hπ := hπ) hG₀).mpr
      ⟨by simpa [Nat.zero_add] using h1, by simpa [Nat.zero_add] using h2⟩
  obtain ⟨H₁, hH₁, hr_in⟩ := exists_generic (M.extend (T.order 0) hG₀) Q hr_hitQ
  obtain ⟨G₁, hproj₁, hext₁⟩ := generic_of_quotientPoset_generic hπ hG₀ hH₁
  have hG₁_0n : IsGeneric (T.order (0 + n)) H₁ := by simpa [Nat.zero_add] using G₁
  have hW₀W₁ : W₀ ⊆ (M.extend (T.order n) G₁).carrier := by
    have hsub := projImage_ext_sub hπ G₁
    have haux : ∀ {A B : Set ZFSet.{u}} (_ : A = B)
        (h1 : IsGeneric (T.order 0) A) (h2 : IsGeneric (T.order 0) B),
        (M.extend (T.order 0) h1).carrier ⊆ (M.extend (T.order n) G₁).carrier →
        (M.extend (T.order 0) h2).carrier ⊆ (M.extend (T.order n) G₁).carrier := by
      intro _ _ he _ _ h; subst he; exact h
    exact haux hproj₁ (projImage_generic hπ G₁) hG₀ hsub
  have hev_hit : evalCodeOn (M.extend (T.order n) G₁).carrier n C_hit (val H₁ (T.z_name n)) := by
    have h := hhit_eval H₁ hG₁_0n hr_in (by simpa [Nat.zero_add] using hproj₁)
    have hdrop := dropFirst_zero_eq_fls cantorRealsIn_mem (T.z_mem_tuples n H₁ G₁)
    have h' : evalCodeOn (M.extend (T.order n) G₁).carrier n C_hit
        (dropFirst 0 n (val H₁ (T.z_name n))) := by simpa [Nat.zero_add] using h
    rwa [hdrop] at h'
  have hmem_both : evalCodeOn (M.extend (T.order n) G₁).carrier n C_z (val H₁ (T.z_name n)) ∧
      evalCodeOn (M.extend (T.order n) G₁).carrier n C_qd (val H₁ (T.z_name n)) :=
    (evalCodeOn_pairInterCode_sub hW₀W₁ n hCzm hCqd_m hAz_ev hCqd_ev).mp hev_hit
  have hq_in_G₁ : q ∈ H₁ :=
    (hf_read H₁ G₁ hproj₁ q (hG_n.subset hqG)).mpr
      ((evalCodeOn_pairInterCode_sub hW₀W₁ n hCq_m hDm hSq_ev hDU).mp hmem_both.2).1
  have hCz_nl := (hCz_eval _ hW₀W₁ (val H₁ (T.z_name n)) (T.z_mem_tuples n H₁ G₁)).mp hmem_both.1
  rw [← val_restrictNameBCL hH₁.subset] at hCz_nl
  exact hq_for H₁ hH₁ hq_in_G₁ z₀ hz₀B hz₀d hz₀E
    (by obtain ⟨A, hAm, hAev, hmem⟩ := hCz_nl
        exact ⟨A, hext₁.symm ▸ hAm, (cast_hasEval_bcl hext₁).mpr hAev, hmem⟩)

end TopologyByExample.Forcing.CaptureWideModels
