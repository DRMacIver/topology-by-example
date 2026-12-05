import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Closure (4) does not make a set close to a point that was remote from it: if `A` is remote from `S`,
then `A` is remote from `S̅`. This is the content of formula (5) in the form we need. -/
private theorem not_proxClosure_of_not {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A S : Set X} (h : ¬ δ A S) : ¬ δ A (proxClosure δ S) := by
  obtain ⟨C, D, hAC, hSD, hCD⟩ := hδ.remote_split A S h
  intro hA
  apply hAC
  refine hδ.mono_right hA ?_
  intro y hy
  by_contra hyC
  have hyD : y ∈ D := by
    have hy' : y ∈ C ∪ D := by
      rw [hCD]
      exact mem_univ y
    rcases hy' with h1 | h2
    · exact absurd h1 hyC
    · exact h2
  apply hSD
  exact hδ.symm _ _ (hδ.mono_left hy (singleton_subset_iff.2 hyD))

/-- Engelking 8.4.D.SI5. For a proximity `δ` on `X`, if `A` is strongly contained in `B` (`A ≪ B`),
then there is an open set `C` (open in the topology induced by `δ`) with `A ≪ C`, `C ⊆ C̅` and `C̅ ≪ B`.
Here `C̅` is the closure operator (4) of the proximity. -/
theorem exists_isOpen_stronglyContained_closure_stronglyContained {X : Type u}
    {δ : Set X → Set X → Prop} (hδ : IsProximity δ) {A B : Set X}
    (h : StronglyContained δ A B) :
    ∃ C : Set X, @IsOpen X (proxTopology hδ) C ∧ StronglyContained δ A C ∧
      C ⊆ proxClosure δ C ∧ StronglyContained δ (proxClosure δ C) B := by
  -- (P5') applied to `A` and `Bᶜ`: `A ≪ P`, `Bᶜ ≪ Q`, `P ∩ Q = ∅`.
  obtain ⟨P, Q, hAP, hBQ, hPQ⟩ := (hδ.remote_split_iff_strong A Bᶜ).1 h
  have hAP' : ¬ δ A Pᶜ := hAP
  have hBQ' : ¬ δ Bᶜ Qᶜ := hBQ
  -- `C` is the interior of `P`, written as the complement of the closure of `Pᶜ`.
  have hPQsub : P ⊆ Qᶜ := fun y hy hyQ =>
    (Set.eq_empty_iff_forall_notMem.1 hPQ) y ⟨hy, hyQ⟩
  -- `P` is remote from `Bᶜ`, since `P ⊆ Qᶜ` and `Bᶜ ≪ Q`.
  have hPB : ¬ δ P Bᶜ := fun hPBc =>
    hBQ' (hδ.symm _ _ (hδ.mono_left hPBc hPQsub))
  have hCP : (proxClosure δ Pᶜ)ᶜ ⊆ P := by
    intro x hx
    by_contra hxP
    exact hx (subset_proxClosure hδ Pᶜ hxP)
  have hCB : ¬ δ (proxClosure δ Pᶜ)ᶜ Bᶜ := fun hC => hPB (hδ.mono_left hC hCP)
  refine ⟨(proxClosure δ Pᶜ)ᶜ, ?_, ?_, subset_proxClosure hδ _, ?_⟩
  · -- openness: the closure of `Pᶜ` is closed
    show proxClosure δ (proxClosure δ Pᶜ)ᶜᶜ = (proxClosure δ Pᶜ)ᶜᶜ
    rw [compl_compl]
    refine Set.Subset.antisymm ?_ (subset_proxClosure hδ _)
    intro x hx
    by_contra hxK
    exact not_proxClosure_of_not (A := {x}) (S := Pᶜ) hδ hxK hx
  · -- `A ≪ C`, i.e. `A` is remote from the closure of `Pᶜ`
    show ¬ δ A (proxClosure δ Pᶜ)ᶜᶜ
    rw [compl_compl]
    exact not_proxClosure_of_not hδ hAP'
  · -- `C̅ ≪ B`
    have hBC : ¬ δ Bᶜ (proxClosure δ Pᶜ)ᶜ := fun h' => hCB (hδ.symm _ _ h')
    have hBCl : ¬ δ Bᶜ (proxClosure δ (proxClosure δ Pᶜ)ᶜ) :=
      not_proxClosure_of_not hδ hBC
    exact fun h' => hBCl (hδ.symm _ _ h')

end Engelking
