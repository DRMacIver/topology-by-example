/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.CodePoset
import all TopologyByExample.Forcing.RandomGuess.CodePoset

/-!
# The branch which codes a set of ordinals

The full tree is a condition of the forcing which codes a set `Y` of countable ordinals of the
ground model. A generic filter gives a branch, and the branch is coded by a set of natural numbers
in the extension. An ordinal belongs to `Y` if and only if infinitely many terms of the branch are
the initial segments of the point of the stage with this index. So `Y` is determined by one set of
natural numbers and the sequence of the points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet Encodable
open scoped ENNReal

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r Y l : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ} {T : Set Seq}

/-! ### The full tree -/

private theorem append_mem_full {s : Seq} {v : Str} :
    s ++ [v] ∈ fullTree ↔ s ∈ fullTree ∧ v.length = len s.length := by
  constructor
  · refine fun h ↦ ⟨fun i w hw ↦ h i w ?_, h _ v (by simp)⟩
    rwa [List.getElem?_append_left (List.getElem?_eq_some_iff.mp hw).1]
  · rintro ⟨h, hv⟩ i w hw
    rcases lt_trichotomy i s.length with hi | rfl | hi
    · exact h i w (by rwa [List.getElem?_append_left hi] at hw)
    · have : v = w := by simpa using hw
      exact this ▸ hv
    · rw [List.getElem?_eq_none (by simp; omega)] at hw
      cases hw

private theorem big_full {s : Seq} (hs : s ∈ fullTree) : Big fullTree s := by
  refine ⟨List.replicate (len s.length) true, List.replicate (len s.length) false, fun h ↦ ?_,
    append_mem_full.mpr ⟨hs, List.length_replicate ..⟩,
    append_mem_full.mpr ⟨hs, List.length_replicate ..⟩⟩
  have h0 : 0 < len s.length := (Nat.zero_le _).trans_lt (le_len _)
  have := congrArg (fun v : Str ↦ v[0]?) h
  simp [h0] at this

/-- **The full tree codes every set of ordinals.** -/
theorem isCode_fullTree : IsCode V U Y fullTree where
  root := by simp [fullTree]
  tree _ _ h := append_mem_full.mp h
  big s hs := ⟨s, hs, List.prefix_rfl, big_full hs⟩
  small := ⟨∅, small_empty arithClosed_reals, 0, fun _ hs _ _ ↦
    ⟨fun h ↦ (h (big_full hs)).elim, fun _ hv h ↦ (h (append_mem_full.mpr ⟨hs, hv⟩)).elim⟩⟩
  off _ _ := ⟨0, fun _ hs _ h ↦ (h (big_full hs)).elim⟩
  on _ _ := ⟨0, fun _ hs _ _ ↦ append_mem_full.mpr ⟨hs, length_lab ..⟩⟩

/-! ### Codes in a model -/

private theorem code_mem (hT : Ar (reals W) fun s ↦ s ∈ T) : codeT.{u} T ∈ W := by
  have hA := arithClosed_reals (V := W)
  have : Ar (reals W) fun n : ℕ ↦ ∃ s : Seq, s ∈ T ∧ encode s = n := by arith hA [hT]
  unfold Ar at this
  have h : {n | ∃ s ∈ T, encode s = n} ∈ reals W := by simpa using this
  exact h

omit [TransitiveModel W] in
private theorem code_real (hT : codeT.{u} T ∈ W) : {n | ∃ s ∈ T, encode s = n} ∈ reals W := hT

private theorem ar_of_code (hT : codeT.{u} T ∈ W) : Ar (reals W) fun s ↦ s ∈ T := by
  refine ((ar_mem (code_real hT)).comp arithClosed_reals (f := fun s : Seq ↦ encode s)
    Primrec.encode).of_iff fun s ↦ ?_
  exact ⟨fun ⟨_, h, he⟩ ↦ encode_injective he ▸ h, fun h ↦ ⟨s, h, rfl⟩⟩

