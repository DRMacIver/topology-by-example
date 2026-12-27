/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.ThinBranchRelations
public import TopologyByExample.Spaces.ThinBranchConditions

/-!
# Coding countable closure and mark commitments

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open TopologyByExample.Forcing.TransitiveModel

namespace TopologyByExample.Forcing.ThinBranch

open CohenSymmetry TopologyByExample.ThinBranch

variable {I : Type} {a P : ZFSet.{0}} (e : Coding I a) (d : Coding (Condition I) P)

/-- All possible marks. -/
def pool := e.power.image (candidates I)

/-- The order on the coded conditions. -/
def strength := encode d d (· ≤ ·)

/-- A coded condition and its marks. -/
def marked := encode d e.power fun p b ↦ b ∈ p.marks

theorem mem_strength (p q : Condition I) :
    ZFSet.pair (d.enc p) (d.enc q) ∈ strength d ↔ p ≤ q :=
  mem_encode d d _ _ _

theorem mem_marked (p : Condition I) (b : Set I) :
    ZFSet.pair (d.enc p) (e.image b) ∈ marked e d ↔ b ∈ p.marks :=
  mem_encode d e.power _ p b

theorem mark_preservation : Preserves (pool e) P (strength d) (marked e d) := by
  intro x hx y hy h b hb
  obtain ⟨p, rfl⟩ := d.onto _ hx
  obtain ⟨q, rfl⟩ := d.onto _ hy
  obtain ⟨c, rfl⟩ := (e.power.restrict (candidates I)).onto _ hb
  exact fun hm ↦ (mem_marked e d p c).mpr
    (((mem_strength d p q).mp h).1 ((mem_marked e d q c).mp hm))

theorem closure : Closed P (strength d) Set.univ ZFSet.omega := by
  intro f _ hf hd
  obtain ⟨u, hu⟩ := Coding.naturals.read_func d hf
  obtain ⟨q, hq⟩ := Condition.closed (f := u) fun n ↦
    (mem_strength d _ _).mp (hd _ (zfNat_mem_omega n) _ (zfNat_mem_omega (n + 1))
      rfl _ (d.mem _) _ (d.mem _) (hu n) (hu (n + 1)))
  refine ⟨_, d.mem q, ?_⟩
  intro m hm x _ hx
  obtain ⟨n, rfl⟩ := Coding.naturals.onto _ hm
  obtain rfl := (hf.2 _ hm).unique hx (hu n)
  exact (mem_strength d q (u n)).mpr (hq n)

theorem commitments :
    Commits a (pool e) P (strength d) (marked e d) Set.univ ZFSet.omega := by
  intro S _ hs hc
  let F := {p : Condition I | e.pre S ⊆ p.letters}
  refine ⟨d.image F, Set.mem_univ _, fun x hx ↦ ?_, fun y hy ↦ ?_⟩
  · obtain ⟨p, rfl⟩ := d.onto _ hx
    obtain ⟨q, hq, h⟩ := p.commit (counted e hs hc)
    exact ⟨_, d.mem_image.mpr h, (mem_strength d q p).mpr hq⟩
  obtain ⟨p, rfl⟩ := (d.restrict F).onto _ hy
  refine ⟨_, Set.mem_univ _, (count_iff e.power _).mpr p.val.count_marks, ?_⟩
  intro r hr h b hb hm ht
  obtain ⟨q, rfl⟩ := d.onto _ hr
  obtain ⟨c, rfl⟩ := (e.power.restrict (candidates I)).onto _ hb
  exact e.power.mem_image.mpr (((mem_strength d q p.val).mp h).2.2 c
    ((mem_marked e d q c).mp hm) ((pre_sub e ht).trans p.property))

end TopologyByExample.Forcing.ThinBranch
