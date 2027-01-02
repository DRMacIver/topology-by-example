/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.FanTopology
public import TopologyByExample.Forcing.Logic.Neighborhoods

/-!
# Complete normality of the fan

Separate two sets by enlarging each at the centres it contains.
A set containing infinity also takes every branch disjoint from the
other set. Those extra branches then give a neighbourhood of infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

namespace Fan

open scoped SetNotation

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w A E D x y p q U V S T : M.Domain}


/-- The centre belongs to S, or S contains infinity and T misses the branch. -/
abbrev Claims (S T E : M.Domain) : Prop :=
  centre E ∈ S ∨ (M.empty ∈ S ∧ ∀ p, On E p → p ∉ T)

/-- The extension of S along the branches it claims, avoiding T. -/
def region (A S T : M.Domain) : M.Domain :=
  M.cut (carrier A) fun p => p ∈ S ∨ p ∉ T ∧ ∃ E ∈ A, On E p ∧ Claims S T E

theorem mem_region : p ∈ region A S T ↔
    p ∈ carrier A ∧ (p ∈ S ∨ p ∉ T ∧ ∃ E ∈ A, On E p ∧ Claims S T E) := mem_cut

theorem region_sub (hs : S ⊆ carrier A) : S ⊆ region A S T :=
  fun _ h => mem_region.mpr ⟨hs _ h, .inl h⟩

theorem in_region (he : E ∈ A) (hp : On E p) (h : Claims S T E) (hn : p ∉ T) :
    p ∈ region A S T :=
  mem_region.mpr ⟨hp.in_carrier he, .inr ⟨hn, E, he, hp, h⟩⟩

theorem region_open (hw : M.Naturals w) (hn : ∀ p ∈ S, ¬ Adherent M (opens w A) T p) :
    region A S T ∈ opens w A := by
  refine mem_opens.mpr ⟨fun _ h => (mem_region.mp h).1, ?_, ?_⟩
  · intro h
    have hs := (mem_region.mp h).2.resolve_right fun ⟨_, _, _, e, _⟩ => e.ne_empty rfl
    obtain ⟨U, hu, ho, hd⟩ := exists_avoiding (hn _ hs)
    apply ((mem_opens.mp hu).2.1 ho).mono
    intro E he k
    have ht : ∀ p, On E p → p ∉ T := fun p hp h => hd p h (k p hp)
    exact fun p hp => in_region he hp (.inr ⟨hs, ht⟩) (ht p hp)
  intro E he h
  have hc : Claims S T E := by
    rcases (mem_region.mp h).2 with hs | ⟨_, D, _, hd, k⟩
    · exact .inl hs
    exact hd.unique (centre_on E) ▸ k
  rcases hc with hs | hs
  · obtain ⟨U, hu, ho, hd⟩ := exists_avoiding (hn _ hs)
    exact ((mem_opens.mp hu).2.2 E he ho).mono fun _ hx h =>
      in_region he (tip_on hx) (.inl hs) fun k => hd _ k h
  · exact CofiniteOn.of_all hw fun _ hx =>
      in_region he (tip_on hx) (.inr hs) (hs.2 _ (tip_on hx))

theorem completelyNormal (hw : M.Naturals w) (A : M.Domain) :
    CompletelyNormal M (carrier A) (opens w A) := by
  intro S hs T ht hts hst
  have dis : ∀ p ∈ S, p ∉ T := fun p hp h => hst p hp fun _ _ hx => ⟨p, h, hx⟩
  refine ⟨_, region_open hw hst, _, region_open hw hts, region_sub hs, region_sub ht,
    fun p hp hq => ?_⟩
  rcases (mem_region.mp hp).2 with h | ⟨hn, E, _, he, a⟩
  · exact (mem_region.mp hq).2.elim (dis p h) (fun k => k.1 h)
  obtain ⟨_, D, _, hd, b⟩ := (mem_region.mp hq).2.resolve_left hn
  obtain rfl := he.unique hd
  rcases a with a | a <;> rcases b with b | b
  · exact dis _ a b
  · exact b.2 _ (centre_on _) a
  · exact a.2 _ (centre_on _) b
  · exact dis _ a.1 b.1

end Fan

end Topology

end TopologyByExample.Forcing.MembershipModel
