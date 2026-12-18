/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Tactic.TypeStar

/-!
# Principal upper sets as a Scott k-network

A countable family of principal upper sets refining all open sets pointwise
automatically covers every compact subset by finitely many members inside
any prescribed open neighbourhood.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [h : ScottTopologySpace X]

/-- If the principal upper sets of countably many points form a network in
a Scott space, they form a k-network. -/
theorem isKNetwork_of_scott_generators {S : Set X} (hc : S.Countable)
    (hS : ∀ U, IsOpen U → ∀ x ∈ U, ∃ y ∈ S ∩ U, SpecLE y x) :
    IsKNetwork ((fun x ↦ {z | SpecLE x z}) '' S) := by
  let up (x : X) := {z | SpecLE x z}
  intro K hk U ho hs
  by_contra hf
  have : Countable S := hc.to_subtype
  obtain ⟨e, he⟩ := Countable.exists_injective_nat S
  have bad (n : ℕ) : ∃ x ∈ K, ∀ y : S, y.val ∈ U → e y ≤ n → ¬SpecLE y.val x := by
    by_contra! hb
    let A := {y : S | y.val ∈ U ∧ e y ≤ n}
    have ha : A.Finite := ((finite_Iic n).preimage he.injOn).subset fun y hy ↦ hy.2
    refine hf ⟨(up ∘ Subtype.val) '' A, ?_, ha.image _, ?_, ?_⟩
    · rintro _ ⟨y, _, rfl⟩
      exact mem_image_of_mem up y.property
    · intro x hx
      obtain ⟨y, hy, hy', hyx⟩ := hb x hx
      exact mem_sUnion.mpr ⟨_, ⟨y, ⟨hy, hy'⟩, rfl⟩, hyx⟩
    · intro x hx
      obtain ⟨_, ⟨y, hy, rfl⟩, hyx⟩ := mem_sUnion.mp hx
      exact specLE_iff_forall_isOpen.mp hyx U ho hy.1
  choose x hx hx' using bad
  let V (m : ℕ) := {z ∈ U | ∀ n ≥ m, ¬SpecLE z (x n)}
  have hv (m : ℕ) : IsOpen (V m) := by
    refine (h.isOpen_iff_isScottOpenSpec _).mpr ⟨?_, ?_⟩
    · exact isSaturated_iff_forall_specLE.mpr fun z hz w hzw ↦
        ⟨specLE_iff_forall_isOpen.mp hzw _ ho hz.1, fun n hn hw ↦ hz.2 n hn (hzw.trans hw)⟩
    intro D hne hd s hl hs'
    obtain ⟨d, hdD, hdu⟩ :=
      ((h.isOpen_iff_isScottOpenSpec U).mp ho).2 D hne hd s hl hs'.1
    obtain ⟨y, ⟨hys, hyu⟩, hyd⟩ := hS _ ho _ hdu
    let i : S := ⟨y, hys⟩
    have step (r : ℕ) : ∃ w ∈ D, SpecLE d w ∧ ∀ n ≥ m, n < r → ¬SpecLE w (x n) := by
      induction r with
      | zero => exact ⟨d, hdD, specLE_refl _, fun n _ hn ↦ (Nat.not_lt_zero n hn).elim⟩
      | succ r ih =>
        obtain ⟨w, hw, hdw, hw'⟩ := ih
        by_cases hr : m ≤ r
        · have hbad : ¬∀ b ∈ D, SpecLE b (x r) := fun h ↦ hs'.2 _ hr (hl.2 _ h)
          push Not at hbad
          obtain ⟨b, hb, hb'⟩ := hbad
          obtain ⟨z, hz, hwz, hbz⟩ := hd w hw b hb
          refine ⟨z, hz, hdw.trans hwz, fun n hn hnr hnz ↦ ?_⟩
          rcases Nat.eq_or_lt_of_le (Nat.le_of_lt_succ hnr) with rfl | hlt
          · exact hb' (hbz.trans hnz)
          exact hw' n hn hlt (hwz.trans hnz)
        exact ⟨w, hw, hdw, fun n hn hnr ↦ (hr (hn.trans (Nat.le_of_lt_succ hnr))).elim⟩
    obtain ⟨w, hw, hdw, hw'⟩ := step (e i)
    refine ⟨w, hw, specLE_iff_forall_isOpen.mp hdw _ ho hdu, fun n hn ↦ ?_⟩
    rcases lt_or_ge n (e i) with hlt | hge
    · exact hw' n hn hlt
    exact fun hnw ↦ hx' n i hyu hge ((hyd.trans hdw).trans hnw)
  have hcov : K ⊆ ⋃ m, V m := by
    intro z hz
    obtain ⟨y, ⟨hys, hyu⟩, hyz⟩ := hS _ ho z (hs hz)
    exact mem_iUnion.mpr ⟨e ⟨y, hys⟩, hs hz, fun n hn hzn ↦
      hx' n ⟨y, hys⟩ hyu hn (hyz.trans hzn)⟩
  have hmono : Monotone V := fun _ _ h _ hz ↦ ⟨hz.1, fun n hn ↦ hz.2 n (h.trans hn)⟩
  obtain ⟨n, hn⟩ := hk.elim_directed_cover V hv hcov hmono.directed_le
  exact (hn (hx n)).2 n le_rfl (specLE_refl _)

/-- The principal upper sets form a k-network in a countable Scott space. -/
theorem principalKNetwork_of_countable_scott [Countable X] :
    IsKNetwork (range fun x : X ↦ {z | SpecLE x z}) := by
  rw [← image_univ]
  exact isKNetwork_of_scott_generators countable_univ fun _ _ x hx ↦
    ⟨x, ⟨mem_univ _, hx⟩, specLE_refl _⟩

/-- A countable Scott space has a countable k-network. -/
theorem countableKNetwork_of_countable_scott [Countable X] : CountableKNetwork X :=
  ⟨_, countable_range _, principalKNetwork_of_countable_scott⟩

/-- Every compact subset lies in a finite union of principal upper sets. -/
theorem hemicompact_of_countable_scott [Countable X] : CompactTests.Hemicompact X := by
  let N := range fun x : X ↦ {z | SpecLE x z}
  have hc : ∀ A ∈ N, IsCompact A := by
    rintro _ ⟨x, rfl⟩
    change IsCompact {z | SpecLE x z}
    rw [← saturation_singleton_eq]
    exact isCompact_saturation_singleton _
  let F := {t : Set (Set X) | t.Finite ∧ t ⊆ N}
  have : Countable F := (countable_ofPred_finite_subset (countable_range _)).to_subtype
  have : Nonempty F := ⟨⟨∅, finite_empty, empty_subset _⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat F
  constructor
  refine ⟨fun n ↦ ⋃₀ (e n).val,
    fun n ↦ (e n).property.1.isCompact_sUnion fun A ha ↦ hc A ((e n).property.2 ha), ?_⟩
  intro K hk
  obtain ⟨t, ht, hfin, hcov, _⟩ :=
    principalKNetwork_of_countable_scott K hk univ isOpen_univ (subset_univ K)
  obtain ⟨n, hn⟩ := he ⟨t, hfin, ht⟩
  exact ⟨n, by change K ⊆ ⋃₀ (e n).val; rw [hn]; exact hcov⟩

end TopologyByExample
