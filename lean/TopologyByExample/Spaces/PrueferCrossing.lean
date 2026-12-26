/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferRays
public import TopologyByExample.Theorems.SparseTwin059

/-!
# Crossing rays in a Prüfer surface

Two rays above nearby centres meet below any fixed height bound. This
prevents simultaneous separation of two slopes above uncountably many
centres, and controls three covering and separation properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open Set Topology TopologicalSpace

variable {A : Set ℝ}

private theorem crossing {s : ℝ} (hs : 0 < s) {a b : A} (h : b.val < a.val) :
    let y : Ioi (0 : ℝ) := ⟨(a.val - b.val) / s, div_pos (sub_pos.mpr h) hs⟩
    ray a 0 y = ray b s y := by
  dsimp only [ray]
  have hp : 0 < a.val - b.val := sub_pos.mpr h
  congr 2
  field_simp
  ring

/-- Two distinct slopes can be separated by the same two open sets over
only countably many centres. -/
theorem countable_crossings {U V : Set (Space A)} (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) {s : ℝ} (hs : 0 < s) :
    {a : A | edge a 0 ∈ U ∧ edge a s ∈ V}.Countable := by
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let E (n : ℕ) (q : ℚ) := {a : A | a.val < q ∧ (q : ℝ) < a.val + r n * s ∧
    ∀ y : Ioi (0 : ℝ), y.val < r n → ray a 0 y ∈ U ∧ ray a s y ∈ V}
  have sep (n : ℕ) (q : ℚ) (a b : A) (ha : a ∈ E n q) (hb : b ∈ E n q) :
      a.val ≤ b.val := by
    by_contra! h
    let y : Ioi (0 : ℝ) := ⟨(a.val - b.val) / s, div_pos (sub_pos.mpr h) hs⟩
    have hy : y.val < r n := (div_lt_iff₀ hs).mpr (by linarith [ha.1, hb.2.1])
    have he : ray a 0 y = ray b s y := crossing hs h
    exact disjoint_left.mp hd (ha.2.2 y hy).1 (he.symm ▸ (hb.2.2 y hy).2)
  have hE (n : ℕ) (q : ℚ) : (E n q).Subsingleton := by
    intro a ha b hb
    exact Subtype.ext (le_antisymm (sep n q a b ha hb) (sep n q b a hb ha))
  apply (countable_iUnion fun n ↦ countable_iUnion fun q ↦ (hE n q).countable).mono
  rintro a ⟨ha, hb⟩
  obtain ⟨t, ht, hu'⟩ := ray_mem_of_mem hu ha
  obtain ⟨u, hu, hv'⟩ := ray_mem_of_mem hv hb
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min ht hu)
  have hr : 0 < r n := Nat.one_div_pos_of_nat
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn (lt_add_of_pos_right a.val (mul_pos hr hs))
  exact mem_iUnion₂.mpr ⟨n, q, hq, hq', fun y hy ↦
    ⟨hu' y (hy.trans (lt_min_iff.mp hn).1), hv' y (hy.trans (lt_min_iff.mp hn).2)⟩⟩

/-- Normality is equivalent to having only countably many boundary lines. -/
theorem normalSpace_iff : NormalSpace (Space A) ↔ A.Countable := by
  constructor
  · intro h
    have hd : Disjoint (portion (univ : Set A) {0}) (portion univ {1}) := by
      apply disjoint_left.mpr
      rintro _ ⟨a, _, _, rfl, rfl⟩ hk
      exact zero_ne_one (edge_mem_portion.mp hk).2
    obtain ⟨U, V, hu, hv, hU, hV, huv⟩ := normal_separation
      (isClosed_portion _ isClosed_singleton) (isClosed_portion _ isClosed_singleton) hd
    apply countable_coe_iff.mp
    apply countable_univ_iff.mp
    apply (countable_crossings (A := A) hu hv huv zero_lt_one).mono
    intro a _
    exact ⟨hU (edge_mem_portion.mpr ⟨mem_univ _, rfl⟩),
      hV (edge_mem_portion.mpr ⟨mem_univ _, rfl⟩)⟩
  intro h
  have := metrizable h
  infer_instance

/-- The same countability criterion holds for metrizability. -/
theorem metrizableSpace_iff : MetrizableSpace (Space A) ↔ A.Countable :=
  ⟨fun _ ↦ normalSpace_iff.mp inferInstance, metrizable⟩

/-- Decreasing closed tails in every boundary fibre test countable paracompactness. -/
theorem countablyParacompactSpace_iff : CountablyParacompactSpace (Space A) ↔
    A.Countable := by
  constructor
  · intro h
    let F (n : ℕ) := portion (univ : Set A) (Ici (n + 1 : ℝ))
    have ha : Antitone F := by
      rintro n m hnm p ⟨a, ha, u, hu, he⟩
      exact ⟨a, ha, u, le_trans (by gcongr) hu, he⟩
    have he : ⋂ n, F n = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro p hp
      obtain ⟨a, _, u, _, rfl⟩ := mem_iInter.mp hp 0
      obtain ⟨n, hn⟩ := exists_nat_gt u
      have hle : (n : ℝ) + 1 ≤ u := (edge_mem_portion.mp (mem_iInter.mp hp n)).2
      linarith
    obtain ⟨V, hv, hV, hcl⟩ :=
      countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp h F
        (fun _ ↦ isClosed_portion _ isClosed_Ici) ha he
    have hc (n : ℕ) := countable_crossings
      (isClosed_closure (s := V n)).isOpen_compl (hv n)
      (disjoint_compl_left.mono_right subset_closure) (show 0 < (n : ℝ) + 1 by positivity)
    apply countable_coe_iff.mp
    apply countable_univ_iff.mp
    apply (countable_iUnion hc).mono
    intro a _
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr
      (eq_empty_iff_forall_notMem.mp hcl (edge a 0)))
    exact mem_iUnion.mpr ⟨n, hn, hV n (edge_mem_portion.mpr ⟨mem_univ _, le_rfl⟩)⟩
  intro h
  have := metrizable h
  infer_instance

end TopologyByExample.Pruefer
