/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ContinuumPartition.Labels

/-!
# Uniform matrices of conditions

On increasing pairs, the bit and the word at any given label are fixed.
On increasing triples the row and column overlap relations are fixed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenPseudoProduct

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ U e f E : ZFSet.{u}}

/-- The increasing pairs of the index set. -/
structure Inc (U i j : ZFSet.{u}) : Prop where
  first : i ∈ U
  second : j ∈ U
  lt : i ∈ j

/-- Uniformity of all tests, with the underlying conditions and their labels. -/
structure Uniform (hk : κ ∈ M) (U e f E : ZFSet.{u}) : Prop where
  ord : IsOrdinal κ
  inhabited : ∃ i, i ∈ U
  indices : U ∈ M
  matrix : f ∈ M
  cof : StrictlyCofinalIn κ U
  cond : ∀ ⦃i j⦄, i ∈ U → j ∈ U → entry f i j ∈ (poset hk).P
  inj : ∀ ⦃p⦄, p ∈ (poset hk).P → IsInjection (dom p) omega (apply e p)
  compare : ∀ ⦃i j k a b c⦄, IncreasingTriple U i j k → IncreasingTriple U a b c →
    ∀ ⦃z⦄, z ∈ tests M → (test e f E i j k z ↔ test e f E a b c z)

theorem exists_uniform (w : IsWeaklyCompactIn M κ) (hf : f ∈ M)
    (hff : IsFunc (prod κ κ) (poset w.mem).P f) (hE : E ∈ M) :
    ∃ U e, Uniform w.mem U e f E := by
  obtain ⟨e, he, he'⟩ := exists_labels w.mem
  obtain ⟨U, hu, hc, h⟩ := homogeneous_tests w he hf hE
  obtain ⟨i, hi, -⟩ := hc.2 _ w.uncountable
  exact ⟨U, e, w.ord, ⟨i, hi⟩, hu, hf, hc,
    fun _ _ hi hj ↦ apply_mem_codomain hff (pair_mem_prod.mpr ⟨hc.1 hi, hc.1 hj⟩),
    he', h⟩

namespace Uniform

variable {hk : κ ∈ M} {i j k a b c n m v p x : ZFSet.{u}}

theorem later (h : Uniform hk U e f E) (hi : i ∈ U) : ∃ j, Inc U i j := by
  obtain ⟨j, hj, hij⟩ := h.cof.2 i (h.cof.1 hi)
  exact ⟨j, hi, hj, hij⟩

theorem triple (h : Uniform hk U e f E) (g : Inc U i j) :
    ∃ k, IncreasingTriple U i j k := by
  obtain ⟨k, hk⟩ := h.later g.second
  exact ⟨k, g.first, g.second, hk.second, g.lt, hk.lt⟩

theorem outer (h : Uniform hk U e f E) (g : IncreasingTriple U i j k) : Inc U i k :=
  ⟨g.first, g.third, (h.ord.mem (h.cof.1 g.third)).isTransitive _ g.right g.left⟩

theorem lt_trans (h : Uniform hk U e f E) (hj : j ∈ U) (hij : i ∈ j)
    (hai : a ∈ i) : a ∈ j := (h.ord.mem (h.cof.1 hj)).isTransitive _ hij hai

theorem label_mem (h : Uniform hk U e f E) (hp : p ∈ (poset hk).P) (hx : x ∈ dom p) :
    label e p x ∈ omega :=
  apply_mem_codomain (h.inj hp).1 hx

theorem bit (h : Uniform hk U e f E) (g : Inc U i j) (g' : Inc U a b) :
    pair i j ∈ E ↔ pair a b ∈ E := by
  obtain ⟨k, g⟩ := h.triple g
  obtain ⟨c, g'⟩ := h.triple g'
  rw [← test_bit e f E i j k, ← test_bit e f E a b c]
  exact h.compare g g' (pair_mem_prod.mpr ⟨zfNat_mem_omega 0,
    pair_mem_prod.mpr ⟨zfNat_mem_omega 0, mem_union.mpr (.inl (zfNat_mem_omega 0))⟩⟩)

theorem letter (h : Uniform hk U e f E) (g : Inc U i j) (g' : Inc U a b)
    (hn : n ∈ omega) (hv : v ∈ words M) :
    Letter e (entry f i j) n v ↔ Letter e (entry f a b) n v := by
  obtain ⟨k, g⟩ := h.triple g
  obtain ⟨c, g'⟩ := h.triple g'
  rw [← test_letter e f E i j k, ← test_letter e f E a b c]
  exact h.compare g g' (pair_mem_prod.mpr ⟨zfNat_mem_omega 1,
    pair_mem_prod.mpr ⟨hn, mem_union.mpr (.inr hv)⟩⟩)

theorem row (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (g' : IncreasingTriple U a b c) (hn : n ∈ omega) (hm : m ∈ omega) :
    Overlap e (entry f i j) (entry f i k) n m ↔ Overlap e (entry f a b) (entry f a c) n m := by
  rw [← test_row e f E i j k, ← test_row e f E a b c]
  exact h.compare g g' (pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
    pair_mem_prod.mpr ⟨hn, mem_union.mpr (.inl hm)⟩⟩)

theorem column (h : Uniform hk U e f E) (g : IncreasingTriple U i j k)
    (g' : IncreasingTriple U a b c) (hn : n ∈ omega) (hm : m ∈ omega) :
    Overlap e (entry f i k) (entry f j k) n m ↔ Overlap e (entry f a c) (entry f b c) n m := by
  rw [← test_column e f E i j k, ← test_column e f E a b c]
  exact h.compare g g' (pair_mem_prod.mpr ⟨zfNat_mem_omega 3,
    pair_mem_prod.mpr ⟨hn, mem_union.mpr (.inl hm)⟩⟩)

theorem value_eq_of_label_eq (h : Uniform hk U e f E) (g : Inc U i j) (g' : Inc U a b)
    {y : ZFSet.{u}} (hx : x ∈ dom (entry f i j)) (hy : y ∈ dom (entry f a b))
    (he : label e (entry f i j) x = label e (entry f a b) y) :
    apply (entry f i j) x = apply (entry f a b) y := by
  have hp := h.cond g.first g.second
  obtain ⟨z, hz, he', hv⟩ := (h.letter g g' (h.label_mem hp hx) (value hp hx)).mp
    ⟨x, hx, rfl, rfl⟩
  have hzy := (h.inj (h.cond g'.first g'.second)).apply_inj hz hy (he'.symm.trans he)
  exact hzy ▸ hv

end Uniform

end TopologyByExample.Forcing.CohenPseudoProduct
