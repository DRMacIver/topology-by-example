/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyStage
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Atoms
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.SyntaxMove
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Supports of coded conditions

Let the conditions of a poset be hereditarily countable codes over an alphabet of labels and of
Cohen digits. The support of a condition consists of the labels and of the columns of the
digits occurring in it. If the automorphisms of the memory act on the conditions by renaming
atoms, these supports have all the properties needed for the localization of colours.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Memory V} {P : ForcingPoset V}
  {d A E B a i x z p n b ν : ZFSet.{u}}

/-- The digit at a column of the index i, a position n and a value b. -/
def digitAt (d i ν n b : ZFSet.{u}) : ZFSet.{u} :=
  digit d (ZFSet.pair (ZFSet.pair (ZFSet.pair i ν) n) b)

/-- The indices of the columns occurring in a code. -/
def codeIdx (D : Memory V) (d x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
    digitAt d i ν n b ∈ Syntax.support (alphabet d D.I D.L) x) D.I

/-- The labels occurring in a code. -/
def codeLab (D : Memory V) (d x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ label d a ∈ Syntax.support (alphabet d D.I D.L) x) D.L

theorem mem_codeIdx : i ∈ codeIdx D d x ↔ i ∈ D.I ∧ ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
    digitAt d i ν n b ∈ Syntax.support (alphabet d D.I D.L) x := ZFSet.mem_sep

theorem mem_codeLab : a ∈ codeLab D d x ↔
    a ∈ D.L ∧ label d a ∈ Syntax.support (alphabet d D.I D.L) x := ZFSet.mem_sep

theorem digitAt_injective (hd : ZFSet.IsOrdinal d) {i' ν' n' b' : ZFSet.{u}}
    (h : digitAt d i ν n b = digitAt d i' ν' n' b') : i = i' ∧ ν = ν' ∧ n = n' ∧ b = b' := by
  obtain ⟨h, hb⟩ := ZFSet.pair_inj.1 (digit_injective hd h)
  obtain ⟨h, hn⟩ := ZFSet.pair_inj.1 h
  obtain ⟨hi, hν⟩ := ZFSet.pair_inj.1 h
  exact ⟨hi, hν, hn, hb⟩

/-- Every atom is a label or a digit. -/
theorem atom_cases (hz : z ∈ alphabet d E B) : (∃ a ∈ B, z = label d a) ∨
    ∃ i ∈ E, ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2, z = digitAt d i ν n b := by
  rcases mem_alphabet.1 hz with ⟨a, ha, rfl⟩ | ⟨y, hy, rfl⟩
  · exact .inl ⟨a, ha, rfl⟩
  · obtain ⟨y₁, hy₁, b, hb, rfl⟩ := ZFSet.mem_prod.1 hy
    obtain ⟨y₂, hy₂, n, hn, rfl⟩ := ZFSet.mem_prod.1 hy₁
    obtain ⟨i, hi, ν, hν, rfl⟩ := ZFSet.mem_prod.1 hy₂
    exact .inr ⟨i, hi, ν, hν, n, hn, b, hb, rfl⟩

theorem digitAt_mem (hd : ZFSet.IsOrdinal d) : digitAt d i ν n b ∈ alphabet d E B ↔
    i ∈ E ∧ ν ∈ d ∧ n ∈ ZFSet.omega ∧ b ∈ zfNat 2 := by
  rw [digitAt, mem_digit hd, digits, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod,
    and_assoc, and_assoc]

