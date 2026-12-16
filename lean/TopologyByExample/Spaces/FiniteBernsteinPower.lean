/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteRealCategory
public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Operators.ProductTransfers
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.SetTheory.Cardinal.Finsupp
public import Mathlib.Algebra.Group.TransferInstance
import all TopologyByExample.Theorems.Consolidated.General

/-!
# Finite-support powers of Bernstein's connected set

Starting with the constant family, change one coordinate at a time. Each finite
stage is Lindelöf even after taking a product with a second countable space.
Indeed the choice of coordinate can be compactified by adding a point that
makes no change. The choice of value is absorbed into the second countable
factor for the preceding stage.

An arbitrary group structure supplies a distinguished point and lets us use the
Σ-product lemma, which does not require continuity of the operations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

local notation "B" => BernsteinPlane.carrier

/-- A bijection fixing the choice of the distinguished point. -/
def bernsteinEquivReal : B ≃ ℝ :=
  (Cardinal.eq.mp (BernsteinPlane.cardinal_carrier.trans mk_real.symm)).some

/-- Transport addition to designate the support basepoint as zero. -/
local instance : AddGroup B := bernsteinEquivReal.addGroup
local instance : Nontrivial B := by
  rw [← one_lt_iff_nontrivial, BernsteinPlane.cardinal_carrier]
  exact one_lt_aleph0.trans_le aleph0_le_continuum

/-- The functions taking a fixed value outside a finite set of indices. -/
def FiniteBernsteinPower (ι : Type) : Set (ι → B) := {x | (support x).Finite}

namespace FiniteBernsteinPower

variable {ι : Type}

private def base : FiniteBernsteinPower ι := ⟨0, by simp [FiniteBernsteinPower]⟩

instance : Nonempty (FiniteBernsteinPower ι) := ⟨base⟩

open Classical in
private def edit (j : Option ι) (x : FiniteBernsteinPower ι) (b : B) : FiniteBernsteinPower ι :=
  ⟨fun i ↦ if j = some i then b else x.val i, by
    have hx : (support x.val).Finite := x.property
    cases j with
    | none => simpa [FiniteBernsteinPower] using hx
    | some k =>
      refine (hx.insert k).subset fun i hi ↦ ?_
      by_cases he : i = k
      · exact Or.inl he
      exact Or.inr (by simpa [mem_support, (Ne.symm he)] using hi)⟩

private def stage : ℕ → Set (FiniteBernsteinPower ι)
  | 0 => {base}
  | n+1 => range fun p : Option ι × (stage n × B) ↦ edit p.1 p.2.1.val p.2.2

