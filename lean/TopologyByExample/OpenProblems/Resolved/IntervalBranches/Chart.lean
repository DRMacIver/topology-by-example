/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Branch spaces with values in the unit interval

A branch chooses a point of the unit interval at every countable level. A chart
assigns to each branch a point of the cube indexed by the nodes, reading the
branch's own choices along its path. When the other coordinates depend
continuously on the coordinates along the path, the range of the chart is closed
and the branches carry a compact Hausdorff topology.

As in the binary case, simultaneous countable reflection of pairs of families gives
hereditary separability, complete normality and the absence of nontrivial
convergent sequences. If in addition a coordinate depends only on the levels up
to its own, and the coordinates of a level off the branch depend only on the earlier
levels, then the space is connected: every clopen set depends on finitely many
levels, and the top level can be removed by moving the branch's choice through an
interval.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Function TopologicalSpace Topology Cardinal

namespace TopologyByExample.IntervalSplitting

/-- A maximal branch: a point of the unit interval at each countable level. -/
structure Branch where
  /-- The choices along the branch. -/
  val : OmegaOne → unitInterval

/-- A node records the choices strictly below its height. -/
abbrev Node := Σ i : OmegaOne, Iio i → unitInterval

/-- The node of height `i` on a given branch. -/
def path (x : Branch) (i : OmegaOne) : Node := ⟨i, fun j ↦ x.val j.val⟩

/-- Finitely many approximate tests along the path of `x`. -/
def Tests (read : Branch → Node → unitInterval) (x : Branch) (F : Finset OmegaOne) (δ : ℝ)
    (y : Branch) : Prop :=
  ∀ i ∈ F, dist (read y (path x i)) (x.val i) < δ

theorem Tests.mono {read : Branch → Node → unitInterval} {x y : Branch} {F G : Finset OmegaOne}
    {δ ε : ℝ} (h : Tests read x F δ y) (hG : G ⊆ F) (hδ : δ ≤ ε) : Tests read x G ε y :=
  fun i hi ↦ (h i (hG hi)).trans_le hδ

/-- A finite family of positive reals has a positive lower bound. -/
theorem exists_pos_le_finset {α : Type*} (S : Finset α) (f : α → ℝ) (h : ∀ a ∈ S, 0 < f a) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ a ∈ S, δ ≤ f a := by
  classical
  induction S using Finset.induction_on with
  | empty => exact ⟨1, one_pos, by simp⟩
  | insert a S _ ih =>
    obtain ⟨δ, hδ, hle⟩ := ih fun b hb ↦ h b (Finset.mem_insert_of_mem hb)
    refine ⟨min δ (f a), lt_min hδ (h a (Finset.mem_insert_self _ _)), fun b hb ↦ ?_⟩
    rcases Finset.mem_insert.mp hb with rfl | hb
    · exact min_le_right _ _
    · exact (min_le_left _ _).trans (hle b hb)

/-- Change the choice of a branch at one level. -/
def change (x : Branch) (β : OmegaOne) (v : unitInterval) : Branch :=
  ⟨update x.val β v⟩

private theorem change_lt (x : Branch) {β i : OmegaOne} (v : unitInterval) (h : i < β) :
    (change x β v).val i = x.val i := update_of_ne h.ne _ _

private theorem path_change (x : Branch) (β : OmegaOne) (v : unitInterval) :
    path (change x β v) β = path x β :=
  congrArg (Sigma.mk β) (funext fun j ↦ change_lt x v j.property)

/-- An interval-valued matrix whose off-path coordinates depend continuously on
the coordinates along the path. -/
structure Chart where
  /-- The point assigned to each branch. -/
  read : Branch → Node → unitInterval
  /-- A node on the branch reads the branch's next choice. -/
  along : ∀ x i, read x (path x i) = x.val i
  /-- Every coordinate is controlled by finitely many approximate tests on the path. -/
  cont : ∀ x t (ε : ℝ), 0 < ε → ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧
    ∀ y, Tests read x F δ y → dist (read y t) (read x t) < ε
  /-- A coordinate only depends on the levels up to its own. -/
  low : ∀ x y t, (∀ i ≤ t.1, x.val i = y.val i) → read x t = read y t
  /-- Off the branch, a coordinate only depends on the earlier levels. -/
  level : ∀ x y t, (∀ i < t.1, x.val i = y.val i) → path x t.1 ≠ t → read x t = read y t

namespace Chart

variable (V : Chart)

