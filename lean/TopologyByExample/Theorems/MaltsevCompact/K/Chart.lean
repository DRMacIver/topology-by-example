/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Bridge

/-!
# Projectors onto graphs of equivariant linear families

For a graph inclusion v ↦ (v, Av), use the retraction sending (v,w)
to the projection of v + B(w−Av)/2. This works for arbitrary A and B.
When they are mutually inverse on the fibres their half-weighted formula
is symmetric in the two charts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open ContinuousLinearMap

variable {G : Type} [Group G] {X : Base G} {E : Bundle X} {V W : Rep G}

/-- A realization of the image bundle as a summand of another representation. -/
structure Chart (E : Bundle X) (V : Rep G) where
  /-- Map into the ambient bundle. -/
  i : E.Arrow (.full X V)
  /-- Retraction to the image bundle. -/
  r : (Bundle.full X V).Arrow E
  left : ∀ x v, E.p x v = v → r.a x (i.a x v) = v

namespace Chart

/-- Project onto the given summand. -/
abbrev bundle (C : Chart E V) : Bundle X where
  V := V
  p x := (C.i.a x).comp (C.r.a x)
  cont := C.i.cont.clm_comp C.r.cont
  idem x v := congrArg (C.i.a x) (C.left x _ (C.r.maps x v rfl))
  equiv g x v := (congrArg (C.i.a _) (C.r.equiv g x v rfl)).trans
    (C.i.equiv g x _ (C.r.maps x v rfl))

/-- The chart identifies the original bundle and the graph projector. -/
def bridge (C : Chart E V) : Bridge E C.bundle :=
  ⟨⟨C.i.a, C.i.cont, fun x v h ↦ congrArg (C.i.a x) (C.left x v h), C.i.equiv⟩,
    ⟨C.r.a, C.r.cont, fun x v _ ↦ C.r.maps x v rfl, fun g x v _ ↦ C.r.equiv g x v rfl⟩,
    C.left, fun _ _ h ↦ h⟩

/-- Swap the two ambient summands. -/
def flip (C : Chart E (V.add W)) : Chart E (W.add V) := by
  let f : (Bundle.full X (V.add W)).Arrow (.full X (W.add V)) :=
    ⟨fun _ ↦ (ContinuousLinearEquiv.prodComm ℂ V W).toContinuousLinearMap,
      continuous_const, fun _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
  let g : (Bundle.full X (W.add V)).Arrow (.full X (V.add W)) :=
    ⟨fun _ ↦ (ContinuousLinearEquiv.prodComm ℂ W V).toContinuousLinearMap,
      continuous_const, fun _ _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
  exact ⟨f.comp C.i, C.r.comp g, C.left⟩

/-- Realize the bundle in the graph of a map to a second representation. -/
def graph (E : Bundle X) (W : Rep G)
    (A : (Bundle.full X E.V).Arrow (.full X W))
    (B : (Bundle.full X W).Arrow (.full X E.V)) : Chart E (E.V.add W) := by
  let i := fun x ↦ (1 : E.V →L[ℂ] E.V).prod (A.a x)
  let r := fun x ↦ (E.p x).comp
    (fst ℂ E.V W + (2 : ℂ)⁻¹ • (B.a x).comp (snd ℂ E.V W - (A.a x).comp (fst ℂ E.V W)))
  have ci : Continuous i := continuous_clm_apply.mpr fun v ↦
    continuous_const.prodMk (A.cont.clm_apply continuous_const)
  have cr : Continuous r := by
    rw [continuous_clm_apply]
    rintro ⟨v, w⟩
    change Continuous (fun x ↦ E.p x (v + (2 : ℂ)⁻¹ • B.a x (w - A.a x v)))
    exact E.cont.clm_apply (continuous_const.add
      ((continuous_const (y := (2 : ℂ)⁻¹)).smul (B.cont.clm_apply
        (continuous_const.sub (A.cont.clm_apply continuous_const)))))
  have er (x : X) (v : E.V) (w : W) :
      r x (v, w) = E.p x (v + (2 : ℂ)⁻¹ • B.a x (w - A.a x v)) := rfl
  refine ⟨⟨i, ci, fun _ _ _ ↦ rfl, fun g x v _ ↦ Prod.ext rfl (A.equiv g x v rfl)⟩,
    ⟨r, cr, fun _ _ _ ↦ E.idem _ _, ?_⟩, fun x v h ↦ ?_⟩
  · rintro g x ⟨v, w⟩ -
    change r _ (E.V.act g v, W.act g w) = E.V.act g (r x (v, w))
    have ea : A.a (X.act g x) (E.V.act g v) = W.act g (A.a x v) := A.equiv g x v rfl
    have eb (z : W) : B.a (X.act g x) (W.act g z) = E.V.act g (B.a x z) := B.equiv g x z rfl
    rw [er, er, ea, ← map_sub, eb, ← map_smul, ← map_add, E.equiv]
  · change r x (v, A.a x v) = v
    rw [er, sub_self, map_zero, smul_zero, add_zero, h]

theorem graph_apply (E : Bundle X) (W : Rep G)
    (A : (Bundle.full X E.V).Arrow (.full X W))
    (B : (Bundle.full X W).Arrow (.full X E.V)) (x : X) (v : E.V) (w : W) :
    (graph E W A B).bundle.p x (v, w) =
      let t := E.p x (v + (2 : ℂ)⁻¹ • B.a x (w - A.a x v))
      (t, A.a x t) := rfl

end Chart

end TopologyByExample.MaltsevCompact.K
