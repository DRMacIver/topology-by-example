/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BinaryChevronSeparation
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.FunctionallyCountableMetric
public import TopologyByExample.Theorems.CantorCopies
import all TopologyByExample.Spaces.BinaryChevronLevels
import all TopologyByExample.Spaces.BinaryChevronBases
import Mathlib.Data.Set.Finite.Lattice

/-!
# Isolated nodes and Cantor retracts

Prefix tests give dense isolated nodes at every height. Single-bit tests do so
precisely when every position has finitely many predecessors. Reading bits on
the initial segment of such positions exhibits a Cantor retract in either
topology as soon as the height is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BinaryChevron

variable {I : Type*} [LinearOrder I] {whole : Bool}

private theorem truncate (x : Tree I whole) {F : Finset I} (hF : ∀ i ∈ F, x.val i ≠ none) :
    ∃ y ∈ basic x F, domain y = ⋃ i ∈ (F : Set I), Iic i := by
  classical
  let A := ⋃ i ∈ (F : Set I), Iic i
  have ha : IsLowerSet A := by
    intro i j hij hj
    obtain ⟨k, hk, hjk⟩ := mem_iUnion₂.mp hj
    exact mem_iUnion₂.mpr ⟨k, hk, hij.trans hjk⟩
  have hs : A ⊆ domain x := by
    intro i hi
    obtain ⟨j, hj, hij⟩ := mem_iUnion₂.mp hi
    exact x.initial hij (hF j hj)
  let y : Tree I whole := ⟨fun i ↦ if i ∈ A then x.val i else none, by
    intro i j hij hj
    have h : j ∈ A := by_contra fun he ↦ hj (ite_eq_right he)
    rw [ite_eq_left (ha hij h)]
    exact hs (ha hij h)⟩
  have hval (i) (hi : i ∈ A) : y.val i = x.val i := ite_eq_left hi
  have hnone (i) (hi : i ∉ A) : y.val i = none := ite_eq_right hi
  refine ⟨y, ⟨fun i hi j hj ↦ hval j ?_, fun hp ↦ Tree.ext (funext fun i ↦ ?_)⟩, ?_⟩
  · exact mem_iUnion₂.mpr ⟨i, hi, hj.elim le_of_eq And.right⟩
  · by_cases h : x.val i = none
    · exact (hnone i (fun hi ↦ hs hi h)).trans h.symm
    exact hp i h
  exact Subset.antisymm (fun i hi ↦ by_contra fun h ↦ hi (hnone i h))
    fun i hi he ↦ hs hi ((hval i hi).symm.trans he)

