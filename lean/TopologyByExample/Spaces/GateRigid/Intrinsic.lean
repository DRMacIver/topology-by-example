/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Rigidity
public import TopologyByExample.Spaces.GateRigid.Paths

/-!
# Local rigidity of the parameter map

A map from an open subset preserves the parameters provided it
preserves the homotopy classes of almost all circle coordinates.
The same conclusion holds globally for every continuous self-map
which fixes a nonempty open subset pointwise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.GateRigid

open Gate Function ContinuousMap
open scoped unitInterval NNReal

/-- Replace a single cell at an arbitrary point of the thickening. -/
def replaceCell (b : B) (j : Index) (m : Cell) (h : Allowed j (projection b) m) : B :=
  ⟨(projection b, update b.val.2 j m), by
    intro i
    rcases eq_or_ne i j with rfl | he
    · simpa using h
    simp only [update_of_ne he]
    exact b.property i⟩

@[simp] theorem coordinate_replaceCell {b : B} {j : Index} {m : Cell}
    (h : Allowed j (projection b) m) : coordinate j (replaceCell b j m h) = m := by
  change update b.val.2 j m j = m
  simp

theorem continuous_replaceCell {Z : Type*} [TopologicalSpace Z] {b : Z → B}
    {j : Index} {m : Z → Cell} (hb : Continuous b) (hm : Continuous m)
    (h : ∀ z, Allowed j (projection (b z)) (m z)) :
    Continuous fun z => replaceCell (b z) j (m z) (h z) :=
  ((projection.continuous.comp hb).prodMk
    ((continuous_subtypeVal.comp hb).snd.update j hm)).subtype_mk _

/-- A neighbourhood contains all changes at all but finitely many cells. -/
theorem eventually_replaceCell {U : Set B} {b : B} (hu : U ∈ 𝓝 b) :
    ∀ᶠ j in cofinite, ∀ (m : Cell) (h : Allowed j (projection b) m),
      replaceCell b j m h ∈ U := by
  obtain ⟨V, J, D, hv, hj, hd, hs⟩ := block_of_mem hu
  filter_upwards [hj.eventually_cofinite_notMem] with j h m hm
  apply hs
  refine ⟨mem_of_mem_nhds hv, fun i hi => ?_⟩
  change update b.val.2 j m i ∈ D i
  rw [update_of_ne (show i ≠ j from fun e => h (e ▸ hi))]
  exact mem_of_mem_nhds (hd i)

/-- A copy of the rim through the other coordinates of an arbitrary point. -/
def rimAt (b : B) (j : Index) : C(Circle, B) :=
  ⟨fun z => replaceCell b j (rim z) (allowed_rim _ _ z),
    continuous_replaceCell continuous_const continuous_rim _⟩

/-- Read the circle coordinate of a cell. -/
def readCircle (j : Index) : C(B, Circle) :=
  ⟨fun b => (coordinate j b).1, (coordinate j).continuous.fst⟩

@[simp] theorem readCircle_rimAt (b : B) (j : Index) (z : Circle) :
    readCircle j (rimAt b j z) = square z :=
  congrArg Prod.fst (coordinate_replaceCell (allowed_rim j (projection b) z))

variable {U : Set B}

/-- A test only requires the values of the function on the test circle. -/
def passesAt (f : C(U, B)) (x : U) (j : Index) : Prop :=
  ∀ h : ∀ z, rimAt x.val j z ∈ U, square.Homotopic
    ((readCircle j).comp (f.comp ⟨_, (rimAt x.val j).continuous.subtype_mk h⟩))

/-- Testing the rim circles at a single point suffices to recover its parameters. -/
theorem projection_of_tests (hu : IsOpen U) (f : C(U, B)) (x : U)
    (ht : ∀ᶠ j in cofinite, passesAt f x j) : projection (f x) = projection x.val := by
  funext i
  apply NNReal.eq
  by_contra he
  obtain ⟨a, b, hin, hout⟩ := rational_interval (Ne.symm he)
  let J (k : ℕ) : Index := (i, a, b, k)
  have hj : Injective J := fun _ _ h => congrArg (fun j : Index => j.2.2.2) h
  let O := {v : U | ¬ Inside (J 0) (projection (f v))}
  have ho : IsOpen O := by
    have hc : Continuous (fun v : U => (projection (f v) i : ℝ)) :=
      NNReal.continuous_coe.comp ((continuous_apply i).comp
        (projection.continuous.comp f.continuous))
    exact (isClosed_Icc.preimage hc).isOpen_compl
  have hx : x.val ∈ Subtype.val '' O := ⟨x, hout, rfl⟩
  have hv := (hu.isOpenEmbedding_subtypeVal.isOpenMap O ho).mem_nhds hx
  obtain ⟨k, hk, hp⟩ := (hj.tendsto_cofinite.eventually
    ((eventually_replaceCell hv).and ht)).exists
  have h (m : Cell) (hm : Allowed (J k) (projection x.val) m) :
      replaceCell x.val (J k) m hm ∈ U := by
    obtain ⟨y, -, heq⟩ := hk m hm
    exact heq ▸ y.property
  let e : C(Cell, U) := ⟨_, (continuous_replaceCell (j := J k) continuous_const
    continuous_id (fun _ => .inl hin)).subtype_mk (fun m => h m (.inl hin))⟩
  apply no_rim_collapse ((coordinate (J k)).comp (f.comp e)) _
    (hp (fun z => h (rim z) (allowed_rim _ _ _)))
  intro m
  apply restricted
  obtain ⟨y, hy, heq⟩ := hk m (.inl hin)
  have ey : y = e m := Subtype.ext heq
  exact show e m ∈ O from ey ▸ hy

