/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.BinaryChevronProperties
import Mathlib.Data.Set.Finite.Lattice

/-!
# Levels of the full binary tree

A level of length ω obstructs scatteredness. At length ω₁, strictly shorter
nodes witness failure of countable tightness. Both arguments use only a
finite union of initial segments to bound the extent of the observations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BinaryChevron

universe u
variable {I : Type u} [LinearOrder I] {whole : Bool}

private def segment (C : Set I) (hC : IsLowerSet C) (f : I → Bool) : Tree I whole := by
  classical
  refine ⟨fun i ↦ if i ∈ C then some (f i) else none, ?_⟩
  intro i j hij hj
  have hj' : j ∈ C := by_contra fun h ↦ hj (ite_eq_right h)
  rw [ite_eq_left (hC hij hj')]
  nofun

private theorem segment_at {C : Set I} {hC : IsLowerSet C} {f : I → Bool} {i : I}
    (hi : i ∈ C) : (segment C hC f : Tree I whole).val i = some (f i) := by
  classical
  exact ite_eq_left hi

private theorem in_segment {C : Set I} {hC : IsLowerSet C} {f : I → Bool} {i : I}
    (hi : (segment C hC f : Tree I whole).val i ≠ none) : i ∈ C := by
  classical
  exact by_contra fun h ↦ hi (ite_eq_right h)

variable [WellFoundedLT I]

private theorem initial_not_small {p : Set I → Prop} (h : ¬ p univ)
    (hm : ∀ ⦃A B : Set I⦄, A ⊆ B → p B → p A) :
    ¬ p {i : I | p (Iio i)} := by
  let C := {i : I | p (Iio i)}
  intro hc
  have hd : Cᶜ.Nonempty := by
    by_contra he
    exact h (hm (B := C) (fun i _ ↦ by_contra fun hn ↦ he ⟨i, hn⟩) hc)
  let i := wellFounded_lt.min Cᶜ hd
  have hi : i ∈ Cᶜ := wellFounded_lt.min_mem Cᶜ hd
  exact hi (hm (A := Iio i) (B := C) (fun j hj ↦ by_contra fun hn ↦
    wellFounded_lt.not_lt_min Cᶜ (show j ∈ Cᶜ from hn) hj) hc)

/-- Flipping a bit beyond all observations rules out isolated points on the
level of nodes of length ω. -/
theorem not_scattered [Infinite I] : ¬ ScatteredSpace (Tree I whole) := by
  let C := {i : I | (Iio i).Finite}
  have hC : IsLowerSet C := fun _ _ hij hj ↦ Set.Finite.subset hj (Iio_subset_Iio hij)
  have hinf : C.Infinite := initial_not_small (p := Set.Finite) infinite_univ
    fun _ _ h h' ↦ h'.subset h
  let s := (segment C hC : (I → Bool) → Tree I whole)
  intro hs
  obtain ⟨_, ⟨f, rfl⟩, U, hu, hU⟩ := ScatteredSpace.exists_isolated
    (range_nonempty s)
  obtain ⟨F, hF, hf⟩ := (nhds_basis (s f)).mem_iff.mp hu
  have hb : (⋃ i ∈ (F : Set I), Iic i).Finite := by
    apply F.finite_toSet.biUnion
    intro i hi
    rw [← insert_Iio]
    exact Set.Finite.insert i (show i ∈ C from in_segment (hF i hi))
  obtain ⟨k, hk, hk'⟩ := not_subset.mp (fun h ↦ hinf (hb.subset h))
  let g (j : I) := if j = k then !(f j) else f j
  have hn : (s g).val k ≠ (s f).val k := by
    change (segment C hC g : Tree I whole).val _ ≠ (segment C hC f : Tree I whole).val _
    rw [segment_at hk, segment_at hk]
    simp only [g, ↓reduceIte, ne_eq, Option.some.injEq, Bool.not_eq_self, not_false_eq_true]
  have hg : s g ∈ basic (s f) F := by
    refine ⟨fun i hi j hj ↦ ?_, fun hp ↦ (hn (hp k ?_)).elim⟩
    · have hji := hj.elim le_of_eq And.right
      have hjc := hC hji (in_segment (hF i hi))
      have hne : j ≠ k := fun e ↦ hk' (mem_biUnion hi (show k ∈ Iic i from e ▸ hji))
      change (segment C hC g : Tree I whole).val _ = (segment C hC f : Tree I whole).val _
      rw [segment_at hjc, segment_at hjc]
      exact congrArg some (ite_eq_right hne)
    · change (segment C hC f : Tree I whole).val _ ≠ _
      rw [segment_at hk]
      nofun
  exact hn (congrArg (fun x ↦ x.val k) (show s g = s f from hU ⟨hf hg, mem_range_self g⟩))

/-- The zero node of length ω₁ lies in the closure of the countable nodes,
but no countable set of them uses all its coordinates. -/
theorem not_countablyTight [Uncountable I] : ¬ CountablyTightSpace (Tree I whole) := by
  let C := {i : I | (Iio i).Countable}
  have hC : IsLowerSet C := fun _ _ hij hj ↦ Set.Countable.mono (Iio_subset_Iio hij) hj
  have hu : ¬ C.Countable := initial_not_small (p := Set.Countable) not_countable_univ
    fun _ _ h h' ↦ h'.mono h
  let f := fun _ : I ↦ false
  let x : Tree I whole := segment C hC f
  let A := {y : Tree I whole | (domain y).Countable}
  have hx : x ∈ closure A := by
    apply mem_closure_iff.mpr
    intro U hU hx
    obtain ⟨F, hF, hf⟩ := hU x hx
    have hb : (⋃ i ∈ (F : Set I), Iic i).Countable := by
      apply F.finite_toSet.countable.biUnion
      intro i hi
      rw [← insert_Iio]
      exact Set.Countable.insert i (show i ∈ C from in_segment (hF i hi))
    obtain ⟨k, hk, hk'⟩ := not_subset.mp (fun h ↦ hu (hb.mono h))
    let y : Tree I whole := before k f
    refine ⟨y, hf ⟨fun i hi j hj ↦ ?_, fun hp ↦ ?_⟩, ?_⟩
    · have hik : i < k := lt_of_not_ge fun h ↦ hk' (mem_biUnion hi (show k ∈ Iic i from h))
      have hji := hj.elim le_of_eq And.right
      exact (show y.val j = some (f j) from ite_eq_left (hji.trans_lt hik)).trans
        (segment_at (hC hji (in_segment (hF i hi)))).symm
    · have he : x.val k = some (f k) := segment_at hk
      have hn : y.val k = none := ite_eq_right (lt_irrefl k)
      have hp' := hp k (he ▸ Option.some_ne_none _)
      exact (Option.some_ne_none _ (he.symm.trans (hp'.symm.trans hn))).elim
    · exact (show (Iio k).Countable from hk).mono fun j hj ↦
        by_contra fun hn ↦ hj (ite_eq_right (show ¬ j < k from hn))
  intro ht
  obtain ⟨B, hA, hB, hxB⟩ := ht.out _ _ hx
  have hb : (⋃ y ∈ B, domain y).Countable := hB.biUnion fun y hy ↦ hA hy
  obtain ⟨k, hk, hk'⟩ := not_subset.mp (fun h ↦ hu (hb.mono h))
  obtain ⟨y, hy, h'⟩ := mem_closure_iff.mp hxB _
    (isOpen_at k (A := {some (f k)}) nofun) (segment_at hk)
  exact hk' (mem_biUnion h' (show k ∈ domain y from fun hn ↦ Option.some_ne_none _
    ((show y.val k = some (f k) from hy).symm.trans hn)))

end TopologyByExample.BinaryChevron
