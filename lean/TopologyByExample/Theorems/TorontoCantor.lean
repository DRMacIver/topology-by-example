/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.LeafBundle004
public import TopologyByExample.Theorems.Networks

/-!
# Cantor copies in Toronto spaces

A proper clopen half of a Cantor copy has small closure and can be made
closed in a subspace of full cardinality. Under GCH the partition by
equal closure labels forces every closed Hausdorff subspace with a
countable network to be countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
universe u
namespace TopologyByExample.TorontoBeta

variable {X : Type u} [TopologicalSpace X] [TorontoSpace X]

/-- Under GCH a closed Hausdorff subspace of an infinite Toronto space
is countable if it has a countable network. -/
theorem countable_closed [Infinite X] (h : Cardinals.GCH.{u})
    {Y : Type*} [TopologicalSpace Y] [T2Space Y] [CountableNetwork Y]
    {f : Y → X} (hf : IsClosedEmbedding f) : Countable Y := by
  obtain ⟨r, hfin, hclosed⟩ := closed_stages h hf
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := Y)
  have : Countable N := hc.to_subtype
  have step (y : Y) : ∃ V : N, y ∈ V.val ∧ ∀ z ∈ V.val, r y ≤ r z := by
    let S := {z | r z < r y}
    have hs : IsClosed S := hclosed S fun x hx _ hz ↦
      lt_of_lt_of_le hz (not_lt.mp hx)
    obtain ⟨U, hu, hy, hU⟩ := hn y _ hs.isOpen_compl (show ¬r y < r y from lt_irrefl _)
    exact ⟨⟨U, hu⟩, hy, fun _ hz ↦ not_lt.mp (hU hz)⟩
  choose V hv hm using step
  refine Countable.of_preimage_singleton (f := V) fun W ↦ ?_
  rcases (V ⁻¹' {W}).eq_empty_or_nonempty with h | ⟨x, hx⟩
  · rw [h]
    exact countable_empty
  refine (hfin (r x)).countable.mono fun y hy ↦ ?_
  have he : V y = V x := (show V y = W from hy).trans (show V x = W from hx).symm
  exact le_antisymm (hm y x (he.symm ▸ hv x)) (hm x y (he ▸ hv y))

private def half : Set (ℕ → Bool) := {s | s 0 = true}

private def put (s : ℕ → Bool) : half :=
  ⟨fun n ↦ Nat.casesOn (motive := fun _ ↦ Bool) n true s, rfl⟩

private theorem put_embedding : IsEmbedding put := by
  refine (Continuous.isClosedEmbedding ?_ ?_).isEmbedding
  · refine Continuous.subtype_mk (continuous_pi fun n ↦ ?_) _
    cases n with
    | zero => exact continuous_const
    | succ n => exact continuous_apply n
  intro a b h
  funext n
  exact congrArg (fun s : half ↦ s.val (n + 1)) h

omit [TorontoSpace X] in
private theorem half_not_dense {f : (ℕ → Bool) → X} (hf : IsEmbedding f) :
    closure (f '' half) ≠ Set.univ := by
  intro he
  have h : (fun _ : ℕ ↦ false) ∈ closure half := by
    rw [hf.closure_eq_preimage_closure_image, he]
    trivial
  have hc : IsClosed half := isClosed_singleton.preimage (continuous_apply 0)
  rw [hc.closure_eq] at h
  exact Bool.false_ne_true h

/-- A Toronto space containing a Cantor set must have more points than
the continuum, since even half the copy has small closure. -/
theorem no_cantor_small (hs : #X ≤ 𝔠) : ¬ContainsCantorSet X := by
  intro h
  obtain ⟨f, hf⟩ := h
  have : Infinite X := Infinite.of_injective f hf.injective
  have hi : ¬HasIsolatedPoint X := fun _ ↦
    ContainsCantorSet.not_scattered ⟨f, hf⟩ scattered
  have hlt := small_closed hi isClosed_closure (half_not_dense hf)
  let e : half → closure (f '' half) :=
    fun x ↦ ⟨f x, subset_closure (mem_image_of_mem _ x.property)⟩
  have he : IsEmbedding e := IsEmbedding.subtypeVal.of_comp_iff.mp
    (hf.comp IsEmbedding.subtypeVal)
  exact ContainsCantorSet.not_small ⟨e ∘ put, he.comp put_embedding⟩ (hlt.trans_le hs)

/-- Under GCH, no Toronto space contains a Cantor set. -/
theorem no_cantor (h : Cardinals.GCH.{u}) : ¬ContainsCantorSet X := by
  intro hc
  obtain ⟨f, hf⟩ := hc
  have : Infinite X := Infinite.of_injective f hf.injective
  have hi : ¬HasIsolatedPoint X := fun _ ↦
    ContainsCantorSet.not_scattered ⟨f, hf⟩ scattered
  obtain ⟨g, hg⟩ := closed_part hi hf (half_not_dense hf)
  have : CountableNetwork half := by
    refine ⟨⟨countableBasis half, countable_countableBasis half, fun _ _ ho hy ↦ ?_⟩⟩
    exact (isBasis_countableBasis half).exists_subset_of_mem_open hy ho
  have := countable_closed h hg
  exact ContainsCantorSet.not_small ⟨put, put_embedding⟩
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

end TopologyByExample.TorontoBeta
