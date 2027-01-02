/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Parameters
public import TopologyByExample.Theorems.AlphaRigidity.Derived
public import TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProfile

/-!
# Splitting orthogonality tests by a partitioner

One family lives almost entirely on a set and the other almost
entirely off it. In this case all five α-properties on their union
are exactly the conjunction of the individual properties.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

namespace Orthogonal

variable {A B : Set (Set ℕ)} {T : Set ℕ}

variable {k : Kind}

private theorem paste {C : Set (Set ℕ)} {P Q : Set ℕ}
    (ha : @Space k ℕ (topology A)) (hb : @Space k ℕ (topology B))
    (he : ∀ S ⊆ P, Avoids A S ↔ Avoids C S) (hf : ∀ S ⊆ Q, Avoids B S ↔ Avoids C S)
    (hp : 0 ∈ P) (hq : 0 ∈ Q) (hu : P ∪ Q = univ) :
    @Space k ℕ (topology C) := by
  let := topology C
  have part {D : Set (Set ℕ)} {R : Set ℕ} (hr : 0 ∈ R) (hd : @Space k ℕ (topology D))
      (h : ∀ S ⊆ R, Avoids D S ↔ Avoids C S) : Selects k (⟨0, hr⟩ : R) := by
    apply @Selects.restrict ℕ R (topology D) _ k 0 _ Subtype.val
      (space_iff_zero.mp hd) Subtype.val_injective
    intro S
    rw [← converges_image_iff IsEmbedding.subtypeVal (show (⟨0, hr⟩ : R).val = 0 from rfl),
      converges_iff, converges_iff]
    exact h _ (image_subset_iff.mpr fun z _ ↦ z.property)
  apply space_iff_zero.mpr
  exact Selects.of_pair (part hp ha he) (part hq hb hf) (hu.symm ▸ univ_mem)

private theorem empty_tests (k : Kind) : @Space k ℕ (topology ∅) := by
  let := topology ∅
  apply space_iff_zero.mpr
  apply Selects.weaken (k := .one) _ (by cases k <;> decide)
  intro s hs _
  exact ⟨⋃ i, s i, Subset.rfl, to_countable _, (hs 0).2.1.mono (subset_iUnion s 0),
    (converges_iff _ _).mpr (fun _ h ↦ h.elim),
    fun i ↦ finite_empty.subset fun z hz ↦ (hz.2 (mem_iUnion.mpr ⟨i, hz.1⟩)).elim⟩

private theorem vacuous (h : Avoids B T) {S : Set ℕ} (hs : S ⊆ insert 0 T) :
    Avoids B S := by
  intro b hb
  refine ((h b hb).insert 0).subset fun z hz ↦ ?_
  exact (hs hz.1).imp_right fun ht ↦ ⟨ht, hz.2⟩

private theorem union_iff {S : Set ℕ} : Avoids (A ∪ B) S ↔ Avoids A S ∧ Avoids B S := by
  refine ⟨fun h ↦ ⟨fun a ha ↦ h a (.inl ha), fun b hb ↦ h b (.inr hb)⟩, ?_⟩
  exact fun h _ hc ↦ hc.elim (h.1 _) (h.2 _)

private theorem retain (ha : Avoids A Tᶜ) (hb : Avoids B T)
    (h : @Space k ℕ (topology (A ∪ B))) : @Space k ℕ (topology A) := by
  refine paste (P := insert 0 T) (Q := insert 0 Tᶜ) h (empty_tests k) ?_ ?_
    (mem_insert _ _) (mem_insert _ _) (by ext; simp; tauto)
  · exact fun _ hs ↦ union_iff.trans (and_iff_left (vacuous hb hs))
  exact fun _ hs ↦ ⟨fun _ ↦ vacuous ha hs, fun _ _ he ↦ he.elim⟩

/-- Distributing the tests between two almost disjoint supports
splits every α-property as a conjunction. -/
theorem partition_iff (ha : Avoids A Tᶜ) (hb : Avoids B T) :
    @Space k ℕ (topology (A ∪ B)) ↔
      @Space k ℕ (topology A) ∧ @Space k ℕ (topology B) := by
  constructor
  · intro h
    refine ⟨retain ha hb h, retain (T := Tᶜ) (by simpa using hb) ha ?_⟩
    rwa [union_comm]
  rintro ⟨h, h'⟩
  refine paste (P := insert 0 T) (Q := insert 0 Tᶜ) h h' ?_ ?_
    (mem_insert _ _) (mem_insert _ _) (by ext; simp; tauto)
  · exact fun _ hs ↦ ((union_iff).trans (and_iff_left (vacuous hb hs))).symm
  exact fun _ hs ↦ ((union_iff).trans (and_iff_right (vacuous ha hs))).symm

end Orthogonal

end TopologyByExample.Alpha
