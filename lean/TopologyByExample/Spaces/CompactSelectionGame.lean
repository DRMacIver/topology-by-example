/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactSelectionCompact
public import TopologyByExample.Theorems.GapFilterCH
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Single selections for compact covers of a labelled ladder space

Each row handles a fixed finite family of ladder pieces and all points
satisfying selected finite tests apart from a countable exceptional set.
After choosing an empty closure stage, countably many rows suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.LabelledLadders

open OrdinalCombinatorics CoverGames Point

variable {d : System}

private theorem select_row (h : GapFilter.Rothberger d.F) (U : ℕ → Set (Set (Point d)))
    (hu : ∀ n, Legal .compact (U n)) (s : Finset I) :
    ∃ (W : ℕ → Set (Point d)) (D : Set I), D.Countable ∧
      (∀ n, W n ∈ U n ∧ ∀ b ∈ s, piece d b ⊆ W n) ∧
      ∀ A ∈ d.F, ∃ n, ∀ i ∉ D, A ⊆ d.label i → mk i ∈ W n := by
  let K := ⋃ b ∈ s, piece d b
  have hk : IsCompact K := s.finite_toSet.isCompact_biUnion fun b _ ↦ compact_piece b
  let P (n : ℕ) := {t : Finset ℕ | ∃ V ∈ U n, K ⊆ V ∧
    {i | mk i ∉ V ∧ (t : Set ℕ) ⊆ d.label i}.Countable}
  have hp (n) (A) (ha : A ∈ d.F) : ∃ t ∈ P n, (t : Set ℕ) ⊆ A := by
    obtain ⟨i, hi⟩ := d.base A ha
    obtain ⟨V, hv, hs⟩ := (hu n).2.2.2 _ (hk.insert (mk i))
    obtain ⟨t, ht, hc⟩ := test_of_open ((hu n).2.1 V hv) (hs (mem_insert _ _))
    exact ⟨t, ⟨V, hv, (subset_insert _ _).trans hs, hc⟩, ht.trans hi⟩
  obtain ⟨t, ht, hit⟩ := h P hp
  choose W hw hsub hc using ht
  refine ⟨W, _, countable_iUnion hc, fun n ↦ ⟨hw n, ?_⟩, fun A ha ↦ ?_⟩
  · exact fun b hb _ hx ↦ hsub n (mem_iUnion₂.mpr ⟨b, hb, hx⟩)
  obtain ⟨n, hn⟩ := hit A ha
  exact ⟨n, fun i hi hA ↦ by_contra fun hnw ↦ hi (mem_iUnion.mpr ⟨n, hnw, hn.trans hA⟩)⟩

private theorem countable_lists (b : I) :
    {s : Finset I | ∀ i ∈ s, i ≤ b}.Countable :=
  ((countable_ofPred_finite_subset (show (Iic b).Countable from by
      obtain ⟨c, hc⟩ := exists_gt b
      exact (to_countable (Iio c)).mono (Iic_subset_Iio.mpr hc))).preimage
    Finset.coe_injective).mono fun s hs ↦
      show (s : Set I).Finite ∧ (s : Set I) ⊆ Iic b from ⟨s.finite_toSet, fun i hi ↦ hs i hi⟩

private theorem select (h : GapFilter.Rothberger d.F) (U : ℕ → Set (Set (Point d)))
    (hu : ∀ n, Legal .compact (U n)) :
    ∃ W : ℕ → Set (Point d), (∀ n, W n ∈ U n) ∧ ∀ K, IsCompact K → ∃ n, K ⊆ W n := by
  classical
  choose W D hd hw hit using fun (i : ℕ) (s : Finset I) ↦
    select_row h (fun n ↦ U (Nat.pair i n)) (fun _ ↦ hu _) s
  have bound (b : I) : ∃ c : I, ∀ i s, (∀ j ∈ s, j ≤ b) → D i s ⊆ Iio c := by
    obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_iUnion fun i : ℕ ↦
      (countable_lists b).biUnion fun s _ ↦ hd i s)
    exact ⟨c, fun i s hs _ hx ↦ hc (mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨s, hs, hx⟩⟩)⟩
  choose f hf using bound
  obtain ⟨a, ha, he, hcl⟩ := d.quiet f
  let B := {s : Finset I | ∀ i ∈ s, i < a}
  have hc : B.Countable := (countable_lists a).mono fun s hs ↦
    show ∀ i ∈ s, i ≤ a from fun i hi ↦ (hs i hi).le
  obtain ⟨g, hg⟩ := hc.exists_surjective ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  let V (n : ℕ) := W n.unpair.1 (g n.unpair.1).val n.unpair.2
  refine ⟨V, fun n ↦ ?_, fun K hk ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using (hw n.unpair.1 (g n.unpair.1).val n.unpair.2).1
  obtain ⟨s, hs, hK⟩ := early_cover hk ha he
  obtain ⟨i, hi⟩ := hg ⟨s, hs⟩
  obtain ⟨A, haF, hA⟩ := compact_label hk
  obtain ⟨n, hn⟩ := hit i s A haF
  have hsa : s.sup id < a := (Finset.sup_lt_iff ha.bot_lt).mpr hs
  have hd' : D i s ⊆ Iio a :=
    (hf _ i s fun _ hj ↦ Finset.le_sup (f := id) hj).trans
      (Iio_subset_Iio (hcl _ hsa).le)
  refine ⟨Nat.pair i n, ?_⟩
  simp only [V, Nat.unpair_pair, hi]
  rintro ⟨x⟩ hx
  by_cases hxd : x ∈ D i s
  · obtain ⟨b, hb, hp⟩ := hK x (hd' hxd) hx
    exact (hw i s n).2 b hb hp
  exact hn x hxd (hA _ hx)

/-- Single selections for the label filter suffice for single selections from compact covers. -/
theorem kRothberger (h : GapFilter.Rothberger d.F) : Wins .compact .one .sequence (Point d) := by
  classical
  choose! V hv hc using select h
  refine ⟨fun U n ↦ {V U n}, ?_, ?_⟩
  · intro U W n he
    rw [show U = W from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hv U hu n), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨n, hn⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hn⟩

end TopologyByExample.LabelledLadders
