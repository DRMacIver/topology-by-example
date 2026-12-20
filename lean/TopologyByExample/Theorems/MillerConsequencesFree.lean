/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MengerProduct
import TopologyByExample.Theorems.CpFanIndexed
import TopologyByExample.Theorems.FreeSelection
import TopologyByExample.Theorems.MarkovFree
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.CoverGames

/-!
# Menger spaces and Markov equivalence under Menger productivity

Every metrizable homomorphic image of the free group on a Menger space
is then Menger. A sequence of open covers of a completely regular Lindelöf
space can be tested by a single map into a metrizable group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Filter Multiplicative

namespace TopologyByExample.CoverGames

/-- A map into a topological group has the Markov universal property
for Hausdorff target groups. -/
@[expose] def MarkovUniversal {X G : Type} [TopologicalSpace X]
    [Group G] [TopologicalSpace G] (i : X → G) : Prop :=
  ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [T2Space H]
    (f : X → H), Continuous f → ∃! φ : G →* H, Continuous φ ∧ ∀ x, φ (i x) = f x

variable {X Y G : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [Group G] [TopologicalSpace G]

namespace MengerProductive

/-- Under Menger productivity, a continuous homomorphism from a Markov free
group on a Menger space into a metrizable group has Menger range. -/
theorem markov_range (hp : MengerProductive) {i : X → G}
    (hi : Continuous i) (hu : MarkovUniversal i) (hx : Wins .point .fin .sequence X)
    {H : Type} [Group H] [TopologicalSpace H] [IsTopologicalGroup H] [MetrizableSpace H]
    {φ : G →* H} (hf : Continuous φ) : Wins .point .fin .sequence φ.range := by
  let f := φ.rangeRestrict ∘ i
  have hc : Continuous φ.rangeRestrict := hf.subtype_mk _
  have hfc : Continuous f := hc.comp hi
  have : MetrizableSpace φ.range := Topology.IsEmbedding.subtypeVal.metrizableSpace
  let S := range f
  have hs : Wins .point .fin .sequence S :=
    SatX3.wins_of_surjective hfc.rangeFactorization rangeFactorization_surjective hx
  have hw : Wins .point .fin .sequence (FreeTopGroup S) :=
    FreeTopGroup.selection_criteria.1 (hp.omega_iff.mpr hs)
  let q := FreeTopGroup.lift (Subtype.val : S → φ.range)
  have hq : Continuous q := FreeTopGroup.continuous_lift continuous_subtypeVal
  obtain ⟨p, ⟨hp', hpi⟩, _⟩ := hu (FreeTopGroup S)
    (FreeTopGroup.ι ∘ rangeFactorization f)
    (FreeTopGroup.continuous_ι.comp hfc.rangeFactorization)
  have he : q.comp p = φ.rangeRestrict := by
    refine (hu φ.range f hfc).unique ⟨hq.comp hp', fun x ↦ ?_⟩ ⟨hc, fun _ ↦ rfl⟩
    rw [MonoidHom.comp_apply, hpi, Function.comp_apply, FreeTopGroup.lift_ι]
    rfl
  apply SatX3.wins_of_surjective hq _ hw
  intro z
  obtain ⟨g, rfl⟩ := φ.rangeRestrict_surjective z
  exact ⟨p g, DFunLike.congr_fun he g⟩

end MengerProductive

namespace MarkovUniversal

private def rows : AddSubgroup (ℕ → ℕ → ℝ) where
  carrier := {z | ∀ n, ∀ᶠ m in atTop, z n m = 0}
  zero_mem' _ := Eventually.of_forall fun _ ↦ rfl
  add_mem' {a b} ha hb n := by
    filter_upwards [ha n, hb n] with m h k
    exact (show a n m + b n m = 0 by rw [h, k, zero_add])
  neg_mem' {a} ha n := by
    filter_upwards [ha n] with m h
    exact (show -(a n m) = 0 by rw [h, neg_zero])

variable [CompletelyRegularSpace Y] [LindelofSpace Y]

private theorem encode [Nonempty Y] (U : Set (Set Y)) (hu : Legal .point U) :
    ∃ (V : ℕ → Set Y) (f : ℕ → Y → ℝ),
      (∀ i, V i ∈ U) ∧ (∀ i, Continuous (f i)) ∧
      (∀ y, ∀ᶠ m in atTop, f m y = 0) ∧
      ∀ y m, f m y < 1 → ∃ i < m, y ∈ V i := by
  choose W hw hx using fun y : Y ↦ hu.2.2.2 {y} ⟨y, rfl⟩
  choose t ht he hs using fun y ↦ CompletelyRegularSpace.completely_regular_isOpen y (W y)
    (hu.2.1 _ (hw y)) (hx y (mem_singleton y))
  let A (y : Y) := {z | (t y z).val < 1 / 2}
  have ha (y : Y) : IsOpen (A y) :=
    isOpen_lt (continuous_subtypeVal.comp (ht y)) continuous_const
  have hd (y : Y) : y ∈ A y := by
    change (t y y).val < _
    rw [he]
    norm_num
  obtain ⟨d, hD⟩ := isLindelof_univ.indexed_countable_subcover A ha
    (fun y _ ↦ mem_iUnion.mpr ⟨y, hd y⟩)
  let r (i : ℕ) (y : Y) := max 0 (2 * (t (d i) y).val - 1)
  let f (m : ℕ) (y : Y) := ∏ i ∈ Finset.range m, r i y
  refine ⟨W ∘ d, f, fun i ↦ hw (d i), fun m ↦ ?_, fun y ↦ ?_, fun y m hm ↦ ?_⟩
  · apply continuous_finsetProd
    intro i _
    exact continuous_const.max
      ((continuous_const.mul (continuous_subtypeVal.comp (ht (d i)))).sub continuous_const)
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hD (mem_univ y))
    change (t (d i) y).val < 1 / 2 at hi
    filter_upwards [eventually_gt_atTop i] with m hm
    exact Finset.prod_eq_zero (Finset.mem_range.mpr hm) (max_eq_left (by linarith))
  by_contra! hh
  apply hm.ne
  refine Finset.prod_eq_one fun i hi ↦ ?_
  have hty : t (d i) y = 1 := hs (d i) (hh i (Finset.mem_range.mp hi))
  simp [r, hty]
  norm_num

