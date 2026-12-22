/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Fintype.Order
import Mathlib.Order.Filter.AtTopBot.Finset

/-!
# Principal upper sets and Cantor cubes as tests for Scott openness

Principal upper sets suffice in every Scott space. If directed sets have suprema,
one can also test with maps from Cantor cubes. A cofinal monotone family indexed by
finite subsets extends to the whole cube by taking directed suprema.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A subset of a Scott space is open exactly when it is relatively open on
every principal upper set. -/
theorem isOpen_iff_principal_trace [ScottTopologySpace X] {U : Set X} :
    IsOpen U ↔ ∀ x : X, IsOpen ((Subtype.val : saturation ({x} : Set X) → X) ⁻¹' U) := by
  refine ⟨fun hu _ ↦ hu.preimage continuous_subtypeVal, fun ht ↦ ?_⟩
  have lift (x : X) : ∃ W : Set X, IsOpen W ∧ ∀ y, SpecLE x y → (y ∈ W ↔ y ∈ U) := by
    obtain ⟨W, ho, he⟩ := isOpen_induced_iff.mp (ht x)
    refine ⟨W, ho, fun y hy ↦ ?_⟩
    have h : y ∈ saturation ({x} : Set X) := by rwa [saturation_singleton_eq]
    exact Set.ext_iff.mp he ⟨y, h⟩
  rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, fun D hn hd s hs hu ↦ ?_⟩
  · intro x hx y h
    obtain ⟨W, ho, he⟩ := lift x
    exact (he y h).mp (specLE_iff_forall_isOpen.mp h W ho ((he x (specLE_refl x)).mpr hx))
  · obtain ⟨x, hx⟩ := hn
    obtain ⟨W, ho, he⟩ := lift x
    have hw := (he s (hs.1 x hx)).mpr hu
    obtain ⟨y, hy, hyW⟩ :=
      ((ScottTopologySpace.isOpen_iff_isScottOpenSpec W).mp ho).2 D ⟨x, hx⟩ hd s hs hw
    obtain ⟨z, hz, hxz, hyz⟩ := hd x hx y hy
    exact ⟨z, hz, (he z hxz).mp (specLE_iff_forall_isOpen.mp hyz W ho hyW)⟩

namespace ScottCube

variable {D : Set X}

/-- Every nonempty directed set is the target of a cofinal monotone map
from its finite subsets, with each value bounding the corresponding subset. -/
theorem finite_bounds (hn : D.Nonempty) (hd : DirectedOn SpecLE D) :
    ∃ b : Finset D → D, (∀ F, ∀ x ∈ F, SpecLE x.val (b F).val) ∧
      ∀ F G, F ⊆ G → SpecLE (b F).val (b G).val := by
  classical
  have : Nonempty D := hn.to_subtype
  have : IsTrans X SpecLE := ⟨fun _ _ _ h₁ h₂ ↦ h₁.trans h₂⟩
  choose bound up using hd.directed_val.finset_le
  let v : ℕ → Finset D → D := Nat.rec bound fun _ prev F ↦
    bound (F ∪ F.powerset.image prev)
  have step (n : ℕ) (F G : Finset D) (h : F ⊆ G) :
      SpecLE (v n F).val (v (n + 1) G).val :=
    up _ _ (Finset.mem_union_right _ (Finset.mem_image.mpr
      ⟨F, Finset.mem_powerset.mpr h, rfl⟩))
  have carry (F : Finset D) (i j : ℕ) (h : i ≤ j) :
      SpecLE (v i F).val (v j F).val := by
    induction j, h using Nat.le_induction with
    | base => exact specLE_refl _
    | succ j _ ih => exact ih.trans (step j F F Subset.rfl)
  refine ⟨fun F ↦ v (F.card + 1) F, fun F x hx ↦ ?_, fun F G h ↦ ?_⟩
  · exact up _ x (Finset.mem_union_left _ hx)
  · rcases h.eq_or_ssubset with rfl | hs
    · exact specLE_refl _
    · exact (step (F.card + 1) F G h).trans <|
        carry G _ _ (Nat.succ_le_succ (Finset.card_lt_card hs))

/-- Characteristic point of a set in the Cantor cube. -/
@[expose] noncomputable def bits {ι : Type*} (S : Set ι) : ι → Bool := by
  classical
  exact fun i ↦ decide (i ∈ S)

/-- Reading a coordinate of a characteristic point. -/
theorem bits_eq_true {ι : Type*} (S : Set ι) (i : ι) : bits S i = true ↔ i ∈ S := by
  classical
  simp [bits]

/-- The full-support point is approached by the finite-support points. -/
theorem tendsto_bits (ι : Type*) :
    Tendsto (fun F : Finset ι ↦ bits (F : Set ι)) atTop (𝓝 (bits univ)) := by
  refine tendsto_pi_nhds.mpr fun i ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_finset_mem_atTop i] with F hi
  exact ((bits_eq_true _ _).mpr (mem_univ i)).trans ((bits_eq_true _ _).mpr hi).symm

