/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FanGuides.Internal
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.Theorems.FanGuessing.Guided

/-!
# Finite words of countable ordinals

A word is a restricted graph of a path. Extending by arbitrary letters past the
domain recovers a representative of any coded word. The content of a local
function is independent of this choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Forcing.FanIteration.Decode

open TransitiveModel UniverseCode Filter
open _root_.TopologyByExample.Capturing.Guided
open OrdinalCombinatorics (OmegaOne)
open scoped Finset

/-- The universe of sets. -/
abbrev U := (Set.univ : Set ZFSet.{0})

/-- The alphabet. -/
abbrev A := aleph1In U

/-- The codes for countable ordinals. -/
abbrev W : UniverseCode OmegaOne A := ord (by simpa using aleph1In_univ.{0})

/-- A fallback value and a bound for all the indices of the dense tests. -/
def limitIndex : OmegaOne := W.decode ⟨ZFSet.omega, omega_mem_aleph1In⟩

theorem enc_limitIndex : W.enc limitIndex = ZFSet.omega := W.enc_decode _

open Classical in
/-- Read a letter, replacing any ill-formed code by the fallback. -/
def letter (x : ZFSet.{0}) : OmegaOne :=
  if h : x ∈ A then W.decode ⟨x, h⟩ else limitIndex

theorem enc_letter {x : ZFSet.{0}} (hx : x ∈ A) : W.enc (letter x) = x := by
  rw [letter, dite_eq_left hx]
  exact W.enc_decode _

open Classical in
/-- Read a natural number, replacing a non-natural by zero. -/
def number (x : ZFSet.{0}) : ℕ :=
  if h : x ∈ ZFSet.omega then nat.decode ⟨x, h⟩ else 0

theorem enc_number {x : ZFSet.{0}} (hx : x ∈ ZFSet.omega) : zfNat (number x) = x := by
  rw [number, dite_eq_left hx]
  exact nat.enc_decode _

theorem number_nat (n : ℕ) : number (zfNat n) = n :=
  zfNat_injective (enc_number (zfNat_mem_omega n))

/-- The graph of the first `n` letters. -/
def word (p : Path) (n : ℕ) : ZFSet.{0} := restrict (nat.graph W p) (zfNat n)

variable {p q : Path} {n m : ℕ}

theorem func_word (p : Path) (n : ℕ) : ZFSet.IsFunc (zfNat n) A (word p n) :=
  isFunc_restrict_of_subset (nat.isFunc_graph W p)
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n))

theorem word_mem (p : Path) (n : ℕ) : word p n ∈ finSeqs A :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, func_word p n⟩

theorem dom_word (p : Path) (n : ℕ) : dom (word p n) = zfNat n :=
  dom_eq_of_isFunc (func_word p n)

theorem apply_word {i : ℕ} (h : i < n) : apply (word p n) (zfNat i) = W.enc (p i) := by
  have hf := nat.isFunc_graph W p
  rw [word, apply_restrict (isFunction_of_isFunc hf) (by
    rw [dom_eq_of_isFunc hf]
    exact zfNat_mem_omega i) (zfNat_mem_iff.mpr h)]
  exact nat.apply_graph W p i

theorem apply_sub {s t X Y B : ZFSet.{0}} (hs : ZFSet.IsFunc X B s)
    (ht : ZFSet.IsFunc Y B t) (hst : s ⊆ t) {i : ZFSet.{0}} (hi : i ∈ X) :
    apply s i = apply t i :=
  (apply_eq_of_mem (isFunction_of_isFunc ht)
    (hst (pair_apply_mem (isFunction_of_isFunc hs) (by rwa [dom_eq_of_isFunc hs])))).symm

theorem prefix_of_sub (h : word p n ⊆ word q m) : n ≤ m ∧ Prefix n p q := by
  have hx := finSeqs_subset_dom_of_subset h
  rw [dom_word, dom_word, zfNat_subset_iff] at hx
  refine ⟨hx, fun i hi ↦ W.inj ?_⟩
  rw [← apply_word hi, ← apply_word (hi.trans_le hx)]
  exact apply_sub (func_word p n) (func_word q m) h (zfNat_mem_iff.mpr hi)

theorem sub_of_prefix (h : n ≤ m) (hp : Prefix n p q) : word p n ⊆ word q m := by
  intro z hz
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp ((func_word p n).1 hz)
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  have hi := zfNat_mem_iff.mp hx
  rw [← apply_eq_of_mem (isFunction_of_isFunc (func_word p n)) hz, apply_word hi, hp i hi,
    ← apply_word (hi.trans_le h)]
  exact pair_apply_mem (isFunction_of_isFunc (func_word q m)) (by
    rw [dom_word]
    exact zfNat_mem_iff.mpr (hi.trans_le h))

/-- An arbitrary continuation past the end of a coded word. -/
def extend (s : ZFSet.{0}) : Path := fun i ↦ letter (apply s (zfNat i))

theorem word_extend {s : ZFSet.{0}} (hs : ZFSet.IsFunc (zfNat n) A s) :
    word (extend s) n = s := by
  refine isFunc_ext (func_word _ _) hs fun x hx ↦ ?_
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp
    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
  rw [apply_word (zfNat_mem_iff.mp hx)]
  exact enc_letter (apply_mem_codomain hs hx)

theorem exists_word {s : ZFSet.{0}} (hs : s ∈ finSeqs A) : ∃ p n, word p n = s := by
  obtain ⟨l, hl, hs'⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hl
  exact ⟨extend s, n, word_extend hs'⟩

theorem local_extend {α : Type} {f : Path → ℕ → α} (hf : Local f) (p : Path) (n : ℕ) :
    f (extend (word p n)) (number (dom (word p n))) = f p n := by
  rw [dom_word, number_nat]
  have h : word (extend (word p n)) n ⊆ word p n := by
    rw [word_extend (func_word p n)]
  exact hf _ _ _ (prefix_of_sub h).2

end TopologyByExample.Forcing.FanIteration.Decode
