/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.SurfaceHomology

/-!
# The spine of a page

Wrap each of the three boundary circles of a pair of pants around a
separate core. As long as each winding number is positive this complex
is aspherical. Its only positive homology is in degree one, with one
generator per core and a single relation given by the winding numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open Bridge

/-- The spine, with multiplicities specified at each of the three cuffs. -/
abbrev Spine (p : Fin 3 → ℕ) := Bridge attach (powers p)

namespace Spine

open Parallel Cuffs

attribute [local instance] circle_aspherical circle_path

variable (p : Fin 3 → ℕ)

set_option synthInstance.maxSize 512 in
instance : T2Space (Spine p) := inferInstanceAs (T2Space (Bridge attach (powers p)))

instance : PathConnectedSpace (Spine p) :=
  Hub.pathConnected gamma (fun i ↦ wind (p i))

/-- Dimensions of the cells on the spine. -/
def degree : Spine p → ℕ := level cuffLevel (dim _) cuffLevel

theorem paved : Paved (degree p) :=
  Bridge.paved (fun x ↦ (attach_level x).le) (fun x ↦ wind_level (p x.1) x.2)
    (.sigma fun _ ↦ circle_paved) (Parallel.paved _) (.sigma fun _ ↦ circle_paved)

theorem cw : CWComplexSpace (Spine p) := (paved p).cw

theorem aspherical (hp : ∀ i, 0 < p i) : AsphericalSpace (Spine p) := by
  have := Parallel.aspherical (Fin 3)
  exact (Hub.aspherical (f := gamma) (g := fun i ↦ wind (p i))
    (d := fun _ ↦ circleLevel) (e := fun _ ↦ circleLevel)
    (fun i x ↦ (gamma_level i x).le) (fun i ↦ wind_level _)
    (fun _ ↦ circle_paved) (Parallel.paved _) (fun _ ↦ circle_paved)
    gamma_incompressible (fun i ↦ .covering (wind_cover (hp i)))).1

/-- Include the theta graph. -/
def graph : C(Theta, Spine p) := first attach (powers p)

/-- The core corresponding to a cuff. -/
def core (i : Fin 3) : C(Turn, Spine p) :=
  (last attach (powers p)).comp (summand (fun _ ↦ Turn) i)

/-- Parametrization of the annulus connecting the graph to a core. -/
def spoke (i : Fin 3) : C(I × Turn, Spine p) :=
  (tube attach (powers p)).comp ((ContinuousMap.id I).prodMap (summand (fun _ ↦ Turn) i))

@[simp] theorem graph_apply (x : Theta) : graph p x = left x := rfl
@[simp] theorem core_apply (i : Fin 3) (x : Turn) : core p i x = right ⟨i, x⟩ := rfl
theorem spoke_apply (i : Fin 3) (t : I) (x : Turn) :
    spoke p i (t, x) = line attach (powers p) t ⟨i, x⟩ := rfl

@[simp] theorem spoke_zero (i : Fin 3) (x : Turn) :
    spoke p i (0, x) = graph p (gamma i x) := line_zero _ _ _
@[simp] theorem spoke_one (i : Fin 3) (x : Turn) :
    spoke p i (1, x) = core p i (wind (p i) x) := line_one _ _ _

theorem vanish (hp : ∀ i, 0 < p i) (n : ℕ) : Subsingleton (H (Spine p) (n + 2)) := by
  have := Parallel.vanish (Fin 3) n
  have := Cuffs.vanish n
  have hi := delta_injective attach (powers p) (n + 1)
  cases n with
  | zero =>
    constructor
    intro x y
    apply hi
    apply powers_injective p hp
    rw [(delta_zero _ _ _ x).2, (delta_zero _ _ _ y).2]
  | succ n =>
    have := Cuffs.vanish n
    exact hi.subsingleton

/-- The orientation on a core. -/
def e (i : Fin 3) : H (Spine p) 1 := hmap (core p i) 1 epsilon

theorem last_cuff (i : Fin 3) :
    hmap (last attach (powers p)) 1 (onCuff i epsilon) = e p i :=
  (hmap_comp _ _ _ _).symm

theorem graph_alpha (i : Fin 3) :
    hmap (graph p) 1 (alpha i) = (p i : ℤ) • e p i := by
  have h := commute attach (powers p) 1 (onCuff i epsilon)
  rw [attach_cuff, gamma_epsilon, powers_cuff, wind_epsilon] at h
  rw [graph, h, onCuff, map_zsmul, map_zsmul]
  exact congrArg ((p i : ℤ) • ·) (last_cuff p i)

theorem last_triple (a b c : ℤ) :
    hmap (last attach (powers p)) 1 (triple epsilon a b c) =
      a • e p 0 + (b • e p 1 + c • e p 2) := by
  simp only [triple, map_add, map_zsmul, last_cuff]

theorem last_surjective : Surjective (hmap (last attach (powers p)) 1) := by
  intro z
  have hz := (delta_zero attach (powers p) 0 z).2
  rw [powers_zero] at hz
  obtain ⟨x, y, rfl⟩ := (exact_middle _ _ _ _).mp hz
  obtain ⟨t, rfl⟩ := attach_surjective x
  exact ⟨hmap (powers p) 1 t + y, by rw [map_add, commute]⟩

theorem span (z : H (Spine p) 1) :
    ∃ a b c : ℤ, a • e p 0 + (b • e p 1 + c • e p 2) = z := by
  obtain ⟨t, rfl⟩ := last_surjective p z
  obtain ⟨a, b, c, rfl⟩ := triple_span epsilon_generator t
  exact ⟨a, b, c, (last_triple _ _ _ _).symm⟩

theorem relation (a b c : ℤ) :
    a • e p 0 + (b • e p 1 + c • e p 2) = 0 ↔
      ∃ m : ℤ, a = m * p 0 ∧ b = m * p 1 ∧ c = m * p 2 := by
  constructor
  · intro h
    rw [← last_triple, ← zero_add (hmap _ _ _)] at h
    nth_rw 1 [← map_zero (hmap (first attach (powers p)) 1)] at h
    rw [exact_ends] at h
    obtain ⟨t, ht, ht'⟩ := h
    obtain ⟨u, v, w, rfl⟩ := triple_span epsilon_generator t
    rw [attach_triple_one, alpha_relation] at ht
    obtain ⟨huv, hvw⟩ := ht
    subst w v
    rw [powers_one, triple_eq, triple_eq, ← map_neg] at ht'
    have he := (threeH (fun _ ↦ Turn) 1).injective ht'
    refine ⟨-u, ?_, ?_, ?_⟩
    · rw [neg_mul]
      apply epsilon_generator.1
      simp only [neg_zsmul]
      exact (congrArg Prod.fst he).symm
    · rw [neg_mul]
      apply epsilon_generator.1
      simp only [neg_zsmul]
      exact (congrArg (fun z ↦ z.2.1) he).symm
    rw [neg_mul]
    apply epsilon_generator.1
    simp only [neg_zsmul]
    exact (congrArg (fun z ↦ z.2.2) he).symm
  rintro ⟨m, rfl, rfl, rfl⟩
  rw [← last_triple, ← powers_one, ← commute, attach_triple_one,
    (alpha_relation m m m).mpr ⟨rfl, rfl⟩, map_zero]

end Spine

end TopologyByExample.CWOctagon
