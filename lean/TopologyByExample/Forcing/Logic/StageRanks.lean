/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Logic.CumulativeStages
public import TopologyByExample.Forcing.Logic.TransitiveHulls

/-!
# Least stages of the cumulative hierarchy

For each element of a set, take its least containing stage. Replacement
collects the indices, so their supremum gives a stage containing the whole
set as a subset. Internal membership induction on a transitive hull then
shows that every set lies in some stage.

The same minimization bounds the witnesses of an inhabited definable
class. The least stage meeting the class is unique even when it contains
many witnesses. Applying Replacement to these stages proves Collection.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

variable {M : MembershipModel.{u}} {i j A : M.Domain}

/-- The first ordinal satisfying a predicate. -/
abbrev FirstOrdinal (M : MembershipModel.{u}) (P : M.Domain → Prop) (i : M.Domain) : Prop :=
  M.Ordinal i ∧ P i ∧ ∀ j ∈ i, ¬ P j

/-- A set belongs to some stage of the internal cumulative hierarchy. -/
abbrev Ranked (M : MembershipModel.{u}) (x : M.Domain) : Prop :=
  ∃ i X, M.Stage i X ∧ x ∈ X

/-- The least stage meeting a class. This bounds witnesses without selecting one. -/
abbrev FirstWitnessStage (M : MembershipModel.{u}) (P : M.Domain → Prop) (Y : M.Domain) : Prop :=
  (∃ x ∈ Y, P x) ∧ ∃ i, M.Stage i Y ∧ ∀ j ∈ i, ¬ ∃ X, M.Stage j X ∧ ∃ x ∈ X, P x

/-- The bound is definable uniformly in the parameter of a binary relation. -/
theorem firstWitnessStage_def {R : M.Domain → M.Domain → Prop} (hd : M.RelDef R) :
    M.RelDef (fun x Y => M.FirstWitnessStage (R x) Y) := by set_definable

/-- The first stage contains at least one witness. -/
theorem FirstWitnessStage.witness {P : M.Domain → Prop} {Y : M.Domain}
    (h : M.FirstWitnessStage P Y) : ∃ y ∈ Y, P y := h.1

variable [M.Has .extensionality] [M.Has .separation]

/-- Comparability of ordinals implies uniqueness of the first one. -/
theorem FirstOrdinal.unique {P : M.Domain → Prop}
    (h : M.FirstOrdinal P i) (k : M.FirstOrdinal P j) : i = j := by
  rcases h.1.compare k.1 with e | e | e
  · exact (k.2.2 i e h.2.1).elim
  · exact e
  · exact (h.2.2 j e k.2.1).elim

omit [M.Has .extensionality] in
/-- Minimize inside one ordinal known to satisfy the predicate, or take it if already first. -/
theorem firstOrdinal_exists {P : M.Domain → Prop} (hd : M.ClassDef P)
    (h : ∃ i, M.Ordinal i ∧ P i) : ∃ i, M.FirstOrdinal P i := by
  obtain ⟨i, hi, hp⟩ := h
  by_cases hn : ∃ j, j ∈ M.cut i P hd
  · obtain ⟨j, hj, hjmin⟩ := hi.2.2.2 _ (cut_subset i P hd) hn
    obtain ⟨e, k⟩ := mem_cut.mp hj
    exact ⟨j, hi.mem e, k, fun t ht hpt => hjmin t (mem_cut.mpr ⟨hi.1 j e t ht, hpt⟩) ht⟩
  exact ⟨i, hi, hp, fun j hj k => hn ⟨j, mem_cut.mpr ⟨hj, k⟩⟩⟩

/-- The union of a set of ordinals is an ordinal. -/
theorem ordinal_sUnion [M.Has .union] (ha : ∀ i ∈ A, M.Ordinal i) :
    M.Ordinal (M.sUnion A) := by
  apply ordinal_of_transitive
  · intro j hj k hk
    obtain ⟨i, hi, e⟩ := mem_sUnion.mp hj
    exact mem_sUnion.mpr ⟨i, hi, (ha i hi).1 j e k hk⟩
  · intro j hj
    obtain ⟨i, hi, e⟩ := mem_sUnion.mp hj
    exact (ha i hi).mem e

/-- Adjoining the ordinal itself yields the successor ordinal. -/
theorem Ordinal.successor [M.Has .pairing] [M.Has .union] (hi : M.Ordinal i) :
    M.Ordinal (M.insert i i) := by
  apply ordinal_of_transitive
  · intro j hj k hk
    apply (next_insert i).subset k
    rcases mem_insert.mp hj with rfl | e
    · exact hk
    exact hi.1 j e k hk
  · intro j hj
    rcases mem_insert.mp hj with rfl | e
    · exact hi
    exact hi.mem e

variable [M.Has .pairing] [M.Has .union] [M.Has .powerset] [M.Has .replacement]