private theorem decode (u : Node → unitInterval) :
    ∃ x : Branch, ∀ i, u (path x i) = x.val i := by
  let step (i : OmegaOne) (f : ∀ j : OmegaOne, j < i → unitInterval) :=
    u ⟨i, fun j ↦ f j.val j.property⟩
  refine ⟨⟨wellFounded_lt.fix step⟩, fun i ↦ ?_⟩
  exact (wellFounded_lt.fix_eq step i).symm

/-- Agreement of the coordinates along paths below a level forces agreement
of the branches there. -/
theorem val_eq_of_read {x y : Branch} {β : OmegaOne}
    (h : ∀ t : Node, t.1 < β → V.read x t = V.read y t) : ∀ i < β, x.val i = y.val i := by
  intro i
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    intro hi
    have hp : path x i = path y i :=
      congrArg (Sigma.mk i) (funext fun j ↦ ih j.val j.property (lt_trans j.property hi))
    rw [← V.along x i, h _ hi, hp, V.along]

/-- Branches are distinguished by their rows. -/
theorem injective : Injective V.read := by
  rintro ⟨x⟩ ⟨y⟩ he
  suffices x = y by rw [this]
  funext i
  obtain ⟨j, hj⟩ := exists_gt i
  exact V.val_eq_of_read (x := ⟨x⟩) (y := ⟨y⟩) (fun t _ ↦ congrFun he t) i hj

/-- Finitely many coordinates are controlled simultaneously by finitely many tests. -/
theorem cont_finset (x : Branch) (S : Finset Node) {ε : ℝ} (hε : 0 < ε) :
    ∃ (F : Finset OmegaOne) (δ : ℝ), 0 < δ ∧
      ∀ y, Tests V.read x F δ y → ∀ t ∈ S, dist (V.read y t) (V.read x t) < ε := by
  classical
  choose F δ hδ hF using fun t : Node ↦ V.cont x t ε hε
  obtain ⟨η, hη, hle⟩ := exists_pos_le_finset S δ (fun t _ ↦ hδ t)
  refine ⟨S.biUnion F, η, hη, fun y hy t ht ↦ hF t y ?_⟩
  exact hy.mono (Finset.subset_biUnion_of_mem F ht) (hle t ht)

/-- A limit of rows decodes to a branch, and continuity along the path forces
agreement off the path as well. -/
theorem isClosed_range : IsClosed (range V.read) := by
  apply isClosed_of_closure_subset
  intro u hu
  obtain ⟨x, hx⟩ := decode u
  refine ⟨x, funext fun t ↦ ?_⟩
  by_contra hne
  have hε : 0 < dist (V.read x t) (u t) := dist_pos.mpr hne
  obtain ⟨F, δ, hδ, hF⟩ := V.cont x t _ (half_pos hε)
  have h₁ : ∀ᶠ w in 𝓝 u, ∀ i ∈ F, dist (w (path x i)) (x.val i) < δ := by
    refine (F.eventually_all).2 fun i _ ↦ ?_
    have := (continuous_apply (path x i)).continuousAt.eventually
      (Metric.ball_mem_nhds (u (path x i)) hδ)
    filter_upwards [this] with w hw
    rw [← hx i]
    exact hw
  have h₂ : ∀ᶠ w in 𝓝 u, dist (w t) (u t) < dist (V.read x t) (u t) / 2 :=
    (continuous_apply t).continuousAt.eventually (Metric.ball_mem_nhds (u t) (half_pos hε))
  obtain ⟨w, ⟨y, rfl⟩, hw₁, hw₂⟩ :=
    ((mem_closure_iff_frequently.mp hu).and_eventually (h₁.and h₂)).exists
  have h₃ := hF y hw₁
  have := dist_triangle (V.read x t) (V.read y t) (u t)
  rw [dist_comm] at h₃
  linarith

/-- The topology read by the matrix. -/
abbrev topology : TopologicalSpace Branch := induced V.read inferInstance

/-- The matrix gives an embedding. -/
theorem embedding : letI := V.topology
    IsEmbedding V.read := by
  let _ := V.topology
  exact ⟨⟨rfl⟩, V.injective⟩

/-- The induced space is compact. -/
theorem compact : letI := V.topology
    CompactSpace Branch := by
  let _ := V.topology
  constructor
  rw [V.embedding.isCompact_iff, image_univ]
  exact V.isClosed_range.isCompact

/-- The trace of a finite approximate test on the path of `x`. -/
def trace (C : Set Branch) (x : Branch) (F : Finset OmegaOne) (δ : ℝ) : Set Branch :=
  {y ∈ C | Tests V.read x F δ y}

