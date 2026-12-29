/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FilterAttachment
import Mathlib.Topology.DiscreteSubset

/-!
# Disjoint tails on a punctured neighborhood

To use separation in first countable spaces, attach a point to each of
a family of decreasing sequences of sets. The sets need not themselves
be neighborhoods in the original space. It suffices that each sequence
eventually refines each neighborhood of its point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

variable {X I : Type}

/-- Separation of closed discrete sets in normal first countable spaces. -/
def FirstCountableCwh : Prop :=
  ∀ (X : Type) [TopologicalSpace X], NormalSpace X → T1Space X → FirstCountableTopology X →
    ∀ D : Set X, IsClosed D → IsDiscrete D → #D ≤ (ℵ₁ : Cardinal.{0}) →
      ∃ U : D → Set X, (∀ x : D, IsOpen (U x) ∧ x.val ∈ U x) ∧
        Pairwise fun x y ↦ Disjoint (U x) (U y)

open FilterAttachment

/-- The filter with base a given decreasing sequence. -/
private def tails (S : ℕ → Set X) (hs : Antitone S) : Filter X where
  sets := {U | ∃ m, S m ⊆ U}
  univ_sets := ⟨0, subset_univ _⟩
  sets_of_superset := by
    rintro U V ⟨m, hm⟩ huv
    exact ⟨m, hm.trans huv⟩
  inter_sets := by
    rintro U V ⟨m, hm⟩ ⟨n, hn⟩
    exact ⟨max m n, subset_inter ((hs (le_max_left m n)).trans hm)
      ((hs (le_max_right m n)).trans hn)⟩

