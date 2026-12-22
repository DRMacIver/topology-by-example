/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GatedRealise
public import TopologyByExample.Spaces.GatedBeta
public import TopologyByExample.Theorems.GridProperties
public import Mathlib.Topology.Separation.Connected

/-!
# A locally connected continuum with copies of βℕ in all infinite closed sets

Each countable list of points is separated by the blocks below one countable
ordinal. The following stage handles all colourings of a suitable subsequence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Cardinal
open scoped unitInterval

namespace TopologyByExample.Gated
open Iteration

/-- A rule realising the resolutions. -/
def rules : Rule := allStages.choose

/-- The simultaneous limit of the countable stages. -/
abbrev Space := K rules univ

instance : ConnectedSpace Space := allStages.choose_spec.1.conn
instance : LocallyConnectedSpace Space := allStages.choose_spec.1.loc

instance : SeparableSpace Space := by
  obtain ⟨D,hd,hd'⟩ := exists_countable_dense A
  refine ⟨param rules univ '' D, hd.image _, ?_⟩
  intro y
  apply mem_closure_iff.mpr
  intro U ho hy
  obtain ⟨x,hx,hD⟩ := hd'.inter_open_nonempty _ isOpen_interior
    (allStages.choose_spec.1.dense U ho ⟨y,hy⟩)
  exact ⟨_, (interior_subset hx : x ∈ param rules univ ⁻¹' U), mem_image_of_mem _ hD⟩

/-- The initial parameters occur unchanged in the limit. -/
def start (x : Block) : Space := param rules univ (x, 0)

theorem start_injective : Function.Injective start :=
  fun _ _ h ↦ congrArg (fun x : Space ↦ x.val.1) h

instance : Nontrivial Space := start_injective.nontrivial

/-- The cardinality of the entire product is already attained by the initial block. -/
theorem card : #Space = 2 ^ 𝔠 :=
  le_antisymm ((mk_set_le _).trans mk_A_le)
    (le_mk_block.trans (mk_le_of_injective start_injective))

private theorem separate (u : ℕ → Space) :
    ∃ i : OmegaOne, ∀ n m, cut (Iio i) (u n).val = cut (Iio i) (u m).val → u n = u m := by
  classical
  have chooseCoord (p : ℕ × ℕ) : ∃ j : OmegaOne,
      ((u p.1).val.2 j = (u p.2).val.2 j → (u p.1).val.2 = (u p.2).val.2) := by
    by_cases h : (u p.1).val.2 = (u p.2).val.2
    · exact ⟨Classical.arbitrary _, fun _ ↦ h⟩
    obtain ⟨j,hj⟩ := Function.ne_iff.mp h
    exact ⟨j, fun e ↦ (hj e).elim⟩
  choose j hj using chooseCoord
  obtain ⟨k,hk⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  obtain ⟨i,hi⟩ := exists_gt k
  refine ⟨i, fun n m h ↦ ?_⟩
  have h1 := congrArg (fun x : A ↦ x.1) h
  refine Subtype.ext (Prod.ext h1 (hj (n,m) ?_))
  have hl : j (n,m) < i := lt_of_le_of_lt (hk (mem_range_self _)) hi
  simpa [cut,hl] using congrArg (fun p : A ↦ p.2 (j (n,m))) h

private def project (i : OmegaOne) : C(Space, K rules (Iic i)) :=
  restrict rules (subset_univ _)

private theorem prev (i : OmegaOne) (p : Space) :
    cut (Iio i) (project i p).val = cut (Iio i) p.val :=
  cut_cut Iio_subset_Iic_self _

instance : SequentiallyDiscreteSpace Space where
  eventually_eq_of_tendsto u x h := by
    obtain ⟨i,hi⟩ := separate (fun n ↦ if n = 0 then x else u (n - 1))
    filter_upwards [(allStages.choose_spec.2 i).1 _ _ (((project i).continuous.tendsto x).comp h)]
      with n hn
    have he : cut (Iio i) (u n).val = cut (Iio i) x.val := by
      simpa only [Function.comp_apply, prev] using hn
    simpa using hi (n+1) 0 (by simpa using he)

/-- Every infinite closed subset contains a copy of the Stone–Čech compactification
of the natural numbers. -/
theorem closed_beta (F : Set Space) (hc : IsClosed F) (hi : F.Infinite) : ContainsBetaNat F := by
  refine closed_containsBetaNat_of_colourings ?_ F hc hi
  intro u hu
  obtain ⟨i,h⟩ := separate u
  have hinj : Function.Injective (fun n ↦ cut (Iio i) (project i (u n)).val) := by
    intro n m he
    exact hu (h n m (by simpa only [prev] using he))
  obtain ⟨k,hk,hc'⟩ := (allStages.choose_spec.2 i).2 (project i ∘ u) hinj
  refine ⟨k,hk,fun S ↦ ?_⟩
  obtain ⟨g,hg⟩ := hc' S
  exact ⟨g.comp (project i),hg⟩

/-- The entire space also contains a copy of βℕ. -/
theorem beta : ContainsBetaNat Space := by
  have hi : (univ : Set Space).Infinite :=
    isPreconnected_univ.infinite_of_nontrivial nontrivial_univ
  obtain ⟨u,hu⟩ := (closed_beta _ isClosed_univ hi).out
  exact ⟨⟨_, IsEmbedding.subtypeVal.comp hu⟩⟩

end TopologyByExample.Gated
