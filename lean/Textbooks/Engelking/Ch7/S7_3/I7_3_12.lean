import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_2.I7_2_15
import Engelking.Ch7.S7_3.I7_3_7
import Engelking.Ch7.S7_1.I7_1_D_large_Ind_homeo
import Engelking.Ch7.S7_3.I7_3_11
open Set Topology
namespace Engelking

universe u

/-- Helper: `Ind` is never below `-1`. -/
private theorem neg_one_le_Ind_aux (Y : Type u) [TopologicalSpace Y] :
    ((-1 : ℤ) : WithTop ℤ) ≤ Ind Y := by
  unfold Ind levelValue
  split_ifs with h
  · exact WithTop.coe_le_coe.2 (by omega)
  · exact le_top

/-- Helper: a subspace `S` of `Y` and its image in `X` are homeomorphic, so `Ind` agrees. -/
private theorem ind_image_val_eq_aux {X : Type u} [TopologicalSpace X] {Y : Set X} (S : Set Y) :
    Ind ↥(Subtype.val '' S) = Ind ↥S :=
  (Ind_eq_of_homeomorphic
    (homeomorphic_iff_nonempty.2 ⟨Topology.IsEmbedding.subtypeVal.homeomorphImage S⟩)).symm

/-- Helper: the separation step of 7.3.11, with the inclusion `A ⊆ U` (as given by Lemma 7.3.7)
kept in the conclusion. The argument is the one behind 7.3.11. -/
private theorem exists_isOpen_sub_closure_sub_Ind_inter_frontier_le_aux
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (M : Set X) (n : ℕ)
    (hM : Ind ↥M ≤ ((n : ℤ) : WithTop ℤ))
    (A V : Set X) (hA : IsClosed A) (hV : IsOpen V) (hAV : A ⊆ V) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ closure U ⊆ V ∧
      Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
  have hM' : IsMetrizable ↥M := isMetrizable_subset hX M
  have key := Ind_le_iff_exists_sigmaLocallyFinite_base_iff_exists_union_of_isMetrizable hM' n
  obtain ⟨Y, Z, hYZ, hY, hZ⟩ := (key.1.trans key.2).1 hM
  have hZ' : Ind ↥(Subtype.val '' Z) ≤ ((0 : ℤ) : WithTop ℤ) := by
    rw [ind_image_val_eq_aux]
    exact hZ
  obtain ⟨U, hUo, hAU, hcUV, hZfr⟩ :=
    exists_isOpen_subset_closure_subset_disjoint_frontier_of_Ind_subspace_le_zero hX
      (Subtype.val '' Z) hZ' A V hA hV hAV
  have hsub : M ∩ frontier U ⊆ Subtype.val '' Y := by
    rintro x ⟨hxM, hxF⟩
    have hmem : (⟨x, hxM⟩ : ↥M) ∈ Y ∪ Z := by
      rw [hYZ]
      exact Set.mem_univ _
    rcases hmem with h | h
    · exact ⟨⟨x, hxM⟩, h, rfl⟩
    · have hx' : x ∈ Subtype.val '' Z ∩ frontier U := ⟨⟨⟨x, hxM⟩, h, rfl⟩, hxF⟩
      rw [hZfr] at hx'
      simp only [Set.mem_empty_iff_false] at hx'
  have hYn : IsNormalSpace ↥(Subtype.val '' Y) := by
    have := isMetrizable_iff_metrizableSpace.1 (isMetrizable_subset hX (Subtype.val '' Y))
    exact isNormalSpace_iff_t4Space.2 inferInstance
  have hW : IsClosed (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) :=
    isClosed_frontier.preimage continuous_subtype_val
  have hIW := Ind_closed_subspace_le hYn _ hW
  have hImg : Subtype.val '' (Subtype.val ⁻¹' frontier U : Set ↥(Subtype.val '' Y)) =
      M ∩ frontier U := by
    ext x
    constructor
    · rintro ⟨⟨w, hw⟩, hwF, rfl⟩
      have hwM : w ∈ M := by
        obtain ⟨y, -, hy⟩ := hw
        rw [← hy]
        exact y.2
      exact ⟨hwM, hwF⟩
    · rintro ⟨hxM, hxF⟩
      exact ⟨⟨x, hsub ⟨hxM, hxF⟩⟩, hxF, rfl⟩
  have hMF : Ind ↥(M ∩ frontier U) ≤ (((n : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [← hImg, ind_image_val_eq_aux]
    refine hIW.trans ?_
    rw [ind_image_val_eq_aux]
    exact hY
  exact ⟨U, hUo, hAU, hcUV, hMF⟩

/-- Helper: the family version of the statement. If `Ind M ≤ m - 1` then `M` can be cut by `m` pairs of
open sets, with the intersection of the frontiers of the `U i` meeting `M` trivially. Induction on `m`:
one step uses the 7.3.11 argument on `M`, and the next step works inside `M ∩ Fr U`. -/
private theorem exists_frontier_empty_family_aux {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X)
    (m : ℕ) :
    ∀ (M : Set X) (A B : Fin m → Set X),
      Ind ↥M ≤ (((m : ℤ) - 1 : ℤ) : WithTop ℤ) →
      (∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) →
      ∃ U : Fin m → Set X, (∀ i, IsOpen (U i) ∧ A i ⊆ U i ∧ closure (U i) ⊆ (B i)ᶜ) ∧
        M ∩ ⋂ i, frontier (U i) = ∅ := by
  induction m with
  | zero =>
    intro M A B hM _
    have h1 : Ind ↥M = ((-1 : ℤ) : WithTop ℤ) :=
      le_antisymm (by simpa using hM) (neg_one_le_Ind_aux _)
    have hE : IsEmpty ↥M := (Ind_eq_neg_one_iff _).1 h1
    have hM0 : M = ∅ := Set.isEmpty_coe_sort.1 hE
    refine ⟨fun i => i.elim0, fun i => i.elim0, ?_⟩
    rw [hM0, Set.empty_inter]
  | succ m ih =>
    intro M A B hM hAB
    have hM' : Ind ↥M ≤ ((m : ℤ) : WithTop ℤ) :=
      hM.trans (le_of_eq (by congr 1; push_cast; ring))
    obtain ⟨U0, hU0o, hAU0, hcU0, hI0⟩ :=
      exists_isOpen_sub_closure_sub_Ind_inter_frontier_le_aux hX M m hM' (A 0) (B 0)ᶜ
        (hAB 0).1 (hAB 0).2.1.isOpen_compl (hAB 0).2.2.subset_compl_right
    obtain ⟨U', hU', hmain⟩ :=
      ih (M ∩ frontier U0) (fun i => A i.succ) (fun i => B i.succ) hI0 (fun i => hAB i.succ)
    refine ⟨Fin.cons U0 U', ?_, ?_⟩
    · intro i
      induction i using Fin.cases with
      | zero => simpa using And.intro hU0o (And.intro hAU0 hcU0)
      | succ j => simpa using hU' j
    · rw [Set.eq_empty_iff_forall_notMem]
      rintro x ⟨hxM, hx⟩
      have h0 : x ∈ frontier U0 := by simpa using Set.mem_iInter.1 hx 0
      have hs : x ∈ ⋂ j, frontier (U' j) := Set.mem_iInter.2 fun j => by
        simpa using Set.mem_iInter.1 hx j.succ
      exact (Set.eq_empty_iff_forall_notMem.1 hmain) x ⟨⟨hxM, h0⟩, hs⟩

/-- Engelking 7.3.12. In a metrizable space `X` with `Ind X ≤ n`, for any `n + 1` pairs of disjoint closed
sets `(A i, B i)`, there are open sets `U i` with `A i ⊆ U i ⊆ closure (U i) ⊆ X \ B i`, whose frontiers have
empty common intersection. -/
theorem exists_isOpen_seq_subset_closure_subset_compl_iInter_frontier_eq_empty
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) (n : ℕ)
    (hdim : Ind X ≤ ((n : ℤ) : WithTop ℤ))
    (A B : Fin (n + 1) → Set X)
    (hA : ∀ i, IsClosed (A i)) (hB : ∀ i, IsClosed (B i))
    (hAB : ∀ i, Disjoint (A i) (B i)) :
    ∃ U : Fin (n + 1) → Set X,
      (∀ i, IsOpen (U i)) ∧
      (∀ i, A i ⊆ U i ∧ U i ⊆ closure (U i) ∧ closure (U i) ⊆ (B i)ᶜ) ∧
      (⋂ i, frontier (U i)) = ∅ := by
  -- The whole space, viewed as a subspace, has `Ind ≤ n`; the family lemma with `M = univ` finishes.
  have hI : Ind ↥(Set.univ : Set X) = Ind X :=
    Ind_eq_of_homeomorphic (homeomorphic_iff_nonempty.2 ⟨Homeomorph.Set.univ X⟩)
  have hM0 : Ind ↥(Set.univ : Set X) ≤ ((((n + 1 : ℕ) : ℤ) - 1 : ℤ) : WithTop ℤ) := by
    rw [hI]
    exact hdim.trans (le_of_eq (by congr 1; push_cast; ring))
  obtain ⟨U, hU, hUe⟩ := exists_frontier_empty_family_aux hX (n + 1) Set.univ A B hM0
    (fun i => ⟨hA i, hB i, hAB i⟩)
  refine ⟨U, fun i => (hU i).1, fun i => ⟨(hU i).2.1, subset_closure, (hU i).2.2⟩, ?_⟩
  rw [Set.univ_inter] at hUe
  exact hUe

end Engelking
