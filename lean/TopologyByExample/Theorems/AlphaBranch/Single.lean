/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Gamma
public import TopologyByExample.Theorems.TinyBundle014
import all TopologyByExample.Theorems.TinyBundle002
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.GammaSelection

/-!
# Ordinary γ-selection as a uniform α-test

An indexed selection is required to work eventually at each point.
For the ordinary selection principle, only the range of the choices
must be a γ-cover. Thin to disjoint ranges first to ensure that repeated
choices cannot hide infinitely many missed rows.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Orthogonal

open SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S : Set X}

/-- Ordinary open γ-selection gives indexed selections. -/
theorem indexed_of_single (h : SOne (gammaCovers X) (gammaCovers X)) :
    IsEventualSelectionSet (univ : Set X) := by
  classical
  intro U ho he
  let P (i : ℕ) := ∃ k, U i k = univ
  by_cases hP : ∀ i, P i
  · choose g hg using hP
    exact ⟨g, fun x _ ↦ Eventually.of_forall fun n ↦ (hg n).symm ▸ mem_univ x⟩
  obtain ⟨j, hj⟩ := not_forall.mp hP
  let r (i) := if P i then j else i
  have hr (i) : ¬P (r i) := by
    unfold r
    split <;> assumption
  have hu (i) : range (U (r i)) ∈ gammaCovers X :=
    range_mem_gammaCovers_of_eventually _ (ho _) (fun k hk ↦ hr i ⟨k, hk⟩)
      fun x ↦ he x (mem_univ _) _
  obtain ⟨w, hi, hw⟩ := choose_distinct (fun m ↦ range (U (r m.unpair.1)))
    (fun _ ↦ (hu _).2.infinite)
  let V (n k) := w (Nat.pair n k)
  have hv (n k) : V n k ∈ range (U (r n)) := by
    simpa only [V, Nat.unpair_pair] using hw (Nat.pair n k)
  have hV (n) : range (V n) ∈ gammaCovers X :=
    range_mem_gammaCovers_of_eventually _
      (fun k ↦ (hu n).1.isOpen _ (hv n k))
      (fun k hk ↦ (hu n).1.not_univ (hk ▸ hv n k))
      ((hu n).2.eventually_mem_of_injective (hv n)
        (fun _ _ h ↦ (Nat.pair_eq_pair.mp (hi h)).2))
  obtain ⟨A, ha, hA⟩ := h (fun n ↦ range (V n)) hV
  have hai : Injective A := by
    intro n m h
    obtain ⟨k, hk⟩ := ha n
    obtain ⟨l, hl⟩ := ha m
    exact (Nat.pair_eq_pair.mp (hi (hk.trans (h.trans hl.symm)))).1
  have hc (n) : ∃ k, A n ⊆ U n k := by
    by_cases hp : P n
    · obtain ⟨k, hk⟩ := hp
      exact ⟨k, hk.symm ▸ subset_univ _⟩
    obtain ⟨k, hk⟩ := ha n
    have h' := hv n k
    rw [show r n = n from ite_eq_right hp, hk] at h'
    obtain ⟨l, hl⟩ := h'
    exact ⟨l, hl.symm.subset⟩
  choose g hg using hc
  exact ⟨g, fun x _ ↦ (hA.2.eventually_mem_of_injective (fun n ↦ mem_range_self n) hai x).mono
    fun n hn ↦ hg n hn⟩

/-- Indexed selection supplies ordinary open γ-selection on every
continuous image of the subspace. -/
theorem single_image (h : IsEventualSelectionSet S)
    {p : S → Y} (hp : Continuous p) (hs : Surjective p) :
    SOne (gammaCovers Y) (gammaCovers Y) := by
  intro U hu
  choose V hv hi using fun n ↦ (hu n).2.exists_injective_seq
  let R (n k) := (p ⁻¹' V n k)ᶜ
  have hr (n k) : IsClosed (R n k) :=
    (((hu n).1.isOpen _ (hv n k)).preimage hp).isClosed_compl
  have he (x : S) (n) : ∀ᶠ k in atTop, x ∉ R n k :=
    ((hu n).2.eventually_mem_of_injective (hv n) (hi n) (p x)).mono
      fun _ hx ↦ not_not.mpr hx
  obtain ⟨g, hg⟩ := (four_closed_iff.mpr h).diagonal
    (fun _ h n ↦ (finite_Iic n).isClosed_biUnion fun i _ ↦ h i) R hr he
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hu n).1.isOpen _ (hv n _)) (fun n hn ↦ (hu n).1.not_univ (hn ▸ hv n _)) ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := hs y
  exact (hg x).mono fun _ hx ↦ not_not.mp hx

/-- Closed-membership α₂ tests ordinary open γ-selection. -/
theorem two_closed_iff_single :
    OnFamilies .two (fun U : Set S ↦ IsClosed U) ↔ SOne (gammaCovers S) (gammaCovers S) :=
  two_closed_iff.trans
    ⟨fun h ↦ single_image h continuous_id surjective_id,
      fun h ↦ (indexed_of_single h).of_subtype⟩

end TopologyByExample.Alpha.Orthogonal
