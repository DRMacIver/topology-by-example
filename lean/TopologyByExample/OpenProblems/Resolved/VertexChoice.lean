/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.StarCube
import TopologyByExample.OpenProblems.Resolved.StarLakes
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue

/-!
# An open choice near a ramification point

Let `v` be a point of a continuum `X` with a neighbourhood which is a star with finitely many legs.
We consider the subcontinua whose first point, as seen from the leg of the root, lies in this star.
Their position is described by the coordinates `x`, which measure how far a subcontinuum extends
in each branch at `v`, and `a`, which measure the distance of its first point from `v` if it does
not contain `v`. We choose a point in each of these subcontinua, continuously and such that the
choice is open.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.VertexChoice

open OpenProblems StarCube

variable {L : Type*} [Fintype L] [DecidableEq L] {X : Type*} [TopologicalSpace X]

/-- Coordinates for the subcontinua near a ramification point. -/
structure Vertex (r : L) (leg : L → ℝ → X) (ℳ : Set (SubcontinuumHyperspace X))
    (x a : SubcontinuumHyperspace X → L → ℝ) : Prop where
  /-- The legs are paths. -/
  continuous_leg : ∀ i, Continuous (leg i)
  /-- The legs begin at the same point. -/
  leg_zero : ∀ i j, leg i 0 = leg j 0
  /-- The legs are arcs which meet only in this point. -/
  inj : ∀ i j, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, leg i s = leg j t → s = t ∧ (i = j ∨ s = 0)
  /-- The legs form a neighbourhood. -/
  isOpen_star : IsOpen (⋃ i, leg i '' Ico 0 1)
  /-- The extent in the branches is continuous. -/
  continuousOn_x : ContinuousOn x ℳ
  /-- The distance of the first point is continuous. -/
  continuousOn_a : ContinuousOn a ℳ
  /-- The extents are in the unit interval. -/
  x_mem : ∀ K ∈ ℳ, x K ∈ cube L
  /-- The distances are in the unit interval. -/
  a_mem : ∀ K ∈ ℳ, a K ∈ cube L
  /-- A subcontinuum contains the ramification point or lies in one branch. -/
  kinds : ∀ K ∈ ℳ, a K = 0 ∨ ∃ j, 0 < a K j ∧ ∀ i, i ≠ j → x K i = 0 ∧ a K i = 0
  /-- The extents of a subcontinuum which contains the ramification point. -/
  mem_zero : ∀ K ∈ ℳ, a K = 0 → ∀ i, ∀ h ∈ Icc 0 (x K i), leg i h ∈ K.val.val
  /-- The extent on the leg of the root. -/
  mem_root : ∀ K ∈ ℳ, 0 < a K r → a K r ≤ x K r ∧ ∀ h ∈ Icc (a K r) (x K r), leg r h ∈ K.val.val
  /-- The extent in another branch. -/
  mem_branch : ∀ K ∈ ℳ, ∀ j, j ≠ r → 0 < a K j → leg j (a K j) ∈ K.val.val ∧
    (1 / 4 < x K j → ∀ h ∈ Icc (a K j) 1, leg j h ∈ K.val.val)
  /-- The extents can be prescribed near a subcontinuum which contains the ramification point. -/
  move_zero : ∀ K ∈ ℳ, a K = 0 → ∀ 𝒩 ∈ 𝓝 K, ∃ D ∈ 𝓝 (x K), ∀ y ∈ D, y ∈ cube L →
    ∃ K' ∈ 𝒩, K' ∈ ℳ ∧ a K' = 0 ∧ x K' = y
  /-- A subcontinuum of the leg of the root can be moved. -/
  move_root : ∀ K ∈ ℳ, 0 < a K r → K.val.val.Nontrivial → a K r < x K r ∧ (x K r < 1 →
    ∀ 𝒩 ∈ 𝓝 K, ∀ᶠ s in 𝓝 (0 : ℝ), ∃ K' ∈ 𝒩, K' ∈ ℳ ∧ x K' = Pi.single r (x K r + s) ∧
      a K' = Pi.single r (a K r + s))
  /-- The first point can be moved in a branch. -/
  move_branch : ∀ K ∈ ℳ, ∀ j, j ≠ r → K.val.val.Nontrivial →
    (∀ i, i ≠ j → x K i = 0 ∧ a K i = 0) → a K j < 1 → ∀ 𝒩 ∈ 𝓝 K, ∀ᶠ s in 𝓝 (a K j), 0 ≤ s →
      ∃ K' ∈ 𝒩, K' ∈ ℳ ∧ x K' = x K ∧ a K' = Pi.single j s

/-- The star with a leg for each element of `L`. -/
private def star (L : Type*) : Set (L → ℝ) :=
  {z | z ∈ cube L ∧ ∀ i j, i ≠ j → z i * z j = 0}

omit [Fintype L] [DecidableEq L] in
private theorem isCompact_star : IsCompact (star L) := by
  have h1 : IsClosed {z : L → ℝ | ∀ i j, i ≠ j → z i * z j = 0} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
      isClosed_eq (by fun_prop) continuous_const
  exact isCompact_cube.inter_right h1

omit [Fintype L] in
private theorem star_eq {z : L → ℝ} (hz : z ∈ star L) {i : L} (hi : z i ≠ 0) :
    z = Pi.single i (z i) := by
  ext j
  rcases eq_or_ne j i with rfl | h
  · rw [Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne h]
    exact (mul_eq_zero.mp (hz.2 i j h.symm)).resolve_left hi

omit [Fintype L] in
private theorem single_mem_star (i : L) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    (Pi.single i s : L → ℝ) ∈ star L := by
  refine ⟨fun j ↦ ?_, fun j k hjk ↦ ?_⟩
  · rcases eq_or_ne j i with rfl | h
    · rwa [Pi.single_eq_same]
    · rw [Pi.single_eq_of_ne h]
      norm_num
  · rcases eq_or_ne j i with rfl | h
    · rw [Pi.single_eq_of_ne hjk.symm, mul_zero]
    · rw [Pi.single_eq_of_ne h, zero_mul]

omit [Fintype L] in
private theorem star_cases (r : L) {z : L → ℝ} (hz : z ∈ star L) :
    ∃ i, z = Pi.single i (z i) := by
  by_cases h : ∃ i, z i ≠ 0
  · obtain ⟨i, hi⟩ := h
    exact ⟨i, star_eq hz hi⟩
  · push Not at h
    exact ⟨r, by rw [h r, Pi.single_zero]; exact funext h⟩

section Points

variable {leg : L → ℝ → X}

/-- The point of the star in the space. -/
private noncomputable def pt (r : L) (leg : L → ℝ → X) (z : L → ℝ) : X :=
  haveI := Classical.propDecidable
  if h : ∃ i, z i ≠ 0 then leg h.choose (z h.choose) else leg r 0

omit [Fintype L] [TopologicalSpace X] in
private theorem pt_single {r : L} (h0 : ∀ i j, leg i 0 = leg j 0) (i : L) (s : ℝ) :
    pt r leg (Pi.single i s) = leg i s := by
  unfold pt
  split_ifs with h
  · have h1 := h.choose_spec
    generalize h.choose = j at h1
    obtain rfl : j = i := by
      by_contra h2
      exact h1 (Pi.single_eq_of_ne h2 _)
    rw [Pi.single_eq_same]
  · push Not at h
    have h1 := h i
    rw [Pi.single_eq_same] at h1
    rw [h1, h0 r i]

omit [Fintype L] [DecidableEq L] in
private theorem continuousOn_pt [Finite L] {r : L} (h0 : ∀ i j, leg i 0 = leg j 0)
    (hc : ∀ i, Continuous (leg i)) : ContinuousOn (pt r leg) (star L) := by
  classical
  have h1 : ContinuousOn (pt r leg) (⋃ i, {z : L → ℝ | z = Pi.single i (z i)}) := by
    refine (locallyFinite_of_finite _).continuousOn_iUnion (fun i ↦ ?_) fun i ↦ ?_
    · exact isClosed_eq continuous_id ((continuous_single i).comp (continuous_apply i))
    · refine ((hc i).comp (continuous_apply i)).continuousOn.congr fun z hz ↦ ?_
      have hz : z = Pi.single i (z i) := hz
      rw [hz, pt_single h0, Function.comp_apply, Pi.single_eq_same]
  exact h1.mono fun z hz ↦ mem_iUnion.mpr (star_cases r hz)

omit [Fintype L] [DecidableEq L] in
/-- The image of a neighbourhood in the star is a neighbourhood in the space. -/
private theorem image_mem_nhds [Finite L] [T2Space X] {r : L} (h0 : ∀ i j, leg i 0 = leg j 0)
    (hc : ∀ i, Continuous (leg i))
    (hinj : ∀ i j, ∀ s ∈ Icc (0 : ℝ) 1, ∀ t ∈ Icc (0 : ℝ) 1, leg i s = leg j t →
      s = t ∧ (i = j ∨ s = 0)) (ho : IsOpen (⋃ i, leg i '' Ico 0 1)) {z : L → ℝ}
    (hz : z ∈ star L) (hz1 : ∀ i, z i < 1) {D : Set (L → ℝ)} (hD : D ∈ 𝓝 z) :
    pt r leg '' (D ∩ star L) ∈ 𝓝 (pt r leg z) := by
  classical
  have hA : IsClosed (pt r leg '' (star L \ interior D)) :=
    ((isCompact_star.diff isOpen_interior).image_of_continuousOn
      ((continuousOn_pt h0 hc).mono sdiff_subset)).isClosed
  obtain ⟨i, hi⟩ := star_cases r hz
  have hzA : pt r leg z ∉ pt r leg '' (star L \ interior D) := by
    rintro ⟨z', ⟨hz', hz'D⟩, h⟩
    obtain ⟨j, hj⟩ := star_cases r hz'
    rw [hi, hj, pt_single h0, pt_single h0] at h
    obtain ⟨h1, h2⟩ := hinj j i _ (hz'.1 j) _ (hz.1 i) h
    refine hz'D ?_
    have h3 : z' = z := by
      rw [hi, hj, ← h1]
      rcases h2 with rfl | h2
      · rfl
      · rw [h2, Pi.single_zero, Pi.single_zero]
    rw [h3]
    exact mem_interior_iff_mem_nhds.mpr hD
  have hzO : pt r leg z ∈ ⋃ i, leg i '' Ico 0 1 := by
    rw [hi, pt_single h0]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ ⟨(hz.1 i).1, hz1 i⟩⟩
  filter_upwards [hA.isOpen_compl.mem_nhds hzA, ho.mem_nhds hzO] with y hyA hyO
  obtain ⟨j, s, hs, rfl⟩ := mem_iUnion.mp hyO
  have hsm := single_mem_star j (Ico_subset_Icc_self hs)
  refine ⟨Pi.single j s, ⟨?_, hsm⟩, pt_single h0 j s⟩
  by_contra h1
  exact hyA ⟨_, ⟨hsm, fun h2 ↦ h1 (interior_subset h2)⟩, pt_single h0 j s⟩

end Points

/-- The heights of the choice. -/
private noncomputable def height (r : L) (f : (L → ℝ) → L → ℝ) (x a : L → ℝ) (i : L) : ℝ :=
  if i = r then max (f x r) (a r) else a i + (1 - a i) * f x i

/-- The functions of `exists_lakes`. -/
private structure Lakes (r : L) (f : (L → ℝ) → L → ℝ) : Prop where
  cont : Continuous f
  le : ∀ x ∈ cube L, ∀ i, 0 ≤ f x i ∧ f x i ≤ x i
  disj : ∀ x ∈ cube L, ∀ i j, i ≠ j → 0 < f x i → f x j = 0
  small : ∀ x ∈ cube L, ∀ i, i ≠ r → f x i ≤ 1 / 8
  eq_base : ∀ x ∈ cube L, x ∉ inner L → f x = base r x
  up : ∀ x ∈ cube L, ∀ j, (if j = r then x r < 1 else x ≠ peak j) → (∀ i, i ≠ j → f x i = 0) →
    ∀ D ∈ 𝓝 x, ∃ y ∈ D, y ∈ cube L ∧ f x j < f y j
  down : ∀ x ∈ cube L, ∀ j, 0 < f x j → ∀ D ∈ 𝓝 x, ∃ y ∈ D, y ∈ cube L ∧ f y j < f x j

section Heights

variable {r : L} {leg : L → ℝ → X} {ℳ : Set (SubcontinuumHyperspace X)}
  {x a : SubcontinuumHyperspace X → L → ℝ} {f : (L → ℝ) → L → ℝ} {K : SubcontinuumHyperspace X}

omit [Fintype L] in
private theorem height_root (y b : L → ℝ) : height r f y b r = max (f y r) (b r) :=
  ite_eq_left rfl

omit [Fintype L] in
private theorem height_branch (y b : L → ℝ) {i : L} (hi : i ≠ r) :
    height r f y b i = b i + (1 - b i) * f y i := ite_eq_right hi

private theorem Lakes.eq_base_of_eq_zero (hf : Lakes r f) {y : L → ℝ} {i : L} (hy : y ∈ cube L)
    (hyi : y i = 0) : f y = base r y :=
  hf.eq_base y hy fun h1 ↦ by
    have := (h1 i).1
    rw [hyi] at this
    exact lt_irrefl _ this

private theorem Lakes.eq_zero (hf : Lakes r f) {y : L → ℝ} {i : L} (hy : y ∈ cube L)
    (hyi : y i = 0) : f y i = 0 :=
  le_antisymm ((hf.le y hy i).2.trans_eq hyi) (hf.le y hy i).1

private theorem height_zero (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) (ha : a K = 0) :
    height r f (x K) (a K) = f (x K) := by
  ext i
  rcases eq_or_ne i r with rfl | hi
  · rw [height_root, ha]
    exact max_eq_left (hf.le _ (h.x_mem K hK) i).1
  · rw [height_branch _ _ hi, ha]
    simp

private theorem height_single (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) {j : L}
    (hj : ∀ i, i ≠ j → x K i = 0 ∧ a K i = 0) :
    height r f (x K) (a K) = Pi.single j (height r f (x K) (a K) j) := by
  ext i
  rcases eq_or_ne i j with rfl | hi
  · rw [Pi.single_eq_same]
  · rw [Pi.single_eq_of_ne hi]
    obtain ⟨h1, h2⟩ := hj i hi
    rcases eq_or_ne i r with rfl | hir
    · rw [height_root, hf.eq_zero (h.x_mem K hK) h1, h2, max_self]
    · rw [height_branch _ _ hir, hf.eq_zero (h.x_mem K hK) h1, h2]
      simp

private theorem height_mem (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) (i : L) :
    height r f (x K) (a K) i ∈ Icc (0 : ℝ) 1 := by
  have h1 := hf.le _ (h.x_mem K hK) i
  have h2 := (h.x_mem K hK i).2
  have h3 := h.a_mem K hK i
  rcases eq_or_ne i r with rfl | hi
  · rw [height_root]
    exact ⟨le_max_of_le_right h3.1, max_le (h1.2.trans h2) h3.2⟩
  · rw [height_branch _ _ hi]
    constructor <;> nlinarith [h1.1, h1.2, h3.1, h3.2]

private theorem height_mem_star (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) :
    height r f (x K) (a K) ∈ star L := by
  rcases h.kinds K hK with h1 | ⟨k, -, h1⟩
  · refine ⟨height_mem hf h hK, fun i j hij ↦ ?_⟩
    rw [height_zero hf h hK h1]
    rcases (hf.le _ (h.x_mem K hK) i).1.eq_or_lt with h2 | h2
    · exact mul_eq_zero_of_left h2.symm _
    · exact mul_eq_zero_of_right _ (hf.disj _ (h.x_mem K hK) i j hij h2)
  · rw [height_single hf h hK h1]
    exact single_mem_star k (height_mem hf h hK k)

private theorem continuousOn_height (hf : Lakes r f) (h : Vertex r leg ℳ x a) :
    ContinuousOn (fun K ↦ height r f (x K) (a K)) ℳ := by
  refine continuousOn_pi.mpr fun i ↦ ?_
  have h1 (i : L) : ContinuousOn (fun K ↦ f (x K) i) ℳ :=
    ((continuous_apply i).comp hf.cont).comp_continuousOn h.continuousOn_x
  have h2 (i : L) : ContinuousOn (fun K ↦ a K i) ℳ :=
    (continuous_apply i).comp_continuousOn h.continuousOn_a
  rcases eq_or_ne i r with rfl | hi
  · simp only [height_root]
    exact (h1 i).sup (h2 i)
  · simp only [height_branch _ _ hi]
    exact (h2 i).add ((continuousOn_const.sub (h2 i)).mul (h1 i))

/-- There is a subcontinuum in the family with the given height. -/
private def Attained (r : L) (f : (L → ℝ) → L → ℝ) (ℳ : Set (SubcontinuumHyperspace X))
    (x a : SubcontinuumHyperspace X → L → ℝ) (𝒩 : Set (SubcontinuumHyperspace X)) (i : L) (s : ℝ) :
    Prop :=
  ∃ K' ∈ 𝒩, K' ∈ ℳ ∧ height r f (x K') (a K') = Pi.single i s

/-- The moves of a subcontinuum which contains the ramification point. -/
private theorem attained_zero (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) (ha : a K = 0)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) (i : L) :
    ∃ D ∈ 𝓝 (x K), ∀ y ∈ D, y ∈ cube L → ∀ s ∈ uIcc (f (x K) i) (f y i),
      s ≠ 0 → Attained r f ℳ x a 𝒩 i s := by
  have hfc := hf.cont
  obtain ⟨D₁, hD₁, hD₁E⟩ := h.move_zero K hK ha 𝒩 h𝒩
  obtain ⟨ρ, hρ, hball⟩ := Metric.mem_nhds_iff.mp hD₁
  refine ⟨Metric.ball (x K) ρ, Metric.ball_mem_nhds _ hρ, fun y hy hyc s hs hs0 ↦ ?_⟩
  have hconv : Convex ℝ (cube L) := by
    have h1 : cube L = univ.pi fun _ ↦ Icc (0 : ℝ) 1 := by
      ext; simp only [cube, mem_univ_pi]; rfl
    rw [h1]
    exact convex_pi fun _ _ ↦ convex_Icc _ _
  have hpre := ((convex_ball (x K) ρ).inter hconv).isPreconnected
  obtain ⟨z, hz, rfl⟩ := (hpre.image (fun y ↦ f y i) (by fun_prop)).ordConnected.uIcc_subset
    ⟨x K, ⟨Metric.mem_ball_self hρ, h.x_mem K hK⟩, rfl⟩ ⟨y, ⟨hy, hyc⟩, rfl⟩ hs
  obtain ⟨K', hK'𝒩, hK', ha', hx'⟩ := hD₁E z (hball hz.1) hz.2
  refine ⟨K', hK'𝒩, hK', ?_⟩
  have h2 : height r f (x K') (a K') i = f z i := by rw [height_zero hf h hK' ha', hx']
  rw [star_eq (height_mem_star hf h hK') (h2.trans_ne hs0), h2]

/-- The moves along a branch. -/
private theorem attained_branch (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ)
    (hn : K.val.val.Nontrivial) {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) {j : L}
    (hj : j ≠ r) (haj : a K j < 1) (h1 : ∀ i, i ≠ j → x K i = 0 ∧ a K i = 0) :
    ∀ᶠ s in 𝓝 (height r f (x K) (a K) j), height r f (x K) (a K) j ≤ s ∨ 0 < a K j →
      Attained r f ℳ x a 𝒩 j s := by
  have hb := hf.small _ (h.x_mem K hK) j hj
  let g (s : ℝ) : ℝ := (s - f (x K) j) / (1 - f (x K) j)
  have hpos : 0 < 1 - f (x K) j := by linarith
  have hg : g (height r f (x K) (a K) j) = a K j := by
    simp only [g]
    rw [height_branch _ _ hj, div_eq_iff hpos.ne']
    ring
  have hgc : Tendsto g (𝓝 (height r f (x K) (a K) j)) (𝓝 (a K j)) := by
    have h2 : Continuous g := by fun_prop
    exact hg ▸ h2.tendsto _
  have h2 := hgc.eventually (h.move_branch K hK j hj hn h1 haj 𝒩 h𝒩)
  have h3 : ∀ᶠ s in 𝓝 (height r f (x K) (a K) j), 0 < a K j → 0 < g s := by
    by_cases h4 : 0 < a K j
    · filter_upwards [hgc.eventually (lt_mem_nhds h4)] with s hs _ using hs
    · exact .of_forall fun s hs ↦ (h4 hs).elim
  filter_upwards [h2, h3] with s hs hs' hor
  have hs0 : 0 ≤ g s := by
    rcases hor with h4 | h4
    · refine (h.a_mem K hK j).1.trans (hg ▸ ?_)
      exact div_le_div_of_nonneg_right (by linarith) hpos.le
    · exact (hs' h4).le
  obtain ⟨K', hK'𝒩, hK', hx', ha'⟩ := hs hs0
  refine ⟨K', hK'𝒩, hK', ?_⟩
  have h5 : height r f (x K') (a K') j = s := by
    rw [height_branch _ _ hj, hx', ha', Pi.single_eq_same]
    simp only [g]
    field
  rw [height_single hf h hK' fun i hi ↦ ⟨by rw [hx', (h1 i hi).1],
    by rw [ha', Pi.single_eq_of_ne hi]⟩, h5]

/-- The moves on the leg of the root. -/
private theorem attained_root [Nontrivial L] (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ)
    (hn : K.val.val.Nontrivial) {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K)
    (h1 : 0 < a K r) (hxr : x K r < 1) :
    ∀ᶠ s in 𝓝 (height r f (x K) (a K) r), Attained r f ℳ x a 𝒩 r s := by
  have h2 : ∀ i, i ≠ r → x K i = 0 ∧ a K i = 0 := by
    rcases h.kinds K hK with h3 | ⟨j, hj, h3⟩
    · rw [h3] at h1
      exact (lt_irrefl _ h1).elim
    · rcases eq_or_ne j r with rfl | hjr
      · exact h3
      · exact absurd (h3 r hjr.symm).2 h1.ne'
  obtain ⟨k, hk⟩ := exists_ne r
  let g (s : ℝ) : ℝ := max (max (2 * (x K r + s) - 1) 0) (a K r + s)
  have hg0 : g 0 = height r f (x K) (a K) r := by
    simp only [g]
    rw [add_zero, add_zero, height_root, hf.eq_base_of_eq_zero (h.x_mem K hK) (h2 k hk).1,
      base_self]
  obtain ⟨δ, hδ, hδE⟩ := Metric.eventually_nhds_iff_ball.mp
    ((h.move_root K hK h1 hn).2 hxr 𝒩 h𝒩)
  have hgE {s : ℝ} (hs : |s| < δ) : Attained r f ℳ x a 𝒩 r (g s) := by
    obtain ⟨K', hK'𝒩, hK', hx', ha'⟩ := hδE s (by rwa [mem_ball_zero_iff])
    refine ⟨K', hK'𝒩, hK', ?_⟩
    rw [height_single hf h hK' (j := r) fun i hi ↦ ⟨by rw [hx', Pi.single_eq_of_ne hi],
      by rw [ha', Pi.single_eq_of_ne hi]⟩, height_root, hf.eq_base_of_eq_zero (h.x_mem K' hK')
      (i := k) (by rw [hx', Pi.single_eq_of_ne hk]), base_self, hx', ha', Pi.single_eq_same,
      Pi.single_eq_same]
  have hgc : Continuous g := by fun_prop
  have hup : g 0 < g (δ / 2) := by
    refine max_lt (max_lt ?_ ?_) ?_
    · exact (by linarith : _ < 2 * (x K r + δ / 2) - 1).trans_le
        ((le_max_left _ _).trans (le_max_left _ _))
    · exact (by linarith : _ < a K r + δ / 2).trans_le (le_max_right _ _)
    · exact (by linarith : _ < a K r + δ / 2).trans_le (le_max_right _ _)
  have hdown : g (-(δ / 2)) < g 0 := by
    refine max_lt (max_lt ?_ ?_) ?_
    · exact (by linarith : _ < 2 * (x K r + 0) - 1).trans_le
        ((le_max_left _ _).trans (le_max_left _ _))
    · exact (by linarith : _ < a K r + 0).trans_le (le_max_right _ _)
    · exact (by linarith : _ < a K r + 0).trans_le (le_max_right _ _)
  rw [← hg0]
  filter_upwards [Icc_mem_nhds hdown hup] with w hw
  obtain ⟨s, hs, rfl⟩ := intermediate_value_Icc (by linarith) hgc.continuousOn hw
  exact hgE (abs_lt.mpr ⟨by linarith [hs.1], by linarith [hs.2]⟩)

/-- The heights near the height of a subcontinuum are attained near the subcontinuum. -/
private theorem exists_nhds [Nontrivial L] (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ)
    (hxr : x K r < 1) (haj : ∀ j, j ≠ r → a K j < 1) (hn : K.val.val.Nontrivial)
    {𝒩 : Set (SubcontinuumHyperspace X)} (h𝒩 : 𝒩 ∈ 𝓝 K) :
    ∃ D ∈ 𝓝 (height r f (x K) (a K)), ∀ z ∈ D, z ∈ star L →
      ∃ K' ∈ 𝒩, K' ∈ ℳ ∧ height r f (x K') (a K') = z := by
  have hx := h.x_mem K hK
  have hstar := height_mem_star hf h hK
  have hzero := height_zero hf h hK
  have hB {j : L} (hj : j ≠ r) := attained_branch hf h hK hn h𝒩 hj (haj j hj)
  have hup {i : L} (hi : ∀ j, j ≠ i → height r f (x K) (a K) j = 0) :
      ∀ᶠ s in 𝓝[≥] (height r f (x K) (a K) i), Attained r f ℳ x a 𝒩 i s := by
    rcases h.kinds K hK with ha | ⟨j, hj, h1⟩
    · have hself : Attained r f ℳ x a 𝒩 i (height r f (x K) (a K) i) := by
        refine ⟨K, mem_of_mem_nhds h𝒩, hK, ?_⟩
        ext j
        rcases eq_or_ne j i with rfl | hji
        · rw [Pi.single_eq_same]
        · rw [hi j hji, Pi.single_eq_of_ne hji]
      by_cases hfree : if i = r then x K r < 1 else x K ≠ peak i
      · obtain ⟨D, hD, hDE⟩ := attained_zero hf h hK ha h𝒩 i
        obtain ⟨y, hy, hyc, hlt⟩ := hf.up _ hx i hfree (fun j hj ↦ by rw [← hzero ha, hi j hj])
          D hD
        rw [← hzero ha] at hlt
        filter_upwards [Icc_mem_nhdsGE hlt] with s hs
        rcases hs.1.eq_or_lt with h2 | h2
        · exact h2 ▸ hself
        · exact hDE y hy hyc s (hzero ha ▸ Icc_subset_uIcc hs) ((hstar.1 i).1.trans_lt h2).ne'
      · split_ifs at hfree with hir
        · exact (hfree hxr).elim
        · push Not at hfree
          have h2 := hB hir fun j hj ↦ ⟨by rw [hfree, peak_ne hj], by rw [ha]; rfl⟩
          filter_upwards [h2.filter_mono nhdsWithin_le_nhds, self_mem_nhdsWithin] with s hs hs'
          exact hs (.inl hs')
    · have hne : height r f (x K) (a K) j ≠ 0 := by
        rcases eq_or_ne j r with rfl | hjr
        · rw [height_root]
          exact (hj.trans_le (le_max_right _ _)).ne'
        · rw [height_branch _ _ hjr]
          have h2 := (h.a_mem K hK j).2
          have h3 := (hf.le _ hx j).1
          nlinarith
      obtain rfl : i = j := by
        by_contra hij
        exact hne (hi j (Ne.symm hij))
      rcases eq_or_ne i r with rfl | hir
      · exact (attained_root hf h hK hn h𝒩 hj hxr).filter_mono nhdsWithin_le_nhds
      · filter_upwards [(hB hir h1).filter_mono nhdsWithin_le_nhds] with s hs using hs (.inr hj)
  have hdown {i : L} (hi : 0 < height r f (x K) (a K) i) :
      ∀ᶠ s in 𝓝[≤] (height r f (x K) (a K) i), Attained r f ℳ x a 𝒩 i s := by
    rcases h.kinds K hK with ha | ⟨j, hj, h1⟩
    · obtain ⟨D, hD, hDE⟩ := attained_zero hf h hK ha h𝒩 i
      obtain ⟨y, hy, hyc, hlt⟩ := hf.down _ hx i (by rwa [← hzero ha]) D hD
      rw [← hzero ha] at hlt
      filter_upwards [Icc_mem_nhdsLE hlt, (lt_mem_nhds hi).filter_mono nhdsWithin_le_nhds]
        with s hs hs0
      exact hDE y hy hyc s (hzero ha ▸ Icc_subset_uIcc' hs) hs0.ne'
    · obtain rfl : i = j := by
        by_contra hij
        rw [height_single hf h hK h1, Pi.single_eq_of_ne hij] at hi
        exact lt_irrefl _ hi
      rcases eq_or_ne i r with rfl | hir
      · exact (attained_root hf h hK hn h𝒩 hj hxr).filter_mono nhdsWithin_le_nhds
      · filter_upwards [(hB hir h1).filter_mono nhdsWithin_le_nhds] with s hs using hs (.inr hj)
  by_cases h0 : ∃ i, height r f (x K) (a K) i ≠ 0
  · obtain ⟨i, hi⟩ := h0
    have hi := (hstar.1 i).1.lt_of_ne' hi
    have hsum := star_eq hstar hi.ne'
    have h1 : ∀ᶠ s in 𝓝 (height r f (x K) (a K) i), Attained r f ℳ x a 𝒩 i s := by
      rw [← nhdsLE_sup_nhdsGE]
      exact eventually_sup.mpr ⟨hdown hi, hup fun j hj ↦ by
        rw [hsum, Pi.single_eq_of_ne hj]⟩
    refine ⟨_, ((continuous_apply i).tendsto _).eventually (h1.and (lt_mem_nhds hi)),
      fun z hz hzs ↦ ?_⟩
    obtain ⟨⟨K', h2, h3, h4⟩, h5⟩ := hz
    exact ⟨K', h2, h3, h4.trans (star_eq hzs (ne_of_gt h5)).symm⟩
  · push Not at h0
    have h1 : ∀ᶠ z in 𝓝 (height r f (x K) (a K)), ∀ i, 0 ≤ z i → Attained r f ℳ x a 𝒩 i (z i) := by
      refine eventually_all.mpr fun i ↦ ?_
      have h2 := hup (i := i) fun j _ ↦ h0 j
      rw [h0 i, eventually_nhdsWithin_iff] at h2
      exact ((continuous_apply i).tendsto' _ 0 (h0 i)).eventually h2
    refine ⟨_, h1, fun z hz hzs ↦ ?_⟩
    obtain ⟨i, hi⟩ := star_cases r hzs
    obtain ⟨K', h2, h3, h4⟩ := hz i (hzs.1 i).1
    exact ⟨K', h2, h3, h4.trans hi.symm⟩

/-- The point of the choice lies in the subcontinuum. -/
private theorem pt_mem (hf : Lakes r f) (h : Vertex r leg ℳ x a) (hK : K ∈ ℳ) :
    pt r leg (height r f (x K) (a K)) ∈ K.val.val := by
  have hx := h.x_mem K hK
  have hpt := pt_single (r := r) h.leg_zero
  rcases h.kinds K hK with h1 | ⟨j, hj, h1⟩
  · obtain ⟨i, hi⟩ := star_cases r (height_mem_star hf h hK)
    rw [hi, hpt, height_zero hf h hK h1]
    exact h.mem_zero K hK h1 i _ (hf.le _ hx i)
  · rw [height_single hf h hK h1, hpt]
    rcases eq_or_ne j r with rfl | hjr
    · obtain ⟨h2, h3⟩ := h.mem_root K hK hj
      rw [height_root]
      exact h3 _ ⟨le_max_right _ _, max_le (hf.le _ hx j).2 h2⟩
    · obtain ⟨h2, h3⟩ := h.mem_branch K hK j hjr hj
      have ha := h.a_mem K hK j
      rw [height_branch _ _ hjr]
      rcases (hf.le _ hx j).1.eq_or_lt with h4 | h4
      · rwa [← h4, mul_zero, add_zero]
      · refine h3 ?_ _ ⟨by nlinarith [ha.2], by nlinarith [ha.2, hf.small _ hx j hjr]⟩
        have h5 := h4
        rw [hf.eq_base_of_eq_zero hx (h1 r (Ne.symm hjr)).1, base_ne hjr, lt_max_iff,
          or_iff_left (lt_irrefl _)] at h5
        have h6 := norm_le_pi_norm (x K - peak j) j
        rw [Pi.sub_apply, peak_self, Real.norm_eq_abs] at h6
        have h7 := neg_abs_le (x K j - 1 / 2)
        linarith

end Heights

omit [Fintype L] in
/-- There is a continuous choice of points in the subcontinua near a ramification point. The choice
is the first point if this is an end of the star, and otherwise it is open at each nondegenerate
subcontinuum. -/
theorem Vertex.exists_choice [Finite L] [Nontrivial L] [T2Space X] {r : L} {leg : L → ℝ → X}
    {ℳ : Set (SubcontinuumHyperspace X)} {x a : SubcontinuumHyperspace X → L → ℝ}
    (h : Vertex r leg ℳ x a) : ∃ c : SubcontinuumHyperspace X → X, ContinuousOn c ℳ ∧
      (∀ K ∈ ℳ, c K ∈ K.val.val ∧ c K ∈ ⋃ i, leg i '' Icc 0 1) ∧
      (∀ K ∈ ℳ, x K r = 1 → c K = leg r 1) ∧ (∀ K ∈ ℳ, ∀ j, j ≠ r → a K j = 1 → c K = leg j 1) ∧
      (∀ K ∈ ℳ, x K r < 1 → (∀ j, j ≠ r → a K j < 1) → c K ∈ ⋃ i, leg i '' Ico 0 1) ∧
      ∀ K ∈ ℳ, x K r < 1 → (∀ j, j ≠ r → a K j < 1) → K.val.val.Nontrivial → ∀ 𝒩 ∈ 𝓝 K,
        c '' (𝒩 ∩ ℳ) ∈ 𝓝 (c K) := by
  have := Fintype.ofFinite L
  obtain ⟨f, hfc, hfx, hfm, hf8, hfb, hfu, hfd⟩ := exists_lakes (L := L) r
  have hf : Lakes r f := ⟨hfc, hfx, hfm, hf8, hfb, hfu, hfd⟩
  have hpt := pt_single (r := r) h.leg_zero
  have hlt1 (K) (hK : K ∈ ℳ) (hxr : x K r < 1) (haj : ∀ j, j ≠ r → a K j < 1) (i : L) :
      height r f (x K) (a K) i < 1 := by
    have hx := h.x_mem K hK
    have h1 := hfx _ hx i
    rcases eq_or_ne i r with rfl | hir
    · rw [height_root]
      refine max_lt (h1.2.trans_lt hxr) ?_
      rcases (h.a_mem K hK i).1.eq_or_lt with h2 | h2
      · exact h2 ▸ one_pos
      · exact (h.mem_root K hK h2).1.trans_lt hxr
    · rw [height_branch _ _ hir]
      have h2 := haj i hir
      have h3 := hf8 _ hx i hir
      nlinarith
  refine ⟨fun K ↦ pt r leg (height r f (x K) (a K)), (continuousOn_pt h.leg_zero
    h.continuous_leg).comp (continuousOn_height hf h) fun K hK ↦ height_mem_star hf h hK,
    fun K hK ↦ ⟨pt_mem hf h hK, ?_⟩, fun K hK h1 ↦ ?_, fun K hK j hj h1 ↦ ?_,
    fun K hK hxr haj ↦ ?_, fun K hK hxr haj hn 𝒩 h𝒩 ↦ ?_⟩
  · obtain ⟨i, hi⟩ := star_cases r (height_mem_star hf h hK)
    dsimp only
    rw [hi, hpt]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ (height_mem hf h hK i)⟩
  · have h2 : height r f (x K) (a K) r = 1 := by
      rw [height_root, hfb _ (h.x_mem K hK) fun h2 ↦ (h2 r).2.ne h1, base_self, h1]
      norm_num
      exact (h.a_mem K hK r).2
    dsimp only
    rw [star_eq (height_mem_star hf h hK) (h2.trans_ne one_ne_zero), hpt, h2]
  · have h2 : height r f (x K) (a K) j = 1 := by
      rw [height_branch _ _ hj, h1]
      ring
    dsimp only
    rw [star_eq (height_mem_star hf h hK) (h2.trans_ne one_ne_zero), hpt, h2]
  · obtain ⟨i, hi⟩ := star_cases r (height_mem_star hf h hK)
    dsimp only
    rw [hi, hpt]
    exact mem_iUnion.mpr ⟨i, mem_image_of_mem _ ⟨(height_mem hf h hK i).1, hlt1 K hK hxr haj i⟩⟩
  obtain ⟨D, hD, hDE⟩ := exists_nhds hf h hK hxr haj hn h𝒩
  refine mem_of_superset (image_mem_nhds h.leg_zero h.continuous_leg h.inj h.isOpen_star
    (height_mem_star hf h hK) (hlt1 K hK hxr haj) hD) ?_
  rintro _ ⟨z, ⟨hz, hzs⟩, rfl⟩
  obtain ⟨K', h1, h2, rfl⟩ := hDE z hz hzs
  exact ⟨K', ⟨h1, h2⟩, rfl⟩

end TopologyByExample.VertexChoice
