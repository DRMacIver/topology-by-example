/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HitSystems.Weighted.Selection
public import TopologyByExample.Forcing.Mathias.PureTasks

/-!
# A diagonal sequence of neighbourhood tests

For a fixed depth ask for a mass which puts sufficient weight near every
heavy subset of the finite support of the chosen mass. These requirements
strengthen as the depth increases. A single infinite subset of the indices
meets each of them eventually. To test a given neighbourhood, one depth
works simultaneously at the finitely many points in its heavy subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski.Weighted

open TransitiveModel PPointLimit Mathias

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T E m x n c : ZFSet.{u}}
    {R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem exists_depth (h : IsDenseSystemIn V T) (hn : n ∈ ZFSet.omega.{u})
    (hE : E ∈ finSets V) (hNear : Near T x n E) :
    ∃ l : ℕ, ∀ z ∈ E, ∀ y, Nb T z (zfNat l) y → Nb T x n y := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  choose! d hd using fun z hz ↦ h.exists_nb_subset (hNear z hz)
  obtain ⟨l, hl⟩ := ((mem_finSets.mp hE).2.image d).bddAbove
  exact ⟨l, fun z hz y hzy ↦ hd z hz y (h.nb_anti (hl ⟨z, hz, rfl⟩) hzy)⟩

/-- A mass outside the compact test and an infinite set of indices witnessing
each of its neighbourhood tests eventually, with the next tolerance. -/
theorem exists_cluster (h : IsDenseSystemIn V T) (hf : IsWeightedIn V T) (hT : T ∈ V)
    (hc : c ∈ codes V) (k : ℕ) (hm : m ∈ ZFSet.omega.{u}) (hR : Definable2 V R)
    (hi : ∀ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, i ∈ j ∧
      ∃ F ∈ masses V, Miss V T c (support F) ∧ R j F) :
    ∃ G ∈ masses V, Miss V T c (support G) ∧ ∃ Y ∈ parts V ZFSet.omega,
      (∀ j ∈ Y, ∃ F ∈ masses V, R j F) ∧
      ∀ x ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, Strong V k T m x n G →
        ∃ i ∈ ZFSet.omega.{u}, ∀ j ∈ Y, i ∈ j →
          ∃ F ∈ masses V, R j F ∧ Strong V k T (insert m m) x n F := by
  obtain ⟨G, hG, hcG, hs⟩ := sampled h hf hT hc k hm hR hi
  have hw := omega_mem (M := V)
  have hM := masses_mem (V := V)
  have hF := finSets_mem (N := V)
  let X := ZFSet.sep (fun j ↦ ∃ F ∈ masses V, R j F) ZFSet.omega
  have hX : X ∈ parts V ZFSet.omega := by
    refine mem_nat_parts.mpr ⟨sep_mem_of_definable (by zfdef [hR]) hw,
      ZFSet.sep_subset, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, hij, F, hF, hr, -⟩ := hs 0 i hi
    exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, F, hF, hr⟩, hij⟩
  have hGV := trans hM hG
  have hS := trans hF (support_mem hG)
  have hmV := trans hw hm
  have hm' := insert_mem hmV hmV
  have hν := definable_nb hT
  have hc := definable_scaled (V := V) k
  let P (l j : ZFSet.{u}) := ∃ F ∈ masses V, R j F ∧
    ∀ E ∈ finSets V, E ⊆ support G → Scaled V k m G E →
      ∃ A ∈ finSets V, Scaled V k (insert m m) F A ∧ ∀ y ∈ A, ∃ z ∈ E, Nb T z l y
  obtain ⟨Y, hY, hYX, hdiag⟩ := exists_diagonal hX (G := P)
    (by unfold P; zfdef [hR, hc, hν]) (fun l l' hll j hj ↦ by
      obtain ⟨F, hF, hr, hp⟩ := hj
      refine ⟨F, hF, hr, fun E hE he hs ↦ ?_⟩
      obtain ⟨A, hA, ha, hnear⟩ := hp E hE he hs
      refine ⟨A, hA, ha, fun y hy ↦ ?_⟩
      obtain ⟨z, hz, hzy⟩ := hnear y hy
      exact ⟨z, hz, h.nb_anti hll hzy⟩) fun l i hi ↦ by
        obtain ⟨j, hj, hij, F, hF, hr, hp⟩ := hs l i hi
        exact ⟨j, ZFSet.mem_sep.mpr ⟨hj, F, hF, hr⟩, hij, F, hF, hr, hp⟩
  refine ⟨G, hG, hcG, Y, hY, fun _ hj ↦ (ZFSet.mem_sep.mp (hYX hj)).2, ?_⟩
  intro x _ n hn hx
  obtain ⟨E, hE, he, hs, hNear⟩ := hx.exists_subset hG
  obtain ⟨l, hl⟩ := exists_depth h hn hE hNear
  obtain ⟨i, hi, hlate⟩ := hdiag l
  refine ⟨i, hi, fun j hj hij ↦ ?_⟩
  obtain ⟨F, hF, hr, hp⟩ := hlate j hj hij
  obtain ⟨A, hA, ha, hnear⟩ := hp E hE he hs
  refine ⟨F, hF, hr, A, hA, ha, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hzy⟩ := hnear y hy
  exact hl z hz y hzy

end TopologyByExample.Forcing.SubOstaszewski.Weighted
