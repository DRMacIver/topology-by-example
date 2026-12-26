/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import TopologyByExample.Cardinals.StandardQualitative
import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.TinyBundle071
import Mathlib.Topology.TietzeExtension

/-!
# Countably compact groups with Lindelöf pointwise function space

For the Lindelöf cases of Problems 9.8.5 and 9.8.6 of Arhangel'skii and Tkachenko,
the key is to pass the hypothesis on the function space to a closed separable
subgroup. We show directly that every continuous real function on a separable
countably compact subgroup factors through countably many ambient coordinates.
Tietze extension then gives surjectivity of the restriction map.

The reduction to closures of countably generated subgroups parallels Deklan Webster's
argument for sequential groups in the module SequentialGroupClosures.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.CpGroupClosures

open ArhangelskiiTkachenkoGroups2

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem test (K : Subgroup G) (f : K → ℝ) (hf : Continuous f) (c : K) (n : ℕ) :
    ∃ u : G → I, Continuous u ∧ u 1 = 0 ∧ ∀ d : K, u d = 0 →
      dist (f (c * d)) (f c) < 1 / (n + 1 : ℝ) := by
  have : CompletelyRegularSpace G :=
    CompletelyRegularSpace.of_exists_uniformSpace ⟨IsTopologicalGroup.rightUniformSpace G, rfl⟩
  let V := (fun d : K ↦ f (c * d)) ⁻¹' Metric.ball (f c) (1 / (n + 1 : ℝ))
  have ho : IsOpen V := Metric.isOpen_ball.preimage (hf.comp (continuous_const.mul continuous_id))
  have h1 : (1 : K) ∈ V := by
    change f (c * 1) ∈ Metric.ball (f c) _
    rw [mul_one]
    exact Metric.mem_ball_self Nat.one_div_pos_of_nat
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have hU : (1 : G) ∈ U := by rw [← he] at h1; exact h1
  obtain ⟨u, hc, hz, hout⟩ := CompletelyRegularSpace.completely_regular_isOpen 1 U hu hU
  refine ⟨u, hc, hz, fun d hd ↦ ?_⟩
  have hm : (d : G) ∈ U := by
    by_contra h
    exact zero_ne_one (hd.symm.trans (hout h))
  apply Metric.mem_ball.mp
  change d ∈ V
  rw [← he]
  exact hm

/-- On a separable subgroup, countably many translated tests suffice to identify a
continuous function's fibres. -/
private theorem coordinates (K : Subgroup G) [SeparableSpace K] (f : K → ℝ)
    (hf : Continuous f) :
    ∃ p : G → (ℕ × ℕ × ℕ → I), Continuous p ∧ ∀ x y : K, p x = p y → f x = f y := by
  let c := denseSeq K
  have hd : DenseRange c := denseRange_denseSeq K
  choose u hu hz hs using fun i n : ℕ ↦ test K f hf (c i) n
  let p (x : G) (j : ℕ × ℕ × ℕ) := u j.1 j.2.1 ((c j.2.2 : G)⁻¹ * x)
  refine ⟨p, continuous_pi fun j ↦ (hu _ _).comp (continuous_const.mul continuous_id), ?_⟩
  intro x y he
  have hzero (i n : ℕ) : u i n ((x⁻¹ * y : K) : G) = 0 := by
    let a (z t : K) := u i n ((t : G)⁻¹ * (z : G))
    have ha (z : K) : Continuous (a z) :=
      (hu i n).comp (continuous_subtypeVal.inv.mul continuous_const)
    have hxy : a x = a y := hd.equalizer (ha x) (ha y)
      (funext fun j ↦ congrFun he (i, n, j))
    have eq := congrFun hxy x
    change u i n ((x : G)⁻¹ * (x : G)) = u i n ((x : G)⁻¹ * (y : G)) at eq
    rw [inv_mul_cancel, hz] at eq
    exact eq.symm
  have hinv : (fun z : K ↦ f (z * (x⁻¹ * y))) = f := by
    refine hd.equalizer (hf.comp (continuous_id.mul continuous_const)) hf ?_
    funext i
    change f (c i * (x⁻¹ * y)) = f (c i)
    by_contra hne
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    exact (hs i n _ (hzero i n)).not_ge hn.le
  simpa only [mul_inv_cancel_left] using (congrFun hinv x).symm

