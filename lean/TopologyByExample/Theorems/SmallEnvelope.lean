/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Homotopy.Contractible

/-!
# A compact extension tested by small sets

The old copy is open. On the remainder one can test whether an ultrafilter
contains a particular countable closed discrete set. The tip belongs to
all the negative tests. Avoiding countable compact sets gives further open
neighbourhoods of the entire remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- An extension by ultrafilters and a further point. -/
inductive SmallEnvelope (X : Type)
  | old (x : X)
  | added (u : Ultrafilter X)
  | tip

namespace SmallEnvelope

variable {X : Type} {A B : Set X}

/-- The added ultrafilters containing a given set. -/
def hat (A : Set X) : Set (SmallEnvelope X) := added '' {u | A ∈ u}

@[simp] theorem added_mem_hat {u : Ultrafilter X} : added u ∈ hat A ↔ A ∈ u := by
  simp [hat]

@[simp] theorem old_notMem_hat (x : X) : old x ∉ hat A := by simp [hat]

@[simp] theorem tip_notMem_hat : tip ∉ hat A := by simp [hat]

/-- Exclude a set and all added ultrafilters containing it. -/
def minus (A : Set X) := (old '' A ∪ hat A)ᶜ

/-- Adjoin the ultrafilters containing a set to a neighbourhood of that set. -/
def plus (A U : Set X) := old '' U ∪ hat A

/-- All the added points, including the tip. -/
def rest (X : Type) : Set (SmallEnvelope X) := (range old)ᶜ

variable [TopologicalSpace X]

/-- A countable set all of whose subsets are closed in the ambient space. -/
def Small (A : Set X) : Prop := A.Countable ∧ ∀ B ⊆ A, IsClosed B

theorem Small.closed (h : Small A) : IsClosed A := h.2 A Subset.rfl

theorem Small.subset (h : Small A) (k : B ⊆ A) : Small B :=
  ⟨h.1.mono k, fun _ hs ↦ h.2 _ (hs.trans k)⟩

theorem Small.union (h : Small A) (k : Small B) : Small (A ∪ B) := by
  refine ⟨h.1.union k.1, fun C hc ↦ ?_⟩
  have he : C = (C ∩ A) ∪ (C ∩ B) := by grind
  rw [he]
  exact (h.2 _ inter_subset_right).union (k.2 _ inter_subset_right)

theorem Small.empty : Small (∅ : Set X) := by
  refine ⟨countable_empty, fun B hb ↦ ?_⟩
  rw [subset_empty_iff.mp hb]
  exact isClosed_empty

/-- The four types of subbasic opens. -/
inductive Subbasic : Set (SmallEnvelope X) → Prop
  | orig (U : Set X) (ho : IsOpen U) : Subbasic (old '' U)
  | avoid (K : Set X) (hk : IsCompact K) (hc : K.Countable) : Subbasic (old '' K)ᶜ
  | neg (A : Set X) (ha : Small A) : Subbasic (minus A)
  | pos (A : Set X) (ha : Small A) (U : Set X) (ho : IsOpen U) (hsub : A ⊆ U) :
      Subbasic (plus A U)

instance : TopologicalSpace (SmallEnvelope X) := generateFrom {s | Subbasic s}

theorem subbasic_open {U : Set (SmallEnvelope X)} (h : Subbasic U) : IsOpen U :=
  isOpen_generateFrom_of_mem h

theorem continuous_added : Continuous (added : Ultrafilter X → SmallEnvelope X) := by
  apply (continuous_generateFrom_iff (b := {s : Set (SmallEnvelope X) | Subbasic s})).mpr
  intro S hS
  change Subbasic S at hS
  cases hS with
  | orig U _ => simp [preimage]
  | avoid K _ _ => simp [preimage]
  | neg A _ =>
    simpa [minus, preimage, compl_ofPred] using (ultrafilter_isClosed_basic A).isOpen_compl
  | pos A _ U _ _ => simpa [plus, preimage] using ultrafilter_isOpen_basic A

