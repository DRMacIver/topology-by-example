/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolSeparableDiagonal
import Mathlib.Topology.Piecewise

/-!
# Local diagonal choices from a sequential Boolean function space

Combine the first finitely many rows of an array of clopen sets by taking
unions. A convergent diagonal of the characteristic functions gives a
clopen zero set on which the diagonal choices work simultaneously for
the original rows. Trimming the rows first allows any prescribed finite
set to lie in this zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.PointwiseFunctionSpace

variable {X : Type*} [TopologicalSpace X]

private theorem simultaneous_subsequence {a j : ℕ → ℕ} (ha : Tendsto a atTop atTop)
    (hj : ∀ k, a k ≤ j k) :
    ∃ s : ℕ → ℕ, StrictMono s ∧ StrictMono (j ∘ s) ∧ ∀ k, k ≤ a (s k) := by
  obtain ⟨p, hp, hap⟩ := strictMono_subseq_of_tendsto_atTop ha
  have ht : Tendsto (j ∘ p) atTop atTop :=
    (tendsto_atTop_mono hj ha).comp hp.tendsto_atTop
  obtain ⟨q, hq, hjq⟩ := strictMono_subseq_of_tendsto_atTop ht
  exact ⟨p ∘ q, hp.comp hq, hjq, (hap.comp hq).id_le⟩

/-- Given an array of clopens that vanish eventually in each row
at each point, every subsequence of columns has a further subsequence
working diagonally on a clopen neighbourhood of any prescribed finite set. -/
theorem local_clopen_diagonal [SequentialSpace (PointwiseFunctionSpace X Bool)]
    {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬ IsOpen (⋂ n, U n))
    (W : ℕ → ℕ → Set X) (hw : ∀ i m, IsClopen (W i m))
    (he : ∀ i x, ∀ᶠ m in atTop, x ∉ W i m)
    (M : ℕ → ℕ) (hM : StrictMono M) (F : Finset X) :
    ∃ (H : Set X) (φ : ℕ → ℕ), IsClopen H ∧ (F : Set X) ⊆ H ∧ StrictMono φ ∧
      ∀ y ∈ H, ∀ᶠ k in atTop, ∀ i ≤ k, y ∉ W i (M (φ k)) := by
  classical
  let V (n j : ℕ) := ⋃ i ∈ Finset.range (n + 1), W i (M j)
  have ho (n j : ℕ) : IsClopen (V n j) :=
    isClopen_biUnion_finset fun i _ ↦ hw i (M j)
  have hV (n : ℕ) (x : X) : ∀ᶠ j in atTop, x ∉ V n j := by
    have h : ∀ᶠ j in atTop, ∀ i ∈ Finset.range (n + 1), x ∉ W i (M j) :=
      (eventually_all_finset _).mpr fun i _ ↦ hM.tendsto_atTop.eventually (he i x)
    refine h.mono fun j hj hx ↦ ?_
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hx
    exact hj i hi hi'
  have hF (n : ℕ) : ∀ᶠ j in atTop, ∀ x ∈ F, x ∉ V n j :=
    (eventually_all_finset F).mpr fun x _ ↦ hV n x
  choose r hr using fun n ↦ eventually_atTop.mp (hF n)
  let t (n m : ℕ) := m + r n + n
  have ht (n : ℕ) : Tendsto (t n) atTop atTop :=
    tendsto_atTop_mono (fun _ ↦ (Nat.le_add_right _ _).trans (Nat.le_add_right _ _)) tendsto_id
  let v (n m : ℕ) (x : X) := if x ∈ V n (t n m) then true else false
  have hv (n m : ℕ) : Continuous (v n m) :=
    continuous_if (fun x hx ↦ by simp [(ho n (t n m)).frontier_eq] at hx)
      continuousOn_const continuousOn_const
  let u (n m : ℕ) : PointwiseFunctionSpace X Bool := ⟨⟨v n m, hv n m⟩⟩
  let z : PointwiseFunctionSpace X Bool := ⟨ContinuousMap.const X false⟩
  have hrow (n : ℕ) : Tendsto (u n) atTop (𝓝 z) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    exact tendsto_const_nhds.congr' (((ht n).eventually (hV n x)).mono
      fun m h ↦ (show v n m x = false from ite_eq_right h).symm)
  obtain ⟨a, b, g, ha, hg⟩ := exists_convergent_diagonal hu hm hn hrow tendsto_const_nhds
  let j (k : ℕ) := t (a k) (b k)
  obtain ⟨s, hs, hjs, has⟩ :=
    simultaneous_subsequence (j := j) ha (fun k ↦ Nat.le_add_left _ _)
  have hlim (x : X) : Tendsto (fun k ↦ v (a k) (b k) x) atTop (𝓝 (g.toFun x)) :=
    ((continuous_eval x).tendsto g).comp hg
  let H := g.toFun ⁻¹' {false}
  have hH : IsClopen H := (isClopen_discrete _).preimage g.toContinuousMap.continuous
  refine ⟨H, j ∘ s, hH, fun x hx ↦ ?_, hjs, fun y hy ↦ ?_⟩
  · have heq (k : ℕ) : v (a k) (b k) x = false :=
      ite_eq_right (hr (a k) (j k) ((Nat.le_add_left _ _).trans (Nat.le_add_right _ _)) x hx)
    exact tendsto_nhds_unique (hlim x) (tendsto_const_nhds.congr fun k ↦ (heq k).symm)
  · have heq : ∀ᶠ k in atTop, v (a k) (b k) y = false :=
      (hlim y).eventually ((isOpen_discrete {false}).mem_nhds hy)
    refine (hs.tendsto_atTop.eventually heq).mono fun k hk i hi hiy ↦ ?_
    have hym : y ∈ V (a (s k)) (j (s k)) := mem_iUnion₂.mpr
      ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le (hi.trans (has k))), hiy⟩
    exact Bool.false_ne_true (hk.symm.trans (show v (a (s k)) (b (s k)) y = true from
      ite_eq_left hym))

