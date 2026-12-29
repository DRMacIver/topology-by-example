/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FreeAction.Topology
import Mathlib.Tactic

/-!
# Recovering the topology of the alphabet

For a product of discrete groups, finite projections induce continuous
homomorphisms to discrete free groups. This recovers both the topology
of the generating space and the distinctness of any two words.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeAction

open Opit2Ch38To55

theorem continuous_readout {G B D : Type} [Group G] [TopologicalSpace G]
    [Group B] [TopologicalSpace B] [DiscreteTopology B] [TopologicalSpace D]
    (r : G →* B) (hr : Continuous r) (d : FreeGroup B → D) :
    Continuous (d ∘ FreeGroup.map r) := by
  let : TopologicalSpace (FreeGroup B) := ⊥
  have : DiscreteTopology (FreeGroup B) := ⟨rfl⟩
  let a (g : G) : FreeGroup B → FreeGroup B := shift (r g)
  have ha : IsGAction a := by
    have hc : Continuous fun p : B × FreeGroup B ↦ shift p.1 p.2 :=
      continuous_of_discreteTopology
    exact ⟨hc.comp ((hr.comp continuous_fst).prodMk continuous_snd),
      fun w ↦ by simp [a, shift_one], fun g k w ↦ by simp [a, shift_mul]⟩
  have cf : Continuous (FreeGroup.of ∘ r) := continuous_of_discreteTopology.comp hr
  rw [FreeGroup.map_eq_lift]
  have cl := continuous_lift ha (fun g ↦ map_mul (shift (r g))) cf
    (fun g x ↦ by simp [a])
  exact continuous_of_discreteTopology.comp cl

/-- Discrete letters. -/
abbrev A := Multiplicative ℤ

/-- The non-locally compact group acting on itself. -/
abbrev X := ℕ → A

/-- Keep a finite set of coordinates. -/
def front (s : Finset ℕ) : X →* (s → A) :=
  MonoidHom.mk' (fun x i ↦ x i) (fun _ _ ↦ rfl)

theorem front_continuous (s : Finset ℕ) : Continuous (front s) :=
  continuous_pi fun i ↦ continuous_apply i.val

theorem embedding : IsEmbedding (FreeGroup.of : X → FreeGroup X) := by
  let p (i : ℕ) : X →* A := MonoidHom.mk' (fun x ↦ x i) (fun _ _ ↦ rfl)
  let d (w : FreeGroup X) : X := fun i ↦ FreeGroup.lift id (FreeGroup.map (p i) w)
  have hd : Continuous d := continuous_pi fun i ↦
    continuous_readout (p i) (continuous_apply i) (FreeGroup.lift id)
  exact Function.LeftInverse.isEmbedding (f := d)
    (fun x ↦ funext fun i ↦ by simp [d, p]) hd continuous_of

theorem front_separates {S : Set X} (hs : S.Finite) :
    ∃ s, InjOn (front s) S := by
  classical
  have h (x y : X) (hne : x ≠ y) : ∃ i, x i ≠ y i := Function.ne_iff.mp hne
  choose! i hi using h
  let s := (hs.prod hs).toFinset.image (fun p ↦ i p.1 p.2)
  refine ⟨s, fun x hx y hy he ↦ ?_⟩
  by_contra hne
  have hm : i x y ∈ s := Finset.mem_image.mpr
    ⟨(x, y), (hs.prod hs).mem_toFinset.mpr ⟨hx, hy⟩, rfl⟩
  exact hi x y hne (congrFun he ⟨i x y, hm⟩)

theorem hausdorff : T2Space (FreeGroup X) := by
  classical
  suffices T0Space (FreeGroup X) from inferInstance
  refine (t0Space_iff_inseparable _).mpr fun a b hab ↦ ?_
  obtain ⟨S, hs, ha⟩ := MarkovFree.exists_finite_letters (FreeGroup.closure_range_of X) a
  obtain ⟨T, ht, hb⟩ := MarkovFree.exists_finite_letters (FreeGroup.closure_range_of X) b
  obtain ⟨s, hin⟩ := front_separates (hs.union ht)
  let f := Function.invFunOn (front s) (S ∪ T)
  let p := (FreeGroup.map f).comp (FreeGroup.map (front s))
  have hp : EqOn p (MonoidHom.id _) (FreeGroup.of '' (S ∪ T)) := by
    rintro _ ⟨x, hx, rfl⟩
    simp [p, f, hin.leftInvOn_invFunOn hx]
  have hpa : p a = a := MonoidHom.eqOn_closure hp (Subgroup.closure_mono
    (image_mono subset_union_left) ha)
  have hpb : p b = b := MonoidHom.eqOn_closure hp (Subgroup.closure_mono
    (image_mono subset_union_right) hb)
  let d (w : FreeGroup (s → A)) : Bool := decide (FreeGroup.map f w = a)
  have he := (hab.map (continuous_readout _ (front_continuous s) d)).eq
  change decide (p a = a) = decide (p b = a) at he
  simpa [hpa, hpb, eq_comm] using he

end TopologyByExample.OpenProblems.Resolved.FreeAction
