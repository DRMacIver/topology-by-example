/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.Axioms.ClubGuessingStar
public import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Data.Nat.Pairing
import Mathlib.Topology.Order.IntermediateValue

/-!
# A resolution of the Cantor set by directions in the plane

A label in the Cantor set may have an ordinary point, one point recording a
pair of directions, or a full plane above it. All directions are accessible
from nearby labels, as the least index of disagreement controls the direction.
The space lives in a product. To check continuity over a given label, only its
own coordinate and the projection to the Cantor set are needed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SplitSquare

@[expose] public noncomputable section

/-- Indices of the transfinite construction. -/
abbrev I := OrdinalCombinatorics.OmegaOne
/-- The Cantor set of labels. -/
abbrev Z := ℕ → Bool
/-- The plane of approach directions. -/
abbrev C := ℝ × ℝ
/-- A label and a direction before identifications. -/
abbrev Coord := Z × C

/-- The label of the first difference determines a direction. -/
def direction (t x : Z) : C := denseSeq C (PiNat.firstDiff t x).unpair.1

theorem direction_comm (t x : Z) : direction t x = direction x t := by
  rw [direction, PiNat.firstDiff_comm]
  rfl

open PiNat

theorem direction_constant {t x : Z} (h : x ≠ t) :
    ∀ᶠ y in 𝓝 x, y ≠ t ∧ direction t y = direction t x := by
  let n := firstDiff t x
  filter_upwards [(isOpen_cylinder (fun _ : ℕ ↦ Bool) x (n + 1)).mem_nhds (self_mem_cylinder _ _)]
    with y hy
  have hn : t n ≠ y n := by
    rw [mem_cylinder_iff.mp hy _ (lt_add_one _)]
    exact apply_firstDiff_ne h.symm
  have hne : y ≠ t := fun h ↦ hn (congrFun h.symm n)
  have he : firstDiff t y = n := by
    refine le_antisymm (not_lt.mp fun hl ↦ hn (apply_eq_of_lt_firstDiff hl)) ?_
    rw [← mem_cylinder_iff_le_firstDiff hne.symm, mem_cylinder_iff]
    intro k hk
    rw [mem_cylinder_iff.mp hy _ (hk.trans (lt_add_one _))]
    exact apply_eq_of_lt_firstDiff hk
  exact ⟨hne, by rw [direction, he]; rfl⟩

theorem direction_open (t : Z) (V : Set C) :
    IsOpen {x | x ≠ t ∧ direction t x ∈ V} := by
  refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  filter_upwards [direction_constant hx.1] with y hy
  exact ⟨hy.1, hy.2.symm ▸ hx.2⟩

theorem direction_dense {t : Z} {U : Set Z} (hu : U ∈ 𝓝 t)
    {V : Set C} (hv : IsOpen V) (hn : V.Nonempty) :
    ∃ x ∈ U, x ≠ t ∧ direction t x ∈ V := by
  obtain ⟨_, ⟨x, n, rfl⟩, hmem, hsub⟩ :=
    (isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).mem_nhds_iff.mp hu
  rw [← mem_cylinder_iff_eq.mp hmem] at hsub
  obtain ⟨_, hj, ⟨j, rfl⟩⟩ := (denseRange_denseSeq C).inter_open_nonempty V hv hn
  let k := Nat.pair j n
  let y := update t k (!t k)
  have hy : y ∈ cylinder t k := update_mem_cylinder _ _ _
  have hne : t k ≠ y k := by simp [y]
  have h : t ≠ y := fun h ↦ hne (congrFun h _)
  have he : firstDiff t y = k := by
    refine le_antisymm (not_lt.mp fun hl ↦ hne (apply_eq_of_lt_firstDiff hl)) ?_
    rw [← mem_cylinder_iff_le_firstDiff h]
    exact (mem_cylinder_comm _ _ _).mp hy
  refine ⟨y, hsub (cylinder_anti t (Nat.right_le_pair j n) hy), h.symm, ?_⟩
  simp only [direction, he, k, Nat.unpair_pair]
  exact hj

/-- The two kinds of exceptional labels. An ordinary label has no mark. -/
inductive Mark
  | full
  | pair (a b : C) (hne : a ≠ b)

/-- The choice of fibre and approach directions at one label. -/
abbrev Mode := Option Mark

/-- The value of a coordinate on its own fibre. -/
def centre : Mode → C → C
  | some .full => id
  | _ => fun _ ↦ 0

/-- The value of a coordinate on a different fibre, given its direction. -/
def lens : Mode → C → C
  | none => fun _ ↦ 0
  | some .full => id
  | some (.pair a b _) => fun u ↦ (min (dist u a) (dist u b), 0)

theorem continuous_lens (s : Mode) : Continuous (lens s) := by
  rcases s with _ | (_ | ⟨a,b,h⟩)
  · exact continuous_const
  · exact continuous_id
  · exact ((continuous_id.dist continuous_const).min
      (continuous_id.dist continuous_const)).prodMk continuous_const

open scoped Classical in
/-- One coordinate of the resolution. -/
def view (s : Mode) (t : Z) (x : Coord) : C :=
  if x.1 = t then centre s x.2 else lens s (direction t x.1)

