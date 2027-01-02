/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFiniteOverlap
public import Mathlib.SetTheory.Ordinal.Rank
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Ordinal ranks for compact incidence arrays

Assign a rank to each occurrence of a point. Along the rows through a
point the ranks strictly decrease. In a given row there should be only
finitely many possible ranks. These are equivalent to rankings of the
tree of finite sets of rows with a common point, ordered by extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} {s t : ℕ → Set X} {β γ : Ordinal.{0}}

/-- Incidence rank at most β. Each point sees strictly decreasing
ranks below β, each row uses only finitely many distinct ranks. -/
def Ranked (β : Ordinal.{0}) (s : ℕ → Set X) : Prop :=
  ∃ r : X → ℕ → Ordinal.{0}, (∀ n, ((fun z ↦ r z n) '' s n).Finite) ∧
    (∀ n, ∀ z ∈ s n, r z n < β) ∧
    ∀ z i j, z ∈ s i → z ∈ s j → i < j → r z j < r z i

/-- Enlarging the bound preserves the incidence ranking. -/
theorem Ranked.mono (h : Ranked β s) (hle : β ≤ γ) : Ranked γ s := by
  obtain ⟨r, hf, hb, hd⟩ := h
  exact ⟨r, hf, fun i z hz ↦ (hb i z hz).trans_le hle, hd⟩

/-- Shrinking the individual rows preserves the ranking. -/
theorem Ranked.subset (h : Ranked β s) (ht : t ≤ s) : Ranked β t := by
  obtain ⟨r, hf, hb, hd⟩ := h
  exact ⟨r, fun n ↦ (hf n).subset (image_mono (ht n)), fun i z hz ↦ hb i z (ht i hz),
    fun z i j hi hj ↦ hd z i j (ht i hi) (ht j hj)⟩

/-- An ultrafilter containing a row selects one of its finitely
many ranks. Along all its rows these ranks strictly decrease. -/
theorem Ranked.compactIncidence (h : Ranked β s) : CompactIncidence s := by
  classical
  obtain ⟨r, hf, -, hd⟩ := h
  intro u
  let I := {n | s n ∈ u}
  have ex (n : ℕ) (hn : n ∈ I) : ∃ a, {z ∈ s n | r z n = a} ∈ u := by
    let A a := {z ∈ s n | r z n = a}
    have hm : (⋃ a ∈ (fun z ↦ r z n) '' s n, A a) ∈ u :=
      mem_of_superset hn fun z hz ↦ mem_iUnion₂.mpr ⟨r z n, mem_image_of_mem _ hz, hz, rfl⟩
    obtain ⟨a, -, ha⟩ := (Ultrafilter.finite_biUnion_mem_iff (hf n)).mp hm
    exact ⟨a, ha⟩
  choose! q hq using ex
  change I.Finite
  rcases I.eq_empty_or_nonempty with he | hi
  · exact he.symm ▸ finite_empty
  obtain ⟨_, ⟨n, hn, rfl⟩, hmin⟩ := wellFounded_lt.has_min _ (hi.image q)
  refine (finite_Iic n).subset fun m hm ↦ show m ≤ n from not_lt.mp ?_
  intro hnm
  obtain ⟨z, ⟨hz, he⟩, hw, he'⟩ :=
    Ultrafilter.nonempty_of_mem (inter_mem (hq n hn) (hq m hm))
  exact hmin _ (mem_image_of_mem q hm) (he' ▸ he ▸ hd z n m hz hw hnm)

private def Child (s : ℕ → Set X) (F G : Finset ℕ) : Prop :=
  G ⊂ F ∧ ∃ z, ∀ i ∈ F, z ∈ s i

private theorem wellFounded (h : CompactIncidence s) : WellFounded (Child s) := by
  refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
  rintro ⟨F, hf⟩
  have hm : Monotone F := monotone_nat_of_le_succ fun n ↦ (hf n).1.1
  let I := ⋃ n, (↑(F n) : Set ℕ)
  have he (J : Finset ℕ) (hj : ↑J ⊆ I) : ∃ n, J ⊆ F n := by
    induction J using Finset.induction_on with
    | empty => exact ⟨0, Finset.empty_subset _⟩
    | insert i J _ ih =>
      obtain ⟨n, hn⟩ := ih fun k hk ↦ hj (Finset.mem_insert_of_mem hk)
      obtain ⟨m, hh⟩ := mem_iUnion.mp (hj (Finset.mem_insert_self i J))
      exact ⟨max m n, Finset.insert_subset (hm (le_max_left _ _) hh)
        (hn.trans (hm (le_max_right _ _)))⟩
  have hi : I.Finite := by
    apply compactIncidence_iff_centered.mp h
    intro J hj
    obtain ⟨n, hn⟩ := he J hj
    obtain ⟨z, hz⟩ := (hf n).2
    exact ⟨z, fun i hi ↦ hz i ((hf n).1.1 (hn hi))⟩
  obtain ⟨n, hn⟩ := he hi.toFinset (by rw [hi.coe_toFinset])
  exact (hf n).1.2 fun i hi' ↦ hn (hi.mem_toFinset.mpr (mem_iUnion.mpr ⟨n + 1, hi'⟩))

