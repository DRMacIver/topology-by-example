/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Blockers
public import TopologyByExample.Forcing.FreeQSet.StemSet
import TopologyByExample.Forcing.FreeQSet.Order

/-!
# Simultaneous extension of finitely many separation stems

Pool the side promises, putting the shared reals directly into the distinguished
condition. A blocker argument supplies a stem in the dense set which also
respects the remaining, external promises. The new stem can then be used on
every side without changing any of the other lists.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {ι : Type v} [Finite ι] {V : Set ZFSet.{u}} [TransitiveModel V]
  {W : ι → Set ZFSet.{u}} [∀ i, TransitiveModel (W i)]
  {R e p a D U Y : ZFSet.{u}} {R' e' q Y' : ι → ZFSet.{u}}

private theorem pool {B : ι → ZFSet.{u}}
    (hY : Y ∈ V) (hY' : ∀ i, Y' i ∈ W i) (hs' : ∀ i, Y' i ⊆ cantorRealsIn (W i))
    (ha : ∀ i, ∀ x ∈ Y' i, x ∈ V → x ∈ Y)
    (hb : ∀ i, B i ∈ sepB (W i) (Y' i)) (hc : ∀ i, NoConflict a (B i)) :
    ∃ O ∈ sepB V Y, NoConflict a O ∧ ∃ E, Set.Finite {p | p ∈ E} ∧
      (∀ p ∈ E, ∃ n ∈ ZFSet.omega, ∃ x,
        ZFSet.IsFunc ZFSet.omega (zfNat 2) x ∧ x ∉ V ∧ p = ZFSet.pair n x) ∧
      NoConflict a E ∧ ∀ i, B i ⊆ O ∪ E := by
  have h (i) := (mem_finSubsetsIn_iff (prod_mem omega_mem (hY' i))).mp (hb i)
  have hfin : Set.Finite (⋃ i, {p | p ∈ B i}) := Set.finite_iUnion fun i ↦ (h i).2
  obtain ⟨P, -, hf, hp⟩ := exists_isFiniteIn_of_finite hfin (fun p _ ↦ Set.mem_univ p)
  have hP : NoConflict a P := by
    intro n hn s hs hns x hx
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp ((hp _).mp hx)
    exact hc i n hn s hs hns x hi
  let O := ZFSet.sep (fun p ↦ p ∈ ZFSet.prod ZFSet.omega Y) P
  have hO : O ∈ sepB V Y := (mem_finSubsetsIn_iff (prod_mem omega_mem hY)).mpr
    ⟨fun _ hx ↦ (ZFSet.mem_sep.mp hx).2, hf.finite.subset fun _ hx ↦ (ZFSet.mem_sep.mp hx).1⟩
  refine ⟨O, hO, fun n hn s hs hns x hx ↦ hP n hn s hs hns x (ZFSet.mem_sep.mp hx).1,
    P \ O, hf.finite.subset (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1), fun p hp' ↦ ?_,
    fun n hn s hs hns x hx ↦ hP n hn s hs hns x (ZFSet.mem_sdiff.mp hx).1,
    fun i p hp' ↦ ?_⟩
  · obtain ⟨hpP, hpO⟩ := ZFSet.mem_sdiff.mp hp'
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp ((hp _).mp hpP)
    obtain ⟨n, hn, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((h i).1 hi)
    exact ⟨n, hn, x, (mem_cantorRealsIn.mp (hs' i hx)).2, fun hv ↦
      hpO (ZFSet.mem_sep.mpr ⟨hpP, ZFSet.pair_mem_prod.mpr ⟨hn, ha i x hx hv⟩⟩), rfl⟩
  · have hpP := (hp p).mpr (Set.mem_iUnion.mpr ⟨i, hp'⟩)
    exact ZFSet.mem_union.mpr ((em (p ∈ O)).imp_right fun ho ↦ ZFSet.mem_sdiff.mpr ⟨hpP, ho⟩)

/-- Meet a dense set on the distinguished side preserving equality of the stems. -/
theorem meet_q (h : Copy V Y R e) (h' : ∀ i, Copy (W i) (Y' i) (R' i) (e' i))
    (he : e ∈ V) (hY : Y ∈ V) (hY' : ∀ i, Y' i ∈ W i) (hs' : ∀ i, Y' i ⊆ cantorRealsIn (W i))
    (pre : Hechler.IsPre (aleph1In V) R) (hu : U ∈ V) (hn : NoBlockers V U)
    (hs : cantorRealsIn V \ U ⊆ Y) (ha : ∀ i, ∀ x ∈ Y' i, x ∈ V → x ∈ Y)
    (hp : p ∈ aleph1In V) (hq : ∀ i, q i ∈ aleph1In (W i))
    (hm : ∀ i, MatchQ V (W i) e (e' i) p (q i))
    (hd : D ∈ V) (dense : ∀ a ∈ aleph1In V, ∃ b ∈ D, ZFSet.pair b a ∈ R) :
    ∃ r ∈ D, ZFSet.pair r p ∈ R ∧ ∀ i, ∃ z, ZFSet.pair z (q i) ∈ R' i ∧
      MatchQ V (W i) e (e' i) r z := by
  obtain ⟨a, hav, A, hA, hep, hc⟩ := exists_of_mem_sepP (h.mem hp)
  have hside (i) : ∃ B ∈ sepB (W i) (Y' i), apply (e' i) (q i) = ZFSet.pair a B ∧
      NoConflict a B := by
    obtain ⟨b, -, B, hb, heq, hc⟩ := exists_of_mem_sepP ((h' i).mem (hq i))
    have heab := hm i
    rw [MatchQ, hep, heq, FarRelationRows.fst_pair, FarRelationRows.fst_pair] at heab
    exact heab.symm ▸ ⟨B, hb, heq, hc⟩
  choose B hb heq hbc using hside
  obtain ⟨O, hO, hoc, E, hf, hout, hec, hbsub⟩ := pool hY hY' hs' ha hb hbc
  obtain ⟨hAO, haoc⟩ := union_promises hY hA hO hc hoc
  obtain ⟨H, hh, hsub, hden, hw⟩ := h.dense_stems he hY pre hav hAO haoc hd dense
  obtain ⟨d, hdh, hde⟩ := hn.external hu hY hs hh hsub hav hden hf hout hec
  obtain ⟨had, r, hr, hro, C, hC, hcov, her, hdc⟩ := hw d hdh
  have hdv := hsub hdh
  refine ⟨r, hr, (h.le _ hro _ hp).mpr ⟨d, hdv, C, hC, a, hav, A, hA, her, hep, had,
    fun _ hx ↦ hcov (ZFSet.mem_union.mpr (.inl hx))⟩, fun i ↦ ?_⟩
  have hdw : d ∈ sepA (W i) := (mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mpr
    ((mem_finSubsetsIn_iff (prod_mem omega_mem rndBinSeqs_mem)).mp hdv)
  have hdb : NoConflict d (B i) := by
    intro n hn s hs hns x hx
    rcases ZFSet.mem_union.mp (hbsub i hx) with ho | he
    · exact hdc n hn s hs hns x (hcov (ZFSet.mem_union.mpr (.inr ho)))
    · exact hde n hn s hs hns x he
  obtain ⟨z, hz, hez⟩ := (h' i).onto _ (mem_sepP.mpr ⟨hdw, hb i, hdb⟩)
  refine ⟨z, ((h' i).le _ hz _ (hq i)).mpr ⟨d, hdw, B i, hb i, a, ?_, B i, hb i,
    hez, heq i, had, fun _ hx ↦ hx⟩, ?_⟩
  · have hq' := (h' i).mem (hq i)
    rw [heq i] at hq'
    exact (mem_sepP.mp hq').1
  · rw [MatchQ, her, hez, FarRelationRows.fst_pair, FarRelationRows.fst_pair]

end TopologyByExample.Forcing.FreeQSet
