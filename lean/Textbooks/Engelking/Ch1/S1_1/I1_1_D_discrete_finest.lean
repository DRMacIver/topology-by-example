import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

variable {X : Type*}

/-- Engelking 1.1.D.discrete-finest. The discrete topology (every subset open) is finer than
any topology on the same set. -/
theorem discrete_finer_any (D O : TopologicalSpace X) (hD : ∀ U : Set X, IsOpen[D] U) :
    Finer D O :=
  -- Every set is D-open, so in particular every O-open set is D-open.
  fun U _ => hD U

/-- Engelking 1.1.D.discrete-finest. Any topology that is finer than every topology on the set
makes every subset open, so the finest topology is the discrete one (uniqueness in "the finest"). -/
theorem isOpen_of_finer_than_all (O : TopologicalSpace X)
    (hO : ∀ T : TopologicalSpace X, Finer O T) (U : Set X) : IsOpen[O] U :=
  -- Apply the hypothesis to the discrete topology `⊥`, in which every set is open.
  hO ⊥ U (Engelking.isOpen_bot U)

end Engelking
