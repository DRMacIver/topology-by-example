/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTCardinal
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.CTHyper
public import TopologyByExample.OpenProblems.Solutions.WijsmanBaire.Reduction

/-!
# The Cao–Tomita space and the negative answers to Cao's Questions 4.4 and 4.5

J. Cao and A. H. Tomita, *Baire spaces, Tychonoff powers and the Vietoris topology*,
Proc. Amer. Math. Soc. 135 (2007), Example 3.3 (read directly): there is a metric space `X`
all of whose finite powers are Baire while its Vietoris hyperspace of nonempty closed sets is not
Baire (`exists_caoTomita`). Here `X` is the space `ctSet A` of `CTDefs.lean` over the well-order
`CTK` of type `𝔠⁺` and the disjoint stationary sets of `CTCardinal.lean`, with the metric
`PiNat.metricSpace` of the ambient countable power of a discrete space (`ctMetric`).

Combined with the reduction of B. Beyer de Ryke, *On Baireness of the Wijsman topology*, preprint,
arXiv:2610.35921 (2026), Theorem 4.1 (see `Reduction.lean`), this refutes Cao's Questions 4.4
and 4.5 as formalized (`not_caoAllFinitePowersBaireWijsmanBaire`,
`not_caoZsilinszkyBaireMetricWijsmanBaire`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Order

namespace TopologyByExample.OpenProblems.Solutions.WijsmanBaire

open TopologyByExample.OpenProblems

/-- The metric on the Cao–Tomita space, restricted from the first-difference metric on the
ambient countable power of a discrete space. Its topology is the subspace topology. -/
@[instance_reducible]
noncomputable def ctMetric {K : Type*} [LinearOrder K] (A : (ℕ → ℕ) → Set K) :
    MetricSpace (ctSet A) :=
  @Subtype.metricSpace _ _ PiNat.metricSpace

/-- **Cao–Tomita, Example 3.3.** There is a metric space all of whose finite powers are Baire
and whose Vietoris hyperspace is not Baire. -/
theorem exists_caoTomita : ∃ (X : Type) (_ : MetricSpace X),
    (∀ n : ℕ, BaireSpace (Fin n → X)) ∧ ¬ BaireSpace (VietorisHyperspace X) := by
  obtain ⟨A, hdisj, hstat, hstar⟩ := exists_disjoint_stationary
  refine ⟨ctSet A, ctMetric A, fun n => ?_, ?_⟩
  · exact baireSpace_pow_ctSet aleph0_lt_cof_CTK mk_Iic_lt_cof
      (by rw [lift_id, cof_CTK]; exact lt_succ _) hstat hstar n
  · exact not_baireSpace_vietoris_ctSet hdisj (fun z => (hstat z).isCofinal) hstar

/-- Cao's Question 4.4 has a negative answer: there is a metric space with all finite powers
Baire whose Wijsman hyperspace is not Baire. -/
theorem not_caoAllFinitePowersBaireWijsmanBaire :
    ¬ QagtPartQ2.CaoAllFinitePowersBaireWijsmanBaire := by
  obtain ⟨X, _, h1, h2⟩ := exists_caoTomita
  exact not_caoAllFinitePowers_of X h1 h2

/-- Zsilinszky's question (Cao's Question 4.5) has a negative answer: there is a Baire metric
space whose Wijsman hyperspace is not Baire. -/
theorem not_caoZsilinszkyBaireMetricWijsmanBaire :
    ¬ QagtPartQ2.CaoZsilinszkyBaireMetricWijsmanBaire := by
  obtain ⟨X, _, h1, h2⟩ := exists_caoTomita
  exact not_caoZsilinszky_of X h1 h2

end TopologyByExample.OpenProblems.Solutions.WijsmanBaire
