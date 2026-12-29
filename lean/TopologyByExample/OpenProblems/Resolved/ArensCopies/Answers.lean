/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Resolved.ArensCopies.Rows
import all TopologyByExample.Theorems.NetworkExtensions
import TopologyByExample.Theorems.SymmetricQuotients
import Mathlib.Tactic

/-!
# Arens' space and countable powers of symmetrizable spaces

Under CH the two levels of convergent sequences in any regular T₁
symmetrizable space failing first countability can be chosen so as to
give a closed embedding of Arens' space. Its countable power fails
sequentiality. This precludes a symmetrizable countable power in the
same situation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ArensCopies

open Develop ArensSpace

variable {X : Type} [TopologicalSpace X]

private def put (r : Rows X) : ArensSpace → X
  | .top => r.x
  | .lim i => r.y i
  | .pt i j => r.z i j

private theorem continuous_put (r : Rows X) : Continuous (put r) := by
  refine continuous_def.mpr fun U hu ↦ ArensSpace.isOpen_iff.mpr ?_
  rw [Nat.cofinite_eq_atTop]
  exact ⟨fun i hi ↦ (r.row i).eventually (hu.mem_nhds hi),
    fun h ↦ r.lim.eventually (hu.mem_nhds h)⟩

private theorem injective_put (r : Rows X) : Injective (put r) := by
  intro a b h
  cases a <;> cases b <;> simp only [put] at h
  · exact (r.inj _ _ _ _ h).elim fun h₁ h₂ ↦ by rw [h₁, h₂]
  · exact (r.yz _ _ _ h.symm).elim
  · exact (r.xz _ _ h.symm).elim
  · exact (r.yz _ _ _ h).elim
  · exact congrArg lim (r.dist h)
  · exact (r.xy _ h.symm).elim
  · exact (r.xz _ _ h).elim
  · exact (r.xy _ h).elim
  · rfl

private def coords : ArensSpace → ℕ × ℕ
  | .pt i j => (i, j)
  | _ => (0, 0)

private theorem outside {a : ArensSpace} {n : ℕ} (h : a ∉ stage n) :
    a = pt (coords a).1 (coords a).2 ∧ n ≤ (coords a).1 := by
  cases a with
  | lim i => exact (h (Or.inl (Or.inr (mem_range_self i)))).elim
  | top => exact (h (Or.inl (mem_insert _ _))).elim
  | pt i j =>
    refine ⟨rfl, le_of_not_gt fun hi ↦ ?_⟩
    exact h (Or.inr (mem_iUnion₂.mpr ⟨i, Finset.mem_range.mpr hi,
      Or.inr (mem_range_self j)⟩))

