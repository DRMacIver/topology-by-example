/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HereditaryProductsGrid
public import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.OpenProblems.Resolved.Krasinkiewicz
import TopologyByExample.Theorems.Consolidated.Deep
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import Mathlib.Tactic

/-!
# A closed family forcing dimension at least three

We use the diagonal method of Rubin, Schori and Walsh in the form needed for
Proposition 2.2 of van Mill and Pol, *An example concerning the Menger-Urysohn formula*.
The parameter codes a single open set. We only require a point over each parameter
whose fibre is nonempty.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnionProduct

open PolishSpaces

private theorem exists_family : ∃ K : Set Point, IsClosed K ∧ (∀ x, ((fun _ ↦ false), x) ∈ K) ∧
    ∀ O : Set Point, IsOpen O → ∃ t : Code, ∀ x, (t, x) ∈ K ↔ (t, x) ∉ O := by
  classical
  obtain ⟨B, hb, -, hbase⟩ := exists_countable_basis Point
  have : Countable B := hb.to_subtype
  have : Nonempty B := by
    obtain ⟨V, hv, -⟩ := hbase.exists_subset_of_mem_open
      (mem_univ (((fun _ ↦ false), (fun _ ↦ 0)) : Point)) isOpen_univ
    exact ⟨⟨V, hv⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat B
  let W (n : ℕ) := (e n).val ∩ {p : Point | p.1 n = true}
  have hw (n) : IsOpen (W n) :=
    (hbase.isOpen (e n).property).inter
      (show IsOpen ((fun p : Point ↦ p.1 n) ⁻¹' {true}) from
        (isOpen_discrete _).preimage (by fun_prop))
  refine ⟨(⋃ n, W n)ᶜ, (isOpen_iUnion hw).isClosed_compl, fun x h ↦ ?_, fun O ho ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.1 h
    exact Bool.false_ne_true hn.2
  · let t := fun n ↦ decide ((e n).val ⊆ O)
    refine ⟨t, fun x ↦ not_congr ?_⟩
    rw [mem_iUnion]
    constructor
    · rintro ⟨n, h, h'⟩
      exact of_decide_eq_true (show decide ((e n).val ⊆ O) = true from h') h
    · intro h
      obtain ⟨V, hv, hv', hs⟩ := hbase.exists_subset_of_mem_open h ho
      obtain ⟨n, hn⟩ := he ⟨V, hv⟩
      refine ⟨n, ?_, ?_⟩
      · rw [hn]
        exact hv'
      · change decide ((e n).val ⊆ O) = true
        rw [hn]
        exact decide_eq_true hs

private theorem obstruction {S : Set Point} (hd : CoveringDimLe 2 S) :
    ∃ O : Set Point, IsOpen O ∧ S ⊆ O ∧ ∀ t : Code, ∃ x, (t, x) ∉ O := by
  let c (i : Fin 3) (z : Point) : ℝ := z.2 i
  have hc (i) : Continuous (c i) :=
    continuous_subtypeVal.comp ((continuous_apply i).comp continuous_snd)
  let lo (i) := {z | c i z ≤ 1 / 4}
  let hi (i) := {z | 3 / 4 ≤ c i z}
  obtain ⟨P, hp, h0⟩ :=
    Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe
      (DimBasic.coveringDimLe_iff.1 hd)
      (fun i ↦ Subtype.val ⁻¹' lo i) (fun i ↦ Subtype.val ⁻¹' hi i) fun i ↦
        ⟨(isClosed_le (hc i) continuous_const).preimage continuous_subtypeVal,
          (isClosed_le continuous_const (hc i)).preimage continuous_subtypeVal,
          disjoint_left.2 fun x h1 h2 ↦ by
            have h3 : c i x.val ≤ 1 / 4 := h1
            have h4 : 3 / 4 ≤ c i x.val := h2
            linarith⟩
  let face (i : Fin 3) (a : unitInterval) := {z : Point | z.2 i = a}
  have hf (i a) : IsClosed (face i a) :=
    isClosed_eq ((continuous_apply _).comp continuous_snd) continuous_const
  have hl (i : Fin 3) : ∃ L : Set Point, IsPartitionBetween L (face i 0) (face i 1) ∧
      (Subtype.val ⁻¹' L : Set S) ⊆ P i :=
    WobblingLines.exists_partition_extension (N₀ := {z | c i z < 1 / 4})
      (N₁ := {z | 3 / 4 < c i z}) (hf _ _) (hf _ _)
      (isOpen_lt (hc _) continuous_const) (isOpen_lt continuous_const (hc _))
      (fun z hz ↦ by
        change (z.2 i : ℝ) < 1 / 4
        rw [show z.2 i = 0 from hz]
        norm_num)
      (fun z hz ↦ by
        change 3 / 4 < (z.2 i : ℝ)
        rw [show z.2 i = 1 from hz]
        norm_num)
      (fun x h ↦ le_of_lt (show c i x < 1 / 4 from h))
      (fun x h ↦ le_of_lt (show 3 / 4 < c i x from h))
      (disjoint_left.2 fun z hz hz' ↦ zero_ne_one ((show z.2 i = 0 from hz).symm.trans hz'))
      (hp i)
  choose L hL hP using hl
  refine ⟨(⋂ i, L i)ᶜ, (isClosed_iInter fun i ↦ (hL i).1).isOpen_compl, ?_, fun t ↦ ?_⟩
  · intro z hz h
    have hx : (⟨z, hz⟩ : S) ∈ ⋂ i, P i :=
      mem_iInter.2 fun i ↦ hP i (mem_iInter.1 h i)
    rw [h0] at hx
    exact hx
  · have ht : Continuous (Prod.mk t : Cube → Point) := continuous_const.prodMk continuous_id
    obtain ⟨x, hx⟩ := cube_partition_nonempty_iInter 3 (fun i ↦ Prod.mk t ⁻¹' L i) fun i ↦ by
      obtain ⟨h, U, V, hu, hv, huv, ha, hb, he⟩ := hL i
      refine ⟨h.preimage ht, _, _, hu.preimage ht, hv.preimage ht, huv.preimage _,
        fun x hx ↦ ha (a := (t, x)) hx, fun x hx ↦ hb (a := (t, x)) hx, ?_⟩
      rw [← preimage_union, he, preimage_compl]
    exact ⟨x, fun h ↦ h (mem_iInter.2 fun i ↦ mem_iInter.1 hx i)⟩

/-- A closed family in which meeting every nonempty fibre forces dimension at least three. -/
theorem family : ∃ K : Set Point, IsClosed K ∧ (∀ x, ((fun _ ↦ false), x) ∈ K) ∧
    ∀ S : Set Point, (∀ z ∈ K, ∃ w ∈ S, w.1 = z.1) → S ⊆ K → ¬ CoveringDimLe 2 S := by
  obtain ⟨K, hk, h0, hw⟩ := exists_family
  refine ⟨K, hk, h0, fun S hs hsk hd ↦ ?_⟩
  obtain ⟨O, ho, hso, hm⟩ := obstruction hd
  obtain ⟨t, ht⟩ := hw O ho
  obtain ⟨x, hx⟩ := hm t
  obtain ⟨⟨s, y⟩, hy, he⟩ := hs _ ((ht x).2 hx)
  change s = t at he
  subst s
  exact (ht y).1 (hsk hy) (hso hy)

end TopologyByExample.OpenProblems.Resolved.UnionProduct
