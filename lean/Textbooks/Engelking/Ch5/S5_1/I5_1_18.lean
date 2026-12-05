import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Private helper: a point of an open set `U` of a paracompact Hausdorff space has an open
neighbourhood whose closure lies in `U`. The argument separates the point from the closed set
`Uᶜ` by a locally finite open refinement of a cover built from Hausdorff separations. -/
private theorem exists_open_closure_subset_of_isParacompact {X : Type u} [TopologicalSpace X]
    (hX : IsParacompact X) {x : X} {U : Set X} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ closure G ⊆ U := by
  classical
  have : T2Space X := hX.1
  -- Hausdorff separation of `x` from each point of the closed set `Uᶜ`.
  have hsep : ∀ y ∈ Uᶜ, ∃ N O : Set X, IsOpen N ∧ IsOpen O ∧ x ∈ N ∧ y ∈ O ∧ Disjoint N O :=
    fun y hy => t2_separation (fun h => hy (by rw [← h]; exact hxU))
  choose! N O hNo hOo hxN hyO hdisj using hsep
  -- Open cover: `U` on `U`, and `O y` at the points `y` outside `U`.
  have hA : IsOpenCover (fun y : X => if y ∈ U then U else O y) := by
    refine ⟨Set.eq_univ_of_forall fun p => mem_iUnion.2 ⟨p, ?_⟩, fun y => ?_⟩
    · by_cases hp : p ∈ U
      · simp [hp]
      · simp only [hp, ↓reduceIte]
        exact hyO p hp
    · by_cases hy : y ∈ U
      · simp only [hy, ↓reduceIte]
        exact hU
      · simp only [hy, ↓reduceIte]
        exact hOo y hy
  obtain ⟨T, W, hW, hR, hlf⟩ := hX.2 X _ hA
  unfold IsRefinement at hR
  choose yf hyf using hR
  have hcov : ⋃ t, W t = univ := hW.1
  have hWo : ∀ t, IsOpen (W t) := hW.2
  -- If `W t` meets `Uᶜ`, then its index `yf t` lies outside `U`.
  have hyfC : ∀ t, (W t ∩ Uᶜ).Nonempty → yf t ∈ Uᶜ := by
    rintro t ⟨p, hpW, hpC⟩
    intro hyU
    have hp := hyf t hpW
    simp only [hyU, ↓reduceIte] at hp
    exact hpC hp
  -- Such a `W t` is disjoint from the separating open set `N (yf t)`.
  have hdisjW : ∀ t, (W t ∩ Uᶜ).Nonempty → Disjoint (N (yf t)) (W t) := by
    intro t ht
    have hC := hyfC t ht
    refine Disjoint.mono_right ?_ (hdisj (yf t) hC)
    intro p hp
    have hq := hyf t hp
    have hnU : yf t ∉ U := hC
    simp only [hnU, ↓reduceIte] at hq
    exact hq
  -- Finitely many members of the refinement meet a neighbourhood `M` of `x`.
  obtain ⟨M, hM, hMfin⟩ := hlf x
  obtain ⟨hMo, hxM⟩ := hM
  have hJfin : {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}.Finite :=
    hMfin.subset fun t ht => ht.1
  have hKo : IsOpen (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) :=
    hMo.inter (hJfin.isOpen_biInter fun t ht => hNo (yf t) (hyfC t ht.2))
  have hxK : x ∈ M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t) :=
    ⟨hxM, Set.mem_iInter₂.2 fun t ht => hxN (yf t) (hyfC t ht.2)⟩
  have hKdisj : ∀ t, (W t ∩ Uᶜ).Nonempty →
      Disjoint (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) (W t) := by
    intro t ht
    by_cases hMt : (M ∩ W t).Nonempty
    · have hmem : (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty := ⟨hMt, ht⟩
      exact Disjoint.mono_left
        (fun p hp => Set.mem_iInter₂.1 hp.2 t hmem) (hdisjW t ht)
    · exact Disjoint.mono_left (fun p hp => hp.1)
        (Set.disjoint_left.2 fun p hpM hpW => hMt ⟨p, hpM, hpW⟩)
  -- The union `H` of the members meeting `Uᶜ` is open, contains `Uᶜ`, and misses the `K`.
  have hH : IsOpen (⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t) :=
    isOpen_biUnion fun t _ => hWo t
  have hUH : Uᶜ ⊆ ⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t := by
    intro p hp
    have hpU : p ∈ ⋃ t, W t := by
      rw [hcov]
      exact mem_univ p
    obtain ⟨t, htW⟩ := mem_iUnion.1 hpU
    exact mem_biUnion ⟨p, htW, hp⟩ htW
  have hKsub : (M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t)) ⊆
      (⋃ t ∈ {t : T | (W t ∩ Uᶜ).Nonempty}, W t)ᶜ := by
    intro p hp hpH
    obtain ⟨t, ht, hpt⟩ := mem_iUnion₂.1 hpH
    exact Set.disjoint_left.1 (hKdisj t ht) hp hpt
  refine ⟨M ∩ ⋂ t ∈ {t : T | (M ∩ W t).Nonempty ∧ (W t ∩ Uᶜ).Nonempty}, N (yf t), hKo, hxK, ?_⟩
  refine (closure_minimal hKsub hH.isClosed_compl).trans ?_
  intro p hp
  by_contra hpU
  exact hp (hUH hpU)

