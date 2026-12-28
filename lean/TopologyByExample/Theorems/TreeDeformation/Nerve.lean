/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TreeDeformation.Spanning
public import TopologyByExample.Theorems.TreeDeformation.Split
public import TopologyByExample.Theorems.Consolidated.TreeLike
import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases

/-!
# Potentials on overlaps in tree-like spaces

A four-set open cover encodes a clopen partition of a closed overlap.
On a tree refinement the two potentials are constant on the links of the
respective pieces. Matching those constants across each edge imposes just one
difference condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.TreeDeformation

variable {X : Type*} [TopologicalSpace X] {m : ℕ} {U : Fin m → Set X}

private def edges (U : Fin m → Set X) :=
  {e : Fin m × Fin m | e.1 < e.2 ∧ (U e.1 ∩ U e.2).Nonempty}

private lemma crosses [PreconnectedSpace X] (ho : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty) (hcov : ∀ x, ∃ i, x ∈ U i) : CrossesCuts (edges U) := by
  rintro s ⟨i, hi⟩ hs
  obtain ⟨j, hj⟩ := Set.nonempty_compl.mpr hs
  obtain ⟨x, hx⟩ := hne i
  obtain ⟨y, hy⟩ := hne j
  have h : (univ : Set X) ⊆ (⋃ a ∈ s, U a) ∪ (⋃ b ∈ sᶜ, U b) := by
    intro z _
    obtain ⟨k, hk⟩ := hcov z
    by_cases hks : k ∈ s
    · exact Or.inl (mem_iUnion₂.mpr ⟨k, hks, hk⟩)
    exact Or.inr (mem_iUnion₂.mpr ⟨k, hks, hk⟩)
  obtain ⟨z, -, h₁, h₂⟩ := isPreconnected_univ _ _
    (isOpen_biUnion fun i _ => ho i) (isOpen_biUnion fun j _ => ho j) h
    ⟨x, mem_univ _, mem_iUnion₂.mpr ⟨i, hi, hx⟩⟩
    ⟨y, mem_univ _, mem_iUnion₂.mpr ⟨j, hj, hy⟩⟩
  obtain ⟨a, ha, hza⟩ := mem_iUnion₂.mp h₁
  obtain ⟨b, hb, hzb⟩ := mem_iUnion₂.mp h₂
  rcases lt_or_gt_of_ne (ne_of_mem_of_not_mem ha hb) with hab | hba
  · exact ⟨(a, b), ⟨hab, z, hza, hzb⟩, Or.inl ⟨ha, hb⟩⟩
  · exact ⟨(b, a), ⟨hba, z, hzb, hza⟩, Or.inr ⟨ha, hb⟩⟩

private lemma glue_integer {r : X → Fin m} {C : Set X} {a : Fin m → ℤ}
    (ho : ∀ i, IsOpen (U i)) (hr : ∀ x, x ∈ U (r x))
    (he : ∀ i j, i < j → (U i ∩ U j ∩ C).Nonempty → a i = a j) :
    ContinuousOn (fun x => a (r x)) C := by
  intro x hx
  refine (continuousWithinAt_const (b := a (r x))).congr_of_eventuallyEq ?_ rfl
  filter_upwards [mem_nhdsWithin_of_mem_nhds ((ho (r x)).mem_nhds (hr x)), self_mem_nhdsWithin]
    with y hy hyC
  rcases lt_trichotomy (r y) (r x) with hl | heq | hg
  · exact he _ _ hl ⟨y, ⟨hr y, hy⟩, hyC⟩
  · exact congrArg a heq
  · exact (he _ _ hg ⟨y, ⟨hy, hr y⟩, hyC⟩).symm

