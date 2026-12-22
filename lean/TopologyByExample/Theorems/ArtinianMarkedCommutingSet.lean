/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSparseSize
public import TopologyByExample.Theorems.ArtinianActions

/-!
# Finite sets controlling abelian actions on Artinian spaces

Given finitely many points, single out one point in each of their
orbits. In an abelian action the pointwise stabilizers of members
of one orbit coincide.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- A point whose singleton is neither open nor closed. -/
@[expose] def Middle (x : X) : Prop := ¬IsOpen ({x} : Set X) ∧ ¬IsClosed ({x} : Set X)

/-- A set whose members may be fixed by fixing suitable points with
neither endpoint property. -/
@[expose] def Controlled (D : Set X) : Prop :=
  ∀ x ∈ D, ∃ z : X, Middle z ∧ ∀ f : X ≃ₜ X, f z = z → f x = x

private def movesOf (x : X) := range (fun f : X ≃ₜ X ↦ f x)

private theorem self_moves (x : X) : x ∈ movesOf x := ⟨Homeomorph.refl X, rfl⟩

private theorem moves_eq (f : X ≃ₜ X) (x : X) : movesOf (f x) = movesOf x := by
  apply Set.ext
  intro y
  constructor
  · rintro ⟨g, rfl⟩
    exact ⟨f.trans g, rfl⟩
  rintro ⟨g, rfl⟩
  exact ⟨f.symm.trans g, congrArg g (f.symm_apply_apply _)⟩

private noncomputable def representative (x : X) : X :=
  (show (movesOf x).Nonempty from ⟨x, self_moves x⟩).choose

private theorem representative_mem (x : X) : representative x ∈ movesOf x :=
  (show (movesOf x).Nonempty from ⟨x, self_moves x⟩).choose_spec

private theorem representative_eq (f : X ≃ₜ X) (x : X) :
    representative (f x) = representative x := by
  unfold representative
  congr 1
  rw [moves_eq f x]

private theorem middle_of_moves {x y : X} (hx : Middle x) (hy : y ∈ movesOf x) :
    Middle y := by
  obtain ⟨g, rfl⟩ := hy
  obtain ⟨h₁, h₂⟩ := endpoint_image g x
  exact ⟨mt h₁.mp hx.1, mt h₂.mp hx.2⟩

private def orbits (Q : Set X) := ⋃ x ∈ Q, movesOf x

private theorem orbits_self {Q : Set X} {x : X} (hx : x ∈ Q) : x ∈ orbits Q :=
  mem_iUnion₂.mpr ⟨x, hx, self_moves x⟩

private theorem orbits_fixed {Q : Set X} {x : X} (hx : x ∈ orbits Q) (f : X ≃ₜ X) :
    f x ∈ orbits Q := by
  obtain ⟨y, hy, g, rfl⟩ := mem_iUnion₂.mp hx
  exact mem_iUnion₂.mpr ⟨y, hy, g.trans f, rfl⟩

private theorem orbits_middle {Q : Set X} (hm : ∀ x ∈ Q, Middle x)
    {x : X} (hx : x ∈ orbits Q) : Middle x := by
  obtain ⟨y, hy, hg⟩ := mem_iUnion₂.mp hx
  exact middle_of_moves (hm y hy) hg

variable [ArtinianSpace X] [T0Space X]

private theorem orbits_finite {Q : Set X} (hQ : Q.Finite) : (orbits Q).Finite :=
  hQ.biUnion fun x _ ↦ (ArtinianSpace.finite_orbit_nhds x).of_finite_image
    fun _ _ _ _ he ↦ Inseparable.eq he

private theorem fresh [Infinite X] {Q : Set X} (hQ : Q.Finite) :
    ∃ x : X, x ∉ orbits Q ∧ Middle x := by
  obtain ⟨x, hx⟩ := ((orbits_finite hQ).union (finite_ends X)).exists_notMem
  exact ⟨x, fun h ↦ hx (Or.inl h), fun h ↦ hx (Or.inr (Or.inl h)),
    fun h ↦ hx (Or.inr (Or.inr h))⟩

omit [T0Space X] [ArtinianSpace X] in
private theorem controls_finite {D : Set X} (hf : D.Finite) (hc : Controlled D) :
    ∃ Q : Set X, Q.Finite ∧ (∀ x ∈ Q, Middle x) ∧
      ∀ f : X ≃ₜ X, (∀ x ∈ Q, f x = x) → ∀ x ∈ D, f x = x := by
  choose z hm hz using fun x : D ↦ hc x x.property
  have := hf.to_subtype
  refine ⟨range z, finite_range _, ?_, fun f h x hx ↦ hz ⟨x, hx⟩ f (h _ (mem_range_self _))⟩
  rintro _ ⟨x, rfl⟩
  exact hm x

omit [T0Space X] [ArtinianSpace X] in
private theorem fixes_orbit [AbelianHomeomorphismGroup X] {x y : X}
    (hy : y ∈ movesOf x) (f : X ≃ₜ X) (h : f y = y) : f x = x := by
  obtain ⟨g, rfl⟩ := hy
  apply g.injective
  exact (congrArg (fun e : X ≃ₜ X ↦ e x) (AbelianHomeomorphismGroup.out f g)).trans h