/-- Engelking 5.1.18. Every paracompact space is collectionwise normal: a discrete family of closed
sets can be separated by a discrete family of open sets. -/
theorem isCollectionwiseNormal_of_isParacompact
    {X : Type u} [TopologicalSpace X] (hX : IsParacompact X) :
    IsCollectionwiseNormal X := by
  have hT2 : T2Space X := hX.1
  refine ⟨by have := hT2; infer_instance, ?_⟩
  intro S F _hFc hFd
  -- Step 1: each point has an open neighbourhood `U x` meeting at most one `F s`; by regularity
  -- pick `G x` open with closure inside `U x`, so the closure of `G x` meets at most one `F s`.
  choose U hU hUs using hFd
  have hreg : ∀ x, ∃ G : Set X, IsOpen G ∧ x ∈ G ∧ closure G ⊆ U x := fun x =>
    exists_open_closure_subset_of_isParacompact hX (hU x).1 (hU x).2
  choose G hGo hxG hGcl using hreg
  have hcovG : IsOpenCover G :=
    ⟨Set.eq_univ_of_forall fun x => mem_iUnion.2 ⟨x, hxG x⟩, hGo⟩
  -- Step 2: a locally finite open refinement `W` of the cover `G`.
  obtain ⟨T, W, hW, hR, hlf⟩ := hX.2 X G hcovG
  unfold IsRefinement at hR
  choose g hg using hR
  have hcov : ⋃ t, W t = univ := hW.1
  have hWo : ∀ t, IsOpen (W t) := hW.2
  have hlfc : LocallyFinite (fun t => closure (W t)) :=
    (locallyFiniteFamily_iff.1 hlf).closure
  have hWU : ∀ t, closure (W t) ⊆ U (g t) := fun t =>
    (closure_mono (hg t)).trans (hGcl (g t))
  -- Each `closure (W t)` meets at most one `F s`.
  have hsub : ∀ t, {s | (closure (W t) ∩ F s).Nonempty}.Subsingleton := by
    intro t s1 hs1 s2 hs2
    obtain ⟨p, hp1, hp2⟩ := hs1
    obtain ⟨q, hq1, hq2⟩ := hs2
    have h1 : (U (g t) ∩ F s1).Nonempty := ⟨p, hWU t hp1, hp2⟩
    have h2 : (U (g t) ∩ F s2).Nonempty := ⟨q, hWU t hq1, hq2⟩
    exact hUs (g t) h1 h2
  -- Step 3: the open sets `V s`, the complements of the closures disjoint from `F s`.
  have hVc : ∀ s, IsClosed
      (⋃ t : {t : T // Disjoint (closure (W t)) (F s)}, closure (W t.1)) := fun s =>
    (hlfc.comp_injective Subtype.val_injective).isClosed_iUnion fun _ => isClosed_closure
  obtain ⟨V, hV⟩ : ∃ V : S → Set X, ∀ s, V s =
      (⋃ t : {t : T // Disjoint (closure (W t)) (F s)}, closure (W t.1))ᶜ :=
    ⟨_, fun s => rfl⟩
  have hVo : ∀ s, IsOpen (V s) := fun s => by
    rw [hV]
    exact isOpen_compl_iff.2 (hVc s)
  have hFV : ∀ s, F s ⊆ V s := fun s z hz => by
    rw [hV]
    intro hzU
    obtain ⟨t, ht⟩ := mem_iUnion.1 hzU
    exact Set.disjoint_left.1 t.2 ht hz
  -- A member `W t` meeting `V s` forces `closure (W t)` to meet `F s`.
  have key : ∀ t s, (W t ∩ V s).Nonempty → (closure (W t) ∩ F s).Nonempty := by
    rintro t s ⟨p, hpW, hpV⟩
    by_contra hcon
    have hdisj : Disjoint (closure (W t)) (F s) :=
      Set.disjoint_iff_inter_eq_empty.2 (Set.not_nonempty_iff_eq_empty.1 hcon)
    rw [hV] at hpV
    exact absurd
      (mem_iUnion.2 ⟨⟨t, hdisj⟩, subset_closure hpW⟩ :
        p ∈ ⋃ t' : {t' : T // Disjoint (closure (W t')) (F s)}, closure (W t'.1))
      hpV
  refine ⟨V, hVo, hFV, fun y => ?_⟩
  have hy : y ∈ ⋃ t, W t := by
    rw [hcov]
    exact mem_univ y
  obtain ⟨t, hyt⟩ := mem_iUnion.1 hy
  refine ⟨W t, ⟨hWo t, hyt⟩, fun s1 hs1 s2 hs2 => ?_⟩
  exact hsub t (key t s1 hs1) (key t s2 hs2)

end Engelking