/-- The atoms of a code lie in a smaller alphabet exactly when its labels and indices do. -/
theorem support_subset_iff (hd : ZFSet.IsOrdinal d) :
    Syntax.support (alphabet d D.I D.L) x ⊆ alphabet d E B ↔
      codeIdx D d x ⊆ E ∧ codeLab D d x ⊆ B := by
  constructor
  · intro h
    refine ⟨fun i hi ↦ ?_, fun a ha ↦ (mem_label hd).1 (h (mem_codeLab.1 ha).2)⟩
    obtain ⟨-, ν, -, n, -, b, -, hz⟩ := mem_codeIdx.1 hi
    exact ((digitAt_mem hd).1 (h hz)).1
  · rintro ⟨hi, hl⟩ z hz
    rcases atom_cases (Syntax.support_sub _ _ hz) with ⟨a, ha, rfl⟩ | ⟨i, hI, ν, hν, n, hn, b,
      hb, rfl⟩
    · exact (mem_label hd).2 (hl (mem_codeLab.2 ⟨ha, hz⟩))
    · exact (digitAt_mem hd).2 ⟨hi (mem_codeIdx.2 ⟨hI, ν, hν, n, hn, b, hb, hz⟩), hν, hn, hb⟩

theorem def_codeIdx (hdV : d ∈ V) (hA : alphabet d D.I D.L ∈ V) :
    Definable2 V fun x i ↦ i ∈ codeIdx D d x := by
  have hI := D.memI
  have h2 : zfNat.{u} 2 ∈ V := zfNat_mem 2
  have hw := omega_mem (M := V)
  have he : (fun x i ↦ i ∈ codeIdx D d x) = fun x i : ZFSet.{u} ↦ i ∈ D.I ∧
      ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2,
        digitAt d i ν n b ∈ Syntax.support (alphabet d D.I D.L) x := by
    funext x i
    exact propext mem_codeIdx
  rw [he]
  unfold digitAt digit mark
  zfdef
  exact Syntax.support_term hA (by zfdef)

theorem def_codeLab (hdV : d ∈ V) (hA : alphabet d D.I D.L ∈ V) :
    Definable2 V fun x a ↦ a ∈ codeLab D d x := by
  have hL := D.memL
  have he : (fun x a ↦ a ∈ codeLab D d x) = fun x a : ZFSet.{u} ↦ a ∈ D.L ∧
      label d a ∈ Syntax.support (alphabet d D.I D.L) x := by
    funext x a
    exact propext mem_codeLab
  rw [he]
  unfold label mark
  zfdef
  exact Syntax.support_term hA (by zfdef)

theorem codeIdx_mem (hdV : d ∈ V) (hA : alphabet d D.I D.L ∈ V) (hx : x ∈ V) :
    codeIdx D d x ∈ V := by
  rw [show codeIdx D d x = ZFSet.sep (fun i ↦ i ∈ codeIdx D d x) D.I from ZFSet.ext fun i ↦
    ((ZFSet.mem_sep).trans (and_iff_right_of_imp fun h ↦ (mem_codeIdx.1 h).1)).symm]
  exact sep_mem_of_definable (by zfdef [def_codeIdx hdV hA]) D.memI

theorem codeLab_mem (hdV : d ∈ V) (hA : alphabet d D.I D.L ∈ V) (hx : x ∈ V) :
    codeLab D d x ∈ V := by
  rw [show codeLab D d x = ZFSet.sep (fun a ↦ a ∈ codeLab D d x) D.L from ZFSet.ext fun a ↦
    ((ZFSet.mem_sep).trans (and_iff_right_of_imp fun h ↦ (mem_codeLab.1 h).1)).symm]
  exact sep_mem_of_definable (by zfdef [def_codeLab hdV hA]) D.memL

theorem codeIdx_countable (hd : ZFSet.IsOrdinal d) (hdV : d ∈ V)
    (hA : alphabet d D.I D.L ∈ V) (hx : x ∈ Syntax.W V (alphabet d D.I D.L)) :
    IsCountableIn V (codeIdx D d x) := by
  have hxV := trans (Syntax.W_mem hA) hx
  have h2 : zfNat.{u} 2 ∈ V := zfNat_mem 2
  refine isCountableIn_of_injective
    (codeIdx_mem hdV hA hxV)
    (Syntax.support_mem hA hxV) (Syntax.support_countable hA hx)
    (R := fun z i ↦ ∃ ν ∈ d, ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2, z = digitAt d i ν n b)
    (by unfold digitAt digit mark; zfdef) ?_ ?_
  · intro i hi
    obtain ⟨-, ν, hν, n, hn, b, hb, hz⟩ := mem_codeIdx.1 hi
    exact ⟨_, hz, ν, hν, n, hn, b, hb, rfl⟩
  · rintro z - i - i' - ⟨ν, -, n, -, b, -, rfl⟩ ⟨ν', -, n', -, b', -, h⟩
    exact (digitAt_injective hd h).1

