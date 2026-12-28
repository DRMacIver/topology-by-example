/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.FilterLindelof
public import TopologyByExample.Theorems.LindelofPowers
public import TopologyByExample.Theorems.StrategicSelectionTree
import all TopologyByExample.Theorems.CoverGames

/-!
# Lindelöf products of strategically Menger spaces

A winning strategy has a history at which the unions of the possible
next responses can all be added to a given proper countably complete
filter, preserving both properties. Every ultrafilter extending this
refinement converges. This treats products with a Lindelöf partner and
countable products of strategically Menger spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology
namespace TopologyByExample

open CoverGames CoverGames.PointTree

variable {X : Type*} [TopologicalSpace X]

namespace CoverGames.Wins

/-- A proper countably complete filter has such a refinement that every
open cover has a finite part whose union belongs to the refinement. -/
theorem refine_open_covers (h : Wins .point .fin .history X)
    (l : Filter X) [l.NeBot] [CountableInterFilter l] :
    ∃ m : Filter X, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
      ∀ U, Legal .point U → ∃ V ⊆ U, V.Finite ∧ ⋃₀ V ∈ m := by
  classical
  obtain ⟨F, hf, hw⟩ := force_point h
  let C (p : Node X) := (fun U ↦ ⋃₀ F p U) '' {U | Legal .point U}
  by_cases hgood : ∃ p, Valid p ∧ (l ⊓ countableGenerate (C p)).NeBot
  · obtain ⟨p, hp, hn⟩ := hgood
    refine ⟨_, inf_le_left, hn, inferInstance, fun U hu ↦ ?_⟩
    exact ⟨F p U, (hf p hp U hu).1, (hf p hp U hu).2,
      mem_inf_of_right (CountableGenerateSets.basic (mem_image_of_mem _ hu))⟩
  have bad (p : Node X) : ∃ A ∈ l, ∃ D : Set (Set (Set X)), D.Countable ∧
      ∀ x ∈ A, Valid p → ∃ U ∈ D, Legal .point U ∧ x ∉ ⋃₀ F p U := by
    by_cases hp : Valid p
    · have hb : l ⊓ countableGenerate (C p) = ⊥ :=
        Classical.byContradiction fun hn ↦ hgood ⟨p, hp, neBot_iff.mpr hn⟩
      obtain ⟨A, ha, B, hb, hd⟩ := inf_eq_bot_iff.mp hb
      obtain ⟨T, ht, hc, hsub⟩ := mem_countableGenerate_iff.mp hb
      choose! W hl he using fun V (hv : V ∈ T) ↦ ht hv
      refine ⟨A, ha, W '' T, hc.image _, fun x hx _ ↦ ?_⟩
      have hnot : x ∉ ⋂₀ T := fun h ↦ (show x ∈ (∅ : Set X) from hd ▸
        (show x ∈ A ∩ B from ⟨hx, hsub h⟩)).elim
      rw [mem_sInter] at hnot
      push Not at hnot
      obtain ⟨V, hv, hn⟩ := hnot
      exact ⟨W V, mem_image_of_mem W hv, hl V hv, fun hx ↦ hn (he V hv ▸ hx)⟩
    exact ⟨univ, univ_mem, ∅, countable_empty, fun _ _ hv ↦ (hp hv).elim⟩
  choose A ha D hc he using bad
  let S (n : ℕ) : Set (Node X) := Nat.rec {root}
    (fun _ s ↦ ⋃ p ∈ s, extend p '' D p) n
  have hs (n : ℕ) : (S n).Countable := by
    induction n with
    | zero => exact countable_singleton _
    | succ n ih => exact ih.biUnion fun p _ ↦ (hc p).image _
  let T := ⋃ n, S n
  have ht : T.Countable := countable_iUnion hs
  have hmem : (⋂ p ∈ T, A p) ∈ l :=
    (countable_bInter_mem ht).mpr fun p _ ↦ ha p
  obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hmem
  obtain ⟨p, hp, hv, hh⟩ := hw x T (mem_iUnion.mpr ⟨0, rfl⟩)
  obtain ⟨U, hu, hl, hn⟩ := he p x (mem_iInter₂.mp hx p hp) hv
  obtain ⟨k, hk⟩ := mem_iUnion.mp hp
  have hext : extend p U ∈ T :=
    mem_iUnion.mpr ⟨k + 1, mem_iUnion₂.mpr ⟨p, hk, mem_image_of_mem _ hu⟩⟩
  exact (hn (mem_sUnion.mpr (hh U hl hext))).elim

