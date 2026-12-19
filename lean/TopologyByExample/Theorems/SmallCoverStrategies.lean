/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseGameBounds
public import TopologyByExample.Theorems.ParacompactStrategy
import TopologyByExample.Theorems.AdaptiveTargetCovers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.SmallCompactSelections
import all TopologyByExample.Theorems.TelgarskyMenger

/-!
# Single selections via compact subsets in the Menger game

At each history, cover the intersection of the response closures by
single choices from one infinite block. Lindelöfness supplies countably
many continuations witnessing failure outside the chosen open union.
Use a separate block at each node of this countable tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.CoverGames

open SatE

variable {X : Type*} [TopologicalSpace X]

/-- In spaces where finite selections dense on a closed set ensure
compactness, a winning Menger strategy gives a winning Rothberger strategy
if each compact set admits single selections from ambient open covers. -/
theorem strategic_one_of_compact_selections (hm : Wins .point .fin .history X)
    (hd : ∀ S : Set X, IsClosed S → (∀ V : Set (Set X), Legal .point V →
      ∃ D ⊆ V, D.Finite ∧ S ⊆ closure (⋃₀ D)) → IsCompact S)
    (hs : ∀ K : Set X, IsCompact K → ∀ U : ℕ → Set (Set X), (∀ n, Legal .point (U n)) →
      ∃ f : ℕ → Set X, (∀ n, f n ∈ U n) ∧ K ⊆ ⋃ n, f n) :
    Wins .point .one .history X := by
  classical
  have : LindelofSpace X := menger_lindelof hm.selection
  obtain ⟨F, hF, hw⟩ := hm.out
  refine strategic_rothberger_of_strategic_menger hm (of_point_selections fun U hl ↦ ?_)
  let D := {V : Set (Set X) // Legal .point V}
  have : Nonempty D := ⟨⟨_, hl 0⟩⟩
  have step (p : ℕ → Set (Set X)) (n m : ℕ) (hp : ∀ i < n, Legal .point (p i)) :
      ∃ (f : ℕ → Set X) (c : ℕ → D), (∀ i, f i ∈ U (Nat.pair m i)) ∧
        (⋃ i, f i)ᶜ ⊆ ⋃ j, (closure (resp F p n (c j).val))ᶜ := by
    have hk : IsCompact (kset F p n) := by
      refine hd _ (isClosed_kset F p n) fun V hv ↦ ?_
      obtain ⟨hr, hf⟩ := (hw _ (extend_legal hp hv)).1 n
      rw [extend_of_le le_rfl] at hr
      exact ⟨_, hr, hf, fun _ hx ↦ mem_iInter.mp hx ⟨V, hv⟩⟩
    obtain ⟨f, hf, hcov⟩ := hs _ hk (fun i ↦ U (Nat.pair m i)) (fun _ ↦ hl _)
    have ho : IsOpen (⋃ i, f i) := isOpen_iUnion fun i ↦ (hl _).2.1 _ (hf i)
    obtain ⟨c, hc⟩ := ho.isClosed_compl.isLindelof.indexed_countable_subcover
      (fun V : D ↦ (closure (resp F p n V.val))ᶜ)
      (fun _ ↦ isClosed_closure.isOpen_compl)
      (by rw [← compl_iInter]; exact compl_subset_compl.mpr hcov)
    exact ⟨f, c, hf, hc⟩
  choose! f b hf hb using step
  let c p n (j : ℕ) := (b p n j.unpair.1 j.unpair.2).val
  have hc : ∀ p n k, (∀ i < n, Legal .point (p i)) → Legal .point (c p n k) :=
    fun _ _ _ _ ↦ (b _ _ _ _).property
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  let v (m : ℕ) := f (node c (a m)) (a m).length m
  refine ⟨fun i ↦ v i.unpair.1 i.unpair.2, fun i ↦ ?_, fun x _ ↦ ?_⟩
  · simpa only [Nat.pair_unpair] using
      hf _ _ i.unpair.1 (node_legal hc (a i.unpair.1)) i.unpair.2
  by_contra hx
  have miss (s : List ℕ) : ∃ k, x ∉ closure (resp F (node c s) s.length
      (c (node c s) s.length k)) := by
    obtain ⟨m, rfl⟩ := ha s
    have hu : x ∈ (⋃ j, v m j)ᶜ := by
      intro hv
      obtain ⟨j, hj⟩ := mem_iUnion.mp hv
      exact hx (mem_iUnion.mpr ⟨Nat.pair m j, by simpa using hj⟩)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hb _ _ m (node_legal hc (a m)) hu)
    exact ⟨Nat.pair m j, by simpa only [c, Nat.unpair_pair, mem_compl_iff] using hj⟩
  choose g hg using miss
  obtain ⟨u, hu, hxu⟩ := (hw (play c g) (play_legal g hc)).2 {x} ⟨x, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  have he := hg (path g n)
  rw [length_path] at he
  rw [response_play (fun U V n h ↦ hF U V n h) g n,
    play_def (c := c) (g := g) (n := n)] at hn
  exact he (subset_closure ⟨u, hn, hxu rfl⟩)

/-- Countable paracompactness permits single choices in a winning Menger
strategy on a space of cardinality below the continuum. -/
theorem strategic_one_of_small_countablyParacompact [CountablyParacompactSpace X]
    (hsize : Cardinal.mk X < Cardinal.continuum) (hm : Wins .point .fin .history X) :
    Wins .point .one .history X := by
  have : LindelofSpace X := menger_lindelof hm.selection
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact strategic_one_of_compact_selections hm
    (fun _ ↦ isCompact_of_finite_dense_of_paracompact)
    (fun _ hk ↦ select_small_compact hk
      ((Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hsize))

/-- A small collectionwise Hausdorff D-space with a winning Menger strategy
has a winning Rothberger strategy. -/
theorem strategic_one_of_small_cwh [CollectionwiseHausdorffSpace X]
    (hd : VanDouwenDSpace X) (hsize : Cardinal.mk X < Cardinal.continuum)
    (hm : Wins .point .fin .history X) : Wins .point .one .history X :=
  strategic_one_of_compact_selections hm (fun _ ↦ compact_of_finite_dense hd)
    (fun _ hk ↦ select_small_compact hk
      ((Cardinal.mk_le_of_injective Subtype.val_injective).trans_lt hsize))

end TopologyByExample.CoverGames
