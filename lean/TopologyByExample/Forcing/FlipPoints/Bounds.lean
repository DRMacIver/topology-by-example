/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FlipPoints.Choice
public import TopologyByExample.Forcing.FlipPoints.Master

/-!
# Capturing the two outcomes below conditions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FlipPoints

open TransitiveModel PPointLimit NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
  {K θ p q r : ZFSet.{u}}

variable {E Q A δ : ZFSet.{u}} {G' H' : Set ZFSet.{u}}

/-- All three parameters of the prediction are names for the same forcing. -/
structure Names (P : ForcingPoset M.carrier) (E Q A : ZFSet.{u}) : Prop where
  em : E ∈ M.carrier
  en : IsName P.P E
  qm : Q ∈ M.carrier
  qn : IsName P.P Q
  am : A ∈ M.carrier
  an : IsName P.P A

/-- A larger model containing the height lets us settle all relevant
entries of the test relation in each filter. -/
theorem bounds (hp : HasMasters P) (hn : Names P E Q A) (hK : Model M.carrier θ K)
    (hG : IsGeneric P G) (hH : IsGeneric P H) (hd : δ ∈ aleph1In M.carrier)
    (hop : Opposite E Q A δ G H) :
    ∃ q ∈ P.P, ∃ r ∈ P.P, (∀ t ∈ K, t ∈ G → P.Le q t) ∧ (∀ t ∈ K, t ∈ H → P.Le r t) ∧
      ∀ G' H', IsGeneric P G' → IsGeneric P H' → q ∈ G' → r ∈ H' → Opposite E Q A δ G' H' := by
  have hm := trans aleph1In_mem hd
  obtain ⟨θ', N, hN, hl⟩ := TreePoset.exists_model_list (V := M.carrier)
    [P.P, P.le, P.one, powersetIn M.carrier P.P, K, E, Q, A, δ] (by
      simp [P.P_mem, P.le_mem, P.one_mem, powersetIn_mem P.P_mem, hK.elem.1,
        hn.em, hn.qm, hn.am, hm])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨h₁, h₂, h₃, h₄, hk, he, hq, ha, hdN⟩ := hl
  obtain ⟨q, hqG, hs, hq'⟩ := capture hp hG hN h₁ h₂ h₃ h₄
  obtain ⟨r, hrH, ht, hr'⟩ := capture hp hH hN h₁ h₂ h₃ h₄
  have hKN := hN.countable_subset hk hK.elem.2.1
  refine ⟨q, hG.subset hqG, r, hH.subset hrH, fun t h ↦ hs t (hKN h),
    fun t h ↦ ht t (hKN h), ?_⟩
  intro G' H' hg hh hqG' hrH'
  have hi := hq' G' hg hqG'
  have hj := hr' H' hh hrH'
  refine ⟨(hi E he hn.en δ hdN).mpr hop.left, (hj E he hn.en δ hdN).mpr hop.right,
    (hi A ha hn.an δ hdN).mpr hop.yes, mt (hj A ha hn.an δ hdN).mp hop.no, ?_⟩
  intro m hmo a had i hid
  have hd' := hN.countable_subset hdN (isCountableIn_of_mem_aleph1In hd)
  have hmn := hN.countable_subset (hN.omega_mem hdN) isCountableIn_omega hmo
  have hx := hN.pair (hN.pair hdN hmn) (hN.pair (hd' had) (hd' hid))
  exact (hi Q hq hn.qn _ hx).trans ((hop.tests m hmo a had i hid).trans (hj Q hq hn.qn _ hx).symm)

end TopologyByExample.Forcing.FlipPoints
