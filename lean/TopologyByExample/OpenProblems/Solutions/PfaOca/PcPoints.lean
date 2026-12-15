/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.PfaOca.AutConjugacy
public import TopologyByExample.Theorems.TowerUltrafilterPoints

/-!
# `P_𝔠`-points and `𝔠`-chain points of `ℕ*` that no autohomeomorphism relates

If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, there are two points of `ℕ*`, both
`P_𝔠`-points and both intersections of a strictly decreasing well-ordered chain of length `𝔠` of
open sets, that no autohomeomorphism of `ℕ*` maps to each other. They are the tower-generated
ultrafilters of `TowerUltrafilter.exists_pair_points`: the second is not the image of the first
under any map `ℕ → ℕ`, whereas a trivial autohomeomorphism acts on `ℕ*` by such a map.

Under `PFA` every autohomeomorphism of `ℕ*` is trivial (`PfaOca.AutConjugacy`), and the
conjunction `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` is consistent relative to a supercompact cardinal
(`Forcing.pfaTowerAleph2ConsistentRelativeToSupercompact`). This refutes the statements of
TBE-OP-2557 (transitivity of `Aut(ℕ*)` on `P_𝔠`-points) and TBE-OP-3424 (the same for `𝔠`-chain
points).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.PfaOca.PcPoints

open TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- No trivial autohomeomorphism of `ℕ*` maps `p` to the image of `p` under a map `ℕ → ℕ`
other than itself: a trivial map acts on `ultrafilters` by `extend e`. -/
theorem not_exists_homeo_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    {p q : BetaNatRemainder} (hpq : ∀ f : ℕ → ℕ, q.val ≠ p.val.map f) :
    ¬ ∃ h : BetaNatRemainder ≃ₜ BetaNatRemainder, h p = q := by
  rintro ⟨h, rfl⟩
  obtain ⟨A, B, e, hA, -, hge⟩ := hT h
  exact hpq _ (AutConjugacy.val_apply_eq_map e hA hge p)

/-- If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, then `Aut(ℕ*)` is not transitive
on the `P_𝔠`-points of `ℕ*`. -/
theorem not_op2557_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    (ht : towerNumber = Cardinal.continuum) :
    ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo := by
  intro H
  obtain ⟨p, q, hp, hq, -, -, hpq⟩ := TowerUltrafilter.exists_pair_points ht
  exact not_exists_homeo_of_trivial hT hpq (H p q hp hq)

/-- If every autohomeomorphism of `ℕ*` is trivial and `𝔱 = 𝔠`, then `Aut(ℕ*)` is not transitive
on the points of `ℕ*` that are intersections of strictly decreasing well-ordered chains of length
`𝔠` of open sets. -/
theorem not_op3424_of_trivial
    (hT : ∀ h : BetaNatRemainder ≃ₜ BetaNatRemainder, IsTrivialBetaNatAutohomeo h)
    (ht : towerNumber = Cardinal.continuum) :
    ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder := by
  intro H
  obtain ⟨p, q, -, -, hcp, hcq, hpq⟩ := TowerUltrafilter.exists_pair_points ht
  exact not_exists_homeo_of_trivial hT hpq (H p q hcp hcq)

/-- Under `PFA` and `𝔱 = 𝔠`, `Aut(ℕ*)` is not transitive on the `P_𝔠`-points of `ℕ*`. -/
theorem not_op2557_of_pfa (h : SetTheory.PFA) (ht : towerNumber = Cardinal.continuum) :
    ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo :=
  not_op2557_of_trivial (fun g =>
    OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g) ht

/-- Under `PFA` and `𝔱 = 𝔠`, `Aut(ℕ*)` is not transitive on the `𝔠`-chain points of `ℕ*`. -/
theorem not_op3424_of_pfa (h : SetTheory.PFA) (ht : towerNumber = Cardinal.continuum) :
    ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder :=
  not_op3424_of_trivial (fun g =>
    OcaTrivial.trivial_of_ocat (ocat_of_oca (oca_of_pfa h)) g) ht

/-- `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` refutes TBE-OP-2557. -/
theorem not_op2557 :
    (SetTheory.PFA ∧ towerNumber = Cardinal.continuum ∧ Cardinal.continuum = Cardinal.aleph 2) →
      ¬ Opit1SetTheoretic.HartVanMillMaNotChPcPointsAutohomeo :=
  fun h => not_op2557_of_pfa h.1 h.2.1

/-- `PFA ∧ 𝔱 = 𝔠 ∧ 𝔠 = ℵ₂` refutes TBE-OP-3424. -/
theorem not_op3424 :
    (SetTheory.PFA ∧ towerNumber = Cardinal.continuum ∧ Cardinal.continuum = Cardinal.aleph 2) →
      ¬ PearlTopologyProceedings2.RudinD10MaNotChChainPointsSameTypeInBetaNatRemainder :=
  fun h => not_op3424_of_pfa h.1 h.2.1

end TopologyByExample.OpenProblems.Solutions.PfaOca.PcPoints
