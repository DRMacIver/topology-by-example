/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Colors
import all TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Block
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets
import TopologyByExample.Forcing.FormulaMeta.Combinators
import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Universe.QSet
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One finite list of colors and exceptions for all late translates

Only the exceptional points must be fixed. A common name for the colors is
needed only up to eventual agreement on the reals. In particular, the past
of a row need not be a complete suborder.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

open Filter TraceFamily Forcing.FormulaMeta
open Forcing.TreePoset (Uniform)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
  {x C a S F K : ZFSet.{u}} {A : Symmetries P}

/-- A name whose orbit eventually has constant value at this generic. -/
def Stays (A : Symmetries P) (G : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ ν : P.Name, val G ν.code = x ∧ ∀ᶠ n in atTop, A.orbit G ν.code n = x

theorem stays_ground (A : Symmetries P) (hG : IsGeneric P G) (hx : x ∈ M.carrier) :
    Stays A G x := by
  refine ⟨P.checkName hx, val_check hG.one_mem x, Eventually.of_forall fun n ↦ ?_⟩
  change val G ((A.move n).autName (check P.one x)) = x
  rw [(A.move n).autName_check, val_check hG.one_mem]

/-- A finite set of fixed points has a name which is eventually fixed in value. -/
theorem stays_finite (hG : IsGeneric P G) {X : Set ZFSet.{u}} (hX : X.Finite)
    (hx : ∀ x ∈ X, Stays A G x) :
    ∃ F, (∀ x, x ∈ F ↔ x ∈ X) ∧ Stays A G F := by
  let : Finite X := hX.to_subtype
  choose ν hv he using fun i : X ↦ hx i.val i.property
  let f (i : X) := ZFSet.pair (ν i).code P.one
  obtain ⟨τ, hτ, -, ht⟩ := exists_isFiniteIn_of_finite (M := M.carrier) (Set.finite_range f) (by
    rintro _ ⟨i, rfl⟩
    exact pair_mem (ν i).mem P.one_mem)
  have hn : IsName P.P τ := by
    refine isName_iff.mpr (fun z hz ↦ ?_)
    obtain ⟨i, rfl⟩ := (ht z).mp hz
    exact ⟨_, _, rfl, P.one_mem_P, (ν i).isName⟩
  have mem {H} (hh : IsGeneric P H) (z) : z ∈ val H τ ↔ ∃ i, z = val H (ν i).code := by
    constructor
    · intro hz
      obtain ⟨σ, p, hp, -, rfl⟩ := mem_val.mp hz
      obtain ⟨i, hi⟩ := (ht _).mp hp
      exact ⟨i, congrArg (val H) (ZFSet.pair_inj.mp hi).1.symm⟩
    · rintro ⟨i, rfl⟩
      exact mem_val.mpr ⟨_, _, (ht _).mpr ⟨i, rfl⟩, hh.one_mem, rfl⟩
  refine ⟨val G τ, fun z ↦ (mem hG z).trans ?_, ⟨τ, hτ, hn⟩, rfl, ?_⟩
  · constructor
    · rintro ⟨i, hi⟩
      exact (hi.trans (hv i)).symm ▸ i.property
    · exact fun hz ↦ ⟨⟨z, hz⟩, (hv ⟨z, hz⟩).symm⟩
  filter_upwards [eventually_all.mpr he] with n hn'
  rw [A.orbit_eq G hn]
  ext z
  rw [mem ((A.move n).toCompleteEmbedding.preimage_isGeneric hG), mem hG]
  refine exists_congr fun i ↦ ?_
  rw [← A.orbit_eq G (ν i).isName n, hn' i, hv i]

/-- The permitted colors and the finite exceptions for a compact set. -/
def Guard (V : Set ZFSet.{u}) [TransitiveModel V] (C a S F K : ZFSet.{u}) : Prop :=
  K ∈ powersetIn V (cantorRealsIn V) ∧ IsCountableIn V K ∧ Closed V K ∧
    ∀ x ∈ K, apply C x ∈ S ∧ (a ∈ apply C x ∨ x ∈ F)

theorem uniform_guard :
    Uniform.{u} fun V _ ρ ↦ Guard V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Guard
  uform_auto [Factor.term_reals, uniform_closed]

/-- Eventual agreement of a coloring on all Cantor reals. -/
def SameColor (A : Symmetries P) (hG : IsGeneric P G) (C : ZFSet.{u}) : Prop :=
  ∃ ν : P.Name, val G ν.code = C ∧
    ∀ᶠ n in atTop, ∀ x ∈ cantorRealsIn (M.extend P hG).carrier,
      apply (A.orbit G ν.code n) x = apply C x

theorem guard_orbit (hG : IsGeneric P G) (hC : SameColor A hG C) (ha : a ∈ M.carrier)
    (hS : Stays A G S) (hF : Stays A G F) (σ : P.Name)
    (h : Guard (M.extend P hG).carrier C a S F (val G σ.code)) :
    ∀ᶠ n in atTop, Guard (M.extend P hG).carrier C a S F (A.orbit G σ.code n) := by
  obtain ⟨ν, hv, hc⟩ := hC
  obtain ⟨s, hs, he⟩ := hS
  obtain ⟨f, hf, ht⟩ := hF
  let ρ : ℕ → P.Name
    | 0 => ν
    | 1 => P.checkName ha
    | 2 => s
    | 3 => f
    | _ => σ
  have h' : Guard (M.extend P hG).carrier (val G (ρ 0).code) (val G (ρ 1).code)
      (val G (ρ 2).code) (val G (ρ 3).code) (val G (ρ 4).code) := by
    change Guard _ (val G ν.code) (val G (check P.one a)) (val G s.code) (val G f.code) _
    rwa [hv, val_check hG.one_mem, hs, hf]
  filter_upwards [A.eventual_uniform uniform_guard hG ρ h', hc, he, ht] with n hn hcn hsn hfn
  change Guard _ (A.orbit G ν.code n) (val G ((A.move n).autName (check P.one a)))
    (A.orbit G s.code n) (A.orbit G f.code n) (A.orbit G σ.code n) at hn
  rw [(A.move n).autName_check, val_check hG.one_mem, hsn, hfn] at hn
  refine ⟨hn.1, hn.2.1, hn.2.2.1, fun x hx ↦ ?_⟩
  rw [← hcn _ (((mem_powersetIn cantorRealsIn_mem).mp hn.1).2 hx)]
  exact hn.2.2.2 x hx


/-- For the row's active labels, the finitely many exceptional points of
a compact set can be read from fixed conditions. No restriction on all the
other points of that compact set is needed. -/
theorem closed_tails (hG : IsGeneric P G) (hC : C ∈ (M.extend P hG).carrier)
    (hc : SameColor A hG C)
    (hground : ∀ x ∈ cantorRealsIn (M.extend P hG).carrier, apply C x ∈ M.carrier)
    (ha : a ∈ M.carrier)
    (hold : ∀ x ∈ cantorRealsIn (M.extend P hG).carrier, a ∉ apply C x → Stays A G x) :
    ClosedUnderTails A G (family (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier)
      (allowed (M.extend P hG).carrier (cantorRealsIn (M.extend P hG).carrier) C a)) := by
  let V := (M.extend P hG).carrier
  let E := cantorRealsIn V
  have hE : E ∈ V := cantorRealsIn_mem
  have haV := subset_genericExtension P hG.one_mem ha
  intro σ hm hn hv m
  obtain ⟨hK, hcnt, hcl, hcol, hexc⟩ := (family_iff hE hC haV).mp hv
  obtain ⟨S, hS, -, hs⟩ := exists_isFiniteIn_of_finite (M := M.carrier) hcol (by
    rintro _ ⟨x, hx, rfl⟩
    exact hground x hx.2)
  obtain ⟨F, hf, hF⟩ := stays_finite hG hexc (fun x hx ↦ hold _ hx.2.1 hx.2.2)
  have h : Guard V C a S F (val G σ) := by
    refine ⟨(mem_powersetIn hE).mpr hK, hcnt, hcl, fun x hx ↦ ?_⟩
    have he := hK.2 hx
    exact ⟨(hs _).mpr ⟨x, ⟨hx, he⟩, rfl⟩, or_iff_not_imp_left.mpr
      (fun hnot ↦ (hf x).mpr ⟨hx, he, hnot⟩)⟩
  have he := guard_orbit hG hc ha (stays_ground A hG hS) hF ⟨σ, hm, hn⟩ h
  obtain ⟨k, hk⟩ := eventually_atTop.mp (he.and (eventually_ge_atTop m))
  have ht (n : ℕ) (hn : n > k) : Guard V C a S F (A.orbit G σ n) := (hk n hn.le).1
  obtain ⟨U, hU, hu, hue⟩ := A.countable_union hG hm hn k hcnt fun n h ↦ (ht n h).2.1
  have hcu := closed_tail A hG hm hn k hue hcl fun n h ↦ (ht n h).2.2.1
  have hall (x) (hx : x ∈ U) : x ∈ E ∧ apply C x ∈ S ∧ (a ∈ apply C x ∨ x ∈ F) := by
    rcases (hue x).mp hx with hx' | ⟨n, hn, hx'⟩
    · exact ⟨hK.2 hx', h.2.2.2 _ hx'⟩
    · exact ⟨((mem_powersetIn hE).mp (ht n hn).1).2 hx', (ht n hn).2.2.2 _ hx'⟩
  refine ⟨k + 1, (hk k le_rfl).2.trans (Nat.le_succ _), U, (family_iff hE hC haV).mpr
    ⟨⟨hU, fun x hx ↦ (hall x hx).1⟩, hu, hcu, ?_, ?_⟩, hue⟩
  · refine hcol.subset ?_
    rintro _ ⟨x, hx, rfl⟩
    exact (hs _).mp (hall x hx.1).2.1
  · exact hexc.subset fun x hx ↦ (hf x).mp ((hall x hx.1).2.2.resolve_left hx.2.2)

assert_standard_axioms closed_tails

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
