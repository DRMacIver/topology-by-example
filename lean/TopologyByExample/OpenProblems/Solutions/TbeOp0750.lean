/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.SequentialFan

/-!
# A countable product with Fréchet–Urysohn finite subproducts (TBE-OP-0750)

For Problem 18 of P. Nyikos, *Proximal and semi-proximal spaces*, take the sequential fan
at index zero and discrete two-point spaces at every other index. Lucas Wiman reported
this example in
[issue #46](https://github.com/DRMacIver/topology-by-example/issues/46#issuecomment-7533345659)
and noted an earlier
[Lean proof](https://github.com/DRMacIver/topology-by-example/issues/46#issuecomment-7533800291).
The formalization here was written independently.

Mark each point on spine `m` by setting the `(m + 1)`-st coordinate to true and all other
binary coordinates to false. The vertex with all bits false lies in the closure of these
marked points. A convergent sequence in the fan meets only finitely many spines, so the
marks prevent a sequence of these points from converging to that vertex in the product.

The fan is noncompact since it meets infinitely many spines. This leaves the compact
family question TBE-OP-4953 and the compact power question TBE-OP-4954 untouched.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0750

open SequentialFan

/-- The slices over a discrete second factor are open copies of the first factor. -/
private theorem frechet_prod_discrete (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [FrechetUrysohnSpace X] [DiscreteTopology Y] : FrechetUrysohnSpace (X × Y) := by
  refine ⟨fun s ⟨x, y⟩ h ↦ ?_⟩
  have hx : x ∈ closure {z : X | (z, y) ∈ s} := by
    refine mem_closure_iff.2 fun U hU hxu ↦ ?_
    obtain ⟨⟨z, w⟩, ⟨hz, hw⟩, hzw⟩ :=
      mem_closure_iff.1 h _ (hU.prod (isOpen_discrete {y})) ⟨hxu, rfl⟩
    have : w = y := hw
    subst w
    exact ⟨z, hz, hzw⟩
  obtain ⟨u, hu, hlim⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx
  exact ⟨fun n ↦ (u n, y), hu, hlim.prodMk_nhds tendsto_const_nhds⟩

/-- Only the factor at zero is a fan. -/
private def Factor : ℕ → Type
  | 0 => SequentialFan
  | _ + 1 => Bool

/-- The fan topology at zero and the discrete topology elsewhere. -/
private instance factorTopology : (i : ℕ) → TopologicalSpace (Factor i)
  | 0 => inferInstanceAs (TopologicalSpace SequentialFan)
  | _ + 1 => inferInstanceAs (TopologicalSpace Bool)

/-- Each positive index contributes a discrete factor. -/
private theorem discrete_factor {i : ℕ} (hi : i ≠ 0) : DiscreteTopology (Factor i) := by
  cases i with
  | zero => exact False.elim (hi rfl)
  | succ i => exact inferInstanceAs (DiscreteTopology Bool)

/-- A finite subproduct is discrete or splits as a fan times a discrete space. -/
private theorem frechet_finite (F : Finset ℕ) :
    FrechetUrysohnSpace (∀ i : F, Factor i.val) := by
  by_cases h : 0 ∈ F
  · let j : F := ⟨0, h⟩
    let : ∀ i : {i : F // i ≠ j}, DiscreteTopology (Factor i.val.val) :=
      fun i ↦ discrete_factor (fun he ↦ i.property (Subtype.ext he))
    let : FrechetUrysohnSpace (Factor j.val) := inferInstanceAs (FrechetUrysohnSpace SequentialFan)
    let := frechet_prod_discrete (Factor j.val) (∀ i : {i : F // i ≠ j}, Factor i.val.val)
    exact (Homeomorph.piSplitAt j fun i ↦ Factor i.val).isInducing.frechetUrysohnSpace
  · let : ∀ i : F, DiscreteTopology (Factor i.val) :=
      fun i ↦ discrete_factor (fun he ↦ h (he ▸ i.property))
    infer_instance

/-- A point of the full product, given its fan coordinate and all its binary coordinates. -/
private def point (x : SequentialFan) (bits : ℕ → Bool) : ∀ i, Factor i
  | 0 => x
  | i + 1 => bits i

/-- Mark a point by a single true bit. -/
private def mark (m : ℕ) (x : SequentialFan) := point x (fun i ↦ decide (i = m))

/-- Each marked point on a spine carries that spine's index. -/
private def marked : Set (∀ i, Factor i) := {x | ∃ m n, x = mark m (pt m n)}

/-- First let the points on each spine tend to the vertex, then let the mark escape. -/
private theorem vertex_mem_closure :
    point vertex (fun _ ↦ false) ∈ closure marked := by
  have h (m : ℕ) : mark m vertex ∈ closure marked := by
    refine mem_closure_of_tendsto (f := fun n ↦ mark m (pt m n)) (b := atTop)
      (tendsto_pi_nhds.2 ?_) (Eventually.of_forall fun n ↦ ⟨m, n, rfl⟩)
    rintro (_ | i)
    · exact tendsto_pt_vertex m Function.injective_id
    · exact tendsto_const_nhds
  refine isClosed_closure.mem_of_tendsto (f := fun m ↦ mark m vertex) (b := atTop)
    (tendsto_pi_nhds.2 ?_) (Eventually.of_forall h)
  rintro (_ | i)
  · exact tendsto_const_nhds
  · refine tendsto_nhds_of_eventually_eq ((eventually_gt_atTop i).mono fun m hm ↦ ?_)
    exact decide_eq_false hm.ne

/-- Compactness of a convergent sequence bounds its spine indices, while convergence of
the bits to false eventually excludes each of those finitely many indices. -/
private theorem not_frechet : ¬ FrechetUrysohnSpace (∀ i, Factor i) := by
  intro h
  obtain ⟨u, hu, hlim⟩ := h.closure_subset_seqClosure marked vertex_mem_closure
  have hfan : Tendsto (fun k ↦ u k 0) atTop (𝓝 vertex) := tendsto_pi_nhds.1 hlim 0
  obtain ⟨N, hN⟩ := exists_spine_bound_of_isCompact hfan.isCompact_insert_range
  have hbits : ∀ᶠ k in atTop, ∀ i ∈ Iio N, u k (i + 1) = false := by
    refine (eventually_all_finite (finite_Iio N)).2 fun i _ ↦ ?_
    exact (tendsto_pi_nhds.1 hlim (i + 1)) ((isOpen_discrete ({false} : Set Bool)).mem_nhds rfl)
  obtain ⟨k, hk⟩ := hbits.exists
  obtain ⟨m, n, hmn⟩ := hu k
  have hb : u k 0 ∈ initialSpines N := hN (mem_insert_of_mem _ (mem_range_self k))
  rw [hmn] at hb hk
  have hm : m < N := pt_mem_initialSpines.mp hb
  have : decide (m = m) = false := hk m hm
  simp at this

/-- Nyikos's Problem 18 admits an unconditional example with one sequential fan. -/
theorem nyikosZfcCountableProductFrechetNotFrechet :
    QagtPartQ2.NyikosZfcCountableProductFrechetNotFrechet := by
  refine ⟨Factor, factorTopology, ?_, frechet_finite, not_frechet⟩
  rintro (_ | i)
  · exact inferInstanceAs (T35Space SequentialFan)
  · exact inferInstanceAs (T35Space Bool)

end TopologyByExample.OpenProblems.Solutions.TbeOp0750
