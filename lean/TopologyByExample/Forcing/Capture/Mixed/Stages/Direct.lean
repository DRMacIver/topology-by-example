/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Stages.Line
public import TopologyByExample.Forcing.Capture.Mixed.Threads.System

/-!
# The direct union of a nonempty line of complete suborders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureStages

open TransitiveModel TreePoset CaptureFormula CaptureIteration

open CaptureCanonical CaptureCuts CaptureThreads

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset V} {Q : ForcingPoset V} {Φ : Recipe.{u}} {G : Set ZFSet.{u}}
  {A B C D E F H I K L S T X Y Z a b c d e f i j k l m n p q r t u v w x y z α β γ δ : ZFSet.{u}}

namespace Line

variable (s : Line V δ f)

/-- Membership in the union of the carriers. -/
theorem points : x ∈ ZFSet.sUnion (dom (ran f)) ↔ ∃ i, ∃ hi : i ∈ δ, x ∈ (s.order hi).P := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨_, hy, hx⟩
    obtain ⟨_, hi, rfl⟩ := s.carriers.mp hy
    exact ⟨_, hi, hx⟩
  rintro ⟨_, hi, hx⟩
  exact ⟨_, s.carriers.mpr ⟨_, hi, rfl⟩, hx⟩

/-- Membership in the union of the relations. -/
theorem relations_union : x ∈ ZFSet.sUnion (dom (ran (ran f))) ↔
    ∃ i, ∃ hi : i ∈ δ, x ∈ (s.order hi).le := by
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨_, hy, hx⟩
    obtain ⟨_, hi, rfl⟩ := s.relations.mp hy
    exact ⟨_, hi, hx⟩
  rintro ⟨_, hi, hx⟩
  exact ⟨_, s.relations.mpr ⟨_, hi, rfl⟩, hx⟩

variable (hz : ∅ ∈ δ)

/-- The literal union, valid for every nonempty line. -/
def direct : ForcingPoset V where
  P := ZFSet.sUnion (dom (ran f))
  le := ZFSet.sUnion (dom (ran (ran f)))
  one := ∅
  P_mem := sUnion_mem (dom_mem (ran_mem s.mem))
  le_mem := sUnion_mem (dom_mem (ran_mem (ran_mem s.mem)))
  one_mem := empty_mem _
  one_mem_P := s.points.mpr ⟨_, hz, (congrArg (fun x ↦ x ∈ (s.order hz).P) (s.stage hz).top).mp
    (s.order hz).one_mem_P⟩
  le_subset := by
    intro z h
    obtain ⟨_, hi, hv⟩ := s.relations_union.mp h
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp ((s.order hi).le_subset hv)
    exact ZFSet.pair_mem_prod.mpr ⟨s.points.mpr ⟨_, hi, hp⟩, s.points.mpr ⟨_, hi, hq⟩⟩
  le_refl := by
    intro p hp
    obtain ⟨_, hi, hv⟩ := s.points.mp hp
    exact s.relations_union.mpr ⟨_, hi, (s.order hi).le_refl _ hv⟩
  le_trans := by
    intro p q r hp hq
    obtain ⟨_, hi, hl⟩ := s.relations_union.mp hp
    obtain ⟨_, hj, hm⟩ := s.relations_union.mp hq
    obtain ⟨_, hk, g, h⟩ := s.upper hi hj
    exact s.relations_union.mpr ⟨_, hk, (s.order hk).le_trans (g.mono hl) (h.mono hm)⟩
  le_one := by
    intro p hp
    obtain ⟨_, hi, hv⟩ := s.points.mp hp
    exact s.relations_union.mpr ⟨_, hi, (s.stage hi).top ▸ (s.order hi).le_one _ hv⟩

/-- Each cut embeds into the direct limit. -/
theorem mono (hi : i ∈ δ) (hl : (s.order hi).Le p q) :
    (s.direct hz).Le p q := s.relations_union.mpr ⟨_, hi, hl⟩

