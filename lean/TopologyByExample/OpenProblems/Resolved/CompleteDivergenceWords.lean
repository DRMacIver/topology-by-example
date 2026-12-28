/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceModel
public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceSplit
public import TopologyByExample.Forcing.MeasuredQSet.Codes

/-!
# Reading and extending the coded lists

For the list presentation of A. Dow's *Compact C-closed spaces need not be sequential*,
identify the codes in the generic filter with finite lists of level or singleton tests.
Every legal suffix can be added while retaining all earlier codes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing MeasuredQSet Split

/-- A level or singleton carrying a bit. -/
abbrev Symbol := (ℕ ⊕ ZFSet.{u}) × Bool

/-- All singleton tests are legal, and a level test must use a lower level. -/
def Legal (j : ZFSet.{u}) : ℕ ⊕ ZFSet.{u} → Prop
  | .inl _ => True
  | .inr l => l ∈ j

/-- The set-theoretic representation of a test. -/
def tag (O : ZFSet.{u}) : ℕ ⊕ ZFSet.{u} → ZFSet.{u}
  | .inl k => ZFSet.pair O (zfNat k)
  | .inr l => l

/-- Output bits are the first two ordinals. -/
def digit (b : Bool) : ZFSet.{u} := if b then zfNat 1 else ∅

/-- The symbol represented by a number at the specified height. -/
def Encodes (O A j : ZFSet.{u}) (n : ℕ) (x : Symbol.{u}) : Prop :=
  Legal j x.1 ∧ ZFSet.pair (ZFSet.pair j (zfNat n)) (ZFSet.pair (tag O x.1) (digit x.2)) ∈ A

variable {O A j s t l : ZFSet.{u}} {n : ℕ} {x y : Symbol.{u}}

/-- An ordered pair is never an ordinal. -/
theorem not_ord_pair (a b : ZFSet.{u}) : ¬ZFSet.IsOrdinal (ZFSet.pair a b) := by
  intro h
  have hm : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b := ZFSet.mem_pair.mpr (.inl rfl)
  have ha := h.isTransitive _ hm (ZFSet.mem_singleton.mpr rfl)
  rcases ZFSet.mem_pair.mp ha with he | he
  · have hx : a ∈ ({a} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
    rw [← he] at hx
    exact ZFSet.mem_irrefl _ hx
  · have hx : a ∈ ({a, b} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inl rfl)
    rw [← he] at hx
    exact ZFSet.mem_irrefl _ hx

/-- Tags are injective on the permitted actions. -/
theorem tag_inj (hj : ZFSet.IsOrdinal j) {a b : ℕ ⊕ ZFSet.{u}}
    (ha : Legal j a) (hb : Legal j b) (he : tag O a = tag O b) : a = b := by
  cases a <;> cases b
  · exact congrArg Sum.inl (zfNat_injective (ZFSet.pair_inj.mp he).2)
  · simp only [tag] at he
    exact (not_ord_pair _ _ (he.symm ▸ hj.mem hb)).elim
  · simp only [tag] at he
    exact (not_ord_pair _ _ (he ▸ hj.mem ha)).elim
  · exact congrArg Sum.inr he

/-- The zero digit characterizes the false bit. -/
theorem digit_empty {b : Bool} : digit.{u} b = ∅ ↔ b = false := by
  cases b
  · exact iff_of_true rfl rfl
  · exact iff_of_false (fun h ↦ ZFSet.notMem_empty _ (h ▸
      (show zfNat.{u} 0 ∈ digit true from zfNat_mem_iff.mpr Nat.zero_lt_one))) (by decide)

private theorem digit_inj {b c : Bool} (h : digit.{u} b = digit c) : b = c := by
  have he : b = false ↔ c = false := by rw [← digit_empty.{u}, h, digit_empty]
  cases b <;> cases c <;> simp_all

private theorem encodable (hd : Decoder O A) (hj : j ∈ O) (n : ℕ) :
    ∃ x, Encodes O A j n x := by
  obtain ⟨f, hf, hh⟩ := hd j hj
  obtain ⟨z, hz, -⟩ := hf.1.2 _ (zfNat_mem_omega n)
  obtain ⟨l, hl, u, hu, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hf.1.1 hz)).2
  obtain ⟨b, rfl⟩ : ∃ b, digit b = u := by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hu)
    have h2 := zfNat_mem_iff.mp hu
    rcases show m = 0 ∨ m = 1 by omega with rfl | rfl
    exacts [⟨false, rfl⟩, ⟨true, rfl⟩]
  rcases ZFSet.mem_union.mp hl with h | h
  · exact ⟨(.inr l, b), h, (hh _ _).mpr hz⟩
  obtain ⟨_, h1, _, h2, rfl⟩ := ZFSet.mem_prod.mp h
  obtain rfl := ZFSet.mem_singleton.mp h1
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp h2
  exact ⟨(.inl k, b), trivial, (hh _ _).mpr hz⟩

