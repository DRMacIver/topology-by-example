/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemPressingDown
public import TopologyByExample.Spaces.LadderSystemCountable

/-!
# Initial disjointness without cofinality of each ladder

An initial segment of the tips may have disjoint tails even if
some ladders stop short of their own tips. Stationarity still
rules out disjoint tails for the whole system.

This is the setting of the principle ADS⁻ in Fuchino, Juhász,
Soukup, Szentmiklóssy and Usuba, *Fodor-type Reflection Principle
and reflection of metrizability and meta-Lindelöfness*, extended
version, Proposition 6.3.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Cardinal Order TopologicalSpace

variable {Γ T : Type} [LinearOrder Γ]

/-- The sequence and disjointness requirements in ADS⁻, with the stationarity
assumption kept separate. -/
structure InitialSystem (S : Set Γ) where
  /-- The enumerated nodes. -/
  s : S → ℕ → Γ
  /-- Each enumeration is strictly increasing. -/
  strict (i) : StrictMono (s i)
  /-- Each node projects strictly below its tip. -/
  below (i : S) (n) : s i n < i.val
  /-- Disjoint tails are available on each bounded initial part. -/
  cuts (b : Γ) : ∃ f : S → ℕ, ∀ i : S, i.val ≤ b → ∀ j : S, j.val ≤ b →
    ∀ n ≥ f i, ∀ m ≥ f j, s i n = s j m → i = j

namespace InitialSystem

variable {S : Set Γ} (A : InitialSystem S) (tag : ℕ → T)

/-- Add a label depending only on the rung number. -/
def system : Data S (Γ × T) where
  s i n := (A.s i n, tag n)
  inj i _ _ he := (A.strict i).injective (congrArg Prod.fst he)
  apart {i j} h := by
    obtain ⟨f, hf⟩ := A.cuts (max i.val j.val)
    have ht := ((finite_lt_nat (f j)).image (A.s j)).preimage (A.strict i).injective.injOn
    obtain ⟨k, hk⟩ := ht.bddAbove
    refine ⟨max (k + 1) (f i), ?_⟩
    rintro n hn ⟨m, he⟩
    have eq : A.s j m = A.s i n := congrArg Prod.fst he
    rcases lt_or_ge m (f j) with hm | hm
    · exact Nat.not_succ_le_self k (((le_max_left _ _).trans hn).trans
        (hk (show A.s i n ∈ A.s j '' {r | r < f j} from ⟨m, hm, eq⟩)))
    exact h (hf i (le_max_left _ _) j (le_max_right _ _) n
      ((le_max_right _ _).trans hn) m hm eq.symm)

theorem small {Y : Set (A.system tag).Space} (hy : #Y < Order.cof Γ) :
    MetrizableSpace Y := by
  have hb : #(Subtype.val '' Data.labels Y) < Order.cof Γ :=
    mk_image_le.trans_lt ((Data.mk_labels_le Y).trans_lt hy)
  obtain ⟨b, hb⟩ := bounded hb
  obtain ⟨f, hf⟩ := A.cuts b
  apply Data.Separated.metrizable
  refine ⟨f, fun i hi j hj n hn m hm he ↦ ?_⟩
  exact hf i (hb _ ⟨i, hi, rfl⟩).le j (hb _ ⟨j, hj, rfl⟩).le n hn m hm (congrArg Prod.fst he)

theorem reflection_failure [WellFoundedLT Γ] [IsRegularCardinalOrder Γ]
    (hc : ℵ₀ < Order.cof Γ) (hs : IsStationary S) :
    (∀ Y : Set (A.system tag).Space, #Y < Order.cof Γ → MetrizableSpace Y) ∧
    ¬ MetaLindelofSpace (A.system tag).Space := by
  refine ⟨fun _ hy ↦ A.small tag hy, fun h ↦ ?_⟩
  exact Ladders.regressive_not_separated tag (A.system tag) A.below (fun _ _ ↦ rfl) hc hs
    ((A.system tag).metrizable_iff.mp ((A.system tag).metaLindelof_iff.mp h))

end InitialSystem

end TopologyByExample.LadderSystems
