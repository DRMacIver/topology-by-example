import Engelking.Glossary.Ch3

/-!
# Engelking 3.6.D.remark-d

Statements for the remark after Exercise 3.6.D(d) (items/3.6.json). The book does not prove the exercise
here; it says that it follows from Problems 3.12.20(c) and 3.12.24(c), which come later in the book.
The exercise's claim is therefore stated as a `Cited` proposition, and no theorem is stated for the remark.
Proofs are left as `sorry` at this stage (there are none to prove).
-/

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.6.D.remark-d. The claim of Exercise 3.6.D(d), which the remark says follows from later
problems: every Tychonoff space `Y` is, up to homeomorphism, the remainder of the Čech–Stone compactification
of some Tychonoff space `Z`. The identification `βZ \ Z = Y` is read as a homeomorphism. -/
def Cited.exercise_3_6_D_d : Prop :=
  ∀ (Y : Type u) [TopologicalSpace Y], IsTychonoff Y →
    ∃ (Z : Type u) (_ : TopologicalSpace Z) (hZ : IsTychonoff Z),
      Nonempty (↥(betaCompactification Z hZ).remainder ≃ₜ Y)

end Engelking
