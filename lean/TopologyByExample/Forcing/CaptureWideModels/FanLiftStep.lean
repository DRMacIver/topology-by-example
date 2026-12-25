/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.FanStep
public import TopologyByExample.Forcing.CaptureTheta.PullName
public import TopologyByExample.Forcing.CaptureRank.Frame

/-!
# Lifting a base stage-0 ultrafilter name into `ReadTableTower.fan_step_of_ultra`

Given a `ReadTableTower M X` and a single stage-0 ultrafilter name
`U₀ : ZFSet` (such as the one returned by `wide_serve_graph`) that is
forced over every `T.order 0`-generic `G₀` to be a `Narrow.IsUltra`
satisfying `Capture.Trace.Measurable S (tests M[G₀] X S)` with
`CaptureFrame.Base M[G₀] X S` and `Sections M[G₀] X`, we construct:

1. `strongCompleteEmbed_preimage_eq_projImage`:
   `(strongCompleteEmbed T n k).preimage G = projImage (T.order n) (T.forget n k) G`.
2. `readTableTower_fan_step_of_base_ultra`: constructs `U : ℕ → ZFSet`
   (`U 0 = U₀`, `U (n + 1)` via `exists_pairRel_name` + `pullName` +
   `exists_familyLift_name`), proves `Name`, `IsFamily`, `hext`,
   `CaptureRank.Limits`, and `LargeTransfer` across all arities `n, k`,
   and invokes `ReadTableTower.fan_step_of_ultra`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureTheta CaptureFan Capture.Trace CaptureFrame

variable {M : CTM.{u}} {X S : ZFSet.{u}}

/-- The preimage filter along `strongCompleteEmbed T n k` agrees strictly
with the forcing projection image along `T.forget n k`. -/
theorem strongCompleteEmbed_preimage_eq_projImage
    (T : StrongThetaTower M X) (n k : ℕ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (T.order (n + k)) G) :
    (strongCompleteEmbed T n k).preimage G = projImage (T.order n) (T.forget n k) G := by
  ext p
  simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq, projImage]
  constructor
  · rintro ⟨hp, hmem⟩
    have hle := (strongCompleteEmbed_equiv T n k hp).1
    have hem : T.embed n k p ∈ G := hG.upward hmem (T.embed_mem n k p hp) hle
    exact ⟨hp, T.embed n k p, hem, by
      rw [T.forget_embed n k p hp]; exact (T.order n).le_refl p hp⟩
  · rintro ⟨hp, q, hqG, hqle⟩
    have hle1 := T.pull_cone n k q p (hG.subset hqG) hp hqle
    have hle2 := (strongCompleteEmbed_equiv T n k hp).2
    have hmem_cod : apply (strongCompleteEmbed T n k).fn p ∈ (T.order (n + k)).P :=
      apply_mem_codomain (strongCompleteEmbed T n k).isFunc hp
    exact ⟨hp, hG.upward hqG hmem_cod (hle1.trans hle2)⟩

/-- Helper: transport generic extension carrier across `G₁ = G₂`. -/
theorem cast_ext_eq_fls {P : ForcingPoset M.carrier} {G₁ G₂ : Set ZFSet.{u}}
    (h : G₁ = G₂) (h₁ : IsGeneric P G₁) (h₂ : IsGeneric P G₂) :
    (M.extend P h₁).carrier = (M.extend P h₂).carrier := by
  subst h; rfl