/-- Extend a finite, controlled set of endpoints by finitely many
middle points, including at least two. Its setwise stabilizer fixes
the extended set pointwise, as well as one point outside it. -/
theorem controlled_marks [Infinite X] [AbelianHomeomorphismGroup X]
    {D : Set X} (hf : D.Finite) (hc : Controlled D)
    (hn : ∀ x ∈ D, ¬Middle x) :
    ∃ (E : Set X) (d e z : X), E.Finite ∧ d ∈ E ∧ e ∈ E ∧ e ≠ d ∧ z ∉ E ∧
      (∀ x : X, ¬Middle x → (x ∈ E ↔ x ∈ D)) ∧
      ∀ f : X ≃ₜ X, (∀ x, x ∈ E ↔ f x ∈ E) → f z = z ∧ ∀ x ∈ E, f x = x := by
  classical
  obtain ⟨Q, hQ, hm, hforce⟩ := controls_finite hf hc
  obtain ⟨u, -, hu⟩ := fresh hQ
  let P := insert u Q
  have hp : P.Finite := hQ.insert _
  have hmid (x : X) (hx : x ∈ P) : Middle x := by
    rcases hx with he | hx
    · exact he.symm ▸ hu
    exact hm _ hx
  obtain ⟨d, hd, hdm⟩ := fresh hp
  obtain ⟨e, he', hem⟩ := fresh (hp.insert d)
  have he : e ∉ orbits P := by
    intro he
    obtain ⟨x, hx, h⟩ := mem_iUnion₂.mp he
    exact he' (mem_iUnion₂.mpr ⟨x, Or.inr hx, h⟩)
  have hed : e ∉ movesOf d := fun h ↦ he' (mem_iUnion₂.mpr ⟨d, Or.inl rfl, h⟩)
  let E := D ∪ {d, e} ∪ {x | x ∈ orbits P ∧ x ≠ representative x}
  have hx (x : X) (h : x ∈ orbits P) : x ∈ E ↔ x ≠ representative x := by
    refine ⟨?_, fun h' ↦ Or.inr ⟨h, h'⟩⟩
    rintro ((h' | (rfl | rfl)) | ⟨-, h'⟩)
    · exact (hn x h' (orbits_middle hmid h)).elim
    · exact (hd h).elim
    · exact (he h).elim
    exact h'
  have hrep (x : X) (h : x ∈ orbits P) :
      representative x ∈ orbits P ∧ representative x ∉ E := by
    obtain ⟨g, hg⟩ := representative_mem x
    have h' : representative x ∈ orbits P := hg ▸ orbits_fixed h g
    refine ⟨h', fun h'' ↦ (hx _ h').mp h'' ?_⟩
    exact ((congrArg representative hg.symm).trans (representative_eq g x)).symm
  have hu' := orbits_self (Q := P) (x := u) (Or.inl rfl)
  refine ⟨E, d, e, representative u, (hf.union ((finite_singleton e).insert d)).union
    ((orbits_finite hp).subset fun _ hx ↦ hx.1), Or.inl (Or.inr (Or.inl rfl)),
      Or.inl (Or.inr (Or.inr rfl)), fun h ↦ hed (h.symm ▸ self_moves d),
      (hrep u hu').2, ?_, ?_⟩
  · intro x h
    refine ⟨?_, fun hx ↦ Or.inl (Or.inl hx)⟩
    rintro ((h' | (rfl | rfl)) | h')
    · exact h'
    · exact (h hdm).elim
    · exact (h hem).elim
    exact (h (orbits_middle hmid h'.1)).elim
  intro f hi
  have fix_rep (x : X) (h : x ∈ orbits P) : f (representative x) = representative x := by
    obtain ⟨hm, hn⟩ := hrep x h
    have ht := orbits_fixed hm f
    have heq := of_not_not fun h' ↦ hn ((hi _).mpr ((hx _ ht).mpr h'))
    obtain ⟨g, hg⟩ := representative_mem x
    exact heq.trans ((representative_eq f _).trans
      ((congrArg representative hg.symm).trans (representative_eq g x)))
  have fix (x : X) (h : x ∈ orbits P) : f x = x :=
    fixes_orbit (representative_mem x) f (fix_rep x h)
  have fixD := hforce f (fun x hx ↦ fix x (orbits_self (Or.inr hx)))
  refine ⟨fix_rep _ hu', ?_⟩
  intro x hx
  rcases hx with ((hx | hde) | hx)
  · exact fixD x hx
  · have hmx : Middle x := by
      rcases hde with rfl | rfl
      · exact hdm
      exact hem
    have hne : x ∉ orbits P := by
      rcases hde with rfl | rfl
      · exact hd
      exact he
    rcases (hi x).mp (Or.inl (Or.inr hde)) with ((hD | hfx) | hfx)
    · exact (hn _ hD (middle_of_moves hmx ⟨f, rfl⟩)).elim
    · simp only [mem_insert_iff, mem_singleton_iff] at hde hfx
      rcases hde with rfl | rfl
      · exact hfx.resolve_right fun h ↦ hed ⟨f, h⟩
      exact hfx.resolve_left fun h ↦ hed ⟨f.symm, (congrArg f.symm h.symm).trans
        (f.symm_apply_apply _)⟩
    exact (hne ((f.symm_apply_apply x) ▸ orbits_fixed hfx.1 f.symm)).elim
  exact fix _ hx.1

end TopologyByExample.MarkedFibres.InfiniteBase