/-- The tree refinement property implies the splitting of closed overlaps. -/
theorem split_of_tree [NormalSpace X] [PreconnectedSpace X]
    (ht : TreeLike.HasTreeRefinements X) : Split X := by
  classical
  intro R B G D hR hB hG hD hpart hdis
  obtain ⟨V, W, hv, hw, hgv, hdw, hd⟩ := normal_separation hG hD hdis
  let U₀ : Fin 4 → Set X := ![Rᶜ, Bᶜ, V, W]
  have ho : ∀ i, IsOpen (U₀ i) := by
    intro i
    fin_cases i
    · exact hR.isOpen_compl
    · exact hB.isOpen_compl
    · exact hv
    · exact hw
  have hcover : ⋃ i, U₀ i = univ := by
    refine eq_univ_of_forall fun x => ?_
    by_cases hr : x ∈ R
    · by_cases hb : x ∈ B
      · rcases hpart ▸ (show x ∈ R ∩ B from ⟨hr, hb⟩) with hg | hd
        · exact mem_iUnion.mpr ⟨2, hgv hg⟩
        · exact mem_iUnion.mpr ⟨3, hdw hd⟩
      · exact mem_iUnion.mpr ⟨1, hb⟩
    · exact mem_iUnion.mpr ⟨0, hr⟩
  obtain ⟨m, U, hm, hu, hc, -, -, hcard⟩ := ht _ U₀ ho hcover
  have hcov : ∀ x, ∃ i, x ∈ U i := fun x => mem_iUnion.mp (hc.symm ▸ mem_univ x)
  choose r hr using hcov
  let c : Fin m → ℤ := fun i => if U i ⊆ V then 1 else 0
  have colour (i : Fin m) (hr : (U i ∩ R).Nonempty) (hb : (U i ∩ B).Nonempty) :
      U i ⊆ V ∨ U i ⊆ W := by
    obtain ⟨j, hj⟩ := (hu i).2.2
    fin_cases j
    · exact (hr.elim fun _ h => hj h.1 h.2).elim
    · exact (hb.elim fun _ h => hj h.1 h.2).elim
    · exact Or.inl hj
    · exact Or.inr hj
  let d := fun e : Fin m × Fin m =>
    if (U e.1 ∩ U e.2 ∩ B).Nonempty then c e.1 - c e.2 else (0 : ℤ)
  obtain ⟨a, ha⟩ := exists_potential hm
    (crosses (fun i => (hu i).1) (fun i => (hu i).2.1) (fun x => ⟨r x, hr x⟩)) hcard d
  have hav : ContinuousOn (fun x => a (r x)) R := by
    apply glue_integer (fun i => (hu i).1) hr
    rintro i j hij ⟨x, ⟨hxi, hxj⟩, hxR⟩
    have h := ha (i, j) ⟨hij, x, hxi, hxj⟩
    change a i - a j = if (U i ∩ U j ∩ B).Nonempty then c i - c j else 0 at h
    split at h
    · rename_i hb
      obtain ⟨y, ⟨hyi, hyj⟩, hyB⟩ := hb
      have hc : U i ⊆ V ↔ U j ⊆ V := by
        have hi := colour i ⟨x, hxi, hxR⟩ ⟨y, hyi, hyB⟩
        have hj := colour j ⟨x, hxj, hxR⟩ ⟨y, hyj, hyB⟩
        exact ⟨fun h => hj.resolve_right fun e => Set.disjoint_left.mp hd (h hxi) (e hxj),
          fun h => hi.resolve_right fun e => Set.disjoint_left.mp hd (h hxj) (e hxi)⟩
      have hce : c i = c j := by simp only [c, hc]
      omega
    exact sub_eq_zero.mp h
  let b := fun i => a i - c i
  have hbv : ContinuousOn (fun x => b (r x)) B := by
    apply glue_integer (fun i => (hu i).1) hr
    intro i j hij hx
    have h := ha (i, j) ⟨hij, hx.mono inter_subset_left⟩
    change a i - a j = if (U i ∩ U j ∩ B).Nonempty then c i - c j else 0 at h
    rw [ite_eq_left hx] at h
    unfold b
    omega
  refine ⟨_, _, hav, hbv, ?_, ?_⟩
  · intro x hx
    have ht : x ∈ R ∩ B := hpart.symm ▸ (show x ∈ G ∪ D from Or.inl hx)
    have hv' := (colour (r x) ⟨x, hr x, ht.1⟩ ⟨x, hr x, ht.2⟩).resolve_right
      (fun e => Set.disjoint_left.mp hd (hgv hx) (e (hr x)))
    simp [b, c, hv']
  · intro x hx
    have hv' : ¬U (r x) ⊆ V := fun e => Set.disjoint_left.mp hd (e (hr x)) (hdw hx)
    simp [b, c, hv']

end TopologyByExample.TreeDeformation
