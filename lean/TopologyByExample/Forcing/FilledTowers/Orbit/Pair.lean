/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Stages
public import TopologyByExample.Forcing.HechlerSplitting.Matched

/-!
# Matching generic filters and the raw test

The raw test at a coordinate needs only the restrictions of the filters
to earlier conditions. This holds even for arbitrary candidate images,
so at most one such image passes all the tests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

open Book

variable {M : CTM.{u}} {B : Book M} {V : Set ZFSet.{u}} {c : Config.{u}}
  {α β g i j Y Z : ZFSet.{u}} {G H : Set ZFSet.{u}}

/-- The internal and external readings of a coordinate agree. -/
theorem seen_iff (hi : B.Index α) (hg : IsGeneric (B.poset hi) G) (hv : i ∈ aleph1In M.carrier) :
    Seen (B.gset α G) β i ↔ i ∈ B.coord G β := by
  simp only [Seen, mem_coord, hv, true_and, mem_gset hi hg]

namespace Config

open Classical in
/-- The correspondence of codes for a prescribed change. -/
def Pair (c : Config.{u}) (B : Book M) (g : ZFSet.{u}) : CoordinateMatch.{u} :=
  fun β G H ↦ if c.Coding (aleph1In M.carrier) β then Match (aleph1In M.carrier) c.C c.E g
    else WithHechler.Pair c.D B c.A (changes (aleph1In M.carrier) c.L.stage g) β G H

/-- The two filters agree on paired codes. -/
abbrev Paired (c : Config.{u}) (B : Book M) (g : ZFSet.{u}) := B.Matched (c.Pair B g)

/-- The pairing transports the orders at the earlier stages. -/
abbrev Carries (c : Config.{u}) (B : Book M) (g : ZFSet.{u}) := B.Transports (c.Pair B g)

variable (h : c.Valid M)
include h

theorem Valid.swap (hg : g ∈ c.C) (he : c.Pair B g β G H i j) : c.Pair B g β H G j i := by
  unfold Pair at *
  split_ifs at *
  · exact he.symm h.table hg
  exact he.symm

theorem Valid.test_iff (hβ : β ∈ aleph2In M.carrier)
    (hm : M.carrier ⊆ V) (hi : i ∈ aleph1In M.carrier) (hj : j ∈ aleph1In M.carrier)
    (hy : ∀ p ∈ fsDomain M.carrier β, p ∈ Y ↔ p ∈ G)
    (hz : ∀ p ∈ fsDomain M.carrier β, p ∈ Z ↔ p ∈ H) :
    c.Test V (aleph1In M.carrier) g β Y Z i j ↔ c.Pair B g β (B.res G β) (B.res H β) i j := by
  by_cases hq : c.Coding (aleph1In M.carrier) β
  · simp only [Test, Pair, hq, true_implies, not_true_eq_false, false_implies, and_true,
      ↓reduceIte]
  simp only [Test, Pair, hq, false_implies, true_and, not_false_eq_true, true_implies, ↓reduceIte]
  exact WithHechler.test_iff h.ok h.list hβ hm hi hj hy hz

theorem Valid.image_iff (hi : B.Index α) (hg : IsGeneric (B.poset hi) G)
    (hβ : β ∈ α) (hj : j ∈ aleph1In M.carrier)
    (hz : ∀ p ∈ fsDomain M.carrier β, p ∈ Z ↔ p ∈ H) :
    c.Image (B.ext α G) (aleph1In M.carrier) g β (B.gset α G) Z j ↔
      ∃ i ∈ aleph1In M.carrier, i ∈ B.coord G β ∧ c.Pair B g β (B.res G β) (B.res H β) i j := by
  refine exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr (seen_iff hi hg hv) ?_
  exact h.test_iff (B.index_subset hi hβ) (subset_ext hi hg) hv hj (fun _ _ ↦ mem_gset hi hg) hz

theorem Valid.unique (hi : B.Index α) (hm : M.carrier ⊆ V) {W : ZFSet.{u}}
    (hy : c.Read V (aleph1In M.carrier) g α W Y)
    (hz : c.Read V (aleph1In M.carrier) g α W Z) : Y = Z := by
  have eq (δ) (hi' : B.Index δ) (hs : δ ⊆ α) :
      ∀ p ∈ fsDomain M.carrier δ, p ∈ Y ↔ p ∈ Z := by
    induction δ using ZFSet.inductionOn with
    | _ δ ih =>
    intro p hp
    have hp' := ((h.domain_iff hi').mp hp).1
    rw [hy.2.1 p hp', hz.2.1 p hp']
    refine and_congr_right fun _ ↦ forall_congr' fun β ↦ forall_congr' fun j ↦
      imp_congr_right fun he ↦ ?_
    obtain ⟨hβ, hj, -⟩ := pair_mem_condition hi' hp he
    have hβ' := B.index_subset hi' hβ
    have hs' := B.subset_of_mem hi' hβ
    have hu := ih β hβ (B.index_lt hβ') (hs'.trans hs)
    refine exists_congr fun i ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦ ?_
    have hy' := h.test_iff (B := B) (g := g) (G := {p | p ∈ W}) (H := {p | p ∈ Z})
      (Y := W) (Z := Y) hβ' hm hv hj (fun _ _ ↦ Iff.rfl) hu
    exact hy'.trans (h.test_iff hβ' hm hv hj (fun _ _ ↦ Iff.rfl) (fun _ _ ↦ Iff.rfl)).symm
  refine ZFSet.ext fun p ↦ ?_
  by_cases hp : p ∈ fsDomain M.carrier α
  · exact eq _ hi (fun _ h ↦ h) p hp
  have no {S} (hS : c.Read V (aleph1In M.carrier) g α W S) : p ∉ S := fun e ↦ hp
    ((h.domain_iff hi).mpr ⟨hS.1 e, ((hS.2.1 p (hS.1 e)).mp e).1⟩)
  exact iff_of_false (no hy) (no hz)

end Config

end TopologyByExample.Forcing.MixedTower.Orbit