/-- A separable countably compact subgroup is C-embedded in its ambient group. -/
theorem extends_from_subgroup (K : Subgroup G) [SeparableSpace K] [CountablyCompactSpace K]
    (f : K → ℝ) (hf : Continuous f) :
    ∃ g : G → ℝ, Continuous g ∧ ∀ x : K, g x = f x := by
  obtain ⟨p, hp, he⟩ := coordinates K f hf
  let q (x : K) := p x
  have hq : Continuous q := hp.comp continuous_subtypeVal
  have closed : IsClosed (range q) := by
    rw [← image_univ]
    exact (isClosed_univ.isCountablyCompact.image hq).isCompact.isClosed
  let r := rangeFactorization q
  have hr : IsClosedMap r := fun _ ht ↦
    (ht.isCountablyCompact.image hq.rangeFactorization).isCompact.isClosed
  have sur : Function.Surjective r := rangeFactorization_surjective
  let v := f ∘ Function.surjInv sur
  have hv : v ∘ r = f := by
    funext x
    exact he _ _ (congrArg Subtype.val (Function.surjInv_eq sur (r x)))
  have cv : Continuous v := (hr.isQuotientMap hq.rangeFactorization sur).continuous_iff.mpr
    (hv.symm ▸ hf)
  obtain ⟨w, hw⟩ := ContinuousMap.exists_extension' closed.isClosedEmbedding_subtypeVal
    (⟨v, cv⟩ : C(range q, ℝ))
  refine ⟨w ∘ p, w.continuous.comp hp, fun x ↦ ?_⟩
  exact (congrFun hw (r x)).trans (congrFun hv x)

private theorem lindelof_restriction (K : Subgroup G) [SeparableSpace K]
    [CountablyCompactSpace K] [LindelofSpace (CpSpace G)] : LindelofSpace (CpSpace K) := by
  let r (g : CpSpace G) : CpSpace K := ⟨g.val ∘ Subtype.val, g.property.comp continuous_subtypeVal⟩
  have hr : Continuous r := by
    apply Continuous.subtype_mk
    exact continuous_pi fun x ↦ (continuous_apply (x : G)).comp continuous_subtypeVal
  apply LindelofSpace.of_continuous_surjective hr
  intro f
  obtain ⟨g, hg, he⟩ := extends_from_subgroup K f.val f.property
  exact ⟨⟨g, hg⟩, Subtype.ext (funext he)⟩

omit [Group G] [IsTopologicalGroup G] in
/-- A separable countably compact Hausdorff space with countable networks on
closures of countable sets is metrizable. -/
theorem metrizable_of_separable_monolithic [T2Space G] [SeparableSpace G]
    [CountablyCompactSpace G] (h : IsAlephZeroMonolithic G) : MetrizableSpace G := by
  obtain ⟨D, hd, hD⟩ := exists_countable_dense G
  have hn := h D hd
  rw [hD.closure_eq] at hn
  obtain ⟨N, hc, hb⟩ := hn
  have : CountableNetwork (univ : Set G) := ⟨N, hc, fun x U hu hx ↦ hb U hu x hx⟩
  have : CountableNetwork G :=
    CountableNetwork.of_isInducing (Homeomorph.Set.univ G).symm.isInducing
  have : HereditarilyLindelofSpace G := CountableNetwork.hereditarilyLindelof
  have : CompactSpace G := LindelofSpace.compactSpace
  have : SecondCountableTopology G := Cardinals.Standard.secondCountable_of_compact
  exact metrizableSpace_of_t3_secondCountable G

/-- The Lindelöf cases TBE-OP-2797 and TBE-OP-2379 have the same answer. -/
theorem lindelof_iff :
    CountablyCompactGroupLindelofCpAlephZeroMonolithic ↔
      SeparableCountablyCompactGroupLindelofCpMetrizable := by
  constructor
  · intro L G _ _ ht hs hd hc hp
    exact metrizable_of_separable_monolithic (L G ht hs hc hp)
  intro M G _ _ ht hs hc hp A hA
  let H := Subgroup.closure A
  let K := H.topologicalClosure
  have : Countable H := (SatD.countable_closure_subgroup hA).to_subtype
  have : SeparableSpace K :=
    ((denseRange_inclusion_iff (subset_closure (s := (H : Set G)))).2
      Subset.rfl).separableSpace (continuous_inclusion _)
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    H.isClosed_topologicalClosure.isCountablyCompact
  have : MetrizableSpace K :=
    M K inferInstance inferInstance inferInstance inferInstance (lindelof_restriction K)
  let := pseudoMetrizableSpaceUniformity K
  have := pseudoMetrizableSpaceUniformity_countably_generated K
  have : SecondCountableTopology K := UniformSpace.secondCountable_of_separable K
  have hsub : closure A ⊆ (K : Set G) := closure_mono Subgroup.subset_closure
  have : SecondCountableTopology (closure A) :=
    (IsEmbedding.inclusion hsub).secondCountableTopology
  exact ⟨countableBasis _, countable_countableBasis _,
    fun _ ho _ hx ↦ (isBasis_countableBasis _).exists_subset_of_mem_open hx ho⟩

end TopologyByExample.OpenProblems.Solutions.CpGroupClosures
