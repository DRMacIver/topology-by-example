/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaFibres.Tips
import all TopologyByExample.Theorems.AlphaRigidity.Boundary
import all TopologyByExample.Spaces.PsiPartitions

/-!
# Partial separation of infinite subsets of traces

At the point at infinity the moving-row condition is a weakening
of the partitioner condition. It allows passing to infinitely many
of the selected traces, and asks only for infinite intersections.
One must be able to prescribe infinite subsets of the traces first.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology OnePoint

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal PsiSpace

variable {I : Type} (A : Data I)

/-- Thin the traces before asking to meet infinitely many of them
infinitely, while meeting each unlisted trace only finitely. -/
def Subtraces : Prop :=
  ∀ (e : ℕ → I), Injective e → ∀ B : ℕ → Set ℕ,
    (∀ i, B i ⊆ A.trace (e i)) → (∀ i, (B i).Infinite) →
    ∃ D : Set ℕ, Avoids (A.trace '' (range e)ᶜ) D ∧ {i | (B i ∩ D).Infinite}.Infinite

/-- A strictly increasing sequence in a trace tends to its tip. -/
theorem tendsto_ground {a : I} {p : ℕ → ℕ} (hp : StrictMono p)
    (ht : ∀ n, p n ∈ A.trace a) :
    Tendsto (fun n ↦ (↑(A.pt (p n)) : A.compactum)) atTop (𝓝 (A.compactTip a)) := by
  refine tendsto_nhds.mpr fun U hu hm ↦ ?_
  obtain ⟨N, hn⟩ := (A.isOpen_iff.mp (hu.preimage continuous_coe) a hm).bddAbove
  filter_upwards [hp.tendsto_atTop.eventually (eventually_gt_atTop N)] with n he
  exact by_contra fun h ↦ he.not_ge (hn ⟨ht n, h⟩)

/-- The compact neighbourhood of an unlisted tip misses all sufficiently
late subrows and meets each initial subrow in a finite set. -/
theorem subtraces_of_movingRows (h : MovingRows (∞ : A.compactum)) : A.Subtraces := by
  classical
  have : T2Space A.Space := A.t2Space
  intro e he B hb hi
  let p (i : ℕ) := Nat.nth (· ∈ B i)
  have hp (i) : StrictMono (p i) := Nat.nth_strictMono (hi i)
  have hB (i n) : p i n ∈ B i := Nat.nth_mem_of_infinite (hi i) n
  have hs (i) := A.tendsto_ground (hp i) (fun n ↦ hb i (hB i n))
  obtain ⟨r, c, hr, hc, ht⟩ := h (fun _ ↦ coe_ne_infty _) (A.tendsto_tips he) hs
  let H (i) := range (p (r i) ∘ c i)
  have hh (i) : H i ⊆ B (r i) := range_subset_iff.mpr fun _ ↦ hB _ _
  refine ⟨⋃ i, H i, ?_, (infinite_range_of_injective hr.injective).mono ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    let b : range A.trace := ⟨A.trace a, mem_range_self _⟩
    have hk := isCompact_basic b ∅
    obtain ⟨N, hn⟩ := eventually_atTop.mp (ht _
      ((isOpen_compl_image_coe.mpr ⟨hk.isClosed, hk⟩).mem_nhds infty_notMem_image_coe))
    have hf (i) := A.finite (show e (r i) ≠ a from fun h ↦ ha ⟨_, h⟩)
    apply ((finite_Iio N).biUnion fun i _ ↦ hf i).subset
    rintro n ⟨hm, ht⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hm
    refine mem_iUnion₂.mpr ⟨i, show i < N from lt_of_not_ge fun he ↦ ?_, hb _ (hh i hi), ht⟩
    obtain ⟨j, rfl⟩ := hi
    exact hn i he j (mem_image_of_mem _ (inl_mem_basic_iff.mpr ⟨ht, by simp⟩))
  rintro _ ⟨i, rfl⟩
  exact (infinite_range_of_injective ((hp (r i)).injective.comp (hc i).injective)).mono
    (subset_inter (hh i) (subset_iUnion H i))

end TopologyByExample.PsiPartitions.Data
