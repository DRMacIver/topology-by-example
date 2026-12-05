import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_14
import Engelking.Ch2.S2_3.I2_3_D_projections_open

open Set Topology

namespace Engelking

/-- Image of a Cartesian box under a product of mappings is the product of the factor images. -/
private theorem image_productMap_pi_aux {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (A : ∀ s, Set (X s)) :
    productMap f '' Set.pi univ A = Set.pi univ (fun s => f s '' A s) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩ s _
    exact ⟨x s, hx s (mem_univ s), rfl⟩
  · intro hy
    choose x hxA hxy using fun s => hy s (mem_univ s)
    exact ⟨x, fun s _ => hxA s, funext hxy⟩

/-- Engelking 2.3.29. For a family of continuous maps `f_s : X_s → Y_s` with every `X_s` nonempty,
the Cartesian product `∏ f_s` is an open mapping if and only if every `f_s` is an open mapping and
there is a finite set `S₀` of indices outside of which each `f_s` is surjective. -/
theorem isOpenMapping_productMap_iff {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (hX : ∀ s, Nonempty (X s)) {f : ∀ s, X s → Y s} (hf : ∀ s, Continuous (f s)) :
    IsOpenMapping (productMap f) ↔
      ((∀ s, IsOpenMapping (f s)) ∧
        ∃ S₀ : Set S, S₀.Finite ∧ ∀ s, s ∉ S₀ → f s '' univ = univ) := by
  classical
  constructor
  · intro h
    obtain ⟨_, hopen⟩ := h
    -- Each factor is open: slice an open set by a single coordinate.
    have hfac : ∀ s, IsOpenMapping (f s) := by
      intro s
      refine ⟨hf s, ?_⟩
      intro U hU
      have hV : IsOpen ((fun x : ∀ s, X s => x s) ⁻¹' U) := hU.preimage (continuous_apply s)
      have himg := hopen _ hV
      have heq : (fun y : ∀ s, Y s => y s) '' (productMap f '' ((fun x : ∀ s, X s => x s) ⁻¹' U))
          = f s '' U := by
        ext y
        constructor
        · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
          exact ⟨x s, hx, rfl⟩
        · rintro ⟨u, hu, rfl⟩
          refine ⟨productMap f (Function.update (fun t => (hX t).some) s u), ⟨_, ?_, rfl⟩, ?_⟩
          · simpa using hu
          · simp [productMap]
      rw [← heq]
      exact isOpenMap_eval s _ himg
    refine ⟨hfac, ?_⟩
    -- Use the open set of the image of the whole space and extract a finite set of indices.
    have hO : IsOpen (productMap f '' univ) := hopen univ isOpen_univ
    let x0 : ∀ s, X s := fun s => (hX s).some
    have hmem : productMap f x0 ∈ productMap f '' univ := ⟨x0, mem_univ _, rfl⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO _ hmem
    refine ⟨(I : Set S), I.finite_toSet, ?_⟩
    intro s hs
    apply eq_univ_of_forall
    intro y
    have hz : Function.update (productMap f x0) s y ∈ (I : Set S).pi u := by
      intro a ha
      have hne : a ≠ s := fun h' => hs (h' ▸ ha)
      rw [Function.update_of_ne hne]
      exact (hu a ha).2
    obtain ⟨x, _, hx⟩ := hsub hz
    have h := congrFun hx s
    simp only [productMap, Function.update_self] at h
    exact ⟨x s, mem_univ _, h⟩
  · rintro ⟨hfo, S₀, hS₀, hsurj⟩
    refine ⟨continuous_productMap hf, ?_⟩
    have hmap : IsOpenMap (productMap f) := by
      refine (isTopologicalBasis_pi (fun _ => TopologicalSpace.isTopologicalBasis_opens)).isOpenMap_iff.2 ?_
      rintro S' ⟨U, F, hU, rfl⟩
      let W : ∀ s, Set (X s) := fun s => if s ∈ F then U s else univ
      have hset : (F : Set S).pi U = Set.pi univ W := by
        ext x
        simp only [Set.mem_pi, Set.mem_univ, forall_const, Finset.mem_coe, W]
        constructor
        · intro h s
          by_cases hs : s ∈ F
          · simp [hs, h s hs]
          · simp [hs]
        · intro h s hs
          simpa [hs] using h s
      rw [hset, image_productMap_pi_aux]
      let V : ∀ s, Set (Y s) := fun s => f s '' W s
      have hVopen : ∀ s, IsOpen (V s) := by
        intro s
        by_cases hs : s ∈ F
        · have hWs : W s = U s := by simp [W, hs]
          have hUs : IsOpen (U s) := hU s hs
          show IsOpen (f s '' W s)
          rw [hWs]
          exact (hfo s).2 _ hUs
        · have hWs : W s = univ := by simp [W, hs]
          show IsOpen (f s '' W s)
          rw [hWs]
          exact (hfo s).2 _ isOpen_univ
      have hT : (S₀ ∪ (F : Set S)).Finite := hS₀.union F.finite_toSet
      have hVuniv : ∀ s, s ∉ S₀ ∪ (F : Set S) → V s = univ := by
        intro s hs
        have hs0 : s ∉ S₀ := fun h' => hs (Or.inl h')
        have hsF : s ∉ F := fun h' => hs (Or.inr h')
        show f s '' W s = univ
        have hWs : W s = univ := by simp [W, hsF]
        rw [hWs]
        exact hsurj s hs0
      have hpi : Set.pi univ V = Set.pi (S₀ ∪ (F : Set S)) V := by
        ext x
        simp only [Set.mem_pi, Set.mem_univ, forall_const]
        constructor
        · intro h s _
          exact h s
        · intro h s
          by_cases hs : s ∈ S₀ ∪ (F : Set S)
          · exact h s hs
          · rw [hVuniv s hs]
            exact mem_univ _
      rw [hpi]
      exact isOpen_set_pi hT (fun s _ => hVopen s)
    exact hmap

end Engelking
