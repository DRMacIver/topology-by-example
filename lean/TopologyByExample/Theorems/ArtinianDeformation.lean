/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianFenceFamily
import TopologyByExample.Theorems.ArtinianFence
import Mathlib.Tactic.TypeStar

/-!
# Finite homotopy models of Artinian spaces

Construct a sequence of finite retractions on increasingly fine families of
directed neighbourhoods. Between successive retractions insert a common
pointwise specialisation. Refinements detect specialisation from every
point of the two finite images at each step. The descending chain condition
forces eventual pointwise convergence of the resulting fence to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace ContinuousMap

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X] {D : Set X}

namespace NeighbourhoodFamily

private theorem stabilizes [h : ArtinianSpace X] (F : ℕ → NeighbourhoodFamily D)
    (hm : ∀ n, (F n).sets ⊆ (F (n + 1)).sets) (x : X) :
    ∃ N U, x ∈ U ∧ ∀ n ≥ N, U ∈ (F n).sets ∧ ∀ V ∈ (F n).sets, x ∈ V → U ⊆ V := by
  let A : Set (Opens X) := {U | x ∈ U ∧ ∃ n, (U : Set X) ∈ (F n).sets}
  obtain ⟨V, hv, hxv, -⟩ := (F 0).least x
  obtain ⟨U, ⟨hx, N, hu⟩, hmin⟩ := h.exists_minimal A
    ⟨⟨V, ((F 0).good _ hv).1⟩, hxv, 0, hv⟩
  refine ⟨N, U, hx, fun n hn ↦ ?_⟩
  have hun : (U : Set X) ∈ (F n).sets := by
    induction hn with
    | refl => exact hu
    | step _ ih => exact hm _ ih
  obtain ⟨W, hw, hxw, hle⟩ := (F n).least x
  have huw : (U : Set X) ⊆ W :=
    hmin (show (⟨W, ((F n).good _ hw).1⟩ : Opens X) ∈ A from ⟨hxw, n, hw⟩) (hle _ hun hx)
  exact ⟨hun, fun V hv hxv ↦ huw.trans (hle V hv hxv)⟩

private theorem deformation [ArtinianSpace X] [T0Space X] (hD : D.Finite) :
    ∃ (F : NeighbourhoodFamily D) (r : C(X, X)), F.Realizes r ∧
      HomotopicRel (ContinuousMap.id X) r D := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨F₀⟩ := exists_family hD
  choose R hR _ using fun F : NeighbourhoodFamily D ↦ F.realizes hD (finite_empty (α := X))
  let State := NeighbourhoodFamily D × {B : Set X // B.Finite}
  have step (a : State) : ∃ (b : State) (t : C(X, X)),
      a.1.sets ⊆ b.1.sets ∧
      (∀ x y, y ∈ range (R a.1) ∪ a.2.val → (∀ U ∈ b.1.sets, x ∈ U → y ∈ U) → y ⤳ x) ∧
      a.1.Realizes t ∧ (∀ x, t x ∈ b.2.val) ∧
      (∀ x, R a.1 x ⤳ t x) ∧ ∀ x, R b.1 x ⤳ t x := by
    obtain ⟨G, hG, hsp⟩ := a.1.split ((hR _).finite.union a.2.property)
    obtain ⟨t, ht, hb⟩ := a.1.realizes hD ((hR a.1).finite.union (hR G).finite)
    exact ⟨⟨G, range t, ht.finite⟩, t, hG, hsp, ht, fun x ↦ mem_range_self x,
      fun x ↦ hb x _ (Or.inl (mem_range_self x)) (fun _ hU ↦ (hR a.1).stays _ hU x),
      fun x ↦ hb x _ (Or.inr (mem_range_self x)) (fun _ hU ↦ (hR G).stays _ (hG hU) x)⟩
  choose next T hsub hsp hT hmem hup hdown using step
  let S : ℕ → State := Nat.rec (F₀, ⟨∅, finite_empty⟩) (fun _ ↦ next)
  refine ⟨(S 0).1, T (S 0), hT _, FenceContraction.interleave (fun n ↦ T (S n))
    (fun n ↦ R (S (n + 1)).1) (fun n ↦ hdown (S n)) (fun n ↦ hup (S (n + 1))) ?_
    (fun n x hx ↦ ⟨(hT _).fixes x hx, (hR _).fixes x hx⟩)⟩
  intro x
  obtain ⟨N, U, hx, hU⟩ := stabilizes (fun n ↦ (S n).1) (fun n ↦ hsub (S n)) x
  refine ⟨N, fun n hn ↦ ?_⟩
  have aux (y : X) (hy : y ∈ U) (hmem : y ∈ range (R (S (n + 1)).1) ∪ (S (n + 1)).2.val) :
      y ⤳ x :=
    hsp (S (n + 1)) x y hmem fun V hv hxv ↦
      (hU (n + 2) (by omega)).2 V hv hxv hy
  exact ⟨aux _ ((hT (S n)).stays U (hU n hn).1 x hx) (Or.inr (hmem _ _)),
    aux _ ((hR _).stays U (hU (n + 1) (by omega)).1 x hx) (Or.inl (mem_range_self x))⟩

end NeighbourhoodFamily

/-- Every T₀ Artinian space retracts onto a finite subspace containing any
prescribed finite set. The retraction followed by inclusion is homotopic to
the identity relative to the prescribed set. Inverse images of principal
opens under the retraction are ultraconnected. -/
theorem finite_deformation [ArtinianSpace X] [T0Space X] (hD : D.Finite) :
    ∃ S : Set X, S.Finite ∧ D ⊆ S ∧ ∃ r : C(X, S), (∀ y : S, r y.val = y) ∧
      (∀ y : S, UltraconnectedSpace (r ⁻¹' nhdsKer {y})) ∧
      HomotopicRel (ContinuousMap.id X) ((ContinuousMap.subtypeVal S).comp r) D := by
  obtain ⟨_, t, ht, hh⟩ := NeighbourhoodFamily.deformation hD
  let S := range t
  let r : C(X, S) := ⟨fun x ↦ ⟨t x, mem_range_self x⟩, t.continuous.subtype_mk _⟩
  refine ⟨S, ht.finite, fun x hx ↦ ⟨x, ht.fixes x hx⟩, r, ?_, ?_, hh⟩
  · rintro ⟨_, x, rfl⟩
    exact Subtype.ext (ht.idem x)
  rintro ⟨_, x, rfl⟩
  have heq : r ⁻¹' nhdsKer {(⟨t x, mem_range_self x⟩ : S)} = {y | t y ⤳ t x} := by
    ext y
    rw [mem_preimage, mem_nhdsKer_singleton, subtype_specializes_iff]
    rfl
  rw [heq]
  exact ht.directed _

end TopologyByExample.ArtinianSpace
