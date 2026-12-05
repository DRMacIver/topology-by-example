import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_2.I3_2_1
import Engelking.Ch3.S3_2.I3_2_2
import Engelking.Ch3.S3_2.I3_2_3
import Engelking.Ch3.S3_2.I3_2_4
import Engelking.Ch3.S3_2.I3_2_10
import Engelking.Ch3.S3_2.I3_2_11
import Engelking.Ch3.S3_2.I3_2_13
import Engelking.Ch3.S3_2.I3_2_14
import Engelking.Ch3.S3_2.I3_2_15
import Engelking.Ch3.S3_2.I3_2_17
import Engelking.Ch3.S3_2.I3_2_21
open Set Topology
namespace Engelking

universe u v

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of the sum theorem: a topological
sum of a family of nonempty spaces is quasi-compact if and only if every summand is quasi-compact
and the index set is finite. No separation axiom is assumed. -/
theorem compactSpace_sigma_iff_of_nonempty {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (_hne : ∀ s, Nonempty (X s)) :
    CompactSpace (Σ s, X s) ↔ (∀ s, CompactSpace (X s)) ∧ Finite S := by
  constructor
  · intro h
    have hcomp : ∀ s, CompactSpace (X s) := fun s =>
      (Topology.IsClosedEmbedding.sigmaMk (i := s)).compactSpace
    refine ⟨hcomp, ?_⟩
    -- Cover the sum by the open summands; a finite subcover meets every summand.
    obtain ⟨t, ht⟩ := (isCompact_univ (X := Σ s, X s)).elim_finite_subcover
      (fun s : S => Set.range (Sigma.mk s)) (fun s => isOpen_range_sigmaMk)
      (fun x _ => Set.mem_iUnion.2 ⟨x.1, ⟨x.2, rfl⟩⟩)
    have hsub : (Set.univ : Set S) ⊆ (t : Set S) := by
      intro s _
      obtain ⟨s', hs', hx⟩ := Set.mem_iUnion₂.1 (ht (Set.mem_univ ⟨s, (_hne s).some⟩))
      obtain ⟨x, hx⟩ := hx
      have hss : s' = s := congrArg Sigma.fst hx
      rw [← hss]
      exact hs'
    exact Set.finite_univ_iff.1 ((Finset.finite_toSet t).subset hsub)
  · rintro ⟨hc, hf⟩
    infer_instance

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of the Cartesian product theorem:
a Cartesian product of a family of nonempty spaces is quasi-compact if and only if every factor is
quasi-compact. No separation axiom is assumed. -/
theorem compactSpace_pi_iff_of_nonempty {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)] (_hne : ∀ s, Nonempty (X s)) :
    CompactSpace (∀ s, X s) ↔ ∀ s, CompactSpace (X s) := by
  have : ∀ s, Nonempty (X s) := _hne
  constructor
  · intro h s
    have hsurj : Function.Surjective (fun f : ∀ s, X s => f s) := Function.surjective_eval s
    have h1 := isCompact_range (f := fun f : ∀ s, X s => f s) (continuous_apply s)
    exact isCompact_univ_iff.1 (hsurj.range_eq ▸ h1)
  · intro h
    infer_instance

