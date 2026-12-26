/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Preserve
public import TopologyByExample.Forcing.HechlerQSet.Step
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.HechlerIteration.Preserve
import TopologyByExample.Forcing.Internal.Selector

/-!
# Towers in finite support iterations

A sequence `A` of sets of natural numbers of length `ω₁` is narrow if each infinite set of the model
meets all late members in infinite sets. The complements of the members of a tower form such a
sequence. The property passes to the limit stages of a finite support iteration. At a successor
stage it is kept if the iterand is robust: for each name of an infinite set and each late member of
the sequence, no condition forces that the two sets have bounded intersection. It is also kept by
ccc iterands with countable traces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Tower

/-- The section of `A` at `η` has infinite intersection with the set defined by `P`. -/
@[expose] def Hits (A η : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  Often fun j ↦ ZFSet.pair η j ∈ A ∧ P j

/-- Every infinite set of natural numbers in `N` has infinite intersection with the sections of `A`
from some point on. -/
@[expose] def Narrow (N : Set ZFSet.{u}) (A O : ZFSet.{u}) : Prop :=
  ∀ x ∈ N, Often (· ∈ x) → ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Hits A η (· ∈ x)

private theorem Hits.congr {A η : ZFSet.{u}} {P Q : ZFSet.{u} → Prop} (h : Hits A η P)
    (hPQ : ∀ j ∈ ZFSet.omega.{u}, P j ↔ Q j) : Hits A η Q :=
  h.mono fun j hj h ↦ ⟨h.1, (hPQ j hj).mp h.2⟩

private theorem Hits.side {A η B : ZFSet.{u}} {P : ZFSet.{u} → Prop} (h : Hits A η P)
    (hB : ∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∈ A) : Often fun j ↦ j ∈ B ∧ P j :=
  h.mono fun j hj h ↦ ⟨(hB j hj).mpr h.1, h.2⟩

section Uniform

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- One index serves for countably many sets. -/
theorem exists_uniform_index {A I W : ZFSet.{u}}
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N)
    (h : ∀ i ∈ I, Often (fun j ↦ ZFSet.pair i j ∈ W) → ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ξ ∈ η → Hits A η fun j ↦ ZFSet.pair i j ∈ W) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Hits A η fun j ↦ ZFSet.pair i j ∈ W := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hraw := (delta0_often 2 (PureDelta0.pair_mem.{u} 2 0 7)).imp (PureDelta0.ball 3
    ((PureDelta0.mem 2 0).imp (delta0_often 3 ((PureDelta0.pair_mem 2 0 7).and
      (PureDelta0.pair_mem 3 0 8)))))
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun i ξ ↦
      Often (fun j ↦ ZFSet.pair i j ∈ W) → ∀ η ∈ aleph1In N, ξ ∈ η →
        Hits A η fun j ↦ ZFSet.pair i j ∈ W) hI h1
    ((hraw.toDefinable2 (M := N) [ZFSet.omega, aleph1In N, A, W] (by
      simp [hw, h1, hA, hW])).of_iff fun _ _ ↦ Iff.rfl) fun i hi ↦ by
      by_cases ho : Often fun j ↦ ZFSet.pair i j ∈ W
      · obtain ⟨ξ, hξ, hs⟩ := h i hi ho
        exact ⟨ξ, hξ, fun _ ↦ hs⟩
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (ho h).elim⟩
  have hr : ran f ∈ N := ran_mem hf
  have hfr : ran f ⊆ aleph1In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hr hfr
    (hasInjectionIn_trans hr hI hw (hasInjectionIn_of_hasSurjectionIn hr hI ⟨f, hf,
      ⟨fun p hp ↦ by
        obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩, hff.2⟩, fun X hX ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hX
        exact ⟨s, (ZFSet.pair_mem_prod.mp (hff.1 hs)).1, hs⟩⟩) hc)
  refine ⟨β, hβ, fun η hη hlt i hi ho ↦ hfs i hi ho η hη ?_⟩
  exact (isOrdinal_aleph1In.mem hη).isTransitive _ hlt (hb _ (mem_ran.mpr ⟨i,
    pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hi)⟩))

