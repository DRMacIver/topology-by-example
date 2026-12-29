/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Frame.Valid

/-!
# The tests to be made available

The point test asks for finitely many rows separated by forced bits. Each is classified
as pinned or fresh. The plate test asks for a single selected member of the register
meeting all the given cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Frame

open TransitiveModel FarRelationRows PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] (P : ForcingPoset V)

/-- A valid row forced into a given cylinder. -/
def Hit (H J R U p : ZFSet.{u}) : Prop :=
  ∃ i ∈ aleph1In V, Valid P H J R p i ∧ Fixes P R p i U

/-- The finite list of rows is suitably separated. We only need one choice for each
index, with no uniqueness requirement on the graph. -/
def Separated (H J R U n p f : ZFSet.{u}) : Prop :=
  ∀ m ∈ n, ∃ i ∈ aleph1In V, ZFSet.pair m i ∈ f ∧
    Valid P H J R p i ∧ Fixes P R p i U ∧ (Pinned P R p i ∨ Fresh P R p i) ∧
    ∀ l ∈ n, ∀ j ∈ aleph1In V, l ≠ m → ZFSet.pair l j ∈ f → Apart P R p i j

/-- A specified number of rows have been separated in the given cylinder. -/
def Large (H J R U n p : ZFSet.{u}) : Prop :=
  ∃ f ∈ choices V, Separated P H J R U n p f

/-- A rank read from a pair. -/
def Ranked (j k : ZFSet.{u}) : Prop := ∃ a b, j = ZFSet.pair a b ∧ a = k

/-- A selected entry meeting every cylinder of the collection. -/
def Group (H J R C p : ZFSet.{u}) : Prop :=
  ∃ j ∈ J, ∃ k ∈ aleph1In V, Ranked j k ∧ Marked P R p k ∅ ∧
    ∀ U ∈ C, ZFSet.pair j U ∈ contacts V H J

variable {P} {H J R θ K g t x y f c q B : ZFSet.{u}} (h : Frame H J P R θ K)
  {p i j k n U C F : (ℕ → ZFSet.{u}) → ZFSet.{u}}

theorem ranked (hj : BTerm K j) (hk : BTerm K k) : BDef K (fun ρ ↦ Ranked (j ρ) (k ρ)) :=
  BDef.atom (B := fun a b _ _ ↦ Ranked a b)
    (fun i j _ _ ↦ PureDelta0.bex_pair i (.eq 1 (j + 2)))
    (fun _ _ _ _ _ ↦ Iff.rfl) hj hk hj hk

theorem Ranked.eq (hr : Ranked x y) : fst x = y := by
  obtain ⟨a, b, rfl, rfl⟩ := hr
  exact fst_pair

theorem group_iff (hS : System V H J) (hc : c ⊆ basic V (aleph1In V)) :
    Group P H J R c q ↔ ∃ j ∈ J, Marked P R q (fst j) ∅ ∧ ∀ U ∈ c, Meets V H j U := by
  constructor
  · rintro ⟨j, hj, k, _, he, hm, hh⟩
    exact ⟨j, hj, he.eq.symm ▸ hm, fun U hu ↦ (mem_contacts.mp (hh U hu)).2.2⟩
  rintro ⟨j, hj, hm, hh⟩
  exact ⟨j, hj, _, hS.rank_mem hj, ⟨_, _, (hS.plate _ hj).1, rfl⟩, hm,
    fun U hu ↦ mem_contacts.mpr ⟨hj, hc hu, hh U hu⟩⟩

include h

theorem hit (hu : BTerm K U) (hp : BTerm K p) :
    BDef K (fun ρ ↦ Hit P H J R (U ρ) (p ρ)) :=
  .bex (.const h.ordinals) (.and (h.valid hp.shift (.var h.nonempty 0))
    (h.fixes hp.shift (.var h.nonempty 0) hu.shift))

theorem group (hc : BTerm K C) (hp : BTerm K p) :
    BDef K (fun ρ ↦ Group P H J R (C ρ) (p ρ)) := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have h₂ := BTerm.var h.nonempty 2
  exact .bex (.const h.plates) (.bex (.const h.ordinals)
    (.and (ranked h₁ h₀) (.and (h.marked hp.shift.shift h₀ (.const h.zero))
      (.ball hc.shift.shift (.pairMem h₂ h₀ (.const h.contact))))))

theorem separated (hu : BTerm K U) (hn : BTerm K n) (hp : BTerm K p) (hf : BTerm K F) :
    BDef K (fun ρ ↦ Separated P H J R (U ρ) (n ρ) (p ρ) (F ρ)) := by
  have h₀ := BTerm.var h.nonempty 0
  have h₁ := BTerm.var h.nonempty 1
  have h₂ := BTerm.var h.nonempty 2
  have h₃ := BTerm.var h.nonempty 3
  have hs := hp.shift.shift
  have ht := hf.shift.shift
  refine .ball hn (.bex (.const h.ordinals) (.and (.pairMem h₁ h₀ ht)
    (.and (h.valid hs h₀) (.and (h.fixes hs h₀ hu.shift.shift)
      (.and (.or (h.pinned hs h₀) (h.fresh hs h₀)) ?_)))))
  exact .ball hn.shift.shift (.ball (.const h.ordinals) (.imp (.not (.eq h₁ h₃))
    (.imp (.pairMem h₁ h₀ ht.shift.shift) (h.apart hs.shift.shift h₂ h₀))))

theorem large (hu : BTerm K U) (hn : BTerm K n) (hp : BTerm K p) :
    BDef K (fun ρ ↦ Large P H J R (U ρ) (n ρ) (p ρ)) :=
  .bex (.const h.finite) (h.separated hu.shift hn.shift hp.shift (.var h.nonempty 0))

theorem definable_hit : Definable2 V (Hit P H J R) :=
  bdef_definable h.model (h.hit (.var h.nonempty 0) (.var h.nonempty 1))

theorem definable_group : Definable2 V (Group P H J R) :=
  bdef_definable h.model (h.group (.var h.nonempty 0) (.var h.nonempty 1))

theorem definable_large : Definable3 V (Large P H J R) :=
  bdef_definable h.model (h.large (.var h.nonempty 0) (.var h.nonempty 1) (.var h.nonempty 2))

theorem large_model (hb : B ∈ K) (ht : t ∈ K) :
    ZFSet.sep (Large P H J R B t) P.P ∈ K :=
  sep_mem_model h.model h.conditions (h.large (.const hb) (.const ht) (.var h.nonempty 0))

theorem hit_model (hb : B ∈ K) : ZFSet.sep (Hit P H J R B) P.P ∈ K :=
  sep_mem_model h.model h.conditions (h.hit (.const hb) (.var h.nonempty 0))

theorem group_model (hc : c ∈ K) : ZFSet.sep (Group P H J R c) P.P ∈ K :=
  sep_mem_model h.model h.conditions (h.group (.const hc) (.var h.nonempty 0))

end TopologyByExample.Forcing.SplittingLimit.Frame
