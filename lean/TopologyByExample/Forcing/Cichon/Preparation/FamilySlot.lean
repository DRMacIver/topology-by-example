/-
Copyright (c) 2026 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Cichon.Windows.FamilyMemory
public import TopologyByExample.Forcing.Cichon.Preparation.Matrix
import TopologyByExample.Forcing.Cichon.Preparation.Support

/-!
# Uniform bookkeeping for families in the preparatory matrix

Given a small family of final names, choose a rectangle containing its memory.
At this rectangle and every larger one the tag can be chosen for the family of
names, before the generic assignment. The first three tasks take the exact
descent of the family. The fourth takes all names at the chosen rectangle.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Construction

open Thinning

variable {p : Targets.{u} 4} (h : Heights p)

/-- Every sufficiently late rectangle has a slot for the whole family. A single
tag works for every generic assignment at that slot. -/
theorem family_slots (i : Fin 4) (s : Set (RealName ((matrix h).Val ⊤)))
    (hs : #s < h.hi i) :
    ∃ a r, ∀ b, a ≤ b → ∀ u, r ≤ u →
      ∃ hm : (matrix h).familyMemory s ≤ (schedule h).box b u, ∃ k : Tag h,
        family h ((matrix h).Val ((schedule h).box b u)) i k =
          (if i = 3 then Set.univ else Engine.readFamily hm) ∧
        ∀ f, ((matrix h).atStep ⟨b, u, some i, k⟩).Generic
          ((matrix h).emb (show (schedule h).box b u ≤ ⊤ from le_top)) f →
          ∃ y, ∀ x ∈ s, bound i x y := by
  obtain ⟨a, r, t, -, hsub⟩ := (matrix h).bound_support (ccc h ⊤) (h.hi_regular 3)
    (uncountable h 3) h.top_regular (h.below 3).le s (hs.trans_le
      (hi_mono h (show i ≤ 3 by omega)))
  have hm : (matrix h).familyMemory s ≤ (schedule h).box a r :=
    (matrix h).familyMemory_le.mpr (hsub.trans (Set.image_subset_range _ t))
  refine ⟨a, r, fun b hb u hu => ?_⟩
  let v := (schedule h).box b u
  have hm' : (matrix h).familyMemory s ≤ v :=
    hm.trans fun _ hj => ⟨hj.1.trans_le hb, hj.2.trans hu⟩
  obtain ⟨k, hk⟩ := family_choice h (names_fit h v) i (Engine.readFamily hm')
    ((Engine.mk_readFamily hm').trans_lt hs)
  refine ⟨hm', k, hk, fun f hf => ?_⟩
  let e := (matrix h).emb (show v ≤ ⊤ from le_top)
  obtain ⟨y, hy⟩ := task_bounds (tag_infinite h) (names_fit h v) i
    (family h ((matrix h).Val v) i k) e f hf
  refine ⟨y, fun x hx => ?_⟩
  rw [← Engine.map_readFamily hm'] at hx
  obtain ⟨z, hz, rfl⟩ := hx
  apply hy z
  rw [hk]
  split
  · exact Set.mem_univ _
  · exact hz

end TopologyByExample.Forcing.Preparation.Construction
