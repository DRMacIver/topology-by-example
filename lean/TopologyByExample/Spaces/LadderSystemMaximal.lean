/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemCompact
public import TopologyByExample.Theorems.GridProperties

/-!
# Pseudocompactness and maximality of a ladder system

Growth on an infinite set of isolated nodes is possible precisely
when the set meets every ladder in finitely many places.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems.Data

open Set Topology TopologicalSpace Space

variable {I N : Type} (A : Data I N)

/-- Every infinite set of nodes meets a ladder infinitely often. -/
def Maximal : Prop :=
  ∀ D : Set N, D.Infinite → ∃ i, (D ∩ range (A.s i)).Infinite

theorem misses_of_finite (i : I) {D : Set N} (hd : (D ∩ range (A.s i)).Finite) :
    ∃ k, ∀ n ≥ k, A.s i n ∉ D := by
  obtain ⟨k, hk⟩ := (hd.preimage (A.inj i).injOn).bddAbove
  exact ⟨k + 1, fun n hn h ↦ (Nat.not_succ_le_self k)
    (hn.trans (hk (show A.s i n ∈ D ∩ range (A.s i) from ⟨h, mem_range_self n⟩)))⟩

variable {A}

theorem Maximal.bound (h : A.Maximal) (f : C(A.Space, ℝ)) : BddAbove (range f) := by
  by_contra hn
  have aux (n : ℕ) : ∃ u : N, (n : ℝ) < f (node u) := by
    obtain ⟨_, ⟨x, rfl⟩, hx⟩ := not_bddAbove_iff.mp hn (n : ℝ)
    obtain ⟨_, h, u, rfl⟩ := mem_closure_iff.mp (A.dense_nodes x) _
      (isOpen_lt continuous_const f.continuous) hx
    exact ⟨u, h⟩
  choose u hu using aux
  have grows {B : Set A.Space} (hb : IsCompact B) :
      (range u ∩ (node ⁻¹' B)).Finite := by
    obtain ⟨r, hr⟩ := (hb.image f.continuous).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt r
    refine ((finite_lt_nat n).image u).subset ?_
    rintro _ ⟨⟨m, rfl⟩, hm⟩
    have hm' := (hu m).trans_le (hr (mem_image_of_mem f hm))
    exact ⟨m, Nat.cast_lt.mp (hm'.trans hn), rfl⟩
  have hi : (range u).Infinite := by
    intro hf
    obtain ⟨r, hr⟩ := (hf.image (fun x ↦ f (node x))).bddAbove
    obtain ⟨n, hn⟩ := exists_nat_gt r
    exact (hn.trans (hu n)).not_ge (hr (mem_image_of_mem _ (mem_range_self n)))
  obtain ⟨i, hi⟩ := h (range u) hi
  apply hi
  refine (grows (A.isCompact_basic i 0)).subset (inter_subset_inter_right _ ?_)
  rintro _ ⟨n, rfl⟩
  exact node_mem_basic.mpr ⟨n, Nat.zero_le _, rfl⟩

theorem Maximal.pseudocompact (h : A.Maximal) : PseudocompactSpace A.Space := by
  constructor
  intro f
  refine ⟨h.bound f, ?_⟩
  obtain ⟨r, hr⟩ := h.bound (-f)
  refine ⟨-r, ?_⟩
  rintro _ ⟨x, rfl⟩
  exact neg_le.mp (show -f x ≤ r from hr (mem_range_self x))

variable (A)

theorem maximal_of_pseudocompact [PseudocompactSpace A.Space] : A.Maximal := by
  classical
  intro D hd
  by_contra! he
  let u : ℕ → N := fun n ↦ (hd.natEmbedding D n).val
  have hu : Function.Injective u := Subtype.val_injective.comp (hd.natEmbedding D).injective
  let f : A.Space → ℝ
    | tip _ => 0
    | node x => if x ∈ D then ((Function.invFun u x : ℕ) : ℝ) else 0
  have hf : Continuous f := by
    rw [continuous_def]
    intro V hv
    apply isOpen_iff.mpr
    intro i hi
    obtain ⟨k, hk⟩ := A.misses_of_finite i (he i)
    refine ⟨k, ?_⟩
    rintro (j | x) hx
    · exact (show (0 : ℝ) ∈ V from hi)
    obtain ⟨n, hn, rfl⟩ := node_mem_basic.mp hx
    change f (node (A.s i n)) ∈ V
    simpa only [f, ite_eq_right (hk n hn)] using (show (0 : ℝ) ∈ V from hi)
  obtain ⟨r, hr⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range ⟨f, hf⟩).1
  obtain ⟨n, hn⟩ := exists_nat_gt r
  have heq : f (node (u n)) = n := by
    have hn' : u n ∈ D := (hd.natEmbedding D n).property
    simp only [f, ite_eq_left hn', Function.leftInverse_invFun hu n]
  exact hn.not_ge (heq ▸ (show f (node (u n)) ≤ r from hr ⟨node (u n), rfl⟩))

theorem pseudocompact_iff : PseudocompactSpace A.Space ↔ A.Maximal :=
  ⟨fun _ ↦ A.maximal_of_pseudocompact, Maximal.pseudocompact⟩

end TopologyByExample.LadderSystems.Data
