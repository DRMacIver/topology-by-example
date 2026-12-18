/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterTypes
import Mathlib.Analysis.Real.Cardinality

/-!
# Countable commands at a large set of tags

Represent each tag by a set of reals. A countable list of reals distinguishes any
countable family of tags. Both the list and the table of commands on its traces
can be encoded by one real.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Cardinal TopologicalSpace

namespace TopologyByExample.Scatter

theorem mk_X_le : #X ≤ 𝔠 := by
  have h : #Rank ≤ 𝔠 := by
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  simp only [X, mk_prod, lift_id, mk_real, Cardinal.mul_eq_self aleph0_le_continuum]
  exact (mul_le_mul' h le_rfl).trans_eq (Cardinal.mul_eq_self aleph0_le_continuum)

private theorem mk_tag_le : #Tag ≤ #(Set ℝ) := by
  have hs : #Stage ≤ 2 ^ 𝔠 := by
    rw [Cardinal.mk_toType, card_ord]
    exact Order.succ_le_of_lt (Cardinal.cantor _)
  have hx : #(Set X) ≤ 2 ^ 𝔠 := by
    rw [mk_set]
    exact power_le_power_left (by simp) mk_X_le
  have ho : #(Option X) ≤ 2 ^ 𝔠 := by
    rw [mk_option]
    exact (add_le_add mk_X_le le_rfl).trans
      ((add_one_eq aleph0_le_continuum).le.trans (Cardinal.cantor _).le)
  let f (i : Tag) := (i.stage, i.input, i.center)
  have hf : Injective f := by
    rintro ⟨_, _, _⟩ ⟨_, _, _⟩
    simp [f]
  refine (mk_le_of_injective hf).trans ?_
  have h := aleph0_le_continuum.trans (Cardinal.cantor _).le
  simp only [mk_prod, lift_id, mk_set (α := ℝ), mk_real]
  exact (mul_le_mul' hs (mul_le_mul' hx ho)).trans_eq (by rw [mul_eq_self h, mul_eq_self h])

private def tagMap : Tag ↪ Set ℝ := Classical.choice mk_tag_le

private abbrev Table := (ℕ → ℝ) × (ℕ → Set ℕ × Cmd)

private theorem mk_table_le : #Table ≤ #ℝ := by
  have hc : #C(ℝ, ℝ) ≤ 𝔠 := by
    let f (g : C(ℝ, ℝ)) := g ∘ denseSeq ℝ
    have hf : Injective f := by
      intro g k e
      exact DFunLike.coe_injective ((denseRange_denseSeq ℝ).equalizer g.continuous k.continuous e)
    refine (mk_le_of_injective hf).trans_eq ?_
    simp [mk_real, continuum_power_aleph0]
  have hb : #Bool ≤ 𝔠 :=
    (mk_le_aleph0_iff.mpr inferInstance).trans aleph0_le_continuum
  have hd : #Cmd ≤ 𝔠 := by
    simp only [Cmd, mk_prod, lift_id]
    exact (mul_le_mul' hb hc).trans_eq (mul_eq_self aleph0_le_continuum)
  have ht : #(Set ℕ × Cmd) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id, mk_set_nat]
    exact (mul_le_mul' le_rfl hd).trans_eq (mul_eq_self aleph0_le_continuum)
  simp only [Table, mk_prod, lift_id, mk_arrow, mk_nat, mk_real, continuum_power_aleph0]
  exact (mul_le_mul' le_rfl (power_le_power_right ht)).trans_eq
    (by rw [continuum_power_aleph0, mul_eq_self aleph0_le_continuum])

private def tableMap : Table ↪ ℝ := Classical.choice mk_table_le

private def lookup (w : Table) (i : Tag) : Cmd :=
  open Classical in
  if he : ∃ n, (w.2 n).1 = w.1 ⁻¹' tagMap i then (w.2 he.choose).2 else default

/-- Decode a real as a simultaneous prescription of commands. -/
def decode (z : ℝ) : Tag → Cmd := lookup (invFun tableMap z)

/-- A countable consistent set of commands has a code. -/
theorem decode_exists (s : Set (Tag × Cmd)) (hc : s.Countable)
    (hu : ∀ i a b, (i, a) ∈ s → (i, b) ∈ s → a = b) :
    ∃ z : ℝ, ∀ i a, (i, a) ∈ s → decode z i = a := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | hs
  · exact ⟨0, by simp⟩
  let := hc.to_subtype
  let := hs.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat s
  let j (a : s) := a.val.1
  have hex (p : s × s) : ∃ x : ℝ, (x ∈ tagMap (j p.1) ↔ x ∈ tagMap (j p.2)) → j p.1 = j p.2 := by
    by_contra! h
    exact (h 0).2 (tagMap.injective (Set.ext fun x ↦ (h x).1))
  choose d hd using hex
  obtain ⟨g, hg⟩ := exists_surjective_nat (s × s)
  let u := d ∘ g
  let w : Table := (u, fun n ↦ (u ⁻¹' tagMap (j (e n)), (e n).val.2))
  refine ⟨tableMap w, fun i a ha ↦ ?_⟩
  have heq : ∃ n, (w.2 n).1 = w.1 ⁻¹' tagMap i := by
    obtain ⟨n, hn⟩ := he ⟨(i, a), ha⟩
    exact ⟨n, by simp [w, hn, j]⟩
  rw [decode, leftInverse_invFun tableMap.injective w, lookup, dite_eq_left heq]
  have key (n : ℕ) (hn : (w.2 n).1 = w.1 ⁻¹' tagMap i) : (w.2 n).2 = a := by
    obtain ⟨m, hm⟩ := hg (e n, ⟨(i, a), ha⟩)
    have hmem := Set.ext_iff.mp hn m
    change u m ∈ tagMap (j (e n)) ↔ u m ∈ tagMap i at hmem
    simp only [u, comp_apply, hm] at hmem
    have hi : j (e n) = i := hd (e n, ⟨(i, a), ha⟩) hmem
    apply hu i _ _ _ ha
    rw [← hi]
    exact (e n).property
  exact key _ heq.choose_spec

end TopologyByExample.Scatter
