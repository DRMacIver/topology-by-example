/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Products of ω-Rothberger spaces with countable spaces

Reserve one infinite block of innings for each finite part of the countable
factor. Within a block, replace each open set by the set of points above which
it contains that entire finite part. These form ω-covers unless a single
choice already covers the required strip.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.CoverGames

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem select_strip (h : Wins .omega .one .sequence X) (B : Finset Y)
    (U : ℕ → Set (Set (X × Y))) (hu : ∀ n, Legal .omega (U n)) :
    ∃ V : ℕ → Set (X × Y), (∀ n, V n ∈ U n) ∧
      ∀ A : Set X, A.Finite → ∃ n, A ×ˢ (B : Set Y) ⊆ V n := by
  classical
  let strip (W : Set (X × Y)) := ⋂ y ∈ B, (fun x : X ↦ (x, y)) ⁻¹' W
  have hsub {W : Set (X × Y)} {A : Set X} (ha : A ⊆ strip W) :
      A ×ˢ (B : Set Y) ⊆ W := fun ⟨x, y⟩ hx ↦ mem_iInter₂.mp (ha hx.1) y hx.2
  by_cases hall : ∃ n, univ ∈ strip '' U n
  · obtain ⟨n, W, hw, he⟩ := hall
    choose V hv using fun i ↦ (hu i).1
    refine ⟨Function.update V n W, fun i ↦ ?_, fun A _ ↦ ⟨n, ?_⟩⟩
    · by_cases hi : i = n
      · simpa [hi] using hw
      · simpa [hi] using hv i
    · rw [Function.update_self]
      exact hsub (he.symm ▸ subset_univ A)
  have hs (n : ℕ) : Legal .omega (strip '' U n) := by
    refine ⟨(hu n).1.image _, ?_, fun _ hh ↦ hall ⟨n, hh⟩, ?_⟩
    · rintro _ ⟨W, hw, rfl⟩
      exact isOpen_biInter_finset fun _ _ ↦ ((hu n).2.1 W hw).preimage
        (continuous_id.prodMk continuous_const)
    · intro A ha
      obtain ⟨W, hw, hAW⟩ := (hu n).2.2.2 _ ((show A.Finite from ha).prod B.finite_toSet)
      exact ⟨strip W, mem_image_of_mem _ hw, fun _ hx ↦ mem_iInter₂.mpr fun _ hy ↦ hAW ⟨hx, hy⟩⟩
  obtain ⟨F, -, hf⟩ := h.out
  obtain ⟨hr, hc⟩ := hf _ hs
  have pick (n : ℕ) : ∃ W ∈ U n, F (fun i ↦ strip '' U i) n = {strip W} := by
    obtain ⟨T, ht⟩ := (hr n).2
    obtain ⟨W, hw, rfl⟩ := (hr n).1 (ht.symm ▸ mem_singleton T)
    exact ⟨W, hw, ht⟩
  choose V hv he using pick
  refine ⟨V, hv, fun A ha ↦ ?_⟩
  obtain ⟨T, ht, hA⟩ := hc A ha
  obtain ⟨n, hn⟩ := mem_iUnion.mp ht
  rw [he, mem_singleton_iff] at hn
  exact ⟨n, hsub (hn ▸ hA)⟩

/-- A product with a countable space preserves the ω-Rothberger property. -/
public theorem Wins.omegaRothberger_prod_countable [Countable Y]
    (h : Wins .omega .one .sequence X) : Wins .omega .one .sequence (X × Y) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (Finset Y)
  have aux (U : ℕ → Set (Set (X × Y))) (hu : ∀ n, Legal .omega (U n)) :
      ∃ f : ℕ → Set (X × Y), (∀ n, f n ∈ U n) ∧ Covers .omega (range f) := by
    choose V hv hc using fun m ↦ select_strip h (e m) (fun n ↦ U (Nat.pair m n)) (fun _ ↦ hu _)
    let f (n : ℕ) := V n.unpair.1 n.unpair.2
    refine ⟨f, fun n ↦ by simpa only [Nat.pair_unpair] using hv n.unpair.1 n.unpair.2, ?_⟩
    intro A ha
    change A.Finite at ha
    obtain ⟨m, hm⟩ := he (ha.image Prod.snd).toFinset
    obtain ⟨n, hn⟩ := hc m _ (ha.image Prod.fst)
    refine ⟨f (Nat.pair m n), mem_range_self _, ?_⟩
    rw [hm] at hn
    simp only [f, Nat.unpair_pair]
    exact fun z hz ↦ hn ⟨mem_image_of_mem _ hz, (ha.image Prod.snd).mem_toFinset.mpr
      (mem_image_of_mem _ hz)⟩
  choose! f hf hw using aux
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n heq
    rw [show U = V from funext fun i ↦ heq i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun A ha ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hA⟩ := hw U hu A ha
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hA⟩

end TopologyByExample.CoverGames
