/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealMixed
public import TopologyByExample.Forcing.FilterLaver.StepDecode
public import TopologyByExample.Forcing.PartitionForcing.Different.Copy
import TopologyByExample.Forcing.Layer026

/-!
# Conditions of coideal Laver forcing as sets of finite sequences

A condition of Laver forcing relative to a family of coideals is a pair of a finite sequence `s`
and a set `F` of permitted terms. We code it by a set of finite sequences: for a sequence `a`,
whose values are the values of `s` at the odd places, we take the one-term extensions of `a` by
the numbers which code the pairs of `s` and the members of `F`. The values common to all members
of the code are then those of `s` at the odd places. The poset of the codes is isomorphic to the
forcing.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias ProperIteration CoidealTree ProperPreservation
open PartitionForcing.Different (Copy)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J a s t w w' x y z F G n k l : ZFSet.{u}}

/-- The set of the pairs of a finite sequence and a number. -/
noncomputable abbrev full : ZFSet.{u} := ZFSet.prod (finSeqs ZFSet.omega) ZFSet.omega

/-- The set `J` relates each pair of a finite sequence `s` and a member of `full` to a one-term
extension of a sequence with the values which `s` has at the odd places. -/
structure IsCoding (J : ZFSet.{u}) : Prop where
  /-- Every pair has a code. -/
  total : ∀ s ∈ finSeqs ZFSet.omega, ∀ z ∈ full, ∃ t, ZFSet.pair (ZFSet.pair s z) t ∈ J
  /-- The pair is determined by the code. -/
  inj : ∀ w w' t, ZFSet.pair w t ∈ J → ZFSet.pair w' t ∈ J → w = w'
  /-- The codes are extensions of one sequence. -/
  shape : ∀ s ∈ finSeqs ZFSet.omega, ∃ a ∈ finSeqs ZFSet.omega,
    (∀ n, (∃ k ∈ ZFSet.omega, ZFSet.pair k n ∈ a) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ZFSet.pair i n ∈ s) ∧
    ∀ z t, ZFSet.pair (ZFSet.pair s z) t ∈ J → ∃ k ∈ ZFSet.omega, k ≠ ∅ ∧ t = snoc a k

omit [TransitiveModel N] in
private theorem dom_mem (hs : s ∈ finSeqs ZFSet.omega) (h : ZFSet.pair k n ∈ s) :
    k ∈ ZFSet.omega :=
  isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hs) (mem_dom.mpr ⟨n, h⟩)

/-- The values at the odd places form a finite sequence. -/
private theorem exists_odd (hs : s ∈ finSeqs ZFSet.omega) : ∃ a ∈ finSeqs ZFSet.omega,
    ∀ n ∈ ZFSet.omega, (∃ k ∈ ZFSet.omega, ZFSet.pair k n ∈ a) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ZFSet.pair i n ∈ s := by
  refine seq_induction empty_mem_finSeqs_omega (P := fun s ↦ ∃ a ∈ finSeqs ZFSet.omega,
    ∀ n ∈ ZFSet.omega, (∃ k ∈ ZFSet.omega, ZFSet.pair k n ∈ a) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ZFSet.pair i n ∈ s) ?_ (fun t ht _ k hk ih ↦ ?_) hs
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  · exact ⟨∅, empty_mem_finSeqs_omega, fun n _ ↦ ⟨fun ⟨_, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim,
      fun ⟨_, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  · obtain ⟨a, ha, h⟩ := ih
    by_cases hd : dom t ∈ evens ZFSet.omega
    · refine ⟨a, ha, fun n hn ↦ (h n hn).trans (exists_congr fun i ↦ and_congr_right fun hi ↦
        (mem_snoc.trans (or_iff_right fun he ↦ ?_)).symm)⟩
      exact (ZFSet.mem_sdiff.mp hi).2 ((ZFSet.pair_inj.mp he).1 ▸ hd)
    · refine ⟨snoc a k, snoc_mem_finSeqs ha hk, fun n hn ↦ ?_⟩
      have h := h n hn
      constructor
      · rintro ⟨i, hi, h1⟩
        rcases mem_snoc.mp h1 with h1 | h1
        · exact ⟨dom t, ZFSet.mem_sdiff.mpr ⟨finSeqs_dom_mem_omega ht, hd⟩,
            mem_snoc.mpr (.inl ((ZFSet.pair_inj.mp h1).2 ▸ rfl))⟩
        · obtain ⟨i, hi, h1⟩ := h.mp ⟨i, hi, h1⟩
          exact ⟨i, hi, mem_snoc.mpr (.inr h1)⟩
      · rintro ⟨i, hi, h1⟩
        rcases mem_snoc.mp h1 with h1 | h1
        · exact ⟨dom a, finSeqs_dom_mem_omega ha,
            mem_snoc.mpr (.inl ((ZFSet.pair_inj.mp h1).2 ▸ rfl))⟩
        · obtain ⟨i, hi, h1⟩ := h.mpr ⟨i, hi, h1⟩
          exact ⟨i, hi, mem_snoc.mpr (.inr h1)⟩

