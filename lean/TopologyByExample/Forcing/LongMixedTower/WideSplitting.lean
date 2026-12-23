/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerQSet.Step
public import TopologyByExample.Forcing.CompactnessFails.WideHechler
import all TopologyByExample.Forcing.HechlerIteration.Ground
import all TopologyByExample.Forcing.HechlerIteration.Preserve
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Eventually splitting sequences in iterations of large posets

A sequence of length `ω₁` that eventually splits every infinite set of natural numbers of the first
model keeps this property in a finite support iteration of posets of any size and any length,
provided that each iterand keeps it. An iterand keeps it if each name for an infinite set of natural
numbers has countably many test sets.

* `Frame.eventuallySplits_of_steps`: the limit stages keep the property.
* `Frame.step_of_test_sets`: a stage with test sets keeps the property.
* `Frame.IsHechlerBook.eventuallySplits`: the iteration of Hechler forcing keeps the property.

The proofs are adapted from `TopologyByExample.Forcing.HechlerIteration.Preserve` and
`TopologyByExample.Forcing.HechlerQSet.Preserve`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler

namespace Frame

variable {M : CTM.{u}} (I : Frame M.carrier) {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc I.L I.names book)

omit hb hbf in
/-- Successors of the members of a stage are stages. -/
theorem succ_stage {α γ : ZFSet.{u}} (hα : α ∈ insert I.L I.L) (hγ : γ ∈ α) :
    insert γ γ ∈ insert I.L I.L := by
  have h := FSCond.succ_mem_insert (I.ordinal hα) hγ
  rcases ZFSet.mem_insert_iff.mp h with h | h
  · rwa [h]
  · exact I.stage_of_mem hα h

