/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.Projection
public import TopologyByExample.Forcing.Boolean.Algebra.Subobjects

/-!
# Where a Boolean value is available

The windows are the sets of coordinates closed under memory.
Direct image sends a window to a complete subalgebra of the whole
forcing. The criterion for membership can be tested on conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Preparation

universe u

namespace Window

variable {I : Type u} {d : Layout I}

instance : CompleteLattice (Window d) where
  __ := (inferInstance : Lattice (Window d))
  __ := (inferInstance : BoundedOrder (Window d))
  sSup S := ⟨{i | ∃ s ∈ S, i ∈ s}, by
    rintro _ ⟨s, hs, hi⟩ _ hj
    exact ⟨s, hs, s.down hi hj⟩⟩
  sInf S := ⟨{i | ∀ s ∈ S, i ∈ s}, fun hi _ hj s hs => s.down (hi s hs) hj⟩
  isLUB_sSup _ := ⟨fun s hs _ hi => ⟨s, hs, hi⟩, by
    rintro _ h _ ⟨s, hs, hi⟩
    exact h hs hi⟩
  isGLB_sInf _ := ⟨fun s hs _ hi => hi s hs, fun _ h _ hi _ hs => h hs hi⟩

theorem mem_sSup {S : Set (Window d)} {i : I} :
    i ∈ sSup S ↔ ∃ s ∈ S, i ∈ s := Iff.rfl

theorem mem_sInf {S : Set (Window d)} {i : I} :
    i ∈ sInf S ↔ ∀ s ∈ S, i ∈ s := Iff.rfl

end Window

open BooleanForcing Assignment

namespace Engine

variable {I L : Type u} [Zero L] {d : Layout I} {s t v : Window d} (E : Engine d L)

/-- Truth values available in the named window. -/
def image (s : Window d) : CompleteSubalgebra (E.Val ⊤) :=
  .range (E.emb (show s ≤ ⊤ from le_top))

variable {E} {a : E.Val ⊤}

theorem mem_image : a ∈ E.image s ↔ ∃ b : E.Val s, E.emb le_top b = a := Iff.rfl

theorem image_mono : Monotone E.image := by
  rintro s t h _ ⟨b, rfl⟩
  exact ⟨E.emb h b, E.emb_emb h le_top b⟩

theorem keep_le_of_mem (ha : a ∈ E.image s) {p : Assignment I L}
    (hp : E.basic ⊤ p ≤ a) : E.basic ⊤ (p.keep s) ≤ a := by
  obtain ⟨b, rfl⟩ := ha
  rw [← E.emb_basic le_top p]
  exact OrderHomClass.mono _ ((basic_emb le_top).mp hp)

theorem mem_image_iff :
    a ∈ E.image s ↔ ∀ p, E.basic ⊤ p ≤ a → E.basic ⊤ (p.keep s) ≤ a := by
  refine ⟨fun ha _ => keep_le_of_mem ha, fun h => ?_⟩
  refine ⟨retract (E.emb le_top) a, le_antisymm ?_ (le_retract _ a)⟩
  conv_lhs => rw [← RO.iSup_principal a]
  simp only [retract_iSup, map_iSup]
  refine iSup_le fun p => iSup_le fun hp => ?_
  change E.emb le_top (retract (E.emb (show s ≤ ⊤ from le_top)) (E.basic ⊤ p)) ≤ a
  erw [retract_basic, emb_basic]
  exact h p (basic_le.mpr hp)

end Engine

end TopologyByExample.Forcing.Preparation
