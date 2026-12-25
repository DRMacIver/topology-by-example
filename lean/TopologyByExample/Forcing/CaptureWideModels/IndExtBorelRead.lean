/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTraces
public import TopologyByExample.Forcing.CaptureWideModels.IndExtState
public import TopologyByExample.Forcing.CaptureWideModels.IndExtZero

/-!
# Borel reading over `C_k ↾ B`, `read_tab` pullback generics, and cone embeddings

Internalizes `hread` from `IndExtBorelTraces.lean` and prepares the key tower
lemmas for `IndExtBorelTower.lean`:

1. `positive_sUnion_exists` & `borel_mem_generic_iff_compl`: σ-ideal and
   dichotomy properties of `C_k ↾ B = restrictBelow hx hkm hB`.
2. `read_borel_of_cone`: every Borel set `S ∈ borel W' X m` in a ccc
   `C_k ↾ B`-extension `W' = W[K]` is read by a ground Borel set
   `R ∈ borel W X (k + m)`.
3. `hasPosExt_borel_step'` and `sections_borel_step'`: `hread`-free versions
   of `hasPosExt_borel_step` and `sections_borel_step`.
4. `coneCond_embed_mem_roFilter_iff`: evaluates the embedded cone condition
   `(roCompleteEmbed (S.emb l n)).fn (coneCond S l C_B)` in `W_{l+n}`.
5. `read_tab_generic_of_padLeft` and `nonpos_fiber_false_of_padLeft`: builds
   the `S.iters n`-generic filter `G_n'` from `dropFirst l n z_{l+n}` using
   `R.read_tab n` and `padLeftCode`, and shows `takeFirst l n z_{l+n}` avoids
   every non-positive `W_n'`-Borel set in `c.X^l`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet

/-! ### 1. σ-ideal, dichotomy, and `read_borel_of_cone` -/

/-- A positive set covered by a countable family in `V` has a positive piece. -/
theorem positive_sUnion_exists {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    {k : ℕ} (hx : X ∈ V) {A 𝒞 : ZFSet.{u}} (hAm : A ∈ V) (hCm : 𝒞 ∈ V)
    (hCc : IsCountableIn V 𝒞) (hApos : Positive V X (zfNat k) A)
    (hsub : A ⊆ ZFSet.sUnion 𝒞) :
    ∃ C ∈ 𝒞, Positive V X (zfNat k) (A ∩ C) := by
  by_contra hno
  push Not at hno
  have hdef : Definable2 V fun C E ↦
      E ⊆ X ∧ IsCountableIn V E ∧
      ∀ z ∈ tuples V X (zfNat k), Distinct (zfNat k) z →
        CaptureVertices.Avoids (zfNat k) z E → z ∉ A ∩ C := by
    have hcnt := definable1_isCountableIn (M := V)
    have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
    have _ := tuples_mem _ hx _ hkm
    have _ := hAm
    have _ := hkm
    have hd : Definable2 V fun C E ↦
        E ⊆ X ∧ IsCountableIn V E ∧
        ∀ z ∈ tuples V X (zfNat k),
          (∀ i ∈ zfNat k, ∀ j ∈ zfNat k, apply z i = apply z j → i = j) →
          (∀ i ∈ zfNat k, apply z i ∉ E) → ¬ (z ∈ A ∧ z ∈ C) := by
      zfdef [hcnt, def_app, app_mem]
    exact hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
        not_congr ZFSet.mem_inter.symm
  obtain ⟨sel, hselm, hself, hselr⟩ := exists_selector_of_definable hCm (powersetIn_mem hx) hdef
    fun C hC ↦ by
      have hnp := hno C hC
      unfold Positive at hnp; push Not at hnp
      obtain ⟨E, hEm, hEX, hEc, hEno⟩ := hnp
      exact ⟨E, (mem_powersetIn hx).mpr ⟨hEm, hEX⟩, hEX, hEc, hEno⟩
  let E := ZFSet.sUnion (ran sel)
  have hEm : E ∈ V := sUnion_mem (ran_mem hselm)
  have hEX : E ⊆ X := fun a ha ↦ by
    obtain ⟨F, hF, haF⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨C, hC⟩ := mem_ran.mp hF
    exact ((mem_powersetIn hx).mp (ZFSet.pair_mem_prod.mp (hself.1 hC)).2).2 haF
  have hEc : IsCountableIn V E :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hselm)
      (countable_range hCm hCc hselm hself) fun F hF ↦ by
        obtain ⟨C, hC⟩ := mem_ran.mp hF
        exact (apply_eq_of_mem (isFunction_of_isFunc hself) hC).symm ▸
          (hselr C (ZFSet.pair_mem_prod.mp (hself.1 hC)).1).2.1
  obtain ⟨z, hzt, hzd, hza, hzA⟩ := hApos E hEm hEX hEc
  obtain ⟨C, hC, hzC⟩ := ZFSet.mem_sUnion.mp (hsub hzA)
  exact (hselr C hC).2.2 z hzt hzd
    (fun i hi ha ↦ hza i hi (ZFSet.mem_sUnion.mpr
      ⟨apply sel C, mem_ran.mpr ⟨C, pair_apply_mem (isFunction_of_isFunc hself)
        ((dom_eq_of_isFunc hself).symm ▸ hC)⟩, ha⟩))
    (ZFSet.mem_inter.mpr ⟨hzA, hzC⟩)

/-- Internal helper: a binary set `{a, b}` is countable in `V`. -/
private theorem isCountableIn_pair_br {V : Set ZFSet.{u}} [TransitiveModel V] {a b : ZFSet.{u}}
    (ha : a ∈ V) (hb : b ∈ V) : IsCountableIn V (insert a ({b} : ZFSet.{u})) := by
  let f := insert (ZFSet.pair a (zfNat 0)) ({ZFSet.pair b (zfNat 1)} : ZFSet.{u})
  by_cases hab : a = b
  · subst hab
    refine ⟨{ZFSet.pair a (zfNat 0)},
      singleton_mem (pair_mem ha (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))), ?_, ?_⟩
    · refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
      · have := ZFSet.mem_singleton.mp hz; subst this
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, zfNat_mem_omega 0⟩
      · have hxe : x = a := by
          rcases ZFSet.mem_insert_iff.mp hx with rfl | h
          · rfl
          · exact ZFSet.mem_singleton.mp h
        subst hxe
        exact ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl,
          fun _ hy ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
    · intro x₁ _ x₂ _ n _ h1 h2
      exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).1.trans
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).1.symm
  · refine ⟨f, insert_mem (pair_mem ha (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))
      (singleton_mem (pair_mem hb (TransitiveModel.trans omega_mem (zfNat_mem_omega 1)))), ?_, ?_⟩
    · refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, zfNat_mem_omega 0⟩
        · have := ZFSet.mem_singleton.mp h; subst this
          exact ZFSet.pair_mem_prod.mpr
            ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), zfNat_mem_omega 1⟩
      · rcases ZFSet.mem_insert_iff.mp hx with rfl | h
        · refine ⟨zfNat 0, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with he | h'
          · exact (ZFSet.pair_inj.mp he).2
          · exact (hab (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).1).elim
        · have hxb := ZFSet.mem_singleton.mp h; subst hxb
          refine ⟨zfNat 1, ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl), fun y hy ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with he | h'
          · exact (hab (ZFSet.pair_inj.mp he).1.symm).elim
          · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h')).2
    · intro x₁ _ x₂ _ n _ h1 h2
      rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
      · exact (ZFSet.pair_inj.mp e1).1.trans (ZFSet.pair_inj.mp e2).1.symm
      · have h01 : zfNat.{u} 0 = zfNat 1 :=
          (ZFSet.pair_inj.mp e1).2.symm.trans (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2')).2
        exact (Nat.zero_ne_one (zfNat_injective h01)).elim
      · have h10 : zfNat.{u} 1 = zfNat 0 :=
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1')).2.symm.trans (ZFSet.pair_inj.mp e2).2
        exact (Nat.one_ne_zero (zfNat_injective h10)).elim
      · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1')).1.trans
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2')).1.symm

/-- `borel_mem_generic_iff_compl` using `isCountableIn_pair_br` (fixing the placeholder). -/
theorem borel_mem_generic_iff_compl' {W : CTM.{u}} {X B : ZFSet.{u}} {k : ℕ}
    (hx : X ∈ W.carrier) (hB : B ∈ positives W.carrier X (zfNat k))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) G)
    {A : ZFSet.{u}} (hAb : A ∈ borel W.carrier X (zfNat k)) (hAB : A ⊆ B) :
    A ∈ G ↔ (B \ A) ∉ G := by
  let Q := restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB
  have hkm : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hsc := borel_closed hx hkm
  have hcompl_b : B \ A ∈ borel W.carrier X (zfNat k) := by
    have heq : B \ A = B ∩ CaptureTraces.neg (tuples W.carrier X (zfNat k)) A :=
      ZFSet.ext fun z ↦ by
        simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, mem_neg]
        exact ⟨fun ⟨a, b⟩ ↦ ⟨a, borel_sub hx hkm (mem_positives.mp hB).1 a, b⟩,
          fun ⟨a, _, b⟩ ↦ ⟨a, b⟩⟩
    rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1 (hsc.compl _ hAb)
  constructor
  · intro hAG hCG
    obtain ⟨w, hwG, hwa, hwc⟩ := hG.directed hAG hCG
    obtain ⟨z, _, _, _, hzw⟩ := (mem_positives.mp (mem_restrictBelow.mp (hG.subset hwG)).1).2
      ∅ (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty
    exact (ZFSet.mem_sdiff.mp ((restrictBelow_le.mp hwc).2.2.2.2 hzw)).2
      ((restrictBelow_le.mp hwa).2.2.2.2 hzw)
  · intro hno
    let D := ZFSet.sep (fun C ↦ C ⊆ A ∨ C ⊆ B \ A) Q.P
    have hDm : D ∈ W.carrier := by
      have _ := Q.P_mem
      have _ : A ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkm) hAb
      have _ : B \ A ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkm) hcompl_b
      exact sep_mem_of_definable (by zfdef) Q.P_mem
    obtain ⟨C, hCG, hCD⟩ := hG.meets_dense D hDm fun C hC ↦ by
      obtain ⟨hCp, hCB⟩ := mem_restrictBelow.mp hC
      have hCm : C ∈ W.carrier := TransitiveModel.trans (positives_mem hx hkm) hCp
      have hAm : A ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkm) hAb
      have hBm : B \ A ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkm) hcompl_b
      let pairF := insert A ({B \ A} : ZFSet.{u})
      have hpair_m : pairF ∈ W.carrier := insert_mem hAm (singleton_mem hBm)
      have hpair_c : IsCountableIn W.carrier pairF := isCountableIn_pair_br hAm hBm
      have hCsub : C ⊆ ZFSet.sUnion pairF := fun z hz ↦ by
        by_cases hzA : z ∈ A
        · exact ZFSet.mem_sUnion.mpr ⟨A, ZFSet.mem_insert _ _, hzA⟩
        · exact ZFSet.mem_sUnion.mpr ⟨B \ A, ZFSet.mem_insert_of_mem _
            (ZFSet.mem_singleton.mpr rfl), ZFSet.mem_sdiff.mpr ⟨hCB hz, hzA⟩⟩
      obtain ⟨E, hE, hpos⟩ := positive_sUnion_exists hx hCm hpair_m hpair_c
        (mem_positives.mp hCp).2 hCsub
      rcases ZFSet.mem_insert_iff.mp hE with hEq | hE'
      · rw [hEq] at hpos
        have hpos' : C ∩ A ∈ positives W.carrier X (zfNat k) :=
          mem_positives.mpr ⟨borel_inter hx hkm (mem_positives.mp hCp).1 hAb, hpos⟩
        refine ⟨C ∩ A, ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr ⟨hpos',
            fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1⟩,
            .inl fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
          restrictBelow_le.mpr ⟨hpos', fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1,
            hCp, hCB, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩⟩
      · have hEq : E = B \ A := ZFSet.mem_singleton.mp hE'
        subst hEq
        have hpos' : C ∩ (B \ A) ∈ positives W.carrier X (zfNat k) :=
          mem_positives.mpr ⟨borel_inter hx hkm (mem_positives.mp hCp).1 hcompl_b, hpos⟩
        refine ⟨C ∩ (B \ A), ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr ⟨hpos',
            fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1⟩,
            .inr fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩,
          restrictBelow_le.mpr ⟨hpos', fun _ hz ↦ hCB (ZFSet.mem_inter.mp hz).1,
            hCp, hCB, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩⟩
    obtain ⟨hCp, hCB⟩ := mem_restrictBelow.mp (hG.subset hCG)
    rcases (ZFSet.mem_sep.mp hCD).2 with hCA | hCBA
    · have hApos : A ∈ positives W.carrier X (zfNat k) :=
        mem_positives.mpr ⟨hAb, positive_mono (mem_positives.mp hCp).2 hCA⟩
      exact hG.upward hCG (mem_restrictBelow.mpr ⟨hApos, hAB⟩)
        (restrictBelow_le.mpr ⟨hCp, hCB, hApos, hAB, hCA⟩)
    · have hBApos : B \ A ∈ positives W.carrier X (zfNat k) :=
        mem_positives.mpr ⟨hcompl_b, positive_mono (mem_positives.mp hCp).2 hCBA⟩
      exact (hno (hG.upward hCG (mem_restrictBelow.mpr ⟨hBApos, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩)
        (restrictBelow_le.mpr ⟨hCp, hCB, hBApos, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1, hCBA⟩))).elim