/-- Exactly when the isolated nodes are dense. -/
theorem denseIsolated_iff : DenseIsolatedPoints (Tree I whole) ↔
    whole = true ∨ ∀ i : I, (Iic i).Finite := by
  rw [DenseIsolatedPoints.iff]
  constructor
  · intro hd
    refine or_iff_not_imp_left.mpr fun h i ↦ ?_
    have ho := isOpen_at (whole := whole) i (A := {some true}) nofun
    obtain ⟨x, hx, hi⟩ := hd _ ho ⟨branch (fun _ ↦ true), rfl⟩
    have hx' : x.val i = some true := hx
    have hf := ((isolated_iff x).mp hi).resolve_right fun ht ↦ h ht.1
    exact hf.subset fun _ hj ↦ x.initial hj (by rw [hx']; nofun)
  rintro hg U ho ⟨x, hx⟩
  obtain ⟨F, hF, hU⟩ := ho x hx
  obtain ⟨y, hy, he⟩ := truncate x hF
  refine ⟨y, hU hy, (isolated_iff y).mpr ?_⟩
  rw [he]
  by_cases h : whole = true ∧ F.Nonempty
  · refine Or.inr ⟨h.1, F.max' h.2, mem_iUnion₂.mpr ⟨_, F.max'_mem h.2, le_rfl⟩, ?_⟩
    intro j hj
    obtain ⟨i, hi, hji⟩ := mem_iUnion₂.mp hj
    exact le_trans hji (F.le_max' _ hi)
  exact Or.inl (F.finite_toSet.biUnion fun i hi ↦
    (hg.resolve_left fun ht ↦ h ⟨ht, i, hi⟩) i)

/-- The isolated nodes of the ordinary chevron tree are dense. -/
theorem denseIsolated_of_chevron (h : whole = true) : DenseIsolatedPoints (Tree I whole) :=
  denseIsolated_iff.mpr (.inl h)

/-- The isolated nodes fail to be dense for single-bit tests beyond height ω. -/
theorem not_denseIsolated_of_long (h : whole = false) (hl : ∃ i : I, (Iio i).Infinite) :
    ¬ DenseIsolatedPoints (Tree I whole) := by
  obtain ⟨i, hi⟩ := hl
  intro hd
  have hf := (denseIsolated_iff.mp hd).resolve_left (by rw [h]; nofun)
  exact hi ((hf i).subset Iio_subset_Iic_self)

private theorem continuous_bit {i : I} (hi : (Iio i).Finite) :
    Continuous (fun x : Tree I whole ↦ (x.val i).getD false) := by
  refine continuous_def.mpr fun V _ x hx ↦ ?_
  by_cases hb : x.val i = none
  · have hd : (domain x).Finite :=
      hi.subset fun _ hj ↦ lt_of_not_ge fun hij ↦ x.initial hij hj hb
    obtain ⟨F, hF, hs⟩ := isolated_of_finite x hd x rfl
    exact ⟨F, hF, hs.trans (singleton_subset_iff.mpr hx)⟩
  refine ⟨{i}, fun j hj ↦ Finset.mem_singleton.mp hj ▸ hb, fun y hy ↦ ?_⟩
  change (y.val i).getD false ∈ V
  rw [hy.1 i (Finset.mem_singleton_self _) _ (Or.inl rfl)]
  exact hx

variable [WellFoundedLT I] [Infinite I]

/-- At every infinite height the tree admits a continuous map onto the Cantor space
with a continuous section, for either choice of tests. -/
theorem cantor_retract : ∃ (p : Tree I whole → ℕ → Bool) (s : (ℕ → Bool) → Tree I whole),
    Continuous p ∧ Continuous s ∧ LeftInverse p s := by
  let C := {i : I | (Iio i).Finite}
  have hC : IsLowerSet C := fun _ _ hij hj ↦ Set.Finite.subset hj (Iio_subset_Iio hij)
  have hinf : C.Infinite := initial_not_small (p := Set.Finite) infinite_univ
    fun _ _ h h' ↦ h'.subset h
  have : Infinite C := hinf.to_subtype
  let e : ℕ → I := fun n ↦ (Infinite.natEmbedding C n).val
  have he : Injective e := Subtype.val_injective.comp (Infinite.natEmbedding C).injective
  have heC (n) : e n ∈ C := (Infinite.natEmbedding C n).property
  let p (x : Tree I whole) (n : ℕ) := (x.val (e n)).getD false
  let s (g : ℕ → Bool) : Tree I whole := segment C hC (fun i ↦ g (invFun e i))
  have val (g) (i) (hi : i ∈ C) : (s g).val i = some (g (invFun e i)) := segment_at hi
  have blank (g) (i) (hi : i ∉ C) : (s g).val i = none :=
    by_contra fun hn ↦ hi (in_segment hn)
  refine ⟨p, s, continuous_pi fun n ↦ continuous_bit (heC n), ?_, ?_⟩
  · apply continuous_iff_continuousAt.mpr
    intro f
    refine BinaryChevron.tendsto ?_ ?_
    · intro i hi
      have hi' : i ∈ C := in_segment hi
      have hfin : (Iic i).Finite := by
        rw [← insert_Iio]
        exact Set.Finite.insert i hi'
      have hf : {j : I | observes whole i j}.Finite :=
        hfin.subset fun _ h ↦ h.elim le_of_eq And.right
      refine (eventually_all_finite hf).mpr fun j hj ↦ ?_
      have hj' := hC (hj.elim le_of_eq And.right) hi'
      have ht := (continuous_apply (invFun e j) :
        Continuous fun g : ℕ → Bool ↦ g (invFun e j)).tendsto f
      rw [nhds_discrete Bool, tendsto_pure] at ht
      filter_upwards [ht] with g hg
      rw [val g j hj', val f j hj', hg]
    refine Eventually.of_forall fun g hp ↦ Tree.ext (funext fun j ↦ ?_)
    by_cases hj : j ∈ C
    · exact hp j (by rw [val f j hj]; nofun)
    rw [blank g j hj, blank f j hj]
  intro g
  funext n
  change ((s g).val (e n)).getD false = g n
  rw [val g _ (heC n), leftInverse_invFun he n]
  rfl

/-- The section embeds the Cantor set at every infinite height. -/
theorem containsCantorSet : ContainsCantorSet (Tree I whole) := by
  obtain ⟨p, s, hp, hs, hl⟩ := cantor_retract (I := I) (whole := whole)
  refine ⟨s, IsEmbedding.of_comp hs hp ?_⟩
  rw [show p ∘ s = id from funext hl]
  exact IsEmbedding.id

/-- A Cantor image rules out functional countability at every infinite height. -/
theorem not_functionallyCountable : ¬ FunctionallyCountable (Tree I whole) := by
  obtain ⟨p, s, hp, _, hl⟩ := cantor_retract (I := I) (whole := whole)
  have := uncountable_bits (J := ℕ)
  intro h
  exact _root_.not_countable (α := ℕ → Bool) (h.image hp hl.surjective).countable_of_metrizable

end TopologyByExample.BinaryChevron
