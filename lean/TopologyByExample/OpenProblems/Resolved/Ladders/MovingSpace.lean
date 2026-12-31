/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Ladders.MovingBounds
public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta

/-!
# Labelled ladders of isolated points

Attach a countable sequence below each member of a stationary set of ordinals.
The second coordinate of the sequence remembers the initial segments of a real
labelling the ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MovingLadders

open OrdinalCombinatorics Opit2Ch01To17 Order
open MrowkaQSetConstruction FilterAttachment

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {E : Set Ω} (L : ∀ d : E, OrdinalCombinatorics.Ladder d.val) (e : E ↪ cantorQ)

/-- A ladder paired with initial segments along its assigned branch. -/
def seq (d : E) (n : ℕ) : Ω × List Bool :=
  ((L d).point n, branchPrefix (e d).val n)

/-- Attach an upper point to each labelled ladder. -/
abbrev Y := Space (fun d ↦ Filter.map (seq L e d) atTop)

/-- The ordinal coordinate below and the index above. -/
def rank : Y L e → Ω
  | .lower b => b.1
  | .upper d => d.val

theorem rank_small : Small (rank L e) := by
  intro a
  have hc : (Iic a).Countable := by
    rw [← Iio_union_right]
    exact (to_countable _).union (countable_singleton _)
  have ht := hc.preimage (Subtype.val_injective (p := fun d ↦ d ∈ E))
  have hb := hc.prod (countable_univ (α := List Bool))
  refine ((hb.image (Space.lower (F := fun d ↦ Filter.map (seq L e d) atTop))).union
    (ht.image Space.upper)).mono ?_
  rintro (b | d) h
  · exact Or.inl ⟨b, ⟨h, mem_univ _⟩, rfl⟩
  · exact Or.inr ⟨d, h, rfl⟩

theorem seq_tendsto (d : E) :
    Tendsto (fun n ↦ Space.lower (seq L e d n) : ℕ → Y L e) atTop (𝓝 (Space.upper d)) := by
  apply tendsto_nhds.2
  intro U ho hu
  exact ho d hu

theorem rank_closed {a : Ω} (ha : a ∉ E) : IsClosed {x | rank L e x < a} := by
  rw [← isOpen_compl_iff]
  intro d hd
  have had : a < d.val :=
    lt_of_le_of_ne (le_of_not_gt hd) fun h ↦ ha (h.symm ▸ d.property)
  obtain ⟨k, hk⟩ := (L d).cofinal a had
  change ∀ᶠ n in atTop, ¬ (L d).point n < a
  exact (eventually_ge_atTop k).mono fun n hn ↦
    (hk.trans_le ((L d).strictMono.monotone hn)).not_gt

theorem rank_unbounded (a : Ω) : ∃ x, a < rank L e x := by
  obtain ⟨b, hb⟩ := exists_gt a
  exact ⟨.lower (b, []), hb⟩

theorem rank_compact (K : Set (Y L e)) (hK : IsCompact K) :
    ∃ a, ∀ x ∈ K, rank L e x < a := by
  let U (a : Ω) := {x | rank L e x < a}
  have ho : ∀ a, IsOpen (U a) := by
    intro a d hd
    change ∀ᶠ n in atTop, (L d).point n < a
    exact Eventually.of_forall fun n ↦ ((L d).below n).trans hd
  have hc : K ⊆ ⋃ a, U a := by
    intro x _
    obtain ⟨a, ha⟩ := exists_gt (rank L e x)
    exact mem_iUnion.mpr ⟨a, ha⟩
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover U ho hc
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable s.finite_toSet.countable
  refine ⟨b, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp (hs hx)
  exact lt_trans (show rank L e x < a from h) (hb ha)

theorem noncompact : ¬ CompactSpace (Y L e) := by
  intro h
  obtain ⟨a, ha⟩ := rank_compact L e univ isCompact_univ
  obtain ⟨x, hx⟩ := rank_unbounded L e a
  exact hx.not_ge (ha x (mem_univ _)).le

theorem t1 : T1Space (Y L e) := by
  constructor
  rintro (b | d)
  · rw [← isOpen_compl_iff]
    intro d _
    change ∀ᶠ n in atTop, Space.lower (seq L e d n) ≠ (Space.lower b : Y L e)
    filter_upwards [eventually_gt_atTop b.2.length] with n hn h
    have hh := congrArg (fun w : Ω × List Bool ↦ w.2.length) (Space.lower.inj h)
    exact hn.ne' (by simpa [seq] using hh)
  · simpa using isClosed_upper (fun d ↦ Filter.map (seq L e d) atTop) {d}

theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (Y L e) := by
  constructor
  rintro (b | d)
  · exact ⟨_, isCompact_singleton, (isOpen_singleton_lower _ b).mem_nhds (mem_singleton _)⟩
  · refine ⟨_, (seq_tendsto L e d).isCompact_insert_range, ?_⟩
    have ho : IsOpen (insert (Space.upper d)
        (range fun n ↦ (Space.lower (seq L e d n) : Y L e))) := by
      intro d' hd'
      have h : d' = d := by simpa using hd'
      subst d'
      change ∀ᶠ n in atTop, Space.lower (seq L e d n) ∈
        insert (Space.upper d) (range fun k ↦ (Space.lower (seq L e d k) : Y L e))
      exact Eventually.of_forall fun n ↦ mem_insert_of_mem _ ⟨n, rfl⟩
    exact ho.mem_nhds (mem_insert _ _)

end TopologyByExample.OpenProblems.Resolved.MovingLadders
