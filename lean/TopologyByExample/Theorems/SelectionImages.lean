/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HurewiczPowers
public import TopologyByExample.Theorems.DeltaSelection

/-!
# Countable families of continuous images

A countable union of images of a fixed space inherits each of the selection
properties considered here. In the γ and δ cases it matters that the maps have
a common domain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Function Topology

namespace TopologyByExample.SelectionPrinciples

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem exhaustion (ι : Type*) [Countable ι] :
    ∃ S : ℕ → Finset ι, ∀ i, ∀ᶠ n in atTop, i ∈ S n := by
  classical
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  refine ⟨fun n ↦ (Finset.range n).preimage e he.injOn, fun i ↦ ?_⟩
  filter_upwards [eventually_gt_atTop (e i)] with n hn
  exact Finset.mem_preimage.mpr (Finset.mem_range.mpr hn)

/-- Hurewicz selection passes to a countable union of continuous images. -/
theorem Hurewicz.of_countable_images [Countable ι] (h : Hurewicz X) (f : ι → X → Y)
    (hf : ∀ i, Continuous (f i)) (hs : ∀ y, ∃ i x, f i x = y) : Hurewicz Y := by
  classical
  apply Hurewicz.of_select
  intro U hu
  obtain ⟨S, hS⟩ := exhaustion ι
  have hex (i : ι) : ∃ F : ∀ n, Finset (U n), ∀ x, ∀ᶠ n in atTop, ∃ j ∈ F n,
      f i x ∈ j.val := by
    refine h.select (fun n (j : U n) ↦ f i ⁻¹' j.val)
      (fun n j ↦ ((hu n).isOpen _ j.property).preimage (hf i)) fun n x ↦ ?_
    obtain ⟨A, ha, hx⟩ := (hu n).covers (f i x)
    exact ⟨⟨A, ha⟩, hx⟩
  choose F hF using hex
  refine ⟨fun n ↦ (S n).biUnion fun i ↦ F i n, fun y ↦ ?_⟩
  obtain ⟨i, x, rfl⟩ := hs y
  filter_upwards [hS i, hF i x] with n hi ⟨j, hj, hx⟩
  exact ⟨j, Finset.mem_biUnion.mpr ⟨i, hi, hj⟩, hx⟩

/-- Finite tuples of maps give the corresponding countable covers of finite powers. -/
theorem OmegaHurewicz.of_countable_images [Countable ι] (h : OmegaHurewicz X) (f : ι → X → Y)
    (hf : ∀ i, Continuous (f i)) (hs : ∀ y, ∃ i x, f i x = y) : OmegaHurewicz Y := by
  intro n
  refine (h n).of_countable_images (fun (a : Fin n → ι) g j ↦ f (a j) (g j))
    (fun a ↦ continuous_pi fun j ↦ (hf (a j)).comp (continuous_apply j)) fun g ↦ ?_
  choose a x hx using fun j ↦ hs (g j)
  exact ⟨a, x, funext hx⟩

private def commonTrace (f : ι → X → Y) (S : Finset ι) (A : Set Y) : Set X :=
  ⋂ i ∈ S, f i ⁻¹' A

private theorem commonTrace_open {f : ι → X → Y} (hf : ∀ i, Continuous (f i)) (S : Finset ι)
    {A : Set Y} (ha : IsOpen A) : IsOpen (commonTrace f S A) :=
  isOpen_biInter_finset fun i _ ↦ ha.preimage (hf i)

omit [TopologicalSpace X] in
private theorem commonTrace_cover (f : ι → X → Y) (S : Finset ι)
    {U : Set (Set Y)} (hu : U ∈ omegaCovers Y) (F : Finset X) :
    ∃ j : U, (F : Set X) ⊆ commonTrace f S j.val := by
  classical
  obtain ⟨A, ha, hA⟩ := hu.2.finite_subset (S.biUnion fun i ↦ F.image (f i))
  exact ⟨⟨A, ha⟩, fun x hx ↦ mem_iInter₂.mpr fun i hi ↦ hA
    (Finset.mem_biUnion.mpr ⟨i, hi, Finset.mem_image_of_mem _ hx⟩)⟩

/-- A countable union of continuous images of the same γ-space has the γ property. -/
theorem OmegaGamma.of_countable_images [Countable ι] (h : OmegaGamma X) (f : ι → X → Y)
    (hf : ∀ i, Continuous (f i)) (hs : ∀ y, ∃ i x, f i x = y) : OmegaGamma Y := by
  intro U hu
  obtain ⟨S, hS⟩ := exhaustion ι
  choose v hv using fun n ↦ h.eventually_mem (fun j : U ↦ commonTrace f (S n) j.val)
    (fun j ↦ commonTrace_open hf _ (hu.1.isOpen _ j.property)) (commonTrace_cover f (S n) hu)
  obtain ⟨k, hk⟩ := isEventualSelectionSet_univ_of_omegaGamma h
    (fun n m ↦ commonTrace f (S n) (v n m).val)
    (fun _ _ ↦ commonTrace_open hf _ (hu.1.isOpen _ (v _ _).property))
    (fun x _ n ↦ hv n x)
  let g (n : ℕ) := v n (k n)
  have hg (x : X) := hk x (mem_univ x)
  refine ⟨range fun n ↦ (g n).val, range_subset_iff.mpr fun n ↦ (g n).property,
    range_mem_gammaCovers_of_eventually _ (fun n ↦ hu.1.isOpen _ (g n).property)
      (fun n he ↦ hu.1.not_univ (he ▸ (g n).property)) fun y ↦ ?_⟩
  obtain ⟨i, x, rfl⟩ := hs y
  filter_upwards [hS i, hg x] with n hi hx
  exact mem_iInter₂.mp hx i hi

/-- A countable union of continuous images of the same δ-space has the δ property. -/
theorem GerlitsNagyDelta.of_countable_images [Countable ι] (h : GerlitsNagyDelta X)
    (f : ι → X → Y) (hf : ∀ i, Continuous (f i)) (hs : ∀ y, ∃ i x, f i x = y) :
    GerlitsNagyDelta Y := by
  intro U hu L hl hlim
  obtain ⟨S, hS⟩ := exhaustion ι
  have hex (n : ℕ) : ∃ A ∈ L, (univ : Set X) ⊆ commonTrace f (S n) A := by
    let t := commonTrace f (S n)
    by_cases hw : univ ∈ t '' U
    · obtain ⟨A, ha, he⟩ := hw
      exact ⟨A, hl ha, he.ge⟩
    have hv : t '' U ∈ omegaCovers X := by
      refine mem_omegaCovers_of_forall_finset_subset ?_ hw fun F ↦ ?_
      · rintro _ ⟨A, ha, rfl⟩
        exact commonTrace_open hf _ (hu.1.isOpen _ ha)
      obtain ⟨j, hj⟩ := commonTrace_cover f (S n) hu F
      exact ⟨_, mem_image_of_mem t j.property, hj⟩
    refine h _ hv {B | ∃ A ∈ L, B ⊆ t A} ?_ ?_
    · rintro _ ⟨A, ha, rfl⟩
      exact ⟨A, hl ha, Subset.rfl⟩
    intro B hb
    choose A ha hA using hb
    refine ⟨_, hlim A ha, fun x hx ↦ ?_⟩
    obtain ⟨m, hm⟩ := mem_iUnion.mp hx
    exact mem_iInter₂.mpr fun i hi ↦ mem_iUnion.mpr ⟨m, mem_iInter.mpr fun k ↦
      mem_iInter₂.mp (hA k.val (mem_iInter.mp hm k)) i hi⟩
  choose A ha hA using hex
  have he : (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨i, x, rfl⟩ := hs y
    obtain ⟨n, hn⟩ := eventually_atTop.mp (hS i)
    exact mem_iUnion.mpr ⟨n, mem_iInter.mpr fun k ↦
      mem_iInter₂.mp (hA k.val (mem_univ x)) i (hn _ k.property)⟩
  exact he ▸ hlim A ha

end TopologyByExample.SelectionPrinciples
