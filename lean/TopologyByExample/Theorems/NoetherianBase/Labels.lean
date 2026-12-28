/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.Outer

/-!
# Proving the ascending chain condition by labels

Comparable sets can be analysed in successive fibres of a decreasing label.
Choosing a minimal label reduces the maximal-element problem to just one fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase

variable {X D I : Type} {P : Set D} {f g : D → Set X}

/-- If inclusion decreases a well-founded label, it suffices to verify the ascending
chain condition for each label separately. Equal labels are allowed. -/
theorem Noetherian.by_label {r : I → I → Prop} (wf : WellFounded r) (q : D → I)
    (h : ∀ i ∈ P, ∀ j ∈ P, f i ⊆ f j → q i = q j ∨ r (q j) (q i))
    (hf : ∀ y, Noetherian (f '' {i ∈ P | q i = y})) :
    Noetherian (f '' P) := by
  intro S hs hn
  let T := {i ∈ P | f i ∈ S}
  have ht : T.Nonempty := by
    obtain ⟨A, ha⟩ := hn
    obtain ⟨i, hi, rfl⟩ := hs ha
    exact ⟨i, hi, ha⟩
  obtain ⟨_, ⟨i, ⟨hi, his⟩, rfl⟩, hmin⟩ := wf.has_min _ (ht.image q)
  let M := f '' {j ∈ P | q j = q i}
  have hm : (S ∩ M).Nonempty := ⟨f i, his, i, ⟨hi, rfl⟩, rfl⟩
  obtain ⟨_, ⟨ha, j, ⟨hj, hji⟩, rfl⟩, hmax⟩ := hf (q i) _ inter_subset_right hm
  refine ⟨f j, ha, fun B hb hle ↦ ?_⟩
  obtain ⟨k, hk, rfl⟩ := hs hb
  apply hmax _ ⟨hb, ?_⟩ hle
  refine ⟨k, ⟨hk, ?_⟩, rfl⟩
  rcases h j hj k hk hle with he | he
  · exact he.symm.trans hji
  · exact (hmin _ ⟨k, ⟨hk, hb⟩, rfl⟩ (hji ▸ he)).elim

/-- The same reduction for labels that agree on all comparable pairs. -/
theorem Noetherian.by_equal_label (q : D → I)
    (h : ∀ i ∈ P, ∀ j ∈ P, f i ⊆ f j → q i = q j)
    (hf : ∀ y, Noetherian (f '' {i ∈ P | q i = y})) :
    Noetherian (f '' P) :=
  Noetherian.by_label WellOrderingRel.isWellOrder.wf q
    (fun i hi j hj h' ↦ Or.inl (h i hi j hj h')) hf

/-- Transfer maximality when two families have exactly the same inclusions. -/
theorem Noetherian.transfer (hg : Noetherian (g '' P))
    (h : ∀ i ∈ P, ∀ j ∈ P, f i ⊆ f j ↔ g i ⊆ g j) :
    Noetherian (f '' P) := by
  intro S hs hn
  let T := {i ∈ P | f i ∈ S}
  have ht : T.Nonempty := by
    obtain ⟨A, ha⟩ := hn
    obtain ⟨i, hi, rfl⟩ := hs ha
    exact ⟨i, hi, ha⟩
  obtain ⟨_, ⟨i, ⟨hi, his⟩, rfl⟩, hmax⟩ := hg _ (image_mono
    (show T ⊆ P from fun _ ht ↦ ht.1)) (ht.image g)
  refine ⟨f i, his, fun B hb hle ↦ ?_⟩
  obtain ⟨j, hj, rfl⟩ := hs hb
  exact (h j hj i hi).mpr (hmax _ ⟨j, ⟨hj, hb⟩, rfl⟩ ((h i hi j hj).mp hle))

end TopologyByExample.NoetherianBase
