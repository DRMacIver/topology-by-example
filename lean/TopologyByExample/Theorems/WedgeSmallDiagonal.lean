/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeOfCopies
public import TopologyByExample.Theorems.SmallDiagonalProducts
import TopologyByExample.Theorems.SmallDiagonalCountability

/-!
# The small diagonal condition in a wedge of copies

The criterion coincides with that for the product. For uncountably
many off-diagonal pairs in single fibres we can pass to an uncountable
subfamily lying over a closed set missing the base point. Over such a
set the product embeds as a closed subspace without separation hypotheses.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

namespace Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L] {x₀ : X}

/-- The product over a closed set missing the base point embeds as a closed subspace. -/
theorem isClosedEmbedding_mk {K : Set X} (hc : IsClosed K) (he : x₀ ∉ K) :
    IsClosedEmbedding (fun p : {p : X × L // p.1 ∈ K} ↦ mk {x₀} p.val) := by
  refine .of_continuous_injective_isClosedMap ((continuous_mk _).comp continuous_subtypeVal)
    (fun p q h ↦ Subtype.ext ((mk_eq_iff.mp h).resolve_right fun e ↦ he (e.1 ▸ p.property)))
    (fun S hs ↦ ?_)
  have ha : IsClosed (Subtype.val '' S : Set (X × L)) :=
    (hc.preimage continuous_fst).isClosedEmbedding_subtypeVal.isClosedMap _ hs
  rw [← image_image, ← isOpen_compl_iff, isOpen_iff]
  have hk {p : X × L} (hp : p ∈ Subtype.val '' S) : p.1 ∈ K := by
    obtain ⟨q, _, rfl⟩ := hp
    exact q.property
  constructor
  · have heq : mk {x₀} ⁻¹' (mk {x₀} '' (Subtype.val '' S)) = Subtype.val '' S := by
      refine Subset.antisymm ?_ (subset_preimage_image _ _)
      rintro p ⟨q, hq, eq⟩
      rcases mk_eq_iff.mp eq with rfl | e
      · exact hq
      exact absurd (e.1 ▸ hk hq) he
    rw [preimage_compl, heq]
    exact ha.isOpen_compl
  rintro p (hp : p.1 = x₀) _
  refine ⟨Kᶜ, hc.isOpen_compl.mem_nhds (hp.symm ▸ he), ?_⟩
  rintro q hq ⟨a, ha, eq⟩
  have heq : a.1 = q.1 := congrArg (proj x₀) eq
  exact hq (heq ▸ hk ha)

omit [TopologicalSpace X] [TopologicalSpace L] in
private theorem countable_fibre [Countable L] (x : X) :
    ((proj x₀ : Copies {x₀} L → X) ⁻¹' {x}).Countable := by
  refine (countable_range (fibre x₀ x : L → _)).mono ?_
  rintro z hz
  obtain ⟨⟨a, l⟩, rfl⟩ := mk_surjective _ z
  obtain rfl : a = x := hz
  exact ⟨l, rfl⟩

omit [TopologicalSpace L] in
/-- Uncountably many pairs with a common projection in each pair can be thinned
to uncountably many pairs over a closed set missing the base point. -/
private theorem outside_vertex (h : SmallDiagonal X) (ht : T1Space X ∨ Countable L)
    (S : Set (Copies {x₀} L × Copies {x₀} L))
    (hs : ∀ p ∈ S, p.1 ≠ p.2 ∧ proj x₀ p.1 = proj x₀ p.2) (hu : ¬ S.Countable) :
    ∃ K : Set X, IsClosed K ∧ x₀ ∉ K ∧
      ¬(S ∩ {p | proj x₀ p.1 ∈ K}).Countable := by
  let f := fun p : Copies {x₀} L × Copies {x₀} L ↦ proj x₀ p.1
  by_contra! hn
  have hc : (f '' S).Countable := h.countable_of_remainder (x := x₀) fun U ho hx ↦ by
    refine ((hn Uᶜ ho.isClosed_compl (fun e ↦ e hx)).image f).mono ?_
    rintro x ⟨⟨p, hp, rfl⟩, hx⟩
    exact ⟨p, ⟨hp, hx⟩, rfl⟩
  have hk (x) (hx : x ∈ f '' S) : (S ∩ f ⁻¹' {x}).Countable := by
    rcases ht with ht | ht
    · obtain ⟨p, hp, rfl⟩ := hx
      exact hn _ isClosed_singleton fun e ↦
        (hs p hp).1 (eq_of_proj (Eq.symm e) ((hs p hp).2.symm.trans (Eq.symm e)))
    refine ((countable_fibre (x₀ := x₀) (L := L) x).prod (countable_fibre x)).mono ?_
    intro p hp
    exact ⟨hp.2, (hs p hp.1).2.symm.trans hp.2⟩
  apply hu
  have hb : (⋃ x ∈ f '' S, S ∩ f ⁻¹' {x}).Countable := hc.biUnion hk
  refine hb.mono ?_
  intro p hp
  exact mem_iUnion₂.mpr ⟨f p, mem_image_of_mem _ hp, hp, rfl⟩

/-- The product criterion suffices for a wedge. -/
theorem smallDiagonal (h : SmallDiagonal X) (k : SmallDiagonal L)
    (ht : T1Space X ∨ Countable L) (hu : T1Space L ∨ Countable X) :
    SmallDiagonal (Copies {x₀} L) := by
  let D := {p : Copies {x₀} L × Copies {x₀} L |
    p.1 ≠ p.2 ∧ proj x₀ p.1 = proj x₀ p.2}
  have hd : SmallDiagonal.On D := by
    intro S hs hS
    obtain ⟨K, hc, he, hn⟩ := outside_vertex h ht S (fun _ hp ↦ hs hp) hS
    have hp : SmallDiagonal {p : X × L // p.1 ∈ K} :=
      SmallDiagonal.of_injective continuous_subtypeVal Subtype.val_injective (h.prod k ht hu)
    have hm := (SmallDiagonal.iff_on.mp hp).image (isClosedEmbedding_mk hc he)
    obtain ⟨T, hT, ha⟩ := hm (S ∩ {p | proj x₀ p.1 ∈ K}) (by
      rintro ⟨z, w⟩ ⟨hs', hz⟩
      obtain ⟨v, rfl⟩ := mk_surjective _ z
      obtain ⟨u, rfl⟩ := mk_surjective _ w
      have hv : v.1 ∈ K := hz
      have hw : u.1 ∈ K := (show v.1 = u.1 from (hs hs').2) ▸ hv
      exact ⟨(⟨v, hv⟩, ⟨u, hw⟩), fun e ↦
        (hs hs').1 (congrArg (fun x ↦ mk {x₀} x.val) e), rfl⟩) hn
    exact ⟨T, hT.trans inter_subset_left, ha⟩
  have hf := SmallDiagonal.on_preimage (continuous_proj (x₀ := x₀) (L := L)) h
    (ht.imp_right (by intro hL x; exact countable_fibre x))
  refine SmallDiagonal.iff_on.mpr ((hf.union hd).mono ?_)
  intro p hp
  by_cases he : proj x₀ p.1 = proj x₀ p.2
  · exact .inr ⟨hp, he⟩
  exact .inl he

private theorem copies_t1 (h : SmallDiagonal (Copies {x₀} L)) :
    T1Space X ∨ Countable L := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  rw [t1Space_iff_specializes_imp_eq] at hn
  push Not at hn
  obtain ⟨x, y, hxy, he⟩ := hn
  let f := fun l : L ↦ (slice x₀ l x, slice x₀ l y)
  have hi : Function.Injective f := by
    intro a b eq
    rcases mk_eq_iff.mp (congrArg Prod.fst eq) with e | e
    · exact congrArg Prod.snd e
    rcases mk_eq_iff.mp (congrArg Prod.snd eq) with k | k
    · exact congrArg Prod.snd k
    exact absurd (e.1.trans k.1.symm) he
  rw [← countable_univ_iff]
  refine countable_of_injective_of_countable_image hi.injOn (h.countable_specializing.mono ?_)
  rintro p ⟨l, _, rfl⟩
  exact ⟨fun e ↦ he ((isEmbedding_slice l).injective e), slice x₀ l y,
    hxy.map ((continuous_slice l).prodMk (continuous_const (y := slice x₀ l y)))⟩

private theorem labels_t1 (h : SmallDiagonal (Copies {x₀} L)) :
    T1Space L ∨ Countable X := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  rw [t1Space_iff_specializes_imp_eq] at hn
  push Not at hn
  obtain ⟨l, m, hlm, he⟩ := hn
  rw [← countable_univ_iff]
  refine ((h.countable_specializing.image (fun p ↦ proj x₀ p.1)).insert x₀).mono ?_
  intro x _
  by_cases hx : x = x₀
  · exact .inl hx
  refine .inr ⟨(fibre x₀ x l, fibre x₀ x m), ⟨?_, fibre x₀ x m, ?_⟩, rfl⟩
  · intro eq
    exact he (congrArg Prod.snd ((mk_eq_iff.mp eq).resolve_right fun e ↦ hx e.1))
  exact hlm.map ((continuous_fibre x).prodMk (continuous_const (y := fibre x₀ x m)))

end Copies

namespace WedgeOfCopies

open Copies

variable {X L : Type*} [TopologicalSpace X] [TopologicalSpace L]
  [Nontrivial X] [Nonempty L]

/-- The exact product criterion for a small diagonal applies to wedges as well. -/
theorem smallDiagonal_iff : SmallDiagonal (WedgeOfCopies X L) ↔
    SmallDiagonal X ∧ SmallDiagonal L ∧
      (T1Space X ∨ Countable L) ∧ (T1Space L ∨ Countable X) := by
  unfold WedgeOfCopies
  rw [base_eq]
  refine ⟨fun h ↦ ?_, fun ⟨h, k, ht, hu⟩ ↦ Copies.smallDiagonal h k ht hu⟩
  let l := Classical.arbitrary L
  obtain ⟨x, hx⟩ := exists_ne (basePoint X)
  have hi : Function.Injective (fibre (basePoint X) x : L → _) := by
    intro a b eq
    exact congrArg Prod.snd ((mk_eq_iff.mp eq).resolve_right fun e ↦ hx e.1)
  exact ⟨SmallDiagonal.of_injective (continuous_slice l) (isEmbedding_slice l).injective h,
    SmallDiagonal.of_injective (continuous_fibre x) hi h, copies_t1 h, labels_t1 h⟩

end WedgeOfCopies

end TopologyByExample
