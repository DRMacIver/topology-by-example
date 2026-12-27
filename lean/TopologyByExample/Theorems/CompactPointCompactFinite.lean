/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactPointLate
public import TopologyByExample.Theorems.CompactPointOrder
public import Mathlib.Order.OrderIsoNat

/-!
# Every compact set meets only finitely many batches

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CompactPoint

variable {X : Type} [TopologicalSpace X] [LinearOrder X] [WellFoundedLT X]
variable {B : Bounds X} {V D : X → Set X}

theorem Ordered.compact_finite (h : Ordered B V D) (hl : B.Late)
    {K : Set X} (hk : IsCompact K) : {i | (D i ∩ K).Nonempty}.Finite := by
  let J := {i | (D i ∩ K).Nonempty}
  by_contra hn
  have : Infinite J := Set.Infinite.to_subtype hn
  obtain ⟨u, hu | hu⟩ := Infinite.exists_strictMono_or_strictAnti J
  · choose p hp using fun n ↦ (u n).property
    have he := hl p (fun n i _ m hm ↦ h.later _ _ (show (u n).val < (u m).val from hu hm)
      (p n) (hp n).1 (p m) (hp m).1 i) K hk
    exact infinite_univ (he.subset fun n _ ↦ (hp n).2)
  exact not_strictAnti_of_wellFoundedLT u hu

/-- In each batch number the centres injectively. A single position
in that numbering meets any given compact set finitely often. -/
theorem Ordered.numbering (h : Ordered B V D) (hl : B.Late) :
    ∃ r : X → X → ℕ, ∀ n : ℕ, ∀ K : Set X, IsCompact K →
      {x ∈ K | ∃ i, x ∈ D i ∧ r i x = n}.Finite := by
  choose r hr using fun i ↦ countable_iff_exists_injOn.mp (h.countable i)
  refine ⟨r, fun n K hk ↦ ?_⟩
  have h1 (i) : {x ∈ D i | r i x = n}.Subsingleton :=
    fun _ hx _ hy ↦ hr i hx.1 hy.1 (hx.2.trans hy.2.symm)
  refine ((h.compact_finite hl hk).biUnion fun i _ ↦ (h1 i).finite).subset ?_
  rintro x ⟨hx, i, hi, he⟩
  exact mem_iUnion₂.mpr ⟨i, ⟨x, hi, hx⟩, hi, he⟩

end TopologyByExample.CompactPoint
