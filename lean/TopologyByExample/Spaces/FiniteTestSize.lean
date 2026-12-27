/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestLevels
public import TopologyByExample.Spaces.FiniteTestPatches

/-!
# Counting tips and rows

An identifying record of height zero encodes its tip. Conversely a
single recorded answer suffices to encode the test and its label.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Cardinal

variable (D : Data)

open Space

theorem mk_tips_le_rows : #D.Y ≤ #D.Row := by
  choose g hg using D.distinguish
  let f (y) := D.record (fun i ↦ D.label i y) (g y) 0
  apply mk_le_of_injective (f := f)
  intro y z he
  by_contra hn
  obtain ⟨i, hi, h⟩ := hg y z hn
  have hm : (i, D.label i y) ∈ (f y).graph := D.mem_graph _ _ _ hi
  rw [he] at hm
  classical
  obtain ⟨j, _, e⟩ := Finset.mem_image.mp hm
  obtain ⟨rfl, he'⟩ := Prod.mk.inj e
  exact h he'.symm

theorem size_upper {κ : Cardinal.{0}} (h : ℵ₀ ≤ κ) (hi : #D.I ≤ κ)
    (hk : #D.K ≤ κ) : #D.Space ≤ κ := by
  have hp : #(D.I × D.K) ≤ κ := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' hi hk).trans_eq (mul_eq_self h)
  have hf : #(Finset (D.I × D.K)) ≤ κ := by
    rcases finite_or_infinite (D.I × D.K) with h' | h'
    · exact mk_lt_aleph0.le.trans h
    rwa [mk_finset_of_infinite]
  have hr : #D.Row ≤ κ := by
    let f (r : D.Row) := (r.graph, r.height)
    have inj : Function.Injective f := by
      rintro ⟨g, hg, n⟩ ⟨l, hl, k⟩ he
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      rfl
    apply (mk_le_of_injective inj).trans
    rw [mk_prod, lift_id, lift_id, mk_nat]
    exact (mul_le_mul' hf h).trans_eq (mul_eq_self h)
  let f : D.Y ⊕ D.Row → D.Space := Sum.elim tip row
  have hs : Function.Surjective f := by
    rintro (y | r)
    · exact ⟨.inl y, rfl⟩
    exact ⟨.inr r, rfl⟩
  apply (mk_le_of_surjective hs).trans
  rw [mk_sum, lift_id, lift_id]
  exact add_le_of_le h (D.mk_tips_le_rows.trans hr) hr

/-- The isolated rows recording just one entry, at height zero. -/
def one (i : D.I) (a : D.K) : D.Space := row ⟨{(i, a)}, by
  intro j b c hb hc
  have he := (Finset.mem_singleton.mp hb).trans (Finset.mem_singleton.mp hc).symm
  exact (Prod.mk.inj he).2, 0⟩

theorem one_injective : Function.Injective (fun p : D.I × D.K ↦ D.one p.1 p.2) := by
  rintro ⟨i, a⟩ ⟨j, b⟩ he
  exact Finset.singleton_injective (congrArg Row.graph (row.inj he))

end TopologyByExample.FiniteTests.Data
