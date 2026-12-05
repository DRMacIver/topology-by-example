import Engelking.Glossary.Ch6
import Engelking.Ch5.S5_1.I5_1_27
import Engelking.Ch6.S6_2.I6_2_1
import Engelking.Ch6.S6_2.I6_2_6
import Engelking.Ch6.S6_2.I6_2_7
import Engelking.Ch6.S6_2.I6_2_9
open Set Topology
namespace Engelking

universe u

/-- A non-empty subspace of a zero-dimensional space is zero-dimensional: the traces of a clopen base
form a clopen base of the subspace. -/
private theorem isZeroDimensional_subtype_of {X : Type u} [TopologicalSpace X] {S : Set X}
    (hZ : IsZeroDimensional X) (hS : S.Nonempty) : IsZeroDimensional ↥S := by
  obtain ⟨-, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  have := ht1
  have hB := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.1 hZd
  refine isZeroDimensional_iff.2 ⟨hS.to_subtype, inferInstance,
    ZeroDimensionalSpace.of_isTopologicalBasis
      (u := Set.preimage (Subtype.val (p := fun x : X => x ∈ S)) '' {s : Set X | IsClopen s}) ?_
      (isTopologicalBasis_subtype hB (fun x : X => x ∈ S))⟩
  rintro _ ⟨O, hO, rfl⟩
  exact (show IsClopen O from hO).preimage continuous_subtype_val

