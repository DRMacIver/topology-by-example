/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsRouteModel
public import TopologyByExample.OpenProblems.Resolved.TowerPathsCertified
import all TopologyByExample.OpenProblems.Resolved.TowerPathsDecode

/-!
# Decoding finite paths

Read a code as a finite set of labels in increasing order. The
active walks use each label only finitely often.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.MaximalTraces

open Set Forcing Forcing.Dow.IntervalOrder Forcing.UniverseCode


open Forcing.Dow.Walk

/-- An ordered walk is either below a given cut or crosses it in one step. -/
@[expose] def Aligned (A : OmegaOne → Set ℕ) (S : Set ℕ) (x : OmegaOne) : Prop :=
  (∃ b ∈ S, ∀ n ∈ S, (n ∈ A x ↔ n < b) ∧ (n ∈ A (Order.succ x) ↔ n ≤ b)) ∨
    S ⊆ A x ∧ S ⊆ A (Order.succ x)

/-- The walks and the maximal trace on their codes. -/
structure Walks (A : OmegaOne → Set ℕ) where
  /-- The active codes. -/
  C : Set ℕ
  /-- The finite sets of labels. -/
  W : ℕ → Set ℕ
  /-- Every walk is finite. -/
  finite : ∀ k, (W k).Finite
  /-- Each label occurs on only finitely many active walks. -/
  high : ∀ n, {k | k ∈ C ∧ n ∈ W k}.Finite
  /-- The alignment condition is eventually exact at each fixed coordinate. -/
  good : ∀ x, {k | k ∈ C ∧ ¬ Aligned A (W k) x}.Finite
  /-- The walks entirely contained in a level form a maximal trace on codes. -/
  maximal : MaximalOn (fun x ↦ {k | W k ⊆ A x}) C

namespace Read

private theorem succ_code (x : OmegaOne) :
    ordinalCode (Order.succ x) = insert (ordinalCode x) (ordinalCode x) := by
  have hi := (spaceOmegaOneIso x).property
  have hj := (spaceOmegaOneIso (Order.succ x)).property
  ext z
  constructor
  · intro hz
    obtain ⟨y, rfl⟩ := exists_spaceOmegaOneIso_eq (isOrdinal_aleph1In.isTransitive _ hj hz)
    rcases (Order.lt_succ_iff.mp (spaceOmegaOneIso_mem_iff.mp hz)).eq_or_lt with rfl | hy
    exacts [ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ (spaceOmegaOneIso_mem_iff.mpr hy)]
  intro hz
  have h := spaceOmegaOneIso_mem_iff.mpr (Order.lt_succ x)
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [h, (isOrdinal_aleph1In.mem hj).isTransitive _ h hz]

private def path (W : ZFSet.{0}) (k : ℕ) : Set ℕ :=
  {n | ZFSet.pair (nat.enc k) (nat.enc n) ∈ W}

private theorem below {W T : ZFSet.{0}} {k : ℕ} {x : OmegaOne} :
    Low ZFSet.omega T W (nat.enc k) (ordinalCode x) ↔ path W k ⊆ levels T x :=
  nat.all_iff.trans Iff.rfl

private theorem aligned {W T : ZFSet.{0}} {k : ℕ} {x : OmegaOne}
    (h : Good ZFSet.omega T W (nat.enc k) (ordinalCode x) (ordinalCode (Order.succ x))) :
    Aligned (levels T) (path W k) x := by
  rcases h with ⟨b, hb, hbk, hh⟩ | h
  · obtain ⟨m, rfl⟩ := (nat.mem_iff b).mp hb
    refine .inl ⟨m, hbk, fun n hn ↦ ?_⟩
    obtain ⟨h₁, h₂⟩ := hh _ (nat.mem n) hn
    exact ⟨h₁.trans zfNat_mem_iff, h₂.trans
      ((or_congr zfNat_mem_iff nat.inj.eq_iff).trans (le_iff_lt_or_eq).symm)⟩
  exact .inr ⟨below.mp h.1, below.mp h.2⟩

/-- Reading the walk relation and its selected codes in the universe. -/
theorem walks {T : ZFSet.{0}} (h : Routes Set.univ ZFSet.omega O T) :
    Nonempty (Walks (levels T)) := by
  obtain ⟨W, -, C, -, -, hf, hh, hg, he, hu⟩ := h
  refine ⟨⟨{k | nat.enc k ∈ C}, path W, fun k ↦ ?_, fun n ↦ ?_, fun x ↦ ?_, ?_⟩⟩
  · obtain ⟨m, hm, h⟩ := hf _ (nat.mem k)
    obtain ⟨n, rfl⟩ := (nat.mem_iff m).mp hm
    exact (Set.finite_Iio n).subset fun a ha ↦ zfNat_mem_iff.mp (h _ (nat.mem a) ha)
  · obtain ⟨b, hb, h⟩ := hh _ (nat.mem n)
    obtain ⟨r, rfl⟩ := (nat.mem_iff b).mp hb
    refine (Set.finite_Iic r).subset fun k hk ↦ mem_Iic.mpr <| le_of_not_gt fun hrk ↦ ?_
    exact ZFSet.mem_irrefl _ (h _ hk.1 (zfNat_mem_iff.mpr hrk) _ (nat.mem n) hk.2)
  · obtain ⟨b, hb, h⟩ := hg _ (spaceOmegaOneIso x).property _
      (spaceOmegaOneIso (Order.succ x)).property (succ_code x)
    obtain ⟨r, rfl⟩ := (nat.mem_iff b).mp hb
    exact (Set.finite_Iic r).subset fun k hk ↦ mem_Iic.mpr <| le_of_not_gt fun hrk ↦
      hk.2 (aligned (h _ hk.1 (zfNat_mem_iff.mpr hrk)))
  constructor
  · intro i
    have inf := (often (fun k ↦ k ∈ C ∧ ¬ Low ZFSet.omega T W k (ordinalCode i))).mp
      (he _ (spaceOmegaOneIso i).property)
    refine Set.Infinite.mono ?_ inf
    exact fun k hk ↦ ⟨hk.1, fun h ↦ hk.2 (below.mpr h)⟩
  intro X hx hi
  have sub : nat.subsetCode X ⊆ C := by
    intro z hz
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hz
    exact hx hn
  have hX : {k | nat.enc k ∈ nat.subsetCode X} = X := Set.ext fun _ ↦ nat.enc_mem
  obtain ⟨i, hi, hi'⟩ := hu _ (mem_univ _) sub
    ((often (· ∈ nat.subsetCode X)).mpr (hX.symm ▸ hi))
  obtain ⟨x, rfl⟩ := exists_spaceOmegaOneIso_eq hi
  have inf := (often (fun k ↦ k ∈ nat.subsetCode X ∧
    Low ZFSet.omega T W k (ordinalCode x))).mp hi'
  refine ⟨x, Set.Infinite.mono ?_ inf⟩
  exact fun k hk ↦ ⟨nat.enc_mem.mp hk.1, below.mp hk.2⟩

end Read

end TopologyByExample.OpenProblems.Resolved.MaximalTraces
