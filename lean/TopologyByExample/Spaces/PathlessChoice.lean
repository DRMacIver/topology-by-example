/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PathlessStage
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SparseTwin001
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin022
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.TinyBundle002
public import TopologyByExample.Theorems.LeafBundle006
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle005
public import TopologyByExample.Theorems.TinyBundle006
public import TopologyByExample.Theorems.TinyBundle007
public import TopologyByExample.Theorems.TinyBundle014
public import TopologyByExample.Theorems.TinyBundle021
public import TopologyByExample.Theorems.TreeIncidenceRealisation
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.UrysohnsLemma

/-!
# Distinct parameters for moving paths

For every path with nonconstant first projection, discard all first-coordinate
values attained on a fixed countable dense sequence. There are still continuum
many choices. Transfinite recursion selects a different value for each path.
At a time giving that value the dense sequence supplies times approaching it
whose first coordinates may be taken pairwise distinct.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open scoped unitInterval

namespace TopologyByExample.Pathless

/-- Adding a circle factor preserves all the stage hypotheses. -/
def Stage.circle (X : Stage) : Stage := by
  let : LocallyPathConnectedSpace Circle := Circle.locallyPathConnectedSpace
  exact { carrier := X × Circle }

/-- Paths in the product which move in the original space. -/
abbrev Moving (X : Stage) := {γ : C(I, X × Circle) // ∃ s t, (γ s).1 ≠ (γ t).1}

private theorem large (X : Stage) {S : Set X} (hc : IsPreconnected S)
    (hn : S.Nontrivial) : 𝔠 ≤ #S := by
  obtain ⟨x, hx, y, hy, hxy⟩ := hn
  obtain ⟨f, hf, hg, _⟩ := exists_continuous_zero_one_of_isClosed
    (isClosed_singleton (x := x)) (isClosed_singleton (x := y))
    (disjoint_singleton.mpr hxy)
  have sub : Icc (0 : ℝ) 1 ⊆ f '' S :=
    (hc.image f f.continuous.continuousOn).Icc_subset
      ⟨x, hx, hf (mem_singleton x)⟩ ⟨y, hy, hg (mem_singleton y)⟩
  exact (mk_Icc_real zero_lt_one).symm.le.trans
    ((mk_le_mk_of_subset sub).trans mk_image_le)

/-- Every stage has cardinality continuum. -/
theorem Stage.card (X : Stage) : #X = 𝔠 := by
  apply le_antisymm
  · choose u hu ht using fun x : X ↦ mem_closure_iff_seq_limit.mp (denseRange_denseSeq X x)
    choose v hv using fun x n ↦ hu x n
    have hinj : Function.Injective v := by
      intro x y he
      have huv : u x = u y := funext fun n ↦ by rw [← hv, ← hv y, he]
      exact tendsto_nhds_unique (ht x) (huv.symm ▸ ht y)
    exact (mk_le_of_injective hinj).trans_eq (by rw [← power_def, mk_nat, aleph0_power_aleph0])
  · obtain ⟨x, y, hxy⟩ := exists_pair_ne X
    simpa only [mk_univ] using large X isPreconnected_univ
      ⟨x, mem_univ _, y, mem_univ _, hxy⟩

private theorem moving_card (X : Stage) : #(Moving X) ≤ 𝔠 := by
  let A (g : Moving X) (n : ℕ) : X.circle := g.val (denseSeq I n)
  have h : Function.Injective A := by
    intro g k e
    apply Subtype.ext
    apply DFunLike.coe_injective
    exact (denseRange_denseSeq I).equalizer g.val.continuous k.val.continuous e
  exact (mk_le_of_injective h).trans_eq (by
    rw [← power_def, mk_nat, X.circle.card, continuum_power_aleph0])

open BernsteinRecursion in
private theorem choose_distinct {A B : Type} (h : #A ≤ 𝔠) (S : A → Set B)
    (hc : ∀ a, #(S a) = 𝔠) :
    ∃ f : A → B, Function.Injective f ∧ ∀ a, f a ∈ S a := by
  rcases isEmpty_or_nonempty A with hempty | hne
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  obtain ⟨e⟩ := (Cardinal.le_def A Index).mp (h.trans_eq cardinal_index.symm)
  obtain ⟨r, hr⟩ := e.injective.hasLeftInverse
  let T := S ∘ r
  have ht (i : Index) : #(T i) = 𝔠 := hc (r i)
  refine ⟨fun a ↦ (pairs T ht (e a)).1, (first_injective T ht).comp e.injective, ?_⟩
  intro a
  have ha := (pairs_spec T ht (e a)).1
  simpa only [T, Function.comp_apply, hr a] using ha

variable {X : Stage}

private def coord (g : Moving X) (s : I) := (g.val s).1

private def good (g : Moving X) : Set X := range (coord g) \ range (coord g ∘ denseSeq I)

private theorem good_card (g : Moving X) : #(good g) = 𝔠 := by
  obtain ⟨s, t, hst⟩ := g.property
  have h : #(range (coord g)) = 𝔠 := by
    refine le_antisymm ((mk_set_le _).trans_eq X.card)
      (large X (isPreconnected_range g.val.continuous.fst) ?_)
    exact ⟨_, mem_range_self s, _, mem_range_self t, hst⟩
  unfold good
  rw [mk_sdiff_eq_left, h]
  · exact aleph0_le_mk_set.mp (aleph0_lt_continuum.le.trans_eq h.symm)
  · exact mk_range_le.trans_lt (by rw [mk_nat, h]; exact aleph0_lt_continuum)

private theorem approach (g : Moving X) (s : I) (hs : coord g s ∈ good g) :
    ∃ u : ℕ → I, Tendsto u atTop (𝓝 s) ∧ Function.Injective (fun n ↦ coord g (u n)) ∧
      ∀ n, coord g (u n) ≠ coord g s := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp (denseRange_denseSeq I s)
  have ne (n) : coord g (u n) ≠ coord g s := by
    obtain ⟨k, hk⟩ := hu n
    exact fun e ↦ hs.2 ⟨k, (congrArg (coord g) hk).trans e⟩
  have hinf : (range (coord g ∘ u)).Infinite := by
    intro hfin
    have hlim : Tendsto (coord g ∘ u) atTop (𝓝 (coord g s)) :=
      (g.val.continuous.fst.tendsto s).comp ht
    obtain ⟨n, hn⟩ := hfin.isClosed.mem_of_tendsto hlim
      (Eventually.of_forall fun n ↦ mem_range_self n)
    exact ne n hn
  obtain ⟨e, he, hi⟩ := SelectionPrinciples.exists_strictMono_injective_subsequence hinf
  exact ⟨u ∘ e, ht.comp he.tendsto_atTop, hi, fun n ↦ ne (e n)⟩

/-- Choose a distinct point of each moving path, approached along the path by
points whose first coordinates are different from each other and from the limit. -/
theorem choose_parameters (X : Stage) :
    ∃ t : Moving X → I, Function.Injective (fun g : Moving X ↦ g.val (t g)) ∧
      ∀ g, ∃ u : ℕ → I, Tendsto u atTop (𝓝 (t g)) ∧
        Function.Injective (fun n ↦ (g.val (u n)).1) ∧
        ∀ n, (g.val (u n)).1 ≠ (g.val (t g)).1 := by
  obtain ⟨f, hi, hf⟩ := choose_distinct (moving_card X) good good_card
  choose t ht using fun g ↦ (hf g).1
  refine ⟨t, ?_, fun g ↦ approach g (t g) (by rw [ht]; exact hf g)⟩
  intro g k e
  apply hi
  rw [← ht g, ← ht k]
  exact congrArg Prod.fst e

end TopologyByExample.Pathless
