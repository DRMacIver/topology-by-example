/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PromiseSeparation.Fixed
public import TopologyByExample.Forcing.Unpredictable.Twin
import TopologyByExample.Forcing.Boolean.Minimality
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.ProperPreservation.Stages
import TopologyByExample.Forcing.Unpredictable.Relation

/-!
# The family of single-coordinate changes belongs to the extension

A changed filter is determined by its coordinate filters. Its description inside the extension
uses the ground family of all dense subsets of the iteration and the definability of evaluating
names. In particular this argument applies to each restriction, inside the corresponding
intermediate model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PromiseSeparation

open TransitiveModel PPointLimit Unpredictable

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {G H : Set ZFSet.{u}}
  {K : ZFSet.{u} → Set ZFSet.{u}} {X b d v W y κ : ZFSet.{u}}
  {S : CSIterSpec M κ} {hb : b ∈ insert κ κ} {R : ZFSet.{u} → ZFSet.{u} → Prop}

private theorem definable_generic (Q : ForcingPoset M.carrier) (hMV : M.carrier ⊆ V) :
    Definable1 V fun X ↦ IsGeneric Q {p | p ∈ X} := by
  have hP := hMV Q.P_mem
  have h1 := hMV Q.one_mem
  have hle := hMV Q.le_mem
  have hD := hMV (powersetIn_mem Q.P_mem)
  have hdef : Definable1 V fun X ↦ X ⊆ Q.P ∧ Q.one ∈ X ∧
      (∀ p ∈ X, ∀ q ∈ Q.P, Q.Le p q → q ∈ X) ∧
      (∀ p ∈ X, ∀ q ∈ X, ∃ r ∈ X, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ powersetIn M.carrier Q.P, Q.IsDense D → ∃ p ∈ X, p ∈ D := by
    unfold ForcingPoset.IsDense ForcingPoset.Le
    zfdef
  refine hdef.of_iff fun ρ _ ↦ ⟨?_, fun hg ↦ ⟨fun _ hp ↦ hg.subset hp, hg.one_mem,
    fun _ hp _ hq h ↦ hg.upward hp hq h, fun _ hp _ hq ↦ hg.directed hp hq,
    fun D hd hh ↦ hg.meets_dense D ((mem_powersetIn Q.P_mem).mp hd).1 hh⟩⟩
  rintro ⟨hs, ht, hu, hl, hm⟩
  refine ⟨⟨fun _ hp ↦ hs hp, ht, fun _ _ hp hq h ↦ hu _ hp _ hq h,
    fun _ _ hp hq ↦ hl _ hp _ hq⟩, fun D hd hh ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := hm (D ∩ Q.P) ((mem_powersetIn Q.P_mem).mpr
    ⟨inter_mem hd Q.P_mem, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩) fun q hq ↦ by
      obtain ⟨r, hr, hl⟩ := hh q hq
      exact ⟨r, ZFSet.mem_inter.mpr ⟨hr, hl.mem_left⟩, hl⟩
  exact ⟨p, hp, (ZFSet.mem_inter.mp h).1⟩

private theorem definable_coord : Definable3 V fun X d y ↦ y ∈ coord {p | p ∈ X} d := by
  have hdef : Definable3 V fun X d y ↦ ∃ r ∈ X, d ∈ dom r ∧ y = val {p | p ∈ X} (apply r d) :=
    by zfdef [definable_valSet (V := V)]
  exact hdef.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ eq_comm

private theorem coord_mem (hX : X ∈ V) (h : y ∈ coord {p | p ∈ X} d) : y ∈ V := by
  obtain ⟨r, hr, hd, rfl⟩ := h
  have hrV := trans hX hr
  exact val_mem_of_transitiveModel hX (fun _ ↦ Iff.rfl) (apply_mem hrV (trans (dom_mem hrV) hd))

/-- Agreement of all coordinate filters determines a generic filter. -/
theorem eq_of_coord (hG : IsGeneric (P S hb) G) (hH : IsGeneric (P S hb) H)
    (h : ∀ d ∈ b, coord G d = coord H d) : G = H := by
  refine generic_unique (zero_mem S) b hb (ZFSet.empty_subset _) _ _ hG hH ?_
    fun d hd _ ↦ h d hd
  rw [PartitionForcing.generic_stage_zero (upTo_generic _ (ZFSet.empty_subset _) hG),
    PartitionForcing.generic_stage_zero (upTo_generic _ (ZFSet.empty_subset _) hH)]

/-- The filter `H` is obtained by applying `R` to coordinate `d` and fixing all the others. -/
@[expose] def Changes (G H : Set ZFSet.{u}) (b d : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ c ∈ b, (c = d → ∀ y, y ∈ coord H c ↔ ∃ x ∈ coord G c, R x y) ∧
    (c ≠ d → coord H c = coord G c)

/-- An internal table of the family of filters obtained by single-coordinate changes. -/
theorem hasTable_of_changes (hG : IsGeneric (P S hb) G)
    (hMV : M.carrier ⊆ V) (hW : W ∈ V) (hv : v ∈ V) (hR : Definable2 V R)
    (hGV : genericSet (P S hb) G ∈ V)
    (hK : ∀ e ∈ W, IsGeneric (P S hb) (K e))
    (hKV : ∀ e ∈ W, genericSet (P S hb) (K e) ∈ V)
    (h : ∀ e ∈ W, Changes G (K e) b (apply v e) R) : HasTable V W K := by
  let Q := P S hb
  let A := genericSet Q G
  have hA : {p | p ∈ A} = G := Set.ext fun _ ↦ mem_genericSet hG.subset
  have hP := hMV Q.P_mem
  have hbV := hMV (csIter_mem_M S hb)
  let E (e X : ZFSet.{u}) := IsGeneric Q {p | p ∈ X} ∧
    ∀ d ∈ b, ∀ y ∈ V, y ∈ coord {p | p ∈ X} d ↔
      (d = apply v e ∧ ∃ x ∈ V, x ∈ coord {p | p ∈ A} d ∧ R x y) ∨
      (d ≠ apply v e ∧ y ∈ coord {p | p ∈ A} d)
  have he : Definable2 V E := by
    have haV : A ∈ V := hGV
    zfdef [definable_generic Q hMV, definable_coord (V := V), hR]
  have hex (e) (he : e ∈ W) : E e (genericSet Q (K e)) := by
    have hke := hK e he
    have hk : {p | p ∈ genericSet Q (K e)} = K e := Set.ext fun _ ↦ mem_genericSet hke.subset
    unfold E
    rw [hk, hA]
    refine ⟨hke, fun d hd y _ ↦ ?_⟩
    by_cases hdv : d = apply v e
    · rw [(h _ he d hd).1 hdv]
      refine ⟨fun ⟨x, hx, hxy⟩ ↦ .inl ⟨hdv, x, coord_mem hGV (hA ▸ hx), hx, hxy⟩, ?_⟩
      rintro (⟨-, x, -, hx, hxy⟩ | ⟨h', -⟩)
      exacts [⟨x, hx, hxy⟩, (h' hdv).elim]
    · rw [(h _ he d hd).2 hdv]
      simp only [hdv, false_and, false_or, and_iff_right (show d ≠ apply v e from hdv)]
  obtain ⟨Z, hZ, -, hz⟩ := exists_selector_of_definable hW (powersetIn_mem hP) he
    fun e he ↦ ⟨_, (mem_powersetIn hP).mpr ⟨hKV e he,
      fun _ hp ↦ (hK _ he).subset ((mem_genericSet (hK _ he).subset).mp hp)⟩, hex _ he⟩
  refine ⟨Z, hZ, fun e he p ↦ ?_⟩
  have hxV := apply_mem hZ (trans hW he)
  have hk : {p | p ∈ genericSet Q (K e)} = K e := Set.ext fun _ ↦ mem_genericSet (hK e he).subset
  obtain ⟨hx, ht⟩ := hz e he
  have heq : {p | p ∈ apply Z e} = K e := by
    refine eq_of_coord hx (hK _ he) fun d hd ↦ ?_
    ext y
    rw [← hk]
    by_cases hy : y ∈ V
    · exact (ht d hd y hy).trans ((hex _ he).2 d hd y hy).symm
    · exact iff_of_false (fun h ↦ hy (coord_mem hxV h)) (fun h ↦ hy (coord_mem (hKV _ he) h))
  exact Set.ext_iff.mp heq p

end TopologyByExample.Forcing.PromiseSeparation