/-- Local parameter rigidity needs the homotopy classes of only a
cofinite family of circle coordinates. -/
theorem projection_of_circles (hu : IsOpen U) (f : C(U, B))
    (ht : ∀ᶠ j in cofinite, ((readCircle j).comp ⟨_, continuous_subtypeVal⟩).Homotopic
      ((readCircle j).comp f)) (x : U) : projection (f x) = projection x.val := by
  apply projection_of_tests hu f x
  filter_upwards [ht] with j hj h
  let k : C(Circle, U) := ⟨_, (rimAt x.val j).continuous.subtype_mk h⟩
  have he : ((readCircle j).comp (⟨_, continuous_subtypeVal⟩ : C(U, B))).comp k = square :=
    ContinuousMap.ext (readCircle_rimAt x.val j)
  have hh := hj.comp (Homotopic.refl k)
  rw [he] at hh
  exact hh

/-- An open subset cannot move in the parameter directions by a homotopy
of its inclusion. -/
theorem projection_of_open (hu : IsOpen U) {f : C(U, B)}
    (h : (⟨_, continuous_subtypeVal⟩ : C(U, B)).Homotopic f) (x : U) :
    projection (f x) = projection x.val :=
  projection_of_circles hu f (Eventually.of_forall fun j =>
    (Homotopic.refl (readCircle j)).comp h) x

/-- Every self-map homotopic to the identity preserves the entire projection. -/
theorem projection_of_homotopic {f : C(B, B)}
    (h : (ContinuousMap.id B).Homotopic f) (b : B) :
    projection (f b) = projection b :=
  projection_of_open isOpen_univ
    (h.comp (Homotopic.refl (⟨_, continuous_subtypeVal⟩ : C(↥(univ : Set B), B)))) ⟨b, trivial⟩

/-- The test circles move along any path between the points. -/
theorem rimAt_homotopic (b c : B) (j : Index) :
    (rimAt b j).Homotopic (rimAt c j) := by
  obtain ⟨p⟩ := pathConnectedSpace.joined b c
  refine ⟨⟨⟨fun z => rimAt (p z.1) j z.2, ?_⟩, ?_, ?_⟩⟩
  · exact continuous_replaceCell (p.continuous.comp continuous_fst)
      (continuous_rim.comp continuous_snd) (fun _ => allowed_rim _ _ _)
  · intro z
    change rimAt (p 0) j z = rimAt b j z
    rw [p.source]
  · intro z
    change rimAt (p 1) j z = rimAt c j z
    rw [p.target]

/-- Fixing one nonempty open set pointwise forces a continuous self-map
to preserve every parameter, even away from the fixed set. -/
theorem projection_of_fixed_open {f : C(B, B)} (hu : IsOpen U) (hn : U.Nonempty)
    (hf : EqOn f id U) (b : B) : projection (f b) = projection b := by
  obtain ⟨a, ha⟩ := hn
  let i : C(↥(univ : Set B), B) := ⟨_, continuous_subtypeVal⟩
  apply projection_of_tests isOpen_univ (f.comp i) ⟨b, trivial⟩
  filter_upwards [eventually_replaceCell (hu.mem_nhds ha)] with j hj h
  have he : ((readCircle j).comp f).comp (rimAt a j) = square := by
    ext z : 1
    change readCircle j (f (rimAt a j z)) = square z
    rw [hf (show rimAt a j z ∈ U from hj _ (allowed_rim _ _ _))]
    exact readCircle_rimAt _ _ _
  have hh := (Homotopic.refl ((readCircle j).comp f)).comp (rimAt_homotopic a b j)
  rw [he] at hh
  exact hh

end TopologyByExample.GateRigid
