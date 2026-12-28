/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupEscape

/-!
# Scheduling every earlier partial test

For each earlier pattern register every subpattern. Also register
every scale whose rank is smaller than the present stage. Every pair
of such registrations requires only countably many neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinal Cardinals

variable {G I J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

namespace Presentation

variable (p : Presentation G I) (U : J → Set G)

/-- A pattern that one can escape while staying within both prescribed scales. -/
def escapes (a : Pattern I) (j : J) (P : Region G) (n : ℕ) : Prop :=
  ∃ y ∈ U j ∩ (step P n).val, ∀ x ∈ (p.full a).val, x * y ∉ closure (p.full a).val

variable {κ : Cardinal.{0}} (e : J ↪ κ.ord.ToType)

private theorem earlier (i : κ.ord.ToType) :
    #{j | e j < i} ≤ #(Iio i) :=
  ⟨⟨fun j ↦ ⟨e j.val, j.property⟩, fun _ _ h ↦ Subtype.ext (e.injective (congrArg Subtype.val h))⟩⟩

theorem choose_next (hU : ∀ j, U j ∈ 𝓝 (1 : G))
    (hk : ℵ₀ < κ) (hg : κ ≤ localCharacter G 1)
    (i : κ.ord.ToType) (a : ∀ t, t < i → Pattern I) :
    ∃ b : Pattern I, ∀ j, e j < i → ∀ t (ht : t < i),
      ∀ P ∈ p.parts (a t ht), ∀ n, p.escapes U b j P n := by
  let L := {j | e j < i}
  let T := L × Iio i × ℕ
  let register (j : J) (n : ℕ) (P : Region G) : Region G :=
    ⟨U j ∩ (step P n).val, inter_mem (hU j) (step P n).property⟩
  let D (z : T) := register z.1 z.2.2 '' p.parts (a z.2.1 z.2.1.property)
  have hi : #(Iio i) < κ := (mk_Iio_lt i (by simp)).trans_eq (mk_ord_toType _)
  have ht : #T < κ := by
    simp only [T, mk_prod, lift_id, mk_nat]
    exact mul_lt_of_lt hk.le ((earlier e i).trans_lt hi) (mul_lt_of_lt hk.le hi hk)
  have hd : #(⋃ z, D z) < localCharacter G 1 :=
    ((mk_iUnion_le D).trans_lt (mul_lt_of_lt hk.le ht
      ((ciSup_le' fun z ↦
        ((p.finite_parts _).image _).countable.le_aleph0).trans_lt hk))).trans_le hg
  obtain ⟨b, hb⟩ := p.escape _ hd
  refine ⟨b, ?_⟩
  intro j hj t ht' P hp n
  exact hb (register j n P) (mem_iUnion.mpr
    ⟨(⟨j, hj⟩, ⟨t, ht'⟩, n), ⟨P, hp, rfl⟩⟩)

end Presentation

/-- All earlier scales and all partial roots of earlier patterns are registered. -/
theorem schedule (p : Presentation G I) (U : J → Set G)
    {κ : Cardinal.{0}} (e : J ↪ κ.ord.ToType)
    (hU : ∀ j, U j ∈ 𝓝 (1 : G)) (hk : ℵ₀ < κ) (hg : κ ≤ localCharacter G 1) :
    ∃ a : κ.ord.ToType → Pattern I, ∀ i j, e j < i → ∀ t, t < i →
      ∀ P ∈ p.parts (a t), ∀ n, p.escapes U (a i) j P n := by
  let next (i : κ.ord.ToType) (a : ∀ t, t < i → Pattern I) :=
    (p.choose_next U e hU hk hg i a).choose
  let f := (wellFounded_lt (α := κ.ord.ToType)).fix next
  refine ⟨f, ?_⟩
  intro i j hj t ht P hp n
  have he : f i = next i (fun t _ ↦ f t) := WellFounded.fix_eq _ _ _
  rw [he]
  exact (p.choose_next U e hU hk hg i (fun t _ ↦ f t)).choose_spec j hj t ht P hp n

end TopologyByExample.SigmaGroup
