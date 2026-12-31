/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWCircleBase
public import TopologyByExample.Theorems.CWSymmetric

/-!
# A two-sphere at each point of a circle

Give the union the final topology for the circle and all the two-spheres.
The closed cells are point-finite. Nevertheless every neighbourhood of the
vertex meets infinitely many open cells, ruling out local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.SphereNecklace

open CWComplexes CWManifolds

/-- The first coordinate labels a two-sphere. The second is a point on it. -/
structure Space where
  /-- The point of attachment. -/
  base : EuclSphere 1
  /-- The point in the attached sphere. -/
  fibre : EuclSphere 2

/-- The shared circle consists of the south poles. -/
def core (x : EuclSphere 1) : Space := ⟨x, euclSphereSouthPole 2⟩

/-- Attach the sphere at the given point of the circle. -/
def bead (x : EuclSphere 1) (y : EuclSphere 2) : Space := ⟨x, y⟩

instance : TopologicalSpace Space where
  IsOpen U := IsOpen (core ⁻¹' U) ∧ ∀ x, IsOpen (bead x ⁻¹' U)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1, fun x ↦ (hu.2 x).inter (hv.2 x)⟩
  isOpen_sUnion U hu := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun _ h ↦ (hu _ h).1
    intro x
    rw [preimage_sUnion]
    exact isOpen_biUnion fun _ h ↦ (hu _ h).2 x

private theorem continuous_core : Continuous core :=
  continuous_def.mpr fun _ hu ↦ hu.1

private theorem continuous_bead (x) : Continuous (bead x) :=
  continuous_def.mpr fun _ hu ↦ hu.2 x

private theorem continuous_base : Continuous Space.base := by
  refine continuous_def.mpr fun _ hu ↦ ⟨hu, fun x ↦ ?_⟩
  exact hu.preimage (continuous_const (y := x))

private theorem continuous_fibre : Continuous Space.fibre := by
  refine continuous_def.mpr fun _ hu ↦ ⟨?_, fun _ ↦ hu⟩
  exact hu.preimage (continuous_const (y := euclSphereSouthPole 2))

instance : T2Space Space :=
  T2Space.of_injective_continuous (by rintro ⟨_, _⟩ ⟨_, _⟩ h; simpa using h)
    (continuous_base.prodMk continuous_fibre)

private def lifted {n : ℕ} (f : EuclSphere n → Space) (g : Space → EuclSphere n)
    (h : LeftInverse g f) : PartialEquiv (Fin n → ℝ) Space where
  toFun := f ∘ euclSphereCellPartialEquiv n
  invFun := (euclSphereCellPartialEquiv n).symm ∘ g
  source := ball 0 1
  target := f '' {euclSphereSouthPole n}ᶜ
  map_source' v hv := ⟨_, (euclSphereCellPartialEquiv n).map_source hv, rfl⟩
  map_target' := by
    rintro _ ⟨y, hy, rfl⟩
    rw [comp_apply, h y]
    exact (euclSphereCellPartialEquiv n).map_target hy
  left_inv' v hv := by
    rw [comp_apply, comp_apply, h _]
    exact (euclSphereCellPartialEquiv n).left_inv hv
  right_inv' := by
    rintro _ ⟨y, hy, rfl⟩
    rw [comp_apply, comp_apply, h y]
    exact congrArg f ((euclSphereCellPartialEquiv n).right_inv hy)

private theorem closed_image {n : ℕ} (hn : 0 < n)
    (f : EuclSphere n → Space) (g : Space → EuclSphere n) (h : LeftInverse g f) :
    lifted f g h '' closedBall 0 1 = range f := by
  refine Subset.antisymm (by rintro _ ⟨v, -, rfl⟩; exact mem_range_self _) ?_
  rintro _ ⟨y, rfl⟩
  by_cases hy : y = euclSphereSouthPole n
  · have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
    have hv : (fun _ : Fin n ↦ (1 : ℝ)) ∈ sphere 0 1 := by simp
    exact ⟨_, sphere_subset_closedBall hv,
      congrArg f ((euclSphereCellMap_eq_southPole_of_mem_sphere hv).trans hy.symm)⟩
  exact ⟨_, ball_subset_closedBall ((euclSphereCellPartialEquiv n).map_target hy),
    congrArg f ((euclSphereCellPartialEquiv n).right_inv hy)⟩

