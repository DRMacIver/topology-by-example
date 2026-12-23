/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Preserve
public import TopologyByExample.Forcing.PartitionTight.Uniform
public import TopologyByExample.Forcing.RandomGuess.PureArith
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionTight.Closure
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.HechlerIteration.Preserve

/-!
# Sequences which hit all large sets of natural numbers

Let `E m`, for `m : ℕ`, be classes of natural numbers. A sequence `H η`, for `η < ω₁`, of sets of
natural numbers catches the large sets of a model if for each set `W` of the model which has an
element in each `E m`, all sets `H η` from some index on meet `W`.

If the sequence belongs to the ground model of a finite support iteration, then it catches the
large sets at a stage as soon as it does so in the ground model and at the successors of all
earlier stages (`catches_limit`). The proof is that for eventually splitting sequences: a name for a
subset of `ω` has countable support, and each index in the support gives an approximation which
contains the named set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SummableLaver

open TransitiveModel PartitionTight Hechler RandomGuess Encodable CreatureQSet

/-- All sections of `H` from some index on meet each set of the model which meets all rows. -/
@[expose] def Catches (N : Set ZFSet.{u}) (E : ℕ → ZFSet.{u} → Prop) (H O : ZFSet.{u}) : Prop :=
  ∀ W ∈ N, (∀ m, ∃ j ∈ ZFSet.omega.{u}, E m j ∧ j ∈ W) →
    ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∃ j ∈ ZFSet.omega.{u}, j ∈ W ∧ ZFSet.pair η j ∈ H

/-- One countable ordinal serves for countably many statements which become true at some
countable ordinal and remain true. -/
theorem exists_uniform {N : Set ZFSet.{u}} [TransitiveModel N] {I : ZFSet.{u}} (hI : I ∈ N)
    (hc : IsCountableIn N I) {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 N P)
    (h : ∀ i ∈ I, ∃ ξ ∈ aleph1In N, P i ξ)
    (hm : ∀ i ∈ I, ∀ ξ ∈ aleph1In N, ∀ ξ' ∈ aleph1In N, ξ ∈ ξ' → P i ξ → P i ξ') :
    ∃ ξ ∈ aleph1In N, ∀ i ∈ I, P i ξ := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hI aleph1In_mem hP h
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
  exact ⟨β, hβ, fun i hi ↦ hm i hi _ (apply_mem_codomain hff hi) β hβ
    (hb _ (mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ hi)⟩)) (hfs i hi)⟩

/-- A relation given by a bounded formula is definable over all transitive models. -/
theorem exists_definable {α : Type} [Primcodable α] {R : Set ℕ → Set ℕ → α → Prop}
    (h : PAr.{u} R) : ∃ D : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop,
      (∀ (N : Set ZFSet.{u}) [TransitiveModel N], Definable3 N D) ∧
      ∀ (n : ℕ) (G U : Set ℕ), D (zfNat n) (natSet G) (natSet U) ↔
        ∃ a, decode n = some a ∧ R G U a := by
  obtain ⟨F, hF, h⟩ := h
  let ρ (n p q : ZFSet.{u}) : ℕ → ZFSet.{u}
    | 0 => n
    | 1 => p
    | 2 => q
    | 3 => primSet
    | _ => ZFSet.omega
  refine ⟨fun n p q ↦ F (ρ n p q), fun N _ ↦ ?_, fun n G U ↦
    h _ rfl rfl G U n rfl rfl rfl⟩
  have hpr : primSet.{u} ∈ N := primSet_mem
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  refine ((hF.reindex fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | _ => 4).toDefinable3 (M := N)
    [primSet, ZFSet.omega] (by simp [hpr, hw])).of_iff fun ρ _ ↦ iff_of_eq (congrArg F ?_)
  funext i
  match i with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 => rfl
  | _ + 4 => rfl

section Limit

