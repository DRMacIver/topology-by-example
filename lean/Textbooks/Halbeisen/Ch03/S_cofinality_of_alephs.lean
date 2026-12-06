/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.cofinality_of_alephs: the cofinality of an aleph indexed by a limit ordinal

This item says that, for a non-zero limit ordinal `o`, the cofinality of the cardinal `ω_o` equals the cofinality
of `o`, and it gives three instances. The cardinal `ω_o` is `Cardinal.aleph o`, and its cofinality is that of its
underlying ordinal `(Cardinal.aleph o).ord`, following the convention of the glossary that cardinals are initial
ordinals. The book defines cofinality only for infinite limit ordinals, so the general statement carries the
hypothesis that `o` is a non-zero limit, Mathlib's `Order.IsSuccLimit`; this is the restoration recorded for the
cofinality notion. Each instance is stated about its named ordinal index (no existential is used), and the
ordinal `ω_{ω_{ω_ω}}` is written with the index `ω_{ω_ω}`. No claim of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

universe u

/-- Halbeisen 3.S.cofinality_of_alephs. For a non-zero limit ordinal `o`, the cofinality of the cardinal `ω_o`
equals the cofinality of `o`. -/
theorem cofinality_aleph_eq_cofinality_index {o : Ordinal.{u}} (ho : Order.IsSuccLimit o) :
    (Cardinal.aleph o).ord.cof = o.cof := by
  rw [Cardinal.ord_aleph]
  exact Ordinal.cof_omega ho

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_ω` is `ω`. -/
theorem cofinality_aleph_omega :
    (Cardinal.aleph (Ordinal.omega0 : Ordinal.{0})).ord.cof = Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_{ω+ω}` is `ω`. -/
theorem cofinality_aleph_omega_add_omega :
    (Cardinal.aleph ((Ordinal.omega0 : Ordinal.{0}) + Ordinal.omega0)).ord.cof = Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index
    (Ordinal.isSuccLimit_add _ Ordinal.isSuccLimit_omega0)).trans
    ((Ordinal.cof_add _ Ordinal.omega0_ne_zero).trans Ordinal.cof_omega0)

/-- Halbeisen 3.S.cofinality_of_alephs (example). The cofinality of `ω_{ω_{ω_ω}}` is `ω`. -/
theorem cofinality_aleph_omega_iterated :
    (Cardinal.aleph (Ordinal.omega (Ordinal.omega (Ordinal.omega0 : Ordinal.{0})))).ord.cof =
      Cardinal.aleph0 :=
  (cofinality_aleph_eq_cofinality_index (Cardinal.isSuccLimit_omega _)).trans
    ((Ordinal.cof_omega (Cardinal.isSuccLimit_omega _)).trans
      ((Ordinal.cof_omega Ordinal.isSuccLimit_omega0).trans Ordinal.cof_omega0))

end Halbeisen
