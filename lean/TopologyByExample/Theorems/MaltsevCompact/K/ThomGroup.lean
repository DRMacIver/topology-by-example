/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.ChangeGroup
public import TopologyByExample.Theorems.MaltsevCompact.K.BottCap

/-!
# Naturality of Bott classes in the group

Changing the discrete group action preserves the two chart maps and
the coordinate transition. It therefore preserves the Bott classes in either presentation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

variable {G : Type} [Group G] {X Y Z : Base G}
variable {D : Type} [Group D] {E F : Bundle X} {χ : G →* Circle}
  {P : Bundle (X.prod (sphere χ))} {a : Clutch χ E F}

/-- Change both charts in a display by the same group homomorphism. -/
def Display.restrictAction (s : D →* G) (d : Display a P) :
    Display (χ := χ.comp s) (E := E.change s) (F := F.change s) (a.change s) (P.change s) :=
  ⟨d.lo.change s, d.hi.change s, d.seam⟩

theorem change_clutch (s : D →* G) (a : Clutch χ E F) :
    change s (clutch a) =
      clutch (χ := χ.comp s) (E := E.change s) (F := F.change s) (a.change s) :=
  (change_k _ _).trans (((realize a).choose_spec.some.restrictAction s).eq)

theorem change_bott (s : D →* G) (χ : G →* Circle) (q : K₀ X) :
    change s (bott χ q) = bott (χ.comp s) (change s q) := by
  have h (E : Bundle X) :
      change s (bott χ (k E)) = bott (χ.comp s) (change s (k E)) := by
    rw [bott_k, change_k, bott_k, symbol, symbol, map_sub, change_k, change_clutch]
    exact congrArg (· - k ((E.change s).twist (χ.comp s) |>.over (sphere (χ.comp s))))
      (clutch_eq (a := (coordinate χ E).change s) (b := coordinate (χ.comp s) (E.change s))
        fun _ _ _ _ ↦ rfl)
  obtain ⟨E,F,rfl⟩ := represent q
  rw [map_sub, map_sub, h, h, map_sub, map_sub]

theorem change_bottCap {V : Type} [NormedAddCommGroup V] [NormedSpace ℂ V]
    [FiniteDimensional ℂ V] (e : V ≃L[ℂ] ℂ) (s : D →* G) (χ : G →* Circle) (q : K₀ X) :
    change s (bottCap χ e q) = bottCap (χ.comp s) e (change s q) := by
  rw [bottCap, bottCap, AddMonoidHom.comp_apply, AddMonoidHom.comp_apply, change_pull,
    change_bott]
  rfl

end TopologyByExample.MaltsevCompact.K
