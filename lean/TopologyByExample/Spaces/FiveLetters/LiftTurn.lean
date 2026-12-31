/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Universal

/-!
# Lifting the half-turn to paths

Remembering just the path in the double suffices to compute the
monodromy. The joining path becomes constant there, so lifting
the half-turn leaves this information unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology
open scoped ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon FlatBundle

/-- Forget everything but the projection to the double. -/
def tracePath : C(PathCover base, PathCover origin) := follow project base

/-- Apply the half-turn to a path, prepending a path to its new start. -/
def liftedTurn : C(PathCover base, PathCover base) :=
  (prepend joining).comp (follow Octagon.turn base)

theorem liftedTurn_proj (u : PathCover base) :
    (liftedTurn u).proj = Octagon.turn u.proj := rfl

theorem tracePath_liftedTurn (u : PathCover base) :
    tracePath (liftedTurn u) = tracePath u := by
  have hj : (Path.Homotopic.Quotient.mk joining).map project =
      Path.Homotopic.Quotient.refl origin :=
    congrArg Path.Homotopic.Quotient.mk
      (show joining.map project.continuous = Path.refl origin from
        Path.ext (funext project_joining))
  change (⟨project (Octagon.turn u.proj), ((Path.Homotopic.Quotient.mk joining).trans
    (u.path.map Octagon.turn)).map project⟩ : PathCover origin) = _
  rw [route_trans, hj]
  erw [Path.Homotopic.Quotient.refl_trans]
  obtain ⟨x, p⟩ := u
  obtain ⟨p⟩ := p
  exact pathCover_ext (p := (p.map Octagon.turn.continuous).map project.continuous)
    (q := p.map project.continuous) (fun t ↦ project_turn (p t))

theorem tracePath_smul (g : BaseGroup) (u : PathCover base) :
    tracePath (g • u) = remember g • tracePath u := follow_smul project g u

set_option synthInstance.maxSize 1024 in
theorem double_cover : IsQuotientCoveringMap (PathCover.proj (x := origin)) (Loops origin) := by
  have := Pages.cw (id : Bool → Bool)
  have := cw_locallyPathConnected (X := Double)
  exact PathCover.quotientCover cw_compact_semilocallySimple

theorem smul_trivial {g : BaseGroup} {u : PathCover base}
    (h : tracePath (g • u) = tracePath u) (y : Fibre) : g • y = y := by
  have := double_cover.isCancelSMul
  have he : remember g = 1 := by
    apply IsCancelSMul.right_cancel' _ _ (tracePath u)
    rw [← tracePath_smul, h, one_smul]
  have ha : action g = 1 := by
    simp only [action, MonoidHom.comp_apply, he, map_one]
  change tuple surfaceAction (action g) y = y
  rw [ha, map_one]
  rfl

theorem same_orbit {u v : PathCover base} (hp : u.proj = v.proj)
    (ht : tracePath u = tracePath v) (y : Fibre) :
    mk BaseGroup (u, y) = mk BaseGroup (v, y) := by
  obtain ⟨g, rfl⟩ := base_cover.apply_eq_iff_mem_orbit.mp hp
  exact mk_eq.mpr ⟨g, Prod.ext rfl (smul_trivial ht y)⟩

end TopologyByExample.FiveLetters
