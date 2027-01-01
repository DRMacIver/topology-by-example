/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Preservation.Closed
import TopologyByExample.Forcing.FreeBranches.Reflection
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Preservation of diamond by countably closed forcing

A subset of the first uncountable ordinal and a club witnessing that a diamond sequence
fails have old countable initial segments. Reflect pairs of these segments to the ground
model, requiring agreement below each point of the club. The union gives another club
and another counterexample in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.IsCountablyClosedIn

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} {A C Y : ZFSet.{u}}

private def Valid (R : ZFSet.{u} → ZFSet.{u} → Prop) (A C : ZFSet.{u}) : Prop :=
  ∀ γ ∈ C, R γ (A ∩ γ) ∧ ∀ δ ∈ γ, δ ≠ ∅ →
    (∀ β ∈ δ, ∃ ξ ∈ C, β ∈ ξ ∧ ξ ∈ δ) → δ ∈ C

private def Agree (U c : ZFSet.{u}) : Prop :=
  ∀ a ∈ U, ∀ b ∈ U, ZFSet.pair a b ∈ c → ∀ γ ∈ b,
    ∀ a' ∈ U, ∀ b' ∈ U, ZFSet.pair a' b' ∈ c → a' ∩ γ ⊆ a ∧ b' ∩ γ ⊆ b

private def Reaches (U α d : ZFSet.{u}) : Prop :=
  ∃ a ∈ U, ∃ b ∈ U, d = ZFSet.pair a b ∧ ∃ γ ∈ b, α ∈ γ

section Combine

local notation "W" => aleph1In V
local notation "U" => powersetIn V W

