/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.MooreNonzero

/-!
# Separating the two nontrivial twists from a trivial pair

The invariant operation kills both nontrivial character twists of
the reduced line and fixes the untwisted class. Since the latter is
nonzero of order seven, the two pairs are distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped unitInterval

namespace Moore

section

variable {G : Type} [CommGroup G] [Fintype G]

/-- On a trivial space, take invariants for all of an abelian group. -/
theorem total (G : Type) [CommGroup G] :
    FibreAction ((pt G).prod (base G)) (MonoidHom.id G) (MonoidHom.id G) :=
  ⟨fun _ _ ↦ rfl, fun d h ↦ mul_comm d h⟩

theorem invariant_trivial (E : Bundle ((pt G).prod (base G)))
    (h : ∀ g v, E.V.act g v = v) : (total G).invariant (k E) = k E := by
  rw [FibreAction.invariant_k]
  exact Projector.congr (B := Projector.ofBundle E)
    (fun x v ↦ FibreAction.mean_eq fun d ↦ h d _)

theorem invariant_zero (E : Bundle ((pt G).prod (base G)))
    (h : ∀ g v, E.V.act g v = v) {χ : G →* Circle} (hn : χ ≠ 1) :
    (total G).invariant (twist χ (k E)) = 0 := by
  obtain ⟨g,hg⟩ : ∃ g, χ g ≠ 1 := not_forall.mp fun e ↦ hn (MonoidHom.ext e)
  rw [twist_k,FibreAction.invariant_k]
  refine Eq.trans (Projector.congr (B := Projector.zero _ (E.twist χ).V) ?_)
    (Bundle.null_zero _ _)
  intro x v
  let w := FibreAction.mean (MonoidHom.id G) (E.twist χ).V (E.p x v)
  have e : (χ g : ℂ) • E.V.act g w = w :=
    FibreAction.mean_fixed (u := MonoidHom.id G) (E.twist χ).V (E.p x v) g
  have he : ((χ g : ℂ) - 1) • (w : E.V) = 0 := by
    rw [sub_smul, one_smul, sub_eq_zero]
    simpa only [h] using e
  exact (smul_eq_zero.mp he).resolve_left (sub_ne_zero.mpr fun e ↦ hg (Subtype.ext e))

theorem invariant_reduced (G : Type) [CommGroup G] [Fintype G] :
    (total G).invariant (reduced G) = reduced G := by
  unfold reduced
  rw [map_sub, invariant_trivial _ (fun _ _ ↦ rfl), invariant_trivial _ (fun _ _ ↦ rfl)]

theorem invariant_twist {χ : G →* Circle} (hn : χ ≠ 1) :
    (total G).invariant (twist χ (reduced G)) = 0 := by
  unfold reduced
  rw [map_sub,map_sub,invariant_zero _ (fun _ _ ↦ rfl) hn,
    invariant_zero _ (fun _ _ ↦ rfl) hn,sub_zero]

end

variable {G : Type} [CommGroup G] [Finite G]

private theorem vanish {A : Type*} [AddCommGroup A] {a : A} (h₇ : 7 • a = 0)
    (e : 0 = a + a) : a = 0 := by
  calc
    a = 7 • a - 3 • (a + a) := by abel
    _ = 0 := by rw [← e,h₇,smul_zero,sub_zero]

theorem detects {χ : G →* Circle} (hn : χ ≠ 1) :
    twist χ (reduced G) + twist χ⁻¹ (reduced G) ≠ reduced G + reduced G := by
  let := Fintype.ofFinite G
  intro h
  have e := congrArg (total G).invariant h
  rw [map_add,map_add,invariant_twist hn,invariant_twist (inv_ne_one.mpr hn),
    invariant_reduced,zero_add] at e
  exact reduced_ne_zero G (vanish (seven _ (reduced_start G)) e)

/-- The difference of the two sums in the comparison. -/
def defect {X : Base G} (χ : G →* Circle) (a : K₀ X) :=
  twist χ a + twist χ⁻¹ a - (a + a)

omit [Finite G] in
theorem defect_pull {X Y : Base G} (f : Base.Map Y X) (χ : G →* Circle) (a : K₀ X) :
    pull f (defect χ a) = defect χ (pull f a) := by
  simp only [defect,map_add,map_sub,pull_twist]

omit [Finite G] in
theorem defect_zero {X : Base G} (χ : G →* Circle) : defect (X := X) χ 0 = 0 := by
  simp [defect]

theorem detects_after {χ : G →* Circle} (hn : χ ≠ 1)
    {Y : Base G} {f : Base.Map Y (pt G)} (hf : (test G).Preserves f) :
    ∃ a : K₀ (Y.prod (base G)), twist χ a + twist χ⁻¹ a ≠ a + a := by
  refine ⟨pull (f.across (base G)) (reduced G),fun h ↦ detects hn (sub_eq_zero.mp ?_)⟩
  apply hf (defect χ (reduced G))
  · exact (defect_pull (start (pt G)) χ (reduced G)).trans
      ((congrArg (defect χ) (reduced_start G)).trans (defect_zero χ))
  · exact (defect_pull (f.across (base G)) χ (reduced G)).trans (sub_eq_zero.mpr h)

end Moore

end TopologyByExample.MaltsevCompact.K
