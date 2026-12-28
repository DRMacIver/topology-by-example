/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniversalSentence
public import TopologyByExample.OpenProblems.Resolved.UniversalTree
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Ambient.Order
public import TopologyByExample.Forcing.Ambient.Ordinals

/-!
# The meaning of the tree sentence in the universe of sets

In the universe of all sets the sentence about trees of size ℵ₁ says that there is a tree on ω₁
with at least 2^ℵ₁ and more than ℵ₂ branches whose set of branches is a union of ω₂ smaller sets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UniversalCompacta

open Forcing Forcing.TransitiveModel

private noncomputable abbrev i₁ := toZFSetOrderIso (Ordinal.omega.{0} 1)

private noncomputable abbrev i₂ := toZFSetOrderIso (Ordinal.omega.{0} 2)

private theorem mk_subtype (x : ZFSet.{0}) (P : ZFSet.{0} → Prop) (A : Type)
    (e : A ≃ {y // y ∈ x}) :
    ZFSet.card (ZFSet.sep P x) = #{a : A | P (e a)} := by
  rw [← lift_inj.{0, 1}, ← ZFSet.cardinalMk_coe_sort, ← lift_id'.{0, 1} #(ZFSet.sep P x),
    lift_mk_eq'.{1, 0}]
  exact ⟨{ toFun := fun y ↦ ⟨e.symm ⟨y.val, (ZFSet.mem_sep.mp y.property).1⟩, by
              simpa using (ZFSet.mem_sep.mp y.property).2⟩
           invFun := fun a ↦ ⟨(e a.val).val, ZFSet.mem_sep.mpr ⟨(e a.val).property, a.property⟩⟩
           left_inv := fun y ↦ by simp
           right_inv := fun a ↦ by simp }⟩

private theorem branchCover_of_coverIn (h : CoverIn (Set.univ : Set ZFSet.{0})) :
    BranchCover := by
  obtain ⟨A, -, b, -, E, -, ⟨ht1, ht2, ht3⟩, ⟨P, -, hP, hPA⟩, hA2, hcov, hD⟩ := h
  rw [aleph1In_univ] at ht1 ht2 ht3 hP
  rw [aleph2In_univ] at hA2 hcov hD
  let e : Shrink.{0} {x // x ∈ A} ≃ {x // x ∈ A} := (equivShrink _).symm
  have hex (a : Shrink.{0} {x // x ∈ A}) (β : (Ordinal.omega.{0} 1).ToType) :
      ∃ n : (Ordinal.omega.{0} 1).ToType,
        ZFSet.pair (ZFSet.pair (e a).val (i₁ β).val) (i₁ n).val ∈ b ∧
        ∀ m : (Ordinal.omega.{0} 1).ToType,
          ZFSet.pair (ZFSet.pair (e a).val (i₁ β).val) (i₁ m).val ∈ b → m = n := by
    obtain ⟨n, hn, h1, h2⟩ := ht1 _ (e a).property _ (i₁ β).property
    obtain ⟨n, rfl⟩ := exists_toZFSetOrderIso_eq hn
    exact ⟨n, h1, fun m hm ↦ toZFSetOrderIso_injective (h2 _ (i₁ m).property hm)⟩
  choose B hB hBu using hex
  have hcA : ZFSet.card A = #(Shrink.{0} {x // x ∈ A}) := rfl
  refine ⟨Shrink.{0} {x // x ∈ A}, B, fun i ↦ {a | ZFSet.pair (i₂ i).val (e a).val ∈ E},
    fun a a' β β' h ↦ ?_, fun a a' h ↦ e.injective (Subtype.ext ?_), ?_, ?_, fun i ↦ ?_, ?_⟩
  · obtain ⟨h1, h2⟩ := ht2 _ (e a).property _ (e a').property _ (i₁ β).property _ (i₁ β').property
      _ (i₁ (B a β)).property (hB a β) (h ▸ hB a' β')
    obtain rfl := toZFSetOrderIso_injective h1
    refine ⟨rfl, fun γ hγ ↦ ?_⟩
    rcases hγ.lt_or_eq with hγ | rfl
    · exact hBu a' γ _ (h2 _ (toZFSetOrderIso_mem_iff.mpr hγ) _ (i₁ _).property (hB a γ))
    · exact h
  · refine ht3 _ (e a).property _ (e a').property fun β hβ n hn hb ↦ ?_
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    obtain ⟨n, rfl⟩ := exists_toZFSetOrderIso_eq hn
    obtain rfl := hBu a β n hb
    rw [h]
    exact hB a' β
  · have hPw : P = ZFSet.powerset (Ordinal.omega.{0} 1).toZFSet := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_powerset]
      exact hP x (Set.mem_univ x)
    rw [hasInjectionIn_univ_iff, hPw, ZFSet.card_powerset, Ordinal.card_toZFSet,
      Ordinal.card_omega] at hPA
    exact hPA
  · rwa [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_omega, not_le] at hA2
  · have h1 := hD _ (i₂ i).property (ZFSet.sep (fun a ↦ ZFSet.pair (i₂ i).val a ∈ E) A)
      (Set.mem_univ _) fun a ha ↦ (ZFSet.mem_sep.mp ha).2
    rw [hasInjectionIn_univ_iff, not_le, mk_subtype A _ _ e] at h1
    exact h1
  · refine Set.eq_univ_of_forall fun a ↦ ?_
    obtain ⟨i, hi, h1⟩ := hcov _ (e a).property
    obtain ⟨i, rfl⟩ := exists_toZFSetOrderIso_eq hi
    exact Set.mem_iUnion.mpr ⟨i, h1⟩

private theorem coverIn_of_branchCover (h : BranchCover) :
    CoverIn (Set.univ : Set ZFSet.{0}) := by
  obtain ⟨A, B, D, hB, hinj, hA, hA2, hD, hcov⟩ := h
  obtain ⟨j⟩ : Nonempty (A ≃ (#A).ord.ToType) := Cardinal.eq.mp (by simp)
  let e : A ≃ {x : ZFSet.{0} // x ∈ (#A).ord.toZFSet} := j.trans (toZFSetOrderIso _).toEquiv
  have he {x : ZFSet.{0}} (hx : x ∈ (#A).ord.toZFSet) : ∃ a, (e a).val = x :=
    ⟨e.symm ⟨x, hx⟩, by simp⟩
  have hei {a a' : A} (h : (e a).val = (e a').val) : a = a' := e.injective (Subtype.ext h)
  have hcA : ZFSet.card (#A).ord.toZFSet = #A := by rw [Ordinal.card_toZFSet, card_ord]
  let w := (Ordinal.omega.{0} 1).toZFSet
  let v := (Ordinal.omega.{0} 2).toZFSet
  let b := ZFSet.sep (fun z ↦ ∃ a β, z = ZFSet.pair (ZFSet.pair (e a).val (i₁ β).val)
    (i₁ (B a β)).val) (ZFSet.prod (ZFSet.prod (#A).ord.toZFSet w) w)
  let E := ZFSet.sep (fun z ↦ ∃ i, ∃ a ∈ D i, z = ZFSet.pair (i₂ i).val (e a).val)
    (ZFSet.prod v (#A).ord.toZFSet)
  have hb {a β n} : ZFSet.pair (ZFSet.pair (e a).val (i₁ β).val) (i₁ n).val ∈ b ↔ n = B a β := by
    constructor
    · intro h
      obtain ⟨-, a', β', h1⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h2
      rw [hei h4, toZFSetOrderIso_injective h5]
      exact toZFSetOrderIso_injective h3
    · rintro rfl
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨(e a).property, (i₁ β).property⟩, (i₁ _).property⟩, a, β, rfl⟩
  have hE {i a} : ZFSet.pair (i₂ i).val (e a).val ∈ E ↔ a ∈ D i := by
    constructor
    · intro h
      obtain ⟨-, i', a', ha', h1⟩ := ZFSet.mem_sep.mp h
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h1
      rw [toZFSetOrderIso_injective h2, hei h3]
      exact ha'
    · intro h
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨(i₂ i).property, (e a).property⟩,
        i, a, h, rfl⟩
  refine ⟨(#A).ord.toZFSet, Set.mem_univ _, b, Set.mem_univ _, E, Set.mem_univ _, ?_⟩
  rw [aleph1In_univ, aleph2In_univ]
  refine ⟨⟨fun a ha β hβ ↦ ?_, fun a ha a' ha' β hβ β' hβ' n hn h h' ↦ ?_,
    fun a ha a' ha' h ↦ ?_⟩, ⟨ZFSet.powerset w, Set.mem_univ _, fun x _ ↦ ZFSet.mem_powerset, ?_⟩,
    ?_, fun a ha ↦ ?_, fun i hi S _ hS ↦ ?_⟩
  · obtain ⟨a, rfl⟩ := he ha
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    refine ⟨_, (i₁ (B a β)).property, hb.mpr rfl, fun m hm h ↦ ?_⟩
    obtain ⟨m, rfl⟩ := exists_toZFSetOrderIso_eq hm
    rw [hb.mp h]
  · obtain ⟨a, rfl⟩ := he ha
    obtain ⟨a', rfl⟩ := he ha'
    obtain ⟨β, rfl⟩ := exists_toZFSetOrderIso_eq hβ
    obtain ⟨β', rfl⟩ := exists_toZFSetOrderIso_eq hβ'
    obtain ⟨n, rfl⟩ := exists_toZFSetOrderIso_eq hn
    obtain ⟨rfl, h1⟩ := hB _ _ _ _ ((hb.mp h).symm.trans (hb.mp h'))
    refine ⟨rfl, fun γ hγ m hm hm' ↦ ?_⟩
    obtain ⟨γ', hlt, rfl⟩ := mem_toZFSetOrderIso_iff.mp hγ
    obtain ⟨m, rfl⟩ := exists_toZFSetOrderIso_eq hm
    exact hb.mpr ((hb.mp hm').trans (h1 γ' (le_of_lt hlt)))
  · obtain ⟨a, rfl⟩ := he ha
    obtain ⟨a', rfl⟩ := he ha'
    congr 2
    refine hinj (funext fun β ↦ ?_)
    exact hb.mp (h _ (i₁ β).property _ (i₁ (B a β)).property (hb.mpr rfl))
  · rw [hasInjectionIn_univ_iff, ZFSet.card_powerset, Ordinal.card_toZFSet, Ordinal.card_omega,
      hcA]
    exact hA
  · rw [hasInjectionIn_univ_iff, hcA, Ordinal.card_toZFSet, Ordinal.card_omega, not_le]
    exact hA2
  · obtain ⟨a, rfl⟩ := he ha
    obtain ⟨i, hi⟩ := Set.mem_iUnion.mp (hcov ▸ Set.mem_univ a)
    exact ⟨_, (i₂ i).property, hE.mpr hi⟩
  · obtain ⟨i, rfl⟩ := exists_toZFSetOrderIso_eq hi
    rw [hasInjectionIn_univ_iff, hcA, not_le]
    refine lt_of_le_of_lt ?_ (hD i)
    have hsub : S ⊆ ZFSet.sep (fun a ↦ ZFSet.pair (i₂ i).val a ∈ E) (#A).ord.toZFSet := by
      intro a ha
      have h1 := hS a ha
      exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp h1).1).2, h1⟩
    refine (ZFSet.card_mono hsub).trans (le_of_eq ?_)
    rw [mk_subtype _ _ A e]
    exact congrArg (fun s : Set A ↦ #s) (Set.ext fun a ↦ hE)

/-- In the universe of sets the tree sentence expresses the branch principle. -/
theorem coverIn_univ_iff : CoverIn (Set.univ : Set ZFSet.{0}) ↔ BranchCover :=
  ⟨branchCover_of_coverIn, coverIn_of_branchCover⟩

end TopologyByExample.OpenProblems.Resolved.UniversalCompacta
