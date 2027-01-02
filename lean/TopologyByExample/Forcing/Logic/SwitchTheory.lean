/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Switch

/-!
# Transfer of set-theoretic axioms across a transposition

Separation, Collection and Replacement are transferred independently
of one another. Each proof works for arbitrary parameters. The only
operations on families used for Union and Power Set are finite changes,
so Replacement is unnecessary for those as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Switch

variable (s : Switch M)

/-- Extensionality transfers along the bijection of columns. -/
scoped instance hasExt [M.Has .extensionality] : s.model.Has .extensionality where
  holds := profile_extensionality.mpr fun h => s.injective (ext (M := M) h)

/-- The inverse image of a pair witnesses Pairing after the switch. -/
scoped instance hasPairing [M.Has .pairing] : s.model.Has .pairing where
  holds := profile_pairing.mpr fun a b =>
    s.rep_iff.mpr ((profile_pairing (M := M)).mp Has.holds a b)

theorem separation_iff : s.model.profile .separation ↔ M.profile .separation := by
  rw [profile_separation, profile_separation]
  constructor
  · intro h a P hd
    refine (s.rep_iff.mp (h (s.turn a) P (s.class_iff.mpr hd))).congr fun x => ?_
    exact and_congr (s.mem_turn x a) Iff.rfl
  exact fun h a P hd => s.rep_iff.mpr (h (s.turn a) P (s.class_iff.mp hd))

theorem replacement_iff : s.model.profile .replacement ↔ M.profile .replacement := by
  rw [profile_replacement, profile_replacement]
  constructor
  · intro h a R hd he
    have h' := h (s.turn a) R (s.rel_iff.mpr hd) fun x hx => he x ((s.mem_turn x a).mp hx)
    exact (s.rep_iff.mp h').congr fun _ => exists_congr fun x =>
      and_congr (s.mem_turn x a) Iff.rfl
  exact fun h a R hd => fun he => s.rep_iff.mpr (h (s.turn a) R (s.rel_iff.mp hd) he)

theorem collection_iff : s.model.profile .collection ↔ M.profile .collection := by
  rw [profile_collection, profile_collection]
  constructor
  · intro h a R hd he
    obtain ⟨b, hb⟩ := h (s.turn a) R (s.rel_iff.mpr hd)
      fun x hx => he x ((s.mem_turn x a).mp hx)
    exact ⟨s.turn b, fun x hx => hb x ((s.mem_turn x a).mpr hx)⟩
  · intro h a R hd he
    obtain ⟨b, hb⟩ := h (s.turn a) R (s.rel_iff.mp hd) he
    refine ⟨s.turn b, fun x hx => ?_⟩
    obtain ⟨y, hy, ht⟩ := hb x hx
    exact ⟨y, (s.mem_turn y b).mpr hy, ht⟩

/-- Transport every Separation instance along the switch. -/
scoped instance hasSeparation [M.Has .separation] : s.model.Has .separation :=
  ⟨s.separation_iff.mpr Has.holds⟩

/-- Transport functional Replacement to the switched relation. -/
scoped instance hasReplacement [M.Has .replacement] : s.model.Has .replacement :=
  ⟨s.replacement_iff.mpr Has.holds⟩

/-- Transport Collection to the switched relation. -/
scoped instance hasCollection [M.Has .collection] : s.model.Has .collection :=
  ⟨s.collection_iff.mpr Has.holds⟩

variable [M.Has .pairing] [M.Has .union] [M.Has .separation]

/-- Union for the switched membership relation. -/
scoped instance hasUnion : s.model.Has .union where
  holds := by
    apply profile_union.mpr
    intro a
    obtain ⟨c, hc⟩ := s.image (s.turn a)
    refine s.rep_iff.mpr ((union_exists c).congr fun x => ?_)
    constructor
    · rintro ⟨y, hy, hx⟩
      exact ⟨s.turn y, (hc y).mp hy, (s.mem_turn x y).mpr hx⟩
    · rintro ⟨y, hy, hx⟩
      refine ⟨s.turn y, (hc _).mpr ?_, hx⟩
      change M.mem (s.turn (s.turn y)) _
      rw [s.twice]
      exact hy

/-- Power Set for the switched membership relation. -/
scoped instance hasPowerset [M.Has .powerset] : s.model.Has .powerset where
  holds := by
    apply profile_powerset.mpr
    intro a
    obtain ⟨b, hb⟩ := powerset_exists (s.turn a)
    exact s.rep_iff.mpr ((s.image b).congr fun x => hb (s.turn x))

end Switch

end TopologyByExample.Forcing.MembershipModel