/-- A narrow sequence meets countably many sets of the model from one index on. -/
theorem Narrow.sections {A I W : ZFSet.{u}} (h : Narrow N A (aleph1In N))
    (hA : A ∈ N) (hI : I ∈ N) (hc : IsCountableIn N I) (hW : W ∈ N) :
    ∃ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ξ ∈ η → ∀ i ∈ I,
      Often (fun j ↦ ZFSet.pair i j ∈ W) → Hits A η fun j ↦ ZFSet.pair i j ∈ W := by
  refine exists_uniform_index hA hI hc hW fun i hi ho ↦ ?_
  have hr {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
      j ∈ sec W ZFSet.omega i ↔ ZFSet.pair i j ∈ W :=
    ZFSet.mem_sep.trans (and_iff_right hj)
  obtain ⟨ξ, hξ, hs⟩ := h _ (sec_mem hW omega_mem (trans hI hi))
    (ho.mono fun j hj ↦ (hr hj).mpr)
  exact ⟨ξ, hξ, fun η hη hlt ↦ (hs η hη hlt).congr fun j hj ↦ hr hj⟩

end Uniform

section Iteration

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

private theorem hits_of_side {A η : ZFSet.{u}} (hA : A ∈ M.carrier) (hη : η ∈ M.carrier)
    {P : ZFSet.{u} → Prop} (h : ∀ B ∈ M.carrier,
      (∀ j ∈ ZFSet.omega.{u}, j ∈ B ↔ ZFSet.pair η j ∈ A) → Often fun j ↦ j ∈ B ∧ P j) :
    Hits A η P := by
  have h1 (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      j ∈ sec A ZFSet.omega η ↔ ZFSet.pair η j ∈ A := ZFSet.mem_sep.trans (and_iff_right hj)
  exact (h _ (sec_mem hA omega_mem hη) h1).mono fun j hj h ↦ ⟨(h1 j hj).mp h.1, h.2⟩

/-- The property holds at a stage if it holds in the ground model and at the successor of each
earlier stage. -/
private theorem limit {A α : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : Narrow M.carrier A (aleph1In M.carrier))
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf _ hγ) K),
      Narrow (M.extend _ hK).carrier A (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, S, hS, hSc, hΓS⟩ := exists_code_of_subset_omega M hb hbf hα hG hx
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : fsDomain M.carrier α ∈ M.carrier := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  have hαM := FSCond.stage_mem hα
  have hGs : genericSet _ G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  -- the approximation in the ground model
  let X := ZFSet.sep (fun j ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ) ZFSet.omega
  have hX : X ∈ M.carrier :=
    sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
      (M := M.carrier) [fsDomain M.carrier α, Γ] (by simp [hP, hΓ.mem])).of_iff
        fun _ _ ↦ Iff.rfl) hw
  have hXm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ X ↔ ∃ q, ZFSet.pair j q ∈ Γ :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, q, _, h⟩ ↦ ⟨q, h⟩, fun ⟨q, h⟩ ↦ ⟨hj, q, (hΓ.sub j q h).2, h⟩⟩
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := h0 X hX (ho.mono fun j hj hjx ↦ by
    obtain ⟨q, -, hq⟩ := (hΓx j hj).mp hjx
    exact (hXm j hj).mpr ⟨q, hq⟩)
  -- the approximations at the successors of the members of the support
  have hα' : insert α α ∈ M.carrier := insert_mem hαM hαM
  let W := ZFSet.sep (fun p ↦ ∃ γ ∈ S, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair γ j ∧ γ ∈ α ∧
    ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ ∧ ∃ δ ∈ insert α α, δ = insert γ γ ∧
      ∃ r ∈ genericSet (fsIterPoset M.carrier book hb hbf α hα) G,
        r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ) (ZFSet.prod S ZFSet.omega)
  have hW : W ∈ (M.extend _ hG).carrier := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.mem 1 5).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 9 ((PureDelta0.isSucc 3 0).and (PureDelta0.bex 11
          (delta0_isRestrict 0 2 1)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hG).carrier)
      [S, ZFSet.omega, α, fsDomain M.carrier α, Γ, insert α α,
        genericSet (fsIterPoset M.carrier book hb hbf α hα) G] fun z hz ↦ ?_).of_iff
          fun _ _ ↦ Iff.rfl) (prod_mem (hsub hS) (hsub hw))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hS, hsub hw, hsub hαM, hsub hP, hsub hΓ.mem, hsub hα', hGs]
  have hoα := FSCond.ordinal hα
  have hle {γ : ZFSet.{u}} (hγ : γ ∈ α) : insert γ γ ⊆ α := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · exact hγ
    · exact hoα.isTransitive _ hγ hx
  have hWm {γ j : ZFSet.{u}} (hγ : γ ∈ S) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair γ j ∈ W ↔ γ ∈ α ∧ Row Γ (insert γ γ) G j := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, γ', -, j', -, hp, hγα, q, -, hq, δ, -, rfl, r, hr, hrq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := isRestrict_iff.mp hrq
      exact ⟨hγα, q, hq, (mem_genericSet hG.subset).mp hr⟩
    · rintro ⟨hγα, q, hq, hr⟩
      have hδ : insert γ γ ∈ insert α α := FSCond.succ_mem_insert hoα hγα
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hj⟩, γ, hγ, j, hj, rfl, hγα, q, (hΓ.sub j q hq).2, hq, _,
        hδ, rfl, _, (mem_genericSet hG.subset).mpr hr, isRestrict_iff.mpr rfl⟩
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := exists_uniform_index (N := (M.extend _ hG).carrier) (A := A) (hsub hA)
    (hsub hS) (let ⟨e, he, hi⟩ := hSc; ⟨e, hsub he, hi⟩) hW fun γ hγS hoW ↦ by
      obtain ⟨j₀, hj₀, -, hj₀W⟩ := hoW ∅ ZFSet.omega_zero
      have hγα := ((hWm hγS hj₀).mp hj₀W).1
      have hδ := FSCond.succ_stage hα hγα
      have hK := fsIter_generic_restrict hb hbf hα hδ (hle hγα) hG
      let K := {p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert γ γ)}
      have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hKs : genericSet _ K ∈ (M.extend _ hK).carrier :=
        genericSet_mem_genericExtension _ hK.toIsFilter
      let Y := ZFSet.sep (fun j ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ ∧
        ∃ r ∈ genericSet (fsIterPoset M.carrier book hb hbf _ hδ) K,
          r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ insert γ γ) ZFSet.omega
      have hY : Y ∈ (M.extend _ hK).carrier := by
        have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.bex 4 (delta0_isRestrict 0 1 6)))
        refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hK).carrier)
          [fsDomain M.carrier α, Γ, genericSet (fsIterPoset M.carrier book hb hbf _ hδ) K,
            insert γ γ] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) (hsubK hw)
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        exacts [hsubK hP, hsubK hΓ.mem, hKs, hsubK (FSCond.stage_mem hδ)]
      have hYm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ Y ↔ ZFSet.pair γ j ∈ W := by
        rw [hWm hγS hj, and_iff_right hγα]
        refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
        · rintro ⟨-, q, -, hq, r, hr, hrq⟩
          obtain rfl := isRestrict_iff.mp hrq
          exact ⟨q, hq, ((mem_genericSet hK.subset).mp hr).1⟩
        · rintro ⟨q, hq, hr⟩
          have hqα := (hΓ.sub j q hq).2
          exact ⟨hj, q, hqα, hq, _, (mem_genericSet hK.subset).mpr ⟨hr, restrict_mem_fsDomain hαM
            (FSCond.stage_mem hδ) (hle hγα) hqα⟩, isRestrict_iff.mpr rfl⟩
      obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY (hoW.mono fun j hj ↦ (hYm j hj).mpr)
      rw [h1]
      exact ⟨ξ, hξ, fun η hη hlt ↦ (hc η hη hlt).congr hYm⟩
  rw [h1] at hξ₁ hc₁
  obtain ⟨ξ, hξ, hs₀, hs₁⟩ := exists_upper_index M hξ₀ hξ₁
  refine ⟨ξ, hξ, fun η hη hξη ↦ (hits_of_side M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans aleph1In_mem hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  refine limit_hit M hb hbf hα hG hΓ hΓS hB ?_ fun γ hγS hγα ↦ ?_
  · exact ((hc₀ η hη (hs₀ hη hξη)).side hBs).mono fun j hj h ↦
      ⟨h.1, (hXm j hj).mp h.2⟩
  · refine ((hc₁ η hη (hs₁ hη hξη) γ hγS (ho.mono fun j hj hjx ↦ ?_)).side hBs).mono
      fun j hj h ↦ ⟨h.1, ((hWm hγS hj).mp h.2).2⟩
    obtain ⟨q, hqG, hq⟩ := (hΓx j hj).mp hjx
    exact (hWm hγS hj).mpr ⟨hγα, q, hq,
      (FSCond.restrict_mem_res hG (hle hγα) (FSCond.succ_stage hα hγα) hqG).1⟩

/-- Let `Neg` and `Pos` relate numbers to the conditions that exclude them and that include them.
If the conditions below `ξ₀` allow arbitrarily large members, then for late `η` no such condition
excludes all large members of the section of `A` at `η`. -/
@[expose] def Robust (N : Set ZFSet.{u}) (A O R : ZFSet.{u}) : Prop :=
  ∀ Neg ∈ N, ∀ Pos : ZFSet.{u},
    (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
    (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
    (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
    ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ ζ, ZFSet.pair ζ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair η j ∈ A ∧ ZFSet.pair j ζ ∉ Neg

/-- A robust iterand keeps a narrow sequence. -/
theorem narrow_step {A β : ZFSet.{u}} (hA : A ∈ M.carrier) (hβ : β ∈ aleph2In M.carrier)
    (hα : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hgood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf _ hα) G)
    (hK : IsGeneric (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β))
    (hrefl : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))
    (hzero : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ fsEvalRel M.carrier (apply book β)
      (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))
    (htest : Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier
      (apply book β) (genericSet (FSBook.before M hb hbf hβ) (FSCond.res M.carrier G β)))) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := exists_code_of_subset_omega M hb hbf hα hG hx
  let P := fsIterPoset M.carrier book hb hbf (insert β β) hα
  let K := FSCond.res M.carrier G β
  let N := (M.extend _ hK).carrier
  let R := fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf β (ZFSet.mem_insert_of_mem _ hβ)) hK
  have hKs : genericSet (FSBook.before M hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hαM := FSCond.stage_mem hα
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((mem_fsDomain hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ aleph1In M.carrier :=
    (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) := ZFSet.sep_subset
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  -- the two relations between numbers and conditions of the last iterand
  let Neg := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (FSBook.before M hb hbf hβ) K,
      r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
      ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s p ∈ P.le ∧ ZFSet.pair s q ∈ P.le)
    (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In M.carrier,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (aleph1In M.carrier))
  have hNeg : Neg ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
        ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 0 10).imp
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 12).and
            (PureDelta0.pair_mem 0 1 12))).not)))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, aleph1In M.carrier,
      P.P, genericSet (FSBook.before M hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hw, hsub hO, hsub P.P_mem, hKs, hsub (FSCond.stage_mem hβ'), hsub hΓ.mem,
      hsub P.le_mem]
  have hNegm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Neg ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∀ q, ZFSet.pair j q ∈ Γ → ¬ P.Compat p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, p, hpP, ⟨r, hr, hrp⟩, hξ, hq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain rfl := isRestrict_iff.mp hrp
      exact ⟨hj, p, hpP, (mem_genericSet hK.subset).mp hr, hξ,
        fun q hjq ↦ hq q (hΓ.sub j q hjq).2 hjq⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP,
        ⟨_, (mem_genericSet hK.subset).mpr hr, isRestrict_iff.mpr rfl⟩, hξ, fun q _ ↦ hq q⟩
  have hPosm {j ξ : ZFSet.{u}} : ZFSet.pair j ξ ∈ Pos ↔ j ∈ ZFSet.omega.{u} ∧ ∃ p ∈ P.P,
      restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧ ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q := by
    refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
    · rintro ⟨-, j', hj, ξ', -, hp, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hj, h⟩
    · rintro ⟨hj, p, hpP, hr, hξ, hq⟩
      have hξ1 := hval hpP hξ
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hξ1⟩, j, hj, ξ, hξ1, rfl, p, hpP, hr, hξ, hq⟩
  -- extension of one condition, or of two, to a prescribed last value
  have hext {p q ξ η ζ : ZFSet.{u}} (hp : p ∈ P.P) (hq : q ∈ P.P) (hpK : restrict p β ∈ K)
      (hqK : restrict q β ∈ K) (hpξ : ZFSet.pair β ξ ∈ p) (hqη : ZFSet.pair β η ∈ q)
      (h1 : ZFSet.pair ζ ξ ∈ R) (h2 : ZFSet.pair ζ η ∈ R) : ∃ w ∈ P.P, restrict w β ∈ K ∧
        ZFSet.pair β ζ ∈ w ∧ P.Le w p ∧ P.Le w q := by
    refine FSCond.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := FSCond.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨p₀, hp₀, hinf⟩ := hΓ.exists_forces_often hG (ho.mono fun j hj hjx ↦ (hΓx j hj).mp hjx)
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    FSCond.restrict_mem_res hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows arbitrarily large members
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (fsDomain M.carrier β)
    have hPβ : fsDomain M.carrier β ∈ M.carrier := (FSBook.before M hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.mem 7 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, FSCond.stage_mem hβ']
    obtain ⟨v, hv, hvD, -⟩ := hK.meets_denseBelow hpK hD fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := fsIter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, hmj, q, hjq, s, hs, hsr, hsq⟩ := hinf m hm _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := fsIter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (FSBook.before M hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, hmj, q, (hΓ.sub j q hjq).2, hjq, hsq⟩,
          isRestrict_iff.mpr rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, hmj, q, hq, hjq, hrq⟩, hvr⟩ := ZFSet.mem_sep.mp hvD
    obtain rfl := isRestrict_iff.mp hvr
    obtain ⟨η, hη, hηξ⟩ := FSCond.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hmj, hPosm.mpr ⟨hj, r, hr, hv, hη, q, hjq, hrq⟩⟩
  obtain ⟨ξ, hξ, htest⟩ := htest Neg hNeg Pos
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hNegm.mpr ⟨hj, w, hw, hwK, hwη, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
        hq q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)
    (fun j ξ η hξ hηξ ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, q, hjq, hpq⟩ := hPosm.mp hξ
      obtain ⟨w, hw, hwK, hwη, hwp, -⟩ := hext hp hp hpK hpK hpξ hpξ hηξ hηξ
      exact hPosm.mpr ⟨hj, w, hw, hwK, hwη, q, hjq, P.le_trans hwp hpq⟩)
    (fun j ξ hξ hξ' ↦ by
      obtain ⟨hj, p, hp, hpK, hpξ, hq⟩ := hNegm.mp hξ
      obtain ⟨-, p', hp', hpK', hpξ', q, hjq, hpq⟩ := hPosm.mp hξ'
      have hr := hrefl _ (hval hp hpξ)
      obtain ⟨w, hw, -, -, hwp, hwp'⟩ := hext hp hp' hpK hpK' hpξ hpξ' hr hr
      exact hq q hjq ⟨w, hw, hwp, P.le_trans hwp' hpq⟩) ξ₀ hex
  refine ⟨ξ, hξ, fun η hη hξη ↦ (hits_of_side M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans hO hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  intro m hm
  by_contra hno
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hB hm hp₀ fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := FSCond.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact hzero _ hζ1
  obtain ⟨j, hj, hmj, hjA, hjn⟩ := htest η hη hξη ζ hζξ m hm
  exact hjn (hNegm.mpr ⟨hj, w, hw, hwK, hζ, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
    hav j hj hmj ((hBs j hj).mpr hjA) q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)

/-- A stage whose iterand has countable traces keeps a narrow sequence. -/
theorem narrow_of_countableTraces {B : Book M} {A β : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β))
    (htr : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    (h : Narrow (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  let N := (M.extend _ hK).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func β (B.index_lt hβ)) hK
  obtain ⟨E, hE, δ, hδ, hc⟩ := Book.exists_trace_cover hβ hgood hG hK htr hw isCountableIn_omega hx
  have h' : Narrow N A (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ, hξ, hs⟩ := h'.sections (hMN hA) (trans (M := N) (hMN aleph1In_mem) hδ)
    (isCountableIn_of_mem_aleph1In (h1.symm ▸ hδ)) hE
  rw [h1] at hξ hs
  refine ⟨ξ, hξ, fun η hη hlt ↦ hits_of_side M hA (trans aleph1In_mem hη) fun C hC hCs m hm ↦ ?_⟩
  by_contra hno
  let D := ZFSet.sep (fun j ↦ m ∈ j ∧ j ∈ C) ZFSet.omega
  have hD : D ∈ N := hMN (sep_mem_of_definable ((((PureDelta0.mem 1 0).and
    (PureDelta0.mem 0 2)).toDefinable1 (M := M.carrier) [m, C] (by
      simp [trans omega_mem hm, hC])).of_iff fun _ _ ↦ Iff.rfl) hw)
  obtain ⟨ζ, hζ, hxE, hDE⟩ := hc D hD fun j hj ↦ by
    obtain ⟨hj, hmj, hjC⟩ := ZFSet.mem_sep.mp hj
    exact ⟨hj, fun hjx ↦ hno ⟨j, hj, hmj, hjC, hjx⟩⟩
  obtain ⟨j, hj, hmj, hjC, hjE⟩ := (hs η hη hlt ζ hζ (ho.mono hxE)).side hCs m hm
  exact hDE j (ZFSet.mem_sep.mpr ⟨hj, hmj, hjC⟩) hjE

/-- A narrow sequence of the ground model remains narrow at every stage of an iteration whose
iterands are robust or have countable traces. -/
theorem narrow_iteration {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : Narrow M.carrier A (aleph1In M.carrier))
    (hbook : ∀ (β : ZFSet.{u}) (hβ : β ∈ aleph2In M.carrier),
      FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β) ∧
      ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hβ) K),
        CountableTraces (aleph1In M.carrier)
          (fsEvalRel M.carrier (apply book β) (genericSet (FSBook.before M hb hbf hβ) K)) ∨
        (Narrow (M.extend _ hK).carrier A (aleph1In M.carrier) →
          Robust (M.extend _ hK).carrier A (aleph1In M.carrier) (fsEvalRel M.carrier
            (apply book β) (genericSet (FSBook.before M hb hbf hβ) K))))
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (G : Set ZFSet.{u}) (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Narrow (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine limit M hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) hG
    have hβ := FSCond.stage_sub hα hβα
    have hβ' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    have hL := fsIter_generic_restrict hb hbf hδ hβ' (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    have hN := ih β hβα hβ' _ hL
    obtain ⟨hgood, h⟩ := hbook β hβ
    rcases h _ hL with ht | hr
    · exact narrow_of_countableTraces M (B := ⟨book, hb, hbf⟩) hA hβ hgood hK hL ht hN
    · obtain ⟨h1, h2, -⟩ := (fsIter_isPreorder_iff M hb hbf hβ'
        (apply_mem_codomain hbf hβ)).mp hgood.1 _ hL
      exact narrow_step M hb hbf hA hβ hδ hgood hK hL h1 h2 (hr hN)

end Iteration

section Sources

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- Countably many test sets give robustness. -/
theorem Narrow.robust_of_test {A R : ZFSet.{u}} (h : Narrow N A (aleph1In N)) (hA : A ∈ N)
    (ht : ∀ Neg ∈ N, ∀ Pos : ZFSet.{u},
      (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
      (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
      (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
      ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
      ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Hechler.Meets V FS a → Hechler.Meets W FS a →
        ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
          ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg) : Robust N A (aleph1In N) R := by
  intro Neg hn Pos h1 h2 h3 ξ₀ h4
  obtain ⟨V, hV, W, hW, ht⟩ := ht Neg hn Pos h1 h2 h3 ξ₀ h4
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := h.sections hA FS_mem isCountableIn_finSeqs_omega hV
  obtain ⟨ξ₂, hξ₂, hc₂⟩ := h.sections hA FS_mem isCountableIn_finSeqs_omega hW
  have ho := isOrdinal_aleph1In (M := N)
  refine ⟨ξ₁ ∪ ξ₂, union_mem_of_isOrdinal ho hξ₁ hξ₂, fun η hη hlt ζ hζ m hm ↦ ?_⟩
  have hs {ξ' : ZFSet.{u}} (hξ' : ξ' ∈ aleph1In N) (hs : ξ' ⊆ ξ₁ ∪ ξ₂) : ξ' ∈ η := by
    rcases (ho.mem hξ').mem_trichotomous (ho.mem hη) with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (hs (h ▸ hlt))).elim
    · exact (ZFSet.mem_asymm hlt (hs h)).elim
  obtain ⟨j, hj, hmj, hn⟩ := ht (ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ A) ZFSet.omega)
    (fun i hi hio ↦ (hc₁ η hη (hs hξ₁ fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) i hi hio).mono
      fun j hj h ↦ ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, h.2⟩)
    (fun i hi hio ↦ (hc₂ η hη (hs hξ₂ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) i hi hio).mono
      fun j hj h ↦ ⟨ZFSet.mem_sep.mpr ⟨hj, h.1⟩, h.2⟩) ζ hζ m hm
  obtain ⟨hj, hjA⟩ := ZFSet.mem_sep.mp hj
  exact ⟨j, hj, hmj, hjA, hn⟩

/-- The set `A` consists of the complements of the members of the tower `T`. -/
structure Codes (T A O : ZFSet.{u}) : Prop where
  mem_iff : ∀ ξ ∈ O, ∀ j ∈ ZFSet.omega.{u}, ZFSet.pair ξ j ∈ A ↔ j ∉ apply T ξ
  func : ∃ B, ZFSet.IsFunc O B T ∧ ∀ X ∈ B, X ⊆ ZFSet.omega
  decreasing : ∀ α ∈ O, ∀ β ∈ O, α ∈ β → AlmostSubset (apply T β) (apply T α)

/-- The complements of the members of a tower form a narrow sequence. -/
theorem exists_narrow {T : ZFSet.{u}} (hT : T ∈ N) (h : IsTowerIn N (aleph1In N) T) :
    ∃ A ∈ N, Codes T A (aleph1In N) ∧ Narrow N A (aleph1In N) := by
  obtain ⟨-, hf, hi, hd, hp⟩ := h
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hO := aleph1In_mem (M := N)
  obtain ⟨D, hD, hDm⟩ := exists_graph hO hw hT hf
  let A := ZFSet.prod (aleph1In N) ZFSet.omega \ D
  have hm {ξ j : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hj : j ∈ ZFSet.omega.{u}) :
      ZFSet.pair ξ j ∈ A ↔ j ∉ apply T ξ := by
    rw [ZFSet.mem_sdiff, ZFSet.pair_mem_prod, hDm]
    simp [hξ, hj]
  refine ⟨A, sdiff_mem (prod_mem hO hw) hD, ⟨fun ξ hξ j hj ↦ hm hξ hj, ⟨_, hf, fun X hX ↦
    ((mem_powersetIn hw).mp hX).2⟩, fun α hα β hβ h ↦ (hd α hα β hβ h).1⟩, fun x hx ho ↦ ?_⟩
  have hx' : ZFSet.sep (· ∈ x) ZFSet.omega ∈ N := sep_mem_of_definable
    (((PureDelta0.mem 0 1).toDefinable1 (M := N) [x] (by simp [hx])).of_iff
      fun _ _ ↦ Iff.rfl) hw
  obtain ⟨ξ, hξ, hn⟩ := hp _ ((mem_powersetIn hw).mpr ⟨hx', ZFSet.sep_subset⟩)
    ⟨ZFSet.sep_subset, fun m hm ↦ let ⟨j, hj, hmj, h⟩ := ho m hm
      ⟨j, ZFSet.mem_sep.mpr ⟨hj, h⟩, hmj⟩⟩
  refine ⟨ξ, hξ, fun η hη hlt m hm' ↦ ?_⟩
  by_contra hno
  refine hn (AlmostSubset.trans ⟨m, hm', fun j hj hmj ↦ ?_⟩ (hd ξ hξ η hη hlt).1 ZFSet.sep_subset)
  obtain ⟨hj, hjx⟩ := ZFSet.mem_sep.mp hj
  by_contra hjT
  exact hno ⟨j, hj, hmj, (hm hη hj).mpr hjT, hjx⟩

/-- A tower whose complements are narrow in a larger model with the same `ω₁` is a tower there. -/
theorem Narrow.towerNumberEqAleph1In {K : Set ZFSet.{u}} [TransitiveModel K] (hNK : N ⊆ K)
    (h1 : aleph1In K = aleph1In N) {T A : ZFSet.{u}} (hT : T ∈ N)
    (h : IsTowerIn N (aleph1In N) T) (hA : Codes T A (aleph1In N))
    (hK : Narrow K A (aleph1In N)) : TowerNumberEqAleph1In K := by
  obtain ⟨ho, hf, hi, hd, -⟩ := h
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ⟨T, hNK hT, ?_⟩
  rw [h1]
  refine ⟨ho, ⟨fun z hz ↦ ?_, hf.2⟩, hi, hd, fun S hS hSi ↦ ?_⟩
  · obtain ⟨a, ha, X, hX, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    obtain ⟨hX, hXs⟩ := (mem_powersetIn hw).mp hX
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn omega_mem).mpr ⟨hNK hX, hXs⟩⟩
  · obtain ⟨ξ, hξ, h⟩ := hK S (trans (powersetIn_mem omega_mem) hS) fun m hm ↦
      let ⟨j, hj, hmj⟩ := hSi.2 m hm; ⟨j, hSi.1 hj, hmj, hj⟩
    have hs := isLimitOrdinal_aleph1In.2.2 ξ hξ
    refine ⟨_, hs, fun ⟨m, hm, hsub⟩ ↦ ?_⟩
    obtain ⟨j, hj, hmj, hjA, hjS⟩ := h _ hs (ZFSet.mem_insert _ _) m hm
    exact (hA.mem_iff _ hs j hj).mp hjA (hsub j hjS hmj)

end Sources

end Tower

end TopologyByExample.Forcing