/-- The refinement can be made on the domain of an arbitrary map, forcing
convergence of the image of every ultrafilter extending it. -/
theorem refine_map (h : Wins .point .fin .history X) {A : Type*}
    (l : Filter A) [l.NeBot] [CountableInterFilter l] (q : A → X) :
    ∃ m : Filter A, m ≤ l ∧ m.NeBot ∧ CountableInterFilter m ∧
      ∀ u : Ultrafilter A, (u : Filter A) ≤ m → ∃ x, Tendsto q u (𝓝 x) := by
  obtain ⟨g, hg, hn, hi, hc⟩ := h.refine_open_covers (map q l)
  refine ⟨l ⊓ comap q g, inf_le_left, neBot_inf_comap_iff_map.mpr ?_, inferInstance,
    fun u hu ↦ ?_⟩
  · rwa [inf_eq_right.mpr hg]
  have ht : Tendsto q u g := tendsto_iff_comap.mpr (hu.trans inf_le_right)
  by_contra! hnot
  let U := {V : Set X | IsOpen V ∧ V ∉ u.map q}
  have H (x : X) : ∃ V ∈ U, x ∈ V := by
    by_contra! h
    refine hnot x ((nhds_basis_opens x).tendsto_right_iff.mpr ?_)
    intro V hv
    by_contra hh
    exact h V ⟨hv.2, hh⟩ hv.1
  obtain ⟨x, _⟩ := Filter.nonempty_of_mem (show univ ∈ g from univ_mem)
  obtain ⟨V, hv, _⟩ := H x
  have hl : Legal .point U := by
    refine ⟨⟨_, hv⟩, fun _ hw ↦ hw.1, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨y, rfl⟩
    obtain ⟨W, hw, hy⟩ := H y
    exact ⟨W, hw, singleton_subset_iff.mpr hy⟩
  obtain ⟨W, hw, hf, hm⟩ := hc _ hl
  obtain ⟨w, hwm, hmu⟩ := (Ultrafilter.finite_sUnion_mem_iff (f := u.map q) hf).mp (ht hm)
  exact (hw hwm).2 hmu

end CoverGames.Wins

/-- A strategically Menger space is productively Lindelöf. -/
theorem ProductivelyLindelof.of_strategicallyMenger (h : Wins .point .fin .history X) :
    ProductivelyLindelof X := by
  intro Y _ _
  apply lindelof_prod_of_refinement
  intro l _ _
  exact h.refine_map l Prod.fst

/-- Any countable sequence of strategically Menger spaces has Lindelöf product. -/
theorem lindelof_pi_nat_of_strategicallyMenger {B : ℕ → Type*} [∀ n, TopologicalSpace (B n)]
    (h : ∀ n, Wins .point .fin .history (B n)) : LindelofSpace (∀ n, B n) := by
  apply lindelof_pi_nat_of_refinement
  intro n l _ _
  exact (h n).refine_map l (fun x ↦ x n)

/-- A strategically Menger space is powerfully Lindelöf. -/
theorem PowerfullyLindelof.of_strategicallyMenger (h : Wins .point .fin .history X) :
    PowerfullyLindelof X :=
  lindelof_pi_nat_of_strategicallyMenger (B := fun _ ↦ X) fun _ ↦ h

end TopologyByExample
