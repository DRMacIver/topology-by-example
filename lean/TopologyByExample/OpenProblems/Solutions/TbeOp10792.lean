/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import Mathlib.Topology.Algebra.Module.LocallyConvex

/-!
# A locally connected submetrizable space without countable tightness (TBE-OP-10792)

Let `V = (List Bool → ℝ) × ((ℕ → Bool) → ℝ)` with the product topology, and let `X ⊆ V` be the set
of pairs `(g, h)` such that, for every branch `s : ℕ → Bool` of the binary tree, `g` converges to
`h s` along the prefixes of `s`. Then:

* `X` is convex, so it is locally (path) connected;
* the first projection is a continuous injection of `X` into the metrizable space
  `List Bool → ℝ` (limits are unique), so `X` is submetrizable;
* the point `0` lies in the closure of the set `A` of those `(g, h) ∈ X` with `h s = 1` for all
  but finitely many branches `s`, since the branches of the tree are almost disjoint; but any
  countable subset of `A` has `h s = 1` throughout at a common branch `s`, so `0` is not in its
  closure. Hence `X` does not have countable tightness.

The suggested witness, the cube `[0,1]^{ω₁}`, is compact and not metrizable, so it is not
submetrizable; this file uses the space above instead.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10792

attribute [local instance] Classical.propDecidable

/-- The prefix of length `n` of a branch `s` of the binary tree. -/
def pre (s : ℕ → Bool) (n : ℕ) : List Bool := (List.range n).map s

/-- Equal prefixes have equal lengths and come from branches agreeing below that length. -/
theorem preEq {s t : ℕ → Bool} {n m : ℕ} (h : pre s n = pre t m) :
    n = m ∧ ∀ i < n, s i = t i := by
  have hl := congrArg List.length h
  simp only [pre, List.length_map, List.length_range] at hl
  subst hl
  refine ⟨rfl, fun i hi => ?_⟩
  exact (List.map_inj_left.1 h) i (List.mem_range.2 hi)

/-- A branch meets a finite set of nodes only finitely often. -/
theorem finitePreMem (s : ℕ → Bool) (I : Finset (List Bool)) :
    {n | pre s n ∈ I}.Finite := by
  refine (I.finite_toSet).preimage ?_
  intro a _ b _ h
  exact (preEq h).1

/-- Two distinct branches share only finitely many nodes. -/
theorem finitePreCommon {s t : ℕ → Bool} (hst : s ≠ t) :
    {n | pre s n ∈ range (pre t)}.Finite := by
  obtain ⟨k, hk⟩ := Function.ne_iff.1 hst
  refine (finite_Iic k).subset ?_
  rintro n ⟨m, hm⟩
  by_contra hn
  simp only [mem_Iic, not_le] at hn
  exact hk ((preEq hm.symm).2 k ((preEq hm.symm).1 ▸ hn))

/-- The ambient product space. -/
abbrev V : Type := (List Bool → ℝ) × ((ℕ → Bool) → ℝ)

/-- The pairs `(g, h)` with `g` converging to `h s` along every branch `s`. -/
def carrier : Set V :=
  {p | ∀ s, Tendsto (fun n => p.1 (pre s n)) atTop (𝓝 (p.2 s))}

/-- The witness space. -/
abbrev Space : Type := carrier

/-- The carrier is convex. -/
theorem convexCarrier : Convex ℝ carrier := by
  intro p hp q hq a b _ _ _ s
  have := ((hp s).const_smul a).add ((hq s).const_smul b)
  simpa using this

/-- The witness is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace Space := by
  have := convexCarrier.locallyPathConnectedSpace
  infer_instance

/-- The witness is submetrizable. -/
theorem submetrizable : SubmetrizableSpace Space := by
  let φ : Space → (List Bool → ℝ) := fun p => (p : V).1
  have hinj : Function.Injective φ := by
    intro p q h
    apply Subtype.ext
    refine Prod.ext h (funext fun s => ?_)
    have hq := q.property s
    have hp := p.property s
    simp only [φ] at h
    rw [h] at hp
    exact tendsto_nhds_unique hp hq
  have hφ : Continuous φ := continuous_fst.comp continuous_subtypeVal
  refine ⟨⟨TopologicalSpace.induced φ inferInstance, continuous_iff_le_induced.1 hφ, ?_⟩⟩
  exact @Topology.IsEmbedding.metrizableSpace _ _ (TopologicalSpace.induced φ inferInstance) _ _
    φ (hinj.isEmbedding_induced)

/-- The zero point. -/
def zero : Space := ⟨0, fun _ => tendsto_const_nhds⟩

/-- The set of points `(g, h)` with `h s = 1` for all but finitely many branches `s`. -/
def bigA : Set Space := {p | {s | (p : V).2 s ≠ 1}.Finite}

/-- The nodes on which the approximant `approx I J` vanishes. -/
def zeroSet (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) : Set (List Bool) :=
  (I : Set (List Bool)) ∪ ⋃ t ∈ J, range (pre t)

/-- The approximant of `zero` that vanishes on the nodes `I` and branches `J`. -/
noncomputable def approxV (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) : V :=
  ((zeroSet I J)ᶜ.indicator 1, ((J : Set (ℕ → Bool))ᶜ).indicator 1)

