/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Bookkeeping.Coherent
public import TopologyByExample.Forcing.Cichon.Preparation.Fresh
import Mathlib.Data.Set.Finite.Lattice

/-!
# Amalgamating two conditions outside a union of windows

After a common strengthening on two windows, only finitely many shared
coordinates outside them need attention. If those coordinates all depend
on the first window, the required common labels can be chosen simultaneously
by strengthening on that window. Elsewhere disjointness suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u v

namespace TopologyByExample.Forcing.Preparation.Engine

open Assignment

variable {I : Type u} {L : Type v} [Zero L] {d : Layout I} {E : Engine d L}
variable {s t v : Window d} {r : Set I} {u z p : Assignment I L}

private theorem choose_common (hr : r.Finite) (hprev : ∀ i ∈ r, d.before i ≤ s)
    (h : ∀ i ∈ r, ∀ e : d.before i ≤ s, E.basic s u ≤ E.emb e
      (⨆ c, (E.atStep i).rel c (z i) ⊓ (E.atStep i).rel c (p i))) :
    ∃ w, E.Le (s ⊔ t) w u ∧ ∃ a : Assignment I L, ∀ i ∈ r,
      E.basic (d.before i) w ≤ (E.atStep i).rel (a i) (z i) ⊓ (E.atStep i).rel (a i) (p i) := by
  classical
  let _ := hr.fintype
  let F (i : r) (c : L) := E.emb (hprev i i.property)
    ((E.atStep i).rel c (z i) ⊓ (E.atStep i).rel c (p i))
  have hF (i : r) (_ : i ∈ Finset.univ) : E.basic s u ≤ ⨆ c, F i c := by
    have he := h i i.property (hprev i i.property)
    rw [map_iSup] at he
    exact he
  obtain ⟨b, hb, hbu, f, hf⟩ :=
    choose_finite Finset.univ (E.basic s u) (E.basic_ne_bot _ _) F hF
  obtain ⟨w, hwu, hwb⟩ := basic_refine (show E.basic s u ⊓ b ≠ ⊥ by
    rw [inf_eq_right.mpr hbu]
    exact hb)
  let a : Assignment I L :=
    ⟨fun i ↦ if hi : i ∈ r then f ⟨i, hi⟩ else 0, hr.subset fun i hi ↦ by
      by_contra hnot
      exact hi (dite_eq_right hnot)⟩
  refine ⟨splice s w u, splice_mono hwu, a, fun i hi ↦ ?_⟩
  rw [show a i = f ⟨i, hi⟩ from dite_eq_left hi]
  have he := hwb.trans (hf ⟨i, hi⟩ (Finset.mem_univ _))
  exact (basic_emb (hprev i hi)).mp ((splice_le_left s w u).basic.trans he)