variable {Y : Type*} [TopologicalSpace Y]

/-- A pointwise diagonal selection for clopen sets makes sequential
closure idempotent for maps into a discrete space. -/
theorem frechet_of_clopen_choices [DiscreteTopology Y]
    [SequentialSpace (PointwiseFunctionSpace X Y)]
    (h : ∀ W : ℕ → ℕ → Set X, (∀ i m, IsClopen (W i m)) →
      (∀ i x, ∀ᶠ m in atTop, x ∉ W i m) →
      ∃ d : ℕ → ℕ, ∀ x : X, ∀ᶠ k in atTop, x ∉ W k (d k)) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  constructor
  intro A
  refine closure_minimal subset_seqClosure (isSeqClosed_iff_isClosed.mp ?_)
  intro g f hg hf
  choose u hu ht using hg
  let W (i m : ℕ) := {x : X | (u i m).toFun x ≠ (g i).toFun x}
  have hw (i m : ℕ) : IsClopen (W i m) :=
    (isClopen_discrete {p : Y × Y | p.1 ≠ p.2}).preimage
      ((u i m).toContinuousMap.continuous.prodMk (g i).toContinuousMap.continuous)
  have he (i : ℕ) (x : X) : ∀ᶠ m in atTop, x ∉ W i m := by
    have heq : ∀ᶠ m in atTop, (u i m).toFun x = (g i).toFun x :=
      (((continuous_eval x).tendsto (g i)).comp (ht i)).eventually
        ((isOpen_discrete {(g i).toFun x}).mem_nhds rfl)
    exact heq.mono fun m hm hne ↦ hne hm
  obtain ⟨d, hd⟩ := h W hw he
  refine ⟨fun k ↦ u k (d k), fun k ↦ hu k (d k),
    isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩
  exact (((continuous_eval x).tendsto f).comp hf).congr' ((hd x).mono fun _ h ↦
    (not_ne_iff.mp h).symm)

end TopologyByExample.PointwiseFunctionSpace
