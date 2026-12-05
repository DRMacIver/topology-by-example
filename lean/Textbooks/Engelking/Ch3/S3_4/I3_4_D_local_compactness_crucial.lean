import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- Engelking 3.4.D.local-compactness-crucial. The remark says that local compactness is essential
in the theory of function spaces. Its precise content is that, for a completely regular space `X`,
the existence of an acceptable topology on `ℝ^X = C(X, ℝ)` forces `X` to be locally compact. The
book proves this in Exercise 3.4.A, which comes later, so the claim is a `Cited` hypothesis.

Universe note: `IsAcceptableTopology` requires both factors in one universe, and `ℝ` lives in
`Type`, so the quantified spaces `X` are taken in `Type` (see D6). -/
def Cited.isLocallyCompactSpace_of_exists_acceptableTopology : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTychonoff X →
    (∃ O : TopologicalSpace C(X, ℝ), IsAcceptableTopology O) → IsLocallyCompactSpace X

end Engelking