/-- Every set of natural numbers has a code with countably many conditions for each number. -/
private theorem exists_code {α x : ZFSet.{u}} (hα : α ∈ insert I.L I.L)
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) (hx : x ∈ (M.extend _ hG).carrier) :
    ∃ Γ, IsCode (I.poset book hb hbf α hα) Γ ∧
      (∀ j ∈ ZFSet.omega.{u}, j ∈ x ↔ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) ∧
      ∃ S ∈ M.carrier, IsCountableIn M.carrier S ∧ ∀ j q, ZFSet.pair j q ∈ Γ → dom q ⊆ S := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hαM := I.stage_mem hα
  have hL := I.L_mem
  let P := I.poset book hb hbf α hα
  have hP : I.conds α ∈ M.carrier := P.P_mem
  obtain ⟨τ, hτ, hn, rfl⟩ := hx
  obtain ⟨g, hg, -, hgτ⟩ := ccc_nice_antichain_map M P hw hτ hn
  obtain ⟨hgM, hgf⟩ := (mem_funsIn hw (antichainsIn_mem P)).mp hg
  have hgA {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :=
    (mem_antichainsIn P).mp (apply_mem_codomain hgf hj)
  obtain ⟨Γ, hΓ, hΓm⟩ := Hechler.exists_graph hw hP hgM hgf
  refine ⟨Γ, ⟨hΓ, fun j q h ↦ ⟨((hΓm j q).mp h).1, ((hΓm j q).mp h).2.1⟩⟩, fun j hj ↦ ?_, ?_⟩
  · rw [hgτ j hj G hG]
    exact ⟨fun ⟨q, hq, hqG⟩ ↦ ⟨q, hqG, (hΓm j q).mpr ⟨hj, hG.subset hqG, hq⟩⟩,
      fun ⟨q, hqG, hq⟩ ↦ ⟨q, ((hΓm j q).mp hq).2.2, hqG⟩⟩
  · obtain ⟨F, hF, hFi, hFs, hFe⟩ := exists_family hΓ hw hP
    let Q := ZFSet.sUnion F
    have hQ : Q ∈ M.carrier := sUnion_mem hF
    have hQc : IsCountableIn M.carrier Q := by
      refine isCountableIn_sUnion_of_isCountableIn hF hFi fun s hs ↦ ?_
      obtain ⟨j, hj, rfl⟩ := hFe s hs
      have hc := hgA hj
      exact hasInjectionIn_trans (trans hF hs) hc.1 hw (hasInjectionIn_of_subset (trans hF hs)
        fun q hq ↦ ((hΓm j q).mp (ZFSet.mem_sep.mp hq).2).2.2) (hccc _ hc.1 hc.2)
    let T := ZFSet.sep (fun p ↦ ∃ q ∈ Q, ∃ γ ∈ I.L, p = ZFSet.pair q γ ∧ γ ∈ dom q)
      (ZFSet.prod Q I.L)
    have hT : T ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.mem_dom 0 1)))
      exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [Q, I.L] (by
        simp [hQ, hL])).of_iff fun _ _ ↦ Iff.rfl) (prod_mem hQ hL)
    obtain ⟨F', hF', hFi', hFs', hFe'⟩ := exists_family hT hQ hL
    have hTm {q γ : ZFSet.{u}} (hq : ZFSet.pair q γ ∈ T) : q ∈ Q ∧ γ ∈ dom q := by
      obtain ⟨-, q', hq', γ', -, he, h⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hq', h⟩
    refine ⟨ZFSet.sUnion F', sUnion_mem hF', isCountableIn_sUnion_of_isCountableIn hF'
      (hasInjectionIn_trans hF' hQ hw hFi' hQc) fun s hs ↦ ?_, fun j q hjq γ hγ ↦ ?_⟩
    · obtain ⟨q, hq, rfl⟩ := hFe' s hs
      obtain ⟨X, hX, hqX⟩ := ZFSet.mem_sUnion.mp hq
      obtain ⟨j, hj, rfl⟩ := hFe X hX
      have hq' := (I.mem_conds (I.stage_mem hα)).mp (ZFSet.mem_sep.mp hqX).1
      exact hasInjectionIn_trans (trans hF' hs) (dom_mem hq'.1) hw
        (hasInjectionIn_of_subset (trans hF' hs) fun γ hγ ↦ (hTm (ZFSet.mem_sep.mp hγ).2).2)
        (isCountableIn_of_isFiniteIn (dom_mem hq'.1) hq'.2.2.2)
    · obtain ⟨hj, hqα, hqg⟩ := (hΓm j q).mp hjq
      have hqQ : q ∈ Q := ZFSet.mem_sUnion.mpr ⟨_, hFs j hj, ZFSet.mem_sep.mpr ⟨hqα, hjq⟩⟩
      have hγ2 := I.stage_subset hα (I.mem_dom_or_lt hα hqα hγ)
      exact ZFSet.mem_sUnion.mpr ⟨_, hFs' q hqQ, ZFSet.mem_sep.mpr ⟨hγ2, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hqQ, hγ2⟩, q, hqQ, γ, hγ2, rfl, hγ⟩⟩⟩

/-- If `B` meets each approximation in an infinite set then it meets the named set in an infinite
set. -/
private theorem hit_of_rows {α Γ B S : ZFSet.{u}}
    (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G)
    (hΓ : IsCode (I.poset book hb hbf α hα) Γ)
    (hS : ∀ j q, ZFSet.pair j q ∈ Γ → dom q ⊆ S) (hB : B ∈ M.carrier)
    (h0 : Often fun j ↦ j ∈ B ∧ ∃ q, ZFSet.pair j q ∈ Γ)
    (h1 : ∀ γ ∈ S, γ ∈ α → Often fun j ↦ j ∈ B ∧ Row Γ (insert γ γ) G j) :
    Often fun j ↦ j ∈ B ∧ ∃ q ∈ G, ZFSet.pair j q ∈ Γ := by
  intro m hm
  by_contra hno
  obtain ⟨p, hp, -, hav⟩ := hΓ.exists_avoid hG hB hm hG.one_mem fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  have hpα := hG.subset hp
  have hpd := (I.mem_conds (I.stage_mem hα)).mp hpα
  have hoα := I.ordinal hα
  rcases exists_last M (S := S) hpd.2.2.2
    (fun γ hγ ↦ hoα.mem (I.mem_dom_or_lt hα hpα hγ)) with h | ⟨γ, hγ, hγS, h⟩
  · obtain ⟨j, hj, hmj, hjB, q, hjq⟩ := h0 m hm
    refine hav j hj hmj hjB q hjq ?_
    have h02 : (∅ : ZFSet.{u}) ∈ insert I.L I.L :=
      ZFSet.mem_insert_iff.mpr (by
        rcases ZFSet.isOrdinal_empty.mem_trichotomous I.L_ord with h | h | h
        exacts [Or.inr h, Or.inl h, (ZFSet.notMem_empty _ h).elim])
    have hr (r : ZFSet.{u}) : restrict r ∅ = ∅ :=
      (ZFSet.eq_empty _).mpr fun z hz ↦ by
        obtain ⟨-, a, ha, -⟩ := mem_restrict.mp hz
        exact ZFSet.notMem_empty a ha
    have hP0 := (I.poset book hb hbf ∅ h02).one_mem_P
    refine I.compat_of_restrict hb hbf (ZFSet.empty_subset _) h02 hpα (hΓ.sub j q hjq).2
      (fun γ hγ ↦ ?_) hP0 ?_ ?_
    · obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp hγ
      exact (h γ h2 (hS j q hjq h3)).elim
    · rw [hr]
      exact (I.poset book hb hbf ∅ h02).le_refl _ hP0
    · rw [hr]
      exact (I.poset book hb hbf ∅ h02).le_refl _ hP0
  · have hγα := I.mem_dom_or_lt hα hpα hγ
    obtain ⟨j, hj, hmj, hjB, q, hjq, hqG⟩ := h1 γ hγS hγα m hm
    refine hav j hj hmj hjB q hjq ?_
    have hs : insert γ γ ⊆ α := fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      · exact hγα
      · exact hoα.isTransitive _ hγα hx
    have hδ := I.succ_stage hα hγα
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hqG
    have hqα := (hΓ.sub j q hjq).2
    have h2 := I.iter_le_restrict hα hδ hs hrp
    have h3 := I.iter_le_restrict hα hδ hs hrq
    rw [I.restrict_eq_self (I.stage_mem hδ) (I.restrict_mem_conds
      (I.stage_mem hα) (I.stage_mem hδ) hs hqα)] at h3
    exact I.compat_of_restrict hb hbf hs hδ hpα hqα (fun x hx ↦
      h x (ZFSet.mem_inter.mp hx).1 (hS j q hjq (ZFSet.mem_inter.mp hx).2))
      (I.restrict_mem_res hb hbf hG hs hδ hr).2 h2 h3

/-- The property holds at a stage if it holds in the ground model and at the successor of each
earlier stage. -/
private theorem limit {A α : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hα : α ∈ insert I.L I.L)
    (h : ∀ γ ∈ α, ∀ (hγ : insert γ γ ∈ insert I.L I.L)
      (K : Set ZFSet.{u}) (hK : IsGeneric (I.poset book hb hbf _ hγ) K),
      EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier))
    (hccc : HasCCC M.carrier (I.poset book hb hbf α hα)) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, S, hS, hSc, hΓS⟩ := I.exists_code hb hbf hα (hccc) hG hx
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have h1 : aleph1In (M.extend _ hG).carrier = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ (hccc) hG
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hP : I.conds α ∈ M.carrier := (I.poset book hb hbf α hα).P_mem
  have hαM := I.stage_mem hα
  have hGs : genericSet _ G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  -- the approximation in the ground model
  let X := ZFSet.sep (fun j ↦ ∃ q ∈ I.conds α, ZFSet.pair j q ∈ Γ) ZFSet.omega
  have hX : X ∈ M.carrier :=
    sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
      (M := M.carrier) [I.conds α, Γ] (by simp [hP, hΓ.mem])).of_iff
        fun _ _ ↦ Iff.rfl) hw
  have hXm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ X ↔ ∃ q, ZFSet.pair j q ∈ Γ :=
    ZFSet.mem_sep.trans ⟨fun ⟨_, q, _, h⟩ ↦ ⟨q, h⟩, fun ⟨q, h⟩ ↦ ⟨hj, q, (hΓ.sub j q h).2, h⟩⟩
  obtain ⟨ξ₀, hξ₀, hc₀⟩ := h0 X hX (ho.mono fun j hj hjx ↦ by
    obtain ⟨q, -, hq⟩ := (hΓx j hj).mp hjx
    exact (hXm j hj).mpr ⟨q, hq⟩)
  -- the approximations at the successors of the members of the support
  have hα' : insert α α ∈ M.carrier := insert_mem hαM hαM
  let W := ZFSet.sep (fun p ↦ ∃ γ ∈ S, ∃ j ∈ ZFSet.omega.{u}, p = ZFSet.pair γ j ∧ γ ∈ α ∧
    ∃ q ∈ I.conds α, ZFSet.pair j q ∈ Γ ∧ ∃ δ ∈ insert α α, δ = insert γ γ ∧
      ∃ r ∈ genericSet (I.poset book hb hbf α hα) G,
        r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ δ) (ZFSet.prod S ZFSet.omega)
  have hW : W ∈ (M.extend _ hG).carrier := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.mem 1 5).and (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
        (PureDelta0.bex 9 ((PureDelta0.isSucc 3 0).and (PureDelta0.bex 11
          (delta0_isRestrict 0 2 1)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hG).carrier)
      [S, ZFSet.omega, α, I.conds α, Γ, insert α α,
        genericSet (I.poset book hb hbf α hα) G] fun z hz ↦ ?_).of_iff
          fun _ _ ↦ Iff.rfl) (prod_mem (hsub hS) (hsub hw))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hS, hsub hw, hsub hαM, hsub hP, hsub hΓ.mem, hsub hα', hGs]
  have hoα := I.ordinal hα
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
      have hδ := I.succ_stage hα hγα
      have hK := I.iter_generic_restrict hb hbf hα hδ (hle hγα) hG
      let K := {p | p ∈ G ∧ p ∈ I.conds (insert γ γ)}
      have hsubK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hKs : genericSet _ K ∈ (M.extend _ hK).carrier :=
        genericSet_mem_genericExtension _ hK.toIsFilter
      let Y := ZFSet.sep (fun j ↦ ∃ q ∈ I.conds α, ZFSet.pair j q ∈ Γ ∧
        ∃ r ∈ genericSet (I.poset book hb hbf _ hδ) K,
          r ⊆ q ∧ ∀ z ∈ q, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ insert γ γ) ZFSet.omega
      have hY : Y ∈ (M.extend _ hK).carrier := by
        have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.bex 4 (delta0_isRestrict 0 1 6)))
        refine sep_mem_of_definable ((hraw.toDefinable1 (M := (M.extend _ hK).carrier)
          [I.conds α, Γ, genericSet (I.poset book hb hbf _ hδ) K,
            insert γ γ] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) (hsubK hw)
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        exacts [hsubK hP, hsubK hΓ.mem, hKs, hsubK (I.stage_mem hδ)]
      have hYm (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) : j ∈ Y ↔ ZFSet.pair γ j ∈ W := by
        rw [hWm hγS hj, and_iff_right hγα]
        refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
        · rintro ⟨-, q, -, hq, r, hr, hrq⟩
          obtain rfl := isRestrict_iff.mp hrq
          exact ⟨q, hq, ((mem_genericSet hK.subset).mp hr).1⟩
        · rintro ⟨q, hq, hr⟩
          have hqα := (hΓ.sub j q hq).2
          exact ⟨hj, q, hqα, hq, _, (mem_genericSet hK.subset).mpr ⟨hr, I.restrict_mem_conds hαM
            (I.stage_mem hδ) (hle hγα) hqα⟩, isRestrict_iff.mpr rfl⟩
      obtain ⟨ξ, hξ, hc⟩ := h γ hγα hδ _ hK Y hY (hoW.mono fun j hj ↦ (hYm j hj).mpr)
      rw [h1]
      exact ⟨ξ, hξ, fun η hη hlt ↦ (hc η hη hlt).congr hYm⟩
  rw [h1] at hξ₁ hc₁
  obtain ⟨ξ, hξ, hs₀, hs₁⟩ := exists_upper_index M hξ₀ hξ₁
  refine ⟨ξ, hξ, fun η hη hξη ↦ (cuts_of_sides M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans aleph1In_mem hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  refine I.hit_of_rows hb hbf hα hG hΓ hΓS hB ?_ fun γ hγS hγα ↦ ?_
  · exact ((hc₀ η hη (hs₀ hη hξη)).side hBs).mono fun j hj h ↦
      ⟨h.1, (hXm j hj).mp h.2⟩
  · refine ((hc₁ η hη (hs₁ hη hξη) γ hγS (ho.mono fun j hj hjx ↦ ?_)).side hBs).mono
      fun j hj h ↦ ⟨h.1, ((hWm hγS hj).mp h.2).2⟩
    obtain ⟨q, hqG, hq⟩ := (hΓx j hj).mp hjx
    exact (hWm hγS hj).mpr ⟨hγα, q, hq,
      (I.restrict_mem_res hb hbf hG (hle hγα) (I.succ_stage hα hγα) hqG).1⟩

/-- A stage keeps an eventually splitting sequence if each name for an infinite set of natural
numbers in its iterand has countably many test sets in the previous model. Here `Neg` and `Pos`
relate a number to the conditions that exclude it and that include it. -/
theorem step_of_test_sets {A β : ZFSet.{u}} (hA : A ∈ M.carrier) (hβ : β ∈ I.L)
    (hα : insert β β ∈ insert I.L I.L)
    (hc₀ : HasCCC M.carrier (I.before hb hbf hβ))
    (hccc : HasCCC M.carrier (I.poset book hb hbf _ hα))
    (hgood : I.Good β (I.le book β) (apply book β))
    {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf _ hα) G)
    (hK : IsGeneric (I.before hb hbf hβ) (I.res G β))
    {R : ZFSet.{u}} (hR : R = I.eval (apply book β)
      (genericSet (I.before hb hbf hβ) (I.res G β)))
    (hrefl : ∀ ξ ∈ I.W, ZFSet.pair ξ ξ ∈ R)
    (hzero : ∀ ξ ∈ I.W, ZFSet.pair ξ ∅ ∈ R)
    (htests : ∀ Neg ∈ (M.extend _ hK).carrier, ∀ Pos : ZFSet.{u},
      (∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg) →
      (∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos) →
      (∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) →
      ∀ ξ₀, (∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) →
      ∃ V ∈ (M.extend _ hK).carrier, ∃ W ∈ (M.extend _ hK).carrier, ∀ a : ZFSet.{u},
        Hechler.Meets V FS a → Hechler.Meets W FS a → ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R →
          ∀ m ∈ ZFSet.omega.{u}, ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg)
    (h : EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier)) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  subst hR
  intro x hx ho
  obtain ⟨Γ, hΓ, hΓx, -⟩ := I.exists_code hb hbf hα (hccc) hG hx
  let P := I.poset book hb hbf (insert β β) hα
  let K := I.res G β
  let N := (M.extend _ hK).carrier
  let R := I.eval (apply book β) (genericSet (I.before hb hbf hβ) K)
  have hsub : M.carrier ⊆ N := subset_genericExtension _ hK.one_mem
  have hO : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hO' : I.W ∈ M.carrier := I.W_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In N = aleph1In M.carrier :=
    ccc_aleph1In_eq M _ hc₀ hK
  have hKs : genericSet (I.before hb hbf hβ) K ∈ N :=
    genericSet_mem_genericExtension _ hK.toIsFilter
  have hββ : β ⊆ insert β β := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hβ' := ZFSet.mem_insert_of_mem I.L hβ
  have hαM := I.stage_mem hα
  have hfn {p : ZFSet.{u}} (hp : p ∈ P.P) := ((I.mem_conds hαM).mp hp).2.2.1
  have hval {p ξ : ZFSet.{u}} (hp : p ∈ P.P) (h : ZFSet.pair β ξ ∈ p) : ξ ∈ I.W :=
    (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hp).2.1 h)).2
  have hRO : R ⊆ ZFSet.prod (I.W) (I.W) := ZFSet.sep_subset
  have h0 : (∅ : ZFSet.{u}) ∈ I.W := I.zero
  -- the two relations between numbers and conditions of the last iterand
  let Neg := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ I.W,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, (∃ r ∈ genericSet (I.before hb hbf hβ) K,
      r ⊆ p ∧ ∀ z ∈ p, z ∈ r ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β) ∧ ZFSet.pair β ξ ∈ p ∧
      ∀ q ∈ P.P, ZFSet.pair j q ∈ Γ → ¬ ∃ s ∈ P.P, ZFSet.pair s p ∈ P.le ∧ ZFSet.pair s q ∈ P.le)
    (ZFSet.prod ZFSet.omega (I.W))
  let Pos := ZFSet.sep (fun x ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ ξ ∈ I.W,
    x = ZFSet.pair j ξ ∧ ∃ p ∈ P.P, restrict p β ∈ K ∧ ZFSet.pair β ξ ∈ p ∧
      ∃ q, ZFSet.pair j q ∈ Γ ∧ P.Le p q) (ZFSet.prod ZFSet.omega (I.W))
  have hNeg : Neg ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 ((PureDelta0.bex 7 (delta0_isRestrict 0 1 9)).and
        ((PureDelta0.pair_mem 8 1 0).and (PureDelta0.ball 6 ((PureDelta0.pair_mem 3 0 10).imp
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 2 12).and
            (PureDelta0.pair_mem 0 1 12))).not)))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [ZFSet.omega, I.W,
      P.P, genericSet (I.before hb hbf hβ) K, β, Γ, P.le] fun z hz ↦ ?_).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem (hsub hw) (hsub hO'))
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
    exacts [hsub hw, hsub hO', hsub P.P_mem, hKs, hsub (I.stage_mem hβ'), hsub hΓ.mem,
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
    refine I.exists_ext (hβ := hβ) hK hp hq hpK hqK
      (ZFSet.pair_mem_prod.mp (hRO h1)).1 (fun _ ↦ ?_) fun _ ↦ ?_
    · rwa [apply_eq_of_mem (hfn hp) hpξ]
    · rwa [apply_eq_of_mem (hfn hq) hqη]
  have hpass {p : ZFSet.{u}} (hp : p ∈ P.P) (hpK : restrict p β ∈ K) :
      ∃ w ∈ P.P, restrict w β ∈ K ∧ P.Le w p ∧ ∃ ξ, ZFSet.pair β ξ ∈ w ∧
        (ZFSet.pair β ξ ∈ p ∨ β ∉ dom p ∧ ξ = ∅) := by
    by_cases hd : β ∈ dom p
    · obtain ⟨ξ, hξ⟩ := mem_dom.mp hd
      exact ⟨p, hp, hpK, P.le_refl p hp, ξ, hξ, Or.inl hξ⟩
    · obtain ⟨w, hw, hwK, hwβ, hwp, -⟩ := I.exists_ext (hβ := hβ) (hα := hα) hK hp hp hpK hpK
        h0 (fun h ↦ (hd h).elim) fun h ↦ (hd h).elim
      exact ⟨w, hw, hwK, hwp, ∅, hwβ, Or.inr ⟨hd, rfl⟩⟩
  obtain ⟨p₀, hp₀, hinf⟩ := hΓ.exists_forces_often hG (ho.mono fun j hj hjx ↦ (hΓx j hj).mp hjx)
  have hres {p : ZFSet.{u}} (hp : p ∈ G) : restrict p β ∈ K :=
    I.restrict_mem_res hb hbf hG hββ hβ' hp
  have hp₀P := hG.subset hp₀
  obtain ⟨p₁, hp₁, hp₁K, hp₁₀, ξ₀, hξ₀, hξ₀'⟩ := hpass hp₀P (hres hp₀)
  have hξ₀1 := hval hp₁ hξ₀
  -- every condition below `ξ₀` allows arbitrarily large members
  have hex (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ ξ₀ ∈ R) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega.{u}) :
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos := by
    obtain ⟨p, hp, hpK, hpξ, hpp₁, -⟩ := hext hp₁ hp₁ hp₁K hp₁K hξ₀ hξ₀ hξ hξ
    let D := ZFSet.sep (fun u ↦ ∃ r ∈ P.P, ZFSet.pair r p ∈ P.le ∧
      (∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ∃ q ∈ P.P, ZFSet.pair j q ∈ Γ ∧ ZFSet.pair r q ∈ P.le) ∧
      (u ⊆ r ∧ ∀ z ∈ r, z ∈ u ↔ ∃ a b, z = ZFSet.pair a b ∧ a ∈ β)) (I.conds β)
    have hPβ : I.conds β ∈ M.carrier := (I.before hb hbf hβ).P_mem
    have hD : D ∈ M.carrier := by
      have hraw := PureDelta0.bex.{u} 1 ((PureDelta0.pair_mem 0 3 4).and
        ((PureDelta0.bex 5 ((PureDelta0.mem 7 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.pair_mem 2 0 6))))).and
            (delta0_isRestrict 1 0 8)))
      refine sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier) [P.P, p, P.le, ZFSet.omega,
        m, Γ, β] fun z hz ↦ ?_).of_iff fun _ _ ↦ Iff.rfl) hPβ
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      exacts [P.P_mem, trans P.P_mem hp, P.le_mem, hw, trans hw hm, hΓ.mem, I.stage_mem hβ']
    obtain ⟨v, hv, hvD, -⟩ := hK.meets_denseBelow hpK hD fun v hv hvp ↦ by
      obtain ⟨hr, hrv, -, hrp⟩ := I.iter_compat_of_le_restrict hα hβ' hββ hp hv hvp
      obtain ⟨j, hj, hmj, q, hjq, s, hs, hsr, hsq⟩ := hinf m hm _ hr
        (P.le_trans hrp (P.le_trans hpp₁ hp₁₀))
      have hsv := I.iter_le_restrict hα hβ' hββ hsr
      rw [hrv] at hsv
      have hsv : (I.before hb hbf hβ).Le (restrict s β) v := hsv
      exact ⟨restrict s β, ZFSet.mem_sep.mpr ⟨hsv.mem_left, s, hs,
        P.le_trans hsr hrp, ⟨j, hj, hmj, q, (hΓ.sub j q hjq).2, hjq, hsq⟩,
          isRestrict_iff.mpr rfl⟩, hsv⟩
    obtain ⟨-, r, hr, hrp, ⟨j, hj, hmj, q, hq, hjq, hrq⟩, hvr⟩ := ZFSet.mem_sep.mp hvD
    obtain rfl := isRestrict_iff.mp hvr
    obtain ⟨η, hη, hηξ⟩ := I.last_rel (hβ := hβ) hK hgood hrp hv hpξ
    exact ⟨η, hηξ, j, hj, hmj, hPosm.mpr ⟨hj, r, hr, hv, hη, q, hjq, hrq⟩⟩
  obtain ⟨V, hV, W, hW, htest⟩ := htests Neg hNeg Pos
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
  have h' : EventuallySplits N A (aleph1In N) := h1.symm ▸ h
  obtain ⟨ξ₁, hξ₁, hc₁⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hV
  obtain ⟨ξ₂, hξ₂, hc₂⟩ := h'.sections (hsub hA) FS_mem isCountableIn_finSeqs_omega hW
  rw [h1] at hξ₁ hc₁ hξ₂ hc₂
  obtain ⟨ξ, hξ, hs₁, hs₂⟩ := exists_upper_index M hξ₁ hξ₂
  refine ⟨ξ, hξ, fun η hη hξη ↦ (cuts_of_sides M (P := fun j ↦ ∃ q ∈ G, ZFSet.pair j q ∈ Γ) hA
    (trans hO hη) fun B hB hBs ↦ ?_).congr fun j hj ↦ (hΓx j hj).symm⟩
  intro m hm
  by_contra hno
  obtain ⟨p, hp, hpp₀, hav⟩ := hΓ.exists_avoid hG hB hm hp₀ fun j hj hmj hjB q hq hjq ↦
    hno ⟨j, hj, hmj, hjB, q, hq, hjq⟩
  obtain ⟨w, hw, hwK, hwp, ζ, hζ, hζ'⟩ := hpass (hG.subset hp) (hres hp)
  have hζ1 := hval hw hζ
  have hζξ : ZFSet.pair ζ ξ₀ ∈ R := by
    rcases hξ₀' with hd | ⟨-, rfl⟩
    · obtain ⟨ζ', hζw, hrel⟩ := I.last_rel (hβ := hβ) hK hgood (P.le_trans hwp hpp₀) hwK hd
      rwa [(hfn hw).2 _ _ _ hζ hζw]
    · exact hzero _ hζ1
  obtain ⟨j, hjB, hmj, hjn⟩ := htest (B ∩ ZFSet.omega)
    (fun i hi ho ↦ ((hc₁ η hη (hs₁ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩)
    (fun i hi ho ↦ ((hc₂ η hη (hs₂ hη hξη) i hi ho).side hBs).mono fun j hj h ↦
      ⟨ZFSet.mem_inter.mpr ⟨h.1, hj⟩, h.2⟩) ζ hζξ m hm
  obtain ⟨hjB, hj⟩ := ZFSet.mem_inter.mp hjB
  exact hjn (hNegm.mpr ⟨hj, w, hw, hwK, hζ, fun q hjq ⟨s, hs, hsw, hsq⟩ ↦
    hav j hj hmj hjB q hjq ⟨s, hs, P.le_trans hsw hwp, hsq⟩⟩)

/-- An eventually splitting sequence of the first model remains eventually splitting at every stage
if each iterand keeps it. -/
theorem eventuallySplits_of_steps {A : ZFSet.{u}} (hA : A ∈ M.carrier)
    (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L),
      HasCCC M.carrier (I.poset book hb hbf α hα))
    (hstep : ∀ (β : ZFSet.{u}) (hβ : β ∈ I.L) (hδ : insert β β ∈ insert I.L I.L)
      (K : Set ZFSet.{u}) (hK : IsGeneric (I.poset book hb hbf _ hδ) K)
      (hL : IsGeneric (I.before hb hbf hβ) (I.res K β)),
      EventuallySplits (M.extend _ hL).carrier A (aleph1In M.carrier) →
        EventuallySplits (M.extend _ hK).carrier A (aleph1In M.carrier))
    (α : ZFSet.{u}) (hα : α ∈ insert I.L I.L)
    (G : Set ZFSet.{u}) (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  induction α using ZFSet.inductionOn generalizing G with
  | h α ih =>
    refine I.limit hb hbf hA h0 hα (fun β hβα hδ K hK ↦ ?_) (hccc α hα) hG
    have hβ := I.stage_subset hα hβα
    have hL := I.iter_generic_restrict hb hbf hδ (ZFSet.mem_insert_of_mem _ hβ)
      (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hK
    exact hstep β hβ hδ K hK hL (ih β hβα _ _ hL)

variable {I}

/-- **The iteration of Hechler forcing keeps the splitting number small.** An eventually splitting
sequence of the first model remains eventually splitting. -/
theorem IsHechlerBook.eventuallySplits {hb : book ∈ M.carrier}
    {hbf : ZFSet.IsFunc I.L I.names book} (h : I.IsHechlerBook hb hbf) {A : ZFSet.{u}}
    (hA : A ∈ M.carrier) (h0 : EventuallySplits M.carrier A (aleph1In M.carrier))
    {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}}
    (hG : IsGeneric (I.poset book hb hbf α hα) G) :
    EventuallySplits (M.extend _ hG).carrier A (aleph1In M.carrier) := by
  refine I.eventuallySplits_of_steps hb hbf hA h0 (fun α hα ↦ h.ccc hα)
    (fun β hβ hδ K hK hL hs ↦ ?_) α hα G hG
  obtain ⟨e, he, hc⟩ := (h β hβ).2.2 _ hL
  exact I.step_of_test_sets hb hbf hA hβ hδ (h.ccc _) (h.ccc _) (h β hβ).1 hK hL rfl
    (fun _ ↦ hc.refl) (fun _ ↦ hc.le_zero I.zero) (fun _ hn _ hnm hpm hnp _ hex ↦
      Hechler.exists_test_sets hc (subset_genericExtension _ hL.one_mem I.W_mem) he hn hnm hpm hnp
        ZFSet.sep_subset hex) hs

end Frame

end TopologyByExample.Forcing
