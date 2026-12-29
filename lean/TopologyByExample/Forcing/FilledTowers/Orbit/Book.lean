/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Test
import TopologyByExample.Forcing.FilledTowers.Schedule
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.MixedIteration.Order

/-!
# The iteration specified by a configuration

With the ground data as one parameter, there is a uniform formula for
the free orders. At coding stages uniqueness of the two tables ensures
that the formula uses the same order for all comparisons.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

section Tables

open TreePoset FSFrame CaptureFormula

private theorem term_zeroth : Term.{u} fun _ _ ρ ↦ zeroth (ρ 0) (ρ 1) (ρ 2) := by
  refine Term.of_mem (fun _ _ _ h ↦ zeroth_mem (h 0) (h 1) (h 2)) ?_
  simp only [zeroth, ZFSet.mem_sep]
  uform_auto [term_fst, term_snd]

namespace Config

variable {V : Set ZFSet.{u}} {c : Config.{u}} {O α G R X R' X' g i : ZFSet.{u}}

theorem Tables.unique (h : c.Tables V O α G R X) (h' : c.Tables V O α G R' X') :
    R = R' ∧ X = X' := by
  constructor
  · refine ZFSet.ext fun z ↦ ?_
    by_cases hmem : z ∈ ZFSet.prod c.C (ZFSet.prod O O)
    · obtain ⟨g, hg, i, hi, rfl⟩ := ZFSet.mem_prod.mp hmem
      exact (h.2.2.1 g hg i hi).trans (h'.2.2.1 g hg i hi).symm
    exact iff_of_false (fun hz ↦ hmem (h.1 hz)) (fun hz ↦ hmem (h'.1 hz))
  refine ZFSet.ext fun z ↦ ?_
  by_cases hmem : z ∈ ZFSet.prod (ZFSet.prod c.C O) ZFSet.omega
  · obtain ⟨p, hp, k, hk, rfl⟩ := ZFSet.mem_prod.mp hmem
    obtain ⟨g, hg, i, hi, rfl⟩ := ZFSet.mem_prod.mp hp
    exact (h.2.2.2 g hg i hi k hk).trans (h'.2.2.2 g hg i hi k hk).symm
  exact iff_of_false (fun hz ↦ hmem (h.2.1 hz)) (fun hz ↦ hmem (h'.2.1 hz))

end Config

private def Vote (V : Set ZFSet.{u}) (r O α G g i : ZFSet.{u}) :=
  (Config.unpack r).Voted V O α G g i

private theorem uniform_vote : Uniform.{u} fun V _ ρ ↦
    Vote V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  change Uniform.{u} fun V _ ρ ↦ ∃ H ∈ V, Recovers V (ρ 0) (ρ 1) (ρ 4) (ρ 2) (ρ 3) H ∧
    Value ((Config.unpack (ρ 0)).proposal (ρ 2)) H (ρ 5)
  simp only [Value, Config.proposal, Config.unpack]
  uform_auto [term_fst, term_snd, uniform_recovers]

/-- The two tables read using a single parameter. -/
def Tabulated (V : Set ZFSet.{u}) (r O α G R X : ZFSet.{u}) :=
  (Config.unpack r).Tables V O α G R X

theorem uniform_tabulated : Uniform.{u} fun V _ ρ ↦
    Tabulated V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  change Uniform.{u} fun V _ ρ ↦
    ρ 4 ⊆ ZFSet.prod (Config.unpack (ρ 0)).C (ZFSet.prod (ρ 1) (ρ 1)) ∧
    ρ 5 ⊆ ZFSet.prod (ZFSet.prod (Config.unpack (ρ 0)).C (ρ 1)) ZFSet.omega ∧
    (∀ g ∈ (Config.unpack (ρ 0)).C, ∀ i ∈ ZFSet.prod (ρ 1) (ρ 1),
      ZFSet.pair g i ∈ ρ 4 ↔ Vote V (ρ 0) (ρ 1) (ρ 2) (ρ 3) g i) ∧
    FitsTable (Config.unpack (ρ 0)).L.stage (Config.unpack (ρ 0)).L.tag
      (Config.unpack (ρ 0)).L.pack (Config.unpack (ρ 0)).L.place
      (Config.unpack (ρ 0)).L.number (ρ 1) (Config.unpack (ρ 0)).C (ρ 3) (ρ 5)
  simp only [Config.unpack]
  uform_auto [term_fst, term_snd, uniform_fitsTable, uniform_vote]

theorem Config.Valid.exists_tables {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
    {c : Config.{u}} {α G : ZFSet.{u}} (h : c.Valid M) (hm : M.carrier ⊆ V)
    (hα : α ∈ V) (hG : G ∈ V) :
    ∃ R ∈ V, ∃ X ∈ V, c.Tables V (aleph1In M.carrier) α G R X := by
  have ho := hm aleph1In_mem
  have hc := hm h.group
  have hr := hm h.pack_mem
  have hd : Definable2 V (Vote V c.pack (aleph1In M.carrier) α G) := by
    unfold Definable2
    zfparams [hr, ho, hα, hG] using [uniform_vote]
  change Definable2 V ((Config.unpack c.pack).Voted V (aleph1In M.carrier) α G) at hd
  rw [Config.unpack_pack] at hd
  obtain ⟨X, hx, hs, he⟩ := Layout.exists_rows (h.inside.up hm) hG ho hc
  refine ⟨_, pairSep_mem hd hc (prod_mem ho ho), X, hx, Filling.pairSep_subset, hs,
    fun g hg i hi ↦ ?_, he⟩
  simp only [pair_mem_pairSep, hg, hi, true_and]

end Tables

/-! ### The uniform order on the free stages -/

open Book Hechler FSFrame TreePoset

variable {M : CTM.{u}} {B : Book M} {c : Config.{u}} {β : ZFSet.{u}}

/-- The pointwise test for a comparison at a free stage. -/
def Free (V : Set ZFSet.{u}) (r β G O i j : ZFSet.{u}) :=
  let c := Config.unpack r
  (β ∈ O → Coin.Le i j) ∧
  (β ∉ O → ¬ c.Task β → OrderAt c.A β G i j) ∧
  (β ∉ O → c.Task β → ∃ R ∈ V, ∃ X ∈ V,
    Tabulated V r O β G R X ∧ c.Compare V O β R X i j)

theorem uniform_free : Uniform.{u} fun V _ ρ ↦
    Free V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  simp only [Free, Config.Compare, Config.Special, Config.Task, Coin.Le, pos, neg,
    Config.unpack]
  uform_auto [term_fst, term_snd, term_zeroth, uniform_orderAt, uniform_tabulated,
    uniform_le, Forest.uniform_step]

/-- The comparisons at the free stages suffice to identify the orbit rules. -/
theorem follows_of_orders (h : c.Valid M) (ht : IsTower c.D B)
    (hB : ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, β ∉ c.D.T →
      ∀ G, ∀ hg : IsGeneric (B.poset (B.index_lt hβ)) G, ∀ i ∈ aleph1In M.carrier,
        ∀ j ∈ aleph1In M.carrier, ZFSet.pair i j ∈ B.rel hβ G ↔
          Free (M.extend _ hg).carrier c.pack β (B.gset β G) (aleph1In M.carrier) i j) :
    Follows c B := by
  refine ⟨h, ht, fun β hβ hn ho G hg i hi j hj ↦ ?_,
    fun β hβ hn ho hq G hg i hi j hj ↦ ?_, fun β hβ hq G hg ↦ ?_⟩
  · have e := (hB β hβ hn) G hg i hi j hj
    simp only [Free, ho, true_implies, not_true_eq_false, false_implies, and_true] at e
    exact e
  · have e := (hB β hβ hn) G hg i hi j hj
    simp only [Free, Config.unpack_pack, ho, hq, not_false_eq_true, false_implies, true_implies,
      true_and, and_true] at e
    exact e
  have := ext_model (B.index_lt hβ) hg
  have hm := subset_ext (B.index_lt hβ) hg
  obtain ⟨R, hr, X, hx, ho⟩ := h.exists_tables hm (hm (trans aleph2In_mem hβ)) (gset_mem_ext _ hg)
  refine ⟨_, hr, _, hx, ho, fun i hi j hj ↦ ?_⟩
  have e := (hB β hβ hq.1) G hg i hi j hj
  simp only [Free, Tabulated, Config.unpack_pack, hq.2.1, hq.2.2, not_false_eq_true,
    not_true_eq_false, false_implies, true_implies, true_and] at e
  refine e.trans ⟨?_, fun hl ↦ ⟨_, hr, _, hx, ho, hl⟩⟩
  rintro ⟨S, -, Z, -, ht, hl⟩
  obtain ⟨rfl, rfl⟩ := ho.unique ht
  exact hl

theorem exists_book (h : c.Valid M) : ∃ B : Book M, Follows c B := by
  have hr := Book.followable_order h.pack_mem (fun V _ ↦ Free V) uniform_free
  obtain ⟨B, ht, hB⟩ := exists_default_book h.ok hr
  exact ⟨B, follows_of_orders h ht fun β hβ hn ↦ (hB β hβ hn).choose_spec.2⟩

end TopologyByExample.Forcing.MixedTower.Orbit