/-- The last term of an extension is determined. -/
theorem snoc_last_inj (hs : s ∈ finSeqs ZFSet.omega) (hk : k ∈ ZFSet.omega)
    (h : snoc s k = snoc s l) : k = l := by
  have h1 : ZFSet.pair (dom s) l ∈ snoc s k := h ▸ mem_snoc.mpr (.inl rfl)
  exact (finSeqs_isFunction (snoc_mem_finSeqs hs hk)).2 _ _ _ (mem_snoc.mpr (.inl rfl)) h1

variable (N) in
/-- Every model contains a coding. -/
theorem exists_isCoding : ∃ J ∈ N, IsCoding J := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO : ZFSet.omega.{u} \ evens ZFSet.omega ∈ N := sdiff_mem omega_mem (evens_mem omega_mem)
  obtain ⟨f, hf, hff, hfa⟩ := Singular.select_rel (M := N) hFS hFS
    (R := fun s a ↦ ∀ n ∈ ZFSet.omega, (∃ k ∈ ZFSet.omega, ZFSet.pair k n ∈ a) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ZFSet.pair i n ∈ s) (by zfdef)
        fun s hs ↦ exists_odd hs
  have hfu : full.{u} ∈ N := prod_mem hFS hw
  have hW := prod_mem hFS hfu
  obtain ⟨j, hj, hji⟩ := isCountableIn_prod hFS hfu isCountableIn_finSeqs_omega
    (isCountableIn_prod hFS hw isCountableIn_finSeqs_omega (hasInjectionIn_refl hw))
  have hfi := isFunction_of_isFunc hff
  let R (w t : ZFSet.{u}) : Prop := ∃ s ∈ finSeqs ZFSet.omega, ∃ z ∈ full, w = ZFSet.pair s z ∧
    ∃ a ∈ finSeqs ZFSet.omega, ZFSet.pair s a ∈ f ∧ ∃ k ∈ ZFSet.omega, ZFSet.pair w k ∈ j ∧
      ∃ l ∈ ZFSet.omega, l = insert k k ∧ t = snoc a l
  have hsn : Definable3 N fun y t d ↦ y = snoc t d := (PureDelta0.isSnoc 1 2 0).toDefinablePred
  have hR : Definable2 N R := by
    unfold R
    zfdef [hsn]
  have hmem {w t} : ZFSet.pair w t ∈ ZFSet.pairSep R (ZFSet.prod (finSeqs ZFSet.omega) full)
      (finSeqs ZFSet.omega) ↔ R w t := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · obtain ⟨s, hs, z, hz, rfl, a, ha, -, k, hk, -, l, hl, -, rfl⟩ := id h
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩, _, snoc_mem_finSeqs ha hl, rfl, h⟩
  refine ⟨_, pairSep_mem hR hW hFS, fun s hs z hz ↦ ?_, fun w w' t h h' ↦ ?_, fun s hs ↦ ?_⟩
  · obtain ⟨k, hk⟩ := (hji.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩)).exists
    obtain ⟨a, ha⟩ := (hff.2 s hs).exists
    have hkw := (ZFSet.pair_mem_prod.mp (hji.1.1 hk)).2
    exact ⟨_, hmem.mpr ⟨s, hs, z, hz, rfl, a, (ZFSet.pair_mem_prod.mp (hff.1 ha)).2, ha, k, hkw,
      hk, _, ZFSet.omega_succ hkw, rfl, rfl⟩⟩
  · obtain ⟨s, hs, z, hz, rfl, a, ha, -, k, hk, hkj, l, hl, rfl, he⟩ := hmem.mp h
    obtain ⟨s', hs', z', hz', rfl, a', ha', -, k', hk', hkj', l', hl', rfl, he'⟩ := hmem.mp h'
    have h1 := he.symm.trans he'
    obtain rfl := snoc_stem_inj ha ha' hl hl' h1
    have h2 := snoc_last_inj ha hl h1
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨m', rfl⟩ := mem_omega_iff.mp hk'
    obtain rfl : m = m' := Nat.succ_injective (zfNat_injective h2)
    exact hji.2 _ (ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩) _ (ZFSet.pair_mem_prod.mpr ⟨hs', hz'⟩) _
      (zfNat_mem_omega m) hkj hkj'
  · obtain ⟨a, ha⟩ := (hff.2 s hs).exists
    have haF := (ZFSet.pair_mem_prod.mp (hff.1 ha)).2
    refine ⟨a, haF, fun n ↦ ?_, fun z t h ↦ ?_⟩
    · by_cases hn : n ∈ ZFSet.omega
      · exact hfa _ _ ha n hn
      · exact ⟨fun ⟨k, _, h⟩ ↦ (hn (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom haF).1 h)).2).elim,
          fun ⟨k, _, h⟩ ↦ (hn (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hs).1 h)).2).elim⟩
    · obtain ⟨s', hs', z', hz', he, a', ha', h1, k, hk, hkj, l, hl, rfl, rfl⟩ := hmem.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hfi.2 _ _ _ ha h1
      exact ⟨_, hl, fun h ↦
        ZFSet.notMem_empty k (h ▸ ZFSet.mem_insert k k), rfl⟩

