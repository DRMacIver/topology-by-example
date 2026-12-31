/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
import TopologyByExample.Theorems.SequenceKNetworks

/-!
# Countable products of spaces with small networks

Finite coordinate restrictions preserve σ-local finiteness. For k-networks
we test a product neighbourhood on convergent sequences and combine finitely
many coordinate covers of their tails.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

section Product

variable {I : Type*} {X : I → Type*} [∀ i, TopologicalSpace (X i)]

private def cylinder (s : Finset I) (b : ∀ i : s, Set (X i.val)) : Set (∀ i, X i) :=
  ⋂ i, Function.eval i.val ⁻¹' b i

private theorem isKNetwork_cylinders {N : ∀ i, Set (Set (X i))}
    (hn : ∀ i, IsKNetwork (N i)) {D : Set (Set (∀ i, X i))}
    (hd : ∀ (s : Finset I) (b : ∀ i : s, Set (X i.val)),
      (∀ i, b i ∈ N i.val) → cylinder s b ∈ D)
    (hc : ∀ K : Set (∀ i, X i), IsCompact K → {s ∈ D | (s ∩ K).Nonempty}.Countable) :
    IsKNetwork D := by
  apply isKNetwork_of_sequence_tails hc
  intro y x U ht ho hx
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  choose F hF hf htF hV using fun i : s ↦ (hn i.val).covers_tail
    ((continuous_apply i.val).continuousAt.tendsto.comp ht)
    (hv i.val i.property).1 (hv i.val i.property).2
  let A := univ.pi F
  have ha : A.Finite := Set.Finite.pi hf
  refine ⟨cylinder s '' A, image_subset_iff.mpr (fun b hb ↦
    hd s b fun i ↦ hF i (hb i (mem_univ i))), ha.image _, ?_, ?_⟩
  · filter_upwards [eventually_all.mpr htF] with n hn
    choose b hb hy using fun i ↦ mem_sUnion.mp (hn i)
    have hba : b ∈ A := fun i _ ↦ hb i
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hba, mem_iInter.mpr hy⟩
  apply sUnion_subset
  rintro _ ⟨b, hb, rfl⟩ z hz
  refine hs fun i hi ↦ ?_
  let j : s := ⟨i, hi⟩
  exact hV j (mem_sUnion.mpr ⟨b j, hb j (mem_univ j), mem_iInter.mp hz j⟩)

variable [Countable I]