theorem view_same (s : Mode) (t : Z) (d : C) : view s t (t,d) = centre s d := by
  simp [view]

theorem view_ne (s : Mode) {t z : Z} (h : z ≠ t) (d : C) :
    view s t (z,d) = lens s (direction t z) := ite_eq_right h

/-- Assign a mode to every label. -/
abbrev Plan := Z → Mode

/-- Encode a label and direction in the ambient product. -/
def embed (p : Plan) (x : Coord) : Z × (Z → C) := (x.1, fun t ↦ view (p t) t x)

/-- The resolution is a Tychonoff subspace of a product. -/
abbrev X (p : Plan) := ↥(range (embed p))

/-- Project onto the space of resolved points. -/
def point (p : Plan) : Coord → X p := rangeFactorization (embed p)

theorem point_surjective (p : Plan) : Surjective (point p) := rangeFactorization_surjective

/-- The neighbourhood condition over one label. -/
def Allows (s : Mode) (t : Z) (g : Coord → ℝ) :=
  ∀ d : C, ∀ U ∈ 𝓝 (g (t,d)), ∃ W ∈ 𝓝 t, ∃ V ∈ 𝓝 (centre s d),
    ∀ x : Coord, x.1 ∈ W → view s t x ∈ V → g x ∈ U

/-- The local continuity condition holds over every label. -/
def Valid (p : Plan) (g : Coord → ℝ) := ∀ t, Allows (p t) t g

theorem read_valid (p : Plan) (f : CpSpace (X p)) : Valid p (f.val ∘ point p) := by
  intro t d U hU
  let s := p t
  let e (x : Coord) := (x.1, view s t x)
  let F := comap e (𝓝 (t, centre s d))
  have he : Tendsto e F (𝓝 (t, centre s d)) := tendsto_comap
  have hp : Tendsto (point p) F (𝓝 (point p (t,d))) := by
    refine tendsto_subtype_rng.mpr (he.fst_nhds.prodMk_nhds (tendsto_pi_nhds.mpr ?_))
    intro z
    change Tendsto (view (p z) z) F (𝓝 (view (p z) z (t,d)))
    by_cases hz : t = z
    · subst z
      rw [view_same]
      exact he.snd_nhds
    refine (tendsto_const_nhds (x := view (p z) z (t,d))).congr' ?_
    filter_upwards [he.fst_nhds.eventually (direction_constant hz)] with x hx
    change x.1 ≠ z ∧ direction z x.1 = direction z t at hx
    simp only [view, ite_eq_right hz, ite_eq_right hx.1, hx.2]
  obtain ⟨T, hT, hsub⟩ := mem_comap.mp
    (((f.property.tendsto _).comp hp).eventually (eventually_mem_set.mpr hU))
  obtain ⟨W, hw, V, hv, hprod⟩ := mem_nhds_prod_iff.mp hT
  exact ⟨W, hw, V, hv, fun x hx hy ↦ hsub (show e x ∈ T from hprod ⟨hx,hy⟩)⟩

theorem write_valid {p : Plan} {g : Coord → ℝ} (h : Valid p g) :
    ∃ f : CpSpace (X p), f.val ∘ point p = g := by
  have ht (x : Coord) : Tendsto g (comap (point p) (𝓝 (point p x))) (𝓝 (g x)) := by
    obtain ⟨t,d⟩ := x
    let e (y : X p) := (y.val.1, y.val.2 t)
    have he : Continuous e :=
      continuous_subtypeVal.fst.prodMk ((continuous_apply _).comp continuous_subtypeVal.snd)
    intro U hU
    obtain ⟨W, hw, V, hv, hs⟩ := h t d U hU
    have hh : W ×ˢ V ∈ 𝓝 (e (point p (t,d))) := by
      change W ×ˢ V ∈ 𝓝 (t, view (p t) t (t,d))
      rw [view_same]
      exact prod_mem_nhds hw hv
    exact mem_comap.mpr ⟨e ⁻¹' (W ×ˢ V), he.continuousAt hh, fun y hy ↦ hs y hy.1 hy.2⟩
  have he {x y : Coord} (heq : point p x = point p y) : g x = g y := by
    by_contra hn
    obtain ⟨T, hT, hs⟩ := mem_comap.mp (ht x (isOpen_compl_singleton.mem_nhds hn))
    exact hs (show point p y ∈ T from heq ▸ mem_of_mem_nhds hT) rfl
  choose a ha using point_surjective p
  have ha' : (g ∘ a) ∘ point p = g := funext fun x ↦ he (ha _)
  refine ⟨⟨g ∘ a, continuous_iff_continuousAt.mpr ?_⟩, ha'⟩
  intro y
  obtain ⟨x, rfl⟩ := point_surjective p y
  rw [ContinuousAt, ← tendsto_comap'_iff (i := point p) (by
    rw [(point_surjective p).range_eq]; exact univ_mem), ha', show (g ∘ a) (point p x) = g x
      from congrFun ha' x]
  exact ht x

end

end TopologyByExample.OpenProblems.Resolved.SplitSquare