/-! ### The codes of the conditions -/

/-- The code of a condition different from the greatest one. -/
noncomputable def enc (J s F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ z ∈ F, ZFSet.pair (ZFSet.pair s z) t ∈ J) (finSeqs ZFSet.omega)

/-- The set `x` is the code of the condition `(s, F)`. -/
def IsCode (J s F x : ZFSet.{u}) : Prop :=
  (s = ∅ ∧ F = full ∧ x = code ∅ ZFSet.omega) ∨ (¬ (s = ∅ ∧ F = full) ∧ x = enc J s F)

omit [TransitiveModel N] in
/-- The members of a code. -/
theorem mem_enc (hJ : IsCoding J) (hs : s ∈ finSeqs ZFSet.omega) :
    t ∈ enc J s F ↔ ∃ z ∈ F, ZFSet.pair (ZFSet.pair s z) t ∈ J := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨z, -, h⟩
  obtain ⟨a, ha, -, h'⟩ := hJ.shape s hs
  obtain ⟨k, hk, -, rfl⟩ := h' z t h
  exact snoc_mem_finSeqs ha hk

/-- The code is a definable set. -/
theorem definable_isCode (hJ : J ∈ N) :
    Definable2 N fun p x ↦ ∃ s F, p = ZFSet.pair s F ∧ IsCode J s F x := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hfu : full.{u} ∈ N := prod_mem hFS omega_mem
  have hc : code ∅ ZFSet.omega.{u} ∈ N := code_mem (empty_mem _) omega_mem
  have he := empty_mem N
  have h : Definable2 N fun p x ↦ ∃ s ∈ N, ∃ F ∈ N, p = ZFSet.pair s F ∧
      ((s = ∅ ∧ F = full ∧ x = code ∅ ZFSet.omega) ∨ (¬ (s = ∅ ∧ F = full) ∧
        x ⊆ finSeqs ZFSet.omega ∧ (∀ t ∈ finSeqs ZFSet.omega,
          t ∈ x ↔ ∃ z ∈ F, ZFSet.pair (ZFSet.pair s z) t ∈ J))) := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  have key (s F x : ZFSet.{u}) : (x ⊆ finSeqs ZFSet.omega ∧ (∀ t ∈ finSeqs ZFSet.omega,
      t ∈ x ↔ ∃ z ∈ F, ZFSet.pair (ZFSet.pair s z) t ∈ J)) ↔ x = enc J s F := by
    constructor
    · rintro ⟨h1, h2⟩
      ext t
      exact ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨h1 h, (h2 t (h1 h)).mp h⟩, fun h ↦
        (h2 t (ZFSet.mem_sep.mp h).1).mpr (ZFSet.mem_sep.mp h).2⟩
    · rintro rfl
      exact ⟨ZFSet.sep_subset, fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩
  simp only [key]
  constructor
  · rintro ⟨s, -, F, -, h⟩
    exact ⟨s, F, h⟩
  · rintro ⟨s, F, h, h'⟩
    obtain ⟨h1, h2⟩ := pair_parts (h ▸ hρ 0)
    exact ⟨s, h1, F, h2, h, h'⟩

