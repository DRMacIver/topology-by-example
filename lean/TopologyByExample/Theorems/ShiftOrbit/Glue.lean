/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Gluing compatible matches along nested open remainders

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

namespace Patches

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The open differences of nested remainders with empty intersection
present the original open set as a sum. -/
theorem split (U : ℕ → Set X) (hs : ∀ n, U (n + 1) ⊆ U n)
    (ho : ∀ n, IsOpen (U n \ U (n + 1))) (he : ∀ x ∈ U 0, ∃ n, x ∉ U n) :
    ∃ e : U 0 ≃ₜ Σ n, ↥(U n \ U (n + 1)), ∀ x, (e x).snd.val = x.val := by
  let C (n : ℕ) := U n \ U (n + 1)
  have ha : Antitone U := antitone_nat_of_succ_le hs
  have hd {i j : ℕ} (h : i < j) : Disjoint (C i) (C j) :=
    disjoint_sdiff_left.mono_right (sdiff_subset.trans (ha h))
  have ht (i : ℕ) : ∃ W ∈ 𝓝ˢ (C i), ∀ j ≠ i, Disjoint W (C j) := by
    refine ⟨C i, (ho i).mem_nhdsSet.mpr Subset.rfl, fun j hn ↦ ?_⟩
    rcases hn.lt_or_gt with h | h
    · exact (hd h).symm
    exact hd h
  have hu : U 0 = ⋃ n, C n := by
    refine Subset.antisymm (fun x hx ↦ ?_)
      (iUnion_subset fun n ↦ sdiff_subset.trans (ha (Nat.zero_le n)))
    by_contra hn
    obtain ⟨n, hn'⟩ := he x hx
    apply hn'
    clear hn'
    induction n with
    | zero => exact hx
    | succ n ih =>
      by_contra hm
      exact hn (mem_iUnion.mpr ⟨n, ih, hm⟩)
  refine ⟨(Homeomorph.setCongr hu).trans (Homeomorph.Set.iUnion ht), fun x ↦ ?_⟩
  exact Homeomorph.Set.iUnion_apply_snd_coe ht

/-- Glue matched pieces while maintaining a relation between each
source point and its image. -/
theorem glue (U : ℕ → Set X) (V : ℕ → Set Y) (R : X → Y → Prop)
    (hu : ∀ n, U (n + 1) ⊆ U n) (hv : ∀ n, V (n + 1) ⊆ V n)
    (ou : ∀ n, IsOpen (U n \ U (n + 1))) (ov : ∀ n, IsOpen (V n \ V (n + 1)))
    (eu : ∀ x ∈ U 0, ∃ n, x ∉ U n) (ev : ∀ y ∈ V 0, ∃ n, y ∉ V n)
    (h : ∀ n, ∃ e : (U n \ U (n + 1) : Set X) ≃ₜ (V n \ V (n + 1) : Set Y),
      ∀ z, R z.val (e z).val) : ∃ e : U 0 ≃ₜ V 0, ∀ z, R z.val (e z).val := by
  obtain ⟨f, hf⟩ := split U hu ou eu
  obtain ⟨g, hg⟩ := split V hv ov ev
  choose e he using h
  let F : (Σ n, ↥(U n \ U (n + 1))) → (Σ n, ↥(V n \ V (n + 1))) :=
    Sigma.map id (fun n ↦ ⇑(e n))
  have hm : IsHomeomorph F := IsHomeomorph.sigmaMap bijective_id
    (Y := fun n ↦ ↥(V n \ V (n + 1))) fun n ↦ (e n).isHomeomorph
  refine ⟨f.trans ((hm.homeomorph F).trans g.symm), fun z ↦ ?_⟩
  change R z.val (g.symm (F (f z))).val
  have ht := hg (g.symm (F (f z)))
  rw [g.apply_symm_apply] at ht
  rw [← ht]
  exact (hf z) ▸ he (f z).fst (f z).snd

end Patches

end TopologyByExample.ShiftOrbit
