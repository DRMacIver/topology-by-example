import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_9.I3_9_10
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark (cited). There is a perfect surjection from a
Čech-complete space onto a space that is not Tychonoff. The book takes this from Exercise 3.9.D(c). -/
def Cited.perfectImage_cechComplete_not_tychonoff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    IsCechComplete X ∧ ¬ IsTychonoff Y ∧ Function.Surjective f ∧ IsPerfectMapping f

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark (cited). There is an open perfect surjection
from a space that is not Tychonoff onto a Čech-complete space. The book takes this from Exercise 3.9.D(c). -/
def Cited.openPerfect_nonTychonoff_onto_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y) (f : X → Y),
    ¬ IsTychonoff X ∧ IsCechComplete Y ∧ Function.Surjective f ∧ IsPerfectMapping f ∧ IsOpenMapping f

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark. Assuming the cited perfect surjection onto a
non-Tychonoff space, the conclusion of the Čech-completeness transfer theorem for perfect maps fails when the
Tychonoff hypothesis on the codomain is dropped. -/
theorem not_forall_cechComplete_iff_of_perfect_codomain
    (h : Cited.perfectImage_cechComplete_not_tychonoff.{u}) :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsPerfectMapping f → Function.Surjective f → (IsCechComplete X ↔ IsCechComplete Y) := by
  intro hall
  obtain ⟨X, _, Y, _, f, hXc, hYn, hsurj, hperf⟩ := h
  have hiff := hall X Y f hperf hsurj
  exact hYn (hiff.mp hXc).isTychonoff

/-- Engelking 3.9.D.Tychonoff-hypothesis-essential-remark. Assuming the cited open perfect surjection from a
non-Tychonoff space onto a Čech-complete space, the conclusion of the Čech-completeness transfer theorem for
perfect maps fails when the Tychonoff hypothesis on the domain is dropped. -/
theorem not_forall_cechComplete_iff_of_perfect_domain
    (h : Cited.openPerfect_nonTychonoff_onto_cechComplete.{u}) :
    ¬ ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      IsPerfectMapping f → Function.Surjective f → (IsCechComplete X ↔ IsCechComplete Y) := by
  intro hall
  obtain ⟨X, _, Y, _, f, hXn, hYc, hsurj, hperf, _⟩ := h
  have hiff := hall X Y f hperf hsurj
  exact hXn (hiff.mpr hYc).isTychonoff

end Engelking
