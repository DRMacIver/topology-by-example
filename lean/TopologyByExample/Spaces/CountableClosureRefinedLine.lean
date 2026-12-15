/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# An anticompact hereditarily separable space of size continuum

Refine the topology of the real line by declaring open the sets `U \ C` with `U` open and `C` a
countable set whose closure is countable. These sets form a base of a finer topology.

* Every countable set with countable closure is closed. An infinite compact set is compact in the
  real line, so it contains a sequence of distinct points converging to one of its points; the
  range of such a sequence has countable closure, so all its subsets are closed, and it is an
  infinite compact discrete set, which is absurd. Hence compact sets are finite.
* Every subspace `Y` is separable: the points of `Y` having a rational interval around them that
  meets `Y` in a countable set form a countable set `Y₀`; add a countable subset `D` of `Y \ Y₀`
  dense in it for the usual topology. A basic set `U \ C` meeting `Y` at a point outside `Y₀`
  contains a rational interval meeting `Y` uncountably, hence a point of `Y \ Y₀` outside the
  closure of `C`, so it meets `D`.

The space has the cardinality of the continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureRefinedLine

/-- The underlying set: the real numbers. -/
def Space : Type := ℝ

/-- The identity map to the real line. -/
def toReal (x : Space) : ℝ := x

/-- The identity map from the real line. -/
def ofReal (x : ℝ) : Space := x

