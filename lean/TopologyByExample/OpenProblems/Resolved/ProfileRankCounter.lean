/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileRankSpace
import TopologyByExample.OpenProblems.Resolved.ProfileRankCovers
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A point-countable base outside the second generation

Reflect countably many hull bounds at a limit rank. At that rank,
density of the whole-fibre tests on a common patch implies that each
open test is dense on one fixed fibre. The Baire property of the fibre
gives a contradiction.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.MobiRanks

open Opit1MobiOrderedCpMauldin

variable {Y : Type} [TopologicalSpace Y] {q : Y → Line} {D : Set (Set Y)}

private theorem reflect (hb : IsTopologicalBasis D) (hq : IsOpenMap q)
    (hc : ∀ x, {U ∈ D | x ∈ q '' U}.Countable) (γ : OmegaOne)
    (f : Set Y → ℕ → OmegaOne) :
    ∃ (δ : OmegaOne) (L : Set (Set Y)), γ < δ ∧ L.Countable ∧
      (∀ U ∈ L, U ∈ D) ∧ (∀ U ∈ L, ∀ j, f U j < δ) ∧
      ∀ t : Line, level t = δ → ∀ U ∈ D, t ∈ q '' U → U ∈ L := by
  classical
  let S (η : OmegaOne) := {U ∈ D | ∃ n, (intervals n).Nonempty ∧
    patch (intervals n) η ⊆ q '' U}
  have hs (η : OmegaOne) : (S η).Countable := by
    have : Nonempty Line := ⟨⟨0⟩⟩
    choose! x hx using fun (n : ℕ) (hn : (intervals n).Nonempty) ↦
      patch_ne (interval_open n) hn η
    refine (countable_iUnion fun n ↦ hc (x n)).mono ?_
    rintro U ⟨hu, n, hn, hh⟩
    exact mem_iUnion.mpr ⟨n, hu, hh (hx n hn)⟩
  have bound (η : OmegaOne) : ∃ β > η, ∀ U ∈ S η, ∀ j, f U j < β := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
      (((hs η).biUnion fun U _ ↦ countable_range (f U)).insert η)
    obtain ⟨β, hβ⟩ := exists_gt b
    exact ⟨β, (hb (mem_insert _ _)).trans_lt hβ, fun U hu j ↦
      (hb (.inr (mem_iUnion₂.mpr ⟨U, hu, mem_range_self j⟩))).trans_lt hβ⟩
  choose F hF hbound using bound
  let g : ℕ → OmegaOne := Nat.rec γ fun _ a ↦ F a
  let δ := ⨆ n, g n
  have hle (n) : g n ≤ δ := le_ciSup (OmegaOne.bddAbove_of_countable (countable_range g)) n
  have hlt (n) : g n < δ := (hF (g n)).trans_le (hle (n + 1))
  refine ⟨δ, ⋃ n, S (g n), hlt 0, countable_iUnion fun _ ↦ hs _, ?_, ?_, ?_⟩
  · intro U hu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact hn.1
  · intro U hu j
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    exact (hbound _ _ hn j).trans (hlt (n + 1))
  intro t ht U hu htu
  obtain ⟨n, α, hm, hh⟩ := refine_patch (hq U (hb.isOpen hu)) htu
  obtain ⟨k, hk⟩ := exists_lt_of_lt_ciSup (show α < δ from hm.2.trans_eq ht)
  exact mem_iUnion.mpr ⟨k, hu, n, ⟨_, hm.1⟩, fun _ hx ↦ hh ⟨hx.1, hk.trans hx.2⟩⟩