/-- A rank bound for a family of finite sets. The value at the
empty set bounds the initial height, and each proper extension in
the family strictly decreases the value. -/
def NerveRank (β : Ordinal.{0}) (R : Finset ℕ → Prop) : Prop :=
  ∃ r : Finset ℕ → Ordinal.{0}, r ∅ ≤ β ∧ ∀ F G, F ⊂ G → R G → r G < r F

/-- Smaller families satisfy the same rank bound. -/
theorem nerveRank_antitone (β : Ordinal.{0}) : Antitone (NerveRank β) := by
  rintro R S h ⟨r, hr, hd⟩
  exact ⟨r, hr, fun F G hf hg ↦ hd F G hf (h G hg)⟩

/-- Give each occurrence the rank of the labels through it.
Each row has only finitely many possible initial segments. -/
theorem ranked_of_nerve (h : NerveRank β fun J ↦ (commonRows s J).Nonempty) :
    Ranked β s := by
  classical
  obtain ⟨r, hr, hd⟩ := h
  let E (z : X) (n : ℕ) := (Finset.range (n + 1)).filter fun i ↦ z ∈ s i
  have ha (z n) (hz : z ∈ s n) : n ∈ E z n :=
    Finset.mem_filter.mpr ⟨Finset.mem_range.mpr (Nat.lt_succ_self _), hz⟩
  have he (z n) (i) (hi : i ∈ E z n) : z ∈ s i := (Finset.mem_filter.mp hi).2
  refine ⟨fun z n ↦ r (E z n), fun n ↦ ?_, fun n z hz ↦ ?_, ?_⟩
  · exact (((Finset.range (n + 1)).powerset.finite_toSet).image r).subset
      (image_subset_iff.mpr fun z _ ↦ ⟨E z n, Finset.mem_powerset.mpr (Finset.filter_subset _ _),
        rfl⟩)
  · exact (hd ∅ (E z n) ⟨Finset.empty_subset _, fun h ↦ Finset.notMem_empty _ (h (ha z n hz))⟩
      ⟨z, he z n⟩).trans_le hr
  intro z i j _ hj hij
  refine hd _ _ ⟨?_, ?_⟩ ⟨z, he z j⟩
  · exact Finset.filter_subset_filter _ (Finset.range_mono (Nat.succ_le_succ hij.le))
  intro h
  exact hij.not_ge (Nat.le_of_lt_succ (Finset.mem_range.mp
    (Finset.mem_filter.mp (h (ha z j hj))).1))

/-- Compact incidence is equivalent to the existence of a countable
ordinal bound on the ranks. -/
theorem compact_iff_ranked :
    CompactIncidence s ↔ ∃ β : Ordinal.{0}, β < ω₁ ∧ Ranked β s := by
  refine ⟨fun h ↦ ?_, fun ⟨_, _, h⟩ ↦ h.compactIncidence⟩
  have hw := wellFounded h
  let r := WellFounded.rank (Child s)
  have hc (F : Finset ℕ) : r F < ω₁ := by
    induction F using hw.induction with
    | h F ih =>
      rw [show r = WellFounded.rank (Child s) from rfl, WellFounded.rank_eq]
      exact Ordinal.iSup_lt_omega_one fun G ↦ (isSuccLimit_omega 1).succ_lt (ih _ G.property)
  exact ⟨r ∅, hc _, ranked_of_nerve ⟨r, le_rfl, fun F G he hg ↦
    WellFounded.rank_lt_of_rel (show Child s G F from ⟨he, hg⟩)⟩⟩

end TopologyByExample.Alpha.Overlap