/-- Internal helper: `borel_fiber_right` for `concatTuple k m z t ∈ R` (fixing `t`). -/
theorem borel_fiber_right_br {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {k m : ℕ} {R t : ZFSet.{u}}
    (hRb : R ∈ borel V X (zfNat (k + m))) (ht : t ∈ tuples V X (zfNat m)) :
    ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) (tuples V X (zfNat k)) ∈
      borel V X (zfNat k) :=
  borel_fix_right hx hRb ht

/-- Internal helper: `borel_fiber_right` intersected with `B ∈ positives`. -/
theorem borel_fiber_right_B_br {V : Set ZFSet.{u}} [TransitiveModel V] {X B : ZFSet.{u}}
    (hx : X ∈ V) {k m : ℕ} {R t : ZFSet.{u}}
    (hB : B ∈ positives V X (zfNat k))
    (hRb : R ∈ borel V X (zfNat (k + m))) (ht : t ∈ tuples V X (zfNat m)) :
    ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ borel V X (zfNat k) := by
  have hkm : zfNat.{u} k ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hBsub : B ⊆ tuples V X (zfNat k) := borel_sub hx hkm (mem_positives.mp hB).1
  have heq : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B =
      B ∩ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) (tuples V X (zfNat k)) :=
    ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_sep, ZFSet.mem_inter]
      exact ⟨fun ⟨hzB, h⟩ ↦ ⟨hzB, hBsub hzB, h⟩, fun ⟨hzB, _, h⟩ ↦ ⟨hzB, h⟩⟩
  rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1 (borel_fiber_right_br hx hRb ht)

