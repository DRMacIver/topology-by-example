/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FiniteChoice

/-!
# Images and composition of injections

The range of a map is obtained by separation in its codomain.
The constructions here require no Replacement, even when a
domain is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}


variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]

variable {A B C f x y : M.Domain}

/-- Image of the graph f in the target B. -/
def range (M : MembershipModel.{u}) [M.Has .separation] (B f : M.Domain) : M.Domain :=
  M.cut B fun y => ∃ x, M.Edge f x y

omit [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset] in
theorem range_subset (B f : M.Domain) : M.range B f ⊆ B := fun _ h => (mem_cut.mp h).1

omit [M.Has .union] [M.Has .powerset] in
theorem Maps.mem_range (h : M.Maps A B f) :
    y ∈ M.range B f ↔ ∃ x ∈ A, M.Edge f x y := by
  refine mem_cut.trans ⟨fun ⟨_, _, e⟩ => ⟨_, h.source e, e⟩, ?_⟩
  exact fun ⟨_, _, e⟩ => ⟨h.target e, _, e⟩

theorem Maps.countable_range {w : M.Domain} (h : M.Maps A B f)
    (hw : M.Naturals w) (ha : M.BoundedBy A w) : M.BoundedBy (M.range B f) w :=
  h.countable_image hw ha (fun _ => h.mem_range.mp)

theorem Injects.into_range (hf : M.Injects A B f) : M.BoundedBy A (M.range B f) := by
  obtain ⟨h, hu⟩ := hf
  have hd : M.RelDef (M.Edge f) := by set_definable
  refine hd.injection A _ ?_ (fun _ _ _ _ _ _ => h.unique)
    (fun x hx z hz y hy => hu x hx z hz y (range_subset _ _ _ hy))
  intro x hx
  obtain ⟨y, _, he⟩ := h.total hx
  exact ⟨y, h.mem_range.mpr ⟨x, hx, he⟩, he⟩

theorem Injects.reverse (h : M.Injects A B f) : M.BoundedBy (M.range B f) A := by
  have hd : M.RelDef (fun x y => M.Edge f y x) := by set_definable
  exact hd.injection _ _ (fun _ => h.1.mem_range.mp)
    (fun _ _ _ _ _ _ => h.unique) (fun _ _ _ _ _ _ => h.1.unique)

theorem BoundedBy.trans (h : M.BoundedBy A B) (k : M.BoundedBy B C) : M.BoundedBy A C := by
  obtain ⟨f, hf⟩ := h.witness
  obtain ⟨g, hg⟩ := k.witness
  have hd : M.RelDef (fun x z => ∃ y, M.Edge f x y ∧ M.Edge g y z) := by set_definable
  refine hd.injection _ _ ?_ ?_ ?_
  · intro x hx
    obtain ⟨y, hy, e⟩ := hf.1.total hx
    obtain ⟨z, hz, k⟩ := hg.1.total hy
    exact ⟨z, hz, y, e, k⟩
  · rintro _ _ _ _ _ _ ⟨_, he, he'⟩ ⟨_, hk, hk'⟩
    obtain rfl := hf.1.unique he hk
    exact hg.1.unique he' hk'
  · rintro _ _ _ _ _ _ ⟨_, he, he'⟩ ⟨_, hk, hk'⟩
    obtain rfl := hg.unique he' hk'
    exact hf.unique he hk

end TopologyByExample.Forcing.MembershipModel