theorem codeLab_countable (hd : ZFSet.IsOrdinal d) (hdV : d ∈ V)
    (hA : alphabet d D.I D.L ∈ V) (hx : x ∈ Syntax.W V (alphabet d D.I D.L)) :
    IsCountableIn V (codeLab D d x) := by
  have hxV := trans (Syntax.W_mem hA) hx
  refine isCountableIn_of_injective
    (codeLab_mem hdV hA hxV)
    (Syntax.support_mem hA hxV) (Syntax.support_countable hA hx)
    (R := fun z a ↦ z = label d a) (by unfold label mark; zfdef) ?_ ?_
  · intro a ha
    exact ⟨_, (mem_codeLab.1 ha).2, rfl⟩
  · rintro z - a - a' - rfl h
    exact label_injective hd h

/-- An action on the conditions which renames the atoms by the automorphisms of the memory. -/
structure Renaming (D : Memory V) (P : ForcingPoset V) (d : ZFSet.{u}) where
  /-- The action on atoms. -/
  atom : Memory.Aut D → ZFSet.{u} → ZFSet.{u}
  /-- Countable pieces of the action on atoms belong to the ground model. -/
  isLocal : ∀ e, Syntax.Local V (alphabet d D.I D.L) (atom e)
  /-- Labels are renamed. -/
  label : ∀ e, ∀ a ∈ D.L, atom e (label d a) = Atoms.label d (e.b a)
  /-- The index of a digit is renamed. -/
  bit : ∀ e, ∀ i ∈ D.I, ∀ ν ∈ d, ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
    atom e (digitAt d i ν n b) = digitAt d (e.i i) ν n b
  /-- The action on conditions. -/
  act : Memory.Aut D → Outer P
  /-- Conditions are moved by renaming their atoms. -/
  act_eq : ∀ e, ∀ p ∈ P.P, (act e).fn p = Syntax.move (alphabet d D.I D.L) (atom e) p

namespace Renaming

variable (R : Renaming D P d)

theorem atom_mem (hd : ZFSet.IsOrdinal d) (e : Memory.Aut D) :
    ∀ z ∈ alphabet d D.I D.L, R.atom e z ∈ alphabet d D.I D.L := by
  intro z hz
  rcases atom_cases hz with ⟨a, ha, rfl⟩ | ⟨i, hi, ν, hν, n, hn, b, hb, rfl⟩
  · rw [R.label e a ha, mem_label hd]
    exact (e.b_mem a).2 ha
  · rw [R.bit e i hi ν hν n hn b hb, digitAt_mem hd]
    exact ⟨(e.i_mem i).2 hi, hν, hn, hb⟩

