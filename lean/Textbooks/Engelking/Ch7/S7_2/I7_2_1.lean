import Engelking.Glossary.Ch7
import Engelking.Ch7.S7_1.I7_1_5
import Engelking.Ch7.S7_1.I7_1_7
open Set Topology
namespace Engelking

universe u

/-- A functionally closed set is closed. -/
private theorem cs721_isClosed {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyClosed A) : IsClosed A := by
  obtain ⟨f, hf, rfl⟩ := h
  exact isClosed_singleton.preimage hf

/-- A functionally open set is open. -/
private theorem cs721_isOpen {X : Type u} [TopologicalSpace X] {A : Set X}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  have h' : IsClosed Aᶜ := cs721_isClosed (A := Aᶜ) h
  have h2 : IsOpen Aᶜᶜ := isOpen_compl_iff.2 h'
  rwa [compl_compl] at h2

/-- One stage of the construction: given an open cover `V` of `X` and the closed set `F`
with `dim F ≤ n`, there is an open cover `W` with `closure (W i) ⊆ V i` whose order on `F`
is at most `n`. The book's argument: shrink `V ∩ F` inside the subspace `F`, extend the
shrinking to an open set `W` of `X`, then shrink `W` again. -/
private theorem cs721_step {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) (n : ℕ)
    (F : Set X) (hFc : IsClosed F) (hdim : dim ↥F ≤ ((n : ℤ) : WithTop ℤ))
    (k : ℕ) (V : Fin k → Set X) (hV : IsOpenCover V) :
    ∃ W : Fin k → Set X, IsOpenCover W ∧ (∀ i, closure (W i) ⊆ V i) ∧
      OrderLE (fun i => closure (W i) ∩ F) (n : ℤ) := by
  obtain ⟨hT1, hXn⟩ := isNormalSpace_iff.1 hX
  have hFn : IsNormalSpace ↥F :=
    isNormalSpace_iff.2 ⟨inferInstance, hFc.isClosedEmbedding_subtypeVal.normalSpace⟩
  have hFT := (tfae_dim_le_of_isNormalSpace hFn (n : ℤ) (by omega)).out 1 3
  have hgood := hFT.1 hdim
  -- the cover of `F` by the traces of `V`
  let Vs : Fin k → Set ↥F := fun i => Subtype.val ⁻¹' V i
  have hVs : IsOpenCover Vs := by
    have hcov : ⋃ i, V i = univ := hV.1
    refine ⟨?_, fun i => (hV.2 i).preimage continuous_subtype_val⟩
    refine isCover_iff_forall_exists.2 fun x => ?_
    have hx : (x : X) ∈ ⋃ i, V i := by
      rw [hcov]
      exact Set.mem_univ _
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hx
    exact ⟨i, hi⟩
  -- an open shrinking of `Vs` inside the subspace `F`
  obtain ⟨V', hV'sh, hV'o, hV'ord⟩ := hgood k Vs hVs
  have hV'sub : ∀ i, V' i ⊆ Vs i := hV'sh.2
  -- lift each relatively open set to an open set of `X`
  obtain ⟨O, hOo, hOe⟩ : ∃ O : Fin k → Set X, (∀ i, IsOpen (O i)) ∧
      ∀ i, Subtype.val ⁻¹' O i = V' i := by
    choose O hO hOe using fun i => isOpen_induced_iff.1 (hV'o i)
    exact ⟨O, hO, hOe⟩
  have hVO : ∀ i (x : X) (hx : x ∈ F), (⟨x, hx⟩ : ↥F) ∈ V' i ↔ x ∈ O i := by
    intro i x hx
    rw [← hOe i]
    exact Iff.rfl
  have hOV : ∀ i (x : X) (hx : x ∈ F), x ∈ O i → x ∈ V i := fun i x hx hO =>
    hV'sub i ((hVO i x hx).2 hO)
  -- the enlarged cover `W = (V \ F) ∪ (O ∩ V)`
  let W : Fin k → Set X := fun i => (V i ∩ Fᶜ) ∪ (O i ∩ V i)
  have hWopen : ∀ i, IsOpen (W i) := fun i =>
    ((hV.2 i).inter hFc.isOpen_compl).union ((hOo i).inter (hV.2 i))
  have hWV : ∀ i, W i ⊆ V i := by
    intro i x hx
    rcases hx with ⟨hxV, _⟩ | ⟨_, hxV⟩
    · exact hxV
    · exact hxV
  have hWF : ∀ i (x : X) (hx : x ∈ F), x ∈ W i ↔ x ∈ O i := by
    intro i x hx
    constructor
    · rintro (⟨_, hnF⟩ | ⟨hO, _⟩)
      · exact absurd hx hnF
      · exact hO
    · intro hO
      exact Or.inr ⟨hO, hOV i x hx hO⟩
  have hWcov : IsOpenCover W := by
    refine ⟨isCover_iff_forall_exists.2 fun x => ?_, hWopen⟩
    by_cases hx : x ∈ F
    · obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV'sh.1 ⟨x, hx⟩
      exact ⟨i, (hWF i x hx).2 ((hVO i x hx).1 hi)⟩
    · obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 hV.1 x
      exact ⟨i, Or.inl ⟨hi, hx⟩⟩
  -- shrink `W` (normality of `X`), then take the open members
  obtain ⟨_, W', _, _, hW'sh, hW'fo, hW'⟩ :=
    exists_shrinkings_of_isOpenCover_of_isNormalSpace hX k W hWcov
  have hW'open : ∀ i, IsOpen (W' i) := fun i => cs721_isOpen (hW'fo i)
  have hW'sub : ∀ i, closure (W' i) ⊆ V i := fun i => (hW' i).2.2.trans (hWV i)
  -- the order condition on `F`
  have hord : OrderLE (fun i => closure (W' i) ∩ F) (n : ℤ) := by
    intro S hS
    rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨i0, hi0⟩ : S.Nonempty := Finset.card_pos.1 (by omega)
    have hxF : x ∈ F := (Set.mem_iInter₂.1 hx i0 hi0).2
    have hmem : (⟨x, hxF⟩ : ↥F) ∈ ⋂ s ∈ S, V' s := by
      refine Set.mem_iInter₂.2 fun i hi => ?_
      have hcl : x ∈ closure (W' i) := (Set.mem_iInter₂.1 hx i hi).1
      exact (hVO i x hxF).2 ((hWF i x hxF).1 ((hW' i).2.2 hcl))
    have hE := hV'ord S hS
    rw [hE] at hmem
    simp at hmem
  exact ⟨W', ⟨hW'sh.1, hW'open⟩, hW'sub, hord⟩

/-- Engelking 7.2.1 (countable sum theorem): if a normal space `X` is covered by countably many closed
sets `F j`, each of covering dimension at most `n`, then `X` itself has covering dimension at most `n`. -/
theorem dim_le_of_countable_closed_cover_of_normal {X : Type u} [TopologicalSpace X]
    (hX : IsNormalSpace X) (n : ℕ) (F : ℕ → Set X) (hF : IsClosedCover F)
    (hdim : ∀ j, dim ↥(F j) ≤ ((n : ℤ) : WithTop ℤ)) :
    dim X ≤ ((n : ℤ) : WithTop ℤ) := by
  have hT := tfae_dim_le_of_isNormalSpace hX (n : ℤ) (by omega)
  refine (hT.out 1 4).mpr ?_
  intro k U hU
  -- one stage for each `m`, as a function of the previous cover
  have hstep : ∀ m (V : Fin k → Set X), ∃ W : Fin k → Set X, IsOpenCover V →
      (IsOpenCover W ∧ (∀ i, closure (W i) ⊆ V i) ∧
        OrderLE (fun i => closure (W i) ∩ F m) (n : ℤ)) := by
    intro m V
    by_cases hV : IsOpenCover V
    · obtain ⟨W, h⟩ := cs721_step hX n (F m) (hF.2 m) (hdim m) k V hV
      exact ⟨W, fun _ => h⟩
    · exact ⟨V, fun h => absurd h hV⟩
  choose step hstepP using hstep
  -- the sequence of covers `U_0, U_1, ...`, with `U_{-1} = U`
  obtain ⟨seq, hseq0, hseqS⟩ : ∃ seq : ℕ → (Fin k → Set X), seq 0 = step 0 U ∧
      ∀ m, seq (m + 1) = step (m + 1) (seq m) :=
    ⟨fun m => Nat.rec (motive := fun _ => Fin k → Set X) (step 0 U)
      (fun m V => step (m + 1) V) m, rfl, fun m => rfl⟩
  have hopen : ∀ m, IsOpenCover (seq m) := by
    intro m
    induction m with
    | zero => rw [hseq0]; exact (hstepP 0 U hU).1
    | succ m ih => rw [hseqS]; exact (hstepP (m + 1) (seq m) ih).1
  have hcl0 : ∀ i, closure (seq 0 i) ⊆ U i := by
    intro i
    rw [hseq0]
    exact (hstepP 0 U hU).2.1 i
  have hclS : ∀ m i, closure (seq (m + 1) i) ⊆ seq m i := by
    intro m i
    rw [hseqS]
    exact (hstepP (m + 1) (seq m) (hopen m)).2.1 i
  have hsubS : ∀ m i, seq (m + 1) i ⊆ seq m i := fun m i y hy =>
    hclS m i (subset_closure hy)
  have hanti : ∀ i, Antitone (fun m => seq m i) := fun i =>
    antitone_nat_of_succ_le fun m => hsubS m i
  have hord : ∀ m, OrderLE (fun i => closure (seq m i) ∩ F m) (n : ℤ) := by
    intro m
    cases m with
    | zero => rw [hseq0]; exact (hstepP 0 U hU).2.2
    | succ m => rw [hseqS]; exact (hstepP (m + 1) (seq m) (hopen m)).2.2
  refine ⟨fun i => ⋂ m, closure (seq m i),
    ⟨?_, fun i x hx => hcl0 i (Set.mem_iInter.1 hx 0)⟩,
    fun i => isClosed_iInter fun m => isClosed_closure, ?_⟩
  · -- the closed sets cover `X`
    refine isCover_iff_forall_exists.2 fun x => ?_
    by_contra hne
    have h : ∀ i, ∃ m, x ∉ closure (seq m i) := by
      intro i
      by_contra h'
      exact hne ⟨i, Set.mem_iInter.2 fun m => Classical.byContradiction fun hm => h' ⟨m, hm⟩⟩
    choose j hj using h
    have key : ∃ J, ∀ i, x ∉ seq J i := by
      refine ⟨Finset.univ.sup j, fun i hmem => ?_⟩
      have hle : seq (Finset.univ.sup j) i ⊆ seq (j i) i :=
        hanti i (Finset.le_sup (f := j) (Finset.mem_univ i))
      exact hj i (subset_closure (hle hmem))
    obtain ⟨J, hJ⟩ := key
    obtain ⟨i, hi⟩ := isCover_iff_forall_exists.1 (hopen J).1 x
    exact hJ i hi
  · -- the order is at most `n`, since each point lies in some `F j`
    intro S hS
    rw [Set.eq_empty_iff_forall_notMem]
    intro x hx
    obtain ⟨j, hjF⟩ := isCover_iff_forall_exists.1 hF.1 x
    have hxF : ∀ i ∈ S, x ∈ closure (seq j i) ∩ F j := fun i hi =>
      ⟨Set.mem_iInter.1 (Set.mem_iInter₂.1 hx i hi) j, hjF⟩
    exact (Set.eq_empty_iff_forall_notMem.1 (hord j S hS) x) (Set.mem_iInter₂.2 hxF)

end Engelking