/-- Merge z and p, preserving the additional strengthening u on the old
windows. Only coordinates in r may require a genuine choice of label. -/
theorem merge_outside_le (hr : r.Finite)
    (hnew : ∀ i ∈ r, i ∈ v ∧ i ∉ s ∧ i ∉ t ∧ d.before i ≤ s)
    (hdis : ∀ i ∈ v, i ∉ s → i ∉ t → i ∉ r → z i ≠ 0 → p i = 0)
    (hz : E.Le (s ⊔ t) u z) (hp : E.Le (s ⊔ t) u p)
    (h : ∀ i ∈ r, ∀ e : d.before i ≤ s, E.basic s u ≤ E.emb e
      (⨆ c, (E.atStep i).rel c (z i) ⊓ (E.atStep i).rel c (p i))) :
    ∃ w, E.Le (s ⊔ t) w u ∧ E.Le v w z ∧ E.Le v w p := by
  obtain ⟨y, hy, a, ha⟩ := choose_common (t := t) hr (fun i hi ↦ (hnew i hi).2.2.2) h
  let outside := splice r a (splice z.supp z p)
  let w := splice (↑(s ⊔ t) : Set I) y outside
  have hw : E.Le (s ⊔ t) w y := splice_le_left _ _ _
  have htest (i : I) (hi : i ∈ v) : E.basic (d.before i) w ≤
      (E.atStep i).rel (w i) (z i) ⊓ (E.atStep i).rel (w i) (p i) := by
    by_cases hu : i ∈ s ⊔ t
    · exact le_inf (((hw.trans hy).trans hz).rel hu) (((hw.trans hy).trans hp).rel hu)
    rw [show w i = outside i from splice_out _ _ hu]
    by_cases hir : i ∈ r
    · have hle : d.before i ≤ s ⊔ t := (hnew i hir).2.2.2.trans le_sup_left
      rw [show outside i = a i from splice_in _ _ hir]
      exact (hw.mono hle).basic.trans (ha i hir)
    rw [show outside i = splice z.supp z p i from splice_out _ _ hir]
    by_cases hzi : i ∈ z.supp
    · have hp0 := hdis i hi (fun h ↦ hu (Or.inl h)) (fun h ↦ hu (Or.inr h)) hir hzi
      rw [splice_in z p hzi, hp0, Step.refl, Step.weakest, inf_top_eq]
      exact le_top
    · have hz0 : z i = 0 := not_ne_iff.mp hzi
      rw [splice_out z p hzi, hz0, Step.weakest, Step.refl, inf_top_eq]
      exact le_top
  exact ⟨w, hw.trans hy,
    le_of_test fun i hi ↦ basic_le.mp ((htest i hi).trans inf_le_left),
    le_of_test fun i hi ↦ basic_le.mp ((htest i hi).trans inf_le_right)⟩

/-- The case where every new shared coordinate has the whole first window
as its dependency set. -/
theorem merge_outside (hr : r.Finite)
    (hnew : ∀ i ∈ r, i ∈ v ∧ i ∉ s ∧ i ∉ t ∧ d.before i = s)
    (hdis : ∀ i ∈ v, i ∉ s → i ∉ t → i ∉ r → z i ≠ 0 → p i = 0)
    (hz : E.Le (s ⊔ t) u z) (hp : E.Le (s ⊔ t) u p)
    (h : ∀ i ∈ r, ∀ e : d.before i = s, E.basic s u ≤ E.emb e.le
      (⨆ c, (E.atStep i).rel c (z i) ⊓ (E.atStep i).rel c (p i))) :
    ∃ w, E.Le (s ⊔ t) w u ∧ E.Le v w z ∧ E.Le v w p :=
  merge_outside_le hr (fun i hi ↦ by
    obtain ⟨hv, hs, ht, he⟩ := hnew i hi
    exact ⟨hv, hs, ht, he.le⟩) hdis hz hp (fun i hi _ ↦ h i hi (hnew i hi).2.2.2)

/-- A fixed finite assignment eventually misses every new coordinate outside
the old windows and the common root. -/
theorem eventually_disjoint {a : ℕ → Assignment I L}
    (hdis : ∀ m n : ℕ, m ≠ n → ∀ i ∈ v, i ∉ s → i ∉ t → i ∉ r →
      a m i ≠ 0 → a n i ≠ 0 → False) (z : Assignment I L) :
    ∃ K : ℕ, ∀ n ≥ K, ∀ i ∈ v, i ∉ s → i ∉ t → i ∉ r → z i ≠ 0 → a n i = 0 := by
  let bad (i : I) := {n : ℕ | i ∈ v ∧ i ∉ s ∧ i ∉ t ∧ i ∉ r ∧ a n i ≠ 0}
  have hb (i : I) : (bad i).Subsingleton := by
    rintro m ⟨hi, hs, ht, hr, hm⟩ n hn
    exact Classical.byContradiction fun h ↦ hdis m n h i hi hs ht hr hm hn.2.2.2.2
  obtain ⟨K, hK⟩ := (z.supp_finite.biUnion fun i _ ↦ (hb i).finite).bddAbove
  refine ⟨K + 1, fun n hn i hi hs ht hr hz ↦ ?_⟩
  by_contra he
  exact (Nat.not_le_of_gt hn) (hK (Set.mem_iUnion₂.mpr ⟨i, hz, hi, hs, ht, hr, he⟩))

end TopologyByExample.Forcing.Preparation.Engine
