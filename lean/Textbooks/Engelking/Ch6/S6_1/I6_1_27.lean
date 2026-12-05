import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_1.I6_1_26
open Set Topology
namespace Engelking

universe u

/-- A continuum of a subspace `D` is a continuum of the ambient space (its image in `X`). -/
private theorem isContinuum_image_val {X : Type u} [TopologicalSpace X] [T2Space X] {D : Set X}
    {C : Set ↥D} (hC : IsContinuum ↥C) : IsContinuum ↥(Subtype.val '' C) := by
  obtain ⟨_, hCc, hPc⟩ := isContinuum_iff.1 hC
  have hcomp : IsCompact (Subtype.val '' C) :=
    (isCompact_iff_compactSpace.2 hCc).image continuous_subtype_val
  have hconn : IsPreconnected (Subtype.val '' C) :=
    (isPreconnected_iff_preconnectedSpace.2 hPc).image _ continuous_subtype_val.continuousOn
  exact isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcomp,
    isPreconnected_iff_preconnectedSpace.1 hconn⟩

/-- One step of the book's argument: from a continuum `D` meeting two of the pieces, Lemma 6.1.26
gives a smaller continuum `D'` that misses the piece with index `i` and still meets two pieces. -/
private theorem exists_step {X : Type u} [TopologicalSpace X] [T2Space X] (A : ℕ → Set X)
    (hcover : ⋃ i, A i = univ) (hdisj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hclosed : ∀ i, IsClosed (A i)) (D : Set X)
    (hD : IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty) (i : ℕ) :
    ∃ D' : Set X, (IsContinuum ↥D' ∧ ∃ j k, j ≠ k ∧ (D' ∩ A j).Nonempty ∧ (D' ∩ A k).Nonempty) ∧
      D' ⊆ D ∧ D' ∩ A i = ∅ := by
  obtain ⟨hZ, j, k, hjk, ⟨p, hpD, hpj⟩, ⟨q, hqD, hqk⟩⟩ := hD
  have hcl' : ∀ n, IsClosed (Subtype.val ⁻¹' A n : Set ↥D) := fun n =>
    (hclosed n).preimage continuous_subtype_val
  have hdisj' : Pairwise fun m n =>
      Disjoint (Subtype.val ⁻¹' A m : Set ↥D) (Subtype.val ⁻¹' A n : Set ↥D) :=
    fun m n hmn => (hdisj m n hmn).preimage Subtype.val
  have hcover' : ⋃ n, (Subtype.val ⁻¹' A n : Set ↥D) = univ := by
    rw [← preimage_iUnion, hcover, preimage_univ]
  have hnon' : ∃ m n, m ≠ n ∧ (Subtype.val ⁻¹' A m : Set ↥D).Nonempty ∧
      (Subtype.val ⁻¹' A n : Set ↥D).Nonempty :=
    ⟨j, k, hjk, ⟨⟨p, hpD⟩, hpj⟩, ⟨⟨q, hqD⟩, hqk⟩⟩
  obtain ⟨C, hCc, hCi, j', k', hj'k', ⟨c1, hc1C, hc1⟩, ⟨c2, hc2C, hc2⟩⟩ :=
    exists_continuum_avoiding_piece_meeting_two_pieces hZ (fun n => Subtype.val ⁻¹' A n) hcl'
      hdisj' hcover' hnon' i
  refine ⟨Subtype.val '' C, ⟨isContinuum_image_val hCc, j', k', hj'k',
    ⟨c1.1, ⟨c1, hc1C, rfl⟩, hc1⟩, ⟨c2.1, ⟨c2, hc2C, rfl⟩, hc2⟩⟩, ?_, ?_⟩
  · rintro _ ⟨c, _, rfl⟩
    exact c.2
  · refine Set.eq_empty_iff_forall_notMem.2 ?_
    rintro x ⟨⟨c, hcC, rfl⟩, hxA⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hCi) c ⟨hcC, hxA⟩

/-- Engelking 6.1.27 (the Sierpiński theorem). If a continuum `X` is covered by countably many
pairwise disjoint closed sets `A 0, A 1, …` (indexed by `ℕ`, so the book's `i = 1, 2, …` is shifted
to start at `0`), then at most one of these sets is non-empty. -/
theorem at_most_one_nonempty_of_countable_disjoint_closed_cover {X : Type u} [TopologicalSpace X]
    (hX : IsContinuum X) (A : ℕ → Set X)
    (hcover : ⋃ i, A i = univ)
    (hdisj : ∀ i j, i ≠ j → Disjoint (A i) (A j))
    (hclosed : ∀ i, IsClosed (A i)) :
    ∀ i j, (A i).Nonempty → (A j).Nonempty → i = j := by
  intro i j hi hj
  by_contra hij
  obtain ⟨hT2, hXc, hXp⟩ := isContinuum_iff.1 hX
  -- The whole space is a continuum meeting two pieces.
  have hunivC : IsContinuum ↥(univ : Set X) :=
    isContinuum_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_univ,
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_univ⟩
  have hinit : IsContinuum ↥(univ : Set X) ∧
      ∃ j' k', j' ≠ k' ∧ (univ ∩ A j').Nonempty ∧ (univ ∩ A k').Nonempty :=
    ⟨hunivC, i, j, hij, by rwa [univ_inter], by rwa [univ_inter]⟩
  classical
  -- The book's decreasing sequence, built by recursion. If the current set is not as required,
  -- the choice is irrelevant and we just use `univ`.
  let next : ℕ → Set X → Set X := fun n D =>
    if h : (IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty) then
      Classical.choose (exists_step A hcover hdisj hclosed D h n)
    else univ
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → Set X, seq 0 = univ ∧
      ∀ n, seq (n + 1) = next n (seq n) :=
    ⟨fun n => Nat.rec (motive := fun _ => Set X) univ (fun k D => next k D) n, rfl, fun n => rfl⟩
  have hspec : ∀ n (D : Set X)
      (h : IsContinuum ↥D ∧ ∃ j k, j ≠ k ∧ (D ∩ A j).Nonempty ∧ (D ∩ A k).Nonempty),
      (IsContinuum ↥(next n D) ∧ ∃ j k, j ≠ k ∧ ((next n D) ∩ A j).Nonempty ∧
        ((next n D) ∩ A k).Nonempty) ∧ next n D ⊆ D ∧ next n D ∩ A n = ∅ := by
    intro n D h
    have hnext : next n D = Classical.choose (exists_step A hcover hdisj hclosed D h n) := by
      simp [next, h]
    rw [hnext]
    exact Classical.choose_spec (exists_step A hcover hdisj hclosed D h n)
  have hP : ∀ n, (IsContinuum ↥(seq n) ∧ ∃ j k, j ≠ k ∧ (seq n ∩ A j).Nonempty ∧
      (seq n ∩ A k).Nonempty) := by
    intro n
    induction n with
    | zero => rw [hseq0]; exact hinit
    | succ n ih => rw [hseqS]; exact (hspec n (seq n) ih).1
  have hsub : ∀ n, seq (n + 1) ⊆ seq n := by
    intro n
    rw [hseqS]
    exact (hspec n (seq n) (hP n)).2.1
  have hsepn : ∀ n, seq (n + 1) ∩ A n = ∅ := by
    intro n
    rw [hseqS]
    exact (hspec n (seq n) (hP n)).2.2
  have hcompact : ∀ n, IsCompact (seq n) := fun n =>
    isCompact_iff_compactSpace.2 (isContinuum_iff.1 (hP n).1).2.1
  have hnonemp : ∀ n, (seq n).Nonempty := by
    intro n
    obtain ⟨_, j', k', _, ⟨x, hx⟩, _⟩ := hP n
    exact ⟨x, hx.1⟩
  have hclosedseq : ∀ n, IsClosed (seq n) := fun n => (hcompact n).isClosed
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed seq hsub hnonemp
      (hcompact 0) hclosedseq
  have hxU : x ∈ ⋃ m, A m := by
    rw [hcover]
    exact mem_univ x
  obtain ⟨m, hm⟩ := mem_iUnion.1 hxU
  have hx' : x ∈ seq (m + 1) := mem_iInter.1 hx (m + 1)
  exact (Set.eq_empty_iff_forall_notMem.1 (hsepn m)) x ⟨hx', hm⟩

end Engelking