private theorem closed_put [SequentialSpace X] [T2Space X] (r : Rows X) :
    IsClosedMap (put r) := by
  intro S hs
  refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
  choose a ha he using hu
  by_contra hx
  have away (m : ℕ) : ∀ᶠ n in atTop, a n ∉ stage m := by
    have hc := ((compact_stage m).inter_right hs).image (continuous_put r)
    have hn : x ∉ put r '' (stage m ∩ S) := fun h ↦ hx (image_mono inter_subset_right h)
    filter_upwards [ht.eventually (hc.isClosed.isOpen_compl.mem_nhds hn)] with n h h'
    exact h ⟨a n, ⟨h', ha n⟩, he n⟩
  refine r.escape (fun n ↦ (coords (a n)).1) (fun n ↦ (coords (a n)).2)
    (tendsto_atTop.mpr fun m ↦ (away m).mono fun _ h ↦ (outside h).2) x (ht.congr' ?_)
  filter_upwards [away 0] with n hn
  exact (he n).symm.trans (congrArg (put r) (outside hn).1)

private theorem embed [T1Space X] [RegularSpace X] [Symmetrizable X]
    (ch : Cardinal.continuum.{0} = ℵ₁) (h : ¬ FirstCountableTopology X) :
    ∃ e : ArensSpace → X, IsClosedEmbedding e := by
  have : SequentialSpace X := sequential
  obtain ⟨r⟩ := rows ch h
  exact ⟨put r, .of_continuous_injective_isClosedMap
    (continuous_put r) (injective_put r) (closed_put r)⟩

/-- TBE-OP-1823 holds under the continuum hypothesis. -/
public theorem op1823 (ch : Cardinal.continuum.{0} = ℵ₁) :
    Opit2Ch01To17.LiuTanakaSymmetricNoArensSpaceFirstCountable := by
  rintro X _ _ _ ⟨d, hn, he, hs, ho⟩ h
  have : Symmetrizable X := symmetrizable_distance.mpr ⟨d, ⟨hn, hs, he⟩, ho⟩
  exact by_contra fun hf ↦ h (embed ch hf)

private def spike (i j n : ℕ) : ArensSpace :=
  if n = 0 then pt i j else if n = i + 1 then pt j 0 else top

private theorem bounded {f : ℕ → ℕ → ArensSpace} {x : ℕ → ArensSpace}
    (h : Tendsto f atTop (𝓝 x)) (n : ℕ) : ∃ k, ∀ a, f a n ∈ stage k := by
  obtain ⟨k, hk⟩ := subset_stage
    (h.isCompact_insert_range.image (continuous_apply n))
  exact ⟨k, fun a ↦ hk (mem_image_of_mem _ (Or.inr (mem_range_self a)))⟩

private theorem in_stage {i j k} (h : pt i j ∈ stage k) : i < k := by
  rcases h with (h | ⟨l, h⟩) | h
  · cases (show pt i j = top from h)
  · cases h
  obtain ⟨m, hm, h⟩ := mem_iUnion₂.mp h
  rcases h with h | ⟨l, h⟩
  · cases (show pt i j = lim m from h)
  exact (pt.inj h).1 ▸ Finset.mem_range.mp hm

private theorem power : ¬ SequentialSpace (ℕ → ArensSpace) := by
  intro _
  have : T1Space ArensSpace := @Develop.t1 ArensSpace _ Develop.arens
  let S := {f | ∃ i j, f = spike i j}
  have hc : IsClosed S := by
    refine IsSeqClosed.isClosed fun u x hu ht ↦ ?_
    choose i j he using hu
    choose k hk using bounded ht
    have hi (a) : i a < k 0 := in_stage (by simpa [he, spike] using hk 0 a)
    have hj (a) : j a < k (i a + 1) :=
      in_stage (j := 0) (by simpa [he, spike] using hk (i a + 1) a)
    let T := ⋃ m ∈ Iio (k 0), spike m '' Iio (k (m + 1))
    have hf : T.Finite := (finite_Iio _).biUnion fun m _ ↦ (finite_Iio _).image _
    have h : x ∈ T := hf.isClosed.mem_of_tendsto ht (Eventually.of_forall fun a ↦
      mem_iUnion₂.mpr ⟨i a, hi a, j a, hj a, (he a).symm⟩)
    obtain ⟨m, _, n, _, h'⟩ := mem_iUnion₂.mp h
    exact ⟨m, n, h'.symm⟩
  let t := fun _ : ℕ ↦ top
  have ht : t ∉ S := by
    rintro ⟨i, j, h⟩
    cases (show top = pt i j from congrFun h 0)
  obtain ⟨B, V, hv, hs⟩ := isOpen_pi_iff.mp hc.isOpen_compl _ ht
  obtain ⟨a, ha⟩ := B.finite_toSet.bddAbove
  let U := ⋂ n ∈ B, V n
  have ho : IsOpen U := B.finite_toSet.isOpen_biInter fun n hn ↦ (hv n hn).1
  have hu : top ∈ U := mem_iInter₂.mpr fun n hn ↦ (hv n hn).2
  obtain ⟨i, hi, hi'⟩ := ((eventually_ge_atTop a).and
    ((tendsto_lim_top injective_id).eventually (ho.mem_nhds hu))).exists
  obtain ⟨j, hj⟩ := ((tendsto_pt_lim i injective_id).eventually (ho.mem_nhds hi')).exists
  refine hs (show spike i j ∈ (B : Set ℕ).pi V from fun n hn ↦ ?_) ⟨i, j, rfl⟩
  have hne : n ≠ i + 1 := ((ha hn).trans_lt (Nat.lt_succ_of_le hi)).ne
  by_cases h : n = 0
  · simpa [spike, h] using mem_iInter₂.mp hj n hn
  simpa [spike, h, hne] using (hv n hn).2

/-- TBE-OP-4638 holds under the continuum hypothesis. -/
public theorem op4638 (ch : Cardinal.continuum.{0} = ℵ₁) :
    GeneralAndOrdered.LiuTanakaSymmetricCountablePowerFirstCountable := by
  rintro X _ _ _ ⟨d, hn, he, hs, ho⟩
  have : Symmetrizable (ℕ → X) := symmetrizable_distance.mpr ⟨d, ⟨hn, hs, he⟩, ho⟩
  have hl : LeftInverse (fun f : ℕ → X ↦ f 0) (fun x _ ↦ x) := fun _ ↦ rfl
  have : Symmetrizable X := Symmetrizable.of_isClosedEmbedding
    (hl.isClosedEmbedding (continuous_apply _) (continuous_pi fun _ ↦ continuous_id))
  by_contra h
  obtain ⟨e, he⟩ := embed ch h
  have : Symmetrizable (ℕ → ArensSpace) := Symmetrizable.of_isClosedEmbedding
    (IsClosedEmbedding.piMap (f := fun _ : ℕ ↦ e) fun _ ↦ he)
  exact power sequential

end TopologyByExample.OpenProblems.Resolved.ArensCopies