/-- Helper: transport `evalCodeOn` across equal transitive models. -/
theorem evalCodeOn_cast_fls {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {k : ℕ} {C z : ZFSet.{u}} :
    evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z := by
  subst h; exact Iff.rfl

/-- Helper: `dropFirst 0 n z = z` for any `n`-tuple `z`. -/
theorem dropFirst_zero_eq_fls {W : Set ZFSet.{u}} [TransitiveModel W] {Y z : ZFSet.{u}}
    (hY : Y ∈ W) {n : ℕ} (hz : z ∈ tuples W Y (zfNat n)) :
    dropFirst 0 n z = z := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hzf := (mem_tuples hY hnw).mp hz
  have hz' : z ∈ tuples W Y (zfNat (0 + n)) := by simpa [Nat.zero_add] using hz
  have hdf := (mem_tuples hY hnw).mp (dropFirst_mem_tuples hY hz')
  refine func_ext hdf hzf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  simpa [Nat.zero_add] using apply_dropFirst (l := 0) (n := n) (i := j)

/-- Functorial projection along `T.forget 0 (n + k)`. -/
theorem proj_forget_comp_fls (T : ReadTableTower M X) (n k : ℕ)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (T.order (n + k)) G₁) :
    projImage (T.order 0) (T.forget 0 (n + k)) G₁ =
      projImage (T.order 0) (T.forget 0 n) (projImage (T.order n) (T.forget n k) G₁) := by
  have h0_comp := T.forget_comp 0 n k
  have h0_n : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
    by simpa [Nat.zero_add] using T.proj 0 n
  ext x; constructor
  · rintro ⟨hxP, q, hqG, hqle⟩
    have hq_0 := h0_comp q (by simpa [Nat.zero_add] using hG₁.subset hqG)
    have hqn : apply (T.forget n k) q ∈ (T.order n).P :=
      apply_mem_codomain (T.proj n k).func (hG₁.subset hqG)
    refine ⟨hxP, apply (T.forget n k) q,
      ⟨hqn, q, hqG, (T.order n).le_refl _ hqn⟩, ?_⟩
    rw [Nat.zero_add] at hq_0; rwa [← hq_0]
  · rintro ⟨hxP, q, ⟨hqP, q₁, hq₁G, hq₁le⟩, hqle⟩
    have hq_0 := h0_comp q₁ (by simpa [Nat.zero_add] using hG₁.subset hq₁G)
    have hq₁n : apply (T.forget n k) q₁ ∈ (T.order n).P :=
      apply_mem_codomain (T.proj n k).func (hG₁.subset hq₁G)
    rw [Nat.zero_add] at hq_0
    exact ⟨hxP, q₁, hq₁G, (hq_0.symm ▸ h0_n.mono _ hq₁n q hqP hq₁le).trans hqle⟩

/-- Helper: `concatTuple n k (dropLast n z) (dropFirst n k z) = z`. -/
theorem concat_dropLast_dropFirst_fls {W : Set ZFSet.{u}} [TransitiveModel W]
    {n k : ℕ} {z : ZFSet.{u}}
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (n + k))) :
    concatTuple n k (dropLast n z) (dropFirst n k z) = z := by
  have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hz
  have hdl : dropLast n z ∈ tuples W (cantorRealsIn W) (zfNat n) :=
    dropLast_mem_tuples cantorRealsIn_mem hz
  have hdf : dropFirst n k z ∈ tuples W (cantorRealsIn W) (zfNat k) :=
    dropFirst_mem_tuples cantorRealsIn_mem hz
  have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp
    (concatTuple_mem_cantor hdl hdf)
  refine func_ext hcf hzf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  by_cases hj : j.val < n
  · rw [apply_concatTuple_lt' hj, apply_dropLast hzf (zfNat_mem_iff.mpr hj)]
  · have heq : j.val = n + (j.val - n) := by omega
    rw [heq, apply_concatTuple_add' (by omega),
      apply_dropFirst (l := n) (n := k) (i := ⟨j.val - n, by omega⟩)]

/-- Build the `m`-th lifted ultrafilter name over `T.order m` from a base
stage-0 ultrafilter name `U₀`. -/
theorem exists_lifted_ultra_name (T : ReadTableTower M X) (U₀ : ZFSet.{u})
    (hU₀n : Name (T.order 0) U₀)
    (hU₀_ultra : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Narrow.IsUltra (M.extend (T.order 0) hG₀).carrier (val G₀ U₀)) (m : ℕ) :
    ∃ U_m : ZFSet.{u}, Name (T.order m) U_m ∧
      ∀ G, ∀ hG : IsGeneric (T.order m) G,
        let hπ : HasProjection (T.order 0) (T.order m) (T.forget 0 m) :=
          by simpa [Nat.zero_add] using T.proj 0 m
        let G₀ := projImage (T.order 0) (T.forget 0 m) G
        let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
        val G U_m = familyLift (M.extend (T.order m) hG).carrier (val G (T.z_name m))
          (pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) m) m := by
  obtain ⟨R_base, hRb_m, hRb_n, hRb_val⟩ := exists_pairRel_name (T.order 0) T.X_mem hU₀n m
  have hπ : HasProjection (T.order 0) (T.order m) (T.forget 0 m) :=
    by simpa [Nat.zero_add] using T.proj 0 m
  let R_pull := pullName (T.order m) (T.order 0) (T.forget 0 m) R_base
  have hRp_n : Name (T.order m) R_pull :=
    ⟨pullName_mem hπ hRb_m, isName_pullName _ _ _ hRb_n.isName⟩
  obtain ⟨U_m, _, hUm_n, hUm_val⟩ :=
    exists_familyLift_name (T.order m) (T.z_isName m) hRp_n
  refine ⟨U_m, hUm_n, fun G hG ↦ ?_⟩
  let G₀ := projImage (T.order 0) (T.forget 0 m) G
  let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
  have hW₀W : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order m) hG).carrier :=
    projImage_ext_sub hπ hG
  have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
  have hX₀ : X ∈ (M.extend (T.order 0) hG₀).carrier := hMG₀ T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
  have hU₀m : val G₀ U₀ ∈ (M.extend (T.order 0) hG₀).carrier := hU₀n.value hG₀
  have hU₀f : IsFamily (M.extend (T.order 0) hG₀).carrier (val G₀ U₀) :=
    IsFamily.const (hU₀_ultra G₀ hG₀)
  have hRval : val G R_pull = val G₀ R_base := val_pullName hG hRb_n.isName
  have hU_eq := hUm_val G hG
  rw [hRval] at hU_eq
  exact familyLift_eq_of_pairRel hW₀W hX₀ hXsub₀ hU₀m hU₀f
    (.inl (hU₀_ultra G₀ hG₀).top) (T.z_mem_tuples m G hG) (hRb_val G₀ hG₀) hU_eq

