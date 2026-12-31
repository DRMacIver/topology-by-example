/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Coding
public import TopologyByExample.Forcing.FilledTowers.Follow
public import TopologyByExample.Forcing.HechlerSplitting.Combine
import TopologyByExample.Forcing.TowerAutomorphisms.Names

/-!
# Translating promises between two generic filters

Two codes at a tower stage agree if their stems are equal and their promises give the same
finite set of pairs of a level and a real. The names themselves need not agree. Each code has
a translation whenever the two filters generate the same extensions at earlier tower stages
and at the current stage.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower

open TransitiveModel Tower

variable {M : CTM.{u}} {D : Code.{u}} {B : Book M} {G H : Set ZFSet.{u}}
  {β ζ ν L R a b : ZFSet.{u}}

/-- Each promise in the first list has an equivalent promise at the same level in the other. -/
def Covered (G H : Set ZFSet.{u}) (L R : ZFSet.{u}) : Prop :=
  ∀ ζ ν, ZFSet.pair ζ ν ∈ L → ∃ μ, ZFSet.pair ζ μ ∈ R ∧ ev G ν = ev H μ

/-- Agreement of codes in two extensions. -/
structure Match (D : Code.{u}) (β : ZFSet.{u}) (G H : Set ZFSet.{u}) (a b : ZFSet.{u}) : Prop where
  stem : D.st β a = D.st β b
  forth : Covered G H (D.pr β a) (D.pr β b)
  back : Covered H G (D.pr β b) (D.pr β a)

theorem Match.symm (h : Match D β G H a b) : Match D β H G b a :=
  ⟨h.stem.symm, h.back, h.forth⟩

/-- The data needed to transport codes to the other filter. -/
structure Related (D : Code.{u}) (B : Book M) (β : ZFSet.{u}) (G H : Set ZFSet.{u}) : Prop where
  ext : ∀ γ ∈ D.T, γ ⊆ β → B.ext γ (B.res G γ) = B.ext γ (B.res H γ)
  tower : ∀ ζ ∈ D.T, ζ ∈ β → tow D G ζ = tow D H ζ

theorem Related.symm (h : Related D B β G H) : Related D B β H G :=
  ⟨fun _ ht hs ↦ (h.ext _ ht hs).symm, fun _ ht hm ↦ (h.tower _ ht hm).symm⟩

variable (ok : D.Ok M.carrier) (full : D.Full M.carrier) (ht : β ∈ D.T)
  (hG : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) G)
  (hH : IsGeneric (B.poset (B.index_lt (ok.T_sub ht))) H)

include full hG hH

private theorem translate_name (h : Related D B β G H) (hL : L ∈ D.X)
    (hx : ZFSet.pair ζ ν ∈ L) (hζ : ζ ∈ β) :
    ∃ μ, {ZFSet.pair ζ μ} ∈ D.X ∧ ev G ν = ev H μ := by
  have hi := B.index_lt (ok.T_sub ht)
  obtain ⟨γ, hγ, hp, -, hs⟩ := D.exists_next (ok.level L hL ζ ν hx) ht (B.index_ordinal hi) hζ
  have hj := B.index_lt (ok.T_sub hγ)
  have hg := Book.res_generic hi hj hs hG
  have hh := Book.res_generic hi hj hs hH
  let _ := Book.ext_model hj hg
  have hgm := Book.gset_mem_ext hj hg
  have hν := Book.subset_ext hj hg (trans
    (sUnion_mem (sUnion_mem (trans ok.X_mem hL))) (snd_mem_sUnion_sUnion hx))
  let X := ZFSet.sep (fun i ↦ ∃ t ∈ B.gset γ (B.res G γ), ZFSet.pair i t ∈ ν) ZFSet.omega
  have hX : X ∈ B.ext γ (B.res G γ) := sep_mem_of_definable (by zfdef) omega_mem
  rw [h.ext γ hγ hs] at hX
  obtain ⟨μ, hμ, he⟩ := Tower.exists_name hj hh hX
  have hY := full γ hγ ζ hp μ hμ
  refine ⟨μ, hY, ?_⟩
  rw [← (agree_res hi ok hG hj hs (ok.closed γ hγ)).ev L hL ζ hp.2.1 ν hx,
    ← (agree_res hi ok hH hj hs (ok.closed γ hγ)).ev _ hY ζ hp.2.1 μ
      (ZFSet.mem_singleton.mpr rfl)]
  exact Set.ext fun i ↦ by
    rw [he]
    simp only [X, ZFSet.mem_sep, zfNat_mem_omega, true_and, Book.mem_gset hj hg]
    rfl

