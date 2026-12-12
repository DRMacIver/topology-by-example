/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofiniteRefinement
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Convergence under cofinite refinement

A closure point in the refinement either receives an injective sequence of
points specializing to it, or remains in the original closure after all
points specializing to it have been removed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CofiniteRefinement

variable {X : Type*} [TopologicalSpace X]

private def touches (x y : X) := ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U

private theorem lift_limit {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    (ht : Tendsto f l (𝓝 x)) (hf : ∀ a, ∀ᶠ i in l, f i ≠ a) :
    Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  refine tendsto_def.mpr fun W hw ↦ ?_
  obtain ⟨U,F,hu,hF,hx,hsub⟩ := mem_nhds_iff.mp hw
  have hev : ∀ᶠ i in l, ∀ y ∈ F, f i ≠ y := (eventually_all_finite hF).mpr fun y _ ↦ hf y
  filter_upwards [ht.eventually (hu.eventually_mem hx.1), hev] with i hi h
  exact hsub ⟨hi, fun ha ↦ h _ ha rfl⟩

private theorem lift_closure {A : Set X} {x : X} (hx : x ∈ closure A)
    (ha : ∀ y ∈ A, ¬ touches x y) : mk x ∈ closure (mk '' A) := by
  apply mem_closure_iff.mpr
  intro W hw h
  obtain ⟨U,F,hu,hF,hx',hsub⟩ := isOpen_iff.mp hw _ h
  obtain ⟨V,hv,ho,hxv,he⟩ := avoid hu hF hx'.1
  obtain ⟨y,hy,hy'⟩ := mem_closure_iff.mp hx V ho hxv
  exact ⟨mk y, hsub ⟨hv hy, fun hf ↦ ha y hy' fun T ht hxt ↦ he T ht hxt ⟨hy,hf⟩⟩,
    mem_image_of_mem _ hy'⟩

private theorem split_closure {A : Set (CofiniteRefinement X)} {x : CofiniteRefinement X}
    (hx : x ∈ closure A) : x ∈ seqClosure A ∨
      ∃ B : Set X, (∀ y ∈ B, mk y ∈ A) ∧ x.val ∈ closure B ∧ ∀ y ∈ B, ¬ touches x.val y := by
  let S := {y : X | mk y ∈ A ∧ touches x.val y}
  by_cases hs : S.Finite
  · by_cases h : x ∈ A
    · exact .inl ⟨fun _ ↦ x, fun _ ↦ h, tendsto_const_nhds⟩
    right
    refine ⟨(mk ⁻¹' A) \ S,fun _ hy ↦ hy.1,mem_closure_iff.mpr ?_,
      fun _ hy ht ↦ hy.2 ⟨hy.1,ht⟩⟩
    intro U hu hxu
    obtain ⟨y,hy,ha⟩ := mem_closure_iff.mp hx _ (isOpen_basic hu hs)
      ⟨hxu,fun he ↦ h he.1⟩
    exact ⟨y.val,hy.1,ha,hy.2⟩
  · left
    let e := Set.Infinite.natEmbedding S hs
    let f : ℕ → X := fun n ↦ (e n).val
    have hi : Function.Injective f := Subtype.val_injective.comp e.injective
    refine ⟨fun n ↦ mk (f n), fun n ↦ (e n).property.1, lift_limit ?_ ?_⟩
    · apply tendsto_nhds.mpr
      intro U hu hx
      exact Eventually.of_forall fun n ↦ (e n).property.2 U hu hx
    · intro a
      rw [← Nat.cofinite_eq_atTop]
      exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

private theorem avoid_value {ι : Type*} {l : Filter ι} {f : ι → X} {x a : X}
    (ht : Tendsto f l (𝓝 x)) (ha : ¬ touches x a) : ∀ᶠ i in l, f i ≠ a := by
  unfold touches at ha
  push Not at ha
  obtain ⟨U,hu,hx,ha⟩ := ha
  filter_upwards [ht.eventually (hu.eventually_mem hx)] with i hi
  exact fun h ↦ ha (h ▸ hi)

private theorem lift_subset {ι : Type*} {l : Filter ι} {f : ι → X} {x : X}
    {B : Set X} (hb : ∀ y ∈ B, ¬ touches x y) (hf : ∀ i, f i ∈ B)
    (ht : Tendsto f l (𝓝 x)) : Tendsto (fun i ↦ mk (f i)) l (𝓝 (mk x)) := by
  apply lift_limit ht
  intro a
  by_cases h : a ∈ B
  · exact avoid_value ht (hb a h)
  exact Eventually.of_forall fun i he ↦ h (he ▸ hf i)

private theorem touch_limit {x y : X} (h : touches x y) :
    Tendsto (fun _ : ℕ ↦ y) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun U hu hx ↦ Eventually.of_forall fun _ ↦ h U hu hx

omit [TopologicalSpace X] in
private theorem val_mem {y : CofiniteRefinement X} {A : Set X} (h : y ∈ mk '' A) :
    y.val ∈ A := by
  obtain ⟨a, ha, rfl⟩ := h
  exact ha

/-- Cofinite refinement preserves and reflects countable tightness. -/
theorem countablyTightSpace_iff :
    CountablyTightSpace (CofiniteRefinement X) ↔ CountablyTightSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨{a}, singleton_subset_iff.mpr ha, countable_singleton _,
        mem_closure_iff.mpr fun U hu hx ↦ ⟨a,h U hu hx,rfl⟩⟩
    push Not at he
    obtain ⟨C,hc,hcc,hx'⟩ := h.out _ _ (lift_closure hx he)
    refine ⟨val '' C, ?_, hcc.image _, image_closure_subset_closure_image continuous_val
      (mem_image_of_mem _ hx')⟩
    rintro _ ⟨y,hy,rfl⟩
    exact val_mem (hc hy)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact ⟨range f, range_subset_iff.mpr hf, countable_range _,
      mem_closure_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  obtain ⟨C,hc,hcc,hx''⟩ := h.out _ _ hx'
  exact ⟨mk '' C, image_subset_iff.mpr (fun y hy ↦ hb y (hc hy)), hcc.image _,
    lift_closure hx'' fun y hy ↦ ha y (hc hy)⟩

/-- Cofinite refinement preserves and reflects the Fréchet–Urysohn property. -/
theorem frechetUrysohnSpace_iff :
    FrechetUrysohnSpace (CofiniteRefinement X) ↔ FrechetUrysohnSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact ⟨fun _ ↦ a, fun _ ↦ ha, touch_limit h⟩
    push Not at he
    obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ (lift_closure hx he)
    exact ⟨val ∘ f, fun i ↦ val_mem (hf i), continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with h' | ⟨B,hb,hx',ha⟩
  · exact h'
  obtain ⟨f,hf,ht⟩ := h.closure_subset_seqClosure _ hx'
  exact ⟨_, fun n ↦ hb _ (hf n), lift_subset ha hf ht⟩

/-- Cofinite refinement preserves and reflects radiality. -/
theorem radialSpace_iff : RadialSpace (CofiniteRefinement X) ↔ RadialSpace X := by
  constructor
  · intro h
    refine ⟨fun A x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha,h⟩ := he
      exact exists_wellOrdered_subset_of_net (fun _ ↦ ha) (touch_limit h)
    push Not at he
    obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ (lift_closure hx he)
    exact exists_wellOrdered_subset_of_net (fun i : S ↦ val_mem (hs i.property))
      (continuous_val.continuousAt.tendsto.comp ht)
  intro h
  refine ⟨fun A x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',ha⟩
  · exact exists_wellOrdered_subset_of_net hf ht
  obtain ⟨S,hn,ho,hw,hs,ht⟩ := h.out _ _ hx'
  exact exists_wellOrdered_subset_of_net (fun i : S ↦ hb _ (hs i.property))
    (lift_subset ha (fun i : S ↦ hs i.property) ht)

/-- Cofinite refinement preserves and reflects sequentiality. -/
theorem sequentialSpace_iff : SequentialSpace (CofiniteRefinement X) ↔ SequentialSpace X := by
  constructor
  · intro h
    refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
    by_cases he : ∃ a ∈ A, touches x a
    · obtain ⟨a,ha',ht⟩ := he
      exact ha (fun _ ↦ ha') (touch_limit ht)
    push Not at he
    have hc : IsClosed (mk '' A) := by
      apply h.isClosed_of_seq
      intro f p hf ht
      exact mem_image_of_mem mk (ha (fun i ↦ val_mem (hf i))
        (continuous_val.continuousAt.tendsto.comp ht))
    exact val_mem (hc.closure_subset (lift_closure hx he))
  intro h
  refine ⟨fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_⟩
  rcases split_closure hx with ⟨f,hf,ht⟩ | ⟨B,hb,hx',hn⟩
  · exact ha hf ht
  by_contra hxa
  let D := {a : X | mk a ∈ A ∧ ¬ touches x.val a}
  let C := {z : X | ∃ a ∈ D, touches z a}
  have hc : IsClosed C := by
    apply h.isClosed_of_seq
    intro f z hf ht
    choose a had hfa using hf
    have ht' : Tendsto a atTop (𝓝 z) := by
      apply tendsto_nhds.mpr
      intro U hu hz
      filter_upwards [ht.eventually (hu.eventually_mem hz)] with i hi
      exact hfa i U hu hi
    have hnz : ¬ touches x.val z := by
      intro hz
      have htx : Tendsto a atTop (𝓝 x.val) :=
        tendsto_nhds.mpr fun U hu hx ↦ ht'.eventually (hu.eventually_mem (hz U hu hx))
      exact hxa (ha (fun i ↦ (had i).1) (lift_subset (B := D) (fun _ h ↦ h.2) had htx))
    by_cases he : ∃ y ∈ D, touches z y
    · exact he
    push Not at he
    exact ⟨z, ⟨ha (fun i ↦ (had i).1) (lift_subset he had ht'), hnz⟩, fun _ _ h ↦ h⟩
  have hbc : B ⊆ C := fun y hy ↦ ⟨y,⟨hb y hy,hn y hy⟩,fun _ _ h ↦ h⟩
  obtain ⟨a,had,hta⟩ := closure_minimal hbc hc hx'
  exact had.2 hta

/-- Compactness of countable closures passes to the refinement. -/
theorem omegaBounded (h : ∀ s : Set X, s.Countable → IsCompact (closure s)) :
    ∀ s : Set (CofiniteRefinement X), s.Countable → IsCompact (closure s) := by
  intro s hs
  have hc : IsCompact (val ⁻¹' closure (val '' s)) := by
    rw [isCompact_iff, image_preimage_eq _ val_surjective]
    exact h _ (hs.image _)
  exact hc.of_isClosed_subset isClosed_closure
    (closure_minimal (fun y hy ↦ subset_closure (mem_image_of_mem _ hy))
      (isClosed_closure.preimage continuous_val))

/-! ## Consequences of the continuous bijection to the original space -/

theorem reflectConnected (h : PreconnectedSpace (CofiniteRefinement X)) : PreconnectedSpace X :=
  preconnectedSpace_of_surjective val_surjective continuous_val

theorem reflectHyperconnected (h : PreirreducibleSpace (CofiniteRefinement X)) :
    PreirreducibleSpace X :=
  val_surjective.preirreducibleSpace continuous_val

theorem reflectSeparable (h : SeparableSpace (CofiniteRefinement X)) : SeparableSpace X :=
  val_surjective.denseRange.separableSpace continuous_val

theorem reflectHereditarilySeparable (h : HereditarilySeparableSpace (CofiniteRefinement X)) :
    HereditarilySeparableSpace X := by
  refine ⟨fun A ↦ ?_⟩
  let f : (val ⁻¹' A) → A := fun a ↦ ⟨a.val.val,a.property⟩
  have hs : Function.Surjective f := fun a ↦ ⟨⟨mk a.val,a.property⟩,rfl⟩
  have := h.out (val ⁻¹' A)
  exact hs.denseRange.separableSpace ((continuous_val.comp continuous_subtypeVal).subtype_mk _)

theorem reflectPseudocompact (h : PseudocompactSpace (CofiniteRefinement X)) :
    PseudocompactSpace X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨⟨a,ha⟩,⟨b,hb⟩⟩ := h.bddAbove_and_bddBelow_range
    ⟨f ∘ val, f.continuous.comp continuous_val⟩
  exact ⟨⟨a,forall_mem_range.mpr fun x ↦ ha ⟨mk x,rfl⟩⟩,
    ⟨b,forall_mem_range.mpr fun x ↦ hb ⟨mk x,rfl⟩⟩⟩

theorem reflectStronglyConnected (h : StronglyConnectedSpace (CofiniteRefinement X)) :
    StronglyConnectedSpace X :=
  ⟨fun f x y ↦ h.apply_eq_apply ⟨f ∘ val,f.continuous.comp continuous_val⟩ (mk x) (mk y)⟩

theorem reflectCcc (h : ∀ S : Set (Set (CofiniteRefinement X)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  ccc_of_continuous_surjective continuous_val val_surjective h

private theorem lift_disconnected {A : Set X} (ha : IsTotallyDisconnected A) :
    IsTotallyDisconnected (val ⁻¹' A) := by
  intro B hb hc x hx y hy
  have hs := ha (val '' B) (image_subset_iff.mpr hb) (hc.image _ continuous_val.continuousOn)
  exact val_injective (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem countableDispersion (h : HasCountableDispersionSet X) :
    HasCountableDispersionSet (CofiniteRefinement X) := by
  obtain ⟨D,hd,ht⟩ := h.exists_set
  exact ⟨val ⁻¹' D,hd.preimage val_injective,lift_disconnected ht⟩

theorem isolated (h : HasIsolatedPoint X) : HasIsolatedPoint (CofiniteRefinement X) := by
  obtain ⟨p,hp⟩ := h.exists_isOpen_singleton
  have he : ({mk p} : Set (CofiniteRefinement X)) = val ⁻¹' {p} := by
    ext x
    exact ⟨fun h ↦ congrArg val (show x = mk p from h), fun h ↦ val_injective h⟩
  exact ⟨mk p,he.symm ▸ hp.preimage continuous_val⟩

theorem scattered (h : ScatteredSpace X) : ScatteredSpace (CofiniteRefinement X) := by
  apply scatteredSpace_iff_exists_isolated.mpr
  intro A ha
  obtain ⟨_,⟨x,hx,rfl⟩,U,hu,hs⟩ := scatteredSpace_iff_exists_isolated.mp h _ (ha.image val)
  exact ⟨x,hx,val ⁻¹' U,continuous_val.continuousAt hu,fun y hy ↦
    val_injective (hs ⟨hy.1,mem_image_of_mem _ hy.2⟩)⟩

theorem finiteRank (h : FiniteCantorBendixsonRankSpace X) :
    FiniteCantorBendixsonRankSpace (CofiniteRefinement X) := by
  have aux (n : ℕ) : cbDerivedSetIter n (univ : Set (CofiniteRefinement X)) ⊆
      val ⁻¹' cbDerivedSetIter n univ := by
    induction n with
    | zero => exact subset_univ _
    | succ n ih =>
      rw [cbDerivedSetIter, cbDerivedSetIter]
      intro x hx
      refine ⟨ih hx.1, closure_mono ?_
        (image_closure_subset_closure_image continuous_val (mem_image_of_mem _ hx.2))⟩
      rintro _ ⟨y,hy,rfl⟩
      exact ⟨ih hy.1,fun he ↦ hy.2 (val_injective he)⟩
  obtain ⟨n,hn⟩ := h.exists_cbDerivedSetIter_eq_empty
  exact ⟨n,eq_empty_of_subset_empty (by simpa [hn] using aux n)⟩

omit [TopologicalSpace X] in
theorem subsingleton_iff : Subsingleton (CofiniteRefinement X) ↔ Subsingleton X :=
  equiv.subsingleton_congr

omit [TopologicalSpace X] in
theorem cardinalityC_iff :
    Cardinal.mk (CofiniteRefinement X) = Cardinal.continuum ↔
      Cardinal.mk X = Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLtC_iff :
    Cardinal.mk (CofiniteRefinement X) < Cardinal.continuum ↔
      Cardinal.mk X < Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLeC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ Cardinal.continuum ↔
      Cardinal.mk X ≤ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

omit [TopologicalSpace X] in
theorem cardinalityLePowerC_iff :
    Cardinal.mk (CofiniteRefinement X) ≤ 2 ^ Cardinal.continuum ↔
      Cardinal.mk X ≤ 2 ^ Cardinal.continuum := by
  rw [Cardinal.mk_congr equiv]

/-- An injective sequence in the original space converges to exactly the same
points in the refinement. -/
theorem nontrivialConvergentSequence_iff :
    HasNontrivialConvergentSequence (CofiniteRefinement X) ↔ HasNontrivialConvergentSequence X := by
  constructor
  · intro h
    obtain ⟨f,x,hi,ht⟩ := h.out
    exact ⟨val ∘ f,x.val,val_injective.comp hi,continuous_val.continuousAt.tendsto.comp ht⟩
  intro h
  obtain ⟨f,x,hi,ht⟩ := h.out
  refine ⟨mk ∘ f,mk x,equiv.symm.injective.comp hi,lift_limit ht ?_⟩
  intro a
  rw [← Nat.cofinite_eq_atTop]
  exact hi.tendsto_cofinite (show {a}ᶜ ∈ (cofinite : Filter X) by simp)

theorem sequentiallyDiscrete (h : SequentiallyDiscreteSpace X) :
    SequentiallyDiscreteSpace (CofiniteRefinement X) :=
  ⟨fun f x ht ↦ (h.eventually_eq_of_tendsto (val ∘ f) x.val
    (continuous_val.continuousAt.tendsto.comp ht)).mono fun _ h ↦ val_injective h⟩

theorem uniqueSequentialLimits (h : UniqueSequentialLimitsSpace X) :
    UniqueSequentialLimitsSpace (CofiniteRefinement X) :=
  ⟨fun h₁ h₂ ↦ val_injective (h.eq_of_tendsto (continuous_val.continuousAt.tendsto.comp h₁)
    (continuous_val.continuousAt.tendsto.comp h₂))⟩

end TopologyByExample.CofiniteRefinement
