/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.TelgarskyMenger
import all TopologyByExample.Theorems.CoverGames

/-!
# Countable images of strategically Menger spaces

The intersection of the closures of all possible replies at a node of
the Menger game may fail to be compact. If the image of this intersection
is finite and the union of the corresponding fibres is a Gδ, the usual
countable tree argument still bounds the image of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.CoverGames

open SatE

variable {X Y : Type*} [TopologicalSpace X]

/-- A Lindelöf subset disjoint from the intersection at a node can be
missed point by point using just countably many possible next moves. -/
private theorem countable_choices [LindelofSpace X]
    (F : (ℕ → Set (Set X)) → ℕ → Set (Set X)) (p : ℕ → Set (Set X)) (n : ℕ)
    {S : Set X} (hg : IsGδ S) (hs : kset F p n ⊆ S) :
    ∃ e : ℕ → Set (Set X), (∀ k, Legal .point (e k)) ∧
      ∀ x ∉ S, ∃ k, x ∉ closure (resp F p n (e k)) := by
  classical
  have hU : Legal .point ({univ} : Set (Set X)) :=
    ⟨⟨_, rfl⟩, forall_mem_singleton.mpr isOpen_univ, fun h ↦ (h rfl).elim,
      fun s _ ↦ ⟨univ, rfl, subset_univ _⟩⟩
  have : Nonempty {U : Set (Set X) // Legal .point U} := ⟨⟨_, hU⟩⟩
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  have hl : IsLindelof Sᶜ := by
    rw [he, compl_iInter]
    exact isLindelof_iUnion fun i ↦ (ho i).isClosed_compl.isLindelof
  obtain ⟨T, ht, hcov⟩ := hl.elim_countable_subcover
    (fun U : {U : Set (Set X) // Legal .point U} ↦ (closure (resp F p n U.val))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) (by
      intro x hx
      have hn : x ∉ kset F p n := fun h ↦ hx (hs h)
      simp only [kset, mem_iInter, not_forall] at hn
      exact mem_iUnion.mpr hn)
  obtain ⟨c, hc⟩ := Set.countable_iff_exists_subset_range.mp ht
  refine ⟨fun k ↦ (c k).val, fun k ↦ (c k).property, fun x hx ↦ ?_⟩
  obtain ⟨U, hu, hxu⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨k, rfl⟩ := hc hu
  exact ⟨k, hxu⟩

/-- A function on a strategically Menger space has countable range if
preimages of finite sets are Gδ and its range on each subset covered
by finitely many closures from every open cover is finite. -/
theorem countable_range_of_finite_images (h : Wins .point .fin .history X) {f : X → Y}
    (hg : ∀ B : Set Y, B.Finite → IsGδ (f ⁻¹' B))
    (hf : ∀ A : Set X, (∀ U : Set (Set X), U.Nonempty → (∀ u ∈ U, IsOpen u) →
      (∀ x, ∃ u ∈ U, x ∈ u) → ∃ T ⊆ U, T.Finite ∧ A ⊆ closure (⋃₀ T)) →
      (f '' A).Finite) : (range f).Countable := by
  classical
  have : LindelofSpace X := menger_lindelof h.selection
  obtain ⟨F, hF, hw⟩ := h.out
  have hF' : ∀ U V n, (∀ i, i ≤ n → U i = V i) → F U n = F V n := fun U V n he ↦ hF U V n he
  have hfin (p : ℕ → Set (Set X)) (n : ℕ) (hp : ∀ i < n, Legal .point (p i)) :
      (f '' kset F p n).Finite := by
    apply hf
    intro U hne ho hc
    have hU : Legal .point U := by
      refine ⟨hne, ho, fun h ↦ (h rfl).elim, ?_⟩
      rintro _ ⟨x, rfl⟩
      obtain ⟨u, hu, hx⟩ := hc x
      exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
    obtain ⟨ht, hf'⟩ := (hw (extend p n U) (extend_legal hp hU)).1 n
    rw [extend_of_le le_rfl] at ht
    refine ⟨_, ht, hf', ?_⟩
    exact iInter_subset (fun V : {V : Set (Set X) // Legal .point V} ↦
      closure (resp F p n V.val)) ⟨U, hU⟩
  choose! c hc hm using fun p n hp ↦
    countable_choices F p n (hg _ (hfin p n hp)) (subset_preimage_image f _)
  have hl : ∀ p n k, (∀ i < n, Legal .point (p i)) → Legal .point (c p n k) :=
    fun p n k hp ↦ hc p n hp k
  let E (s : List ℕ) := f '' kset F (SatE.node c s) s.length
  have hcount : (⋃ s, E s).Countable :=
    countable_iUnion fun s ↦ (hfin _ _ (node_legal hl s)).countable
  apply hcount.mono
  rintro _ ⟨x, rfl⟩
  by_contra hx
  have hmiss (s : List ℕ) :
      ∃ k, x ∉ closure (resp F (SatE.node c s) s.length (c (SatE.node c s) s.length k)) :=
    hm _ _ (node_legal hl s) x (fun he ↦ hx (mem_iUnion.mpr ⟨s, he⟩))
  choose g hmiss' using hmiss
  obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hl)).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [response_play hF', play_def (c := c) (g := g) (n := n)] at hn
  have hn' := hmiss' (path g n)
  rw [length_path] at hn'
  exact hn' (subset_closure ⟨u, hn, hxu rfl⟩)

end TopologyByExample.CoverGames
