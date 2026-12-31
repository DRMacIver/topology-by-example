/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Step
import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Subsets of sets of the ground model at a successor stage

A subset of a set of the ground model in the extension by a successor stage is given by a table in
the previous extension, and the last coordinates of the generic filter meet the dense sets of the
previous extension. In three cases every subset of a countable set of the ground model belongs to an
earlier extension: the trivial stage, a stage whose relation is not used, and a stage whose relation
settles all countably many questions densely.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- For each relation in `N` between `W` and `I` which passes to `R`-smaller elements of `W`,
densely many elements of `W` decide all members of `I`. -/
@[expose] def Settles (N : Set ZFSet.{u}) (W I R : ZFSet.{u}) : Prop :=
  ∀ E ∈ N, E ⊆ ZFSet.prod W I →
    (∀ ζ ∈ W, ∀ η ∈ W, ZFSet.pair ζ η ∈ R → ∀ i ∈ I, ZFSet.pair η i ∈ E → ZFSet.pair ζ i ∈ E) →
    ∀ ζ ∈ W, ∃ ζ' ∈ W, ZFSet.pair ζ' ζ ∈ R ∧
    ∀ i ∈ I, ZFSet.pair ζ' i ∈ E ∨ ∀ η ∈ W, ZFSet.pair η ζ' ∈ R → ZFSet.pair η i ∉ E

/-- A relation which settles all questions in a set settles those in each subset. -/
theorem Settles.of_subset {N : Set ZFSet.{u}} {W I J R : ZFSet.{u}} (h : Settles N W I R)
    (hJ : J ⊆ I) : Settles N W J R := by
  intro E hE hEs hm ζ hζ
  obtain ⟨ζ', hζ', hle, h⟩ := h E hE (fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hEs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hJ hb⟩) (fun ζ hζ η hη hle i _ hi ↦
      hm ζ hζ η hη hle i (ZFSet.pair_mem_prod.mp (hEs hi)).2 hi) ζ hζ
  exact ⟨ζ', hζ', hle, fun i hi ↦ h i (hJ hi)⟩

namespace Book

variable {M : CTM.{u}} {B : Book M} {β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The empty stage adds no sets. -/
theorem no_new_zero (hG : IsGeneric (B.poset (α := ∅) (B.index_lt
      (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)))) G)
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ M.carrier :=
  (fsFrame M.carrier).no_new_zero (hb := B.mem) (hbf := B.func) (B.index_lt
    (omega_subset_alephNatIn 2 (zfNat_mem_omega 0))) hG hI hC hCI

