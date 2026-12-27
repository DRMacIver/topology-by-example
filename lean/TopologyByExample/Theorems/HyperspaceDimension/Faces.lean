/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HyperspaceDimension.Greedy
public import TopologyByExample.Theorems.HyperspaceDimension.Weights
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.ShrinkingLemma
import Mathlib.Tactic.TypeStar

/-!
# A closed refinement indexed by faces

Record the indices whose weights lie strictly above a threshold.
Any two sets of indices thus recorded at a common point are comparable.
The order bound on the initial cover bounds the size of the faces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HyperspaceDimension

open TopologicalSpace
open scoped Function
open Filter

variable {T : Type*} [TopologicalSpace T] {m n : ℕ}

namespace Face

/-- Locus where the positive weights on the face are larger than
all the weights outside it. -/
def region (f : Fin m → C(T, ℝ)) (s : Face m n) : Set T :=
  {x | ∀ i ∈ s.val, 0 < f i x ∧ ∀ j ∈ s.valᶜ, f j x < f i x}

theorem open_region (f : Fin m → C(T, ℝ)) (s : Face m n) : IsOpen (region f s) := by
  simp only [region, ofPred_forall, ofPred_and]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_lt continuous_const (f i).continuous).inter
      (isOpen_biInter_finset fun j _ ↦ isOpen_lt (f j).continuous (f i).continuous)

theorem comparable {f : Fin m → C(T, ℝ)} {s t : Face m n}
    (h : (region f s ∩ region f t).Nonempty) : s ≤ t ∨ t ≤ s := by
  obtain ⟨x, hs, ht⟩ := h
  by_contra! hn
  obtain ⟨i, hi, hi'⟩ := Finset.not_subset.mp (show ¬s.val ⊆ t.val from hn.1)
  obtain ⟨j, hj, hj'⟩ := Finset.not_subset.mp (show ¬t.val ⊆ s.val from hn.2)
  exact ((hs i hi).2 j (Finset.mem_compl.mpr hj')).not_ge
    ((ht j hj).2 i (Finset.mem_compl.mpr hi')).le

end Face

/-- A finite open cover on a normal space of dimension at most `n`
has a closed refinement indexed by the nonempty faces of size ≤ `n+1`,
with intersecting members indexed by comparable faces. -/
theorem face_refinement [NormalSpace T] (hd : CoveringDimLe T n)
    (U : Fin m → Set T) (ho : ∀ i, IsOpen (U i)) (hc : ⋃ i, U i = univ) :
    ∃ V : Face m n → Set T, (⋃ s, V s = univ) ∧ (∀ s, IsClosed (V s)) ∧
      (∀ s, ∃ i, V s ⊆ U i) ∧ ∀ s t, (V s ∩ V t).Nonempty → s ≤ t ∨ t ≤ s := by
  classical
  obtain ⟨W, hw, hs, he, hn⟩ := hd m U ho hc
  obtain ⟨f, -, hz, hf⟩ := weights W hw he
  have hsub (x) (i) (hi : 0 < f i x) : x ∈ W i := by
    by_contra h
    exact hi.ne' (hz i x h)
  have hcov : ⋃ s : Face m n, Face.region f s = univ := by
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_
    let S := Finset.univ.filter (fun i ↦ 0 < f i x)
    have hS (i) : i ∈ S ↔ 0 < f i x := by simp [S]
    have hne : S.Nonempty := (hf x).imp fun i hi ↦ (hS i).mpr hi
    have hb : S.card ≤ n + 1 := by
      rw [← ncard_coe_finset]
      exact (ncard_le_ncard (fun i hi ↦ hsub x i ((hS i).mp hi))).trans (hn x)
    refine ⟨⟨S, hne, hb⟩, fun i hi ↦ ⟨(hS i).mp hi, fun j hj ↦ ?_⟩⟩
    have hle := le_of_not_gt (mt (hS j).mpr (Finset.mem_compl.mp hj))
    exact hle.trans_lt ((hS i).mp hi)
  obtain ⟨V, hV, hcl, ht⟩ :=
    exists_iUnion_eq_closed_subset (Face.open_region f) (fun _ ↦ toFinite _) hcov
  refine ⟨V, hV, hcl, ?_, fun s t h ↦
    Face.comparable (h.mono (inter_subset_inter (ht s) (ht t)))⟩
  intro s
  obtain ⟨i, hi⟩ := s.property.1
  exact ⟨i, fun x hx ↦ hs i (hsub x i ((ht s hx) i hi).1)⟩

end TopologyByExample.HyperspaceDimension
