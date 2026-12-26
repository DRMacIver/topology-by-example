/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConvergentCompacta.Traces
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Constructions

/-!
# Clustering families of finite sets of traces

A *label* is an infinite sequence of bits. A labelled set `B` consists of pairs `(u, a)`, where `u`
is a finite sequence of bits, and the section of `B` at the label `z` consists of the `a` such that
`(u, a) ∈ B` for some initial part `u` of `z`. The sections of labelled sets are the families of
sets for which membership is an open condition on the label.

A set of finite sets of points *clusters* for the sets `w H` if for each `H` it has a member outside
`w H`. Let `𝓜` be a class of labelled sets of finite sets of points. It is *good* for a set of hit
points if each section of a member of `𝓜` at an admissible label which clusters has a member which
consists of hit points.

We use this for the traces at a branch. The index `H` ranges over the finite sets of ordinals below
`δ`, the set `w H` consists of the traces that meet `H`, and the hit points are the traces that hit
`δ`. If a good class contains the final segments of a sequence of traces, then some countable
ordinal belongs to infinitely many of its terms. Two facts are used for sets of traces in
extensions. Whether a trace hits `δ` depends on finitely many elements, and a notion of possibility
for finite sequences of traces has a sequence each neighbourhood of which is possible.

* `sect`, `isOpen_sect`, `sect_stems`: sections of labelled sets;
* `Clusters`, `GoodClass`: clustering and good classes;
* `exists_infinite_of_goodClass`, `noVanishingTraces_of_goodClass`: sequences of traces;
* `Hits.exists_finset`: hitting is seen from a finite set;
* `exists_limit_traces`: compactness for finite sequences of traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.GoodnessModels

/-! ### Labels -/

/-- A label is an infinite sequence of bits. -/
abbrev Label := ℕ → Bool

/-- The initial part of length `k` of a label. -/
def start (z : Label) (k : ℕ) : List Bool := (List.range k).map z

theorem start_eq_iff {z z' : Label} {k : ℕ} : start z k = start z' k ↔ ∀ m < k, z m = z' m := by
  simp [start]

variable {α : Type*}

/-- The section of a labelled set at a label. -/
def sect (B : Set (List Bool × α)) (z : Label) : Set α := {a | ∃ k, (start z k, a) ∈ B}

/-- Membership in a section is an open condition on the label. -/
theorem isOpen_sect (B : Set (List Bool × α)) (a : α) : IsOpen {z | a ∈ sect B z} := by
  have h (k : ℕ) : Continuous fun z : Label ↦ fun m : Fin k ↦ z m :=
    continuous_pi fun m ↦ continuous_apply _
  have h1 : {z | a ∈ sect B z} = ⋃ k, (fun z : Label ↦ fun m : Fin k ↦ z m) ⁻¹'
      {t | ∃ z, (start z k, a) ∈ B ∧ ∀ m : Fin k, z m = t m} := by
    ext z
    simp only [sect, mem_ofPred_eq, mem_iUnion, mem_preimage]
    refine exists_congr fun k ↦ ⟨fun h ↦ ⟨z, h, fun _ ↦ rfl⟩, fun ⟨z', h, h2⟩ ↦ ?_⟩
    rwa [start_eq_iff.mpr fun m hm ↦ (h2 ⟨m, hm⟩).symm]
  rw [h1]
  exact isOpen_iUnion fun k ↦ (isOpen_discrete _).preimage (h k)

/-- The labelled set given by a family of sets: an initial part has `a` if `a` belongs to the sets
at all labels which extend it. -/
def stems (B : Label → Set α) : Set (List Bool × α) :=
  {q | ∀ z, start z q.1.length = q.1 → q.2 ∈ B z}

/-- A family of sets is given by a labelled set if membership is an open condition. -/
theorem sect_stems {B : Label → Set α} (h : ∀ a, IsOpen {z | a ∈ B z}) (z : Label) :
    sect (stems B) z = B z := by
  ext a
  constructor
  · rintro ⟨k, hk⟩
    exact hk z (by simp [start])
  · intro ha
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp (h a) z ha
    refine ⟨I.sup id + 1, fun z' hz' ↦ hI fun m hm ↦ ?_⟩
    have h1 : m < I.sup id + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hm)
    have h2 : start z' (I.sup id + 1) = start z (I.sup id + 1) := by
      simpa [start] using hz'
    rw [start_eq_iff.mp h2 m h1]
    exact (hu m hm).2

/-! ### Good classes -/

variable {ι P : Type*}

/-- For each index `H` some member of `C` is outside `w H`. -/
def Clusters (w : ι → Set P) (C : Set (Finset P)) : Prop := ∀ H, ∃ Y ∈ C, ∀ y ∈ Y, y ∉ w H

