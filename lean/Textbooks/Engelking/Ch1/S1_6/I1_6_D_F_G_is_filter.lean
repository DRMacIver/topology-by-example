import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.D.F_G-is-filter. If `R` is closed under finite intersections and `G` is a
filter-base in `R`, then the family of members of `R` that contain some member of `G` is a
filter in `R`. -/
theorem isFilterIn_filterOfBase {X : Type u} (R G : Set (Set X)) (hR : IsInterClosed R)
    (hG : IsFilterBaseIn R G) : IsFilterIn R (filterOfBase R G) :=
  -- The book's argument, checked clause by clause in the glossary: members of `𝓕_𝓖` lie in `R`,
  -- `𝓕_𝓖` is non-empty and omits `∅` since `𝓖` does, intersections use `(FB)` together with the
  -- closure of `R` under `∩`, and supersets inside `R` stay in `𝓕_𝓖` by transitivity of `⊆`.
  IsFilterBaseIn.isFilterIn hR hG

end Engelking