/-- Replacement bounds the least indices of all members by a single ordinal. -/
theorem ranked_of_ranked_members (h : ∀ x ∈ A, M.Ranked x) : M.Ranked A := by
  let Q := fun x i => ∃ X, M.Stage i X ∧ x ∈ X
  have hd : M.RelDef (fun x i => M.FirstOrdinal (Q x) i) := by set_definable
  have total : ∀ x ∈ A, ∃ i, M.FirstOrdinal (Q x) i := by
    intro x hx
    obtain ⟨i, X, hX, e⟩ := h x hx
    exact firstOrdinal_exists (P := Q x) (by set_definable) ⟨i, hX.ordinal, X, hX, e⟩
  obtain ⟨B, he⟩ := replace A hd (by
    intro x hx
    obtain ⟨i, hi⟩ := total x hx
    exact ⟨i, hi, fun _ k => k.unique hi⟩)
  have ho : M.Ordinal (M.sUnion B) := by
    apply ordinal_sUnion
    intro i hi
    obtain ⟨_, _, k⟩ := (he i).mp hi
    exact k.1
  obtain ⟨Y, hY⟩ := ho.stage
  obtain ⟨Z, hZ⟩ := ho.successor.stage
  refine ⟨_, _, hZ, hZ.mem_iff.mpr ⟨_, (next_insert _).mem, Y, hY, ?_⟩⟩
  intro x hx
  obtain ⟨j, hj⟩ := total x hx
  have hjB := (he j).mpr ⟨x, hx, hj⟩
  obtain ⟨U, hU, hxu⟩ := hj.2.1
  exact hU.mono hY (fun _ hk => mem_sUnion.mpr ⟨j, hjB, hk⟩) x hxu

variable [M.Has .foundation] [M.Has .infinity]

/-- Membership induction takes place inside the model, on the hull of a singleton. -/
theorem ranked (x : M.Domain) : M.Ranked x := by
  obtain ⟨w, hw⟩ := exists_naturals (M := M)
  obtain ⟨T, ht, tr⟩ := hw.transitiveHulls (M.single x)
  have hx := ht x ((M.mem_single _ _).mpr rfl)
  refine (wellFoundedOn_of_foundation T).induction (P := M.Ranked) ?_ (by set_definable) x hx
  intro y hy ih
  exact ranked_of_ranked_members fun z hz => ih z hz (tr y hy z hz)

/-- A nonempty definable class meets a unique first stage. -/
theorem firstWitnessStage_exists {P : M.Domain → Prop} (hd : M.ClassDef P)
    (h : ∃ y, P y) :
    ∃ Y, M.FirstWitnessStage P Y ∧ ∀ Z, M.FirstWitnessStage P Z → Z = Y := by
  obtain ⟨y, hy⟩ := h
  obtain ⟨i, X, hX, hyX⟩ := ranked y
  obtain ⟨j, hj⟩ := firstOrdinal_exists (P := fun k => ∃ Y, M.Stage k Y ∧ ∃ z ∈ Y, P z)
    (by set_definable) ⟨i, hX.ordinal, X, hX, y, hyX, hy⟩
  obtain ⟨Y, hY, ht⟩ := hj.2.1
  refine ⟨Y, ⟨ht, j, hY, hj.2.2⟩, ?_⟩
  rintro Z ⟨hu, k, hZ, hk⟩
  obtain rfl := hj.unique (j := k) ⟨hZ.ordinal, ⟨Z, hZ, hu⟩, hk⟩
  exact hZ.unique hY

omit [M.Has .replacement] in
/-- Apply Replacement to the first stage meeting each fibre, then take
the union. No function choosing a witness in each fibre is needed. -/
theorem Collects.of_replaces (hr : M.Replaces) : M.Collects := by
  letI : M.Has .replacement := ⟨profile_replacement.mpr hr⟩
  intro a R hd hex
  have total := fun x hx => firstWitnessStage_exists (hd.left x) (hex x hx)
  obtain ⟨B, hb⟩ := replace a (firstWitnessStage_def hd) total
  refine ⟨M.sUnion B, fun x hx => ?_⟩
  obtain ⟨Y, hY, _⟩ := total x hx
  obtain ⟨y, hy, hxy⟩ := hY.witness
  exact ⟨y, mem_sUnion.mpr ⟨Y, (hb Y).mpr ⟨x, hx, hY⟩, hy⟩, hxy⟩

omit [M.Has .replacement] in
/-- The two schemas agree over Zermelo set theory with Foundation. -/
theorem profile_collection_iff_replacement : M.profile .collection ↔ M.profile .replacement :=
  ⟨profile_replacement_of_collection Has.holds, fun hr =>
    profile_collection.mpr (.of_replaces (profile_replacement.mp hr))⟩

end TopologyByExample.Forcing.MembershipModel