/-- Each clustering section of a member of `𝓜`, at a label in `Z`, has a member which consists
of hit points. -/
def GoodClass (Z : Set Label) (𝓜 : Set (Set (List Bool × Finset P))) (w : ι → Set P)
    (hit : Set P) : Prop :=
  ∀ B ∈ 𝓜, ∀ z ∈ Z, Clusters w (sect B z) → ∃ Y ∈ sect B z, ∀ y ∈ Y, y ∈ hit

/-- The labelled set, without conditions on the label, of the terms of a sequence after `m`. -/
def tail (W : ℕ → P) (m : ℕ) : Set (List Bool × Finset P) := {q | ∃ j > m, q.2 = {W j}}

theorem mem_sect_tail {W : ℕ → P} {m : ℕ} {z : Label} {Y : Finset P} :
    Y ∈ sect (tail W m) z ↔ ∃ j > m, Y = {W j} := by
  simp [sect, tail]

/-! ### Traces -/

section Traces

open IndependentSplitting

variable {Ω : Type*} {r : Ω → Ω → Prop} {i : Ω → Ω → ℕ} {h : Ω → ℕ → Prop} {δ : Ω}

/-- The sets of ordinals which meet the finite set `H` of elements below `δ`. -/
def meeting (r : Ω → Ω → Prop) (δ : Ω) (H : {H : Finset Ω // ∀ η ∈ H, r η δ}) : Set (Set Ω) :=
  {W | ∃ η ∈ H.val, η ∈ W}

/-- If a good class contains the final segments of a sequence of traces, then some element belongs
to infinitely many of its terms. -/
theorem exists_infinite_of_goodClass {O : Set Ω} (hδ : δ ∈ O) {Z : Set Label} (hZ : Z.Nonempty)
    {𝓜 : Set (Set (List Bool × Finset (Set Ω)))}
    (hgood : GoodClass Z 𝓜 (meeting r δ) {W | Hits r i h W δ}) {W : ℕ → Set Ω}
    (hW : ∀ j, IsTrace O r i h (W j)) (hM : ∀ m, tail W m ∈ 𝓜) :
    ∃ γ, {j | γ ∈ W j}.Infinite := by
  obtain ⟨z, hz⟩ := hZ
  by_contra! hno
  replace hno (γ : Ω) : {j | γ ∈ W j}.Finite := by simpa using hno γ
  refine (hno δ).not_infinite (infinite_of_not_bddAbove fun ⟨m, hm⟩ ↦ ?_)
  obtain ⟨Y, hY, hhit⟩ := hgood _ (hM m) z hz fun H ↦ by
    obtain ⟨n, hn⟩ := (H.val.finite_toSet.biUnion fun η _ ↦ hno η).bddAbove
    refine ⟨{W (max m n + 1)}, mem_sect_tail.mpr ⟨_, by omega, rfl⟩, fun y hy ↦ ?_⟩
    rw [Finset.mem_singleton.mp hy]
    rintro ⟨η, hη, h1⟩
    have h2 : max m n + 1 ≤ n := hn (mem_biUnion (x := η) hη h1)
    omega
  obtain ⟨j, hj, rfl⟩ := mem_sect_tail.mp hY
  exact absurd (hm ((hW j).mem_of_hits δ hδ (hhit _ (Finset.mem_singleton_self _)))) (by omega)

/-- It is enough to have, for each sequence of nonempty traces, a countable ordinal and a good class
which contains the final segments of the sequence. -/
theorem noVanishingTraces_of_goodClass {i : OrdinalCombinatorics.OmegaOne →
      OrdinalCombinatorics.OmegaOne → ℕ} {h : OrdinalCombinatorics.OmegaOne → ℕ → Prop}
    (H : ∀ W : ℕ → Set OrdinalCombinatorics.OmegaOne, (∀ j, (W j).Nonempty) →
      (∀ j, IsTrace univ (· < ·) i h (W j)) → ∃ (δ : OrdinalCombinatorics.OmegaOne)
        (Z : Set Label) (𝓜 : Set (Set (List Bool × Finset (Set OrdinalCombinatorics.OmegaOne)))),
        Z.Nonempty ∧ (∀ m, tail W m ∈ 𝓜) ∧
          GoodClass Z 𝓜 (meeting (· < ·) δ) {W | Hits (· < ·) i h W δ}) :
    NoVanishingTraces i h := fun W h1 h2 ↦
  let ⟨δ, _, _, hZ, hM, hgood⟩ := H W h1 h2
  exists_infinite_of_goodClass (mem_univ δ) hZ hgood h2 hM

/-- If `W` hits `δ`, then this is seen from finitely many elements below `δ`. -/
theorem Hits.exists_finset (hi : InjOn (i δ) {η | r η δ}) {W : Set Ω} (hW : Hits r i h W δ) :
    ∃ K : Finset Ω, (∀ η ∈ K, r η δ) ∧
      ∀ W' : Set Ω, (∀ η ∈ K, η ∈ W' ↔ η ∈ W) → Hits r i h W' δ := by
  obtain ⟨η, hη, h1, h2, h3⟩ := hW
  have hfin : {ζ | r ζ δ ∧ i δ ζ ≤ i δ η}.Finite :=
    Finite.of_finite_image ((finite_Iic (i δ η)).subset (image_subset_iff.mpr fun ζ hζ ↦ hζ.2))
      (hi.mono fun ζ hζ ↦ hζ.1)
  refine ⟨hfin.toFinset, fun ζ hζ ↦ (hfin.mem_toFinset.mp hζ).1, fun W' hW' ↦
    ⟨η, (hW' η (hfin.mem_toFinset.mpr ⟨h1, le_rfl⟩)).mpr hη, h1, h2, fun ζ hζ hr ↦ ?_⟩⟩
  by_contra! hlt
  exact (h3 ζ ((hW' ζ (hfin.mem_toFinset.mpr ⟨hr, hlt.le⟩)).mp hζ) hr).not_gt hlt

/-- Let some sets of finite sequences of traces be possible, such that a possible set cannot be
covered by two impossible ones. If the sequences of traces which meet `E` and miss `H` are possible,
where `E` is finite, then there is such a sequence each neighbourhood of which is possible. -/
theorem exists_limit_traces {O : Set Ω} (hfin : FiniteToOne O r i) {κ : Type*} [Finite κ]
    {Poss : Set (κ → Set Ω) → Prop} (hempty : ¬Poss ∅)
    (hmono : ∀ S T : Set (κ → Set Ω), S ⊆ T → Poss S → Poss T)
    (hunion : ∀ S T : Set (κ → Set Ω), Poss (S ∪ T) → Poss S ∨ Poss T) {E : Set Ω} {H : Set Ω}
    (hE : E.Finite) {C : Set (κ → Set Ω)} (hC : C = {Y | ∀ a, IsTrace O r i h (Y a) ∧
      (∃ η ∈ E, η ∈ Y a) ∧ ∀ η ∈ H, η ∉ Y a}) (hposs : Poss C) :
    ∃ Y ∈ C, ∀ K : Finset Ω, Poss {Y' ∈ C | ∀ a, ∀ η ∈ K, η ∈ Y' a ↔ η ∈ Y a} := by
  let F : Filter (κ → Set Ω) :=
    { sets := {S | ¬Poss (C \ S)}
      univ_sets := by simpa using hempty
      sets_of_superset := fun hS hST h ↦ hS (hmono _ _ (sdiff_subset_sdiff_right hST) h)
      inter_sets := fun {S T} hS hT h ↦ by
        rw [sdiff_inter] at h
        exact (hunion _ _ h).elim hS hT }
  have hF : F.NeBot := neBot_iff.mpr fun hF ↦ by
    have h0 : (∅ : Set (κ → Set Ω)) ∈ F := hF ▸ mem_bot
    exact h0 (by simpa using hposs)
  let U : Ultrafilter (κ → Set Ω) := .of F
  have hUC : C ∈ U := Ultrafilter.of_le F (show ¬Poss (C \ C) by simpa using hempty)
  have hUP {S : Set (κ → Set Ω)} (hS : S ∈ U) : Poss (C ∩ S) := by
    by_contra hn
    have h1 : Sᶜ ∈ F := show ¬Poss (C \ Sᶜ) by rwa [sdiff_compl]
    exact Ultrafilter.compl_notMem_iff.mpr hS (Ultrafilter.of_le F h1)
  have hUC' : ∀ᶠ Y in U, Y ∈ C := hUC
  let Y (a : κ) : Set Ω := limitSet U fun Y' ↦ Y' a
  refine ⟨Y, ?_, fun K ↦ ?_⟩
  · rw [hC]
    refine fun a ↦ ⟨isTrace_limitSet hfin (hUC'.mono fun Y' hY' ↦ ?_), ?_, fun η hη h1 ↦ ?_⟩
    · rw [hC] at hY'
      exact (hY' a).1
    · have h1 : ∀ᶠ Y' : κ → Set Ω in U, ∃ η ∈ E, η ∈ Y' a := hUC'.mono fun Y' hY' ↦ by
        rw [hC] at hY'
        exact (hY' a).2.1
      exact (Ultrafilter.eventually_exists_mem_iff hE).mp h1
    · obtain ⟨Y', h2, h3⟩ := (h1.and hUC').exists
      rw [hC] at h3
      exact (h3 a).2.2 η hη h2
  · refine hmono _ _ ?_ (hUP (S := {Y' | ∀ a, ∀ η ∈ K, η ∈ Y' a ↔ η ∈ Y a}) ?_)
    · exact fun Y' hY' ↦ hY'
    · refine eventually_all.mpr fun a ↦ (eventually_all_finset K).mpr fun η _ ↦ ?_
      by_cases h1 : η ∈ Y a
      · exact Eventually.mono h1 fun Y' h2 ↦ iff_of_true h2 h1
      · exact (Ultrafilter.eventually_not.mpr h1).mono fun Y' h2 ↦ iff_of_false h2 h1

end Traces

end TopologyByExample.GoodnessModels
