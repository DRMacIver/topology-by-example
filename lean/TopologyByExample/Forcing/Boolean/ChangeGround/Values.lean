/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Over
public import TopologyByExample.Forcing.Boolean.Embedding.Naturality

/-!
# The old Boolean algebra in a larger ground

The underlying conditions, the external complete algebra and the
actual codes of its elements are unchanged. The internal algebra may
grow. An element of the larger algebra comes from the smaller one
exactly when its code belongs to the original ground.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open ZFSet

variable {M N L : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N] [TransitiveModel L]
  {P Q R : ForcingPoset M} {p q s t : ZFSet.{u}}

theorem over_openCode (P : ForcingPoset M) (h : M ⊆ N) (a : P.Values) :
    (P.over h).openCode a = P.openCode a := rfl

theorem over_hull (P : ForcingPoset M) (h : M ⊆ N) (s : ZFSet.{u}) :
    (P.over h).hull s = P.hull s := rfl

theorem over_basicOpen (P : ForcingPoset M) (h : M ⊆ N) (p : ZFSet.{u}) :
    (P.over h).basicOpen p = P.basicOpen p := rfl

theorem completion_le_over (P : ForcingPoset M) (h : M ⊆ N) :
    P.completion ≤ (P.over h).completion :=
  fun _ ha => h ha

/-- View an old Boolean value in the new internal algebra. -/
def groundHom (P : ForcingPoset M) (h : M ⊆ N) :
    BoundedLatticeHom P.completion (P.over h).completion where
  toFun a := ⟨a.val, P.completion_le_over h a.property⟩
  map_bot' := rfl
  map_top' := rfl
  map_inf' _ _ := rfl
  map_sup' _ _ := rfl

@[simp]
theorem groundHom_val (h : M ⊆ N) (a : P.completion) :
    (P.groundHom h a).val = a.val := rfl

theorem groundHom_injective (P : ForcingPoset M) (h : M ⊆ N) :
    Function.Injective (P.groundHom h) :=
  fun _ _ he => Subtype.ext (congrArg (fun a : (P.over h).completion => a.val) he)

theorem groundHom_range (h : M ⊆ N) (a : (P.over h).completion) :
    a ∈ Set.range (P.groundHom h) ↔ (P.over h).openCode a.val ∈ M :=
  ⟨fun ⟨b, he⟩ => he ▸ b.property, fun ha => ⟨⟨a.val, ha⟩, rfl⟩⟩

theorem groundHom_refl (P : ForcingPoset M) :
    P.groundHom (Set.Subset.refl M) = BoundedLatticeHom.id P.completion := rfl

theorem groundHom_trans (P : ForcingPoset M) (h : M ⊆ N) (k : N ⊆ L) :
    P.groundHom (h.trans k) = ((P.over h).groundHom k).comp (P.groundHom h) := rfl

theorem mem_over_regularCodes (h : M ⊆ N) :
    s ∈ P.regularCodes ↔ s ∈ (P.over h).regularCodes ∧ s ∈ M := by
  rw [mem_regularCodes, mem_regularCodes]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨⟨a, P.completion_le_over h ha, rfl⟩, ha⟩
  · rintro ⟨⟨a, _, rfl⟩, ha⟩
    exact ⟨a, ha, rfl⟩

theorem mem_over_positive (h : M ⊆ N) :
    s ∈ P.positive ↔ s ∈ (P.over h).positive ∧ s ∈ M := by
  rw [positive, mem_sep, positive, mem_sep, mem_over_regularCodes h]
  exact ⟨fun ⟨⟨ha, hb⟩, hc⟩ => ⟨⟨ha, hc⟩, hb⟩, fun ⟨⟨ha, hc⟩, hb⟩ => ⟨⟨ha, hb⟩, hc⟩⟩

theorem over_positive (h : M ⊆ N) (hs : s ∈ P.positive) :
    s ∈ (P.over h).positive :=
  ((mem_over_positive h).mp hs).1

theorem over_boolean_le (h : M ⊆ N) (hs : s ∈ P.positive) (ht : t ∈ P.positive) :
    (P.over h).booleanPoset.Le s t ↔ P.booleanPoset.Le s t := by
  rw [boolean_le, boolean_le, and_iff_right hs, and_iff_right ht,
    and_iff_right (over_positive h hs), and_iff_right (over_positive h ht)]

end TopologyByExample.Forcing.ForcingPoset
