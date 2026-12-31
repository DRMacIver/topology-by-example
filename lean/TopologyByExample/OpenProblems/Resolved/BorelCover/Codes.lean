/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelCover.Trees
public import Mathlib.Topology.Baire.Lemmas

/-!
# Open approximations with a Borel parameter

Approximate every vertical section of a Borel relation on Baire space
by an open set. Membership of each cylinder in the code is Borel in
the first coordinate. The approximations are exact on the intersection
of countably many dense open sets given by codes of the same kind.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.BorelCover

open Set TopologicalSpace

local notation "B" => (ℕ → ℕ)

/-- A countable enumeration of initial segments. -/
def stem := (exists_surjective_nat (List ℕ)).choose

theorem stem_onto : Function.Surjective stem :=
  (exists_surjective_nat (List ℕ)).choose_spec

/-- A representative of the kth cylinder. -/
def pt (k : ℕ) : B := fun i ↦ ((stem k)[i]?).getD 0

/-- The cylinder with the kth initial segment. -/
def box (k : ℕ) : Set B := PiNat.cylinder (pt k) (stem k).length

theorem pt_mem (k : ℕ) : pt k ∈ box k := PiNat.self_mem_cylinder _ _

theorem box_open (k : ℕ) : IsOpen (box k) := PiNat.isOpen_cylinder (fun _ ↦ ℕ) _ _

theorem in_box {k : ℕ} {x : B} : x ∈ box k ↔ ∀ i < (stem k).length, x i = pt k i :=
  PiNat.mem_cylinder_iff

theorem box_basis {U : Set B} (ho : IsOpen U) {x : B} (hx : x ∈ U) (l : ℕ) :
    ∃ k, x ∈ box k ∧ box k ⊆ U ∧ l < (stem k).length := by
  obtain ⟨n, hn⟩ := cylinder_in_open ho hx
  let m := max n (l + 1)
  obtain ⟨k, hk⟩ := stem_onto (pre x m)
  have he : (stem k).length = m := by rw [hk, length_pre]
  have hpt (i) (hi : i < (stem k).length) : x i = pt k i := by
    rw [he] at hi
    rw [pt, hk, nth_pre x hi]
  refine ⟨k, in_box.mpr hpt, fun y hy ↦ hn y ?_, he.symm ▸ le_max_right n (l + 1)⟩
  apply congrArg List.ofFn
  funext i
  have hi : i.val < (stem k).length := by rw [he]; exact i.isLt.trans_le (le_max_left _ _)
  exact (in_box.mp hy _ hi).trans (hpt _ hi).symm

/-- An open subset of Baire space varying with a Borel parameter. -/
structure Code where
  /-- Parameters at which a cylinder is included. -/
  atBox : ℕ → Set B
  /-- Each inclusion test is Borel. -/
  measurable : ∀ n, MeasurableSet (atBox n)

namespace Code

/-- Read a code at a parameter. -/
def read (W : Code) (x : B) : Set B := ⋃ n, ⋃ (_ : x ∈ W.atBox n), box n

lemma mem {W : Code} {x y : B} :
    y ∈ W.read x ↔ ∃ n, x ∈ W.atBox n ∧ y ∈ box n := by
  simp [read]

lemma isOpen_read (W : Code) (x : B) : IsOpen (W.read x) :=
  isOpen_iUnion fun n ↦ isOpen_iUnion fun _ ↦ box_open n

/-- Code of a countable union. -/
def union (W : ℕ → Code) : Code where
  atBox k := ⋃ i, (W i).atBox k
  measurable _ := MeasurableSet.iUnion fun _ ↦ Code.measurable _ _

lemma read_union (W : ℕ → Code) (x : B) : (union W).read x = ⋃ i, (W i).read x := by
  ext y
  simp only [mem, union, mem_iUnion]
  exact ⟨fun ⟨n, ⟨i, hi⟩, hn⟩ ↦ ⟨i, n, hi, hn⟩,
    fun ⟨i, n, hi, hn⟩ ↦ ⟨n, ⟨i, hi⟩, hn⟩⟩

/-- The open set of points outside the closure. -/
def exterior (W : Code) : Code where
  atBox k := ⋂ i, ⋂ (_ : (box i ∩ box k).Nonempty), (W.atBox i)ᶜ
  measurable _ := MeasurableSet.iInter fun i ↦
    MeasurableSet.iInter fun _ ↦ (W.measurable i).compl

lemma read_exterior (W : Code) (x : B) :
    W.exterior.read x = (closure (W.read x))ᶜ := by
  ext y
  constructor
  · intro hy hc
    obtain ⟨k, hk, hyk⟩ := mem.mp hy
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hc (box k) (box_open k) hyk
    obtain ⟨i, hi, hzi⟩ := mem.mp hz'
    exact mem_iInter₂.mp hk i ⟨z, hzi, hz⟩ hi
  · intro hy
    obtain ⟨k, hk, hs, -⟩ := box_basis isClosed_closure.isOpen_compl hy 0
    refine mem.mpr ⟨k, mem_iInter₂.mpr ?_, hk⟩
    rintro i ⟨z, hi, hz⟩ hx
    exact hs hz (subset_closure (mem.mpr ⟨i, hx, hi⟩))