private theorem stage_cover : (⋃ n, stage n : Set (FiniteBernsteinPower ι)) = univ := by
  classical
  refine eq_univ_of_forall fun x ↦ ?_
  have h (s : Finset ι) : ∀ y : FiniteBernsteinPower ι, support y.val ⊆ (s : Set ι) →
      y ∈ ⋃ n, stage n := by
    induction s using Finset.induction_on with
    | empty =>
      intro y hy
      have he : y = base := Subtype.ext (funext fun i ↦ by
        by_contra hn
        exact Finset.notMem_empty i (hy hn))
      exact mem_iUnion.mpr ⟨0, by simp [stage, he]⟩
    | insert i s hi ih =>
      intro y hy
      let z := edit (some i) y 0
      have hz : support z.val ⊆ s := by
        intro j hj
        by_cases he : i = j
        · simp [z, edit, he] at hj
        have hj' : j ∈ support y.val := by simpa [z, edit, he] using hj
        exact (Finset.mem_insert.mp (hy hj')).resolve_left (Ne.symm he)
      obtain ⟨n,hn⟩ := mem_iUnion.mp (ih z hz)
      refine mem_iUnion.mpr ⟨n+1, ?_⟩
      rw [stage]
      refine ⟨(some i,⟨z,hn⟩,y.val i), Subtype.ext (funext fun j ↦ ?_)⟩
      by_cases he : i = j <;> simp [edit,z,he]
  have hx : (support x.val).Finite := x.property
  exact h hx.toFinset x (by simp)

private theorem continuous_branch {D : Type} [TopologicalSpace D] {p : D → Prop}
    {f g : D → B} (dec : ∀ a, Decidable (p a)) (h : IsClopen {a | p a})
    (hf : Continuous f) (hg : Continuous g) :
    Continuous (fun a ↦ @ite _ (p a) (dec a) (f a) (g a)) :=
  continuous_if (by rw [h.frontier_eq]; simp) hf.continuousOn hg.continuousOn

private theorem stage_lindelof (n : ℕ) (Z : Type) [TopologicalSpace Z]
    [SecondCountableTopology Z] :
    LindelofSpace (↥(stage n : Set (FiniteBernsteinPower ι)) × Z) := by
  classical
  induction n generalizing Z with
  | zero =>
    rw [stage]
    infer_instance
  | succ n ih =>
    let : TopologicalSpace ι := ⊥
    let : DiscreteTopology ι := ⟨rfl⟩
    have := ih (B × Z)
    let D := OnePoint ι × (↥(stage n : Set (FiniteBernsteinPower ι)) × (B × Z))
    let f : D → (↥(stage (n+1) : Set (FiniteBernsteinPower ι)) × Z) := fun p ↦
      (⟨edit p.1 p.2.1.val p.2.2.1, by rw [stage]; exact ⟨(p.1,p.2.1,p.2.2.1),rfl⟩⟩,p.2.2.2)
    have hf : Continuous f := by
      refine Continuous.prodMk (Continuous.subtype_mk (Continuous.subtype_mk
        (continuous_pi fun i ↦ ?_) _) _) (by fun_prop)
      have hc : IsClopen ({(i : OnePoint ι)} : Set (OnePoint ι)) := by
        refine ⟨isClosed_singleton, ?_⟩
        simpa using OnePoint.isOpenEmbedding_coe.isOpenMap {i} (isOpen_discrete _)
      refine continuous_branch _ ?_ (by fun_prop) ?_
      case refine_2 =>
        exact (continuous_apply i).comp (continuous_subtypeVal.comp (continuous_subtypeVal.comp
          (continuous_fst.comp continuous_snd)))
      exact hc.preimage (continuous_fst (Y := ↥(stage n : Set (FiniteBernsteinPower ι))
        × (B × Z)))
    have hs : Surjective f := by
      rintro ⟨⟨x,hx⟩,z⟩
      rw [stage] at hx
      obtain ⟨⟨j,y,b⟩,rfl⟩ := hx
      exact ⟨(j,y,b,z),rfl⟩
    have hh := isLindelof_univ.image hf
    rw [image_univ, hs.range_eq] at hh
    exact ⟨hh⟩

/-- The union of the Lindelöf stages is Lindelöf. -/
theorem lindelof : LindelofSpace (FiniteBernsteinPower ι) := by
  constructor
  rw [← stage_cover]
  apply isLindelof_iUnion
  intro n
  have := stage_lindelof (ι := ι) n Unit
  have h := isLindelof_univ.image (continuous_fst
    (X := ↥(stage n : Set (FiniteBernsteinPower ι))) (Y := Unit))
  rw [image_univ, (show Surjective (@Prod.fst ↥(stage n : Set (FiniteBernsteinPower ι)) Unit) from
    fun x ↦ ⟨(x,()), rfl⟩).range_eq] at h
  exact isLindelof_iff_lindelofSpace.mpr ⟨h⟩

private def intoSigma (x : FiniteBernsteinPower ι) : sigmaProduct ι (Multiplicative B) :=
  ⟨fun i ↦ Multiplicative.ofAdd (x.val i), (show (Function.support x.val).Finite from
    x.property).countable⟩

/-- As a subspace of the countable-support product, the finite-support product
inherits the Fréchet–Urysohn property. -/
instance : FrechetUrysohnSpace (FiniteBernsteinPower ι) := by
  have hi : IsInducing (intoSigma (ι := ι)) :=
    IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
      IsInducing.subtypeVal
  exact hi.frechetUrysohnSpace

/-- The net of finite truncations converges to the original family. -/
theorem dense : Dense (FiniteBernsteinPower ι) := by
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

private theorem dense_val : DenseRange (Subtype.val : FiniteBernsteinPower ι → (ι → B)) := by
  rw [DenseRange, Subtype.range_val]
  exact dense

/-- A countable family of finitely supported points misses a coordinate. -/
theorem not_separable [Uncountable ι] : ¬ SeparableSpace (FiniteBernsteinPower ι) := by
  intro h
  obtain ⟨D, hD, hd⟩ := exists_countable_dense (FiniteBernsteinPower ι)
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

/-- A finite list of indices and values determines each point. -/
theorem card [Infinite ι] : #(FiniteBernsteinPower ι) = max #ι continuum := by
  classical
  let e : (ι →₀ B) ≃ FiniteBernsteinPower ι :=
    { toFun := fun f ↦ ⟨f, f.support.finite_toSet.subset fun _ hi ↦ Finsupp.mem_support_iff.mpr hi⟩
      invFun := fun x ↦ Finsupp.ofSupportFinite x.val x.property
      left_inv := fun _ ↦ DFunLike.ext _ _ fun _ ↦ rfl
      right_inv := fun _ ↦ Subtype.ext rfl }
  rw [← e.cardinal_eq, mk_finsupp_of_infinite, BernsteinPlane.cardinal_carrier]

open scoped Classical in
private def changeAt (x : FiniteBernsteinPower ι) (r : B) (i : ι) : FiniteBernsteinPower ι :=
  ⟨update x.val i r, by
    have hf : (support x.val).Finite := x.property
    refine (hf.insert i).subset fun j hj ↦ ?_
    by_cases h : j = i
    · exact Or.inl h
    exact Or.inr (by simpa [mem_support, h] using hj)⟩

private theorem tendsto_change (x : FiniteBernsteinPower ι) (r : B) :
    Tendsto (changeAt x r) cofinite (𝓝 x) := by
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro j
  apply tendsto_nhds_of_eventually_eq
  filter_upwards [eventually_cofinite_ne j] with i hi
  simp [changeAt, hi.symm]

private theorem continuous_change (i : ι) :
    Continuous fun p : FiniteBernsteinPower ι × B ↦ changeAt p.1 p.2 i := by
  apply Continuous.subtype_mk
  refine continuous_pi fun j ↦ ?_
  by_cases h : j = i
  · simpa [h] using (continuous_snd : Continuous (Prod.snd : FiniteBernsteinPower ι × B → B))
  · classical
    simp only [update_of_ne h]
    exact (continuous_apply j).comp (continuous_subtypeVal.comp continuous_fst)

private def slice (a : ι) : Set (FiniteBernsteinPower ι) := {x | x.val a = 0}

private theorem not_perfect_slice [Uncountable ι] (a : ι) :
    ¬PerfectlyNormalSpace (slice a) := by
  classical
  intro _
  obtain ⟨b,hb⟩ := exists_ne (0 : B)
  let z : FiniteBernsteinPower ι := ⟨fun _ ↦ 0, by change (support _).Finite; simp [support]⟩
  let p : slice a := ⟨z, rfl⟩
  let g : FiniteBernsteinPower ι → slice a := fun x ↦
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
  have hh : g (changeAt z b i) ∈ ({p} : Set (slice a)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (Or.inr (mem_iUnion.mpr ⟨n, hn⟩))
  have h := congrArg (fun x : slice a ↦ x.val.val i) (show g (changeAt z b i) = p from hh)
  simp [g, p, changeAt, z, hia, hb] at h

/-- Splitting off a coordinate gives a Bernstein factor and a non-perfectly normal factor. -/
theorem not_completelyNormalSpace [Uncountable ι] :
    ¬CompletelyNormalSpace (FiniteBernsteinPower ι) := by
  intro _
  let a : ι := Classical.arbitrary ι
  let f : slice a × B → FiniteBernsteinPower ι := fun p ↦ changeAt p.1.val p.2 a
  let g : FiniteBernsteinPower ι → slice a × B := fun x ↦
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
    (not_perfect_slice a) (fun _ ↦ not_subsingleton B
      subsingleton_of_preconnected_totallyDisconnected)
    hi.completelyNormalSpace

open OpenProblems.Solutions.MichaelSelection in
/-- Density in the power of the plane gives the countable chain condition. -/
theorem ccc : ∀ S : Set (Set (FiniteBernsteinPower ι)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  have hd : DenseRange (Subtype.val : B → ℝ × ℝ) := by
    rw [DenseRange, Subtype.range_val]
    exact BernsteinPlane.dense_carrier
  apply dense_inducing_ccc IsInducing.subtypeVal dense_val
  apply dense_inducing_ccc (IsInducing.piMap fun _ : ι ↦ IsInducing.subtypeVal)
    (DenseRange.piMap fun _ : ι ↦ hd)
  let f : (ι ⊕ ι → ℝ) → (ι → ℝ × ℝ) := fun u i ↦ (u (.inl i),u (.inr i))
  refine ccc_of_continuous_surjective (f := f) (by unfold f; fun_prop) ?_ (real_power_ccc _)
  exact fun u ↦ ⟨Sum.elim (fun i ↦ (u i).1) (fun i ↦ (u i).2),rfl⟩

private theorem open_eval (i : ι) :
    IsOpenMap (fun x : FiniteBernsteinPower ι ↦ x.val i) := by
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

/-- A coordinate projection pulls the meagreness of the Bernstein set back to the power. -/
theorem meagre [Nonempty ι] : IsMeagre (univ : Set (FiniteBernsteinPower ι)) := by
  obtain ⟨i⟩ := ‹Nonempty ι›
  simpa only [preimage_univ] using BernsteinPlane.isMeagre_univ.preimage_of_isOpenMap
    ((continuous_apply i).comp continuous_subtypeVal) (open_eval i)

/-- A coordinate projection precludes a countable cover by compact subsets. -/
theorem not_sigmaCompact [Nonempty ι] : ¬SigmaCompactSpace (FiniteBernsteinPower ι) := by
  classical
  intro h
  obtain ⟨i⟩ := ‹Nonempty ι›
  let f : FiniteBernsteinPower ι → B := fun x ↦ x.val i
  have hf : Continuous f := (continuous_apply i).comp continuous_subtypeVal
  have hs : Surjective f := fun b ↦ ⟨changeAt base b i, by simp [f,changeAt]⟩
  have hh := isSigmaCompact_univ.image hf
  rw [image_univ, hs.range_eq] at hh
  exact BernsteinPlane.not_sigmaCompactSpace ⟨hh⟩

/-- Coordinate projections detect every nonconstant path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace (FiniteBernsteinPower ι) := by
  refine ⟨fun x y h ↦ Subtype.ext (funext fun i ↦ ?_)⟩
  exact BernsteinPlane.totally_path_disconnected.eq_of_joined _ _
    (h.map ((continuous_apply i).comp continuous_subtypeVal))

private theorem connected_box (J : Set ι) (U : ι → Set B) (hu : ∀ i, IsPreconnected (U i)) :
    IsPreconnected ((Subtype.val : FiniteBernsteinPower ι → (ι → B)) ⁻¹' J.pi U) := by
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
  let f : (ι → B) → FiniteBernsteinPower ι := fun z ↦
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
theorem connected : PreconnectedSpace (FiniteBernsteinPower ι) := by
  constructor
  simpa using (connected_box (univ : Set ι) (fun _ ↦ univ) fun _ ↦ isPreconnected_univ)

/-- Connected cylinders form a neighbourhood base. -/
theorem locallyConnected : LocallyConnectedSpace (FiniteBernsteinPower ι) := by
  have := BernsteinPlane.locallyConnectedSpace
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
theorem not_first [Uncountable ι] : ¬FirstCountableTopology (FiniteBernsteinPower ι) := by
  classical
  intro h
  obtain ⟨b,hb⟩ := exists_ne (0 : B)
  let z := base (ι := ι)
  have ht := tendsto_change z b
  obtain ⟨U, ho, hu⟩ := (IsGδ.singleton z).eq_iInter_nat
  have hf (n : ℕ) : {i | changeAt z b i ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (hu ▸ mem_singleton _) n))
  have hc := countable_iUnion fun n ↦ (hf n).countable
  obtain ⟨i, hi⟩ := nonempty_compl.mpr (fun he ↦ not_countable_univ (α := ι) (he ▸ hc))
  have he : changeAt z b i ∈ ({z} : Set (FiniteBernsteinPower ι)) := by
    rw [hu]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n, hn⟩)
  have hh := congrArg (fun x : FiniteBernsteinPower ι ↦ x.val i)
    (show changeAt z b i = z from he)
  simp [changeAt,z,base,hb] at hh

end FiniteBernsteinPower

end TopologyByExample
