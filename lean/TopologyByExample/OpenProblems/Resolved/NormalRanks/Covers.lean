/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Ranks
public import TopologyByExample.OpenProblems.Definitions
import TopologyByExample.OpenProblems.Resolved.DiscreteChains
import Mathlib.Tactic

/-!
# Covering properties of the modified scale

For each point choose a coordinate below the endpoint, and allow its value
to decrease. Any countably many such neighborhoods can be avoided by taking
a scale point with a sufficiently high tail and filling its prefix with endpoints.
Increasing covers, on the other hand, have countable subcovers by the discrete
closure property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

/-- In a well-ordering of a chain of open sets, the successive records under
inclusion form an increasing subcover. -/
theorem chain {X J : Type} [TopologicalSpace X]
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S))
    (U : J → Set X) (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i)
    (hm : ∀ i j, U i ⊆ U j ∨ U j ⊆ U i) :
    ∃ D : Set J, D.Countable ∧ ∀ x, ∃ i ∈ D, x ∈ U i := by
  classical
  let : LinearOrder J := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT J := ⟨(IsWellOrder.wf (α := J) (r := WellOrderingRel)).apply⟩
  let I := {i : J // ∀ j : J, j < i → U j ⊆ U i}
  let V (i : I) := U i.val
  have mono : Monotone V := by
    intro i j hij
    rcases lt_or_eq_of_le hij with h | rfl
    · exact j.property _ h
    exact le_rfl
  have cov (x : X) : ∃ i, x ∈ V i := by
    have h : {i : J | x ∈ U i}.Nonempty := hc x
    let i := wellFounded_lt.min _ h
    have hi : x ∈ U i := wellFounded_lt.min_mem _ h
    refine ⟨⟨i, fun j hj ↦ ?_⟩, hi⟩
    exact (hm j i).resolve_right fun he ↦
      wellFounded_lt.not_lt_min {i : J | x ∈ U i} (he hi) hj
  obtain ⟨D, hd', hv⟩ := DiscreteCp.chain_subcover hd V
    (fun i ↦ ho _) mono cov
  refine ⟨Subtype.val '' D, hd'.image _, fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := hv x
  exact ⟨_, mem_image_of_mem _ hi, hx⟩

theorem linear_of_discrete {X : Type} [TopologicalSpace X]
    (hd : ∀ S : Set X, IsDiscrete S → IsLindelof (closure S)) : LinearlyLindelofSpace X := by
  intro 𝒰 ho hc hm
  obtain ⟨D, hd', hv⟩ := chain hd (fun i : 𝒰 ↦ i.val) (fun i ↦ ho _ i.property)
    (fun x ↦ by
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ 𝒰 by rw [hc]; trivial)
      exact ⟨⟨U, hu⟩, hx⟩)
    (fun i j ↦ hm _ i.property _ j.property)
  refine ⟨Subtype.val '' D, image_subset_iff.mpr (fun i _ ↦ i.property), hd'.image _,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨i, hi, hx⟩ := hv x
  exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hi, hx⟩

namespace Scale

variable (s : Scale)

instance : Small.{0} s.Pt := by
  have : ∀ n, Small.{0} (s.Level n) := fun n ↦ by
    have := Ordinal.small_Iic (s.κ n).ord
    exact small_of_injective (f := fun x : s.Level n ↦ (⟨x.val, x.le⟩ : Iic (s.κ n).ord))
      fun _ _ h ↦ Step.ext (congrArg Subtype.val h)
  have : Small.{0} (∀ n, s.Level n) := small_Pi s.Level
  exact small_of_injective s.inject

theorem not_lindelof : ¬ LindelofSpace s.Pt := by
  intro h
  choose k hk using fun x : s.Pt ↦ (Pt.below s x).exists
  let U (x : s.Pt) := {y : s.Pt | (y.seq (k x)).val ≤ (x.seq (k x)).val}
  have hu (x : s.Pt) : U x ∈ 𝓝 x :=
    (s.open_at (k x) (Step.initial _)).mem_nhds (show (x.seq (k x)).val ≤ _ from le_rfl)
  obtain ⟨D, hd, hv⟩ := LindelofSpace.elim_nhds_subcover U hu
  let b (n : ℕ) (x : D) := if k x.val = n then (x.val.seq n).val else 0
  have hb (n : ℕ) (x : D) : b n x < (s.κ n).ord := by
    unfold b
    split
    · subst n
      exact hk _
    exact (s.highLast n).1
  choose g hg hg' using fun n ↦ small_bound (s.κ_isRegular n)
    ((Cardinal.mk_le_aleph0_iff.mpr hd.to_subtype).trans_lt
      (Cardinal.aleph0_lt_lift.mpr (s.aleph0_lt_κ n))) (b n) (hb n)
  obtain ⟨β, he, hβ⟩ := s.f_cofinal g hg
  obtain ⟨m, hm⟩ := eventually_atTop.mp hβ
  let y := s.join m (fun i ↦ s.last i) β he
  have hy (n : ℕ) : g n < (y.seq n).val := by
    rcases lt_or_ge n m with hn | hn
    · simpa [y, join, hn, last] using hg n
    rw [show (y.seq n).val = s.f β n from s.join_tail hn]
    exact hm n hn
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, U x by rw [hv]; trivial)
  have hl : (x.seq (k x)).val ≤ g (k x) := by simpa [b] using hg' (k x) ⟨x, hx⟩
  exact (hy _).not_ge (le_trans hxy hl)

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
