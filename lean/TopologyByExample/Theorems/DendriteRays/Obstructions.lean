/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteRays.RaySites

/-!
# Three branch patterns obstructing isolation

Insert a bounded sequence in a rich interval, a terminal sequence
in an extra direction, or separate new markers along a ray. In each
case isolation would exhibit the chosen sequence of directions among
the very countable family it was chosen to avoid.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteCombs

namespace TopologyByExample.DendriteRays

open DendriteIsolation

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X]
  [SecondCountableTopology X] {r z : X} {a : ℕ → X}

/-- Rich gaps allow a new coded sequence bounded by a branch point. -/
theorem rich_case (hX : DendriteSpace X) {S : Survey r z}
    {g : ℕ → BranchSite S} (hg : StrictMono g)
    (hr : ∀ n, Rich (g n) (g (n + 1))) : ¬ Isolated X := by
  intro hx
  obtain ⟨d, hd⟩ := diagonal (bounded_countable X) id
  let c (i : WithTop ℕ) : Prop := i.recTopCoe False fun n ↦ d (n - 1)
  let f (n : ℕ) := (g n).val
  have hf : StrictMono f := fun _ _ h ↦ hg h
  obtain ⟨N, hN⟩ := S.spaces f hf
  let u := tailSites hf N
  obtain ⟨P⟩ := hN N le_rfl 1
  obtain ⟨A⟩ := (hr N).intervals
  have hA : ∃ Q : Layout r z (code c), Q.Inside (u 0).val (u 1).val :=
    A.layout (g (N + 1)).val.path c
  obtain ⟨p, e, he⟩ := insert_first hX hx u P _ hA
  obtain ⟨b, hb, hm⟩ := read_bounded c 0 he
  exact hd b hb hm

/-- A ray with arbitrarily late different continuations allows the
insertion of a terminal sequence in an extra direction. -/
theorem alternative_case (hX : DendriteSpace X) (ha : BranchRay a)
    (he : Alternatives a) : ¬ Isolated X := by
  intro hx
  obtain ⟨d, hd⟩ := diagonal (determined_countable X) id
  let c (n : ℕ) := d (n - 1)
  obtain ⟨z, hz⟩ := ha.from_start.bound
  obtain ⟨S⟩ := Survey.exists_survey (a 0) z
  have hf := raySites_mono S ha ha.from_start hz
  obtain ⟨N, hN⟩ := S.spaces _ hf
  obtain ⟨m, hm, b, hb⟩ := he.side ha ha.from_start hz (N + 1)
  obtain ⟨M, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show m ≠ 0 by omega)
  let u := tailSites hf M
  obtain ⟨P⟩ := hN M (by omega) 2
  have h₁ := ha.from_start (Nat.lt_succ_self M)
  have h₂ := ha.from_start (Nat.lt_succ_self (M + 1))
  have hA : ∃ Q : Layout (a 0) z (center (ending c)), Q.Inside (u 0).val (u 2).val :=
    hb.layout h₁ h₂ (hz _) c
  obtain ⟨p, e, hdisplay⟩ := insert_first hX hx u P _ hA
  obtain ⟨v, hv, hm⟩ := read_terminal c (i := .slot 0 0) rfl hdisplay
  exact hd v hv hm

/-- When all rays form a countable family, insert one new marker
between each consecutive pair of a tail of the given ray. -/
theorem countable_case (hX : DendriteSpace X) (ha : BranchRay a)
    (hc : (rays X).Countable) : ¬ Isolated X := by
  intro hx
  obtain ⟨d, hd⟩ := diagonal hc (fun n ↦ 2 * n)
  let c (n : ℕ) := d (n - 1)
  obtain ⟨z, hz⟩ := ha.from_start.bound
  obtain ⟨S⟩ := Survey.exists_survey (a 0) z
  have hf := raySites_mono S ha ha.from_start hz
  obtain ⟨N, hN⟩ := S.spaces _ hf
  let u := tailSites hf N
  obtain ⟨P⟩ := hN N le_rfl 3
  have hu (n) : (u n).val ∈ branches X := ha.branch _
  obtain ⟨p, e, he⟩ := S.extend_display hX hx u P everyIndex (inserted c)
    (fun k ↦ between_layout u hu (c k) (P.start k))
  have hl (n) : Nonempty (S.tooth (u n)) := S.labelled _ (hu n)
  have hg (n i) : u n < i → i < u (n + 1) → ¬ Nonempty (S.tooth i) :=
    fun hi hj ↦ site_gap (ha.step (N + n)) hi hj
  obtain ⟨v, hv, hm⟩ := read_alternating (u := everyIndex.trans u) c hl hg he
  exact hd v hv hm

end TopologyByExample.DendriteRays
