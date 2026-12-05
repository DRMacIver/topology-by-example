import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_3.I8_3_6
open Set Topology
namespace Engelking

universe u

section Helpers

/-- Bridge (auxiliary, copied from 8.3.6 where it is private): Engelking completeness of a uniformity `𝒰`
on `X` is Mathlib's `CompleteSpace` for the uniform space it generates. -/
private theorem cu_iff_aux {X : Type u} [UniformSpace X] {U : Set (Set (X × X))}
    (hU : IsUniformity U) (hUe : uniformity X = hU.filterBasis.filter)
    (hTop : ∀ F : Set X, IsUniformClosed U F ↔ IsClosed F) :
    IsCompleteUniform U ↔ CompleteSpace X := by
  have hmemU : ∀ V ∈ U, V ∈ uniformity X := fun V hV => by
    rw [hUe]; exact (hU.mem_filter_iff).2 ⟨V, hV, subset_rfl⟩
  have hsmall : ∀ s ∈ uniformity X, ∃ V ∈ U, V ⊆ s := fun s hs => by
    rw [hUe] at hs; exact (hU.mem_filter_iff).1 hs
  constructor
  · intro h
    unfold IsCompleteUniform at h
    constructor
    intro f hf
    obtain ⟨hne, hcau⟩ := cauchy_iff.1 hf
    have := hne
    obtain ⟨𝓕, h𝓕⟩ : ∃ 𝓕 : Set (Set X), ∀ F, F ∈ 𝓕 ↔ ∃ A ∈ f, F = closure A :=
      ⟨{F | ∃ A ∈ f, F = closure A}, fun F => Iff.rfl⟩
    have hcl : ∀ F ∈ 𝓕, IsUniformClosed U F := by
      intro F hF
      obtain ⟨A, -, rfl⟩ := (h𝓕 F).1 hF
      exact (hTop _).2 isClosed_closure
    have hfip : FiniteIntersectionPropertySet 𝓕 := by
      unfold FiniteIntersectionPropertySet FiniteIntersectionProperty
      have hex : ∀ i : 𝓕, ∃ A, A ∈ f ∧ (i : Set X) = closure A := fun i => by
        obtain ⟨A, hA, hi⟩ := (h𝓕 _).1 i.2
        exact ⟨A, hA, hi⟩
      choose g hgf hgi using hex
      refine ⟨⟨⟨closure univ, (h𝓕 _).2 ⟨univ, Filter.univ_mem, rfl⟩⟩⟩, fun T _ => ?_⟩
      have hB : (⋂ i ∈ T, g i) ∈ f := (Filter.biInter_finset_mem T).2 fun i _ => hgf i
      obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hB
      refine ⟨x, ?_⟩
      simp only [Set.mem_iInter₂] at hx ⊢
      intro i hi
      rw [hgi i]
      exact subset_closure (hx i hi)
    have harb : ContainsArbitrarilySmallSets U 𝓕 := by
      intro V hV
      obtain ⟨W, ⟨hWu, hWc⟩, hWV⟩ := uniformity_hasBasis_closed.mem_iff.1 (hmemU V hV)
      obtain ⟨t, ht, htW⟩ := hcau W hWu
      refine ⟨closure t, (h𝓕 _).2 ⟨t, ht, rfl⟩, ?_⟩
      show closure t ×ˢ closure t ⊆ V
      calc closure t ×ˢ closure t = closure (t ×ˢ t) := closure_prod_eq.symm
        _ ⊆ W := closure_minimal htW hWc
        _ ⊆ V := hWV
    obtain ⟨x, hx⟩ := h 𝓕 hcl hfip harb
    refine ⟨x, le_nhds_of_cauchy_adhp hf (clusterPt_iff_forall_mem_closure.2 fun A hA => ?_)⟩
    exact Set.mem_sInter.1 hx (closure A) ((h𝓕 _).2 ⟨A, hA, rfl⟩)
  · intro hc
    unfold IsCompleteUniform
    intro 𝓕 hcl hfip harb
    classical
    unfold FiniteIntersectionPropertySet FiniteIntersectionProperty at hfip
    obtain ⟨⟨F0⟩, hT⟩ := hfip
    obtain ⟨x0, -⟩ := hT {F0} (Finset.singleton_nonempty F0)
    have : Nonempty X := ⟨x0⟩
    have hfin : ∀ t : Set (Set X), t ⊆ 𝓕 → t.Finite → (⋂₀ t).Nonempty := by
      intro t hts htf
      rcases t.eq_empty_or_nonempty with rfl | htne
      · simp
      · obtain ⟨A0, hA0⟩ := htne
        have hS : (htf.toFinset.subtype (· ∈ 𝓕)).Nonempty :=
          ⟨⟨A0, hts hA0⟩, Finset.mem_subtype.2 (htf.mem_toFinset.2 hA0)⟩
        obtain ⟨x, hx⟩ := hT _ hS
        simp only [Set.mem_iInter₂] at hx
        exact ⟨x, Set.mem_sInter.2 fun A hA => hx ⟨A, hts hA⟩ (Finset.mem_subtype.2 (htf.mem_toFinset.2 hA))⟩
    have : (Filter.generate 𝓕).NeBot := Filter.generate_neBot_iff.2 hfin
    have hcauchy : Cauchy (Filter.generate 𝓕) := by
      refine cauchy_iff.2 ⟨inferInstance, fun s hs => ?_⟩
      obtain ⟨V, hV, hVs⟩ := hsmall s hs
      obtain ⟨F, hF, hFV⟩ := harb V hV
      exact ⟨F, Filter.mem_generate_of_mem hF, (show F ×ˢ F ⊆ V from hFV).trans hVs⟩
    obtain ⟨x, hx⟩ := CompleteSpace.complete hcauchy
    have htend : Filter.Tendsto (id : X → X) (Filter.generate 𝓕) (𝓝 x) := by
      rw [Filter.Tendsto, Filter.map_id]; exact hx
    refine ⟨x, Set.mem_sInter.2 fun F hF => ?_⟩
    exact IsClosed.mem_of_tendsto ((hTop F).1 (hcl F hF)) htend
      (Filter.eventually_mem_set.2 (Filter.mem_generate_of_mem hF))

