/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomTreeIteration.Copy
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.MartinAxiom
import TopologyByExample.Forcing.FSRandom.Cichon
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.Sacks.Tree
import TopologyByExample.Forcing.SouslinFree.Ground
import all TopologyByExample.Forcing.Examples.CichonInternal
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Reals
import all TopologyByExample.Forcing.RandomTreeIteration.Runs
import all TopologyByExample.Forcing.SouslinFree.Preserve

/-!
# The reals added by sequences that avoid narrow sets

Fix a coding of the finite binary sequences by natural numbers, with levels given by the lengths.
The generic sequence `g` for the poset of sequences that avoid narrow sets lists codes of binary
sequences. The initial segments of a real `x` of the ground model form a narrow set, so only
finitely many terms of `g` code initial segments of `x`. For each `k` the binary sequences which do
not extend a sequence coded by `g(i)` for some `i ≥ k` form a nowhere dense tree. These trees cover
the reals of the ground model.

The generic sequence also gives a Cohen real, whose `i`-th digit is the first digit of the sequence
coded by `g(i)`. Hence an iteration of length `ω₂` which uses these posets at arbitrarily late
stages yields a model where `non(ℳ)` and `cov(ℳ)` are larger than `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Narrow

open TransitiveModel Hechler CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {L s t Y : ZFSet.{u}}

/-- No narrow set of the model contains `E`. -/
private def Rich (N : Set ZFSet.{u}) (L : ZFSet.{u}) (E : ZFSet.{u} → Prop) : Prop :=
  ∀ Y ∈ N, IsNarrow ZFSet.omega FS L Y → ∃ k ∈ ZFSet.omega.{u}, k ∉ Y ∧ E k

omit [TransitiveModel N] in
private theorem Rich.mono {E E' : ZFSet.{u} → Prop} (h : Rich N L E)
    (hE : ∀ k ∈ ZFSet.omega.{u}, E k → E' k) : Rich N L E' := fun Y hY hY' ↦
  let ⟨k, hk, hkY, hkE⟩ := h Y hY hY'
  ⟨k, hk, hkY, hE k hk hkE⟩

private theorem NLe.refl : NLe ZFSet.omega s Y s Y :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ _ _ _ h ↦ h⟩

private theorem NLe.trans {r X Z : ZFSet.{u}} (h1 : NLe ZFSet.omega s Y t Z)
    (h2 : NLe ZFSet.omega t Z r X) : NLe ZFSet.omega s Y r X :=
  ⟨h2.1.trans h1.1, h2.2.1.trans h1.2.1, fun j hj i hi hij ↦
    h2.2.2 j hj i hi (h1.2.2 j (h2.2.1 hj) i hi hij)⟩

/-- A term outside the narrow set may be added. -/
private theorem NLe.step {k : ZFSet.{u}} (hk : k ∉ Y) : NLe ZFSet.omega (snoc s k) Y s Y := by
  refine ⟨subset_snoc _ _, fun _ h ↦ h, fun j hj i _ hij ↦ ?_⟩
  rcases mem_snoc.mp hij with h | h
  · exact (hk ((ZFSet.pair_inj.mp h).2 ▸ hj)).elim
  · exact h

omit [TransitiveModel N] in
/-- A sequence has extensions of any length. -/
private theorem exists_longer (h : Rich N L fun _ ↦ True) (hY : Y ∈ N)
    (hY' : IsNarrow ZFSet.omega FS L Y) (hs : s ∈ FS.{u}) (m : ℕ) :
    ∃ t ∈ FS.{u}, NLe ZFSet.omega t Y s Y ∧ zfNat.{u} m ⊆ dom t := by
  induction m with
  | zero => exact ⟨s, hs, .refl, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨t, ht, hle, hm⟩ := ih
    obtain ⟨k, hk, hkY, -⟩ := h Y hY hY'
    refine ⟨snoc t k, snoc_mem_finSeqs ht hk, (NLe.step hkY).trans hle, fun i hi ↦ ?_⟩
    rw [dom_snoc ht hk]
    obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hi)
    rw [hl] at hm ⊢
    change zfNat j ∈ zfNat (l + 1)
    rw [zfNat_mem_iff] at hi ⊢
    have := zfNat_subset_iff.mp hm
    omega

omit [TransitiveModel N] in
/-- A sequence has extensions with prescribed membership of the terms in `E`. -/
private theorem exists_extension {E r : ZFSet.{u}} (hE : Rich N L (· ∈ E))
    (hE' : Rich N L (· ∉ E)) (hY : Y ∈ N) (hY' : IsNarrow ZFSet.omega FS L Y) (hs : s ∈ FS.{u})
    (hr : r ∈ rndBinSeqs.{u}) (hsr : IsPar E s r) (ht : t ∈ rndBinSeqs.{u}) (hrt : r ⊆ t) :
    ∃ s' ∈ FS.{u}, IsPar E s' t ∧ NLe ZFSet.omega s' Y s Y := by
  have hrF := rndBinSeqs_subset_finSeqs hr
  induction rndBinSeqs_subset_finSeqs ht using finSeqs_induction with
  | h0 => exact ⟨s, hs, (ZFSet.eq_empty _).mpr (fun z hz ↦ ZFSet.notMem_empty z (hrt hz)) ▸ hsr,
      .refl⟩
  | hs t htF b hb ih =>
    rcases (subset_snoc_iff hrF htF hb).mp hrt with rfl | hrt'
    · exact ⟨s, hs, hsr, .refl⟩
    · obtain ⟨s', hs', hp, hle⟩ := ih (prefix_mem_rndBinSeqs ht htF (subset_snoc _ _)) hrt'
      obtain ⟨k, hk, hkY, hkb⟩ : ∃ k ∈ ZFSet.omega.{u}, k ∉ Y ∧ (b = ∅ ↔ k ∈ E) := by
        by_cases h0 : b = ∅
        · obtain ⟨k, hk, hkY, h⟩ := hE Y hY hY'
          exact ⟨k, hk, hkY, iff_of_true h0 h⟩
        · obtain ⟨k, hk, hkY, h⟩ := hE' Y hY hY'
          exact ⟨k, hk, hkY, iff_of_false h0 h⟩
      exact ⟨_, snoc_mem_finSeqs hs' hk, hp.snoc hs' htF hk hb hkb, (NLe.step hkY).trans hle⟩

/-- The sequences of the conditions in a generic filter. -/
private structure IsStems (N : Set ZFSet.{u}) (L S : ZFSet.{u}) : Prop where
  sub : S ⊆ FS.{u}
  directed : ∀ s ∈ S, ∀ t ∈ S, ∃ r ∈ S, s ⊆ r ∧ t ⊆ r
  meets : ∀ D ∈ N, (∀ s ∈ FS.{u}, ∀ Y ∈ N, IsNarrow ZFSet.omega FS L Y → ∃ t ∈ D, t ∈ FS.{u} ∧
    NLe ZFSet.omega t Y s Y) → ∃ s ∈ S, s ∈ D
  bound : ∀ Y ∈ N, IsNarrow ZFSet.omega FS L Y → ∃ r ∈ S, ∀ s ∈ S, ∀ j ∈ Y, ∀ i ∈ ZFSet.omega.{u},
    ZFSet.pair i j ∈ s → ZFSet.pair i j ∈ r

private theorem exists_stems {R O e H : ZFSet.{u}} (h : IsCopy N ZFSet.omega FS L R O e)
    (hL : L ∈ N) (hO : O ∈ N) (he : e ∈ N) {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K)
    (hH : H ∈ K) (hHO : H ⊆ O)
    (hdir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ O, ∃ η ∈ D, η ∈ O ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    ∃ S ∈ K, IsStems N L S := by
  have hFS : FS.{u} ∈ N := FS_mem
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  let F := ZFSet.sep (fun Y ↦ IsNarrow ZFSet.omega FS L Y) (powersetIn N ZFSet.omega)
  have hFM : F ∈ N := by
    refine sep_mem' (powersetIn_mem hW) ?_
    unfold IsNarrow
    definable_terms
  have hF {Y : ZFSet.{u}} : Y ∈ F ↔ Y ∈ N ∧ IsNarrow ZFSet.omega FS L Y :=
    ZFSet.mem_sep.trans ⟨fun h ↦ ⟨((mem_powersetIn hW).mp h.1).1, h.2⟩, fun h ↦
      ⟨(mem_powersetIn hW).mpr ⟨h.1, h.2.1⟩, h.2⟩⟩
  have hFK := hNK hFM
  have heK := hNK he
  let S := ZFSet.sep (fun s ↦ ∃ ξ ∈ H, ∃ Y ∈ F, ZFSet.pair ξ (ZFSet.pair s Y) ∈ e) FS
  have hS : S ∈ K := sep_mem' (hNK hFS) (by definable_terms)
  refine ⟨S, hS, ZFSet.sep_subset, fun s hs t ht ↦ ?_, fun D hD hd ↦ ?_, fun Y hY hY' ↦ ?_⟩
  · obtain ⟨hsF, ξ, hξ, Y, hY, hξs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨htF, η, hη, Z, hZ, hηt⟩ := ZFSet.mem_sep.mp ht
    rw [hF] at hY hZ
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨r, hr, X, hX, hX', hζr⟩ := h.total ζ (hHO hζ)
    exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, ζ, hζ, X, hF.mpr ⟨hX, hX'⟩, hζr⟩,
      ((h.le_iff ζ (hHO hζ) ξ (hHO hξ) r hr s hsF X hX Y hY.1 hX' hY.2 hζr hξs).mp h1).1,
      ((h.le_iff ζ (hHO hζ) η (hHO hη) r hr t htF X hX Z hZ.1 hX' hZ.2 hζr hηt).mp h2).1⟩
  · let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ FS.{u}, ∃ Y ∈ F,
      ZFSet.pair ξ (ZFSet.pair s Y) ∈ e ∧ s ∈ D) O
    have hD' : D' ∈ N := sep_mem' hO (by definable_terms)
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, Y, hY, hY', hξs⟩ := h.total ξ hξ
      obtain ⟨t, htD, ht, hts⟩ := hd s hs Y hY hY'
      obtain ⟨η, hη, hηt⟩ := h.surj t ht Y hY hY'
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, t, ht, Y, hF.mpr ⟨hY, hY'⟩, hηt, htD⟩, hη,
        (h.le_iff η hη ξ hξ t ht s hs Y hY Y hY hY' hY' hηt hξs).mpr hts⟩
    obtain ⟨-, s, hs, Y, hY, hξs, hsD⟩ := ZFSet.mem_sep.mp hξD
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, ξ, hξ, Y, hY, hξs⟩, hsD⟩
  · let D' := ZFSet.sep (fun ξ ↦ ∃ s ∈ FS.{u}, ∃ Z ∈ F, ZFSet.pair ξ (ZFSet.pair s Z) ∈ e ∧ Y ⊆ Z) O
    have hD' : D' ∈ N := sep_mem' hO (by definable_terms)
    obtain ⟨ξ, hξ, hξD⟩ := hgen D' hD' fun ξ hξ ↦ by
      obtain ⟨s, hs, Z, hZ, hZ', hξs⟩ := h.total ξ hξ
      have hU := union_mem hY hZ
      have hU' := hY'.union hZ'
      obtain ⟨η, hη, hηs⟩ := h.surj s hs _ hU hU'
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, s, hs, _, hF.mpr ⟨hU, hU'⟩, hηs, fun _ h ↦
        ZFSet.mem_union.mpr (.inl h)⟩, hη, (h.le_iff η hη ξ hξ s hs s hs _ hU Z hZ hU' hZ' hηs
          hξs).mpr ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun _ _ _ _ h ↦ h⟩⟩
    obtain ⟨hξO, r, hr, Z, hZ, hξr, hYZ⟩ := ZFSet.mem_sep.mp hξD
    refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, ξ, hξ, Z, hZ, hξr⟩, fun t ht j hj i hi hij ↦ ?_⟩
    rw [hF] at hZ
    obtain ⟨htF, η, hη, X, hX, hηt⟩ := ZFSet.mem_sep.mp ht
    rw [hF] at hX
    obtain ⟨ζ, hζ, h1, h2⟩ := hdir ξ hξ η hη
    obtain ⟨q, hq, V, hV, hV', hζq⟩ := h.total ζ (hHO hζ)
    have h1 := (h.le_iff ζ (hHO hζ) ξ hξO q hq r hr V hV Z hZ.1 hV' hZ.2 hζq hξr).mp h1
    have h2 := (h.le_iff ζ (hHO hζ) η (hHO hη) q hq t htF V hV X hX.1 hV' hX.2 hζq hηt).mp h2
    exact h1.2.2 j (hYZ hj) i hi (h2.1 hij)

/-- The union of the sequences is a function on the natural numbers. -/
private theorem IsStems.isFunc {S : ZFSet.{u}} (h : IsStems N L S) (hT : Rich N L fun _ ↦ True) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (ZFSet.sUnion S) := by
  refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
  · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
    obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp (h.sub hs)
    obtain ⟨i, hi, k, hk, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hk⟩
  · have hnN : n ∈ N := TransitiveModel.trans omega_mem hn
    have hD : ZFSet.sep (fun s ↦ n ∈ dom s) FS ∈ N := sep_mem' FS_mem (by definable_terms)
    obtain ⟨s, hs, hsD⟩ := h.meets _ hD fun s hs Y hY hY' ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨t, ht, hle, hm⟩ := exists_longer hT hY hY' hs (m + 1)
      exact ⟨t, ZFSet.mem_sep.mpr ⟨ht, hm (ZFSet.mem_insert _ _)⟩, ht, hle⟩
    obtain ⟨k, hk⟩ := mem_dom.mp (ZFSet.mem_sep.mp hsD).2
    refine ⟨k, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, fun l hl ↦ ?_⟩
    obtain ⟨t, ht, hl⟩ := ZFSet.mem_sUnion.mp hl
    obtain ⟨r, hr, hsr, htr⟩ := h.directed s hs t ht
    exact (finSeqs_isFunction (h.sub hr)).2 _ _ _ (htr hl) (hsr hk)

/-- Membership in `E` of the terms of the generic sequence gives a real which avoids the nowhere
dense trees of the ground model. -/
private theorem IsStems.exists_cohen {S E : ZFSet.{u}} (h : IsStems N L S) (hEN : E ∈ N)
    (hE : Rich N L (· ∈ E)) (hE' : Rich N L (· ∉ E)) {K : Set ZFSet.{u}} [TransitiveModel K]
    (hNK : N ⊆ K) (hS : S ∈ K) :
    ∃ c ∈ cantorRealsIn K, ∀ T ∈ N, IsNowhereDenseTree T → ¬ InTreeBody c T := by
  have hh := h.isFunc (hE.mono fun _ _ _ ↦ trivial)
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h2 : zfNat.{u} 2 ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 2)
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have h2K := hNK h2
  have hEK := hNK hEN
  have hgK := sUnion_mem hS
  let c := ZFSet.pairSep (fun i b ↦ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ ZFSet.sUnion S ∧
    (b = ∅ ↔ k ∈ E)) ZFSet.omega (zfNat 2)
  have hcK : c ∈ K := pairSep_mem (by
    unfold Definable2
    definable_terms) omega_mem h2K
  have hcm {i b : ZFSet.{u}} : ZFSet.pair i b ∈ c ↔ i ∈ ZFSet.omega.{u} ∧ b ∈ zfNat.{u} 2 ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ ZFSet.sUnion S ∧ (b = ∅ ↔ k ∈ E) :=
    Filling.pair_mem_pairSep
  have hcf : ZFSet.IsFunc ZFSet.omega (zfNat 2) c := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · obtain ⟨i, hi, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hb⟩
    obtain ⟨k, hk, hu⟩ := hh.2 i hi
    have hkw := (ZFSet.pair_mem_prod.mp (hh.1 hk)).2
    obtain ⟨b, hb, hbk⟩ : ∃ b ∈ zfNat.{u} 2, (b = ∅ ↔ k ∈ E) := by
      by_cases hkE : k ∈ E
      · exact ⟨∅, empty_mem_zfNat_two, iff_of_true rfl hkE⟩
      · exact ⟨zfNat 1, one_mem_zfNat_two, iff_of_false empty_ne_zfNat_one.symm hkE⟩
    refine ⟨b, hcm.mpr ⟨hi, hb, k, hkw, hk, hbk⟩, fun d hd ↦ ?_⟩
    obtain ⟨-, hd, l, -, hl, hdl⟩ := hcm.mp hd
    obtain rfl := hu l hl
    have hdb := hdl.trans hbk.symm
    rcases mem_zfNat_two_iff.mp hb with rfl | rfl
    · exact hdb.mpr rfl
    · exact (mem_zfNat_two_iff.mp hd).resolve_left fun h ↦ empty_ne_zfNat_one (hdb.mp h).symm
  refine ⟨c, mem_cantorRealsIn.mpr ⟨hcK, hcf⟩, fun T hT hTn hbody ↦ ?_⟩
  let D := ZFSet.sep (fun s ↦ ∃ t ∈ rndBinSeqs.{u}, (∀ i ∈ ZFSet.omega.{u},
    (i ∈ dom s ↔ i ∈ dom t) ∧ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ s →
      (ZFSet.pair i ∅ ∈ t ↔ k ∈ E)) ∧ t ∉ T) FS
  have hD : D ∈ N := sep_mem' FS_mem (by definable_terms)
  obtain ⟨s, hs, hsD⟩ := h.meets D hD fun s hs Y hY hY' ↦ by
    obtain ⟨r, hr, hsr⟩ := exists_par E hs
    obtain ⟨t, ht, hrt, htT⟩ := hTn.2 r hr
    obtain ⟨s', hs', hp, hle⟩ := exists_extension hE hE' hY hY' hs hr hsr ht hrt
    exact ⟨s', ZFSet.mem_sep.mpr ⟨hs', t, ht, hp, htT⟩, hs', hle⟩
  obtain ⟨hsF, t, ht, hp, htT⟩ := ZFSet.mem_sep.mp hsD
  refine htT (hbody t ht fun z hz ↦ ?_)
  obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp ht
  obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  have hiw := isOrdinal_omega.isTransitive _ hn hi
  obtain ⟨k, hk⟩ := mem_dom.mp ((hp i hiw).1.mpr (mem_dom.mpr ⟨b, hz⟩))
  obtain ⟨m, -, hsf⟩ := mem_finSeqs.mp hsF
  have hkw := (ZFSet.pair_mem_prod.mp (hsf.1 hk)).2
  refine hcm.mpr ⟨hiw, hb, k, hkw, ZFSet.mem_sUnion.mpr ⟨s, hs, hk⟩, ?_⟩
  rw [← (hp i hiw).2 k hkw hk]
  exact ⟨fun h ↦ h ▸ hz, fun h ↦ (isFunction_of_isFunc hf).2 _ _ _ hz h⟩

section Codes

variable {J : ZFSet.{u}} (hJ : IsInjection rndBinSeqs ZFSet.omega J)
include hJ

omit [TransitiveModel N] in
/-- The codes of the extensions of a binary sequence do not form a narrow set. -/
private theorem rich_extensions (hs : s ∈ rndBinSeqs.{u}) : Rich N (levels J) fun k ↦
    ∃ t ∈ rndBinSeqs.{u}, s ⊆ t ∧ ZFSet.pair t k ∈ J := fun Y _ hY' ↦ by
  obtain ⟨hYω, k, hY⟩ := isNarrow_iff.mp hY'
  obtain ⟨t, ht, hst, i, hi, hti, hiY⟩ := exists_notMem hJ hs hYω hY
  exact ⟨i, hi, hiY, t, ht, hst, hti⟩

/-- The codes of the initial segments of a real form a narrow set. -/
private theorem isNarrow_segments {x : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x) :
    IsNarrow ZFSet.omega FS (levels J)
      (ZFSet.sep (fun i ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t i ∈ J ∧ t ⊆ x) ZFSet.omega) := by
  have hsub := ZFSet.sep_subset (x := ZFSet.omega.{u})
    (p := fun i ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t i ∈ J ∧ t ⊆ x)
  refine isNarrow_iff.mpr ⟨hsub, 1, (thin_iff hsub).mpr fun n hn ↦ ?_⟩
  rw [Nat.cast_one, Set.encard_le_one_iff]
  -- An initial segment is determined by its length.
  have aux {i : ZFSet.{u}} (hi : i ∈ ZFSet.sep (fun i ↦ ∃ t ∈ rndBinSeqs.{u},
      ZFSet.pair t i ∈ J ∧ t ⊆ x) ZFSet.omega) (hin : ZFSet.pair i n ∈ levels J) :
      ZFSet.pair (restrict x n) i ∈ J := by
    obtain ⟨hiω, t, ht, hti, htx⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨-, -, t', ht', hti', h1, h2⟩ := Filling.pair_mem_pairSep.mp hin
    obtain rfl := hJ.2 t ht t' ht' i hiω hti hti'
    have hd : dom t = n := ZFSet.ext fun m ↦ ⟨h2 m, h1 m⟩
    rwa [← hd, ← eq_restrict_of_subset_cantor hx ht htx]
  exact fun i j hi hj ↦ (isFunction_of_isFunc hJ.1).2 _ _ _ (aux hi.1 hi.2) (aux hj.1 hj.2)

/-- Countably many nowhere dense trees cover the reals of the ground model. -/
private theorem IsStems.exists_trees {S : ZFSet.{u}} (hJN : J ∈ N) (h : IsStems N (levels J) S)
    {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K) (hS : S ∈ K) :
    ∃ ℱ ∈ K, IsCountableIn K ℱ ∧ (∀ T ∈ ℱ, IsNowhereDenseTree T) ∧
      ∀ x ∈ cantorRealsIn N, ∃ T ∈ ℱ, InTreeBody x T := by
  have hwK : ZFSet.omega.{u} ∈ K := omega_mem
  have hBN : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hBK : rndBinSeqs.{u} ∈ K := rndBinSeqs_mem
  have hJK := hNK hJN
  have hgK := sUnion_mem hS
  let P (k v : ZFSet.{u}) : Prop := ∀ i ∈ ZFSet.omega.{u}, k ⊆ i → ∀ t ∈ rndBinSeqs.{u},
    ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ ZFSet.sUnion S → ZFSet.pair t c ∈ J → ¬ t ⊆ v
  let Q (T k : ZFSet.{u}) : Prop := ∀ v ∈ rndBinSeqs.{u}, v ∈ T ↔ P k v
  have hQ : Definable2 K Q := by
    unfold Definable2
    change DefinablePred K fun ρ ↦ ∀ v ∈ rndBinSeqs.{u}, v ∈ ρ 0 ↔ ∀ i ∈ ZFSet.omega.{u},
      ρ 1 ⊆ i → ∀ t ∈ rndBinSeqs.{u}, ∀ c ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ ZFSet.sUnion S →
        ZFSet.pair t c ∈ J → ¬ t ⊆ v
    definable_terms
  let ℱ := ZFSet.sep (fun T ↦ ∃ k ∈ ZFSet.omega.{u}, Q T k) (powersetIn K rndBinSeqs)
  have hℱ : ℱ ∈ K := sep_mem' (powersetIn_mem hBK)
    ((DefinablePred.bex_const TransitiveModel.trans hwK
      (hQ.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl)
  have hsub {T : ZFSet.{u}} (hT : T ∈ ℱ) : T ⊆ rndBinSeqs :=
    ((mem_powersetIn hBK).mp (ZFSet.mem_sep.mp hT).1).2
  refine ⟨ℱ, hℱ, injects_of_rel hℱ hwK hQ (fun T hT ↦ (ZFSet.mem_sep.mp hT).2)
    fun T hT T' hT' k h1 h2 ↦ ZFSet.ext fun v ↦ ⟨fun hv ↦ ?_, fun hv ↦ ?_⟩, fun T hT ↦
      ⟨hsub hT, fun s hs ↦ ?_⟩, fun x hx ↦ ?_⟩
  · exact (h2 v (hsub hT hv)).mpr ((h1 v (hsub hT hv)).mp hv)
  · exact (h1 v (hsub hT' hv)).mpr ((h2 v (hsub hT' hv)).mp hv)
  · obtain ⟨-, k, hk, hTk⟩ := ZFSet.mem_sep.mp hT
    have hkN : k ∈ N := TransitiveModel.trans omega_mem hk
    have hsN : s ∈ N := TransitiveModel.trans hBN hs
    let D := ZFSet.sep (fun r ↦ ∃ i ∈ ZFSet.omega.{u}, k ⊆ i ∧ ∃ t ∈ rndBinSeqs.{u},
      ∃ c ∈ ZFSet.omega.{u}, ZFSet.pair i c ∈ r ∧ ZFSet.pair t c ∈ J ∧ s ⊆ t) FS
    have hD : D ∈ N := sep_mem' FS_mem (by definable_terms)
    have hrich := rich_extensions (N := N) hJ hs
    obtain ⟨r, hr, hrD⟩ := h.meets D hD fun r hr Y hY hY' ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨r', hr', hle, hm⟩ := exists_longer (hrich.mono fun _ _ _ ↦ trivial) hY hY' hr m
      obtain ⟨c, hc, hcY, t, ht, hst, htc⟩ := hrich Y hY hY'
      exact ⟨snoc r' c, ZFSet.mem_sep.mpr ⟨snoc_mem_finSeqs hr' hc, _, finSeqs_dom_mem_omega hr',
        hm, t, ht, c, hc, mem_snoc.mpr (.inl rfl), htc, hst⟩, snoc_mem_finSeqs hr' hc,
        (NLe.step hcY).trans hle⟩
    obtain ⟨-, i, hi, hki, t, ht, c, hc, hic, htc, hst⟩ := ZFSet.mem_sep.mp hrD
    exact ⟨t, ht, hst, fun htT ↦ (hTk t ht).mp htT i hi hki t ht c hc
      (ZFSet.mem_sUnion.mpr ⟨r, hr, hic⟩) htc fun _ h ↦ h⟩
  · obtain ⟨hxN, hxf⟩ := mem_cantorRealsIn.mp hx
    obtain ⟨r, hr, hrb⟩ := h.bound _ (sep_mem' omega_mem (by definable_terms))
      (isNarrow_segments hJ hxf)
    have hk := finSeqs_dom_mem_omega (h.sub hr)
    have hkK : dom r ∈ K := TransitiveModel.trans hwK hk
    let T := ZFSet.sep (P (dom r)) rndBinSeqs
    have hT : T ∈ K := sep_mem' hBK (by
      change DefinablePred K fun ρ ↦ ∀ i ∈ ZFSet.omega.{u},
        dom r ⊆ i → ∀ t ∈ rndBinSeqs.{u}, ∀ c ∈ ZFSet.omega.{u},
          ZFSet.pair i c ∈ ZFSet.sUnion S → ZFSet.pair t c ∈ J → ¬ t ⊆ ρ 0
      definable_terms)
    refine ⟨T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hBK).mpr ⟨hT, ZFSet.sep_subset⟩, _, hk,
      fun v hv ↦ ZFSet.mem_sep.trans (and_iff_right hv)⟩, fun v hv hvx ↦ ZFSet.mem_sep.mpr ⟨hv,
        fun i hi hki t ht c hc hic htc htv ↦ ?_⟩⟩
    obtain ⟨s, hs, hic⟩ := ZFSet.mem_sUnion.mp hic
    have := hrb s hs c (ZFSet.mem_sep.mpr ⟨hc, t, ht, htc, htv.trans hvx⟩) i hi hic
    exact ZFSet.mem_irrefl _ (hki (mem_dom.mpr ⟨c, this⟩))

/-- The codes of the sequences which start with a given digit. -/
private theorem exists_digit (hJN : J ∈ N) : ∃ E ∈ N, Rich N (levels J) (· ∈ E) ∧
    Rich N (levels J) (· ∉ E) := by
  have hBN : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hd (b : ZFSet.{u}) : ZFSet.pair ∅ b ∈ snoc ∅ b := mem_snoc.mpr (.inl (by
    rw [show dom (∅ : ZFSet.{u}) = ∅ from (ZFSet.eq_empty _).mpr fun i hi ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hi
      exact ZFSet.notMem_empty _ hy]))
  let E := ZFSet.sep (fun k ↦ ∃ t ∈ rndBinSeqs.{u}, ZFSet.pair t k ∈ J ∧ ZFSet.pair ∅ ∅ ∈ t)
    ZFSet.omega
  refine ⟨E, sep_mem' omega_mem (by definable_terms), ?_, ?_⟩
  · refine (rich_extensions hJ (snoc_mem_rndBinSeqs empty_mem_rndBinSeqs
      empty_mem_zfNat_two)).mono fun k hk ⟨t, ht, hst, htk⟩ ↦ ?_
    exact ZFSet.mem_sep.mpr ⟨hk, t, ht, htk, hst (hd ∅)⟩
  · refine (rich_extensions hJ (snoc_mem_rndBinSeqs empty_mem_rndBinSeqs
      one_mem_zfNat_two)).mono fun k hk ⟨t, ht, hst, htk⟩ hkE ↦ ?_
    obtain ⟨-, t', ht', htk', h0⟩ := ZFSet.mem_sep.mp hkE
    obtain rfl := hJ.2 t ht t' ht' k hk htk htk'
    exact empty_ne_zfNat_one ((finSeqs_isFunction (rndBinSeqs_subset_finSeqs ht)).2 _ _ _ h0
      (hst (hd _)))

end Codes

section Iteration

variable {M : CTM.{u}} {B : Book M} {J : ZFSet.{u}}

/-- A stage which uses a copy of the poset is good, and its relation has a clustered colouring such
that finitely many conditions of one colour have a common lower bound. -/
theorem good_of_isCopy (hCH : CHIn M.carrier) (hL : L ∈ M.carrier) {β : ZFSet.{u}}
    (hβ : β ∈ aleph2In M.carrier)
    (h : ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, ∃ e ∈ (M.extend _ hK).carrier,
      IsCopy (M.extend _ hK).carrier ZFSet.omega FS L (B.rel hβ K) (aleph1In M.carrier) e) :
    B.Good β ∧ ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      ∃ c ∈ (M.extend _ hK).carrier,
        Clustered (M.extend _ hK).carrier (aleph1In M.carrier) (B.rel hβ K) c ∧
          ∀ A : Set ZFSet.{u}, A.Finite → ∀ n, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
            ∃ ρ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ρ ξ ∈ B.rel hβ K := by
  have hF := Book.name_mem (B := B) hβ
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) := by
    refine (fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ) hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := h K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  refine ⟨⟨hpre, (fsIter_isCCC_iff M B.mem B.func (B.index_lt hβ) hF hpre
    (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ))).mpr fun K hK ↦ ?_⟩, fun K hK ↦ ?_⟩
  all_goals
    obtain ⟨e, he, hc⟩ := h K hK
    have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    obtain ⟨c, hc, h1, h2, h3⟩ := hc.exists_clustered (B.chIn_stage hCH hβ hK) (hs hL)
      (hs aleph1In_mem) he
  · exact hasCCC_of_colouring hc h1.func h2
  · exact ⟨c, hc, h1, h3⟩

/-- If copies of the poset are used at arbitrarily late stages, then `non(ℳ)` and `cov(ℳ)` are
larger than `ℵ₁` in the last model. -/
theorem not_meagreUniformity_and_not_meagreCovering (hCH : CHIn M.carrier) (hJM : J ∈ M.carrier)
    (hJ : IsInjection rndBinSeqs ZFSet.omega J) (hL : levels J ∈ M.carrier)
    (hlate : ∀ γ ∈ aleph2In M.carrier, ∃ β, ∃ hβ : β ∈ aleph2In M.carrier, γ ∈ β ∧
      ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K, ∃ e ∈ (M.extend _ hK).carrier,
        IsCopy (M.extend _ hK).carrier ZFSet.omega FS (levels J) (B.rel hβ K)
          (aleph1In M.carrier) e)
    {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G) :
    ¬ MeagreUniformityEqAleph1In (M.extend _ hG).carrier ∧
      ¬ MeagreCoveringEqAleph1In (M.extend _ hG).carrier := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hord {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier) := isOrdinal_aleph2In.isTransitive _ hγ
  have hwi {A : ZFSet.{u}} (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A) :
      HasInjectionIn M.carrier A (aleph1In M.carrier) :=
    hasInjectionIn_trans hA hw aleph1In_mem hc (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  -- A family of `ℵ₁` subsets of a countable set belongs to a model with generic stems over it.
  have key {A 𝒜 : ZFSet.{u}} (hA : A ∈ M.carrier) (hc : IsCountableIn M.carrier A)
      (h𝒜 : 𝒜 ∈ (M.extend _ hG).carrier)
      (hs : 𝒜 ⊆ powersetIn (M.extend _ hG).carrier A)
      (hi : HasInjectionIn (M.extend _ hG).carrier 𝒜 (aleph1In (M.extend _ hG).carrier)) :
      ∃ N : Set ZFSet.{u}, ∃ _ : TransitiveModel N, M.carrier ⊆ N ∧
        N ⊆ (M.extend _ hG).carrier ∧ (∀ X ∈ 𝒜, X ∈ N) ∧
          ∃ S ∈ (M.extend _ hG).carrier, IsStems N (levels J) S := by
    obtain ⟨γ, hγ, hγX⟩ := fsIter_aleph1_subset_stage M B.mem B.func hA (hwi hA hc) hG h𝒜 hs hi
    obtain ⟨β, hβ, hγβ, hcopy⟩ := hlate γ hγ
    have hK := Book.res_generic B.index_top (B.index_lt hβ) (hord hβ) hG
    have hK' := Book.res_generic B.index_top (B.index_lt hγ) (hord hγ) hG
    have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
    have hKG := Book.extend_mono B.index_top (B.index_lt hβ) (hord hβ) hG hK
    obtain ⟨H, hH, hHO, -, -, hdir, hgen⟩ := b3_fsIter_stage_generic_filter M B.mem B.func hβ
      (good_of_isCopy hCH hL hβ hcopy).1 hG
    obtain ⟨e, he, hc⟩ := hcopy _ hK
    obtain ⟨S, hS, h⟩ := exists_stems hc (hMK hL) (hMK aleph1In_mem) he hKG hH hHO hdir hgen
    exact ⟨_, (M.extend _ hK).model, hMK, hKG, fun X hX ↦ Book.extend_res_mono B.index_top
      (B.index_lt hβ) (B.index_lt hγ) (hord hβ) ((isOrdinal_aleph2In.mem hβ).isTransitive _ hγβ)
      hG hK hK' (hγX X hX), S, hS, h⟩
  constructor
  · rintro ⟨X, hX, hXi, hXs, hXn⟩
    have h2 : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hw (zfNat_mem_omega 2)
    have hw2 := prod_mem hw h2
    have hwc : IsCountableIn M.carrier (ZFSet.prod ZFSet.omega (zfNat.{u} 2)) :=
      hasInjectionIn_trans hw2 (prod_mem hw hw) hw (hasInjectionIn_of_subset hw2 fun z hz ↦ by
        obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hi, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb⟩)
        (hasInjectionIn_card_prod_self hw (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
    obtain ⟨N, _, hMN, hNG, hN, S, hS, h⟩ := key hw2 hwc hX (fun x hx ↦
      (mem_powersetIn (hsub hw2)).mpr ⟨(mem_cantorRealsIn.mp (hXs hx)).1,
        (mem_cantorRealsIn.mp (hXs hx)).2.1⟩) hXi
    obtain ⟨ℱ, hℱ, hℱc, hℱn, hcov⟩ := h.exists_trees hJ (hMN hJM) hNG hS
    obtain ⟨x, hx, hxT⟩ := hXn ℱ hℱ hℱc hℱn
    obtain ⟨T, hT, h⟩ := hcov x (mem_cantorRealsIn.mpr ⟨hN x hx, (mem_cantorRealsIn.mp
      (hXs hx)).2⟩)
    exact hxT T hT h
  · rintro ⟨ℱ, hℱ, hℱi, hℱn, hℱc⟩
    obtain ⟨N, _, hMN, hNG, hN, S, hS, h⟩ := key rndBinSeqs_mem isCountableIn_rndBinSeqs hℱ
      (fun T hT ↦ (mem_powersetIn rndBinSeqs_mem).mpr ⟨TransitiveModel.trans hℱ hT,
        (hℱn T hT).1⟩) hℱi
    obtain ⟨E, hEN, hE, hE'⟩ := exists_digit hJ (hMN hJM)
    obtain ⟨c, hc, hcT⟩ := h.exists_cohen hEN hE hE' hNG hS
    obtain ⟨T, hT, h⟩ := hℱc c hc
    exact hcT T (hN T hT) (hℱn T hT) h

end Iteration

end TopologyByExample.Forcing.Narrow