/-- At any node off `K`, if every test below it is met infinitely often, then every
prescribed value of the next coordinate is approximated infinitely often as well. -/
def Splits (C : Set Branch) (K : Set Node) : Prop :=
  ∀ (x : Branch) (i : OmegaOne), path x i ∉ K →
    (∀ (F : Finset OmegaOne) (δ : ℝ), (∀ j ∈ F, j < i) → 0 < δ → (V.trace C x F δ).Infinite) →
    ∀ (F : Finset OmegaOne) (δ : ℝ), (∀ j ∈ F, j < i) → 0 < δ →
      ∀ (e : unitInterval) (ε : ℝ), 0 < ε →
        {y ∈ V.trace C x F δ | dist (V.read y (path x i)) e < ε}.Infinite

/-- Accumulation for just the tests on `K`. -/
def Accumulates (C : Set Branch) (K : Set Node) (x : Branch) : Prop :=
  ∀ (F : Finset OmegaOne) (δ : ℝ), (∀ i ∈ F, path x i ∈ K) → 0 < δ →
    (V.trace C x F δ).Infinite

/-- The countable part of a family retained by a projection. -/
structure Captures (A C : Set Branch) (K : Set Node) : Prop where
  /-- The selected part is countable. -/
  small : C.Countable
  /-- The selected points belong to the family. -/
  subset : C ⊆ A
  /-- All further splits preserve accumulation of the selected part. -/
  splits : V.Splits C K
  /-- The other branches of the family pass every finite test on the subtree. -/
  hits : ∀ x ∈ A, x ∉ C → V.Accumulates C K x

/-- Simultaneous countable reflection for any pair of branch families. -/
def Reflection : Prop :=
  ∀ A B : Set Branch, ∃ (C E : Set Branch) (K : Set Node),
    K.Countable ∧ (∀ x i j, path x i ∈ K → j < i → path x j ∈ K) ∧
    V.Captures A C K ∧ V.Captures B E K ∧
    ∀ x ∈ C, ∀ y ∈ E, (∀ t ∈ K, V.read x t = V.read y t) → x = y

private theorem trace_empty (C : Set Branch) (x : Branch) (δ : ℝ) : V.trace C x ∅ δ = C := by
  ext y
  simp [trace, Tests]

