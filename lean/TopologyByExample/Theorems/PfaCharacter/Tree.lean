/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.Sapirovskii.Basic
public import TopologyByExample.Cardinals.Basic
import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Points of countable character below the covering number of the meagre ideal

A tree of nonempty open sets codes the choices made from countable local π-bases.
Each pair of basic open sets with the closure of one inside the other gives a
dense open requirement on a branch. This proves Juhász's lower bound on the
weight of a nowhere first-countable space when countable compactness holds
and points of countable π-character are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.CompactHausdorff

open CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X]

open Sapirovskii

private theorem meet_open {ι : Type u} (hι : #ι < lift.{u} meagreCoveringNumber)
    {D : ι → Set (ℕ → ℕ)} (ho : ∀ i, IsOpen (D i)) (hd : ∀ i, Dense (D i)) :
    ∃ a, ∀ i, a ∈ D i := by
  by_contra! hn
  let F (i : ι) := (D i)ᶜ
  have hcov : ⋃₀ range F = univ := eq_univ_of_forall fun a ↦ by
    obtain ⟨i, hi⟩ := hn a
    exact mem_sUnion.mpr ⟨F i, mem_range_self i, hi⟩
  have hmeag : ∀ M ∈ range F, IsMeagre M := by
    rintro M ⟨i, rfl⟩
    exact (isClosed_compl_and_isNowhereDense_compl.mpr ⟨ho i, hd i⟩).2.isMeagre
  have hle : meagreCoveringNumber ≤ #(range F) := csInf_le' ⟨_, hmeag, hcov, rfl⟩
  exact hι.not_ge ((lift_le.mpr hle).trans (by simpa using mk_range_le_lift (f := F)))

private abbrev Region (X : Type u) [TopologicalSpace X] :=
  {U : Set X // IsOpen U ∧ U.Nonempty}

private def Decides (U B V : Set X) : Prop :=
  closure B ⊆ V → U ⊆ V ∨ U ⊆ (closure B)ᶜ

private theorem children [RegularSpace X]
    (hd : Dense {x : X | ∃ B, IsLocalPiBase x B ∧ B.Countable}) (U : Region X) :
    ∃ f : ℕ → Region X, (∀ n, closure (f n).val ⊆ U.val) ∧
      ∀ B V, IsOpen V → ∃ n, Decides (f n).val B V := by
  obtain ⟨x, hx, C, ⟨ho, hr⟩, hc⟩ := hd.inter_open_nonempty U.val U.property.1 U.property.2
  let A := {W ∈ C | W ⊆ U.val}
  have ha : A.Nonempty := by
    obtain ⟨W, hw, hs⟩ := hr _ U.property.1 hx
    exact ⟨W, hw, hs⟩
  obtain ⟨W, hw⟩ := (hc.mono (show A ⊆ C from fun _ h ↦ h.1)).exists_eq_range ha
  have hm (n : ℕ) : W n ∈ A := hw.symm ▸ mem_range_self n
  choose p hp using fun n ↦ (ho _ (hm n).1).2
  choose f hf hs using fun n ↦
    (hasBasis_opens_closure _).mem_iff.mp ((ho _ (hm n).1).1.mem_nhds (hp n))
  refine ⟨fun n ↦ ⟨f n, (hf n).2, p n, (hf n).1⟩, fun n ↦ (hs n).trans (hm n).2, ?_⟩
  have hfind (V : Set X) (hv : IsOpen V) (hxv : x ∈ V) : ∃ n, f n ⊆ V := by
    obtain ⟨L, hl, hsub⟩ := hr _ (hv.inter U.property.1) ⟨hxv, hx⟩
    have : L ∈ range W := hw ▸ (show L ∈ A from ⟨hl, hsub.trans inter_subset_right⟩)
    obtain ⟨n, rfl⟩ := this
    exact ⟨n, subset_closure.trans ((hs n).trans (hsub.trans inter_subset_left))⟩
  intro B V hv
  by_cases h : x ∈ closure B
  · by_cases hb : closure B ⊆ V
    · obtain ⟨n, hn⟩ := hfind V hv (hb h)
      exact ⟨n, fun _ ↦ Or.inl hn⟩
    · exact ⟨0, fun h' ↦ (hb h').elim⟩
  · obtain ⟨n, hn⟩ := hfind _ isClosed_closure.isOpen_compl h
    exact ⟨n, fun _ ↦ Or.inr hn⟩

private def visit (f : Region X → ℕ → Region X) (U : Region X) (a : ℕ → ℕ) :
    ℕ → Region X
  | 0 => U
  | n + 1 => f (visit f U a n) (a n)

private theorem visit_congr {f : Region X → ℕ → Region X} {U : Region X}
    {a b : ℕ → ℕ} {n : ℕ} (h : b ∈ PiNat.cylinder a n) :
    visit f U b n = visit f U a n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [visit, visit, ih (fun i hi ↦ h i (Nat.lt_succ_of_lt hi)), h n (Nat.lt_succ_self n)]

private theorem good_branch {f : Region X → ℕ → Region X} (U : Region X)
    (B V : Set X) (hf : ∀ W, ∃ n, Decides (f W n).val B V) :
    IsOpen {a : ℕ → ℕ | ∃ n, Decides (visit f U a n).val B V} ∧
    Dense {a : ℕ → ℕ | ∃ n, Decides (visit f U a n).val B V} := by
  constructor
  · refine isOpen_iff_mem_nhds.mpr ?_
    rintro a ⟨n, hn⟩
    refine mem_of_superset ((PiNat.isOpen_cylinder _ a n).mem_nhds
      (PiNat.self_mem_cylinder _ _)) fun b hb ↦ ⟨n, ?_⟩
    rwa [visit_congr hb]
  · refine dense_iff_inter_open.mpr ?_
    rintro O ho ⟨z, hz⟩
    obtain ⟨_, ⟨a, n, rfl⟩, -, hs⟩ :=
      (PiNat.isTopologicalBasis_cylinders _).exists_subset_of_mem_open hz ho
    obtain ⟨m, hm⟩ := hf (visit f U a n)
    have hb := PiNat.update_mem_cylinder a n m
    refine ⟨_, hs hb, n + 1, ?_⟩
    rwa [visit, visit_congr hb, Function.update_self]

private theorem branch_point [CountablyCompactSpace X] {f : Region X → ℕ → Region X}
    (hf : ∀ W n, closure (f W n).val ⊆ W.val)
    (U : Region X) (a : ℕ → ℕ) : ∃ x, ∀ n, x ∈ (visit f U a n).val := by
  choose z hz using fun n ↦ (visit f U a n).property.2
  obtain ⟨x, -, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt z
    (Eventually.of_forall fun _ ↦ mem_univ _)
  have hm : Antitone fun n ↦ (visit f U a n).val :=
    antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hf (visit f U a n) (a n))
  refine ⟨x, fun n ↦ hf (visit f U a n) (a n) ?_⟩
  apply isClosed_closure.mem_of_mapClusterPt hx
  filter_upwards [eventually_ge_atTop (n + 1)] with m hnm
  exact subset_closure (hm hnm (hz m))

