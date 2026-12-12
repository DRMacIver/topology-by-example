/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.Topology.MetricSpace.Gluing

/-!
# A negative answer to the Michael–Nagami question (TBE-OP-0419)

H. Chen gave a negative answer to the Hausdorff question in
*Weak Neighborhoods and Michael-Nagami's Question*,
Houston Journal of Mathematics 25 (1999), 297–309. The proof below adapts a separate
informal argument developed for this formalization. We have not compared the construction
with Chen's.

Take a tree of finite words and infinite branches. Give each branch and each word a
separate metric fan, then glue the centre to the corresponding tree point. A leaf
belongs to both a branch fan and the fan at a prefix of that branch. Every fibre of
the resulting quotient has two points.

A compact lift for each branch and its rows of leaves would give an uncountable
discrete subspace of the closure of the fibres over the finite words. In a metrizable
domain with separable fibres this closure is separable, a contradiction.

The quotient is regular, and its two-point fibres are compact. This gives negative
answers to both parts of Lin's Question 2 on regular spaces (TBE-OP-3078 and TBE-OP-3079).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Op0419

open GeneralAndOrdered

/-! ## Metric fans -/

/-- A fan has one centre and a copy of the label set at each positive distance
`1 / (n + 1)` from it. -/
inductive Fan (α : Type) where
  | centre
  | point (n : ℕ) (label : α)

namespace Fan

variable {α : Type}

/-- Distance to the centre. -/
def radius : Fan α → ℝ
  | centre => 0
  | point n _ => 1 / (n + 1 : ℝ)

/-- The radius is nonnegative. -/
theorem radius_nonneg (x : Fan α) : 0 ≤ x.radius := by
  cases x with
  | centre => exact le_rfl
  | point n _ => unfold radius; positivity

/-- Only the centre has radius zero. -/
theorem eq_centre {x : Fan α} (hx : x.radius = 0) : x = centre := by
  cases x with
  | centre => rfl
  | point n a =>
    have h : 0 < (point n a).radius := by unfold radius; positivity
    exact (h.ne' hx).elim

open Classical in
/-- The distance between distinct points is the length of the path through the centre. -/
instance : MetricSpace (Fan α) where
  dist x y := if x = y then 0 else x.radius + y.radius
  dist_self _ := ite_eq_left rfl
  dist_comm x y := by simp [eq_comm, add_comm]
  dist_triangle x y z := by
    by_cases hxy : x = y
    · subst y; simp
    by_cases hyz : y = z
    · subst z; simp
    rw [ite_eq_right hxy, ite_eq_right hyz]
    split <;> linarith [radius_nonneg x, radius_nonneg y, radius_nonneg z]
  eq_of_dist_eq_zero := by
    intro x y h
    split at h
    · assumption
    have hx := radius_nonneg x
    have hy := radius_nonneg y
    exact (eq_centre (x := x) (by linarith)).trans (eq_centre (x := y) (by linarith)).symm

/-- The open sets are unrestricted off the centre. At the centre they contain
every sufficiently high level in its entirety. -/
theorem isOpen_iff {U : Set (Fan α)} :
    IsOpen U ↔ (centre ∈ U → ∀ᶠ n in atTop, ∀ a, point n a ∈ U) := by
  classical
  rw [Metric.isOpen_iff]
  constructor
  · intro h hc
    obtain ⟨ε, hε, hsub⟩ := h centre hc
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hε)] with n hn
    intro a
    apply hsub
    rw [Metric.mem_ball]
    change (if point n a = centre then 0 else (point n a).radius + radius centre) < ε
    simpa [radius] using hn
  · rintro h (_ | ⟨n, a⟩) hx
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (h hx)
      refine ⟨1 / (N + 1 : ℝ), by positivity, ?_⟩
      rintro (_ | ⟨m, a⟩) hm
      · exact hx
      · apply hN m _ a
        by_contra! hlt
        rw [Metric.mem_ball] at hm
        change (if point m a = centre then 0 else (point m a).radius + radius centre) <
          1 / (N + 1 : ℝ) at hm
        simp only [reduceCtorEq, ↓reduceIte, radius, add_zero] at hm
        exact hm.not_ge (one_div_le_one_div_of_le (by positivity)
          (add_le_add_left (Nat.cast_le.mpr hlt.le) 1))
    · refine ⟨(point n a).radius, by unfold radius; positivity, ?_⟩
      intro y hy
      rw [Metric.mem_ball] at hy
      change (if y = point n a then 0 else y.radius + (point n a).radius) <
        (point n a).radius at hy
      split at hy
      · rwa [‹y = point n a›]
      · exact (hy.not_ge (le_add_of_nonneg_left (radius_nonneg y))).elim