private theorem lift_hits {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.Accumulates C K x) (F : Finset OmegaOne) {δ : ℝ}
    (hδ : 0 < δ) : (V.trace C x F δ).Infinite := by
  have step (i : OmegaOne) : ∀ (G : Finset OmegaOne) (δ : ℝ), (∀ j ∈ G, j < i) → 0 < δ →
      (V.trace C x (insert i G) δ).Infinite := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      intro G δ hG hδ
      by_cases hi : path x i ∈ K
      · apply hx _ _ _ hδ
        intro j hj
        rcases Finset.mem_insert.mp hj with rfl | hj
        · exact hi
        · exact hdown x i j hi (hG j hj)
      have hpre (H : Finset OmegaOne) (δ' : ℝ) (hH : ∀ j ∈ H, j < i) (hδ' : 0 < δ') :
          (V.trace C x H δ').Infinite := by
        induction H using Finset.induction_on_max with
        | empty => exact hx ∅ δ' (by simp) hδ'
        | insert j S hS _ => exact ih j (hH j (by simp)) S δ' hS hδ'
      apply (hs x i hi hpre G δ hG hδ (x.val i) δ hδ).mono
      rintro y ⟨⟨hy, hyG⟩, hyi⟩
      refine ⟨hy, fun j hj ↦ ?_⟩
      rcases Finset.mem_insert.mp hj with rfl | hj
      · exact hyi
      · exact hyG j hj
  induction F using Finset.induction_on_max with
  | empty => exact hx ∅ δ (by simp) hδ
  | insert i G hG _ => exact step i G δ hG hδ

private theorem far_point (a : unitInterval) :
    ∃ e : unitInterval, ∀ b : unitInterval, dist b a < 1 / 4 → 1 / 4 ≤ dist b e := by
  by_cases ha : (a : ℝ) ≤ 1 / 2
  · refine ⟨1, fun b hb ↦ ?_⟩
    rw [Subtype.dist_eq, Real.dist_eq] at hb ⊢
    have := abs_lt.mp hb
    have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
    rw [h1, abs_sub_comm, abs_of_nonneg (by linarith [unitInterval.le_one b])]
    linarith
  · refine ⟨0, fun b hb ↦ ?_⟩
    rw [Subtype.dist_eq, Real.dist_eq] at hb ⊢
    have := abs_lt.mp hb
    have h0 : ((0 : unitInterval) : ℝ) = 0 := rfl
    rw [h0, sub_zero, abs_of_nonneg (unitInterval.nonneg b)]
    linarith

section

variable {τ : TopologicalSpace Branch} (hv : IsEmbedding V.read)
include hv

/-- The approximate tests along the path of `x` define a neighbourhood of `x`. -/
theorem eventually_tests (x : Branch) (F : Finset OmegaOne) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ y in 𝓝 x, Tests V.read x F δ y := by
  refine (F.eventually_all).2 fun i _ ↦ ?_
  have := ((continuous_apply (path x i)).comp hv.continuous).continuousAt.eventually
    (Metric.ball_mem_nhds (V.read x (path x i)) hδ)
  filter_upwards [this] with y hy
  rw [← V.along x i]
  exact hy

private theorem closure_of_hits {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.Accumulates C K x) : x ∈ closure C := by
  rw [hv.closure_eq_preimage_closure_image, mem_preimage, mem_closure_iff]
  intro U ho hu
  obtain ⟨S, W, hW, hsU⟩ := isOpen_pi_iff.mp ho (V.read x) hu
  have hball (t : Node) (ht : t ∈ S) : ∃ ε > 0, Metric.ball (V.read x t) ε ⊆ W t :=
    Metric.isOpen_iff.mp (hW t ht).1 _ (hW t ht).2
  choose! ε hε hεW using hball
  obtain ⟨η, hη, hle⟩ := exists_pos_le_finset S ε hε
  obtain ⟨F, δ, hδ, hF⟩ := V.cont_finset x S hη
  obtain ⟨y, hy, hyF⟩ := (V.lift_hits hdown hs hx F hδ).nonempty
  refine ⟨V.read y, hsU ?_, mem_image_of_mem _ hy⟩
  intro t ht
  exact hεW t ht (lt_of_lt_of_le (hF y hyF t ht) (hle t ht))

private theorem dense_part {A C : Set Branch} {K : Set Node}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hc : V.Captures A C K) : A ⊆ closure C := by
  intro x hx
  by_cases h : x ∈ C
  · exact subset_closure h
  exact V.closure_of_hits hv hdown hc.splits (hc.hits x hx h)

/-- Reflection gives hereditary separability. -/
theorem hereditarilySeparable (hr : V.Reflection) : HereditarilySeparableSpace Branch where
  out A := by
    obtain ⟨C, _, _, _, hdown, hc, _⟩ := hr A ∅
    refine ⟨Subtype.val ⁻¹' C, hc.small.preimage Subtype.val_injective, fun x ↦ ?_⟩
    rw [closure_subtype, image_preimage_eq_of_subset (by simpa using hc.subset)]
    exact V.dense_part hv hdown hc x.property

omit hv in
/-- The coordinates retained in the projection to a set of nodes. -/
def project (K : Set Node) (x : Branch) (t : K) : unitInterval :=
  V.read x t.val

private theorem continuous_project (K : Set Node) : Continuous (V.project K) :=
  continuous_pi fun t ↦ (continuous_apply t.val).comp hv.continuous

private theorem project_closure {C : Set Branch} {K : Set Node} {x : Branch}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hs : V.Splits C K) (hx : V.project K x ∈ closure (V.project K '' C)) :
    x ∈ closure C ∨ V.project K x ∈ V.project K '' C := by
  classical
  by_cases hm : V.project K x ∈ V.project K '' C
  · exact Or.inr hm
  left
  apply V.closure_of_hits hv hdown hs
  intro F δ hF hδ hfin
  have h₁ : ∀ᶠ z in 𝓝 (V.project K x), ∀ i ∈ F,
      ∀ h : path x i ∈ K, dist (z ⟨path x i, h⟩) (x.val i) < δ := by
    refine (F.eventually_all).2 fun i hi ↦ ?_
    have := (continuous_apply (⟨path x i, hF i hi⟩ : K)).continuousAt.eventually
      (Metric.ball_mem_nhds (V.project K x ⟨path x i, hF i hi⟩) hδ)
    filter_upwards [this] with z hz h
    have he : V.project K x ⟨path x i, hF i hi⟩ = x.val i := V.along x i
    rw [← he]
    exact hz
  have hn : V.project K x ∉ V.project K '' (V.trace C x F δ) :=
    fun h ↦ hm (image_mono (show V.trace C x F δ ⊆ C from fun _ hy ↦ hy.1) h)
  have h₂ : ∀ᶠ z in 𝓝 (V.project K x), z ∉ V.project K '' (V.trace C x F δ) :=
    (hfin.image (V.project K)).isClosed.isOpen_compl.mem_nhds hn
  obtain ⟨z, ⟨y, hy, rfl⟩, hz₁, hz₂⟩ :=
    ((mem_closure_iff_frequently.mp hx).and_eventually (h₁.and h₂)).exists
  exact hz₂ (mem_image_of_mem _ ⟨hy, fun i hi ↦ hz₁ i hi (hF i hi)⟩)

