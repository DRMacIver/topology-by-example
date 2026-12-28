/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Tree

/-!
# The Miller real

The union of the stems of all trees in a generic filter is a function on the natural numbers, the
Miller real. It is not dominated by any function of the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Miller real as the union of generic stems -/

section

/-- The name consists of the ground-model pairs in each condition's stem
attached to that condition. -/
def millerRealName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  let F := finSeqs ZFSet.omega
  ZFSet.pairSep (fun σ T ↦ ∃ s ∈ T, IsMillerStem T s ∧ ∃ x ∈ s, σ = check F x)
    (dom (check F (ZFSet.sUnion F))) (millerP M)

theorem millerRealName_mem (M : Set ZFSet.{u}) [TransitiveModel M] : millerRealName M ∈ M := by
  have hF : finSeqs ZFSet.omega ∈ M := finSeqs_mem_of_mem omega_mem
  refine pairSep_mem ?_ (dom_mem (check_mem hF (sUnion_mem hF))) millerP_mem
  exact (DefinablePred.bex trans 1 ((DefinablePred.millerStem 2 0).and
    (DefinablePred.bex trans 0 ((definable2_check hF).reindex (fun | 0 => 0 | _ => 2)))))

theorem isName_millerRealName (M : Set ZFSet.{u}) [TransitiveModel M] :
    IsName (millerPoset M).P (millerRealName M) := by
  rw [isName_iff]
  intro p hp
  obtain ⟨σ, -, T, hT, rfl, s, -, -, x, -, rfl⟩ := ZFSet.mem_pairSep.mp hp
  exact ⟨_, T, rfl, hT, isName_check (millerPoset M).one_mem_P x⟩

variable {G : Set ZFSet.{u}} {x s T : ZFSet.{u}}

theorem mem_val_millerRealName (hG : IsGeneric (millerPoset M) G) :
    x ∈ val G (millerRealName M) ↔ ∃ T ∈ G, ∃ s, IsMillerStem T s ∧ x ∈ s := by
  have ho : finSeqs ZFSet.omega ∈ G := hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨σ, T, hp, hT, rfl⟩
    obtain ⟨τ, -, U, -, he, s, -, hs, y, hy, rfl⟩ := ZFSet.mem_pairSep.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check ho]
    exact ⟨T, hT, s, hs, hy⟩
  · rintro ⟨T, hT, s, hs, hx⟩
    have hP : T ∈ millerP M := hG.subset hT
    have hf := (mem_millerP.mp hP).2.1 hs.1
    refine ⟨check (finSeqs ZFSet.omega) x, T, ZFSet.mem_pairSep.mpr
      ⟨_, ?_, _, hP, rfl, s, hs.1, hs, x, hx, rfl⟩, hT, ?_⟩
    · exact mem_dom.mpr ⟨_, mem_check.mpr ⟨x, ZFSet.mem_sUnion.mpr ⟨s, hf, hx⟩, rfl⟩⟩
    · rw [val_check ho]

/-- Each generic condition's stem is an initial segment of the real. -/
theorem IsMillerStem.subset_real (hs : IsMillerStem T s) (hG : IsGeneric (millerPoset M) G)
    (hT : T ∈ G) : s ⊆ val G (millerRealName M) :=
  fun _ hx ↦ (mem_val_millerRealName hG).mpr ⟨T, hT, s, hs, hx⟩

end

/-! ### The Miller real is unbounded over the ground model -/

section

variable {G : Set ZFSet.{u}}