/-- Coded conditions have countable supports on which the automorphisms act. -/
def supported (hd : ZFSet.IsOrdinal d) (hdV : d ∈ V) (hA : alphabet d D.I D.L ∈ V)
    (hl : Syntax.Large V (alphabet d D.I D.L)) (hP : P.P ⊆ Syntax.W V (alphabet d D.I D.L)) :
    Supported D P where
  idx := codeIdx D d
  lab := codeLab D d
  def_idx := def_codeIdx hdV hA
  def_lab := def_codeLab hdV hA
  idx_sub _ _ := ZFSet.sep_subset
  lab_sub _ _ := ZFSet.sep_subset
  idx_count _ hp := codeIdx_countable hd hdV hA (hP hp)
  lab_count _ hp := codeLab_countable hd hdV hA (hP hp)
  act := R.act
  idx_act e p hp x := by
    have him {t} := (R.isLocal e).support_image (t := t) hA hl (R.atom_mem hd e) (hP hp)
    rw [R.act_eq e p hp]
    constructor
    · intro hx
      obtain ⟨-, ν, -, n, -, b, -, hz⟩ := mem_codeIdx.1 hx
      obtain ⟨z, hz, he⟩ := him.1 hz
      rcases atom_cases (Syntax.support_sub _ _ hz) with ⟨a, ha, rfl⟩ | ⟨i, hi, ν', hν, n', hn, b',
        hb, rfl⟩
      · rw [R.label e a ha] at he
        exact (label_ne_digit hd he.symm).elim
      · rw [R.bit e i hi ν' hν n' hn b' hb] at he
        exact ⟨i, mem_codeIdx.2 ⟨hi, ν', hν, n', hn, b', hb, hz⟩, (digitAt_injective hd he).1.symm⟩
    · rintro ⟨i, hi, rfl⟩
      obtain ⟨hI, ν, hν, n, hn, b, hb, hz⟩ := mem_codeIdx.1 hi
      exact mem_codeIdx.2 ⟨(e.i_mem i).2 hI, ν, hν, n, hn, b, hb,
        him.2 ⟨_, hz, (R.bit e i hI ν hν n hn b hb).symm⟩⟩
  lab_act e p hp a := by
    have him {t} := (R.isLocal e).support_image (t := t) hA hl (R.atom_mem hd e) (hP hp)
    rw [R.act_eq e p hp]
    constructor
    · intro hx
      obtain ⟨z, hz, he⟩ := him.1 (mem_codeLab.1 hx).2
      rcases atom_cases (Syntax.support_sub _ _ hz) with ⟨a', ha, rfl⟩ | ⟨i, hi, ν, hν, n, hn, b,
        hb, rfl⟩
      · rw [R.label e a' ha] at he
        exact ⟨a', mem_codeLab.2 ⟨ha, hz⟩, (label_injective hd he).symm⟩
      · rw [R.bit e i hi ν hν n hn b hb] at he
        exact (label_ne_digit hd he).elim
    · rintro ⟨b, hb, rfl⟩
      obtain ⟨hL, hz⟩ := mem_codeLab.1 hb
      exact mem_codeLab.2 ⟨(e.b_mem b).2 hL, him.2 ⟨_, hz, (R.label e b hL).symm⟩⟩
  fix e p hp hi hb := by
    rw [R.act_eq e p hp]
    refine Syntax.move_fixed fun z hz ↦ ?_
    rcases atom_cases (Syntax.support_sub _ _ hz) with ⟨a, ha, rfl⟩ | ⟨i, hI, ν, hν, n, hn, b,
      hb', rfl⟩
    · rw [R.label e a ha, hb a (mem_codeLab.2 ⟨ha, hz⟩)]
    · rw [R.bit e i hI ν hν n hn b hb',
        hi i (mem_codeIdx.2 ⟨hI, ν, hν, n, hn, b, hb', hz⟩)]

/-- The conditions supported in given sets of indices and labels are those whose atoms lie in
the corresponding alphabet. -/
theorem mem_supported_on (hd : ZFSet.IsOrdinal d) (hdV : d ∈ V)
    (hA : alphabet d D.I D.L ∈ V) (hl : Syntax.Large V (alphabet d D.I D.L))
    (hP : P.P ⊆ Syntax.W V (alphabet d D.I D.L)) :
    p ∈ (R.supported hd hdV hA hl hP).on E B ↔
      p ∈ P.P ∧ Syntax.support (alphabet d D.I D.L) p ⊆ alphabet d E B := by
  rw [Supported.mem_on, support_subset_iff hd]
  rfl

end Renaming

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