/-- Each nonempty directed set in a d-space admits a continuous map on
its Cantor cube taking finite supports into the set and full support to its supremum. -/
theorem exists_map [DSpace X] (hn : D.Nonempty) (hd : DirectedOn SpecLE D)
    {s : X} (hs : IsSpecLUB D s) :
    ∃ f : (D → Bool) → X, Continuous f ∧ f (bits univ) = s ∧
      ∀ F : Finset D, f (bits (F : Set D)) ∈ D := by
  classical
  have : T0Space X := DSpace.t0
  obtain ⟨b, hb, hm⟩ := finite_bounds hn hd
  let E (p : D → Bool) : Set X := {x | ∃ F : Finset D, (∀ i ∈ F, p i = true) ∧ x = b F}
  have hE (p : D → Bool) : (E p).Nonempty := ⟨b ∅, ∅, by simp, rfl⟩
  have hdE (p : D → Bool) : DirectedOn SpecLE (E p) := by
    rintro _ ⟨F, hf, rfl⟩ _ ⟨G, hg, rfl⟩
    refine ⟨b (F ∪ G), ⟨F ∪ G, ?_, rfl⟩, hm _ _ Finset.subset_union_left,
      hm _ _ Finset.subset_union_right⟩
    intro i hi
    exact (Finset.mem_union.mp hi).elim (hf i) (hg i)
  choose f hf hc using fun p ↦ DSpace.exists_lub_and_mem_closure (E p) (hE p) (hdE p)
  refine ⟨f, continuous_def.mpr ?_, ?_, ?_⟩
  · intro U hu
    refine isOpen_iff_forall_mem_open.mpr fun p hp ↦ ?_
    obtain ⟨_, hx, F, hF, rfl⟩ := mem_closure_iff.mp (hc p) U hu hp
    refine ⟨⋂ i ∈ F, {q | q i = true}, fun q hq ↦ ?_, ?_, mem_iInter₂.mpr hF⟩
    · exact specLE_iff_forall_isOpen.mp
        ((hf q).1 _ ⟨F, mem_iInter₂.mp hq, rfl⟩) U hu hx
    · refine isOpen_biInter_finset fun i _ ↦ ?_
      change IsOpen ((fun q : D → Bool ↦ q i) ⁻¹' {true})
      exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply i)
  · refine (hf _).eq ⟨?_, ?_⟩
    · rintro _ ⟨F, _, rfl⟩
      exact hs.1 _ (b F).property
    · intro u hu
      refine hs.2 u fun x hx ↦ ?_
      let i : D := ⟨x, hx⟩
      exact (hb {i} i (Finset.mem_singleton_self _)).trans (hu _
        ⟨{i}, fun j _ ↦ (bits_eq_true _ _).mpr (mem_univ j), rfl⟩)
  · intro F
    have he : f (bits (F : Set D)) = (b F).val := by
      refine (hf _).eq ⟨?_, fun u hu ↦ hu _ ⟨F, ?_, rfl⟩⟩
      · rintro _ ⟨G, hg, rfl⟩
        exact hm G F fun i hi ↦ (bits_eq_true _ _).mp (hg i hi)
      · exact fun i hi ↦ (bits_eq_true _ _).mpr hi
    exact he.symm ▸ (b F).property

