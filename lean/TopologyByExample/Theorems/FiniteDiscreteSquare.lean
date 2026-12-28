/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.BasisMultiplicityTransfers
public import TopologyByExample.Theorems.LindelofDeleted
import TopologyByExample.Theorems.PointCountableSpread
import TopologyByExample.Theorems.InfinitePairs
import Mathlib.Order.Filter.Cocardinal

/-!
# Countable spread in a square

A discrete family of points in a product admits isolating rectangles.
With a point-countable basis, sufficiently large families of these rectangles
would yield an infinite discrete subspace of one coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NoInfiniteDiscreteSubspace

variable {X ι : Type*} [TopologicalSpace X] [h : NoInfiniteDiscreteSubspace X]

/-- In an isolating rectangle presentation a fixed first coordinate set
occurs only countably often, by discreteness of the second coordinates. -/
private theorem incidence {B : Set (Set X)} (hp : ∀ x, {U ∈ B | x ∈ U}.Countable)
    (x y : ι → X) (U V : ι → Set X) (hu : ∀ i, U i ∈ B)
    (ho : ∀ i, IsOpen (V i)) (hx : ∀ i, x i ∈ U i) (hy : ∀ i, y i ∈ V i)
    (hi : ∀ i j, x j ∈ U i → y j ∈ V i → i = j) (z : X) :
    {i | z ∈ U i}.Countable := by
  have : CountableSpread X := countableSpread
  have ct (W : Set X) : {i | U i = W}.Countable := by
    apply countable_coe_iff.mp
    refine CountableSpread.countable_index (X := X)
      (fun i ↦ y i.val) (fun i ↦ V i.val) (fun i ↦ ho i.val) ?_
    rintro ⟨i, (hiw : U i = W)⟩ ⟨j, (hjw : U j = W)⟩
    exact ⟨fun hj ↦ Subtype.ext (hi i j ((hjw.trans hiw.symm) ▸ hx j) hj),
      fun he ↦ he ▸ hy i⟩
  exact ((hp z).biUnion fun W _ ↦ ct W).mono fun i hz ↦
    mem_iUnion₂.mpr ⟨U i, ⟨hu i, hz⟩, rfl⟩

private theorem hit (p : Ultrafilter ι) (hp : (p : Filter ι) ≤ cocountable)
    (x : ι → X) (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, x i ∈ U i)
    (hc : ∀ z, {i | z ∈ U i}.Countable) :
    ∀ᶠ i in p, ∀ᶠ j in p, x j ∈ U i := by
  have hl : (p : Filter ι) ≤ cofinite := hp.trans fun _ ht ↦
    mem_cocountable.mpr (mem_cofinite.mp ht).countable
  by_contra hn
  have he : ∀ᶠ i in p, ∀ᶠ j in p, x j ∉ U i ∧ x i ∉ U j := by
    filter_upwards [Ultrafilter.eventually_not.mpr hn] with i hi
    refine (Ultrafilter.eventually_not.mpr hi).and ?_
    exact hp (show {j | x i ∈ U j}ᶜ ∈ cocountable from
      mem_cocountable.mpr (by rw [compl_compl]; exact hc _))
  obtain ⟨T, -, ht, hd⟩ := exists_infinite_pairwise_of_eventually hl univ_mem
    (R := fun i j ↦ x j ∉ U i ∧ x i ∉ U j) (fun _ _ h ↦ h.symm) he
  have hi : Set.InjOn x T := by
    intro i hi j hj he
    exact by_contra fun hn ↦ (hd hi hj hn).1 (he ▸ hx i)
  refine (ht.image hi) (h.out _ ?_)
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨i, hi, rfl⟩
  refine ⟨U i, ho i, subset_antisymm ?_
    (singleton_subset_iff.mpr ⟨hx i, mem_image_of_mem x hi⟩)⟩
  rintro _ ⟨hm, j, hj, rfl⟩
  have he : i = j := by_contra fun hn ↦ (hd hi hj hn).1 hm
  exact congrArg x he.symm

/-- Point-countable rectangular bases force countable spread of the square
when the factors have only finite discrete subspaces. -/
theorem square_countableSpread (hb : HasPointCountableBase X) :
    CountableSpread (X × X) := by
  obtain ⟨B, hb, hc⟩ := hb
  constructor
  intro D hd
  let x (i : D) := i.val.1
  let y (i : D) := i.val.2
  have rect (i : D) : ∃ U V : Set X, U ∈ B ∧ V ∈ B ∧ x i ∈ U ∧ y i ∈ V ∧
      ∀ j : D, x j ∈ U → y j ∈ V → i = j := by
    obtain ⟨O, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd _ i.property
    obtain ⟨A, C, ha, hc, hxi, hyi, hs⟩ := isOpen_prod_iff.mp ho (x i) (y i)
      (he.ge (mem_singleton _)).1
    obtain ⟨U, hu, hx, hu'⟩ := hb.exists_subset_of_mem_open hxi ha
    obtain ⟨V, hv, hy, hv'⟩ := hb.exists_subset_of_mem_open hyi hc
    refine ⟨U, V, hu, hv, hx, hy, fun j h₁ h₂ ↦ Subtype.ext ?_⟩
    exact (show j.val = i.val from he.le ⟨hs ⟨hu' h₁, hv' h₂⟩, j.property⟩).symm
  choose U V hu hv hx hy hi using rect
  by_contra hn
  have : (cocountable : Filter D).NeBot := by
    constructor
    intro he
    have hem : (∅ : Set D) ∈ cocountable := he ▸ mem_bot
    have him := mem_cocountable.mp hem
    rw [compl_empty, countable_univ_iff] at him
    exact hn (countable_coe_iff.mp him)
  let p := Ultrafilter.of (cocountable : Filter D)
  have hp : (p : Filter D) ≤ cocountable := Ultrafilter.of_le _
  have hu' (i : D) := hb.isOpen (hu i)
  have hv' (i : D) := hb.isOpen (hv i)
  have he := hit p hp x U hu' hx (incidence hc x y U V hu hv' hx hy hi)
  have hf := hit p hp y V hv' hy (incidence hc y x V U hv hu' hy hx
    (fun i j h₁ h₂ ↦ hi i j h₂ h₁))
  obtain ⟨i, hiu, hiv⟩ := (he.and hf).exists
  have hne : ∀ᶠ j in p, j ≠ i := hp (show {i}ᶜ ∈ (cocountable : Filter D) from
    mem_cocountable.mpr (by rw [compl_compl]; exact countable_singleton _))
  obtain ⟨j, hji, hju, hjv⟩ := (hne.and (hiu.and hiv)).exists
  exact hji (hi i j hju hjv).symm

/-- The entire square is hereditarily Lindelöf. -/
theorem square_hereditarilyLindelof (hb : HasPointCountableBase X) :
    HereditarilyLindelofSpace (X × X) := by
  have := square_countableSpread hb
  exact (hb.prod hb).hereditarilyLindelof

theorem lindelofDeletedSquare (hb : HasPointCountableBase X) : LindelofDeletedSquare X := by
  have := square_hereditarilyLindelof hb
  exact HereditarilyLindelofSpace.isLindelof _

end TopologyByExample.NoInfiniteDiscreteSubspace