private theorem translate_list (h : Related D B β G H)
    (hL : L ∈ D.X) (hl : low L β = L) :
    ∃ R ∈ D.X, low R β = R ∧ Covered G H L R ∧ Covered H G R L := by
  suffices ∀ S : Set ZFSet.{u}, S.Finite → (∀ x ∈ S, x ∈ L) → ∃ R ∈ D.X, low R β = R ∧
      (∀ ζ ν, ZFSet.pair ζ ν ∈ S → ∃ μ, ZFSet.pair ζ μ ∈ R ∧ ev G ν = ev H μ) ∧
      Covered H G R L from this _ (ok.finite L hL) fun _ hx ↦ hx
  intro S hs
  induction S, hs using Set.Finite.induction_on with
  | empty =>
    exact fun _ ↦ ⟨∅, ok.empty, ZFSet.ext fun _ ↦ ⟨fun h ↦ low_subset h,
      fun h ↦ (ZFSet.notMem_empty _ h).elim⟩, fun _ _ h ↦ h.elim,
      fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  | @insert x S _ _ ih =>
    intro hS
    have hx := hS x (Set.mem_insert x S)
    obtain ⟨ζ, -, ν, rfl, -⟩ := ok.name L hL x hx
    have hζ := (pair_mem_low.mp (hl.symm ▸ hx)).2
    obtain ⟨μ, hμ, he⟩ := translate_name ok full ht hG hH h hL hx hζ
    obtain ⟨R, hr, hlr, hf, hb⟩ := ih fun _ hx ↦ hS _ (Set.mem_insert_of_mem _ hx)
    refine ⟨_, ok.union _ hμ R hr, ZFSet.ext fun y ↦ ⟨fun hy ↦ low_subset hy, fun hy ↦ ?_⟩,
      fun ξ τ hy ↦ ?_, fun ξ τ hy ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hy with h | h
      · obtain rfl := ZFSet.mem_singleton.mp h
        exact pair_mem_low.mpr ⟨hy, hζ⟩
      · exact low_mono (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) (hlr.symm ▸ h)
    · rcases Set.mem_insert_iff.mp hy with h | h
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
        exact ⟨μ, ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl)), he⟩
      obtain ⟨μ', hμ', he'⟩ := hf ξ τ h
      exact ⟨μ', ZFSet.mem_union.mpr (.inr hμ'), he'⟩
    · rcases ZFSet.mem_union.mp hy with h | h
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)
        exact ⟨ν, hx, he.symm⟩
      exact hb ξ τ h

/-- Every code admits a translation, including inactive codes. -/
theorem Related.translate (h : Related D B β G H) (ha : a ∈ aleph1In M.carrier) :
    ∃ b ∈ aleph1In M.carrier, Match D β G H a b := by
  obtain ⟨hL, hl⟩ := ok.prom β (ok.T_sub ht) a ha
  obtain ⟨R, hR, hr, hf, hb⟩ := translate_list ok full ht hG hH h hL hl
  obtain ⟨k, hk⟩ := ok.stem β (ok.T_sub ht) a ha
  obtain ⟨b, hbo, hs, he⟩ := ok.surj β (ok.T_sub ht) k _ hk R hR hr
  exact ⟨b, hbo, hs.symm, he.symm ▸ hf, he.symm ▸ hb⟩

end TopologyByExample.Forcing.MixedTower