private theorem restrict_mem (hT : codeT.{u} T ∈ W) (s : Seq) : codeT (restrict T s) ∈ W := by
  have hA := arithClosed_reals (V := W)
  have h := ar_of_code hT
  refine code_mem ?_
  simp only [restrict, Set.mem_ofPred_eq]
  arith hA [h]

private theorem avoid_mem (hT : codeT.{u} T ∈ W) {y : ℕ → Bool}
    (hy : Ar (reals W) fun i ↦ y i = true) (n : ℕ) : codeT (avoid T y n) ∈ W := by
  have hA := arithClosed_reals (V := W)
  have h := ar_of_code hT
  have h' := (small_segs hA hy).1
  refine code_mem (Ar.of_iff (R := fun t ↦ t ∈ T ∧ ∀ i : ℕ, n ≤ i → ∀ v : Str, t[i]? = some v →
    ¬ (v ∈ {s | s = seg y s.length} ∧ v.length = len i)) (by arith hA [h, h', primrec_len])
    fun t ↦ ?_)
  refine and_congr_right fun _ ↦ forall₂_congr fun i _ ↦ ⟨fun h he ↦ ?_, fun h v hv hl ↦ h ?_⟩
  · refine h _ he ⟨?_, length_lab ..⟩
    change lab y i = seg y (lab y i).length
    rw [length_lab]
    rfl
  · obtain ⟨h1, h2⟩ := hl
    change v = seg y v.length at h1
    rw [hv, h1, h2]
    rfl

/-! ### Definability -/

private theorem uar_pre (k : ℕ) : UAr V fun _ U (c : Str) ↦ Pre (row U k) c := by
  simp only [Pre, row, Set.mem_ofPred_eq]
  uarith [Primrec₂.natPair]

/-- The tree has a long stem which ends with an initial segment of the point. -/
private theorem uar_hit (n : ℕ) : UAr V fun G U (_ : ℕ) ↦ ∃ t : Seq, n ≤ t.length ∧
    Stem (dec G) (t ++ [lab (ptX U) t.length]) := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, Pre (row U 2) s ↔ Q G U s := ⟨_, uar_pre 2, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G U (_ : ℕ) ↦ ∃ t : Seq, n ≤ t.length ∧ ∃ v : Str,
    (Q G U v ∧ v.length = len t.length) ∧ encode (t ++ [v]) ∈ G ∧
      ∀ s : Seq, encode s ∈ G → s <+: t ++ [v] ∨ t ++ [v] <+: s) ?_ fun G U _ ↦ by
        simp only [← h G U, ← lab_iff, exists_eq_left]
        rfl
  uarith [hQ, primrec_len]

/-- From some level on the nodes of the tree avoid the point. -/
private theorem uar_miss : UAr V fun G U (_ : ℕ) ↦ ∃ n : ℕ, dec G ⊆ avoid (dec G) (ptX U) n := by
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, Pre (row U 2) s ↔ Q G U s := ⟨_, uar_pre 2, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G U (_ : ℕ) ↦ ∃ n : ℕ, ∀ s : Seq, encode s ∈ G → ∀ i : ℕ, n ≤ i →
    ∀ v : Str, Q G U v ∧ v.length = len i → ¬ s[i]? = some v) ?_ fun G U _ ↦ by
        simp only [← h G U, ← lab_iff, forall_eq]
        exact exists_congr fun n ↦ forall₂_congr fun s hs ↦ (and_iff_right hs).symm
  uarith [hQ, primrec_len]

/-- The terms of the branch. -/
private theorem uar_term : UAr V fun G _ (p : ℕ × Str) ↦ ∃ s : Seq, Stem (dec G) s ∧
    s[p.1]? = some p.2 := by
  simp only [Stem, dec, Set.mem_ofPred_eq]
  uarith

/-! ### The branch -/

section Branch

variable {N : CTM.{u}} (h : IsGround V ι r U) (hVN : V ⊆ N.carrier) (hY : Y ∈ N.carrier)
  {H : Set ZFSet.{u}}

include h in
omit [TransitiveModel W] in
private theorem ar_point (hVN : V ⊆ W) (hl : l ∈ aleph1In V) :
    Ar (reals W) fun i ↦ ptX (U l) i = true :=
  ar_mem (S := {i | ptX (U l) i = true}) (hVN (h.ones_mem hl))

