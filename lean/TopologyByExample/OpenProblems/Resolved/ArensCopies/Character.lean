/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import all TopologyByExample.OpenProblems.Resolved.ArensCopies.Answers
import all TopologyByExample.OpenProblems.Resolved.ArensCopies.Directed
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Spaces.MooreLSpace.HereditarilyLindelof
import TopologyByExample.Cardinals.TinyBundle006
import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SparseTwin049
import all TopologyByExample.Theorems.SymmetrizableSize
import Mathlib.Tactic

/-!
# Character of spaces with symmetrizable square

Sequentiality of the product with Arens' space forces a symmetrizable
space to have a hereditarily Lindelöf weak ball at each point. This
gives open neighbourhoods of cardinality at most the continuum.
Under CH, the closed embedding result for Arens' space thus gives
a bound on the character whenever the square is symmetrizable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.ArensCopies

open Develop ArensSpace

variable {X : Type} [TopologicalSpace X]

private theorem separated [Symmetrizable X] (P : Set X)
    (h : ¬ HereditarilyLindelofSpace P) :
    ∃ a : ℕ → X, (∀ j, a j ∈ P) ∧
      ∀ y : X, ∀ φ : ℕ → ℕ, StrictMono φ → ¬ Tendsto (a ∘ φ) atTop (𝓝 y) := by
  obtain ⟨B, _, hs, ha, hd, ho⟩ := Symmetrizable.out (X := X)
  obtain ⟨f, U, hu, hm, he⟩ :=
    Solutions.MooreLSpace.exists_rightSeparated_of_not_hereditarilyLindelofSpace' h
  choose V hv hu' using fun i ↦ isOpen_induced_iff.mp (hu i)
  have hx (i) : (f i).val ∈ V i := show f i ∈ Subtype.val ⁻¹' V i from hu' i ▸ hm i
  choose n hn using fun i ↦ (ho _).mp (hv i) _ (hx i)
  obtain ⟨k, hk⟩ := uniform n
  choose j hj hkj using hk
  let u : ℕ → OmegaOne := Nat.rec (j ⊥) (fun _ z ↦ j z)
  have hmono : StrictMono u := strictMono_nat_of_lt_succ fun _ ↦ hj _
  have hku (i) : n (u i) = k := by cases i <;> exact hkj _
  let a (i) := (f (u i)).val
  have hsep (i l : ℕ) (hil : i < l) : a l ∉ V (u i) := by
    intro hmem
    apply he _ _ (hmono hil)
    rw [← hu']
    exact hmem
  have hc : IsClosed (range a) := by
    refine Develop.closed_range_of_uniform_balls hs ha hd ho k a
      (fun i ↦ V (u i)) (fun _ ↦ hv _) (fun i ↦ ?_) hsep
    rw [← hku i]
    exact hn _
  refine ⟨a, fun _ ↦ (f _).property, fun y φ hφ ht ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hc.mem_of_tendsto ht (Eventually.of_forall fun _ ↦ mem_range_self _)
  obtain ⟨l, hl, hl'⟩ := ((hφ.tendsto_atTop.eventually (eventually_gt_atTop i)).and
    (ht.eventually ((hv _).mem_nhds (hx (u i))))).exists
  exact hsep _ _ hl hl'