end Fan

/-! ## The tree of finite and infinite words -/

/-- Infinite sequences label the branches. -/
abbrev Branch := ℕ → ℕ

/-- Finite words form a countable set. -/
abbrev Word := Σ n : ℕ, Fin n → ℕ

/-- The initial word of length `n`. -/
def initial (a : Branch) (n : ℕ) : Word := ⟨n, fun i ↦ a i⟩

/-- The underlying tree, including its ends. -/
inductive Tree where
  | branch (a : Branch)
  | node (s : Word)

namespace Tree

/-- Use positive numbers to encode letters and zero as padding after the end. -/
def code : Tree → ℕ → ℕ
  | branch a, i => a i + 1
  | node ⟨n, w⟩, i => if h : i < n then w ⟨i, h⟩ + 1 else 0

/-- The padding determines the length and the other coordinates recover the letters. -/
theorem code_injective : Injective code := by
  rintro (a | ⟨n, w⟩) (b | ⟨m, v⟩) h
  · exact congrArg branch (funext fun i ↦ Nat.succ.inj (congrFun h i))
  · simpa [code] using congrFun h m
  · simpa [code] using congrFun h n
  · obtain hlt | rfl | hgt := lt_trichotomy n m
    · simpa [code, hlt] using congrFun h n
    · have hw : w = v := by
        funext i
        simpa [code, i.isLt] using congrFun h i
      rw [hw]
    · simpa [code, hgt] using congrFun h m

/-- Give the tree the topology of coordinatewise convergence of its codes. -/
instance : TopologicalSpace Tree := induced code inferInstance

/-- The code map is an embedding. -/
theorem embedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

instance : MetrizableSpace Tree := embedding_code.metrizableSpace

/-- The successive prefixes of a branch converge to it. -/
theorem tendsto_initial (a : Branch) :
    Tendsto (fun n ↦ node (initial a n)) atTop (𝓝 (branch a)) := by
  rw [embedding_code.toIsInducing.tendsto_nhds_iff, tendsto_pi_nhds]
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [code, initial, hn]

end Tree

open Op0419.Tree

/-! ## The quotient -/

/-- A word fan has as labels the branches extending that word. -/
abbrev Extensions (s : Word) := {a : Branch // initial a s.1 = s}

/-- The disjoint sum of the tree, the branch fans and the word fans. -/
abbrev Source := Tree ⊕ (Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))

/-- The sum is metrizable even though its family of components is uncountable. -/
theorem source_metrizable : MetrizableSpace Source := by
  let : MetricSpace Tree := metrizableSpaceMetric Tree
  let : MetricSpace (Σ _a : Branch, Fan ℕ) := Metric.Sigma.metricSpace
  let : MetricSpace (Σ s : Word, Fan (Extensions s)) := Metric.Sigma.metricSpace
  let : MetricSpace ((Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))) :=
    Metric.metricSpaceSum
  let : MetricSpace Source := Metric.metricSpaceSum
  infer_instance

/-- A tree point is shared with one fan centre. A leaf is shared by two fans. -/
inductive Target where
  | base (t : Tree)
  | leaf (a : Branch) (n k : ℕ)

open Target