theorem compact_hat (A : Set X) : IsCompact (hat A) :=
  (ultrafilter_isClosed_basic A).isCompact.image continuous_added

theorem compact_rest : IsCompact (rest X) := by
  have he : rest X = insert tip (range added) := by
    ext z
    cases z <;> simp [rest]
  rw [he]
  exact (isCompact_range continuous_added).insert _

variable [T2Space X]

/-- The original copy embeds as an open subspace. -/
theorem old_embedding : IsOpenEmbedding (old : X → SmallEnvelope X) := by
  have hi : Function.Injective (old : X → SmallEnvelope X) := fun _ _ ↦ old.inj
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ hi fun U ho ↦
    subbasic_open (.orig U ho)
  apply (continuous_generateFrom_iff (b := {s : Set (SmallEnvelope X) | Subbasic s})).mpr
  intro S hS
  change Subbasic S at hS
  cases hS with
  | orig U ho => rwa [preimage_image_eq _ hi]
  | avoid K hk _ =>
    rw [preimage_compl, preimage_image_eq _ hi]
    exact hk.isClosed.isOpen_compl
  | neg A ha =>
    rw [minus, preimage_compl, preimage_union, preimage_image_eq _ hi]
    have he : old ⁻¹' hat A = ∅ := by simp [preimage]
    rw [he, union_empty]
    exact ha.closed.isOpen_compl
  | pos A _ U ho _ => simpa [plus, preimage] using ho

/-- An ultrafilter escaping the remainder and all countable compact subsets
of the old copy converges to the added point representing its restriction. -/
theorem compact : CompactSpace (SmallEnvelope X) := by
  refine ⟨isCompact_iff_ultrafilter_le_nhds'.mpr fun u _ ↦ ?_⟩
  by_cases hr : rest X ∈ u
  · obtain ⟨z, -, hz⟩ := isCompact_iff_ultrafilter_le_nhds'.mp compact_rest u hr
    exact ⟨z, mem_univ _, hz⟩
  by_cases hk : ∃ K : Set X, IsCompact K ∧ K.Countable ∧ old '' K ∈ u
  · obtain ⟨K, hK, -, hm⟩ := hk
    obtain ⟨z, -, hz⟩ := isCompact_iff_ultrafilter_le_nhds'.mp
      (hK.image old_embedding.continuous) u hm
    exact ⟨z, mem_univ _, hz⟩
  have h : range (old : X → SmallEnvelope X) ∈ u := by
    simpa [rest, Ultrafilter.compl_mem_iff_notMem] using hr
  let v := u.comap old_embedding.injective h
  refine ⟨added v, mem_univ _, ?_⟩
  rw [nhds_generateFrom]
  refine le_iInf₂ fun S hS ↦ le_principal_iff.mpr ?_
  obtain ⟨hz, hS⟩ := hS
  change Subbasic S at hS
  cases hS with
  | orig U _ => simp at hz
  | avoid K hK hc => exact Ultrafilter.compl_mem_iff_notMem.mpr fun hm ↦ hk ⟨K, hK, hc, hm⟩
  | neg A _ =>
    have ha : A ∉ v := fun ha ↦ hz (Or.inr (added_mem_hat.mpr ha))
    have hm : old '' Aᶜ ∈ u := (u.mem_comap old_embedding.injective h).mp
      (Ultrafilter.compl_mem_iff_notMem.mpr ha)
    refine mem_of_superset hm (image_subset_iff.mpr fun x hx ↦ ?_)
    simpa [minus] using hx
  | pos A _ U _ hsub =>
    have ha : A ∈ v := by simpa [plus] using hz
    have hm : old '' A ∈ u := (u.mem_comap old_embedding.injective h).mp ha
    exact mem_of_superset hm ((image_mono hsub).trans subset_union_left)

end SmallEnvelope

end TopologyByExample
