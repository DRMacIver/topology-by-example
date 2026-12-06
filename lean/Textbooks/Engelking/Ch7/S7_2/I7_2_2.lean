import Engelking.Glossary.Ch7
open Set Topology
namespace Engelking

universe u

/-! ### Helpers -/

private theorem isOpen_of_isFunctionallyOpen' {Y : Type u} [TopologicalSpace Y] {A : Set Y}
    (h : IsFunctionallyOpen A) : IsOpen A := by
  obtain ⟨g, hg, rfl⟩ := isFunctionallyOpen_iff_exists_real.1 h
  exact isOpen_compl_singleton.preimage hg

/-- A space with no points has covering dimension at most `n`. -/
private theorem dimLE_of_isEmpty' {Y : Type u} [TopologicalSpace Y] [IsEmpty Y] (n : ℕ) :
    DimLE (n : ℤ) Y := by
  intro k U _
  refine ⟨0, fun j => j.elim0, ?_, fun t => t.elim0, ?_⟩
  · refine ⟨?_, fun j => j.elim0⟩
    unfold IsCover
    exact Set.eq_univ_of_forall fun y => isEmptyElim y
  · intro F hF
    have hF0 : F = ∅ := Finset.eq_empty_of_forall_notMem fun j _ => j.elim0
    subst hF0
    simp only [Finset.card_empty, Nat.cast_zero] at hF
    exfalso
    omega

/-! ### Shrinking a closed subspace (from the dimension of the subspace) -/