variable (M : CTM.{u}) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A condition that decides which members of `B` are excluded. -/
private theorem exists_avoid {P : ForcingPoset M.carrier} {Γ : ZFSet.{u}} (h : IsCode P Γ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {B p : ZFSet.{u}} (hB : B ∈ M.carrier) (hp : p ∈ G)
    (hav : ∀ j ∈ ZFSet.omega.{u}, j ∈ B → ∀ q ∈ G, ZFSet.pair j q ∉ Γ) :
    ∃ r ∈ G, P.Le r p ∧ ∀ j ∈ ZFSet.omega.{u}, j ∈ B → ∀ q, ZFSet.pair j q ∈ Γ →
      ¬ P.Compat r q := by
  let E := ZFSet.sep (fun r ↦ ∃ j ∈ ZFSet.omega.{u}, j ∈ B ∧ ∃ q ∈ P.P,
    ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) P.P
  have hE : E ∈ M.carrier := by
    have h1 := h.mem
    have h2 := P.le_mem
    have h3 := P.P_mem
    exact sep_mem_of_definable (by zfdef) P.P_mem
  obtain ⟨r, hr, hrp, hav'⟩ := b3_exists_cond_avoiding_of_generic P hG hp hE fun r hr hrG ↦ by
    obtain ⟨hrP, j, hj, hjB, q, hq, hjq, hle⟩ := ZFSet.mem_sep.mp hr
    exact hav j hj hjB q (hG.upward hrG hq hle) hjq
  refine ⟨r, hr, hrp, fun j hj hjB q hjq ⟨s, hs, hsr, hsq⟩ ↦ ?_⟩
  exact hav' s hs hsr (ZFSet.mem_sep.mpr ⟨hs, j, hj, hjB, q, (h.sub j q hjq).2, hjq, hsq⟩)

/-- If `B` meets each approximation then it meets the named set. -/
private theorem limit_hit {α Γ B S : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G)
    (hΓ : IsCode (fsIterPoset M.carrier book hb hbf α hα) Γ)
    (hS : ∀ j q, ZFSet.pair j q ∈ Γ → dom q ⊆ S) (hB : B ∈ M.carrier)
    (h0 : ∃ j ∈ ZFSet.omega.{u}, j ∈ B ∧ ∃ q, ZFSet.pair j q ∈ Γ)
    (h1 : ∀ γ ∈ S, γ ∈ α → ∃ j ∈ ZFSet.omega.{u}, j ∈ B ∧ Row Γ (insert γ γ) G j) :
    ∃ j ∈ ZFSet.omega.{u}, j ∈ B ∧ ∃ q ∈ G, ZFSet.pair j q ∈ Γ := by
  by_contra hno
  obtain ⟨p, hp, -, hav⟩ := exists_avoid M hΓ hG hB hG.one_mem fun j hj hjB q hq hjq ↦
    hno ⟨j, hj, hjB, q, hq, hjq⟩
  have hpα := hG.subset hp
  have hpd := (mem_fsDomain (FSCond.stage_mem hα)).mp hpα
  have hoα := FSCond.ordinal hα
  rcases exists_last M (S := S) hpd.2.2.2
    (fun γ hγ ↦ hoα.mem (FSCond.mem_dom_or_lt hα hpα hγ)) with h | ⟨γ, hγ, hγS, h⟩
  · obtain ⟨j, hj, hjB, q, hjq⟩ := h0
    refine hav j hj hjB q hjq ?_
    have h02 : (∅ : ZFSet.{u}) ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 ZFSet.omega_zero)
    have hr (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
        exact ZFSet.notMem_empty a ha
    have hP0 := (fsIterPoset M.carrier book hb hbf ∅ h02).one_mem_P
    refine FSCond.compat_of_restrict (ZFSet.empty_subset _) h02 hpα (hΓ.sub j q hjq).2
      (fun γ hγ ↦ ?_) hP0 ?_ ?_
    · obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hγ
      exact (h γ h2 (hS j q hjq h3)).elim
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
    · rw [hr]
      exact (fsIterPoset M.carrier book hb hbf ∅ h02).le_refl _ hP0
  · have hγα := FSCond.mem_dom_or_lt hα hpα hγ
    obtain ⟨j, hj, hjB, q, hjq, hqG⟩ := h1 γ hγS hγα
    refine hav j hj hjB q hjq ?_
    have hs : insert γ γ ⊆ α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγα
      · exact hoα.isTransitive _ hγα hx
    have hδ := FSCond.succ_stage hα hγα
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have hqα := (hΓ.sub j q hjq).2
    have h2 := fsIter_le_restrict hα hδ hs hrp
    have h3 := fsIter_le_restrict hα hδ hs hrq
    rw [restrict_eq_self_of_mem_fsDomain (FSCond.stage_mem hδ) (restrict_mem_fsDomain
      (FSCond.stage_mem hα) (FSCond.stage_mem hδ) hs hqα)] at h3
    exact FSCond.compat_of_restrict hs hδ hpα hqα (fun x hx ↦
      h x (ZFSet.mem_inter.mp hx).1 (hS j q hjq (ZFSet.mem_inter.mp hx).2))
      (FSCond.restrict_mem_res hG hs hδ hr).2 h2 h3

/-- The sequence catches the large sets at a stage if it does so in the ground model and at the
successor of each earlier stage. -/
theorem catches_limit {E : ℕ → ZFSet.{u} → Prop} {H α : ZFSet.{u}} (hH : H ∈ M.carrier)
    (h0 : Catches M.carrier E H (aleph1In M.carrier))
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
      (K : Set ZFSet.{u}) (hK : IsGeneric (fsIterPoset M.carrier book hb hbf _ hγ) K),
      Catches (M.extend _ hK).carrier E H (aleph1In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hb hbf α hα) G) :
    Catches (M.extend _ hG).carrier E H (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, S, hS, hSc, hΓS⟩ := exists_code M hb hbf hα hG hx
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (fsIter_hasCCC M hb hbf α hα) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : fsDomain M.carrier α ∈ M.carrier := (fsIterPoset M.carrier book hb hbf α hα).P_mem
  have hαM := FSCond.stage_mem hα
  have hGs : genericSet _ G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hΓM := hΓ.mem
  -- the approximation in the ground model
  let X := ZFSet.sep (fun j ↦ ∃ q ∈ fsDomain M.carrier α, ZFSet.pair j q ∈ Γ) ZFSet.omega
  have hX : X ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  have hXm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ X ↔ ∃ q, ZFSet.pair j q ∈ Γ :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, q, _, h⟩ ↦ ⟨q, h⟩, fun ⟨q, h⟩ ↦ ⟨hj, q, (hΓ.sub j q h).2, h⟩⟩
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := h0 X hX fun m ↦ by
    obtain ⟨j, hj, hjE, hjx⟩ := ho m
    obtain ⟨q, -, hq⟩ := (hΓx j hj).mp hjx
    exact ⟨j, hj, hjE, (hXm j hj).mpr ⟨q, hq⟩⟩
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
  have hHG := hsub hH
  have hαG := hsub hαM
  have hOG : aleph1In M.carrier ∈ (M.extend _ hG).carrier := hsub aleph1In_mem
  have hoO : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := exists_uniform (N := (M.extend _ hG).carrier) (I := S)
    (P := fun γ ξ ↦ γ ∈ α → ∀ η ∈ aleph1In M.carrier, ξ ∈ η →
      ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair γ j ∈ W ∧ ZFSet.pair η j ∈ H) (hsub hS)
    (let ⟨e, he, hi⟩ := hSc; ⟨e, hsub he, hi⟩) (by zfdef) (fun γ hγS ↦ by
      rw [h1]
      by_cases hγα : γ ∈ α
      swap
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun h ↦ (hγα h).elim⟩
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
      obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY fun m ↦ by
        obtain ⟨j, hj, hjE, hjx⟩ := ho m
        obtain ⟨q, hqG, hq⟩ := (hΓx j hj).mp hjx
        exact ⟨j, hj, hjE, (hYm j hj).mpr ((hWm hγS hj).mpr
          ⟨hγα, q, hq, (FSCond.restrict_mem_res hG (hle hγα) hδ hqG).1⟩)⟩
      refine ⟨ξ, hξ, fun _ η hη hlt ↦ ?_⟩
      obtain ⟨j, hj, hjY, hjH⟩ := hc η hη hlt
      exact ⟨j, hj, (hYm j hj).mp hjY, hjH⟩)
    fun γ _ ξ _ ξ' _ hlt hP hγ η hη hη' ↦ hP hγ η hη ((hoO.mem hη).isTransitive _ hη' hlt)
  rw [h1] at hξ₁
  obtain ⟨ξ, hξ, hs₀, hs₁⟩ := exists_upper_index M hξ₀ hξ₁
  refine ⟨ξ, hξ, fun η hη hξη ↦ ?_⟩
  have hηM := TransitiveModel.trans aleph1In_mem hη
  let B := ZFSet.sep (fun j ↦ ZFSet.pair η j ∈ H) ZFSet.omega
  have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) hw
  obtain ⟨j, hj, hjB, hq⟩ := limit_hit M hb hbf hα hG hΓ hΓS hB (by
      obtain ⟨j, hj, hjX, hjH⟩ := hc₀ η hη (hs₀ hη hξη)
      exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨hj, hjH⟩, (hXm j hj).mp hjX⟩) fun γ hγS hγα ↦ by
    obtain ⟨j, hj, hjW, hjH⟩ := hc₁ γ hγS hγα η hη (hs₁ hη hξη)
    exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨hj, hjH⟩, ((hWm hγS hj).mp hjW).2⟩
  exact ⟨j, hj, (hΓx j hj).mpr hq, (ZFSet.mem_sep.mp hjB).2⟩

end Limit

end TopologyByExample.Forcing.SummableLaver
