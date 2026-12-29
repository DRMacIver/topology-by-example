/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Topology
public import TopologyByExample.OpenProblems.QagtPartQ3

/-!
# The family of closed discrete rows

The column of a point on a fixed discrete row can be recovered by
a continuous map into the discrete natural numbers. Each row is a
retract and remains closed and discrete after refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

open QagtPartQ3

private theorem initial_column (r : ℕ) :
    Continuous (fun x : G ↦ x.val.2 r) :=
  (continuous_apply r).comp (continuous_snd.comp continuous_subtypeVal)

variable {t : TopologicalSpace G}

/-- Read the column of a point on row r in the second array. -/
def column (r : ℕ) (x : G) :=
  invFun (fun k : ℕ ↦ Finsupp.single k (1 : F)) (x.val.2 r)

theorem column_d (r k : ℕ) : column r (d r k) = k := by
  unfold column
  rw [d_coord]
  exact leftInverse_invFun (Finsupp.single_left_injective one_ne_zero) _

theorem continuous_column (ht : t ≤ initial) (r : ℕ) :
    @Continuous G ℕ t _ (column r) := by
  exact continuous_of_discreteTopology.comp (continuous_le_dom ht (initial_column r))

private theorem discrete_row (ht : t ≤ initial) (h2 : @T2Space G t) (r : ℕ) :
    (range (d r)).Infinite ∧ @IsClosed G t (range (d r)) ∧ @IsDiscrete G t (range (d r)) := by
  let _ := t
  have hi : Injective (d r) := LeftInverse.injective (column_d r)
  have hc := continuous_column ht r
  refine ⟨infinite_range_of_injective hi,?_,isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  · have he : range (d r) = {x | d r (column r x) = x} := by
      ext x
      constructor
      · rintro ⟨i,rfl⟩
        exact congrArg (d r) (column_d r i)
      exact fun h ↦ ⟨_,h⟩
    rw [he]
    exact isClosed_eq ((continuous_of_discreteTopology : Continuous (d r)).comp hc) continuous_id
  · rintro _ ⟨i,rfl⟩
    refine ⟨column r ⁻¹' {i},(isOpen_discrete _).preimage hc,?_⟩
    ext x
    constructor
    · rintro ⟨he,k,rfl⟩
      change column r (d r k) = i at he
      exact congrArg (d r) ((column_d r k).symm.trans he)
    rintro (rfl : x = d r i)
    exact ⟨column_d _ _,mem_range_self _⟩

/-- The family of rows in the second array. -/
def network : Set (Set G) := range fun r ↦ range (d r)

theorem networks (ht : t ≤ initial) (h2 : @T2Space G t)
    (hr : ∀ V ∈ @nhds G t 0, Rows V) :
    @IsStrictVDNetworkAt G t 0 network ∧ @IsVDNetworkAt G t 0 network := by
  let _ := t
  have hc : network.Countable := countable_range _
  have hd : ∀ V ∈ network, V.Infinite ∧ IsClosed V ∧ IsDiscrete V := by
    rintro _ ⟨r,rfl⟩
    exact discrete_row ht h2 r
  have hf (U : Set G) (ho : IsOpen U) (hu : 0 ∈ U) :
      ∃ V ∈ network, (V \ U).Finite := by
    obtain ⟨r,h⟩ := (hr U (ho.mem_nhds hu)).exists
    obtain ⟨N,hN⟩ := eventually_atTop.mp h
    refine ⟨_,mem_range_self r,((finite_Iio N).image (d r)).subset ?_⟩
    rintro _ ⟨⟨k,rfl⟩,hk⟩
    exact ⟨k,lt_of_not_ge fun h' ↦ hk (hN _ h'),rfl⟩
  refine ⟨⟨hc,hd,hf⟩,hc,hd,fun U ho hu ↦ ?_⟩
  obtain ⟨V,hv,hfin⟩ := hf U ho hu
  refine ⟨V,hv,fun h ↦ (hd V hv).1 ((hfin.union h).subset fun x hx ↦ ?_)⟩
  by_cases he : x ∈ U
  · exact Or.inr ⟨hx,he⟩
  exact Or.inl ⟨hx,he⟩

end TopologyByExample.OpenProblems.Resolved.VanDouwen