private theorem project_separated {A B C E : Set Branch} {K : Set Node}
    (hdown : ∀ x i j, path x i ∈ K → j < i → path x j ∈ K)
    (hc : V.Captures A C K) (he : V.Captures B E K)
    (hd : ∀ x ∈ C, ∀ y ∈ E, (∀ t ∈ K, V.read x t = V.read y t) → x = y)
    (hab : Disjoint (closure A) B) (hba : Disjoint A (closure B)) :
    Disjoint (closure (V.project K '' A)) (V.project K '' B) := by
  have hp := V.continuous_project hv K
  rw [disjoint_left]
  rintro _ ha ⟨b, hb, rfl⟩
  have ha' : V.project K b ∈ closure (V.project K '' C) :=
    closure_minimal ((image_mono (V.dense_part hv hdown hc)).trans
      (image_closure_subset_closure_image hp)) isClosed_closure ha
  rcases V.project_closure hv hdown hc.splits ha' with h | ⟨c, hcC, heq⟩
  · exact disjoint_left.mp hab (closure_mono hc.subset h) hb
  have hb' : V.project K c ∈ closure (V.project K '' E) := by
    rw [heq]
    exact image_closure_subset_closure_image hp
      (mem_image_of_mem _ (V.dense_part hv hdown he hb))
  apply disjoint_left.mp hba (hc.subset hcC)
  rcases V.project_closure hv hdown he.splits hb' with h | ⟨e, heE, heq'⟩
  · exact closure_mono he.subset h
  have hce := hd c hcC e heE (fun t ht ↦ congrFun heq'.symm ⟨t, ht⟩)
  rw [hce]
  exact subset_closure (he.subset heE)

/-- Reflection gives complete normality by a metric projection preserving
the separation of the two original sets. -/
theorem completelyNormal (hr : V.Reflection) : CompletelyNormalSpace Branch where
  completely_normal {A B} hab hba := by
    obtain ⟨C, E, K, hk, hdown, hc, he, hd⟩ := hr A B
    have h₁ := V.project_separated hv hdown hc he hd hab hba
    have h₂ := (V.project_separated hv hdown he hc
      (fun x hx y hy h ↦ (hd y hy x hx (fun t ht ↦ (h t ht).symm)).symm)
      hba.symm hab.symm).symm
    have : Countable K := hk.to_subtype
    let _ : MetrizableSpace (K → unitInterval) :=
      TopologicalSpace.metrizableSpace_of_t3_secondCountable (K → unitInterval)
    obtain ⟨U, W, hu, hw, ha, hb, hd'⟩ := separatedNhds_iff_disjoint.mpr
      (CompletelyNormalSpace.completely_normal h₁ h₂)
    have hp := V.continuous_project hv K
    apply separatedNhds_iff_disjoint.mp
    exact ⟨V.project K ⁻¹' U, V.project K ⁻¹' W, hu.preimage hp, hw.preimage hp,
      fun _ h ↦ ha (mem_image_of_mem _ h), fun _ h ↦ hb (mem_image_of_mem _ h),
      hd'.preimage _⟩

private theorem eventually_in_trace {f : ℕ → Branch} {x : Branch}
    (ht : Tendsto f atTop (𝓝 x)) (F : Finset OmegaOne) {δ : ℝ} (hδ : 0 < δ) :
    ∀ᶠ n in atTop, f n ∈ V.trace (range f) x F δ := by
  filter_upwards [ht (V.eventually_tests hv x F hδ)] with n hn
  exact ⟨mem_range_self _, hn⟩

/-- No injective sequence converges. Even an infinite subfamily selected
from its range would have to split at some later node on the limit path. -/
theorem noConvergentSequence (hr : V.Reflection) :
    ¬ HasNontrivialConvergentSequence Branch := by
  rintro ⟨f, x, hf, ht⟩
  obtain ⟨C, _, K, hk, _, hc, _⟩ := hr (range f) ∅
  have hcinf : C.Infinite := by
    by_cases h : range f ⊆ C
    · exact (infinite_range_of_injective hf).mono h
    obtain ⟨y, hy, hyc⟩ := not_subset.mp h
    exact (hc.hits y hy hyc ∅ 1 (by simp) one_pos).mono
      (show V.trace C y ∅ 1 ⊆ C from fun _ h ↦ h.1)
  obtain ⟨i, hi⟩ : ∃ i, path x i ∉ K := by
    by_contra! hall
    have hc' := (hk.image Sigma.fst).mono
      (show (univ : Set OmegaOne) ⊆ Sigma.fst '' K from
        fun i _ ↦ ⟨path x i, hall i, rfl⟩)
    exact not_countable (countable_univ_iff.mp hc')
  have hit (F : Finset OmegaOne) (δ : ℝ) (hδ : 0 < δ) : (V.trace C x F δ).Infinite := by
    obtain ⟨n, hn⟩ := eventually_atTop.mp (V.eventually_in_trace hv ht F hδ)
    apply (hcinf.sdiff ((finite_Iio n).image f)).mono
    rintro y ⟨hy, hyn⟩
    obtain ⟨m, rfl⟩ := hc.subset hy
    exact ⟨hy, (hn m (le_of_not_gt fun h ↦ hyn ⟨m, h, rfl⟩)).2⟩
  obtain ⟨e, he⟩ := far_point (x.val i)
  have ho := hc.splits x i hi (fun F δ _ hδ ↦ hit F δ hδ) ∅ 1 (by simp) one_pos e (1 / 4)
    (by norm_num)
  obtain ⟨n, hn⟩ := eventually_atTop.mp (V.eventually_in_trace hv ht {i}
    (show (0 : ℝ) < 1 / 4 by norm_num))
  apply ho
  apply ((finite_Iio n).image f).subset
  rintro y ⟨⟨hy, _⟩, hyi⟩
  obtain ⟨m, rfl⟩ := hc.subset hy
  refine ⟨m, ?_, rfl⟩
  by_contra h
  have heq := (hn m (le_of_not_gt h)).2 i (by simp)
  exact absurd (he _ heq) (not_le.mpr hyi)

/-- Reflection precludes sequential compactness. -/
theorem not_seqCompact (hr : V.Reflection) : ¬ SeqCompactSpace Branch := by
  intro h
  classical
  let e := Infinite.natEmbedding OmegaOne
  let f (n : ℕ) : Branch := ⟨fun i ↦ if e n = i then 1 else 0⟩
  have hf : Injective f := by
    intro n m hnm
    have he := congrArg (fun y : Branch ↦ (y.val (e n) : ℝ)) hnm
    by_contra hne
    have hne' : e m ≠ e n := fun h ↦ hne (e.injective h).symm
    simp [f, hne'] at he
  obtain ⟨x, u, hu, ht⟩ := SeqCompactSpace.tendsto_subseq f
  exact V.noConvergentSequence hv hr ⟨f ∘ u, x, hf.comp hu.injective, ht⟩

/-! ### Connectedness -/

omit hv in
/-- Membership in `U` only depends on the coordinates in `S`. -/
def DependsOn (U : Set Branch) (S : Set Node) : Prop :=
  ∀ x y, (∀ t ∈ S, V.read x t = V.read y t) → (x ∈ U ↔ y ∈ U)

omit hv in
theorem DependsOn.mono {U : Set Branch} {S S' : Set Node} (h : V.DependsOn U S) (hs : S ⊆ S') :
    V.DependsOn U S' :=
  fun x y hxy ↦ h x y fun t ht ↦ hxy t (hs ht)

/-- A clopen set depending on some coordinates depends on finitely many of them. -/
theorem DependsOn.finite {U : Set Branch} {S : Set Node} (hU : IsClopen U)
    (h : V.DependsOn U S) : ∃ S' : Finset Node, (↑S' : Set Node) ⊆ S ∧ V.DependsOn U ↑S' := by
  classical
  have : CompactSpace Branch := ⟨by
    rw [hv.isCompact_iff, image_univ]
    exact V.isClosed_range.isCompact⟩
  have hp := V.continuous_project hv S
  let p := V.project S
  have hK₁ : IsCompact (p '' U) := (hU.isClosed.isCompact).image hp
  have hK₂ : IsCompact (p '' Uᶜ) := (hU.isOpen.isClosed_compl.isCompact).image hp
  have hdisj : ∀ z ∈ p '' U, z ∉ p '' Uᶜ := by
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    exact hy ((h x y fun t ht ↦ (congrFun he ⟨t, ht⟩).symm).mp hx)
  have hbox (z : p '' U) : ∃ (I : Finset S) (u : S → Set unitInterval),
      (∀ a ∈ I, IsOpen (u a) ∧ z.val a ∈ u a) ∧ (↑I : Set S).pi u ⊆ (p '' Uᶜ)ᶜ :=
    isOpen_pi_iff.mp hK₂.isClosed.isOpen_compl _ (hdisj z.val z.property)
  choose I u hu hsub using hbox
  obtain ⟨T, hT⟩ := hK₁.elim_finite_subcover (fun z : p '' U ↦ (↑(I z) : Set S).pi (u z))
    (fun z ↦ isOpen_set_pi (I z).finite_toSet fun a ha ↦ (hu z a ha).1)
    (fun z hz ↦ mem_iUnion.mpr ⟨⟨z, hz⟩, fun a ha ↦ (hu ⟨z, hz⟩ a ha).2⟩)
  refine ⟨(T.biUnion I).image Subtype.val, ?_, ?_⟩
  · intro t ht
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp ht
    exact a.property
  have one (x y : Branch) (hxy : ∀ t ∈ ((T.biUnion I).image Subtype.val : Finset Node),
      V.read x t = V.read y t) (hx : x ∈ U) : y ∈ U := by
    obtain ⟨z, hzT, hz⟩ := mem_iUnion₂.mp (hT (mem_image_of_mem p hx))
    have hy : p y ∈ (↑(I z) : Set S).pi (u z) := by
      intro a ha
      have he : p y a = p x a := (hxy a.val (Finset.mem_image_of_mem _
        (Finset.mem_biUnion.mpr ⟨z, hzT, ha⟩))).symm
      rw [he]
      exact hz a ha
    by_contra hyU
    exact hsub z hy (mem_image_of_mem p hyU)
  intro x y hxy
  exact ⟨one x y hxy, one y x fun t ht ↦ (hxy t ht).symm⟩

/-- A clopen set depending on the levels up to `β` depends only on the levels below `β`:
moving the choice at `β` through the interval moves just one coordinate of that level. -/
theorem DependsOn.lower {U : Set Branch} (hU : IsClopen U) {β : OmegaOne}
    (h : V.DependsOn U {t | t.1 ≤ β}) : V.DependsOn U {t | t.1 < β} := by
  classical
  have : CompactSpace Branch := ⟨by
    rw [hv.isCompact_iff, image_univ]
    exact V.isClosed_range.isCompact⟩
  let S : Set Node := {t | t.1 ≤ β}
  have hp := V.continuous_project hv S
  let p := V.project S
  have hK₁ : IsClosed (p '' U) := ((hU.isClosed.isCompact).image hp).isClosed
  have hK₂ : IsClosed (p '' Uᶜ) := ((hU.isOpen.isClosed_compl.isCompact).image hp).isClosed
  have hmem (w : Branch) : w ∈ U ↔ p w ∈ p '' U := by
    refine ⟨fun hw ↦ mem_image_of_mem p hw, ?_⟩
    rintro ⟨z, hz, he⟩
    exact (h z w fun t ht ↦ congrFun he ⟨t, ht⟩).mp hz
  have hmem' (w : Branch) : w ∉ U ↔ p w ∈ p '' Uᶜ := by
    refine ⟨fun hw ↦ mem_image_of_mem p hw, ?_⟩
    rintro ⟨z, hz, he⟩ hw
    exact hz ((h z w fun t ht ↦ congrFun he ⟨t, ht⟩).mpr hw)
  have hconst (x : Branch) (v : unitInterval) : (change x β v ∈ U ↔ x ∈ U) := by
    let g (v : unitInterval) := p (change x β v)
    have hg : Continuous g := by
      refine continuous_pi fun t ↦ ?_
      by_cases hlt : t.val.1 < β
      · have he : ∀ v, g v t = V.read x t.val := fun v ↦ V.low _ _ _ fun i hi ↦
          change_lt x v (lt_of_le_of_lt hi hlt)
        simp only [he]
        exact continuous_const
      have heq : t.val.1 = β := le_antisymm t.property (le_of_not_gt hlt)
      by_cases hon : path x β = t.val
      · have he : ∀ v, g v t = v := by
          intro v
          change V.read _ t.val = v
          rw [← hon, ← path_change x β v, V.along]
          exact update_self _ _ _
        simp only [he]
        exact continuous_id
      · have he : ∀ v, g v t = V.read x t.val := by
          intro v
          refine (V.level _ _ _ (fun i hi ↦ change_lt x v (heq ▸ hi)) ?_)
          rw [heq, path_change]
          exact hon
        simp only [he]
        exact continuous_const
    have hclopen : IsClopen {v | change x β v ∈ U} := by
      have he₁ : {v | change x β v ∈ U} = g ⁻¹' (p '' U) := by
        ext v
        exact hmem _
      have he₂ : {v | change x β v ∈ U}ᶜ = g ⁻¹' (p '' Uᶜ) := by
        ext v
        exact hmem' _
      refine ⟨he₁ ▸ hK₁.preimage hg, ?_⟩
      rw [← isClosed_compl_iff, he₂]
      exact hK₂.preimage hg
    have hx : change x β (x.val β) = x := by
      unfold change
      rw [update_eq_self]
    rcases isClopen_iff.mp hclopen with he | he
    · have hn : x ∉ U := by
        intro hxU
        have : x.val β ∈ {v | change x β v ∈ U} := by
          change change x β (x.val β) ∈ U
          rw [hx]
          exact hxU
        rw [he] at this
        exact this
      have hv : v ∉ {v | change x β v ∈ U} := by
        rw [he]
        exact id
      exact iff_of_false hv hn
    · have hv : v ∈ {v | change x β v ∈ U} := by
        rw [he]
        exact mem_univ _
      refine iff_of_true hv ?_
      have : x.val β ∈ {v | change x β v ∈ U} := by
        rw [he]
        exact mem_univ _
      rw [mem_ofPred_eq, hx] at this
      exact this
  intro x y hxy
  have hlow := V.val_eq_of_read (x := x) (y := y) (β := β) (fun t ht ↦ hxy t ht)
  have hzy : ∀ t ∈ S, V.read (change x β (y.val β)) t = V.read y t := by
    intro t ht
    refine V.low _ _ _ fun i hi ↦ ?_
    rcases lt_or_eq_of_le (le_trans hi ht) with hlt | rfl
    · rw [change_lt x _ hlt]
      exact hlow i hlt
    · exact update_self _ _ _
  exact (hconst x (y.val β)).symm.trans (h _ _ hzy)

/-- A chart whose coordinates depend only on the levels up to their own, and off the
branch only on the earlier levels, gives a connected space. -/
theorem preconnectedSpace : PreconnectedSpace Branch := by
  classical
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  have base (h : V.DependsOn U ∅) : U = ∅ ∨ U = Set.univ := by
    by_cases hne : U.Nonempty
    · obtain ⟨x, hx⟩ := hne
      exact Or.inr (Set.eq_univ_of_forall fun y ↦ (h x y (by simp)).mp hx)
    · exact Or.inl (not_nonempty_iff_eq_empty.mp hne)
  have reduce (S : Finset Node) (hS : V.DependsOn U ↑S) :
      V.DependsOn U ∅ ∨ ∃ β : OmegaOne, (∃ t ∈ S, t.1 = β) ∧
        V.DependsOn U {t | t.1 < β} := by
    rcases S.eq_empty_or_nonempty with rfl | hne
    · exact Or.inl (by simpa using hS)
    right
    let β := (S.image Sigma.fst).max' (hne.image _)
    have hβ : ∀ t ∈ S, t.1 ≤ β := fun t ht ↦ (S.image Sigma.fst).le_max' _
      (Finset.mem_image_of_mem _ ht)
    obtain ⟨t, ht, hte⟩ := Finset.mem_image.mp ((S.image Sigma.fst).max'_mem (hne.image _))
    exact ⟨β, ⟨t, ht, hte⟩, Chart.DependsOn.lower V hv hU
      (Chart.DependsOn.mono V hS fun t ht ↦ hβ t ht)⟩
  have claim (α : OmegaOne) : V.DependsOn U {t | t.1 < α} → V.DependsOn U ∅ := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      intro h
      obtain ⟨S, hsub, hS⟩ := Chart.DependsOn.finite V hv hU h
      rcases reduce S hS with h₀ | ⟨β, ⟨t, ht, rfl⟩, hβdep⟩
      · exact h₀
      exact ih t.1 (hsub ht) hβdep
  have hall : V.DependsOn U Set.univ := by
    intro x y hxy
    rw [V.injective (funext fun t ↦ hxy t (Set.mem_univ t))]
  obtain ⟨S, _, hS⟩ := Chart.DependsOn.finite V hv hU hall
  rcases reduce S hS with h₀ | ⟨β, _, hβdep⟩
  · exact base h₀
  · exact base (claim β hβdep)

end

end Chart

end TopologyByExample.IntervalSplitting