private theorem small_ball [T2Space X] [Symmetrizable X] [SequentialSpace (X × ArensSpace)]
    {B : ℕ → X → Set X} (ha : ∀ x, Antitone fun n ↦ B n x)
    (ho : ∀ U, IsOpen U ↔ ∀ x ∈ U, ∃ n, B n x ⊆ U) (x : X) :
    ∃ i, #(B i x) ≤ 𝔠 := by
  by_contra! h
  have hbad (i) : ¬ HereditarilyLindelofSpace (B i x) := by
    intro _
    have := countableSpread_of_hereditarilyLindelof (X := B i x)
    exact (h i).not_ge (PiBounds.spread Cardinals.gdelta_points_of_hereditarilyLindelof)
  choose a hm he using fun i ↦ separated _ (hbad i)
  let row (i j : ℕ) := (a i j, pt i j)
  have : T1Space ArensSpace := @Develop.t1 ArensSpace _ Develop.arens
  have hr (i) : IsClosed (range (row i)) :=
    isClosed_range_of_not_tendsto fun y φ hφ ht ↦
      he i y.1 φ hφ ((continuous_fst.tendsto y).comp ht)
  let S := ⋃ i, range (row i)
  have hs : IsClosed S := by
    refine IsSeqClosed.isClosed fun u y hu ht ↦ ?_
    choose i j hj using fun n ↦ mem_iUnion.mp (hu n)
    obtain ⟨k, hk⟩ := subset_stage
      ((continuous_snd.tendsto y).comp ht).isCompact_insert_range
    have hi (n) : i n < k := by
      apply in_stage (j := j n)
      have hle := hk (Or.inr (mem_range_self n))
      rwa [comp_apply, ← hj n] at hle
    have hc := (finite_Iio k).isClosed_biUnion (fun i _ ↦ hr i)
    exact (iUnion₂_subset fun i _ ↦ subset_iUnion (fun i ↦ range (row i)) i)
      (hc.mem_of_tendsto ht (Eventually.of_forall fun n ↦
        mem_iUnion₂.mpr ⟨i n, hi n, j n, hj n⟩))
  have hx : (x, top) ∈ Sᶜ := by
    intro hh
    obtain ⟨i, j, hj⟩ := mem_iUnion.mp hh
    cases (show pt i j = top from congrArg Prod.snd hj)
  obtain ⟨U, V, hu, hxu, hv, hxv, huv⟩ := mem_nhds_prod_iff'.mp (hs.isOpen_compl.mem_nhds hx)
  obtain ⟨m, hm'⟩ := (ho _).mp hu x hxu
  obtain ⟨i, hi, hi'⟩ := ((eventually_ge_atTop m).and
    ((tendsto_lim_top injective_id).eventually (hv.mem_nhds hxv))).exists
  obtain ⟨j, hj⟩ := ((tendsto_pt_lim i injective_id).eventually (hv.mem_nhds hi')).exists
  exact huv (show row i j ∈ U ×ˢ V from ⟨hm' (ha _ hi (hm _ _)), hj⟩)
    (mem_iUnion.mpr ⟨i, mem_range_self _⟩)

private theorem local_size [T2Space X] [Symmetrizable X] [SequentialSpace (X × ArensSpace)]
    (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ #U ≤ 𝔠 := by
  obtain ⟨B, _, _, ha, _, ho⟩ := Symmetrizable.out (X := X)
  choose n hn using small_ball ha ho
  let step (A : Set X) := ⋃ y : A, B (n y) y
  let S : ℕ → Set X := Nat.rec {x} (fun _ ↦ step)
  have hc (m : ℕ) : #↥(S m) ≤ 𝔠 := by
    induction m with
    | zero => exact (mk_singleton x).le.trans (one_le_aleph0.trans aleph0_le_continuum)
    | succ m ih =>
      exact (Solutions.TbeOp0521.mk_iUnion_le_of_le
          (fun y : ↥(S m) ↦ B (n y.val) y.val) (fun y ↦ hn y.val)).trans
        ((mul_le_mul' ih le_rfl).trans_eq continuum_mul_self)
  refine ⟨⋃ m, S m, (ho _).mpr ?_, mem_iUnion.mpr ⟨0, mem_singleton _⟩, ?_⟩
  · intro y hy
    obtain ⟨m, hm⟩ := mem_iUnion.mp hy
    exact ⟨n y, (subset_iUnion (fun z : ↥(S m) ↦ B (n z.val) z.val) ⟨y, hm⟩).trans
      (subset_iUnion S (m + 1))⟩
  · exact (Solutions.TbeOp0521.mk_iUnion_le_of_le S hc).trans
      (by rw [mk_nat, aleph0_mul_continuum])

/-- TBE-OP-3464 holds under the continuum hypothesis. -/
public theorem op3464 (ch : Cardinal.continuum.{0} = ℵ₁) :
    Opit2Ch01To17.LiuTanakaSymmetricSquareCharacterBound := by
  rintro X _ _ _ ⟨d, hn, he, hs, ho⟩
  have : Symmetrizable (X × X) := symmetrizable_distance.mpr ⟨d, ⟨hn, hs, he⟩, ho⟩
  have hl : LeftInverse Prod.fst (fun x : X ↦ (x, x)) := fun _ ↦ rfl
  have : Symmetrizable X := Symmetrizable.of_isClosedEmbedding
    (hl.isClosedEmbedding continuous_fst (continuous_id.prodMk continuous_id))
  by_cases h : FirstCountableTopology X
  · exact (Solutions.TbeOp4634.topCharacter_le_aleph0_iff.mpr h).trans
      (aleph0_le_continuum.trans (cantor 𝔠).le)
  obtain ⟨e, he⟩ := embed ch h
  have : Symmetrizable (X × ArensSpace) := Symmetrizable.of_isClosedEmbedding
    (IsClosedEmbedding.prodMap .id he)
  have : SequentialSpace (X × ArensSpace) := sequential
  refine ciSup_le' fun x ↦ ?_
  obtain ⟨U, hu, hx, hc⟩ := local_size x
  let F := {V | IsOpen V ∧ x ∈ V ∧ V ⊆ U}
  have hF : F ⊆ 𝒫 U := fun _ hv ↦ hv.2.2
  have hcard : #F ≤ 2 ^ 𝔠 := (mk_le_mk_of_subset hF).trans
    (by rw [mk_powerset]; exact power_le_power_left two_ne_zero hc)
  refine le_trans ?_ hcard
  apply csInf_le'
  exact ⟨F, fun _ h ↦ ⟨h.1, h.2.1⟩, fun V hv hy ↦
    ⟨V ∩ U, ⟨hv.inter hu, ⟨hy, hx⟩, inter_subset_right⟩, inter_subset_left⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.ArensCopies
