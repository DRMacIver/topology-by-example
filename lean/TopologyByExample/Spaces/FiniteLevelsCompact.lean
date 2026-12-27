/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsPoint
public import Mathlib.Topology.Compactness.Compact

/-!
# Compact clopen stars and maximal layers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type} {k n : ℕ}

/-- The lower bound causes no loss of compactness in a star that
already specifies enough positive bits. -/
theorem compact_star (s : Finset D) (hs : k ≤ s.card) :
    IsCompact (star s : Set (Point D k n)) := by
  rw [embedding.isCompact_iff]
  apply IsClosed.isCompact
  rw [← closure_subset_iff_isClosed]
  intro f hf
  let A := {i | f i = true}
  have hb (t : Finset D) (ht : (↑t : Set D) ⊆ A) : t.card ≤ n := by
    have ho : IsOpen (⋂ i ∈ t, (fun y : D → Bool ↦ y i) ⁻¹' {true}) :=
      isOpen_biInter_finset fun i _ ↦
        (isOpen_discrete _).preimage (continuous_apply i)
    obtain ⟨_, hy, x, _, rfl⟩ := mem_closure_iff.mp hf _ ho
      (mem_iInter₂.mpr fun _ hi ↦ ht hi)
    exact (Finset.card_le_card (show t ⊆ x.val from
      fun i hi ↦ code_true.mp (mem_iInter₂.mp hy i hi))).trans x.upper
  have ha : A.Finite := by
    by_contra hi
    obtain ⟨t, ht, he⟩ := Set.Infinite.exists_subset_card_eq hi (n + 1)
    exact (Nat.not_succ_le_self _) (he ▸ hb t ht)
  obtain ⟨t, ht⟩ := ha.exists_finset_coe
  have hst : s ⊆ t := by
    intro i hi
    have hc : IsClosed ((fun y : D → Bool ↦ y i) ⁻¹' {true}) :=
      isClosed_singleton.preimage (continuous_apply i)
    have hsub : code '' (star s : Set (Point D k n)) ⊆
        (fun y : D → Bool ↦ y i) ⁻¹' {true} := by
      rintro _ ⟨x, hx, rfl⟩
      exact code_true.mpr (hx hi)
    change i ∈ (↑t : Set D)
    rw [ht]
    exact closure_minimal hsub hc hf
  refine ⟨⟨t, hs.trans (Finset.card_le_card hst), hb _ ht.subset⟩, hst, ?_⟩
  funext i
  apply Bool.eq_iff_iff.mpr
  rw [code_true]
  exact Set.ext_iff.mp ht i

instance : WeaklyLocallyCompactSpace (Point D k n) :=
  ⟨fun x ↦ ⟨star x.val, compact_star _ x.lower,
    (clopen x.val).isOpen.mem_nhds (Finset.Subset.refl _)⟩⟩

instance : CompactSpace (Point D 0 n) := by
  constructor
  have he : (univ : Set (Point D 0 n)) = star ∅ := by
    ext
    simp [star]
  rw [he]
  exact compact_star _ (Nat.zero_le _)

/-- A maximal-cardinality point is isolated in any subspace. -/
theorem isolate {S : Set (Point D k n)} {x : Point D k n} (hx : x ∈ S)
    (hm : ∀ y ∈ S, y.val.card ≤ x.val.card) :
    S ∩ star x.val = {x} := by
  ext y
  constructor
  · exact fun h ↦ (Point.ext (Finset.eq_of_subset_of_card_le h.2 (hm y h.1))).symm
  rintro rfl
  exact ⟨hx, Finset.Subset.refl _⟩

end Point

end TopologyByExample.FiniteLevels