/-- Auxiliary induction over a finite set `F` of coordinates: families of compact sets which are
singletons outside `F` can be enlarged to open sets inside any open `V` containing their product.
The induction peels off one coordinate at a time with the generalized tube lemma. -/
private theorem wallace_aux {S : Type u} {X : S → Type v} [∀ s, TopologicalSpace (X s)]
    (p : ∀ s, X s) (F : Finset S) :
    ∀ (B : ∀ s, Set (X s)), (∀ s, IsCompact (B s)) → (∀ s, s ∉ F → B s = {p s}) →
      ∀ V : Set (∀ s, X s), IsOpen V → Set.pi univ B ⊆ V →
      ∃ U : ∀ s, Set (X s), (∀ s, IsOpen (U s)) ∧ {s | U s ≠ univ}.Finite ∧
        (∀ s, B s ⊆ U s) ∧ Set.pi univ U ⊆ V := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    intro B _ hsing V hV hBV
    have hsing' : ∀ s, B s = {p s} := fun s => hsing s (by simp)
    have hp : p ∈ V := hBV (fun s _ => by rw [hsing' s]; exact Set.mem_singleton _)
    obtain ⟨I, u, hIu, hIV⟩ := (isOpen_pi_iff.1 hV) p hp
    refine ⟨fun s => if s ∈ I then u s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      by_cases hs : s ∈ I
      · simp only [hs, ↓reduceIte]; exact (hIu s hs).1
      · simp only [hs, ↓reduceIte]; exact isOpen_univ
    · refine I.finite_toSet.subset ?_
      intro s hs
      by_contra hsI
      apply hs
      have hsI' : s ∉ I := by simpa using hsI
      simp only [hsI', ↓reduceIte]
    · intro s
      dsimp only
      rw [hsing' s]
      by_cases hs : s ∈ I
      · simp only [hs, ↓reduceIte]; exact Set.singleton_subset_iff.2 (hIu s hs).2
      · simp only [hs, ↓reduceIte]; exact Set.subset_univ _
    · intro f hf
      apply hIV
      intro s hs
      have h1 := hf s (Set.mem_univ s)
      dsimp only at h1
      simp only [(Finset.mem_coe.1 hs), ↓reduceIte] at h1; exact h1
  | insert a F ha ih =>
    intro B hB hsing V hV hBV
    obtain ⟨Br, hBrdef⟩ : ∃ Br : ∀ s, Set (X s), Br = Function.update B a ({p a} : Set (X a)) :=
      ⟨_, rfl⟩
    have hBra : Br a = {p a} := by rw [hBrdef]; simp
    have hBrne : ∀ s, s ≠ a → Br s = B s := by
      intro s h; rw [hBrdef]; simp [h]
    have hBrc : ∀ s, IsCompact (Br s) := by
      intro s
      by_cases h : s = a
      · rw [h, hBra]; exact isCompact_singleton
      · rw [hBrne s h]; exact hB s
    have hsingBr : ∀ s, s ∉ F → Br s = {p s} := by
      intro s hs
      by_cases h : s = a
      · rw [h, hBra]
      · rw [hBrne s h]
        apply hsing s
        simp [h, hs]
    have hcont : Continuous (fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) :=
      (continuous_update a).comp continuous_swap
    have hn : IsOpen ((fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) ⁻¹' V) :=
      hV.preimage hcont
    have hsub1 : (B a) ×ˢ (Set.pi univ Br) ⊆
        (fun q : X a × (∀ s, X s) => Function.update q.2 a q.1) ⁻¹' V := by
      rintro ⟨x, f⟩ ⟨hx, hf⟩
      apply hBV
      intro s _
      dsimp only
      by_cases h : s = a
      · subst h
        simpa using hx
      · rw [Function.update_of_ne h]
        have h2 := hf s (Set.mem_univ s)
        rwa [hBrne s h] at h2
    obtain ⟨u, v, hu, hv, hBau, hLv, huv⟩ :=
      generalized_tube_lemma (hB a) (isCompact_univ_pi hBrc) hn hsub1
    obtain ⟨U'', hU''o, hU''fin, hU''B, hU''v⟩ := ih Br hBrc hsingBr v hv hLv
    have hUne : ∀ s, s ≠ a → Function.update U'' a u s = U'' s := by
      intro s h; simp [h]
    have hpa : p a ∈ U'' a := hU''B a (by rw [hBra]; exact Set.mem_singleton _)
    refine ⟨Function.update U'' a u, ?_, ?_, ?_, ?_⟩
    · intro s
      by_cases h : s = a
      · rw [h]; simpa using hu
      · rw [hUne s h]; exact hU''o s
    · refine (hU''fin.insert a).subset ?_
      intro s hs
      by_cases h : s = a
      · rw [h]; exact Set.mem_insert _ _
      · have hs' : Function.update U'' a u s ≠ univ := hs
        rw [hUne s h] at hs'
        exact Or.inr hs'
    · intro s
      by_cases h : s = a
      · rw [h]; simpa using hBau
      · have h2 := hU''B s
        rw [hBrne s h] at h2
        rw [hUne s h]
        exact h2
    · intro f hf
      have hg : Function.update f a (p a) ∈ Set.pi univ U'' := by
        intro s _
        by_cases h : s = a
        · rw [h]; simpa using hpa
        · rw [Function.update_of_ne h]
          have h2 := hf s (Set.mem_univ s)
          rw [hUne s h] at h2
          exact h2
      have hgv : Function.update f a (p a) ∈ v := hU''v hg
      have hfa : f a ∈ u := by
        have h3 := hf a (Set.mem_univ a)
        simpa using h3
      have key : Function.update (Function.update f a (p a)) a (f a) ∈ V :=
        huv (show (f a, Function.update f a (p a)) ∈ u ×ˢ v from ⟨hfa, hgv⟩)
      have hfeq : Function.update (Function.update f a (p a)) a (f a) = f := by
        rw [Function.update_idem, Function.update_eq_self]
      rw [hfeq] at key
      exact key

/-- Engelking 3.2.D.quasi-compact. The quasi-compact counterpart of Wallace's theorem: if each `A s`
is a quasi-compact subset of `X s` and `W` is an open subset of the product containing `∏ A s`,
then there are open sets `U s ⊆ X s`, differing from the whole space for only finitely many
indices, with `∏ A s ⊆ ∏ U s ⊆ W`. No separation axiom is assumed. -/
theorem exists_open_pi_between_of_isCompact_subsets {S : Type u} {X : S → Type v}
    [∀ s, TopologicalSpace (X s)]
    (A : ∀ s, Set (X s)) (hA : ∀ s, IsCompact (A s))
    (W : Set (∀ s, X s)) (hW : IsOpen W) (hAW : Set.pi univ A ⊆ W) :
    ∃ U : ∀ s, Set (X s),
      (∀ s, IsOpen (U s)) ∧
      Set.Finite {s : S | U s ≠ univ} ∧
      Set.pi univ A ⊆ Set.pi univ U ∧
      Set.pi univ U ⊆ W := by
  classical
  by_cases hne : ∀ s, (A s).Nonempty
  · choose p hp using hne
    -- Cover the compact set `∏ A s` by basic open cylinders contained in `W`.
    have hcov : ∀ y : ↥(Set.pi univ A), ∃ (I : Finset S) (u : ∀ s, Set (X s)),
        (∀ s, s ∈ I → IsOpen (u s) ∧ (y : ∀ s, X s) s ∈ u s) ∧ (I : Set S).pi u ⊆ W := by
      rintro ⟨y, hy⟩
      exact isOpen_pi_iff.1 hW y (hAW hy)
    choose I u hIu hIW using hcov
    have hUo : ∀ y : ↥(Set.pi univ A), IsOpen ((I y : Set S).pi (u y)) := fun y =>
      isOpen_set_pi (I y).finite_toSet (fun s hs => (hIu y s hs).1)
    have hcover : Set.pi univ A ⊆ ⋃ y : ↥(Set.pi univ A), (I y : Set S).pi (u y) := by
      intro x hx
      rw [Set.mem_iUnion]
      exact ⟨⟨x, hx⟩, fun s hs => (hIu ⟨x, hx⟩ s hs).2⟩
    obtain ⟨t, ht⟩ := (isCompact_univ_pi hA).elim_finite_subcover _ hUo hcover
    obtain ⟨F, hF⟩ : ∃ F : Finset S, F = t.biUnion I := ⟨_, rfl⟩
    obtain ⟨M, hM⟩ : ∃ M : Set (∀ s, X s), M = ⋃ y ∈ t, (I y : Set S).pi (u y) := ⟨_, rfl⟩
    have hMo : IsOpen M := by
      rw [hM]
      exact isOpen_biUnion (s := (t : Set ↥(Set.pi univ A))) (fun y _ => hUo y)
    have hMW : M ⊆ W := by
      rw [hM]
      exact Set.iUnion₂_subset fun y _ => hIW y
    have hAM : Set.pi univ A ⊆ M := by
      intro x hx
      obtain ⟨y, hy, hxy⟩ := Set.mem_iUnion₂.1 (ht hx)
      rw [hM]
      exact Set.mem_iUnion₂.2 ⟨y, hy, hxy⟩
    -- Membership in `M` depends only on the coordinates in `F`.
    have hcyl : ∀ f g : (∀ s, X s), (∀ s ∈ F, f s = g s) → f ∈ M → g ∈ M := by
      intro f g hfg hf
      rw [hM] at hf ⊢
      obtain ⟨y, hy, hfy⟩ := Set.mem_iUnion₂.1 hf
      refine Set.mem_iUnion₂.2 ⟨y, hy, fun s hs => ?_⟩
      have hsF : s ∈ F := by
        rw [hF]
        exact Finset.mem_biUnion.2 ⟨y, hy, Finset.mem_coe.1 hs⟩
      rw [← hfg s hsF]
      exact hfy s hs
    obtain ⟨A', hA'⟩ : ∃ A' : ∀ s, Set (X s), A' = fun s => if s ∈ F then A s else {p s} :=
      ⟨_, rfl⟩
    have hA'c : ∀ s, IsCompact (A' s) := by
      intro s
      rw [hA']
      dsimp only
      split_ifs
      · exact hA s
      · exact isCompact_singleton
    have hA'sing : ∀ s, s ∉ F → A' s = {p s} := by
      intro s hs
      rw [hA']
      dsimp only
      simp only [hs, ↓reduceIte]
    have hA'eq : ∀ s, s ∈ F → A' s = A s := by
      intro s hs
      rw [hA']
      dsimp only
      simp only [hs, ↓reduceIte]
    have hpiA'M : Set.pi univ A' ⊆ M := by
      intro f hf
      have hy : (fun s => if s ∈ F then f s else p s) ∈ Set.pi univ A := by
        intro s _
        by_cases hs : s ∈ F
        · simp only [hs, ↓reduceIte]
          have h1 := hf s (Set.mem_univ s)
          rw [hA'eq s hs] at h1
          exact h1
        · simp only [hs, ↓reduceIte]
          exact hp s
      exact hcyl _ f (fun s hs => by simp [hs]) (hAM hy)
    obtain ⟨U, hUo', hUfin, hUA', hUM⟩ := wallace_aux p F A' hA'c hA'sing M hMo hpiA'M
    refine ⟨fun s => if s ∈ F then U s else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs
      · exact hUo' s
      · exact isOpen_univ
    · refine hUfin.subset ?_
      intro s hs
      have hs' : (if s ∈ F then U s else univ) ≠ univ := hs
      by_cases hsF : s ∈ F
      · simpa [hsF] using hs'
      · exact absurd (by simp [hsF]) hs'
    · intro f hf s _
      have h1 := hf s (Set.mem_univ s)
      by_cases hsF : s ∈ F
      · simp only [hsF, ↓reduceIte]
        have h2 := hUA' s
        rw [hA'eq s hsF] at h2
        exact h2 h1
      · simp only [hsF, ↓reduceIte]; exact Set.mem_univ _
    · intro f hf
      apply hMW
      have hgU : (fun s => if s ∈ F then f s else p s) ∈ Set.pi univ U := by
        intro s _
        dsimp only
        by_cases hsF : s ∈ F
        · have h1 := hf s (Set.mem_univ s)
          dsimp only at h1
          simp only [hsF, ↓reduceIte] at h1
          simp only [hsF, ↓reduceIte]
          exact h1
        · simp only [hsF, ↓reduceIte]
          exact hUA' s (by rw [hA'sing s hsF]; exact Set.mem_singleton _)
      exact hcyl _ f (fun s hs => by simp [hs]) (hUM hgU)
  · obtain ⟨s0, hs0⟩ := not_forall.1 hne
    have hA0 : A s0 = ∅ := Set.not_nonempty_iff_eq_empty.1 hs0
    refine ⟨fun s => if s = s0 then ∅ else univ, ?_, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs
      · exact isOpen_empty
      · exact isOpen_univ
    · refine (Set.finite_singleton s0).subset ?_
      intro s hs
      have hs' : (if s = s0 then (∅ : Set (X s)) else univ) ≠ univ := hs
      rw [Set.mem_singleton_iff]
      by_contra h
      exact hs' (by simp [h])
    · intro f hf
      have h1 := hf s0 (Set.mem_univ s0)
      simp [hA0] at h1
    · intro f hf
      have h1 := hf s0 (Set.mem_univ s0)
      simp at h1

/-- Engelking 3.2.D.quasi-compact (cited, not proved here; Unnamed, introduced in the book by
"One proves, however"). The limit of an inverse system of nonempty quasi-compact `T₀`-spaces is
quasi-compact and nonempty, provided that all bonding mappings are closed. -/
def Cited.compactSpace_limit_of_closed_bonding : Prop :=
  ∀ (Idx : Type v) [Preorder Idx] (X : Idx → Type u) [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X),
    (∀ σ, Nonempty (X σ)) → (∀ σ, CompactSpace (X σ)) → (∀ σ, T0Space (X σ)) →
    (∀ σ ρ, ρ ≤ σ → IsClosedMap (S.bond σ ρ)) →
    Nonempty S.Limit ∧ CompactSpace S.Limit

end Engelking