/-- Helper: pulling back a Borel set `E ⊆ X^m` along `dropFirst k m` gives a
Borel set in `borel V X (k + m)`. -/
theorem borel_padLeft_br {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {k m : ℕ} {E : ZFSet.{u}} (hEb : E ∈ borel V X (zfNat m)) :
    ZFSet.sep (fun u ↦ dropFirst k m u ∈ E) (tuples V X (zfNat (k + m))) ∈
      borel V X (zfNat (k + m)) := by
  let f : Fin m → Fin (k + m) := fun i ↦ ⟨k + i.val, by omega⟩
  have hr := borel_reindex hx f hEb
  have heq : ZFSet.sep (fun u ↦ dropFirst k m u ∈ E) (tuples V X (zfNat (k + m))) =
      ZFSet.sep (fun u ↦ reindexTuple (k + m) m f u ∈ E) (tuples V X (zfNat (k + m))) := by
    ext u; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hut ↦ ?_
    have huf := (mem_tuples hx (zfNat_mem_omega (k + m))).mp hut
    have hdf : dropFirst k m u = reindexTuple (k + m) m f u :=
      func_ext (tuple_func fun i ↦ apply_mem_codomain huf (index_mem ⟨k + i.val, by omega⟩))
        ((mem_tuples hx (zfNat_mem_omega m)).mp (reindexTuple_mem_tuples hx f hut)) fun i hi ↦ by
          obtain ⟨j, rfl⟩ := index_cases hi
          rw [apply_reindexTuple]
          unfold dropFirst; exact tuple_apply _ j
    rw [hdf]
  exact heq ▸ hr

/-- Helper: pulling back a Borel set `A ⊆ X^k` along `takeFirst k m` gives a
Borel set in `borel V X (k + m)`. -/
theorem borel_takeFirst_br {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {k m : ℕ} {A : ZFSet.{u}} (hAb : A ∈ borel V X (zfNat k)) :
    ZFSet.sep (fun u ↦ takeFirst k m u ∈ A) (tuples V X (zfNat (k + m))) ∈
      borel V X (zfNat (k + m)) := by
  let f : Fin k → Fin (k + m) := fun i ↦ ⟨i.val, by omega⟩
  have hr := borel_reindex hx f hAb
  have heq : ZFSet.sep (fun u ↦ takeFirst k m u ∈ A) (tuples V X (zfNat (k + m))) =
      ZFSet.sep (fun u ↦ reindexTuple (k + m) k f u ∈ A) (tuples V X (zfNat (k + m))) := by
    ext u; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hut ↦ ?_
    have huf := (mem_tuples hx (zfNat_mem_omega (k + m))).mp hut
    have htf : takeFirst k m u = reindexTuple (k + m) k f u :=
      func_ext (tuple_func fun i ↦ apply_mem_codomain huf (index_mem ⟨i.val, by omega⟩))
        ((mem_tuples hx (zfNat_mem_omega k)).mp (reindexTuple_mem_tuples hx f hut)) fun i hi ↦ by
          obtain ⟨j, rfl⟩ := index_cases hi
          rw [apply_reindexTuple]
          unfold takeFirst; exact tuple_apply _ j
    rw [htf]
  exact heq ▸ hr

/-- Helper: `dropFirst k m (concatTuple k m z t) = t`. -/
theorem dropFirst_concatTuple_br {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {k m : ℕ} {z t : ZFSet.{u}}
    (hz : z ∈ tuples V X (zfNat k)) (ht : t ∈ tuples V X (zfNat m)) :
    dropFirst k m (concatTuple k m z t) = t := by
  have hct := (mem_tuples hx (zfNat_mem_omega (k + m))).mp (concatTuple_mem_tuples hx hz ht)
  have htf := (mem_tuples hx (zfNat_mem_omega m)).mp ht
  refine func_ext (tuple_func fun i ↦ apply_mem_codomain hct (index_mem ⟨k + i.val, by omega⟩))
    htf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [show apply (dropFirst k m (concatTuple k m z t)) (zfNat j.val) =
      apply (concatTuple k m z t) (zfNat (k + j.val)) from by
    unfold dropFirst; exact tuple_apply _ j]
  exact apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) j.isLt

set_option linter.longDeclaration false in
/-- Internalize `hread`: every Borel set `S ∈ borel W' X m` in a ccc
`C_k ↾ B`-extension `W' = W[G]` is read by a ground Borel set
`R ∈ borel W X (k + m)`. -/
theorem read_borel_of_cone {W : CTM.{u}} {X B : ZFSet.{u}} {k : ℕ}
    (hx : X ∈ W.carrier) (hB : B ∈ positives W.carrier X (zfNat k))
    (hccc : HasCCC W.carrier
      (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) G)
    (m : ℕ) {S : ZFSet.{u}}
    (hS : S ∈ borel (W.extend
      (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
      X (zfNat m)) :
    ∃ R ∈ borel W.carrier X (zfNat (k + m)),
      ∀ t ∈ tuples W.carrier X (zfNat m),
        t ∈ S ↔ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ G := by
  let Q := restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB
  let W' := (W.extend Q hG).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension Q hG.one_mem
  have hkm : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hmm : zfNat.{u} m ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hkmm : zfNat.{u} (k + m) ∈ W.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega (k + m))
  have hBW : B ∈ W.carrier := TransitiveModel.trans (positives_mem hx hkm) hB
  have hBsub : B ⊆ tuples W.carrier X (zfNat k) := borel_sub hx hkm (mem_positives.mp hB).1
  have hTm_eq : tuples W' X (zfNat m) = tuples W.carrier X (zfNat m) :=
    (tuples_eq (hWW' hx) (zfNat_mem_omega m)).trans (tuples_eq hx (zfNat_mem_omega m)).symm
  have hTmW : tuples W.carrier X (zfNat m) ∈ W.carrier := tuples_mem _ hx _ hmm
  have hBW_km : borel W.carrier X (zfNat (k + m)) ∈ W.carrier := borel_mem X hx _ hkmm
  have hGW' : genericSet Q G ∈ W' := genericSet_mem_genericExtension Q hG.toIsFilter
  have hscW := borel_closed hx hkmm
  let Reads (R S₀ : ZFSet.{u}) : Prop :=
    ∀ t ∈ tuples W.carrier X (zfNat m),
      t ∈ S₀ ↔ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ genericSet Q G
  have hReads_iff : ∀ R S₀, Reads R S₀ ↔
      ∀ t ∈ tuples W.carrier X (zfNat m),
        t ∈ S₀ ↔ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ G := fun R S₀ ↦
    forall₂_congr fun t _ ↦ iff_congr Iff.rfl (mem_genericSet hG.subset)
  have hnat_W : ∀ j : ℕ, zfNat.{u} j ∈ W.carrier := fun j ↦
    TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega j)
  have hfrW' : Definable2 W' fun u t ↦
      ∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val) := by
    have aux : ∀ r : ℕ, Definable2 W' fun u t ↦
        ∀ j : Fin r, apply u (zfNat (k + j.val)) = apply t (zfNat j.val) := fun r ↦ by
      induction r with
      | zero =>
        have h0 : Definable2 W' fun _ _ ↦ True := by zfdef
        exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
      | succ r ih =>
        have hlast : Definable2 W' fun u t ↦
            apply u (zfNat (k + r)) = apply t (zfNat r) := by
          have _ := hWW' (hnat_W (k + r)); have _ := hWW' (hnat_W r)
          zfdef [def_app, app_mem]
        exact (ih.and hlast).of_iff fun _ _ ↦
          ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
              (fun hlt ↦ h1 ⟨j.val, hlt⟩)
              (fun he ↦ by
                have : j = ⟨r, Nat.lt_succ_self r⟩ := Fin.ext he
                subst this; exact h2),
           fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩, h ⟨r, Nat.lt_succ_self r⟩⟩⟩
    exact aux m
  have hmem_fiber_iff : ∀ R ∈ borel W.carrier X (zfNat (k + m)),
      ∀ t ∈ tuples W.carrier X (zfNat m),
      (ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ genericSet Q G) ↔
        ∃ A ∈ genericSet Q G,
          ∀ z ∈ W', z ∈ A ↔ z ∈ B ∧
            ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + m)) ∧
              (∀ i ∈ zfNat k, apply u i = apply z i) ∧
              (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
    intro R hRb t ht
    have hAm : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ W' :=
      hWW' (TransitiveModel.trans (borel_mem X hx _ hkm)
        (borel_fiber_right_B_br hx hB hRb ht))
    constructor
    · intro hGmem
      refine ⟨_, hGmem, fun z _ ↦ ?_⟩
      rw [ZFSet.mem_sep]
      refine and_congr_right fun hzB ↦ ?_
      constructor
      · intro hm
        exact ⟨_, hm, borel_sub hx hkmm hRb hm,
          fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' q.isLt,
          fun j ↦ apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) j.isLt⟩
      · rintro ⟨u, huR, hut, h1, h2⟩
        have heq : u = concatTuple k m z t :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
            ((mem_tuples hx (zfNat_mem_omega (k + m))).mp
              (concatTuple_mem_tuples hx (hBsub hzB) ht)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              by_cases hi : i.val < k
              · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
              · have hlt : i.val - k < m := by omega
                have hadd : i.val = k + (i.val - k) := by omega
                rw [hadd, apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) hlt]
                exact h2 ⟨i.val - k, hlt⟩
        rwa [← heq]
    · rintro ⟨A, hAG, hiff⟩
      have hAQ : A = ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B := ZFSet.ext fun z ↦ by
        have hzW' : z ∈ W' → (z ∈ A ↔ z ∈ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B) :=
          fun hz' ↦ by
          rw [hiff z hz', ZFSet.mem_sep]
          refine and_congr_right fun hzB ↦ ?_
          constructor
          · rintro ⟨u, huR, hut, h1, h2⟩
            have heq : u = concatTuple k m z t :=
              func_ext ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
                ((mem_tuples hx (zfNat_mem_omega (k + m))).mp
                  (concatTuple_mem_tuples hx (hBsub hzB) ht)) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  by_cases hi : i.val < k
                  · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                  · have hlt : i.val - k < m := by omega
                    have hadd : i.val = k + (i.val - k) := by omega
                    rw [hadd, apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) hlt]
                    exact h2 ⟨i.val - k, hlt⟩
            rwa [← heq]
          · intro hm
            exact ⟨_, hm, borel_sub hx hkmm hRb hm,
              fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' q.isLt,
              fun j ↦ apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) j.isLt⟩
        constructor
        · intro hA; exact (hzW' (TransitiveModel.trans
            (TransitiveModel.trans hGW' hAG) hA)).mp hA
        · intro hS; exact (hzW' (TransitiveModel.trans hAm hS)).mpr hS
      exact hAQ ▸ hAG
  have hℬ_def : Definable1 W' fun S₀ ↦
      ∃ R ∈ borel W.carrier X (zfNat (k + m)), Reads R S₀ := by
    have _ := hWW' hBW_km; have _ := hWW' hTmW; have _ := hWW' hBW; have _ := hGW'
    have _ := hWW' (hnat_W k); have _ := hWW' (tuples_mem _ hx _ hkmm)
    have hd : Definable1 W' fun S₀ ↦
        ∃ R ∈ borel W.carrier X (zfNat (k + m)),
          ∀ t ∈ tuples W.carrier X (zfNat m), t ∈ S₀ ↔
            ∃ A ∈ genericSet Q G,
              ∀ z ∈ W', z ∈ A ↔ z ∈ B ∧
                ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                  (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                  (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
      zfdef [hfrW', def_app, app_mem]
    exact hd.of_iff fun _ _ ↦ exists_congr fun R ↦ and_congr_right fun hRb ↦
      forall₂_congr fun t ht ↦ iff_congr Iff.rfl (hmem_fiber_iff R hRb t ht).symm
  let ℬ := ZFSet.sep (fun S₀ ↦ ∃ R ∈ borel W.carrier X (zfNat (k + m)), Reads R S₀)
    (borel W' X (zfNat m))
  have hℬm : ℬ ∈ W' := sep_mem_of_definable hℬ_def (borel_mem X (hWW' hx) _ (hWW' hmm))
  have hscW' := borel_closed (hWW' hx) (hWW' hmm)
  -- `ℬ` is `SigmaClosed W' (tuples W' X m)` and contains all cylinders.
  have hℬ_sc : SigmaClosed W' (tuples W' X (zfNat m)) ℬ := by
    refine ⟨fun S₀ hS₀ ↦ hscW'.sub S₀ (ZFSet.sep_subset hS₀), fun S₀ hS₀ ↦ ?_,
      fun 𝒞 h𝒞m h𝒞sub h𝒞c ↦ ?_⟩
    · obtain ⟨hSb, R, hRb, hRread⟩ := ZFSet.mem_sep.mp hS₀
      rw [hReads_iff] at hRread
      refine ZFSet.mem_sep.mpr ⟨hscW'.compl S₀ hSb,
        CaptureTraces.neg (tuples W.carrier X (zfNat (k + m))) R, hscW.compl R hRb, ?_⟩
      rw [hReads_iff]
      intro t ht
      rw [mem_neg, hTm_eq, and_iff_right ht, hRread t ht]
      have hQt_b : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ borel W.carrier X (zfNat k) :=
        borel_fiber_right_B_br hx hB hRb ht
      have hneg_eq : ZFSet.sep (fun z ↦ concatTuple k m z t ∈
          CaptureTraces.neg (tuples W.carrier X (zfNat (k + m))) R) B =
          B \ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B := ZFSet.ext fun z ↦ by
        simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, mem_neg]
        exact ⟨fun ⟨hzB, _, hno⟩ ↦ ⟨hzB, fun ⟨_, hm⟩ ↦ hno hm⟩,
          fun ⟨hzB, hno⟩ ↦ ⟨hzB, concatTuple_mem_tuples hx (hBsub hzB) ht,
            fun hm ↦ hno ⟨hzB, hm⟩⟩⟩
      rw [hneg_eq]
      have hbic := borel_mem_generic_iff_compl' hx hB hG hQt_b
        (fun _ h ↦ (ZFSet.mem_sep.mp h).1)
      constructor
      · intro hno; by_contra hno'; exact hno (hbic.mpr hno')
      · intro hno hmem; exact hbic.mp hmem hno
    · have hUb : ZFSet.sUnion 𝒞 ∈ borel W' X (zfNat m) :=
        hscW'.join 𝒞 h𝒞m (fun _ h ↦ ZFSet.sep_subset (h𝒞sub h)) h𝒞c
      rcases ZFSet.eq_empty_or_nonempty 𝒞 with rfl | ⟨S₀, hS₀⟩
      · refine ZFSet.mem_sep.mpr ⟨hUb, ∅, hscW.empty, ?_⟩
        rw [hReads_iff]
        intro t _
        rw [ZFSet.sUnion_empty]
        refine ⟨fun h ↦ (ZFSet.notMem_empty t h).elim, fun h ↦ ?_⟩
        have heq : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ (∅ : ZFSet.{u})) B = ∅ :=
          ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.notMem_empty _ (ZFSet.mem_sep.mp hz).2).elim,
            fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        rw [heq] at h
        obtain ⟨z, _, _, _, hz⟩ :=
          (mem_positives.mp (mem_restrictBelow.mp (hG.subset h)).1).2
            ∅ (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty
        exact (ZFSet.notMem_empty z hz).elim
      · -- Enumerate `𝒞` in `W'` by `g : ω → 𝒞`, and choose readers `f : ω → borel W X (k + m)`.
        obtain ⟨inj, hinjM, hinj⟩ := h𝒞c
        have hg_def : Definable2 W' fun n S' ↦
            (ZFSet.pair S' n ∈ inj ∧ S' ∈ 𝒞) ∨
            ((¬ ∃ S'' ∈ 𝒞, ZFSet.pair S'' n ∈ inj) ∧ S' = S₀) := by
          have _ : S₀ ∈ W' := TransitiveModel.trans h𝒞m hS₀
          zfdef
        obtain ⟨g, hgm, hgf, hgs⟩ := exists_selector_of_definable omega_mem h𝒞m hg_def fun n _ ↦ by
          by_cases h : ∃ S'' ∈ 𝒞, ZFSet.pair S'' n ∈ inj
          · obtain ⟨S'', hS'', hp⟩ := h; exact ⟨S'', hS'', .inl ⟨hp, hS''⟩⟩
          · exact ⟨S₀, hS₀, .inr ⟨h, rfl⟩⟩
        have hgsurj : ∀ S' ∈ 𝒞, ∃ n ∈ ZFSet.omega.{u}, apply g n = S' := fun S' hS' ↦ by
          obtain ⟨n, hn, _⟩ := hinj.1.2 S' hS'
          have hnw := (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2
          refine ⟨n, hnw, ?_⟩
          rcases hgs n hnw with ⟨hp, hS''⟩ | ⟨hno, _⟩
          · exact hinj.2 _ hS'' _ hS' n hnw hp hn
          · exact (hno ⟨S', hS', hn⟩).elim
        have hf_def : Definable2 W' fun n R ↦
            R ∈ borel W.carrier X (zfNat (k + m)) ∧ Reads R (apply g n) := by
          have _ := hgm
          have _ := hWW' hBW_km; have _ := hWW' hTmW; have _ := hWW' hBW; have _ := hGW'
          have _ := hWW' (hnat_W k); have _ := hWW' (tuples_mem _ hx _ hkmm)
          have hd : Definable2 W' fun n R ↦
              R ∈ borel W.carrier X (zfNat (k + m)) ∧
                ∀ t ∈ tuples W.carrier X (zfNat m), t ∈ apply g n ↔
                  ∃ A ∈ genericSet Q G,
                    ∀ z ∈ W', z ∈ A ↔ z ∈ B ∧
                      ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                        (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                        (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
            zfdef [hfrW', def_app, app_mem]
          exact hd.of_iff fun _ _ ↦ and_congr_right fun hRb ↦
            forall₂_congr fun t ht ↦ iff_congr Iff.rfl (hmem_fiber_iff _ hRb t ht).symm
        obtain ⟨f, hfm, hff, hfs⟩ := exists_selector_of_definable omega_mem (hWW' hBW_km) hf_def
          fun n hn ↦ by
            obtain ⟨_, R, hRb, hRr⟩ := ZFSet.mem_sep.mp (h𝒞sub (apply_mem_codomain hgf hn))
            exact ⟨R, hRb, hRb, hRr⟩
        -- Lift `f` to a ground `Q`-name `τ_f ∈ W`, get `q₀ ∈ G` forcing functionality,
        -- and take the countable union of readers weighted by deciding conditions.
        obtain ⟨τ_f, hτM, hτN, hτval⟩ := hfm
        let Bkm := borel W.carrier X (zfNat (k + m))
        let F (n R p : ZFSet.{u}) : Prop :=
          p ∈ Q.P ∧ ForcesMem Q p (check Q.one (ZFSet.pair n R)) τ_f
        have hF_def : Definable3 W.carrier F := by
          have _ := hτM; have _ := Q.P_mem; have _ := Q.one_mem
          have hf2 := forces_check_def Q hτM
          exact (by zfdef [hf2] : Definable3 W.carrier fun n R p ↦
            p ∈ Q.P ∧ ∃ z ∈ W.carrier, z = ZFSet.pair n R ∧
              ForcesMem Q p (check Q.one z) τ_f).of_iff
            fun ρ hρ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
               fun hf ↦ ⟨_, pair_mem (hρ 0) (hρ 1), rfl, hf⟩⟩
        have hleQ : Definable2 W.carrier Q.Le := CapturePatterns.le_def Q
        obtain ⟨q₀, hq₀G, hq₀fn⟩ : ∃ q₀ ∈ G,
            ∀ n ∈ ZFSet.omega.{u}, ∀ R₁ ∈ Bkm, ∀ R₂ ∈ Bkm, R₁ ≠ R₂ →
              ∀ r ∈ Q.P, Q.Le r q₀ → ¬ (F n R₁ r ∧ F n R₂ r) := by
          let Bad (q : ZFSet.{u}) : Prop :=
            ∃ n ∈ ZFSet.omega.{u}, ∃ R₁ ∈ Bkm, ∃ R₂ ∈ Bkm, R₁ ≠ R₂ ∧ F n R₁ q ∧ F n R₂ q
          have hBad_d : Definable1 W.carrier Bad := by
            have _ : Bkm ∈ W.carrier := hBW_km
            have _ : ZFSet.omega.{u} ∈ W.carrier := omega_mem
            unfold Bad; zfdef [hF_def]
          let D := ZFSet.sep (fun q ↦ (∀ r ∈ Q.P, Q.Le r q → ¬ Bad r) ∨ Bad q) Q.P
          have hDM : D ∈ W.carrier := by
            have _ := Q.P_mem
            have hd : Definable1 W.carrier fun q ↦
                (∀ r ∈ Q.P, Q.Le r q → ¬ Bad r) ∨ Bad q := by
              zfdef [hBad_d, hleQ]
            exact sep_mem_of_definable hd Q.P_mem
          obtain ⟨q₀, hq₀G, hq₀D⟩ := hG.meets_dense D hDM fun p hp ↦ by
            by_cases hb : ∃ r ∈ Q.P, Q.Le r p ∧ Bad r
            · obtain ⟨r, hr, hrp, hbr⟩ := hb
              exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hbr⟩, hrp⟩
            · push Not at hb
              exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl hb⟩, Q.le_refl p hp⟩
          rcases (ZFSet.mem_sep.mp hq₀D).2 with hnb | hb
          · exact ⟨q₀, hq₀G, fun n hn R₁ h1 R₂ h2 hne r hr hrq ⟨hf1, hf2⟩ ↦
              hnb r hr hrq ⟨n, hn, R₁, h1, R₂, h2, hne, hf1, hf2⟩⟩
          · exfalso
            obtain ⟨n, hn, R₁, h1, R₂, h2, hne, hf1, hf2⟩ := hb
            have hm1 := truth_mem hG (check_mem Q.one_mem (pair_mem
              (TransitiveModel.trans omega_mem hn) (TransitiveModel.trans hBW_km h1)))
              hτM (isName_check Q.one_mem_P _) hτN
            have hm2 := truth_mem hG (check_mem Q.one_mem (pair_mem
              (TransitiveModel.trans omega_mem hn) (TransitiveModel.trans hBW_km h2)))
              hτM (isName_check Q.one_mem_P _) hτN
            rw [val_check hG.one_mem, hτval] at hm1 hm2
            exact hne ((hff.2 n hn).unique (hm1.mpr ⟨q₀, hq₀G, hf1.2⟩) (hm2.mpr ⟨q₀, hq₀G, hf2.2⟩))
        -- Build the countable family `Fam` of weighted readers `R_piece ∈ Bkm` in `W`.
        have hfrW : Definable2 W.carrier fun u t ↦
            ∀ i ∈ zfNat k, apply u i = apply t i := by
          have _ := hnat_W k; zfdef [def_app, app_mem]
        -- Build a single `W`-countable family `Fam ⊆ Bkm` using a maximal antichain per `n ∈ ω`.
        have hanti_exists : ∀ n ∈ ZFSet.omega.{u},
            ∃ A ∈ antichainsIn W.carrier Q,
              (∀ p ∈ A, Q.Le p q₀ ∧ ∃ R ∈ Bkm, F n R p) ∧
              (∀ p ∈ Q.P, Q.Le p q₀ → (∃ R ∈ Bkm, F n R p) → ∃ a ∈ A, Q.Compat p a) := by
          intro n hn
          let S_n := ZFSet.sep (fun p ↦ Q.Le p q₀ ∧ ∃ R ∈ Bkm, F n R p) Q.P
          have hSn_m : S_n ∈ W.carrier := by
            have _ := Q.P_mem; have _ := hBW_km
            have _ : q₀ ∈ W.carrier := TransitiveModel.trans Q.P_mem (hG.subset hq₀G)
            have hFp_d : Definable2 W.carrier fun R p ↦ F n R p :=
              (hF_def.spec (TransitiveModel.trans omega_mem hn)).of_iff fun _ _ ↦ Iff.rfl
            exact sep_mem_of_definable (by zfdef [hFp_d, hleQ]) Q.P_mem
          obtain ⟨A, hAm, hAS, hAmax⟩ :=
            exists_max_antichain_in_subset Q hSn_m ZFSet.sep_subset
          exact ⟨A, hAm, fun p hp ↦ (ZFSet.mem_sep.mp (hAS hp)).2,
            fun p hp hpq hR ↦ hAmax p (ZFSet.mem_sep.mpr ⟨hp, hpq, hR⟩)⟩
        let Pairs := ZFSet.sep (fun pr ↦
            ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, pr = ZFSet.pair n p ∧ Q.Le p q₀ ∧
              ∃ R ∈ Bkm, F n R p)
          (ZFSet.prod ZFSet.omega.{u} Q.P)
        have hPairs_m : Pairs ∈ W.carrier := by
          have _ := Q.P_mem; have _ := hBW_km
          have _ : q₀ ∈ W.carrier := TransitiveModel.trans Q.P_mem (hG.subset hq₀G)
          exact sep_mem_of_definable (by zfdef [hF_def, hleQ]) (prod_mem omega_mem Q.P_mem)
        -- For `n ∈ ω`, pick a maximal antichain `A_n` in `W` by selector.
        have hA_def : Definable2 W.carrier fun n A ↦
            A ∈ antichainsIn W.carrier Q ∧
            (∀ p ∈ A, Q.Le p q₀ ∧ ∃ R ∈ Bkm, F n R p) ∧
            (∀ p ∈ Q.P, Q.Le p q₀ → (∃ R ∈ Bkm, F n R p) → ∃ a ∈ A, Q.Compat p a) := by
          have _ := Q.P_mem; have _ := hBW_km; have _ := antichainsIn_mem Q
          have _ : q₀ ∈ W.carrier := TransitiveModel.trans Q.P_mem (hG.subset hq₀G)
          zfdef [hF_def, hleQ, compat_def Q]
        obtain ⟨A_sel, hAs_m, hAs_f, hAs_r⟩ := exists_selector_of_definable omega_mem
          (antichainsIn_mem Q) hA_def fun n hn ↦
            let ⟨A, hA, h1, h2⟩ := hanti_exists n hn; ⟨A, hA, hA, h1, h2⟩
        let idxSet := ZFSet.sep (fun pr ↦
            ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ apply A_sel n, pr = ZFSet.pair n p)
          (ZFSet.prod ZFSet.omega.{u} Q.P)
        have hidx_m : idxSet ∈ W.carrier := by
          have _ := Q.P_mem; have _ := hAs_m
          exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem omega_mem Q.P_mem)
        have hidx_c : IsCountableIn W.carrier idxSet := by
          have hsub : idxSet ⊆ ZFSet.prod ZFSet.omega.{u} (ZFSet.sUnion (ran A_sel)) := by
            intro pr hpr
            obtain ⟨_, n, hn, p, hp, rfl⟩ := ZFSet.mem_sep.mp hpr
            exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_sUnion.mpr
              ⟨apply A_sel n, mem_ran.mpr ⟨n, pair_apply_mem (isFunction_of_isFunc hAs_f)
                ((dom_eq_of_isFunc hAs_f).symm ▸ hn)⟩, hp⟩⟩
          have hu_c : IsCountableIn W.carrier (ZFSet.sUnion (ran A_sel)) :=
            isCountableIn_sUnion_of_isCountableIn (ran_mem hAs_m)
              (countable_range omega_mem (isCountableIn_omega (M := W.carrier)) hAs_m hAs_f)
              fun A hA ↦ by
                obtain ⟨n, hn⟩ := mem_ran.mp hA
                have hAm' := (mem_antichainsIn Q).mp
                  (ZFSet.pair_mem_prod.mp (hAs_f.1 hn)).2
                exact hccc A hAm'.1 hAm'.2
          exact isCountableIn_of_subset hidx_m (prod_mem omega_mem (sUnion_mem (ran_mem hAs_m)))
            hsub (isCountableIn_prod omega_mem (sUnion_mem (ran_mem hAs_m))
              (isCountableIn_omega (M := W.carrier)) hu_c)
        have hmap_def : Definable2 W.carrier fun pr R' ↦
            ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, pr = ZFSet.pair n p ∧
              ∃ R ∈ Bkm, F n R p ∧
                ∀ u ∈ W.carrier, u ∈ R' ↔
                  u ∈ R ∧ ∃ z ∈ p, z ∈ tuples W.carrier X (zfNat k) ∧
                    ∀ i ∈ zfNat k, apply u i = apply z i := by
          have _ := Q.P_mem; have _ := hBW_km; have _ := tuples_mem _ hx _ hkm
          zfdef [hF_def, hfrW]
        obtain ⟨f_fam, hff_m, hff_f, hff_r⟩ := exists_selector_of_definable hidx_m hBW_km
          hmap_def fun pr hpr ↦ by
            obtain ⟨_, n, hn, p, hp, rfl⟩ := ZFSet.mem_sep.mp hpr
            obtain ⟨_, R, hRb, hFp⟩ := (hAs_r n hn).2.1 p hp
            have hpP : p ∈ Q.P := ((mem_antichainsIn Q).mp (apply_mem_codomain hAs_f hn)).2.1 hp
            let piece := ZFSet.sep (fun u ↦ takeFirst k m u ∈ p)
              (tuples W.carrier X (zfNat (k + m))) ∩ R
            have hpb : piece ∈ Bkm :=
              borel_inter hx hkmm (borel_takeFirst_br hx (mem_positives.mp
                (mem_restrictBelow.mp hpP).1).1) hRb
            refine ⟨piece, hpb, n, hn, p, hpP, rfl, R, hRb, hFp, fun u _ ↦ ?_⟩
            simp only [piece, ZFSet.mem_inter, ZFSet.mem_sep]
            constructor
            · rintro ⟨⟨hut, htk⟩, huR⟩
              exact ⟨huR, takeFirst k m u, htk, hBsub ((mem_restrictBelow.mp hpP).2 htk),
                            fun i hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi
                                          unfold takeFirst
                                          exact (tuple_apply (fun r : Fin k ↦
                                            apply u (zfNat r.val)) j).symm⟩
            · rintro ⟨huR, z, hzp, hzt, heq⟩
              have hut := borel_sub hx hkmm hRb huR
              have hzeq : takeFirst k m u = z :=
                func_ext (tuple_func fun i ↦ apply_mem_codomain
                  ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
                  (index_mem ⟨i.val, by omega⟩))
                  ((mem_tuples hx (zfNat_mem_omega k)).mp hzt) fun i hi ↦ by
                    obtain ⟨j, rfl⟩ := index_cases hi
                    have htk_eq :
                        apply (takeFirst k m u) (zfNat j.val) = apply u (zfNat j.val) := by
                      unfold takeFirst; exact tuple_apply _ j
                    rw [htk_eq]
                    exact heq _ hi
              exact ⟨⟨hut, hzeq ▸ hzp⟩, huR⟩
        let Fam := ran f_fam
        have hFam_m : Fam ∈ W.carrier := ran_mem hff_m
        have hFam_sub : Fam ⊆ Bkm := fun R' hR' ↦ by
          obtain ⟨pr, hpr⟩ := mem_ran.mp hR'
          exact (ZFSet.pair_mem_prod.mp (hff_f.1 hpr)).2
        have hFam_c : IsCountableIn W.carrier Fam :=
          countable_range hidx_m hidx_c hff_m hff_f
        have hRstar_b : ZFSet.sUnion Fam ∈ Bkm := hscW.join Fam hFam_m hFam_sub hFam_c
        refine ZFSet.mem_sep.mpr ⟨hUb, ZFSet.sUnion Fam, hRstar_b, ?_⟩
        rw [hReads_iff]
        intro t ht
        constructor
        · intro htU
          obtain ⟨S', hS'C, htS'⟩ := ZFSet.mem_sUnion.mp htU
          obtain ⟨n, hn, hgn⟩ := hgsurj S' hS'C
          have hRn := (hfs n hn).1
          have hpair_in := pair_apply_mem (isFunction_of_isFunc hff)
            ((dom_eq_of_isFunc hff).symm ▸ hn)
          have htr := truth_mem hG (check_mem Q.one_mem (pair_mem
            (TransitiveModel.trans omega_mem hn) (TransitiveModel.trans hBW_km hRn)))
            hτM (isName_check Q.one_mem_P _) hτN
          rw [val_check hG.one_mem, hτval] at htr
          obtain ⟨p, hpG, hfp⟩ := htr.mp hpair_in
          obtain ⟨w, hwG, hwp, hwq⟩ := hG.directed hpG hq₀G
          have hw_f : F n (apply f n) w := ⟨hG.subset hwG, hfp.mono hwp⟩
          -- Hit `A_sel n` below `w`.
          have hDhit_n : ZFSet.sep (fun c ↦ c ∈ Q.P ∧ ∃ a ∈ apply A_sel n, Q.Le c a) Q.P ∈
              W.carrier := by
            have _ := Q.P_mem; have _ := hAs_m
            have _ : apply A_sel n ∈ W.carrier :=
              TransitiveModel.trans (antichainsIn_mem Q) (apply_mem_codomain hAs_f hn)
            exact sep_mem_of_definable (by zfdef [hleQ]) Q.P_mem
          have hDhit_w : (ZFSet.sep (fun c ↦ c ∈ Q.P ∧ ∃ a ∈ apply A_sel n, Q.Le c a) Q.P ∪
              ZFSet.sep (fun c ↦ ¬ Q.Compat c w) Q.P) ∈ W.carrier :=
            union_mem hDhit_n (by
              have _ := Q.P_mem
              have _ : w ∈ W.carrier := TransitiveModel.trans Q.P_mem (hG.subset hwG)
              exact sep_mem_of_definable (by zfdef [compat_def Q]) Q.P_mem)
          obtain ⟨c, hcG, hcD⟩ := hG.meets_dense _ hDhit_w fun c hc ↦ by
            by_cases hcomp : Q.Compat c w
            · obtain ⟨v, hv, hvc, hvw⟩ := hcomp
              have hv_f : F n (apply f n) v := ⟨hv, hw_f.2.mono hvw⟩
              obtain ⟨a, haA, hva⟩ := (hAs_r n hn).2.2 v hv (hvw.trans hwq) ⟨apply f n, hRn, hv_f⟩
              obtain ⟨v', hv', hv'v, hv'a⟩ := hva
              exact ⟨v', ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hv', hv', a, haA, hv'a⟩)),
                hv'v.trans hvc⟩
            · exact ⟨c, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hc, hcomp⟩)), Q.le_refl c hc⟩
          have hc_hit := (ZFSet.mem_union.mp hcD).elim id fun hinc ↦
            ((ZFSet.mem_sep.mp hinc).2 (let ⟨v, hv, hvc, hvw⟩ := hG.directed hcG hwG
              ⟨v, hG.subset hv, hvc, hvw⟩)).elim
          obtain ⟨_, _, a, haA, hca⟩ := ZFSet.mem_sep.mp hc_hit
          have haP : a ∈ Q.P := ((mem_antichainsIn Q).mp (apply_mem_codomain hAs_f hn)).2.1 haA
          have haG : a ∈ G := hG.upward hcG haP hca
          have hpr_idx : ZFSet.pair n a ∈ idxSet :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, haP⟩, n, hn, a, haA, rfl⟩
          obtain ⟨_, _, _, _, hpeq, R_a, hRa_b, hFa, hiff_a⟩ := hff_r _ hpr_idx
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          obtain ⟨v, hvG, hva, hvw⟩ := hG.directed haG hwG
          have hRa_eq : R_a = apply f n := by
            by_contra hne
            exact hq₀fn n hn R_a hRa_b (apply f n) hRn hne v (hG.subset hvG) (hvw.trans hwq)
              ⟨⟨hG.subset hvG, hFa.2.mono hva⟩, ⟨hG.subset hvG, hw_f.2.mono hvw⟩⟩
          subst hRa_eq
          have hQt_in : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ apply f n) B ∈ G :=
            ((hReads_iff _ _).mp (hfs n hn).2 t ht).mp (hgn ▸ htS')
          obtain ⟨v', hv'G, hv'a, hv'q⟩ := hG.directed haG hQt_in
          have hsub : v' ⊆ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ ZFSet.sUnion Fam) B := by
            intro z hz
            have hza := (restrictBelow_le.mp hv'a).2.2.2.2 hz
            have hzq := (restrictBelow_le.mp hv'q).2.2.2.2 hz
            obtain ⟨hzB, hzR⟩ := ZFSet.mem_sep.mp hzq
            have hzt := hBsub hzB
            have hct := concatTuple_mem_tuples hx hzt ht
            have hin : concatTuple k m z t ∈ apply f_fam (ZFSet.pair n a) :=
              (hiff_a _ (TransitiveModel.trans (tuples_mem _ hx _ hkmm) hct)).mpr
                ⟨hzR, z, hza, hzt, fun i hi ↦ by
                  obtain ⟨j, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' j.isLt⟩
            refine ZFSet.mem_sep.mpr ⟨hzB, ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr
              ⟨ZFSet.pair n a, pair_apply_mem (isFunction_of_isFunc hff_f)
                ((dom_eq_of_isFunc hff_f).symm ▸ hpr_idx)⟩, hin⟩⟩
          have hpos_star : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ ZFSet.sUnion Fam) B ∈
              positives W.carrier X (zfNat k) :=
            mem_positives.mpr ⟨borel_fiber_right_B_br hx hB hRstar_b ht,
              positive_mono (mem_positives.mp (mem_restrictBelow.mp (hG.subset hv'G)).1).2 hsub⟩
          exact hG.upward hv'G (mem_restrictBelow.mpr ⟨hpos_star, ZFSet.sep_subset⟩)
            (restrictBelow_le.mpr ⟨(mem_restrictBelow.mp (hG.subset hv'G)).1,
              (mem_restrictBelow.mp (hG.subset hv'G)).2, hpos_star, ZFSet.sep_subset, hsub⟩)
        · intro hGstar
          let Q_t := ZFSet.sep (fun z ↦ concatTuple k m z t ∈ ZFSet.sUnion Fam) B
          let pieces := ZFSet.sep (fun A ↦
              ∃ R' ∈ Fam, ∀ z ∈ W.carrier, z ∈ A ↔ z ∈ B ∧ concatTuple k m z t ∈ R')
            (borel W.carrier X (zfNat k))
          have hfrW_r := hfrW
          let _ := hfrW_r
          have hpieces_m : pieces ∈ W.carrier := by
            have _ := hFam_m; have _ := hBW; have _ := hTmW
            have _ := tuples_mem _ hx _ hkmm
            have _ : t ∈ W.carrier := TransitiveModel.trans hTmW ht
            have _ := hnat_W k
            have hd : Definable1 W.carrier fun A ↦
                ∃ R' ∈ Fam, ∀ z ∈ W.carrier, z ∈ A ↔ z ∈ B ∧
                  ∃ u ∈ R', u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                    (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                    (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
              have hfin_m : Definable2 W.carrier fun u t' ↦
                  ∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := by
                have aux : ∀ r : ℕ, Definable2 W.carrier fun u t' ↦
                    ∀ j : Fin r, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := fun r ↦ by
                  induction r with
                  | zero =>
                    have h0 : Definable2 W.carrier fun _ _ ↦ True := by zfdef
                    exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
                  | succ r ih =>
                    have hlast : Definable2 W.carrier fun u t' ↦
                        apply u (zfNat (k + r)) = apply t' (zfNat r) := by
                      have _ := hnat_W (k + r); have _ := hnat_W r; zfdef [def_app, app_mem]
                    exact (ih.and hlast).of_iff fun _ _ ↦
                      ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
                          (fun hlt ↦ h1 ⟨j.val, hlt⟩)
                          (fun he ↦ by
                            have : j = ⟨r, Nat.lt_succ_self r⟩ := Fin.ext he
                            subst this; exact h2),
                       fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩,
                         h ⟨r, Nat.lt_succ_self r⟩⟩⟩
                exact aux m
              zfdef [hfrW, hfin_m, def_app, app_mem]
            have heq : pieces = ZFSet.sep (fun A ↦
                ∃ R' ∈ Fam, ∀ z ∈ W.carrier, z ∈ A ↔ z ∈ B ∧
                  ∃ u ∈ R', u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                    (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                    (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)))
                (borel W.carrier X (zfNat k)) := ZFSet.ext fun A ↦ by
              simp only [pieces, ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun R' ↦ and_congr_right fun hR' ↦
                forall₂_congr fun z _ ↦ iff_congr Iff.rfl (and_congr_right fun hzB ↦ ?_)
              have hRb := hFam_sub hR'
              constructor
              · intro hm
                exact ⟨_, hm, borel_sub hx hkmm hRb hm,
                  fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi
                                exact apply_concatTuple_lt' q.isLt,
                  fun j ↦ apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) j.isLt⟩
              · rintro ⟨u, huR, hut, h1, h2⟩
                have heq' : u = concatTuple k m z t :=
                  func_ext ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
                    ((mem_tuples hx (zfNat_mem_omega (k + m))).mp
                      (concatTuple_mem_tuples hx (hBsub hzB) ht)) fun idx hidx ↦ by
                      obtain ⟨i, rfl⟩ := index_cases hidx
                      by_cases hi : i.val < k
                      · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                      · have hlt : i.val - k < m := by omega
                        have hadd : i.val = k + (i.val - k) := by omega
                        rw [hadd, apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) hlt]
                        exact h2 ⟨i.val - k, hlt⟩
                rwa [← heq']
            rw [heq]; exact sep_mem_of_definable hd (borel_mem X hx _ hkm)
          have hpieces_c : IsCountableIn W.carrier pieces := by
            have hconv : ∀ R' ∈ Fam, ∀ z,
                (z ∈ B ∧ ∃ u ∈ R', u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                  (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                  (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val))) ↔
                (z ∈ B ∧ concatTuple k m z t ∈ R') := fun R' hR' z ↦
              and_congr_right fun hzB ↦ by
                have hRb := hFam_sub hR'
                constructor
                · rintro ⟨u, huR, hut, h1, h2⟩
                  have heq' : u = concatTuple k m z t :=
                    func_ext ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
                      ((mem_tuples hx (zfNat_mem_omega (k + m))).mp
                        (concatTuple_mem_tuples hx (hBsub hzB) ht)) fun idx hidx ↦ by
                        obtain ⟨i, rfl⟩ := index_cases hidx
                        by_cases hi : i.val < k
                        · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                        · have hlt : i.val - k < m := by omega
                          have hadd : i.val = k + (i.val - k) := by omega
                          rw [hadd, apply_concatTuple_add' (l := k) (n := m) (z_l := z)
                            (v := t) hlt]
                          exact h2 ⟨i.val - k, hlt⟩
                  rwa [← heq']
                · intro hm
                  exact ⟨_, hm, borel_sub hx hkmm hRb hm,
                    fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi
                                  exact apply_concatTuple_lt' q.isLt,
                    fun j ↦ apply_concatTuple_add' (l := k) (n := m) (z_l := z) (v := t) j.isLt⟩
            have hdef_p : Definable2 W.carrier fun R' A ↦
                A ∈ pieces ∧ R' ∈ Fam ∧ ∀ z ∈ W.carrier, z ∈ A ↔ z ∈ B ∧
                  ∃ u ∈ R', u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                    (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                    (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
              have _ := hpieces_m; have _ := hFam_m; have _ := hBW
              have _ : t ∈ W.carrier := TransitiveModel.trans hTmW ht
              have _ := tuples_mem _ hx _ hkmm; have _ := hnat_W k
              have hfin_m : Definable2 W.carrier fun u t' ↦
                  ∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := by
                have aux : ∀ r : ℕ, Definable2 W.carrier fun u t' ↦
                    ∀ j : Fin r, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := fun r ↦ by
                  induction r with
                  | zero =>
                    have h0 : Definable2 W.carrier fun _ _ ↦ True := by zfdef
                    exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
                  | succ r ih =>
                    have hlast : Definable2 W.carrier fun u t' ↦
                        apply u (zfNat (k + r)) = apply t' (zfNat r) := by
                      have _ := hnat_W (k + r); have _ := hnat_W r; zfdef [def_app, app_mem]
                    exact (ih.and hlast).of_iff fun _ _ ↦
                      ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
                          (fun hlt ↦ h1 ⟨j.val, hlt⟩)
                          (fun he ↦ by
                            have : j = ⟨r, Nat.lt_succ_self r⟩ := Fin.ext he
                            subst this; exact h2),
                       fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩,
                         h ⟨r, Nat.lt_succ_self r⟩⟩⟩
                exact aux m
              zfdef [hfrW, hfin_m, def_app, app_mem]
            obtain ⟨pf, hpfm, hpff, hpfr⟩ := exists_selector_of_definable hFam_m hpieces_m hdef_p
              fun R' hR' ↦ by
                have hRb := hFam_sub hR'
                have hAb := borel_fiber_right_B_br hx hB hRb ht
                refine ⟨_, ZFSet.mem_sep.mpr ⟨hAb, R', hR', fun _ _ ↦ ZFSet.mem_sep⟩,
                  ZFSet.mem_sep.mpr ⟨hAb, R', hR', fun _ _ ↦ ZFSet.mem_sep⟩, hR',
                  fun z _ ↦ ZFSet.mem_sep.trans (hconv R' hR' z).symm⟩
            have hsurj : ran pf = pieces := ZFSet.ext fun A ↦ by
              constructor
              · intro hA; obtain ⟨R', hR'⟩ := mem_ran.mp hA
                exact (ZFSet.pair_mem_prod.mp (hpff.1 hR')).2
              · intro hA; obtain ⟨hAb, R', hR', hiff⟩ := ZFSet.mem_sep.mp hA
                refine mem_ran.mpr ⟨R', ?_⟩
                have heq : apply pf R' = A := ZFSet.ext fun z ↦ by
                  have hAm := TransitiveModel.trans hpieces_m hA
                  have hpm := TransitiveModel.trans hpieces_m (apply_mem_codomain hpff hR')
                  constructor
                  · intro hz
                    exact (hiff z (TransitiveModel.trans hpm hz)).mpr
                      ((hconv R' hR' z).mp (((hpfr R' hR').2.2 z
                        (TransitiveModel.trans hpm hz)).mp hz))
                  · intro hz
                    exact ((hpfr R' hR').2.2 z (TransitiveModel.trans hAm hz)).mpr
                      ((hconv R' hR' z).mpr ((hiff z (TransitiveModel.trans hAm hz)).mp hz))
                exact heq ▸ pair_apply_mem (isFunction_of_isFunc hpff)
                  ((dom_eq_of_isFunc hpff).symm ▸ hR')
            exact hsurj ▸ countable_range hFam_m hFam_c hpfm hpff
          let D_hit := ZFSet.sep (fun C ↦
              ∃ pr ∈ idxSet, ∃ R' ∈ Fam, R' = apply f_fam pr ∧
                ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, pr = ZFSet.pair n p ∧
                ∃ R ∈ Bkm, F n R p ∧ C ⊆ p ∧
                C ⊆ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B) Q.P
          have hDhit_m : D_hit ∈ W.carrier := by
            have _ := Q.P_mem; have _ := hidx_m; have _ := hFam_m; have _ := hff_m
            have _ := hBW_km; have _ := hBW; have _ := tuples_mem _ hx _ hkmm
            have _ : t ∈ W.carrier := TransitiveModel.trans hTmW ht
            have _ := hnat_W k
            have hfin_m : Definable2 W.carrier fun u t' ↦
                ∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := by
              have aux : ∀ r : ℕ, Definable2 W.carrier fun u t' ↦
                  ∀ j : Fin r, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := fun r ↦ by
                induction r with
                | zero =>
                  have h0 : Definable2 W.carrier fun _ _ ↦ True := by zfdef
                  exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
                | succ r ih =>
                  have hlast : Definable2 W.carrier fun u t' ↦
                      apply u (zfNat (k + r)) = apply t' (zfNat r) := by
                    have _ := hnat_W (k + r); have _ := hnat_W r; zfdef [def_app, app_mem]
                  exact (ih.and hlast).of_iff fun _ _ ↦
                    ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
                        (fun hlt ↦ h1 ⟨j.val, hlt⟩)
                        (fun he ↦ by
                          have : j = ⟨r, Nat.lt_succ_self r⟩ := Fin.ext he
                          subst this; exact h2),
                     fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩,
                       h ⟨r, Nat.lt_succ_self r⟩⟩⟩
              exact aux m
            have hd : Definable1 W.carrier fun C ↦
                ∃ pr ∈ idxSet, ∃ R' ∈ Fam, R' = apply f_fam pr ∧
                  ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, pr = ZFSet.pair n p ∧
                  ∃ R ∈ Bkm, F n R p ∧ C ⊆ p ∧
                  ∀ z ∈ C, z ∈ B ∧ ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                    (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                    (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val)) := by
              zfdef [hF_def, hfrW, hfin_m, def_app, app_mem]
            have heq : D_hit = ZFSet.sep (fun C ↦
                ∃ pr ∈ idxSet, ∃ R' ∈ Fam, R' = apply f_fam pr ∧
                  ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ Q.P, pr = ZFSet.pair n p ∧
                  ∃ R ∈ Bkm, F n R p ∧ C ⊆ p ∧
                  ∀ z ∈ C, z ∈ B ∧ ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + m)) ∧
                    (∀ i ∈ zfNat k, apply u i = apply z i) ∧
                    (∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t (zfNat j.val))) Q.P :=
              ZFSet.ext fun C ↦ by
                simp only [D_hit, ZFSet.mem_sep]
                refine and_congr_right fun _ ↦ exists_congr fun pr ↦ and_congr_right fun _ ↦
                  exists_congr fun R' ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  exists_congr fun n ↦ and_congr_right fun _ ↦
                  exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  exists_congr fun R ↦ and_congr_right fun hRb ↦ and_congr_right fun _ ↦
                  and_congr_right fun _ ↦ forall₂_congr fun z _ ↦ by
                    rw [ZFSet.mem_sep]
                    exact and_congr_right fun hzB ↦ by
                      constructor
                      · intro hm
                        exact ⟨_, hm, borel_sub hx hkmm hRb hm,
                          fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi
                                        exact apply_concatTuple_lt' q.isLt,
                          fun j ↦ apply_concatTuple_add' (l := k) (n := m) (z_l := z)
                            (v := t) j.isLt⟩
                      · rintro ⟨u, huR, hut, h1, h2⟩
                        have heq' : u = concatTuple k m z t :=
                          func_ext ((mem_tuples hx (zfNat_mem_omega (k + m))).mp hut)
                            ((mem_tuples hx (zfNat_mem_omega (k + m))).mp
                              (concatTuple_mem_tuples hx (hBsub hzB) ht)) fun idx hidx ↦ by
                              obtain ⟨i, rfl⟩ := index_cases hidx
                              by_cases hi : i.val < k
                              · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                              · have hlt : i.val - k < m := by omega
                                have hadd : i.val = k + (i.val - k) := by omega
                                rw [hadd, apply_concatTuple_add' (l := k) (n := m) (z_l := z)
                                  (v := t) hlt]
                                exact h2 ⟨i.val - k, hlt⟩
                        rwa [← heq']
            rw [heq]; exact sep_mem_of_definable hd Q.P_mem
          have hQt_m : Q_t ∈ W.carrier :=
            TransitiveModel.trans (borel_mem X hx _ hkm)
              (borel_fiber_right_B_br hx hB hRstar_b ht)
          have hinc_m : ZFSet.sep (fun C ↦ ¬ Q.Compat C Q_t) Q.P ∈ W.carrier := by
            have _ := Q.P_mem; have _ := hQt_m
            exact sep_mem_of_definable (by zfdef [compat_def Q]) Q.P_mem
          obtain ⟨C, hCG, hCD⟩ := hG.meets_dense
            (D_hit ∪ ZFSet.sep (fun C ↦ ¬ Q.Compat C Q_t) Q.P)
            (union_mem hDhit_m hinc_m) fun C hC ↦ by
              by_cases hc : Q.Compat C Q_t
              · obtain ⟨w, hw, hwC, hwQ⟩ := hc
                have hwsub : w ⊆ ZFSet.sUnion pieces := fun z hz ↦ by
                  obtain ⟨hzB, R', hR'F, hzR'⟩ :=
                    (ZFSet.mem_sep.mp ((restrictBelow_le.mp hwQ).2.2.2.2 hz)).imp id
                      ZFSet.mem_sUnion.mp
                  have hR'b := hFam_sub hR'F
                  exact ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R') B,
                    ZFSet.mem_sep.mpr ⟨borel_fiber_right_B_br hx hB hR'b ht,
                      R', hR'F, fun _ _ ↦ ZFSet.mem_sep⟩,
                    ZFSet.mem_sep.mpr ⟨hzB, hzR'⟩⟩
                obtain ⟨A_p, hAp, hpos_p⟩ := positive_sUnion_exists hx
                  (TransitiveModel.trans Q.P_mem hw) hpieces_m hpieces_c
                  (mem_positives.mp (mem_restrictBelow.mp hw).1).2 hwsub
                obtain ⟨hAp_b, R', hR'F, hAp_iff⟩ := ZFSet.mem_sep.mp hAp
                obtain ⟨pr, hpr⟩ := mem_ran.mp hR'F
                have hpr_idx := (ZFSet.pair_mem_prod.mp (hff_f.1 hpr)).1
                have hR'_eq : R' = apply f_fam pr :=
                  (apply_eq_of_mem (isFunction_of_isFunc hff_f) hpr).symm
                obtain ⟨n, hn, p, hp, hpeq, R, hRb, hFp, hiff_R'⟩ := hff_r pr hpr_idx
                have hpos_C' : w ∩ A_p ∈ positives W.carrier X (zfNat k) :=
                  mem_positives.mpr ⟨borel_inter hx hkm
                    (mem_positives.mp (mem_restrictBelow.mp hw).1).1 hAp_b, hpos_p⟩
                have hsubB : w ∩ A_p ⊆ B := fun _ hz ↦
                  (mem_restrictBelow.mp hw).2 (ZFSet.mem_inter.mp hz).1
                refine ⟨w ∩ A_p, ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr
                  ⟨mem_restrictBelow.mpr ⟨hpos_C', hsubB⟩, pr, hpr_idx, R', hR'F, hR'_eq,
                    n, hn, p, hp, hpeq, R, hRb, hFp,
                    fun z hz ↦ by
                      have hzB := (mem_restrictBelow.mp hw).2 (ZFSet.mem_inter.mp hz).1
                      have hzA := (ZFSet.mem_inter.mp hz).2
                      have hzR' := ((hAp_iff z (TransitiveModel.trans hBW hzB)).mp hzA).2
                      have hct := concatTuple_mem_tuples hx (hBsub hzB) ht
                      obtain ⟨_, z', hz'p, hz't, heq'⟩ :=
                        (hiff_R' _ (TransitiveModel.trans (tuples_mem _ hx _ hkmm) hct)).mp
                          (hR'_eq ▸ hzR')
                      have hzz' : z = z' := func_ext
                        ((mem_tuples hx (zfNat_mem_omega k)).mp (hBsub hzB))
                        ((mem_tuples hx (zfNat_mem_omega k)).mp hz't) fun i hi ↦ by
                          obtain ⟨j, rfl⟩ := index_cases hi
                          have h := heq' _ hi
                          rwa [apply_concatTuple_lt' j.isLt] at h
                      exact hzz' ▸ hz'p,
                    fun z hz ↦ by
                      have hzB := (mem_restrictBelow.mp hw).2 (ZFSet.mem_inter.mp hz).1
                      have hzA := (ZFSet.mem_inter.mp hz).2
                      have hzR' := ((hAp_iff z (TransitiveModel.trans hBW hzB)).mp hzA).2
                      have hct := concatTuple_mem_tuples hx (hBsub hzB) ht
                      obtain ⟨hzR, _⟩ :=
                        (hiff_R' _ (TransitiveModel.trans (tuples_mem _ hx _ hkmm) hct)).mp
                          (hR'_eq ▸ hzR')
                      exact ZFSet.mem_sep.mpr ⟨hzB, hzR⟩⟩)),
                  (restrictBelow_le.mpr ⟨hpos_C', hsubB, (mem_restrictBelow.mp hw).1,
                    (mem_restrictBelow.mp hw).2, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩).trans hwC⟩
              · exact ⟨C, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hC, hc⟩)), Q.le_refl C hC⟩
          have hCD' : C ∈ D_hit := (ZFSet.mem_union.mp hCD).elim id fun hinc ↦
            ((ZFSet.mem_sep.mp hinc).2 (let ⟨w, hw, hwc, hwq⟩ := hG.directed hCG hGstar
              ⟨w, hG.subset hw, hwc, hwq⟩)).elim
          obtain ⟨hCP, _, _, _, _, _, n, hn, p, hp, _, R, hRb, hFp, hCp, hCR⟩ :=
            ZFSet.mem_sep.mp hCD'
          have hpG : p ∈ G := hG.upward hCG hp (restrictBelow_le.mpr
            ⟨(mem_restrictBelow.mp hCP).1, (mem_restrictBelow.mp hCP).2,
             (mem_restrictBelow.mp hp).1, (mem_restrictBelow.mp hp).2, hCp⟩)
          have htr := truth_mem hG (check_mem Q.one_mem (pair_mem
            (TransitiveModel.trans omega_mem hn) (TransitiveModel.trans hBW_km hRb)))
            hτM (isName_check Q.one_mem_P _) hτN
          rw [val_check hG.one_mem, hτval] at htr
          have hfeq : apply f n = R := (hff.2 n hn).unique
            (pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hn))
            (htr.mpr ⟨p, hpG, hFp.2⟩)
          have hQR_pos : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈
              positives W.carrier X (zfNat k) :=
            mem_positives.mpr ⟨borel_fiber_right_B_br hx hB hRb ht,
              positive_mono (mem_positives.mp (mem_restrictBelow.mp hCP).1).2 hCR⟩
          have hQR_in : ZFSet.sep (fun z ↦ concatTuple k m z t ∈ apply f n) B ∈ G :=
            hfeq ▸ hG.upward hCG (mem_restrictBelow.mpr ⟨hQR_pos, ZFSet.sep_subset⟩)
              (restrictBelow_le.mpr ⟨(mem_restrictBelow.mp hCP).1, (mem_restrictBelow.mp hCP).2,
                hQR_pos, ZFSet.sep_subset, hCR⟩)
          exact ZFSet.mem_sUnion.mpr ⟨apply g n, apply_mem_codomain hgf hn,
            ((hReads_iff _ _).mp (hfs n hn).2 t ht).mpr hQR_in⟩
  have hcyl : cylinders W' X (zfNat m) ⊆ ℬ := by
    intro C hC
    obtain ⟨hCm, _, i, hi, j, hj, b, hb, hceq⟩ := (mem_cylinders (hWW' hx) (hWW' hmm)).mp hC
    let C₀ := ZFSet.sep (fun t ↦ apply (apply t i) j = b) (tuples W.carrier X (zfNat m))
    have hC₀_b : C₀ ∈ borel W.carrier X (zfNat m) := CaptureTraces.coordinate hx hmm hi hj hb
    refine ZFSet.mem_sep.mpr ⟨generator (tuples_mem _ (hWW' hx) _ (hWW' hmm)) hCm
      ((mem_cylinders (hWW' hx) (hWW' hmm)).mp hC).2.1 hC,
      ZFSet.sep (fun u ↦ dropFirst k m u ∈ C₀) (tuples W.carrier X (zfNat (k + m))),
      borel_padLeft_br hx hC₀_b, ?_⟩
    rw [hReads_iff]
    intro t ht
    rw [hceq t (hTm_eq.symm ▸ ht)]
    by_cases hp : apply (apply t i) j = b
    · have heq : ZFSet.sep (fun z ↦ concatTuple k m z t ∈
          ZFSet.sep (fun u ↦ dropFirst k m u ∈ C₀) (tuples W.carrier X (zfNat (k + m)))) B = B :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.mem_sep.mp hz).1, fun hzB ↦
          ZFSet.mem_sep.mpr ⟨hzB, ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hx (hBsub hzB) ht, by
            rw [dropFirst_concatTuple_br hx (hBsub hzB) ht]
            exact ZFSet.mem_sep.mpr ⟨ht, hp⟩⟩⟩⟩
      exact ⟨fun _ ↦ heq.symm ▸ hG.one_mem, fun _ ↦ hp⟩
    · have heq : ZFSet.sep (fun z ↦ concatTuple k m z t ∈
          ZFSet.sep (fun u ↦ dropFirst k m u ∈ C₀) (tuples W.carrier X (zfNat (k + m)))) B = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨hzB, hmem⟩ := ZFSet.mem_sep.mp hz
          have h := (ZFSet.mem_sep.mp hmem).2
          rw [dropFirst_concatTuple_br hx (hBsub hzB) ht] at h
          exact (hp (ZFSet.mem_sep.mp h).2).elim,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      refine ⟨fun h ↦ (hp h).elim, fun h ↦ ?_⟩
      rw [heq] at h
      obtain ⟨z, _, _, _, hz⟩ := (mem_positives.mp (mem_restrictBelow.mp (hG.subset h)).1).2
        ∅ (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty
      exact (ZFSet.notMem_empty z hz).elim
  have hmemℬ : S ∈ ℬ :=
    ((mem_generated (tuples_mem _ (hWW' hx) _ (hWW' hmm))).mp hS).2.2 ℬ hℬm hℬ_sc hcyl
  obtain ⟨_, R, hRb, hRr⟩ := ZFSet.mem_sep.mp hmemℬ
  exact ⟨R, hRb, (hReads_iff R S).mp hRr⟩

/-! ### 2. `hread`-free `hasPosExt_borel_step'` and `sections_borel_step'` -/

/-- `hread`-free preservation of `HasPosExt` across a Case 2 `C_l ↾ B` step. -/
theorem hasPosExt_borel_step' {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l_z : ZFSet.{u}} {k : ℕ} (hl_z : l_z = zfNat k) {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l_z (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hXb : X_b = c.X)
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hccc : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasCCC (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
        ((tbl 0).cone.poset (normFilter_generic hG)))
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    HasPosExt (s.middle.extend (S'.iters 0).poset hG').carrier c.X :=
  hasPosExt_borel_step hl_z hδ hres tbl htest_iff hXb hpe hccc
    (fun _ _ hG hK m _ hS_b ↦ by
      subst hXb; subst hl_z
      exact read_borel_of_cone
        (subset_genericExtension _ (normFilter_generic hG).one_mem (s.ground_sub c.mem_X))
        ((tbl 0).cone.pos _ (normFilter_generic hG)) (hccc _ hG) hK m hS_b)
    hG'

/-- `hread`-free preservation of `CaptureTraces.Sections` across a Case 2 `C_l ↾ B` step. -/
theorem sections_borel_step' {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l_z : ZFSet.{u}} {k : ℕ} (hl_z : l_z = zfNat k) {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l_z (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hXb : X_b = c.X)
    (hsec : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hccc : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasCCC (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
        ((tbl 0).cone.poset (normFilter_generic hG)))
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG').carrier c.X :=
  sections_borel_step hl_z hδ hres tbl htest_iff hXb hsec
    (fun _ _ hG hK m _ hS_b ↦ by
      subst hXb; subst hl_z
      exact read_borel_of_cone
        (subset_genericExtension _ (normFilter_generic hG).one_mem (s.ground_sub c.mem_X))
        ((tbl 0).cone.pos _ (normFilter_generic hG)) (hccc _ hG) hK m hS_b)
    hG'

/-! ### 3. Embedded cone condition and `nonpos_padLeft` -/

/-- Padding a non-positive `n`-ary Borel set on the left by `l` coordinates stays
non-positive. -/
theorem nonpos_padLeft {V : Set ZFSet.{u}} [TransitiveModel V] {X E : ZFSet.{u}}
    (hx : X ∈ V) {l n : ℕ} (_hEb : E ∈ borel V X (zfNat n))
    (hnp : ¬ Positive V X (zfNat n) E) :
    ¬ Positive V X (zfNat (l + n))
      (ZFSet.sep (fun u ↦ dropFirst l n u ∈ E) (tuples V X (zfNat (l + n)))) := by
  unfold Positive at hnp ⊢
  push Not at hnp ⊢
  obtain ⟨D, hDm, hDX, hDc, hno⟩ := hnp
  refine ⟨D, hDm, hDX, hDc, fun u hut hud hua huE ↦ ?_⟩
  have huf := (mem_tuples hx (zfNat_mem_omega (l + n))).mp hut
  have hdf : dropFirst l n u ∈ tuples V X (zfNat n) :=
    (mem_tuples hx (zfNat_mem_omega n)).mpr
      (tuple_func fun i ↦ apply_mem_codomain huf (index_mem ⟨l + i.val, by omega⟩))
  have hdd : Distinct (zfNat n) (dropFirst l n u) := fun i hi j hj hij ↦ by
    obtain ⟨i', rfl⟩ := index_cases hi
    obtain ⟨j', rfl⟩ := index_cases hj
    have h1 : apply (dropFirst l n u) (zfNat i'.val) = apply u (zfNat (l + i'.val)) := by
      unfold dropFirst; exact tuple_apply _ i'
    have h2 : apply (dropFirst l n u) (zfNat j'.val) = apply u (zfNat (l + j'.val)) := by
      unfold dropFirst; exact tuple_apply _ j'
    rw [h1, h2] at hij
    have he := zfNat_injective (hud _ (index_mem ⟨l + i'.val, by omega⟩)
      _ (index_mem ⟨l + j'.val, by omega⟩) hij)
    exact congrArg zfNat (Nat.add_left_cancel he)
  have hda : CaptureVertices.Avoids (zfNat n) (dropFirst l n u) D := fun i hi ↦ by
    obtain ⟨i', rfl⟩ := index_cases hi
    rw [show apply (dropFirst l n u) (zfNat i'.val) = apply u (zfNat (l + i'.val)) from by
      unfold dropFirst; exact tuple_apply _ i']
    exact hua _ (index_mem ⟨l + i'.val, by omega⟩)
  exact hno _ hdf hdd hda (ZFSet.mem_sep.mp huE).2

/-- Evaluation of the embedded cone condition `(roCompleteEmbed (S.emb l n)).fn (coneCond S l C_B)`
inside `W_{l+n}`. -/
theorem coneCond_embed_mem_roFilter_iff {s : WideSource.{u}}
    {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}
    (S : RemapStageData s c P_tag δ) {l n : ℕ} {B₀ C_B : ZFSet.{u}}
    (hCB : IsConeCodeName S l B₀ C_B)
    (hq₀ : coneCond S l C_B ∈ (roPoset (S.iters l).poset).P)
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters (l + n)).poset G) :
    let G₀ := (S.emb 0 (l + n)).preimage G
    apply (roCompleteEmbed (S.emb l n)).fn (coneCond S l C_B) ∈
      roFilter (S.iters (l + n)).poset G ↔
      evalCodeOn
        (s.middle.extend (roPoset (S.iters (l + n)).poset) (Tools.ro_generic_of hG).1).carrier
        l (val (normFilter (S.iters 0).poset G₀) C_B)
        (takeFirst l n (val (roFilter (S.iters (l + n)).poset G) (iterZName S (l + n)))) := by
  intro G₀
  let G_l := (S.emb l n).preimage G
  have hGl : IsGeneric (S.iters l).poset G_l := (S.emb l n).preimage_isGeneric hG
  have hpre : apply (roCompleteEmbed (S.emb l n)).fn (coneCond S l C_B) ∈
      roFilter (S.iters (l + n)).poset G ↔
      coneCond S l C_B ∈ roFilter (S.iters l).poset G_l := by
    constructor
    · intro h
      have hmem : coneCond S l C_B ∈
          (roCompleteEmbed (S.emb l n)).preimage (roFilter (S.iters (l + n)).poset G) :=
        ⟨hq₀, h⟩
      rwa [roCompleteEmbed_preimage_roFilter_bc (S.emb l n) hG] at hmem
    · intro h
      rw [← roCompleteEmbed_preimage_roFilter_bc (S.emb l n) hG] at h
      exact h.2
  rw [hpre, coneCond_mem_roFilter_iff S hCB hGl]
  -- Match the base generic `G₀` and the prefix tuple `takeFirst l n z_{l+n} = z_l`.
  have hcast_eq : ∀ {a b : ℕ} (hab : a = b) (p : ZFSet.{u}),
      apply (S.emb a n).fn p = apply (S.emb b n).fn p := by
    intro a b hab p; subst hab; rfl
  have hcast_mem : ∀ {a b : ℕ} (hab : a = b) (q : ZFSet.{u}),
      q ∈ (S.iters a).poset.P → q ∈ (S.iters b).poset.P := by
    intro a b hab q; subst hab; exact id
  have hG0_eq : (S.emb 0 l).preimage G_l = G₀ := by
    ext p; constructor
    · rintro ⟨hp, hmem⟩
      refine ⟨hp, ?_⟩
      have hc : apply (S.emb 0 (l + n)).fn p =
          apply (S.emb (0 + l) n).fn (apply (S.emb 0 l).fn p) := S.emb_comm 0 l n hp
      have h1 : apply (S.emb l n).fn (apply (S.emb 0 l).fn p) ∈ G := hmem.2
      rw [hcast_eq (Nat.zero_add l).symm] at h1
      rwa [hc]
    · rintro ⟨hp, hmem⟩
      have hc : apply (S.emb 0 (l + n)).fn p =
          apply (S.emb (0 + l) n).fn (apply (S.emb 0 l).fn p) := S.emb_comm 0 l n hp
      refine ⟨hp, hcast_mem (Nat.zero_add l) _ ((S.emb 0 l).apply_mem_P hp), ?_⟩
      have h1 : apply (S.emb (0 + l) n).fn (apply (S.emb 0 l).fn p) ∈ G := hc ▸ hmem
      exact hcast_eq (Nat.zero_add l) _ ▸ h1
  have hG_r : IsGeneric (roPoset (S.iters (l + n)).poset) (roFilter (S.iters (l + n)).poset G) :=
    (ro_generic_of hG).1
  have hGl_r : IsGeneric (roPoset (S.iters l).poset) (roFilter (S.iters l).poset G_l) :=
    (ro_generic_of hGl).1
  have hdrop : dropLast l (val (roFilter (S.iters (l + n)).poset G) (iterZName S (l + n))) =
      val (roFilter (S.iters l).poset G_l) (iterZName S l) := by
    have h := iterZName_dropLast S l n hG_r
    have hproj := roProjImage_eq_roFilter_preimage (S.emb l n) hG_r
    rw [roPreFilter_roFilter_eq hG] at hproj
    rwa [hproj] at h
  have htf_eq : takeFirst l n (val (roFilter (S.iters (l + n)).poset G) (iterZName S (l + n))) =
      val (roFilter (S.iters l).poset G_l) (iterZName S l) := by
    have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
      (iterZName_mem_tuples S (l + n) hG_r)
    have hdl := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp
      (iterZName_mem_tuples S l hGl_r)
    refine func_ext (tuple_func fun i ↦ apply_mem_codomain htf (index_mem ⟨i.val, by omega⟩))
      hdl fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [show apply (takeFirst l n _) (zfNat j.val) = apply _ (zfNat j.val) from by
      unfold takeFirst; exact tuple_apply _ j]
    rw [← hdrop]
    exact (apply_dropLast htf (zfNat_mem_iff.mpr j.isLt)).symm
  rw [hG0_eq, htf_eq]
  have hsub_W : (s.middle.extend (roPoset (S.iters l).poset) hGl_r).carrier ⊆
      (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_r).carrier := by
    have h1 : (s.middle.extend (roPoset (S.iters l).poset) hGl_r).carrier =
        (s.middle.extend (S.iters l).poset hGl).carrier := (ro_generic_of hGl).2
    have h2 : (s.middle.extend (roPoset (S.iters (l + n)).poset) hG_r).carrier =
        (s.middle.extend (S.iters (l + n)).poset hG).carrier := (ro_generic_of hG).2
    rw [h1, h2]
    exact CompleteEmbedding.genericExtension_subset (S.emb l n) G
  have hG0_g : IsGeneric (S.iters 0).poset G₀ :=
    (S.emb 0 (l + n)).preimage_isGeneric (by simpa [Nat.zero_add] using hG)
  have hW0_sub :
      (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG0_g)).carrier ⊆
      (s.middle.extend (roPoset (S.iters l).poset) hGl_r).carrier := by
    have h1 : (s.middle.extend (roPoset (S.iters l).poset) hGl_r).carrier =
        (s.middle.extend (S.iters l).poset hGl).carrier := (ro_generic_of hGl).2
    rw [genericExtension_normFilter_eq hG0_g, h1]
    have hGl_0l : IsGeneric (S.iters (0 + l)).poset G_l := by simpa [Nat.zero_add] using hGl
    have hG0_l : IsGeneric (S.iters 0).poset ((S.emb 0 l).preimage G_l) := hG0_eq.symm ▸ hG0_g
    have haux : ∀ {G₁ G₂ : Set ZFSet.{u}} (he : G₁ = G₂)
        (h1' : IsGeneric (S.iters 0).poset G₁) (h2' : IsGeneric (S.iters 0).poset G₂),
        (s.middle.extend (S.iters 0).poset h1').carrier =
        (s.middle.extend (S.iters 0).poset h2').carrier := by rintro _ _ rfl _ _; rfl
    have haux2 : ∀ {a b : ℕ} (hab : a = b)
        (h1' : IsGeneric (S.iters a).poset G_l) (h2' : IsGeneric (S.iters b).poset G_l),
        (s.middle.extend (S.iters a).poset h1').carrier =
        (s.middle.extend (S.iters b).poset h2').carrier := by rintro _ _ rfl _ _; rfl
    exact ((haux hG0_eq.symm hG0_g hG0_l).subset.trans
      (CompleteEmbedding.genericExtension_subset (S.emb 0 l) G_l)).trans
      (haux2 (Nat.zero_add l) hGl_0l hGl).subset
  obtain ⟨hCm, _, A, _, hCA, _⟩ := hCB.2 G₀ hG0_g
  obtain ⟨Al, hAlm, h1_l⟩ := hasEval_cantor_lift hW0_sub hCm hCA
  obtain ⟨Aln, hAlnm, h1_ln⟩ := hasEval_cantor_lift (hW0_sub.trans hsub_W) hCm hCA
  exact evalCodeOn_abs hsub_W (iterZName_mem_tuples S l hGl_r) ⟨Al, hAlm, h1_l⟩ ⟨Aln, hAlnm, h1_ln⟩

end TopologyByExample.Forcing.CaptureWideModels
