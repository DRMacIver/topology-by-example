/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InitialRowsBounds
public import TopologyByExample.Spaces.InitialRowsCellularity
public import TopologyByExample.Spaces.InitialRowsCharacter
public import TopologyByExample.Spaces.InitialRowsChoquet
public import TopologyByExample.Spaces.InitialRowsCoherent
public import TopologyByExample.Spaces.InitialRowsCompact
public import TopologyByExample.Spaces.InitialRowsConnected
public import TopologyByExample.Spaces.InitialRowsCountable
public import TopologyByExample.Spaces.InitialRowsFixed
public import TopologyByExample.Spaces.InitialRowsFull
public import TopologyByExample.Spaces.InitialRowsInjective
public import TopologyByExample.Spaces.InitialRowsLong
public import TopologyByExample.Spaces.InitialRowsPaths
public import TopologyByExample.Spaces.InitialRowsSeparation
public import TopologyByExample.Spaces.InitialRowsShift

/-!
# Cardinality and spread of partial-row spaces

Compare countably many rows with the full cube and with a small
dense family on a well-order of large cofinality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample.InitialRows

variable {L : Type} [LinearOrder L] {D : Set (L → Bool)}

/-- Fewer rows than the cofinality give as many prefixes as lengths. -/
theorem cardinality [Nonempty L] [NoMaxOrder L] (hd : Dense D) (hr : #D < Order.cof L) :
    #(Point D) = #L := by
  have hl := Order.cof_le_cardinalMk L
  exact le_antisymm (size_le.trans ((mul_le_mul' le_rfl (hr.le.trans hl)).trans_eq
    (mul_eq_self (Order.aleph0_le_cof.trans hl)))) (size_ge hd)

/-- Obstruction to countable dimension from the lengths alone. -/
theorem high_chain (hd : Dense D) (hl : ℵ₀ < Order.cof L) :
    ¬ CountableDimensionalSpace (Point D) := by
  have : Uncountable L := aleph0_lt_mk_iff.mp (hl.trans_le (Order.cof_le_cardinalMk L))
  exact not_countableDimensional hd.nonempty

/-- Full rows give uncountable spread as soon as the cofinality is uncountable. -/
theorem discrete_words [NoMaxOrder L] (h : D = Set.univ) (hl : ℵ₀ < Order.cof L) :
    ¬ CountableSpread (Point D) := by
  have : Uncountable L := aleph0_lt_mk_iff.mp (hl.trans_le (Order.cof_le_cardinalMk L))
  subst D
  exact full_not_spread

/-- The first uncountable ordinal gives exactly continuum many prefixes
when every row is allowed. -/
theorem size_full_rows (h : D = Set.univ) (hl : #L = ℵ₁) (hc : ∀ i : L, (Iio i).Countable)
    (hk : ℵ₀ < Order.cof L) : #(Point D) = 𝔠 := by
  subst D
  exact full_size (hl.le.trans aleph_one_le_continuum) hc hk

end TopologyByExample.InitialRows