private theorem continuous_lifted_inv {n : ℕ} {f : EuclSphere n → Space}
    {g : Space → EuclSphere n} (h : LeftInverse g f) (hg : Continuous g)
    (hi : ContinuousOn (euclSphereCellPartialEquiv n).symm {euclSphereSouthPole n}ᶜ) :
    ContinuousOn (lifted f g h).symm (lifted f g h).target := by
  refine hi.comp hg.continuousOn ?_
  rintro _ ⟨y, hy, rfl⟩
  rwa [h y]

private inductive Cell : ℕ → Type
  | vertex : Cell 0
  | loop : Cell 1
  | cap (x : EuclSphere 1) : Cell 2

private def root : Space := core (euclSphereSouthPole 1)

private def chart : (n : ℕ) → Cell n → PartialEquiv (Fin n → ℝ) Space
  | 0, .vertex =>
    { toFun := fun _ ↦ root
      invFun := fun _ ↦ 0
      source := ball 0 1
      target := {root}
      map_source' := fun _ _ ↦ rfl
      map_target' := fun _ _ ↦ mem_ball_self zero_lt_one
      left_inv' := fun _ _ ↦ Subsingleton.elim _ _
      right_inv' := fun _ h ↦ h.symm }
  | 1, .loop => lifted core Space.base (fun _ ↦ rfl)
  | 2, .cap x => lifted (bead x) Space.fibre (fun _ ↦ rfl)

private theorem loop_image : chart 1 .loop '' closedBall 0 1 = range core :=
  closed_image zero_lt_one core Space.base fun _ ↦ rfl

private theorem cap_image (x) : chart 2 (.cap x) '' closedBall 0 1 = range (bead x) :=
  closed_image (by decide) (bead x) Space.fibre fun _ ↦ rfl

open Classical in
private def owner (z : Space) : Σ n, Cell n :=
  if z.fibre = euclSphereSouthPole 2 then
    if z.base = euclSphereSouthPole 1 then ⟨0, .vertex⟩ else ⟨1, .loop⟩
  else ⟨2, .cap z.base⟩

private theorem owner_eq {n} (i : Cell n) {z : Space} (hz : z ∈ chart n i '' ball 0 1) :
    owner z = ⟨n, i⟩ := by
  obtain ⟨v, hv, rfl⟩ := hz
  cases i with
  | vertex => change owner root = _; simp [owner, root, core]
  | loop =>
    have hn : euclSphereCellPartialEquiv 1 v ≠ euclSphereSouthPole 1 :=
      (euclSphereCellPartialEquiv 1).map_source hv
    change owner (core (euclSphereCellPartialEquiv 1 v)) = _
    simp [owner, core, hn]
  | cap x =>
    have hn : euclSphereCellPartialEquiv 2 v ≠ euclSphereSouthPole 2 :=
      (euclSphereCellPartialEquiv 2).map_source hv
    change owner (bead x (euclSphereCellPartialEquiv 2 v)) = _
    simp [owner, bead, hn]

private def lower : (n : ℕ) → Finset (Cell n)
  | 0 => {.vertex}
  | 1 => {.loop}
  | _ => ∅

private theorem closed_preimage {Y : Type} [TopologicalSpace Y] (f : Y → Space)
    (hf : Continuous f) {A : Set Space} (h : IsClosed (A ∩ range f)) : IsOpen (f ⁻¹' Aᶜ) := by
  have he : f ⁻¹' (A ∩ range f) = f ⁻¹' A :=
    Set.ext fun y ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h, mem_range_self y⟩⟩
  have hc := h.preimage hf
  rw [he] at hc
  exact hc.isOpen_compl

@[instance_reducible]
private def cells : CWComplex (univ : Set Space) where
  cell := Cell
  map := chart
  source_eq := by intro n i; cases i <;> rfl
  continuousOn := by
    intro n i
    cases i with
    | vertex => exact continuousOn_const
    | loop => exact continuous_core.comp_continuousOn (continuousOn_euclSphereCellMap 1)
    | cap x => exact (continuous_bead x).comp_continuousOn (continuousOn_euclSphereCellMap 2)
  continuousOn_symm := by
    intro n i
    cases i with
    | vertex => exact continuousOn_const
    | loop =>
      exact continuous_lifted_inv (f := core) (fun _ ↦ rfl) continuous_base
        ((euclSphereCWComplex 1 (by decide)).continuousOn_symm 1 ⟨Or.inr rfl⟩)
    | cap x =>
      exact continuous_lifted_inv (f := bead x) (fun _ ↦ rfl) continuous_fibre
        ((euclSphereCWComplex 2 (by decide)).continuousOn_symm 2 ⟨Or.inr rfl⟩)
  pairwiseDisjoint' := by
    rintro ⟨_, i⟩ _ ⟨_, j⟩ _ h
    exact disjoint_left.mpr fun _ hx hy ↦ h ((owner_eq i hx).symm.trans (owner_eq j hy))
  mapsTo' := by
    intro n i
    refine ⟨lower, fun v hv ↦ ?_⟩
    cases i with
    | vertex =>
      rw [Subsingleton.elim v 0] at hv
      simp only [mem_sphere, dist_zero_right, norm_zero, zero_ne_one] at hv
    | loop =>
      refine mem_iUnion₂.mpr ⟨0, by decide, mem_iUnion₂.mpr
        ⟨.vertex, Finset.mem_singleton_self _, 0, mem_closedBall_self zero_le_one, ?_⟩⟩
      exact congrArg core (euclSphereCellMap_eq_southPole_of_mem_sphere hv).symm
    | cap x =>
      refine mem_iUnion₂.mpr ⟨1, by decide, mem_iUnion₂.mpr
        ⟨.loop, Finset.mem_singleton_self _, ?_⟩⟩
      rw [loop_image]
      exact ⟨x, congrArg (bead x) (euclSphereCellMap_eq_southPole_of_mem_sphere hv).symm⟩
  closed' := by
    intro A _ h
    apply isOpen_compl_iff.mp
    refine ⟨closed_preimage core continuous_core ?_, fun x ↦
      closed_preimage (bead x) (continuous_bead x) ?_⟩
    · rw [← loop_image]
      exact h 1 .loop
    · rw [← cap_image]
      exact h 2 (.cap x)
  union' := by
    refine eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ⟨2, .cap z.base, ?_⟩
    rw [cap_image]
    exact ⟨z.fibre, rfl⟩

/-- The circle gives a vertex and a loop. Each sphere adds one two-cell. -/
theorem cwComplex : CWComplexSpace Space := ⟨inferInstance, ⟨cells⟩⟩

private theorem root_not_loop : root ∉ chart 1 .loop '' ball 0 1 := by
  intro hr
  have he := (owner_eq .vertex (z := root) ⟨0, mem_ball_self zero_lt_one, rfl⟩).symm.trans
    (owner_eq .loop hr)
  exact zero_ne_one (congrArg Sigma.fst he)

/-- The vertex is distinct from every point of the open loop. -/
theorem nontrivial : Nontrivial Space :=
  ⟨root, chart 1 .loop 0, fun h ↦ root_not_loop ⟨_, mem_ball_self zero_lt_one, h.symm⟩⟩

private theorem finite_incidence (z : Space) :
    {c : Σ n, Cell n | z ∈ chart c.1 c.2 '' closedBall 0 1}.Finite := by
  have hf : ({⟨0, .vertex⟩, ⟨1, .loop⟩, ⟨2, .cap z.base⟩} : Set (Σ n, Cell n)).Finite :=
    ((finite_singleton _).insert _).insert _
  apply hf.subset
  rintro ⟨n, i⟩ h
  cases i with
  | vertex => exact Or.inl rfl
  | loop => exact Or.inr (Or.inl rfl)
  | cap x =>
    change z ∈ chart 2 (.cap x) '' closedBall 0 1 at h
    rw [cap_image] at h
    obtain ⟨y, rfl⟩ := h
    exact Or.inr (Or.inr rfl)

/-- Each point belongs to at most three closed cells. -/
theorem symmetrizable : Develop.Symmetrizable Space := by
  let : CWComplex (univ : Set Space) := cells
  exact cw_symmetrizable_of_pointFinite_closedCells finite_incidence

/-- The quotient of the characteristic balls gives decreasing weak bases. -/
theorem weaklyFirstCountable : RadialMore.Weak Space := by
  have : CWComplexSpace Space := cwComplex
  exact cw_symmetrizable_iff_weak.mp symmetrizable

private theorem closure_chart {n : ℕ} (i : Cell n) :
    closure (chart n i '' ball 0 1) = chart n i '' closedBall 0 1 := by
  let : CWComplex (univ : Set Space) := cells
  exact RelCWComplex.closure_openCell_eq_closedCell (C := (univ : Set Space)) (D := ∅)
    (n := n) (j := i)

private def attachment : (Σ n, Cell n) → Space
  | ⟨0, .vertex⟩ => root
  | ⟨1, .loop⟩ => root
  | ⟨2, .cap x⟩ => core x

private theorem finite_loop_part {K : Set Space} (hk : IsCompact K) :
    (interior K ∩ chart 1 .loop '' ball 0 1).Finite := by
  let : CWComplex (univ : Set Space) := cells
  have hf : {c : Σ n, Cell n | (K ∩ chart c.1 c.2 '' ball 0 1).Nonempty}.Finite :=
    cw_isCompact_finite_openCells hk
  apply (hf.image attachment).subset
  rintro z ⟨hz, hz'⟩
  have hm : z ∈ range core := loop_image ▸
    (show z ∈ chart 1 .loop '' closedBall 0 1 from image_mono ball_subset_closedBall hz')
  obtain ⟨x, rfl⟩ := hm
  have hc : core x ∈ closure (chart 2 (.cap x) '' ball 0 1) := by
    rw [closure_chart, cap_image]
    exact ⟨euclSphereSouthPole 2, rfl⟩
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hc _ isOpen_interior hz
  exact ⟨⟨2, .cap x⟩, ⟨y, interior_subset hy, hy'⟩, rfl⟩

/-- Every neighbourhood of the vertex reaches infinitely many open two-cells. -/
theorem not_locallyCompact : ¬ LocallyCompactSpace Space := by
  intro h
  obtain ⟨K, hk, hm⟩ := exists_compact_mem_nhds root
  have hc : root ∈ closure (chart 1 .loop '' ball 0 1) := by
    rw [closure_chart, loop_image]
    exact ⟨euclSphereSouthPole 1, rfl⟩
  have hr : root ∈ closure (interior K ∩ chart 1 .loop '' ball 0 1) := by
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    obtain ⟨y, ⟨hy, hy'⟩, hy''⟩ := mem_closure_iff.mp hc _ (hv.inter isOpen_interior)
      ⟨hx, mem_interior_iff_mem_nhds.mpr hm⟩
    exact ⟨y, hy, hy', hy''⟩
  rw [(finite_loop_part hk).isClosed.closure_eq] at hr
  exact root_not_loop hr.2

end TopologyByExample.SphereNecklace

end