private theorem normal (F : I → Filter X)
    (h : ∀ A : Set I, ∃ U V : Set X, (∀ i ∈ A, U ∈ F i) ∧
      (∀ i ∉ A, V ∈ F i) ∧ Disjoint U V) : NormalSpace (Space F) where
  normal A B hA hB hAB := by
    obtain ⟨U, V, hU, hV, hUV⟩ := h (Space.upper ⁻¹' A)
    have hopen (P Q : Set (Space F)) (W : Set X) (hQ : IsClosed Q)
        (hp : ∀ i, Space.upper i ∈ P → Space.upper i ∉ Q ∧ W ∈ F i) :
        IsOpen (P ∪ Space.lower '' {b | b ∈ W ∧ Space.lower b ∉ Q}) := by
      rintro i (hi | ⟨_, -, hi⟩)
      · obtain ⟨hiQ, hiW⟩ := hp i hi
        exact mem_of_superset (inter_mem hiW (hQ.isOpen_compl i hiQ))
          fun b hb ↦ Or.inr ⟨b, hb, rfl⟩
      · cases hi
    refine ⟨_, _, hopen A B U hB fun i hi ↦ ⟨disjoint_left.1 hAB hi, hU _ hi⟩,
      hopen B A V hA fun i hi ↦ ⟨disjoint_right.1 hAB hi, hV _ (disjoint_right.1 hAB hi)⟩,
      subset_union_left, subset_union_left, disjoint_left.2 ?_⟩
    rintro x (hx | ⟨b, ⟨hb, hbB⟩, rfl⟩) (hx' | ⟨c, ⟨hc, hcA⟩, he⟩)
    · exact disjoint_left.1 hAB hx hx'
    · exact hcA (he ▸ hx)
    · exact hbB hx'
    · cases he
      exact disjoint_left.1 hUV hb hc

/-- Decreasing tails which eventually omit each point can be made
pairwise disjoint once they separate every binary partition. -/
theorem FirstCountableCwh.select_tails (hF : FirstCountableCwh) (hc : #I ≤ ℵ₁)
    (T : I → ℕ → Set X) (hm : ∀ i, Antitone (T i)) (he : ∀ i x, ∃ n, x ∉ T i n)
    (hs : ∀ A : Set I, ∃ U V : Set X, (∀ i ∈ A, ∃ m, T i m ⊆ U) ∧
      (∀ i ∉ A, ∃ m, T i m ⊆ V) ∧ Disjoint U V) :
    ∃ p : I → ℕ, Pairwise fun i j ↦ Disjoint (T i (p i)) (T j (p j)) := by
  let F : I → Filter X := fun i ↦ tails (T i) (hm i)
  have h₁ : T1Space (Space F) := by
    constructor
    rintro (b | i)
    · rw [← isOpen_compl_iff]
      intro i _
      obtain ⟨n, hn⟩ := he i b
      exact ⟨n, fun x hx he ↦ hn ((Space.lower.inj he) ▸ hx)⟩
    · rw [← image_singleton]
      exact isClosed_upper F {i}
  have hfirst : FirstCountableTopology (Space F) := by
    constructor
    rintro (b | i)
    · rw [isOpen_singleton_iff_nhds_eq_pure _ |>.1 (isOpen_singleton_lower _ b)]
      infer_instance
    · have hb : (𝓝 (Space.upper i : Space F)).HasBasis (fun _ : ℕ ↦ True)
          fun n ↦ basic F i (T i n) := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
        · obtain ⟨U, hUs, hU, hiU⟩ := mem_nhds_iff.1 hs
          obtain ⟨n, hn⟩ := hU i hiU
          refine ⟨n, trivial, Subset.trans ?_ hUs⟩
          rintro _ (⟨_, hm, rfl⟩ | rfl)
          · exact hn hm
          · exact hiU
        · rintro ⟨n, -, hn⟩
          exact mem_of_superset ((isOpen_basic F i ⟨n, Subset.rfl⟩).mem_nhds (Or.inr rfl)) hn
      exact hb.isCountablyGenerated
  have hn : NormalSpace (Space F) := normal F hs
  let up : I → Space F := Space.upper
  have hup : Function.Injective up := fun _ _ he ↦ Space.upper.inj he
  have hcl (s : Set I) : IsClosed (up '' s) := isClosed_upper F s
  have hD : IsDiscrete (range up) := by
    refine ⟨discreteTopology_iff_forall_isClosed.2 fun s ↦ ?_⟩
    have hs : s = Subtype.val ⁻¹' (up '' (up ⁻¹' (Subtype.val '' s))) := by
      ext ⟨_, i, rfl⟩
      constructor
      · exact fun hi ↦ ⟨i, ⟨_, hi, rfl⟩, rfl⟩
      · rintro ⟨i', ⟨x, hx, hxi⟩, he⟩
        exact (Subtype.ext (hxi.trans he) : x = ⟨up i, _⟩) ▸ hx
    rw [hs]
    exact (hcl _).preimage continuous_subtypeVal
  obtain ⟨U, hU, hdis⟩ := hF (Space F) hn h₁ hfirst (range up)
    (image_univ ▸ hcl univ) hD (mk_range_le.trans hc)
  let e (i : I) : range up := ⟨up i, mem_range_self _⟩
  have hsub (i : I) : ∃ m, T i m ⊆ Space.lower ⁻¹' U (e i) :=
    (hU (e i)).1 i (hU (e i)).2
  choose p hp using hsub
  exact ⟨p, fun i j hij ↦
    ((hdis (show e i ≠ e j from fun he ↦ hij (hup (congrArg Subtype.val he)))).preimage
      Space.lower).mono (hp i) (hp j)⟩

variable [TopologicalSpace X] {d : I → X}

/-- A decreasing family of sets, excluding the tip, that eventually lies in every
neighborhood of the tip. -/
structure Test (x : X) where
  /-- The successive tails omitting the distinguished point. -/
  sets : ℕ → Set X
  mono : Antitone sets
  away : ∀ m, x ∉ sets m
  small : ∀ U ∈ 𝓝 x, ∃ m, sets m ⊆ U

/-- A simultaneous cutoff making the chosen tails disjoint. -/
theorem FirstCountableCwh.select (hF : FirstCountableCwh)
    [NormalSpace X] [T1Space X] (hc : #I ≤ ℵ₁) (hd : ∀ A, IsClosed (d '' A))
    (hi : Function.Injective d) (T : ∀ i, Test (d i)) :
    ∃ p : I → ℕ, Pairwise fun i j ↦ Disjoint ((T i).sets (p i)) ((T j).sets (p j)) := by
  apply hF.select_tails hc (fun i ↦ (T i).sets) (fun i ↦ (T i).mono)
  · intro i b
    by_cases h : d i = b
    · subst b
      exact ⟨0, (T i).away 0⟩
    obtain ⟨n, hn⟩ := (T i).small _ (isClosed_singleton.isOpen_compl.mem_nhds
      (show d i ∈ ({b} : Set X)ᶜ from h))
    exact ⟨n, fun hb ↦ hn hb rfl⟩
  · intro A
    obtain ⟨U, V, hU, hV, hAU, hAV, h⟩ := normal_separation (hd A) (hd Aᶜ)
      (disjoint_image_of_injective hi disjoint_compl_right)
    exact ⟨U, V, fun i hi ↦ (T i).small U (hU.mem_nhds (hAU (mem_image_of_mem _ hi))),
      fun i hi ↦ (T i).small V (hV.mem_nhds (hAV (mem_image_of_mem _ hi))), h⟩

end TopologyByExample.CoherentNormality.Punctures