private theorem specializes_map {x y : X} (h : SpecLE x y) (ι : Type*) [Infinite ι] :
    ∃ f : (ι → Bool) → X, Continuous f ∧ f (bits univ) = x ∧
      ∀ F : Finset ι, f (bits (F : Set ι)) = y := by
  classical
  let f : (ι → Bool) → X := fun p ↦ if p = bits univ then x else y
  refine ⟨f, continuous_def.mpr ?_, ite_eq_left rfl, fun F ↦ ite_eq_right ?_⟩
  · intro U hu
    by_cases hx : x ∈ U
    · have hy := specLE_iff_forall_isOpen.mp h U hu hx
      have he : f ⁻¹' U = univ := by
        ext p
        simp [f, apply_ite (· ∈ U), hx, hy]
      rw [he]
      exact isOpen_univ
    by_cases hy : y ∈ U
    · have he : f ⁻¹' U = {bits (univ : Set ι)}ᶜ := by
        ext p
        simp [f, apply_ite (· ∈ U), hx, hy]
      rw [he]
      exact isClosed_singleton.isOpen_compl
    · have he : f ⁻¹' U = ∅ := by
        ext p
        simp [f, apply_ite (· ∈ U), hx, hy]
      rw [he]
      exact isOpen_empty
  · intro he
    obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset F
    exact hi ((bits_eq_true _ _).mp
      ((congrFun he i).trans ((bits_eq_true _ _).mpr (mem_univ i))))

/-- Scott openness on a d-space can be tested by preimages of full-support
points approached through finite supports of Cantor cubes. -/
theorem isOpen_iff_finite_support [DSpace X] [ScottTopologySpace X] {U : Set X} :
    IsOpen U ↔ ∀ (ι : Type u) (f : (ι → Bool) → X), Continuous f →
      f (bits univ) ∈ U → ∃ F : Finset ι, f (bits (F : Set ι)) ∈ U := by
  refine ⟨fun ho ι f hf hx ↦ ((tendsto_bits ι).eventually
    ((ho.preimage hf).mem_nhds hx)).exists, fun h ↦ ?_⟩
  rw [ScottTopologySpace.isOpen_iff_isScottOpenSpec]
  refine ⟨isSaturated_iff_forall_specLE.mpr ?_, fun D hn hd s hs hu ↦ ?_⟩
  · intro x hx y hy
    obtain ⟨f, hf, he, hF⟩ := specializes_map hy (ULift.{u} ℕ)
    obtain ⟨F, hm⟩ := h _ f hf (he.symm ▸ hx)
    exact hF F ▸ hm
  · obtain ⟨f, hf, he, hF⟩ := exists_map hn hd hs
    obtain ⟨F, hm⟩ := h _ f hf (he.symm ▸ hu)
    exact ⟨_, hF F, hm⟩

end ScottCube

/-- Every d-space with the Scott topology is generated by compact Hausdorff sources. -/
theorem compactlyGeneratedSpace_of_scott_dSpace [DSpace X] [ScottTopologySpace X] :
    CompactlyGeneratedSpace X := by
  refine compactlyGeneratedSpace_of_isOpen fun U h ↦
    ScottCube.isOpen_iff_finite_support.mpr fun ι f hf hx ↦ ?_
  exact ((ScottCube.tendsto_bits ι).eventually ((h _ f hf).mem_nhds hx)).exists

end TopologyByExample
