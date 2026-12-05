/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch04.S_ramsey_original

/-!
# Halbeisen 11.8: Ramsey ultrafilters from the pseudo-intersection number

The item says that if the pseudo-intersection number equals the continuum, then a Ramsey ultrafilter exists. The
pseudo-intersection number is the glossary definition `pseudoIntersectionNumber`, the continuum is
`Cardinal.continuum`, and "Ramsey ultrafilter" is the glossary predicate `IsRamseyUltrafilter`, which already
requires the ultrafilter to be free. The statement is a single implication with no added hypothesis.

The book's notion of a homogeneous set carries infiniteness, but the glossary predicate used here does not
state it. The condition is not restored as an extra clause: a homogeneous set taken from a free ultrafilter
lies in that ultrafilter, and every member of a free ultrafilter is infinite, so the infiniteness of the
homogeneous set is already implied.

The proof uses Ramsey's theorem for infinite sets, which is proved in the Chapter 4 file imported here. The
construction runs a transfinite recursion of length `𝔠`. Every colouring of the pairs is listed at some
stage, and at that stage a homogeneous infinite subset of the current pseudo-intersection is chosen. The family
of chosen sets has the strong finite intersection property, and an ultrafilter extending it is free and Ramsey.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set Cardinal Classical

/-! ### Auxiliary objects -/

