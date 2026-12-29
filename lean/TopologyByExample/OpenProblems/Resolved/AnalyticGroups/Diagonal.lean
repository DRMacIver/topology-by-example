/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Rows
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Diagonalization from rows without convergent subsequences

Multiply a null array by a second array whose rows have no convergent
subsequences but lie uniformly close to the identity. After trimming the rows,
remote sequentiality forces an injective convergent sequence through them.
Cancellation gives a diagonal of the original array.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Left multiplication by a convergent sequence preserves the absence
of convergent subsequences. -/
theorem no_subseq_mul {d f : ℕ → G} {x : G} (hf : Tendsto f atTop (𝓝 x))
    (hd : ∀ y (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 y)) :
    ∀ y (p : ℕ → ℕ), StrictMono p → ¬ Tendsto ((fun n ↦ f n * d n) ∘ p) atTop (𝓝 y) := by
  intro y p hp ht
  apply hd (x⁻¹ * y) p hp
  exact ((hf.comp hp.tendsto_atTop).inv.mul ht).congr fun n ↦
    inv_mul_cancel_left (f (p n)) (d (p n))

/-- Such a sequence eventually avoids any one point. -/
theorem no_subseq_avoids {X : Type} [TopologicalSpace X] {d : ℕ → X}
    (hd : ∀ y (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d ∘ p) atTop (𝓝 y)) (x : X) :
    ∀ᶠ n in atTop, d n ≠ x := by
  by_contra hn
  obtain ⟨p, hp, he⟩ := extraction_of_frequently_atTop (show ∃ᶠ n in atTop, d n = x from hn)
  exact hd x p hp (tendsto_const_nhds.congr fun n ↦ (he n).symm)

/-- Uniformly small rows without convergent subsequences yield a convergent
diagonal through any array of null sequences. -/
theorem diagonal [T2Space G] [Countable G] (hr : QagtPartQ3.IsRemotelySequentialSpace G)
    (d : ℕ → ℕ → G)
    (hd : ∀ i x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (d i ∘ p) atTop (𝓝 x))
    (hu : ∀ U ∈ 𝓝 (1 : G), ∀ᶠ i in atTop, ∀ j, d i j ∈ U) (f : ℕ → ℕ → G)
    (hf : ∀ i, Tendsto (f i) atTop (𝓝 (1 : G))) :
    ∃ r s : ℕ → ℕ, Tendsto r atTop atTop ∧
      Tendsto (fun i ↦ f (r i) (s i)) atTop (𝓝 (1 : G)) := by
  obtain ⟨U, hU⟩ := shrinking (1 : G)
  choose V hv hvv using fun n ↦ exists_nhds_one_split (hU.nhds n)
  choose r hr' hdv using fun n ↦ ((eventually_ge_atTop n).and (hu _ (hv n))).exists
  have hrt : Tendsto r atTop atTop := tendsto_atTop_mono hr' tendsto_id
  let g (n j : ℕ) := f (r n) j * d (r n) j
  have hg (n : ℕ) : ∀ x (p : ℕ → ℕ), StrictMono p → ¬ Tendsto (g n ∘ p) atTop (𝓝 x) :=
    no_subseq_mul (hf _) (hd _)
  let B (n : ℕ) := {y | y ∈ range (g n) ∧ y ∈ U n ∧ y ≠ 1}
  have hb (n : ℕ) : NoSeq (B n) :=
    (NoSeq.of_range (hg n)).mono fun _ h ↦ h.1
  have hnc : ¬ IsClosed (⋃ n, B n) := by
    intro hc
    have hcl : (1 : G) ∈ closure (⋃ n, B n) := by
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨D, hD, hdd⟩ := exists_nhds_one_split hw
      obtain ⟨n, hn⟩ := (hrt.eventually (hu _ hD)).exists
      obtain ⟨j, ⟨hj, hj'⟩, hne⟩ := (((hf (r n)).eventually
        (inter_mem hD (hv n))).and (no_subseq_avoids (hg n) 1)).exists
      exact ⟨g n j, hdd _ hj _ (hn j), mem_iUnion.mpr
        ⟨n, mem_range_self _, hvv n _ hj' _ (hdv n j), hne⟩⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.closure_eq.subset hcl)
    exact hn.2.2 rfl
  obtain ⟨t, x, hi, ht, hl⟩ := hr _ hnc
  choose k hk using fun n ↦ mem_iUnion.mp (ht n)
  have hkt := NoSeq.crosses hb hi hl hk
  have hx : x = 1 := hU.limit hkt (fun n ↦ (hk n).2.1) hl
  subst x
  choose j hj using fun n ↦ (hk n).1
  have hm := hrt.comp hkt
  have ht' : Tendsto (fun n ↦ d (r (k n)) (j n)) atTop (𝓝 1) :=
    tendsto_def.mpr fun W hw ↦ (hm.eventually (hu _ hw)).mono fun n hn ↦ hn (j n)
  refine ⟨r ∘ k, j, hm, ?_⟩
  have h := hl.mul ht'.inv
  rw [inv_one, mul_one] at h
  exact h.congr fun n ↦ by
    rw [← hj n]
    exact mul_inv_cancel_right _ _

/-- Diagonalization at the identity makes sequential closure idempotent.
Translate each row to the identity before selecting its term. -/
theorem one_step (D : ∀ f : ℕ → ℕ → G, (∀ i, Tendsto (f i) atTop (𝓝 (1 : G))) →
    ∃ r s : ℕ → ℕ, Tendsto r atTop atTop ∧
      Tendsto (fun i ↦ f (r i) (s i)) atTop (𝓝 (1 : G))) (A : Set G) :
    IsSeqClosed (seqClosure A) := by
  intro u x hu hx
  choose v hv hl using hu
  let f (i j : ℕ) := (u i)⁻¹ * v i j
  have hf (i : ℕ) : Tendsto (f i) atTop (𝓝 (1 : G)) := by
    simpa only [inv_mul_cancel, f] using (tendsto_const_nhds (x := (u i)⁻¹)).mul (hl i)
  obtain ⟨r, s, hr, ht⟩ := D f hf
  refine ⟨fun n ↦ v (r n) (s n), fun n ↦ hv _ _, ?_⟩
  have h := (hx.comp hr).mul ht
  rw [mul_one] at h
  exact h.congr fun n ↦ mul_inv_cancel_left _ _

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