/-- The approximants lie in the carrier. -/
theorem approxMem (I : Finset (List Bool)) (J : Finset (ℕ → Bool)) :
    approxV I J ∈ carrier := by
  intro s
  by_cases hs : s ∈ J
  · have h2 : (approxV I J).2 s = 0 := indicator_of_notMem (by simpa using hs) _
    rw [h2]
    refine tendsto_const_nhds.congr fun n => ?_
    refine (indicator_of_notMem ?_ _).symm
    simp only [mem_compl_iff, not_not]
    exact Or.inr (mem_biUnion hs ⟨n, rfl⟩)
  · have h2 : (approxV I J).2 s = 1 := indicator_of_mem (by simpa using hs) _
    rw [h2]
    have hfin : {n | pre s n ∈ zeroSet I J}.Finite := by
      have : {n | pre s n ∈ zeroSet I J} ⊆
          {n | pre s n ∈ I} ∪ ⋃ t ∈ J, {n | pre s n ∈ range (pre t)} := by
        intro n hn
        rcases hn with hn | hn
        · exact Or.inl hn
        · right
          simpa using hn
      refine (Set.Finite.subset ?_ this)
      refine (finitePreMem s I).union ?_
      exact J.finite_toSet.biUnion fun t ht => finitePreCommon fun h => hs (h ▸ ht)
    refine tendsto_const_nhds.congr' ?_
    have hev : ∀ᶠ n in atTop, pre s n ∉ zeroSet I J := by
      rw [← Nat.cofinite_eq_atTop]
      exact hfin.eventually_cofinite_notMem
    filter_upwards [hev] with n hn
    exact (indicator_of_mem (show pre s n ∈ (zeroSet I J)ᶜ from hn) (1 : List Bool → ℝ)).symm

/-- The approximant as a point of the witness. -/
noncomputable def approx (IJ : Finset (List Bool) × Finset (ℕ → Bool)) : Space :=
  ⟨approxV IJ.1 IJ.2, approxMem IJ.1 IJ.2⟩

/-- The approximants lie in `bigA`. -/
theorem approxMemA (IJ : Finset (List Bool) × Finset (ℕ → Bool)) : approx IJ ∈ bigA := by
  refine (IJ.2.finite_toSet).subset fun s hs => ?_
  by_contra h
  exact hs (indicator_of_mem (by simpa using h) _)

/-- The approximants converge to `zero`. -/
theorem tendstoApprox : Tendsto approx atTop (𝓝 zero) := by
  rw [tendsto_subtype_rng]
  refine Tendsto.prodMk_nhds ?_ ?_
  · rw [tendsto_pi_nhds]
    intro w
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop (({w}, ∅) : Finset (List Bool) × Finset (ℕ → Bool))]
      with IJ hIJ
    have hw : w ∈ IJ.1 := hIJ.1 (Finset.mem_singleton_self w)
    refine (indicator_of_notMem ?_ _).symm
    simp only [mem_compl_iff, not_not]
    exact Or.inl hw
  · rw [tendsto_pi_nhds]
    intro s
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ((∅, {s}) : Finset (List Bool) × Finset (ℕ → Bool))]
      with IJ hIJ
    have hs : s ∈ IJ.2 := hIJ.2 (Finset.mem_singleton_self s)
    exact (indicator_of_notMem (by simpa using hs) _).symm

/-- The witness does not have countable tightness. -/
theorem notCountablyTight : ¬ CountablyTightSpace Space := by
  intro hT
  have hcl : zero ∈ closure bigA :=
    mem_closure_of_tendsto tendstoApprox (Eventually.of_forall approxMemA)
  obtain ⟨C, hCA, hCc, hzC⟩ := hT.out bigA zero hcl
  have hE : (⋃ p ∈ C, {s | (p : V).2 s ≠ 1}).Countable :=
    hCc.biUnion fun p hp => (hCA hp).countable
  obtain ⟨s, hs⟩ : ∃ s, s ∉ ⋃ p ∈ C, {s | (p : V).2 s ≠ 1} := by
    obtain ⟨f, hf⟩ := (Set.countable_iff_exists_subset_range.1 hE)
    refine ⟨fun n => !(f n n), fun hmem => ?_⟩
    obtain ⟨k, hk⟩ := hf hmem
    have := congrFun hk k
    simp at this
  have hcont : Continuous fun p : Space => (p : V).2 s :=
    (continuous_apply s).comp (continuous_snd.comp continuous_subtypeVal)
  have hclosed : IsClosed {p : Space | (1 : ℝ) ≤ (p : V).2 s} :=
    isClosed_le continuous_const hcont
  have hsub : C ⊆ {p : Space | (1 : ℝ) ≤ (p : V).2 s} := by
    intro p hp
    have : (p : V).2 s = 1 := by
      by_contra hne
      exact hs (mem_biUnion hp hne)
    simp [this]
  have := closure_minimal hsub hclosed hzC
  simp [zero] at this
  norm_num at this

/-- TBE-OP-10792 has a positive answer. -/
theorem curated100Frontier10792 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10792 :=
  ⟨Space, inferInstance, locallyConnected, submetrizable, notCountablyTight⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp10792
