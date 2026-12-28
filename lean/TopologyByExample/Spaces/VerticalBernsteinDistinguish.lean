/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinLines

/-!
# Avoiding the old coincidences

A generic starting point distinguishes all members of the countable old subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open CDHBernstein Cardinal

/-- Each old motion has a different value at this point. -/
def Distinct (G : Subgroup Motion) (x : V) : Prop :=
  ∀ f g : G, f.val x = g.val x → f = g

variable {G : Subgroup Motion} {u v : V} {X : Set V} {A : Set V}

theorem generic_distinct (G : Subgroup Motion) [Countable G] :
    ∀ᶠ x in Region.generic none, Distinct G x := by
  unfold Distinct
  rw [eventually_countable_forall]
  intro f
  rw [eventually_countable_forall]
  intro g
  by_cases he : f = g
  · exact Eventually.of_forall fun _ _ ↦ he
  obtain ⟨y, hy⟩ := not_forall.mp
    (show ¬∀ y, f.val y = g.val y from fun h ↦ he (Subtype.ext (Motion.ext h)))
  have hd := Region.generic_ne (r := none) (f := f.val) (g := g.val)
    f.val.continuous g.val.continuous f.val.direct g.val.direct
    (show y ∈ Region.carrier none from trivial) hy
  exact hd.mono fun _ h e ↦ (h e).elim

theorem collisions [Countable G] (h : Distinct G u) (v : V) :
    {z | ¬Distinct G (line u v z)}.Countable := by
  have hc (f g : G) :
      {z | f.val (line u v z) = g.val (line u v z) ∧ f ≠ g}.Countable := by
    by_cases he : f = g
    · simp [he]
    have hh : (f.val ∘ line u v) 0 ≠ (g.val ∘ line u v) 0 := by
      simpa only [comp_apply, line_zero] using mt (h f g) he
    exact (countable_eq (f.val.direct _ (diff_line u v))
      (g.val.direct _ (diff_line u v)) hh).mono fun _ hz ↦ hz.1
  refine (countable_iUnion fun f ↦ countable_iUnion (hc f)).mono ?_
  intro z hz
  obtain ⟨f, hf⟩ := not_forall.mp hz
  obtain ⟨g, hg⟩ := not_forall.mp hf
  exact mem_iUnion.mpr ⟨f, mem_iUnion.mpr ⟨g, not_imp.mp hg⟩⟩

/-- Points in the open part avoiding both sources of exceptions. -/
def remainder (X : Set V) (G : Subgroup Motion) (A : Set V) : Set V :=
  {x | x ∈ off X ∧ Distinct G x ∧ x ∉ A}

theorem line_remainder [Countable G] (hx : Bernstein X) (ha : A.Countable) (hu : u ∈ H)
    (hd : Distinct G u) (hne : u ≠ v) :
    Bernstein (line u v ⁻¹' remainder X G A) := by
  have hc := (collisions hd v).union (ha.preimage (line_injective hne))
  convert (line_off hx hu hne).delete
    ((le_aleph0_iff_set_countable.mpr hc).trans_lt aleph0_lt_continuum) using 1
  ext z
  simp [remainder, not_or]
  tauto

theorem obtains_point (G : Subgroup Motion) [Countable G] (hx : Bernstein X)
    (ha : A.Countable) : (remainder X G A).Nonempty := by
  have hm := (generic_distinct G).and (Region.fresh_level (varies_none 1)
    (Set.countable_singleton 0))
  obtain ⟨u, _, _, hd, hz⟩ := Region.realize hm
    (show (0 : V) ∈ Region.carrier none from trivial) univ_mem
  have hu : u ∈ H := hz
  obtain ⟨v, hv⟩ := exists_ne u
  have : PerfectSpace ℂ := perfectSpace_of_module ℝ _
  obtain ⟨z, hm⟩ := (line_remainder hx ha hu hd (Ne.symm hv)).dense.nonempty
  exact ⟨_, hm⟩

end TopologyByExample.VerticalBernstein