/-- Glue the leaf at level `n` with label `k` of branch `a` to the leaf at level
`k` with label `a` of its prefix of length `n`. -/
def glue : Source → Target
  | .inl t => base t
  | .inr (.inl ⟨a, .centre⟩) => base (branch a)
  | .inr (.inl ⟨a, .point n k⟩) => leaf a n k
  | .inr (.inr ⟨s, .centre⟩) => base (node s)
  | .inr (.inr ⟨s, .point k a⟩) => leaf a.val s.1 k

/-- First representative of each point. -/
def firstCopy : Target → Source
  | base t => .inl t
  | leaf a n k => .inr (.inl ⟨a, .point n k⟩)

/-- Second representative of each point. -/
def secondCopy : Target → Source
  | base (branch a) => .inr (.inl ⟨a, .centre⟩)
  | base (node s) => .inr (.inr ⟨s, .centre⟩)
  | leaf a n k => .inr (.inr ⟨initial a n, .point k ⟨a, rfl⟩⟩)

/-- Both copies represent the given point. -/
theorem copies_glue (y : Target) : glue (firstCopy y) = y ∧ glue (secondCopy y) = y := by
  rcases y with (a | s) | ⟨a, n, k⟩ <;> exact ⟨rfl, rfl⟩

/-- Each fibre consists of the two representatives. -/
theorem fibre (y : Target) : glue ⁻¹' {y} = {firstCopy y, secondCopy y} := by
  ext x
  change glue x = y ↔ x = firstCopy y ∨ x = secondCopy y
  constructor
  · rintro rfl
    rcases x with t | (⟨a, _ | ⟨n, k⟩⟩ | ⟨s, _ | ⟨k, ⟨a, ha⟩⟩⟩)
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · right
      obtain ⟨n, w⟩ := s
      change (⟨n, fun i ↦ a i⟩ : Word) = ⟨n, w⟩ at ha
      have hw : (fun i : Fin n ↦ a i) = w := by simpa using ha
      subst w
      rfl
  · rintro (rfl | rfl)
    · exact (copies_glue y).1
    · exact (copies_glue y).2

