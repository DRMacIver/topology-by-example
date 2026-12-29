/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Family

/-!
# The sum of a family of P-ideals

Given countably many members of the sum, number both the members and their
active indices. At each index choose an almost upper bound for the sections,
enlarged to contain every section of a member numbered below the index.
Thus each member has exceptions at only finitely many indices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.IdealFamily

open TransitiveModel
open FarRelationRows (fst fst_pair definable_fst fst_mem)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Y X A B f g i n : ZFSet.{u}}

private theorem finite_initial (hf : IsInjection A ZFSet.omega f) (hn : n ∈ ZFSet.omega) :
    {a | a ∈ A ∧ apply f a ∈ n}.Finite :=
  Set.Finite.of_finite_image (f := apply f) ((finite_of_mem_omega hn).subset (by
    rintro _ ⟨a, ha, rfl⟩
    exact ha.2)) fun _ h₁ _ h₂ ↦ hf.apply_inj h₁.1 h₂.1

/-- The active indices of a countable set form a countable set. -/
theorem countable_dom (hB : B ∈ V) (hc : IsCountableIn V B) : IsCountableIn V (dom B) := by
  refine SouslinPair.countable_of_relation (dom_mem hB) hB hc
    (R := fun i z ↦ i = fst z) (by zfdef [definable_fst])
    (fun i hi ↦ ?_) fun _ _ _ _ _ _ h h' ↦ h.trans h'.symm
  obtain ⟨x, hx⟩ := mem_dom.mp hi
  exact ⟨_, hx, fst_pair.symm⟩

variable (S : IdealFamily V Y X)

include S

private theorem contains_sections (hi : i ∈ Y) {B : Set ZFSet.{u}} (hf : B.Finite)
    (h : ∀ a ∈ B, a ∈ S.sum) : ∃ d ∈ S.I i, ∀ a ∈ B, fibre X i a ⊆ d := by
  induction B, hf using Set.Finite.induction_on with
  | empty => exact ⟨_, (S.valid hi).empty, fun _ ha ↦ ha.elim⟩
  | @insert a B _ _ ih =>
    obtain ⟨d, hd, hs⟩ := ih fun b hb ↦ h b (Set.mem_insert_of_mem _ hb)
    refine ⟨_, (S.valid hi).add (S.project (h _ (Set.mem_insert _ _)) hi) hd, ?_⟩
    rintro _ (rfl | hb) _ hx
    exacts [ZFSet.mem_union.mpr (.inl hx), ZFSet.mem_union.mpr (.inr (hs _ hb hx))]

/-- An almost upper bound at one index which contains a prescribed finite
initial segment of the family there. -/
private theorem upper_at (hA : A ∈ V) (hs : A ⊆ S.sum) (hc : IsCountableIn V A)
    (hf : IsInjection A ZFSet.omega f) (hi : i ∈ Y) (hn : n ∈ ZFSet.omega) :
    ∃ d ∈ S.I i, ∀ a ∈ A, Almost (finSubsetsIn V X) (fibre X i a) d ∧
      (apply f a ∈ n → fibre X i a ⊆ d) := by
  have hiV := trans S.index hi
  have hX := S.space
  obtain ⟨F, hF, hfF, he⟩ := exists_selector_of_definable hA (S.valid hi).mem
    (P := fun a z ↦ z = fibre X i a) (by unfold fibre; zfdef)
    fun _ ha ↦ ⟨_, S.project (hs ha) hi, rfl⟩
  obtain ⟨c, hc, hu⟩ := (S.valid hi).upper (ran_mem hF) (ran_subset_of_isFunc hfF)
    (isCountableIn_ran hA hc hF hfF)
  obtain ⟨d, hd, hk⟩ := S.contains_sections hi (finite_initial hf hn) fun _ ha ↦ hs ha.1
  refine ⟨_, (S.valid hi).add hc hd, fun a ha ↦ ⟨?_, fun hn _ hx ↦
    ZFSet.mem_union.mpr (.inr (hk _ ⟨ha, hn⟩ hx))⟩⟩
  obtain ⟨t, ht, hm⟩ := hu _ (apply_mem_ran_of_isFunc hfF ha)
  rw [he _ ha] at hm
  exact ⟨_, ht, fun x hx hn ↦ ZFSet.mem_union.mpr (.inl (hm x hx hn))⟩

