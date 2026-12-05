import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_D_T1_neighbourhoods
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.T1-first-countable-Gdelta. A space is `T₁` exactly when, for each point `x`,
the intersection of all neighbourhoods of `x` is the singleton `{x}`. -/
theorem t1Space_iff_sInter_nbhds_eq_singleton (X : Type u) [TopologicalSpace X] :
    T1Space X ↔ ∀ x : X, ⋂₀ {U : Set X | IsNbhd x U} = {x} :=
  -- The characterisation of `T₁` by neighbourhoods is the earlier item 1.5.D.T1-neighbourhoods.
  t1Space_iff_sInter_isNbhd_eq_singleton X

/-- Engelking 1.5.D.T1-first-countable-Gdelta. In a first-countable `T₁`-space every one-point
set is a `G_δ`-set. -/
theorem isGδ_singleton_of_firstCountable_of_t1 (X : Type u) [TopologicalSpace X]
    (hfc : FirstCountable X) (ht1 : T1Space X) (x : X) :
    IsGδ ({x} : Set X) :=
  -- In a first-countable `T₁`-space the point is the intersection of a countable neighbourhood
  -- base, so it is a `G_δ`; this is the earlier item 1.5.D.T1-neighbourhoods.
  isGδ_singleton_of_firstCountable_t1 X hfc ht1 x

end Engelking