/-- Bridge (auxiliary): Engelking completeness of `(X, 𝒰)` is Mathlib's `CompleteSpace` for `hU.uniformSpace`. -/
private theorem cu_iff_completeSpace {X : Type u} {U : Set (Set (X × X))} (hU : IsUniformity U) :
    IsCompleteUniform U ↔ @CompleteSpace X hU.uniformSpace :=
  @cu_iff_aux X hU.uniformSpace U hU hU.uniformity_eq (fun _ => isUniformClosed_iff_isClosed hU)

/-- Auxiliary: the uniform space on `ULift ℕ` used in the counterexample. -/
private abbrev UN : Type u := ULift.{u, 0} ℕ

/-- Auxiliary entourage: pairs of distinct points both beyond `N`, together with the diagonal. -/
private def tailEntourage (N : ℕ) : Set (UN.{u} × UN.{u}) :=
  {p | (N ≤ p.1.down ∧ N ≤ p.2.down) ∨ p.1 = p.2}

/-- Auxiliary uniformity on `UN`: all diagonal entourages containing some `tailEntourage N`. -/
private def tailUniformity : Set (Set (UN.{u} × UN.{u})) :=
  {V | IsDiagEntourage V ∧ ∃ N, tailEntourage N ⊆ V}

private theorem isDiagEntourage_tail (N : ℕ) : IsDiagEntourage (tailEntourage.{u} N) := by
  refine ⟨fun p hp => Or.inr hp, ?_⟩
  ext ⟨a, b⟩
  simp only [SetRel.inv, Set.mem_preimage, tailEntourage, Set.mem_ofPred_eq, Prod.swap]
  constructor
  · rintro (h | h)
    · exact Or.inl ⟨h.2, h.1⟩
    · exact Or.inr h.symm
  · rintro (h | h)
    · exact Or.inl ⟨h.2, h.1⟩
    · exact Or.inr h.symm