/-- Given an open Lindelöf subspace `S` of a zero-dimensional space and a finite functionally open cover
`U` of the space, `S` is the union of finitely many pairwise disjoint open sets, each inside some `U s`.
The empty case is trivial; the non-empty case is 6.2.7 applied to the subspace `S`, transported back. -/
private theorem exists_open_disjoint_refinement {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) {S : Set X} (hSo : IsOpen S) (hSl : IsLindelofSpace ↥S)
    {k : ℕ} (U : Fin k → Set X) (hU : IsFunctionallyOpenCover U) :
    ∃ (m : ℕ) (V : Fin m → Set X), (∀ a, IsOpen (V a)) ∧
      Pairwise (fun a b => Disjoint (V a) (V b)) ∧ (⋃ a, V a) = S ∧
      ∀ a, ∃ s, V a ⊆ U s := by
  rcases S.eq_empty_or_nonempty with hSe | hSne
  · refine ⟨0, fun a => a.elim0, fun a => a.elim0, fun a => a.elim0, ?_, fun a => a.elim0⟩
    rw [hSe]
    ext x
    simp
  · have hZS : IsZeroDimensional ↥S := isZeroDimensional_subtype_of hZ hSne
    have hSZ : IsStronglyZeroDimensional ↥S :=
      isStronglyZeroDimensional_of_isZeroDimensional_of_isLindelofSpace hZS hSl
    have hU1 : (⋃ s, U s) = univ := hU.1
    have hcov : IsFunctionallyOpenCover (fun s : Fin k => Subtype.val ⁻¹' U s : Fin k → Set ↥S) := by
      refine ⟨?_, fun s => ?_⟩
      · show (⋃ s, Subtype.val ⁻¹' U s) = univ
        refine eq_univ_of_forall fun x => ?_
        have hx : x.1 ∈ ⋃ s, U s := by rw [hU1]; exact mem_univ x.1
        obtain ⟨s, hs⟩ := mem_iUnion.1 hx
        exact mem_iUnion.2 ⟨s, hs⟩
      · obtain ⟨g, hg, hgU⟩ := isFunctionallyOpen_iff_exists_real.1 (hU.2 s)
        exact isFunctionallyOpen_iff_exists_real.2
          ⟨fun x => g x.1, hg.comp continuous_subtype_val,
            congrArg (fun A : Set X => Subtype.val ⁻¹' A) hgU⟩
    obtain ⟨-, -, href⟩ := hSZ
    obtain ⟨m, V', ⟨hV'cov, hV'o⟩, hV'ref, hV'int⟩ :=
      href k (fun s : Fin k => Subtype.val ⁻¹' U s) hcov
    have hV'cov' : (⋃ a, V' a) = univ := hV'cov
    refine ⟨m, fun a => Subtype.val '' V' a, fun a => hSo.isOpenMap_subtype_val _ (hV'o a), ?_, ?_, ?_⟩
    · intro a b hab
      rw [Set.disjoint_image_iff Subtype.val_injective]
      exact Set.disjoint_iff_inter_eq_empty.2 (hV'int a b hab)
    · rw [← Set.image_iUnion, hV'cov', Set.image_univ, Subtype.range_coe]
    · intro a
      obtain ⟨s, hs⟩ := hV'ref a
      exact ⟨s, Set.image_subset_iff.2 hs⟩

/-- Engelking 6.2.10 (auxiliary). A space that is zero-dimensional and is the disjoint union of an
open cover by Lindelöf open pieces is strongly zero-dimensional. Each piece gives a finite disjoint
open refinement of a functionally open cover; the pieces are then regrouped according to the member
of the cover they refine, which keeps the number of sets finite. -/
private theorem isStronglyZeroDimensional_of_decomposition {X : Type u} [TopologicalSpace X]
    (hZ : IsZeroDimensional X) (ι : Type u) (S : ι → Set X)
    (hSo : ∀ i, IsOpen (S i)) (hSdisj : Pairwise (fun i j => Disjoint (S i) (S j)))
    (hScov : (⋃ i, S i) = univ) (hSl : ∀ i, IsLindelofSpace ↥(S i)) :
    IsStronglyZeroDimensional X := by
  obtain ⟨hne, ht1, hZd⟩ := isZeroDimensional_iff.1 hZ
  have := hZd
  refine ⟨hne, isTychonoff_iff.2 ⟨ht1, inferInstance⟩, ?_⟩
  intro k U hU
  have hB : ∀ i, ∃ (m : ℕ) (V : Fin m → Set X), (∀ a, IsOpen (V a)) ∧
      Pairwise (fun a b => Disjoint (V a) (V b)) ∧ (⋃ a, V a) = S i ∧ ∀ a, ∃ s, V a ⊆ U s :=
    fun i => exists_open_disjoint_refinement hZ (hSo i) (hSl i) U hU
  choose m V hVo hVdisj hVcov hVref using hB
  have hVsub : ∀ i (a : Fin (m i)), V i a ⊆ S i := fun i a => by
    rw [← hVcov i]
    exact subset_iUnion (fun b => V i b) a
  -- The pieces, indexed by pairs `⟨i, a⟩`, are pairwise disjoint.
  have hDdisj : Pairwise (fun p q : (Σ i, Fin (m i)) => Disjoint (V p.1 p.2) (V q.1 q.2)) := by
    rintro ⟨i, a⟩ ⟨j, b⟩ hpq
    by_cases hij : i = j
    · subst hij
      have hab : a ≠ b := fun h => hpq (by rw [h])
      exact hVdisj i hab
    · exact Disjoint.mono (hVsub i a) (hVsub j b) (hSdisj hij)
  -- Each piece lies in some member of the cover; choose one.
  have hσ' : ∀ p : (Σ i, Fin (m i)), ∃ s : Fin k, V p.1 p.2 ⊆ U s := fun p => hVref p.1 p.2
  choose σ hσ using hσ'
  -- Regroup the pieces according to `σ`.
  obtain ⟨W, hW⟩ : ∃ W : Fin k → Set X,
      ∀ s, W s = ⋃ p : (Σ i, Fin (m i)), ⋃ (_ : σ p = s), V p.1 p.2 := ⟨_, fun s => rfl⟩
  have hWmem : ∀ s x, x ∈ W s ↔ ∃ p : (Σ i, Fin (m i)), σ p = s ∧ x ∈ V p.1 p.2 := by
    intro s x
    rw [hW s]
    simp only [mem_iUnion, exists_prop]
  have hWo : ∀ s, IsOpen (W s) := fun s => by
    rw [hW s]
    exact isOpen_iUnion fun p => isOpen_iUnion fun _ => hVo p.1 p.2
  have hWcov : (⋃ s, W s) = univ := by
    refine eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ i, S i := by rw [hScov]; exact mem_univ x
    obtain ⟨i, hi⟩ := mem_iUnion.1 hx
    have hx2 : x ∈ ⋃ a, V i a := by rw [hVcov i]; exact hi
    obtain ⟨a, ha⟩ := mem_iUnion.1 hx2
    exact mem_iUnion.2 ⟨σ ⟨i, a⟩, (hWmem _ x).2 ⟨⟨i, a⟩, rfl, ha⟩⟩
  have hWref : ∀ s, ∃ t, W s ⊆ U t := by
    intro s
    refine ⟨s, fun x hx => ?_⟩
    obtain ⟨p, hp, hxp⟩ := (hWmem s x).1 hx
    rw [← hp]
    exact hσ p hxp
  have hWdisj : ∀ s t : Fin k, s ≠ t → W s ∩ W t = ∅ := by
    intro s t hst
    ext x
    constructor
    · rintro ⟨hxs, hxt⟩
      obtain ⟨p, hp, hxp⟩ := (hWmem s x).1 hxs
      obtain ⟨q, hq, hxq⟩ := (hWmem t x).1 hxt
      by_cases hpq : p = q
      · subst hpq
        exact (hst (hp.symm.trans hq)).elim
      · exact absurd hxq (Set.disjoint_left.1 (hDdisj hpq) hxp)
    · intro hx
      simp at hx
  exact ⟨k, W, ⟨hWcov, hWo⟩, hWref, hWdisj⟩

/-- Engelking 6.2.10. For non-empty, locally compact, paracompact spaces, being hereditarily disconnected
is equivalent to being zero-dimensional. -/
theorem totallyDisconnectedSpace_iff_isZeroDimensional_of_locallyCompact_paracompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hlc : Engelking.IsLocallyCompactSpace X)
    (hpc : Engelking.IsParacompact X) :
    TotallyDisconnectedSpace X ↔ Engelking.IsZeroDimensional X := by
  have _unusedHpc := hpc
  constructor
  · intro h
    exact isZeroDimensional_of_nonempty_totallyDisconnected_isLocallyCompact hne h hlc
  · intro h
    exact totallyDisconnectedSpace_of_isZeroDimensional h

/-- Engelking 6.2.10. For non-empty, locally compact, paracompact spaces, being zero-dimensional is
equivalent to being strongly zero-dimensional. -/
theorem isZeroDimensional_iff_isStronglyZeroDimensional_of_locallyCompact_paracompact {X : Type u}
    [TopologicalSpace X] (hne : Nonempty X) (hlc : Engelking.IsLocallyCompactSpace X)
    (hpc : Engelking.IsParacompact X) :
    Engelking.IsZeroDimensional X ↔ Engelking.IsStronglyZeroDimensional X := by
  have _unusedHne := hne
  constructor
  · intro h
    obtain ⟨ι, S, hSc, hSd, hScov, hSl⟩ :=
      exists_disjoint_clopen_lindelof_cover_of_locallyCompact_paracompact X hlc hpc
    exact isStronglyZeroDimensional_of_decomposition h ι S (fun i => (hSc i).isOpen) hSd hScov hSl
  · intro h
    exact isZeroDimensional_of_isStronglyZeroDimensional h

end Engelking