/-- A stem in the generic filter extends through any given position. -/
theorem miller_exists_stem_dom (hG : IsGeneric (millerPoset M) G)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ∃ T ∈ G, ∃ s ∈ T, IsMillerStem T s ∧ n ∈ dom s := by
  have hd : Definable1 M (fun T ↦ ∃ s ∈ T, IsMillerStem T s ∧ n ∈ dom s) :=
    DefinablePred.bex trans 0 ((DefinablePred.millerStem 1 0).and
      ((PureDelta0.mem_dom 0 1).toDefinablePred.spec (trans omega_mem hn)))
  suffices h : ∀ T ∈ (millerPoset M).P, (millerPoset M).Le T (millerPoset M).one →
      ∃ R ∈ (millerPoset M).P, (millerPoset M).Le R T ∧
        ∃ s ∈ R, IsMillerStem R s ∧ n ∈ dom s by
    obtain ⟨T, ht, hs, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd h
    exact ⟨T, ht, hs⟩
  intro T ht _
  have hT := mem_millerP.mp ht
  obtain ⟨s, hs, -, hsp, hl⟩ := hT.long_split hT.2.2.1 (ZFSet.omega_succ hn)
  have hst := hsp.stem_subtree hs
  exact ⟨_, mem_millerP.mpr (hT.subtree hs), millerSubtree_le hT hs, s, hst.1, hst,
    hl (ZFSet.mem_insert _ _)⟩

theorem isFunc_millerReal (hG : IsGeneric (millerPoset M) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (val G (millerRealName M)) := by
  refine ⟨fun p hp ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨T, ht, s, hs, hps⟩ := (mem_val_millerRealName hG).mp hp
    obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp ((mem_millerP.mp (hG.subset ht)).2.1 hs.1)
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hps)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hm hi, hj⟩
  obtain ⟨T, ht, s, hs, hst, hd⟩ := miller_exists_stem_dom hG hn
  obtain ⟨k, hk⟩ := mem_dom.mp hd
  refine ⟨k, hst.subset_real hG ht hk, fun j hj ↦ ?_⟩
  obtain ⟨S, hS, t, hts, hjt⟩ := (mem_val_millerRealName hG).mp hj
  obtain ⟨R, hr, hrt, hrs⟩ := hG.directed ht hS
  obtain ⟨hR, hT, hrt⟩ := millerPoset_le_iff.mp hrt
  obtain ⟨-, hS, hrs⟩ := millerPoset_le_iff.mp hrs
  obtain ⟨v, hv⟩ := hR.exists_stem
  exact (finSeqs_isFunction (hR.2.1 hv.1)).2 n j k
    (hv.subset_of_tree_subset hS.2.1 hrs hts hjt)
    (hv.subset_of_tree_subset hT.2.1 hrt hst hk)

/-- The Miller real belongs to the Baire space of the extension. -/
theorem millerReal_mem_omegaFunsIn (M : CTM.{u}) (hG : IsGeneric (millerPoset M.carrier) G) :
    val G (millerRealName M.carrier) ∈ omegaFunsIn (M.extend _ hG).carrier :=
  mem_omegaFunsIn.mpr ⟨⟨_, millerRealName_mem _, isName_millerRealName _, rfl⟩,
    isFunc_millerReal hG⟩