private theorem tailEntourage_anti {N M : ℕ} (h : N ≤ M) : tailEntourage.{u} M ⊆ tailEntourage N := by
  rintro ⟨a, b⟩ (⟨h1, h2⟩ | h')
  · exact Or.inl ⟨le_trans h h1, le_trans h h2⟩
  · exact Or.inr h'

private theorem tail_comp (N : ℕ) :
    SetRel.comp (tailEntourage.{u} N) (tailEntourage.{u} N) ⊆ tailEntourage.{u} N := by
  rintro ⟨a, c⟩ ⟨b, hab, hbc⟩
  by_cases hab' : a = b
  · subst hab'
    exact hbc
  by_cases hbc' : b = c
  · subst hbc'
    exact hab
  rcases hab with ⟨h1, _⟩ | h
  · rcases hbc with ⟨_, h4⟩ | h
    · exact Or.inl ⟨h1, h4⟩
    · exact absurd h hbc'
  · exact absurd h hab'

private theorem isUniformity_tail : IsUniformity (tailUniformity.{u}) where
  nonempty := ⟨tailEntourage 0, isDiagEntourage_tail 0, 0, subset_rfl⟩
  diag := fun _ hV => hV.1
  up := fun _ hV _ hW hVW => ⟨hW, by
    obtain ⟨_, N, hN⟩ := hV
    exact ⟨N, hN.trans hVW⟩⟩
  inter := fun V₁ hV₁ V₂ hV₂ => by
    obtain ⟨hd₁, N₁, h₁⟩ := hV₁
    obtain ⟨hd₂, N₂, h₂⟩ := hV₂
    refine ⟨hd₁.inter hd₂, max N₁ N₂, subset_inter ?_ ?_⟩
    · exact (tailEntourage_anti (le_max_left N₁ N₂)).trans h₁
    · exact (tailEntourage_anti (le_max_right N₁ N₂)).trans h₂
  comp := fun V hV => by
    obtain ⟨_, N, hN⟩ := hV
    exact ⟨tailEntourage N, ⟨isDiagEntourage_tail N, N, subset_rfl⟩, (tail_comp N).trans hN⟩
  sInter_eq := by
    apply Subset.antisymm
    · intro p hp
      by_contra hne
      have hmem : tailEntourage.{u} (p.1.down + p.2.down + 1) ∈ tailUniformity.{u} :=
        ⟨isDiagEntourage_tail _, _, subset_rfl⟩
      rcases Set.mem_sInter.1 hp _ hmem with ⟨h1, _⟩ | h
      · have h2 : p.1.down + p.2.down + 1 ≤ p.1.down := h1
        omega
      · exact hne h
    · intro p hp V hV
      exact hV.1.1 hp

private theorem fip_pair {X : Type u} {𝓕 : Set (Set X)} (hfip : FiniteIntersectionPropertySet 𝓕)
    {A B : Set X} (hA : A ∈ 𝓕) (hB : B ∈ 𝓕) : (A ∩ B).Nonempty := by
  classical
  obtain ⟨_, hT⟩ := hfip
  obtain ⟨x, hx⟩ := hT {⟨A, hA⟩, ⟨B, hB⟩} (Finset.insert_nonempty _ _)
  exact ⟨x, Set.mem_iInter₂.1 hx ⟨A, hA⟩ (Finset.mem_insert_self _ _),
    Set.mem_iInter₂.1 hx ⟨B, hB⟩ (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))⟩

/-- The discrete uniformity is complete (for any set). -/
private theorem isCompleteUniform_discrete (X : Type u) : IsCompleteUniform (discreteUniformity X) := by
  intro 𝓕 _ hfip harb
  obtain ⟨F, hF, hsub⟩ := harb SetRel.id (isDiagEntourage_id X)
  obtain ⟨x, hx⟩ := fip_pair hfip hF hF
  refine ⟨x, Set.mem_sInter.2 fun G hG => ?_⟩
  obtain ⟨y, hyF, hyG⟩ := fip_pair hfip hF hG
  have hxy : x = y := hsub (Set.mk_mem_prod hx.1 hyF)
  rw [hxy]
  exact hyG

