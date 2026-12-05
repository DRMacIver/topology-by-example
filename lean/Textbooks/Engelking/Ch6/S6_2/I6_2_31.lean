import Engelking.Glossary.Ch6
import Engelking.Ch3.S3_6.I3_6_18
import Engelking.Ch3.S3_6.I3_6_19
open Set Topology
namespace Engelking

universe u

/-! Helpers (all private). Throughout, `βN = StoneCech ℕ`, `N` is the image of `stoneCechUnit`, and
`betaNMinusN` is the remainder `βN ∖ N`. -/

/-- The closure of the image of `A ⊆ ℕ` in `βN` is open: it is the preimage of `true` under the extension of the
indicator function of `A` (the same device as in 3.6.18). -/
private theorem isOpen_closure_image_nat (A : Set ℕ) : IsOpen (closure (stoneCechUnit '' A)) := by
  classical
  let χ : ℕ → Bool := fun m => decide (m ∈ A)
  let f : StoneCech ℕ → Bool := stoneCechExtend (continuous_of_discreteTopology : Continuous χ)
  have hf : ∀ m, f (stoneCechUnit m) = χ m := fun m => stoneCechExtend_stoneCechUnit _ m
  have hcont : Continuous f := continuous_stoneCechExtend _
  have hopen : IsOpen (f ⁻¹' {true}) := (isOpen_discrete ({true} : Set Bool)).preimage hcont
  have key : closure (stoneCechUnit '' A) = f ⁻¹' {true} := by
    apply Set.Subset.antisymm
    · apply closure_minimal
      · rintro _ ⟨m, hm, rfl⟩
        simp only [Set.mem_preimage, Set.mem_singleton_iff, hf]
        simp [χ, hm]
      · exact isClosed_singleton.preimage hcont
    · intro p hp
      have hp' : f p = true := hp
      rw [mem_closure_iff]
      intro o ho hpo
      obtain ⟨m, hm⟩ := denseRange_stoneCechUnit.exists_mem_open (ho.inter hopen) ⟨p, hpo, hp⟩
      have h2 : f (stoneCechUnit m) = true := hm.2
      rw [hf] at h2
      have hmA : m ∈ A := by simpa [χ] using h2
      exact ⟨stoneCechUnit m, hm.1, m, hmA, rfl⟩
  rw [key]
  exact hopen

/-- Each point of `N` is open in `βN`. -/
private theorem isOpen_singleton_stoneCechUnit (n : ℕ) :
    IsOpen ({stoneCechUnit n} : Set (StoneCech ℕ)) := by
  have h := isOpen_closure_image_nat {n}
  rwa [Set.image_singleton, (isClosed_singleton (x := stoneCechUnit n)).closure_eq] at h

/-- `N` is open in `βN`. -/
private theorem isOpen_range_stoneCechUnit : IsOpen (Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
  rw [Set.range_eq_iUnion]
  exact isOpen_iUnion fun n => isOpen_singleton_stoneCechUnit n

/-- The remainder `βN ∖ N` is closed in `βN`. -/
private theorem isClosed_betaNMinusN : IsClosed betaNMinusN :=
  isOpen_range_stoneCechUnit.isClosed_compl

/-- `βN` is extremally disconnected: for an open `U`, `cl U` is the closure of the open set `c⁻¹(U)` of `N`,
hence open. -/
private theorem isExtremallyDisconnected_stoneCech_nat' : IsExtremallyDisconnected (StoneCech ℕ) := by
  refine ⟨inferInstance, ⟨fun U hU => ?_⟩⟩
  have hsub : U ⊆ closure (stoneCechUnit '' {n | stoneCechUnit n ∈ U}) := by
    intro p hp
    rw [mem_closure_iff]
    intro o ho hpo
    obtain ⟨m, hm⟩ := denseRange_stoneCechUnit.exists_mem_open (ho.inter hU) ⟨p, hpo, hp⟩
    exact ⟨stoneCechUnit m, hm.1, m, hm.2, rfl⟩
  have heq : closure U = closure (stoneCechUnit '' {n | stoneCechUnit n ∈ U}) :=
    Set.Subset.antisymm (closure_minimal hsub isClosed_closure)
      (closure_mono (Set.image_subset_iff.2 fun _ hn => hn))
  rw [heq]
  exact isOpen_closure_image_nat _

/-- Extremal disconnectedness is preserved by homeomorphisms. -/
private theorem isExtremallyDisconnected_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (hX : IsExtremallyDisconnected X) : IsExtremallyDisconnected Y := by
  obtain ⟨h2, h3⟩ := hX
  have := h2
  have := h3
  exact ⟨e.symm.isEmbedding.t2Space, extremallyDisconnected_of_homeo e⟩

/-- In an extremally disconnected space, disjoint open sets have disjoint closures. -/
private theorem disjoint_closure_of_extDisc {Z : Type*} [TopologicalSpace Z] (hZ : ExtremallyDisconnected Z)
    {W Q : Set Z} (hW : IsOpen W) (hQ : IsOpen Q) (hd : Disjoint W Q) :
    Disjoint (closure W) (closure Q) :=
  (hd.closure_left hQ).closure_right (hZ.open_closure W hW)

/-- If the remainder `βN ∖ N` is extremally disconnected, then the space `X = N ∪ {x_t}` of 3.6.19 is normal.
The argument follows the book: the closures (in `βN`) of the unions `W_A`, `W_B` of the `U_t` with `x_t ∈ A`,
resp. `x_t ∈ B`, are disjoint, so normality of `βN` gives disjoint open `U ⊇ cl W_A`, `V ⊇ cl W_B`; their traces on `X`
separate `A` and `B`. The points of `N` are isolated in `X`, so the points of `A ∩ N` and `B ∩ N` can be added
to the separating sets. -/
private theorem isNormalSpace_core (hR : ExtremallyDisconnected ↥betaNMinusN)
    (U : unitInterval → Set ↥betaNMinusN) (hU_open : ∀ t, IsOpen (U t))
    (hU_disjoint : Pairwise fun s t => Disjoint (U s) (U t))
    (x : unitInterval → ↥betaNMinusN) (hx : ∀ t, x t ∈ U t) :
    IsNormalSpace ↥(Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∪ Set.range (fun t => (x t).1)) := by
  obtain ⟨Xs, hXs⟩ : ∃ S : Set (StoneCech ℕ),
      S = Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∪ Set.range (fun t => (x t).1) := ⟨_, rfl⟩
  rw [← hXs]
  have hxXmem : ∀ t, (x t).1 ∈ Xs := fun t => by
    rw [hXs]
    exact Or.inr ⟨t, rfl⟩
  obtain ⟨xX, hxX⟩ : ∃ f : unitInterval → ↥Xs, ∀ t, (f t).1 = (x t).1 :=
    ⟨fun t => ⟨(x t).1, hxXmem t⟩, fun t => rfl⟩
  have hmem : ∀ q ∈ Xs, q ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∨ ∃ t, (x t).1 = q := by
    intro q hq
    rw [hXs] at hq
    rcases hq with h | ⟨t, ht⟩
    · exact Or.inl h
    · exact Or.inr ⟨t, ht⟩
  have hpX : ∀ p : ↥Xs, p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) ∨ ∃ t, (x t).1 = p.1 :=
    fun p => hmem p.1 p.2
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  have hdAB : Disjoint A B := Set.disjoint_iff_inter_eq_empty.2 hAB
  -- the index sets and the open sets `W_A`, `W_B` of the remainder
  obtain ⟨TA, hTA⟩ : ∃ T : Set unitInterval, T = {t | xX t ∈ A} := ⟨_, rfl⟩
  obtain ⟨TB, hTB⟩ : ∃ T : Set unitInterval, T = {t | xX t ∈ B} := ⟨_, rfl⟩
  obtain ⟨WA, hWA⟩ : ∃ W : Set ↥betaNMinusN, W = ⋃ t ∈ TA, U t := ⟨_, rfl⟩
  obtain ⟨WB, hWB⟩ : ∃ W : Set ↥betaNMinusN, W = ⋃ t ∈ TB, U t := ⟨_, rfl⟩
  have hWAo : IsOpen WA := by
    rw [hWA]
    exact isOpen_biUnion fun t _ => hU_open t
  have hWBo : IsOpen WB := by
    rw [hWB]
    exact isOpen_biUnion fun t _ => hU_open t
  have hWAB : Disjoint WA WB := by
    rw [Set.disjoint_left]
    intro r hrA hrB
    rw [hWA] at hrA
    rw [hWB] at hrB
    obtain ⟨t, htA, hrt⟩ := Set.mem_iUnion₂.1 hrA
    obtain ⟨s, hsB, hrs⟩ := Set.mem_iUnion₂.1 hrB
    have hts : t = s := by
      by_contra hne
      exact Set.disjoint_left.1 (hU_disjoint hne) hrt hrs
    subst hts
    have h1 : xX t ∈ A := by
      rw [hTA] at htA
      exact htA
    have h2 : xX t ∈ B := by
      rw [hTB] at hsB
      exact hsB
    exact Set.disjoint_left.1 hdAB h1 h2
  -- the closures of `W_A`, `W_B` in `βN` are disjoint (extremal disconnectedness of the remainder)
  have hcl : Disjoint (closure WA) (closure WB) := disjoint_closure_of_extDisc hR hWAo hWBo hWAB
  obtain ⟨KA, hKA⟩ : ∃ K : Set (StoneCech ℕ), K = Subtype.val '' closure WA := ⟨_, rfl⟩
  obtain ⟨KB, hKB⟩ : ∃ K : Set (StoneCech ℕ), K = Subtype.val '' closure WB := ⟨_, rfl⟩
  have hKAc : IsClosed KA := by
    rw [hKA]
    exact isClosed_betaNMinusN.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hKBc : IsClosed KB := by
    rw [hKB]
    exact isClosed_betaNMinusN.isClosedEmbedding_subtypeVal.isClosedMap _ isClosed_closure
  have hKAB : Disjoint KA KB := by
    rw [hKA, hKB]
    exact (Set.disjoint_image_iff Subtype.val_injective).2 hcl
  obtain ⟨G, H, hG, hH, hKAG, hKBH, hGH⟩ := NormalSpace.normal KA KB hKAc hKBc hKAB
  -- the points of `A`, `B` in `N`
  obtain ⟨AN, hAN⟩ : ∃ S : Set ↥Xs,
      S = {p | p ∈ A ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)} := ⟨_, rfl⟩
  obtain ⟨BN, hBN⟩ : ∃ S : Set ↥Xs,
      S = {p | p ∈ B ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)} := ⟨_, rfl⟩
  have hANm : ∀ p, p ∈ AN ↔ (p ∈ A ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
    intro p
    subst hAN
    exact Iff.rfl
  have hBNm : ∀ p, p ∈ BN ↔ (p ∈ B ∧ p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)) := by
    intro p
    subst hBN
    exact Iff.rfl
  -- a point of `N` is isolated in `X`
  have hsing : ∀ p : ↥Xs, p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ) → IsOpen ({p} : Set ↥Xs) := by
    intro p hp
    obtain ⟨n, hn⟩ := hp
    have hp_eq : ({p} : Set ↥Xs) = Subtype.val ⁻¹' {stoneCechUnit n} := by
      ext q
      simp [Subtype.ext_iff, hn]
    rw [hp_eq]
    exact (isOpen_singleton_stoneCechUnit n).preimage continuous_subtype_val
  have hANo : IsOpen AN := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    exact ⟨{p}, Set.singleton_subset_iff.2 hp, hsing p ((hANm p).1 hp).2, Set.mem_singleton p⟩
  have hBNo : IsOpen BN := by
    rw [isOpen_iff_forall_mem_open]
    intro p hp
    exact ⟨{p}, Set.singleton_subset_iff.2 hp, hsing p ((hBNm p).1 hp).2, Set.mem_singleton p⟩
  have hV1o : IsOpen (((Subtype.val ⁻¹' G) \ B) ∪ AN) :=
    (((hG.preimage continuous_subtype_val)).sdiff hB).union hANo
  have hV2o : IsOpen (((Subtype.val ⁻¹' H) \ A) ∪ BN) :=
    (((hH.preimage continuous_subtype_val)).sdiff hA).union hBNo
  refine ⟨((Subtype.val ⁻¹' G) \ B) ∪ AN, ((Subtype.val ⁻¹' H) \ A) ∪ BN, hV1o, hV2o, ?_, ?_, ?_⟩
  · intro p hp
    by_cases hpr : p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)
    · exact Or.inr ((hANm p).2 ⟨hp, hpr⟩)
    · obtain ⟨t, ht⟩ := (hpX p).resolve_left hpr
      have hpt : xX t = p := Subtype.ext ((hxX t).trans ht)
      have htA : t ∈ TA := by
        rw [hTA]
        show xX t ∈ A
        rw [hpt]
        exact hp
      have hxt : x t ∈ WA := by
        rw [hWA]
        exact Set.mem_biUnion htA (hx t)
      have hxtK : (x t).1 ∈ KA := by
        rw [hKA]
        exact Set.mem_image_of_mem _ (subset_closure hxt)
      have hpG : p.1 ∈ G := by
        rw [← ht]
        exact hKAG hxtK
      exact Or.inl ⟨hpG, fun hpB => Set.disjoint_left.1 hdAB hp hpB⟩
  · intro p hp
    by_cases hpr : p.1 ∈ Set.range (stoneCechUnit : ℕ → StoneCech ℕ)
    · exact Or.inr ((hBNm p).2 ⟨hp, hpr⟩)
    · obtain ⟨t, ht⟩ := (hpX p).resolve_left hpr
      have hpt : xX t = p := Subtype.ext ((hxX t).trans ht)
      have htB : t ∈ TB := by
        rw [hTB]
        show xX t ∈ B
        rw [hpt]
        exact hp
      have hxt : x t ∈ WB := by
        rw [hWB]
        exact Set.mem_biUnion htB (hx t)
      have hxtK : (x t).1 ∈ KB := by
        rw [hKB]
        exact Set.mem_image_of_mem _ (subset_closure hxt)
      have hpH : p.1 ∈ H := by
        rw [← ht]
        exact hKBH hxtK
      exact Or.inl ⟨hpH, fun hpA => Set.disjoint_left.1 hdAB hpA hp⟩
  · rw [← Set.disjoint_iff_inter_eq_empty, Set.disjoint_left]
    rintro p (⟨hG1, hnB⟩ | hAN1) (⟨hH2, hnA⟩ | hBN2)
    · have h1 : p.1 ∈ G := hG1
      have h2 : p.1 ∈ H := hH2
      exact Set.disjoint_left.1 hGH h1 h2
    · exact hnB ((hBNm p).1 hBN2).1
    · exact hnA ((hANm p).1 hAN1).1
    · exact Set.disjoint_left.1 hdAB ((hANm p).1 hAN1).1 ((hBNm p).1 hBN2).1

/-- Engelking 6.2.31. The remainder `βN ∖ N` of the Čech–Stone compactification of `N` is not
extremally disconnected. -/
theorem not_isExtremallyDisconnected_betaNMinusN : ¬ IsExtremallyDisconnected ↥betaNMinusN := by
  rintro ⟨-, hR⟩
  have hN : IsTychonoff ℕ := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  obtain ⟨S, U, hcard, hUo, hUn, hUd⟩ := betaN_remainder_exists_continuum_family_pairwise_disjoint_open hN
  have hcard' : Cardinal.mk unitInterval = Cardinal.mk S := by
    rw [Cardinal.mk_unitInterval, hcard]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard'
  have hU' : ∀ t, IsOpen (U (e t)) := fun t => hUo (e t)
  have hU'n : ∀ t, (U (e t)).Nonempty := fun t => hUn (e t)
  have hU'd : Pairwise fun s t => Disjoint (U (e s)) (U (e t)) :=
    fun s t hst => hUd (e.injective.ne hst)
  have hxex : ∀ t, ∃ y, y ∈ U (e t) := fun t => hU'n t
  choose x hx using hxex
  have hnn := exampleSpace_not_isNormalSpace hN (fun t => U (e t)) hU' hU'n hU'd x hx
  exact hnn (isNormalSpace_core hR (fun t => U (e t)) hU' hU'd x hx)

/-- Engelking 6.2.31. Extremal disconnectedness is not hereditary with respect to closed subspaces:
it is not the case that every closed subspace of every extremally disconnected space is extremally
disconnected. (The book derives this from the previous claim, using that `βN` is extremally disconnected,
cf. Exercise 6.2.G(c).) -/
theorem not_hereditary_isExtremallyDisconnected_isClosed :
    ¬ ∀ (Y : Type u) [TopologicalSpace Y], IsExtremallyDisconnected Y →
        ∀ C : Set Y, IsClosed C → IsExtremallyDisconnected ↥C := by
  intro h
  have e : StoneCech ℕ ≃ₜ ULift.{u} (StoneCech ℕ) := Homeomorph.ulift.symm
  have hY : IsExtremallyDisconnected (ULift.{u} (StoneCech ℕ)) :=
    isExtremallyDisconnected_of_homeomorph e isExtremallyDisconnected_stoneCech_nat'
  have hC : IsClosed (e '' betaNMinusN) := (Homeomorph.isClosed_image e).2 isClosed_betaNMinusN
  have hCext := h (ULift.{u} (StoneCech ℕ)) hY (e '' betaNMinusN) hC
  exact not_isExtremallyDisconnected_betaNMinusN
    (isExtremallyDisconnected_of_homeomorph (Homeomorph.image e betaNMinusN).symm hCext)

end Engelking
