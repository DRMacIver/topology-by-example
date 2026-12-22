/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.FiniteRealCategory
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Operators.SmythPowerdomain.Basic
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Operators.SparseTwin002
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.SetTheory.Cardinal.Finsupp

import all TopologyByExample.Theorems.Consolidated.GeneralLayer001

/-!
# Finite-support powers of pointed spaces

Only the distinguished zero is used in the topology. The group structure
allows the use of the existing countable-support product theorem.

The Cantor cube argument is adapted from the weak-star dual proof written by
Codex under the direction of Evgenii Pavlov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

/-- Families with finite support relative to the chosen zero. -/
def FinitePointedPower (B ι : Type) [Zero B] : Set (ι → B) := {x | (support x).Finite}

namespace FinitePointedPower

variable {B ι : Type} [AddGroup B]

private def base : FinitePointedPower B ι := ⟨0, by simp [FinitePointedPower]⟩

instance : Nonempty (FinitePointedPower B ι) := ⟨base⟩

variable [TopologicalSpace B]

private def intoSigma (x : FinitePointedPower B ι) : sigmaProduct ι (Multiplicative B) :=
  ⟨fun i ↦ Multiplicative.ofAdd (x.val i), (show (Function.support x.val).Finite from
    x.property).countable⟩

/-- As a subspace of the countable-support product, the finite-support product
inherits the Fréchet–Urysohn property. -/
instance [SecondCountableTopology B] : FrechetUrysohnSpace (FinitePointedPower B ι) := by
  have hi : IsInducing (intoSigma (B := B) (ι := ι)) :=
    IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsInducing.subtypeVal
  exact hi.frechetUrysohnSpace

/-- The net of finite truncations converges to the original family. -/
theorem dense : Dense (FinitePointedPower B ι) := by
  classical
  intro x
  let u : Finset ι → ι → B := fun F i ↦ if i ∈ F then x i else 0
  have hu : Tendsto u atTop (𝓝 x) := by
    refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop ({i} : Finset ι)] with F hF
    simp [u, show i ∈ F from hF (Finset.mem_singleton_self i)]
  refine mem_closure_of_tendsto hu (Eventually.of_forall fun F ↦ ?_)
  refine F.finite_toSet.subset fun i hi ↦ ?_
  by_contra hn
  exact hi (by simp [u, show i ∉ F from hn])

theorem dense_val : DenseRange (Subtype.val : FinitePointedPower B ι → (ι → B)) := by
  rw [DenseRange, Subtype.range_val]
  exact dense