/-- Helper: transport `powersetIn` membership across equal transitive models. -/
theorem cast_powersetIn_fls {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {A B : ZFSet.{u}} (hA : A ∈ powersetIn V₁ B) :
    A ∈ powersetIn V₂ B := by
  subst h; exact hA

set_option linter.longDeclaration false in
/-- Build the coherent sequence of ultrafilter family names `U : ℕ → ZFSet` over
a `ReadTableTower M X` from a single stage-0 ultrafilter name `U₀`, and apply
`ReadTableTower.fan_step_of_ultra`. -/
@[nolint defsWithUnderscore]
noncomputable def readTableTower_fan_step_of_base_ultra
    (T : ReadTableTower M X) (U₀ : ZFSet.{u})
    (hU₀n : Name (T.order 0) U₀)
    (hU₀_ultra : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Narrow.IsUltra (M.extend (T.order 0) hG₀).carrier (val G₀ U₀))
    (hBase₀ : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      CaptureFrame.Base (M.extend (T.order 0) hG₀).carrier X S)
    (hMeas₀ : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Measurable S (tests (M.extend (T.order 0) hG₀).carrier X S) (val G₀ U₀))
    (hsec₀ : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Sections (M.extend (T.order 0) hG₀).carrier X) :
    { T' : ReadTableTower M X //
      ∃ U : ℕ → ZFSet.{u}, ∃ hUn : ∀ n, Name (T.order n) (U n),
      ∃ hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
        IsFamily (M.extend (T.order n) hG).carrier (val G (U n)),
      U 0 = U₀ ∧
      T'.order 0 = roPoset (fanProdPoset (T.order 0) (U 0) (hUn 0) (hfam 0)) } := by
  classical
  let mkName (m : ℕ) := Classical.choose (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)
  have mkName_name (m : ℕ) : Name (T.order m) (mkName m) :=
    (Classical.choose_spec (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)).1
  have mkName_val (m : ℕ) (G : Set ZFSet.{u}) (hG : IsGeneric (T.order m) G) :
      val G (mkName m) =
        familyLift (M.extend (T.order m) hG).carrier (val G (T.z_name m))
          (pairOfUltraFam
            (M.extend (T.order 0)
              (projImage_generic (by simpa [Nat.zero_add] using T.proj 0 m) hG)).carrier
            X (val (projImage (T.order 0) (T.forget 0 m) G) U₀) m) m :=
    (Classical.choose_spec (exists_lifted_ultra_name T U₀ hU₀n hU₀_ultra m)).2 G hG
  let U : ℕ → ZFSet.{u} := fun | 0 => U₀ | m + 1 => mkName (m + 1)
  have hUn : ∀ n, Name (T.order n) (U n) := fun | 0 => hU₀n | m + 1 => mkName_name (m + 1)
  have hU_pos : ∀ n, 0 < n → ∀ G, ∀ hG : IsGeneric (T.order n) G,
      val G (U n) =
        familyLift (M.extend (T.order n) hG).carrier (val G (T.z_name n))
          (pairOfUltraFam
            (M.extend (T.order 0)
              (projImage_generic (g := T.forget 0 n) (by simpa [Nat.zero_add] using T.proj 0 n)
                hG)).carrier
            X (val (projImage (T.order 0) (T.forget 0 n) G) U₀) n) n := by
    intro n hn G hG
    cases n with
    | zero => omega
    | succ m => exact mkName_val (m + 1) G hG
  have hnonpos_0n : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      let hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
        by simpa [Nat.zero_add] using T.proj 0 n
      let G₀ := projImage (T.order 0) (T.forget 0 n) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      ∀ C D, C ∈ (M.extend (T.order 0) hG₀).carrier →
        HasEval (M.extend (T.order 0) hG₀).carrier X (zfNat n) C D →
        ¬ Positive (M.extend (T.order 0) hG₀).carrier X (zfNat n) D →
        ¬ evalCodeOn (M.extend (T.order n) hG).carrier n C (val G (T.z_name n)) := by
    intro n G hG hπ G₀ hG₀ C D hCm hCD hnp
    have hG_0n : IsGeneric (T.order (0 + n)) G := by simpa [Nat.zero_add] using hG
    have h := T.code_nonpos_false 0 n G₀ hG₀ C D hCm hCD hnp G hG_0n rfl
    have hdrop : dropFirst 0 n (val G (T.z_name (0 + n))) = val G (T.z_name n) := by
      have hz := T.z_mem_tuples (0 + n) G hG_0n
      have hz' : val G (T.z_name (0 + n)) ∈ tuples (M.extend (T.order (0 + n)) hG_0n).carrier
          (cantorRealsIn (M.extend (T.order (0 + n)) hG_0n).carrier) (zfNat n) :=
        by simpa [Nat.zero_add] using hz
      exact (dropFirst_zero_eq_fls cantorRealsIn_mem hz').trans (by simp)
    rw [hdrop] at h
    have hce : (M.extend (T.order (0 + n)) hG_0n).carrier = (M.extend (T.order n) hG).carrier := by
      have aux : ∀ {a b : ℕ} (hab : a = b) (hg1 : IsGeneric (T.order a) G)
          (hg2 : IsGeneric (T.order b) G),
          (M.extend (T.order a) hg1).carrier = (M.extend (T.order b) hg2).carrier := by
        intro a b hab _ _; subst hab; rfl
      exact aux (Nat.zero_add n) hG_0n hG
    exact fun hev ↦ h ((evalCodeOn_cast_fls hce).mpr hev)
  have hcov_0n : ∀ n, 0 < n → ∀ G, ∀ hG : IsGeneric (T.order n) G,
      let hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
        by simpa [Nat.zero_add] using T.proj 0 n
      let G₀ := projImage (T.order 0) (T.forget 0 n) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      ∀ A ∈ powersetIn (M.extend (T.order n) hG).carrier ZFSet.omega.{u},
        ∃ R ∈ funsIn (M.extend (T.order 0) hG₀).carrier ZFSet.omega.{u}
            (borel (M.extend (T.order 0) hG₀).carrier X (zfNat n)),
          ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
            ∃ C ∈ (M.extend (T.order 0) hG₀).carrier,
            ∃ B ∈ (M.extend (T.order 0) hG₀).carrier,
              HasEval (M.extend (T.order 0) hG₀).carrier
                (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n) C B ∧
              B ∩ tuples (M.extend (T.order 0) hG₀).carrier X (zfNat n) = apply R m ∧
              evalCodeOn (M.extend (T.order n) hG).carrier n C (val G (T.z_name n)) := by
    intro n hn G hG hπ G₀ hG₀
    obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab n hn G₀ hG₀
    have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
    have hX₀ : X ∈ (M.extend (T.order 0) hG₀).carrier := hMG₀ T.X_mem
    have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
      T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
    let _ : TransitiveModel (M.extend (T.order 0) hG₀).carrier :=
      (M.extend (T.order 0) hG₀).model
    exact cov_of_read_table_of_nonpos (W₀ := (M.extend (T.order 0) hG₀).carrier)
      (T.ccc n) hMG₀ hX₀ hXsub₀ hn hG (projImage_ext_sub hπ hG) hfM hfF hfEv (hfRead G hG rfl)
      (T.z_mem_tuples n G hG) (hnonpos_0n n G hG)
  have hfam : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G,
      IsFamily (M.extend (T.order n) hG).carrier (val G (U n)) := by
    intro n G hG
    cases n with
    | zero => exact IsFamily.const (hU₀_ultra G hG)
    | succ m =>
      have hπ : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      rw [mkName_val (m + 1) G hG]
      exact familyLift_isFamily (projImage_ext_sub hπ hG) (hBase₀ G₀ hG₀) hXsub₀
        (hsec₀ G₀ hG₀) (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun t _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        (Nat.succ_pos m) (T.z_mem_tuples (m + 1) G hG)
        (hnonpos_0n (m + 1) G hG) (hcov_0n (m + 1) (Nat.succ_pos m) G hG)
  have hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (T.order (n + k)) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (M.extend (T.order n)
          ((strongCompleteEmbed T.toStrongThetaTower n k).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((strongCompleteEmbed T.toStrongThetaTower n k).preimage G) (U n)) t ↔
        A ∈ fanAt (val G (U (n + k))) t := by
    intro n k G hG t ht A hA
    have hpre_eq := strongCompleteEmbed_preimage_eq_projImage T.toStrongThetaTower n k hG
    let G_n := projImage (T.order n) (T.forget n k) G
    have hGn : IsGeneric (T.order n) G_n := projImage_generic (T.proj n k) hG
    have hA_n : A ∈ powersetIn (M.extend (T.order n) hGn).carrier ZFSet.omega.{u} :=
      cast_powersetIn_fls (cast_ext_eq_fls hpre_eq _ hGn) hA
    rw [congrArg (fun H ↦ val H (U n)) hpre_eq]
    by_cases hk0 : k = 0
    · subst hk0
      have hG_eq : G_n = G := by
        ext x; constructor
        · rintro ⟨hxP, q, hqG, hqle⟩
          rw [T.forget_add_zero n q (hG.subset hqG)] at hqle
          exact hG.upward hqG hxP hqle
        · intro hx
          exact ⟨hG.subset hx, x, hx, by
            rw [T.forget_add_zero n x (hG.subset hx)]; exact (T.order n).le_refl x (hG.subset hx)⟩
      exact Iff.of_eq (congrArg (fun H ↦ A ∈ fanAt (val H (U n)) t) hG_eq)
    have hk_pos : 0 < k := Nat.pos_of_ne_zero hk0
    have hnk_pos : 0 < n + k := by omega
    cases n with
    | zero =>
      have hπ : HasProjection (T.order 0) (T.order (0 + k)) (T.forget 0 (0 + k)) :=
        by simpa [Nat.zero_add] using T.proj 0 (0 + k)
      let G₀ := projImage (T.order 0) (T.forget 0 (0 + k)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hG₀_eq : G_n = G₀ := by simp [G_n, G₀]
      rw [hU_pos (0 + k) hnk_pos G hG,
        show val G_n (U 0) = val G₀ U₀ from congrArg (fun H ↦ val H U₀) hG₀_eq,
        fanAt_const (hU₀_ultra G₀ hG₀)]
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hA₀ : A ∈ powersetIn (M.extend (T.order 0) hG₀).carrier ZFSet.omega.{u} :=
        cast_powersetIn_fls (cast_ext_eq_fls hG₀_eq hGn hG₀) hA_n
      have h_ext := familyLift_extends (projImage_ext_sub hπ hG) (hBase₀ G₀ hG₀) hXsub₀
        (hsec₀ G₀ hG₀) (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        hnk_pos (T.z_mem_tuples (0 + k) G hG)
        (hnonpos_0n (0 + k) G hG) (hcov_0n (0 + k) hnk_pos G hG) ht hA₀
      rw [fanAt_const (hU₀_ultra G₀ hG₀)] at h_ext
      exact h_ext.symm
    | succ m =>
      have hπ_n : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      have hπ_nk : HasProjection (T.order 0) (T.order (m + 1 + k)) (T.forget 0 (m + 1 + k)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1 + k)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1 + k)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ_nk hG
      have hG₀_eq : projImage (T.order 0) (T.forget 0 (m + 1)) G_n = G₀ :=
        (proj_forget_comp_fls T (m + 1) k hG).symm
      have hval_n := mkName_val (m + 1) G_n hGn
      have hval_nk := hU_pos (m + 1 + k) hnk_pos G hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hX₀ : X ∈ (M.extend (T.order 0) hG₀).carrier := hMG₀ T.X_mem
      have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (M.extend (T.order 0) h₁).carrier X (val H₁ U₀) (m + 1) =
          pairOfUltraFam (M.extend (T.order 0) h₂).carrier X (val H₂ U₀) (m + 1) := by
        intro H₁ H₂ he _ _; subst he; rfl
      have hval_n' : val G_n (U (m + 1)) =
          familyLift (M.extend (T.order (m + 1)) hGn).carrier (val G_n (T.z_name (m + 1)))
            (pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) (m + 1))
            (m + 1) := by
        change val G_n (mkName (m + 1)) = _
        rw [hval_n, hpair_eq hG₀_eq (projImage_generic hπ_n hGn) hG₀]
      have hF₁ := hval_n' ▸ hfam (m + 1) G_n hGn
      have hF₂ := hval_nk ▸ hfam (m + 1 + k) G hG
      rw [hval_n', hval_nk]
      have hsub_0n : (M.extend (T.order 0) hG₀).carrier ⊆
          (M.extend (T.order (m + 1)) hGn).carrier :=
        cast_ext_eq_fls hG₀_eq (projImage_generic hπ_n hGn) hG₀ ▸ projImage_ext_sub hπ_n hGn
      exact familyLift_ext_iff hsub_0n (projImage_ext_sub (T.proj (m + 1) k) hG)
        hX₀ hXsub₀ (hU₀n.value hG₀) (Nat.succ_pos m)
        (T.z_mem_tuples (m + 1) G_n hGn) (T.z_mem_tuples (m + 1 + k) G hG)
        (T.z_dropLast (m + 1) k G hG) hF₁ hF₂ ht hA_n
  have hLim : ∀ n, ∀ G, ∀ hG : IsGeneric (T.order n) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn n).value hG) (hfam n G hG)) X (zfNat k) := by
    intro n G hG k
    cases n with
    | zero =>
      exact CaptureRank.limits (hBase₀ G hG) (hsec₀ G hG) (zfNat_mem_omega k) fun t _ ↦ by
        change Measurable S (tests _ X S) (fanAt (val G U₀) t)
        rw [fanAt_const (hU₀_ultra G hG)]; exact hMeas₀ G hG
    | succ m =>
      have hπ : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G₀ := projImage (T.order 0) (T.forget 0 (m + 1)) G
      let hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab (m + 1) (Nat.succ_pos m) G₀ hG₀
      let _ : TransitiveModel (M.extend (T.order 0) hG₀).carrier :=
        (M.extend (T.order 0) hG₀).model
      have hfl := familyLift_limits (W₀ := (M.extend (T.order 0) hG₀).carrier)
        (T.ccc (m + 1)) hMG₀ (hBase₀ G₀ hG₀) hXsub₀ (hsec₀ G₀ hG₀)
        (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        (Nat.succ_pos m) hG (projImage_ext_sub hπ hG) hfM hfF hfEv (hfRead G hG rfl)
        (T.z_mem_tuples (m + 1) G hG) (hnonpos_0n (m + 1) G hG)
        (hcov_0n (m + 1) (Nat.succ_pos m) G hG) k
      have hsys_cast : ∀ {U₁ U₂ : ZFSet.{u}} (he : U₁ = U₂)
          (h₁ : U₁ ∈ (M.extend (T.order (m + 1)) hG).carrier)
          (h₂ : U₂ ∈ (M.extend (T.order (m + 1)) hG).carrier)
          (hf₁ : IsFamily (M.extend (T.order (m + 1)) hG).carrier U₁)
          (hf₂ : IsFamily (M.extend (T.order (m + 1)) hG).carrier U₂),
          familySystem h₁ hf₁ = familySystem h₂ hf₂ := by
        intro _ _ he _ _ _ _; subst he; rfl
      rw [hsys_cast (mkName_val (m + 1) G hG) _ _ _ _]
      exact hfl
  have htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (T.order n) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (T.order (n + k)) G₁,
        projImage (T.order n) (T.forget n k) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (T.z_name (n + k)))
        LargeTransfer (M.extend (T.order n) hG₀).carrier
          (M.extend (T.order (n + k)) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          X y k := by
    intro n k hk G₀ hG₀ G₁ hG₁ hproj
    have hW₀W₁ : (M.extend (T.order n) hG₀).carrier ⊆ (M.extend (T.order (n + k)) hG₁).carrier :=
      cast_ext_eq_fls hproj (projImage_generic (T.proj n k) hG₁) hG₀ ▸
        projImage_ext_sub (T.proj n k) hG₁
    have hy_c := dropFirst_mem_tuples cantorRealsIn_mem (T.z_mem_tuples (n + k) G₁ hG₁)
    have hnk_pos : 0 < n + k := by omega
    cases n with
    | zero =>
      have hMG₀ := subset_genericExtension (T.order 0) hG₀.one_mem
      have hXsub₀ : X ⊆ cantorRealsIn (M.extend (T.order 0) hG₀).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMG₀)
      have hG₀_eq : projImage (T.order 0) (T.forget 0 (0 + k)) G₁ = G₀ := by
        simpa [Nat.zero_add] using hproj
      refine largeTransfer_zero hW₀W₁ (hBase₀ G₀ hG₀) hXsub₀ (hsec₀ G₀ hG₀)
        (hU₀n.value hG₀) (IsFamily.const (hU₀_ultra G₀ hG₀))
        (fun s _ ↦ by rw [fanAt_const (hU₀_ultra G₀ hG₀)]; exact hMeas₀ G₀ hG₀)
        hk (fun v _ ↦ rfl) (fun v hv ↦ ?_) hy_c
        (T.code_nonpos_false 0 k G₀ hG₀ · · · · · G₁ hG₁ hproj)
      have hval := hU_pos (0 + k) hnk_pos G₁ hG₁
      have hzm := TransitiveModel.trans
        (tuples_mem _ cantorRealsIn_mem _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k))))
        (T.z_mem_tuples (0 + k) G₁ hG₁)
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (M.extend (T.order 0) h₁).carrier X (val H₁ U₀) (0 + k) =
          pairOfUltraFam (M.extend (T.order 0) h₂).carrier X (val H₂ U₀) (0 + k) := by
        intro H₁ H₂ he _ _; subst he; rfl
      have hval' : val G₁ (U (0 + k)) =
          familyLift (M.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k)))
            (pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) (0 + k)) (0 + k) :=
        hval.trans (congrArg
          (fun p ↦ familyLift (M.extend (T.order (0 + k)) hG₁).carrier
            (val G₁ (T.z_name (0 + k))) p (0 + k))
          (hpair_eq hG₀_eq _ hG₀))
      have hpm : pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) (0 + k) ∈
          (M.extend (T.order (0 + k)) hG₁).carrier :=
        hW₀W₁ (pairOfUltraFam_mem (V := (M.extend (T.order 0) hG₀).carrier)
          (hBase₀ G₀ hG₀).mem_X (hU₀n.value hG₀) (0 + k))
      have hz_k : val G₁ (T.z_name (0 + k)) ∈
          tuples (M.extend (T.order (0 + k)) hG₁).carrier
            (cantorRealsIn (M.extend (T.order (0 + k)) hG₁).carrier) (zfNat k) := by
        simpa [Nat.zero_add] using T.z_mem_tuples (0 + k) G₁ hG₁
      have hz_eq : dropFirst 0 k (val G₁ (T.z_name (0 + k))) = val G₁ (T.z_name (0 + k)) :=
        dropFirst_zero_eq_fls (W := (M.extend (T.order (0 + k)) hG₁).carrier)
          cantorRealsIn_mem hz_k
      have hstep1 : fanAt (val G₁ (U (0 + k))) v =
          fanAt (familyLift (M.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k)))
            (pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) (0 + k)) (0 + k))
            v :=
        congrArg (fun u ↦ fanAt u v) hval'
      have hstep2 := fanAt_familyLift (W := (M.extend (T.order (0 + k)) hG₁).carrier)
        (x := val G₁ (T.z_name (0 + k)))
        (pairsFam := pairOfUltraFam (M.extend (T.order 0) hG₀).carrier X (val G₀ U₀) (0 + k))
        hzm hpm (0 + k) hv
      have hstep3 := congrArg (fun p ↦ liftUltraOfPairs
          (M.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k))) p (0 + k))
        (apply_pairOfUltraFam (V := (M.extend (T.order 0) hG₀).carrier)
          (hBase₀ G₀ hG₀).mem_X (hU₀n.value hG₀) (0 + k) hv)
      have hstep := hstep1.trans (hstep2.trans hstep3)
      have hcast_lp : ∀ (a b : ℕ), a = b →
          liftUltraOfPairs (M.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k)))
            (pairOfUltraC (M.extend (T.order 0) hG₀).carrier X (fanAt (val G₀ U₀) v) a) a =
          liftUltraOfPairs (M.extend (T.order (0 + k)) hG₁).carrier (val G₁ (T.z_name (0 + k)))
            (pairOfUltraC (M.extend (T.order 0) hG₀).carrier X (fanAt (val G₀ U₀) v) b) b := by
        intro a b hab; subst hab; rfl
      have hres := hstep.trans (hcast_lp (0 + k) k (Nat.zero_add k))
      have hres2 : liftUltraOfPairs (M.extend (T.order (0 + k)) hG₁).carrier
            (val G₁ (T.z_name (0 + k)))
            (pairOfUltraC (M.extend (T.order 0) hG₀).carrier X (fanAt (val G₀ U₀) v) k) k =
          liftUltraOfPairs (M.extend (T.order (0 + k)) hG₁).carrier
            (dropFirst 0 k (val G₁ (T.z_name (0 + k))))
            (pairOfUltraC (M.extend (T.order 0) hG₀).carrier X (fanAt (val G₀ U₀) v) k) k := by
        rw [hz_eq]
      exact hres.trans hres2
    | succ m =>
      have hπ_n : HasProjection (T.order 0) (T.order (m + 1)) (T.forget 0 (m + 1)) :=
        by simpa [Nat.zero_add] using T.proj 0 (m + 1)
      let G_b := projImage (T.order 0) (T.forget 0 (m + 1)) G₀
      have hGb : IsGeneric (T.order 0) G_b := projImage_generic hπ_n hG₀
      have hMGb := subset_genericExtension (T.order 0) hGb.one_mem
      have hXsub_b : X ⊆ cantorRealsIn (M.extend (T.order 0) hGb).carrier :=
        T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMGb)
      obtain ⟨f_read, hfM, hfF, hfEv, hfRead⟩ := T.read_tab (m + 1) (Nat.succ_pos m) G_b hGb
      have hGb_eq : projImage (T.order 0) (T.forget 0 (m + 1 + k)) G₁ = G_b := by
        rw [proj_forget_comp_fls T (m + 1) k hG₁, hproj]
      have hval_n := mkName_val (m + 1) G₀ hG₀
      have hval_nk := hU_pos (m + 1 + k) hnk_pos G₁ hG₁
      have hpair_eq : ∀ {H₁ H₂ : Set ZFSet.{u}} (he : H₁ = H₂)
          (h₁ : IsGeneric (T.order 0) H₁) (h₂ : IsGeneric (T.order 0) H₂),
          pairOfUltraFam (M.extend (T.order 0) h₁).carrier X (val H₁ U₀) (m + 1 + k) =
          pairOfUltraFam (M.extend (T.order 0) h₂).carrier X (val H₂ U₀) (m + 1 + k) := by
        intro H₁ H₂ he _ _; subst he; rfl
      let _ : TransitiveModel (M.extend (T.order 0) hGb).carrier :=
        (M.extend (T.order 0) hGb).model
      refine largeTransfer_pos (W_base := (M.extend (T.order 0) hGb).carrier)
        (T.ccc (m + 1)) hMGb hG₀ (projImage_ext_sub hπ_n hG₀) rfl hW₀W₁
        (hBase₀ G_b hGb) hXsub_b (hsec₀ G_b hGb) (hU₀n.value hGb)
        (IsFamily.const (hU₀_ultra G_b hGb))
        (fun s _ ↦ by rw [fanAt_const (hU₀_ultra G_b hGb)]; exact hMeas₀ G_b hGb)
        (Nat.succ_pos m) hk hfM hfF hfEv (hfRead G₀ hG₀ rfl)
        (T.z_mem_tuples (m + 1) G₀ hG₀) (T.z_mem_tuples (m + 1 + k) G₁ hG₁)
        (by rw [← hproj, ← T.z_dropLast (m + 1) k G₁ hG₁]
            exact concat_dropLast_dropFirst_fls (T.z_mem_tuples (m + 1 + k) G₁ hG₁))
        (hnonpos_0n (m + 1) G₀ hG₀) (hcov_0n (m + 1) (Nat.succ_pos m) G₀ hG₀)
        (fun v _ ↦ by change fanAt (val G₀ (mkName (m + 1))) v = _; rw [hval_n])
        (fun v hv ↦ by
          have hzm := TransitiveModel.trans
            (tuples_mem _ cantorRealsIn_mem _
              (TransitiveModel.trans omega_mem (zfNat_mem_omega (m + 1 + k))))
            (T.z_mem_tuples (m + 1 + k) G₁ hG₁)
          have hpm := hW₀W₁ ((projImage_ext_sub hπ_n hG₀)
            (pairOfUltraFam_mem (hBase₀ G_b hGb).mem_X (hU₀n.value hGb) (m + 1 + k)))
          change fanAt (val G₁ (U (m + 1 + k))) v = _
          rw [hval_nk, hpair_eq hGb_eq _ hGb, fanAt_familyLift hzm hpm (m + 1 + k) hv,
            apply_pairOfUltraFam (hBase₀ G_b hGb).mem_X (hU₀n.value hGb) (m + 1 + k) hv])
        hy_c (T.code_nonpos_false (m + 1) k G₀ hG₀ · · · · · G₁ hG₁ hproj)
  exact ⟨T.fan_step_of_ultra U hUn hfam hext hLim T.z_mem_tuples
      (fun n k G₀ hG₀ G₁ hG₁ hproj C D hCm hCD hnp ↦
        T.code_nonpos_false n k G₀ hG₀ C D hCm hCD hnp G₁ hG₁ hproj) htr,
    U, hUn, hfam, rfl, rfl⟩

end TopologyByExample.Forcing.CaptureWideModels
