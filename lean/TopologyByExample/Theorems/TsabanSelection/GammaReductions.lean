/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaSelection
public import TopologyByExample.Theorems.LeafBundle006

/-!
# Finite selections yielding γ-covers

Selecting a finite family at each stage yields no additional freedom in ω-to-γ or
γ-to-γ selection. For finite unions from covers with no finite subcovers, the
input class can always be reduced to γ-covers in a Lindelöf space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.SelectionPrinciples

variable {X : Type} [TopologicalSpace X]

/-- Finite selections from ω-covers yielding a γ-cover give the Gerlits–Nagy property. -/
theorem sFinite_omega_gamma_iff :
    SFinite (omegaCovers X) (gammaCovers X) ↔ GerlitsNagy X := by
  refine ⟨fun h ↦ selectionS1_of_omegaGamma fun U hu ↦ ?_, fun h ↦ h.sFinite⟩
  obtain ⟨F, hf, hc⟩ := h (fun _ ↦ U) (fun _ ↦ hu)
  exact ⟨_, iUnion_subset hf, hc⟩

omit [TopologicalSpace X] in
private theorem late_members {F : ℕ → Finset (Set X)}
    (hc : IsGammaCover (⋃ n, (F n : Set (Set X)))) :
    ∃ (e : ℕ → ℕ) (v : ℕ → Set X), (∀ n, n ≤ e n) ∧
      (∀ n, v n ∈ F (e n)) ∧ ∀ x, ∀ᶠ n in atTop, x ∈ v n := by
  obtain ⟨u, hu, hi⟩ := hc.exists_injective_seq
  have hex (n : ℕ) : ∃ m ≥ n, ∃ j ≥ n, u m ∈ F j := by
    let S := ⋃ i ∈ Iio n, (F i : Set (Set X))
    have hS : S.Finite := (finite_Iio n).biUnion fun i _ ↦ (F i).finite_toSet
    have hne := (hS.preimage hi.injOn).bddAbove
    obtain ⟨b, hb⟩ := hne
    let m := max b n + 1
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hu m)
    refine ⟨m, (le_max_right _ _).trans (Nat.le_succ _), j, ?_, hj⟩
    exact le_of_not_gt fun h ↦ Nat.not_succ_le_self _
      ((hb (mem_iUnion₂.mpr ⟨j, h, hj⟩)).trans (le_max_left _ _))
  choose m hm e he hd using hex
  refine ⟨e, u ∘ m, he, hd, fun x ↦ ?_⟩
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hc.eventually_mem_of_injective hu hi x)
  exact eventually_atTop.mpr ⟨k, fun n hn ↦ hk _ (hn.trans (hm n))⟩

/-- Finite γ-to-γ selection is equivalent to single γ-to-γ selection. -/
theorem sFinite_gamma_gamma_iff :
    SFinite (gammaCovers X) (gammaCovers X) ↔ SOne (gammaCovers X) (gammaCovers X) := by
  refine ⟨fun h U hu ↦ ?_, fun h ↦ h.sFinite⟩
  choose u hm hi using fun i ↦ (hu i).2.exists_injective_seq
  let V (n k : ℕ) := ⋂ i ∈ Iic n, u i k
  have hv (n) : range (V n) ∈ gammaCovers X := by
    refine range_mem_gammaCovers_of_eventually (V n)
      (fun k ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ (hu i).1.isOpen _ (hm i k))
      (fun k h ↦ (hu n).1.not_univ ?_) (fun x ↦ ?_)
    · have he : u n k = univ := eq_univ_of_forall fun x ↦
        mem_iInter₂.mp (show x ∈ V n k from h ▸ mem_univ _) n (mem_Iic.mpr le_rfl)
      exact he ▸ hm n k
    · exact ((eventually_all_finite (finite_Iic n)).mpr fun i _ ↦
        (hu i).2.eventually_mem_of_injective (hm i) (hi i) x).mono
          fun _ h ↦ mem_iInter₂.mpr h
  obtain ⟨F, hf, hc⟩ := h _ hv
  obtain ⟨e, v, he, hd, ht⟩ := late_members hc.2
  choose k hk using fun n ↦ hf _ (hd n)
  refine ⟨fun n ↦ u n (k n), fun n ↦ hm n _, range_mem_gammaCovers_of_eventually _
    (fun n ↦ (hu n).1.isOpen _ (hm n _))
    (fun n hn ↦ (hu n).1.not_univ (hn ▸ hm n _)) ?_⟩
  intro x
  filter_upwards [ht x] with n hn
  rw [← hk n] at hn
  exact mem_iInter₂.mp hn n (he n)

/-- Restricting the input to any class between γ-covers and open covers preserves
the finite-union principle in Lindelöf spaces. -/
theorem uFinite_iff_open [LindelofSpace X] {A B : Set (Set (Set X))}
    (hl : gammaCovers X ⊆ A) (hu : A ⊆ openCovers X) :
    UFinite A B ↔ UFinite (openCovers X) B := by
  classical
  refine ⟨fun h U hU hn ↦ ?_, fun h ↦ h.mono hu subset_rfl⟩
  choose u hm hc using fun n ↦ (hU n).exists_enumeration
  let V (n k : ℕ) := ⋃₀ (initialSelection (u n) k : Set (Set X))
  have hv (n) : range (V n) ∈ A := hl (gammaCovers_initial_unions (hU n) (hn n) (hm n) (hc n))
  have hvn (n) : NoFiniteSubcover (range (V n)) := by
    intro F hf he
    obtain ⟨k, hk⟩ := exists_bound_finite_subfamily (sUnion_initialSelection_mono (u n)) F hf
    exact hn n _ (initialSelection_subset (hm n) k)
      (eq_univ_of_univ_subset (he.ge.trans hk))
  obtain ⟨D, hd, he⟩ := h _ hv hvn
  choose j hj using fun n (w : D n) ↦ hd n w.property
  let F (n) := (D n).attach.biUnion fun w ↦ initialSelection (u n) (j n w)
  have hf (n) : (F n : Set (Set X)) ⊆ U n := by
    intro v hv
    obtain ⟨w, _, hw⟩ := Finset.mem_biUnion.mp hv
    exact initialSelection_subset (hm n) _ hw
  have eq (n) : ⋃₀ (F n : Set (Set X)) = ⋃₀ (D n : Set (Set X)) := by
    ext x
    constructor
    · rintro ⟨v, hv, hx⟩
      obtain ⟨w, _, hw⟩ := Finset.mem_biUnion.mp hv
      exact ⟨_, w.property, (hj n w) ▸ (show x ∈ V n (j n w) from ⟨_, hw, hx⟩)⟩
    · rintro ⟨v, hv, hx⟩
      let w : D n := ⟨v, hv⟩
      have hx' : x ∈ V n (j n w) := by rw [hj]; exact hx
      obtain ⟨r, hr, hx⟩ := hx'
      exact ⟨r, Finset.mem_biUnion.mpr ⟨w, Finset.mem_attach _ w, hr⟩, hx⟩
  exact ⟨F, hf, by simpa only [eq] using he⟩

end TopologyByExample.SelectionPrinciples