/-- A countable family of finitely supported points misses a coordinate. -/
theorem not_separable [Nontrivial B] [T2Space B] [Uncountable ι] :
    ¬ SeparableSpace (FinitePointedPower B ι) := by
  intro h
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (FinitePointedPower B ι)
  have hc : (⋃ d ∈ D, Function.support d.val).Countable :=
    hD.biUnion fun d _ ↦ (show (Function.support d.val).Finite from d.property).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ d ∈ D, Function.support d.val := by
    by_contra! hf
    exact not_countable (α := ι) (countable_univ_iff.mp (hc.mono fun i _ ↦ hf i))
  have hz : ∀ d ∈ D, d.val i = 0 := by
    intro d hD'
    by_contra hn
    exact hi (mem_biUnion hD' hn)
  have hd' : Dense (Subtype.val '' D : Set (ι → B)) :=
    dense_val.dense_image continuous_subtypeVal hd
  have hcl : closure (Subtype.val '' D) ⊆ {x : ι → B | x i = 0} :=
    closure_minimal (by rintro _ ⟨d, h, rfl⟩; exact hz d h)
      (isClosed_eq (continuous_apply i) continuous_const)
  obtain ⟨b, hb⟩ := exists_ne (0 : B)
  exact hb (hcl (hd' (fun _ ↦ b)))

omit [TopologicalSpace B] in
/-- A finite list of indices and values determines each point. -/
theorem card [Nontrivial B] [Infinite ι] : #(FinitePointedPower B ι) = max #ι #B := by
  classical
  let e : (ι →₀ B) ≃ FinitePointedPower B ι :=
    { toFun := fun f ↦ ⟨f, f.support.finite_toSet.subset fun _ hi ↦ Finsupp.mem_support_iff.mpr hi⟩
      invFun := fun x ↦ Finsupp.ofSupportFinite x.val x.property
      left_inv := fun _ ↦ DFunLike.ext _ _ fun _ ↦ rfl
      right_inv := fun _ ↦ Subtype.ext rfl }
  rw [← e.cardinal_eq, mk_finsupp_of_infinite]

open scoped Classical in
private def changeAt (x : FinitePointedPower B ι) (r : B) (i : ι) : FinitePointedPower B ι :=
  ⟨update x.val i r, by
    have hf : (support x.val).Finite := x.property
    refine (hf.insert i).subset fun j hj ↦ ?_
    by_cases h : j = i
    · exact Or.inl h
    exact Or.inr (by simpa [mem_support, h] using hj)⟩

private theorem tendsto_change (x : FinitePointedPower B ι) (r : B) :
    Tendsto (changeAt x r) cofinite (𝓝 x) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro j
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_cofinite_ne j] with i hi
  simp [changeAt, hi.symm]

private theorem continuous_change (i : ι) :
    Continuous fun p : FinitePointedPower B ι × B ↦ changeAt p.1 p.2 i := by
  apply Continuous.subtype_mk
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simpa [h] using (continuous_snd : Continuous (Prod.snd : FinitePointedPower B ι × B → B))
  · classical
    simp only [update_of_ne h]
    exact (continuous_apply j).comp (continuous_subtypeVal.comp continuous_fst)

private def slice (B : Type) [AddGroup B] (a : ι) : Set (FinitePointedPower B ι) :=
  {x | x.val a = 0}

private theorem not_perfect_slice [Nontrivial B] [T1Space B] [Uncountable ι] (a : ι) :
    ¬PerfectlyNormalSpace (slice B a) := by
  classical
  intro _
  obtain ⟨b,hb⟩ := exists_ne (0 : B)
  let z : FinitePointedPower B ι := ⟨fun _ ↦ 0, by change (support _).Finite; simp [support]⟩
  let p : slice B a := ⟨z, rfl⟩
  let g : FinitePointedPower B ι → slice B a := fun x ↦
    ⟨changeAt x 0 a, by simp [slice, changeAt]⟩
  have hg : Continuous g :=
    ((continuous_change a).comp (continuous_id.prodMk continuous_const)).subtype_mk _
  have he : g z = p := by
    apply Subtype.ext
    apply Subtype.ext
    funext j
    by_cases h : j = a <;> simp [g, p, changeAt, z, h]
  have ht : Tendsto (g ∘ changeAt z b) cofinite (𝓝 p) :=
    he ▸ (hg.tendsto z).comp (tendsto_change z b)
  obtain ⟨U, ho, hu⟩ := (isClosed_singleton (x := p)).isGδ.eq_iInter_nat
  have hf (n : ℕ) : {i | g (changeAt z b i) ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := (countable_iUnion fun n ↦ (hf n).countable).insert a
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun h ↦ not_countable_univ (α := ι) (h ▸ hc))
  have hia : i ≠ a := fun h ↦ hi (Or.inl h)
  have hh : g (changeAt z b i) ∈ ({p} : Set (slice B a)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  have h := congrArg (fun x : slice B a ↦ x.val.val i) (show g (changeAt z b i) = p from hh)
  simp [g, p, changeAt, z, hia, hb] at h

/-- Splitting off a coordinate gives a connected factor leaves a non-perfectly normal slice. -/
theorem not_completelyNormalSpace [Nontrivial B] [T1Space B] [FirstCountableTopology B]
    [PreconnectedSpace B] [Uncountable ι] :
    ¬CompletelyNormalSpace (FinitePointedPower B ι) := by
  intro _
  let a : ι := Classical.arbitrary ι
  let f : slice B a × B → FinitePointedPower B ι := fun p ↦ changeAt p.1.val p.2 a
  let g : FinitePointedPower B ι → slice B a × B := fun x ↦
    (⟨changeAt x 0 a, by simp [slice, changeAt]⟩, x.val a)
  have hf : Continuous f :=
    (continuous_change a).comp ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
  have hg : Continuous g :=
    (((continuous_change a).comp (continuous_id.prodMk continuous_const)).subtype_mk _).prodMk
      ((continuous_apply a).comp continuous_subtypeVal)
  have he : g ∘ f = id := by
    funext p
    apply Prod.ext
    · apply Subtype.ext
      apply Subtype.ext
      funext j
      have h₀ : p.1.val.val a = 0 := p.1.property
      by_cases h : j = a <;> simp [g, f, changeAt, h, h₀]
    · simp [g, f, changeAt]
  have hi := IsInducing.of_comp hf hg (show IsInducing (g ∘ f) by rw [he]; exact IsInducing.id)
  exact not_completelyNormalSpace_prod_of_firstCountable (Y := B)
    (not_perfect_slice (B := B) a) (fun _ ↦ not_subsingleton B
      subsingleton_of_preconnected_totallyDisconnected)
    hi.completelyNormalSpace

private theorem open_eval (i : ι) :
    IsOpenMap (fun x : FinitePointedPower B ι ↦ x.val i) := by
  classical
  intro s hs
  apply isOpen_iff_mem_nhds.mpr
  rintro _ ⟨x,hx,rfl⟩
  have hc : Continuous (fun b ↦ changeAt x b i) :=
    (continuous_change i).comp (continuous_const.prodMk continuous_id)
  have he : changeAt x (x.val i) i = x := Subtype.ext (update_eq_self _ _)
  refine mem_of_superset ((hs.preimage hc).mem_nhds (x := x.val i)
    (show changeAt x (x.val i) i ∈ s by rwa [he])) ?_
  exact fun b hb ↦ ⟨_,hb,by simp [changeAt]⟩

/-- An open coordinate projection pulls meagreness back to the whole power. -/
theorem meagre [Nonempty ι] (hm : IsMeagre (univ : Set B)) :
    IsMeagre (univ : Set (FinitePointedPower B ι)) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  simpa only [preimage_univ] using hm.preimage_of_isOpenMap
    ((continuous_apply i).comp continuous_subtypeVal) (open_eval i)

/-- Coordinate projections detect every nonconstant path. -/
theorem totallyPathDisconnected [TotallyPathDisconnectedSpace B] :
    TotallyPathDisconnectedSpace (FinitePointedPower B ι) := by
  refine ⟨fun x y h ↦ Subtype.ext (funext fun i ↦ ?_)⟩
  exact TotallyPathDisconnectedSpace.eq_of_joined _ _
    (h.map ((continuous_apply i).comp continuous_subtypeVal))

private theorem connected_box [PreconnectedSpace B] (J : Set ι) (U : ι → Set B)
    (hu : ∀ i, IsPreconnected (U i)) :
    IsPreconnected ((Subtype.val : FinitePointedPower B ι → (ι → B)) ⁻¹' J.pi U) := by
  classical
  have hc : IsPreconnected (J.pi U) := by
    rw [← univ_pi_piecewise_univ]
    refine isPreconnected_univ_pi fun i ↦ ?_
    by_cases hi : i ∈ J
    · rw [piecewise_eq_of_mem _ _ _ hi]
      exact hu i
    · rw [piecewise_eq_of_notMem _ _ _ hi]
      exact isPreconnected_univ
  refine isPreconnected_of_forall_pair fun x hx y hy ↦ ?_
  let S := support x.val ∪ support y.val
  have hs : S.Finite := (show (support x.val).Finite from x.property).union y.property
  let f : (ι → B) → FinitePointedPower B ι := fun z ↦
    ⟨S.piecewise z x.val, hs.subset fun i hi ↦ by
      by_contra hn
      rw [mem_support, piecewise_eq_of_notMem _ _ _ hn] at hi
      exact hn (Or.inl hi)⟩
  have hf : Continuous f := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ ?_) _
    by_cases h : i ∈ S
    · simp only [piecewise_eq_of_mem _ _ _ h]
      exact continuous_apply i
    · simp only [piecewise_eq_of_notMem _ _ _ h]
      exact continuous_const
  refine ⟨f '' J.pi U, ?_, ⟨x.val,hx,Subtype.ext (by simp [f])⟩, ⟨y.val,hy,?_⟩,
    hc.image f hf.continuousOn⟩
  · rintro _ ⟨z,hz,rfl⟩
    intro i hi
    change S.piecewise z x.val i ∈ U i
    by_cases h : i ∈ S
    · simpa [h] using hz i hi
    · simpa [h] using (show x.val i ∈ U i from hx i hi)
  · apply Subtype.ext
    funext i
    change S.piecewise y.val x.val i = y.val i
    by_cases h : i ∈ S
    · simp [h]
    have h₁ : x.val i = 0 := by_contra fun hh ↦ h (Or.inl hh)
    have h₂ : y.val i = 0 := by_contra fun hh ↦ h (Or.inr hh)
    simp [h,h₁,h₂]

/-- Every pair of points belongs to a connected finite subproduct. -/
theorem connected [PreconnectedSpace B] : PreconnectedSpace (FinitePointedPower B ι) := by
  constructor
  simpa using (connected_box (univ : Set ι) (fun _ ↦ univ) fun _ ↦ isPreconnected_univ)

/-- Connected cylinders form a neighbourhood base. -/
theorem locallyConnected [PreconnectedSpace B] [LocallyConnectedSpace B] :
    LocallyConnectedSpace (FinitePointedPower B ι) := by
  refine locallyConnectedSpace_iff_connected_subsets.mpr fun x U hu ↦ ?_
  rw [IsInducing.subtypeVal.nhds_eq_comap] at hu
  obtain ⟨V,hv,hsub⟩ := mem_comap.mp hu
  rw [nhds_pi, Filter.mem_pi] at hv
  obtain ⟨J,hJ,t,ht,htV⟩ := hv
  refine ⟨_, ?_, connected_box J (fun i ↦ connectedComponentIn (t i) (x.val i))
    (fun _ ↦ isPreconnected_connectedComponentIn), ?_⟩
  · exact continuous_subtypeVal.continuousAt.preimage_mem_nhds
      (set_pi_mem_nhds hJ fun i _ ↦ connectedComponentIn_mem_nhds (ht i))
  · exact fun y hy ↦ hsub (htV fun i hi ↦ connectedComponentIn_subset _ _ (hy i hi))

/-- Countably many neighbourhoods of the origin contain a common nonzero spike. -/
theorem not_first [Nontrivial B] [T1Space B] [Uncountable ι] :
    ¬FirstCountableTopology (FinitePointedPower B ι) := by
  classical
  intro h
  obtain ⟨b,hb⟩ := exists_ne (0 : B)
  let z := base (B := B) (ι := ι)
  have ht := tendsto_change z b
  obtain ⟨U, ho, hu⟩ := (IsGδ.singleton z).eq_iInter_nat
  have hf (n : ℕ) : {i | changeAt z b i ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := countable_iUnion fun n ↦ (hf n).countable
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun he ↦ not_countable_univ (α := ι) (he ▸ hc))
  have he : changeAt z b i ∈ ({z} : Set (FinitePointedPower B ι)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n, hn⟩)
  have hh := congrArg (fun x : FinitePointedPower B ι ↦ x.val i)
    (show changeAt z b i = z from he)
  simp [changeAt,z,base,hb] at hh


open OpenProblems.Solutions.MichaelSelection in
/-- Embed the factor densely in a compact metrizable space. Its power is dyadic,
so the dense subspace of finitely supported families satisfies the countable chain condition. -/
theorem ccc [SecondCountableTopology B] [MetrizableSpace B] :
    ∀ S : Set (Set (FinitePointedPower B ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  let : MetricSpace B := metrizableSpaceMetric B
  obtain ⟨e, he⟩ := Metric.PiNatEmbed.exists_embedding_to_hilbert_cube (X := B)
  let K := closure (range e)
  let g : B → K := fun x ↦ ⟨e x, subset_closure (mem_range_self x)⟩
  have hg : IsInducing g := IsInducing.of_comp
    (he.continuous.subtype_mk _) continuous_subtypeVal he.isInducing
  have hd : DenseRange g :=
    ((denseRange_inclusion_iff (subset_closure (s := range e))).2 subset_rfl).comp
      rangeFactorization_surjective.denseRange (continuous_inclusion subset_closure)
  have : Nonempty K := ⟨g 0⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  apply dense_inducing_ccc IsInducing.subtypeVal dense_val
  apply dense_inducing_ccc (IsInducing.piMap fun _ : ι ↦ hg) (DenseRange.piMap fun _ : ι ↦ hd)
  obtain ⟨q, hq, hs⟩ := CantorSet.exists_continuous_surjective_of_compactSpace K
  let κ := #(ι × ℕ)
  let e' : κ.out ≃ ι × ℕ := Cardinal.outMkEquiv
  let F : Cardinals.CantorCube κ → (ι → K) := fun z i ↦ q fun n ↦ z (e'.symm (i, n))
  apply ccc_of_continuous_surjective (f := F)
    (continuous_pi fun i ↦ hq.comp (continuous_pi fun n ↦ continuous_apply (e'.symm (i, n))))
  · intro f
    choose c hc using fun i : ι ↦ hs (f i)
    exact ⟨fun k ↦ c (e' k).1 (e' k).2, funext fun i ↦ by simpa [F] using hc i⟩
  · exact Cardinals.cellularity_eq_aleph0_iff.mp (Cardinals.CantorCube.cellularity_eq κ)

private def small (n : ℕ) : Set (ι → B) :=
  {x | ∀ S : Set ι, S.Finite → S ⊆ support x → S.ncard ≤ n}

private theorem small_closed [T1Space B] (n : ℕ) : IsClosed (small n : Set (ι → B)) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  change ¬∀ S : Set ι, S.Finite → S ⊆ support x → S.ncard ≤ n at hx
  push Not at hx
  obtain ⟨S, hS, hs, hn⟩ := hx
  refine ⟨⋂ i ∈ S, {y : ι → B | y i ≠ 0}, ?_,
    hS.isOpen_biInter fun i _ ↦ isOpen_compl_singleton.preimage (continuous_apply i),
    mem_iInter₂.mpr fun i hi ↦ hs hi⟩
  exact fun y hy h ↦ hn.not_ge (h S hS fun i hi ↦ mem_iInter₂.mp hy i hi)

variable [SigmaCompactSpace B] [T1Space B]

private def piece (n : ℕ) : Set (FinitePointedPower B ι) :=
  Subtype.val ⁻¹' (pi univ (fun _ ↦ compactCovering B n) ∩ small n)

private theorem compact_piece (n : ℕ) : IsCompact (piece n : Set (FinitePointedPower B ι)) := by
  refine IsInducing.subtypeVal.isCompact_preimage'
    ((isCompact_univ_pi fun _ ↦ isCompact_compactCovering B n).inter_right (small_closed n)) ?_
  rintro x ⟨_, hx⟩
  refine ⟨⟨x, ?_⟩, rfl⟩
  by_contra h
  obtain ⟨S, hs, hf, hn⟩ := Set.Infinite.exists_subset_ncard_eq
    (show (support x).Infinite from h) (n + 1)
  exact Nat.not_succ_le_self n (by simpa only [hn] using hx S hf hs)

omit [T1Space B] in
private theorem cover : (⋃ n, piece n : Set (FinitePointedPower B ι)) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  have hf : (support x.val).Finite := x.property
  choose m hm using fun i ↦ exists_mem_compactCovering (x.val i)
  obtain ⟨k, hk⟩ := (hf.image m).bddAbove
  obtain ⟨l, hl⟩ := exists_mem_compactCovering (0 : B)
  let n := max (max k l) (support x.val).ncard
  refine mem_iUnion.mpr ⟨n, ?_, fun S _ hs ↦
    (ncard_le_ncard hs hf).trans (le_max_right _ _)⟩
  intro i _
  by_cases hi : x.val i = 0
  · rw [hi]
    exact compactCovering_subset B (le_trans (le_max_right _ _) (le_max_left _ _)) hl
  exact compactCovering_subset B
    ((hk (mem_image_of_mem m hi)).trans ((le_max_left _ _).trans (le_max_left _ _))) (hm i)

/-- Bound the support size and put all coordinate values in one compact set. -/
theorem sigmaCompactSpace : SigmaCompactSpace (FinitePointedPower B ι) :=
  ⟨piece, compact_piece, cover⟩

end FinitePointedPower

end TopologyByExample