/-- A completely regular Lindelöf space is Menger if each metrizable
homomorphic image of its free group is Menger. -/
theorem menger_of_metrizable_range {j : Y → G} (hj : MarkovUniversal j)
    (h : ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
      [MetrizableSpace H] (φ : G →* H), Continuous φ → Wins .point .fin .sequence φ.range) :
    Wins .point .fin .sequence Y := by
  classical
  rcases isEmpty_or_nonempty Y with hempty | hne
  · exact SatX3.wins_of_countable
  apply Wins.of_selections
  intro U hu
  choose V f hv hf hz hs using fun n ↦ encode (U n) (hu n)
  let H := Multiplicative rows
  have : MetrizableSpace H := show MetrizableSpace rows from
    Topology.IsEmbedding.subtypeVal.metrizableSpace
  let a (y : Y) : rows := ⟨fun n m ↦ f n m y, fun n ↦ hz n y⟩
  have ha : Continuous a :=
    (continuous_pi fun n ↦ continuous_pi fun m ↦ hf n m).subtype_mk _
  obtain ⟨φ, ⟨hc, he⟩, _⟩ := hj H (ofAdd ∘ a) (continuous_ofAdd.comp ha)
  let W (n m : ℕ) := {z : φ.range | z.val.toAdd.val n m < 1}
  have hw (n : ℕ) : Legal .point (range (W n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun m ↦ ?_, by simp, ?_⟩
    · have hk : Continuous (fun z : φ.range ↦ z.val.toAdd.val) :=
        continuous_subtypeVal.comp (continuous_toAdd.comp continuous_subtypeVal)
      exact isOpen_lt ((continuous_apply m).comp ((continuous_apply n).comp hk))
        continuous_const
    rintro _ ⟨z, rfl⟩
    obtain ⟨m, hm⟩ := (z.val.toAdd.property n).exists
    exact ⟨_, mem_range_self m, singleton_subset_iff.mpr (hm.trans_lt zero_lt_one)⟩
  obtain ⟨F, _, hF⟩ := (h H φ hc).out
  obtain ⟨hb, hcov⟩ := hF _ hw
  let B n := F (fun m ↦ range (W m)) n
  choose k hk using fun n (w : B n) ↦ (hb n).1 w.property
  let A (n : ℕ) := ⋃ w : B n, V n '' Iio (k n w)
  refine ⟨A, fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · apply iUnion_subset
    exact fun _ ↦ image_subset_iff.mpr fun i _ ↦ hv n i
  · have : Finite (B n) := (show (B n).Finite from (hb n).2).to_subtype
    exact finite_iUnion fun w ↦ (finite_Iio _).image _
  rintro _ ⟨y, rfl⟩
  let z := φ.rangeRestrict (j y)
  obtain ⟨w, hw', hzw⟩ := hcov {z} ⟨z, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw'
  let b : B n := ⟨w, hn⟩
  have hlt : z ∈ W n (k n b) := by
    rw [hk n b]
    exact hzw (mem_singleton z)
  change (φ (j y)).toAdd.val n (k n b) < 1 at hlt
  rw [he] at hlt
  obtain ⟨i, hi, hy⟩ := hs n y (k n b) hlt
  exact ⟨V n i, mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨b, mem_image_of_mem _ hi⟩⟩,
    singleton_subset_iff.mpr hy⟩

end MarkovUniversal

/-- Under Menger productivity, the Menger property transfers between spaces
giving the same free group, provided the receiving space is completely regular
and Lindelöf. -/
theorem MengerProductive.menger_of_markov
    (hp : MengerProductive) [CompletelyRegularSpace Y] [LindelofSpace Y]
    {i : X → G} {j : Y → G} (hi : Continuous i)
    (hu : MarkovUniversal i) (hj : MarkovUniversal j)
    (hx : Wins .point .fin .sequence X) : Wins .point .fin .sequence Y :=
  hj.menger_of_metrizable_range fun _ _ _ _ _ _ hf ↦ hp.markov_range hi hu hx hf

end TopologyByExample.CoverGames
