/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Covering.Quotient
import Mathlib.Tactic.TypeStar

/-!
# A covering of the orbit space of partial labellings with the upper topology

The least open neighbourhood of a partial labelling consists of all its
extensions. Every extension agrees with the original labelling at any
chosen labelled coordinate, separating this neighbourhood from its
nonidentity translates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.UpperLabels

/-- A sequence with infinitely many blanks and infinitely many labels. -/
@[ext] structure Total (G : Type*) where
  /-- A coordinate is either blank or carries one label. -/
  val : ℕ → Option G
  /-- Infinitely many coordinates are blank. -/
  blanks : {n | val n = none}.Infinite
  /-- Infinitely many coordinates are labelled. -/
  labels : {n | val n ≠ none}.Infinite

variable {G : Type*} {x y z : Total G}

theorem Total.nonblank (x : Total G) : ∃ (n : ℕ) (a : G), x.val n = some a := by
  obtain ⟨n, hn⟩ := x.labels.nonempty
  cases he : x.val n with
  | none => exact (hn he).elim
  | some a => exact ⟨n, a, he⟩

/-- The set of labelled coordinates. -/
def Total.support (x : Total G) : Set ℕ := {n | x.val n ≠ none}

/-- Every label in the first labelling occurs at the same position in the second. -/
def Restricts (x y : Total G) : Prop := ∀ n a, x.val n = some a → y.val n = some a

theorem Restricts.refl (x : Total G) : Restricts x x := fun _ _ h ↦ h

theorem Restricts.trans (h : Restricts x y) (k : Restricts y z) : Restricts x z :=
  fun n a ha ↦ k n a (h n a ha)

theorem Restricts.antisymm (h : Restricts x y) (k : Restricts y x) : x = y := by
  apply Total.ext
  funext n
  cases hx : x.val n with
  | some a => exact (h n a hx).symm
  | none =>
    cases hy : y.val n with
    | none => rfl
    | some a => exact hx.symm.trans (k n a hy)

theorem Restricts.support_subset (h : Restricts x y) : x.support ⊆ y.support := by
  intro n hn
  cases he : x.val n with
  | none => exact (hn he).elim
  | some a => simp [Total.support, h n a he]

/-- The principal upper set of extensions of a labelling. -/
def principal (x : Total G) : Set (Total G) := {y | Restricts x y}

instance : TopologicalSpace (Total G) where
  IsOpen U := ∀ x ∈ U, principal x ⊆ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hu hv x hx y hy := ⟨hu x hx.1 hy, hv x hx.2 hy⟩
  isOpen_sUnion _ hs x hx y hy := by
    obtain ⟨U, hu, hx⟩ := hx
    exact ⟨U, hu, hs U hu x hx hy⟩

theorem isOpen_iff {U : Set (Total G)} : IsOpen U ↔ ∀ x ∈ U, principal x ⊆ U :=
  Iff.rfl

theorem mem_principal (x : Total G) : x ∈ principal x := Restricts.refl x

theorem open_principal (x : Total G) : IsOpen (principal x) :=
  fun _ h _ k ↦ Restricts.trans h k

theorem specializes_iff : x ⤳ y ↔ Restricts y x :=
  ⟨fun h ↦ h.mem_open (open_principal y) (mem_principal y),
    fun h ↦ specializes_iff_forall_open.mpr fun _ ho hy ↦ ho y hy h⟩

instance : T0Space (Total G) :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦
    (specializes_iff.mp h.specializes').antisymm (specializes_iff.mp h.specializes)

instance : AlexandrovDiscrete (Total G) where
  isOpen_sInter _ hs x hx _ hy U hu := hs U hu x (hx U hu) hy

/-- The labelling that assigns the identity to precisely the even coordinates. -/
def first (G : Type*) [One G] : Total G where
  val n := if n % 2 = 0 then some 1 else none
  blanks := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ 2 * n + 1) ?_).mono ?_
    · intro i j h
      dsimp at h
      omega
    · rintro _ ⟨n, rfl⟩
      simp
  labels := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ 2 * n) ?_).mono ?_
    · intro i j h
      dsimp at h
      omega
    · rintro _ ⟨n, rfl⟩
      simp

instance [One G] : Nonempty (Total G) := ⟨first G⟩

variable [Group G]

instance : MulAction G (Total G) where
  smul g x := {
    val := fun n ↦ (x.val n).map (g * ·)
    blanks := by simpa using x.blanks
    labels := by simpa using x.labels }
  one_smul x := by
    apply Total.ext
    funext n
    change (x.val n).map ((1 : G) * ·) = x.val n
    simp
  mul_smul g h x := by
    apply Total.ext
    funext n
    change (x.val n).map (g * h * ·) = ((x.val n).map (h * ·)).map (g * ·)
    cases x.val n <;> simp [mul_assoc]

theorem smul_val (g : G) (x : Total G) (n : ℕ) :
    (g • x).val n = (x.val n).map (g * ·) := rfl

theorem Restricts.smul (h : Restricts x y) (g : G) : Restricts (g • x) (g • y) := by
  intro n a hn
  rw [smul_val, Option.map_eq_some_iff] at hn ⊢
  obtain ⟨b, hb, ha⟩ := hn
  exact ⟨b, h n b hb, ha⟩

/-- Partial labellings up to simultaneous left translation. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Projection to the orbit space. -/
def project : Total G → Space G := Quotient.mk _

instance : Nonempty (Space G) := ⟨project (first G)⟩

/-- Choosing any one label separates the translates of the principal upper set. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := continuous_def.mpr fun _ ho x hx _ hy ↦
    ho (g • x) hx (Restricts.smul hy g)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    refine ⟨principal x, (open_principal x).mem_nhds (mem_principal x), ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    obtain ⟨n, a, ha⟩ := x.nonblank
    simpa [smul_val, hy n a ha] using hg n a ha

theorem project_smul (g : G) (x : Total G) : project (g • x) = project x :=
  quotient_covering.map_smul g

/-- The orbit of an extension specializes to the orbit of the original labelling. -/
theorem project_specializes_iff :
    project x ⤳ project y ↔ ∃ g : G, Restricts y (g • x) := by
  constructor
  · intro h
    have ho := quotient_covering.isCoveringMap.isOpenMap _ (open_principal y)
    obtain ⟨z, hz, he⟩ := h.mem_open ho (mem_image_of_mem _ (mem_principal y))
    obtain ⟨g, rfl⟩ := quotient_covering.apply_eq_iff_mem_orbit.mp he
    exact ⟨g, hz⟩
  · rintro ⟨g, hg⟩
    rw [← project_smul g x]
    exact (specializes_iff.mpr hg).map quotient_covering.continuous

/-- Each orbit has an open T₀ covering chart. -/
instance t0 : T0Space (Space G) := by
  apply T0Space.of_open_cover
  intro x
  obtain ⟨a, rfl⟩ := quotient_covering.surjective x
  obtain ⟨e, ha, he⟩ := quotient_covering.isCoveringMap.isLocalHomeomorph a
  exact ⟨e.target, he.symm ▸ e.map_source ha, e.open_target, e.toHomeomorphSourceTarget.t0Space⟩

theorem alexandrov : AlexandrovDiscrete (Space G) := inferInstance

end TopologyByExample.UpperLabels
