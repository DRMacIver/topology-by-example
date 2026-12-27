/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsShatter
public import Mathlib.Topology.Compactness.Lindelof

/-!
# A cube obstruction for compacta in pointwise function spaces

Take a complete accumulation point of the indexed family. At each depth
choose a binary prefix whose test is large there. A cluster point of these
tests must be large at the accumulation point, yet can be large at at most
one index.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BetaCp

open Filter

variable {K Y : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [TopologicalSpace Y] [LindelofSpace Y]

private theorem accumulation {T : Set Index} (ht : ¬ T.Countable) (y : Index → Y) :
    ∃ z : Y, ∀ U : Set Y, IsOpen U → z ∈ U → ¬ (T ∩ y ⁻¹' U).Countable := by
  by_contra! hn
  choose U ho hu hc using hn
  obtain ⟨A, ha, hA⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hu x⟩)
  apply ht
  refine (ha.biUnion (fun x _ ↦ hc x)).mono fun i hi ↦ ?_
  obtain ⟨x, hx, hix⟩ := mem_iUnion₂.mp (hA (mem_univ (y i)))
  exact mem_iUnion₂.mpr ⟨x, hx, hi, hix⟩

private def cylinderAt (n : ℕ) (b : Fin n → Bool) : Set Index :=
  {i | ∀ j : Fin n, address i j.val = b j}

/-- A compact family of continuous functions on a Lindelöf space cannot
admit a continuous surjection onto the cube of weight ℵ₁. -/
theorem no_cube {p : K → Cube} (cp : Continuous p) (sp : Surjective p)
    (f : Y → K → ℝ) (cf : ∀ y, Continuous (f y)) (cf' : ∀ k, Continuous fun y ↦ f y k)
    (sep : ∀ a b, a ≠ b → ∃ y, f y a ≠ f y b) : False := by
  obtain ⟨g, T, y, u, t, cg, cg', ht, hp, e⟩ := tests cp sp f cf cf' sep
  obtain ⟨z, hz⟩ := accumulation ht y
  have big (n : ℕ) : ∃ b : Fin n → Bool, 4 * t ≤ g (u (cylinderAt n b)) z := by
    let C (b : Fin n → Bool) := {x | 4 * t ≤ g (u (cylinderAt n b)) x}
    suffices z ∈ ⋃ b, C b from mem_iUnion.mp this
    by_contra hn
    have hc : IsClosed (⋃ b, C b) := isClosed_iUnion_of_finite fun b ↦
      isClosed_le continuous_const (cg _)
    apply hz _ hc.isOpen_compl hn
    refine countable_empty.mono fun i hi ↦ ?_
    let b := fun j : Fin n ↦ address i j.val
    exact (hi.2 (mem_iUnion.mpr ⟨b, ((e i hi.1 _).1 (fun _ ↦ rfl)).le⟩)).elim
  choose b hb using big
  let w := fun n ↦ u (cylinderAt n (b n))
  obtain ⟨k, -, hk⟩ := isCompact_univ.exists_mapClusterPt (u := w) (f := atTop)
    (le_principal_iff.mpr univ_mem)
  have large : 4 * t ≤ g k z := by
    by_contra! hn
    have hh : ∀ᶠ a in 𝓝 k, g a z < 4 * t :=
      (isOpen_lt (cg' z) continuous_const).mem_nhds hn
    obtain ⟨n, hn'⟩ := (hk.frequently hh).exists
    exact hn'.not_ge (hb n)
  let V := {x | 2 * t < g k x}
  have hv : z ∈ V := by change 2 * t < g k z; linarith
  apply hz V (isOpen_lt continuous_const (cg k)) hv
  apply Set.Subsingleton.countable
  intro i hi j hj
  apply address.injective
  funext l
  have close (a : Index) (ha : a ∈ T ∩ y ⁻¹' V) :
      ∀ᶠ v in 𝓝 k, 2 * t < g v (y a) :=
    (isOpen_lt continuous_const (cg' (y a))).mem_nhds ha.2
  obtain ⟨n, ⟨hni, hnj⟩, hn⟩ :=
    ((hk.frequently ((close i hi).and (close j hj))).and_eventually (eventually_gt_atTop l)).exists
  have eq (a : Index) (ha : a ∈ T) (hb' : 2 * t < g (w n) (y a)) :
      address a l = b n ⟨l, hn⟩ := by
    have h : a ∈ cylinderAt n (b n) := by
      by_contra hout
      exact hb'.not_ge ((e a ha _).2 hout).le
    exact h ⟨l, hn⟩
  exact (eq i hi.1 hni).trans (eq j hj.1 hnj).symm

end TopologyByExample.OpenProblems.Resolved.BetaCp