/-- Total decoding of natural numbers at a countable height. -/
def symbol (O A j : ZFSet.{u}) (n : ℕ) : Symbol.{u} :=
  Classical.epsilon (Encodes O A j n)

/-- All digits have an interpretation. -/
theorem encodes (hd : Decoder O A) (hj : j ∈ O) (n : ℕ) : Encodes O A j n (symbol O A j n) :=
  Classical.epsilon_spec (encodable hd hj n)

/-- The pair in the decoding table is unique. -/
theorem Encodes.unique (hx : Encodes O A j n x) (hd : Decoder O A) (hj : j ∈ O)
    {z : ZFSet.{u}} (hz : ZFSet.pair (ZFSet.pair j (zfNat n)) z ∈ A) :
    z = ZFSet.pair (tag O x.1) (digit x.2) := by
  obtain ⟨f, hf, hh⟩ := hd j hj
  exact (isFunction_of_isFunc hf.1).2 _ _ _ ((hh _ _).mp hz) ((hh _ _).mp hx.2)

/-- Every permitted action can be requested. -/
theorem symbol_onto (ho : ZFSet.IsOrdinal O) (hd : Decoder O A) (hj : j ∈ O)
    (hx : Legal j x.1) : ∃ n, symbol O A j n = x := by
  have ht : tag O x.1 ∈ j ∪ singles O := by
    apply ZFSet.mem_union.mpr
    cases he : x.1 with
    | inr l => exact .inl (by rw [he] at hx; exact hx)
    | inl k => exact .inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_omega k⟩)
  have hb : digit x.2 ∈ zfNat.{u} 2 := by
    cases x.2
    · exact zfNat_mem_iff.mpr (show 0 < 2 by decide)
    · exact zfNat_mem_iff.mpr (show 1 < 2 by decide)
  obtain ⟨f, hf, hh⟩ := hd j hj
  obtain ⟨m, hm, he⟩ := hf.2 _ (ZFSet.pair_mem_prod.mpr ⟨ht, hb⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  have hs := encodes hd hj n
  have h := ZFSet.pair_inj.mp (hs.unique hd hj ((hh _ _).mpr he))
  exact ⟨n, Prod.ext (tag_inj (ho.mem hj) hs.1 hx h.1.symm) (digit_inj h.2.symm)⟩

/-- List of numbers underlying a finite sequence in a transitive model. -/
def raw (s : ZFSet.{u}) := Classical.epsilon fun l : List ℕ ↦ node l = s

/-- The raw list represents exactly the given sequence. -/
theorem node_raw (hs : s ∈ finSeqs ZFSet.omega) : node (raw s) = s :=
  Classical.epsilon_spec (exists_node hs)

/-- Round trip on lists of numbers. -/
theorem raw_node (w : List ℕ) : raw (node.{u} w) = w :=
  node_injective (node_raw (node_mem w))

/-- The corresponding stem of tests. -/
def stem (O A j s : ZFSet.{u}) : Stem ZFSet.{u} := (raw s).map (symbol O A j)

/-- Every test in the list uses a legal level or singleton. -/
theorem legal (hd : Decoder O A) (hj : j ∈ O) (hx : x ∈ stem O A j s) : Legal j x.1 := by
  obtain ⟨n, -, rfl⟩ := List.mem_map.mp hx
  exact (encodes hd hj n).1

/-- Inclusion between sequences is end extension of their decoded lists. -/
theorem stem_prefix (O A j : ZFSet.{u}) (hs : s ∈ finSeqs ZFSet.omega)
    (ht : t ∈ finSeqs ZFSet.omega) (h : s ⊆ t) : stem O A j s <+: stem O A j t := by
  apply List.IsPrefix.map
  exact node_subset_iff.{u}.mp (by rw [node_raw hs, node_raw ht]; exact h)

/-- Every prescribed legal suffix can be realized by extending the raw list. -/
theorem extend (ho : ZFSet.IsOrdinal O) (hd : Decoder O A) (hj : j ∈ O)
    (hs : s ∈ finSeqs ZFSet.omega) (w : Stem ZFSet.{u}) (hw : ∀ x ∈ w, Legal j x.1) :
    ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ stem O A j t = stem O A j s ++ w := by
  have h (v : Stem ZFSet.{u}) (hv : ∀ x ∈ v, Legal j x.1) :
      ∃ u : List ℕ, u.map (symbol O A j) = v := by
    induction v with
    | nil => exact ⟨[], rfl⟩
    | cons a v ih =>
      obtain ⟨n, hn⟩ := symbol_onto ho hd hj (hv a List.mem_cons_self)
      obtain ⟨u, hu⟩ := ih (fun x hx ↦ hv x (List.mem_cons_of_mem _ hx))
      exact ⟨n :: u, by rw [List.map_cons, hn, hu]⟩
  obtain ⟨u, rfl⟩ := h w hw
  refine ⟨_, node_mem (raw s ++ u), ?_, ?_⟩
  · have hx := node_subset_iff.{u}.mpr (List.prefix_append (raw s) u)
    rwa [node_raw hs] at hx
  · rw [stem, raw_node, List.map_append]
    rfl

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
