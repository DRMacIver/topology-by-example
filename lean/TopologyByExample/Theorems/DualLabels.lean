/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Covering.Quotient
import Mathlib.Tactic.TypeStar

/-!
# A covering by finite partial labellings with the lower topology

Every point has a least open neighbourhood consisting of all its nonempty
restrictions. These neighbourhoods are finite and disjoint from each of
their nonidentity translates under simultaneous left multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.DualLabels

/-- A nonempty finite partial labelling of the natural numbers. -/
@[ext] structure Total (G : Type*) where
  /-- `none` denotes an unlabelled coordinate. -/
  val : ℕ → Option G
  /-- At least one coordinate is labelled. -/
  nonblank : ∃ (n : ℕ) (a : G), val n = some a
  /-- Only finitely many coordinates are labelled. -/
  finite : {n | val n ≠ none}.Finite

variable {G : Type*} {x y z : Total G}

/-- Every label in the first labelling occurs in the same position in the second. -/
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

/-- The least neighbourhood consists of the nonempty restrictions. -/
def principal (x : Total G) : Set (Total G) := {y | Restricts y x}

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
  fun _ h _ k ↦ Restricts.trans k h

theorem specializes_iff : x ⤳ y ↔ Restricts x y :=
  ⟨fun h ↦ h.mem_open (open_principal y) (mem_principal y),
    fun h ↦ specializes_iff_forall_open.mpr fun _ ho hy ↦ ho y hy h⟩

instance : T0Space (Total G) :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦
    (specializes_iff.mp h.specializes).antisymm (specializes_iff.mp h.specializes')

/-- The positions that carry labels. -/
def Total.support (x : Total G) : Set ℕ := {n | x.val n ≠ none}

theorem Restricts.support_subset (h : Restricts x y) : x.support ⊆ y.support := by
  intro n hn
  cases he : x.val n with
  | none => exact (hn he).elim
  | some a => simp [Total.support, h n a he]

private theorem restricts_of_subset (hx : Restricts x z) (hy : Restricts y z)
    (h : x.support ⊆ y.support) : Restricts x y := by
  intro n a hn
  have hne : y.val n ≠ none := h (by simp [Total.support, hn] : n ∈ x.support)
  cases he : y.val n with
  | none => exact (hne he).elim
  | some b => exact (hy n b he).symm.trans (hx n a hn)

/-- A restriction is determined by a subset of the original finite support. -/
theorem finite_principal (x : Total G) : (principal x).Finite := by
  refine Set.Finite.of_injOn (f := Total.support) (fun _ h ↦ Restricts.support_subset h)
    ?_ x.finite.powerset
  exact fun _ h _ k he ↦ (restricts_of_subset h k he.subset).antisymm
    (restricts_of_subset k h he.symm.subset)

/-- The sequence carrying only the identity label at coordinate zero. -/
def first (G : Type*) [One G] : Total G where
  val
    | 0 => some 1
    | _ + 1 => none
  nonblank := ⟨0, 1, rfl⟩
  finite := by
    refine (finite_singleton 0).subset ?_
    rintro (_ | n) hn
    · exact rfl
    · exact (hn rfl).elim

instance [One G] : Nonempty (Total G) := ⟨first G⟩

variable [Group G]

instance : MulAction G (Total G) where
  smul g x := {
    val := fun n ↦ (x.val n).map (g * ·)
    nonblank := by
      obtain ⟨n, a, h⟩ := x.nonblank
      exact ⟨n, g * a, by simp [h]⟩
    finite := by simpa using x.finite }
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

/-- Finite partial labellings up to a simultaneous left translation. -/
abbrev Space (G : Type*) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Projection to the orbit space. -/
def project : Total G → Space G := Quotient.mk _

/-- A restriction and a translate of it can lie in the same principal
neighbourhood only if the translation fixes a label. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := continuous_def.mpr fun _ ho x hx _ hy ↦
    ho (g • x) hx (Restricts.smul hy g)
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    refine ⟨principal x, (open_principal x).mem_nhds (mem_principal x), ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    obtain ⟨n, a, ha⟩ := y.nonblank
    have hb : (g • y).val n = some (g * a) := by simp [smul_val, ha]
    have he := (hg n _ hb).symm.trans (hy n _ ha)
    simpa using he

end TopologyByExample.DualLabels
