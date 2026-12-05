import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.exponential-mapping. The exponential mapping `Λ` sends a map `f : Z × X → Y`
to the map `Λ(f) : Z → (X → Y)` given by currying: `Λ(f) z x = f (z, x)`. This is the
defining formula (13) of the item, for arbitrary (not necessarily continuous) maps. -/
theorem exponentialMapping_apply_apply {Z X Y : Type*} (f : Z × X → Y) (z : Z) (x : X) :
    Function.curry f z x = f (z, x) :=
  rfl

/-- Engelking 2.6.D.exponential-mapping. `Λ` is a one-to-one correspondence between the set of all
(not necessarily continuous) maps `Z × X → Y` and the set of all maps `Z → (X → Y)`. -/
theorem exponentialMapping_bijective {Z X Y : Type*} :
    Function.Bijective (Function.curry : (Z × X → Y) → (Z → X → Y)) :=
  -- The inverse is uncurrying: `Λ⁻¹(g) (z, x) = g z x`.
  ⟨fun f g h => by
      funext p
      obtain ⟨z, x⟩ := p
      have := congrFun (congrFun h z) x
      simpa [Function.curry] using this,
   fun g => ⟨Function.uncurry g, funext fun z => funext fun x => rfl⟩⟩

end Engelking