/-- Avoiding the boundary makes membership in the exterior the complement test. -/
def away (W : Code) : Code where
  atBox k := W.atBox k ∪ W.exterior.atBox k
  measurable _ := (W.measurable _).union (W.exterior.measurable _)

lemma read_away (W : Code) (x : B) :
    W.away.read x = W.read x ∪ (closure (W.read x))ᶜ := by
  rw [← read_exterior]
  ext y
  simp only [mem, away, mem_union]
  constructor
  · rintro ⟨n, ha | ha, hb⟩
    · exact Or.inl ⟨n, ha, hb⟩
    · exact Or.inr ⟨n, ha, hb⟩
  · rintro (⟨n, ha, hb⟩ | ⟨n, ha, hb⟩)
    · exact ⟨n, Or.inl ha, hb⟩
    · exact ⟨n, Or.inr ha, hb⟩

lemma dense_away (W : Code) (x : B) : Dense (W.away.read x) := by
  rw [read_away]
  intro y
  by_cases hy : y ∈ closure (W.read x)
  · exact closure_mono subset_union_left hy
  · exact subset_closure (Or.inr hy)

/-- Open rectangles contributing to a section of the relation. -/
def rectangles (H : Set (B × B)) : Code where
  atBox k := ⋃ U : Set B, ⋃ (_ : IsOpen U), ⋃ (_ : U ×ˢ box k ⊆ H), U
  measurable _ := IsOpen.measurableSet (isOpen_iUnion fun _ ↦
    isOpen_iUnion fun hu ↦ isOpen_iUnion fun _ ↦ hu)

lemma read_rectangles {H : Set (B × B)} (ho : IsOpen H) (x y : B) :
    (x, y) ∈ H ↔ y ∈ (rectangles H).read x := by
  constructor
  · intro h
    obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp ho x y h
    obtain ⟨k, hk, hkv, -⟩ := box_basis hv hy 0
    exact mem.mpr ⟨k, mem_iUnion₂.mpr
      ⟨U, hu, mem_iUnion.mpr ⟨fun _ hp ↦ hs ⟨hp.1, hkv hp.2⟩, hx⟩⟩, hk⟩
  · intro h
    obtain ⟨k, hx, hy⟩ := mem.mp h
    obtain ⟨U, _, hx⟩ := mem_iUnion₂.mp hx
    obtain ⟨hs, hx⟩ := mem_iUnion.mp hx
    exact hs ⟨hx, hy⟩

end Code

/-- Simultaneous open approximation, exact wherever the dense open requests hold. -/
def Approx (H : Set (B × B)) : Prop :=
  ∃ (W : Code) (D : ℕ → Code), (∀ n x, Dense ((D n).read x)) ∧
    ∀ x y, (∀ n, y ∈ (D n).read x) → ((x, y) ∈ H ↔ y ∈ W.read x)

lemma Approx.of_open {H} (ho : IsOpen H) : Approx H :=
  ⟨Code.rectangles H, fun _ ↦ (Code.rectangles H).away,
    fun _ x ↦ Code.dense_away _ x, fun x y _ ↦ Code.read_rectangles ho x y⟩

lemma Approx.compl {H} (h : Approx H) : Approx Hᶜ := by
  obtain ⟨W, D, hd, hw⟩ := h
  let E : ℕ → Code := fun n ↦ Nat.casesOn (motive := fun _ ↦ Code) n W.away D
  refine ⟨W.exterior, E, ?_, fun x y hh ↦ ?_⟩
  · rintro (_ | n) x
    · exact W.dense_away x
    · exact hd n x
  have ha : y ∈ W.away.read x := hh 0
  rw [Code.read_away] at ha
  rw [mem_compl_iff, hw x y (fun n ↦ hh (n + 1)), Code.read_exterior]
  exact ⟨fun hn ↦ ha.resolve_left hn, fun hn hy ↦ hn (subset_closure hy)⟩

lemma Approx.iUnion {H : ℕ → Set (B × B)} (h : ∀ i, Approx (H i)) :
    Approx (⋃ i, H i) := by
  choose W D hd hw using h
  let e := (Denumerable.eqv (ℕ × ℕ)).symm
  refine ⟨Code.union W, fun n ↦ D (e n).1 (e n).2, fun _ _ ↦ hd _ _ _, ?_⟩
  intro x y hh
  have h' (i j) : y ∈ (D i j).read x := by
    simpa only [Equiv.apply_symm_apply] using hh (e.symm (i, j))
  rw [Code.read_union, mem_iUnion, mem_iUnion]
  exact exists_congr fun i ↦ hw i x y (h' i)

end TopologyByExample.OpenProblems.Resolved.BorelCover
