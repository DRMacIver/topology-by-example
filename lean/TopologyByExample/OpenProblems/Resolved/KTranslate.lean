/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.Theorems.Consolidated.TbeOp0381

/-!
# Countably many simultaneous translation tests

On a compact set, a continuous family of metrizable tests can be reduced
to countably many tests and sample points. For each finite list take
a countable dense sample of the corresponding projection. Lucas Wiman's
countable closure lemma arranges that the samples required by the chosen
tests have themselves been chosen. Compactness then gives exact agreement
on all chosen tests at some limit of sample points.

In a paratopological group with a dense union of countably many compact
sets we apply this to the tests sending a point to all the left translates
of a continuous real function evaluated there. On each compact piece this
is one test into a metrizable function space. No continuity of inversion
is needed.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Resolved.KTranslate

variable {X Y I : Type} [TopologicalSpace X] [R1Space X] [TopologicalSpace Y]
  [PseudoMetrizableSpace Y] [T2Space Y]

private theorem sample (x : I → X) {K : Set X} (hK : IsCompact K)
    (hx : ∀ i, x i ∈ K) (f : I → X → Y) (hf : ∀ i, Continuous (f i))
    (F : Finset I) :
    ∃ J : Set I, J.Countable ∧
      ∀ i, ∃ y ∈ closure (x '' J), ∀ j ∈ F, f j y = f j (x i) := by
  classical
  let p : X → F → Y := fun a j ↦ f j.val a
  have hp : Continuous p := continuous_pi fun j ↦ hf j.val
  have hs : IsSeparable (range (p ∘ x)) := (hK.image hp).isSeparable.mono
    (range_subset_iff.mpr fun i ↦ mem_image_of_mem p (hx i))
  obtain ⟨B, hB, hc, hd⟩ := hs.exists_countable_dense_subset
  choose pick he using fun b : B ↦ hB b.property
  have := hc.to_subtype
  let J := range pick
  have hk : IsCompact (closure (x '' J)) :=
    hK.closure_of_subset (image_subset_iff.mpr fun i _ ↦ hx i)
  have hsub : closure B ⊆ p '' closure (x '' J) := by
    refine closure_minimal ?_ (hk.image hp).isClosed
    intro b hb
    exact ⟨x (pick ⟨b, hb⟩), subset_closure
      (mem_image_of_mem x (mem_range_self _)), he ⟨b, hb⟩⟩
  refine ⟨J, countable_range pick, fun i ↦ ?_⟩
  obtain ⟨y, hy, e⟩ := hsub (hd (mem_range_self i))
  exact ⟨y, hy, fun j hj ↦ congrFun e ⟨j, hj⟩⟩

/-- The tests indexed by a countable set of samples suffice to match every
point of the family by a point in the closure of those samples. -/
public theorem match_tests (x : I → X) {K : Set X} (hK : IsCompact K)
    (hx : ∀ i, x i ∈ K) (f : I → X → Y) (hf : ∀ i, Continuous (f i)) :
    ∃ J : Set I, J.Countable ∧
      ∀ i, ∃ y ∈ closure (x '' J), ∀ j ∈ J, f j y = f j (x i) := by
  classical
  choose D hc hD using sample x hK hx f hf
  obtain ⟨J, -, hJ, hop⟩ := ScreenableDowker.exists_countable_closed
    (fun _ F ↦ D F) (fun _ ↦ hc) (countable_empty : (∅ : Set I).Countable)
  refine ⟨J, hJ, fun i ↦ ?_⟩
  have hk : IsCompact (closure (x '' J)) :=
    hK.closure_of_subset (image_subset_iff.mpr fun j _ ↦ hx j)
  let T (j : J) := {y : X | f j.val y = f j.val (x i)}
  have ht (j) : IsClosed (T j) := isClosed_eq (hf j.val) continuous_const
  have hfin (F : Finset J) : (closure (x '' J) ∩ ⋂ j ∈ F, T j).Nonempty := by
    let E := F.image (Subtype.val : J → I)
    have hE : (E : Set I) ⊆ J := by
      intro j hj
      obtain ⟨a, -, rfl⟩ := Finset.mem_image.mp hj
      exact a.property
    obtain ⟨y, hy, he⟩ := hD E i
    refine ⟨y, closure_mono (image_mono (hop 0 E hE)) hy, mem_iInter₂.mpr ?_⟩
    exact fun j hj ↦ he j.val (Finset.mem_image_of_mem _ hj)
  obtain ⟨y, hy, he⟩ := hk.inter_iInter_nonempty T ht hfin
  exact ⟨y, hy, fun j hj ↦ mem_iInter.mp he ⟨j, hj⟩⟩

variable {G : Type} [Group G] [TopologicalSpace G] [ContinuousMul G]

/-- Left translates of a function, packaged as countably many continuous
functions on compact sets of translating elements. -/
@[expose] public noncomputable def test (K : ℕ → Set G) (f : C(G, ℝ)) (x : G) :
    ∀ n, C(↥(K n), ℝ) :=
  fun _ ↦ ⟨fun g ↦ f (g.val * x), f.continuous.comp (continuous_subtypeVal.mul continuous_const)⟩

/-- The translate test varies continuously in the point. -/
public theorem continuous_test (K : ℕ → Set G) (f : C(G, ℝ)) : Continuous (test K f) := by
  refine continuous_pi fun n ↦ ?_
  let u : C(G × ↥(K n), ℝ) := ⟨fun p ↦ f (p.2.val * p.1),
    f.continuous.comp ((continuous_subtypeVal.comp continuous_snd).mul continuous_fst)⟩
  exact u.curry.continuous

/-- Agreement of the tests gives agreement at every left translate. -/
public theorem test_eq {K : ℕ → Set G} (hd : Dense (⋃ n, K n))
    {f : C(G, ℝ)} {x y : G} (he : test K f x = test K f y) (g : G) :
    f (g * x) = f (g * y) := by
  have h : EqOn (fun a ↦ f (a * x)) (fun a ↦ f (a * y)) (⋃ n, K n) := by
    intro a ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact DFunLike.congr_fun (congrFun he n) ⟨a, hn⟩
  exact h.closure (f.continuous.comp (continuous_id.mul continuous_const))
    (f.continuous.comp (continuous_id.mul continuous_const)) (hd g)

end TopologyByExample.OpenProblems.Resolved.KTranslate