/-- For fixed coordinates and layer indices, all choices of cylinder
form a locally finite indexed family. -/
private theorem cylinder_layers {B : ∀ i, ℕ → Set (Set (X i))}
    (hl : ∀ i n, LocallyFinite (fun b : B i n ↦ b.val)) :
    ∃ D : ℕ → Set (Set (∀ i, X i)),
      (∀ (s : Finset I) (b : ∀ i : s, Set (X i.val)),
        (∀ i, b i ∈ ⋃ n, B i.val n) → cylinder s b ∈ ⋃ n, D n) ∧
      ∀ n, LocallyFinite (fun b : D n ↦ b.val) := by
  let J := Σ s : Finset I, s → ℕ
  have : Nonempty J := ⟨⟨∅, fun _ ↦ 0⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat J
  let F (p : J) (g : ∀ i : p.1, B i.val (p.2 i)) := cylinder p.1 (fun i ↦ (g i).val)
  have hF (p : J) : LocallyFinite (F p) := by
    intro x
    choose V hv hf using fun i : p.1 ↦
      ((hl i.val (p.2 i)).preimage_continuous (continuous_apply i.val)) x
    refine ⟨_, iInter_mem.mpr hv, (Set.Finite.pi' hf).subset ?_⟩
    rintro g ⟨z, hz, h⟩ i
    exact ⟨z, mem_iInter.mp hz i, mem_iInter.mp h i⟩
  refine ⟨fun n ↦ range (F (e n)), ?_, fun n ↦ (hF (e n)).on_range⟩
  intro s b hb
  choose k hk using fun i ↦ mem_iUnion.mp (hb i)
  obtain ⟨n, hn⟩ := he ⟨s, k⟩
  refine mem_iUnion.mpr ⟨n, ?_⟩
  rw [hn]
  exact ⟨fun i ↦ ⟨b i, hk i⟩, rfl⟩

/-- Countable products preserve countable k-networks. -/
theorem CountableKNetwork.pi [∀ i, CountableKNetwork (X i)] :
    CountableKNetwork (∀ i, X i) := by
  choose N hc hn using fun i ↦ out (X := X i)
  have (i : I) : Countable (N i) := (hc i).to_subtype
  let F (s : Finset I) (g : ∀ i : s, N i.val) := cylinder s (fun i ↦ (g i).val)
  have hD : (⋃ s, range (F s)).Countable := countable_iUnion fun _ ↦ countable_range _
  refine ⟨_, hD, isKNetwork_cylinders hn ?_ (fun _ _ ↦ hD.mono fun _ h ↦ h.1)⟩
  intro s b hb
  exact mem_iUnion.mpr ⟨s, fun i ↦ ⟨b i, hb i⟩, rfl⟩

/-- Countable products preserve σ-locally finite k-networks. -/
theorem SigmaLocallyFiniteKNetwork.pi [∀ i, SigmaLocallyFiniteKNetwork (X i)] :
    SigmaLocallyFiniteKNetwork (∀ i, X i) := by
  choose B hn hl using fun i ↦ out (X := X i)
  obtain ⟨D, hd, hf⟩ := cylinder_layers hl
  exact ⟨D, isKNetwork_cylinders hn hd (countable_hits_of_layers hf), hf⟩

/-- Countable products preserve σ-locally finite networks. -/
theorem SigmaLocallyFiniteNetwork.pi [∀ i, SigmaLocallyFiniteNetwork (X i)] :
    SigmaLocallyFiniteNetwork (∀ i, X i) := by
  choose B hn hl using fun i ↦ out (X := X i)
  obtain ⟨D, hd, hf⟩ := cylinder_layers hl
  refine ⟨D, ?_, hf⟩
  intro x U ho hx
  obtain ⟨s, V, hv, hs⟩ := isOpen_pi_iff.mp ho x hx
  choose b hb hm hsub using fun i : s ↦ hn i.val (x i.val) (V i.val)
    (hv i.val i.property).1 (hv i.val i.property).2
  refine ⟨_, hd s b hb, mem_iInter.mpr hm, fun z hz ↦ hs fun i hi ↦ ?_⟩
  exact hsub ⟨i, hi⟩ (mem_iInter.mp hz ⟨i, hi⟩)

end Product

variable {X : Type*} [TopologicalSpace X]

private theorem isInducing_diagonal : IsInducing (fun x : X ↦ fun _ : ℕ ↦ x) :=
  IsInducing.of_comp (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) .id

/-- A countable power of a space with a countable k-network has a countable k-network. -/
theorem CountableKNetwork.countablePower [CountableKNetwork X] : CountableKNetwork (ℕ → X) :=
  CountableKNetwork.pi

/-- A countable power has a σ-locally finite k-network exactly when its factor does. -/
theorem SigmaLocallyFiniteKNetwork.power_iff :
    SigmaLocallyFiniteKNetwork (ℕ → X) ↔ SigmaLocallyFiniteKNetwork X :=
  ⟨fun _ ↦ of_isInducing isInducing_diagonal, fun _ ↦ SigmaLocallyFiniteKNetwork.pi⟩

/-- A countable power has a σ-locally finite network exactly when its factor does. -/
theorem SigmaLocallyFiniteNetwork.power_iff :
    SigmaLocallyFiniteNetwork (ℕ → X) ↔ SigmaLocallyFiniteNetwork X :=
  ⟨fun _ ↦ of_isInducing isInducing_diagonal, fun _ ↦ SigmaLocallyFiniteNetwork.pi⟩

end TopologyByExample