/-- The Miller real exceeds each ground-model function arbitrarily late. -/
theorem millerReal_frequently_gt (hG : IsGeneric (millerPoset M) G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega) :
    ∃ n ∈ ZFSet.omega, N ⊆ n ∧ apply f n ∈ apply (val G (millerRealName M)) n := by
  obtain ⟨hfM, hf⟩ := mem_omegaFunsIn.mp hf
  have hw : ZFSet.omega ∈ M := omega_mem
  let Q (T : ZFSet.{u}) := ∃ s ∈ T, IsMillerStem T s ∧
    ∃ n ∈ ZFSet.omega, N ⊆ n ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ f ∧
      ∃ k ∈ ZFSet.omega, i ∈ k ∧ ZFSet.pair n k ∈ s
  have hd : Definable1 M Q := by
    open DefinablePred in
      exact bex trans 0 ((millerStem 1 0).and (bex_const trans hw
        (((PureDelta0.subset 0 1).toDefinablePred.spec (trans hw hN)).and (bex_const trans hw
          (((PureDelta0.pair_mem 2 1 0).toDefinablePred.spec hfM).and (bex_const trans hw
            (((PureDelta0.mem 1 0).and (PureDelta0.pair_mem 2 0 3)).toDefinablePred)))))))
  have hdense : ∀ T ∈ (millerPoset M).P, (millerPoset M).Le T (millerPoset M).one →
      ∃ R ∈ (millerPoset M).P, (millerPoset M).Le R T ∧ Q R := by
    intro T ht _
    have hT := mem_millerP.mp ht
    obtain ⟨s, hs, -, hsp, hl⟩ := hT.long_split hT.2.2.1 hN
    have hn := finSeqs_dom_mem_omega (hT.2.1 hs)
    obtain ⟨i, hi, -⟩ := hf.2 _ hn
    have hiw := (ZFSet.pair_mem_prod.mp (hf.1 hi)).2
    obtain ⟨k, hk, hik, hm⟩ := hsp _ hiw
    obtain ⟨t, ht, hst, htsp⟩ := hT.exists_split hm
    have hstem := htsp.stem_subtree ht
    exact ⟨_, mem_millerP.mpr (hT.subtree ht), millerSubtree_le hT ht, t, hstem.1, hstem,
      dom s, hn, hl, i, hiw, hi, k, hk, hik, hst (mem_snoc.mpr (.inl rfl))⟩
  obtain ⟨T, ht, ⟨s, -, hs, n, hn, hl, i, -, hi, k, -, hik, hk⟩, -⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hd hdense
  refine ⟨n, hn, hl, ?_⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hf) hi,
    apply_eq_of_mem (isFunction_of_isFunc (isFunc_millerReal hG)) (hs.subset_real hG ht hk)]
  exact hik

theorem millerReal_unbounded_ground (hG : IsGeneric (millerPoset M) G)
    {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) :
    ¬ EventuallyLe (val G (millerRealName M)) f := by
  rintro ⟨N, hN, h⟩
  obtain ⟨n, hn, hl, hlt⟩ := millerReal_frequently_gt hG hf hN
  exact ZFSet.mem_irrefl _ (h n hn hl hlt)

theorem millerReal_not_mem_ground (hG : IsGeneric (millerPoset M) G) :
    val G (millerRealName M) ∉ M := by
  intro h
  exact millerReal_unbounded_ground hG (mem_omegaFunsIn.mpr ⟨h, isFunc_millerReal hG⟩)
    ⟨_, ZFSet.omega_zero, fun _ _ _ _ hx ↦ hx⟩

/-- Every member of a Miller generic contains each finite prefix of the generic real. -/
theorem miller_prefix_mem {N : Set ZFSet.{u}} [TransitiveModel N] {H : Set ZFSet.{u}}
    (hH : IsGeneric (millerPoset N) H) {T u : ZFSet.{u}} (ht : T ∈ H)
    (hu : u ∈ finSeqs ZFSet.omega) (hsub : u ⊆ val H (millerRealName N)) : u ∈ T := by
  obtain ⟨R, hr, r, hrr, hstem, hd⟩ := miller_exists_stem_dom hH (finSeqs_dom_mem_omega hu)
  have hR := mem_millerP.mp (hH.subset hr)
  have hdr := (isOrdinal_omega.mem (finSeqs_dom_mem_omega (hR.2.1 hrr))).isTransitive _ hd
  have hur : u ⊆ r := by
    intro z hz
    obtain ⟨k, i, rfl⟩ := (finSeqs_isFunction hu).1 _ hz
    obtain ⟨j, hj⟩ := mem_dom.mp (hdr (mem_dom.mpr ⟨_, hz⟩))
    have he := (isFunction_of_isFunc (isFunc_millerReal hH)).2 k i j
      (hsub hz) (hstem.subset_real hH hr hj)
    rwa [he]
  obtain ⟨W, -, hwt, hwr⟩ := hH.directed ht hr
  obtain ⟨hW, hT, hs⟩ := millerPoset_le_iff.mp hwt
  obtain ⟨w, hw⟩ := hW.exists_stem
  have hrw := hw.subset_of_tree_subset hR.2.1 (millerPoset_le_iff.mp hwr).2.2 hstem
  exact hT.prefix_mem (hs hw.1) hu (fun _ hx ↦ hrw (hur hx))

end

end TopologyByExample.Forcing