/-- The two representatives lie in distinct summands. -/
theorem ncard_fibre (y : Target) : (glue ⁻¹' {y}).ncard = 2 := by
  rw [fibre]
  apply ncard_pair
  rcases y with (a | s) | ⟨a, n, k⟩ <;> simp [firstCopy, secondCopy]

/-- The quotient topology. -/
instance : TopologicalSpace Target := coinduced glue inferInstance

/-- The quotient has separable fibres. -/
theorem fibre_separable (y : Target) : SeparableSpace (glue ⁻¹' {y}) := by
  rw [fibre]
  infer_instance

/-- The natural map is a quotient map. -/
theorem quotient_glue : IsQuotientMap glue :=
  ⟨⟨rfl⟩, fun y ↦ ⟨firstCopy y, (copies_glue y).1⟩⟩

/-- Open sets are open on the tree and contain the tails required by both kinds of fan. -/
theorem isOpen_target {U : Set Target} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧
      (∀ a, base (branch a) ∈ U → ∀ᶠ n in atTop, ∀ k, leaf a n k ∈ U) ∧
      (∀ s : Word, base (node s) ∈ U →
        ∀ᶠ k in atTop, ∀ a : Extensions s, leaf a.val s.1 k ∈ U) := by
  change IsOpen (glue ⁻¹' U) ↔ _
  simp only [isOpen_sum_iff, isOpen_sigma_iff, Fan.isOpen_iff, mem_preimage, glue]
  rfl

/-- The inclusion of the tree into the quotient is continuous. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ (isOpen_target.mp hU).1

/-- Sending a leaf to the corresponding word gives a retraction to the tree. -/
def project : Target → Tree
  | base t => t
  | leaf a n _ => node (initial a n)

/-- The projection is continuous since the words along a branch converge to it. -/
theorem continuous_project : Continuous project := by
  refine continuous_def.mpr fun U hU ↦ isOpen_target.mpr ⟨hU, ?_, ?_⟩
  · intro a ha
    filter_upwards [(tendsto_initial a).eventually (hU.mem_nhds ha)] with n hn
    exact fun _ ↦ hn
  · intro s hs
    refine Eventually.of_forall fun k a ↦ ?_
    change node (initial a.val s.1) ∈ U
    rwa [a.property]

/-- Each leaf is isolated, and its preimage is a closed pair in the metric domain. -/
theorem clopen_leaf (a : Branch) (n k : ℕ) : IsClopen ({leaf a n k} : Set Target) := by
  constructor
  · have := source_metrizable
    apply (isClosed_coinduced (f := glue)).mpr
    rw [fibre]
    exact (Set.finite_singleton _).insert _ |>.isClosed
  · refine isOpen_target.mpr ⟨?_, ?_, ?_⟩
    · convert isOpen_empty (X := Tree)
      ext
      simp
    · simp
    · simp

/-- Distinct tree points can be separated using the projection, and leaves are clopen. -/
instance : T2Space Target where
  t2 := by
    rintro (x | ⟨a, n, k⟩) y h
    · rcases y with y | ⟨b, m, l⟩
      · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation
          (show x ≠ y from fun he ↦ h (congrArg base he))
        exact ⟨_, _, hU.preimage continuous_project, hV.preimage continuous_project,
          hx, hy, hd.preimage project⟩
      · have hc := clopen_leaf b m l
        exact ⟨_, _, hc.isClosed.isOpen_compl, hc.isOpen, h, rfl, disjoint_compl_left⟩
    · have hc := clopen_leaf a n k
      exact ⟨_, _, hc.isOpen, hc.isClosed.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-! ## The compact subsets that must lift -/

/-- The `n`th row converges to the word of length `n`. -/
theorem tendsto_row (a : Branch) (n : ℕ) :
    Tendsto (leaf a n) atTop (𝓝 (base (node (initial a n)))) := by
  refine tendsto_nhds.mpr fun U hU hs ↦ ?_
  filter_upwards [(isOpen_target.mp hU).2.2 (initial a n) hs] with k hk
  exact hk ⟨a, rfl⟩

/-- One row with its limit. -/
def row (a : Branch) (n : ℕ) : Set Target :=
  insert (base (node (initial a n))) (range (leaf a n))

/-- A branch together with all its rows and their limits. -/
def branchSet (a : Branch) : Set Target := insert (base (branch a)) (⋃ n, row a n)

/-- Each branch and all its rows together form a countable set. -/
theorem countable_branchSet (a : Branch) : (branchSet a).Countable :=
  (countable_iUnion fun n ↦ (countable_range (leaf a n)).insert _).insert _

/-- Every neighbourhood of a branch contains all but finitely many whole rows. -/
theorem eventually_row_subset {U : Set Target} (hU : IsOpen U)
    {a : Branch} (ha : base (branch a) ∈ U) : ∀ᶠ n in atTop, row a n ⊆ U := by
  obtain ⟨ht, hb, _⟩ := isOpen_target.mp hU
  filter_upwards [(tendsto_initial a).eventually (ht.mem_nhds ha), hb a ha] with n hn hk
  exact insert_subset hn (range_subset_iff.mpr hk)

/-- A single member of an open cover takes care of the tail of the rows, and
each of the finitely many remaining rows is a convergent sequence with its limit. -/
theorem isCompact_branchSet (a : Branch) : IsCompact (branchSet a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_row_subset (hU i) hi)
  have hc : IsCompact (⋃ n ∈ Iio N, row a n) :=
    (finite_Iio N).isCompact_biUnion fun n _ ↦ (tendsto_row a n).isCompact_insert_range
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (by
    intro x hx
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hx
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i t, ?_⟩
  rintro x (rfl | hx)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n h hn⟩

/-! ## What a compact lift implies -/

variable {Z : Type*} [TopologicalSpace Z]

/-- The part of the domain over the finite words. -/
def overWords (g : Z → Target) : Set Z := ⋃ s : Word, g ⁻¹' {base (node s)}

/-- Only the fibres over the finite words are needed for separability. -/
theorem separable_overWords {g : Z → Target}
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) : IsSeparable (overWords g) :=
  IsSeparable.iUnion fun _ ↦ IsSeparable.of_subtype _

/-- A lift point over `a` sees leaves of `a` at arbitrarily high levels in
the image of every open neighbourhood. -/
def SeesLeaves (g : Z → Target) (a : Branch) (v : Z) : Prop :=
  ∀ U : Set Z, IsOpen U → v ∈ U → ∀ N : ℕ,
    ∃ n ≥ N, ∃ k, leaf a n k ∈ g '' U

/-- First take a subsequential limit in each row, then take a subsequential limit
of those limits. The first limits are over finite words and the last is over the branch. -/
theorem lift_point [FirstCountableTopology Z] {g : Z → Target} (hg : Continuous g)
    {a : Branch} {L : Set Z} (hL : IsCompact L) (he : g '' L = branchSet a) :
    ∃ v ∈ closure (overWords g), g v = base (branch a) ∧ SeesLeaves g a v := by
  have hleaf (n k : ℕ) : leaf a n k ∈ g '' L := by
    rw [he]
    exact mem_insert_of_mem _ (mem_iUnion.mpr
      ⟨n, mem_insert_of_mem _ (mem_range_self k)⟩)
  choose u hu hgu using hleaf
  choose w hw φ hφ ht using fun n ↦ hL.tendsto_subseq (hu n)
  have hgw (n : ℕ) : g (w n) = base (node (initial a n)) := by
    apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp (ht n))
    apply ((tendsto_row a n).comp (hφ n).tendsto_atTop).congr'
    exact Eventually.of_forall fun k ↦ (hgu n (φ n k)).symm
  obtain ⟨v, _, ψ, hψ, hv⟩ := hL.tendsto_subseq hw
  refine ⟨v, mem_closure_of_tendsto hv ?_, ?_, ?_⟩
  · exact Eventually.of_forall fun j ↦ mem_iUnion.mpr ⟨initial a (ψ j), hgw (ψ j)⟩
  · apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp hv)
    apply ((continuous_base.continuousAt.tendsto.comp (tendsto_initial a)).comp
      hψ.tendsto_atTop).congr'
    exact Eventually.of_forall fun j ↦ (hgw (ψ j)).symm
  · intro U hU hvU N
    obtain ⟨j, hj, hwj⟩ := ((hψ.tendsto_atTop.eventually (eventually_ge_atTop N)).and
      (hv.eventually (hU.mem_nhds hvU))).exists
    obtain ⟨k, hk⟩ := ((ht (ψ j)).eventually (hU.mem_nhds hwj)).exists
    exact ⟨ψ j, hj, φ (ψ j) k, _, hk, hgu _ _⟩

/-! ## An obstruction to convergence in the quotient -/

/-- If a sequence eventually avoids a given value, the corresponding subsequence
of levels is bounded. -/
theorem eventually_avoid {α : Type} {b : ℕ → α} {a : α}
    (hb : ∀ᶠ j in atTop, b j ≠ a) (n : ℕ → ℕ) :
    ∀ᶠ r in atTop, ∀ j, b j = a → n j ≠ r := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hb
  obtain ⟨M, hM⟩ := ((finite_Iio N).image n).bddAbove
  filter_upwards [eventually_gt_atTop M] with r hr
  intro j hj
  have hjN : j < N := lt_of_not_ge fun h ↦ hN j h hj
  exact (lt_of_le_of_lt (hM (mem_image_of_mem n hjN)) hr).ne

/-- A sequence of leaves eventually avoiding each branch and each level has
closed range. Its preimage meets each fan in only finitely many points. -/
theorem closed_leaves {b : ℕ → Branch} {n : ℕ → ℕ}
    (hb : ∀ a, ∀ᶠ j in atTop, b j ≠ a) (hn : Tendsto n atTop atTop) (k : ℕ → ℕ) :
    IsClosed (range fun j ↦ leaf (b j) (n j) (k j)) := by
  rw [← isOpen_compl_iff, isOpen_target]
  refine ⟨?_, ?_, ?_⟩
  · convert isOpen_univ (X := Tree)
    ext
    simp
  · intro a _
    filter_upwards [eventually_avoid (hb a) n] with r hr
    rintro l ⟨j, hj⟩
    obtain ⟨hja, hjr, _⟩ := leaf.inj hj
    exact hr j hja hjr
  · intro s _
    filter_upwards [eventually_avoid (hn.eventually (eventually_ne_atTop s.1)) k] with r hr
    rintro a ⟨j, hj⟩
    obtain ⟨_, hjs, hjr⟩ := leaf.inj hj
    exact hr j hjs hjr

/-- Any family of points over the branches that see the corresponding leaves
is discrete. Otherwise one point would be the limit of a sequence of other points
in the family. Moving the terms by a vanishing distance would give a sequence
mapping to a closed set of leaves with its limit over a branch. -/
theorem discrete_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (v : Branch → Z) (hv : ∀ a, g (v a) = base (branch a))
    (hsee : ∀ a, SeesLeaves g a (v a)) : DiscreteTopology (range v) := by
  let : MetricSpace Z := metrizableSpaceMetric Z
  apply discreteTopology_subtype_iff'.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨(closure (range v \ {v a}))ᶜ, isClosed_closure.isOpen_compl,
    eq_singleton_iff_unique_mem.mpr ⟨⟨?_, mem_range_self a⟩, ?_⟩⟩
  · intro h
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    choose b hb using fun j ↦ (hu j).1
    have havoid (c : Branch) : ∀ᶠ j in atTop, b j ≠ c := by
      by_cases hc : v a = v c
      · exact Eventually.of_forall fun j hj ↦ (hu j).2
          ((hb j).symm.trans ((congrArg v hj).trans hc.symm))
      filter_upwards [ht.eventually_ne hc] with j hj
      exact fun he ↦ hj ((hb j).symm.trans (congrArg v he))
    have hnear (j : ℕ) : ∃ n ≥ j, ∃ k,
        leaf (b j) n k ∈ g '' Metric.ball (u j) (1 / (j + 1 : ℝ)) :=
      hsee (b j) _ Metric.isOpen_ball ((hb j).symm ▸ Metric.mem_ball_self (by positivity)) j
    choose n hn k z hz he using hnear
    have hzt : Tendsto z atTop (𝓝 (v a)) := by
      refine ht.congr_dist (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat (fun _ ↦ dist_nonneg) ?_)
      exact fun j ↦ (Metric.mem_ball'.mp (hz j)).le
    have hclosed := closed_leaves havoid (tendsto_atTop_mono hn tendsto_id) k
    obtain ⟨j, hj⟩ := hclosed.mem_of_tendsto (hg.continuousAt.tendsto.comp hzt)
      (Eventually.of_forall fun j ↦ ⟨j, (he j).symm⟩)
    rw [hv a] at hj
    contradiction
  · rintro x ⟨hx, hxr⟩
    by_contra hne
    exact hx (subset_closure ⟨hxr, hne⟩)

/-- Cantor's diagonal argument for the set of branches. -/
theorem uncountable_branches : ¬ Countable Branch := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Branch
  obtain ⟨n, hn⟩ := hf fun i ↦ f i i + 1
  exact (Nat.ne_of_lt (Nat.lt_succ_self (f n n))) (congrFun hn n)

/-- No continuous map from a metrizable space with separable fibres over the
words can lift all the compact branch sets. -/
theorem not_all_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) :
    ¬ ∀ a, ∃ L : Set Z, IsCompact L ∧ g '' L = branchSet a := by
  intro hlift
  choose L hL he using hlift
  choose v hmem hv hsee using fun a ↦ lift_point hg (hL a) (he a)
  have hsep : IsSeparable (range v) :=
    (separable_overWords hs).closure.mono (range_subset_iff.mpr hmem)
  have := discrete_lifts hg v hv hsee
  have : Countable (range v) := separableSpace_iff_countable.mp hsep.separableSpace
  have hinj : Injective v := by
    intro a b h
    exact branch.inj (base.inj ((hv a).symm.trans ((congrArg g h).trans (hv b))))
  exact uncountable_branches (rangeFactorization_injective.mpr hinj).countable

/-- In fact, even countable compact sets cannot all be lifted by such a map. -/
theorem not_countableCompactCovering [MetrizableSpace Z] (g : Z → Target)
    (hs : ∀ y, SeparableSpace (g ⁻¹' {y})) : ¬ IsCountableCompactCovering g := by
  intro h
  exact not_all_lifts h.1 (fun _ ↦ hs _) fun a ↦
    h.2.2 _ (isCompact_branchSet a) (countable_branchSet a)

/-- The Michael–Nagami question on compact-covering quotient s-images has a
negative answer. -/
theorem not_michaelNagamiQuotientSImageCompactCovering :
    ¬ MichaelNagamiQuotientSImageCompactCovering := by
  intro h
  obtain ⟨Z, t, g, hm, _, hc, hs⟩ := h Target inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, fibre_separable⟩
  exact not_countableCompactCovering g hs ⟨hc.1, hc.2.1, fun K hK _ ↦ hc.2.2 K hK⟩

/-! ## The regular version of the problem -/

/-- At a tree point, shrink the trace of the neighbourhood to a closed neighbourhood
in the tree and intersect the original set with its inverse image. All omitted points
of that inverse image are isolated leaves, so the intersection is closed. -/
instance : RegularSpace Target := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  rintro (x | ⟨a, n, k⟩) U hU
  · obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset
      (continuous_base.continuousAt.preimage_mem_nhds hU)
    have hp : project ⁻¹' C ∈ 𝓝 (base x) :=
      continuous_project.continuousAt.preimage_mem_nhds hC
    refine ⟨_, inter_mem hU hp, ?_, inter_subset_left⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro (y | ⟨b, m, l⟩) hy
    · have hyC : base y ∈ project ⁻¹' Cᶜ := fun hc ↦ hy ⟨hCU hc, hc⟩
      exact mem_of_superset ((hCc.isOpen_compl.preimage continuous_project).mem_nhds hyC)
        (fun _ hz hz' ↦ hz hz'.2)
    · exact mem_of_superset ((clopen_leaf b m l).isOpen.mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · have hc := clopen_leaf a n k
    exact ⟨_, hc.isOpen.mem_nhds rfl, hc.isClosed, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

/-- Each two-point fibre is compact. -/
theorem compact_fibre (y : Target) : IsCompact (glue ⁻¹' {y}) := by
  rw [fibre]
  exact isCompact_singleton.insert _

open Opit2Ch57To70

/-- Lin's Question 2(b) (TBE-OP-3079) has a negative answer even for two-point fibres. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringSImage :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringSImage := by
  intro h
  obtain ⟨Z, t, g, hm, hc, hs⟩ := h Target inferInstance inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, compact_fibre⟩
  exact not_all_lifts hc.1 (fun _ ↦ hs _) fun a ↦ hc.2.2 _ (isCompact_branchSet a)

/-- Lin's Question 2(a) (TBE-OP-3078) also fails since compact metrizable fibres are separable. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringCompact :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringCompact := by
  intro h
  apply not_linRegularQuotientCompactImageIsCompactCoveringSImage
  intro Y t hr h₂ hq
  obtain ⟨Z, tz, g, hm, hc, hf⟩ := h Y hr h₂ hq
  exact ⟨Z, tz, g, hm, hc, fun y ↦ (hf y).isSeparable.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.Op0419