/-- Juhász's weight bound, in local form. In a regular countably compact space
of weight below the covering number of the meagre ideal, density of the points
of countable π-character implies density of the points of countable character. -/
theorem dense_countable_character_of_weight_lt_covering [RegularSpace X]
    [CountablyCompactSpace X] (hw : Cardinals.weight X < lift.{u} meagreCoveringNumber)
    (hd : Dense {x : X | ∃ B, IsLocalPiBase x B ∧ B.Countable}) :
    Dense {x : X | (𝓝 x).IsCountablyGenerated} := by
  obtain ⟨C, hb, hc⟩ := Cardinals.exists_basis_mk_le_weight X
  have hsize : #(C × C) < lift.{u} meagreCoveringNumber := by
    rw [mk_prod, lift_id]
    exact (mul_le_mul' hc hc).trans_lt ((mul_eq_self (Cardinals.aleph0_le_weight X)).trans_lt hw)
  choose f hf hr using children hd
  refine dense_iff_inter_open.mpr fun O ho hn ↦ ?_
  let U : Region X := ⟨O, ho, hn⟩
  let D (i : C × C) := {a : ℕ → ℕ | ∃ n, Decides (visit f U a n).val i.1.val i.2.val}
  have hD (i : C × C) : IsOpen (D i) ∧ Dense (D i) :=
    good_branch U _ _ fun W ↦ hr W _ _ (hb.isOpen i.2.property)
  obtain ⟨a, ha⟩ := meet_open hsize (fun i ↦ (hD i).1) (fun i ↦ (hD i).2)
  obtain ⟨x, hx⟩ := branch_point hf U a
  refine ⟨x, hx 0, HasCountableBasis.isCountablyGenerated (s := fun n ↦ (visit f U a n).val)
    (p := fun _ ↦ True) ⟨⟨fun W ↦ ⟨fun hw' ↦ ?_, ?_⟩⟩, to_countable _⟩⟩
  · obtain ⟨V, hv, hxv, hvw⟩ := hb.mem_nhds_iff.mp hw'
    obtain ⟨B, ⟨hb', hxb⟩, hbv⟩ := hb.nhds_hasBasis.nhds_closure.mem_iff.mp
      ((hb.isOpen hv).mem_nhds hxv)
    obtain ⟨n, hn⟩ := ha (⟨B, hb'⟩, ⟨V, hv⟩)
    exact ⟨n, trivial, ((hn hbv).resolve_right fun h ↦ h (hx n) (subset_closure hxb)).trans hvw⟩
  · rintro ⟨n, -, hs⟩
    exact mem_of_superset ((visit f U a n).property.1.mem_nhds (hx n)) hs

end TopologyByExample.CompactHausdorff
