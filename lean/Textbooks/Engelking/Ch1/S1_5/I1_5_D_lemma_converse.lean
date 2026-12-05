import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.lemma-converse. Converse of Lemma 1.5.15: in a normal `T₁`-space, for every
closed `F` and open `W ⊇ F` there is a sequence of open sets whose union contains `F` and whose
closures lie in `W`. -/
theorem exists_seq_open_closure_subset_of_isNormalSpace
    {X : Type u} [TopologicalSpace X] [T1Space X] (hX : IsNormalSpace X)
    (F W : Set X) (hF : IsClosed F) (hW : IsOpen W) (hFW : F ⊆ W) :
    ∃ W' : ℕ → Set X, (∀ n, IsOpen (W' n)) ∧ F ⊆ ⋃ n, W' n ∧ ∀ n, closure (W' n) ⊆ W := by
  -- Normality gives one open set between `F` and `W`; the constant sequence then works.
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨U, hU, hFU, hUW⟩ := normal_exists_closure_subset hF hW hFW
  exact ⟨fun _ => U, fun _ => hU, fun x hx => Set.mem_iUnion.2 ⟨0, hFU hx⟩, fun _ => hUW⟩

end Engelking
