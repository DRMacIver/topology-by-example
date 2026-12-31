/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBook.BitRows
public import TopologyByExample.Forcing.SplittingCompacta.Internal
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Splitting levels of first differences

Names for three relations give a name for the levels of first differences. Agreement on
the three names fixes that set, so the row argument gives the two desired cofinal colours.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBook

open TransitiveModel Book ForcingPoset TreePoset
open TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {B : Book M} {A f i j γ δ : ZFSet.{u}} {S G : Set ZFSet.{u}}

local notation "κ" => aleph2In M.carrier
local notation "P" => B.poset B.index_top

/-- The matrix of stage bits laid out according to the fixed injection. -/
@[expose] noncomputable def rows (hg : IsGeneric P G) (f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun i n ↦ apply f (ZFSet.pair i n) ∈ B.bitName.eval hg) κ ZFSet.omega

theorem rows_mem (hg : IsGeneric P G) (hf : f ∈ M.carrier) :
    rows hg f ∈ (M.extend P hg).carrier := by
  have hsub := subset_genericExtension P hg.one_mem
  have hf' : f ∈ (M.extend P hg).carrier := hsub hf
  have hb : B.bitName.eval hg ∈ (M.extend P hg).carrier := B.bitName.eval_mem hg
  exact pairSep_mem (by zfdef) (hsub aleph2In_mem) omega_mem

private theorem uniform_diff : Uniform.{u} fun _ _ ρ ↦
    DiffAt (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0) := by
  unfold DiffAt
  uform_auto

/-- A row outside all the models splits the levels computed from three fixed names. -/
theorem Family.splits (hS : Family B A S) (h : B.HasPresentations A)
    (good : ∀ β ∈ κ, B.Good β) (hf : f ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod κ ZFSet.omega) κ f) (hiκ : i ∈ κ)
    (hk : ∀ K ∈ S, f ∈ K ∧ i ∉ K) (hg : IsGeneric P G) {X L Y : (P).Name}
    (hx : Fixed S X) (hl : Fixed S L) (hy : Fixed S Y)
    (hj : j ∈ M.carrier) (hγ : γ ∈ M.carrier) (hδ : δ ∈ M.carrier) :
    SplitsAt ZFSet.omega (rows hg f) i (X.eval hg) (L.eval hg) (Y.eval hg) j γ δ := by
  let τ := ((P).checkName omega_mem).separate
    (fun | 0 => X | 1 => L | 2 => Y | 3 => (P).checkName hj
         | 4 => (P).checkName hγ | _ + 5 => (P).checkName hδ) uniform_diff
  have eval {J} (ht : IsGeneric P J) : τ.eval ht =
      ZFSet.sep (DiffAt (X.eval ht) (L.eval ht) (Y.eval ht) j γ δ) ZFSet.omega := by
    unfold τ
    rw [Name.eval_separate, Name.eval_checkName]
    change ZFSet.sep (DiffAt (X.eval ht) (L.eval ht) (Y.eval ht)
      (((P).checkName hj).eval ht)
      (((P).checkName hγ).eval ht) (((P).checkName hδ).eval ht)) _ = _
    rw [Name.eval_checkName, Name.eval_checkName, Name.eval_checkName]
  have ht : Fixed S τ := by
    intro J K hJ hK he
    rw [eval hJ, eval hK, hx J K hJ hK he, hl J K hJ hK he, hy J K hJ hK he]
  intro hinf m hm
  have hmτ {n} : n ∈ τ.eval hg ↔ n ∈ ZFSet.omega ∧
      DiffAt (X.eval hg) (L.eval hg) (Y.eval hg) j γ δ n := by
    rw [eval hg, ZFSet.mem_sep]
  have hτ : IsInfiniteSubOmega (τ.eval hg) := by
    refine ⟨fun _ hn ↦ (hmτ.mp hn).1, fun k hk ↦ ?_⟩
    obtain ⟨n, hn, hkn, hdiff⟩ := hinf _ hk
    exact ⟨n, hmτ.mpr ⟨hn, hdiff⟩, hkn⟩
  have colours {b} (hb : b ∈ ZFSet.omega) := hS.colours h good hf hi hiκ hk hg τ ht hτ hm hb
  constructor
  · obtain ⟨n, hn, hmn, he⟩ := colours ZFSet.omega_zero
    obtain ⟨hn', hd⟩ := hmτ.mp hn
    exact ⟨n, hn', hmn, hd, pair_mem_pairSep.mpr ⟨hiκ, hn', he.mpr rfl⟩⟩
  obtain ⟨n, hn, hmn, he⟩ := colours (zfNat_mem_omega 1)
  obtain ⟨hn', hd⟩ := hmτ.mp hn
  refine ⟨n, hn', hmn, hd, fun hv ↦ ?_⟩
  exact one_ne_zero (zfNat_injective (show zfNat.{u} 1 = zfNat 0 from
    he.mp (pair_mem_pairSep.mp hv).2.2))

end TopologyByExample.Forcing.FreeBook