private theorem combine (hm : Y ∈ V) (hs : Y ⊆ ZFSet.pairSep (Valid R) U U)
    (hu : ∀ α ∈ W, ∃ d ∈ Y, Reaches U α d)
    (hc : ∀ c ∈ finSubsetsIn V Y, Agree U c) :
    ∃ A ∈ U, ∃ C ∈ V, IsClubIn V C ∧ ∀ γ ∈ C, R γ (A ∩ γ) := by
  have hw : W ∈ V := aleph1In_mem
  have hp := powersetIn_mem hw
  let A := ZFSet.sep (fun x ↦ ∃ a ∈ U, ∃ b ∈ U, ZFSet.pair a b ∈ Y ∧ x ∈ a) W
  let C := ZFSet.sep (fun x ↦ ∃ a ∈ U, ∃ b ∈ U, ZFSet.pair a b ∈ Y ∧ x ∈ b) W
  have ha : A ∈ V := sep_mem_of_definable (by zfdef) hw
  have hb : C ∈ V := sep_mem_of_definable (by zfdef) hw
  have hco (α) (hα : α ∈ W) : ∃ γ ∈ C, α ∈ γ := by
    obtain ⟨_, hy, a, ha, b, hb, rfl, γ, hγ, hαγ⟩ := hu α hα
    exact ⟨γ, ZFSet.mem_sep.mpr ⟨((mem_powersetIn hw).mp hb).2 hγ,
      a, ha, b, hb, hy, hγ⟩, hαγ⟩
  have parts {γ} (hγ : γ ∈ C) :
      R γ (A ∩ γ) ∧ ∀ δ ∈ γ, δ ≠ ∅ →
        (∀ β ∈ δ, ∃ ξ ∈ C, β ∈ ξ ∧ ξ ∈ δ) → δ ∈ C := by
    obtain ⟨hγw, a, ha, b, hb, hy, hγb⟩ := ZFSet.mem_sep.mp hγ
    obtain ⟨hr, hcl⟩ := (pair_mem_pairSep.mp (hs hy)).2.2 γ hγb
    have comp {a' b'} (ha' : a' ∈ U) (hb' : b' ∈ U) (hy' : ZFSet.pair a' b' ∈ Y) :=
      hc _ (insert_mem_finSubsetsIn hm hy (singleton_mem_finSubsetsIn hm hy'))
        a ha b hb (ZFSet.mem_insert _ _) γ hγb a' ha' b' hb'
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have he : A ∩ γ = a ∩ γ := by
      ext x
      rw [ZFSet.mem_inter, ZFSet.mem_inter]
      constructor
      · rintro ⟨hx, hxγ⟩
        obtain ⟨-, a', ha', b', hb', hy', hx'⟩ := ZFSet.mem_sep.mp hx
        exact ⟨(comp ha' hb' hy').1 (ZFSet.mem_inter.mpr ⟨hx', hxγ⟩), hxγ⟩
      rintro ⟨hx, hxγ⟩
      exact ⟨ZFSet.mem_sep.mpr ⟨mem_aleph1_trans hxγ hγw, a, ha, b, hb, hy, hx⟩, hxγ⟩
    refine ⟨he.symm ▸ hr, fun δ hδ hne hd ↦ ZFSet.mem_sep.mpr
      ⟨mem_aleph1_trans hδ hγw, a, ha, b, hb, hy, hcl δ hδ hne fun β hβ ↦ ?_⟩⟩
    obtain ⟨ξ, hξ, hβξ, hξδ⟩ := hd β hβ
    obtain ⟨-, a', ha', b', hb', hy', hξ'⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨ξ, (comp ha' hb' hy').2 (ZFSet.mem_inter.mpr
      ⟨hξ', (isOrdinal_aleph1In.mem hγw).isTransitive _ hδ hξδ⟩), hβξ, hξδ⟩
  refine ⟨_, (mem_powersetIn hw).mpr ⟨ha, ZFSet.sep_subset⟩, C, hb,
    ⟨ZFSet.sep_subset, hco, fun δ hδ ↦ ?_⟩, fun _ hγ ↦ (parts hγ).1⟩
  obtain ⟨γ, hγ, hδγ⟩ := hco δ hδ
  exact (parts hγ).2 δ hδγ

end Combine

local notation "W" => aleph1In M.carrier
local notation "U" => powersetIn M.carrier W

/-- If a ground predicate holds on initial segments of a set along a club in the
extension, then there is already such an example in the ground model. -/
theorem reflect_club (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (hr : Definable2 M.carrier R) (ha : A ∈ (M.extend P hg).carrier)
    (hm : C ∈ (M.extend P hg).carrier) (hC : IsClubInAt W C)
    (h : ∀ γ ∈ C, R γ (A ∩ γ)) :
    ∃ A ∈ U, ∃ C ∈ M.carrier, IsClubIn M.carrier C ∧ ∀ γ ∈ C, R γ (A ∩ γ) := by
  have hw : W ∈ M.carrier := aleph1In_mem
  have hp := powersetIn_mem hw
  let Z := ZFSet.pairSep (Valid R) U U
  have hz : Z ∈ M.carrier := pairSep_mem (by unfold Valid; zfdef [hr]) hp hp
  let T := ZFSet.pairSep (fun a b ↦ ∃ δ ∈ W, a = A ∩ δ ∧ b = C ∩ δ) U U
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have hw' := hsub hw
  have hp' := hsub hp
  have ht : T ∈ (M.extend P hg).carrier := pairSep_mem (by zfdef) hp' hp'
  have hu (α) (hα : α ∈ W) : ∃ d ∈ Z, Reaches U α d ∧ d ∈ T := by
    obtain ⟨γ, hγ, hαγ⟩ := hC.2.1 α hα
    let δ := insert γ γ
    have hδ : δ ∈ W := succ_mem_aleph1 (hC.1 hγ)
    have hγ' : γ ∈ C ∩ δ := ZFSet.mem_inter.mpr ⟨hγ, ZFSet.mem_insert _ _⟩
    have hd := trans hw hδ
    have cut {x} (hx : x ∈ (M.extend P hg).carrier) : x ∩ δ ∈ U :=
      (mem_powersetIn hw).mpr ⟨hc.mem_of_subset_countable hg hd
        (isCountableIn_of_mem_aleph1In hδ) (inter_mem hx (hsub hd))
        (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2),
        fun _ hz ↦ mem_aleph1_trans (ZFSet.mem_inter.mp hz).2 hδ⟩
    refine ⟨ZFSet.pair (A ∩ δ) (C ∩ δ), pair_mem_pairSep.mpr ⟨cut ha, cut hm, ?_⟩,
      ⟨_, cut ha, _, cut hm, rfl, _, hγ', hαγ⟩,
      pair_mem_pairSep.mpr ⟨cut ha, cut hm, δ, hδ, rfl, rfl⟩⟩
    intro ξ hξ
    obtain ⟨hξC, hξδ⟩ := ZFSet.mem_inter.mp hξ
    have he : A ∩ δ ∩ ξ = A ∩ ξ := by
      ext x
      simp only [ZFSet.mem_inter]
      exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1,
        (isOrdinal_aleph1In.mem hδ).isTransitive _ hξδ h.2⟩, h.2⟩⟩
    refine ⟨he.symm ▸ h ξ hξC, fun ε hε hne hb ↦ ZFSet.mem_inter.mpr
      ⟨hC.2.2 ε (mem_aleph1_trans hε (hC.1 hξC)) hne ?_,
        (isOrdinal_aleph1In.mem hδ).isTransitive _ hξδ hε⟩⟩
    exact fun β hβ ↦ let ⟨τ, hτ, he⟩ := hb β hβ; ⟨τ, (ZFSet.mem_inter.mp hτ).1, he⟩
  have test (c) (_ : c ∈ finSubsetsIn M.carrier Z)
      (hs : ∀ z ∈ c, ∃ d ∈ Z, d ∈ T ∧ d = z) : Agree U c := by
    have sub : c ⊆ T := fun z hz ↦ let ⟨_, _, hd, he⟩ := hs z hz; he ▸ hd
    intro a _ b _ hab γ hγ a' _ b' _ hab'
    obtain ⟨-, -, δ, hδ, rfl, rfl⟩ := pair_mem_pairSep.mp (sub hab)
    obtain ⟨-, -, ε, -, rfl, rfl⟩ := pair_mem_pairSep.mp (sub hab')
    have hl := (isOrdinal_aleph1In.mem hδ).isTransitive _ (ZFSet.mem_inter.mp hγ).2
    have sub' (x : ZFSet.{u}) : x ∩ ε ∩ γ ⊆ x ∩ δ := fun _ h ↦
      ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp h).1).1,
        hl (ZFSet.mem_inter.mp h).2⟩
    exact ⟨sub' A, sub' C⟩
  obtain ⟨Y, hy, hs, hu', ht'⟩ := FreeBranches.reflect_family hc hg hz hz
    (R := Reaches U) (T := Eq) (L := Agree U) (by unfold Reaches; zfdef) (by zfdef)
    (by unfold Agree; zfdef) ht hu test
  refine combine hy hs (fun α hα ↦ ?_) fun c hcy ↦ ?_
  · obtain ⟨d, hd, he, h⟩ := hu' α hα
    exact ⟨d, h _ hd rfl, he⟩
  have hys := subset_of_mem_finSubsetsIn hy hcy
  exact ht' _ (mem_finSubsetsIn_of_finite hz (finite_of_mem_finSubsetsIn hy hcy)
    (hys.trans hs)) hys

/-- Countably closed forcing preserves Jensen's diamond on the first uncountable ordinal. -/
theorem preserves_diamond (hc : IsCountablyClosedIn M.carrier P) (hg : IsGeneric P G)
    (h : DiamondIn M.carrier) : DiamondIn (M.extend P hg).carrier := by
  obtain ⟨D, hd, hf, hs, hguess⟩ := h
  have hw : W ∈ M.carrier := aleph1In_mem
  have he := countablyClosed_aleph1In_eq M P hc hg
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  refine ⟨D, hsub hd, ?_, fun α hα ↦ hs α (he ▸ hα), fun X hx ↦
    ⟨ZFSet.sep_subset, fun C hm hC ↦ ?_⟩⟩
  · rw [he]
    exact isFunc_mono hf fun _ hx ↦
      let ⟨ha, h'⟩ := (mem_powersetIn hw).mp hx
      (mem_powersetIn (hsub hw)).mpr ⟨hsub ha, h'⟩
  obtain ⟨hmx, -⟩ := (mem_powersetIn aleph1In_mem).mp hx
  rw [he] at hC ⊢
  by_contra hn
  obtain ⟨A, ha, B, hb, hB, hbad⟩ := hc.reflect_club hg
    (R := fun γ a ↦ apply D γ ≠ a) (by zfdef) hmx hm hC fun γ hγ he ↦
      hn ⟨γ, ZFSet.mem_sep.mpr ⟨hC.1 hγ, he⟩, hγ⟩
  obtain ⟨γ, hγ, hγ'⟩ := (hguess A ha).2 B hb hB
  exact hbad γ hγ' (ZFSet.mem_sep.mp hγ).2

end TopologyByExample.Forcing.IsCountablyClosedIn