/-- The two-element subsets of `ω`, as finite sets of naturals of size two. -/
private abbrev PairSet : Type := {s : Finset ℕ // s.card = 2}

/-- A colouring of the pairs, given by its values on the two-element subsets. -/
private abbrev PairCol : Type := PairSet → Fin 2

/-- The index type of the recursion: a well-ordered type of cardinality the continuum. -/
private abbrev Idx : Type := (Cardinal.continuum.{0}).ord.ToType

/-- Extend a pair colouring to a colouring of all finite sets of naturals. -/
private noncomputable def extCol (c : PairCol) : Finset ℕ → Fin 2 :=
  fun s => if h : s.card = 2 then c ⟨s, h⟩ else 0

/-- Restrict a colouring of all finite sets of naturals to the pairs. -/
private noncomputable def restrCol (π : Finset ℕ → Fin 2) : PairCol :=
  fun p => π p.1

private theorem extCol_restrCol (π : Finset ℕ → Fin 2) (s : Finset ℕ) (hs : s.card = 2) :
    extCol (restrCol π) s = π s := by
  unfold extCol restrCol
  simp only [hs, reduceDIte]

private theorem exists_homog_sub (c : PairCol) (y : Set ℕ) (hy : y.Infinite) :
    ∃ H : Set ℕ, H ⊆ y ∧ H.Infinite ∧ IsHomogeneous (extCol c) 2 H :=
  ramsey_original y hy 2 2 (by norm_num) (extCol c)

/-- An infinite homogeneous subset of `y` for the pair colouring `c`, chosen when `y` is infinite. -/
private noncomputable def pickSub (y : Set ℕ) (c : PairCol) : Set ℕ :=
  if h : y.Infinite then Classical.choose (exists_homog_sub c y h) else y

private theorem pickSub_spec (c : PairCol) {y : Set ℕ} (hy : y.Infinite) :
    pickSub y c ⊆ y ∧ (pickSub y c).Infinite ∧ IsHomogeneous (extCol c) 2 (pickSub y c) := by
  unfold pickSub
  simp only [hy, reduceDIte]
  exact Classical.choose_spec (exists_homog_sub c y hy)

/-- A pseudo-intersection of the family `G`, chosen when one exists. -/
private noncomputable def pseudoPick (G : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection G then Classical.choose h else Set.univ

private theorem pseudoPick_spec {G : Set (Set ℕ)} (h : HasPseudoIntersection G) :
    IsPseudoIntersection G (pseudoPick G) := by
  unfold pseudoPick
  simp only [h, reduceDIte]
  exact Classical.choose_spec h

/-- The transfinite sequence: at stage `α`, take a homogeneous infinite subset for the `α`-th colouring of the
pseudo-intersection of the earlier sets. -/
private noncomputable def seqX (e : Idx → PairCol) : Idx → Set ℕ :=
  WellFounded.fix (wellFounded_lt (α := Idx)) fun α ih =>
    pickSub (pseudoPick {s | ∃ β, ∃ h : β < α, s = ih β h}) (e α)

/-- The family of sets chosen before stage `α`. -/
private def fam (e : Idx → PairCol) (α : Idx) : Set (Set ℕ) :=
  {s | ∃ β, β < α ∧ s = seqX e β}

private theorem seqX_eq (e : Idx → PairCol) (α : Idx) :
    seqX e α = pickSub (pseudoPick (fam e α)) (e α) := by
  rw [seqX, WellFounded.fix_eq]
  unfold fam
  congr 3
  ext s
  constructor
  · rintro ⟨β, hβ, rfl⟩
    exact ⟨β, hβ, rfl⟩
  · rintro ⟨β, hβ, rfl⟩
    exact ⟨β, hβ, rfl⟩

private theorem card_fam_lt (e : Idx → PairCol) (α : Idx) :
    #(fam e α) < Cardinal.continuum.{0} := by
  have hfam : fam e α = Set.range (fun γ : Set.Iio α => seqX e γ) := by
    ext s
    constructor
    · rintro ⟨β, hβ, rfl⟩
      exact ⟨⟨β, hβ⟩, rfl⟩
    · rintro ⟨⟨β, hβ⟩, rfl⟩
      exact ⟨β, hβ, rfl⟩
  have hord : Cardinal.ord #Idx = @Ordinal.type Idx (· < ·) inferInstance := by
    rw [Cardinal.mk_ord_toType, Ordinal.type_toType]
  rw [hfam]
  calc #(Set.range (fun γ : Set.Iio α => seqX e γ)) ≤ #(Set.Iio α) := Cardinal.mk_range_le
    _ < #Idx := mk_Iio_lt α hord
    _ = Cardinal.continuum.{0} := Cardinal.mk_ord_toType _

/-- A family of sets with the sfip and fewer than `𝔠` members has a pseudo-intersection, when
`𝔭 = 𝔠`. -/
private theorem hasPI_of_small (hp : pseudoIntersectionNumber = Cardinal.continuum.{0})
    {F : Set (Set ℕ)} (hs : HasSFIP F) (hc : #F < Cardinal.continuum.{0}) :
    HasPseudoIntersection F := by
  by_contra h
  have hle := pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs h
  rw [hp] at hle
  exact absurd hc (not_lt.2 hle)

private theorem seq_spec (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol)
    (β : Idx) (hs : HasSFIP (fam e β)) :
    IsPseudoIntersection (fam e β) (pseudoPick (fam e β)) ∧
      seqX e β ⊆ pseudoPick (fam e β) ∧ (seqX e β).Infinite := by
  have hpi := pseudoPick_spec (hasPI_of_small hp hs (card_fam_lt e β))
  obtain ⟨h1, h2, -⟩ := pickSub_spec (e β) hpi.1
  rw [seqX_eq e β]
  exact ⟨hpi, h1, h2⟩

/-- Bounded intersections: for a finite family whose members are among the first `β + 1` sets, the
intersection is infinite. -/
private theorem bounded_infinite (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol)
    (β : Idx) (hs : HasSFIP (fam e β)) (G : Finset (Set ℕ))
    (hG : ∀ z ∈ G, ∃ γ, γ ≤ β ∧ z = seqX e γ) : (⋂ z ∈ G, z).Infinite := by
  obtain ⟨hpi, hsub, hinf⟩ := seq_spec hp e β hs
  have hfin : ∀ z ∈ G, (seqX e β \ z).Finite := by
    intro z hz
    obtain ⟨γ, hγ, rfl⟩ := hG z hz
    rcases hγ.eq_or_lt with h | h
    · subst h
      simp
    · have hz' : seqX e γ ∈ fam e β := ⟨γ, h, rfl⟩
      have h2 : (pseudoPick (fam e β) \ seqX e γ).Finite := hpi.2 _ hz'
      exact h2.subset (Set.sdiff_subset_sdiff_left hsub)
  have hU : (seqX e β \ ⋂ z ∈ G, z).Finite := by
    have hsub2 : seqX e β \ ⋂ z ∈ G, z ⊆ ⋃ z ∈ G, (seqX e β \ z) := by
      intro a ha
      obtain ⟨ha1, ha2⟩ := ha
      simp only [Set.mem_iInter, not_forall] at ha2
      obtain ⟨z, hz, haz⟩ := ha2
      exact Set.mem_iUnion₂.2 ⟨z, hz, ha1, haz⟩
    exact (G.finite_toSet.biUnion fun z hz => hfin z hz).subset hsub2
  have hmono : seqX e β \ (seqX e β \ ⋂ z ∈ G, z) ⊆ ⋂ z ∈ G, z := by
    intro a ha
    by_contra h
    exact ha.2 ⟨ha.1, h⟩
  exact (hinf.sdiff hU).mono hmono

/-- Choosing witnesses: if every member of a finite family is some `x γ` with `P γ`, then for every
`β0` with `P β0` there is a bound `β` with `P β` that dominates all the indices. -/
private theorem exists_bound {P : Idx → Prop} (hmax : ∀ a b, P a → P b → P (max a b))
    (x : Idx → Set ℕ) (G : Finset (Set ℕ)) :
    (∀ z ∈ G, ∃ γ, P γ ∧ z = x γ) → ∀ β0, P β0 →
      ∃ β, P β ∧ ∀ z ∈ G, ∃ γ, γ ≤ β ∧ z = x γ := by
  induction G using Finset.induction_on with
  | empty =>
    intro _ β0 hβ0
    exact ⟨β0, hβ0, by simp⟩
  | insert a G ha ih =>
    intro hG β0 hβ0
    obtain ⟨β', hβ', hG'⟩ := ih (fun z hz => hG z (Finset.mem_insert_of_mem hz)) β0 hβ0
    obtain ⟨γa, hγa, hzγa⟩ := hG a (Finset.mem_insert_self a G)
    refine ⟨max β' γa, hmax _ _ hβ' hγa, ?_⟩
    intro z hz
    rcases Finset.mem_insert.1 hz with rfl | hz
    · exact ⟨γa, le_max_right _ _, hzγa⟩
    · obtain ⟨γ, hγ, hz⟩ := hG' z hz
      exact ⟨γ, hγ.trans (le_max_left _ _), hz⟩

private theorem hasSFIP_fam (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol) :
    ∀ α, HasSFIP (fam e α) := by
  intro α
  refine WellFoundedLT.induction (motive := fun α => HasSFIP (fam e α)) α fun α ih => ?_
  intro G hG
  rcases G.eq_empty_or_nonempty with rfl | hne
  · simp [Set.infinite_univ]
  · have hG' : ∀ z ∈ G, ∃ γ, γ < α ∧ z = seqX e γ := fun z hz => hG (Finset.mem_coe.2 hz)
    obtain ⟨z0, hz0⟩ := hne
    obtain ⟨γ0, hγ0, -⟩ := hG' z0 hz0
    obtain ⟨β, hβα, hGβ⟩ := exists_bound (P := fun γ => γ < α) (fun a b ha hb => max_lt ha hb)
      (seqX e) G hG' γ0 hγ0
    exact bounded_infinite hp e β (ih β hβα) G hGβ

private theorem hasSFIP_range (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol) :
    HasSFIP (Set.range (seqX e)) := by
  intro G hG
  rcases G.eq_empty_or_nonempty with rfl | hne
  · simp [Set.infinite_univ]
  · have hG' : ∀ z ∈ G, ∃ γ, (fun _ => True) γ ∧ z = seqX e γ := by
      intro z hz
      obtain ⟨γ, hγ⟩ := hG (Finset.mem_coe.2 hz)
      exact ⟨γ, trivial, hγ.symm⟩
    obtain ⟨z0, hz0⟩ := hne
    obtain ⟨γ0, -, -⟩ := hG' z0 hz0
    obtain ⟨β, -, hGβ⟩ := exists_bound (P := fun _ => True) (fun _ _ _ _ => trivial) (seqX e) G hG' γ0 trivial
    exact bounded_infinite hp e β (hasSFIP_fam hp e β) G hGβ

private theorem seq_homog (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol)
    (β : Idx) (hs : HasSFIP (fam e β)) : IsHomogeneous (extCol (e β)) 2 (seqX e β) := by
  have hpi := pseudoPick_spec (hasPI_of_small hp hs (card_fam_lt e β))
  rw [seqX_eq e β]
  exact (pickSub_spec (e β) hpi.1).2.2

/-! ### The main theorem -/

/-- Halbeisen 11.8. If the pseudo-intersection number equals the continuum, then there is a Ramsey
ultrafilter on `ω`. -/
theorem ramsey_ultrafilter_of_pseudoIntersection_eq_continuum :
    pseudoIntersectionNumber = Cardinal.continuum.{0} →
      ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  intro hp
  -- Every colouring of the pairs is the restriction of some `e α`, since the index type has the size of
  -- the set of pair colourings.
  have hcard : #PairCol ≤ #Idx := by
    have h1 : #PairCol = 2 ^ #PairSet := by
      show #(PairSet → Fin 2) = 2 ^ #PairSet
      rw [← Cardinal.power_def]
      simp
    have h2 : #PairSet ≤ ℵ₀ := Cardinal.mk_le_aleph0
    calc #PairCol = 2 ^ #PairSet := h1
      _ ≤ 2 ^ ℵ₀ := Cardinal.power_le_power_left two_ne_zero h2
      _ = Cardinal.continuum.{0} := Cardinal.two_power_aleph0
      _ = #Idx := (Cardinal.mk_ord_toType _).symm
  obtain ⟨f⟩ := (Cardinal.le_def _ _).1 hcard
  have : Nonempty PairCol := ⟨fun _ => 0⟩
  let e : Idx → PairCol := Function.invFun f
  have hsurj : ∀ π : Finset ℕ → Fin 2, ∃ α, e α = restrCol π := fun π =>
    Function.invFun_surjective f.injective (restrCol π)
  -- The sets chosen along the recursion, together with the cofinite sets.
  let G0 : Set (Set ℕ) := Set.range (seqX e) ∪ {s | sᶜ.Finite}
  have hrange := hasSFIP_range hp e
  have hne : (Filter.generate G0).NeBot := by
    rw [Filter.generate_neBot_iff]
    intro t ht htfin
    have hfinE : (t ∩ Set.range (seqX e)).Finite := htfin.subset Set.inter_subset_left
    have hA : (⋂₀ (t ∩ Set.range (seqX e))).Infinite := by
      have hsub : (hfinE.toFinset : Set (Set ℕ)) ⊆ Set.range (seqX e) := by
        intro z hz
        exact ((hfinE.mem_toFinset).1 (Finset.mem_coe.1 hz)).2
      have h := hrange hfinE.toFinset hsub
      have heq : (⋂₀ (t ∩ Set.range (seqX e))) = ⋂ z ∈ hfinE.toFinset, z := by
        ext p
        simp [Set.mem_sInter, Set.Finite.mem_toFinset]
      rw [heq]
      exact h
    let D : Set ℕ := ⋃ s ∈ (t \ Set.range (seqX e)), sᶜ
    have hD : D.Finite := by
      refine Set.Finite.biUnion htfin.sdiff ?_
      intro s hs
      rcases ht hs.1 with h | h
      · exact absurd h hs.2
      · exact h
    obtain ⟨p, hp'⟩ := (hA.sdiff hD).nonempty
    refine ⟨p, Set.mem_sInter.2 fun s hs => ?_⟩
    by_cases hsR : s ∈ Set.range (seqX e)
    · exact hp'.1 s ⟨hs, hsR⟩
    · rcases ht hs with h | h
      · exact absurd h hsR
      · by_contra hps
        exact hp'.2 (Set.mem_iUnion₂.2 ⟨s, ⟨hs, hsR⟩, hps⟩)
  have := hne
  let U : Ultrafilter ℕ := Ultrafilter.of (Filter.generate G0)
  have hmem : ∀ s ∈ G0, s ∈ (U : Filter ℕ) := fun s hs =>
    Filter.le_def.1 (Ultrafilter.of_le _) s (Filter.mem_generate_of_mem hs)
  have hcof : (U : Filter ℕ) ≤ Filter.cofinite := by
    rw [Filter.le_def]
    intro s hs
    exact hmem s (Or.inr (Filter.mem_cofinite.1 hs))
  have hinf : ∀ s ∈ (U : Filter ℕ), s.Infinite := by
    intro s hs hfin
    have hc : sᶜ ∈ (U : Filter ℕ) := hcof (Filter.mem_cofinite.2 (by rw [compl_compl]; exact hfin))
    have h0 := Filter.inter_mem hs hc
    rw [Set.inter_compl_self] at h0
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem h0
    exact hx
  refine ⟨U, ?_⟩
  unfold IsRamseyUltrafilter IsFreeUltrafilter IsFreeFilter IsFilterInInfSubsets
  refine ⟨⟨hinf, hcof⟩, fun π => ?_⟩
  obtain ⟨α, hα⟩ := hsurj π
  refine ⟨seqX e α, hmem _ (Or.inl ⟨α, rfl⟩), ?_⟩
  obtain ⟨c, hc⟩ := seq_homog hp e α (hasSFIP_fam hp e α)
  unfold IsHomogeneous IsMonochromatic
  refine ⟨c, fun s hs => ?_⟩
  have hscard : s.card = 2 := hs.2
  rw [← extCol_restrCol π s hscard, ← hα]
  exact hc s hs

end Halbeisen