/-- Choose the upper bounds for all the active indices inside the model. -/
private theorem bounds (hA : A ∈ V) (hs : A ⊆ S.sum) (hc : IsCountableIn V A)
    (hf : f ∈ V) (hf' : IsInjection A ZFSet.omega f) (hB : B ∈ V) (hBY : B ⊆ Y)
    (hg : g ∈ V) (hg' : IsInjection B ZFSet.omega g) :
    ∃ D ∈ V, ∀ i ∈ B, apply D i ∈ S.I i ∧ ∀ a ∈ A,
      Almost (finSubsetsIn V X) (fibre X i a) (apply D i) ∧
        (apply f a ∈ apply g i → fibre X i a ⊆ apply D i) := by
  let R (i a : ZFSet.{u}) := a ∈ S.I i
  have hR : Definable2 V R := S.definable
  have hX := S.space
  have ht := finSubsetsIn_mem hX
  obtain ⟨D, hD, -, h⟩ := exists_selector_of_definable hB (powersetIn_mem hX)
    (P := fun i d ↦ R i d ∧ ∀ a ∈ A, Almost (finSubsetsIn V X) (fibre X i a) d ∧
      (apply f a ∈ apply g i → fibre X i a ⊆ d))
    (by unfold Almost fibre; zfdef [hR]) fun i hi ↦ by
      obtain ⟨d, hd, h⟩ := S.upper_at hA hs hc hf' (hBY hi) (apply_mem_codomain hg'.1 hi)
      have T := S.valid (hBY hi)
      exact ⟨_, (mem_powersetIn hX).mpr ⟨trans T.mem hd, T.sub hd⟩, hd, h⟩
  exact ⟨_, hD, h⟩

/-- A countable family in the sum has an upper bound modulo finite sets. -/
theorem upper (hA : A ∈ V) (hs : A ⊆ S.sum) (hc : IsCountableIn V A) :
    ∃ d ∈ S.sum, ∀ a ∈ A, Almost (finSubsetsIn V (ZFSet.prod Y X)) a d := by
  let B := ZFSet.sUnion A
  have hB := sUnion_mem hA
  have hbc := isCountableIn_sUnion_of_isCountableIn hA hc fun _ h ↦ S.countable (hs h)
  have hb : B ⊆ ZFSet.prod Y X := fun _ h ↦ by
    obtain ⟨a, ha, hx⟩ := ZFSet.mem_sUnion.mp h
    exact S.sub (hs ha) hx
  have hY : dom B ⊆ Y := fun _ h ↦ by
    obtain ⟨x, hx⟩ := mem_dom.mp h
    exact (ZFSet.pair_mem_prod.mp (hb hx)).1
  obtain ⟨f, hf, hf'⟩ := hc
  obtain ⟨g, hg, hg'⟩ := countable_dom hB hbc
  obtain ⟨D, hD, hd⟩ := S.bounds hA hs ⟨f, hf, hf'⟩ hf hf' (dom_mem hB) hY hg hg'
  let d := ZFSet.sep (fun z ↦ FarRelationRows.snd z ∈ apply D (fst z)) B
  have hdV : d ∈ V := by
    refine sep_mem_of_definable ?_ hB
    zfdef [definable_fst, FarRelationRows.definable_snd]
      <;> first | exact fun _ ↦ fst_mem | exact fun _ ↦ FarRelationRows.snd_mem
  have hmem (i x) : ZFSet.pair i x ∈ d ↔ ZFSet.pair i x ∈ B ∧ x ∈ apply D i := by
    rw [ZFSet.mem_sep, fst_pair, FarRelationRows.snd_pair]
  refine ⟨d, S.mem_sum.mpr ⟨hdV, ZFSet.sep_subset.trans hb,
    isCountableIn_of_subset hdV hB ZFSet.sep_subset hbc, ?_⟩, fun a ha ↦ ?_⟩
  · intro i hi
    have hv := fibre_mem S.space (trans S.index hi) hdV
    by_cases h : i ∈ dom B
    · exact (S.valid hi).mono hv (fun _ hx ↦ ((hmem _ _).mp (mem_fibre.mp hx).2).2)
        (hd _ h).1
    exact (S.valid hi).mono hv (fun x hx ↦ (h (mem_dom.mpr
      ⟨x, ((hmem _ _).mp (mem_fibre.mp hx).2).1⟩)).elim) (S.valid hi).empty
  · let E := {i | i ∈ dom B ∧ apply g i ∈ insert (apply f a) (apply f a)}
    have he : E.Finite := finite_initial hg' (ZFSet.omega_succ (apply_mem_codomain hf'.1 ha))
    let T (i : ZFSet.{u}) := {z | z ∈ a ∧ z ∉ d ∧ fst z = i}
    have ht (i) (hi : i ∈ E) : (T i).Finite := by
      obtain ⟨t, ht, hh⟩ := ((hd i hi.1).2 a ha).1
      refine ((finite_of_mem_finSubsetsIn S.space ht).image (ZFSet.pair i)).subset ?_
      rintro z ⟨hz, hn, he⟩
      obtain ⟨j, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (S.sub (hs ha) hz)
      rw [fst_pair] at he
      subst j
      exact ⟨x, by_contra fun h ↦ hn ((hmem _ _).mpr ⟨ZFSet.mem_sUnion.mpr ⟨a, ha, hz⟩,
        hh _ (mem_fibre.mpr ⟨hx, hz⟩) h⟩), rfl⟩
    refine ⟨a \ d, mem_finSubsetsIn_of_finite S.prod_mem ((he.biUnion ht).subset ?_)
      (fun _ h ↦ S.sub (hs ha) (ZFSet.mem_sdiff.mp h).1),
      fun _ hz hn ↦ by_contra fun h ↦ hn (ZFSet.mem_sdiff.mpr ⟨hz, h⟩)⟩
    intro z hz
    obtain ⟨hz, hn⟩ := ZFSet.mem_sdiff.mp hz
    obtain ⟨i, -, x, hx, rfl⟩ := ZFSet.mem_prod.mp (S.sub (hs ha) hz)
    have h := ZFSet.mem_sUnion.mpr ⟨a, ha, hz⟩
    have hi : i ∈ dom B := mem_dom.mpr ⟨x, h⟩
    refine Set.mem_iUnion₂.mpr ⟨i, ⟨hi, ?_⟩, hz, hn, fst_pair⟩
    rcases (isOrdinal_omega.mem (apply_mem_codomain hg'.1 hi)).mem_trichotomous
      (isOrdinal_omega.mem (apply_mem_codomain hf'.1 ha)) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ hlt
    · exact ZFSet.mem_insert_iff.mpr (.inl heq)
    · exact (hn ((hmem _ _).mpr ⟨h, ((hd _ hi).2 a ha).2 hgt
        (mem_fibre.mpr ⟨hx, hz⟩)⟩)).elim

/-- The countable sets in the sum form a P-ideal on the product. -/
theorem isPIdeal : IsPIdeal V (ZFSet.prod Y X) S.sum where
  space := S.prod_mem
  mem := S.sum_mem
  sub _ := S.sub
  countable _ := S.countable
  empty := S.empty
  adjoin _ _ := S.adjoin
  add _ _ := S.add
  mono _ _ := S.mono
  upper _ := S.upper

end TopologyByExample.Forcing.ThinSets.IdealFamily
