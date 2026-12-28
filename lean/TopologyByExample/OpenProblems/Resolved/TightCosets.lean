/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.TowerBase

/-!
# Countably tight points of compactifications of coset spaces

A Hausdorff compactification of G/H with countable tightness at a single
point of G/H forces metrizability, for every compact subgroup H of a
topological group G. This answers TBE-OP-2420 and TBE-OP-0859 in ZFC.

The proof uses the countable selection rule from `TowerPins`, the minimal
left ideal construction from `TowerIdeal` and the compact uniform space
of a Cauchy tower from `TowerCore`. The final passage from a countable
base to a metric and the reduction to the identity coset follow Deklan
Webster's `CosetSpace` and `CosetCompactification`.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TightCosets

variable {G Q B : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {H : Subgroup G}
  [TopologicalSpace Q] {q : G → Q} [TopologicalSpace B] [CompactSpace B] [T2Space B] {e : Q → B}

private theorem metrizable (hq : IsQuotientMap q)
    (hqH : ∀ x y : G, q x = q y ↔ x⁻¹ * y ∈ H) (hH : IsCompact (H : Set G))
    (he : IsEmbedding e) (ht : TightBase.TightAt (e (q 1))) : MetrizableSpace Q := by
  have := he.t2Space
  have h : Selection H := selection hq hqH hH he ht
  obtain ⟨T, hs⟩ := exists_small_tower hH h
  let A : Frame G := ⟨H, hH, T, hs⟩
  exact CompactCosets.metrizableSpace hq hqH hH (A.coset_base hq hqH h)

/-- TBE-OP-2420. Countable tightness at one coset suffices. -/
public theorem op2420 :
    QagtPartQ2.ArhangelskiiCosetSpaceCompactificationCountableTightnessMetrizable := by
  intro G _ _ H Q _ q _ _ hH hq hqH B _ e _ _ he _ ⟨a, ha⟩
  obtain ⟨g, rfl⟩ := hq.surjective a
  refine metrizable (q := fun x ↦ q (g * x))
    (hq.comp (Homeomorph.mulLeft g).isQuotientMap) (fun x y ↦ ?_) hH he ?_
  · rw [hqH]
    simp [mul_assoc]
  · simpa only [mul_one] using (show TightBase.TightAt (e (q g)) from ha)

/-- TBE-OP-0859. Take the trivial subgroup. -/
public theorem op0859 :
    ArhangelskiiTkachenkoGroups1.At477GroupCompactificationCountablyTightAtGroupPointsMetrizable :=
  fun G bG _ _ _ e _ _ _ _ he _ ht ↦
    metrizable (H := ⊥) (q := id) .id (fun x y ↦ by simp [inv_mul_eq_one])
      (by simp) he (ht 1)

end TopologyByExample.OpenProblems.Resolved.TightCosets