private theorem exists_open_shrink_of_dim {X : Type u} [TopologicalSpace X] {S : Type u}
    (hX : IsNormalSpace X) {G : Set X} (hG : IsClosed G) (n : ℕ) (hdim : DimLE (n : ℤ) ↥G)
    (A : S → Set X) (hA : ∀ s, IsOpen (A s)) (hcov : G ⊆ ⋃ s, A s)
    (hfin : {s | (A s ∩ G).Nonempty}.Finite) :
    ∃ B : S → Set X, (∀ s, IsOpen (B s)) ∧ G ⊆ ⋃ s, B s ∧ (∀ s, B s ⊆ A s) ∧
      OrderLE (fun s => B s ∩ G) (n : ℤ) := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  obtain ⟨v, hvG, -, hvA⟩ := exists_subset_iUnion_closure_subset hG hA
    (fun x hx => hfin.subset fun s hs => ⟨x, hs, hx⟩) hcov
  have hurys : ∀ s, ∃ f : C(X, ℝ), EqOn f 0 (A s)ᶜ ∧ EqOn f 1 (closure (v s)) ∧
      ∀ x, f x ∈ Set.Icc (0 : ℝ) 1 := fun s =>
    exists_continuous_zero_one_of_isClosed (hA s).isClosed_compl isClosed_closure
      (Set.disjoint_left.2 fun x hx hx' => hx (hvA s hx'))
  choose f hf0 hf1 _ using hurys
  obtain ⟨W, hW⟩ : ∃ W : S → Set X, ∀ s, W s = (f s) ⁻¹' {0}ᶜ := ⟨_, fun s => rfl⟩
  have hWo : ∀ s, IsOpen (W s) := fun s => by
    rw [hW s]; exact isOpen_compl_singleton.preimage (f s).continuous
  have hWA : ∀ s, W s ⊆ A s := by
    intro s x hx
    by_contra hxA
    rw [hW s, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff] at hx
    exact hx (hf0 s hxA)
  have hWcov : G ⊆ ⋃ s, W s := by
    intro x hx
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hvG hx)
    refine Set.mem_iUnion.2 ⟨s, ?_⟩
    rw [hW s, Set.mem_preimage, Set.mem_compl_iff, Set.mem_singleton_iff,
      hf1 s (subset_closure hs)]
    norm_num
  have hPfin : {s | (W s ∩ G).Nonempty}.Finite := by
    refine hfin.subset fun s hs => ?_
    obtain ⟨x, hx1, hx2⟩ := hs
    exact ⟨x, hWA s hx1, hx2⟩
  have := hPfin.to_subtype
  obtain ⟨k, ⟨e⟩⟩ := Finite.exists_equiv_fin {s : S // s ∈ {s : S | (W s ∩ G).Nonempty}}
  obtain ⟨U', hU'⟩ : ∃ U' : Fin k → Set ↥G, ∀ j, U' j = Subtype.val ⁻¹' W (e.symm j).1 :=
    ⟨_, fun j => rfl⟩
  have hU'fo : ∀ j, IsFunctionallyOpen (U' j) := by
    intro j
    rw [isFunctionallyOpen_iff_exists_real]
    refine ⟨fun y => f (e.symm j).1 y.1, (f (e.symm j).1).continuous.comp continuous_subtypeVal, ?_⟩
    ext y
    simp [hU', hW]
  have hU'cov : IsCover U' := by
    show ⋃ j, U' j = univ
    refine Set.eq_univ_of_forall fun y => Set.mem_iUnion.2 ?_
    obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hWcov y.2)
    have hsP : s ∈ {s : S | (W s ∩ G).Nonempty} := ⟨y.1, hs, y.2⟩
    refine ⟨e ⟨s, hsP⟩, ?_⟩
    rw [hU', Equiv.symm_apply_apply]
    exact hs
  have hUfo : IsFunctionallyOpenCover U' := by
    unfold IsFunctionallyOpenCover
    exact ⟨hU'cov, hU'fo⟩
  obtain ⟨m, V, hVfo, hVref, hVord⟩ := hdim k U' hUfo
  obtain ⟨hVcov, hVfo2⟩ := hVfo
  have hVcov' : ⋃ j, V j = univ := hVcov
  have hVopen : ∀ j, IsOpen (V j) := fun j => isOpen_of_isFunctionallyOpen' (hVfo2 j)
  obtain ⟨O, hOo, hOeq⟩ : ∃ O : Fin m → Set X, (∀ j, IsOpen (O j)) ∧
      ∀ j, Subtype.val ⁻¹' O j = V j := by
    have : ∀ j, ∃ O : Set X, IsOpen O ∧ Subtype.val ⁻¹' O = V j := fun j =>
      isOpen_induced_iff.1 (hVopen j)
    choose O hO hOeq using this
    exact ⟨O, hO, hOeq⟩
  have hVref' : ∀ j, ∃ s, V j ⊆ U' s := hVref
  choose σ hσ using hVref'
  have hVτ : ∀ j, ∃ s : S, V j ⊆ Subtype.val ⁻¹' W s := fun j =>
    ⟨(e.symm (σ j)).1, by have := hσ j; rwa [hU'] at this⟩
  choose τ hVτ using hVτ
  refine ⟨fun s => (⋃ j, ⋃ (_ : τ j = s), O j) ∩ W s, ?_, ?_, ?_, ?_⟩
  · exact fun s => (isOpen_iUnion fun j => isOpen_iUnion fun _ => hOo j).inter (hWo s)
  · intro x hx
    have hxV : (⟨x, hx⟩ : ↥G) ∈ ⋃ j, V j := by rw [hVcov']; exact Set.mem_univ _
    obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hxV
    have hxO : x ∈ O j := by rw [← hOeq j] at hj; exact hj
    have hxW : x ∈ W (τ j) := hVτ j hj
    exact Set.mem_iUnion.2 ⟨τ j, Set.mem_inter
      (Set.mem_iUnion.2 ⟨j, Set.mem_iUnion.2 ⟨rfl, hxO⟩⟩) hxW⟩
  · exact fun s x hx => hWA s hx.2
  · unfold OrderLE
    intro J hJ
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    have hne : J.Nonempty := Finset.card_pos.1 (by omega)
    obtain ⟨s0, hs0⟩ := hne
    have hxG : x ∈ G := (Set.mem_iInter₂.1 hx s0 hs0).2
    have hex : ∀ s ∈ J, ∃ j, τ j = s ∧ x ∈ O j := by
      intro s hs
      have h1 := (Set.mem_iInter₂.1 hx s hs).1.1
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 h1
      obtain ⟨hτj, hxO⟩ := Set.mem_iUnion.1 hj
      exact ⟨j, hτj, hxO⟩
    choose g hgτ hgO using hex
    have hinj : Set.InjOn (fun p : {s // s ∈ J} => g p.1 p.2) (J.attach : Set {s // s ∈ J}) := by
      intro p _ q _ hpq
      apply Subtype.ext
      dsimp only at hpq
      have h2 := congrArg τ hpq
      rwa [hgτ, hgτ] at h2
    have hcard : (J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2)).card = J.card := by
      rw [Finset.card_image_of_injOn hinj, Finset.card_attach]
    have hJf : (n : ℤ) + 2 ≤ ((J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2)).card : ℤ) := by
      rw [hcard]; exact hJ
    have hmem : (⟨x, hxG⟩ : ↥G) ∈ ⋂ j ∈ J.attach.image (fun p : {s // s ∈ J} => g p.1 p.2), V j := by
      refine Set.mem_iInter₂.2 fun j hj => ?_
      obtain ⟨p, _, rfl⟩ := Finset.mem_image.1 hj
      rw [← hOeq (g p.1 p.2)]
      exact hgO p.1 p.2
    have hemp := hVord _ hJf
    rw [hemp] at hmem
    exact Set.notMem_empty _ hmem

/-! ### The transfinite construction -/

section Core

variable {X : Type u} [TopologicalSpace X] {S : Type u} {I : Type u}

/-- The inductive hypothesis-style predicate: `new` is a valid stage `α` relative to earlier stages `Seq β`
(`β < α`): an open cover inside `U`, shrinking every earlier stage, satisfying the boundary condition, and
with the required order bound on `new ∩ G α`. -/
private structure IsGood [LinearOrder I] (U : S → Set X) (G : I → Set X) (n : ℕ) (α : I)
    (Seq : I → S → Set X) (new : S → Set X) : Prop where
  isOpen : ∀ s, IsOpen (new s)
  cover : ⋃ s, new s = univ
  sub_U : ∀ s, new s ⊆ U s
  sub_prev : ∀ β, β < α → ∀ s, new s ⊆ Seq β s
  diff : ∀ β, β < α → ∀ s, Seq β s \ new s ⊆ ⋃ γ ∈ Set.Icc β α, G γ
  order : OrderLE (fun s => new s ∩ G α) (n : ℤ)

/-- The hypotheses of the main construction. -/
private structure Setup [LinearOrder I] (U : S → Set X) (G : I → Set X) (n : ℕ) : Prop where
  hU : IsOpenCover U
  closed : ∀ i, IsClosed (G i)
  lf : LocallyFiniteFamily G
  meet : ∀ i, {s | (U s ∩ G i).Nonempty}.Finite
  shrink : ∀ i (A : S → Set X), (∀ s, IsOpen (A s)) → G i ⊆ ⋃ s, A s →
    {s | (A s ∩ G i).Nonempty}.Finite →
    ∃ B : S → Set X, (∀ s, IsOpen (B s)) ∧ G i ⊆ ⋃ s, B s ∧ (∀ s, B s ⊆ A s) ∧
      OrderLE (fun s => B s ∩ G i) (n : ℤ)

open scoped Classical in
/-- The family of earlier stages, extended by `∅` at and above `α`. -/
private noncomputable def extSeq [LinearOrder I] (α : I) (prev : ∀ β, β < α → S → Set X) (β : I) :
    S → Set X :=
  if h : β < α then prev β h else fun _ => ∅

open scoped Classical in
/-- `⋂_{β<α} Seq β s`, or `U s` when there is no `β < α`. -/
private noncomputable def ustarOf [LinearOrder I] (U : S → Set X) (α : I) (Seq : I → S → Set X) (s : S) : Set X :=
  if _h : ∃ β, β < α then ⋂ β, ⋂ (_ : β < α), Seq β s else U s

omit [TopologicalSpace X] in
private theorem ustarOf_subset_of_lt [LinearOrder I] (U : S → Set X) {α β : I} (hβ : β < α)
    (Seq : I → S → Set X) (s : S) : ustarOf U α Seq s ⊆ Seq β s := by
  unfold ustarOf
  rw [dite_eq_left ⟨β, hβ⟩]
  exact Set.iInter₂_subset β hβ

omit [TopologicalSpace X] in
private theorem ustarOf_subset_U [LinearOrder I] (U : S → Set X) (α : I) (Seq : I → S → Set X)
    (hS : ∀ β, β < α → ∀ s, Seq β s ⊆ U s) (s : S) : ustarOf U α Seq s ⊆ U s := by
  unfold ustarOf
  split_ifs with h
  · obtain ⟨β, hβ⟩ := h
    exact (Set.iInter₂_subset β hβ).trans (hS β hβ s)
  · exact subset_rfl

private theorem isGood_congr [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ} (α : I)
    {Seq Seq' : I → S → Set X} (h : ∀ γ, γ < α → Seq γ = Seq' γ) (new : S → Set X) :
    IsGood U G n α Seq new ↔ IsGood U G n α Seq' new := by
  constructor
  · intro H
    exact { isOpen := H.isOpen, cover := H.cover, sub_U := H.sub_U,
            sub_prev := fun β hβ s => by rw [← h β hβ]; exact H.sub_prev β hβ s,
            diff := fun β hβ s => by rw [← h β hβ]; exact H.diff β hβ s,
            order := H.order }
  · intro H
    exact { isOpen := H.isOpen, cover := H.cover, sub_U := H.sub_U,
            sub_prev := fun β hβ s => by rw [h β hβ]; exact H.sub_prev β hβ s,
            diff := fun β hβ s => by rw [h β hβ]; exact H.diff β hβ s,
            order := H.order }

/-- Existence of the next stage, given that all earlier stages are valid. -/
private theorem exists_isGood [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (su : Setup U G n) (α : I) (Seq : I → S → Set X)
    (hInv : ∀ β, β < α → IsGood U G n β Seq (Seq β)) :
    ∃ new, IsGood U G n α Seq new := by
  classical
  obtain ⟨hUcov, hUop⟩ := su.hU
  obtain ⟨W, hW⟩ : ∃ W : S → Set X, ∀ s, W s = ustarOf U α Seq s := ⟨_, fun _ => rfl⟩
  have hWU : ∀ s, W s ⊆ U s := fun s => by
    rw [hW s]
    exact ustarOf_subset_U U α Seq (fun β hβ s => (hInv β hβ).sub_U s) s
  have hWlt : ∀ β, β < α → ∀ s, W s ⊆ Seq β s := fun β hβ s => by
    rw [hW s]
    exact ustarOf_subset_of_lt U hβ Seq s
  have hWgood : (∀ s, IsOpen (W s)) ∧ ⋃ s, W s = univ := by
    by_cases hex : ∃ β, β < α
    · obtain ⟨β0, hβ0⟩ := hex
      by_cases hmax : ∃ γ1, γ1 < α ∧ ∀ β, β < α → β ≤ γ1
      · obtain ⟨γ1, hγ1, hmax⟩ := hmax
        have hWeq : W = Seq γ1 := by
          funext s
          rw [hW s]
          unfold ustarOf
          rw [dite_eq_left ⟨β0, hβ0⟩]
          apply Set.Subset.antisymm
          · exact Set.iInter₂_subset γ1 hγ1
          · refine Set.subset_iInter₂ fun β hβ => ?_
            rcases lt_or_eq_of_le (hmax β hβ) with h | h
            · exact (hInv γ1 hγ1).sub_prev β h s
            · subst h; exact subset_rfl
        rw [hWeq]
        exact ⟨fun s => (hInv γ1 hγ1).isOpen s, (hInv γ1 hγ1).cover⟩
      · push Not at hmax
        have hloc : ∀ x : X, ∃ N : Set X, IsOpen N ∧ x ∈ N ∧
            ∃ δ, δ < α ∧ ∀ s, N ∩ Seq δ s ⊆ W s := by
          intro x
          obtain ⟨N, ⟨hNo, hxN⟩, hfin⟩ := su.lf x
          have bound : ∀ M : Set I, M.Finite → (∀ γ ∈ M, γ < α) →
              ∃ δ, δ < α ∧ ∀ γ ∈ M, γ < δ := by
            intro M hM
            induction M, hM using Set.Finite.induction_on with
            | empty => intro _; exact ⟨β0, hβ0, fun γ hγ => absurd hγ (Set.notMem_empty γ)⟩
            | @insert a M haM hMfin ih =>
              intro hall
              obtain ⟨δ, hδ, hγδ⟩ := ih (fun γ hγ => hall γ (Set.mem_insert_of_mem _ hγ))
              have ha : a < α := hall a (Set.mem_insert _ _)
              by_cases hlt : a < δ
              · refine ⟨δ, hδ, fun γ hγ => ?_⟩
                rcases Set.mem_insert_iff.1 hγ with rfl | hγ'
                · exact hlt
                · exact hγδ γ hγ'
              · push Not at hlt
                obtain ⟨β, hβα, hab⟩ := hmax a ha
                refine ⟨β, hβα, fun γ hγ => ?_⟩
                rcases Set.mem_insert_iff.1 hγ with rfl | hγ'
                · exact hab
                · exact lt_of_lt_of_le (hγδ γ hγ') (le_trans hlt hab.le)
          have hMfin : {γ | γ < α ∧ (N ∩ G γ).Nonempty}.Finite :=
            hfin.subset fun γ hγ => hγ.2
          obtain ⟨δ, hδα, hδ⟩ := bound _ hMfin (fun γ hγ => hγ.1)
          refine ⟨N, hNo, hxN, δ, hδα, fun s => ?_⟩
          rintro y ⟨hyN, hyS⟩
          rw [hW s]
          unfold ustarOf
          rw [dite_eq_left ⟨β0, hβ0⟩]
          refine Set.mem_iInter₂.2 fun β hβ => ?_
          by_cases hβδ : β ≤ δ
          · rcases lt_or_eq_of_le hβδ with h | h
            · exact (hInv δ hδα).sub_prev β h s hyS
            · rw [h]; exact hyS
          · push Not at hβδ
            by_contra hyβ
            have hdiff := (hInv β hβ).diff δ hβδ s ⟨hyS, hyβ⟩
            obtain ⟨γ, hγI, hyγ⟩ := Set.mem_iUnion₂.1 hdiff
            have hγα : γ < α := lt_of_le_of_lt hγI.2 hβ
            have hγM : γ ∈ {γ | γ < α ∧ (N ∩ G γ).Nonempty} :=
              ⟨hγα, ⟨y, hyN, hyγ⟩⟩
            exact absurd hγI.1 (not_le.2 (hδ γ hγM))
        have hWopen : ∀ s, IsOpen (W s) := by
          intro s
          rw [isOpen_iff_forall_mem_open]
          intro x hx
          obtain ⟨N, hNo, hxN, δ, hδα, hδW⟩ := hloc x
          exact ⟨N ∩ Seq δ s, hδW s, hNo.inter ((hInv δ hδα).isOpen s),
            ⟨hxN, hWlt δ hδα s hx⟩⟩
        have hWcov' : ⋃ s, W s = univ := by
          refine Set.eq_univ_of_forall fun x => ?_
          obtain ⟨N, hNo, hxN, δ, hδα, hδW⟩ := hloc x
          have hx : x ∈ ⋃ s, Seq δ s := by
            rw [(hInv δ hδα).cover]; exact Set.mem_univ x
          obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hx
          exact Set.mem_iUnion.2 ⟨s, hδW s ⟨hxN, hs⟩⟩
        exact ⟨hWopen, hWcov'⟩
    · have hWeq : W = U := by
        funext s
        rw [hW s]
        unfold ustarOf
        rw [dite_eq_right hex]
      rw [hWeq]
      exact ⟨hUop, hUcov⟩
  obtain ⟨hWopen, hWcov⟩ := hWgood
  have hmeetW : {s | (W s ∩ G α).Nonempty}.Finite := by
    refine (su.meet α).subset fun s hs => ?_
    obtain ⟨x, hx1, hx2⟩ := hs
    exact ⟨x, hWU s hx1, hx2⟩
  obtain ⟨B, hBo, hBcov, hBW, hBord⟩ :=
    su.shrink α W hWopen (fun x _ => by rw [hWcov]; exact Set.mem_univ x) hmeetW
  have hdiffopen : ∀ s, IsOpen (W s \ G α) := fun s => by
    rw [Set.sdiff_eq]; exact (hWopen s).inter (su.closed α).isOpen_compl
  refine ⟨fun s => (W s \ G α) ∪ B s, ?_⟩
  refine ⟨fun s => (hdiffopen s).union (hBo s), ?_, ?_, ?_, ?_, ?_⟩
  · refine Set.eq_univ_of_forall fun x => ?_
    by_cases hx : x ∈ G α
    · obtain ⟨s, hs⟩ := Set.mem_iUnion.1 (hBcov hx)
      exact Set.mem_iUnion.2 ⟨s, Or.inr hs⟩
    · have hxW : x ∈ ⋃ s, W s := by rw [hWcov]; exact Set.mem_univ x
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hxW
      exact Set.mem_iUnion.2 ⟨s, Or.inl ⟨hs, hx⟩⟩
  · intro s x hx
    rcases hx with h | h
    · exact hWU s h.1
    · exact hWU s (hBW s h)
  · intro β hβ s x hx
    rcases hx with h | h
    · exact hWlt β hβ s h.1
    · exact hWlt β hβ s (hBW s h)
  · intro β hβ s y hy
    obtain ⟨hyS, hynew⟩ := hy
    by_cases hyG : y ∈ G α
    · exact Set.mem_iUnion₂.2 ⟨α, ⟨hβ.le, le_rfl⟩, hyG⟩
    · have hyW : y ∉ W s := fun h => hynew (Or.inl ⟨h, hyG⟩)
      have hyW' : y ∉ ustarOf U α Seq s := by rw [← hW s]; exact hyW
      unfold ustarOf at hyW'
      rw [dite_eq_left ⟨β, hβ⟩] at hyW'
      have hex2 : ∃ β', ∃ (_ : β' < α), y ∉ Seq β' s := by
        by_contra hcon
        push Not at hcon
        exact hyW' (Set.mem_iInter₂.2 fun β' hβ' => hcon β' hβ')
      obtain ⟨β', hβ'α, hyβ'⟩ := hex2
      rcases lt_trichotomy β β' with hlt | heq | hgt
      · obtain ⟨γ, hγ, hyγ⟩ :=
          Set.mem_iUnion₂.1 ((hInv β' hβ'α).diff β hlt s ⟨hyS, hyβ'⟩)
        exact Set.mem_iUnion₂.2 ⟨γ, ⟨hγ.1, le_trans hγ.2 hβ'α.le⟩, hyγ⟩
      · subst heq
        exact absurd hyS hyβ'
      · exact absurd ((hInv β hβ).sub_prev β' hgt s hyS) hyβ'
  · have heq : (fun s => ((W s \ G α) ∪ B s) ∩ G α) = fun s => B s ∩ G α := by
      funext s
      ext x
      constructor
      · rintro ⟨(h | h), hg⟩
        · exact absurd hg h.2
        · exact ⟨h, hg⟩
      · rintro ⟨h, hg⟩
        exact ⟨Or.inr h, hg⟩
    show OrderLE (fun s => ((W s \ G α) ∪ B s) ∩ G α) (n : ℤ)
    rw [heq]
    exact hBord

end Core

section Recursion

variable {X : Type u} [TopologicalSpace X] {S : Type u} {I : Type u}

open scoped Classical in
/-- One step of the transfinite construction: the next stage, if the earlier stages are valid. -/
private noncomputable def stepFam [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (su : Setup U G n) (α : I) (prev : ∀ β, β < α → S → Set X) : S → Set X :=
  if hI : ∀ β, β < α → IsGood U G n β (extSeq α prev) (extSeq α prev β) then
    Classical.choose (exists_isGood su α (extSeq α prev) hI)
  else fun _ => ∅

/-- The whole transfinite sequence `α ↦ U_α`, defined by well-founded recursion. -/
private noncomputable def fam [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) : I → S → Set X :=
  WellFounded.fix (C := fun _ => S → Set X) hwf (fun α prev => stepFam su α prev)

private theorem fam_eq [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) (α : I) :
    fam hwf su α = stepFam su α (fun β _ => fam hwf su β) :=
  WellFounded.fix_eq _ _ _

private theorem fam_isGood [LinearOrder I] {U : S → Set X} {G : I → Set X} {n : ℕ}
    (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n) (α : I) :
    IsGood U G n α (fam hwf su) (fam hwf su α) := by
  refine hwf.induction (C := fun α => IsGood U G n α (fam hwf su) (fam hwf su α)) α ?_
  intro α ih
  have hI : ∀ β (hβ : β < α), IsGood U G n β (extSeq α (fun β _ => fam hwf su β))
      (extSeq α (fun β _ => fam hwf su β) β) := by
    intro β hβ
    have hext : extSeq α (fun β _ => fam hwf su β) β = fam hwf su β := by
      unfold extSeq
      rw [dite_eq_left hβ]
    rw [hext]
    exact (isGood_congr β (fun γ hγ => by
      unfold extSeq
      rw [dite_eq_left (hγ.trans hβ)]) _).mpr (ih β hβ)
  rw [fam_eq hwf su α]
  unfold stepFam
  rw [dite_eq_left hI]
  have hc := Classical.choose_spec (exists_isGood su α (extSeq α (fun β _ => fam hwf su β)) hI)
  exact (isGood_congr α (fun γ hγ => by
    unfold extSeq
    rw [dite_eq_left hγ]) _).mp hc

/-- The final shrinking: the stage at the top index, which is empty in `G`. -/
private theorem exists_shrink_of_setup [LinearOrder I] [OrderTop I] {U : S → Set X}
    {G : I → Set X} {n : ℕ} (hwf : WellFounded (· < · : I → I → Prop)) (su : Setup U G n)
    (hGtop : G ⊤ = ∅) (hGcov : ⋃ i, G i = univ) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  have hfin := fam_isGood hwf su ⊤
  refine ⟨fam hwf su ⊤, ?_, ?_⟩
  · unfold IsOpenShrinking IsShrinking
    exact ⟨⟨hfin.cover, fun s => hfin.sub_U s⟩, fun s => hfin.isOpen s⟩
  · unfold OrderLE
    intro J hJ
    apply Set.eq_empty_iff_forall_notMem.2
    intro x hx
    obtain ⟨γ, hxγ⟩ := Set.mem_iUnion.1
      (show x ∈ ⋃ i, G i by rw [hGcov]; exact Set.mem_univ x)
    have hγtop : γ ≠ ⊤ := by
      rintro rfl
      simp [hGtop] at hxγ
    have hγlt : γ < ⊤ := lt_top_iff_ne_top.2 hγtop
    have hemp : ⋂ s ∈ J, (fam hwf su γ s ∩ G γ) = ∅ := (fam_isGood hwf su γ).order J hJ
    have hmem : x ∈ ⋂ s ∈ J, (fam hwf su γ s ∩ G γ) := by
      refine Set.mem_iInter₂.2 fun s hs => ⟨?_, hxγ⟩
      exact hfin.sub_prev γ hγlt s (Set.mem_iInter₂.1 hx s hs)
    rw [hemp] at hmem
    exact Set.notMem_empty x hmem

omit [TopologicalSpace X] in
/-- Well-foundedness of `WithTop T` from that of `T`. -/
private theorem withTop_wellFounded {T : Type u} [LinearOrder T]
    (hT : WellFounded (· < · : T → T → Prop)) :
    WellFounded (· < · : WithTop T → WithTop T → Prop) := by
  have hcoe : ∀ t : T, Acc (· < · : WithTop T → WithTop T → Prop) (t : WithTop T) := fun t =>
    hT.induction (C := fun t => Acc (· < · : WithTop T → WithTop T → Prop) (t : WithTop T)) t
      fun t ih => Acc.intro _ fun y hy => by
        induction y using WithTop.recTopCoe with
        | top => exact absurd hy (not_top_lt)
        | coe s => exact ih s (WithTop.coe_lt_coe.1 hy)
  refine ⟨fun a => ?_⟩
  induction a using WithTop.recTopCoe with
  | top =>
    refine Acc.intro _ fun y hy => ?_
    induction y using WithTop.recTopCoe with
    | top => exact absurd hy (lt_irrefl _)
    | coe t => exact hcoe t
  | coe t => exact hcoe t

end Recursion

/-- Engelking 7.2.2. Let `U` be an open cover of a normal space `X`, and let `F` be a locally finite closed cover of `X`
each of whose members has covering dimension at most `n` and meets only finitely many of the sets `U s`. Then `U` has an
open shrinking of order at most `n`. -/
theorem exists_isOpenShrinking_orderLE_of_locallyFinite_closed_cover {X : Type u} [TopologicalSpace X]
    {S T : Type u} (hX : IsNormalSpace X) (U : S → Set X) (hU : IsOpenCover U)
    (F : T → Set X) (hF : IsClosedCover F) (hFlf : LocallyFiniteFamily F) (n : ℕ)
    (hdim : ∀ t, dim ↥(F t) ≤ ((n : ℤ) : WithTop ℤ))
    (hmeet : ∀ t, {s : S | (F t ∩ U s).Nonempty}.Finite) :
    ∃ V : S → Set X, IsOpenShrinking U V ∧ OrderLE V (n : ℤ) := by
  obtain ⟨hFcov, hFcl⟩ := hF
  let _ : LinearOrder T := IsWellOrder.linearOrder WellOrderingRel
  have hT : WellFounded (· < · : T → T → Prop) := WellOrderingRel.isWellOrder.wf
  have hW : WellFounded (· < · : WithTop T → WithTop T → Prop) := withTop_wellFounded hT
  let G : WithTop T → Set X := fun i => WithTop.recTopCoe (motive := fun _ => Set X) ∅ F i
  have hGtop : G ⊤ = ∅ := rfl
  have hGcoe : ∀ t : T, G (t : WithTop T) = F t := fun t => rfl
  have hdimDL : ∀ t, DimLE (n : ℤ) ↥(F t) := fun t => (dim_le_iff _ n).1 (hdim t)
  have hsu : Setup U G n := by
    refine ⟨hU, ?_, ?_, ?_, ?_⟩
    · intro i
      induction i using WithTop.recTopCoe with
      | top => rw [hGtop]; exact isClosed_empty
      | coe t => rw [hGcoe]; exact hFcl t
    · intro x
      obtain ⟨V, hV, hfinV⟩ := hFlf x
      refine ⟨V, hV, ?_⟩
      refine Set.Finite.subset (hfinV.image (fun t : T => (t : WithTop T))) fun i hi => ?_
      induction i using WithTop.recTopCoe with
      | top =>
        obtain ⟨y, _, hy⟩ := hi
        rw [hGtop] at hy
        exact absurd hy (Set.notMem_empty y)
      | coe t => exact ⟨t, hi, rfl⟩
    · intro i
      induction i using WithTop.recTopCoe with
      | top =>
        refine Set.Finite.subset Set.finite_empty fun s hs => ?_
        obtain ⟨y, _, hy⟩ := hs
        rw [hGtop] at hy
        exact absurd hy (Set.notMem_empty y)
      | coe t =>
        exact (hmeet t).subset fun s hs => by
          obtain ⟨y, h1, h2⟩ := hs
          exact ⟨y, h2, h1⟩
    · intro i A hA hcov hfin
      induction i using WithTop.recTopCoe with
      | top =>
        refine ⟨fun _ => ∅, fun _ => isOpen_empty, fun x hx => ?_, fun _ => Set.empty_subset _,
          ?_⟩
        · rw [hGtop] at hx
          exact absurd hx (Set.notMem_empty x)
        · unfold OrderLE
          intro J hJ
          have hne : J.Nonempty := Finset.card_pos.1 (by omega)
          obtain ⟨s0, hs0⟩ := hne
          apply Set.eq_empty_iff_forall_notMem.2
          intro x hx
          exact Set.notMem_empty x (Set.mem_iInter₂.1 hx s0 hs0).1
      | coe t => exact exists_open_shrink_of_dim hX (hFcl t) n (hdimDL t) A hA hcov hfin
  have hGcov : ⋃ i, G i = univ := by
    have hFcov' : ⋃ t, F t = univ := hFcov
    refine Set.eq_univ_of_forall fun x => ?_
    have hx : x ∈ ⋃ t, F t := by rw [hFcov']; exact Set.mem_univ x
    obtain ⟨t, ht⟩ := Set.mem_iUnion.1 hx
    exact Set.mem_iUnion.2 ⟨(t : WithTop T), by rw [hGcoe]; exact ht⟩
  exact exists_shrink_of_setup hW hsu hGtop hGcov

end Engelking
