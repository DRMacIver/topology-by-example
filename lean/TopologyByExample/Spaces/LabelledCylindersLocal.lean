/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LabelledCylinders
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CompactOuterCharacter
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Closed discrete subsets in every open set

After an arbitrary given prefix append a constant word. The resulting words form a
large closed discrete set. Binary words on two letters give an embedded Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace PiNat
open Cardinal hiding univ

namespace TopologyByExample.LabelledCylinders

variable {ι : Type} [Infinite ι]

open Space

/-- The word determined by a given prefix followed by a single repeated letter. -/
def repeatAfter (d : Word ι) (m : ℕ) (a : Letter ι) : Space ι :=
  ordinary fun i ↦ if i < m then d i else a

/-- The appended letter can be recovered at the end of the prefix. -/
theorem repeatAfter_injective (d : Word ι) (m : ℕ) : Injective (repeatAfter d m) := by
  intro a b h
  simpa only [lt_self_iff_false, ite_false] using congrFun (ordinary.inj h) m

/-- For fixed prefix, each point has a neighbourhood meeting at most one of the words. -/
theorem repeatAfter_no_accPt (d : Word ι) (m : ℕ) (x : Space ι) :
    ¬ AccPt x (𝓟 (range (repeatAfter d m))) := by
  intro hx
  have hex : ∃ (U : Set (Space ι)) (_ : U ∈ 𝓝 x) (a : Letter ι),
      ∀ b, repeatAfter d m b ∈ U → b = a := by
    cases x with
    | ordinary e =>
      refine ⟨_, (isOpen_basic _ _).mem_nhds (self_mem_basic (ordinary e) (m + 1)), e m,
        fun b hb ↦ ?_⟩
      simpa only [lt_self_iff_false, ite_false] using hb m (Nat.lt_succ_self _)
    | added r =>
      rcases lt_or_ge r.val.split m with h | h
      · obtain ⟨k, hk⟩ := r.val.avoids d
        refine ⟨_, (isOpen_basic _ _).mem_nhds (self_mem_basic (added r) k), default,
          fun b hb ↦ ?_⟩
        exact (disjoint_left.mp hk hb (fun i hi ↦ ite_eq_left (hi.trans_le h))).elim
      · refine ⟨_, (isOpen_basic _ _).mem_nhds (self_mem_basic (added r) 0), label ι r.val, ?_⟩
        rintro b ⟨j, _, hj⟩
        simpa only [ite_eq_right (not_lt.mpr (h.trans (r.val.lt_len j).le))] using Row.letter_eq hj
  obtain ⟨U, hU, a, ha⟩ := hex
  obtain ⟨_, ⟨hb, b, rfl⟩, hne⟩ := accPt_iff_nhds.mp hx U hU
  have hne' : x ≠ repeatAfter d m a := by rwa [ha _ hb, Ne, eq_comm] at hne
  obtain ⟨_, ⟨⟨hc, hc'⟩, c, rfl⟩, _⟩ := accPt_iff_nhds.mp hx _
    (inter_mem hU (compl_singleton_mem_nhds_iff.mpr hne'))
  exact hc' (congrArg (repeatAfter d m) (ha _ hc))

/-- Every nonempty open set contains a set closed and discrete in the whole space
and of the same cardinality as the space. -/
theorem local_extent {U : Set (Space ι)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ S ⊆ U, IsClosed S ∧ IsDiscrete S ∧ #S = #(Space ι) := by
  obtain ⟨d, hd⟩ := (denseEmbedding (ι := ι)).2.exists_mem_open ho hu
  obtain ⟨m, hm⟩ := mem_nhds_iff.mp (ho.mem_nhds hd)
  have h : IsClosed (range (repeatAfter d m)) ∧ IsDiscrete (range (repeatAfter d m)) :=
    isClosed_and_discrete_iff.mpr fun x ↦
      disjoint_iff.mpr (not_neBot.mp (repeatAfter_no_accPt d m x))
  refine ⟨_, ?_, h.1, h.2, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact hm (fun _ hi ↦ ite_eq_left hi)
  · rw [mk_range_eq _ (repeatAfter_injective d m), mk_space]

/-- There is a closed discrete subset of cardinality at least continuum. -/
theorem closedDiscreteContinuum :
    ∃ S : Set (Space ι), IsClosed S ∧ IsDiscrete S ∧ 𝔠 ≤ #S := by
  obtain ⟨S, _, hc, hd, he⟩ := local_extent (ι := ι) isOpen_univ univ_nonempty
  refine ⟨S, hc, hd, ?_⟩
  rw [he, mk_space]
  exact continuum_le_letter ι

/-- No set with nonempty interior is Lindelöf. -/
theorem not_lindelof_of_interior {U : Set (Space ι)} (hu : (interior U).Nonempty) :
    ¬ IsLindelof U := by
  intro hl
  obtain ⟨S, hs, hc, hd, he⟩ := local_extent isOpen_interior hu
  have h := hl.inter_right hc
  rw [inter_eq_self_of_subset_right (hs.trans interior_subset)] at h
  have hle := le_aleph0_iff_set_countable.mpr (h.countable_of_isDiscrete hd)
  rw [he, mk_space] at hle
  exact aleph0_lt_mk.not_ge hle

/-- No point has a Lindelöf neighbourhood. -/
theorem not_locallyLindelofSpace : ¬ LocallyLindelofSpace (Space ι) := by
  intro h
  obtain ⟨S, hs, hc⟩ := h.out (ordinary default)
  exact not_lindelof_of_interior ⟨_, mem_interior_iff_mem_nhds.mpr hs⟩ hc

/-- A compact set cannot have nonempty interior. -/
theorem nowhereLocallyCompactSpace : NowhereLocallyCompactSpace (Space ι) := by
  exact ⟨fun _ hs ↦ not_nonempty_iff_eq_empty.mp fun h ↦ not_lindelof_of_interior h hs.isLindelof⟩

/-- A singleton has a countable family of basic neighbourhoods. -/
theorem hasCompactSetOfCountableCharacter : HasCompactSetOfCountableCharacter (Space ι) := by
  let x : Space ι := ordinary default
  refine ⟨{x}, singleton_nonempty _, isCompact_singleton, ?_⟩
  rw [nhdsSet_singleton]
  have h : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (basic x) := by
    constructor
    intro U
    rw [mem_nhds_iff]
    simp only [true_and]
  exact h.isCountablyGenerated

/-- Two distinct letters give a copy of Cantor space. -/
theorem containsCantorSet : ContainsCantorSet (Space ι) := by
  obtain ⟨a, b, hab⟩ := exists_pair_ne (Letter ι)
  let f : Bool → Letter ι := fun t ↦ if t then a else b
  have hi : Injective f := by
    intro x y h
    cases x <;> cases y <;> simp [f, hab, hab.symm] at *
  have hc : Continuous f := continuous_of_discreteTopology
  have hf := (hc.isClosedEmbedding hi).isEmbedding
  exact ⟨_, (denseEmbedding (ι := ι)).1.comp (IsEmbedding.piMap (fun _ : ℕ ↦ hf))⟩

end TopologyByExample.LabelledCylinders