/-- The uniformity `tailUniformity` is not complete. -/
private theorem not_isCompleteUniform_tail : ¬ IsCompleteUniform (tailUniformity.{u}) := by
  intro h
  have hcl : ∀ F : Set UN.{u}, IsUniformClosed tailUniformity F := by
    intro F x hx
    refine ⟨tailEntourage (x.down + 1), ⟨isDiagEntourage_tail _, _, subset_rfl⟩, ?_⟩
    intro y hy
    have hy' : (x, y) ∈ tailEntourage.{u} (x.down + 1) := hy
    rcases hy' with ⟨h1, _⟩ | h
    · exact absurd h1 (Nat.not_succ_le_self _)
    · have hxy : x = y := h
      subst hxy
      exact hx
  have hfip : FiniteIntersectionPropertySet
      (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) := by
    choose g hg using fun s : (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) => s.2
    refine ⟨⟨⟨{q : UN.{u} | 0 ≤ q.down}, 0, rfl⟩⟩, fun T _ => ?_⟩
    refine ⟨ULift.up (T.sup fun s => g s), Set.mem_iInter₂.2 fun s hs => ?_⟩
    have h1 : g s ≤ T.sup fun s => g s := Finset.le_sup (f := fun s => g s) hs
    have hgs : ({q : UN.{u} | g s ≤ q.down} : Set UN.{u}) = (s : Set UN.{u}) := hg s
    show _ ∈ (s : Set UN.{u})
    rw [← hgs]
    exact h1
  have harb : ContainsArbitrarilySmallSets tailUniformity
      (Set.range fun n : ℕ => {q : UN.{u} | n ≤ q.down}) := by
    rintro V ⟨_, N, hN⟩
    refine ⟨{q : UN.{u} | N ≤ q.down}, ⟨N, rfl⟩, ?_⟩
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    exact hN (Or.inl ⟨ha, hb⟩)
  obtain ⟨p, hp⟩ := h _ (fun F _ => hcl F) hfip harb
  have h3 := Set.mem_sInter.1 hp _ (Set.mem_range_self (p.down + 1))
  have h2 : p.down + 1 ≤ p.down := h3
  omega

end Helpers

/-- Engelking 8.3.D.complete-invariant. Completeness is a uniform invariant: if two uniform spaces are
uniformly isomorphic, then one of them is complete if and only if the other is. -/
theorem isCompleteUniform_iff_of_uniformlyIsomorphic {X Y : Type u} {U : Set (Set (X × X))}
    {V : Set (Set (Y × Y))} (hU : IsUniformity U) (hV : IsUniformity V)
    (hUV : UniformlyIsomorphic U V) :
    IsCompleteUniform U ↔ IsCompleteUniform V := by
  obtain ⟨f, g, hgf, hfg, hf, hg⟩ := hUV
  rw [cu_iff_completeSpace hU, cu_iff_completeSpace hV]
  have hf' : @UniformContinuous X Y hU.uniformSpace hV.uniformSpace f :=
    (isUniformlyContinuous_iff hU hV).1 hf
  have hg' : @UniformContinuous Y X hV.uniformSpace hU.uniformSpace g :=
    (isUniformlyContinuous_iff hV hU).1 hg
  let := hU.uniformSpace
  let := hV.uniformSpace
  let e : X ≃ᵤ Y :=
    { toEquiv := ⟨f, g, hgf, hfg⟩
      uniformContinuous_toFun := hf'
      uniformContinuous_invFun := hg' }
  exact UniformEquiv.completeSpace_iff e

/-- Engelking 8.3.D.complete-invariant. Completeness is not an invariant of uniformly continuous mappings:
there is a uniformly continuous map from a complete uniform space to a uniform space that is not complete. -/
theorem exists_isUniformlyContinuous_complete_source_not_complete_target :
    ∃ (X Y : Type u) (U : Set (Set (X × X))) (V : Set (Set (Y × Y))) (f : X → Y),
      IsUniformity U ∧ IsUniformity V ∧ IsCompleteUniform U ∧ ¬ IsCompleteUniform V ∧
        IsUniformlyContinuous U V f := by
  refine ⟨UN.{u}, UN.{u}, discreteUniformity UN.{u}, tailUniformity.{u}, id,
    isUniformity_discreteUniformity _, isUniformity_tail, isCompleteUniform_discrete _,
    not_isCompleteUniform_tail, ?_⟩
  intro W hW
  refine ⟨SetRel.id, isDiagEntourage_id _, ?_⟩
  intro x x' hxx
  have hxx' : x = x' := hxx
  subst hxx'
  exact hW.1.1 rfl

end Engelking
