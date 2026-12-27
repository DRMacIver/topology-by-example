/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Assemble
import Mathlib.Tactic.Module

/-!
# Realizing the equatorial clutching construction

Each equatorial change of basis determines a class on the representation
sphere. The two graph charts agree because their projectors have symmetric
expressions on the rim. Pasting and comparison then give the basic
naturality properties of this construction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y : Base G} {χ : G →* Circle}
  {E F H J : Bundle X}

private theorem half_graph {V W : Rep G}
    {P : V →L[ℂ] V} {Q : W →L[ℂ] W} {A : V →L[ℂ] W} {B : W →L[ℂ] V}
    (hp : ∀ v, P (P v) = P v) (ha : ∀ v, B (A v) = P v)
    (hb : ∀ w, A (B w) = Q w) (hc : ∀ w, P (B w) = B w)
    (hd : ∀ v, A (P v) = A v) (v : V) (w : W) :
    (let t := P (v + (2 : ℂ)⁻¹ • B (w - A v))
     (t, A t)) =
      ((2 : ℂ)⁻¹ • (P v + B w), (2 : ℂ)⁻¹ • (Q w + A v)) := by
  have e : P (v + (2 : ℂ)⁻¹ • B (w - A v)) = (2 : ℂ)⁻¹ • (P v + B w) := by
    rw [map_add, map_smul, map_sub, ha, map_sub, hp, hc]
    module
  dsimp only
  rw [e, map_smul, map_add, hd, hb, add_comm (A v)]

/-- Realize any clutch isomorphism by an equivariant bundle with explicit charts. -/
theorem realize (a : Clutch χ E F) : ∃ P, Nonempty (Display a P) := by
  obtain ⟨A, ea⟩ := extend_rim a.f
  obtain ⟨B, eb⟩ := extend_rim a.r
  let L := Chart.graph (E.over (disk χ)) F.V A B
  let R := (Chart.graph (F.over (disk χ)) E.V B A).flip
  have h₁ (x z v) : B.a (x, rim z) (A.a (x, rim z) v) = E.p x v := by
    have h : F.p x (a.f.a (x, z) (E.p x v)) = a.f.a (x, z) (E.p x v) :=
      a.f.maps (x, z) _ (E.idem x v)
    rw [eb, ea, h]
    exact a.left (x, z) _ (E.idem x v)
  have h₂ (x z w) : A.a (x, rim z) (B.a (x, rim z) w) = F.p x w := by
    have h : E.p x (a.r.a (x, z) (F.p x w)) = a.r.a (x, z) (F.p x w) :=
      a.r.maps (x, z) _ (F.idem x w)
    rw [ea, eb, h]
    exact a.right (x, z) _ (F.idem x w)
  have h₃ (x z v) : F.p x (A.a (x, rim z) v) = A.a (x, rim z) v := by
    rw [ea]
    exact a.f.maps (x, z) _ (E.idem x v)
  have h₄ (x z w) : E.p x (B.a (x, rim z) w) = B.a (x, rim z) w := by
    rw [eb]
    exact a.r.maps (x, z) _ (F.idem x w)
  have h₅ (x z v) : A.a (x, rim z) (E.p x v) = A.a (x, rim z) v := by
    rw [ea, ea, E.idem]
  have h₆ (x z w) : B.a (x, rim z) (F.p x w) = B.a (x, rim z) w := by
    rw [eb, eb, F.idem]
  refine assemble a L R (fun x z ↦ ?_) (fun x z v hv ↦ ?_)
  · apply ContinuousLinearMap.ext
    rintro ⟨v, w⟩
    have he := half_graph (E.idem x) (h₁ x z) (h₂ x z) (h₄ x z) (h₅ x z) v w
    have hf := half_graph (F.idem x) (h₂ x z) (h₁ x z) (h₃ x z) (h₆ x z) w v
    exact he.trans (congrArg Prod.swap hf).symm
  · change (v, A.a (x, rim z) v) = (B.a (x, rim z) (a.f.a (x, z) v), a.f.a (x, z) v)
    have e : a.f.a (x, z) v = A.a (x, rim z) v := by rw [ea, hv]
    rw [e, h₁, hv]

/-- The class on the compactified line represented by a clutch isomorphism. -/
def clutch (a : Clutch χ E F) : K₀ (X.prod (sphere χ)) := k (realize a).choose

theorem Display.eq {a : Clutch χ E F} {P : Bundle (X.prod (sphere χ))}
    (d : Display a P) : k P = clutch a :=
  (d.compare (realize a).choose_spec.some fun _ _ _ _ ↦ rfl).eq

theorem clutch_eq {a b : Clutch χ E F}
    (he : ∀ x z v, E.p x v = v → a.f.a (x, z) v = b.f.a (x, z) v) :
    clutch a = clutch b :=
  ((realize a).choose_spec.some.compare (realize b).choose_spec.some he).eq

theorem clutch_add (a : Clutch χ E F) (b : Clutch χ H J) :
    clutch (E := E.add H) (F := F.add J) (χ := χ) (a.add b) = clutch a + clutch b :=
  ((realize a).choose_spec.some.add (realize b).choose_spec.some).eq.symm.trans (k_add _ _)

theorem clutch_ident (χ : G →* Circle) (E : Bundle X) :
    clutch (E := E) (F := E) (χ := χ) (.ident _) = k (E.over (sphere χ)) :=
  (Display.ident χ E).eq.symm

theorem pull_clutch (a : Clutch χ E F) (f : Base.Map Y X) :
    pull (f.across (sphere χ)) (clutch a) =
      clutch (E := E.pull f) (F := F.pull f) (χ := χ) (a.pull (f.across (equator χ))) :=
  (pull_k _ _).trans ((realize a).choose_spec.some.pull f).eq

end TopologyByExample.MaltsevCompact.K
