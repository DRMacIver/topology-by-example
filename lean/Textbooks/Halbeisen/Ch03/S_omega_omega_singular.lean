/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch03

/-!
# Halbeisen 3.S.omega_omega_singular: ω is regular and ω_ω is singular

This example says that the cardinal ω is regular, while ω_ω is singular because the cardinals ω_n, for n in ω,
form a family cofinal in ω_ω. The Lean statements use the glossary notions `IsRegularCardinal` and
`IsSingularCardinal`, which are phrased through the cofinality of the initial ordinal. The cardinal ω is
`Cardinal.aleph0`, and ω_ω is `Cardinal.aleph Ordinal.omega0`. The cofinal family is a set of ordinals (the
initial ordinals of the ω_n) and is checked against the glossary notion `IsCofinalIn` in the ordinal ω_ω. That
ordinal is a limit, so the cofinality notion needs no extra hypothesis here. The example is a plain cardinal
statement and is stated at universe 0, since all of its objects live on ω.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open scoped Cardinal

/-- Halbeisen 3.S.omega_omega_singular. The cardinal ω is regular. -/
theorem aleph0_isRegularCardinal : IsRegularCardinal Cardinal.aleph0.{0} :=
  (isRegularCardinal_iff _).2 Cardinal.isRegular_aleph0

/-- Halbeisen 3.S.omega_omega_singular. The cardinal ω_ω is singular. -/
theorem aleph_omega_isSingularCardinal :
    IsSingularCardinal (Cardinal.aleph Ordinal.omega0.{0}) :=
  ⟨Cardinal.aleph0_le_aleph _, fun h =>
    Cardinal.isSingular_aleph_omega0.not_isRegular ((isRegularCardinal_iff _).1 h)⟩

/-- Halbeisen 3.S.omega_omega_singular. The initial ordinals of the cardinals ω_n, for n in ω, form a set
cofinal in the initial ordinal of ω_ω. -/
theorem aleph_range_isCofinalIn_aleph_omega :
    IsCofinalIn (Set.range fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord)
      (Cardinal.aleph Ordinal.omega0.{0}).ord := by
  have hlim : Order.IsSuccLimit (Cardinal.aleph Ordinal.omega0.{0}).ord :=
    Cardinal.isSuccLimit_ord (Cardinal.aleph0_le_aleph _)
  have hsub : Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord) ⊆
      Set.Iio (Cardinal.aleph Ordinal.omega0.{0}).ord := by
    rintro _ ⟨n, rfl⟩
    rw [Set.mem_Iio, Cardinal.ord_lt_ord, Cardinal.aleph_lt_aleph]
    exact Ordinal.natCast_lt_omega0 n
  have hbdd : BddAbove (Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord)) :=
    ⟨_, fun x hx => (hsub hx).le⟩
  refine ⟨hsub, le_antisymm (csSup_le' fun x hx => (hsub hx).le) ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  have hsucc := hlim.succ_lt hlt
  have hcard := Cardinal.lt_ord.1 hsucc
  rw [Cardinal.aleph_limit Ordinal.isSuccLimit_omega0, lt_ciSup_iff' Cardinal.bddAbove_of_small] at hcard
  obtain ⟨⟨i, hi⟩, hi'⟩ := hcard
  obtain ⟨n, rfl⟩ := Ordinal.lt_omega0.1 hi
  have ha : Order.succ (sSup (Set.range (fun n : ℕ => (Cardinal.aleph (n : Ordinal.{0})).ord))) <
      (Cardinal.aleph (n : Ordinal.{0})).ord := Cardinal.lt_ord.2 hi'
  have hle := le_csSup hbdd ⟨n, rfl⟩
  exact absurd (ha.le.trans hle) (not_le.2 (Order.lt_succ _))

end Halbeisen