/-- The order in the direct limit is still the induced order. -/
theorem le (hi : i ∈ δ) (hp : p ∈ (s.order hi).P) (hq : q ∈ (s.order hi).P) :
    (s.direct hz).Le p q ↔ (s.order hi).Le p q := by
  refine ⟨fun hl ↦ ?_, s.mono hz hi⟩
  obtain ⟨_, hj, hm⟩ := s.relations_union.mp hl
  obtain ⟨_, _, g, h⟩ := s.upper hi hj
  exact (g.le hp hq).mp (h.mono hm)

/-- All cuts are complete in the union. -/
theorem toDirect (hi : i ∈ δ) : Cut (s.order hi) (s.direct hz) where
  sub := fun _ hx ↦ s.points.mpr ⟨_, hi, hx⟩
  top := (s.stage hi).top
  le := fun _ _ ↦ s.le hz hi
  reflect := by
    rintro p q hp hq ⟨r, hr, hrp, hrq⟩
    obtain ⟨_, hj, hv⟩ := s.points.mp hr
    obtain ⟨_, hk, g, h⟩ := s.upper hi hj
    exact g.reflect hp hq ⟨_, h.sub hv, (s.le hz hk (h.sub hv) (g.sub hp)).mp hrp,
      (s.le hz hk (h.sub hv) (g.sub hq)).mp hrq⟩
  reduce := by
    intro q hq
    obtain ⟨_, hj, hv⟩ := s.points.mp hq
    obtain ⟨_, hk, g, h⟩ := s.upper hi hj
    obtain ⟨p, hp, hr⟩ := g.reduce _ (h.sub hv)
    refine ⟨_, hp, fun r hv hrp ↦ ?_⟩
    obtain ⟨w, hw, hw₁, hw₂⟩ := hr _ hv hrp
    exact ⟨_, s.points.mpr ⟨_, hk, hw⟩, s.mono hz hk hw₁, s.mono hz hk hw₂⟩

/-- Separativity of the direct limit. -/
theorem normal : Normal (s.direct hz) := by
  intro p q hv
  obtain ⟨_, hi, hp⟩ := s.points.mp hv.1
  obtain ⟨_, hj, hq⟩ := s.points.mp hv.2.1
  obtain ⟨_, hk, g, h⟩ := s.upper hi hj
  have c := s.toDirect hz hk
  exact c.mono ((s.stage hk).normal ⟨g.sub hp, h.sub hq,
    fun r hr hl ↦ c.reflect hr (h.sub hq) (hv.2.2 _ (c.sub hr) (c.mono hl))⟩)

/-- Each cut supplies an earlier stage of the system. -/
theorem earlier (hi : i ∈ δ) : Earlier (s.order hi) (s.direct hz) (dom (ran f)) :=
  ⟨s.toDirect hz hi, s.carriers.mpr ⟨_, hi, rfl⟩⟩

/-- The direct limit and the set of earlier carriers form a system. -/
theorem system : System (s.direct hz) (dom (ran f)) where
  mem := dom_mem (ran_mem s.mem)
  atCut := by
    intro A hA
    obtain ⟨_, hi, rfl⟩ := s.carriers.mp hA
    exact ⟨_, s.earlier hz hi, rfl⟩
  bounded := by
    intro p hp
    obtain ⟨_, hi, h⟩ := s.points.mp hp
    exact ⟨_, s.earlier hz hi, h⟩
  chain := by
    intro A hA B hB
    obtain ⟨_, hi, rfl⟩ := s.carriers.mp hA
    obtain ⟨_, hj, rfl⟩ := s.carriers.mp hB
    rcases (s.ord.mem hi).mem_or_subset (s.ord.mem hj) with h | h
    · exact Or.inl (s.cut hi hj ((s.ord.mem hj).isTransitive _ h)).sub
    · exact Or.inr (s.cut hj hi h).sub
  normal := s.normal hz

/-- No earlier condition carries the new label. -/
theorem fresh : Fresh (s.direct hz).P δ := by
  intro x hx
  obtain ⟨_, hi, h⟩ := s.points.mp hx
  exact (s.stage hi).fresh s.ord hi x h

end Line

end TopologyByExample.Forcing.CaptureStages