include h in
private theorem points_injective : Function.Injective (points V U) := by
  rintro ⟨a, ha⟩ ⟨b, hb⟩ he
  have ho := isOrdinal_aleph1In (M := V)
  rcases (ho.mem ha).mem_trichotomous (ho.mem hb) with hlt | rfl | hlt
  · exact (h.ptX_ne hb hlt he.symm).elim
  · rfl
  · exact (h.ptX_ne ha hlt he).elim

/-- Generic filters contain codes with a property which is dense and arithmetical in the code of a
stage. -/
private theorem exists_generic (hc : Catching V N.carrier U)
    (hH : IsGeneric (codePoset h hVN hY) H) (hl : l ∈ aleph1In V) {R : Set Seq → Prop}
    {R' : Set ℕ → Set ℕ → Prop} (hR : UAr N.carrier fun G U (_ : ℕ) ↦ R' G U)
    (hRR : ∀ G, R' G (U l) ↔ R (dec G))
    (hd : ∀ T, IsCode V U Y T → codeT.{u} T ∈ N.carrier → ∃ T' ⊆ T, IsCode V U Y T' ∧
      codeT.{u} T' ∈ N.carrier ∧ R T') : ∃ T, codeT T ∈ H ∧ R T := by
  obtain ⟨P, hP, hPR⟩ := hR.definable
  have hUl : U l ∈ reals N.carrier := hVN (h.real l hl).1
  have hUl' : natSet (U l) ∈ N.carrier := hUl
  have key {T : Set Seq} (hT : codeT.{u} T ∈ N.carrier) : P (codeT T) (natSet (U l)) ↔ R T := by
    rw [codeT, hPR _ _ (code_real hT) hUl, hRR, dec_code]
  have hP' {p : ZFSet.{u}} (hp : p ∈ (codePoset h hVN hY).P) :
      p ∈ N.carrier ∧ ∃ T, p = codeT T ∧ IsCode V U Y T := by
    obtain ⟨hpN, rfl | hT⟩ := (mem_codePoset h hVN hY hc).mp hp
    · exact ⟨hpN, _, rfl, isCode_fullTree⟩
    · exact ⟨hpN, hT⟩
  obtain ⟨p, hpH, hp⟩ := hH.meets_dense
    (ZFSet.sep (fun p ↦ P p (natSet (U l))) (codePoset h hVN hY).P)
    (sep_mem_of_definable (by zfdef [hP]) (codePoset h hVN hY).P_mem) fun p hp ↦ by
      obtain ⟨hpN, T, rfl, hT⟩ := hP' hp
      obtain ⟨T', hs, hT', hN, hR'⟩ := hd T hT hpN
      have hm := codeT_mem_codePoset h hVN hY hc hT' hN
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hm, (key hN).mpr hR'⟩,
        (codePoset_le h hVN hY).mpr ⟨hm, hp, codeT_subset.mpr hs⟩⟩
  obtain ⟨hp, hpR⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨hpN, T, rfl, -⟩ := hP' hp
  exact ⟨T, hpH, (key hpN).mp hpR⟩

/-- **The coding theorem.** In the extension by a generic filter for the coding poset there is a set
of natural numbers such that an ordinal `l` belongs to `Y` if and only if this set contains
infinitely many of the initial segments of the point with index `l`. -/
theorem exists_code (hc : Catching V N.carrier U) (hH : IsGeneric (codePoset h hVN hY) H) :
    ∃ B ∈ reals (N.extend _ hH).carrier, ∀ l ∈ aleph1In V,
      l ∈ Y ↔ ∀ n : ℕ, ∃ j ≥ n, encode (j, lab (ptX (U l)) j) ∈ B := by
  have hNE : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  have hgE : genericSet (codePoset h hVN hY) H ∈ (N.extend _ hH).carrier :=
    genericSet_mem_genericExtension _ hH.toIsFilter
  let 𝒢 : Set (Set Seq) := {T | codeT.{u} T ∈ H}
  have hcode {T : Set Seq} (hT : codeT.{u} T ∈ H) : codeT.{u} T ∈ N.carrier ∧ IsCode V U Y T := by
    obtain ⟨hN, he | ⟨T', he, hT'⟩⟩ := (mem_codePoset h hVN hY hc).mp (hH.subset hT)
    · exact ⟨hN, codeT_injective he ▸ isCode_fullTree⟩
    · exact ⟨hN, codeT_injective he ▸ hT'⟩
  have hform {p : ZFSet.{u}} (hp : p ∈ H) : ∃ R, p = codeT R := by
    obtain ⟨-, he | ⟨R, he, -⟩⟩ := (mem_codePoset h hVN hY hc).mp (hH.subset hp)
    exacts [⟨_, he⟩, ⟨_, he⟩]
  have hbranch := mem_iff_branch (𝒢 := 𝒢) (fun T hT ↦ (hcode hT).2)
    (fun T hT T' hT' ↦ by
      obtain ⟨p, hp, h1, h2⟩ := hH.directed hT hT'
      obtain ⟨R, rfl⟩ := hform hp
      exact ⟨R, hp, codeT_subset.mp ((codePoset_le h hVN hY).mp h1).2.2,
        codeT_subset.mp ((codePoset_le h hVN hY).mp h2).2.2⟩)
    (fun l hl n ↦ exists_generic h hVN hY hc hH l.property (uar_hit n) (fun _ ↦ Iff.rfl)
      fun T hT hN ↦ by
        obtain ⟨t, -, hn, ht⟩ := hT.exists_hit hl hT.root n
        exact ⟨_, restrict_subset, hT.restrict ht, restrict_mem hN _, t, hn, stem_restrict ht⟩)
    (fun l hl ↦ exists_generic h hVN hY hc hH l.property uar_miss (fun _ ↦ Iff.rfl)
      fun T hT hN ↦ by
        obtain ⟨n, hn⟩ := hT.exists_avoid arithClosed_reals
          (fun l ↦ ar_point h (fun _ h ↦ h) l.property) (points_injective h) hl
        exact ⟨avoid T (ptX (U l)) n, fun _ h ↦ And.left h, hn n le_rfl,
          avoid_mem hN (ar_point h hVN l.property) n, n, fun t ht ↦ ⟨ht, ht.2⟩⟩)
  have hreal {T : Set Seq} (hT : codeT.{u} T ∈ H) :
      {n | ∃ s ∈ T, encode s = n} ∈ reals (N.extend _ hH).carrier := hNE (hcode hT).1
  have h0 : natSet.{u} ∅ ∈ (N.extend _ hH).carrier := by
    have : natSet.{u} ∅ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hx)
      exact zfNat_mem_natSet.mp hx
    exact this ▸ empty_mem _
  obtain ⟨P, hP, hPR⟩ := uar_term (V := (N.extend _ hH).carrier)
  have hB : {n : ℕ | ∃ p : ℕ × Str, decode n = some p ∧ p ∈ branch 𝒢} ∈
      reals (N.extend _ hH).carrier := by
    refine mem_reals (P := fun x ↦ ∃ g ∈ genericSet (codePoset h hVN hY) H, P g (natSet ∅) x)
      (by zfdef [hP]) fun n ↦ ?_
    · constructor
      · rintro ⟨g, hg, hPg⟩
        have hgH := (mem_genericSet hH.subset).mp hg
        obtain ⟨T, rfl⟩ := hform hgH
        obtain ⟨p, hp, hs⟩ := (hPR _ _ (hreal hgH) h0 n).mp hPg
        rw [dec_code] at hs
        exact ⟨p, hp, T, hgH, hs⟩
      · rintro ⟨p, hp, T, hT, hs⟩
        refine ⟨_, (mem_genericSet hH.subset).mpr hT, (hPR _ _ (hreal hT) h0 n).mpr ⟨p, hp, ?_⟩⟩
        beta_reduce
        rwa [dec_code]
  refine ⟨_, hB, fun l hl ↦ (hbranch ⟨l, hl⟩).trans ?_⟩
  simp [points]

end Branch

end TopologyByExample.Forcing.RandomGuess
