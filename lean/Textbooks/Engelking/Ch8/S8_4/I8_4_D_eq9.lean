import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_4.I8_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.eq9. For a proximity `δ` on a set `X`, two subsets are close exactly when their closures
(for the closure operator (4), `proxClosure δ`) are close. -/
theorem IsProximity.proxClosure_close_iff {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    (A B : Set X) :
    δ A B ↔ δ (proxClosure δ A) (proxClosure δ B) := by
  constructor
  · -- If `A δ B`, enlarge to the closures using `A ⊆ Ā`, `B ⊆ B̄` and property (1).
    intro h
    exact hδ.mono_right (hδ.mono_left h (subset_proxClosure hδ A)) (subset_proxClosure hδ B)
  · -- If `A` and `B` are remote, then their closures are remote (Lemma 8.4.1 applied twice, with (P1)).
    intro h
    by_contra hAB
    have h1 : ¬ δ B (proxClosure δ A) :=
      remote_proxClosure_of_remote hδ A B (fun h' => hAB (hδ.symm _ _ h'))
    have h2 : ¬ δ (proxClosure δ A) B := fun h' => h1 (hδ.symm _ _ h')
    exact remote_proxClosure_of_remote hδ B (proxClosure δ A) h2 h

end Engelking
