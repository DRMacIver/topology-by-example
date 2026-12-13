/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Brian's stack of Bernstein sets

We colour the real line with countably many colours so that each colour meets every
uncountable closed set. In the stack topology, neighbourhoods only need to contain
nearby points of strictly lower colour. See Will Brian's MathOverflow answer 416752.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Cardinal Set Topology Filter TopologicalSpace

namespace TopologyByExample.BrianStack

private abbrev Target := {s : Set ℝ // IsClosed s ∧ ¬s.Countable}

private theorem target_size (s : Target) : #s.val = 𝔠 := by
  obtain ⟨f, hsub, _, hi⟩ := s.property.1.exists_nat_bool_injection_of_not_countable s.property.2
  apply le_antisymm ((mk_set_le _).trans_eq mk_real)
  have h := mk_le_mk_of_subset hsub
  rwa [mk_range_eq f hi, ← power_def, mk_bool, mk_nat, two_power_aleph0] at h

private theorem target_bound : #(Target × ℕ) ≤ 𝔠 := by
  obtain ⟨B, hBc, _, hB⟩ := exists_countable_basis ℝ
  let : Countable B := hBc.to_subtype
  let code : Target → Set B := fun s ↦ {b | (b : Set ℝ) ⊆ s.valᶜ}
  have hi : Function.Injective code := by
    intro s t he
    apply Subtype.ext
    apply compl_injective
    apply hB.eq_of_forall_subset_iff s.property.1.isOpen_compl t.property.1.isOpen_compl
    exact fun U hU ↦ Set.ext_iff.mp he ⟨U, hU⟩
  have h : #Target ≤ 𝔠 := calc
    #Target ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0
  simp only [mk_prod, mk_nat, lift_id]
  exact (mul_le_mul' h aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum)

open BernsteinRecursion in
private theorem exists_level : ∃ f : ℝ → ℕ, ∀ s : Target, ∀ n, ∃ x ∈ s.val, f x = n := by
  let : Nonempty Target := ⟨⟨univ, isClosed_univ, not_countable_univ⟩⟩
  obtain ⟨e⟩ := (le_def _ _).1 (target_bound.trans_eq cardinal_index.symm)
  let g := Function.invFun e
  have hg : ∀ p, g (e p) = p := Function.leftInverse_invFun e.injective
  let C : Index → Set ℝ := fun a ↦ (g a).1.val
  have hC : ∀ a, #(C a) = 𝔠 := fun a ↦ target_size (g a).1
  let p : Index → ℝ := fun a ↦ (pairs C hC a).1
  refine ⟨Function.extend p (fun a ↦ (g a).2) (fun _ ↦ 0), fun s n ↦ ⟨p (e (s, n)), ?_, ?_⟩⟩
  · simpa only [C, hg] using (pairs_spec C hC (e (s, n))).1
  · rw [(show Function.Injective p from first_injective C hC).extend_apply, hg]

/-- The rank of a point in a countable partition of the line into Bernstein sets. -/
def level : ℝ → ℕ := exists_level.choose

/-- Every level meets every uncountable closed set. -/
theorem meets {s : Set ℝ} (hs : IsClosed s) (hu : ¬s.Countable) (n : ℕ) :
    ∃ x ∈ s, level x = n :=
  exists_level.choose_spec ⟨s, hs, hu⟩ n

/-- The real line with Brian's topology. -/
structure Space where
  /-- The underlying real coordinate. -/
  val : ℝ

/-- A basic neighbourhood, parameterised by an ordinary open set. -/
def basic (x : Space) (U : Set ℝ) : Set Space :=
  {y | y = x ∨ y.val ∈ U ∧ level y.val < level x.val}

instance : TopologicalSpace Space where
  IsOpen s := ∀ x ∈ s, ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ basic x U ⊆ s
  isOpen_univ x _ := ⟨univ, isOpen_univ, mem_univ _, subset_univ _⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, ho, hxU, hu⟩ := hs x hx.1
    obtain ⟨V, hp, hxV, hv⟩ := ht x hx.2
    refine ⟨U ∩ V, ho.inter hp, ⟨hxU, hxV⟩, ?_⟩
    rintro y (rfl | ⟨⟨hy, hz⟩, h⟩)
    · exact hx
    · exact ⟨hu (.inr ⟨hy, h⟩), hv (.inr ⟨hz, h⟩)⟩
  isOpen_sUnion s hs x hx := by
    obtain ⟨t, ht, hx⟩ := mem_sUnion.mp hx
    obtain ⟨U, ho, hxU, hu⟩ := hs t ht x hx
    exact ⟨U, ho, hxU, hu.trans (subset_sUnion_of_mem ht)⟩

/-- Basic neighbourhoods are open by transitivity of the rank inequality. -/
theorem isOpen_basic (x : Space) {U : Set ℝ} (ho : IsOpen U) (hx : x.val ∈ U) :
    IsOpen (basic x U) := by
  rintro y (rfl | ⟨hy, hyx⟩)
  · exact ⟨U, ho, hx, Subset.rfl⟩
  refine ⟨U, ho, hy, ?_⟩
  rintro z (rfl | ⟨hz, hzy⟩)
  · exact .inr ⟨hy, hyx⟩
  · exact .inr ⟨hz, hzy.trans hyx⟩

/-- The real coordinate is continuous. -/
theorem continuous_val : Continuous Space.val := by
  apply continuous_def.mpr
  intro U ho x hx
  refine ⟨U, ho, hx, ?_⟩
  rintro y (rfl | ⟨hy, _⟩)
  · exact hx
  · exact hy

/-- There are continuum many points. -/
theorem cardinality : #Space = 𝔠 :=
  (mk_congr (show Space ≃ ℝ from ⟨Space.val, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩)).trans mk_real

/-- The real coordinate is unbounded. -/
theorem not_pseudocompact : ¬PseudocompactSpace Space := by
  intro h
  obtain ⟨M, hM⟩ := (h.bddAbove_and_bddBelow_range ⟨Space.val, continuous_val⟩).1
  exact (lt_add_one M).not_ge (hM ⟨⟨M + 1⟩, rfl⟩)

instance : Nontrivial Space := ⟨⟨⟨0⟩, ⟨1⟩, fun h ↦ zero_ne_one (congrArg Space.val h)⟩⟩

/-- The real coordinate determines the point. -/
theorem val_injective : Function.Injective Space.val := by
  rintro ⟨x⟩ ⟨y⟩ h
  exact congrArg Space.mk h

/-- The Euclidean topology is a metrizable compression. -/
theorem submetrizable : SubmetrizableSpace Space := by
  refine ⟨TopologicalSpace.induced Space.val inferInstance,
    continuous_iff_le_induced.1 continuous_val, ?_⟩
  let : TopologicalSpace Space := TopologicalSpace.induced Space.val inferInstance
  exact (show IsEmbedding Space.val from ⟨⟨rfl⟩, val_injective⟩).metrizableSpace

/-- Euclidean balls of radii tending to zero give a countable basis at each point. -/
theorem first_countable : FirstCountableTopology Space := by
  constructor
  intro x
  let B : ℕ → Set ℝ := fun n ↦ Metric.ball x.val (1 / (n + 1 : ℝ))
  suffices (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ basic x (B n)) from
    this.isCountablyGenerated
  constructor
  intro s
  constructor
  · intro hs
    obtain ⟨t, ht, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨U, hu, hxU, hsub⟩ := ho x hx
    obtain ⟨n, hn, hnU⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hu.mem_nhds hxU)
    refine ⟨n, hn, fun y hy ↦ ht (hsub ?_)⟩
    exact hy.imp_right fun h ↦ ⟨hnU h.1, h.2⟩
  · rintro ⟨n, _, hn⟩
    have hx : x.val ∈ B n := Metric.mem_ball_self (by positivity)
    exact mem_of_superset ((isOpen_basic x Metric.isOpen_ball hx).mem_nhds (.inl rfl)) hn

/-- Any point of minimum rank in a subset is isolated in it. -/
theorem scattered : ScatteredSpace Space := by
  rw [scatteredSpace_iff_exists_isolated]
  intro s hs
  obtain ⟨x, hx, hmin⟩ :=
    (wellFounded_lt.onFun (f := fun x : Space ↦ level x.val)).has_min s hs
  refine ⟨x, hx, basic x univ, (isOpen_basic x isOpen_univ (mem_univ _)).mem_nhds (.inl rfl), ?_⟩
  rintro y ⟨hy, hys⟩
  exact hy.resolve_right fun h ↦ hmin y hys h.2

/-- For each rank, neighbourhoods one rank higher cover all but countably many points.
Label each of these neighbourhoods by an ordinary open set, then use second countability. -/
theorem lindelof : LindelofSpace Space := by
  classical
  constructor
  rw [isLindelof_iff_countable_subcover]
  intro ι U ho hcover
  choose i hi using fun x : Space ↦ mem_iUnion.mp (hcover (mem_univ x))
  choose V hV hxV hsub using fun x : Space ↦ ho (i x) x (hi x)
  have step (n : ℕ) : ∃ t : Set ι, t.Countable ∧
      ∀ x : Space, level x.val = n → ∃ j ∈ t, x ∈ U j := by
    let L := {x : Space // level x.val = n + 1}
    let W : L → Set ℝ := fun x ↦ V x.val
    have hW : ∀ x, IsOpen (W x) := fun x ↦ hV x.val
    obtain ⟨a, ha, he⟩ := eq_open_union_countable W hW
    have hc : (⋃ x, W x)ᶜ.Countable := by
      by_contra h
      obtain ⟨r, hr, hn⟩ := meets (isOpen_iUnion hW).isClosed_compl h (n + 1)
      exact hr (mem_iUnion.mpr ⟨⟨⟨r⟩, hn⟩, hxV ⟨r⟩⟩)
    refine ⟨(fun x : L ↦ i x.val) '' a ∪ (fun r ↦ i ⟨r⟩) '' (⋃ x, W x)ᶜ,
      (ha.image _).union (hc.image _), ?_⟩
    intro x hx
    by_cases h : x.val ∈ ⋃ y, W y
    · rw [← he] at h
      obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp h
      refine ⟨i y.val, .inl ⟨y, hy, rfl⟩, hsub y.val (.inr ⟨hxy, ?_⟩)⟩
      rw [hx, y.property]
      exact Nat.lt_succ_self n
    · exact ⟨i x, .inr ⟨x.val, h, rfl⟩, hi x⟩
  choose t ht h using step
  refine ⟨⋃ n, t n, countable_iUnion ht, ?_⟩
  intro x _
  obtain ⟨j, hj, hx⟩ := h (level x.val) x rfl
  exact mem_iUnion₂.mpr ⟨j, mem_iUnion.mpr ⟨_, hj⟩, hx⟩

end TopologyByExample.BrianStack