/-- The basic open sets `U \ C`, `U` open, `C` countable with countable closure. -/
def basis : Set (Set Space) :=
  {s | ∃ U C : Set ℝ, IsOpen U ∧ C.Countable ∧ (closure C).Countable ∧ s = toReal ⁻¹' (U \ C)}

/-- The refined topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a base. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ _ ⟨U', C', hU', hC', hcC', rfl⟩ x hx
    refine ⟨_, ⟨U ∩ U', C ∪ C', hU.inter hU', hC.union hC', ?_, rfl⟩, ?_, ?_⟩
    · rw [closure_union]; exact hcC.union hcC'
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h => h.elim hx.1.2 hx.2.2⟩
    · exact fun y hy => ⟨⟨hy.1.1, fun h => hy.2 (Or.inl h)⟩, ⟨hy.1.2, fun h => hy.2 (Or.inr h)⟩⟩
  · exact sUnion_eq_univ_iff.2 fun x => ⟨_, ⟨univ, ∅, isOpen_univ, countable_empty,
      by simp, rfl⟩, by simp⟩

/-- A basic set is open. -/
theorem isOpen_basic {U C : Set ℝ} (hU : IsOpen U) (hC : C.Countable)
    (hcC : (closure C).Countable) :
    IsOpen (toReal ⁻¹' (U \ C)) :=
  isTopologicalBasis.isOpen ⟨U, C, hU, hC, hcC, rfl⟩

/-- The refined topology is finer than the usual one. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU => by
    simpa using isOpen_basic hU countable_empty (by simp)

/-- A countable set with countable closure is closed. -/
theorem isClosed_of_countable {C : Set ℝ} (hC : C.Countable) (hcC : (closure C).Countable) :
    IsClosed (toReal ⁻¹' C) := by
  rw [← isOpen_compl_iff, ← preimage_compl, compl_eq_univ_sdiff]
  exact isOpen_basic isOpen_univ hC hcC

/-- Compact sets of the refined topology are finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK => ?_⟩
  by_contra hinf
  have hK' : IsCompact (toReal '' K) := hK.image continuous_toReal
  have hinf' : (toReal '' K).Infinite := Set.Infinite.image (fun _ _ _ _ h => h) hinf
  obtain ⟨x, -, hx⟩ := hinf'.exists_accPt_of_subset_isCompact hK' subset_rfl
  have hxc : x ∈ closure (toReal '' K \ {x}) :=
    mem_closure_iff_clusterPt.2 (accPt_principal_iff_clusterPt.1 hx)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hxc
  have hrinf : (range u).Infinite := by
    intro hfin
    have hn : (range u)ᶜ ∈ 𝓝 x := hfin.isClosed.isOpen_compl.mem_nhds fun ⟨n, hn⟩ =>
      (hu n).2 hn
    obtain ⟨n, hn⟩ := (hlim.eventually hn).exists
    exact hn ⟨n, rfl⟩
  have hlim' : Tendsto u cofinite (𝓝 x) := Nat.cofinite_eq_atTop ▸ hlim
  have hcl : closure (range u) ⊆ insert x (range u) :=
    hlim'.isCompact_insert_range_of_cofinite.isClosed.closure_subset_iff.2 (subset_insert _ _)
  have hccl : ∀ F ⊆ range u, (closure F).Countable := fun F hF =>
    ((countable_range u).insert x).mono ((closure_mono hF).trans hcl)
  let E : Set Space := toReal ⁻¹' range u
  have hEK : E ⊆ K := by
    rintro y ⟨n, hn⟩
    obtain ⟨z, hz, hzn⟩ := (hu n).1
    have : z = y := hzn.trans hn
    exact this ▸ hz
  have hEc : IsCompact E :=
    hK.of_isClosed_subset (isClosed_of_countable (countable_range u) (hccl _ subset_rfl)) hEK
  have hEd : DiscreteTopology E := by
    refine discreteTopology_iff_isOpen_singleton.2 fun e => ?_
    have he : ({e} : Set E) =
        Subtype.val ⁻¹' (toReal ⁻¹' (range u \ {toReal e.val}))ᶜ := by
      ext y
      constructor
      · rintro rfl h
        exact h.2 rfl
      · intro h
        by_contra hne
        exact h ⟨y.property, fun h' => hne (Subtype.ext h')⟩
    rw [he]
    exact (isClosed_of_countable ((countable_range u).mono sdiff_subset)
      (hccl _ sdiff_subset)).isOpen_compl.preimage continuous_subtypeVal
  exact hrinf (((hEc.finite ⟨hEd⟩).image toReal).subset fun r hr => ⟨ofReal r, hr, rfl⟩)


/-- Every subspace of the refined line is separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  refine ⟨fun Y => ?_⟩
  let Z : Set ℝ := ofReal ⁻¹' Y
  let Y₀ : Set ℝ := {y ∈ Z | ∃ a b : ℚ, (a : ℝ) < y ∧ y < b ∧ (Z ∩ Ioo (a : ℝ) b).Countable}
  have hY₀ : Y₀.Countable := by
    have : Y₀ ⊆ ⋃ p ∈ {p : ℚ × ℚ | (Z ∩ Ioo (p.1 : ℝ) p.2).Countable}, Z ∩ Ioo (p.1 : ℝ) p.2 := by
      rintro y ⟨hy, a, b, hay, hyb, hc⟩
      exact mem_biUnion (x := (a, b)) hc ⟨hy, hay, hyb⟩
    exact (Set.Countable.biUnion (to_countable _) fun p hp => hp).mono this
  obtain ⟨D₁, hD₁sub, hD₁c, hD₁d⟩ :=
    (IsSeparable.of_separableSpace (Z \ Y₀)).exists_countable_dense_subset
  let D : Set ℝ := Y₀ ∪ D₁
  have hDZ : D ⊆ Z := union_subset (fun y hy => hy.1) (hD₁sub.trans sdiff_subset)
  have hDc : D.Countable := hY₀.union hD₁c
  have key : ∀ y ∈ Z, ofReal y ∈ closure (toReal ⁻¹' D) := by
    intro y hy
    rw [isTopologicalBasis.mem_closure_iff]
    rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ ⟨hyU, hyC⟩
    by_cases hy₀ : y ∈ Y₀
    · exact ⟨ofReal y, ⟨hyU, hyC⟩, Or.inl hy₀⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU y hyU
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show y - ε < y by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show y < y + ε by linarith)
    have hIU : Ioo (a : ℝ) b ⊆ U := fun z hz => hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [hz.1, hz.2])
    have hunc : ¬ (Z ∩ Ioo (a : ℝ) b).Countable := fun h => hy₀ ⟨hy, a, b, ha₂, hb₁, h⟩
    obtain ⟨w, hw⟩ : ((Z ∩ Ioo (a : ℝ) b) \ (Y₀ ∪ closure C)).Nonempty := by
      by_contra h
      refine hunc ((hY₀.union hcC).mono fun v hv => ?_)
      by_contra hv'
      exact h ⟨v, hv, hv'⟩
    have hwcl : w ∈ closure D₁ := hD₁d ⟨hw.1.1, fun h => hw.2 (Or.inl h)⟩
    obtain ⟨z, hzV, hzD⟩ := mem_closure_iff.1 hwcl (Ioo (a : ℝ) b \ closure C)
      (isOpen_Ioo.sdiff isClosed_closure) ⟨hw.1.2, fun h => hw.2 (Or.inr h)⟩
    exact ⟨ofReal z, ⟨hIU hzV.1, fun h => hzV.2 (subset_closure h)⟩, Or.inr hzD⟩
  refine ⟨⟨Subtype.val ⁻¹' (toReal ⁻¹' D),
    hDc.preimage (f := fun y : Y => toReal y.val) fun _ _ h => Subtype.ext h, ?_⟩⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro y
  refine closure_mono (fun d (hd : toReal d ∈ D) => ?_) (key _ y.property)
  exact ⟨⟨d, hDZ hd⟩, hd, rfl⟩

end TopologyByExample.CountableClosureRefinedLine
