-- Synthetic toy source for the textual Counterexamples check.
namespace Toy
instance : WobblySpace Triple := sorry
theorem Triple.wobbly : WobblySpace Triple := inferInstance
end Toy
