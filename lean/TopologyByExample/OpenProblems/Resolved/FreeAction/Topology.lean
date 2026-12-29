/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Theorems.MarkovFree
import Mathlib.Tactic

/-!
# Free groups with continuous translation of the alphabet

Use the finest group topology making the inclusion and the induced
action continuous. Pulling back along equivariant homomorphisms
gives the universal property once Hausdorffness has been checked.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeAction

open Opit2Ch38To55

variable {G : Type} [Group G]

/-- The action permuting the letters by left translation. -/
def shift (g : G) : FreeGroup G →* FreeGroup G := FreeGroup.map (g * ·)

@[simp] theorem shift_of (g x : G) :
    shift g (FreeGroup.of x) = FreeGroup.of (g * x) := by simp [shift]

theorem shift_one (x : FreeGroup G) : shift 1 x = x := by
  have h : shift (1 : G) = MonoidHom.id _ :=
    FreeGroup.ext_hom _ _ fun _ ↦ by simp
  rw [h]
  rfl

theorem shift_mul (g k : G) (x : FreeGroup G) : shift (g * k) x = shift g (shift k x) := by
  have h : shift (g * k) = (shift g).comp (shift k) :=
    FreeGroup.ext_hom _ _ fun _ ↦ by simp [mul_assoc]
  exact DFunLike.congr_fun h x

variable [TopologicalSpace G]

/-- Joint continuity of the action and continuity on generators. -/
def admissible (t : GroupTopology (FreeGroup G)) : Prop :=
  let _ := t.toTopologicalSpace
  Continuous (FreeGroup.of : G → FreeGroup G) ∧
    Continuous (fun p : G × FreeGroup G ↦ shift p.1 p.2)

/-- The finest admissible group topology. -/
def equivariant (G : Type) [Group G] [TopologicalSpace G] : GroupTopology (FreeGroup G) :=
  sInf {t | admissible t}

/-- The topology with continuous translations of the alphabet. -/
scoped instance letterTopology : TopologicalSpace (FreeGroup G) :=
  (equivariant G).toTopologicalSpace
scoped instance : IsTopologicalGroup (FreeGroup G) := (equivariant G).toIsTopologicalGroup

theorem equivariant_le {t : GroupTopology (FreeGroup G)} (h : admissible t) :
    (inferInstance : TopologicalSpace (FreeGroup G)) ≤ t.toTopologicalSpace :=
  sInf_le ⟨t, h, rfl⟩

theorem continuous_of : Continuous (FreeGroup.of : G → FreeGroup G) :=
  continuous_sInf_rng.mpr (by rintro _ ⟨t, ht, rfl⟩; exact ht.1)

theorem action : IsGAction (fun g : G ↦ ⇑(shift g)) := by
  refine ⟨continuous_sInf_rng.mpr ?_, shift_one, shift_mul⟩
  rintro _ ⟨t, ht, rfl⟩
  exact continuous_iff_le_induced.mpr (le_trans
    (inf_le_inf le_rfl (induced_mono (equivariant_le ht))) ht.2.le_induced)

variable {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

omit [TopologicalSpace G] [TopologicalSpace H] [IsTopologicalGroup H] in
theorem extends_equivariantly {a : G → H → H} (ha : ∀ g x y, a g (x * y) = a g x * a g y)
    {f : G → H} (he : ∀ g x, f (g * x) = a g (f x)) (g : G) (w : FreeGroup G) :
    FreeGroup.lift f (shift g w) = a g (FreeGroup.lift f w) := by
  let ψ : H →* H := MonoidHom.mk' (a g) (ha g)
  have h : (FreeGroup.lift f).comp (shift g) = ψ.comp (FreeGroup.lift f) := by
    refine FreeGroup.ext_hom _ _ fun x ↦ ?_
    simp [he, ψ]
  exact DFunLike.congr_fun h w

theorem continuous_lift {a : G → H → H} (hc : IsGAction a)
    (ha : ∀ g x y, a g (x * y) = a g x * a g y) {f : G → H} (hf : Continuous f)
    (he : ∀ g x, f (g * x) = a g (f x)) : Continuous (FreeGroup.lift f) := by
  apply continuous_iff_le_induced.mpr
  let t : GroupTopology (FreeGroup G) :=
    ⟨.induced (FreeGroup.lift f) inferInstance, isTopologicalGroup_induced (FreeGroup.lift f)⟩
  apply equivariant_le (t := t)
  let _ := t.toTopologicalSpace
  have cl : Continuous (FreeGroup.lift f) := continuous_induced_dom
  constructor
  · exact continuous_induced_rng.mpr (by simpa [Function.comp_def] using hf)
  · apply continuous_induced_rng.mpr
    simp only [Function.comp_def, extends_equivariantly ha he]
    exact hc.1.comp (continuous_fst.prodMk (cl.comp continuous_snd))

theorem universal [T2Space (FreeGroup G)] :
    IsFreeTopGGroup (fun g x : G ↦ g * x) (FreeGroup G) (fun g ↦ ⇑(shift g)) FreeGroup.of := by
  refine ⟨inferInstance, inferInstance, action, fun g ↦ map_mul (shift g),
    continuous_of, fun g x ↦ (shift_of g x).symm, ?_⟩
  intro H _ _ a f _ _ hc ha hf he
  exact ⟨FreeGroup.lift f, ⟨continuous_lift hc ha hf he, extends_equivariantly ha he,
    fun _ ↦ FreeGroup.lift_apply_of⟩, fun φ hφ ↦ FreeGroup.ext_hom _ _ fun x ↦
      (hφ.2.2 x).trans FreeGroup.lift_apply_of.symm⟩

end TopologyByExample.OpenProblems.Resolved.FreeAction
