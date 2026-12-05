import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 2.3.D.subbase: the family of all Cartesian-product cylinders
`∏_{s∈S} W_s` in `∏_{s∈S} X_s`, where each `W_s` is open in `X_s` and `W_s ≠ X_s` for at most
one index `s`. The book requires exactly one such index; the at-most-one reading is used here so
that the family is also correct when `S` is empty (the family is then `{univ}`). -/
def cylinderFamily {S : Type u} (X : S → Type u) [∀ s, TopologicalSpace (X s)] :
    Set (Set (∀ s, X s)) :=
  {V | ∃ W : ∀ s, Set (X s), (∀ s, IsOpen (W s)) ∧ {s | W s ≠ univ}.Subsingleton ∧
    V = Set.pi univ W}

/-- A cylinder set is open in the product: it is a preimage of an open set under one projection,
or the whole space. -/
private theorem isOpen_of_mem_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] {V : Set (∀ s, X s)} (hV : V ∈ cylinderFamily X) :
    IsOpen V := by
  obtain ⟨W, hW, hsub, rfl⟩ := hV
  by_cases h : ∃ s0, W s0 ≠ univ
  · obtain ⟨s0, h0⟩ := h
    have key : ∀ s, s ≠ s0 → W s = univ := fun s hs => by
      by_contra h'
      exact hs (hsub h' h0)
    have heq : Set.pi univ W = (fun x : ∀ s, X s => x s0) ⁻¹' W s0 := by
      ext x
      simp only [Set.mem_pi, Set.mem_univ, true_implies, Set.mem_preimage]
      constructor
      · intro hx
        exact hx s0
      · intro hx s
        by_cases hs : s = s0
        · subst hs
          exact hx
        · rw [key s hs]
          exact Set.mem_univ _
    rw [heq]
    exact (hW s0).preimage (continuous_apply s0)
  · have h' : ∀ s, W s = univ := fun s => Classical.byContradiction fun hne => h ⟨s, hne⟩
    have : Set.pi univ W = univ := by
      ext x
      simp [Set.mem_pi, h']
    rw [this]
    exact isOpen_univ

/-- For an open `V ⊆ X_s`, the projection preimage `{x | x_s ∈ V}` is a cylinder set. -/
private theorem preimage_eval_mem_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] (s : S) {V : Set (X s)} (hV : IsOpen V) :
    (fun x : ∀ t, X t => x s) ⁻¹' V ∈ cylinderFamily X := by
  classical
  refine ⟨Function.update (fun t => (univ : Set (X t))) s V, ?_, ?_, ?_⟩
  · intro t
    by_cases ht : t = s
    · subst ht
      simpa using hV
    · simp [Function.update_of_ne ht]
  · intro a ha b hb
    simp only [Set.mem_ofPred_eq] at ha hb
    have ha' : a = s := by
      by_contra h
      exact ha (by simp [Function.update_of_ne h])
    have hb' : b = s := by
      by_contra h
      exact hb (by simp [Function.update_of_ne h])
    rw [ha', hb']
  · ext x
    simp only [Set.mem_preimage, Set.mem_pi, Set.mem_univ, true_implies]
    constructor
    · intro hx t
      by_cases ht : t = s
      · subst ht
        simpa using hx
      · simp [Function.update_of_ne ht]
    · intro hx
      simpa using hx s

/-- Engelking 2.3.D.subbase: the cylinder sets `∏_{s∈S} W_s` (each `W_s` open, and `W_s` the whole
factor for all but at most one index) form a subbase for the Tychonoff topology on the Cartesian
product `∏_{s∈S} X_s`, in Engelking's sense of `IsSubbase`. -/
theorem isSubbase_cylinderFamily {S : Type u} (X : S → Type u)
    [∀ s, TopologicalSpace (X s)] :
    IsSubbase (cylinderFamily X) := by
  rw [isSubbase_iff]
  refine ⟨fun V hV => isOpen_of_mem_cylinderFamily X hV, ?_, ?_⟩
  · refine le_antisymm ?_ ?_
    · have hc : Continuous[inferInstance, TopologicalSpace.generateFrom (cylinderFamily X)]
          (id : (∀ s, X s) → (∀ s, X s)) :=
        continuous_generateFrom_iff.2 fun V hV => isOpen_of_mem_cylinderFamily X hV
      exact continuous_id_iff_le.1 hc
    · show TopologicalSpace.generateFrom (cylinderFamily X) ≤
        ⨅ s, TopologicalSpace.induced (fun x : ∀ t, X t => x s) inferInstance
      refine le_iInf fun s => continuous_iff_le_induced.1 ?_
      exact continuous_def.2 fun V hV =>
        TopologicalSpace.isOpen_generateFrom_of_mem (preimage_eval_mem_cylinderFamily X s hV)
  · refine Set.eq_univ_of_forall fun x => ?_
    refine ⟨Set.univ, ?_, Set.mem_univ x⟩
    refine ⟨fun _ => Set.univ, fun _ => isOpen_univ, ?_, ?_⟩
    · intro a ha
      simp at ha
    · simp

end Engelking
