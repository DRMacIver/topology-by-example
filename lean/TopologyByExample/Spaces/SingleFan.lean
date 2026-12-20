/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColouredFan
public import TopologyByExample.Spaces.SingleLadder
import all TopologyByExample.Spaces.ColouredFan
import all TopologyByExample.Theorems.CoverGames

/-!
# Single selections of compact covers in a coloured fan

The stronger bound for a single colour applies to every open set
containing the corresponding tip. It bounds its omission by a finite
union of supports together with finitely many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Coloured.Single

open Fan CoverGames

/-- Avoiding all high colours implies avoiding the next one. -/
def System.supports (d : System) : Supports :=
  ⟨d.A, d.t, d.small, d.almost, d.large, fun B hc n hh ↦
    d.bounded B hc (n + 1) (fun i hi ↦ hh i (hi.symm ▸ Nat.lt_succ_self n))⟩

variable {d : System}

private theorem one_option {U : Set (Set (Fan d.supports))} (hu : Legal .compact U)
    (m : ℕ) (F B : Finset I) :
    ∃ s ∈ exceptions m U, Disjoint ((⋃ i ∈ F, d.A i) ∪ ↑B) s := by
  classical
  let K : Set (Fan d.supports) := (tip '' Iic m ∪ ⋃ i ∈ F, piece d.supports i) ∪
    pt '' (B : Set I)
  have hk : IsCompact K := (((finite_Iic m).image tip).isCompact.union
    (F.finite_toSet.isCompact_biUnion fun i _ ↦ compact_piece i)).union
      (B.finite_toSet.image pt).isCompact
  obtain ⟨u, h, hs⟩ := hu.2.2.2 K hk
  refine ⟨missed u, ⟨u, ⟨h, fun n hn ↦ hs (Or.inl (Or.inl (mem_image_of_mem tip hn)))⟩,
    rfl⟩, Set.disjoint_left.mpr ?_⟩
  rintro a (ha|ha) hm
  · obtain ⟨i, hi, hai⟩ := mem_iUnion₂.mp ha
    exact hm (hs (Or.inl (Or.inr (mem_iUnion₂.mpr ⟨i, hi,
      mem_insert_of_mem _ (mem_image_of_mem _ hai)⟩))))
  exact hm (hs (Or.inr (mem_image_of_mem _ ha)))

private theorem select_one (U : ℕ → Set (Set (Fan d.supports))) (hu : ∀ m, Legal .compact (U m)) :
    ∃ W : ℕ → Set (Fan d.supports), (∀ m, W m ∈ U m) ∧
      ∀ K, IsCompact K → ∃ m, K ⊆ W m := by
  classical
  have small (m : ℕ) : ∀ s ∈ exceptions m (U m),
      ∃ F : Finset I, (s \ ⋃ i ∈ F, d.A i).Finite := by
    rintro _ ⟨u, ⟨h, ht⟩, rfl⟩
    have ho := (hu m).2.1 _ h
    have h0 := ht 0 (Nat.zero_le _)
    apply d.bounded _ (missed_countable ho h0) 0
    intro i hi
    have hx : tip (d.supports.t i) ∈ u := ht _ (show d.t i ≤ m from hi.le.trans (Nat.zero_le m))
    exact (ho i hx).subset fun _ ha ↦ ⟨ha.2, ha.1⟩
  obtain ⟨S, hs, hg⟩ := d.choose (fun m ↦ exceptions m (U m)) small
    (fun m ↦ one_option (hu m) m)
  choose W hw he using fun m ↦
    (show ∃ u ∈ {u ∈ U m | ∀ n ≤ m, tip n ∈ u}, missed u = S m from hs m)
  refine ⟨W, fun m ↦ (hw m).1, ?_⟩
  intro K hk
  obtain ⟨N, hN⟩ := bound_tips hk
  obtain ⟨F, hF⟩ := d.supports.bounded _ (countable_trace hk) N
    (fun i hi ↦ high_finite hk (fun ht ↦ hi.not_ge (hN _ ht)))
  obtain ⟨m, hm, hd⟩ := hg F hF.toFinset N
  refine ⟨m, ?_⟩
  rintro (n|a) h
  · exact (hw m).2 n ((hN n h).trans hm)
  by_contra hn
  have ha : a ∈ S m := he m ▸ (show a ∈ missed (W m) from hn)
  refine Set.disjoint_left.mp hd ?_ ha
  by_cases hi : a ∈ ⋃ i ∈ F, d.A i
  · exact Or.inl hi
  exact Or.inr (hF.mem_toFinset.mpr ⟨h, hi⟩)

/-- Choosing one member from each compact cover suffices to cover every compact set. -/
theorem kRothberger : Wins .compact .one .sequence (Fan d.supports) := by
  classical
  choose! W hw hc using select_one (d := d)
  refine ⟨fun U m ↦ {W U m}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  intro U hu
  refine ⟨fun m ↦ ⟨singleton_subset_iff.mpr (hw U hu m), _, rfl⟩, fun K hk ↦ ?_⟩
  obtain ⟨m, hs⟩ := hc U hu K hk
  exact ⟨_, mem_iUnion.mpr ⟨m, rfl⟩, hs⟩

/-- A coloured fan admitting single choices under diamond. -/
abbrev Space (h : OrdinalCombinatorics.Diamond) :=
  Fan (Classical.choice (exists_system h)).supports

end TopologyByExample.Coloured.Single
