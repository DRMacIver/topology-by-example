/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import Mathlib.SetTheory.Cardinal.Cofinality.Club

/-!
# Generalized tower and pseudointersection numbers under GCH

At an uncountable regular cardinal κ, every family of size at most κ with the
strong intersection property admits a diagonal pseudointersection. Under GCH,
list all subsets in κ⁺ steps. At each step take a diagonal intersection of the
previous clubs and thin it to miss κ points of the current set if it has size κ.
The resulting tower of clubs witnesses the reverse bound.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.RegularClubTowers

open PorterWoodsMonkSetTheory

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [IsRegularCardinalOrder I]

private theorem large {X : Set I} (hx : IsCofinal X) : #X = #I :=
  (mk_subtype_le _).antisymm (by simpa using cof_le hx)

private theorem above (h : ℵ₀ < #I) {X : Set I} (hx : #X = #I) (i : I) :
    ∃ x ∈ X, i < x := by
  by_contra! hn
  have sub : X ⊆ Iic i := fun x hx => hn x hx
  exact (mk_Iic_lt i ord_cardinalMk h.le).not_ge (hx.ge.trans (mk_le_mk_of_subset sub))

private theorem pseudo (h : ℵ₀ < #I) (S : Set (Set I)) (hs : #S ≤ #I)
    (hS : ∀ G ⊆ S, #G < #I → #(⋂₀ G) = #I) :
    ∃ X : Set I, #X = #I ∧ ∀ A ∈ S, #(X \ A : Set I) < #I := by
  obtain ⟨e⟩ : Nonempty (S ↪ I) := hs
  let G (i : I) := Subtype.val '' (e ⁻¹' Iio i)
  have hg (i : I) : #(⋂₀ G i) = #I := by
    apply hS _ (by rintro _ ⟨x, _, rfl⟩; exact x.property)
    exact mk_image_le.trans_lt ((mk_le_of_injective
      (f := fun x : e ⁻¹' Iio i => (⟨e x, x.property⟩ : Iio i))
      (fun _ _ he => Subtype.ext (e.injective (congrArg Subtype.val he)))).trans_lt
        (mk_Iio_lt i ord_cardinalMk))
  choose f hf hlt using fun i => above h (hg i) i
  refine ⟨range f, large (fun i => ⟨f i, ⟨i, rfl⟩, (hlt i).le⟩), fun A hA => ?_⟩
  refine (mk_le_mk_of_subset (t := f '' Iic (e ⟨A, hA⟩)) ?_).trans_lt
    (mk_image_le.trans_lt (mk_Iic_lt _ ord_cardinalMk h.le))
  rintro _ ⟨⟨i, rfl⟩, hi⟩
  exact ⟨i, le_of_not_gt (fun hl => hi (mem_sInter.mp (hf i) A ⟨⟨A, hA⟩, hl, rfl⟩)), rfl⟩

private theorem avoid (h : ℵ₀ < #I) (X : Set I) :
    ∃ C : Set I, IsClub C ∧ (#X = #I → #I ≤ #(X \ C : Set I)) := by
  by_cases hx : #X = #I
  · have : NoMaxOrder I := ⟨fun i => by obtain ⟨x, _, hix⟩ := above h hx i; exact ⟨x, hix⟩⟩
    choose f hf hlt using above h hx
    have hc : cof I ≠ ℵ₀ := by rw [cof_eq_cardinalMk]; exact h.ne'
    refine ⟨_, IsClub.diag hc (fun i => isClub_Ioi (f i)), fun _ => (large ?_).ge⟩
    exact fun i => ⟨f i, ⟨hf i, fun hm => lt_irrefl _ (hm i (hlt i))⟩, (hlt i).le⟩
  · exact ⟨univ, IsClub.univ, fun he => (hx he).elim⟩

private theorem step (h : ℵ₀ < #I) {J : Type} (hj : #J ≤ #I)
    (P : J → {C : Set I // IsClub C}) (X : Set I) :
    ∃ C : {C : Set I // IsClub C}, (#X = #I → #I ≤ #(X \ C.val : Set I)) ∧
      ∀ j, #(C.val \ (P j).val : Set I) < #I := by
  obtain ⟨e⟩ : Nonempty (J ↪ I) := hj
  let Q := Function.extend e P (fun _ => ⟨univ, IsClub.univ⟩)
  have hc : cof I ≠ ℵ₀ := by rw [cof_eq_cardinalMk]; exact h.ne'
  obtain ⟨D, hd, hm⟩ := avoid h X
  refine ⟨⟨_, hd.inter hc (IsClub.diag hc (fun i => (Q i).property))⟩, fun hx =>
    (hm hx).trans (mk_le_mk_of_subset (fun _ hz => ⟨hz.1, fun hy => hz.2 hy.1⟩)), fun j => ?_⟩
  refine (mk_le_mk_of_subset ?_).trans_lt (mk_Iic_lt (e j) ord_cardinalMk h.le)
  rintro i ⟨hi, hn⟩
  apply le_of_not_gt
  intro hl
  have hi' := hi.2 (e j) hl
  unfold Q at hi'
  rw [e.injective.extend_apply] at hi'
  exact hn hi'

private theorem tower (h : ℵ₀ < #I) (g : GCHProp) :
    ∃ (J : Type) (_ : LinearOrder J) (_ : WellFoundedLT J) (T : J → Set I),
      #J = succ #I ∧ (∀ j, #(T j) = #I) ∧
      (∀ S : Set J, #S < #I → #(⋂ j ∈ S, T j) = #I) ∧
      (∀ i j, i < j → #(T j \ T i : Set I) < #I) ∧
      ¬ ∃ X : Set I, #X = #I ∧ ∀ j, #(X \ T j : Set I) < #I := by
  let J := (succ #I).ord.ToType
  have hj : #J = succ #I := mk_ord_toType _
  obtain ⟨X⟩ : Nonempty (J ≃ Set I) := Cardinal.eq.mp (by rw [hj, mk_set, g _ h.le])
  have hi (j : J) : #(Iio j) ≤ #I :=
    Order.lt_succ_iff.mp ((mk_Iio_lt j (by rw [hj, Ordinal.type_toType])).trans_eq hj)
  let F (j : J) (p : ∀ i < j, {C : Set I // IsClub C}) :=
    (step h (hi j) (fun i => p i i.property) (X j)).choose
  let U : J → {C : Set I // IsClub C} := WellFoundedLT.fix F
  have hu (j : J) : (#(X j) = #I → #I ≤ #(X j \ (U j).val : Set I)) ∧
      ∀ i : Iio j, #((U j).val \ (U i).val : Set I) < #I := by
    have he : U j = F j (fun i _ => U i) := by
      conv_lhs => unfold U
      rw [WellFoundedLT.fix_eq]
    rw [he]
    exact (step h (hi j) (fun i => U i) (X j)).choose_spec
  refine ⟨J, inferInstance, inferInstance, fun j => (U j).val, hj,
    fun j => large (U j).property.isCofinal, ?_, fun i j hij => (hu j).2 ⟨i, hij⟩, ?_⟩
  · intro S hs
    rw [← sInter_image]
    apply large
    apply IsClub.isCofinal
    refine IsClub.sInter (by rw [cof_eq_cardinalMk]; exact h.ne')
      (by rw [cof_eq_cardinalMk]; exact mk_image_le.trans_lt hs) ?_
    rintro _ ⟨i, _, rfl⟩
    exact (U i).property
  · rintro ⟨A, ha, hp⟩
    obtain ⟨j, rfl⟩ := X.surjective A
    exact (hp j).not_ge ((hu j).1 ha)

private theorem strong {α J : Type} (T : J → Set α)
    (hs : ∀ S : Set J, #S < #α → #(⋂ j ∈ S, T j) = #α) :
    ∀ G ⊆ range T, #G < #α → #(⋂₀ G) = #α := by
  intro G hg hG
  choose f hf using fun A : G => hg A.property
  have he : T '' range f = G := by
    ext A
    constructor
    · rintro ⟨_, ⟨B, rfl⟩, rfl⟩
      rw [hf]
      exact B.property
    · exact fun h => ⟨_, ⟨⟨A, h⟩, rfl⟩, hf _⟩
  have he' := hs (range f) (mk_range_le.trans_lt hG)
  rwa [← sInter_image, he] at he'

/-- At every regular uncountable cardinal, GCH yields the equality in TBE-OP-0625. -/
public theorem allRegular (g : GCHProp) :
    GeneralizedTowerEqualsPseudoIntersectionAllRegular := by
  intro α κ h hr
  obtain ⟨lo, wf, ho⟩ := exists_ord_eq_type_lt α
  have : IsRegularCardinalOrder α :=
    ⟨by rw [← Ordinal.cof_type, ← ho, hr.cof_ord]⟩
  obtain ⟨J, lj, wj, T, hj, ht, hs, hd, hn⟩ := tower h g
  apply le_antisymm
  · refine le_trans (b := succ κ) (csInf_le' ⟨J, lj, wj, T, hj, ht, hs, hd, hn⟩)
      (le_csInf ⟨#(range T), range T, strong T hs, ?_, rfl⟩ ?_)
    · rintro ⟨X, hx, hp⟩
      exact hn ⟨X, hx, fun j => hp _ ⟨j, rfl⟩⟩
    · rintro _ ⟨S, hS, hN, rfl⟩
      exact succ_le_iff.mpr (lt_of_not_ge (fun he => hN (pseudo h S he hS)))
  · refine le_csInf ⟨succ κ, J, lj, wj, T, hj, ht, hs, hd, hn⟩ ?_
    rintro _ ⟨K, _, _, A, rfl, _, hA, _, hN⟩
    refine le_trans (csInf_le' ⟨range A, strong A hA, ?_, rfl⟩) mk_range_le
    rintro ⟨X, hx, hp⟩
    exact hN ⟨X, hx, fun j => hp _ ⟨j, rfl⟩⟩

/-- TBE-OP-0220 follows by specializing to the first uncountable cardinal. -/
public theorem alephOne (g : GCHProp) :
    GeneralizedTowerEqualsPseudoIntersectionAtAlephOne := by
  intro α h
  have he := allRegular g α (by rw [h]; exact aleph0_lt_aleph_one)
    (by rw [h]; exact isRegular_aleph_one)
  change _ = _
  dsimp only at he
  rwa [h] at he

end TopologyByExample.OpenProblems.Resolved.RegularClubTowers
