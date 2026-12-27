/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Axioms.Independence.DiamondStat
public import TopologyByExample.Forcing.Principles.Coding
public import TopologyByExample.OpenProblems.Resolved.TightModel.Bits
public import TopologyByExample.OpenProblems.Resolved.TightModel.DiamondSyntax

/-!
# Reading the higher diamond sentence in the universe

The domain of a countable approach sequence is the von Neumann ω.
Use the order isomorphism of each initial ordinal to transport both
these sequences and the rows of a diamond sequence.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.HighDiamond


open Set Cardinal TightReflection

/-- Elements below a cut have codes in the von Neumann ordinal of that cut. -/
def below (o : Ordinal.{0}) (a : o.ToType) :
    UniverseCode (Iio a) (toZFSetOrderIso o a) where
  enc b := (toZFSetOrderIso o b.val).val
  inj _ _ he := Subtype.ext (toZFSetOrderIso_injective he)
  mem_iff _ := mem_toZFSetOrderIso_iff.trans
    ⟨fun ⟨b, hb, he⟩ ↦ ⟨⟨b, hb⟩, he⟩, fun ⟨b, he⟩ ↦ ⟨b.val, b.property, he⟩⟩

/-- Approaching a cut by a sequence is the countable-limit condition. -/
theorem approach_iff {o : Ordinal.{0}} {a : o.ToType} :
    Approachable (Set.univ : Set ZFSet.{0}) ZFSet.omega (toZFSetOrderIso o a) ↔
      CountableLimit a := by
  let c := UniverseCode.nat
  let d := below o a
  constructor
  · rintro ⟨f, hf, hff, h⟩
    obtain ⟨u, rfl⟩ := ((c.maps d).mem_iff f).mp
      ((TransitiveModel.mem_funsIn (mem_univ _) (mem_univ _)).mpr ⟨hf, hff⟩)
    refine ⟨u, fun b hb ↦ ?_⟩
    obtain ⟨n, hn, y, -, he, hy⟩ := h _ (toZFSetOrderIso_mem_iff.mpr hb)
    obtain ⟨i, rfl⟩ := (c.mem_iff n).mp hn
    have heq := apply_eq_of_mem (isFunction_of_isFunc hff) he
    change apply (c.graph d u) (c.enc i) = y at heq
    rw [c.apply_graph] at heq
    subst y
    exact ⟨i, toZFSetOrderIso_mem_iff.mp hy⟩
  rintro ⟨u, h⟩
  have hf := c.isFunc_graph d u
  refine ⟨_, mem_univ _, hf, fun x hx ↦ ?_⟩
  obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.mp hx
  obtain ⟨i, hi⟩ := h b hb
  refine ⟨_, c.mem i, _, d.mem (u i), ?_, toZFSetOrderIso_mem_iff.mpr hi⟩
  rw [← c.apply_graph d u i]
  exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ c.mem i)

variable {κ : Cardinal.{0}}
local notation "I" => κ.ord.ToType
local notation "e" => toZFSetOrderIso κ.ord
local notation "s" => setEquivSubset κ.ord

/-- The internal relation guessing subsets is equivalent to bit diamond. -/
theorem guesses_iff (hk : ℵ₀ < κ) {S : Set I} :
    Guesses (Set.univ : Set ZFSet.{0}) κ.ord.toZFSet (s S) ↔ BitDiamond S := by
  constructor
  · rintro ⟨D, -, h⟩
    refine ⟨fun a ↦ {x | ZFSet.pair (e a) (e x) ∈ D}, fun A C hc ↦ ?_⟩
    obtain ⟨a, ha, haC, hg⟩ := h _ (mem_univ _) (s A).property _ (mem_univ _)
      ((isClubInAt_univ_iff hk).mpr hc)
    obtain ⟨b, hb, rfl⟩ := mem_setEquivSubset.mp ha
    exact ⟨b, ⟨hb, fun x hx ↦ (hg _ (toZFSetOrderIso_mem_iff.mpr hx)).trans
      toZFSetOrderIso_mem_setEquivSubset_iff⟩, toZFSetOrderIso_mem_setEquivSubset_iff.mp haC⟩
  rintro ⟨d, hd⟩
  let D := ZFSet.range fun t : {p : I × I // p.2 ∈ d p.1} ↦
    ZFSet.pair (e t.val.1) (e t.val.2)
  have he (a x : I) : ZFSet.pair (e a) (e x) ∈ D ↔ x ∈ d a := by
    unfold D
    rw [ZFSet.mem_range]
    refine ⟨?_, fun h ↦ ⟨⟨(a,x), h⟩, rfl⟩⟩
    rintro ⟨⟨⟨b,y⟩, hy⟩, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
    obtain rfl : b = a := toZFSetOrderIso_injective h1
    obtain rfl : y = x := toZFSetOrderIso_injective h2
    exact hy
  refine ⟨D, mem_univ _, fun A _ ha C _ hc ↦ ?_⟩
  have hC : IsClub ((s).symm ⟨C,hc.1⟩) := by
    apply (isClubInAt_univ_iff hk).mp
    rwa [coe_setEquivSubset_symm]
  obtain ⟨a, ⟨haS, hg⟩, haC⟩ := hd ((s).symm ⟨A,ha⟩) hC
  refine ⟨_, toZFSetOrderIso_mem_setEquivSubset_iff.mpr haS,
    mem_setEquivSubset_symm.mp haC, fun x hx ↦ ?_⟩
  obtain ⟨b, hb, rfl⟩ := mem_toZFSetOrderIso_iff.mp hx
  exact (he a b).trans ((hg b hb).trans mem_setEquivSubset_symm)

end TopologyByExample.Forcing.HighDiamond
