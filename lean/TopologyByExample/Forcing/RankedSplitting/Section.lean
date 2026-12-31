/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomValues
public import TopologyByExample.Forcing.RandomAutomorphisms.CoinMaps
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Sections of random conditions along one row

Fix the coordinates outside the range of an injection `a : ω → κ`. A condition with support
`e` and tree `T` then gives a closed subset of the space of rows. Its tree is definable from
the fixed coordinates. At length `m` we ask for a word in `T` of the same length, agreeing
wherever both words give values. Every fixed coordinate in the range of `e` is tested for
all sufficiently large `m`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta.Ranked

open TransitiveModel RandomColumns RandomAutomorphisms

variable {κ a e g T : ZFSet.{u}}

/-- The tree of possible substitutions in the row indexed by `a`. -/
@[expose] def fiber (g a e T : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s ↦ ∃ t ∈ T, dom t = dom s ∧
    ∀ j ∈ dom t, ∀ b ∈ zfNat 2, ZFSet.pair j b ∈ t →
      (apply e j ∉ ran a → ZFSet.pair (apply e j) b ∈ g) ∧
      ∀ k ∈ dom s, ZFSet.pair k (apply e j) ∈ a → ZFSet.pair k b ∈ s) rndBinSeqs

theorem fiber_mem {V : Set ZFSet.{u}} [TransitiveModel V] (hg : g ∈ V) (ha : a ∈ V)
    (he : e ∈ V) (hT : T ∈ V) : fiber g a e T ∈ V := by
  have : zfNat.{u} 2 ∈ V := trans omega_mem (zfNat_mem_omega _)
  exact sep_mem_of_definable (by zfdef) rndBinSeqs_mem

theorem fiber_isTree (hT : rndIsTree T) : rndIsTree (fiber g a e T) := by
  refine ⟨ZFSet.sep_subset, fun s hs m hm hms ↦ ?_⟩
  obtain ⟨hs, t, ht, hts, h⟩ := ZFSet.mem_sep.mp hs
  have hmt : m ⊆ dom t := hts.symm ▸ hms
  have dm (y : ZFSet.{u}) (hy : m ⊆ dom y) : dom (restrict y m) = m := by
    rw [dom_restrict]
    ext x
    exact ZFSet.mem_inter.trans (and_iff_right_of_imp (fun h ↦ hy h))
  refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 _ hs _ hm hms, _,
    hT.2 t ht _ hm hmt, (dm t hmt).trans (dm s hms).symm, fun j _ b hb hbj ↦ ?_⟩
  obtain ⟨hjt, hjm⟩ := pair_mem_restrict.mp hbj
  obtain ⟨h₁, h₂⟩ := h _ (hmt hjm) _ hb hjt
  refine ⟨h₁, fun k hk hk' ↦ ?_⟩
  rw [dm _ hms] at hk
  exact pair_mem_restrict.mpr ⟨h₂ _ (hms hk) hk', hk⟩

private theorem bound_row (ha : IsInjection ZFSet.omega κ a) (e : ZFSet.{u}) (n : ℕ) :
    ∃ m ≥ n, ∀ j < n, place e j ∈ ran a → ∃ k < m, ZFSet.pair (zfNat k) (place e j) ∈ a := by
  classical
  have key (j : ℕ) (hj : place e j ∈ ran a) : ∃ k : ℕ, ZFSet.pair (zfNat k) (place e j) ∈ a := by
    obtain ⟨b, hb⟩ := mem_ran.mp hj
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (ha.1.1 hb)).1
    exact ⟨k, hb⟩
  choose! k hk using key
  refine ⟨max n ((Finset.range n).sup k + 1), le_max_left _ _, fun j hj h ↦ ⟨k j, ?_, hk j h⟩⟩
  exact (Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr hj))).trans_le (le_max_right _ _)

