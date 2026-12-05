/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09

/-!
# Halbeisen 9.S.shattering_families_of_size_c_exist: shattering families of size the continuum

The item asserts that shattering families whose cardinality is the continuum exist. In Lean a shattering
family is a set `H : Set (Set (Set ℕ))` satisfying the glossary predicate `IsShatteringFamily`, which
requires each member to be a mad family of cardinality `𝔠` and every infinite subset of ω to be shattered
by some member; its cardinality is `#H`. The claim is therefore the existence statement below, with the
cardinality written as `Cardinal.continuum`. The statement is existential because the item asserts only
that such a family exists; no named object is given.

No claim of the item is deferred, and no hypothesis is added. The proof works in four steps. First, a
family of `𝔠` pairwise almost disjoint infinite sets is built from branches of finite sequences of natural
numbers. Second, Zorn's lemma extends any almost disjoint family to a maximal one, which is mad once it is
infinite. Third, each infinite `x` gets a mad family of size `𝔠` containing two disjoint infinite subsets
of `x`, which shatters `x`. Fourth, the family is padded to exactly `𝔠` members by mad families of size
`𝔠` that are pairwise distinct, each obtained from one branch by replacing it with a cofinite piece.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### An almost disjoint family of size the continuum -/

/-- The code of the initial segment of length `n` of `f`, as a natural number. -/
private def codeTree (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  Encodable.encode (List.ofFn (fun i : Fin n => f i))

/-- The set of codes of the initial segments of `f`. -/
private def branchSet (f : ℕ → ℕ) : Set ℕ :=
  Set.range (codeTree f)

private lemma codeTree_eq {f g : ℕ → ℕ} {n m : ℕ} (h : codeTree f n = codeTree g m) :
    n = m ∧ ∀ i < n, f i = g i := by
  unfold codeTree at h
  have hl := Encodable.encode_injective h
  have hn : n = m := by simpa using congrArg List.length hl
  subst hn
  refine ⟨rfl, fun i hi => ?_⟩
  have hf := List.ofFn_inj.1 hl
  have := congrFun hf ⟨i, hi⟩
  simpa using this

private lemma codeTree_injective (f : ℕ → ℕ) : Function.Injective (codeTree f) :=
  fun _ _ h => (codeTree_eq h).1

private lemma branchSet_infinite (f : ℕ → ℕ) : (branchSet f).Infinite :=
  Set.infinite_range_of_injective (codeTree_injective f)

private lemma branchSet_inter_finite {f g : ℕ → ℕ} (hfg : f ≠ g) :
    (branchSet f ∩ branchSet g).Finite := by
  have hex : ∃ n, f n ≠ g n := by
    by_contra h
    exact hfg (funext fun n => by_contra fun hne => h ⟨n, hne⟩)
  have hN := Nat.find_spec hex
  apply ((Set.finite_Iic (Nat.find hex)).image (codeTree f)).subset
  rintro x ⟨⟨n, hn⟩, ⟨m, hm⟩⟩
  obtain ⟨_, hagree⟩ := codeTree_eq (hn.trans hm.symm)
  refine ⟨n, ?_, hn⟩
  show n ≤ Nat.find hex
  by_contra hlt
  exact hN (hagree _ (not_le.1 hlt))

/-- The family of all branch sets, of size the continuum. -/
private def T0 : Set (Set ℕ) :=
  Set.range branchSet

private lemma branchSet_injective : Function.Injective branchSet := by
  intro f g h
  by_contra hfg
  have hfin := branchSet_inter_finite hfg
  have hself : branchSet f ∩ branchSet g = branchSet f := by
    rw [h, Set.inter_self]
  rw [hself] at hfin
  exact branchSet_infinite f hfin

private lemma T0_infinite : ∀ t ∈ T0, t.Infinite := by
  rintro _ ⟨f, rfl⟩
  exact branchSet_infinite f

private lemma T0_sub : ∀ t ∈ T0, t ∈ infSubsets (Set.univ : Set ℕ) := by
  intro t ht
  exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, T0_infinite t ht⟩

private lemma T0_ad : ∀ s ∈ T0, ∀ t ∈ T0, s ≠ t → (s ∩ t).Finite := by
  rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hst
  exact branchSet_inter_finite (fun h => hst (congrArg branchSet h))

private lemma T0_card : #T0 = Cardinal.continuum := by
  unfold T0
  rw [Cardinal.mk_range_eq _ branchSet_injective, mk_baire_space]

/-! ### Maximal almost disjoint families and mad families -/

private lemma exists_maximal_ad_extension {S : Set (Set ℕ)} (hS : IsAlmostDisjointFamily S) :
    ∃ M, S ⊆ M ∧ IsAlmostDisjointFamily M ∧ ∀ A', IsAlmostDisjointFamily A' → M ⊆ A' → A' = M := by
  obtain ⟨M, hSM, hmax⟩ := zorn_subset_nonempty
    {A : Set (Set ℕ) | IsAlmostDisjointFamily A ∧ S ⊆ A}
    (fun c hc hchain hne => by
      obtain ⟨a0, ha0⟩ := hne
      refine ⟨⋃₀ c, ⟨⟨Set.sUnion_subset fun a ha => (hc ha).1.1, ?_⟩, ?_⟩,
        fun s hs => Set.subset_sUnion_of_mem hs⟩
      · intro x hx y hy hxy
        obtain ⟨a, ha, hxa⟩ := Set.mem_sUnion.1 hx
        obtain ⟨b, hb, hyb⟩ := Set.mem_sUnion.1 hy
        rcases hchain.total ha hb with hab | hab
        · exact (hc hb).1.2 x (hab hxa) y hyb hxy
        · exact (hc ha).1.2 x hxa y (hab hyb) hxy
      · exact (hc ha0).2.trans (Set.subset_sUnion_of_mem ha0))
    S ⟨hS, Set.Subset.refl S⟩
  refine ⟨M, hSM, hmax.1.1, fun A' hA' hMA' => ?_⟩
  exact Set.Subset.antisymm (hmax.2 ⟨hA', hSM.trans hMA'⟩ hMA') hMA'

private lemma exists_mad_superset {S : Set (Set ℕ)} (hS : IsAlmostDisjointFamily S)
    (hinf : S.Infinite) : ∃ M, S ⊆ M ∧ IsMADFamily M := by
  obtain ⟨M, hSM, hM, hmax⟩ := exists_maximal_ad_extension hS
  exact ⟨M, hSM, Set.Infinite.mono hSM hinf, hM, hmax⟩

private lemma infinite_of_continuum_le {S : Set (Set ℕ)} (h : Cardinal.continuum ≤ #S) :
    S.Infinite := by
  intro hfin
  have : Finite S := hfin.to_subtype
  have h1 : #S < Cardinal.aleph0 := Cardinal.lt_aleph0_of_finite S
  have h2 : Cardinal.continuum < Cardinal.aleph0 := lt_of_le_of_lt h h1
  exact absurd h2 (not_lt.2 Cardinal.aleph0_le_continuum)

private lemma card_le_continuum_of_ad {M : Set (Set ℕ)} (hM : M ⊆ infSubsets (Set.univ : Set ℕ)) :
    #M ≤ Cardinal.continuum :=
  (Cardinal.mk_le_mk_of_subset hM).trans mk_infSubsets_le_continuum

/-! ### Mad families shattering a given infinite set -/

private lemma exists_mad_shattering (x : Set ℕ) (hx : x.Infinite) :
    ∃ A, IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A x := by
  let e0 := Set.Infinite.natEmbedding x hx
  let g : ℕ → ℕ := fun n => (e0 n : ℕ)
  have hg : Function.Injective g := fun a b h => e0.injective (Subtype.ext h)
  have hgx : ∀ n, g n ∈ x := fun n => (e0 n).2
  let y : Set ℕ := Set.range (fun n => g (3 * n))
  let y' : Set ℕ := Set.range (fun n => g (3 * n + 1))
  let e : ℕ → ℕ := fun n => g (3 * n + 2)
  have he : Function.Injective e := fun a b h => by
    have := hg h
    omega
  have hyinf : y.Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have := hg h
      omega)
  have hy'inf : y'.Infinite :=
    Set.infinite_range_of_injective (fun a b h => by
      have := hg h
      omega)
  have hysub : y ⊆ x := by
    rintro _ ⟨n, rfl⟩
    exact hgx _
  have hy'sub : y' ⊆ x := by
    rintro _ ⟨n, rfl⟩
    exact hgx _
  have hyy' : (y ∩ y').Finite := by
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨m, hm⟩⟩
    have := hg hm
    exfalso
    omega
  have hyE : ∀ t : Set ℕ, (y ∩ e '' t).Finite := by
    intro t
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨u, _, hu⟩⟩
    have := hg hu
    exfalso
    omega
  have hy'E : ∀ t : Set ℕ, (y' ∩ e '' t).Finite := by
    intro t
    apply Set.Finite.subset Set.finite_empty
    rintro z ⟨⟨n, rfl⟩, ⟨u, _, hu⟩⟩
    have := hg hu
    exfalso
    omega
  -- the family of all shifted branch sets, sitting inside `x` away from `y` and `y'`
  let S : Set (Set ℕ) := insert y (insert y' ((fun t => e '' t) '' T0))
  have hS : IsAlmostDisjointFamily S := by
    refine ⟨?_, ?_⟩
    · intro A hA
      rcases hA with rfl | rfl | ⟨t, ht, rfl⟩
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyinf⟩
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hy'inf⟩
      · exact (mem_infSubsets_nat _ _).2
          ⟨Set.subset_univ _, (T0_infinite t ht).image he.injOn⟩
    · intro A hA B hB hAB
      unfold AlmostDisjoint
      rcases hA with rfl | rfl | ⟨t, ht, rfl⟩ <;> rcases hB with rfl | rfl | ⟨s, hs, rfl⟩
      · exact absurd rfl hAB
      · exact hyy'
      · exact hyE s
      · rw [Set.inter_comm]
        exact hyy'
      · exact absurd rfl hAB
      · exact hy'E s
      · rw [Set.inter_comm]
        exact hyE t
      · rw [Set.inter_comm]
        exact hy'E t
      · have hts : t ≠ s := fun h => hAB (by rw [h])
        rw [← Set.image_inter he]
        exact (T0_ad t ht s hs hts).image e
  have hinj : Function.Injective (fun t : Set ℕ => e '' t) := Set.image_injective.2 he
  have hcardS : Cardinal.continuum ≤ #S := by
    have hsub : (fun t => e '' t) '' T0 ⊆ S := fun A hA => Or.inr (Or.inr hA)
    calc Cardinal.continuum = #T0 := T0_card.symm
      _ = #((fun t => e '' t) '' T0) :=
          (Cardinal.mk_image_eq_of_injOn _ _ hinj.injOn).symm
      _ ≤ #S := Cardinal.mk_le_mk_of_subset hsub
  obtain ⟨M, hSM, hMad⟩ := exists_mad_superset hS (infinite_of_continuum_le hcardS)
  refine ⟨M, hMad, ?_, ?_⟩
  · exact le_antisymm (card_le_continuum_of_ad hMad.2.1.1)
      (hcardS.trans (Cardinal.mk_le_mk_of_subset hSM))
  · refine ⟨y, hSM (Or.inl rfl), y', hSM (Or.inr (Or.inl rfl)), ?_, ?_, ?_⟩
    · intro h
      have h0 : g 0 ∈ y := ⟨0, rfl⟩
      rw [h] at h0
      obtain ⟨m, hm⟩ := h0
      have := hg hm
      omega
    · rw [Set.inter_eq_right.2 hysub]
      exact hyinf
    · rw [Set.inter_eq_right.2 hy'sub]
      exact hy'inf

/-! ### Mad families avoiding all but one branch -/

private lemma exists_mad_avoiding (t : Set ℕ) (ht : t ∈ T0) :
    ∃ N, IsMADFamily N ∧ #N = Cardinal.continuum ∧
      (∀ s ∈ T0, s ≠ t → s ∈ N) ∧ t ∉ N := by
  have htinf : t.Infinite := T0_infinite t ht
  obtain ⟨k, hk⟩ := htinf.nonempty
  let t1 : Set ℕ := t \ {k}
  have ht1inf : t1.Infinite := htinf.sdiff (Set.finite_singleton k)
  have ht1sub : t1 ⊆ t := Set.sdiff_subset
  let R : Set (Set ℕ) := T0 \ {t}
  have hRsub : R ⊆ T0 := Set.sdiff_subset
  let S : Set (Set ℕ) := insert t1 R
  have hS : IsAlmostDisjointFamily S := by
    refine ⟨?_, ?_⟩
    · intro A hA
      rcases hA with rfl | hA
      · exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, ht1inf⟩
      · exact T0_sub A (hRsub hA)
    · intro A hA B hB hAB
      unfold AlmostDisjoint
      rcases hA with rfl | hA <;> rcases hB with rfl | hB
      · exact absurd rfl hAB
      · have hBt : B ≠ t := hB.2
        have hfin := T0_ad t ht B (hRsub hB) (fun h => hBt h.symm)
        exact (hfin.subset (fun z hz => ⟨ht1sub hz.1, hz.2⟩) : (t1 ∩ B).Finite)
      · have hAt : A ≠ t := hA.2
        have hfin := T0_ad t ht A (hRsub hA) (fun h => hAt h.symm)
        rw [Set.inter_comm]
        exact (hfin.subset (fun z hz => ⟨ht1sub hz.1, hz.2⟩) : (t1 ∩ A).Finite)
      · exact T0_ad A (hRsub hA) B (hRsub hB) hAB
  have hRcard : Cardinal.continuum ≤ #R := by
    have hsub : T0 ⊆ R ∪ {t} := by
      intro s hs
      by_cases h : s = t
      · exact Or.inr h
      · exact Or.inl ⟨hs, h⟩
    have h2 : #(R ∪ {t} : Set (Set ℕ)) ≤ #R + 1 := by
      calc #(R ∪ {t} : Set (Set ℕ)) ≤ #R + #({t} : Set (Set ℕ)) := Cardinal.mk_union_le _ _
        _ = #R + 1 := by rw [Cardinal.mk_singleton]
    have h3 : Cardinal.continuum ≤ #R + 1 := by
      rw [← T0_card]
      exact (Cardinal.mk_le_mk_of_subset hsub).trans h2
    rcases lt_or_ge (#R) Cardinal.aleph0 with h | h
    · have hlt : #R + 1 < Cardinal.aleph0 :=
        Cardinal.add_lt_aleph0 h Cardinal.one_lt_aleph0
      exact absurd (lt_of_le_of_lt h3 hlt) (not_lt.2 Cardinal.aleph0_le_continuum)
    · rw [Cardinal.add_one_eq h] at h3
      exact h3
  have hSinf : S.Infinite :=
    infinite_of_continuum_le (hRcard.trans (Cardinal.mk_le_mk_of_subset (Set.subset_insert _ _)))
  obtain ⟨N, hSN, hNmad⟩ := exists_mad_superset hS hSinf
  refine ⟨N, hNmad, ?_, ?_, ?_⟩
  · exact le_antisymm (card_le_continuum_of_ad hNmad.2.1.1)
      (hRcard.trans ((Cardinal.mk_le_mk_of_subset (Set.subset_insert _ _)).trans
        (Cardinal.mk_le_mk_of_subset hSN)))
  · intro s hs hst
    exact hSN (Or.inr ⟨hs, hst⟩)
  · intro htN
    have h1 : t1 ∈ N := hSN (Or.inl rfl)
    have hne : t ≠ t1 := by
      intro h
      have hk1 : k ∈ t1 := h ▸ hk
      exact hk1.2 rfl
    have hfin : (t ∩ t1).Finite := hNmad.2.1.2 t htN t1 h1 hne
    exact ht1inf (hfin.subset (fun z hz => ⟨ht1sub hz, hz⟩))

/-! ### The main theorem -/

/-- Halbeisen 9.S.shattering_families_of_size_c_exist. There is a shattering family whose cardinality is
the continuum. -/
theorem exists_shatteringFamily_card_continuum :
    ∃ H : Set (Set (Set ℕ)), IsShatteringFamily H ∧ #H = Cardinal.continuum := by
  have hshat : ∀ x : infSubsets (Set.univ : Set ℕ), ∃ A : Set (Set ℕ),
      IsMADFamily A ∧ #A = Cardinal.continuum ∧ Shatters A (x : Set ℕ) :=
    fun x => exists_mad_shattering x.1 ((mem_infSubsets_nat _ _).1 x.2).2
  choose F hF using hshat
  have hP : ∀ t : T0, ∃ N, IsMADFamily N ∧ #N = Cardinal.continuum ∧
      (∀ s ∈ T0, s ≠ (t : Set ℕ) → s ∈ N) ∧ (t : Set ℕ) ∉ N :=
    fun t => exists_mad_avoiding t t.2
  choose N hN using hP
  have hNinj : Function.Injective N := by
    intro a b hab
    by_contra hne
    have hne' : (b : Set ℕ) ≠ (a : Set ℕ) := fun h => hne (Subtype.ext h.symm)
    have h1 : (b : Set ℕ) ∈ N a := (hN a).2.2.1 b b.2 hne'
    rw [hab] at h1
    exact (hN b).2.2.2 h1
  refine ⟨Set.range F ∪ Set.range N, ⟨?_, ?_⟩, ?_⟩
  · rintro A (⟨x, rfl⟩ | ⟨t, rfl⟩)
    · exact ⟨(hF x).1, (hF x).2.1⟩
    · exact ⟨(hN t).1, (hN t).2.1⟩
  · intro x hx
    exact ⟨F ⟨x, hx⟩, Or.inl ⟨⟨x, hx⟩, rfl⟩, (hF ⟨x, hx⟩).2.2⟩
  · apply le_antisymm
    · calc #(Set.range F ∪ Set.range N : Set (Set (Set ℕ)))
          ≤ #(Set.range F) + #(Set.range N) := Cardinal.mk_union_le _ _
        _ ≤ Cardinal.continuum + Cardinal.continuum :=
          add_le_add (Cardinal.mk_range_le.trans mk_infSubsets_le_continuum)
            (Cardinal.mk_range_le.trans T0_card.le)
        _ = Cardinal.continuum := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
    · calc Cardinal.continuum = #(Set.range N) := by
            rw [Cardinal.mk_range_eq _ hNinj, T0_card]
        _ ≤ #(Set.range F ∪ Set.range N : Set (Set (Set ℕ))) := Cardinal.mk_le_mk_of_subset Set.subset_union_right

end Halbeisen