/-- A stage whose relation is not used adds no subset of a ground-model set. -/
theorem no_new_bad (hβ : β ∈ aleph2In M.carrier) (hbad : ¬ B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ (M.extend _ hK).carrier :=
  (fsFrame M.carrier).no_new_bad (hb := B.mem) (hbf := B.func) (hβ := hβ)
    (hα := B.index_succ hβ) hbad hG hK hI hC hCI

/-- Restricting a condition after adding one coordinate. -/
theorem restrict_insert (B : Book M) (hβ : β ∈ aleph2In M.carrier) {u η : ZFSet.{u}}
    (hu : u ∈ fsDomain M.carrier β) (hη : η ∈ aleph1In M.carrier)
    (hq : insert (ZFSet.pair β η) u ∈ fsDomain M.carrier (insert β β)) :
    restrict (insert (ZFSet.pair β η) u) β = u := by
  refine (restrict_eq_iff B hβ hq hu).mpr
    ⟨fun z hz ↦ ZFSet.mem_insert_of_mem _ hz, fun z hz ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
  exacts [.inr ⟨η, hη, rfl⟩, .inl hz]

section

variable {U : BookFrame M} {B : Book M U}

/-- The values at `β` of the members of the generic filter are their last coordinates. -/
private theorem mem_coord_iff (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G) {ξ : ZFSet.{u}} :
    ξ ∈ U.frame.coord (genericSet (B.poset (B.index_succ hβ)) G) β ↔
      ∃ q ∈ G, β ∈ dom q ∧ apply q β = ξ := by
  refine (U.frame.mem_coord hG.subset).trans
    ⟨fun ⟨_, q, hq, h⟩ ↦ ⟨q, hq, mem_dom.mpr ⟨_, h⟩, ?_⟩, ?_⟩
  · exact apply_eq_of_mem
      ((U.frame.mem_conds (B.index_mem (B.index_succ hβ))).mp (hG.subset hq)).2.2.1 h
  · rintro ⟨q, hq, hqd, rfl⟩
    exact ⟨(dom_apply_label (B.index_succ hβ) (hG.subset hq) hqd).1, q, hq,
      (dom_apply_label (B.index_succ hβ) (hG.subset hq) hqd).2⟩

/-- The last coordinates of a generic filter meet every dense set of the previous extension. -/
theorem exists_top_mem_label (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {D : ZFSet.{u}}
    (hD : D ∈ (M.extend _ hK).carrier)
    (hdense : ∀ ζ ∈ U.frame.W, ∃ η ∈ D, η ∈ U.frame.W ∧
      ZFSet.pair η ζ ∈ B.rel hβ (B.res G β)) :
    ∃ q ∈ G, β ∈ dom q ∧ apply q β ∈ D := by
  simp only [rel_eq] at hdense
  obtain ⟨ξ, hξ, hξD⟩ := U.frame.coord_meets (hb := B.mem) (hbf := B.func) (hβ := hβ)
    (hα := B.index_succ hβ) hG hK hD hdense
  obtain ⟨q, hq, hqd, rfl⟩ := (mem_coord_iff hβ hG).mp hξ
  exact ⟨q, hq, hqd, hξD⟩

/-- A subset of a ground-model set in the extension by a successor stage is given by a table in the
previous extension, whose rows are indexed by the conditions of the last iterand. -/
theorem exists_succ_table (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier) (hC : C ∈ (M.extend _ hG).carrier) :
    ∃ Y ∈ (M.extend _ hK).carrier,
      (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ B.rel hβ (B.res G β) → ZFSet.pair ζ i ∈ Y →
        ZFSet.pair ζ' i ∈ Y) ∧
      ∀ i ∈ I, i ∈ C ↔ ∃ q ∈ G, β ∈ dom q ∧ ZFSet.pair (apply q β) i ∈ Y := by
  simp only [rel_eq]
  obtain ⟨Y, hY, hd, h⟩ := U.frame.exists_succ_table (hb := B.mem) (hbf := B.func)
    (hβ := hβ) (hα := B.index_succ hβ) hgood hG hK hI hC
  refine ⟨Y, hY, hd, fun i hi ↦ (h i hi).trans ⟨fun ⟨ζ, hζ, h⟩ ↦ ?_, fun ⟨q, hq, hqd, h⟩ ↦
    ⟨_, (mem_coord_iff hβ hG).mpr ⟨q, hq, hqd, rfl⟩, h⟩⟩⟩
  obtain ⟨q, hq, hqd, rfl⟩ := (mem_coord_iff hβ hG).mp hζ
  exact ⟨q, hq, hqd, h⟩

end

/-- The last coordinates meet every dense set, in the standard frame. -/
theorem exists_top_mem (hβ : β ∈ aleph2In M.carrier)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {D : ZFSet.{u}}
    (hD : D ∈ (M.extend _ hK).carrier)
    (hdense : ∀ ζ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧
      ZFSet.pair η ζ ∈ B.rel hβ (B.res G β)) :
    ∃ q ∈ G, β ∈ dom q ∧ apply q β ∈ D :=
  exists_top_mem_label hβ hG hK hD hdense

/-- A stage whose relation settles all relations between `ω₁` and `I` adds no subset of `I`. -/
theorem no_new_settles (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    {I C : ZFSet.{u}} (hI : I ∈ M.carrier)
    (hS : Settles (M.extend _ hK).carrier (aleph1In M.carrier) I (B.rel hβ (B.res G β)))
    (hC : C ∈ (M.extend _ hG).carrier) (hCI : C ⊆ I) :
    C ∈ (M.extend _ hK).carrier := by
  have hi := B.index_succ hβ
  have hil := B.index_lt hβ
  have hs : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hMN : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hWN := hMN (aleph1In_mem (M := M.carrier))
  have hIN := hMN hI
  obtain ⟨R, hRe⟩ : ∃ R, R = B.rel hβ (B.res G β) := ⟨_, rfl⟩
  have hR : R ∈ (M.extend _ hK).carrier := hRe ▸
    fsEvalRel_mem_ext hMN (name_mem hβ) (genericSet_mem_genericExtension _ hK.toIsFilter)
  obtain ⟨Y, hY, hYd, hYC⟩ := exists_succ_table hβ hgood hG hK hI hC
  rw [← hRe] at hYd hS
  obtain ⟨q, hqG, hqd, hqS⟩ := exists_top_mem hβ hG hK (D := ZFSet.sep (fun ζ ↦ ∀ i ∈ I,
      ZFSet.pair ζ i ∈ Y ∨ ∀ η ∈ aleph1In M.carrier, ZFSet.pair η ζ ∈ R → ZFSet.pair η i ∉ Y)
        (aleph1In M.carrier)) (sep_mem_of_definable (by zfdef) hWN) fun ζ hζ ↦ by
    obtain ⟨ζ', hζ', hle, h⟩ := hS (ZFSet.pairSep (fun ζ i ↦ ZFSet.pair ζ i ∈ Y)
        (aleph1In M.carrier) I) (pairSep_mem (by unfold Definable2; zfdef) hWN hIN) (fun z hz ↦ by
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩) (fun ζ hζ η _ hle i hi h ↦
        pair_mem_pairSep.mpr ⟨hζ, hi, hYd _ _ _ hle (pair_mem_pairSep.mp h).2.2⟩) ζ hζ
    refine ⟨ζ', ZFSet.mem_sep.mpr ⟨hζ', fun i hi ↦ ?_⟩, hζ', hRe ▸ hle⟩
    rcases h i hi with h | h
    · have h := pair_mem_pairSep.mp h
      exact .inl h.2.2
    · exact .inr fun η hη hle h' ↦ h η hη hle (pair_mem_pairSep.mpr ⟨hη, hi, h'⟩)
  have hqN := trans hWN (dom_apply hi (hG.subset hqG) hqd).1
  have he : C = ZFSet.sep (fun i ↦ ZFSet.pair (apply q β) i ∈ Y) I := by
    ext i
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hCI h, ?_⟩, fun h ↦ ?_⟩
    · obtain ⟨p, hp, hpd, hpY⟩ := (hYC i (hCI h)).mp h
      refine ((ZFSet.mem_sep.mp hqS).2 i (hCI h)).resolve_right fun hno ↦ ?_
      obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
      have hrK := restrict_mem_res hi hil hs hG hr
      have hrd := ((mem_fsIterLe_iff (B.index_subset hi) (B.index_mem hi)).mp hrq).2.2.1 hqd
      exact hno _ (dom_apply hi (hG.subset hr) hrd).1 (hRe ▸ rel_of_le hβ hgood hK hrq hqd hrK)
        (hYd _ _ _ (hRe ▸ rel_of_le hβ hgood hK hrp hpd hrK) hpY)
    · obtain ⟨hi, h⟩ := ZFSet.mem_sep.mp h
      exact (hYC i hi).mpr ⟨q, hqG, hqd, h⟩
  exact he ▸ sep_mem_of_definable (by zfdef) hIN

end Book

end TopologyByExample.Forcing
