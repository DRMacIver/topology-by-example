import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.7. A zero-dimensional space that has the Lindelöf property is strongly zero-dimensional. -/
theorem isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) (hL : IsLindelofSpace X) :
    IsStronglyZeroDimensional X := by
  -- Unpack the hypotheses: non-emptiness, `T₁`, a clopen base, regularity and the Lindelöf property.
  obtain ⟨hne, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  obtain ⟨hreg, hLs⟩ := isLindelofSpace_iff_mathlib.1 hL
  have : LindelofSpace X := hLs
  have : T3Space X := hreg
  -- A regular Lindelöf space is normal, hence completely regular (and `T₁` gives Tychonoff).
  have : NormalSpace X := inferInstance
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd
  refine ⟨hne, isTychonoff_iff.2 ⟨ht1, inferInstance⟩, ?_⟩
  intro k U hU
  obtain ⟨hcov, hfo⟩ := hU
  have hcov' : ∀ x : X, ∃ s, x ∈ U s := isCover_iff_forall_exists.1 hcov
  -- Each `U s` is open, being functionally open.
  have hUo : ∀ s, IsOpen (U s) := by
    intro s
    obtain ⟨g, hg, hgs⟩ := isFunctionallyOpen_iff_exists_real.1 (hfo s)
    rw [hgs]
    exact isOpen_compl_singleton.preimage hg
  -- Every point has a clopen neighbourhood inside some member of the cover.
  have hcl : ∀ x : X, ∃ W : Set X, IsClopen W ∧ x ∈ W ∧ ∃ s, W ⊆ U s := by
    intro x
    obtain ⟨s, hs⟩ := hcov' x
    obtain ⟨W, hWB, hxW, hWU⟩ := hB.exists_subset_of_mem_open hs (hUo s)
    exact ⟨W, hWB, hxW, s, hWU⟩
  choose W hWc hxW σ hσ using hcl
  -- By the Lindelöf property, countably many of these clopen sets cover `X`.
  have hLs' : IsLindelof (univ : Set X) := isLindelof_univ_iff.2 hLs
  obtain ⟨r, hrc, hrcov⟩ :=
    hLs'.elim_countable_subcover W (fun x => (hWc x).isOpen) (fun x _ => mem_iUnion.2 ⟨x, hxW x⟩)
  have hrne : r.Nonempty := by
    obtain ⟨x0⟩ := hne
    obtain ⟨i, hi, _⟩ := mem_iUnion₂.1 (hrcov (mem_univ x0))
    exact ⟨i, hi⟩
  obtain ⟨f, hf⟩ := hrc.exists_eq_range hrne
  have hcover : ∀ x : X, ∃ n, x ∈ W (f n) := by
    intro x
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (hrcov (mem_univ x))
    rw [hf] at hi
    obtain ⟨n, rfl⟩ := hi
    exact ⟨n, hxi⟩
  -- Disjointify the countable clopen cover: `D n` is the part of `W (f n)` not met by earlier sets.
  obtain ⟨D, hD⟩ : ∃ D : ℕ → Set X,
      ∀ n, D n = W (f n) ∩ (⋃ m ∈ Finset.range n, W (f m))ᶜ := ⟨_, fun n => rfl⟩
  have hDc : ∀ n, IsClopen (D n) := by
    intro n
    rw [hD]
    exact (hWc (f n)).inter (isClopen_biUnion_finset (fun m _ => hWc (f m))).compl
  have hDsub : ∀ n, D n ⊆ W (f n) := by
    intro n
    rw [hD]
    exact inter_subset_left
  have hDlt : ∀ m n, m < n → ∀ x, x ∈ D n → x ∉ W (f m) := by
    intro m n hmn x hx hxm
    rw [hD] at hx
    apply hx.2
    exact mem_iUnion₂.2 ⟨m, Finset.mem_range.2 hmn, hxm⟩
  have hDdisj : ∀ m n, m ≠ n → ∀ x, x ∈ D m → x ∉ D n := by
    intro m n hmn x hxm hxn
    rcases lt_or_gt_of_ne hmn with h | h
    · exact hDlt m n h x hxn (hDsub m hxm)
    · exact hDlt n m h x hxm (hDsub n hxn)
  have hDcov : ∀ x : X, ∃ n, x ∈ D n := by
    intro x
    classical
    have hex := hcover x
    refine ⟨Nat.find hex, ?_⟩
    rw [hD]
    refine ⟨Nat.find_spec hex, ?_⟩
    intro hx
    obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.1 hx
    have hlt : m < Nat.find hex := Finset.mem_range.1 hm
    exact Nat.find_min hex hlt hxm
  -- Group the disjoint pieces by the member of the cover they are assigned to.
  obtain ⟨V, hV⟩ : ∃ V : Fin k → Set X, ∀ i, V i = ⋃ n, ⋃ (_ : σ (f n) = i), D n :=
    ⟨_, fun i => rfl⟩
  have hVo : ∀ i, IsOpen (V i) := by
    intro i
    rw [hV]
    exact isOpen_iUnion fun n => isOpen_iUnion fun _ => (hDc n).isOpen
  refine ⟨k, V, ⟨?_, hVo⟩, ?_, ?_⟩
  · show ⋃ i, V i = univ
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := hDcov x
    exact mem_iUnion.2 ⟨σ (f n), by rw [hV]; exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨rfl, hn⟩⟩⟩
  · intro i
    refine ⟨i, ?_⟩
    rw [hV]
    refine iUnion_subset fun n => iUnion_subset fun hn => ?_
    subst hn
    exact (hDsub n).trans (hσ (f n))
  · intro i j hij
    refine eq_empty_iff_forall_notMem.2 fun x hx => ?_
    obtain ⟨hxi, hxj⟩ := hx
    rw [hV] at hxi hxj
    obtain ⟨n, hn⟩ := mem_iUnion.1 hxi
    obtain ⟨hn1, hn2⟩ := mem_iUnion.1 hn
    obtain ⟨m, hm⟩ := mem_iUnion.1 hxj
    obtain ⟨hm1, hm2⟩ := mem_iUnion.1 hm
    have hnm : n ≠ m := by
      rintro rfl
      exact hij (hn1.symm.trans hm1)
    exact hDdisj n m hnm x hn2 hm2

end Engelking
