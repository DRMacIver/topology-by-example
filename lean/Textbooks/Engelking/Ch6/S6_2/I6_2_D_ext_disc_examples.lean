import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- A functionally open set is open: its complement is the zero set of a continuous function. -/
private lemma isOpen_of_isFunctionallyOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFunctionallyOpen A) : IsOpen A := by
  unfold IsFunctionallyOpen IsFunctionallyClosed at hA
  obtain ⟨f, hf, hfA⟩ := hA
  have hA' : A = (f ⁻¹' {0})ᶜ := by rw [← hfA, compl_compl]
  rw [hA']
  exact (isClosed_singleton.preimage hf).isOpen_compl

/-- Engelking 6.2.D.ext-disc-examples. The space of rational numbers is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_rat : IsStronglyZeroDimensional ℚ := by
  classical
  refine ⟨inferInstance, isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩, ?_⟩
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hUo : ∀ s, IsOpen (U s) := fun s => isOpen_of_isFunctionallyOpen (hfo s)
  have hcov' : ⋃ s, U s = univ := hcov
  -- Enumerate the rationals and pick, for each `e n`, a clopen neighbourhood inside some `U s`.
  obtain ⟨e, he⟩ := exists_surjective_nat ℚ
  have hB : TopologicalSpace.IsTopologicalBasis {C : Set ℚ | IsClopen C} := isTopologicalBasis_isClopen
  have hn : ∀ n : ℕ, ∃ s : Fin k, ∃ C : Set ℚ, IsClopen C ∧ e n ∈ C ∧ C ⊆ U s := by
    intro n
    have hmem : e n ∈ ⋃ s, U s := by rw [hcov']; exact mem_univ _
    obtain ⟨s, hs⟩ := mem_iUnion.1 hmem
    obtain ⟨C, hC, hxC, hCU⟩ := hB.exists_subset_of_mem_open hs (hUo s)
    exact ⟨s, C, hC, hxC, hCU⟩
  choose σ C hC hmem hsub using hn
  -- Disjointify: `D n` is the part of `C n` not met by any earlier `C m`.
  obtain ⟨D, hDdef⟩ : ∃ D : ℕ → Set ℚ, ∀ n, D n = C n ∩ ⋂ m ∈ Finset.range n, (C m)ᶜ :=
    ⟨_, fun n => rfl⟩
  have hDopen : ∀ n, IsOpen (D n) := by
    intro n
    rw [hDdef]
    exact (hC n).isOpen.inter (isOpen_biInter_finset fun m _ => (hC m).isClosed.isOpen_compl)
  have hDsub : ∀ n, D n ⊆ C n := by
    intro n
    rw [hDdef]
    exact inter_subset_left
  have hdisj : ∀ a b, a < b → ∀ x, x ∈ D a → x ∉ D b := by
    intro a b hab x hxa hxb
    rw [hDdef] at hxb
    have h1 : x ∈ ⋂ m ∈ Finset.range b, (C m)ᶜ := hxb.2
    have h2 := mem_iInter₂.1 h1 a (Finset.mem_range.2 hab)
    exact h2 (hDsub a hxa)
  have hdisjne : ∀ a b, a ≠ b → ∀ x, x ∈ D a → x ∉ D b := by
    intro a b hne x hxa hxb
    rcases lt_or_gt_of_ne hne with h | h
    · exact hdisj a b h x hxa hxb
    · exact hdisj b a h x hxb hxa
  have hDcover : ∀ x : ℚ, ∃ n, x ∈ D n := by
    intro x
    obtain ⟨n0, hn0⟩ := he x
    have hex : ∃ n, x ∈ C n := ⟨n0, hn0 ▸ hmem n0⟩
    refine ⟨Nat.find hex, ?_⟩
    rw [hDdef]
    refine ⟨Nat.find_spec hex, mem_iInter₂.2 fun m hm => ?_⟩
    exact fun hxm => Nat.find_min hex (Finset.mem_range.1 hm) hxm
  -- The refinement: merge the disjoint pieces according to the index `σ`.
  obtain ⟨V, hV⟩ : ∃ V : Fin k → Set ℚ, ∀ i, V i = ⋃ n, ⋃ (_ : σ n = i), D n :=
    ⟨_, fun i => rfl⟩
  refine ⟨k, V, ⟨?_, fun i => ?_⟩, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hxn⟩ := hDcover x
    rw [mem_iUnion]
    refine ⟨σ n, ?_⟩
    rw [hV]
    exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨rfl, hxn⟩⟩
  · rw [hV]
    exact isOpen_iUnion fun n => isOpen_iUnion fun _ => hDopen n
  · intro i
    refine ⟨i, ?_⟩
    rw [hV]
    refine iUnion_subset fun n => iUnion_subset fun (h : σ n = i) => ?_
    subst h
    exact (hDsub n).trans (hsub n)
  · intro i j hij
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨hxi, hxj⟩ := hx
    rw [hV] at hxi hxj
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxi
    obtain ⟨n', hn'⟩ := mem_iUnion.1 hxj
    obtain ⟨hσn, hxn⟩ := mem_iUnion.1 hn
    obtain ⟨hσn', hxn'⟩ := mem_iUnion.1 hn'
    have hne : n ≠ n' := by
      intro h
      subst h
      exact hij (hσn.symm.trans hσn')
    exact hdisjne n n' hne x hxn hxn'

/-- Engelking 6.2.D.ext-disc-examples. The space of rational numbers is not extremally disconnected. -/
theorem not_isExtremallyDisconnected_rat : ¬ IsExtremallyDisconnected ℚ := by
  rintro ⟨_, hED⟩
  have hU : IsOpen (Iio (0 : ℚ)) := isOpen_Iio
  have hcl := hED.open_closure _ hU
  rw [closure_Iio' ⟨-1, by norm_num⟩] at hcl
  have h := hcl.interior_eq
  rw [interior_Iic] at h
  have h0 : (0 : ℚ) ∈ Iic (0 : ℚ) := Set.mem_Iic.2 le_rfl
  rw [← h] at h0
  exact lt_irrefl (0 : ℚ) (Set.mem_Iio.1 h0)

/-- Engelking 6.2.D.ext-disc-examples. Every extremally disconnected space is hereditarily disconnected
(Mathlib's `TotallyDisconnectedSpace`). The book states this as a remark with a pointer to Problem 6.3.18. -/
theorem totallyDisconnectedSpace_of_isExtremallyDisconnected {X : Type u} [TopologicalSpace X]
    (hX : IsExtremallyDisconnected X) : TotallyDisconnectedSpace X := by
  obtain ⟨hT2, hED⟩ := hX
  have := hT2
  rw [hereditarilyDisconnected_iff]
  intro A hA x hx y hy
  by_contra hne
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hne
  have hcl : IsOpen (closure u) := hED.open_closure u hu
  have hyc : y ∉ closure u := by
    intro h
    obtain ⟨z, hzv, hzu⟩ := mem_closure_iff.1 h v hv hyv
    exact Set.disjoint_left.1 huv hzu hzv
  have hsub : A ⊆ closure u ∪ (closure u)ᶜ := fun z _ => by
    by_cases h : z ∈ closure u
    · exact Or.inl h
    · exact Or.inr h
  have hdisj' : A ∩ (closure u ∩ (closure u)ᶜ) = ∅ := by simp
  rcases isPreconnected_iff_subset_of_disjoint.1 hA (closure u) (closure u)ᶜ hcl
    isClosed_closure.isOpen_compl hsub hdisj' with h | h
  · exact hyc (h hy)
  · exact (h hx) (subset_closure hxu)
