/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevronProperties
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Data.Set.Countable

/-!
# Separability of the full binary tree

In the finite-coordinate topology any nonempty open set meets either the
countable set of finite nodes or the full cube. Hence this tree is separable
precisely when there are at most continuum many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal Function

namespace TopologyByExample.BinaryChevron

variable {I : Type*} [LinearOrder I] {whole : Bool}

/-- The nodes with finite domain form a countable set. -/
theorem countable_finite_nodes :
    {x : Tree I whole | (domain x).Finite}.Countable := by
  let J := {i : I | (Iio i).Finite}
  have hc : J.Countable := by
    apply countable_iff_exists_injOn.mpr
    refine ⟨fun i ↦ (Iio i).ncard, fun i hi j hj he ↦ ?_⟩
    rcases lt_trichotomy i j with h | h | h
    · exact ((ncard_lt_ncard (Iio_ssubset_Iio h) hj).ne he).elim
    · exact h
    · exact ((ncard_lt_ncard (Iio_ssubset_Iio h) hi).ne he.symm).elim
  let g (x : Tree I whole) := (fun i ↦ (i, x.val i)) '' domain x
  have h (x y : Tree I whole) (he : g x = g y) (i : I) (hi : x.val i ≠ none) :
      y.val i = x.val i := by
    have hm : (i, x.val i) ∈ g y := he ▸ mem_image_of_mem _ hi
    obtain ⟨j, _, hj⟩ := hm
    obtain ⟨rfl, h'⟩ := Prod.mk.inj hj
    exact h'
  refine MapsTo.countable_of_injOn (f := g) ?_ ?_
    (countable_ofPred_finite_subset (hc.prod (countable_univ (α := Option Bool))))
  · intro x hx
    refine ⟨Set.Finite.image _ hx, ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨Set.Finite.subset hx (fun j hj ↦ x.initial (le_of_lt hj) hi), trivial⟩
  · intro x _ y _ he
    refine Tree.ext (funext fun i ↦ ?_)
    by_cases hx : x.val i = none
    · by_cases hy : y.val i = none
      · exact hx.trans hy.symm
      exact h y x he.symm i hy
    exact (h x y he i hx).symm

/-- In the finite-coordinate topology every neighbourhood of a node of infinite
length meets the full branches. -/
theorem exists_branch (h : whole = false) {U : Set (Tree I whole)}
    (hU : IsOpen U) {x : Tree I whole} (hx : x ∈ U) (hd : (domain x).Infinite) :
    ∃ f, branch f ∈ U := by
  subst whole
  obtain ⟨F, hF, hf⟩ := hU x hx
  obtain ⟨k, hk, hk'⟩ := not_subset.mp (fun h ↦ hd (F.finite_toSet.subset h))
  let f (i : I) := if i = k then !(x.val i).getD false else (x.val i).getD false
  refine ⟨f, hf ⟨fun i hi j hj ↦ ?_, fun hp ↦ ?_⟩⟩
  · obtain rfl := hj.resolve_right fun h' ↦ Bool.false_ne_true h'.1
    have hne : j ≠ k := fun e ↦ hk' (e ▸ hi)
    change some (f j) = x.val j
    dsimp only [f]
    rw [ite_eq_right hne]
    have hj' := hF j hi
    cases e : x.val j with
    | none => exact (hj' e).elim
    | some b => rfl
  · have he : some (f k) = x.val k := hp k hk
    dsimp only [f] at he
    rw [ite_eq_left rfl] at he
    cases e : x.val k with
    | none => exact (hk e).elim
    | some b =>
      rw [e] at he
      exact ((Bool.not_eq_self b).mp (Option.some.inj he)).elim

variable {J : Type} [LinearOrder J]

/-- Separability up to continuum many coordinates in the coarser topology. -/
theorem separable (h : whole = false) (hj : #J ≤ 𝔠) : SeparableSpace (Tree J whole) := by
  have hm : #(ℕ → Bool) = 𝔠 := by
    simp only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ : Nonempty (J ↪ (ℕ → Bool)) := hj.trans_eq hm.symm
  have : SeparableSpace (J → Bool) :=
    OpenProblems.Solutions.CompactAbelian.separableSpace_pi_of_injective e e.injective
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (J → Bool)
  refine ⟨⟨_, countable_finite_nodes.union (hc.image branch), dense_iff_inter_open.mpr ?_⟩⟩
  intro U hU hne
  obtain ⟨x, hx⟩ := hne
  by_cases hx' : (domain x).Finite
  · exact ⟨x, hx, Or.inl hx'⟩
  obtain ⟨f, hf⟩ := exists_branch h hU hx hx'
  have hb := (isEmbedding_branch (I := J) (Or.inl h)).continuous
  obtain ⟨g, hg, hD⟩ := dense_iff_inter_open.mp hd _ (hU.preimage hb) ⟨f, hf⟩
  exact ⟨_, hg, Or.inr (mem_image_of_mem branch hD)⟩

/-- In either topology two different coordinates induce different columns on a
dense set, bounding the size of the index set in the separable case. -/
theorem not_separable (hj : 𝔠 < #J) : ¬ SeparableSpace (Tree J whole) := by
  intro hs
  obtain ⟨D, hc, hd⟩ := exists_countable_dense (Tree J whole)
  let g (i : J) (a : D) := a.val.val i
  have hg : Injective g := by
    intro i j he
    by_contra hne
    let f (k : J) := decide (i = k)
    let x := (branch f : Tree J whole)
    have ho := isOpen_cylinder x (F := {i, j}) (fun _ _ ↦ nofun)
    obtain ⟨y, hy, hD⟩ := dense_iff_inter_open.mp hd _ ho ⟨x, (mem_basic x _).1⟩
    have hi := hy i (Finset.mem_insert_self _ _) i (Or.inl rfl)
    have hj := hy j (Finset.mem_insert_of_mem (Finset.mem_singleton_self _)) j (Or.inl rfl)
    have h : f i = f j := Option.some.inj (hi.symm.trans ((congrFun he ⟨y, hD⟩).trans hj))
    exact hne (of_decide_eq_true (h.symm.trans (decide_eq_true rfl)))
  refine hj.not_ge ((mk_le_of_injective hg).trans ?_)
  rw [mk_arrow, lift_id, lift_id, ← aleph0_power_aleph0]
  exact (power_le_power_right (mk_le_aleph0 (α := Option Bool))).trans
    (power_le_power_left aleph0_ne_zero (le_aleph0_iff_set_countable.mpr hc))

end TopologyByExample.BinaryChevron
