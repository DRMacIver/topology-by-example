/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SetAlgebra

/-!
# Finite families of finite witnesses

For an internally finite family of requirements, take one finite set
large enough to meet all of them. Definability and monotonicity make
finite induction sufficient. There is no appeal to Choice for an
externally indexed family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

open Topology

namespace Topology

open scoped SetNotation

variable {M : MembershipModel.{u}}
variable [M.Has .extensionality] [M.Has .pairing] [M.Has .union] [M.Has .powerset]
  [M.Has .separation]
variable {w A B D : M.Domain}

theorem FinitePart.join {C : M.Domain} (h : FinitePart M w A B) (k : FinitePart M w A C)
    (hw : M.Naturals w) : FinitePart M w A (M.join B C) :=
  ⟨fun _ hx => (mem_join.mp hx).elim (h.1 _) (k.1 _), h.2.join k.2 hw⟩

theorem FinitePart.insert {x : M.Domain} (h : FinitePart M w A B) (hw : M.Naturals w)
    (hx : x ∈ A) : FinitePart M w A (M.insert x B) :=
  ⟨fun _ ht => (mem_insert.mp ht).elim (fun e => e.symm ▸ hx) (h.1 _), h.2.insert hw x⟩

theorem FinitePart.single {x : M.Domain} (hw : M.Naturals w) (hx : x ∈ A) :
    FinitePart M w A (M.single x) := by
  refine ⟨?_, Finite.single hw x⟩
  intro t ht
  obtain rfl := (M.mem_single _ _).mp ht
  exact hx

namespace Finite

theorem gather (ha : Finite M w A) (hw : M.Naturals w) (B : M.Domain)
    (P : M.Domain → M.Domain → Prop)
    (each : ∀ i ∈ A, ∃ C, FinitePart M w B C ∧ P i C)
    (mono : ∀ i ∈ A, ∀ C D, C ⊆ D → P i C → P i D)
    (hd : M.RelDef P := by set_definable) :
    ∃ D, FinitePart M w B D ∧ ∀ i ∈ A, P i D := by
  obtain ⟨R, hR⟩ := hd.code A (M.power B)
  have e {i C} (hi : i ∈ A) (hc : C ⊆ B) : M.Edge R i C ↔ P i C :=
    hR.at_pair.trans ⟨fun h => h.2.2, fun h => ⟨hi, mem_power.mpr hc, h⟩⟩
  suffices ∃ D, FinitePart M w B D ∧ ∀ i ∈ A, M.Edge R i D by
    obtain ⟨D, hf, h⟩ := this
    exact ⟨D, hf, fun i hi => (e hi hf.1).mp (h i hi)⟩
  refine ha.induction hw
    (P := fun s => ∃ D, FinitePart M w B D ∧ ∀ i ∈ s, M.Edge R i D) ?_ ?_
  · exact fun a hz =>
      ⟨a, ⟨hz.subset B, zero hw hz⟩, fun i hi => (hz i hi).elim⟩
  rintro s hs _ ⟨D, ⟨hD, hd⟩, h⟩ i hi _
  obtain ⟨C, ⟨hC, hc⟩, k⟩ := each i hi
  have sub : C ∪ D ⊆ B := fun _ ht => (mem_join.mp ht).elim (hC _) (hD _)
  refine ⟨C ∪ D, ⟨sub, hc.join hd hw⟩, ?_⟩
  intro j hj
  rcases mem_insert.mp hj with rfl | hjs
  · exact (e hi sub).mpr (mono _ hi C _ (fun _ ht => mem_join.mpr (.inl ht)) k)
  · have hj := hs _ hjs
    exact (e hj sub).mpr (mono _ hj D _ (fun _ ht => mem_join.mpr (.inr ht))
      ((e hj hD).mp (h j hjs)))

/-- A set covered by finitely many finite fibres is finite. -/
theorem of_fibres (ha : Finite M w A) (hw : M.Naturals w)
    (R : M.Domain → M.Domain → Prop) (cover : ∀ x ∈ B, ∃ i ∈ A, R i x)
    (each : ∀ i ∈ A, ∃ C, Finite M w C ∧ ∀ x ∈ B, R i x → x ∈ C)
    (hd : M.RelDef R := by set_definable) : Finite M w B := by
  obtain ⟨g, hg⟩ := hd.code A B
  have h : ∀ i ∈ A, ∃ C, FinitePart M w B C ∧
      ∀ x ∈ B, M.Edge g i x → x ∈ C := by
    intro i hi
    obtain ⟨C, hc, he⟩ := each i hi
    exact ⟨B ∩ C, ⟨fun _ ht => (mem_meet.mp ht).1, hc.subset fun _ ht => (mem_meet.mp ht).2⟩,
      fun x hx e => mem_meet.mpr ⟨hx, he _ hx (hg.at_pair.mp e).2.2⟩⟩
  obtain ⟨D, hf, e⟩ := ha.gather hw B (fun i C => ∀ x ∈ B, M.Edge g i x → x ∈ C) h
    (fun _ _ _ _ hs a x hx he => hs _ (a x hx he))
  apply hf.2.subset
  intro x hx
  obtain ⟨i, hi, k⟩ := cover x hx
  exact e i hi x hx (hg.at_pair.mpr ⟨hi, hx, k⟩)

theorem sUnion (ha : Finite M w A) (hw : M.Naturals w) (h : ∀ i ∈ A, Finite M w i) :
    Finite M w (M.sUnion A) :=
  ha.of_fibres hw (fun i x => x ∈ i) (fun _ => mem_sUnion.mp)
    (fun i hi => ⟨i, h i hi, fun _ _ => id⟩)

theorem subcover (ha : Finite M w A) (hw : M.Naturals w) (hc : Covers M A B) :
    Subcover M w A B := by
  obtain ⟨D, hf, he⟩ := ha.gather hw B (fun i C => ∃ U ∈ C, i ∈ U) (by
    intro i hi
    obtain ⟨U, hu, hx⟩ := hc i hi
    exact ⟨_, FinitePart.single hw hu, U, (M.mem_single _ _).mpr rfl, hx⟩)
    (by
      rintro _ _ _ _ hs ⟨U, hu, hx⟩
      exact ⟨U, hs _ hu, hx⟩)
  exact ⟨D, hf.1, hf.2, he⟩

end Finite

end Topology

end TopologyByExample.Forcing.MembershipModel