/-- Codes belong to the model. -/
theorem enc_mem (hJ : J ∈ N) (hs : s ∈ N) (hF : F ∈ N) : enc J s F ∈ N :=
  sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem omega_mem)

omit [TransitiveModel N] in
/-- Every condition has one code. -/
theorem existsUnique_isCode : ∃! x, IsCode J s F x := by
  by_cases h : s = ∅ ∧ F = full
  · exact ⟨_, .inl ⟨h.1, h.2, rfl⟩, fun y hy ↦ hy.elim (·.2.2) fun h' ↦ (h'.1 h).elim⟩
  · exact ⟨_, .inr ⟨h, rfl⟩, fun y hy ↦ hy.elim (fun h' ↦ (h ⟨h'.1, h'.2.1⟩).elim) (·.2)⟩

omit [TransitiveModel N] in
/-- The members of a code are finite sequences. -/
theorem IsCode.subset (h : IsCode J s F x) : x ⊆ finSeqs ZFSet.omega := by
  rcases h with ⟨-, -, rfl⟩ | ⟨-, rfl⟩
  exacts [ZFSet.sep_subset, ZFSet.sep_subset]

variable {C : ZFSet.{u}} {hC : Family N C}

omit [TransitiveModel N] in
/-- A condition permits different terms. -/
theorem body_nonempty (hC : Family N C) (hF : Body N C F) : ∃ z ∈ F, ∃ z' ∈ F, z ≠ z' := by
  have h := hF.part ∅ empty_mem_finSeqs_omega
  have hi := (hC.coideal ∅ empty_mem_finSeqs_omega).inf _ h
  obtain ⟨k, hk, -⟩ := hi.2 ∅ ZFSet.omega_zero
  obtain ⟨l, hl, hkl⟩ := hi.2 k (hi.1 hk)
  refine ⟨_, mem_sec.mp hk, _, mem_sec.mp hl, fun he ↦ ?_⟩
  obtain rfl := (ZFSet.pair_inj.mp he).2
  exact ZFSet.mem_irrefl _ hkl

/-- The code of the greatest condition is not the code of another condition. -/
theorem enc_ne (hJ : IsCoding J) (hs : s ∈ finSeqs ZFSet.omega) :
    enc J s F ≠ code ∅ ZFSet.omega := fun h ↦ by
  have h0 : snoc ∅ ∅ ∈ enc J s F := h ▸ (mem_code empty_mem_finSeqs_omega fun _ h ↦ h).mpr
    ⟨∅, ZFSet.omega_zero, rfl⟩
  obtain ⟨z, -, h1⟩ := (mem_enc hJ hs).mp h0
  obtain ⟨a, ha, -, h2⟩ := hJ.shape s hs
  obtain ⟨k, hk, hk0, he⟩ := h2 z _ h1
  obtain rfl := snoc_stem_inj empty_mem_finSeqs_omega ha ZFSet.omega_zero hk he
  exact hk0 (snoc_last_inj ha ZFSet.omega_zero he).symm

omit [TransitiveModel N] in
/-- A condition is determined by its code. -/
theorem IsCode.inj (hC : Family N C) (hJ : IsCoding J) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (hF : Body N C F) (hG : Body N C G) (h : IsCode J s F x)
    (h' : IsCode J t G x) : s = t ∧ F = G := by
  rcases h with ⟨h1, h2, h3⟩ | ⟨-, h3⟩ <;> rcases h' with ⟨h1', h2', h3'⟩ | ⟨-, h3'⟩
  · exact ⟨h1.trans h1'.symm, h2.trans h2'.symm⟩
  · exact (enc_ne hJ ht (h3'.symm.trans h3)).elim
  · exact (enc_ne hJ hs (h3.symm.trans h3')).elim
  · have he := h3.symm.trans h3'
    have key {s t F G : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) (ht : t ∈ finSeqs ZFSet.omega)
        (hF : Body N C F) (he : enc J s F = enc J t G) {z} (hz : z ∈ F) : s = t ∧ z ∈ G := by
      obtain ⟨x, hx⟩ := hJ.total s hs z (hF.sub hz)
      obtain ⟨z', hz', hx'⟩ := (mem_enc hJ ht).mp (he ▸ (mem_enc hJ hs).mpr ⟨z, hz, hx⟩)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hJ.inj _ _ _ hx hx')
      exact ⟨rfl, hz'⟩
    obtain ⟨z, hz, -⟩ := body_nonempty hC hF
    exact ⟨(key hs ht hF he hz).1, ZFSet.ext fun z ↦ ⟨fun h ↦ (key hs ht hF he h).2, fun h ↦
      (key ht hs hG he.symm h).2⟩⟩

omit [TransitiveModel N] in
/-- The values common to all members of the code of `(s, F)` are those of `s` at odd places. -/
theorem IsCode.common (hC : Family N C) (hJ : IsCoding J) (hs : s ∈ finSeqs ZFSet.omega)
    (hF : Body N C F) (h : IsCode J s F x) : (∃ k ∈ ZFSet.omega, ∀ t ∈ x, ZFSet.pair k n ∈ t) ↔
      ∃ i ∈ ZFSet.omega \ evens ZFSet.omega, ZFSet.pair i n ∈ s := by
  rcases h with ⟨rfl, -, rfl⟩ | ⟨-, rfl⟩
  · refine ⟨fun ⟨k, _, h⟩ ↦ ?_, fun ⟨_, _, h⟩ ↦ (ZFSet.notMem_empty _ h).elim⟩
    have h1 {l : ZFSet.{u}} (hl : l ∈ ZFSet.omega) : n = l := by
      have := h _ ((mem_code empty_mem_finSeqs_omega fun _ h ↦ h).mpr ⟨l, hl, rfl⟩)
      exact (ZFSet.pair_inj.mp ((mem_snoc.mp this).resolve_right (ZFSet.notMem_empty _))).2
    have h2 := (h1 (zfNat_mem_omega 0)).symm.trans (h1 (zfNat_mem_omega 1))
    exact absurd (zfNat_injective h2) (by decide)
  · obtain ⟨a, ha, h1, h2⟩ := hJ.shape s hs
    refine Iff.trans ⟨fun ⟨k, hk, h⟩ ↦ ⟨k, hk, ?_⟩, fun ⟨k, hk, h⟩ ↦ ⟨k, hk, fun t ht ↦ ?_⟩⟩ (h1 n)
    · obtain ⟨z, hz, z', hz', hne⟩ := body_nonempty hC hF
      obtain ⟨t, ht⟩ := hJ.total s hs z (hF.sub hz)
      obtain ⟨t', ht'⟩ := hJ.total s hs z' (hF.sub hz')
      obtain ⟨l, hl, -, rfl⟩ := h2 z t ht
      obtain ⟨l', hl', -, rfl⟩ := h2 z' t' ht'
      rcases mem_snoc.mp (h _ ((mem_enc hJ hs).mpr ⟨z, hz, ht⟩)) with h3 | h3
      · rcases mem_snoc.mp (h _ ((mem_enc hJ hs).mpr ⟨z', hz', ht'⟩)) with h4 | h4
        · obtain rfl := (ZFSet.pair_inj.mp h3).2.symm.trans (ZFSet.pair_inj.mp h4).2
          exact (hne (ZFSet.pair_inj.mp (hJ.inj _ _ _ ht ht')).2).elim
        · exact h4
      · exact h3
    · obtain ⟨z, -, hz⟩ := (mem_enc hJ hs).mp ht
      obtain ⟨l, -, -, rfl⟩ := h2 z t hz
      exact subset_snoc _ _ h

end TopologyByExample.Forcing.FilterLaver.Iteration