private theorem local_closure {P U : Set Y} {R : Set Line}
    (hq : IsOpenMap q) (hu : IsOpen U) (hr : IsOpen R)
    (h : R ⊆ closure {x | q ⁻¹' {x} ⊆ P}) :
    q '' U ∩ R ⊆ closure (q '' (U ∩ P) ∩ R) := by
  intro t ht
  refine mem_closure_iff.mpr fun V hv htv ↦ ?_
  obtain ⟨s, ⟨hs, ⟨⟨y, hy, rfl⟩, hr'⟩⟩, hp⟩ := mem_closure_iff.mp (h ht.2) _
    (hv.inter ((hq _ hu).inter hr)) ⟨htv, ht⟩
  exact ⟨q y, hs, ⟨y, ⟨hy, hp (show y ∈ q ⁻¹' {q y} from rfl)⟩, rfl⟩, hr'⟩

private theorem common_fiber {P : ℕ → Set Y} {I : Set ℝ} {γ : OmegaOne}
    (hb : IsTopologicalBasis D) (hq : IsOpenMap q)
    (hc : ∀ x, {U ∈ D | x ∈ q '' U}.Countable)
    (hp : ∀ j, IsOpen (P j)) (hi : IsOpen I) (hne : I.Nonempty)
    (hd : ∀ j, patch I γ ⊆ closure {x | q ⁻¹' {x} ⊆ P j}) :
    ∃ t, ∀ U ∈ D, t ∈ q '' U → ∀ j, t ∈ q '' (U ∩ P j) := by
  let W (U : Set Y) (j : ℕ) := q '' (U ∩ P j) ∩ patch I γ
  obtain ⟨δ, L, hg, hL, hLD, hf, ht⟩ := reflect hb hq hc γ fun U j ↦ cutoff (W U j)
  let S (i : L × ℕ) := hull (W i.1.val i.2)
  let T (i : L × ℕ) := S i ∪ (closure (S i))ᶜ
  have ho (i : L × ℕ) : IsOpen (T i) := (open_hull _).union isClosed_closure.isOpen_compl
  have dense (i : L × ℕ) : Dense (T i) := by
    intro x
    by_cases h : x ∈ closure (S i)
    · exact closure_mono subset_union_left h
    exact subset_closure (mem_union_right _ h)
  have := hL.to_subtype
  obtain ⟨t, hx, hy, he⟩ := realize hi hne (IsGδ.iInter fun i ↦ (ho i).isGδ)
    (dense_iInter_of_isOpen ho dense) (bot_le.trans_lt hg)
  refine ⟨t, fun U hu htu j ↦ ?_⟩
  have hm := ht t he U hu htu
  have hoU := hb.isOpen (hLD U hm)
  have hpatch := open_patch hi γ
  have hw : IsOpen (W U j) := (hq _ (hoU.inter (hp j))).inter hpatch
  have hcl := hull_subset_closure hw (local_closure hq hoU hpatch (hd j))
  have ht' := hull_mem ((hq _ hoU).inter hpatch) (t := t) ⟨htu, hx, hg.trans_eq he.symm⟩
  have hhm : t.val ∈ hull (W U j) :=
    (mem_iInter.mp hy (⟨U, hm⟩, j)).resolve_right (fun h ↦ h (hcl ht'))
  exact (of_hull ((hf U hm j).trans_eq he.symm) hhm).1


private theorem impossible {M : Type} [TopologicalSpace M] [MetrizableSpace M] [T1Space Y]
    {p : M → Y} (hp : IsOpenBicompactMap p) (hq : IsOpenBicompactMap q) : False := by
  obtain ⟨B, P, I, γ, hb, hc, ho, hn, hi, hne, hd⟩ := data hp hq
  obtain ⟨t, ht⟩ := common_fiber hb hq.2.1 hc ho hi hne hd
  let K := q ⁻¹' {t}
  have : T2Space K := (hq.2.2.2 t).2
  have : CompactSpace K := isCompact_iff_compactSpace.mp (hq.2.2.2 t).1
  obtain ⟨y, hy⟩ := hq.2.2.1 t
  have : Nonempty K := ⟨⟨y, hy⟩⟩
  let V (j : ℕ) := (Subtype.val : K → Y) ⁻¹' P j
  have hv (j : ℕ) : IsOpen (V j) := (ho j).preimage continuous_subtypeVal
  have dense (j : ℕ) : Dense (V j) := by
    refine dense_iff_inter_open.mpr fun U hu hne ↦ ?_
    obtain ⟨G, hg, rfl⟩ := isOpen_induced_iff.mp hu
    obtain ⟨x, hx⟩ := hne
    obtain ⟨W, hw, hm, hs⟩ := hb.exists_subset_of_mem_open hx hg
    obtain ⟨z, ⟨hz, hpz⟩, he⟩ := ht _ hw ⟨x.val, hm, x.property⟩ j
    exact ⟨⟨z, he⟩, hs hz, hpz⟩
  obtain ⟨z, hz⟩ := (dense_iInter_of_isOpen hv dense).nonempty
  exact hn z.val fun j ↦ show z ∈ V j from mem_iInter.mp hz j


/-- The refinement of the line cannot be obtained by two open bicompact
maps, even when only T₁ is required at the intermediate stage. -/
public theorem not_second : ¬ InMobiGen @IsT1Class @AnySpaceClass @AnyFiberClass 2 Line := by
  rintro ⟨X, t, hm, _, hsep, h, ⟨e⟩⟩
  obtain ⟨p, hp, _⟩ := h 0
  obtain ⟨q, hq, _⟩ := h 1
  have : MetrizableSpace (X 0) := hm
  have : T1Space (X 1) := hsep 1 (by decide)
  have hq' : IsOpenBicompactMap (e ∘ q) := by
    refine ⟨e.continuous.comp hq.1, e.isOpenMap.comp hq.2.1,
      e.surjective.comp hq.2.2.1, fun z ↦ ?_⟩
    have he : (e ∘ q) ⁻¹' {z} = q ⁻¹' {e.symm z} := by
      ext
      exact e.toEquiv.eq_symm_apply.symm
    rw [he]
    exact hq.2.2.2 _
  exact impossible (M := X 0) (Y := X 1) hp hq'

/-- A Hausdorff space with point-countable base beyond the second generation. -/
public theorem counterexample :
    ∃ (X : Type) (_ : TopologicalSpace X), T2Space X ∧ HasPointCountableBase X ∧
      ¬ InMobiGen @IsT1Class @AnySpaceClass @AnyFiberClass 2 X :=
  ⟨Line, inferInstance, inferInstance, point_countable, not_second⟩

assert_standard_axioms counterexample
assert_standard_axioms not_second

end TopologyByExample.OpenProblems.Resolved.MobiRanks
