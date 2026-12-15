/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Paracompactness

/-!
# Separating closed discrete sets in countably paracompact spaces

In a Hausdorff countably paracompact space every countable closed discrete set is separated by
pairwise disjoint open sets. Combined with Fleissner's form of Jones's lemma
(`IsClosed.not_countablyParacompactSpace_of_continuum_le_mk`: a closed discrete subset of a
separable countably paracompact space has cardinality less than `𝔠`), this shows that under the
continuum hypothesis every closed discrete subset of a separable Hausdorff countably paracompact
space is countable and separated.

## Main statements

* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_countable`: a countable
  closed discrete set in a Hausdorff countably paracompact space is separated.
* `IsClosed.mk_lt_continuum_of_countablyParacompactSpace`: a closed discrete subset of a separable
  countably paracompact space has cardinality less than `𝔠`.
* `TopologyByExample.CountablyParacompactSpace.exists_pairwise_disjoint_of_separableSpace_of_ch`:
  under `𝔠 = ℵ₁`, every closed discrete subset of a separable Hausdorff countably paracompact space
  is separated.

## Tags

countably paracompact, collectionwise Hausdorff, closed discrete, continuum hypothesis

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

universe u

variable {X : Type u} [TopologicalSpace X]

/-- **Fleissner's lemma.** A closed discrete subset of a separable countably paracompact space has
cardinality less than `𝔠`. -/
theorem IsClosed.mk_lt_continuum_of_countablyParacompactSpace [SeparableSpace X]
    [TopologyByExample.CountablyParacompactSpace X] {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] : #s < 𝔠 :=
  lt_of_not_ge fun h ↦ hs.not_countablyParacompactSpace_of_continuum_le_mk h inferInstance

namespace TopologyByExample.CountablyParacompactSpace

/-- In a Hausdorff countably paracompact space a countable closed discrete set `s` is separated by
pairwise disjoint open sets.

Number the points of `s` injectively by `e : s → ℕ`. The closed sets `Fₙ = {z | n ≤ e z}` decrease
to the empty set, so they enlarge to decreasing open sets `Gₙ` whose closures have empty
intersection; pick `m z` with `z ∉ cl G (m z)`, so that `e z < m z`. The neighbourhood of `z` is
`G (e z)` minus `cl G (m z)`, cut down by Hausdorff separations from the finitely many `w` with
`e w < m z`. Two such neighbourhoods are disjoint: if `m z ≤ e w` the one of `w` lies in `G (m z)`,
symmetrically if `m w ≤ e z`, and otherwise the Hausdorff separations of `z` and `w` were used. -/
theorem exists_pairwise_disjoint_of_countable [T2Space X] [CountablyParacompactSpace X]
    {s : Set X} (hs : IsClosed s) [DiscreteTopology s] (hc : s.Countable) :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) := by
  classical
  have : Countable s := hc.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat s
  let F : ℕ → Set X := fun n ↦ Subtype.val '' {z : s | n ≤ e z}
  have hFc : ∀ n, IsClosed (F n) := fun n ↦ hs.isClosedMap_subtypeVal _ (isClosed_discrete _)
  have hFa : Antitone F := fun a b hab ↦ image_mono fun z hz ↦ hab.trans hz
  have hF : ⋂ n, F n = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
    obtain ⟨z, -, rfl⟩ := mem_iInter.1 hy 0
    obtain ⟨z', hz', hzz⟩ := mem_iInter.1 hy (e z + 1)
    obtain rfl := Subtype.val_injective hzz
    exact Nat.not_succ_le_self _ hz'
  obtain ⟨G, hGo, hFG, hGa, hG⟩ := exists_open_iInter_closure_eq_empty hFc hFa hF
  have hzG : ∀ z : s, (z : X) ∈ G (e z) := fun z ↦ hFG _ ⟨z, le_refl (e z), rfl⟩
  have hm : ∀ z : s, ∃ n, (z : X) ∉ closure (G n) := fun z ↦ by
    by_contra! h
    exact (eq_empty_iff_forall_notMem.1 hG) z (mem_iInter.2 h)
  choose m hm using hm
  have hem : ∀ z : s, e z < m z := fun z ↦ lt_of_not_ge fun h ↦
    hm z (subset_closure (hGa h (hzG z)))
  -- symmetric Hausdorff separations
  have hsep : ∀ z w : s, z ≠ w → ∃ u v : Set X, IsOpen u ∧ IsOpen v ∧ (z : X) ∈ u ∧
      (w : X) ∈ v ∧ Disjoint u v := fun z w hzw ↦
    t2_separation (Subtype.val_injective.ne hzw)
  choose! u v hu hv hzu hwv huv using hsep
  let H : s → s → Set X := fun z w ↦ u z w ∩ v w z
  have hHo : ∀ z w, z ≠ w → IsOpen (H z w) := fun z w h ↦ (hu z w h).inter (hv w z h.symm)
  have hHm : ∀ z w, z ≠ w → (z : X) ∈ H z w := fun z w h ↦ ⟨hzu z w h, hwv w z h.symm⟩
  have hHd : ∀ z w, z ≠ w → Disjoint (H z w) (H w z) := fun z w h ↦
    ((huv z w h).mono inter_subset_left inter_subset_right)
  let S : s → Set s := fun z ↦ {w | e w < m z ∧ w ≠ z}
  have hS : ∀ z, (S z).Finite := fun z ↦
    ((Set.finite_lt_nat (m z)).preimage he.injOn).subset fun w hw ↦ hw.1
  let U : s → Set X := fun z ↦ (G (e z) ∩ (closure (G (m z)))ᶜ) ∩ ⋂ w ∈ S z, H z w
  refine ⟨U, fun z ↦ ⟨?_, ?_⟩, fun z w hzw ↦ ?_⟩
  · exact ((hGo _).inter isClosed_closure.isOpen_compl).inter
      ((hS z).isOpen_biInter fun w hw ↦ hHo z w hw.2.symm)
  · exact ⟨⟨hzG z, hm z⟩, mem_iInter₂.2 fun w hw ↦ hHm z w hw.2.symm⟩
  · have hUG : ∀ z, U z ⊆ G (e z) := fun z ↦ inter_subset_left.trans inter_subset_left
    have hUc : ∀ z, U z ⊆ (closure (G (m z)))ᶜ := fun z ↦
      inter_subset_left.trans inter_subset_right
    by_cases h1 : m z ≤ e w
    · exact Disjoint.mono_left (hUc z) (disjoint_compl_left.mono_right
        ((hUG w).trans ((hGa h1).trans subset_closure)))
    by_cases h2 : m w ≤ e z
    · exact Disjoint.mono_right (hUc w) (disjoint_compl_left.mono_right
        ((hUG z).trans ((hGa h2).trans subset_closure))).symm
    have hw : w ∈ S z := ⟨lt_of_not_ge h1, hzw.symm⟩
    have hz : z ∈ S w := ⟨lt_of_not_ge h2, hzw⟩
    exact (hHd z w hzw).mono (inter_subset_right.trans (biInter_subset_of_mem hw))
      (inter_subset_right.trans (biInter_subset_of_mem hz))

/-- **Fleissner's theorem under `CH`.** Under the continuum hypothesis, every closed discrete
subset of a separable Hausdorff countably paracompact space is countable (by Fleissner's lemma) and
therefore separated by pairwise disjoint open sets. -/
theorem exists_pairwise_disjoint_of_separableSpace_of_ch [SeparableSpace X] [T2Space X]
    [CountablyParacompactSpace X] (hCH : Cardinal.continuum.{u} = ℵ₁) {s : Set X} (hs : IsClosed s)
    [DiscreteTopology s] :
    ∃ U : s → Set X, (∀ z, IsOpen (U z) ∧ (z : X) ∈ U z) ∧ Pairwise (Disjoint on U) :=
  exists_pairwise_disjoint_of_countable hs
    (le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1
      (hCH ▸ hs.mk_lt_continuum_of_countablyParacompactSpace)))

end TopologyByExample.CountablyParacompactSpace