private theorem agree_on_prefix (ha : IsInjection ZFSet.omega κ a)
    (x z : ZFSet.{u} → Bool) {n m : ℕ} (hn : n ≤ m)
    (hbound : ∀ j < n, place e j ∈ ran a → ∃ k < m, ZFSet.pair (zfNat k) (place e j) ∈ a)
    {y : ℕ → Bool}
    (h : ∀ j ∈ dom (word y m), ∀ b ∈ zfNat 2, ZFSet.pair j b ∈ word y m →
      (apply e j ∉ ran a → ZFSet.pair (apply e j) b ∈ graph x κ) ∧
      ∀ k ∈ dom (word (along z a) m), ZFSet.pair k (apply e j) ∈ a →
        ZFSet.pair k b ∈ word (along z a) m) :
    word.{u} (along (merge (ran a) (x, z)) e) n = word y n := by
  refine word_eq_iff.mpr fun j hj ↦ ?_
  have hjm := hj.trans_le hn
  obtain ⟨h₁, h₂⟩ := h (zfNat j) (by rw [dom_word]; exact zfNat_mem_iff.mpr hjm)
    _ (bit_mem (y j)) (pair_mem_word.mpr ⟨j, hjm, rfl, rfl⟩)
  by_cases hjr : place e j ∈ ran a
  · obtain ⟨k, hk, hka⟩ := hbound _ hj hjr
    obtain ⟨l, -, heq, hb⟩ := pair_mem_word.mp (h₂ _ (by
      rw [dom_word]; exact zfNat_mem_iff.mpr hk) hka)
    obtain rfl := zfNat_injective heq
    change merge (ran a : Set ZFSet.{u}) (x, z) (place e j) = y j
    rw [merge_of_mem hjr, bit_injective hb]
    exact congrArg z (apply_eq_of_mem (isFunction_of_isFunc ha.1) hka).symm
  · change merge (ran a : Set ZFSet.{u}) (x, z) (place e j) = y j
    rw [merge_of_notMem hjr]
    exact (bit_injective (pair_mem_graph.mp (h₁ hjr)).2).symm

/-- A row follows the tree of a section exactly when substituting that row satisfies
the random condition. -/
theorem branches_fiber (ha : IsInjection ZFSet.omega κ a) (he : IsInjection ZFSet.omega κ e)
    (hT : rndIsTree T) (x : ZFSet.{u} → Bool) :
    branches (place a) (fiber (graph x κ) a e T) =
      {z | merge (ran a) (x, z) ∈ randomSet (ZFSet.pair e T)} := by
  ext z
  let w := merge (ran a) (x, z)
  constructor
  · intro hz
    refine ⟨e, T, rfl, fun n ↦ ?_⟩
    obtain ⟨m, hn, hbound⟩ := bound_row ha e n
    obtain ⟨-, t, ht, hd, h⟩ := ZFSet.mem_sep.mp
      (show word (along z a) m ∈ fiber (graph x κ) a e T from hz m)
    obtain ⟨y, m', rfl⟩ := exists_word (hT.1 ht)
    obtain rfl : m' = m := zfNat_injective
      ((dom_word y m').symm.trans (hd.trans (dom_word _ _)))
    change word (along w e) n ∈ T
    rw [show word.{u} (along w e) n = word y n from agree_on_prefix ha x z hn hbound h]
    exact hT.word_mem hn ht
  · rintro ⟨e', T', h, hz⟩ n
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    refine ZFSet.mem_sep.mpr ⟨word_mem (along z a) n, word (along w e) n, hz n,
      (dom_word _ _).trans (dom_word (along z a) n).symm, fun j _ b _ hb ↦ ?_⟩
    obtain ⟨j, -, rfl, rfl⟩ := pair_mem_word.mp hb
    constructor
    · intro hj
      exact pair_mem_graph.mpr ⟨apply_mem_codomain he.1 (zfNat_mem_omega j),
        congrArg bit (merge_of_notMem hj)⟩
    · intro k hk hk'
      change k ∈ dom (word (along z a) n) at hk
      rw [dom_word] at hk
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hk)
      change ZFSet.pair (zfNat k) (bit (along w e j)) ∈ word (along z a) n
      refine pair_mem_word.mpr ⟨k, zfNat_mem_iff.mp hk, rfl, congrArg bit ?_⟩
      change merge (ran a : Set ZFSet.{u}) (x, z) _ = z (apply a (zfNat k))
      rw [merge_of_mem (mem_ran.mpr ⟨_, hk'⟩), apply_eq_of_mem (isFunction_of_isFunc ha.1) hk']

end TopologyByExample.Forcing.SplittingCompacta.Ranked
