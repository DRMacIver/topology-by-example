/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Glossary.Ch14
import Halbeisen.Ch04
import Halbeisen.Ch09.Part1
import Halbeisen.Ch09.Part2
import Halbeisen.Ch11.Part1

/-!
# `Halbeisen.Ch11.Part2` (part 2 of 2)

This module consolidates 29 items of the library, each in its own section, in dependency order:

* `Halbeisen.Ch11.I11_8`: Halbeisen 11.8: Ramsey ultrafilters from the pseudo-intersection number
* `Halbeisen.Ch11.S_ch_implies_ramsey`: Halbeisen 11.S.ch_implies_ramsey: Ramsey ultrafilters under CH or under p = c
* `Halbeisen.Ch11.I11_17`: Halbeisen 11.17: Ramsey families are happy
* `Halbeisen.Ch11.S_mad_family_happy_remark`: Halbeisen 11.S.mad_family_happy_remark: happy families from mad families
* `Halbeisen.Ch11.I11_18`: Halbeisen 11.18: happy families that are neither Ramsey nor P-families
* `Halbeisen.Ch11.S_image_preimage_form`: Halbeisen 11.S.image_preimage_form: the image of an ultrafilter in preimage form
* `Halbeisen.Ch11.I11_19`: Halbeisen 11.19: the image of an ultrafilter is an ultrafilter
* `Halbeisen.Ch11.I11_20`: Halbeisen 11.20: the Rudin–Keisler order and isomorphism of ultrafilters
* `Halbeisen.Ch11.I11_21`: Halbeisen 11.21: pieces of non-isomorphic ultrafilters that are separated by a bijection
* `Halbeisen.Ch11.I11_22`: Halbeisen 11.22: a fixed ultrafilter image forces a set of fixed points
* `Halbeisen.Ch11.I11_23`: Halbeisen 11.23: mutual Rudin–Keisler reducibility of ultrafilters
* `Halbeisen.Ch11.S_isomorphic_iff_mutual_rk`: Halbeisen 11.S.isomorphic_iff_mutual_rk: isomorphic ultrafilters are mutually Rudin–Keisler reducible
* `Halbeisen.Ch11.I11_24`: Halbeisen 11.24: injectivity on a member of an ultrafilter
* `Halbeisen.Ch11.I11_25`: Halbeisen 11.25: a common Rudin–Keisler upper bound for two free ultrafilters, avoiding P- and Q-points
* `Halbeisen.Ch11.I11_26`: Halbeisen 11.26: a Q-point that is not a P-point from countably many Ramsey ultrafilters
* `Halbeisen.Ch11.I11_27`: Halbeisen 11.27: Ramsey ultrafilters are Rudin–Keisler minimal among free ultrafilters
* `Halbeisen.Ch11.I11_28`: Halbeisen 11.28: Rudin–Keisler reducibility and the Maiden's composed game
* `Halbeisen.Ch11.S_p_points_are_remainder_p_points`: Halbeisen 11.S.p_points_are_remainder_p_points: the P-ultrafilters are the P-points of the space `βω ∖ ω`
* `Halbeisen.Ch11.S_p_points_exist_under_ch`: Halbeisen 11.S.p_points_exist_under_ch: P-points exist under the continuum hypothesis
* `Halbeisen.Ch11.RR079`: Halbeisen, Related Result 79: the existence and number of Ramsey ultrafilters
* `Halbeisen.Ch11.RR081`: Halbeisen, Related Result 81: Weakly Ramsey ultrafilters
* `Halbeisen.Ch11.RR083`: Halbeisen, Related Result 83: the existence of Q-points
* `Halbeisen.Ch11.RR084`: Halbeisen, Related Result 84: pure Q-points and the dominating number
* `Halbeisen.Ch11.RR085`: Halbeisen, Related Result 85: the existence of P-points
* `Halbeisen.Ch11.RR086`: Halbeisen, Related Result 86: simple P_κ-points
* `Halbeisen.Ch11.RR087`: Halbeisen, Related Result 87: rapid filters
* `Halbeisen.Ch11.RR088`: Halbeisen, Related Result 88: rapid ultrafilters that are not P-points
* `Halbeisen.Ch11.RR090`: Halbeisen, Related Result 90: Characterisations of ultrafilters by games
* `Halbeisen.Ch11.RR091`: Halbeisen, Related Result 91: Another characterisation of Ramsey ultrafilters

The items collected here were written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews them and is responsible for them. This file was assembled by
`tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I11_8

/-!
## Halbeisen 11.8: Ramsey ultrafilters from the pseudo-intersection number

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
private def fam_I11_8 (e : Idx → PairCol) (α : Idx) : Set (Set ℕ) :=
  {s | ∃ β, β < α ∧ s = seqX e β}

private theorem seqX_eq (e : Idx → PairCol) (α : Idx) :
    seqX e α = pickSub (pseudoPick (fam_I11_8 e α)) (e α) := by
  rw [seqX, WellFounded.fix_eq]
  unfold fam_I11_8
  congr 3
  ext s
  constructor
  · rintro ⟨β, hβ, rfl⟩
    exact ⟨β, hβ, rfl⟩
  · rintro ⟨β, hβ, rfl⟩
    exact ⟨β, hβ, rfl⟩

private theorem card_fam_lt (e : Idx → PairCol) (α : Idx) :
    #(fam_I11_8 e α) < Cardinal.continuum.{0} := by
  have hfam : fam_I11_8 e α = Set.range (fun γ : Set.Iio α => seqX e γ) := by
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
    (β : Idx) (hs : HasSFIP (fam_I11_8 e β)) :
    IsPseudoIntersection (fam_I11_8 e β) (pseudoPick (fam_I11_8 e β)) ∧
      seqX e β ⊆ pseudoPick (fam_I11_8 e β) ∧ (seqX e β).Infinite := by
  have hpi := pseudoPick_spec (hasPI_of_small hp hs (card_fam_lt e β))
  obtain ⟨h1, h2, -⟩ := pickSub_spec (e β) hpi.1
  rw [seqX_eq e β]
  exact ⟨hpi, h1, h2⟩

/-- Bounded intersections: for a finite family whose members are among the first `β + 1` sets, the
intersection is infinite. -/
private theorem bounded_infinite (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) (e : Idx → PairCol)
    (β : Idx) (hs : HasSFIP (fam_I11_8 e β)) (G : Finset (Set ℕ))
    (hG : ∀ z ∈ G, ∃ γ, γ ≤ β ∧ z = seqX e γ) : (⋂ z ∈ G, z).Infinite := by
  obtain ⟨hpi, hsub, hinf⟩ := seq_spec hp e β hs
  have hfin : ∀ z ∈ G, (seqX e β \ z).Finite := by
    intro z hz
    obtain ⟨γ, hγ, rfl⟩ := hG z hz
    rcases hγ.eq_or_lt with h | h
    · subst h
      simp
    · have hz' : seqX e γ ∈ fam_I11_8 e β := ⟨γ, h, rfl⟩
      have h2 : (pseudoPick (fam_I11_8 e β) \ seqX e γ).Finite := hpi.2 _ hz'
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
    ∀ α, HasSFIP (fam_I11_8 e α) := by
  intro α
  refine WellFoundedLT.induction (motive := fun α => HasSFIP (fam_I11_8 e α)) α fun α ih => ?_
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
    (β : Idx) (hs : HasSFIP (fam_I11_8 e β)) : IsHomogeneous (extCol (e β)) 2 (seqX e β) := by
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

end I11_8

section S_ch_implies_ramsey

/-!
## Halbeisen 11.S.ch_implies_ramsey: Ramsey ultrafilters under CH or under p = c

The item remarks that under the continuum hypothesis, or more generally when the pseudo-intersection number
equals the continuum, a Ramsey ultrafilter on `ω` can be constructed easily. The continuum hypothesis is the
book's example and the equality `𝔭 = 𝔠` the weaker assumption, so each is stated as its own theorem. Both
use the glossary notions `CH`, `pseudoIntersectionNumber` and `IsRamseyUltrafilter`; the existence claim is
the conclusion of each theorem.

The proof of the weaker statement runs as follows. There are `𝔠` colourings of pairs. Enumerate them by the
ordinals below `𝔠.ord`, and build by transfinite recursion a sequence of infinite sets that is decreasing
modulo finite sets. At a successor stage, the next set is an infinite subset of the previous one that is
homogeneous for the colouring of that stage (Ramsey's theorem for pairs). At a limit stage, the next set is a
pseudo-intersection of the earlier ones; this exists because fewer than `𝔭 = 𝔠` sets with the finite
intersection property have a pseudo-intersection. The sets generate a filter which, together with the
cofinite sets, has the finite intersection property, and any ultrafilter extending it is a free ultrafilter
containing a homogeneous set for every colouring. The continuum hypothesis gives `𝔭 = 𝔠`, because
`ℵ₁ ≤ 𝔭` (Chapter 9) and `𝔭 ≤ 𝔠` always holds.
-/

namespace Halbeisen

open Set

/-! ### Chosen sets

`homogSel` and `pseudoSel` select, by choice, the sets the recursion needs. They are total: outside their
hypotheses they return a default value, and the invariants below never rely on that default. -/

open Classical in
/-- A chosen infinite subset of `S` that is homogeneous for the colouring `π` of pairs. -/
private noncomputable def homogSel_S_ch_implies_ramsey (S : Set ℕ) (π : Finset ℕ → Fin 2) : Set ℕ :=
  if h : S.Infinite then Classical.choose (ramsey_original S h 2 2 (by norm_num) π) else S

private lemma homogSel_spec_S_ch_implies_ramsey {S : Set ℕ} (hS : S.Infinite) (π : Finset ℕ → Fin 2) :
    homogSel_S_ch_implies_ramsey S π ⊆ S ∧ (homogSel_S_ch_implies_ramsey S π).Infinite ∧ IsHomogeneous π 2 (homogSel_S_ch_implies_ramsey S π) := by
  unfold homogSel_S_ch_implies_ramsey
  simp only [hS, ↓reduceDIte]
  exact Classical.choose_spec (ramsey_original S hS 2 2 (by norm_num) π)

open Classical in
/-- A chosen pseudo-intersection of a family, when one exists. -/
private noncomputable def pseudoSel_S_ch_implies_ramsey (F : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection F then Classical.choose h else univ

private lemma pseudoSel_spec_S_ch_implies_ramsey {F : Set (Set ℕ)} (h : HasPseudoIntersection F) :
    IsPseudoIntersection F (pseudoSel_S_ch_implies_ramsey F) := by
  unfold pseudoSel_S_ch_implies_ramsey
  simp only [h, ↓reduceDIte]
  exact Classical.choose_spec h

/-! ### Almost inclusion -/

private lemma almostSubset_refl' (x : Set ℕ) : AlmostSubset x x := by
  unfold AlmostSubset
  simp

private lemma almostSubset_of_subset {x y z : Set ℕ} (h : x ⊆ y) (hyz : AlmostSubset y z) :
    AlmostSubset x z := by
  unfold AlmostSubset at *
  exact Set.Finite.subset hyz (Set.sdiff_subset_sdiff_left h)

/-! ### Families with the sfip from chains -/

/-- Finite subfamilies of an almost-decreasing family of infinite sets have an infinite intersection. The
strengthened statement: some `z` (either `univ` or a member of the family) is infinite and almost contained
in the intersection of the subfamily. -/
private lemma exists_almostSubset_inter {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, AlmostSubset x y ∨ AlmostSubset y x) (G : Finset (Set ℕ)) :
    (G : Set (Set ℕ)) ⊆ R → ∃ z : Set ℕ, (z = univ ∨ z ∈ R) ∧ z.Infinite ∧ AlmostSubset z (⋂ x ∈ G, x) := by
  induction G using Finset.induction_on with
  | empty =>
    intro _
    exact ⟨univ, Or.inl rfl, Set.infinite_univ, by simp [AlmostSubset]⟩
  | @insert a G haG ih =>
    intro hG
    have hG' : (G : Set (Set ℕ)) ⊆ R := fun x hx => hG (by simp [hx])
    obtain ⟨z, hz, hzi, hzG⟩ := ih hG'
    have ha : a ∈ R := hG (by simp)
    have hainf : a.Infinite := hinf a ha
    rw [Finset.set_biInter_insert]
    rcases hz with rfl | hzR
    · refine ⟨a, Or.inr ha, hainf, ?_⟩
      unfold AlmostSubset at *
      refine Set.Finite.subset hzG ?_
      intro n hn
      exact ⟨mem_univ _, fun hI => hn.2 ⟨hn.1, hI⟩⟩
    · rcases hchain a ha z hzR with h | h
      · refine ⟨a, Or.inr ha, hainf, ?_⟩
        unfold AlmostSubset at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hnz : n ∈ z
        · exact Or.inr ⟨hnz, fun hI => hn.2 ⟨hn.1, hI⟩⟩
        · exact Or.inl ⟨hn.1, hnz⟩
      · refine ⟨z, Or.inr hzR, hzi, ?_⟩
        unfold AlmostSubset at *
        refine Set.Finite.subset (Set.Finite.union h hzG) ?_
        intro n hn
        by_cases hna : n ∈ a
        · exact Or.inr ⟨hn.1, fun hI => hn.2 ⟨hna, hI⟩⟩
        · exact Or.inl ⟨hn.1, hna⟩

private lemma hasSFIP_of_chain {R : Set (Set ℕ)} (hinf : ∀ x ∈ R, x.Infinite)
    (hchain : ∀ x ∈ R, ∀ y ∈ R, AlmostSubset x y ∨ AlmostSubset y x) : HasSFIP R := by
  intro G hG
  obtain ⟨z, -, hzi, hzG⟩ := exists_almostSubset_inter hinf hchain G hG
  by_contra hfin
  have hIf : (⋂ x ∈ G, x).Finite := Set.not_infinite.1 hfin
  apply hzi
  refine Set.Finite.subset (Set.Finite.union hzG hIf) ?_
  intro n hn
  by_cases h : n ∈ ⋂ x ∈ G, x
  · exact Or.inr h
  · exact Or.inl ⟨hn, h⟩

/-- A family of cardinality below `𝔭` with the sfip has a pseudo-intersection. -/
private lemma hasPseudo_of_small {F : Set (Set ℕ)} (hs : HasSFIP F)
    (hlt : Cardinal.mk F < pseudoIntersectionNumber) : HasPseudoIntersection F := by
  by_contra hn
  exact absurd (pseudoIntersectionNumber_le_of_witness hs.subset_infSubsets hs hn) (not_le.2 hlt)

/-! ### The transfinite recursion -/

open Classical in
/-- One step of the recursion: at a successor `succ β`, a homogeneous infinite subset of the set at `β` for
the colouring `col β`; otherwise a pseudo-intersection of the sets at the smaller ordinals. -/
private noncomputable def seqStep_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0})
    (prev : (γ : Ordinal.{0}) → γ < α → Set ℕ) : Set ℕ :=
  if h : ∃ β, Order.succ β = α then
    homogSel_S_ch_implies_ramsey (prev (Classical.choose h) ((Order.lt_succ (Classical.choose h)).trans_eq (Classical.choose_spec h)))
      (col (Classical.choose h))
  else pseudoSel_S_ch_implies_ramsey (Set.range fun γ : Set.Iio α => prev γ.1 γ.2)

private noncomputable def seqG_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (wellFounded_lt) (seqStep_S_ch_implies_ramsey col) α

private lemma seqG_eq_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0}) :
    seqG_S_ch_implies_ramsey col α = seqStep_S_ch_implies_ramsey col α (fun γ _ => seqG_S_ch_implies_ramsey col γ) := by
  unfold seqG_S_ch_implies_ramsey
  exact WellFounded.fix_eq _ _ _

private lemma succ_injective_ord_S_ch_implies_ramsey {a b : Ordinal.{0}} (h : Order.succ a = Order.succ b) : a = b := by
  rcases lt_trichotomy a b with hab | hab | hab
  · have h1 : Order.succ a ≤ b := Order.succ_le_of_lt hab
    rw [h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ b))
  · exact hab
  · have h1 : Order.succ b ≤ a := Order.succ_le_of_lt hab
    rw [← h] at h1
    exact absurd h1 (not_le.2 (Order.lt_succ a))

private lemma seqG_succ_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2) (β : Ordinal.{0}) :
    seqG_S_ch_implies_ramsey col (Order.succ β) = homogSel_S_ch_implies_ramsey (seqG_S_ch_implies_ramsey col β) (col β) := by
  rw [seqG_eq_S_ch_implies_ramsey]
  unfold seqStep_S_ch_implies_ramsey
  have h : ∃ γ, Order.succ γ = Order.succ β := ⟨β, rfl⟩
  simp only [h, ↓reduceDIte]
  have hc : Classical.choose h = β := succ_injective_ord_S_ch_implies_ramsey (Classical.choose_spec h)
  rw [hc]

private lemma seqG_limit_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2) (α : Ordinal.{0})
    (hα : ¬ ∃ β, Order.succ β = α) :
    seqG_S_ch_implies_ramsey col α = pseudoSel_S_ch_implies_ramsey (Set.range fun γ : Set.Iio α => seqG_S_ch_implies_ramsey col γ.1) := by
  rw [seqG_eq_S_ch_implies_ramsey]
  unfold seqStep_S_ch_implies_ramsey
  simp only [hα, ↓reduceDIte]

/-- The cardinality of the sets at the ordinals below `α` is below `𝔭` when `α < 𝔠.ord` and `𝔭 = 𝔠`. -/
private lemma card_range_lt {α : Ordinal.{0}} (hα : α < Cardinal.ord Cardinal.continuum.{0})
    (f : Ordinal.{0} → Set ℕ) (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    Cardinal.mk (Set.range fun γ : Set.Iio α => f γ.1) < pseudoIntersectionNumber := by
  rw [hp]
  have h1 := Cardinal.mk_range_le_lift (f := fun γ : Set.Iio α => f γ.1)
  have h2 : Cardinal.mk (Set.Iio α) = Cardinal.lift.{1} α.card := Ordinal.cardinalMk_Iio α
  have h3 : α.card < Cardinal.continuum.{0} := Cardinal.lt_ord.1 hα
  have h4 : Cardinal.lift.{1} α.card < Cardinal.lift.{1} Cardinal.continuum.{0} := Cardinal.lift_lt.2 h3
  apply Cardinal.lift_lt.1
  calc Cardinal.lift.{1} (Cardinal.mk (Set.range fun γ : Set.Iio α => f γ.1))
      ≤ Cardinal.lift.{1} (Cardinal.mk (Set.Iio α)) := by
        simpa using h1
    _ = Cardinal.lift.{1} α.card := by rw [h2]; simp
    _ < Cardinal.lift.{1} Cardinal.continuum.{0} := h4

/-- The sets of the recursion, for ordinals below `𝔠.ord`, form a decreasing family of infinite sets, and each
is a pseudo-intersection of the earlier ones (or, at a successor, a homogeneous subset of its predecessor). -/
private lemma seqG_good_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2)
    (hp : pseudoIntersectionNumber = Cardinal.continuum.{0}) :
    ∀ α : Ordinal.{0}, α < Cardinal.ord Cardinal.continuum.{0} →
      (seqG_S_ch_implies_ramsey col α).Infinite ∧ ∀ γ, γ ≤ α → AlmostSubset (seqG_S_ch_implies_ramsey col α) (seqG_S_ch_implies_ramsey col γ) := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro hα
    by_cases hs : ∃ β, Order.succ β = α
    · obtain ⟨β, rfl⟩ := hs
      have hβo : β < Cardinal.ord Cardinal.continuum.{0} := (Order.lt_succ β).trans hα
      obtain ⟨hβinf, hβle⟩ := ih β (Order.lt_succ β) hβo
      obtain ⟨hsub, hinf, -⟩ := homogSel_spec_S_ch_implies_ramsey hβinf (col β)
      rw [seqG_succ_S_ch_implies_ramsey]
      refine ⟨hinf, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact almostSubset_of_subset hsub (hβle γ (Order.lt_succ_iff.1 h))
      · subst h
        rw [seqG_succ_S_ch_implies_ramsey]
        exact almostSubset_refl' _
    · have hy : IsPseudoIntersection (Set.range fun γ : Set.Iio α => seqG_S_ch_implies_ramsey col γ.1) (seqG_S_ch_implies_ramsey col α) := by
        rw [seqG_limit_S_ch_implies_ramsey col α hs]
        have hmem : ∀ x ∈ Set.range fun γ : Set.Iio α => seqG_S_ch_implies_ramsey col γ.1, x.Infinite := by
          rintro x ⟨⟨γ, hγ⟩, rfl⟩
          exact (ih γ hγ (hγ.trans hα)).1
        have hchain : ∀ x ∈ Set.range fun γ : Set.Iio α => seqG_S_ch_implies_ramsey col γ.1,
            ∀ y ∈ Set.range fun γ : Set.Iio α => seqG_S_ch_implies_ramsey col γ.1, AlmostSubset x y ∨ AlmostSubset y x := by
          rintro x ⟨⟨γ, hγ⟩, rfl⟩ y ⟨⟨δ, hδ⟩, rfl⟩
          rcases le_total γ δ with h | h
          · exact Or.inr ((ih δ hδ (hδ.trans hα)).2 γ h)
          · exact Or.inl ((ih γ hγ (hγ.trans hα)).2 δ h)
        have hs' := hasSFIP_of_chain hmem hchain
        have hlt := card_range_lt hα (fun γ => seqG_S_ch_implies_ramsey col γ) hp
        have hpseudo := hasPseudo_of_small hs' hlt
        exact pseudoSel_spec_S_ch_implies_ramsey hpseudo
      refine ⟨hy.1, fun γ hγ => ?_⟩
      rcases lt_or_eq_of_le hγ with h | h
      · exact hy.2 _ ⟨⟨γ, h⟩, rfl⟩
      · rw [h]
        exact almostSubset_refl' _

/-! ### The enumeration of colourings -/

open Classical in
/-- An enumeration of all colourings of pairs by the ordinals below `𝔠.ord` (the default colouring is used
outside this range). -/
private noncomputable def colOf (ε : Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2))
    (α : Ordinal.{0}) : Finset ℕ → Fin 2 :=
  if h : α < Cardinal.ord Cardinal.continuum.{0} then ε ⟨α, h⟩ else fun _ => 0

private lemma colOf_surj (ε : Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2))
    (π : Finset ℕ → Fin 2) : ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ colOf ε α = π := by
  have h : (ε.symm π).1 < Cardinal.ord Cardinal.continuum.{0} := (ε.symm π).2
  refine ⟨(ε.symm π).1, h, ?_⟩
  unfold colOf
  simp only [h, ↓reduceDIte]
  simp

private lemma colEquiv_nonempty :
    Nonempty (Set.Iio (Cardinal.ord Cardinal.continuum.{0}) ≃ (Finset ℕ → Fin 2)) := by
  have hC : Cardinal.mk (Finset ℕ → Fin 2) = Cardinal.continuum.{0} := by
    have h1 : Cardinal.mk (Finset ℕ → Fin 2) = Cardinal.mk (Fin 2) ^ Cardinal.mk (Finset ℕ) :=
      (Cardinal.power_def (Fin 2) (Finset ℕ)).symm
    rw [h1]
    simp [Cardinal.two_power_aleph0]
  have hI : Cardinal.mk (Set.Iio (Cardinal.ord Cardinal.continuum.{0})) =
      Cardinal.lift.{1} Cardinal.continuum.{0} := by
    rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord]
  exact Cardinal.lift_mk_eq'.1 (by rw [hI, hC]; simp)

/-! ### The ultrafilter -/

/-- Given the recursion over an enumeration of all colourings, the filter generated by its sets and the
cofinite sets extends to a free ultrafilter containing a homogeneous set for every colouring. -/
private lemma exists_ramsey_of_seq_S_ch_implies_ramsey (col : Ordinal.{0} → Finset ℕ → Fin 2)
    (hsurj : ∀ π : Finset ℕ → Fin 2, ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ col α = π)
    (hgood : ∀ α : Ordinal.{0}, α < Cardinal.ord Cardinal.continuum.{0} →
      (seqG_S_ch_implies_ramsey col α).Infinite ∧ ∀ γ, γ ≤ α → AlmostSubset (seqG_S_ch_implies_ramsey col α) (seqG_S_ch_implies_ramsey col γ)) :
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  let S : Set (Set ℕ) := {x | ∃ α, α < Cardinal.ord Cardinal.continuum.{0} ∧ x = seqG_S_ch_implies_ramsey col α}
  have hSinf : ∀ x ∈ S, x.Infinite := by
    rintro x ⟨α, hα, rfl⟩
    exact (hgood α hα).1
  have hSchain : ∀ x ∈ S, ∀ y ∈ S, AlmostSubset x y ∨ AlmostSubset y x := by
    rintro x ⟨α, hα, rfl⟩ y ⟨β, hβ, rfl⟩
    rcases le_total α β with h | h
    · exact Or.inr ((hgood β hβ).2 α h)
    · exact Or.inl ((hgood α hα).2 β h)
  have hSS : HasSFIP S := hasSFIP_of_chain hSinf hSchain
  have hfin : ∀ t ⊆ S, t.Finite → (⋂₀ t).Infinite := by
    intro t ht hfin
    have h := hSS hfin.toFinset (by simpa using ht)
    convert h using 1
    ext x
    simp
  let F : Filter ℕ := Filter.generate S ⊓ Filter.cofinite
  have hF : F.NeBot := by
    rw [Filter.inf_neBot_iff]
    intro s hs t ht
    obtain ⟨T, hTS, hTfin, hTs⟩ := Filter.mem_generate_iff.1 hs
    have hsinf : s.Infinite := Set.Infinite.mono hTs (hfin T hTS hTfin)
    have h2 := hsinf.sdiff (Filter.mem_cofinite.1 ht)
    rw [Set.sdiff_compl] at h2
    exact h2.nonempty
  have := hF
  let U : Ultrafilter ℕ := Ultrafilter.of F
  have hUF : ∀ s ∈ F, s ∈ (U : Filter ℕ) := fun s hs => Filter.le_def.1 (Ultrafilter.of_le F) s hs
  have hmemS : ∀ s ∈ S, s ∈ (U : Filter ℕ) := fun s hs =>
    hUF s (Filter.mem_inf_of_left (Filter.mem_generate_of_mem hs))
  refine ⟨U, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · intro x hx
      by_contra hxi
      have hxf : x.Finite := Set.not_infinite.1 hxi
      have h1 : xᶜ ∈ (U : Filter ℕ) :=
        hUF _ (Filter.mem_inf_of_right (Filter.mem_cofinite.2 (by rwa [compl_compl])))
      have h3 := Filter.inter_mem hx h1
      rw [Set.inter_compl_self] at h3
      exact Set.not_nonempty_empty (Filter.nonempty_of_mem h3)
    · intro s hs
      exact hUF s (Filter.mem_inf_of_right (Filter.mem_cofinite.2 hs))
  · intro π
    obtain ⟨α, hα, hcol⟩ := hsurj π
    have hlim : Order.IsSuccLimit (Cardinal.ord Cardinal.continuum.{0}) :=
      Cardinal.isSuccLimit_ord Cardinal.aleph0_le_continuum
    have hsucc : Order.succ α < Cardinal.ord Cardinal.continuum.{0} := hlim.succ_lt hα
    have hxS : seqG_S_ch_implies_ramsey col (Order.succ α) ∈ S := ⟨Order.succ α, hsucc, rfl⟩
    refine ⟨seqG_S_ch_implies_ramsey col (Order.succ α), hmemS _ hxS, ?_⟩
    rw [seqG_succ_S_ch_implies_ramsey, hcol]
    exact (homogSel_spec_S_ch_implies_ramsey (hgood α hα).1 π).2.2

/-! ### The theorems -/

/-- Halbeisen 11.S.ch_implies_ramsey. Under the continuum hypothesis, there is a Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  intro hCH
  have hCH' : Cardinal.aleph.{0} 1 = Cardinal.continuum.{0} := hCH
  have hp : pseudoIntersectionNumber = Cardinal.continuum.{0} := by
    apply le_antisymm pseudoIntersectionNumber_le_continuum
    have h := aleph_one_le_pseudoIntersectionNumber
    rw [hCH'] at h
    exact h
  obtain ⟨ε⟩ := colEquiv_nonempty
  exact exists_ramsey_of_seq_S_ch_implies_ramsey (colOf ε) (colOf_surj ε) (seqG_good_S_ch_implies_ramsey (colOf ε) hp)

/-- Halbeisen 11.S.ch_implies_ramsey. If the pseudo-intersection number equals the continuum, then there is a
Ramsey ultrafilter on `ω`. -/
theorem exists_ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum :
    pseudoIntersectionNumber = Cardinal.continuum.{0} → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U := by
  intro hp
  obtain ⟨ε⟩ := colEquiv_nonempty
  exact exists_ramsey_of_seq_S_ch_implies_ramsey (colOf ε) (colOf_surj ε) (seqG_good_S_ch_implies_ramsey (colOf ε) hp)

end Halbeisen

end S_ch_implies_ramsey

section I11_17

/-!
## Halbeisen 11.17: Ramsey families are happy

The item states that every Ramsey family of subsets of `ω` is happy. Both notions are glossary definitions:
`IsRamseyFamily` (a free family on which the Maiden has no winning strategy in the game `G_E`) and
`IsHappyFamily` (a free family which, for every family of infinite sets indexed by finite sets whose filter
lies inside it, contains a set diagonalising that family). The statement is one implication between them.

The proof is by contraposition. Suppose `E` is free but not happy: there is a family `f` of infinite sets
indexed by finite sets, whose generated filter lies in `E`, and no member of `E` diagonalises `f`. The Maiden
can then play into `E` as follows. Before her first move, and after Death's moves so far, she plays the
intersection of the sets `f s` over all finite sets `s` contained in the initial segment `{0, …, b}`, where `b`
is the largest of Death's moves so far (`b = 0` before any move). This is a finite intersection of members of
the generated filter, so it lies in `E`, and it shrinks as the game proceeds. The set of Death's moves then
diagonalises `f`; so if Death's moves formed a member of `E`, that member would be a diagonalising set in `E`,
which is impossible. Hence Death wins no run in which he keeps to his rules, and the Maiden's strategy is
winning, contradicting that `E` is Ramsey.

The book's strategy intersects over the subsets of Death's moves so far. Here the intersection runs over all
subsets of the initial segment up to Death's last move. This is needed for the diagonal condition, which is
required for every finite `s` whose largest element is a Death move, not only for sets built from Death's moves.
Mathlib has no counterpart of these notions.
-/

namespace Halbeisen

/-! ### Helpers for the Maiden's strategy -/

/-- The largest of Death's moves in a list of completed rounds, and `0` for the empty list. -/
private def deathBound (h : List (Set ℕ × ℕ)) : ℕ :=
  h.foldl (fun b p => max b p.2) 0

/-- The intersection of the sets `f s` over the finite sets `s` contained in `{0, …, b}`. -/
private def sigmaOf (f : Finset ℕ → Set ℕ) (b : ℕ) : Set ℕ :=
  ⋂ s ∈ (Finset.range (b + 1)).powerset, f s

/-- Each `sigmaOf f b` is a finite intersection of members of the filter generated by the range of `f`. -/
private lemma sigmaOf_mem_fil (f : Finset ℕ → Set ℕ) (b : ℕ) :
    sigmaOf f b ∈ fil (Set.range f) := by
  unfold sigmaOf
  refine (Filter.biInter_finset_mem _).2 fun s _ => ?_
  exact Filter.GenerateSets.basic (Set.mem_range_self s)

/-- The intersections shrink as the bound grows. -/
private lemma sigmaOf_anti (f : Finset ℕ → Set ℕ) {b b' : ℕ} (h : b ≤ b') :
    sigmaOf f b' ⊆ sigmaOf f b := by
  intro x hx
  simp only [sigmaOf, Set.mem_iInter₂, Finset.mem_powerset] at hx ⊢
  intro s hs
  exact hx s (hs.trans (Finset.range_subset_range.2 (by omega)))

/-- Membership in `sigmaOf f b` gives membership in each `f s` with `s` inside `{0, …, b}`. -/
private lemma mem_sigmaOf {f : Finset ℕ → Set ℕ} {b : ℕ} {x : ℕ} {s : Finset ℕ}
    (hs : s ⊆ Finset.range (b + 1)) (hx : x ∈ sigmaOf f b) : x ∈ f s :=
  Set.mem_iInter₂.1 hx s (Finset.mem_powerset.2 hs)

private lemma deathBound_succ (h : List (Set ℕ × ℕ)) (p : Set ℕ × ℕ) :
    deathBound (h ++ [p]) = max (deathBound h) p.2 := by
  simp [deathBound]

private lemma runHistory_succ_I11_17 {α β : Type} (r : Run α β) (n : ℕ) :
    runHistory r (n + 1) = runHistory r n ++ [r n] := by
  simp [runHistory, List.range_succ]

/-- Every Death move made before round `n` is at most the bound on the history of length `n`. -/
private lemma le_deathBound_of_lt (r : Run (Set ℕ) ℕ) :
    ∀ n k, k < n → (r k).2 ≤ deathBound (runHistory r n) := by
  intro n
  induction n with
  | zero => intro k hk; exact absurd hk (Nat.not_lt_zero _)
  | succ n ih =>
    intro k hk
    rw [runHistory_succ_I11_17, deathBound_succ]
    rcases Nat.lt_succ_iff_lt_or_eq.1 hk with hk' | hk'
    · exact le_trans (ih k hk') (le_max_left _ _)
    · subst hk'
      exact le_max_right _ _

/-- The Maiden's strategy: after the history `h`, play `sigmaOf f` at the largest of Death's moves in `h`. -/
private def maidenStrategyOf (f : Finset ℕ → Set ℕ) : MaidenStrategy (Set ℕ) ℕ :=
  fun h => sigmaOf f (deathBound h)

/-- Halbeisen 11.17. Every Ramsey family of subsets of `ω` is a happy family. -/
theorem isHappyFamily_of_isRamseyFamily {E : Set (Set ℕ)} (hE : IsRamseyFamily E) :
    IsHappyFamily E := by
  obtain ⟨hfree, hnot⟩ := hE
  refine ⟨hfree, fun f _hfin hfil => ?_⟩
  by_contra hno
  apply hnot
  have hinto : IsStrategyInto E (maidenStrategyOf f) := by
    intro h _
    exact hfil _ (sigmaOf_mem_fil f _)
  refine ⟨maidenStrategyOf f, hinto, ?_⟩
  unfold IsWinningStrategy
  intro r hfollow hdeath
  unfold maidenDeathLegal at hdeath
  have hmove : ∀ n, (r n).1 = sigmaOf f (deathBound (runHistory r n)) := fun n => hfollow n
  have hstrict : StrictMono (fun n => (r n).2) := strictMono_nat_of_lt_succ fun n => (hdeath n).2
  constructor
  · intro i
    refine ⟨?_, (hdeath i).1, ?_, (hdeath i).2⟩
    · rw [hmove i]
      exact hfil _ (sigmaOf_mem_fil f _)
    · have hb : deathBound (runHistory r i) ≤ deathBound (runHistory r (i + 1)) := by
        rw [runHistory_succ_I11_17, deathBound_succ]
        exact le_max_left _ _
      rw [hmove i, hmove (i + 1)]
      exact sigmaOf_anti f hb
  · intro hwin
    unfold maidenDeathWins at hwin
    apply hno
    refine ⟨Set.range fun i => (r i).2, hwin, ?_⟩
    refine ⟨?_, ?_⟩
    · rintro _ ⟨i, rfl⟩
      have h1 : (r i).2 ∈ (r i).1 := (hdeath i).1
      rw [hmove i] at h1
      exact mem_sigmaOf (Finset.empty_subset _) h1
    · intro s hs
      obtain ⟨k, hk⟩ := hs
      have hk' : (r k).2 = bar s := hk
      rintro a ⟨⟨i, rfl⟩, hlt⟩
      simp only [Set.mem_Iio, not_lt] at hlt
      have hki : k < i := by
        by_contra hik
        have hik' : i ≤ k := not_lt.1 hik
        have hle : (r i).2 ≤ (r k).2 := hstrict.monotone hik'
        omega
      have hsub : s ⊆ Finset.range (deathBound (runHistory r i) + 1) := by
        intro x hx
        rw [Finset.mem_range]
        have h1 : x ≤ bar s := Finset.le_sup (f := id) hx
        have h2 := le_deathBound_of_lt r i k hki
        omega
      have hmem : (r i).2 ∈ (r i).1 := (hdeath i).1
      rw [hmove i] at hmem
      exact mem_sigmaOf hsub hmem

end Halbeisen

end I11_17

section S_mad_family_happy_remark

/-!
## Halbeisen 11.S.mad_family_happy_remark: happy families from mad families

The item first recalls proposition 11.4: every mad family induces a happy family, namely the positive sets of
its mad filter. That recall is already stated in the file for 11.4 (`positiveSets_madFilter_isHappyFamily`) and is
not restated here. The item's own claim is that this construction yields happy families that are not Ramsey
families, and in fact not even P-families; this is what the proof of proposition 11.18 establishes. The claims are
stated with the glossary notions `madFilter`, `positiveSets`, `IsHappyFamily`, `IsRamseyFamily` and `IsPFamily`.

The mad condition on the family is kept explicitly (`IsMADFamily A`), because the glossary definition of the mad
filter is given for every family. The book's standing condition that the filter of positive sets lies in `[ω]^ω`
is not added as a hypothesis: for a mad family it is a consequence of the definitions, so the statements use the
glossary notions unchanged.

Reading choice: the remark says the happy families it produces are not Ramsey, and in fact are not even P-families.
The item's stronger claim is one coupled statement about a single mad family: its positive sets are happy, not
Ramsey and not a P-family. That coupled statement is a theorem of its own. The two separate existentials are kept
as weaker consequences. No implication between Ramsey families and P-families is assumed.

No deferred parts are formalized. No hypothesis is added beyond the book's own mad condition.
-/

namespace Halbeisen


/-! ### Coding finite sequences of naturals -/

/-- The code of a finite sequence of naturals: fold the entries from the left, pairing the running code with each
entry and adding one. Appending an entry strictly increases the code. -/
private def h18_code_S_mad_family_happy_remark (l : List ℕ) : ℕ :=
  l.foldl (fun c a => Nat.pair c a + 1) 0

private lemma h18_code_nil_S_mad_family_happy_remark : h18_code_S_mad_family_happy_remark [] = 0 := rfl

private lemma h18_code_snoc_S_mad_family_happy_remark (l : List ℕ) (a : ℕ) :
    h18_code_S_mad_family_happy_remark (l ++ [a]) = Nat.pair (h18_code_S_mad_family_happy_remark l) a + 1 := by
  simp [h18_code_S_mad_family_happy_remark, List.foldl_append]

/-- Codes increase along initial segments. -/
private lemma h18_code_prefix_S_mad_family_happy_remark {l l' : List ℕ} (h : l <+: l') : h18_code_S_mad_family_happy_remark l ≤ h18_code_S_mad_family_happy_remark l' := by
  obtain ⟨t, rfl⟩ := h
  induction t using List.reverseRecOn with
  | nil => simp
  | append_singleton t a ih =>
    rw [← List.append_assoc, h18_code_snoc_S_mad_family_happy_remark]
    have := Nat.left_le_pair (h18_code_S_mad_family_happy_remark (l ++ t)) a
    omega

/-- Distinct finite sequences have distinct codes. -/
private lemma h18_code_injective_S_mad_family_happy_remark : Function.Injective h18_code_S_mad_family_happy_remark := by
  intro l
  induction l using List.reverseRecOn with
  | nil =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil => rfl
    | append_singleton t b =>
      rw [h18_code_nil_S_mad_family_happy_remark, h18_code_snoc_S_mad_family_happy_remark] at h
      omega
  | append_singleton t a ih =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil =>
      rw [h18_code_nil_S_mad_family_happy_remark, h18_code_snoc_S_mad_family_happy_remark] at h
      omega
    | append_singleton u b =>
      rw [h18_code_snoc_S_mad_family_happy_remark, h18_code_snoc_S_mad_family_happy_remark] at h
      obtain ⟨h1, h2⟩ :=
        Nat.pair_eq_pair.1 (by omega : Nat.pair (h18_code_S_mad_family_happy_remark t) a = Nat.pair (h18_code_S_mad_family_happy_remark u) b)
      rw [ih h1, h2]

/-! ### Initial segments of a function `ℕ → ℕ` -/

/-- The initial segment of length `n` of a function, as a list. -/
private def h18_seg_S_mad_family_happy_remark (f : ℕ → ℕ) (n : ℕ) : List ℕ :=
  (List.range n).map f

private lemma h18_seg_succ_S_mad_family_happy_remark (f : ℕ → ℕ) (n : ℕ) :
    h18_seg_S_mad_family_happy_remark f (n + 1) = h18_seg_S_mad_family_happy_remark f n ++ [f n] := by
  simp [h18_seg_S_mad_family_happy_remark, List.range_succ]

private lemma h18_seg_length_S_mad_family_happy_remark (f : ℕ → ℕ) (n : ℕ) : (h18_seg_S_mad_family_happy_remark f n).length = n := by
  simp [h18_seg_S_mad_family_happy_remark]

private lemma h18_seg_prefix_S_mad_family_happy_remark (f : ℕ → ℕ) {n m : ℕ} (h : n ≤ m) : h18_seg_S_mad_family_happy_remark f n <+: h18_seg_S_mad_family_happy_remark f m := by
  induction m, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ m _ ih => exact ih.trans (by rw [h18_seg_succ_S_mad_family_happy_remark]; exact List.prefix_append _ _)

/-- Appending the value at position `n` strictly increases the code. -/
private lemma h18_code_seg_lt_S_mad_family_happy_remark (f : ℕ → ℕ) (n : ℕ) :
    h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f n) < h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f (n + 1)) := by
  rw [h18_seg_succ_S_mad_family_happy_remark, h18_code_snoc_S_mad_family_happy_remark]
  have := Nat.left_le_pair (h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f n)) (f n)
  omega

/-- The value at position `n` is below the code of the segment of length `n + 1`. -/
private lemma h18_seg_value_lt_S_mad_family_happy_remark (f : ℕ → ℕ) (n : ℕ) : f n < h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f (n + 1)) := by
  rw [h18_seg_succ_S_mad_family_happy_remark, h18_code_snoc_S_mad_family_happy_remark]
  have := Nat.right_le_pair (h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f n)) (f n)
  omega

/-- Two functions agree below `n` when their segments of length `n` and `m ≥ n` are both initial segments of
one list. -/
private lemma h18_agree_S_mad_family_happy_remark {f g : ℕ → ℕ} {n m : ℕ} {τ : List ℕ} (h1 : h18_seg_S_mad_family_happy_remark f n <+: τ)
    (h2 : h18_seg_S_mad_family_happy_remark g m <+: τ) (hnm : n ≤ m) : ∀ i < n, f i = g i := by
  intro i hi
  have h3 : h18_seg_S_mad_family_happy_remark f n <+: h18_seg_S_mad_family_happy_remark g m :=
    List.prefix_of_prefix_length_le h1 h2 (by rw [h18_seg_length_S_mad_family_happy_remark, h18_seg_length_S_mad_family_happy_remark]; exact hnm)
  have h4 := h3.getElem (by rw [h18_seg_length_S_mad_family_happy_remark]; exact hi)
  simpa [h18_seg_S_mad_family_happy_remark] using h4

/-! ### The sets attached to sequences -/

/-- The codes of the finite sequences that extend `σ`. -/
private def h18_nodeSet_S_mad_family_happy_remark (σ : List ℕ) : Set ℕ :=
  {k | ∃ τ : List ℕ, σ <+: τ ∧ h18_code_S_mad_family_happy_remark τ = k}

/-- The set attached to a function `f : ℕ → ℕ`: for each `n`, the codes of extensions of the segment of length `n`
that are below the code of the segment of length `n + 1`. -/
private def h18_xfam_S_mad_family_happy_remark (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ n : ℕ, k ∈ h18_nodeSet_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f n) ∧ k < h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f (n + 1))}

private lemma h18_xfam_infinite_S_mad_family_happy_remark (f : ℕ → ℕ) : (h18_xfam_S_mad_family_happy_remark f).Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n => h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f n)) (strictMono_nat_of_lt_succ (h18_code_seg_lt_S_mad_family_happy_remark f)).injective ?_
  intro n
  exact ⟨n, ⟨h18_seg_S_mad_family_happy_remark f n, List.prefix_refl _, rfl⟩, h18_code_seg_lt_S_mad_family_happy_remark f n⟩

/-- Two distinct functions give sets meeting in a finite set. -/
private lemma h18_xfam_inter_finite_S_mad_family_happy_remark {f g : ℕ → ℕ} (hne : f ≠ g) :
    (h18_xfam_S_mad_family_happy_remark f ∩ h18_xfam_S_mad_family_happy_remark g).Finite := by
  obtain ⟨d, hd⟩ := Function.ne_iff.1 hne
  refine (Set.finite_Iio (max (h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark f (d + 1))) (h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark g (d + 1))))).subset ?_
  rintro k ⟨⟨n, ⟨τ, hτ, hkτ⟩, hkn⟩, ⟨m, ⟨τ', hτ', hkτ'⟩, hkm⟩⟩
  have hττ : τ' = τ := h18_code_injective_S_mad_family_happy_remark (hkτ'.trans hkτ.symm)
  rw [hττ] at hτ'
  show k < max _ _
  rcases le_total n m with hnm | hmn
  · have hag := h18_agree_S_mad_family_happy_remark hτ hτ' hnm
    have hnd : n ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc))
    exact lt_of_lt_of_le hkn
      (le_trans (h18_code_prefix_S_mad_family_happy_remark (h18_seg_prefix_S_mad_family_happy_remark f (show n + 1 ≤ d + 1 by omega))) (le_max_left _ _))
  · have hag := h18_agree_S_mad_family_happy_remark hτ' hτ hmn
    have hmd : m ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc)).symm
    exact lt_of_lt_of_le hkm
      (le_trans (h18_code_prefix_S_mad_family_happy_remark (h18_seg_prefix_S_mad_family_happy_remark g (show m + 1 ≤ d + 1 by omega))) (le_max_right _ _))

private lemma h18_xfam_injective_S_mad_family_happy_remark : Function.Injective h18_xfam_S_mad_family_happy_remark := by
  intro f g h
  by_contra hne
  have hfin := h18_xfam_inter_finite_S_mad_family_happy_remark hne
  rw [h, Set.inter_self] at hfin
  exact h18_xfam_infinite_S_mad_family_happy_remark g hfin

/-! ### A mad family containing the sets of all branches -/

/-- Zorn's lemma: the almost disjoint sets of the family `h18_xfam` extend to a mad family. -/
private lemma h18_exists_mad_S_mad_family_happy_remark : ∃ A : Set (Set ℕ), IsMADFamily A ∧ Set.range h18_xfam_S_mad_family_happy_remark ⊆ A := by
  have hA0 : IsAlmostDisjointFamily (Set.range h18_xfam_S_mad_family_happy_remark) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨f, rfl⟩
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, h18_xfam_infinite_S_mad_family_happy_remark f⟩
    · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
      exact h18_xfam_inter_finite_S_mad_family_happy_remark (fun h => hne (by rw [h]))
  let S : Set (Set (Set ℕ)) := {B | IsAlmostDisjointFamily B ∧ Set.range h18_xfam_S_mad_family_happy_remark ⊆ B}
  have hS0 : Set.range h18_xfam_S_mad_family_happy_remark ∈ S := ⟨hA0, subset_rfl⟩
  have H : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, ⟨⟨?_, ?_⟩, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := hx
      exact (hcS hs).1.1 hxs
    · intro x hx y hy hxy
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨t, ht, hyt⟩ := hy
      rcases hc.total hs ht with h | h
      · exact (hcS ht).1.2 x (h hxs) y hyt hxy
      · exact (hcS hs).1.2 x hxs y (h hyt) hxy
    · exact (hcS hs0).2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨m, hm0, hmax⟩ := zorn_subset_nonempty S H _ hS0
  have hmS : m ∈ S := hmax.1
  obtain ⟨hmAD, _⟩ := hmS
  refine ⟨m, ⟨?_, hmAD, fun A' hA' hmA' => ?_⟩, hm0⟩
  · exact Set.Infinite.mono hm0 (Set.infinite_range_of_injective h18_xfam_injective_S_mad_family_happy_remark)
  · have hA's : A' ∈ S := ⟨hA', hm0.trans hmA'⟩
    exact Set.Subset.antisymm (hmax.2 hA's hmA') hmA'

/-! ### Positivity of the node sets -/

private lemma h18_finite_inter_sUnion_S_mad_family_happy_remark (X : Set ℕ) :
    ∀ s : Finset (Set ℕ), (∀ y ∈ s, (X ∩ y).Finite) → (X ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  intro s
  induction s using Finset.induction_on with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro h
    rw [Finset.coe_insert, Set.sUnion_insert, Set.inter_union_distrib_left]
    exact (h a (Finset.mem_insert_self a s)).union (ih fun t ht => h t (Finset.mem_insert_of_mem ht))

/-- Against finitely many members of the mad family, the node set of `σ` stays infinite. -/
private lemma h18_core_S_mad_family_happy_remark {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam_S_mad_family_happy_remark ⊆ A)
    (σ : List ℕ) (s : Finset (Set ℕ)) (hs : (↑s : Set (Set ℕ)) ⊆ A) :
    (h18_nodeSet_S_mad_family_happy_remark σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ).Infinite := by
  have hex : ∀ a : ℕ, ∃ g : ℕ → ℕ, h18_seg_S_mad_family_happy_remark g σ.length = σ ∧ g σ.length = a := by
    intro a
    refine ⟨fun j => if h : j < σ.length then σ[j] else if j = σ.length then a else 0, ?_, by simp⟩
    apply List.ext_getElem
    · simp [h18_seg_S_mad_family_happy_remark]
    · intro i h1 h2
      simp [h18_seg_S_mad_family_happy_remark, h2]
  choose F hF1 hF2 using hex
  obtain ⟨a, ha⟩ : ∃ a, h18_xfam_S_mad_family_happy_remark (F a) ∉ (↑s : Set (Set ℕ)) := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    obtain ⟨a, b, hab, heq⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem hcon (Finset.finite_toSet s)
    have hFab : F a = F b := h18_xfam_injective_S_mad_family_happy_remark heq
    have h1 := hF2 a
    have h2 := hF2 b
    rw [hFab] at h1
    omega
  have hXA : h18_xfam_S_mad_family_happy_remark (F a) ∈ A := hsub ⟨F a, rfl⟩
  have hfy : ∀ y ∈ s, (h18_xfam_S_mad_family_happy_remark (F a) ∩ y).Finite := by
    intro y hy
    refine hA.2.1.2 _ hXA y (hs (Finset.mem_coe.2 hy)) ?_
    rintro rfl
    exact ha (Finset.mem_coe.2 hy)
  have hfinT := h18_finite_inter_sUnion_S_mad_family_happy_remark (h18_xfam_S_mad_family_happy_remark (F a)) s hfy
  have hφ : StrictMono (fun m : ℕ => h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark (F a) (σ.length + m))) :=
    strictMono_nat_of_lt_succ fun m => h18_code_seg_lt_S_mad_family_happy_remark (F a) (σ.length + m)
  have hmem : ∀ m : ℕ, h18_code_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark (F a) (σ.length + m)) ∈ h18_xfam_S_mad_family_happy_remark (F a) ∩ h18_nodeSet_S_mad_family_happy_remark σ := by
    intro m
    refine ⟨⟨σ.length + m, ⟨h18_seg_S_mad_family_happy_remark (F a) (σ.length + m), List.prefix_refl _, rfl⟩,
      h18_code_seg_lt_S_mad_family_happy_remark (F a) (σ.length + m)⟩, ⟨h18_seg_S_mad_family_happy_remark (F a) (σ.length + m), ?_, rfl⟩⟩
    have hp := h18_seg_prefix_S_mad_family_happy_remark (F a) (show σ.length ≤ σ.length + m by omega)
    rw [hF1 a] at hp
    exact hp
  have hinf : (h18_xfam_S_mad_family_happy_remark (F a) ∩ h18_nodeSet_S_mad_family_happy_remark σ).Infinite :=
    Set.infinite_of_injective_forall_mem hφ.injective hmem
  refine Set.Infinite.mono ?_ (hinf.sdiff hfinT)
  rintro k ⟨hk1, hk2⟩
  exact ⟨hk1.2, fun hT => hk2 ⟨hk1.1, hT⟩⟩

/-- Every node set is positive for the mad filter of a mad family containing the sets `h18_xfam f`. -/
private lemma h18_nodeSet_mem_positive_S_mad_family_happy_remark {A : Set (Set ℕ)} (hA : IsMADFamily A)
    (hsub : Set.range h18_xfam_S_mad_family_happy_remark ⊆ A) (σ : List ℕ) : h18_nodeSet_S_mad_family_happy_remark σ ∈ positiveSets (madFilter A) := by
  show (h18_nodeSet_S_mad_family_happy_remark σ)ᶜ ∉ madFilter A
  intro hmem
  obtain ⟨s, hs, hfin⟩ := (mem_madFilter_iff A _).1 hmem
  have hinf := h18_core_S_mad_family_happy_remark hA hsub σ s hs
  rw [show (⋃₀ (↑s : Set (Set ℕ)))ᶜ \ (h18_nodeSet_S_mad_family_happy_remark σ)ᶜ = h18_nodeSet_S_mad_family_happy_remark σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ by
    rw [Set.sdiff_compl, Set.inter_comm]] at hfin
  exact hinf hfin

/-! ### The Maiden's strategy -/

/-- The node of a position: the code of the sequence built from the Death moves so far. -/
private def h18_nodeOf_S_mad_family_happy_remark (h : List (Set ℕ × Finset ℕ)) : List ℕ :=
  h.foldl (fun σ p => σ ++ [p.2.sup id + 1]) []

/-- The Maiden's move: the node set of the current node. -/
private def h18_strategy_S_mad_family_happy_remark (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  h18_nodeSet_S_mad_family_happy_remark (h18_nodeOf_S_mad_family_happy_remark h)

private lemma h18_nodeOf_snoc_S_mad_family_happy_remark (h : List (Set ℕ × Finset ℕ)) (p : Set ℕ × Finset ℕ) :
    h18_nodeOf_S_mad_family_happy_remark (h ++ [p]) = h18_nodeOf_S_mad_family_happy_remark h ++ [p.2.sup id + 1] := by
  simp [h18_nodeOf_S_mad_family_happy_remark, List.foldl_append]

/-- The function read off from the Death moves of a run. -/
private def h18_branch_S_mad_family_happy_remark (r : Run (Set ℕ) (Finset ℕ)) : ℕ → ℕ :=
  fun j => (r j).2.sup id + 1

private lemma h18_nodeOf_runHistory_S_mad_family_happy_remark (r : Run (Set ℕ) (Finset ℕ)) (n : ℕ) :
    h18_nodeOf_S_mad_family_happy_remark (runHistory r n) = h18_seg_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) n := by
  induction n with
  | zero => simp [h18_nodeOf_S_mad_family_happy_remark, runHistory, h18_seg_S_mad_family_happy_remark]
  | succ n ih =>
    have hr : runHistory r (n + 1) = runHistory r n ++ [r n] := by
      simp [runHistory, List.range_succ]
    simp only [hr, h18_nodeOf_snoc_S_mad_family_happy_remark, ih, h18_seg_succ_S_mad_family_happy_remark, h18_branch_S_mad_family_happy_remark]

/-- Death's finite set at round `j` lies below the value of the branch at `j`. -/
private lemma h18_node_lt_branch_S_mad_family_happy_remark {r : Run (Set ℕ) (Finset ℕ)} {j k : ℕ} (hk : k ∈ (r j).2) :
    k < h18_branch_S_mad_family_happy_remark r j := by
  have hle : k ≤ (r j).2.sup id := Finset.le_sup (f := id) hk
  show k < (r j).2.sup id + 1
  omega

/-- A later node set cannot contain a number below an earlier branch value. -/
private lemma h18_notin_later_S_mad_family_happy_remark {F : ℕ → ℕ} {i j k : ℕ} (hji : j ≤ i)
    (hk : k ∈ h18_nodeSet_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark F (i + 1))) (hkj : k < F j) : False := by
  obtain ⟨τ, hτ, hkτ⟩ := hk
  have h1 := h18_code_prefix_S_mad_family_happy_remark (h18_seg_prefix_S_mad_family_happy_remark F (show j + 1 ≤ i + 1 by omega))
  have h2 := h18_code_prefix_S_mad_family_happy_remark hτ
  have h3 := h18_seg_value_lt_S_mad_family_happy_remark F j
  omega

private lemma h18_winning_S_mad_family_happy_remark {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam_S_mad_family_happy_remark ⊆ A) :
    IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (positiveSets (madFilter A)))
      (maidenStarDeathWins (positiveSets (madFilter A))) h18_strategy_S_mad_family_happy_remark := by
  intro r hfol hdl
  have hnode : ∀ n, (r n).1 = h18_nodeSet_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) n) := by
    intro n
    rw [hfol n]
    simp only [h18_strategy_S_mad_family_happy_remark, h18_nodeOf_runHistory_S_mad_family_happy_remark]
  refine ⟨?_, ?_⟩
  · intro i
    refine ⟨?_, hdl i, ?_⟩
    · rw [hnode i]
      exact h18_nodeSet_mem_positive_S_mad_family_happy_remark hA hsub _
    · rw [hnode (i + 1), hnode i]
      intro k hk
      have hk' : k ∈ h18_nodeSet_S_mad_family_happy_remark (h18_seg_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) i) := by
        obtain ⟨τ, hτ, hkτ⟩ := hk
        exact ⟨τ, (h18_seg_prefix_S_mad_family_happy_remark _ (Nat.le_succ i)).trans hτ, hkτ⟩
      refine Set.mem_sdiff_of_mem hk' ?_
      simp only [Set.mem_iUnion, exists_prop]
      rintro ⟨j, hj, hkj⟩
      exact h18_notin_later_S_mad_family_happy_remark hj hk (h18_node_lt_branch_S_mad_family_happy_remark (Finset.mem_coe.1 hkj))
  · intro hU
    have hU' : (⋃ i, (↑(r i).2 : Set ℕ)) ∈ positiveSets (madFilter A) := hU
    have hsubU : (⋃ i, (↑(r i).2 : Set ℕ)) ⊆ h18_xfam_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) := by
      intro k hk
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
      have hk1 : k ∈ (r i).1 := hdl i hi
      rw [hnode i] at hk1
      exact ⟨i, hk1, lt_trans (h18_node_lt_branch_S_mad_family_happy_remark (Finset.mem_coe.1 hi)) (h18_seg_value_lt_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) i)⟩
    have hmemX : h18_xfam_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r) ∈ A := hsub ⟨h18_branch_S_mad_family_happy_remark r, rfl⟩
    have hmem : (⋃ i, (↑(r i).2 : Set ℕ))ᶜ ∈ madFilter A := by
      rw [mem_madFilter_iff]
      refine ⟨{h18_xfam_S_mad_family_happy_remark (h18_branch_S_mad_family_happy_remark r)}, ?_, ?_⟩
      · rw [Finset.coe_singleton, Set.singleton_subset_iff]
        exact hmemX
      · refine Set.Finite.subset Set.finite_empty ?_
        rintro k ⟨hk1, hk2⟩
        have hkU : k ∈ ⋃ i, (↑(r i).2 : Set ℕ) := not_not.1 hk2
        exact (hk1 (by simpa using hsubU hkU)).elim
    exact hU' hmem

/-- The Maiden's strategy for the game `G*` in the positive sets of the mad filter. -/
private theorem h18_exists_happy_bad_S_mad_family_happy_remark : ∃ E : Set (Set ℕ), IsHappyFamily E ∧
    ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ := by
  obtain ⟨A, hA, hsub⟩ := h18_exists_mad_S_mad_family_happy_remark
  refine ⟨positiveSets (madFilter A), positiveSets_madFilter_isHappyFamily hA, h18_strategy_S_mad_family_happy_remark, ?_,
    h18_winning_S_mad_family_happy_remark hA hsub⟩
  intro h _
  exact h18_nodeSet_mem_positive_S_mad_family_happy_remark hA hsub _

/-- A winning strategy for the game `G*` gives one for the game `G`, by treating each finite move of Death as
the singleton of its only element. -/
private theorem h18_ramsey_S_mad_family_happy_remark {E : Set (Set ℕ)} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hσ : IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ) :
    ∃ τ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto E τ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E) τ := by
  obtain ⟨hin, hwin⟩ := hσ
  refine ⟨fun h => σ (h.map fun p => (p.1, {p.2})), ?_, ?_⟩
  · intro h hh
    refine hin _ fun p hp => ?_
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact hh q hq
  · intro r hfol hdl
    have hrh : ∀ n, runHistory (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) n
        = (runHistory r n).map fun p => (p.1, ({p.2} : Finset ℕ)) := by
      intro n
      simp [runHistory, List.map_map, Function.comp_def]
    have hf : FollowsStrategy σ (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro n
      rw [hrh n]
      exact hfol n
    have hd : maidenStarDeathLegal (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro i
      show ((({(r i).2} : Finset ℕ)) : Set ℕ) ⊆ (r i).1
      rw [Finset.coe_singleton, Set.singleton_subset_iff]
      exact (hdl i).1
    obtain ⟨hL, hW⟩ := hwin _ hf hd
    have hU : (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) = Set.range (fun i => (r i).2) := by
      ext k
      constructor
      · intro hk
        obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
        exact ⟨i, (Finset.mem_singleton.1 (Finset.mem_coe.1 hi)).symm⟩
      · rintro ⟨i, rfl⟩
        exact Set.mem_iUnion.2 ⟨i, Finset.mem_coe.2 (Finset.mem_singleton_self _)⟩
    refine ⟨fun i => ⟨(hL i).1, (hdl i).1, fun k hk => ((hL i).2.2 hk).1, (hdl i).2⟩, fun hw => hW ?_⟩
    show (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) ∈ E
    rw [hU]
    exact hw

private theorem h18_madWitness : ∃ A : Set (Set ℕ), IsMADFamily A ∧
    IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsRamseyFamily (positiveSets (madFilter A)) ∧
    ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hsub⟩ := h18_exists_mad_S_mad_family_happy_remark
  have hσ : IsStrategyInto (positiveSets (madFilter A)) h18_strategy_S_mad_family_happy_remark ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (positiveSets (madFilter A)))
        (maidenStarDeathWins (positiveSets (madFilter A))) h18_strategy_S_mad_family_happy_remark :=
    ⟨fun h _ => h18_nodeSet_mem_positive_S_mad_family_happy_remark hA hsub _, h18_winning_S_mad_family_happy_remark hA hsub⟩
  refine ⟨A, hA, positiveSets_madFilter_isHappyFamily hA, ?_, ?_⟩
  · obtain ⟨τ, hτ, hτw⟩ := h18_ramsey_S_mad_family_happy_remark h18_strategy_S_mad_family_happy_remark hσ
    intro hR
    unfold IsRamseyFamily at hR
    exact hR.2 ⟨τ, hτ, hτw⟩
  · intro hP
    unfold IsPFamily at hP
    exact hP.2 ⟨h18_strategy_S_mad_family_happy_remark, hσ⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not a Ramsey family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsRamseyFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, hnr, _⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnr⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is neither a Ramsey family nor a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_ramsey_and_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧
      ¬ IsRamseyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, hnr, hnp⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnr, hnp⟩

/-- Halbeisen 11.S.mad_family_happy_remark. There is a mad family `A` whose positive sets form a happy family
that is not even a P-family. -/
theorem exists_mad_family_positiveSets_madFilter_happy_not_pFamily :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧
      IsHappyFamily (positiveSets (madFilter A)) ∧ ¬ IsPFamily (positiveSets (madFilter A)) := by
  obtain ⟨A, hA, hhappy, _, hnp⟩ := h18_madWitness
  exact ⟨A, hA, hhappy, hnp⟩

end Halbeisen

end S_mad_family_happy_remark

section I11_18

/-!
## Halbeisen 11.18: happy families that are neither Ramsey nor P-families

Item 11.18 says that not every happy family is a Ramsey family, and moreover that not every happy family is a
P-family. The Lean statements are the negations of the universal statements over all families `E : Set (Set ℕ)`,
using the glossary predicates `IsHappyFamily`, `IsRamseyFamily` and `IsPFamily`. Both claims are stated without
extra hypotheses.

The item does not use a Cited, Related Result or Unproved proposition. It uses Halbeisen 11.4 (the positive sets
of a mad filter form a happy family), imported from `Halbeisen.Ch11.I11_4`.

The proof builds one happy family and one Maiden strategy. Finite sequences of naturals are coded by natural
numbers, and an infinite sequence `f` determines a set of codes, made of one block for each initial segment of
`f`. These sets are infinite and pairwise almost disjoint, and Zorn's lemma extends them to a mad family `A`. The
positive sets of the mad filter of `A` form the happy family. In the game in which Death plays finite sets, the
Maiden's moves are the sets of codes extending the initial segments of the sequence read off from Death's own
moves; Death's moves then all lie in one member of `A`, so they cannot be positive, and the Maiden wins. Replacing
each of Death's finite sets by a singleton transfers the same strategy to the game in which Death plays numbers,
so the family is not Ramsey either.
-/

namespace Halbeisen

open Set

/-! ### Coding finite sequences of naturals -/

/-- The code of a finite sequence of naturals: fold the entries from the left, pairing the running code with each
entry and adding one. Appending an entry strictly increases the code. -/
private def h18_code_I11_18 (l : List ℕ) : ℕ :=
  l.foldl (fun c a => Nat.pair c a + 1) 0

private lemma h18_code_nil_I11_18 : h18_code_I11_18 [] = 0 := rfl

private lemma h18_code_snoc_I11_18 (l : List ℕ) (a : ℕ) :
    h18_code_I11_18 (l ++ [a]) = Nat.pair (h18_code_I11_18 l) a + 1 := by
  simp [h18_code_I11_18, List.foldl_append]

/-- Codes increase along initial segments. -/
private lemma h18_code_prefix_I11_18 {l l' : List ℕ} (h : l <+: l') : h18_code_I11_18 l ≤ h18_code_I11_18 l' := by
  obtain ⟨t, rfl⟩ := h
  induction t using List.reverseRecOn with
  | nil => simp
  | append_singleton t a ih =>
    rw [← List.append_assoc, h18_code_snoc_I11_18]
    have := Nat.left_le_pair (h18_code_I11_18 (l ++ t)) a
    omega

/-- Distinct finite sequences have distinct codes. -/
private lemma h18_code_injective_I11_18 : Function.Injective h18_code_I11_18 := by
  intro l
  induction l using List.reverseRecOn with
  | nil =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil => rfl
    | append_singleton t b =>
      rw [h18_code_nil_I11_18, h18_code_snoc_I11_18] at h
      omega
  | append_singleton t a ih =>
    intro l' h
    cases l' using List.reverseRecOn with
    | nil =>
      rw [h18_code_nil_I11_18, h18_code_snoc_I11_18] at h
      omega
    | append_singleton u b =>
      rw [h18_code_snoc_I11_18, h18_code_snoc_I11_18] at h
      obtain ⟨h1, h2⟩ :=
        Nat.pair_eq_pair.1 (by omega : Nat.pair (h18_code_I11_18 t) a = Nat.pair (h18_code_I11_18 u) b)
      rw [ih h1, h2]

/-! ### Initial segments of a function `ℕ → ℕ` -/

/-- The initial segment of length `n` of a function, as a list. -/
private def h18_seg_I11_18 (f : ℕ → ℕ) (n : ℕ) : List ℕ :=
  (List.range n).map f

private lemma h18_seg_succ_I11_18 (f : ℕ → ℕ) (n : ℕ) :
    h18_seg_I11_18 f (n + 1) = h18_seg_I11_18 f n ++ [f n] := by
  simp [h18_seg_I11_18, List.range_succ]

private lemma h18_seg_length_I11_18 (f : ℕ → ℕ) (n : ℕ) : (h18_seg_I11_18 f n).length = n := by
  simp [h18_seg_I11_18]

private lemma h18_seg_prefix_I11_18 (f : ℕ → ℕ) {n m : ℕ} (h : n ≤ m) : h18_seg_I11_18 f n <+: h18_seg_I11_18 f m := by
  induction m, h using Nat.le_induction with
  | base => exact List.prefix_refl _
  | succ m _ ih => exact ih.trans (by rw [h18_seg_succ_I11_18]; exact List.prefix_append _ _)

/-- Appending the value at position `n` strictly increases the code. -/
private lemma h18_code_seg_lt_I11_18 (f : ℕ → ℕ) (n : ℕ) :
    h18_code_I11_18 (h18_seg_I11_18 f n) < h18_code_I11_18 (h18_seg_I11_18 f (n + 1)) := by
  rw [h18_seg_succ_I11_18, h18_code_snoc_I11_18]
  have := Nat.left_le_pair (h18_code_I11_18 (h18_seg_I11_18 f n)) (f n)
  omega

/-- The value at position `n` is below the code of the segment of length `n + 1`. -/
private lemma h18_seg_value_lt_I11_18 (f : ℕ → ℕ) (n : ℕ) : f n < h18_code_I11_18 (h18_seg_I11_18 f (n + 1)) := by
  rw [h18_seg_succ_I11_18, h18_code_snoc_I11_18]
  have := Nat.right_le_pair (h18_code_I11_18 (h18_seg_I11_18 f n)) (f n)
  omega

/-- Two functions agree below `n` when their segments of length `n` and `m ≥ n` are both initial segments of
one list. -/
private lemma h18_agree_I11_18 {f g : ℕ → ℕ} {n m : ℕ} {τ : List ℕ} (h1 : h18_seg_I11_18 f n <+: τ)
    (h2 : h18_seg_I11_18 g m <+: τ) (hnm : n ≤ m) : ∀ i < n, f i = g i := by
  intro i hi
  have h3 : h18_seg_I11_18 f n <+: h18_seg_I11_18 g m :=
    List.prefix_of_prefix_length_le h1 h2 (by rw [h18_seg_length_I11_18, h18_seg_length_I11_18]; exact hnm)
  have h4 := h3.getElem (by rw [h18_seg_length_I11_18]; exact hi)
  simpa [h18_seg_I11_18] using h4

/-! ### The sets attached to sequences -/

/-- The codes of the finite sequences that extend `σ`. -/
private def h18_nodeSet_I11_18 (σ : List ℕ) : Set ℕ :=
  {k | ∃ τ : List ℕ, σ <+: τ ∧ h18_code_I11_18 τ = k}

/-- The set attached to a function `f : ℕ → ℕ`: for each `n`, the codes of extensions of the segment of length `n`
that are below the code of the segment of length `n + 1`. -/
private def h18_xfam_I11_18 (f : ℕ → ℕ) : Set ℕ :=
  {k | ∃ n : ℕ, k ∈ h18_nodeSet_I11_18 (h18_seg_I11_18 f n) ∧ k < h18_code_I11_18 (h18_seg_I11_18 f (n + 1))}

private lemma h18_xfam_infinite_I11_18 (f : ℕ → ℕ) : (h18_xfam_I11_18 f).Infinite := by
  refine Set.infinite_of_injective_forall_mem
    (f := fun n => h18_code_I11_18 (h18_seg_I11_18 f n)) (strictMono_nat_of_lt_succ (h18_code_seg_lt_I11_18 f)).injective ?_
  intro n
  exact ⟨n, ⟨h18_seg_I11_18 f n, List.prefix_refl _, rfl⟩, h18_code_seg_lt_I11_18 f n⟩

/-- Two distinct functions give sets meeting in a finite set. -/
private lemma h18_xfam_inter_finite_I11_18 {f g : ℕ → ℕ} (hne : f ≠ g) :
    (h18_xfam_I11_18 f ∩ h18_xfam_I11_18 g).Finite := by
  obtain ⟨d, hd⟩ := Function.ne_iff.1 hne
  refine (Set.finite_Iio (max (h18_code_I11_18 (h18_seg_I11_18 f (d + 1))) (h18_code_I11_18 (h18_seg_I11_18 g (d + 1))))).subset ?_
  rintro k ⟨⟨n, ⟨τ, hτ, hkτ⟩, hkn⟩, ⟨m, ⟨τ', hτ', hkτ'⟩, hkm⟩⟩
  have hττ : τ' = τ := h18_code_injective_I11_18 (hkτ'.trans hkτ.symm)
  rw [hττ] at hτ'
  show k < max _ _
  rcases le_total n m with hnm | hmn
  · have hag := h18_agree_I11_18 hτ hτ' hnm
    have hnd : n ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc))
    exact lt_of_lt_of_le hkn
      (le_trans (h18_code_prefix_I11_18 (h18_seg_prefix_I11_18 f (show n + 1 ≤ d + 1 by omega))) (le_max_left _ _))
  · have hag := h18_agree_I11_18 hτ' hτ hmn
    have hmd : m ≤ d := by
      by_contra hc
      exact hd (hag d (not_le.1 hc)).symm
    exact lt_of_lt_of_le hkm
      (le_trans (h18_code_prefix_I11_18 (h18_seg_prefix_I11_18 g (show m + 1 ≤ d + 1 by omega))) (le_max_right _ _))

private lemma h18_xfam_injective_I11_18 : Function.Injective h18_xfam_I11_18 := by
  intro f g h
  by_contra hne
  have hfin := h18_xfam_inter_finite_I11_18 hne
  rw [h, Set.inter_self] at hfin
  exact h18_xfam_infinite_I11_18 g hfin

/-! ### A mad family containing the sets of all branches -/

/-- Zorn's lemma: the almost disjoint sets of the family `h18_xfam` extend to a mad family. -/
private lemma h18_exists_mad_I11_18 : ∃ A : Set (Set ℕ), IsMADFamily A ∧ Set.range h18_xfam_I11_18 ⊆ A := by
  have hA0 : IsAlmostDisjointFamily (Set.range h18_xfam_I11_18) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨f, rfl⟩
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, h18_xfam_infinite_I11_18 f⟩
    · rintro _ ⟨f, rfl⟩ _ ⟨g, rfl⟩ hne
      exact h18_xfam_inter_finite_I11_18 (fun h => hne (by rw [h]))
  let S : Set (Set (Set ℕ)) := {B | IsAlmostDisjointFamily B ∧ Set.range h18_xfam_I11_18 ⊆ B}
  have hS0 : Set.range h18_xfam_I11_18 ∈ S := ⟨hA0, subset_rfl⟩
  have H : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hc hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, ⟨⟨?_, ?_⟩, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := hx
      exact (hcS hs).1.1 hxs
    · intro x hx y hy hxy
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨t, ht, hyt⟩ := hy
      rcases hc.total hs ht with h | h
      · exact (hcS ht).1.2 x (h hxs) y hyt hxy
      · exact (hcS hs).1.2 x hxs y (h hyt) hxy
    · exact (hcS hs0).2.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨m, hm0, hmax⟩ := zorn_subset_nonempty S H _ hS0
  have hmS : m ∈ S := hmax.1
  obtain ⟨hmAD, _⟩ := hmS
  refine ⟨m, ⟨?_, hmAD, fun A' hA' hmA' => ?_⟩, hm0⟩
  · exact Set.Infinite.mono hm0 (Set.infinite_range_of_injective h18_xfam_injective_I11_18)
  · have hA's : A' ∈ S := ⟨hA', hm0.trans hmA'⟩
    exact Set.Subset.antisymm (hmax.2 hA's hmA') hmA'

/-! ### Positivity of the node sets -/

private lemma h18_finite_inter_sUnion_I11_18 (X : Set ℕ) :
    ∀ s : Finset (Set ℕ), (∀ y ∈ s, (X ∩ y).Finite) → (X ∩ ⋃₀ (↑s : Set (Set ℕ))).Finite := by
  intro s
  induction s using Finset.induction_on with
  | empty => intro _; simp
  | @insert a s ha ih =>
    intro h
    rw [Finset.coe_insert, Set.sUnion_insert, Set.inter_union_distrib_left]
    exact (h a (Finset.mem_insert_self a s)).union (ih fun t ht => h t (Finset.mem_insert_of_mem ht))

/-- Against finitely many members of the mad family, the node set of `σ` stays infinite. -/
private lemma h18_core_I11_18 {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam_I11_18 ⊆ A)
    (σ : List ℕ) (s : Finset (Set ℕ)) (hs : (↑s : Set (Set ℕ)) ⊆ A) :
    (h18_nodeSet_I11_18 σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ).Infinite := by
  have hex : ∀ a : ℕ, ∃ g : ℕ → ℕ, h18_seg_I11_18 g σ.length = σ ∧ g σ.length = a := by
    intro a
    refine ⟨fun j => if h : j < σ.length then σ[j] else if j = σ.length then a else 0, ?_, by simp⟩
    apply List.ext_getElem
    · simp [h18_seg_I11_18]
    · intro i h1 h2
      simp [h18_seg_I11_18, h2]
  choose F hF1 hF2 using hex
  obtain ⟨a, ha⟩ : ∃ a, h18_xfam_I11_18 (F a) ∉ (↑s : Set (Set ℕ)) := by
    by_contra hcon
    simp only [not_exists, not_not] at hcon
    obtain ⟨a, b, hab, heq⟩ := Set.Finite.exists_lt_map_eq_of_forall_mem hcon (Finset.finite_toSet s)
    have hFab : F a = F b := h18_xfam_injective_I11_18 heq
    have h1 := hF2 a
    have h2 := hF2 b
    rw [hFab] at h1
    omega
  have hXA : h18_xfam_I11_18 (F a) ∈ A := hsub ⟨F a, rfl⟩
  have hfy : ∀ y ∈ s, (h18_xfam_I11_18 (F a) ∩ y).Finite := by
    intro y hy
    refine hA.2.1.2 _ hXA y (hs (Finset.mem_coe.2 hy)) ?_
    rintro rfl
    exact ha (Finset.mem_coe.2 hy)
  have hfinT := h18_finite_inter_sUnion_I11_18 (h18_xfam_I11_18 (F a)) s hfy
  have hφ : StrictMono (fun m : ℕ => h18_code_I11_18 (h18_seg_I11_18 (F a) (σ.length + m))) :=
    strictMono_nat_of_lt_succ fun m => h18_code_seg_lt_I11_18 (F a) (σ.length + m)
  have hmem : ∀ m : ℕ, h18_code_I11_18 (h18_seg_I11_18 (F a) (σ.length + m)) ∈ h18_xfam_I11_18 (F a) ∩ h18_nodeSet_I11_18 σ := by
    intro m
    refine ⟨⟨σ.length + m, ⟨h18_seg_I11_18 (F a) (σ.length + m), List.prefix_refl _, rfl⟩,
      h18_code_seg_lt_I11_18 (F a) (σ.length + m)⟩, ⟨h18_seg_I11_18 (F a) (σ.length + m), ?_, rfl⟩⟩
    have hp := h18_seg_prefix_I11_18 (F a) (show σ.length ≤ σ.length + m by omega)
    rw [hF1 a] at hp
    exact hp
  have hinf : (h18_xfam_I11_18 (F a) ∩ h18_nodeSet_I11_18 σ).Infinite :=
    Set.infinite_of_injective_forall_mem hφ.injective hmem
  refine Set.Infinite.mono ?_ (hinf.sdiff hfinT)
  rintro k ⟨hk1, hk2⟩
  exact ⟨hk1.2, fun hT => hk2 ⟨hk1.1, hT⟩⟩

/-- Every node set is positive for the mad filter of a mad family containing the sets `h18_xfam f`. -/
private lemma h18_nodeSet_mem_positive_I11_18 {A : Set (Set ℕ)} (hA : IsMADFamily A)
    (hsub : Set.range h18_xfam_I11_18 ⊆ A) (σ : List ℕ) : h18_nodeSet_I11_18 σ ∈ positiveSets (madFilter A) := by
  show (h18_nodeSet_I11_18 σ)ᶜ ∉ madFilter A
  intro hmem
  obtain ⟨s, hs, hfin⟩ := (mem_madFilter_iff A _).1 hmem
  have hinf := h18_core_I11_18 hA hsub σ s hs
  rw [show (⋃₀ (↑s : Set (Set ℕ)))ᶜ \ (h18_nodeSet_I11_18 σ)ᶜ = h18_nodeSet_I11_18 σ ∩ (⋃₀ (↑s : Set (Set ℕ)))ᶜ by
    rw [Set.sdiff_compl, Set.inter_comm]] at hfin
  exact hinf hfin

/-! ### The Maiden's strategy -/

/-- The node of a position: the code of the sequence built from the Death moves so far. -/
private def h18_nodeOf_I11_18 (h : List (Set ℕ × Finset ℕ)) : List ℕ :=
  h.foldl (fun σ p => σ ++ [p.2.sup id + 1]) []

/-- The Maiden's move: the node set of the current node. -/
private def h18_strategy_I11_18 (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  h18_nodeSet_I11_18 (h18_nodeOf_I11_18 h)

private lemma h18_nodeOf_snoc_I11_18 (h : List (Set ℕ × Finset ℕ)) (p : Set ℕ × Finset ℕ) :
    h18_nodeOf_I11_18 (h ++ [p]) = h18_nodeOf_I11_18 h ++ [p.2.sup id + 1] := by
  simp [h18_nodeOf_I11_18, List.foldl_append]

/-- The function read off from the Death moves of a run. -/
private def h18_branch_I11_18 (r : Run (Set ℕ) (Finset ℕ)) : ℕ → ℕ :=
  fun j => (r j).2.sup id + 1

private lemma h18_nodeOf_runHistory_I11_18 (r : Run (Set ℕ) (Finset ℕ)) (n : ℕ) :
    h18_nodeOf_I11_18 (runHistory r n) = h18_seg_I11_18 (h18_branch_I11_18 r) n := by
  induction n with
  | zero => simp [h18_nodeOf_I11_18, runHistory, h18_seg_I11_18]
  | succ n ih =>
    have hr : runHistory r (n + 1) = runHistory r n ++ [r n] := by
      simp [runHistory, List.range_succ]
    simp only [hr, h18_nodeOf_snoc_I11_18, ih, h18_seg_succ_I11_18, h18_branch_I11_18]

/-- Death's finite set at round `j` lies below the value of the branch at `j`. -/
private lemma h18_node_lt_branch_I11_18 {r : Run (Set ℕ) (Finset ℕ)} {j k : ℕ} (hk : k ∈ (r j).2) :
    k < h18_branch_I11_18 r j := by
  have hle : k ≤ (r j).2.sup id := Finset.le_sup (f := id) hk
  show k < (r j).2.sup id + 1
  omega

/-- A later node set cannot contain a number below an earlier branch value. -/
private lemma h18_notin_later_I11_18 {F : ℕ → ℕ} {i j k : ℕ} (hji : j ≤ i)
    (hk : k ∈ h18_nodeSet_I11_18 (h18_seg_I11_18 F (i + 1))) (hkj : k < F j) : False := by
  obtain ⟨τ, hτ, hkτ⟩ := hk
  have h1 := h18_code_prefix_I11_18 (h18_seg_prefix_I11_18 F (show j + 1 ≤ i + 1 by omega))
  have h2 := h18_code_prefix_I11_18 hτ
  have h3 := h18_seg_value_lt_I11_18 F j
  omega

private lemma h18_winning_I11_18 {A : Set (Set ℕ)} (hA : IsMADFamily A) (hsub : Set.range h18_xfam_I11_18 ⊆ A) :
    IsWinningStrategy maidenStarDeathLegal (maidenStarLegal (positiveSets (madFilter A)))
      (maidenStarDeathWins (positiveSets (madFilter A))) h18_strategy_I11_18 := by
  intro r hfol hdl
  have hnode : ∀ n, (r n).1 = h18_nodeSet_I11_18 (h18_seg_I11_18 (h18_branch_I11_18 r) n) := by
    intro n
    rw [hfol n]
    simp only [h18_strategy_I11_18, h18_nodeOf_runHistory_I11_18]
  refine ⟨?_, ?_⟩
  · intro i
    refine ⟨?_, hdl i, ?_⟩
    · rw [hnode i]
      exact h18_nodeSet_mem_positive_I11_18 hA hsub _
    · rw [hnode (i + 1), hnode i]
      intro k hk
      have hk' : k ∈ h18_nodeSet_I11_18 (h18_seg_I11_18 (h18_branch_I11_18 r) i) := by
        obtain ⟨τ, hτ, hkτ⟩ := hk
        exact ⟨τ, (h18_seg_prefix_I11_18 _ (Nat.le_succ i)).trans hτ, hkτ⟩
      refine Set.mem_sdiff_of_mem hk' ?_
      simp only [Set.mem_iUnion, exists_prop]
      rintro ⟨j, hj, hkj⟩
      exact h18_notin_later_I11_18 hj hk (h18_node_lt_branch_I11_18 (Finset.mem_coe.1 hkj))
  · intro hU
    have hU' : (⋃ i, (↑(r i).2 : Set ℕ)) ∈ positiveSets (madFilter A) := hU
    have hsubU : (⋃ i, (↑(r i).2 : Set ℕ)) ⊆ h18_xfam_I11_18 (h18_branch_I11_18 r) := by
      intro k hk
      obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
      have hk1 : k ∈ (r i).1 := hdl i hi
      rw [hnode i] at hk1
      exact ⟨i, hk1, lt_trans (h18_node_lt_branch_I11_18 (Finset.mem_coe.1 hi)) (h18_seg_value_lt_I11_18 (h18_branch_I11_18 r) i)⟩
    have hmemX : h18_xfam_I11_18 (h18_branch_I11_18 r) ∈ A := hsub ⟨h18_branch_I11_18 r, rfl⟩
    have hmem : (⋃ i, (↑(r i).2 : Set ℕ))ᶜ ∈ madFilter A := by
      rw [mem_madFilter_iff]
      refine ⟨{h18_xfam_I11_18 (h18_branch_I11_18 r)}, ?_, ?_⟩
      · rw [Finset.coe_singleton, Set.singleton_subset_iff]
        exact hmemX
      · refine Set.Finite.subset Set.finite_empty ?_
        rintro k ⟨hk1, hk2⟩
        have hkU : k ∈ ⋃ i, (↑(r i).2 : Set ℕ) := not_not.1 hk2
        exact (hk1 (by simpa using hsubU hkU)).elim
    exact hU' hmem

/-- The Maiden's strategy for the game `G*` in the positive sets of the mad filter. -/
private theorem h18_exists_happy_bad_I11_18 : ∃ E : Set (Set ℕ), IsHappyFamily E ∧
    ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ := by
  obtain ⟨A, hA, hsub⟩ := h18_exists_mad_I11_18
  refine ⟨positiveSets (madFilter A), positiveSets_madFilter_isHappyFamily hA, h18_strategy_I11_18, ?_,
    h18_winning_I11_18 hA hsub⟩
  intro h _
  exact h18_nodeSet_mem_positive_I11_18 hA hsub _

/-- A winning strategy for the game `G*` gives one for the game `G`, by treating each finite move of Death as
the singleton of its only element. -/
private theorem h18_ramsey_I11_18 {E : Set (Set ℕ)} (σ : MaidenStrategy (Set ℕ) (Finset ℕ))
    (hσ : IsStrategyInto E σ ∧
      IsWinningStrategy maidenStarDeathLegal (maidenStarLegal E) (maidenStarDeathWins E) σ) :
    ∃ τ : MaidenStrategy (Set ℕ) ℕ, IsStrategyInto E τ ∧
      IsWinningStrategy maidenDeathLegal (maidenLegal E) (maidenDeathWins E) τ := by
  obtain ⟨hin, hwin⟩ := hσ
  refine ⟨fun h => σ (h.map fun p => (p.1, {p.2})), ?_, ?_⟩
  · intro h hh
    refine hin _ fun p hp => ?_
    obtain ⟨q, hq, rfl⟩ := List.mem_map.1 hp
    exact hh q hq
  · intro r hfol hdl
    have hrh : ∀ n, runHistory (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) n
        = (runHistory r n).map fun p => (p.1, ({p.2} : Finset ℕ)) := by
      intro n
      simp [runHistory, List.map_map, Function.comp_def]
    have hf : FollowsStrategy σ (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro n
      rw [hrh n]
      exact hfol n
    have hd : maidenStarDeathLegal (fun i => ((r i).1, ({(r i).2} : Finset ℕ))) := by
      intro i
      show ((({(r i).2} : Finset ℕ)) : Set ℕ) ⊆ (r i).1
      rw [Finset.coe_singleton, Set.singleton_subset_iff]
      exact (hdl i).1
    obtain ⟨hL, hW⟩ := hwin _ hf hd
    have hU : (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) = Set.range (fun i => (r i).2) := by
      ext k
      constructor
      · intro hk
        obtain ⟨i, hi⟩ := Set.mem_iUnion.1 hk
        exact ⟨i, (Finset.mem_singleton.1 (Finset.mem_coe.1 hi)).symm⟩
      · rintro ⟨i, rfl⟩
        exact Set.mem_iUnion.2 ⟨i, Finset.mem_coe.2 (Finset.mem_singleton_self _)⟩
    refine ⟨fun i => ⟨(hL i).1, (hdl i).1, fun k hk => ((hL i).2.2 hk).1, (hdl i).2⟩, fun hw => hW ?_⟩
    show (⋃ i, (↑({(r i).2} : Finset ℕ) : Set ℕ)) ∈ E
    rw [hU]
    exact hw

/-- Halbeisen 11.18. Not every happy family is a Ramsey family. -/
theorem not_forall_happy_isRamseyFamily :
    ¬ ∀ E : Set (Set ℕ), IsHappyFamily E → IsRamseyFamily E := by
  intro h
  obtain ⟨E, hE, σ, hσ⟩ := h18_exists_happy_bad_I11_18
  obtain ⟨τ, hτ, hτw⟩ := h18_ramsey_I11_18 σ hσ
  have hR := h E hE
  unfold IsRamseyFamily at hR
  exact hR.2 ⟨τ, hτ, hτw⟩

/-- Halbeisen 11.18. Not every happy family is a P-family. -/
theorem not_forall_happy_isPFamily :
    ¬ ∀ E : Set (Set ℕ), IsHappyFamily E → IsPFamily E := by
  intro h
  obtain ⟨E, hE, σ, hσ⟩ := h18_exists_happy_bad_I11_18
  have hP := h E hE
  unfold IsPFamily at hP
  exact hP.2 ⟨σ, hσ⟩

end Halbeisen

end I11_18

section S_image_preimage_form

/-!
## Halbeisen 11.S.image_preimage_form: the image of an ultrafilter in preimage form

The item asks the reader to check a description of the image ultrafilter `f(V)` of an ultrafilter `V` on `ω`
under a function `f` on `ω`: the sets of naturals `x` that belong to `f(V)` are exactly those whose preimage
`f⁻¹[x] = {n : f n ∈ x}` belongs to `V`. The glossary notion `imageUltrafilter` (Mathlib's `Ultrafilter.map`)
is used for `f(V)`, and the preimage is Mathlib's `f ⁻¹' x`. The statement is a set equality, with both sides
read as subsets of the power set of `ω`. The item's `V` is taken to be an ultrafilter, the only kind of set
for which the book defines `f(V)`; this is a convention and is not a hypothesis added to the book's statement.
No claim of the item is deferred. The book leaves the verification to the reader; the proof below unfolds the
image ultrafilter as Mathlib's `Ultrafilter.map`, whose membership criterion is exactly the preimage condition.
-/

namespace Halbeisen

open Set

/-- Halbeisen 11.S.image_preimage_form. For a function `f` on `ω` and an ultrafilter `V` on `ω`, a set `x` of
naturals lies in the image ultrafilter `f(V)` exactly when its preimage under `f` lies in `V`. -/
theorem imageUltrafilter_setOf_mem_eq_setOf_preimage_mem (f : ℕ → ℕ) (V : Ultrafilter ℕ) :
    {x : Set ℕ | x ∈ imageUltrafilter f V} = {x : Set ℕ | f ⁻¹' x ∈ V} := by
  ext x
  exact Ultrafilter.mem_map

end Halbeisen

end S_image_preimage_form

section I11_19

/-!
## Halbeisen 11.19: the image of an ultrafilter is an ultrafilter

Item 11.19 says that if `V` is an ultrafilter on `ω` and `f` is a function on `ω`, then the family `f(V)` defined by
the book's formula is again an ultrafilter on `ω`. The glossary's `imageUltrafilter` is `Ultrafilter.map`, so the
ultrafilter property is built into its type and would make the statement trivial. The statement here therefore
goes through the book's own formula, `imageFamily` below, and asserts that this family is the family of some
ultrafilter. The book's function `f` is taken as a function `ℕ → ℕ`, and the book's `V ⊆ P(ω)` is an
`Ultrafilter ℕ`. The glossary bridge `mem_imageUltrafilter_iff` identifies the two descriptions, but is not used
in this statement.

The proof identifies `imageFamily f V` with the image ultrafilter `Ultrafilter.map f V`: a set `x` lies in the
image family exactly when its preimage `f ⁻¹' x` lies in `V`. The ultrafilter property then comes from Mathlib.
-/

namespace Halbeisen

open Set

-- LOCAL DEF

/-- Halbeisen 11.19 (local). The family of sets `x ⊆ ω` that contain the image under `f` of some set in the
ultrafilter `V`, written as the book defines `f(V)`. -/
def imageFamily (f : ℕ → ℕ) (V : Ultrafilter ℕ) : Set (Set ℕ) :=
  {x | ∃ y ∈ V, f '' y ⊆ x}

/-- Halbeisen 11.19. If `V` is an ultrafilter on `ω` and `f : ω → ω`, then the family `f(V)` is an ultrafilter on
`ω`: it is exactly the family of members of some ultrafilter on `ω`. -/
theorem imageFamily_is_ultrafilter (f : ℕ → ℕ) (V : Ultrafilter ℕ) :
    ∃ U : Ultrafilter ℕ, ∀ x : Set ℕ, x ∈ U ↔ x ∈ imageFamily f V := by
  refine ⟨Ultrafilter.map f V, fun x => ?_⟩
  rw [Ultrafilter.mem_map]
  constructor
  · intro hx
    exact ⟨f ⁻¹' x, hx, image_preimage_subset f x⟩
  · rintro ⟨y, hy, hyx⟩
    exact Filter.mem_of_superset hy (fun z hz => hyx (mem_image_of_mem f hz))

end Halbeisen

end I11_19

section I11_20

/-!
## Halbeisen 11.20: the Rudin–Keisler order and isomorphism of ultrafilters

The item states two facts about the Rudin–Keisler order on ultrafilters on `ω`: the relation
`RudinKeislerLE` (`≤_RK`) is reflexive and transitive, and the relation `IsomorphicUltrafilters` (`≡_RK`)
is symmetric, reflexive and transitive over all ultrafilters on `ω`. Both relations are glossary definitions
with `imageUltrafilter` for the image `f(V)`. The equivalence relation is stated with the glossary predicate
`IsEquivalenceOn` on the whole type `Ultrafilter ℕ`, with the relation given as a set of pairs.

The proofs compose images of ultrafilters: the image of an ultrafilter under a composite is the image under the
composite, the identity fixes every ultrafilter, and the inverse of a bijection undoes its image. Mathlib has no
counterpart of the Rudin–Keisler order under this name, and the glossary defines it directly.
-/

namespace Halbeisen

/-- The identity function shows that every ultrafilter is isomorphic to itself. -/
private theorem isomorphicUltrafilters_refl' (U : Ultrafilter ℕ) : IsomorphicUltrafilters U U :=
  ⟨id, Function.bijective_id, (Ultrafilter.map_id U).symm⟩

/-- The image of `V` under a bijection `f` is undone by the image under the inverse bijection. -/
private theorem map_symm_map_bijective (f : ℕ → ℕ) (hf : Function.Bijective f) (V : Ultrafilter ℕ) :
    Ultrafilter.map (⇑(Equiv.ofBijective f hf).symm) (Ultrafilter.map f V) = V := by
  rw [Ultrafilter.map_map]
  have hcomp : (⇑(Equiv.ofBijective f hf).symm ∘ f) = id :=
    funext fun x => (Equiv.ofBijective f hf).symm_apply_apply x
  rw [hcomp, Ultrafilter.map_id]

/-- Isomorphism of ultrafilters is symmetric: the inverse of the bijection witnesses the converse. -/
private theorem isomorphicUltrafilters_symm' {U V : Ultrafilter ℕ} (h : IsomorphicUltrafilters U V) :
    IsomorphicUltrafilters V U := by
  obtain ⟨f, hf, rfl⟩ := h
  exact ⟨⇑(Equiv.ofBijective f hf).symm, (Equiv.ofBijective f hf).symm.bijective,
    (map_symm_map_bijective f hf V).symm⟩

/-- Isomorphism of ultrafilters is transitive: the composite of two bijections is a bijection. -/
private theorem isomorphicUltrafilters_trans' {U V W : Ultrafilter ℕ} (hUV : IsomorphicUltrafilters U V)
    (hVW : IsomorphicUltrafilters V W) : IsomorphicUltrafilters U W := by
  obtain ⟨f, hf, rfl⟩ := hUV
  obtain ⟨g, hg, rfl⟩ := hVW
  exact ⟨f ∘ g, hf.comp hg, Ultrafilter.map_map W g f⟩

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is reflexive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_refl (U : Ultrafilter ℕ) : RudinKeislerLE U U :=
  ⟨id, (Ultrafilter.map_id U).symm⟩

/-- Halbeisen 11.20(a). The Rudin–Keisler relation `≤_RK` is transitive on ultrafilters on `ω`. -/
theorem rudinKeislerLE_trans {U V W : Ultrafilter ℕ} (hUV : RudinKeislerLE U V)
    (hVW : RudinKeislerLE V W) : RudinKeislerLE U W := by
  obtain ⟨f, rfl⟩ := hUV
  obtain ⟨g, rfl⟩ := hVW
  exact ⟨f ∘ g, Ultrafilter.map_map W g f⟩

/-- Halbeisen 11.20(b). The relation `≡_RK` is an equivalence relation over the type of ultrafilters on `ω`. -/
theorem isomorphicUltrafilters_isEquivalenceOn :
    IsEquivalenceOn (Set.univ : Set (Ultrafilter ℕ)) {p : Ultrafilter ℕ × Ultrafilter ℕ | IsomorphicUltrafilters p.1 p.2} :=
  ⟨fun x _ => isomorphicUltrafilters_refl' x,
    fun _ _ _ _ => ⟨fun h => isomorphicUltrafilters_symm' h, fun h => isomorphicUltrafilters_symm' h⟩,
    fun _ _ _ _ _ _ hxy hyz => isomorphicUltrafilters_trans' hxy hyz⟩

end Halbeisen

end I11_20

section I11_21

/-!
## Halbeisen 11.21: pieces of non-isomorphic ultrafilters that are separated by a bijection

Item 11.21 says that, for two non-isomorphic ultrafilters `U` and `V` on `ω` and a bijection `f₀` of `ω`, every
`x₀ ∈ U` and `y₀ ∈ V` contain subsets `x₁ ∈ U` and `y₁ ∈ V` whose `f₀`-image of `y₁` is disjoint from `x₁`. The
ultrafilters are `Ultrafilter ℕ`, isomorphism is the glossary predicate `IsomorphicUltrafilters`, and the
bijection is `Function.Bijective f₀`. The statement is one theorem with no extra hypotheses; no degenerate case
needed a hypothesis. The item cites Fact 11.19 (the image of an ultrafilter is an ultrafilter) only in its proof,
which is built into the glossary type `imageUltrafilter`, so no Cited proposition is taken as a hypothesis. The
proof works in two steps. First, non-isomorphism forces some `x̄ ∈ U` that contains no `f₀`-image of a set in
`V`: otherwise every member of `U` contains such an image, so `U` is contained in the image `f₀(V)`, and two
ultrafilters with one contained in the other are equal, which would make `U` and `V` isomorphic. Second, the
preimage `u := f₀⁻¹[x̄]` is not in `V`, so its complement `ȳ` is in `V`, and `f₀[ȳ]` misses `x̄`. Intersecting
`x̄` with `x₀` and `ȳ` with `y₀` gives the required sets.
-/

namespace Halbeisen

/-- Step one of 11.21: some member of `U` includes no `f₀`-image of a member of `V`. -/
private lemma exists_member_no_image_subset (U V : Ultrafilter ℕ) (hUV : ¬ IsomorphicUltrafilters U V)
    (f₀ : ℕ → ℕ) (hf₀ : Function.Bijective f₀) :
    ∃ xb : Set ℕ, xb ∈ U ∧ ∀ y ∈ V, ¬ (f₀ '' y ⊆ xb) := by
  by_contra h
  push Not at h
  apply hUV
  unfold IsomorphicUltrafilters
  refine ⟨f₀, hf₀, ?_⟩
  refine (Ultrafilter.eq_of_le ?_).symm
  rw [Filter.le_def]
  intro x hx
  obtain ⟨y, hy, hyx⟩ := h x hx
  exact (mem_imageUltrafilter_iff f₀ V x).mpr ⟨y, hy, hyx⟩

/-- Halbeisen 11.21. If `U` and `V` are non-isomorphic ultrafilters on `ω` and `f₀` is a bijection of `ω`,
then any `x₀ ∈ U` and `y₀ ∈ V` contain sets `x₁ ∈ U` and `y₁ ∈ V` with `f₀[y₁] ∩ x₁ = ∅`. -/
theorem exists_subsets_image_disjoint_of_not_isomorphicUltrafilters
    (U V : Ultrafilter ℕ) (hUV : ¬ IsomorphicUltrafilters U V)
    (f₀ : ℕ → ℕ) (hf₀ : Function.Bijective f₀)
    (x₀ : Set ℕ) (hx₀ : x₀ ∈ U) (y₀ : Set ℕ) (hy₀ : y₀ ∈ V) :
    ∃ x₁ y₁ : Set ℕ, x₁ ⊆ x₀ ∧ y₁ ⊆ y₀ ∧ x₁ ∈ U ∧ y₁ ∈ V ∧ (f₀ '' y₁) ∩ x₁ = ∅ := by
  obtain ⟨xb, hxb, hnot⟩ := exists_member_no_image_subset U V hUV f₀ hf₀
  have huV : f₀ ⁻¹' xb ∉ V := fun hu => hnot _ hu (Set.image_preimage_subset f₀ xb)
  have hy : (f₀ ⁻¹' xb)ᶜ ∈ V := Ultrafilter.compl_mem_iff_notMem.mpr huV
  refine ⟨xb ∩ x₀, (f₀ ⁻¹' xb)ᶜ ∩ y₀, Set.inter_subset_right, Set.inter_subset_right,
    Filter.inter_mem hxb hx₀, Filter.inter_mem hy hy₀, ?_⟩
  rw [Set.eq_empty_iff_forall_notMem]
  rintro a ⟨⟨b, hb, rfl⟩, ha⟩
  exact hb.1 ha.1

end Halbeisen

end I11_21

section I11_22

/-!
## Halbeisen 11.22: a fixed ultrafilter image forces a set of fixed points

Item 11.22 says that for an ultrafilter `U` on `ω` and a function `f : ω → ω`, if the image `f(U)` equals `U`, then the
set of natural numbers `n` with `f n = n` belongs to `U`. The book's ultrafilter is an `Ultrafilter ℕ`, its
function is a function `ℕ → ℕ`, and its image `f(U)` is the glossary's `imageUltrafilter f U`, which is
`Ultrafilter.map f U` and is bridged to the book's formula by `mem_imageUltrafilter_iff`. The equality `f(U) = U`
is an equality of ultrafilters, that is, of the families of their members.

The proof follows the book's three-way split of `ℕ` into the points where `f` decreases, fixes or increases the
index. The fixed points are the complement of the other two pieces, so it suffices to show that neither the
decreasing set nor the increasing set belongs to `U`. Both are handled by one principle: a set `P` in `U` with
`f n ∉ P` for every `n ∈ P` cannot exist, because `f⁻¹ P` then also lies in `U`. A piece is split into two
classes, by the parity of the time its orbit takes to leave the piece or, for the forever-increasing orbits, by the
parity of the path joining each orbit to a base point, and each class has the forbidden property.
-/

namespace Halbeisen

/-- If `f(U) = U`, then the preimage under `f` of every member of `U` is a member of `U`. -/
private lemma preimage_mem_of_image_eq {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U) :
    ∀ A ∈ U, f ⁻¹' A ∈ U := by
  intro A hA
  have hAi : A ∈ imageUltrafilter f U := by
    rw [hf]
    exact hA
  obtain ⟨y, hy, hyA⟩ := (mem_imageUltrafilter_iff f U A).mp hAi
  exact Filter.mem_of_superset hy (fun n hn => hyA ⟨n, hn, rfl⟩)

/-- Every member of `U` contains a point whose image is again in it. -/
private lemma exists_self_map {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {A : Set ℕ} (hA : A ∈ U) : ∃ n ∈ A, f n ∈ A := by
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (Filter.inter_mem hA (hU A hA))
  exact ⟨n, hn.1, hn.2⟩

/-- A set whose points are all mapped out of it does not belong to `U`. -/
private lemma not_mem_of_self_avoiding {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {P : Set ℕ} (hP : ∀ n ∈ P, f n ∉ P) : P ∉ U := by
  intro hPU
  obtain ⟨n, hn, hfn⟩ := exists_self_map hU hPU
  exact hP n hn hfn

/-- A union of two self-avoiding sets does not belong to `U`, since `U` contains one of the two pieces. -/
private lemma not_mem_of_union_self_avoiding {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U)
    {A B : Set ℕ} (hA : ∀ n ∈ A, f n ∉ A) (hB : ∀ n ∈ B, f n ∉ B) : A ∪ B ∉ U := by
  intro h
  rcases Ultrafilter.union_mem_iff.mp h with h' | h'
  · exact not_mem_of_self_avoiding hU hA h'
  · exact not_mem_of_self_avoiding hU hB h'

/-- The first time the orbit of `n` under `f` leaves `S`, as a natural number (meaningful when it leaves). -/
private noncomputable def exitTime_I11_22 (f : ℕ → ℕ) (S : Set ℕ) (n : ℕ) : ℕ :=
  sInf {k | f^[k] n ∉ S}

private lemma exitTime_mem {f : ℕ → ℕ} {S : Set ℕ} {n : ℕ} (h : ∃ k, f^[k] n ∉ S) :
    f^[exitTime_I11_22 f S n] n ∉ S :=
  Nat.sInf_mem (s := {k | f^[k] n ∉ S}) h

private lemma exitTime_le {f : ℕ → ℕ} {S : Set ℕ} {n k : ℕ} (h : f^[k] n ∉ S) :
    exitTime_I11_22 f S n ≤ k :=
  Nat.sInf_le (s := {k | f^[k] n ∉ S}) h

/-- Along an orbit that starts in `S` and leaves it, the exit time of the image is one less than that of the point. -/
private lemma exitTime_succ {f : ℕ → ℕ} {S : Set ℕ} {n : ℕ} (hnS : n ∈ S) (hex : ∃ k, f^[k] n ∉ S) :
    exitTime_I11_22 f S (f n) + 1 = exitTime_I11_22 f S n := by
  have hmem : f^[exitTime_I11_22 f S n] n ∉ S := exitTime_mem hex
  have hpos : 0 < exitTime_I11_22 f S n := by
    rcases Nat.eq_zero_or_pos (exitTime_I11_22 f S n) with h0 | h0
    · rw [h0, Function.iterate_zero_apply] at hmem
      exact absurd hnS hmem
    · exact h0
  obtain ⟨j, hj⟩ : ∃ j, exitTime_I11_22 f S n = j + 1 := ⟨exitTime_I11_22 f S n - 1, by omega⟩
  have hstep : f^[j + 1] n = f^[j] (f n) := Function.iterate_succ_apply f j n
  have hjex : f^[j] (f n) ∉ S := by
    rw [← hstep, ← hj]
    exact hmem
  have h1 : exitTime_I11_22 f S (f n) ≤ j := exitTime_le hjex
  have hfex : ∃ k, f^[k] (f n) ∉ S := ⟨j, hjex⟩
  have hstep2 : f^[exitTime_I11_22 f S (f n) + 1] n = f^[exitTime_I11_22 f S (f n)] (f n) :=
    Function.iterate_succ_apply f _ n
  have h2 : exitTime_I11_22 f S n ≤ exitTime_I11_22 f S (f n) + 1 := by
    apply exitTime_le (k := exitTime_I11_22 f S (f n) + 1)
    rw [hstep2]
    exact exitTime_mem hfex
  omega

/-- The exit set of `S` (the points of `S` whose orbit later leaves `S`) does not belong to `U`. It splits into
two classes by the parity of the exit time, and along the orbit the parity flips, so each class is self-avoiding. -/
private lemma exit_set_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) (S : Set ℕ) :
    {n | n ∈ S ∧ ∃ k, f^[k] n ∉ S} ∉ U := by
  have hsplit : {n | n ∈ S ∧ ∃ k, f^[k] n ∉ S} =
      {n | n ∈ S ∧ (∃ k, f^[k] n ∉ S) ∧ exitTime_I11_22 f S n % 2 = 1} ∪
        {n | n ∈ S ∧ (∃ k, f^[k] n ∉ S) ∧ exitTime_I11_22 f S n % 2 = 0} := by
    ext n
    simp only [Set.mem_ofPred_eq, Set.mem_union]
    constructor
    · rintro ⟨h1, h2⟩
      rcases Nat.mod_two_eq_zero_or_one (exitTime_I11_22 f S n) with h | h
      · exact Or.inr ⟨h1, h2, h⟩
      · exact Or.inl ⟨h1, h2, h⟩
    · rintro (⟨h1, h2, _⟩ | ⟨h1, h2, _⟩)
      · exact ⟨h1, h2⟩
      · exact ⟨h1, h2⟩
  rw [hsplit]
  apply not_mem_of_union_self_avoiding hU
  · intro n hn hfn
    obtain ⟨h1, h2, h3⟩ := hn
    obtain ⟨_, _, h3'⟩ := hfn
    have := exitTime_succ h1 h2
    omega
  · intro n hn hfn
    obtain ⟨h1, h2, h3⟩ := hn
    obtain ⟨_, _, h3'⟩ := hfn
    have := exitTime_succ h1 h2
    omega

/-- On the decreasing set `{n | f n < n}` every orbit eventually leaves the set, since a strictly decreasing
sequence of natural numbers cannot stay forever. -/
private lemma decreasing_exit (f : ℕ → ℕ) (n : ℕ) : ∃ k, f^[k] n ∉ {x | f x < x} := by
  by_contra h
  have hall : ∀ k, f^[k] n ∈ {x | f x < x} := fun k => by
    by_contra hk
    exact h ⟨k, hk⟩
  have bound : ∀ k, f^[k] n + k ≤ n := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have hk : f (f^[k] n) < f^[k] n := hall k
      have hs : f^[k + 1] n = f (f^[k] n) := Function.iterate_succ_apply' f k n
      omega
  have := bound (n + 1)
  omega

/-- Along an orbit that stays in `{y | y < f y}`, the iterates of `f` form a strictly increasing sequence. -/
private lemma strictMono_orbit {f : ℕ → ℕ} {x : ℕ} (hx : ∀ k, f^[k] x ∈ {y | y < f y}) :
    StrictMono (fun a => f^[a] x) := by
  apply strictMono_nat_of_lt_succ
  intro a
  have hs : f^[a + 1] x = f (f^[a] x) := Function.iterate_succ_apply' f a x
  show f^[a] x < f^[a + 1] x
  rw [hs]
  exact hx a

/-- Two witnesses that the orbits of `m` and `n` meet have sums of the same parity, when the orbit of `n`
is increasing: the orbit of `n` is injective, so the two witnesses differ by a shift that preserves parity. -/
private lemma parity_aux {f : ℕ → ℕ} {m n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y})
    {k k' j j' : ℕ} (h1 : f^[k] m = f^[k'] n) (h2 : f^[j] m = f^[j'] n) (hkj : k ≤ j) :
    (k + k') % 2 = (j + j') % 2 := by
  have hinj := (strictMono_orbit hn).injective
  have e1 : f^[j] m = f^[j - k + k] m := by
    rw [Nat.sub_add_cancel hkj]
  have e2 : f^[j - k + k] m = f^[j - k] (f^[k] m) := Function.iterate_add_apply f (j - k) k m
  have e3 : f^[j - k] (f^[k] m) = f^[j - k + k'] n := by
    rw [h1]
    exact (Function.iterate_add_apply f (j - k) k' n).symm
  have e4 : f^[j'] n = f^[j - k + k'] n := by
    rw [← h2, e1, e2, e3]
  have e5 : j' = j - k + k' := hinj e4
  omega

private lemma parity_of_witnesses {f : ℕ → ℕ} {m n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y})
    {k k' j j' : ℕ} (h1 : f^[k] m = f^[k'] n) (h2 : f^[j] m = f^[j'] n) :
    (k + k') % 2 = (j + j') % 2 := by
  rcases le_total k j with h | h
  · exact parity_aux hn h1 h2 h
  · exact (parity_aux hn h2 h1 h).symm

/-- A base point for the orbit of `n`: the least point whose orbit stays increasing and whose orbit meets the
orbit of `n`. -/
private noncomputable def baseOf (f : ℕ → ℕ) (n : ℕ) : ℕ :=
  sInf {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n}

private lemma baseOf_spec {f : ℕ → ℕ} {n : ℕ} (hn : ∀ k, f^[k] n ∈ {y | y < f y}) :
    (∀ k, f^[k] (baseOf f n) ∈ {y | y < f y}) ∧ ∃ k k', f^[k] (baseOf f n) = f^[k'] n := by
  have hne : Set.Nonempty {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n} :=
    ⟨n, hn, 0, 0, rfl⟩
  exact Nat.sInf_mem (s := {m | (∀ k, f^[k] m ∈ {y | y < f y}) ∧ ∃ k k', f^[k] m = f^[k'] n}) hne

/-- The base point of `f n` is the base point of `n`: both are the least point of the same set. -/
private lemma baseOf_succ (f : ℕ → ℕ) (n : ℕ) : baseOf f (f n) = baseOf f n := by
  unfold baseOf
  congr 1
  ext m
  constructor
  · rintro ⟨hI, k, k', h⟩
    exact ⟨hI, k, k' + 1, h.trans (Function.iterate_succ_apply f k' n).symm⟩
  · rintro ⟨hI, k, k', h⟩
    cases k' with
    | zero => exact ⟨hI, k + 1, 0, by simp [Function.iterate_succ_apply', h]⟩
    | succ j => exact ⟨hI, k, j, h.trans (Function.iterate_succ_apply f j n)⟩

/-- The points whose whole orbit stays in `{y | y < f y}` and which never leave it do not belong to `U`.
They are split into two classes by the parity of the path joining each point to its base point; along the
orbit the parity flips, so each class is self-avoiding. -/
private lemma increasing_forever_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) :
    {n | ∀ k, f^[k] n ∈ {y | y < f y}} ∉ U := by
  intro hW
  have hA : ∀ n ∈ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
      ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0},
      f n ∉ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn hfn
    obtain ⟨hI, k, k', hk, hkpar⟩ := hn
    obtain ⟨-, j, j', hw, hjpar⟩ := hfn
    rw [baseOf_succ] at hw
    have hw' : f^[j] (baseOf f n) = f^[j' + 1] n :=
      hw.trans (Function.iterate_succ_apply f j' n).symm
    have hpar := parity_of_witnesses hI hk hw'
    omega
  have hB : ∀ n ∈ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
      ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0},
      f n ∉ {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn hfn
    obtain ⟨hI, hnot⟩ := hn
    obtain ⟨-, hnot'⟩ := hfn
    rw [baseOf_succ] at hnot'
    obtain ⟨-, k, k', hk⟩ := baseOf_spec hI
    have hodd : (k + k') % 2 = 1 := by
      by_contra hc
      exact hnot ⟨k, k', hk, by omega⟩
    cases k' with
    | zero =>
      exact hnot' ⟨k + 1, 0, by simp [Function.iterate_succ_apply', hk], by omega⟩
    | succ j =>
      exact hnot' ⟨k, j, hk.trans (Function.iterate_succ_apply f j n), by omega⟩
  have hsub : {n | ∀ k, f^[k] n ∈ {y | y < f y}} ⊆
      {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} ∪
      {n | (∀ k, f^[k] n ∈ {y | y < f y}) ∧
        ¬ ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0} := by
    intro n hn
    by_cases h : ∃ k k', f^[k] (baseOf f n) = f^[k'] n ∧ (k + k') % 2 = 0
    · exact Set.mem_union_left _ ⟨hn, h⟩
    · exact Set.mem_union_right _ ⟨hn, h⟩
  exact not_mem_of_union_self_avoiding hU hA hB (Filter.mem_of_superset hW hsub)

/-- The increasing set `{n | n < f n}` does not belong to `U`. The points of it whose orbit eventually leaves
the set form a set not in `U` by the exit argument, and the points whose whole orbit stays in it form a set not
in `U` by the parity argument; these two sets cover the increasing set. -/
private lemma increasing_not_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hU : ∀ A ∈ U, f ⁻¹' A ∈ U) :
    {x | x < f x} ∉ U := by
  intro hIU
  have hI0c : {n | n ∈ {x | x < f x} ∧ ∃ k, f^[k] n ∉ {x | x < f x}}ᶜ ∈ U :=
    Ultrafilter.compl_mem_iff_notMem.mpr (exit_set_not_mem hU {x | x < f x})
  have hIw : {n | ∀ k, f^[k] n ∈ {y | y < f y}} ∈ U := by
    refine Filter.mem_of_superset (Filter.inter_mem hIU hI0c) ?_
    intro n hn k
    by_contra hk
    exact hn.2 ⟨hn.1, k, hk⟩
  exact increasing_forever_not_mem hU hIw

/-- Halbeisen 11.22. For every ultrafilter `U` on `ω` and every function `f : ω → ω`, if the image of `U`
under `f` is `U` itself, then the set of `n` with `f n = n` belongs to `U`. -/
theorem fixedPoints_mem_of_imageUltrafilter_eq (U : Ultrafilter ℕ) (f : ℕ → ℕ)
    (hf : imageUltrafilter f U = U) : {n : ℕ | f n = n} ∈ U := by
  have hU := preimage_mem_of_image_eq hf
  by_contra hE
  have hEc : {n : ℕ | f n = n}ᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hE
  have hsub : {n : ℕ | f n = n}ᶜ ⊆ {x | f x < x} ∪ {x | x < f x} := by
    intro n hn
    rcases lt_or_gt_of_ne (show f n ≠ n from hn) with h | h
    · exact Set.mem_union_left _ h
    · exact Set.mem_union_right _ h
  rcases Ultrafilter.union_mem_iff.mp (Filter.mem_of_superset hEc hsub) with hD | hI
  · have hDexit : {n | n ∈ {x | f x < x} ∧ ∃ k, f^[k] n ∉ {x | f x < x}} ∈ U :=
      Filter.mem_of_superset hD (fun n hn => ⟨hn, decreasing_exit f n⟩)
    exact exit_set_not_mem hU {x | f x < x} hDexit
  · exact increasing_not_mem hU hI

end Halbeisen

end I11_22

section I11_23

/-!
## Halbeisen 11.23: mutual Rudin–Keisler reducibility of ultrafilters

Item 11.23 says that two ultrafilters on `ω` which are each Rudin–Keisler reducible to the other are
isomorphic in the Rudin–Keisler sense. The Lean statement takes two `Ultrafilter ℕ` (all ultrafilters
on `ω`, as the book has it, with no freeness hypothesis) and the two glossary relations `RudinKeislerLE`
and `IsomorphicUltrafilters`, with no extra hypotheses.

The statement uses no Cited, Related Result or Unproved proposition, so no earlier item file is imported.
The argument needs the fixed-point lemma of item 11.22 (for the composite `f ∘ g`). That lemma is proved
here, privately, from scratch, so this file does not depend on the separate file for 11.22.

The proof has three parts. First, an ultrafilter that is invariant under a function `f` (`f(U) = U`)
contains a set on which `f` fixes every point, by a case split on whether `f n` is below, equal to, or
above `n`; the decreasing and the increasing cases are each reduced to a two-colouring argument.
Second, given a set in the ultrafilter on which the composite is the identity, a bijection that agrees with
`g` on a large subset of that set is built from two equivalences of complements. Third, that bijection
witnesses the isomorphism, since the ultrafilter is determined by its image under a map that agrees with
`g` on a set in the ultrafilter.
-/

namespace Halbeisen

open Function

/-- An ultrafilter `U` with `f(U) = U` has, for every member `X`, a point `n ∈ X` with `f n ∈ X`. -/
private lemma h1123_exists_mem_image_mem {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {X : Set ℕ} (hX : X ∈ U) : ∃ n ∈ X, f n ∈ X := by
  by_contra hcon
  push Not at hcon
  have himg : f '' X ∈ imageUltrafilter f U :=
    Ultrafilter.mem_map.mpr (Filter.mem_of_superset hX (fun n hn => ⟨n, hn, rfl⟩))
  rw [hf] at himg
  obtain ⟨n, hnX, hnf⟩ := Filter.nonempty_of_mem (Filter.inter_mem hX himg)
  obtain ⟨m, hm, rfl⟩ := hnf
  exact hcon m hm hnX

/-- If every point of `T` has an iterate leaving `T`, then `T` is not a member of `U`, where `f(U) = U`.
The exit times give a parity colouring of `T` in which `f` always changes colour. -/
private lemma h1123_not_mem_of_exits {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {T : Set ℕ} (hT : ∀ n ∈ T, ∃ k, f^[k] n ∉ T) : T ∉ U := by
  classical
  intro hTU
  have hex : ∀ n, ∃ k, f^[k] n ∉ T := fun n => by
    by_cases h : n ∈ T
    · exact hT n h
    · exact ⟨0, h⟩
  obtain ⟨d, hd⟩ : ∃ d : ℕ → ℕ, ∀ n, d n = Nat.find (hex n) := ⟨_, fun n => rfl⟩
  have hspec : ∀ n, f^[d n] n ∉ T := fun n => by
    rw [hd]
    exact Nat.find_spec (hex n)
  have hmin : ∀ n k, f^[k] n ∉ T → d n ≤ k := fun n k h => by
    rw [hd]
    exact Nat.find_min' (hex n) h
  have hpos : ∀ n, n ∈ T → 1 ≤ d n := by
    intro n hn
    by_contra h
    have h0 : d n = 0 := by omega
    have h' := hspec n
    rw [h0] at h'
    exact h' hn
  have hstep : ∀ n, n ∈ T → f n ∈ T → d n = d (f n) + 1 := by
    intro n hn hfn
    have h1 : d n ≤ d (f n) + 1 := by
      apply hmin n
      rw [Function.iterate_succ_apply]
      exact hspec (f n)
    have h2 : d (f n) + 1 ≤ d n := by
      have hm : d (f n) ≤ d n - 1 := by
        apply hmin (f n)
        have hp := hpos n hn
        have heq : f^[d n - 1] (f n) = f^[d n] n := by
          rw [← Function.iterate_succ_apply]
          congr 1
          omega
        rw [heq]
        exact hspec n
      have hp := hpos n hn
      omega
    omega
  have hcover : T = {n | n ∈ T ∧ d n % 2 = 0} ∪ {n | n ∈ T ∧ d n % 2 = 1} := by
    ext n
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · intro hn
      rcases Nat.mod_two_eq_zero_or_one (d n) with h | h
      · exact Or.inl ⟨hn, h⟩
      · exact Or.inr ⟨hn, h⟩
    · rintro (h | h) <;> exact h.1
  rw [hcover] at hTU
  rcases Ultrafilter.union_mem_iff.mp hTU with h0 | h1
  · obtain ⟨n, ⟨hn, hn2⟩, hfn⟩ := h1123_exists_mem_image_mem hf h0
    obtain ⟨hfT, hfn2⟩ := hfn
    have := hstep n hn hfT
    omega
  · obtain ⟨n, ⟨hn, hn2⟩, hfn⟩ := h1123_exists_mem_image_mem hf h1
    obtain ⟨hfT, hfn2⟩ := hfn
    have := hstep n hn hfT
    omega

/-- The set of points that `f` strictly decreases is not a member of an ultrafilter `U` with `f(U) = U`. -/
private lemma h1123_not_mem_decreasing {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U) :
    {n : ℕ | f n < n} ∉ U := by
  apply h1123_not_mem_of_exits hf
  intro n _
  by_contra hall
  push Not at hall
  have hdec : ∀ k, f^[k] n + k ≤ n := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have h1 : f (f^[k] n) < f^[k] n := hall k
      rw [Function.iterate_succ_apply']
      omega
  have := hdec (n + 1)
  omega

/-- A set `T` in an ultrafilter `U` with `f(U) = U`, on which `f` maps `T` into itself and strictly
increases every point, cannot exist: a two-colouring of `T` in which `f` changes colour is found from
the least representative of each forward-orbit class. -/
private lemma h1123_false_of_increasing {U : Ultrafilter ℕ} {f : ℕ → ℕ} (hf : imageUltrafilter f U = U)
    {T : Set ℕ} (hT : T ∈ U) (hTmap : ∀ n ∈ T, f n ∈ T) (hinc : ∀ n ∈ T, n < f n) : False := by
  classical
  have horb : ∀ b ∈ T, ∀ k, f^[k] b ∈ T := by
    intro b hb k
    induction k with
    | zero => exact hb
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact hTmap _ ih
  have hmono : ∀ b ∈ T, StrictMono (fun k => f^[k] b) := by
    intro b hb
    apply strictMono_nat_of_lt_succ
    intro k
    show f^[k] b < f^[k + 1] b
    rw [Function.iterate_succ_apply']
    exact hinc _ (horb b hb k)
  -- The parity of the exponents of a common point is determined by the orbit of `b`.
  have hW : ∀ a b, b ∈ T → ∀ k k' j j' : ℕ, f^[k] a = f^[k'] b → f^[j] a = f^[j'] b →
      (Even (k + k') ↔ Even (j + j')) := by
    intro a b hb k k' j j' h1 h2
    have hinj := (hmono b hb).injective
    rcases le_total k j with hkj | hjk
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hkj
      have h3 : f^[k + d] a = f^[d] (f^[k'] b) := by
        rw [← h1, add_comm, Function.iterate_add_apply]
      have h4 : f^[j'] b = f^[d + k'] b := by
        rw [← h2, h3, Function.iterate_add_apply]
      have h5 : j' = d + k' := hinj h4
      subst h5
      simp only [Nat.even_iff]
      omega
    · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hjk
      have h3 : f^[j + d] a = f^[d] (f^[j'] b) := by
        rw [← h2, add_comm, Function.iterate_add_apply]
      have h4 : f^[k'] b = f^[d + j'] b := by
        rw [← h1, h3, Function.iterate_add_apply]
      have h5 : k' = d + j' := hinj h4
      subst h5
      simp only [Nat.even_iff]
      omega
  -- A representative of the forward-orbit class of each point of `T`, chosen as least.
  have hr : ∀ n, ∃ m, n ∈ T → (m ∈ T ∧ ∃ k k' : ℕ, f^[k] m = f^[k'] n) ∧
      ∀ m' ∈ T, (∃ k k' : ℕ, f^[k] m' = f^[k'] n) → m ≤ m' := by
    intro n
    by_cases hn : n ∈ T
    · have hex : ∃ m, m ∈ T ∧ ∃ k k' : ℕ, f^[k] m = f^[k'] n := ⟨n, hn, 0, 0, rfl⟩
      exact ⟨Nat.find hex, fun _ => ⟨Nat.find_spec hex, fun m' hm' hsol => Nat.find_min' hex ⟨hm', hsol⟩⟩⟩
    · exact ⟨0, fun h => absurd h hn⟩
  choose r hr using hr
  have hrf : ∀ n ∈ T, r (f n) = r n := by
    intro n hn
    have hfn : f n ∈ T := hTmap n hn
    have hiff : ∀ m, (∃ k k' : ℕ, f^[k] m = f^[k'] (f n)) ↔ (∃ k k' : ℕ, f^[k] m = f^[k'] n) := by
      intro m
      constructor
      · rintro ⟨k, k', h⟩
        exact ⟨k, k' + 1, h.trans (Function.iterate_succ_apply f k' n).symm⟩
      · rintro ⟨k, k', h⟩
        refine ⟨k + 1, k', ?_⟩
        rw [Function.iterate_succ_apply', h, ← Function.iterate_succ_apply' f k' n,
          Function.iterate_succ_apply]
    apply le_antisymm
    · exact (hr (f n) hfn).2 (r n) (hr n hn).1.1 ((hiff (r n)).mpr (hr n hn).1.2)
    · exact (hr n hn).2 (r (f n)) (hr (f n) hfn).1.1 ((hiff (r (f n))).mp (hr (f n) hfn).1.2)
  obtain ⟨C, hC⟩ : ∃ C : ℕ → Prop, ∀ n, C n ↔ ∃ k k' : ℕ, f^[k] (r n) = f^[k'] n ∧ Even (k + k') :=
    ⟨fun n => ∃ k k' : ℕ, f^[k] (r n) = f^[k'] n ∧ Even (k + k'), fun n => Iff.rfl⟩
  have hcolour : ∀ n ∈ T, C n ↔ ¬ C (f n) := by
    intro n hn
    have hfn : f n ∈ T := hTmap n hn
    obtain ⟨k1, k1', h1⟩ := (hr n hn).1.2
    have h2' := (hr (f n) hfn).1.2
    rw [hrf n hn] at h2'
    obtain ⟨k2, k2', h2⟩ := h2'
    have h3 : f^[k2] (r n) = f^[k2' + 1] n := h2.trans (Function.iterate_succ_apply f k2' n).symm
    have hCn : C n ↔ Even (k1 + k1') := by
      rw [hC]
      constructor
      · rintro ⟨j, j', hj, hev⟩
        exact (hW (r n) n hn k1 k1' j j' h1 hj).mpr hev
      · intro hev
        exact ⟨k1, k1', h1, hev⟩
    have hCfn : C (f n) ↔ Even (k2 + k2') := by
      rw [hC, hrf n hn]
      constructor
      · rintro ⟨j, j', hj, hev⟩
        exact (hW (r n) (f n) hfn k2 k2' j j' h2 hj).mpr hev
      · intro hev
        exact ⟨k2, k2', h2, hev⟩
    have hX := hW (r n) n hn k1 k1' k2 (k2' + 1) h1 h3
    have hX' : Even (k1 + k1') ↔ ¬ Even (k2 + k2') := by
      rw [hX, show k2 + (k2' + 1) = (k2 + k2') + 1 by ring, Nat.even_add_one]
    rw [hCn, hCfn]
    exact hX'
  have hA : {n | n ∈ T ∧ C n} ∪ {n | n ∈ T ∧ ¬ C n} = T := by
    ext n
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hn
      by_cases hc : C n
      · exact Or.inl ⟨hn, hc⟩
      · exact Or.inr ⟨hn, hc⟩
  rw [← hA] at hT
  rcases Ultrafilter.union_mem_iff.mp hT with hAU | hBU
  · obtain ⟨n, ⟨hn, hcn⟩, hfn⟩ := h1123_exists_mem_image_mem hf hAU
    exact ((hcolour n hn).mp hcn) hfn.2
  · obtain ⟨n, ⟨hn, hcn⟩, hfn⟩ := h1123_exists_mem_image_mem hf hBU
    exact hcn ((hcolour n hn).mpr hfn.2)

/-- Lemma 11.22 of the book, proved privately here. If `f(U) = U` for an ultrafilter `U` on `ω`, then the
set of fixed points of `f` belongs to `U`. -/
private lemma h1123_fixed_mem (U : Ultrafilter ℕ) (f : ℕ → ℕ) (hf : imageUltrafilter f U = U) :
    {n : ℕ | f n = n} ∈ U := by
  classical
  by_contra hE
  have hcompl : {n : ℕ | f n = n}ᶜ ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr hE
  have hcov : {n : ℕ | f n = n}ᶜ = {n : ℕ | f n < n} ∪ {n : ℕ | n < f n} := by
    ext n
    simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_ofPred_eq]
    omega
  rw [hcov] at hcompl
  rcases Ultrafilter.union_mem_iff.mp hcompl with hD | hI
  · exact h1123_not_mem_decreasing hf hD
  · have hI0 : {n : ℕ | n < f n ∧ ∃ k, f^[k] n ∉ {m : ℕ | m < f m}} ∉ U :=
      h1123_not_mem_of_exits hf (fun n hn => by
        obtain ⟨_, k, hk⟩ := hn
        exact ⟨k, fun hmem => hk hmem.1⟩)
    have hsplit : {m : ℕ | m < f m} = {n : ℕ | n < f n ∧ ∃ k, f^[k] n ∉ {m : ℕ | m < f m}} ∪
        {n : ℕ | n < f n ∧ ∀ k, f^[k] n ∈ {m : ℕ | m < f m}} := by
      ext n
      simp only [Set.mem_union, Set.mem_ofPred_eq]
      constructor
      · intro hn
        by_cases h : ∃ k, f^[k] n ∉ {m : ℕ | m < f m}
        · exact Or.inl ⟨hn, h⟩
        · push Not at h
          exact Or.inr ⟨hn, h⟩
      · rintro (h | h) <;> exact h.1
    rw [hsplit] at hI
    rcases Ultrafilter.union_mem_iff.mp hI with hI0' | hIw
    · exact absurd hI0' hI0
    · refine h1123_false_of_increasing hf hIw ?_ (fun n hn => hn.1)
      intro n hn
      obtain ⟨hn1, hn2⟩ := hn
      have h1 : f n ∈ {m : ℕ | m < f m} := hn2 1
      refine ⟨h1, fun k => ?_⟩
      rw [← Function.iterate_succ_apply]
      exact hn2 (k + 1)

/-- An infinite set splits into two disjoint infinite pieces whose union is the whole set. -/
private lemma h1123_exists_split_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ P Q : Set ℕ, P ∪ Q = S ∧ Disjoint P Q ∧ P.Infinite ∧ Q.Infinite := by
  classical
  let e := Set.Infinite.natEmbedding S hS
  let φ : ℕ → ℕ := fun k => (e k : ℕ)
  have hφinj : Function.Injective φ := fun a b h => e.injective (Subtype.ext h)
  have hφS : ∀ k, φ k ∈ S := fun k => (e k).2
  have hPmem : ∀ k, φ (2 * k) ∈ {s | s ∈ S ∧ ∃ k, φ (2 * k) = s} := fun k => ⟨hφS _, k, rfl⟩
  have hQmem : ∀ k, φ (2 * k + 1) ∈ {s | s ∈ S ∧ ¬ ∃ k, φ (2 * k) = s} := by
    intro k
    refine ⟨hφS _, ?_⟩
    rintro ⟨j, hj⟩
    have := hφinj hj
    omega
  refine ⟨{s | s ∈ S ∧ ∃ k, φ (2 * k) = s}, {s | s ∈ S ∧ ¬ ∃ k, φ (2 * k) = s}, ?_, ?_, ?_, ?_⟩
  · ext s
    simp only [Set.mem_union, Set.mem_ofPred_eq]
    constructor
    · rintro (h | h) <;> exact h.1
    · intro hs
      by_cases h : ∃ k, φ (2 * k) = s
      · exact Or.inl ⟨hs, h⟩
      · exact Or.inr ⟨hs, h⟩
  · rw [Set.disjoint_left]
    rintro s ⟨_, h1⟩ ⟨_, h2⟩
    exact h2 h1
  · refine Set.infinite_of_injective_forall_mem (f := fun k => φ (2 * k)) ?_ hPmem
    intro a b h
    have := hφinj h
    omega
  · refine Set.infinite_of_injective_forall_mem (f := fun k => φ (2 * k + 1)) ?_ hQmem
    intro a b h
    have := hφinj h
    omega

/-- Given a member `S` of an ultrafilter on which `g` is injective, some member `x ⊆ S` of the
ultrafilter has infinite complement and infinite complement of its image under `g`. -/
private lemma h1123_exists_good_subset {U : Ultrafilter ℕ} {g : ℕ → ℕ} {S : Set ℕ} (hS : S ∈ U)
    (hinj : Set.InjOn g S) :
    ∃ x ∈ U, x ⊆ S ∧ xᶜ.Infinite ∧ (g '' x)ᶜ.Infinite := by
  by_cases hfin : S.Finite
  · exact ⟨S, hS, subset_rfl, hfin.infinite_compl, (hfin.image g).infinite_compl⟩
  · have hSinf : S.Infinite := hfin
    obtain ⟨P, Q, hPQ, hdisj, hPi, hQi⟩ := h1123_exists_split_infinite hSinf
    have hPS : P ⊆ S := by
      rw [← hPQ]
      exact Set.subset_union_left
    have hQS : Q ⊆ S := by
      rw [← hPQ]
      exact Set.subset_union_right
    have hU : P ∪ Q ∈ U := by
      rw [hPQ]
      exact hS
    have key : ∀ x y : Set ℕ, x ⊆ S → y ⊆ S → Disjoint x y → y.Infinite →
        xᶜ.Infinite ∧ (g '' x)ᶜ.Infinite := by
      intro x y hxS hyS hxy hyi
      constructor
      · exact Set.Infinite.mono (fun a ha hax => Set.disjoint_left.mp hxy hax ha) hyi
      · refine Set.Infinite.mono ?_ (Set.Infinite.image (hinj.mono hyS) hyi)
        rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hab⟩
        have hba : b = a := hinj (hxS hb) (hyS ha) hab
        subst hba
        exact Set.disjoint_left.mp hxy hb ha
    rcases Ultrafilter.union_mem_iff.mp hU with hP | hQ
    · obtain ⟨h1, h2⟩ := key P Q hPS hQS hdisj hQi
      exact ⟨P, hP, hPS, h1, h2⟩
    · obtain ⟨h1, h2⟩ := key Q P hQS hPS hdisj.symm hPi
      exact ⟨Q, hQ, hQS, h1, h2⟩

/-- If `g` is injective on `x` and both complements are infinite, some permutation of `ℕ` agrees with
`g` on `x`. -/
private lemma h1123_exists_equiv_extend {g : ℕ → ℕ} {x : Set ℕ} (hinj : Set.InjOn g x)
    (h1 : xᶜ.Infinite) (h2 : (g '' x)ᶜ.Infinite) :
    ∃ e : ℕ ≃ ℕ, ∀ n ∈ x, e n = g n := by
  classical
  have := h1.to_subtype
  have := h2.to_subtype
  obtain ⟨eb⟩ := (nonempty_equiv_of_countable : Nonempty (↥xᶜ ≃ ↥(g '' x)ᶜ))
  let ea : {n // n ∈ x} ≃ {n // n ∈ g '' x} := Equiv.Set.imageOfInjOn g x hinj
  let eb' : {n // ¬ (n ∈ x)} ≃ {n // ¬ (n ∈ g '' x)} := eb
  refine ⟨Equiv.subtypeCongr ea eb', fun n hn => ?_⟩
  simp [Equiv.subtypeCongr, hn]
  rfl

/-- Halbeisen 11.23. If each of two ultrafilters on `ω` is Rudin–Keisler reducible to the other, then the
two ultrafilters are isomorphic. -/
theorem isomorphicUltrafilters_of_rudinKeislerLE_of_rudinKeislerLE (U V : Ultrafilter ℕ)
    (hUV : RudinKeislerLE U V) (hVU : RudinKeislerLE V U) : IsomorphicUltrafilters U V := by
  classical
  unfold RudinKeislerLE at hUV hVU
  obtain ⟨f, hf⟩ := hUV
  obtain ⟨g, hg⟩ := hVU
  have hf' : U = Ultrafilter.map f V := hf
  have hg' : V = Ultrafilter.map g U := hg
  have hcomp : imageUltrafilter (fun n => f (g n)) U = U := by
    show Ultrafilter.map (fun n => f (g n)) U = U
    rw [show Ultrafilter.map (fun n => f (g n)) U = Ultrafilter.map f (Ultrafilter.map g U) from
      (Ultrafilter.map_map U g f).symm, ← hg', ← hf']
  have hinj : Set.InjOn g {n | f (g n) = n} := by
    intro a ha b hb hab
    have ha' : f (g a) = a := ha
    have hb' : f (g b) = b := hb
    calc a = f (g a) := ha'.symm
      _ = f (g b) := by rw [hab]
      _ = b := hb'
  obtain ⟨x, hxU, hxS, hxi1, hxi2⟩ :=
    h1123_exists_good_subset (h1123_fixed_mem U _ hcomp) hinj
  obtain ⟨e, he⟩ := h1123_exists_equiv_extend (hinj.mono hxS) hxi1 hxi2
  have hle : (Ultrafilter.map e U : Filter ℕ) ≤ V := by
    rw [Filter.le_def]
    intro s hs
    have hs' : s ∈ Ultrafilter.map g U := by
      rw [← hg']
      exact hs
    have hgs : g ⁻¹' s ∈ U := Ultrafilter.mem_map.mp hs'
    exact Ultrafilter.mem_map.mpr (Filter.mem_of_superset (Filter.inter_mem hxU hgs) (fun n hn => by
      show e n ∈ s
      rw [he n hn.1]
      exact hn.2))
  have hVe : Ultrafilter.map e U = V := Ultrafilter.eq_of_le hle
  refine ⟨e.symm, e.symm.bijective, ?_⟩
  show U = Ultrafilter.map e.symm V
  rw [← hVe, Ultrafilter.map_map]
  simp

end Halbeisen

end I11_23

section S_isomorphic_iff_mutual_rk

/-!
## Halbeisen 11.S.isomorphic_iff_mutual_rk: isomorphic ultrafilters are mutually Rudin–Keisler reducible

Unnumbered claim in the text after Theorem 11.23: two ultrafilters on `ω` are isomorphic exactly when each is
Rudin–Keisler reducible to the other. The Lean statement takes two `Ultrafilter ℕ` (all ultrafilters on `ω`, as
the book has it, with no freeness hypothesis) and states the equivalence with the glossary relations
`IsomorphicUltrafilters` and `RudinKeislerLE`, with no extra hypotheses.

The forward direction is immediate: an isomorphism is a bijection `f` with `U = f(V)`, and its inverse gives
`V = f⁻¹(U)`. The backward direction is the book's Theorem 11.23. The book proves it from its Lemma 11.22 (an
ultrafilter fixed by a function is fixed by the identity on one of its members) and a bijection-extension
argument. The items that state these results carry no proofs in this repository yet, so they are not imported;
the proofs of both are given here as private declarations, following the book's arguments; the items themselves are
separate files and are not imported.

Lemma 11.22 is proved by splitting `ℕ` into the sets where the function decreases, fixes and increases each
point. Each of the two non-fixed sets is ruled out by a parity colouring that flips along the function, which an
ultrafilter fixed by the function cannot admit. The increasing part is split further, according to whether the
forward orbit of a point stays in that part forever. The forward orbits that stay there are coloured by the parity
of the meeting pair for their least common root.

Theorem 11.23 then takes a member `A` of the ultrafilter on which the composite is the identity, so that the first
map is injective there. It splits off a member of the ultrafilter whose complement is infinite in the original
set, extends the resulting partial bijection to a permutation of `ω` by a bijection of the two infinite
complements, and checks that the permutation transports the ultrafilter as required. The principal case is
handled directly.
-/

namespace Halbeisen

/-! ### Iterates and parity -/

private theorem iter_succ_left (h : ℕ → ℕ) (k n : ℕ) : h^[k] (h n) = h^[k + 1] n :=
  (Function.iterate_succ_apply h k n).symm

private theorem iter_succ_right (h : ℕ → ℕ) (k n : ℕ) : h^[k + 1] n = h (h^[k] n) :=
  Function.iterate_succ_apply' h k n

private theorem bool_ne_not : ∀ x b : Bool, x ≠ b → x = !b := by
  decide

/-- If every point of `D` strictly decreases under `h`, every point has an iterate outside `D`. -/
private theorem exists_exit_of_decreasing (h : ℕ → ℕ) (D : Set ℕ) (hD : ∀ n ∈ D, h n < n) (n : ℕ) :
    ∃ k, h^[k] n ∉ D := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases hn : n ∈ D
    · obtain ⟨k, hk⟩ := ih (h n) (hD n hn)
      exact ⟨k + 1, by rw [← iter_succ_left]; exact hk⟩
    · exact ⟨0, hn⟩

private def parityBit (k : ℕ) : Bool := decide (k % 2 = 1)

private theorem parityBit_succ (a : ℕ) : parityBit (a + 1) ≠ parityBit a := by
  unfold parityBit
  rcases Nat.mod_two_eq_zero_or_one a with h0 | h0
  · have h1 : (a + 1) % 2 = 1 := by omega
    rw [h1, h0]
    decide
  · have h1 : (a + 1) % 2 = 0 := by omega
    rw [h1, h0]
    decide

open Classical in
/-- The first time the orbit of `n` under `h` leaves `S` (zero when it never does). -/
private noncomputable def exitTime_S_isomorphic_iff_mutual_rk (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) : ℕ :=
  if hex : ∃ k, h^[k] n ∉ S then Nat.find hex else 0

open Classical in
private theorem exitTime_eq (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) (hex : ∃ k, h^[k] n ∉ S) :
    exitTime_S_isomorphic_iff_mutual_rk h S n = Nat.find hex := by
  unfold exitTime_S_isomorphic_iff_mutual_rk
  split_ifs
  rfl

open Classical in
/-- Along the exit times of a set `S`, the parity flips under `h` at each point of `S`. -/
private theorem exitParity_flip (h : ℕ → ℕ) (S : Set ℕ) (n : ℕ) (hn : n ∈ S)
    (hex : ∃ k, h^[k] n ∉ S) :
    parityBit (exitTime_S_isomorphic_iff_mutual_rk h S (h n)) ≠ parityBit (exitTime_S_isomorphic_iff_mutual_rk h S n) := by
  have hK : h^[Nat.find hex] n ∉ S := Nat.find_spec hex
  have hpos : 1 ≤ Nat.find hex := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | h0
    · rw [h0, Function.iterate_zero_apply] at hK
      exact absurd hn hK
    · exact h0
  have hsh : h^[Nat.find hex - 1] (h n) = h^[Nat.find hex] n := by
    rw [iter_succ_left, Nat.sub_add_cancel hpos]
  have hex' : ∃ k, h^[k] (h n) ∉ S := ⟨Nat.find hex - 1, by rw [hsh]; exact hK⟩
  have hfin : exitTime_S_isomorphic_iff_mutual_rk h S (h n) = Nat.find hex - 1 := by
    rw [exitTime_eq h S (h n) hex']
    apply le_antisymm
    · exact Nat.find_min' hex' (by rw [hsh]; exact hK)
    · by_contra hlt
      have hlt' := not_le.mp hlt
      have h1 := Nat.find_spec hex'
      rw [iter_succ_left] at h1
      have h2 := Nat.find_min hex (show Nat.find hex' + 1 < Nat.find hex by omega)
      exact h2 h1
  have e1 : exitTime_S_isomorphic_iff_mutual_rk h S (h n) + 1 = exitTime_S_isomorphic_iff_mutual_rk h S n := by
    rw [hfin, exitTime_eq h S n hex]
    omega
  have key := parityBit_succ (exitTime_S_isomorphic_iff_mutual_rk h S (h n))
  rw [e1] at key
  exact key.symm

/-- A colouring that flips along `h` on a set in an ultrafilter fixed by `h` is impossible. -/
private theorem no_flip (V : Ultrafilter ℕ) (h : ℕ → ℕ) (hV : Ultrafilter.map h V = V)
    (W : Set ℕ) (hW : W ∈ V) (c : ℕ → Bool) (hc : ∀ n ∈ W, c (h n) ≠ c n) : False := by
  have key : ∀ b : Bool, (W ∩ {n | c n = b}) ∈ V → False := by
    intro b hA
    have hpre : {n | c n = !b} ∈ Ultrafilter.map h V := by
      rw [Ultrafilter.mem_map]
      apply Filter.mem_of_superset hA
      intro n hn
      have hcb : c n = b := hn.2
      have hne := hc n hn.1
      rw [hcb] at hne
      exact bool_ne_not _ _ hne
    rw [hV] at hpre
    have hpre2 : {n | c n = b} ∈ V := Filter.mem_of_superset hA (fun n hn => hn.2)
    have hempty : ({n | c n = !b} ∩ {n | c n = b} : Set ℕ) ∈ V := Filter.inter_mem hpre hpre2
    have hE : ({n | c n = !b} ∩ {n | c n = b} : Set ℕ) = ∅ := by
      apply Set.eq_empty_of_forall_notMem
      intro n hn
      have h1 : c n = !b := hn.1
      have h2 : c n = b := hn.2
      rw [h1] at h2
      cases b <;> simp at h2
    rw [hE] at hempty
    exact Filter.empty_notMem (V : Filter ℕ) hempty
  have h1 : (W ∩ {n | c n = true}) ∪ (W ∩ {n | c n = false}) ∈ V := by
    apply Filter.mem_of_superset hW
    intro n hn
    cases hcn : c n
    · exact Or.inr ⟨hn, hcn⟩
    · exact Or.inl ⟨hn, hcn⟩
  rcases Ultrafilter.union_mem_iff.mp h1 with h2 | h2
  · exact key true h2
  · exact key false h2

/-! ### Roots of forward orbits -/

/-- The points whose forward orbit meets the forward orbit of `n`. -/
private def rootSet (h : ℕ → ℕ) (n : ℕ) : Set ℕ := {m | ∃ k k', h^[k] m = h^[k'] n}

private noncomputable def rootOf (h : ℕ → ℕ) (n : ℕ) : ℕ := sInf (rootSet h n)

/-- The parity of the meeting pair for the root of `n` is odd. -/
private def oddRoot (h : ℕ → ℕ) (n : ℕ) : Prop :=
  ∃ k k', h^[k] (rootOf h n) = h^[k'] n ∧ (k + k') % 2 = 1

private theorem rootSet_map (h : ℕ → ℕ) (n : ℕ) : rootSet h (h n) = rootSet h n := by
  ext m
  simp only [rootSet, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨k, k', hkk⟩
    exact ⟨k, k' + 1, by rw [hkk, iter_succ_left]⟩
  · rintro ⟨k, k', hkk⟩
    cases k' with
    | zero => exact ⟨k + 1, 0, by rw [iter_succ_right, hkk]; rfl⟩
    | succ j => exact ⟨k, j, by rw [hkk, iter_succ_left]⟩

private theorem rootOf_map (h : ℕ → ℕ) (n : ℕ) : rootOf h (h n) = rootOf h n := by
  unfold rootOf
  rw [rootSet_map]

private theorem rootOf_spec (h : ℕ → ℕ) (n : ℕ) : ∃ k k', h^[k] (rootOf h n) = h^[k'] n :=
  Nat.sInf_mem (⟨n, show ∃ k k', h^[k] n = h^[k'] n from ⟨0, 0, rfl⟩⟩ : (rootSet h n).Nonempty)

/-- Any meeting pair for `n` and a root `m` of a point after `n` in the orbit gives a pair for `h n`
with the opposite parity. -/
private theorem pair_succ (h : ℕ → ℕ) (m n k k' : ℕ) (hkk : h^[k] m = h^[k'] n) :
    ∃ a b, h^[a] m = h^[b] (h n) ∧ (a + b) % 2 = (k + k' + 1) % 2 := by
  cases k' with
  | zero => exact ⟨k + 1, 0, by rw [iter_succ_right, hkk]; rfl, by omega⟩
  | succ j => exact ⟨k, j, by rw [hkk, iter_succ_left], by omega⟩

private theorem orbit_strictMono (h : ℕ → ℕ) (n : ℕ) (hgood : ∀ i, h^[i] n < h (h^[i] n)) :
    StrictMono (fun i => h^[i] n) := by
  apply strictMono_nat_of_lt_succ
  intro i
  show h^[i] n < h^[i + 1] n
  rw [iter_succ_right]
  exact hgood i

/-- Two meeting pairs of points `m` and `n` with `n` having a strictly increasing orbit have equal parity. -/
private theorem parity_of_pairs (h : ℕ → ℕ) (n m k k' j j' : ℕ)
    (hsm : StrictMono (fun i => h^[i] n))
    (hkk : h^[k] m = h^[k'] n) (hjj : h^[j] m = h^[j'] n) (hkj : k ≤ j) :
    (k + k') % 2 = (j + j') % 2 := by
  have e1 : h^[j] m = h^[j - k] (h^[k] m) := by
    rw [← Function.iterate_add_apply]
    congr 1
    omega
  have e2 : h^[j'] n = h^[j - k + k'] n := by
    rw [← hjj, e1, hkk, Function.iterate_add_apply]
  have hj' : j' = j - k + k' :=
    hsm.injective (show (fun i => h^[i] n) j' = (fun i => h^[i] n) (j - k + k') from e2)
  omega

private theorem parity_of_pairs' (h : ℕ → ℕ) (n m k k' j j' : ℕ)
    (hsm : StrictMono (fun i => h^[i] n))
    (hkk : h^[k] m = h^[k'] n) (hjj : h^[j] m = h^[j'] n) :
    (k + k') % 2 = (j + j') % 2 := by
  rcases le_total k j with hkj | hjk
  · exact parity_of_pairs h n m k k' j j' hsm hkk hjj hkj
  · exact (parity_of_pairs h n m j j' k k' hsm hjj hkk hjk).symm

/-- Along the forward orbit of a point whose orbit increases, the root parity flips from `n` to `h n`. -/
private theorem oddRoot_map (h : ℕ → ℕ) (n : ℕ) (hgood : ∀ i, h^[i] n < h (h^[i] n)) :
    oddRoot h (h n) ↔ ¬ oddRoot h n := by
  have hgood' : ∀ i, h^[i] (h n) < h (h^[i] (h n)) := fun i => by
    rw [iter_succ_left]
    exact hgood (i + 1)
  have hsm := orbit_strictMono h n hgood
  have hsm' := orbit_strictMono h (h n) hgood'
  have hroot : rootOf h (h n) = rootOf h n := rootOf_map h n
  obtain ⟨k, k', hkk⟩ := rootOf_spec h n
  obtain ⟨a, b, hab, hpar⟩ := pair_succ h (rootOf h n) n k k' hkk
  unfold oddRoot
  rw [hroot]
  constructor
  · rintro ⟨j, j', hjj, hodd⟩ ⟨k2, k2', hk2, hodd2⟩
    have p1 := parity_of_pairs' h (h n) (rootOf h n) a b j j' hsm' hab hjj
    have p2 := parity_of_pairs' h n (rootOf h n) k2 k2' k k' hsm hk2 hkk
    omega
  · intro hn
    refine ⟨a, b, hab, ?_⟩
    by_contra hc
    exact hn ⟨k, k', hkk, by omega⟩

/-! ### Lemma 11.22: an ultrafilter fixed by a function is fixed pointwise on one of its members -/

open Classical in
private theorem fixed_mem_of_map_eq (V : Ultrafilter ℕ) (h : ℕ → ℕ)
    (hV : Ultrafilter.map h V = V) : {n | h n = n} ∈ V := by
  -- decreasing points
  have hD : {n | h n < n} ∉ V := by
    intro hDV
    exact no_flip V h hV {n | h n < n} hDV
      (fun m => parityBit (exitTime_S_isomorphic_iff_mutual_rk h {n | h n < n} m))
      (fun n hn => exitParity_flip h {n | h n < n} n hn
        (exists_exit_of_decreasing h {n | h n < n} (fun n hn => hn) n))
  -- increasing points whose orbit leaves the increasing set
  have hI0 : {n | n < h n ∧ ∃ k, h^[k] n ∉ {n | n < h n}} ∉ V := by
    intro hV0
    exact no_flip V h hV _ hV0 (fun m => parityBit (exitTime_S_isomorphic_iff_mutual_rk h {n | n < h n} m))
      (fun n hn => exitParity_flip h {n | n < h n} n hn.1 hn.2)
  -- increasing points whose whole forward orbit stays increasing
  have hIw : {n | ∀ i, h^[i] n ∈ {n | n < h n}} ∉ V := by
    intro hWV
    exact no_flip V h hV _ hWV (fun m => decide (oddRoot h m)) (fun n hn => by
      have hf := oddRoot_map h n hn
      show decide (oddRoot h (h n)) ≠ decide (oddRoot h n)
      rw [Ne, decide_eq_decide]
      tauto)
  have hIsub : {n | n < h n} ⊆
      {n | n < h n ∧ ∃ k, h^[k] n ∉ {n | n < h n}} ∪ {n | ∀ i, h^[i] n ∈ {n | n < h n}} := by
    intro n hn
    by_cases hex : ∃ k, h^[k] n ∉ {n | n < h n}
    · exact Or.inl ⟨hn, hex⟩
    · simp only [not_exists, not_not] at hex
      exact Or.inr hex
  have hI : {n | n < h n} ∉ V := by
    intro hIV
    rcases Ultrafilter.union_mem_iff.mp (Filter.mem_of_superset hIV hIsub) with h1 | h1
    · exact hI0 h1
    · exact hIw h1
  have hDI : {n | h n < n} ∪ {n | n < h n} ∉ V := by
    intro hU
    rcases Ultrafilter.union_mem_iff.mp hU with h1 | h1
    · exact hD h1
    · exact hI h1
  rcases V.mem_or_compl_mem ({n | h n < n} ∪ {n | n < h n}) with h2 | h2
  · exact absurd h2 hDI
  · apply Filter.mem_of_superset h2
    intro n hn
    simp only [Set.mem_compl_iff, Set.mem_union, Set.mem_ofPred_eq, not_or, not_lt] at hn
    show h n = n
    omega

/-! ### Theorem 11.23: mutually reducible ultrafilters are isomorphic -/

open Classical in
/-- A member `A` of an ultrafilter, infinite, contains a member `B` of the ultrafilter whose complement in `A` is
still infinite. -/
private theorem split_infinite_mem (V : Ultrafilter ℕ) (A : Set ℕ) (hA : A ∈ V) (hAinf : A.Infinite) :
    ∃ B, B ∈ V ∧ B ⊆ A ∧ (A \ B).Infinite := by
  let e := Set.Infinite.natEmbedding A hAinf
  have hg : Function.Injective (fun i => (e i : ℕ)) := fun i j hij => e.injective (Subtype.ext hij)
  set P : Set ℕ := Set.range (fun i => (e (2 * i) : ℕ)) with hPdef
  set Q : Set ℕ := Set.range (fun i => (e (2 * i + 1) : ℕ)) with hQdef
  have hPinf : P.Infinite := Set.infinite_range_of_injective (fun i j hij => by
    have h2 := hg hij
    omega)
  have hQinf : Q.Infinite := Set.infinite_range_of_injective (fun i j hij => by
    have h2 := hg hij
    omega)
  have hPA : P ⊆ A := by
    rintro _ ⟨i, rfl⟩
    exact (e (2 * i)).2
  have hQA : Q ⊆ A := by
    rintro _ ⟨i, rfl⟩
    exact (e (2 * i + 1)).2
  have hdisj : Disjoint P Q := by
    rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have h2 := hg hj
    omega
  have hPQ : P ∪ Q ⊆ A := Set.union_subset hPA hQA
  have hcover : (P ∪ Q) ∪ (A \ (P ∪ Q)) = A := Set.union_sdiff_cancel hPQ
  have hsplit : (P ∪ Q) ∪ (A \ (P ∪ Q)) ∈ V := by
    rw [hcover]
    exact hA
  rcases Ultrafilter.union_mem_iff.mp hsplit with hPQV | hRV
  · rcases Ultrafilter.union_mem_iff.mp hPQV with hPV | hQV
    · refine ⟨P, hPV, hPA, ?_⟩
      apply Set.Infinite.mono _ hQinf
      intro x hx
      exact ⟨hQA hx, fun hxP => (Set.disjoint_left.mp hdisj) hxP hx⟩
    · refine ⟨Q, hQV, hQA, ?_⟩
      apply Set.Infinite.mono _ hPinf
      intro x hx
      exact ⟨hPA hx, fun hxQ => (Set.disjoint_left.mp hdisj) hx hxQ⟩
  · refine ⟨A \ (P ∪ Q), hRV, Set.sdiff_subset, ?_⟩
    apply Set.Infinite.mono _ hPinf
    intro x hx
    exact ⟨hPA hx, fun hc => hc.2 (Or.inl hx)⟩

open Classical in
/-- A bijection of `ω` agreeing with `f` on `B`, where `B` belongs to `V` and `f` is injective on `A ⊇ B`
with `A \ B` infinite, transports `V` to the image of `V` under `f`. -/
private theorem exists_bij_extension (V : Ultrafilter ℕ) (f : ℕ → ℕ) (A B : Set ℕ) (hB : B ∈ V)
    (hBA : B ⊆ A) (hfA : Set.InjOn f A) (hAB : (A \ B).Infinite) :
    ∃ τ : ℕ ≃ ℕ, Ultrafilter.map (⇑τ) V = Ultrafilter.map f V := by
  have hfB : Set.InjOn f B := hfA.mono hBA
  have hX : (Bᶜ).Infinite := Set.Infinite.mono (fun x (hx : x ∈ A \ B) => hx.2) hAB
  have himg : (f '' (A \ B)).Infinite := Set.Infinite.image (hfA.mono Set.sdiff_subset) hAB
  have hY : ((f '' B)ᶜ).Infinite := by
    apply Set.Infinite.mono _ himg
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hfab⟩
    have hba : b = a := hfA (hBA hb) ha.1 hfab
    exact ha.2 (hba ▸ hb)
  have := hX.to_subtype
  have := hY.to_subtype
  obtain ⟨e0⟩ : Nonempty (↥(Bᶜ) ≃ ↥((f '' B)ᶜ)) := nonempty_equiv_of_countable
  let α : B ≃ f '' B := Equiv.Set.imageOfInjOn f B hfB
  let τ : ℕ ≃ ℕ := (Equiv.Set.sumCompl B).symm.trans
    ((α.sumCongr e0).trans (Equiv.Set.sumCompl (f '' B)))
  have hτ : ∀ n ∈ B, τ n = f n := by
    intro n hn
    simp [τ, Equiv.Set.sumCompl_symm_apply_of_mem hn, α, Equiv.Set.imageOfInjOn]
  refine ⟨τ, ?_⟩
  have hev : (⇑τ) =ᶠ[(V : Filter ℕ)] f := Filter.eventuallyEq_of_mem hB hτ
  apply Ultrafilter.coe_injective
  rw [Ultrafilter.coe_map, Ultrafilter.coe_map]
  exact Filter.map_congr hev

private theorem iso_of_rk_rk (U V : Ultrafilter ℕ) (hUV : RudinKeislerLE U V)
    (hVU : RudinKeislerLE V U) : IsomorphicUltrafilters U V := by
  obtain ⟨f, hf⟩ := hUV
  obtain ⟨g, hg⟩ := hVU
  have hf' : U = Ultrafilter.map f V := hf
  have hg' : V = Ultrafilter.map g U := hg
  by_cases hfin : ∃ s : Set ℕ, s ∈ V ∧ s.Finite
  · -- principal case: V is pure, so U is pure as well
    obtain ⟨s, hs, hsf⟩ := hfin
    obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hsf hs
    refine ⟨⇑(Equiv.swap x (f x)), (Equiv.swap x (f x)).bijective, ?_⟩
    show U = Ultrafilter.map (⇑(Equiv.swap x (f x))) V
    rw [hf', hx, Ultrafilter.map_pure, Ultrafilter.map_pure, Equiv.swap_apply_left]
  · -- every member of V is infinite
    have hinf : ∀ s ∈ V, s.Infinite := fun s hs hfs => hfin ⟨s, hs, hfs⟩
    have hV : Ultrafilter.map (g ∘ f) V = V := by
      rw [← Ultrafilter.map_map, ← hf']
      exact hg'.symm
    have hA0 := fixed_mem_of_map_eq V (g ∘ f) hV
    have hinj : Set.InjOn f {n | (g ∘ f) n = n} := by
      intro a ha b hb hab
      have ha' : (g ∘ f) a = a := ha
      have hb' : (g ∘ f) b = b := hb
      calc a = (g ∘ f) a := ha'.symm
        _ = (g ∘ f) b := by simp only [Function.comp_apply, hab]
        _ = b := hb'
    obtain ⟨B, hB, hBA, hBinf⟩ := split_infinite_mem V _ hA0 (hinf _ hA0)
    obtain ⟨τ, hτ⟩ := exists_bij_extension V f _ B hB hBA hinj hBinf
    refine ⟨⇑τ, τ.bijective, ?_⟩
    show U = Ultrafilter.map (⇑τ) V
    rw [hf']
    exact hτ.symm

/-- Halbeisen 11.S.isomorphic_iff_mutual_rk. Two ultrafilters on `ω` are isomorphic if and only if each is
Rudin–Keisler reducible to the other. -/
theorem isomorphicUltrafilters_iff_rudinKeislerLE_and_rudinKeislerLE (U V : Ultrafilter ℕ) :
    IsomorphicUltrafilters U V ↔ RudinKeislerLE U V ∧ RudinKeislerLE V U := by
  constructor
  · rintro ⟨f, hf, hUf⟩
    refine ⟨⟨f, hUf⟩, ⟨⇑(Equiv.ofBijective f hf).symm, ?_⟩⟩
    have hcomp : (Equiv.ofBijective f hf).symm ∘ f = id :=
      funext fun x => (Equiv.ofBijective f hf).symm_apply_apply x
    rw [hUf]
    unfold imageUltrafilter
    rw [Ultrafilter.map_map, hcomp, Ultrafilter.map_id]
  · rintro ⟨h1, h2⟩
    exact iso_of_rk_rk U V h1 h2

end Halbeisen

end S_isomorphic_iff_mutual_rk

section I11_24

/-!
## Halbeisen 11.24: injectivity on a member of an ultrafilter

The item says that for an ultrafilter `U` on `ω` and a function `f : ω → ω`, if the image `f(U)` is
Rudin–Keisler isomorphic to `U`, then some member of `U` is a set on which `f` is one-to-one. The
ultrafilter is an arbitrary `Ultrafilter ℕ`, with no freeness assumed, as the book states it. The
relation `≡_RK` is the glossary predicate `IsomorphicUltrafilters`, and the restriction `f|x` being one-to-one
is `Set.InjOn f x`. The book's proof relies on Lemma 11.22, stated in `Halbeisen.Ch11.I11_22`
(`fixedPoints_mem_of_imageUltrafilter_eq`), which is applied to the composite `g ∘ f`, where `g` is the
bijection witnessing the isomorphism. The composite is a self-image of `U`, so the set of fixed points of
`g ∘ f` is a member `x` of `U`; on `x` the function `g ∘ f` is the identity, so `f` is one-to-one there.
-/

namespace Halbeisen

/-- Halbeisen 11.24. For every ultrafilter `U` on `ω` and every function `f : ω → ω`, if `f(U)` is
Rudin–Keisler isomorphic to `U`, then some member `x` of `U` is a set on which `f` is injective. -/
theorem exists_mem_injOn_of_isomorphic_image (U : Ultrafilter ℕ) (f : ℕ → ℕ)
    (h : IsomorphicUltrafilters U (imageUltrafilter f U)) :
    ∃ x : Set ℕ, x ∈ U ∧ Set.InjOn f x := by
  obtain ⟨g, hg, hU⟩ := h
  -- The composite `g ∘ f` maps `U` to itself, since `g(f(U)) = U`.
  have hcomp : imageUltrafilter (g ∘ f) U = U := by
    have e : imageUltrafilter (g ∘ f) U = imageUltrafilter g (imageUltrafilter f U) :=
      (Ultrafilter.map_map U f g).symm
    rw [e]
    exact hU.symm
  have hfix := fixedPoints_mem_of_imageUltrafilter_eq U (g ∘ f) hcomp
  refine ⟨{n : ℕ | g (f n) = n}, hfix, ?_⟩
  intro a ha b hb hab
  have ha' : g (f a) = a := ha
  have hb' : g (f b) = b := hb
  rw [← ha', ← hb', hab]

end Halbeisen

end I11_24

section I11_25

/-!
## Halbeisen 11.25: a common Rudin–Keisler upper bound for two free ultrafilters, avoiding P- and Q-points

Item 11.25 gives, for two free ultrafilters on `ω`, a third one lying above both in the Rudin–Keisler
order which fails both the P-point and the Q-point condition. The Lean
statement takes two free ultrafilters `U` and `V` on `ω` (`IsFreeUltrafilter`, the glossary reading of
"ultrafilter `⊆ [ω]^ω`") and asserts the existence of a free ultrafilter `W` with `¬ IsPPointUltrafilter W`,
`¬ IsQPointUltrafilter W`, `RudinKeislerLE U W` and `RudinKeislerLE V W`. The P-point and Q-point notions are
the glossary's ultrafilter notions, which already include freeness; the freeness of `W` is stated explicitly
for clarity.

The proof works on `ω` directly, without a product on `ω × ω`. The ultrafilter `W` is the iterated
product `U ⊗ V`: a set `x ⊆ ω` lies in `W` exactly when `{a | {b | ⟨a, b⟩ ∈ x} ∈ V} ∈ U`, where `⟨a, b⟩`
is the Cantor pairing. The two projections of `W` along the unpairing function are `U` and `V`, which
gives the Rudin–Keisler bounds. Neither the P-point nor the Q-point condition holds: the partition of `ω`
into the sets with a fixed first coordinate witnesses the failure of the P-point condition, and the partition
into the sets with a fixed maximal coordinate, which are finite, witnesses the failure of the Q-point
condition, since two distinct first coordinates of members of `W` can be paired with a common large second
coordinate.
-/

namespace Halbeisen

open Set

/-- The iterated product of two ultrafilters on `ω`, transported to `ω` by the Cantor pairing: a set `x` is
in the product exactly when the set of `a` whose `a`-section of `x` lies in `V` belongs to `U`. -/
private def pairProd (U V : Ultrafilter ℕ) : Ultrafilter ℕ :=
  U.bind fun a => V.map (Nat.pair a)

/-- The membership criterion for the iterated product. -/
private theorem mem_pairProd_iff (U V : Ultrafilter ℕ) (x : Set ℕ) :
    x ∈ pairProd U V ↔ {a | Nat.pair a ⁻¹' x ∈ V} ∈ U := Iff.rfl

/-- A free ultrafilter contains no finite set. -/
private theorem finite_notMem_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s.Finite) : s ∉ U :=
  fun h => ((isFreeFilter_iff _).1 hU).1 s h hs

/-- A free ultrafilter contains every set with finite complement. -/
private theorem mem_of_compl_finite_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : sᶜ.Finite) : s ∈ U :=
  ((isFreeFilter_iff _).1 hU).2 s hs

/-- Members of a free ultrafilter are infinite. -/
private theorem infinite_of_mem_of_free {U : Ultrafilter ℕ} (hU : IsFreeUltrafilter U) {s : Set ℕ}
    (hs : s ∈ U) : s.Infinite :=
  ((isFreeFilter_iff _).1 hU).1 s hs

/-- The Cantor pairing is injective in its second argument. -/
private theorem pair_right_injective (a : ℕ) : Function.Injective (Nat.pair a) :=
  fun _ _ h => (Nat.pair_eq_pair.1 h).2

/-- The product of two free ultrafilters is a free ultrafilter. -/
private theorem pairProd_isFree (U V : Ultrafilter ℕ) (hV : IsFreeUltrafilter V) :
    IsFreeUltrafilter (pairProd U V) := by
  unfold IsFreeUltrafilter
  rw [isFreeFilter_iff]
  refine ⟨fun x hx hfin => ?_, fun s hs => ?_⟩
  · obtain ⟨a, ha⟩ := Filter.nonempty_of_mem ((mem_pairProd_iff U V x).1 hx)
    exact finite_notMem_of_free hV (hfin.preimage (pair_right_injective a).injOn) ha
  · refine (mem_pairProd_iff U V s).2 ?_
    refine Filter.univ_mem' fun a => ?_
    show Nat.pair a ⁻¹' s ∈ V
    apply mem_of_compl_finite_of_free hV
    rw [← Set.preimage_compl]
    exact hs.preimage (pair_right_injective a).injOn

/-- The first projection of the product is `U`. -/
private theorem map_fst_pairProd (U V : Ultrafilter ℕ) (hV : IsFreeUltrafilter V) :
    Ultrafilter.map (fun k => (Nat.unpair k).1) (pairProd U V) = U := by
  refine Ultrafilter.ext fun s => ?_
  rw [Ultrafilter.mem_map, mem_pairProd_iff]
  have hset : {a | Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V} = s := by
    ext a
    by_cases ha : a ∈ s
    · have hpre : Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) = univ := by
        ext b
        simp [Nat.unpair_pair, ha]
      show Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V ↔ a ∈ s
      rw [hpre]
      exact iff_of_true (Filter.univ_mem) ha
    · have hpre : Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) = ∅ := by
        ext b
        simp [Nat.unpair_pair, ha]
      show Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).1) ⁻¹' s) ∈ V ↔ a ∈ s
      rw [hpre]
      exact ⟨fun h => (finite_notMem_of_free hV Set.finite_empty h).elim, fun h => (ha h).elim⟩
  rw [hset]

/-- The second projection of the product is `V`. -/
private theorem map_snd_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    Ultrafilter.map (fun k => (Nat.unpair k).2) (pairProd U V) = V := by
  refine Ultrafilter.ext fun s => ?_
  rw [Ultrafilter.mem_map, mem_pairProd_iff]
  have hpre : ∀ a, Nat.pair a ⁻¹' ((fun k => (Nat.unpair k).2) ⁻¹' s) = s := fun a => by
    ext b
    simp [Nat.unpair_pair]
  simp only [hpre]
  by_cases hs : s ∈ V
  · exact iff_of_true (Filter.univ_mem' fun a => hs) hs
  · refine ⟨fun h => ?_, fun h => (hs h).elim⟩
    exact (finite_notMem_of_free hU Set.finite_empty
      (Filter.mem_of_superset h (fun a ha => (hs ha).elim))).elim

/-- The row pieces: the set of `k` whose first unpaired coordinate is `n`. -/
private def rowPiece (n : ℕ) : Set ℕ := {k | (Nat.unpair k).1 = n}

/-- The diagonal pieces: the set of `k` whose larger unpaired coordinate is `m`. -/
private def diagPiece (m : ℕ) : Set ℕ := {k | max (Nat.unpair k).1 (Nat.unpair k).2 = m}

private theorem rowPiece_partition : IsIndexedPartition rowPiece := by
  refine ⟨Set.eq_univ_of_forall fun k => Set.mem_iUnion.2 ⟨(Nat.unpair k).1, rfl⟩, ?_⟩
  intro m n hmn
  refine Set.eq_empty_of_forall_notMem fun k hk => ?_
  have h1 : (Nat.unpair k).1 = m := hk.1
  have h2 : (Nat.unpair k).1 = n := hk.2
  exact hmn (h1.symm.trans h2)

private theorem diagPiece_partition : IsIndexedPartition diagPiece := by
  refine ⟨Set.eq_univ_of_forall fun k =>
    Set.mem_iUnion.2 ⟨max (Nat.unpair k).1 (Nat.unpair k).2, rfl⟩, ?_⟩
  intro m n hmn
  refine Set.eq_empty_of_forall_notMem fun k hk => ?_
  have h1 : max (Nat.unpair k).1 (Nat.unpair k).2 = m := hk.1
  have h2 : max (Nat.unpair k).1 (Nat.unpair k).2 = n := hk.2
  exact hmn (h1.symm.trans h2)

private theorem diagPiece_finite (m : ℕ) : (diagPiece m).Finite := by
  refine (((Set.finite_Iic m).prod (Set.finite_Iic m)).image
    (fun p : ℕ × ℕ => Nat.pair p.1 p.2)).subset ?_
  intro k hk
  have hk' : max (Nat.unpair k).1 (Nat.unpair k).2 = m := hk
  refine ⟨Nat.unpair k, ⟨?_, ?_⟩, Nat.pair_unpair k⟩
  · exact Set.mem_Iic.2 (by rw [← hk']; exact le_max_left _ _)
  · exact Set.mem_Iic.2 (by rw [← hk']; exact le_max_right _ _)

/-- The product is not a P-point: no row piece is in it, and no member meets every row piece in a finite
set. -/
private theorem not_pPoint_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hV : IsFreeUltrafilter V) : ¬ IsPPointUltrafilter (pairProd U V) := by
  rintro ⟨-, hP⟩
  rcases hP rowPiece rowPiece_partition with ⟨n, hn, -⟩ | ⟨x, hx, hfin⟩
  · rw [mem_pairProd_iff] at hn
    have hsub : {a | Nat.pair a ⁻¹' rowPiece n ∈ V} ⊆ {n} := by
      intro a ha
      rw [Set.mem_singleton_iff]
      by_contra hne
      have hpre : Nat.pair a ⁻¹' rowPiece n = ∅ := by
        ext b
        simp [rowPiece, Nat.unpair_pair, hne]
      have ha' : Nat.pair a ⁻¹' rowPiece n ∈ V := ha
      rw [hpre] at ha'
      exact finite_notMem_of_free hV Set.finite_empty ha'
    exact finite_notMem_of_free hU (Set.finite_singleton n) (Filter.mem_of_superset hn hsub)
  · rw [mem_pairProd_iff] at hx
    have hempty : {a | Nat.pair a ⁻¹' x ∈ V} ⊆ ∅ := by
      intro a ha
      have hfa : (Nat.pair a ⁻¹' x).Finite := by
        refine ((hfin a).preimage (pair_right_injective a).injOn).subset ?_
        intro b hb
        exact ⟨hb, by simp [rowPiece, Nat.unpair_pair]⟩
      exact (finite_notMem_of_free hV hfa ha).elim
    exact finite_notMem_of_free hU Set.finite_empty (Filter.mem_of_superset hx hempty)

/-- The product is not a Q-point: a member `x` meets each diagonal piece in at most one point is impossible,
since two distinct first coordinates in a member have a common large second coordinate. -/
private theorem not_qPoint_pairProd (U V : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hV : IsFreeUltrafilter V) : ¬ IsQPointUltrafilter (pairProd U V) := by
  rintro ⟨-, hQ⟩
  obtain ⟨x, hx, hsub⟩ := hQ diagPiece diagPiece_partition diagPiece_finite
  rw [mem_pairProd_iff] at hx
  obtain ⟨a, ha, a', ha', hne⟩ := (infinite_of_mem_of_free hU hx).nontrivial
  have ha1 : Nat.pair a ⁻¹' x ∈ V := ha
  have ha2 : Nat.pair a' ⁻¹' x ∈ V := ha'
  have hcof : (Set.Ici (max a a')) ∈ V := by
    apply mem_of_compl_finite_of_free hV
    rw [Set.compl_Ici]
    exact Set.finite_Iio _
  have hT := Filter.inter_mem (Filter.inter_mem ha1 ha2) hcof
  obtain ⟨b, ⟨⟨hb1, hb2⟩, hb3⟩⟩ := Filter.nonempty_of_mem hT
  have hb3' : max a a' ≤ b := hb3
  have hab : a ≤ b := le_trans (le_max_left a a') hb3'
  have hab' : a' ≤ b := le_trans (le_max_right a a') hb3'
  have hmem1 : Nat.pair a b ∈ x ∩ diagPiece b := by
    refine ⟨hb1, ?_⟩
    show max (Nat.unpair (Nat.pair a b)).1 (Nat.unpair (Nat.pair a b)).2 = b
    rw [Nat.unpair_pair]
    exact max_eq_right hab
  have hmem2 : Nat.pair a' b ∈ x ∩ diagPiece b := by
    refine ⟨hb2, ?_⟩
    show max (Nat.unpair (Nat.pair a' b)).1 (Nat.unpair (Nat.pair a' b)).2 = b
    rw [Nat.unpair_pair]
    exact max_eq_right hab'
  exact hne (Nat.pair_eq_pair.1 (hsub b hmem1 hmem2)).1

/-- Halbeisen 11.25. Given two free ultrafilters `U` and `V` on `ω`, there exist a free ultrafilter `W` on `ω`
that is not a P-point and not a Q-point, with `U` and `V` both Rudin–Keisler reducible to `W`. -/
theorem exists_free_ultrafilter_above_of_neither_p_nor_q_point (U V : Ultrafilter ℕ)
    (hU : IsFreeUltrafilter U) (hV : IsFreeUltrafilter V) :
    ∃ W : Ultrafilter ℕ, IsFreeUltrafilter W ∧ ¬ IsPPointUltrafilter W ∧ ¬ IsQPointUltrafilter W ∧
      RudinKeislerLE U W ∧ RudinKeislerLE V W := by
  refine ⟨pairProd U V, pairProd_isFree U V hV, not_pPoint_pairProd U V hU hV,
    not_qPoint_pairProd U V hU hV, ⟨fun k => (Nat.unpair k).1, (map_fst_pairProd U V hV).symm⟩,
    ⟨fun k => (Nat.unpair k).2, (map_snd_pairProd U V hU).symm⟩⟩

end Halbeisen

end I11_25

section I11_26

/-!
## Halbeisen 11.26: a Q-point that is not a P-point from countably many Ramsey ultrafilters

The item says that a family of Ramsey ultrafilters on `ω`, of countably infinite size and with no two members
isomorphic, forces the existence of a Q-point that fails to be a P-point. The family is a set `R` of
ultrafilters on `ω`. Pairwise non-isomorphism means that distinct members of `R` are not related by `IsomorphicUltrafilters` (`≡_RK`).
The conclusion asks for an ultrafilter that is a Q-point (`IsQPointUltrafilter`) and not a P-point
(`IsPPointUltrafilter`).

"Countably many" here means countably infinite: the family is taken with `R.Countable` and `R.Infinite`. This is
a degenerate-case hypothesis. The book's proof indexes the family by `ω`, and the consistency remark preceding the
item is about an infinite supply of such ultrafilters. For the empty family the
literal reading would give, with no hypothesis at all, a Q-point that is not a P-point; that cannot be proved
(it fails in some models of set theory), so the finite case is excluded. No Mathlib
counterpart is used.

The proof follows the book's construction: enumerate the family as `V₀, V₁, …`, take a free ultrafilter `U`,
and form the `U`-sum of the `Vₙ` on `ω × ω`, transported to `ω` by Cantor's pairing. The rows witness that
the sum is not a P-point. For the Q-point property, a finite-to-one map is first made injective on a
member of each `Vₙ`; non-isomorphism (Fact 11.21, through an involution matching collisions of two rows) separates
any two rows on large sets. Where the book then runs the Ramsey game row by row, this proof uses instead that each
`Vₙ` is a P-point: a pseudo-intersection of the countably many separating sets leaves only finitely many
collisions between any two rows, and removing those collisions from the later row of each pair finishes the
construction.
-/

namespace Halbeisen

open Set

/-- Matching partner of a point: for disjoint `A`, `B` and maps `p`, `q`, a point of `A` is sent to a point of
`B` with the same value, and conversely; every other point is fixed. -/
private noncomputable def partner (A B : Set ℕ) (p q : ℕ → ℕ) (c : ℕ) : ℕ := by
  classical
  exact if h : ∃ b, (c ∈ A ∧ b ∈ B ∧ p c = q b) ∨ (c ∈ B ∧ b ∈ A ∧ q c = p b) then h.choose else c

private theorem partner_spec {A B : Set ℕ} {p q : ℕ → ℕ} (hAB : Disjoint A B)
    (hp : InjOn p A) (hq : InjOn q B) {a b : ℕ} (ha : a ∈ A) (hb : b ∈ B) (h : p a = q b) :
    partner A B p q a = b ∧ partner A B p q b = a := by
  classical
  constructor
  · have hex : ∃ b', (a ∈ A ∧ b' ∈ B ∧ p a = q b') ∨ (a ∈ B ∧ b' ∈ A ∧ q a = p b') :=
      ⟨b, Or.inl ⟨ha, hb, h⟩⟩
    simp only [partner, dite_eq_left hex]
    rcases hex.choose_spec with ⟨-, h2, h3⟩ | ⟨h1, -, -⟩
    · exact hq h2 hb (h3.symm.trans h)
    · exact absurd h1 (Set.disjoint_left.mp hAB ha)
  · have hex : ∃ a', (b ∈ A ∧ a' ∈ B ∧ p b = q a') ∨ (b ∈ B ∧ a' ∈ A ∧ q b = p a') :=
      ⟨a, Or.inr ⟨hb, ha, h.symm⟩⟩
    simp only [partner, dite_eq_left hex]
    rcases hex.choose_spec with ⟨h1, -, -⟩ | ⟨-, h2, h3⟩
    · exact absurd hb (Set.disjoint_left.mp hAB h1)
    · exact hp h2 ha (h3.symm.trans h.symm)

private theorem partner_involutive {A B : Set ℕ} {p q : ℕ → ℕ} (hAB : Disjoint A B)
    (hp : InjOn p A) (hq : InjOn q B) : Function.Involutive (partner A B p q) := by
  classical
  intro c
  by_cases hex : ∃ b, (c ∈ A ∧ b ∈ B ∧ p c = q b) ∨ (c ∈ B ∧ b ∈ A ∧ q c = p b)
  · rcases hex.choose_spec with ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩
    · have hc : partner A B p q c = hex.choose := by simp only [partner, dite_eq_left hex]
      rw [hc]
      exact (partner_spec hAB hp hq h1 h2 h3).2
    · have hc : partner A B p q c = hex.choose := by simp only [partner, dite_eq_left hex]
      rw [hc]
      exact (partner_spec hAB hp hq h2 h1 h3.symm).1
  · have hc : partner A B p q c = c := by simp only [partner, dite_eq_right hex]
    rw [hc, hc]

/-- Two non-isomorphic, distinct ultrafilters, with maps injective on members of each, can be separated: there
are members on which the two maps take no common value. -/
private theorem exists_sep {V V' : Ultrafilter ℕ} (hne : V ≠ V') (hiso : ¬ IsomorphicUltrafilters V V')
    {p q : ℕ → ℕ} {x y : Set ℕ} (hx : x ∈ V) (hy : y ∈ V') (hp : InjOn p x) (hq : InjOn q y) :
    ∃ A ∈ V, ∃ B ∈ V', ∀ a ∈ A, ∀ b ∈ B, p a ≠ q b := by
  -- First make the two sets disjoint.
  obtain ⟨D, hDV, hDV'⟩ : ∃ D : Set ℕ, D ∈ V ∧ Dᶜ ∈ V' := by
    by_contra hcon
    push Not at hcon
    apply hne
    ext D
    constructor
    · intro hD
      by_contra hD'
      exact hcon D hD (Ultrafilter.compl_mem_iff_notMem.mpr hD')
    · intro hD
      by_contra hD'
      have := hcon Dᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hD')
      rw [compl_compl] at this
      exact this hD
  set A₀ := x ∩ D
  set B₀ := y ∩ Dᶜ
  have hAB : Disjoint A₀ B₀ := Set.disjoint_left.mpr fun c hc hc' => hc'.2 hc.2
  have hpA : InjOn p A₀ := hp.mono Set.inter_subset_left
  have hqB : InjOn q B₀ := hq.mono Set.inter_subset_left
  have hinv := partner_involutive hAB hpA hqB
  obtain ⟨x₁, y₁, hx₁, hy₁, hx₁V, hy₁V, hdisj⟩ :=
    exists_subsets_image_disjoint_of_not_isomorphicUltrafilters V V' hiso _ hinv.bijective
      A₀ (Filter.inter_mem hx hDV) B₀ (Filter.inter_mem hy hDV')
  refine ⟨x₁, hx₁V, y₁, hy₁V, fun a ha b hb hab => ?_⟩
  have hb' := (partner_spec hAB hpA hqB (hx₁ ha) (hy₁ hb) hab).2
  have hmem : a ∈ partner A₀ B₀ p q '' y₁ ∩ x₁ := ⟨⟨b, hb, hb'⟩, ha⟩
  rw [hdisj] at hmem
  exact hmem

/-- Row `n` of `ω` under Cantor's pairing. -/
private def row (n : ℕ) : ℕ → ℕ := fun b => Nat.pair n b

private theorem row_injective (n : ℕ) : Function.Injective (row n) := by
  intro a b h
  have := congrArg Nat.unpair h
  simp only [row, Nat.unpair_pair, Prod.mk.injEq] at this
  exact this.2

/-- The sum of the ultrafilters `V n` along `U`, placed on the rows of `ω`. -/
private noncomputable def sumUF (U : Ultrafilter ℕ) (V : ℕ → Ultrafilter ℕ) : Ultrafilter ℕ :=
  U.bind fun n => (V n).map (row n)

private theorem mem_sumUF {U : Ultrafilter ℕ} {V : ℕ → Ultrafilter ℕ} {X : Set ℕ} :
    X ∈ sumUF U V ↔ {n | row n ⁻¹' X ∈ V n} ∈ U :=
  Iff.rfl

private theorem free_mem_cofinite {V : Ultrafilter ℕ} (hV : IsFreeUltrafilter V) {s : Set ℕ}
    (hs : s.Finite) : sᶜ ∈ V :=
  hV.2 (by simpa [Filter.mem_cofinite] using hs)

/-- Halbeisen 11.26. Given a countably infinite collection of Ramsey ultrafilters on `ω` that are mutually
non-equivalent under the Rudin–Keisler isomorphism, some Q-point on `ω` fails to be a P-point. -/
theorem exists_qPoint_not_pPoint_of_countably_many_ramsey_ultrafilters
    (R : Set (Ultrafilter ℕ)) (hcount : R.Countable) (hinf : R.Infinite)
    (hramsey : ∀ U ∈ R, IsRamseyUltrafilter U)
    (hnonisom : ∀ U ∈ R, ∀ V ∈ R, U ≠ V → ¬ IsomorphicUltrafilters U V) :
    ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U ∧ ¬ IsPPointUltrafilter U := by
  have : Countable R := hcount.to_subtype
  have : Infinite R := hinf.to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ R) := inferInstance
  set V : ℕ → Ultrafilter ℕ := fun n => (e n).1 with hVdef
  have hVR : ∀ n, V n ∈ R := fun n => (e n).2
  have hVinj : Function.Injective V := fun a b h => e.injective (Subtype.ext h)
  have hPQ : ∀ n, IsPPointUltrafilter (V n) ∧ IsQPointUltrafilter (V n) :=
    fun n => (isRamseyUltrafilter_iff_pPoint_and_qPoint _).mp (hramsey _ (hVR n))
  have hVfree : ∀ n, IsFreeUltrafilter (V n) := fun n => (hPQ n).1.1
  set U : Ultrafilter ℕ := Filter.hyperfilter ℕ
  have hUfin : ∀ s : Set ℕ, s.Finite → s ∉ U := fun s hs => hs.notMem_hyperfilter
  set W := sumUF U V
  -- `W` is free.
  have hWfree : IsFreeUltrafilter W := by
    refine ultrafilter_is_free W fun X hX hfin => ?_
    obtain ⟨n, hn⟩ := (U.nonempty_of_mem (mem_sumUF.mp hX))
    exact (hVfree n).1 _ hn (hfin.preimage (row_injective n).injOn)
  refine ⟨W, ?_, ?_⟩
  · -- `W` is a Q-point.
    refine (isQPointUltrafilter_iff_exists_injOn_of_finiteToOne W hWfree).mpr fun g hg => ?_
    have hgn : ∀ n, IsFiniteToOne (g ∘ row n) := fun n k =>
      (hg k).preimage ((row_injective n).injOn)
    have hx : ∀ n, ∃ x ∈ V n, InjOn (g ∘ row n) x := fun n =>
      (isQPointUltrafilter_iff_exists_injOn_of_finiteToOne _ (hVfree n)).mp (hPQ n).2 _ (hgn n)
    choose x hxV hxinj using hx
    have hsep : ∀ n m, ∃ A ∈ V n, ∃ B ∈ V m,
        n ≠ m → ∀ a ∈ A, ∀ b ∈ B, g (row n a) ≠ g (row m b) := by
      intro n m
      by_cases hnm : n = m
      · exact ⟨univ, Filter.univ_mem, univ, Filter.univ_mem, fun h => absurd hnm h⟩
      · have hne : V n ≠ V m := fun h => hnm (hVinj h)
        obtain ⟨A, hA, B, hB, hAB⟩ :=
          exists_sep hne (hnonisom _ (hVR n) _ (hVR m) hne) (hxV n) (hxV m) (hxinj n) (hxinj m)
        exact ⟨A, hA, B, hB, fun _ => hAB⟩
    choose A hA B hB hAB using hsep
    -- The separating sets for row `n`.
    have hT : ∀ n, ∃ z ∈ V n, ∀ m, AlmostSubset z (A n m ∩ B m n) := by
      intro n
      have h12 := (isPPointUltrafilter_tfae_family (V n) (hVfree n)).out 1 2
      exact h12.mp (hPQ n).1 (fun m => A n m ∩ B m n) (fun m => Filter.inter_mem (hA n m) (hB m n))
    choose y hyV hy using hT
    set z : ℕ → Set ℕ := fun n => y n ∩ x n with hzdef
    have hzV : ∀ n, z n ∈ V n := fun n => Filter.inter_mem (hyV n) (hxV n)
    have hzinj : ∀ n, InjOn (g ∘ row n) (z n) := fun n => (hxinj n).mono inter_subset_right
    -- Collisions of row `m` with row `n`.
    set C : ℕ → ℕ → Set ℕ := fun n m =>
      {b | b ∈ z m ∧ ∃ a ∈ z n, g (row n a) = g (row m b)} with hCdef
    have hCfin : ∀ n m, n ≠ m → (C n m).Finite := by
      intro n m hnm
      have h1 : (z n \ (A n m ∩ B m n)).Finite := (hy n m).subset (sdiff_subset_sdiff_left inter_subset_left)
      have h2 : (z m \ (A m n ∩ B n m)).Finite := (hy m n).subset (sdiff_subset_sdiff_left inter_subset_left)
      have hsub : C n m ⊆ (z m \ (A m n ∩ B n m)) ∪
          (z m ∩ (g ∘ row m) ⁻¹' ((g ∘ row n) '' (z n \ (A n m ∩ B m n)))) := by
        rintro b ⟨hbz, a, haz, hab⟩
        by_cases hb : b ∈ A m n ∩ B n m
        · right
          refine ⟨hbz, a, ⟨haz, fun ha => hAB n m hnm a ha.1 b hb.2 hab⟩, hab⟩
        · exact Or.inl ⟨hbz, hb⟩
      refine (h2.union ?_).subset hsub
      refine Set.Finite.of_finite_image ?_ ((hzinj m).mono inter_subset_left)
      exact (h1.image _).subset (image_preimage_subset _ _ |>.trans' (image_mono inter_subset_right))
    set w : ℕ → Set ℕ := fun m => z m \ ⋃ n ∈ Iio m, C n m with hwdef
    have hwV : ∀ m, w m ∈ V m := by
      intro m
      have hfin : (⋃ n ∈ Iio m, C n m).Finite :=
        (finite_Iio m).biUnion fun n hn => hCfin n m (ne_of_lt hn)
      exact Filter.inter_mem (hzV m) (free_mem_cofinite (hVfree m) hfin)
    set X : Set ℕ := {c | (Nat.unpair c).2 ∈ w (Nat.unpair c).1}
    have hrowX : ∀ n, row n ⁻¹' X = w n := by
      intro n
      ext b
      simp [X, row, Nat.unpair_pair]
    refine ⟨X, ?_, ?_⟩
    · rw [mem_sumUF]
      have : {n | row n ⁻¹' X ∈ V n} = univ := by
        ext n
        simp only [mem_ofPred_eq, mem_univ, iff_true, hrowX]
        exact hwV n
      rw [this]
      exact Filter.univ_mem
    · intro c hc c' hc' hcc
      have hc2 : (Nat.unpair c).2 ∈ w (Nat.unpair c).1 := hc
      have hc2' : (Nat.unpair c').2 ∈ w (Nat.unpair c').1 := hc'
      have ec : c = row (Nat.unpair c).1 (Nat.unpair c).2 := (Nat.pair_unpair c).symm
      have ec' : c' = row (Nat.unpair c').1 (Nat.unpair c').2 := (Nat.pair_unpair c').symm
      set n := (Nat.unpair c).1
      set a := (Nat.unpair c).2
      set m := (Nat.unpair c').1
      set b := (Nat.unpair c').2
      rw [ec, ec'] at hcc ⊢
      rcases lt_trichotomy n m with hlt | heq | hgt
      · exfalso
        exact hc2'.2 (mem_biUnion hlt ⟨hc2'.1, a, hc2.1, hcc⟩)
      · rw [← heq] at hc2' hcc ⊢
        rw [hzinj n hc2.1 hc2'.1 hcc]
      · exfalso
        exact hc2.2 (mem_biUnion hgt ⟨hc2.1, b, hc2'.1, hcc.symm⟩)
  · -- `W` is not a P-point: the rows witness it.
    rintro ⟨-, hP⟩
    set u : ℕ → Set ℕ := fun k => {c | (Nat.unpair c).1 = k}
    have hrowu : ∀ n k, row n ⁻¹' u k = if n = k then univ else ∅ := by
      intro n k
      ext b
      by_cases h : n = k <;> simp [u, row, Nat.unpair_pair, h]
    have hpart : IsIndexedPartition u := by
      refine ⟨?_, fun m n hmn => ?_⟩
      · ext c
        simp [u]
      · ext c
        simp only [u, mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro h1 h2
        exact hmn (h1.symm.trans h2)
    rcases hP u hpart with ⟨k, hk, -⟩ | ⟨X, hX, hfin⟩
    · apply hUfin {k} (finite_singleton k)
      refine Filter.mem_of_superset (mem_sumUF.mp hk) fun n hn => ?_
      by_contra hnk
      have hn' : row n ⁻¹' u k ∈ V n := hn
      rw [hrowu, ite_eq_right (show n ≠ k from hnk)] at hn'
      exact (V n).empty_notMem hn'
    · obtain ⟨n, hn⟩ := U.nonempty_of_mem (mem_sumUF.mp hX)
      have hn' : row n ⁻¹' X ∈ V n := hn
      apply (hVfree n).1 _ hn'
      have : row n ⁻¹' X = row n ⁻¹' (X ∩ u n) := by
        rw [preimage_inter, hrowu, ite_eq_left rfl, inter_univ]
      rw [this]
      exact (hfin n).preimage (row_injective n).injOn

end Halbeisen

end I11_26

section I11_27

/-!
## Halbeisen 11.27: Ramsey ultrafilters are Rudin–Keisler minimal among free ultrafilters

Item 11.27 states that, for free ultrafilters on `ω` with one of them Ramsey, a Rudin–Keisler reduction
from the second to the first forces the two to be Rudin–Keisler isomorphic. The Lean statement takes `U : Ultrafilter ℕ` with `IsRamseyUltrafilter U`
(which already includes freeness, as the glossary has it), and `U' : Ultrafilter ℕ` with `IsFreeUltrafilter U'`
(the book's "`U' ⊆ [ω]^ω`"). The hypothesis is the glossary relation `RudinKeislerLE U' U`, and the conclusion is
`IsomorphicUltrafilters U U'`. No hypothesis is added or removed.

The proof uses the Ramsey dichotomy for functions, Proposition 11.13(c) (`isRamseyUltrafilter_iff_exists_const_or_injOn`,
imported from `Halbeisen.Ch11.I11_13`). A constant restriction would make `U'` principal, so the function is injective on
a set `x` in `U`. Inside `x` a set `x₁` in `U` is chosen whose complement in `x` is infinite; then the map `f` is a
bijection between `x₁` and its image, and the two complements (of `x₁` and of its image) are both infinite. Hence the
partial inverse of `f` on `x₁` extends to a permutation `g` of `ω`, and `g ∘ f` is the identity on a member of `U`,
which gives `U = g(U')`. The book's appeal to the argument of Theorem 11.23 is carried out directly here.

The item's dependencies are Proposition 11.13(c) (imported) and the extension argument (proved below as private
helper lemmas). Nothing in the item is deferred.
-/

namespace Halbeisen

/-- Helper for 11.27. An infinite set `x` of naturals splits as `x = x₁ ⊔ x₂` with `x₁` and the complement
`x \ x₁` both infinite, built from the even and odd positions of its increasing enumeration. -/
private lemma exists_split_infinite (x : Set ℕ) (hx : x.Infinite) :
    ∃ A ⊆ x, A.Infinite ∧ (x \ A).Infinite := by
  have hp : (Set.ofPred (· ∈ x)).Infinite := hx
  have hmono := Nat.nth_strictMono hp
  have hmem := Nat.nth_mem_of_infinite hp
  have hinj1 : Function.Injective (fun k : ℕ => Nat.nth (· ∈ x) (2 * k)) :=
    fun a b h => by have := hmono.injective h; omega
  have hinj2 : Function.Injective (fun k : ℕ => Nat.nth (· ∈ x) (2 * k + 1)) :=
    fun a b h => by have := hmono.injective h; omega
  refine ⟨Set.range (fun k : ℕ => Nat.nth (· ∈ x) (2 * k)), ?_, Set.infinite_range_of_injective hinj1, ?_⟩
  · rintro _ ⟨k, rfl⟩
    exact hmem _
  · refine Set.Infinite.mono ?_ (Set.infinite_range_of_injective hinj2)
    rintro _ ⟨k, rfl⟩
    refine ⟨hmem _, ?_⟩
    rintro ⟨j, hj⟩
    have := hmono.injective hj
    omega

/-- Helper for 11.27. If `f` is injective on `x₁`, the image `f '' x₁` is in bijection with `x₁`, and both
complements are infinite, then a permutation `g` of `ω` satisfies `g (f n) = n` for every `n ∈ x₁`. The
permutation is assembled from the bijection `x₁ ≃ f '' x₁` and a bijection between the two complements. -/
private lemma exists_perm_left_inverse (x₁ : Set ℕ) (f : ℕ → ℕ) (hinj : Set.InjOn f x₁)
    (hc1 : x₁ᶜ.Infinite) (hc2 : (f '' x₁)ᶜ.Infinite) :
    ∃ g : ℕ → ℕ, Function.Bijective g ∧ ∀ n ∈ x₁, g (f n) = n := by
  classical
  let e1 : x₁ ≃ (f '' x₁) :=
    Equiv.ofBijective (fun n : x₁ => (⟨f n, n, n.2, rfl⟩ : f '' x₁))
      ⟨fun a b h => Subtype.ext (hinj a.2 b.2 (congrArg Subtype.val h)),
        fun ⟨d, n, hn, hd⟩ => ⟨⟨n, hn⟩, Subtype.ext hd⟩⟩
  have : Infinite ↥(f '' x₁)ᶜ := Set.infinite_coe_iff.mpr hc2
  have : Infinite ↥x₁ᶜ := Set.infinite_coe_iff.mpr hc1
  let e2 : ↥(f '' x₁)ᶜ ≃ ↥x₁ᶜ := Classical.choice inferInstance
  let E : ℕ ≃ ℕ := (Equiv.Set.sumCompl (f '' x₁)).symm.trans
    ((Equiv.sumCongr e1.symm e2).trans (Equiv.Set.sumCompl x₁))
  refine ⟨E, E.bijective, fun n hn => ?_⟩
  have h1 : e1.symm ⟨f n, n, hn, rfl⟩ = ⟨n, hn⟩ := by
    have : (⟨f n, n, hn, rfl⟩ : f '' x₁) = e1 ⟨n, hn⟩ := rfl
    rw [this, Equiv.symm_apply_apply]
  have hmem : f n ∈ f '' x₁ := ⟨n, hn, rfl⟩
  simp only [E, Equiv.trans_apply, Equiv.Set.sumCompl_symm_apply_of_mem hmem,
    Equiv.sumCongr_apply, Sum.map_inl, h1, Equiv.Set.sumCompl_apply_inl]

/-- Halbeisen 11.27. If `U` is a Ramsey ultrafilter and `U'` is a free ultrafilter with `U' ≤_RK U`, then
`U ≡_RK U'`. -/
theorem isomorphicUltrafilters_of_isRamseyUltrafilter_of_rudinKeislerLE (U U' : Ultrafilter ℕ)
    (hU : IsRamseyUltrafilter U) (hU' : IsFreeUltrafilter U') (hle : RudinKeislerLE U' U) :
    IsomorphicUltrafilters U U' := by
  obtain ⟨f, hf⟩ := hle
  have hUfree : IsFreeFilter (U : Filter ℕ) := hU.1
  obtain ⟨x, hxU, hx⟩ := (isRamseyUltrafilter_iff_exists_const_or_injOn U hU.1).mp hU f
  rcases hx with ⟨c, hc⟩ | hinj
  · exfalso
    have hsing : ({c} : Set ℕ) ∈ U' := by
      rw [hf, mem_imageUltrafilter_iff]
      refine ⟨x, hxU, ?_⟩
      rintro _ ⟨n, hn, rfl⟩
      exact Set.mem_singleton_iff.mpr (hc n hn)
    have hU'free : IsFreeFilter (U' : Filter ℕ) := hU'
    exact (Set.finite_singleton c).not_infinite (((isFreeFilter_iff _).mp hU'free).1 {c} hsing)
  · have hxinf : x.Infinite := ((isFreeFilter_iff _).mp hUfree).1 x hxU
    obtain ⟨A, hAx, hAinf, hxA⟩ := exists_split_infinite x hxinf
    obtain ⟨x₁, hx₁U, hx₁x, hx₂inf⟩ : ∃ x₁ ∈ U, x₁ ⊆ x ∧ (x \ x₁).Infinite := by
      by_cases hA : A ∈ U
      · exact ⟨A, hA, hAx, hxA⟩
      · have hAc : Aᶜ ∈ U := (Ultrafilter.compl_mem_iff_notMem).mpr hA
        refine ⟨x ∩ Aᶜ, Filter.inter_mem hxU hAc, Set.inter_subset_left, ?_⟩
        refine Set.Infinite.mono ?_ hAinf
        intro n hn
        exact ⟨hAx hn, fun h => h.2 hn⟩
    have hsub : x₁ ⊆ x := hx₁x
    have hinj₁ : Set.InjOn f x₁ := Set.InjOn.mono hsub hinj
    have hinj₂ : Set.InjOn f (x \ x₁) := Set.InjOn.mono Set.sdiff_subset hinj
    have hc1 : x₁ᶜ.Infinite := by
      refine Set.Infinite.mono ?_ hx₂inf
      intro n hn
      exact hn.2
    have hc2 : (f '' x₁)ᶜ.Infinite := by
      refine Set.Infinite.mono ?_ ((Set.infinite_image_iff hinj₂).mpr hx₂inf)
      intro y hy
      obtain ⟨n, hn, rfl⟩ := hy
      rintro ⟨m, hm, hmf⟩
      have hmn : m = n := hinj (hsub hm) hn.1 hmf
      exact hn.2 (hmn ▸ hm)
    obtain ⟨g, hgbij, hgf⟩ := exists_perm_left_inverse x₁ f hinj₁ hc1 hc2
    refine ⟨g, hgbij, ?_⟩
    have hcongr : (g ∘ f) =ᶠ[(U : Filter ℕ)] id :=
      Filter.mem_of_superset hx₁U (fun n hn => hgf n hn)
    rw [hf]
    unfold imageUltrafilter
    rw [Ultrafilter.map_map]
    apply Ultrafilter.coe_injective
    rw [Ultrafilter.coe_map, Filter.map_congr hcongr, Filter.map_id]

end Halbeisen

end I11_27

section I11_28

/-!
## Halbeisen 11.28: Rudin–Keisler reducibility and the Maiden's composed game

Let `U` be a Ramsey ultrafilter and `V` a P-point. The item says that `U` lies below `V` in the Rudin–Keisler
order exactly when the Maiden has a winning strategy in the composed game `G^U_V`, the game in which the Maiden
alternately offers sets from `U` and from `V` and Death answers with finite sets inside them. The Lean statement
is one biconditional, using the glossary predicates `RudinKeislerLE`, `IsRamseyUltrafilter`, `IsPPointUltrafilter`,
`composedLegal`, `composedDeathLegal`, `composedDeathWins` and `IsWinningStrategy`; the families of the game are
the sets of the two ultrafilters, `(U : Filter ℕ).sets` and `(V : Filter ℕ).sets`.

The composed game drops the freeness of its two families (glossary notion `composedLegal`). The
book takes them free, so the freeness of `U` and `V` is restored as explicit conjuncts on the game side of the
biconditional. Both are consequences of the hypotheses, since a Ramsey ultrafilter and a P-point are free.

The forward implication (from `U ≤_RK V` to a winning strategy for the Maiden) is proved here: the Maiden plays
the image of a set of `V` minus the points Death has played so far, which excludes both the points Death has
taken on the Maiden's sets and the preimages of the points he has taken on hers.

For the converse, suppose `U` is not below `V` and fix a strategy for the Maiden. Using that both ultrafilters
are P-points, one finds `x* ∈ U` and `y* ∈ V` lying, beyond a bound, inside every move the Maiden can make in
the finitely many positions of bounded size. This yields blocks of consecutive integers; a set of `U` meeting each
block at most once comes from the Ramsey property. Mapping each number to its block turns `U` and `V` into
ultrafilters on the block indices; as `U` is not below `V`, the first differs from the image of the second under
the identity and the two shifts by one, so they are separated by index sets that keep apart by at least two.
Death then plays, block by block, the points of `x*` and `y*` in the chosen blocks, always legally, and wins.
-/

namespace Halbeisen

/-- The set of all elements Death has played in a position (the union of his finite moves). -/
private def deathSet (h : List (Set ℕ × Finset ℕ)) : Set ℕ :=
  {a | ∃ p ∈ h, a ∈ (p.2 : Set ℕ)}

private lemma deathSet_finite (h : List (Set ℕ × Finset ℕ)) : (deathSet h).Finite := by
  induction h with
  | nil => simp [deathSet]
  | cons p h ih =>
    refine (p.2.finite_toSet.union ih).subset ?_
    rintro a ⟨q, hq, ha⟩
    rcases List.mem_cons.1 hq with rfl | hq
    · exact Or.inl ha
    · exact Or.inr ⟨q, hq, ha⟩

/-- The Maiden's strategy for the forward direction: she plays `f[y₀]` minus the points Death has played
(on her turns with an even number of completed rounds), and `y₀` minus the `f`-preimages of Death's points
(otherwise). -/
private def compStrategy (f : ℕ → ℕ) (y0 : Set ℕ) : MaidenStrategy (Set ℕ) (Finset ℕ) :=
  fun h => if h.length % 2 = 0 then f '' y0 \ f '' deathSet h else y0 \ f ⁻¹' deathSet h

private lemma compl_mem_of_isFree {W : Filter ℕ} (hW : IsFreeFilter W) {s : Set ℕ} (hs : s.Finite) :
    sᶜ ∈ W :=
  ((isFreeFilter_iff W).1 hW).2 sᶜ (by rwa [compl_compl])

private lemma image_move_mem {f : ℕ → ℕ} {V : Ultrafilter ℕ} (hU : IsFreeFilter (imageUltrafilter f V : Filter ℕ))
    {y0 : Set ℕ} (hy0 : y0 ∈ V) {G : Set ℕ} (hG : G.Finite) :
    f '' y0 \ f '' G ∈ (imageUltrafilter f V : Filter ℕ) := by
  have h1 : f '' y0 ∈ (imageUltrafilter f V : Filter ℕ) :=
    Ultrafilter.mem_map.mpr (Filter.mem_of_superset hy0 (Set.subset_preimage_image f y0))
  have h2 : (f '' G)ᶜ ∈ (imageUltrafilter f V : Filter ℕ) := compl_mem_of_isFree hU (hG.image f)
  rw [Set.sdiff_eq]
  exact Filter.inter_mem h1 h2

private lemma move_mem_V {f : ℕ → ℕ} {V : Ultrafilter ℕ} (hV : IsFreeFilter (V : Filter ℕ)) {y0 : Set ℕ}
    (hy0 : y0 ∈ V) {G : Set ℕ} (hyG : (y0 ∩ f ⁻¹' G).Finite) : y0 \ f ⁻¹' G ∈ (V : Filter ℕ) := by
  have hset : y0 \ f ⁻¹' G = y0 ∩ (y0 ∩ f ⁻¹' G)ᶜ := by
    ext x
    simp only [Set.mem_sdiff, Set.mem_inter_iff, Set.mem_compl_iff]
    tauto
  rw [hset]
  exact Filter.inter_mem hy0 (compl_mem_of_isFree hV hyG)

private lemma isFreeFamily_of_free {U : Ultrafilter ℕ} (hU : IsFreeFilter (U : Filter ℕ)) :
    IsFreeFamily (U : Filter ℕ).sets := by
  refine ⟨(U : Filter ℕ), hU, ?_⟩
  ext x
  simp only [positiveSets, Filter.mem_sets]
  show x ∈ U ↔ xᶜ ∉ U
  rw [Ultrafilter.compl_mem_iff_notMem, not_not]

/-! ### Runs generated by a sequence of Death's moves -/

/-- The position after `n` rounds when the Maiden follows `σ` and Death plays the sets `d 0, d 1, …`. -/
private def genHist (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (d : ℕ → Finset ℕ) :
    ℕ → List (Set ℕ × Finset ℕ)
  | 0 => []
  | n + 1 => genHist σ d n ++ [(σ (genHist σ d n), d n)]

/-- The run in which the Maiden follows `σ` and Death plays the sets `d 0, d 1, …`. -/
private def genRun (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (d : ℕ → Finset ℕ) : Run (Set ℕ) (Finset ℕ) :=
  fun n => (σ (genHist σ d n), d n)

private lemma runHistory_genRun (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (d : ℕ → Finset ℕ) (n : ℕ) :
    runHistory (genRun σ d) n = genHist σ d n := by
  induction n with
  | zero => simp [runHistory, genHist]
  | succ n ih =>
    rw [runHistory, List.range_succ, List.map_append, ← runHistory, ih]
    simp [genHist, genRun]

private lemma follows_genRun (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (d : ℕ → Finset ℕ) :
    FollowsStrategy σ (genRun σ d) := fun n => by
  rw [runHistory_genRun]
  rfl

private lemma genHist_congr (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) {d d' : ℕ → Finset ℕ} {n : ℕ}
    (h : ∀ i < n, d i = d' i) : genHist σ d n = genHist σ d' n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    simp only [genHist]
    rw [ih (fun i hi => h i (by omega)), h n (by omega)]

/-- Death's moves `d i` for `i < n` obey his rules against the Maiden's strategy `σ`. -/
private def LegalUpTo (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (d : ℕ → Finset ℕ) (n : ℕ) : Prop :=
  ∀ i < n, (Even i → (d i).card ≤ 1) ∧ (↑(d i) : Set ℕ) ⊆ σ (genHist σ d i)

private lemma legalUpTo_congr {σ : MaidenStrategy (Set ℕ) (Finset ℕ)} {d d' : ℕ → Finset ℕ} {n : ℕ}
    (h : ∀ i < n, d i = d' i) (hl : LegalUpTo σ d n) : LegalUpTo σ d' n := by
  intro i hi
  rw [← h i hi, ← genHist_congr σ (fun j hj => h j (by omega))]
  exact hl i hi

/-- Against a winning strategy, the Maiden's move after a legal sequence of Death's moves lies in the right
family. -/
private lemma move_mem_of_legal {U V : Set (Set ℕ)} {σ : MaidenStrategy (Set ℕ) (Finset ℕ)}
    (hσ : IsWinningStrategy composedDeathLegal (composedLegal U V) (composedDeathWins U V) σ)
    {d : ℕ → Finset ℕ} {n : ℕ} (hl : LegalUpTo σ d n) :
    (Even n → σ (genHist σ d n) ∈ U) ∧ (Odd n → σ (genHist σ d n) ∈ V) := by
  classical
  let d' : ℕ → Finset ℕ := fun i => if i < n then d i else ∅
  have hagree : ∀ i < n, d i = d' i := fun i hi => by simp [d', hi]
  have hleg : composedDeathLegal (genRun σ d') := by
    intro i
    by_cases hi : i < n
    · exact legalUpTo_congr hagree hl i hi
    · have h0 : d' i = ∅ := by simp [d', hi]
      show (Even i → (d' i).card ≤ 1) ∧ (↑(d' i) : Set ℕ) ⊆ σ (genHist σ d' i)
      rw [h0]
      simp
  obtain ⟨hL, -⟩ := hσ _ (follows_genRun σ d') hleg
  have h1 : (genRun σ d' n).1 = σ (genHist σ d n) := by
    simp only [genRun]
    rw [genHist_congr σ hagree]
  have := hL n
  rw [h1] at this
  exact ⟨fun he => (this.1 he).1, this.2.1⟩

/-- Death's moves when he plays, at each of the first `N` rounds, a subset of `{0, …, N - 1}` given by `e`, and
nothing afterwards. -/
private def boundedDeath (N : ℕ) (e : Fin N → (Finset.range N).powerset) (i : ℕ) : Finset ℕ :=
  if h : i < N then (e ⟨i, h⟩).1 else ∅

/-- The intersection of the Maiden's moves (in rounds with `par`) over the positions of fewer than `N` rounds in
which Death has played legally and only numbers below `N`. -/
private def capSet (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) (par : ℕ → Prop) (N : ℕ) : Set ℕ :=
  ⋂ (e : Fin N → (Finset.range N).powerset), ⋂ (j : Fin N),
    {a | LegalUpTo σ (boundedDeath N e) j → par j → a ∈ σ (genHist σ (boundedDeath N e) j)}

private lemma capSet_mem {W : Filter ℕ} {σ : MaidenStrategy (Set ℕ) (Finset ℕ)} {par : ℕ → Prop}
    (h : ∀ d n, LegalUpTo σ d n → par n → σ (genHist σ d n) ∈ W) (N : ℕ) : capSet σ par N ∈ W := by
  refine Filter.iInter_mem.2 fun e => Filter.iInter_mem.2 fun j => ?_
  by_cases hp : LegalUpTo σ (boundedDeath N e) j ∧ par j
  · exact Filter.mem_of_superset (h _ _ hp.1 hp.2) fun a ha _ _ => ha
  · exact Filter.mem_of_superset Filter.univ_mem fun a _ h1 h2 => (hp ⟨h1, h2⟩).elim

private lemma mem_move_of_mem_capSet {σ : MaidenStrategy (Set ℕ) (Finset ℕ)} {par : ℕ → Prop} {N : ℕ}
    {d : ℕ → Finset ℕ} {n : ℕ} (hl : LegalUpTo σ d n) (hn : n < N)
    (hsub : ∀ i < n, d i ⊆ Finset.range N) (hp : par n) {a : ℕ} (ha : a ∈ capSet σ par N) :
    a ∈ σ (genHist σ d n) := by
  classical
  let e : Fin N → (Finset.range N).powerset := fun i =>
    if hi : i.1 < n then ⟨d i, Finset.mem_powerset.2 (hsub i hi)⟩
    else ⟨∅, Finset.mem_powerset.2 (Finset.empty_subset _)⟩
  have hagree : ∀ i < n, d i = boundedDeath N e i := by
    intro i hi
    simp [boundedDeath, e, hi, show i < N by omega]
  have hmem := Set.mem_iInter.1 (Set.mem_iInter.1 ha e) ⟨n, hn⟩
  rw [genHist_congr σ hagree]
  exact hmem (legalUpTo_congr hagree hl) hp

/-- The block boundaries: `k 0 = 4` and `k (j + 1) = k j + 2 + F (k j)`. -/
private def blockEnds (F : ℕ → ℕ) : ℕ → ℕ
  | 0 => 4
  | j + 1 => blockEnds F j + 2 + F (blockEnds F j)

private lemma exists_sparse_mem (W : Ultrafilter ℕ) :
    ∃ P ∈ W, ∀ a ∈ P, ∀ b ∈ P, a ≠ b → a + 2 ≤ b ∨ b + 2 ≤ a := by
  rcases Ultrafilter.mem_or_compl_mem W {n | n % 2 = 0} with hE | hO
  · refine ⟨_, hE, fun a ha b hb hab => ?_⟩
    simp only [Set.mem_ofPred_eq] at ha hb
    omega
  · refine ⟨_, hO, fun a ha b hb hab => ?_⟩
    simp only [Set.mem_compl_iff, Set.mem_ofPred_eq] at ha hb
    omega

private lemma exists_mem_compl_mem_of_ne {S W : Ultrafilter ℕ} (h : S ≠ W) : ∃ A ∈ S, Aᶜ ∈ W := by
  by_contra hc
  push Not at hc
  refine h (Ultrafilter.eq_of_le ?_).symm
  intro A hA
  exact Ultrafilter.compl_notMem_iff.1 (hc A hA)

/-- Halbeisen 11.28. For a Ramsey ultrafilter `U` and a P-point `V`, `U ≤_RK V` holds exactly when the Maiden
has a winning strategy in the composed game `G^U_V`. -/
theorem rudinKeisler_le_iff_maiden_wins_composed (U V : Ultrafilter ℕ)
    (hU : IsRamseyUltrafilter U) (hV : IsPPointUltrafilter V) :
    RudinKeislerLE U V ↔
      (IsFreeFamily (U : Filter ℕ).sets ∧ IsFreeFamily (V : Filter ℕ).sets ∧
        ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ),
          IsWinningStrategy composedDeathLegal
            (composedLegal (U : Filter ℕ).sets (V : Filter ℕ).sets)
            (composedDeathWins (U : Filter ℕ).sets (V : Filter ℕ).sets) σ) := by
  constructor
  · rintro ⟨f, rfl⟩
    have hVfree : IsFreeFilter (V : Filter ℕ) := hV.1
    have hUfree : IsFreeFilter (imageUltrafilter f V : Filter ℕ) := hU.1
    obtain ⟨y0, hy0V, hy0fin⟩ : ∃ y0 ∈ V, ∀ s : Set ℕ, s.Finite → (y0 ∩ f ⁻¹' s).Finite := by
      have hpart : IsIndexedPartition (fun n => f ⁻¹' {n}) := by
        refine ⟨?_, ?_⟩
        · ext x
          simp
        · intro m n hmn
          ext x
          simp only [Set.mem_inter_iff, Set.mem_preimage, Set.mem_singleton_iff, Set.mem_empty_iff_false,
            iff_false, not_and]
          intro h1 h2
          exact hmn (h1.symm.trans h2)
      rcases hV.2 _ hpart with ⟨n, hn, -⟩ | ⟨y0, hy0, hfin⟩
      · exfalso
        have h1 : ({n} : Set ℕ) ∈ (imageUltrafilter f V : Filter ℕ) := Ultrafilter.mem_map.mpr hn
        have h2 : ({n} : Set ℕ)ᶜ ∈ (imageUltrafilter f V : Filter ℕ) :=
          compl_mem_of_isFree hUfree (Set.finite_singleton n)
        obtain ⟨x, hx⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
        exact hx.2 hx.1
      · refine ⟨y0, hy0, fun s hs => ?_⟩
        have hset : y0 ∩ f ⁻¹' s = ⋃ n ∈ s, y0 ∩ f ⁻¹' {n} := by
          ext x
          simp
        rw [hset]
        exact hs.biUnion (fun n _ => hfin n)
    refine ⟨isFreeFamily_of_free hU.1, isFreeFamily_of_free hVfree, compStrategy f y0, ?_⟩
    intro r hfol
    have hfol' : ∀ n, (r n).1 = compStrategy f y0 (runHistory r n) := hfol
    have hlen : ∀ n, (runHistory r n).length = n := fun n => by simp [runHistory]
    have hUmove : ∀ n, n % 2 = 0 → (r n).1 = f '' y0 \ f '' deathSet (runHistory r n) := by
      intro n hn
      rw [hfol' n]
      simp only [compStrategy, hlen]
      simp only [hn, ↓reduceIte]
    have hVmove : ∀ n, n % 2 = 1 → (r n).1 = y0 \ f ⁻¹' deathSet (runHistory r n) := by
      intro n hn
      rw [hfol' n]
      simp only [compStrategy, hlen]
      have hn' : ¬ (n % 2 = 0) := by omega
      simp only [hn', ↓reduceIte]
    have hdeath : ∀ n k, k < n → ∀ a, a ∈ (r k).2 → a ∈ deathSet (runHistory r n) := by
      intro n k hk a ha
      exact ⟨r k, List.mem_map_of_mem (List.mem_range.2 hk), Finset.mem_coe.2 ha⟩
    intro hDL
    refine ⟨fun i => ?_, fun hW => ?_⟩
    · refine ⟨fun hi => ⟨?_, (hDL i).1 hi⟩, fun hi => ?_, (hDL i).2⟩
      · rw [hUmove i (Nat.even_iff.1 hi)]
        exact image_move_mem hUfree hy0V (deathSet_finite _)
      · rw [hVmove i (Nat.odd_iff.1 hi)]
        exact move_mem_V hVfree hy0V (hy0fin _ (deathSet_finite _))
    · obtain ⟨hA, hB⟩ := hW
      have hAV : f ⁻¹' (⋃ i, ⋃ (_ : Even i), (↑(r i).2 : Set ℕ)) ∈ V := Ultrafilter.mem_map.mp hA
      obtain ⟨p, hpA, hpB⟩ := Filter.nonempty_of_mem (Filter.inter_mem hAV hB)
      simp only [Set.mem_preimage, Set.mem_iUnion] at hpA hpB
      obtain ⟨i, hi, hfp⟩ := hpA
      obtain ⟨j, hj, hpj⟩ := hpB
      have hi' : i % 2 = 0 := Nat.even_iff.1 hi
      have hj' : j % 2 = 1 := Nat.odd_iff.1 hj
      rcases Nat.lt_or_gt_of_ne (show i ≠ j by omega) with hlt | hlt
      · -- Death's even move `f p` comes before the odd move `p`.
        have hmem : f p ∈ deathSet (runHistory r j) := hdeath j i hlt (f p) (Finset.mem_coe.1 hfp)
        have hpr : p ∈ (r j).1 := (hDL j).2 (Finset.mem_coe.1 hpj)
        rw [hVmove j hj'] at hpr
        exact hpr.2 hmem
      · -- The odd move `p` comes before Death's even move `f p`.
        have hmem : p ∈ deathSet (runHistory r i) := hdeath i j hlt p (Finset.mem_coe.1 hpj)
        have hfr : f p ∈ (r i).1 := (hDL i).2 (Finset.mem_coe.1 hfp)
        rw [hUmove i hi'] at hfr
        exact hfr.2 (Set.mem_image_of_mem f hmem)
  · rintro ⟨-, -, σ, hσ⟩
    by_contra hRK
    have hUfree : IsFreeFilter (U : Filter ℕ) := hU.1
    have hVfree : IsFreeFilter (V : Filter ℕ) := hV.1
    have hUP : IsPPointUltrafilter U := ((isRamseyUltrafilter_iff_pPoint_and_qPoint U).1 hU).1
    have hmove := fun d n (hl : LegalUpTo σ d n) => move_mem_of_legal hσ hl
    -- Pseudo-intersections of the Maiden's moves in bounded positions.
    have hpi : ∀ W : Ultrafilter ℕ, IsPPointUltrafilter W → ∀ x_fam : ℕ → Set ℕ, (∀ n, x_fam n ∈ W) →
        ∃ f : ℕ → ℕ, ∃ x ∈ W, ∀ n, x \ Set.Iio (f n) ⊆ x_fam n := fun W hW =>
      ((isPPointUltrafilter_tfae_family W hW.1).out 1 3).1 hW
    obtain ⟨F, xs, hxsU, hxs⟩ := hpi U hUP
      (capSet σ Even) (capSet_mem (fun d n hl he => (hmove d n hl).1 he))
    obtain ⟨G, ys, hysV, hys⟩ := hpi V hV
      (capSet σ Odd) (capSet_mem (fun d n hl ho => (hmove d n hl).2 ho))
    -- The blocks `[k j, k (j + 1))`.
    obtain ⟨k, hkmono, hk2, hkF, hkG⟩ : ∃ k : ℕ → ℕ, StrictMono k ∧ (∀ j, 2 * j + 4 ≤ k j) ∧
        (∀ j, F (k j) ≤ k (j + 1)) ∧ (∀ j, G (k j) ≤ k (j + 1)) := by
      refine ⟨blockEnds (fun N => F N + G N), strictMono_nat_of_lt_succ fun j => ?_, fun j => ?_,
        fun j => ?_, fun j => ?_⟩
      · simp only [blockEnds]
        omega
      · induction j with
        | zero => simp [blockEnds]
        | succ j ih =>
          simp only [blockEnds] at ih ⊢
          omega
      · simp only [blockEnds]
        omega
      · simp only [blockEnds]
        omega
    obtain ⟨h, hh1, hh2⟩ : ∃ h : ℕ → ℕ, (∀ n, n < k (h n + 1)) ∧ (∀ n, 1 ≤ h n → k (h n) ≤ n) := by
      have hex : ∀ n, ∃ j, n < k (j + 1) := fun n => ⟨n, by have := hk2 (n + 1); omega⟩
      classical
      refine ⟨fun n => Nat.find (hex n), fun n => Nat.find_spec (hex n), fun n hn => ?_⟩
      have hn' : 1 ≤ Nat.find (hex n) := hn
      have := Nat.find_min (hex n) (show Nat.find (hex n) - 1 < Nat.find (hex n) by omega)
      rw [Nat.sub_add_cancel hn'] at this
      show k (Nat.find (hex n)) ≤ n
      omega
    have hh_ge : ∀ n, k 1 ≤ n → 1 ≤ h n := by
      intro n hn
      by_contra hc
      have h0 : h n = 0 := by omega
      have := hh1 n
      rw [h0, zero_add] at this
      omega
    -- A member of `U` meeting each block in at most one point.
    obtain ⟨xsel, hxselU, hinj⟩ : ∃ x ∈ U, Set.InjOn h x := by
      obtain ⟨x, hxU, hc | hi⟩ := (isRamseyUltrafilter_iff_exists_const_or_injOn U hU.1).1 hU h
      · exfalso
        obtain ⟨c, hc⟩ := hc
        have hfin : x.Finite := (Set.finite_Iio (k (c + 1))).subset fun n hn => by
          have := hh1 n
          rw [hc n hn] at this
          exact this
        exact (((isFreeFilter_iff _).1 hUfree).1 x hxU) hfin
      · exact ⟨x, hxU, hi⟩
    -- The block image of `U` is not an image of the block image of `V`.
    have hnot : ∀ φ : ℕ → ℕ, U.map h ≠ (V.map h).map φ := by
      intro φ hφ
      apply hRK
      refine ⟨Function.invFunOn h xsel ∘ φ ∘ h, ?_⟩
      have hUeq : U = (U.map h).map (Function.invFunOn h xsel) := by
        refine Ultrafilter.eq_of_le ?_
        intro s hs
        replace hs : h ⁻¹' (Function.invFunOn h xsel ⁻¹' s) ∈ U := hs
        refine Filter.mem_of_superset (Filter.inter_mem hs hxselU) ?_
        rintro a ⟨ha, hax⟩
        have := hinj.leftInvOn_invFunOn hax
        simp only [Set.mem_preimage] at ha
        rwa [this] at ha
      rw [hφ] at hUeq
      exact hUeq.trans (by rw [Ultrafilter.map_map, Ultrafilter.map_map]; rfl)
    obtain ⟨A0, hA0S, hA0T⟩ := exists_mem_compl_mem_of_ne
      (by have := hnot id; rwa [Ultrafilter.map_id] at this)
    obtain ⟨A1, hA1S, hA1T⟩ := exists_mem_compl_mem_of_ne (hnot Nat.succ)
    obtain ⟨A2, hA2S, hA2T⟩ := exists_mem_compl_mem_of_ne (hnot (fun n => n - 1))
    obtain ⟨PS, hPS, hPSsp⟩ := exists_sparse_mem (U.map h)
    obtain ⟨PT, hPT, hPTsp⟩ := exists_sparse_mem (V.map h)
    have hge1 : ∀ W : Ultrafilter ℕ, IsFreeFilter (W : Filter ℕ) → {b | 1 ≤ b} ∈ W.map h := by
      intro W hW
      rw [Ultrafilter.mem_map]
      refine Filter.mem_of_superset (compl_mem_of_isFree hW (Set.finite_Iio (k 1))) ?_
      intro n hn
      simp only [Set.mem_compl_iff, Set.mem_Iio, not_lt] at hn
      exact hh_ge n hn
    -- Separated sets of block indices.
    obtain ⟨A, B, hAS, hBT, hA1, hB1, hAsp, hBsp, hAB⟩ : ∃ A B : Set ℕ, A ∈ U.map h ∧ B ∈ V.map h ∧
        (∀ b ∈ A, 1 ≤ b) ∧ (∀ b ∈ B, 1 ≤ b) ∧
        (∀ a ∈ A, ∀ b ∈ A, a ≠ b → a + 2 ≤ b ∨ b + 2 ≤ a) ∧
        (∀ a ∈ B, ∀ b ∈ B, a ≠ b → a + 2 ≤ b ∨ b + 2 ≤ a) ∧
        (∀ a ∈ A, ∀ b ∈ B, a + 2 ≤ b ∨ b + 2 ≤ a) := by
      refine ⟨A0 ∩ A1 ∩ A2 ∩ PS ∩ {b | 1 ≤ b},
        A0ᶜ ∩ (Nat.succ ⁻¹' A1ᶜ) ∩ ((fun n => n - 1) ⁻¹' A2ᶜ) ∩ PT ∩ {b | 1 ≤ b},
        Filter.inter_mem (Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hA0S hA1S) hA2S) hPS)
          (hge1 U hUfree),
        Filter.inter_mem (Filter.inter_mem (Filter.inter_mem (Filter.inter_mem hA0T
          (Ultrafilter.mem_map.1 hA1T)) (Ultrafilter.mem_map.1 hA2T)) hPT) (hge1 V hVfree),
        fun b hb => hb.2, fun b hb => hb.2, fun a ha b hb hab => hPSsp a ha.1.2 b hb.1.2 hab,
        fun a ha b hb hab => hPTsp a ha.1.2 b hb.1.2 hab, fun a ha b hb => ?_⟩
      obtain ⟨⟨⟨⟨ha0, ha1⟩, ha2⟩, -⟩, -⟩ := ha
      obtain ⟨⟨⟨⟨hb0, hb1⟩, hb2⟩, -⟩, hb⟩ := hb
      simp only [Set.mem_ofPred_eq] at hb
      by_contra hc
      have : a = b ∨ a = b + 1 ∨ a = b - 1 := by omega
      rcases this with rfl | rfl | rfl
      · exact hb0 ha0
      · exact hb1 ha1
      · exact hb2 ha2
    obtain ⟨DU, DV, hDU, hDV, hDUsel, hDUxs, hDUA, hDVys, hDVB⟩ : ∃ DU DV : Set ℕ, DU ∈ U ∧ DV ∈ V ∧
        DU ⊆ xsel ∧ DU ⊆ xs ∧ (∀ a ∈ DU, h a ∈ A) ∧ DV ⊆ ys ∧ (∀ a ∈ DV, h a ∈ B) :=
      ⟨xsel ∩ xs ∩ h ⁻¹' A, ys ∩ h ⁻¹' B,
        Filter.inter_mem (Filter.inter_mem hxselU hxsU) (Ultrafilter.mem_map.1 hAS),
        Filter.inter_mem hysV (Ultrafilter.mem_map.1 hBT),
        fun a ha => ha.1.1, fun a ha => ha.1.2, fun a ha => ha.2, fun a ha => ha.1, fun a ha => ha.2⟩
    -- Death's moves: in round `2b` the point of `DU` in block `b`, in round `2b+1` the points of `DV` there.
    classical
    let D : ℕ → Set ℕ := fun n => if n % 2 = 0 then DU else DV
    let d : ℕ → Finset ℕ := fun n =>
      (Finset.range (k (n / 2 + 1))).filter (fun a => h a = n / 2 ∧ a ∈ D n)
    have hd : ∀ n a, a ∈ d n ↔ h a = n / 2 ∧ a ∈ D n := by
      intro n a
      simp only [d, Finset.mem_filter, Finset.mem_range]
      constructor
      · exact fun h1 => h1.2
      · rintro ⟨h1, h2⟩
        refine ⟨?_, h1, h2⟩
        have := hh1 a
        rw [h1] at this
        exact this
    have hD0 : ∀ n, n % 2 = 0 → D n = DU := fun n hn => by simp [D, hn]
    have hD1 : ∀ n, n % 2 = 1 → D n = DV := fun n hn => by simp [D, hn]
    have hgap : ∀ i n c a, i < n → c ∈ d i → a ∈ d n → h c + 2 ≤ h a := by
      intro i n c a hin hc ha
      obtain ⟨hc1, hc2⟩ := (hd i c).1 hc
      obtain ⟨ha1, ha2⟩ := (hd n a).1 ha
      rcases Nat.mod_two_eq_zero_or_one i with hi | hi <;>
        rcases Nat.mod_two_eq_zero_or_one n with hn | hn
      · rw [hD0 i hi] at hc2
        rw [hD0 n hn] at ha2
        have := hAsp _ (hDUA c hc2) _ (hDUA a ha2) (by omega)
        omega
      · rw [hD0 i hi] at hc2
        rw [hD1 n hn] at ha2
        have := hAB _ (hDUA c hc2) _ (hDVB a ha2)
        omega
      · rw [hD1 i hi] at hc2
        rw [hD0 n hn] at ha2
        have := hAB _ (hDUA a ha2) _ (hDVB c hc2)
        omega
      · rw [hD1 i hi] at hc2
        rw [hD1 n hn] at ha2
        have := hBsp _ (hDVB c hc2) _ (hDVB a ha2) (by omega)
        omega
    have hlegal : ∀ n, LegalUpTo σ d n := by
      intro n
      induction n with
      | zero => intro i hi; omega
      | succ n ih =>
        intro i hi
        by_cases hin : i < n
        · exact ih i hin
        have hi' : i = n := by omega
        subst hi'
        refine ⟨fun he => ?_, fun a ha => ?_⟩
        · rw [Finset.card_le_one]
          intro a ha b hb
          have hn0 : i % 2 = 0 := Nat.even_iff.1 he
          obtain ⟨ha1, ha2⟩ := (hd i a).1 ha
          obtain ⟨hb1, hb2⟩ := (hd i b).1 hb
          rw [hD0 i hn0] at ha2 hb2
          exact hinj (hDUsel ha2) (hDUsel hb2) (ha1.trans hb1.symm)
        · rw [Finset.mem_coe] at ha
          obtain ⟨ha1, ha2⟩ := (hd i a).1 ha
          have hsub : ∀ j < i, d j ⊆ Finset.range (k (h a - 1)) := by
            intro j hj c hc
            rw [Finset.mem_range]
            have hg := hgap j i c a hj hc ha
            have h3 := hh1 c
            have h4 := hkmono.monotone (show h c + 1 ≤ h a - 1 by omega)
            omega
          rcases Nat.mod_two_eq_zero_or_one i with hn | hn
          · rw [hD0 i hn] at ha2
            have hb1 := hA1 _ (hDUA a ha2)
            have hNn : i < k (h a - 1) := by have := hk2 (h a - 1); omega
            have hkk : k (h a) = k (h a - 1 + 1) := by rw [Nat.sub_add_cancel hb1]
            have hF := hkF (h a - 1)
            have hlo := hh2 a hb1
            have hxa : a ∈ capSet σ Even (k (h a - 1)) :=
              hxs _ ⟨hDUxs ha2, by simp only [Set.mem_Iio, not_lt]; omega⟩
            exact mem_move_of_mem_capSet ih hNn hsub (Nat.even_iff.2 hn) hxa
          · rw [hD1 i hn] at ha2
            have hb1 := hB1 _ (hDVB a ha2)
            have hNn : i < k (h a - 1) := by have := hk2 (h a - 1); omega
            have hkk : k (h a) = k (h a - 1 + 1) := by rw [Nat.sub_add_cancel hb1]
            have hG := hkG (h a - 1)
            have hlo := hh2 a hb1
            have hya : a ∈ capSet σ Odd (k (h a - 1)) :=
              hys _ ⟨hDVys ha2, by simp only [Set.mem_Iio, not_lt]; omega⟩
            exact mem_move_of_mem_capSet ih hNn hsub (Nat.odd_iff.2 hn) hya
    have hDL : composedDeathLegal (genRun σ d) := fun i => hlegal (i + 1) i (Nat.lt_succ_self i)
    obtain ⟨-, hnw⟩ := hσ _ (follows_genRun σ d) hDL
    apply hnw
    refine ⟨Filter.mem_of_superset hDU ?_, Filter.mem_of_superset hDV ?_⟩
    · intro a ha
      simp only [Set.mem_iUnion]
      refine ⟨2 * h a, even_two_mul _, ?_⟩
      show a ∈ (↑(d (2 * h a)) : Set ℕ)
      rw [Finset.mem_coe, hd, hD0 _ (by omega)]
      exact ⟨by omega, ha⟩
    · intro a ha
      simp only [Set.mem_iUnion]
      refine ⟨2 * h a + 1, odd_two_mul_add_one _, ?_⟩
      show a ∈ (↑(d (2 * h a + 1)) : Set ℕ)
      rw [Finset.mem_coe, hd, hD1 _ (by omega)]
      exact ⟨by omega, ha⟩

end Halbeisen

end I11_28

section S_p_points_are_remainder_p_points

/-!
## Halbeisen 11.S.p_points_are_remainder_p_points: the P-ultrafilters are the P-points of the space `βω ∖ ω`

The item says that the ultrafilters which the chapter calls P-points are exactly the P-points of the
topological space `βω ∖ ω` of Chapter 10. A point of that space is a free ultrafilter on `ω`, so the statement
compares the glossary predicate `IsPPointUltrafilter` on a free ultrafilter `U` with the glossary predicate
`IsPPointOfSpace` applied to the point `U` of `BetaOmegaRemainder`. The topology is the glossary instance on
`BetaOmegaRemainder`.

The hypothesis that `U` is free is not an addition: it is the book's standing convention for ultrafilters
(`IsFreeUltrafilter`, which `IsPPointUltrafilter` already contains), and it is needed to form the point of the
space. The statement is an equivalence, as the book's "are in fact" asserts.

The book omits the proof as obvious. Here it is spelled out in two directions.

* From the P-point property of `U` to a point being a P-point of the space: given countably many open
  neighbourhoods of `U`, each contains a basic set `A^*` around `U`; the countably many sets `A` lie in `U`,
  and a P-point gives a set `z` in `U` almost contained in each of them. The basic set `z^*` then lies inside
  every neighbourhood.
* From the topological property back to the P-ultrafilter property: given an indexed partition with no piece in
  `U`, the complements of the pieces form countably many neighbourhoods of `U`; a basic neighbourhood inside
  their intersection yields a member of `U` meeting each piece in a finite set.

The auxiliary constructions are the decreasing finite intersections of the given sets and a partition built
from them, together with a free ultrafilter containing any given infinite set.
-/

namespace Halbeisen

/-- The finite intersections `f 0 ∩ ⋯ ∩ f n` of a sequence of sets, defined by recursion on `n`. -/
private def interUpTo (f : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => f 0
  | n + 1 => interUpTo f n ∩ f (n + 1)

/-- The pieces of an indexed partition built from a sequence `f`: the first piece is the complement of the
first finite intersection together with the intersection of all of them, and the piece with index `n + 1` is
the set of points lying in the `n`-th finite intersection but not in the next one. -/
private def pieceOf (f : ℕ → Set ℕ) : ℕ → Set ℕ
  | 0 => (interUpTo f 0)ᶜ ∪ ⋂ n, interUpTo f n
  | n + 1 => interUpTo f n \ interUpTo f (n + 1)

private theorem interUpTo_subset (f : ℕ → Set ℕ) (n : ℕ) : interUpTo f n ⊆ f n := by
  cases n with
  | zero => exact subset_rfl
  | succ n => exact Set.inter_subset_right

private theorem interUpTo_anti (f : ℕ → Set ℕ) {m n : ℕ} (h : m ≤ n) :
    interUpTo f n ⊆ interUpTo f m := by
  induction n, h using Nat.le_induction with
  | base => exact subset_rfl
  | succ k _ ih => exact Set.inter_subset_left.trans ih

private theorem interUpTo_mem (f : ℕ → Set ℕ) (U : Ultrafilter ℕ) (hf : ∀ n, f n ∈ (U : Filter ℕ))
    (n : ℕ) : interUpTo f n ∈ (U : Filter ℕ) := by
  induction n with
  | zero => exact hf 0
  | succ n ih => exact Filter.inter_mem ih (hf (n + 1))

private theorem pieceOf_cover (f : ℕ → Set ℕ) (n y : ℕ) (hy : y ∉ interUpTo f n) :
    ∃ i ≤ n, y ∈ pieceOf f i := by
  induction n with
  | zero => exact ⟨0, le_rfl, Or.inl hy⟩
  | succ n ih =>
    by_cases hyn : y ∈ interUpTo f n
    · exact ⟨n + 1, le_rfl, ⟨hyn, hy⟩⟩
    · obtain ⟨i, hi, hmem⟩ := ih hyn
      exact ⟨i, hi.trans (Nat.le_succ n), hmem⟩

private theorem pieceOf_iUnion (f : ℕ → Set ℕ) : (⋃ n, pieceOf f n) = Set.univ := by
  apply Set.eq_univ_of_forall
  intro y
  by_cases hy : y ∈ ⋂ n, interUpTo f n
  · exact Set.mem_iUnion.2 ⟨0, Or.inr hy⟩
  · simp only [Set.mem_iInter, not_forall] at hy
    obtain ⟨n, hn⟩ := hy
    obtain ⟨i, _, hi⟩ := pieceOf_cover f n y hn
    exact Set.mem_iUnion.2 ⟨i, hi⟩

private theorem pieceOf_zero_disjoint (f : ℕ → Set ℕ) (j : ℕ) :
    pieceOf f 0 ∩ pieceOf f (j + 1) = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  rintro y ⟨hy0 | hyL, hyj, hyj1⟩
  · exact hy0 (interUpTo_anti f (Nat.zero_le j) hyj)
  · exact hyj1 (Set.mem_iInter.1 hyL (j + 1))

private theorem pieceOf_succ_disjoint (f : ℕ → Set ℕ) {k j : ℕ} (hkj : k < j) :
    pieceOf f (k + 1) ∩ pieceOf f (j + 1) = ∅ := by
  apply Set.eq_empty_of_forall_notMem
  rintro y ⟨⟨hyk, hyk1⟩, hyj, _⟩
  exact hyk1 (interUpTo_anti f (Nat.succ_le_of_lt hkj) hyj)

private theorem pieceOf_disjoint (f : ℕ → Set ℕ) {m n : ℕ} (h : m ≠ n) :
    pieceOf f m ∩ pieceOf f n = ∅ := by
  rcases Nat.lt_trichotomy m n with hmn | rfl | hnm
  · cases m with
    | zero =>
      obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
      exact pieceOf_zero_disjoint f j
    | succ k =>
      obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
      exact pieceOf_succ_disjoint f (by omega)
  · exact absurd rfl h
  · rw [Set.inter_comm]
    cases n with
    | zero =>
      obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
      exact pieceOf_zero_disjoint f j
    | succ k =>
      obtain ⟨j, rfl⟩ : ∃ j, m = j + 1 := ⟨m - 1, by omega⟩
      exact pieceOf_succ_disjoint f (by omega)

private theorem pieceOf_isIndexedPartition (f : ℕ → Set ℕ) : IsIndexedPartition (pieceOf f) := by
  unfold IsIndexedPartition
  exact ⟨pieceOf_iUnion f, fun _ _ h => pieceOf_disjoint f h⟩

/-- A P-ultrafilter `U` almost contains each member of a sequence of members of `U` by a single member of
`U`: there is `z ∈ U` with `z ∖ f n` finite for every `n`. -/
private theorem exists_pseudo_subset (U : Ultrafilter ℕ) (hP : IsPPointUltrafilter U) (f : ℕ → Set ℕ)
    (hf : ∀ n, f n ∈ (U : Filter ℕ)) :
    ∃ z ∈ (U : Filter ℕ), ∀ n, (z \ f n).Finite := by
  have hmem : ∀ n, interUpTo f n ∈ (U : Filter ℕ) := interUpTo_mem f U hf
  rcases hP.2 (pieceOf f) (pieceOf_isIndexedPartition f) with ⟨n, hn, _⟩ | ⟨x, hx, hfin⟩
  · cases n with
    | zero =>
      have h2 : pieceOf f 0 ∩ interUpTo f 0 = ⋂ n, interUpTo f n := by
        ext y
        constructor
        · rintro ⟨hy0 | hyL, hyB⟩
          · exact absurd hyB hy0
          · exact hyL
        · intro hyL
          exact ⟨Or.inr hyL, Set.mem_iInter.1 hyL 0⟩
      refine ⟨⋂ n, interUpTo f n, ?_, fun k => ?_⟩
      · rw [← h2]
        exact Filter.inter_mem hn (hmem 0)
      · exact Set.Finite.subset Set.finite_empty
          (fun y hy => (hy.2 (interUpTo_subset f k (Set.mem_iInter.1 hy.1 k))).elim)
    | succ m =>
      exfalso
      have h : pieceOf f (m + 1) ∩ interUpTo f (m + 1) = ∅ := Set.sdiff_inter_self
      have h' := Filter.inter_mem hn (hmem (m + 1))
      rw [h] at h'
      exact (Ultrafilter.empty_notMem (f := U)) h'
  · refine ⟨x, hx, fun n => ?_⟩
    refine Set.Finite.subset ((Set.finite_Iic n).biUnion (fun i _ => hfin i)) ?_
    intro y hy
    have hyB : y ∉ interUpTo f n := fun h => hy.2 (interUpTo_subset f n h)
    obtain ⟨i, hi, hmem'⟩ := pieceOf_cover f n y hyB
    exact Set.mem_biUnion (Set.mem_Iic.2 hi) ⟨hy.1, hmem'⟩

/-- Every neighbourhood of a point of `βω ∖ ω` contains a basic set `A^*` around that point. -/
private theorem exists_basic_subset {v : Set BetaOmegaRemainder} (hv : IsOpen v) :
    ∀ W ∈ v, ∃ A : Set ℕ, A ∈ (W.1 : Filter ℕ) ∧ remainderBasicOpen A ⊆ v := by
  have hv' : TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) v := hv
  clear hv
  induction hv' with
  | basic s hs =>
    obtain ⟨A, rfl⟩ := hs
    intro W hW
    exact ⟨A, hW, subset_rfl⟩
  | univ =>
    intro W _
    exact ⟨Set.univ, Filter.univ_mem, fun _ _ => trivial⟩
  | inter s t _ _ ihs iht =>
    intro W hW
    obtain ⟨A, hA, hAs⟩ := ihs W hW.1
    obtain ⟨B, hB, hBt⟩ := iht W hW.2
    refine ⟨A ∩ B, Filter.inter_mem hA hB, ?_⟩
    intro X hX
    have hX' : A ∩ B ∈ (X.1 : Filter ℕ) := hX
    exact ⟨hAs (Filter.mem_of_superset hX' Set.inter_subset_left),
      hBt (Filter.mem_of_superset hX' Set.inter_subset_right)⟩
  | sUnion S _ ih =>
    intro W hW
    obtain ⟨s, hsS, hWs⟩ := Set.mem_sUnion.1 hW
    obtain ⟨A, hA, hAs⟩ := ih s hsS W hWs
    exact ⟨A, hA, hAs.trans (Set.subset_sUnion_of_mem hsS)⟩

/-- If a member `z` of a point's ultrafilter almost contains `A` in the sense that `z ∖ A` is finite, then
`A` lies in that ultrafilter too, because the ultrafilter is free. -/
private theorem mem_of_diff_finite {W : BetaOmegaRemainder} {z A : Set ℕ} (hzA : (z \ A).Finite)
    (hz : z ∈ (W.1 : Filter ℕ)) : A ∈ (W.1 : Filter ℕ) := by
  by_contra hA
  have hc : Aᶜ ∈ (W.1 : Filter ℕ) := Ultrafilter.compl_mem_iff_notMem.2 hA
  have hzc : z ∩ Aᶜ ∈ (W.1 : Filter ℕ) := Filter.inter_mem hz hc
  have hinf := (nonprincipal_iff_members_infinite W.1).1 W.2 _ hzc
  exact hinf (by rw [← Set.sdiff_eq]; exact hzA)

/-- Every infinite set lies in a free ultrafilter. -/
private theorem exists_free_ultrafilter_mem {B : Set ℕ} (hB : B.Infinite) :
    ∃ V : Ultrafilter ℕ, (V : Filter ℕ) ≤ Filter.cofinite ∧ B ∈ (V : Filter ℕ) := by
  have hne : (Filter.cofinite ⊓ Filter.principal B).NeBot := by
    rw [Filter.inf_principal_neBot_iff]
    intro s hs
    obtain ⟨x, hx⟩ := (hB.sdiff (Filter.mem_cofinite.1 hs)).nonempty
    exact ⟨x, not_not.1 hx.2, hx.1⟩
  obtain ⟨V, hV⟩ := Ultrafilter.exists_le (Filter.cofinite ⊓ Filter.principal B)
  exact ⟨V, hV.trans inf_le_left, hV (Filter.mem_inf_of_right (Filter.mem_principal_self B))⟩

/-- The topology of the statement's point space is the glossary topology of `βω ∖ ω`: the statement
elaborates the space with the subspace topology from Mathlib's `Ultrafilter ℕ`, which the bridge theorem
identifies with the glossary instance. -/
private theorem isOpen_eq (v : Set BetaOmegaRemainder) :
    @IsOpen BetaOmegaRemainder
        (TopologicalSpace.induced (Subtype.val : BetaOmegaRemainder → Ultrafilter ℕ) Ultrafilter.topologicalSpace)
        v ↔ IsOpen v :=
  (Iff.of_eq (congrArg (fun t : TopologicalSpace BetaOmegaRemainder => @IsOpen BetaOmegaRemainder t v)
    betaOmegaRemainder_topology_eq_induced)).symm

private theorem direction_mp (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) (hP : IsPPointUltrafilter U) :
    IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder) := by
  unfold IsPPointOfSpace
  intro V hVc hVo
  have h1 : ∀ v ∈ V, ∃ A : Set ℕ, A ∈ (U : Filter ℕ) ∧ remainderBasicOpen A ⊆ v := by
    intro v hv
    exact exists_basic_subset ((isOpen_eq v).1 (hVo v hv).1) _ (hVo v hv).2
  choose! g hg using h1
  have hT : (insert Set.univ (g '' V)).Countable := (hVc.image g).insert _
  obtain ⟨f, hf⟩ := hT.exists_eq_range (Set.insert_nonempty _ _)
  have hfU : ∀ n, f n ∈ (U : Filter ℕ) := by
    intro n
    have hfn : f n ∈ insert Set.univ (g '' V) := by
      rw [hf]
      exact ⟨n, rfl⟩
    rcases hfn with h | ⟨v, hv, hgv⟩
    · rw [h]
      exact Filter.univ_mem
    · rw [← hgv]
      exact (hg v hv).1
  obtain ⟨z, hz, hzf⟩ := exists_pseudo_subset U hP f hfU
  refine ⟨remainderBasicOpen z,
    (isOpen_eq _).2 (TopologicalSpace.GenerateOpen.basic (remainderBasicOpen z) (Set.mem_range_self z) :
      TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) _), hz, ?_⟩
  apply Set.subset_sInter
  intro v hv
  have hgT : g v ∈ insert Set.univ (g '' V) := Set.mem_insert_of_mem _ ⟨v, hv, rfl⟩
  rw [hf] at hgT
  obtain ⟨n, hn⟩ := hgT
  refine Set.Subset.trans ?_ (hg v hv).2
  intro W hW
  rw [← hn]
  exact mem_of_diff_finite (hzf n) hW

private theorem direction_mpr (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U)
    (hS : IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder)) : IsPPointUltrafilter U := by
  unfold IsPPointUltrafilter
  refine ⟨hU, fun u hu => ?_⟩
  by_cases hex : ∃ n, u n ∈ U
  · obtain ⟨n, hn⟩ := hex
    refine Or.inl ⟨n, hn, fun m hm => ?_⟩
    by_contra hne
    have h0 : u m ∩ u n ∈ (U : Filter ℕ) := Filter.inter_mem hm hn
    rw [hu.2 m n hne] at h0
    exact (Ultrafilter.empty_notMem (f := U)) h0
  · right
    simp only [not_exists] at hex
    have hcompl : ∀ n, (u n)ᶜ ∈ (U : Filter ℕ) := fun n => Ultrafilter.compl_mem_iff_notMem.2 (hex n)
    unfold IsPPointOfSpace at hS
    have hopen : ∀ v ∈ Set.range (fun n => remainderBasicOpen ((u n)ᶜ)), IsOpen v := by
      rintro v ⟨n, rfl⟩
      exact (TopologicalSpace.GenerateOpen.basic (remainderBasicOpen ((u n)ᶜ))
        (Set.mem_range_self ((u n)ᶜ)) : TopologicalSpace.GenerateOpen (Set.range remainderBasicOpen) _)
    have hmemv : ∀ v ∈ Set.range (fun n => remainderBasicOpen ((u n)ᶜ)),
        (⟨U, hU.2⟩ : BetaOmegaRemainder) ∈ v := by
      rintro v ⟨n, rfl⟩
      exact hcompl n
    obtain ⟨W, hWo, hpW, hWsub⟩ := hS (Set.range fun n => remainderBasicOpen ((u n)ᶜ))
      (Set.countable_range _) (fun v hv => ⟨(isOpen_eq v).2 (hopen v hv), hmemv v hv⟩)
    obtain ⟨A, hA, hAW⟩ := exists_basic_subset ((isOpen_eq W).1 hWo) _ hpW
    refine ⟨A, hA, fun n => ?_⟩
    by_contra hinf
    obtain ⟨V', hV'cof, hBV'⟩ := exists_free_ultrafilter_mem (B := A ∩ u n) hinf
    have hAV' : A ∈ (V' : Filter ℕ) := Filter.mem_of_superset hBV' Set.inter_subset_left
    have hunV' : u n ∈ (V' : Filter ℕ) := Filter.mem_of_superset hBV' Set.inter_subset_right
    have hq1 : (⟨V', hV'cof⟩ : BetaOmegaRemainder) ∈ remainderBasicOpen A := hAV'
    have hq2 := Set.mem_sInter.1 (hWsub (hAW hq1)) (remainderBasicOpen ((u n)ᶜ)) ⟨n, rfl⟩
    have hq2' : (u n)ᶜ ∈ (V' : Filter ℕ) := hq2
    have h3 : (u n)ᶜ ∩ u n ∈ (V' : Filter ℕ) := Filter.inter_mem hq2' hunV'
    rw [Set.compl_inter_self] at h3
    exact (Ultrafilter.empty_notMem (f := V')) h3

/-- Halbeisen 11.S.p_points_are_remainder_p_points. For a free ultrafilter `U` on `ω`, `U` is a P-point in the
sense of the chapter exactly when the corresponding point of `βω ∖ ω` is a P-point of that topological space. -/
theorem isPPointUltrafilter_iff_isPPointOfSpace (U : Ultrafilter ℕ) (hU : IsFreeUltrafilter U) :
    IsPPointUltrafilter U ↔ IsPPointOfSpace (⟨U, hU.2⟩ : BetaOmegaRemainder) :=
  ⟨fun hP => direction_mp U hU hP, fun hS => direction_mpr U hU hS⟩

end Halbeisen

end S_p_points_are_remainder_p_points

section S_p_points_exist_under_ch

/-!
## Halbeisen 11.S.p_points_exist_under_ch: P-points exist under the continuum hypothesis

The item is a remark that the existence of P-points on `ω` follows from the continuum hypothesis. The
book obtains it through its Theorem 11.15; this file instead gives a direct construction under the
hypothesis, which needs neither that theorem nor the dominating number. The single claim is stated as one
theorem, with the glossary's `CH` as its hypothesis and the glossary's `IsPPointUltrafilter` for the
P-point notion. No hypothesis is added to the book's statement.

The construction. Under the continuum hypothesis the indexed partitions of `ω` can be listed in a sequence of
length `ω₁`. Along the sequence we build infinite sets `A_α`, each almost contained in every earlier one. At a
stage `α` we first choose an infinite pseudo-intersection `P` of the earlier sets; such a `P` exists because
there are only countably many earlier stages, and a countable family of infinite sets whose finite
intersections are infinite has an infinite pseudo-intersection (a diagonal argument). We then let `A_α` be
either the part of `P` inside one piece of the partition handled at `α`, when some piece meets `P` infinitely,
or `P` itself otherwise. In either case `A_α` either lies inside a piece or meets every piece finitely. The
sets `A_α` generate a free filter, which extends to a free ultrafilter `U`, and `U` is a P-point: each
partition is handled at some stage, and that stage gives a member of `U` lying in one piece, or a member
of `U` meeting every piece finitely.

The historical attributions in the item (to Ketonen for the route through Theorem 11.15, and to Rudin for the
result under the continuum hypothesis) and the cross-reference to a later proposition are not formalized,
since they are attributions rather than mathematical claims, and so are not recorded in the Lean statement. Nothing of the item is deferred.
-/

namespace Halbeisen

open Set
open scoped Cardinal
open Classical

/-! ### Auxiliary material

Everything below is private. The construction uses the ordinal `ω₁` (the initial ordinal of `ℵ₁`) as its
index set. -/

/-- The first uncountable initial ordinal, the index set of the construction. -/
private noncomputable abbrev ppOmega1 : Ordinal.{0} := (Cardinal.aleph.{0} 1).ord

/-- A diagonal pseudo-intersection: if every sequence of finite intersections of the sets `s i`, taken over the
first `k + 1` indices, is infinite, then some infinite set is almost contained in every `s n`. The set is the range
of a sequence `b` with `b k` in the intersection of the first `k + 1` sets and `b k ≥ k`. -/
private lemma pp_diag (s : ℕ → Set ℕ) (hs : ∀ k : ℕ, (⋂ i ∈ Finset.range (k + 1), s i).Infinite) :
    ∃ x : Set ℕ, x.Infinite ∧ ∀ n, (x \ s n).Finite := by
  have hpick : ∀ k : ℕ, ∃ b, b ∈ (⋂ i ∈ Finset.range (k + 1), s i) ∧ k < b := fun k =>
    (hs k).exists_gt k
  choose b hbmem hbk using hpick
  refine ⟨Set.range b, ?_, ?_⟩
  · refine Set.infinite_of_forall_exists_gt fun a => ⟨b a, ⟨a, rfl⟩, ?_⟩
    have := hbk a
    omega
  · intro n
    refine ((Set.finite_Iio n).image b).subset ?_
    rintro y ⟨⟨k, rfl⟩, hk⟩
    refine ⟨k, ?_, rfl⟩
    by_contra hkn
    have hkn' : n ≤ k := by simpa using hkn
    exact hk (Set.mem_iInter₂.1 (hbmem k) n (Finset.mem_range.2 (by omega)))

/-- If `s` is infinite and each `s \ F i` is finite for `i` in a finite set `T`, then the intersection of the
`F i` over `T` is infinite. -/
private lemma pp_inf_biInter {F : ℕ → Set ℕ} {s : Set ℕ} (hs : s.Infinite) (T : Finset ℕ)
    (h : ∀ i ∈ T, (s \ F i).Finite) : (⋂ i ∈ T, F i).Infinite := by
  intro hfin
  apply hs
  refine (hfin.union (Set.Finite.biUnion T.finite_toSet fun i hi => h i hi)).subset ?_
  intro y hy
  by_cases hall : ∀ i ∈ T, y ∈ F i
  · exact Or.inl (Set.mem_iInter₂.2 fun i hi => hall i hi)
  · push Not at hall
    obtain ⟨i, hi, hyi⟩ := hall
    exact Or.inr (Set.mem_biUnion hi ⟨hy, hyi⟩)

/-- Almost inclusion is transitive. -/
private lemma pp_almost_trans {x y z : Set ℕ} (h1 : (x \ y).Finite) (h2 : (y \ z).Finite) :
    (x \ z).Finite := by
  refine (h1.union h2).subset ?_
  rintro a ⟨ha, haz⟩
  by_cases hay : a ∈ y
  · exact Or.inr ⟨hay, haz⟩
  · exact Or.inl ⟨ha, hay⟩

/-- The dichotomy step. Given an infinite set `P` and a family `u` of pieces, either some piece meets `P` in an
infinite set, and then we keep that intersection (it lies inside the piece), or every piece meets `P` finitely
and we keep `P`. -/
private noncomputable def ppDichot (P : Set ℕ) (u : ℕ → Set ℕ) : Set ℕ :=
  if h : ∃ n, (P ∩ u n).Infinite then P ∩ u (Classical.choose h) else P

private lemma ppDichot_spec (P : Set ℕ) (u : ℕ → Set ℕ) (hP : P.Infinite) :
    (ppDichot P u).Infinite ∧ ppDichot P u ⊆ P ∧
      ((∃ n, ppDichot P u ⊆ u n) ∨ ∀ n, (ppDichot P u ∩ u n).Finite) := by
  unfold ppDichot
  split_ifs with h
  · exact ⟨Classical.choose_spec h, fun x hx => hx.1,
      Or.inl ⟨Classical.choose h, fun x hx => hx.2⟩⟩
  · push Not at h
    exact ⟨hP, subset_rfl, Or.inr fun n => h n⟩

/-- The sets which a pseudo-intersection at stage `α` must almost contain. -/
private def ppPset (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ) : Set (Set ℕ) :=
  {P | P.Infinite ∧ ∀ β (h : β < α), (P \ ih β h).Finite}

/-- A chosen member of `ppPset α ih` when one exists, and `univ` otherwise. -/
private noncomputable def ppPick (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ) : Set ℕ :=
  if hP : ∃ P, P ∈ ppPset α ih then Classical.choose hP else univ

private lemma ppPick_mem (α : Ordinal.{0}) (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ)
    (h : ∃ P, P ∈ ppPset α ih) : ppPick α ih ∈ ppPset α ih := by
  unfold ppPick
  split_ifs
  exact Classical.choose_spec h

/-- The index set `Iio α` is countable for `α < ω₁`. -/
private lemma pp_countable_Iio {α : Ordinal.{0}} (hα : α < ppOmega1) : Countable (Set.Iio α) := by
  have h1 : α.card < Cardinal.aleph.{0} 1 := Cardinal.lt_ord.1 hα
  have h2 : α.card ≤ Cardinal.aleph0 := Cardinal.lt_aleph_one_iff.1 h1
  have h3 : #(Set.Iio α) ≤ Cardinal.aleph0 := by
    rw [Ordinal.cardinalMk_Iio]
    calc Cardinal.lift.{1} α.card ≤ Cardinal.lift.{1} Cardinal.aleph0 := Cardinal.lift_le.2 h2
      _ = Cardinal.aleph0 := Cardinal.lift_aleph0
  exact Cardinal.mk_le_aleph0_iff.1 h3

/-- The pseudo-intersection lemma for a countable stage: if the earlier sets form a family in which every
pair is almost nested and each is infinite, then there is an infinite set almost contained in all of them. -/
private lemma pp_pset_nonempty (α : Ordinal.{0}) (hα : α < ppOmega1)
    (ih : ∀ β : Ordinal.{0}, β < α → Set ℕ)
    (hinf : ∀ β (h : β < α), (ih β h).Infinite)
    (hchain : ∀ β γ (hβ : β < α) (hγ : γ < α), β ≤ γ → (ih γ hγ \ ih β hβ).Finite) :
    ∃ P, P ∈ ppPset α ih := by
  by_cases hne : Nonempty (Set.Iio α)
  · have := pp_countable_Iio hα
    obtain ⟨g, hg⟩ := exists_surjective_nat (Set.Iio α)
    have hlt : ∀ k, (g k).1 < α := fun k => Set.mem_Iio.1 (g k).2
    have hdiag : ∀ k : ℕ, (⋂ i ∈ Finset.range (k + 1), ih (g i).1 (hlt i)).Infinite := by
      intro k
      obtain ⟨m, _, hmax⟩ :=
        Finset.exists_max_image (Finset.range (k + 1)) (fun i => (g i).1) ⟨0, by simp⟩
      refine pp_inf_biInter (F := fun i => ih (g i).1 (hlt i)) (hinf (g m).1 (hlt m))
        (Finset.range (k + 1)) ?_
      intro i hi
      exact hchain (g i).1 (g m).1 (hlt i) (hlt m) (hmax i hi)
    obtain ⟨x, hxinf, hxs⟩ := pp_diag (fun k => ih (g k).1 (hlt k)) hdiag
    refine ⟨x, hxinf, fun β h => ?_⟩
    obtain ⟨n, hn⟩ := hg ⟨β, Set.mem_Iio.2 h⟩
    have hbeta : (g n).1 = β := congrArg Subtype.val hn
    have h2 : (x \ ih (g n).1 (hlt n)).Finite := hxs n
    subst hbeta
    exact h2
  · exact ⟨univ, Set.infinite_univ, fun β h => (hne ⟨⟨β, Set.mem_Iio.2 h⟩⟩).elim⟩

/-- The sequence of stages. At stage `α` we take the chosen pseudo-intersection of the earlier stages and
split it by the partition `e α`. -/
private noncomputable def ppStage (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) : Set ℕ :=
  WellFounded.fix (C := fun _ => Set ℕ) wellFounded_lt
    (fun β ih => ppDichot (ppPick β ih) (e β)) α

private lemma ppStage_eq (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) :
    ppStage e α = ppDichot (ppPick α (fun β _ => ppStage e β)) (e α) :=
  WellFounded.fix_eq _ _ _

private lemma ppZero : (0 : Ordinal.{0}) < ppOmega1 :=
  Cardinal.lt_ord.2 (by rw [Ordinal.card_zero]; exact Cardinal.aleph_pos 1)

/-- The main invariant: for `α < ω₁` the stage `A_α` is infinite, almost contained in each earlier stage, and
splits the partition `e α` in the dichotomy of the construction. -/
private lemma pp_stage_good (e : Ordinal.{0} → ℕ → Set ℕ) (α : Ordinal.{0}) :
    α < ppOmega1 → (ppStage e α).Infinite ∧
      (∀ β, β < α → (ppStage e α \ ppStage e β).Finite) ∧
      ((∃ n, ppStage e α ⊆ e α n) ∨ ∀ n, (ppStage e α ∩ e α n).Finite) := by
  induction α using WellFoundedLT.induction with
  | ind α IH =>
    intro hα
    have hIH : ∀ β (h : β < α), (ppStage e β).Infinite ∧
        (∀ γ (h' : γ < β), (ppStage e β \ ppStage e γ).Finite) ∧
        ((∃ n, ppStage e β ⊆ e β n) ∨ ∀ n, (ppStage e β ∩ e β n).Finite) :=
      fun β h => IH β h (lt_trans h hα)
    have hinf : ∀ β (h : β < α), (ppStage e β).Infinite := fun β h => (hIH β h).1
    have hchain : ∀ β γ (hβ : β < α) (hγ : γ < α), β ≤ γ →
        (ppStage e γ \ ppStage e β).Finite := by
      intro β γ hβ hγ hle
      rcases eq_or_lt_of_le hle with rfl | hlt
      · simp
      · exact (hIH γ hγ).2.1 β hlt
    have hex : ∃ P, P ∈ ppPset α (fun β _ => ppStage e β) :=
      pp_pset_nonempty α hα (fun β _ => ppStage e β) hinf hchain
    have hmem := ppPick_mem α (fun β _ => ppStage e β) hex
    obtain ⟨hPinf, hPfin⟩ := hmem
    have hdich := ppDichot_spec _ (e α) hPinf
    rw [ppStage_eq e α]
    refine ⟨hdich.1, fun β h => ?_, hdich.2.2⟩
    exact (hPfin β h).subset (Set.sdiff_subset_sdiff_left hdich.2.1)

/-- Almost inclusion of later stages in earlier ones, for stages below `ω₁`. -/
private lemma pp_almost_le (e : Ordinal.{0} → ℕ → Set ℕ) (α γ : Ordinal.{0}) (hγ : γ < ppOmega1)
    (hle : α ≤ γ) : (ppStage e γ \ ppStage e α).Finite := by
  rcases eq_or_lt_of_le hle with rfl | hlt
  · simp
  · exact (pp_stage_good e γ hγ).2.1 α hlt

/-- The filter generated by the stages: the sets almost containing some stage. -/
private noncomputable def ppFilter (e : Ordinal.{0} → ℕ → Set ℕ) : Filter ℕ where
  sets := {x | ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ x).Finite}
  univ_sets := by
    show ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ univ).Finite
    exact ⟨0, ppZero, by simp⟩
  sets_of_superset := by
    rintro x y ⟨α, hα, hfin⟩ hxy
    show ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ y).Finite
    exact ⟨α, hα, hfin.subset (Set.sdiff_subset_sdiff_right hxy)⟩
  inter_sets := by
    rintro x y ⟨α, hα, hx⟩ ⟨β, hβ, hy⟩
    show ∃ γ : Ordinal.{0}, γ < ppOmega1 ∧ (ppStage e γ \ (x ∩ y)).Finite
    have hγ : max α β < ppOmega1 := max_lt hα hβ
    have hx' : (ppStage e (max α β) \ x).Finite :=
      pp_almost_trans (pp_almost_le e α (max α β) hγ (le_max_left _ _)) hx
    have hy' : (ppStage e (max α β) \ y).Finite :=
      pp_almost_trans (pp_almost_le e β (max α β) hγ (le_max_right _ _)) hy
    refine ⟨max α β, hγ, (hx'.union hy').subset ?_⟩
    rintro z ⟨hz, hzxy⟩
    by_cases hzx : z ∈ x
    · exact Or.inr ⟨hz, fun hzy => hzxy ⟨hzx, hzy⟩⟩
    · exact Or.inl ⟨hz, hzx⟩

private lemma mem_ppFilter (e : Ordinal.{0} → ℕ → Set ℕ) (x : Set ℕ) :
    x ∈ ppFilter e ↔ ∃ α : Ordinal.{0}, α < ppOmega1 ∧ (ppStage e α \ x).Finite :=
  Iff.rfl

private lemma ppFilter_ne_bot (e : Ordinal.{0} → ℕ → Set ℕ) : ppFilter e ≠ ⊥ := by
  intro h
  have h0 : (∅ : Set ℕ) ∈ ppFilter e := by
    rw [h]
    exact Filter.mem_bot
  obtain ⟨α, hα, hfin⟩ := (mem_ppFilter e ∅).1 h0
  rw [Set.sdiff_empty] at hfin
  exact (pp_stage_good e α hα).1 hfin

/-- An enumeration of all indexed partitions of `ω` by the ordinals below `ω₁`, under the continuum
hypothesis. -/
private lemma pp_enum (hCH : CH) :
    ∃ e : Ordinal.{0} → ℕ → Set ℕ, ∀ u : ℕ → Set ℕ, IsIndexedPartition u →
      ∃ α : Ordinal.{0}, α < ppOmega1 ∧ e α = u := by
  let S : Set (ℕ → Set ℕ) := {u | IsIndexedPartition u}
  have hS : #S ≤ Cardinal.aleph.{0} 1 := by
    have h1 : #S ≤ #(ℕ → Set ℕ) := Cardinal.mk_subtype_le _
    have h2 : #(ℕ → Set ℕ) = 𝔠 := by
      rw [← Cardinal.power_def, Cardinal.mk_set_nat, Cardinal.mk_nat,
        Cardinal.continuum_power_aleph0]
    exact h1.trans (h2.trans hCH.symm).le
  have hmk : #(Set.Iio ppOmega1) = Cardinal.lift.{1} (Cardinal.aleph.{0} 1) := by
    rw [Ordinal.cardinalMk_Iio, ppOmega1, Cardinal.card_ord]
  have hlift : Cardinal.lift.{1} #S ≤ #(Set.Iio ppOmega1) := by
    rw [hmk]
    exact Cardinal.lift_le.2 hS
  have hlift2 : Cardinal.lift.{1} #S ≤ Cardinal.lift.{0} #(Set.Iio ppOmega1) := by
    rw [Cardinal.lift_id'.{0, 1} (#(Set.Iio ppOmega1))]
    exact hlift
  obtain ⟨g⟩ : Nonempty (S ↪ Set.Iio ppOmega1) := Cardinal.lift_mk_le'.{0, 1}.1 hlift2
  have hu0 : IsIndexedPartition (fun n : ℕ => ({n} : Set ℕ)) := by
    refine ⟨?_, fun m n hne => ?_⟩
    · ext x
      simp
    · exact Set.disjoint_iff_inter_eq_empty.1 (Set.disjoint_singleton.2 hne)
  have : Nonempty S := ⟨⟨fun n => {n}, hu0⟩⟩
  let g' : S → Ordinal.{0} := fun u => (g u).1
  have hg' : Function.Injective g' := fun a b h => g.injective (Subtype.ext h)
  refine ⟨fun α => (Function.invFun g' α).1, fun u hu => ⟨(g ⟨u, hu⟩).1, Set.mem_Iio.1 (g ⟨u, hu⟩).2, ?_⟩⟩
  have hinv := Function.leftInverse_invFun hg' ⟨u, hu⟩
  exact congrArg Subtype.val hinv

/-- Halbeisen 11.S.p_points_exist_under_ch. Under the continuum hypothesis there is a P-point on `ω`. -/
theorem exists_isPPointUltrafilter_of_CH : CH → ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U := by
  intro hCH
  obtain ⟨e, he⟩ := pp_enum hCH
  have : (ppFilter e).NeBot := Filter.neBot_iff.2 (ppFilter_ne_bot e)
  let U : Ultrafilter ℕ := Ultrafilter.of (ppFilter e)
  have hU : ∀ x ∈ ppFilter e, x ∈ (U : Filter ℕ) := fun x hx =>
    Filter.le_def.1 (Ultrafilter.of_le (ppFilter e)) x hx
  have hcof : ∀ s : Set ℕ, sᶜ.Finite → s ∈ (U : Filter ℕ) := by
    intro s hs
    refine hU s ((mem_ppFilter e s).2 ⟨0, ppZero, hs.subset ?_⟩)
    intro z hz
    exact hz.2
  have hFU : IsFreeUltrafilter U := by
    refine (isFreeFilter_iff (U : Filter ℕ)).2 ⟨fun x hx hfin => ?_, hcof⟩
    have hxc : xᶜ ∈ (U : Filter ℕ) := hcof xᶜ (by rw [compl_compl]; exact hfin)
    have hempty := Filter.inter_mem hx hxc
    rw [Set.inter_compl_self] at hempty
    exact Filter.empty_notMem (U : Filter ℕ) hempty
  refine ⟨U, hFU, fun u hu => ?_⟩
  obtain ⟨α, hα, hαu⟩ := he u hu
  have hdisj := (pp_stage_good e α hα).2.2
  rw [hαu] at hdisj
  have hmemα : ppStage e α ∈ (U : Filter ℕ) :=
    hU _ ((mem_ppFilter e _).2 ⟨α, hα, by simp⟩)
  rcases hdisj with ⟨n0, hsub⟩ | hfin
  · left
    have hn0 : u n0 ∈ (U : Filter ℕ) := Filter.mem_of_superset hmemα hsub
    refine ⟨n0, hn0, fun m hm => ?_⟩
    by_contra hne
    have hinter := Filter.inter_mem hm hn0
    rw [hu.2 m n0 hne] at hinter
    exact Filter.empty_notMem (U : Filter ℕ) hinter
  · right
    exact ⟨ppStage e α, hmemα, hfin⟩

end Halbeisen

end S_p_points_exist_under_ch

section RR079

/-!
## Halbeisen, Related Result 79: the existence and number of Ramsey ultrafilters

This file states the claims of Related Result 79 about Ramsey ultrafilters, each as a proposition with no
proof obligation. Ramsey ultrafilters are the glossary notion `IsRamseyUltrafilter`, happy families are
`IsHappyFamily`, the pseudo-intersection number is `pseudoIntersectionNumber`, the tower number is
`towerNumber` (from Related Result 63, imported), isomorphism of ultrafilters is `IsomorphicUltrafilters`, and
Martin's Axiom is the glossary statement `MA` of Chapter 14 (imported).
A family of ultrafilters "contains" a Ramsey ultrafilter when the ultrafilter's members all lie in the family.
The claims included are: under CH, each happy family includes a Ramsey ultrafilter; under CH, Ramsey
ultrafilters exist; if the pseudo-intersection number is the continuum, Ramsey ultrafilters exist; Martin's
Axiom gives a Ramsey ultrafilter (Booth's theorem); and the two conditions CH and "tower number equals continuum" each yield a
family of two to the power of the continuum Ramsey ultrafilters, no two distinct members of which are isomorphic.

Not stated here: the independence of the existence of Ramsey ultrafilters from ZFC, which is a statement about
models of set theory (a deferred part); and the pointers to Proposition 11.8, Proposition 14.9 and Chapters 22,
26 and 28, which are references to other items rather than claims of this one.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 79 (Booth, Theorem 4.14). Under Martin's Axiom, Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_MA : Prop :=
  MA → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79. Under the continuum hypothesis, every happy family `E` contains a Ramsey
ultrafilter: some Ramsey ultrafilter has all of its members in `E`. -/
def RelatedResult.happy_family_contains_ramsey_ultrafilter_of_CH : Prop :=
  CH → ∀ E : Set (Set ℕ), IsHappyFamily E →
    ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U ∧ ∀ x : Set ℕ, x ∈ U → x ∈ E

/-- Halbeisen, Related Result 79. Under the continuum hypothesis, Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_CH : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79 (Proposition 11.8 of the book). If the pseudo-intersection number equals the
continuum, then Ramsey ultrafilters exist. -/
def RelatedResult.ramsey_ultrafilter_exists_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum.{0} → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 79 (Keisler, under CH). Under the continuum hypothesis there is a family of
Ramsey ultrafilters of cardinality `2 ^ 𝔠` whose distinct members are not isomorphic. -/
def RelatedResult.keisler_CH_two_pow_continuum_pairwise_nonisomorphic_ramsey : Prop :=
  CH → ∃ F : Set (Ultrafilter ℕ), #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
    (∀ U ∈ F, IsRamseyUltrafilter U) ∧
      ∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V

/-- Halbeisen, Related Result 79 (Blass). If the tower number equals the continuum, then there is a family of
Ramsey ultrafilters of cardinality `2 ^ 𝔠` whose distinct members are not isomorphic. -/
def RelatedResult.blass_towerNumber_eq_continuum_two_pow_continuum_pairwise_nonisomorphic_ramsey : Prop :=
  towerNumber = Cardinal.continuum.{0} →
    ∃ F : Set (Ultrafilter ℕ), #F = (2 : Cardinal.{0}) ^ Cardinal.continuum.{0} ∧
      (∀ U ∈ F, IsRamseyUltrafilter U) ∧
      ∀ U ∈ F, ∀ V ∈ F, U ≠ V → ¬ IsomorphicUltrafilters U V

end Halbeisen

end RR079

section RR081

/-!
## Halbeisen, Related Result 81: Weakly Ramsey ultrafilters

This file states two of the claims made by the Related Result: the inclusion of the Ramsey ultrafilters among the
weakly Ramsey ones, and the fact that weakly Ramsey ultrafilters are P-points. Both are stated for the glossary notions `IsRamseyUltrafilter`,
`IsWeaklyRamseyUltrafilter` and `IsPPointUltrafilter`, and neither is proved here. The Related Result also asserts
two separation claims, each consistent with ZFC (a weakly Ramsey ultrafilter that is not Ramsey, and a P-point that
is not weakly Ramsey). Consistency is a claim about models of set theory, so these are not stated in Lean (a
deferred part of the item).
-/

namespace Halbeisen

/-- Halbeisen, Related Result 81. Every Ramsey ultrafilter is weakly Ramsey. -/
def RelatedResult.ramsey_ultrafilter_is_weakly_ramsey : Prop :=
  ∀ U : Ultrafilter ℕ, IsRamseyUltrafilter U → IsWeaklyRamseyUltrafilter U

/-- Halbeisen, Related Result 81. Every weakly Ramsey ultrafilter is a P-point. -/
def RelatedResult.weakly_ramsey_ultrafilter_is_ppoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsWeaklyRamseyUltrafilter U → IsPPointUltrafilter U

end Halbeisen

end RR081

section RR083

/-!
## Halbeisen, Related Result 83: the existence of Q-points

This file records the claims of the Related Result about Q-points and P-points. The first claim says that if the
dominating number is the first uncountable cardinal, then a Q-point exists; the book attributes it to Mathias.
The second says that if the pseudo-intersection number equals the continuum, then Ramsey ultrafilters exist, and
hence P-points and Q-points exist; the book recalls this from its Proposition 11.8. The third says that if P-points
exist but Q-points do not, then the dominating number is strictly larger than the first uncountable cardinal. Each
notion is a glossary notion: the ultrafilters are `Ultrafilter ℕ`, the cardinals are `dominatingNumber` and
`pseudoIntersectionNumber`, and the continuum is `Cardinal.continuum`. Each claim is a Related Result, so it is
stated as a proposition and not proved here.

The Related Result also says that the existence of Q-points is consistent with a dominating number above the first
uncountable cardinal. That is a consistency statement and is recorded as a deferred part, not stated.

No degenerate-case hypothesis is needed and no hypothesis is added.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Halbeisen, Related Result 83. If the dominating number is the first uncountable cardinal, then there is a
Q-point. -/
def RelatedResult.qPoint_of_dominatingNumber_eq_aleph_one : Prop :=
  dominatingNumber = Cardinal.aleph.{0} 1 → ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U

/-- Halbeisen, Related Result 83. If the pseudo-intersection number equals the continuum, then there is a Ramsey
ultrafilter. -/
def RelatedResult.ramsey_ultrafilter_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 83. If the pseudo-intersection number equals the continuum, then there are both a
P-point and a Q-point. -/
def RelatedResult.pPoint_and_qPoint_of_pseudoIntersectionNumber_eq_continuum : Prop :=
  pseudoIntersectionNumber = Cardinal.continuum →
    (∃ U : Ultrafilter ℕ, IsPPointUltrafilter U) ∧ ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U

/-- Halbeisen, Related Result 83. If there is a P-point but no Q-point, then the dominating number is strictly
larger than the first uncountable cardinal. -/
def RelatedResult.aleph_one_lt_dominatingNumber_of_pPoint_and_no_qPoint : Prop :=
  (∃ U : Ultrafilter ℕ, IsPPointUltrafilter U) → (¬ ∃ U : Ultrafilter ℕ, IsQPointUltrafilter U) →
    Cardinal.aleph.{0} 1 < dominatingNumber

end Halbeisen

end RR083

section RR084

/-!
## Halbeisen, Related Result 84: pure Q-points and the dominating number

This file translates the one definite claim of Related Result 84 of Chapter 11. The book defines a pure
Q-point as a Q-point that is not a P-point; the glossary has this notion as `IsPureQPointUltrafilter`,
which includes freeness, so the free-ultrafilter condition of the book is carried by the glossary. The
claim is that the dominating number equal to `ℵ₁` yields a pure Q-point. The book attributes it to a
related result of Chapter 22, so it is stated and not proved here. The remaining material in the entry
is a motivating question, a pointer to Proposition 11.26 (a different item, not restated here), and a
consistency statement about models of set theory. The consistency statement needs a model-theoretic
framework that the formalisation does not carry, so it is recorded as a deferred part and not stated.

No degenerate-case hypothesis is added: the claim is stated exactly as the book states it.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 84. If the dominating number is `ℵ₁`, then there is a pure Q-point, meaning
an ultrafilter of the kind `IsPureQPointUltrafilter` describes. Stated, not proved: the book refers to
Related Result 152 of Chapter 22 for this claim. -/
def RelatedResult.dominatingNumber_eq_aleph_one_gives_pure_q_point : Prop :=
  dominatingNumber = Cardinal.aleph 1 → ∃ U : Ultrafilter ℕ, IsPureQPointUltrafilter U

end Halbeisen

end RR084

section RR085

/-!
## Halbeisen, Related Result 85: the existence of P-points

This file states the claims of Related Result 85 about P-points. The first is Rudin's result: under the
continuum hypothesis P-points exist, and any two of them are carried onto each other by a homeomorphism of
the remainder `βω ∖ ω` onto itself. The second is that the continuum hypothesis gives Ramsey ultrafilters,
and that every Ramsey ultrafilter is a P-point. P-points are read as the ultrafilter notion
`IsPPointUltrafilter` of Chapter 11, applied to the points of `BetaOmegaRemainder`; this is a reading choice,
since the topological notion `IsPPointOfSpace` is the other candidate. The claim that the converse of the last
implication fails is not stated, because the book proves it only through a later result and the statement
depends on that result's hypotheses. The Shelah consistency results are relative consistency statements and
are not formalised. Nothing here is proved: the item is a Related Result.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 85 (Rudin). Under the continuum hypothesis, any two P-points of `βω ∖ ω`
are carried onto each other by a homeomorphism of `βω ∖ ω` onto itself. Not proved here. -/
def RelatedResult.rudin_pPoints_homeomorphic : Prop :=
  CH → ∀ U V : BetaOmegaRemainder, IsPPointUltrafilter U.1 → IsPPointUltrafilter V.1 →
    ∃ h : BetaOmegaRemainder ≃ₜ BetaOmegaRemainder, h U = V

/-- Halbeisen, Related Result 85 (Rudin). Under the continuum hypothesis there exists a P-point.
Not proved here. -/
def RelatedResult.ch_implies_pPoint_exists : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsPPointUltrafilter U

/-- Halbeisen, Related Result 85. Under the continuum hypothesis there exists a Ramsey ultrafilter.
Not proved here. -/
def RelatedResult.ch_implies_ramsey_ultrafilter_exists : Prop :=
  CH → ∃ U : Ultrafilter ℕ, IsRamseyUltrafilter U

/-- Halbeisen, Related Result 85. Every Ramsey ultrafilter is a P-point. Not proved here. -/
def RelatedResult.ramsey_ultrafilter_is_pPoint : Prop :=
  ∀ U : Ultrafilter ℕ, IsRamseyUltrafilter U → IsPPointUltrafilter U

end Halbeisen

end RR085

section RR086

/-!
## Halbeisen, Related Result 86: simple P_κ-points

This file records the single formal claim made by the item: a simple P_κ-point always satisfies the P-point
property, so the first kind of point is a special case of the second. The notion of a simple P_κ-point is the glossary definition `IsSimplePKappaPoint`, which already requires
the cardinal to be regular and uncountable, and P-points are the glossary notion `IsPPointUltrafilter`. The claim
is stated and not proved here, as the book states it without proof.

Three parts of the Related Result are not stated. The conjecture that a simple P_{ω₁}-point and a P_{ω₂}-point can
exist together consistently with ZFC is an open conjecture about consistency, so it is recorded as a deferred part.
The remark on weak P-points and on other points of the remainder of βω is a pointer to the literature, and is not
formalised either.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 86. Whenever a free ultrafilter `U` is a simple `P_κ`-point for some cardinal `κ`,
then `U` is a P-point. The regularity and uncountability of `κ` are carried by `IsSimplePKappaPoint`, so the
claim quantifies over all cardinals `κ` and all ultrafilters `U` that satisfy that glossary definition. -/
def RelatedResult.simple_p_kappa_point_is_p_point : Prop :=
  ∀ (κ : Cardinal.{0}) (U : Ultrafilter ℕ), IsSimplePKappaPoint κ U → IsPPointUltrafilter U

end Halbeisen

end RR086

section RR087

/-!
## Halbeisen, Related Result 87: rapid filters

This file records the two claims of the Related Result about rapid filters that are not remarks on
consistency or independence. The first says that the increasing enumerations of the members of a rapid
filter form a dominating family. The second says that every Q-point is rapid. Rapidity is the glossary
notion `IsRapidFilter`, which requires a free filter and reads `f(n)` as the set of numbers below `f n`.
The membership of the book's filter in `[ω]^ω` is supplied by `IsFreeFilter`, so the increasing
enumerations are defined on every member, and no hypothesis is added. The remarks on consistency
(rapid filters that fail to be Q-points) and on independence (whether rapid filters exist) concern models
of set theory and are not stated here.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 87 (the dominating family of enumerations). For every rapid filter `F` on `ℕ`,
the family of increasing enumerations `incEnum x` of its members is dominating: every function `f : ℕ → ℕ`
is eventually strictly below some member of the family. The book states this as a consequence of the
definition. -/
def RelatedResult.rapid_enumerations_dominating : Prop :=
  ∀ F : Filter ℕ, IsRapidFilter F → IsDominatingFamily (incEnum '' F.sets)

/-- Halbeisen, Related Result 87 (Q-points are rapid). Every Q-point, that is every free ultrafilter `U` on `ℕ`
with the Q-point property, is a rapid filter. -/
def RelatedResult.qPoint_isRapid : Prop :=
  ∀ U : Ultrafilter ℕ, IsQPointUltrafilter U → IsRapidFilter (U : Filter ℕ)

end Halbeisen

end RR087

section RR088

/-!
## Halbeisen, Related Result 88: rapid ultrafilters that are not P-points

This file records the single claim of the Related Result: if a rapid ultrafilter on `ω` exists, then a rapid
ultrafilter on `ω` exists which is not a P-point. A rapid ultrafilter is an ultrafilter whose filter is rapid
(`IsRapidFilter`, which includes freeness), and the P-point notion is the glossary's `IsPPointUltrafilter`. The
book's proof is not formalised here, and the claim is recorded as a Related Result rather than proved.
-/

namespace Halbeisen

/-- Halbeisen, Related Result 88. If some rapid ultrafilter on `ω` exists, then there is a rapid ultrafilter
on `ω` that is not a P-point. -/
def RelatedResult.exists_rapid_ultrafilter_not_pPoint : Prop :=
  (∃ U : Ultrafilter ℕ, IsRapidFilter (U : Filter ℕ)) →
    ∃ U : Ultrafilter ℕ, IsRapidFilter (U : Filter ℕ) ∧ ¬ IsPPointUltrafilter U

end Halbeisen

end RR088

section RR090

/-!
## Halbeisen, Related Result 90: Characterisations of ultrafilters by games

This file states the claims of the Related Result: a free ultrafilter is a Ramsey ultrafilter, a P-point or a
Q-point exactly when the Maiden has no winning strategy in one of four games, attributed to unpublished notes.
None of these games is a glossary notion, so their rules are local definitions here. In the three games in which
the Maiden moves first, a run is a sequence of rounds `(z_i, s_i)`, and its moves are read as the single sequence
`z_0, s_0, z_1, s_1, …` through the entry functions `setFinMoveSeq` and `finFinMoveSeq`. The rule that the moves are
pairwise disjoint is split into the Maiden's share (each of her moves is disjoint from every earlier move) and
Death's share (each of his moves is disjoint from every earlier move, including the Maiden's move of the same round),
so that a rule broken by one player does not make the other player's rules vacuous. In the game in which Death
moves first, a round is a pair of a number and a bit, and the Maiden's strategies see Death's current move.

Two readings are fixed here and flagged. First, the parameter `k` of the games `G^k_U` and `G^k_W`, said only to be a
positive integer, is read universally: the claims are made for every positive `k`. Second, the Maiden's strategies in the Ramsey and P-point games are required to play sets outside the
ultrafilter at every position, as her rules demand; without this requirement the glossary's notion of winning
strategy holds vacuously for strategies that make illegal moves. The ultrafilters are free, as the book's
"ultrafilter contained in `[ω]^ω`" requires.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (move sequence of the Maiden-first games with Maiden sets of naturals and Death
sets that are finite). Entry `2i` is the `i`-th move of the Maiden and entry `2i + 1` is the `i`-th move of Death,
the latter viewed as a set of naturals. new. -/
def setFinMoveSeq (r : Run (Set ℕ) (Finset ℕ)) (a : ℕ) : Set ℕ :=
  if a % 2 = 0 then (r (a / 2)).1 else ((r (a / 2)).2 : Set ℕ)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (move sequence of the Maiden-first games with finite moves on both sides). Entry
`2i` is the `i`-th move of the Maiden and entry `2i + 1` is the `i`-th move of Death, both viewed as sets of
naturals. new. -/
def finFinMoveSeq (r : Run (Finset ℕ) (Finset ℕ)) (a : ℕ) : Set ℕ :=
  if a % 2 = 0 then ((r (a / 2)).1 : Set ℕ) else ((r (a / 2)).2 : Set ℕ)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (disjointness from earlier moves). The `a`-th entry of a sequence of sets is disjoint
from each entry with a smaller index. new. -/
def disjointFromEarlier (e : ℕ → Set ℕ) (a : ℕ) : Prop :=
  ∀ b < a, Disjoint (e a) (e b)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (the Maiden's strategies in the games with Maiden sets outside an ultrafilter). Every
set the strategy plays at every position lies outside the ultrafilter `U`, as the Maiden's rules require. new;
reading choice, see the file's module docstring. -/
def strategyOutside (U : Ultrafilter ℕ) (σ : MaidenStrategy (Set ℕ) (Finset ℕ)) : Prop :=
  ∀ h, σ h ∉ U

/-! ### The Ramsey game `G^k_U` and the P-point game `G*_V`

The two games have the same rules for the Maiden and the same winner: she plays sets outside the ultrafilter, all
moves are pairwise disjoint, and she wins when the union of her sets belongs to the ultrafilter. They differ only in
Death's moves, which have exactly `k` elements in `G^k_U` and are arbitrary finite sets in `G*_V`. -/

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (games `G^k_U` and `G*_V`, the Maiden's rules). Each set of the Maiden lies outside
the ultrafilter `U`, and each of her sets is disjoint from every earlier move. new. -/
def outsideGameLegal (U : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).1 ∉ U) ∧ ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (games `G^k_U` and `G*_V`, the winner). The Maiden wins a run when the union of her
sets belongs to the ultrafilter `U`, so Death wins when that union does not belong to `U`. new. -/
def outsideGameDeathWins (U : Ultrafilter ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (⋃ i, (r i).1) ∉ U

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_U`, Death's rules). Each move of Death has exactly `k` elements and is
disjoint from every earlier move, including the Maiden's move of its own round. new. -/
def ramseyGameDeathLegal (k : ℕ) (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).2.card = k) ∧ ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G*_V`, Death's rules). Each move of Death is a finite set disjoint from every
earlier move, including the Maiden's move of its own round. new. -/
def pointGameDeathLegal (r : Run (Set ℕ) (Finset ℕ)) : Prop :=
  ∀ i, disjointFromEarlier (setFinMoveSeq r) (2 * i + 1)

/-! ### The Q-point games `G^k_W` and `G^ε_W` -/

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, the Maiden's rules). Each set of the Maiden is a finite set, and each
of her sets is disjoint from every earlier move. new. -/
def qPointGameLegal (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  ∀ i, disjointFromEarlier (finFinMoveSeq r) (2 * i)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, Death's rules). Each move of Death has exactly `k` elements and is
disjoint from every earlier move, including the Maiden's move of its own round. new. -/
def qPointGameDeathLegal (k : ℕ) (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  (∀ i, (r i).2.card = k) ∧ ∀ i, disjointFromEarlier (finFinMoveSeq r) (2 * i + 1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^k_W`, the winner). The Maiden wins a run when the union of her sets belongs
to `W`, so Death wins when that union does not belong to `W`. new. -/
def qPointGameDeathWins (W : Ultrafilter ℕ) (r : Run (Finset ℕ) (Finset ℕ)) : Prop :=
  (⋃ i, ((r i).1 : Set ℕ)) ∉ W

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the strategies). Death moves first in each round, so a strategy of
the Maiden gives her bit of round `n` from the earlier rounds and from Death's number of round `n`. new. -/
abbrev epsGameStrategy := List (ℕ × Fin 2) → ℕ → Fin 2

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the Maiden follows a strategy). In every round the Maiden's bit is the
value of the strategy at the earlier rounds and at Death's number of that round. new. -/
def epsGameFollows (σ : epsGameStrategy) (r : Run ℕ (Fin 2)) : Prop :=
  ∀ n, (r n).2 = σ (runHistory r n) (r n).1

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, Death's rules). Death's numbers are pairwise distinct. new. -/
def epsGameDeathLegal (r : Run ℕ (Fin 2)) : Prop :=
  Function.Injective (fun n => (r n).1)

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the set of the Maiden's numbers). The set of the numbers `a_n` for
which the Maiden's bit `ε_n` equals one. new. -/
def epsGameOnes (r : Run ℕ (Fin 2)) : Set ℕ :=
  (fun n => (r n).1) '' {n | (r n).2 = 1}

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, the winner). The Maiden wins a run when the set of numbers she marked
is infinite and does not belong to `W`. new. -/
def epsGameMaidenWins (W : Ultrafilter ℕ) (r : Run ℕ (Fin 2)) : Prop :=
  (epsGameOnes r).Infinite ∧ epsGameOnes r ∉ W

-- LOCAL DEF
/-- Halbeisen, Related Result 90 (game `G^ε_W`, a winning strategy for the Maiden). Every run that follows the
strategy and obeys Death's rules is won by the Maiden. new. -/
def epsGameWinningStrategy (W : Ultrafilter ℕ) (σ : epsGameStrategy) : Prop :=
  ∀ r : Run ℕ (Fin 2), epsGameFollows σ r → epsGameDeathLegal r → epsGameMaidenWins W r

/-! ### The Related Result -/

/-- Halbeisen, Related Result 90. For every positive `k` and every free ultrafilter `U`, `U` is a Ramsey ultrafilter
precisely when no strategy lets the Maiden win the game `G^k_U`. Her strategies play sets outside `U`
(reading choice). new. -/
def RelatedResult.ramsey_ultrafilter_iff_no_maiden_winning_strategy_in_game : Prop :=
  ∀ k : ℕ, 0 < k → ∀ U : Ultrafilter ℕ, IsFreeUltrafilter U →
    (IsRamseyUltrafilter U ↔
      ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), strategyOutside U σ ∧
        IsWinningStrategy (ramseyGameDeathLegal k) (outsideGameLegal U) (outsideGameDeathWins U) σ)

/-- Halbeisen, Related Result 90. For every free ultrafilter `V`, `V` is a P-point precisely when no strategy lets the
Maiden win the game `G*_V`. Her strategies play sets outside `V` (reading choice). new. -/
def RelatedResult.p_point_iff_no_maiden_winning_strategy_in_game : Prop :=
  ∀ V : Ultrafilter ℕ, IsFreeUltrafilter V →
    (IsPPointUltrafilter V ↔
      ¬ ∃ σ : MaidenStrategy (Set ℕ) (Finset ℕ), strategyOutside V σ ∧
        IsWinningStrategy pointGameDeathLegal (outsideGameLegal V) (outsideGameDeathWins V) σ)

/-- Halbeisen, Related Result 90. For every positive `k` and every free ultrafilter `W`, `W` is a Q-point precisely
when no strategy lets the Maiden win the game `G^k_W`. new. -/
def RelatedResult.q_point_iff_no_maiden_winning_strategy_in_game_k : Prop :=
  ∀ k : ℕ, 0 < k → ∀ W : Ultrafilter ℕ, IsFreeUltrafilter W →
    (IsQPointUltrafilter W ↔
      ¬ ∃ σ : MaidenStrategy (Finset ℕ) (Finset ℕ),
        IsWinningStrategy (qPointGameDeathLegal k) qPointGameLegal (qPointGameDeathWins W) σ)

/-- Halbeisen, Related Result 90. For every free ultrafilter `W`, `W` is a Q-point exactly when there is no
winning strategy for the Maiden in the game `G^ε_W`. new. -/
def RelatedResult.q_point_iff_no_maiden_winning_strategy_in_game_eps : Prop :=
  ∀ W : Ultrafilter ℕ, IsFreeUltrafilter W →
    (IsQPointUltrafilter W ↔ ¬ ∃ σ : epsGameStrategy, epsGameWinningStrategy W σ)

end Halbeisen

end RR090

section RR091

/-!
## Halbeisen, Related Result 91: Another characterisation of Ramsey ultrafilters

This file states the claim of the Related Result: a free ultrafilter is Ramsey exactly when the Maiden has no
winning strategy in a certain game `G'_U`, in which the Maiden plays pairs (a number, a set) and Death plays sets.
The game is not a glossary notion, so its rules are defined here as local definitions. A round of a run is
`((a_i, x_i), y_i)`, so the games are runs of type `Run (ℕ × Set ℕ) (Set ℕ)`. The rules, Death's win and the
Maiden's strategies follow the book; the last of these is restricted as explained at `primedMaidenInU`. The
equivalence is attributed to a personal communication and is not proved here.
-/

namespace Halbeisen

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, Death's rules). Each move `y_i` of Death belongs to the
ultrafilter `U` and lies inside the Maiden's current set `x_i`. new. -/
def primedDeathLegal (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  ∀ i, (r i).2 ∈ U ∧ (r i).2 ⊆ (r i).1.2

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, all rules). A run is legal when Death keeps to his rules and,
in addition, every Maiden set `x_i` belongs to `U`, every number `a_i` lies below every element of `x_i` (this is
`a_i < min x_i`, as `x_i` is nonempty), `a_{i+1}` lies in `y_i`, and `x_{i+1}` is contained in `y_i`. new. -/
def primedLegal (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  primedDeathLegal U r ∧ ∀ i, (r i).1.2 ∈ U ∧ (∀ n ∈ (r i).1.2, (r i).1.1 < n) ∧
    (r (i + 1)).1.1 ∈ (r i).2 ∧ (r (i + 1)).1.2 ⊆ (r i).2

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the game `G'_U`, Death's win). Death wins a run when the set of the Maiden's
numbers `{a_i : i ∈ ω}` belongs to `U`; the Maiden wins a run in which this set is not in `U`. new. -/
def primedDeathWins (U : Ultrafilter ℕ) (r : Run (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  Set.range (fun i => (r i).1.1) ∈ U

-- LOCAL DEF
/-- Halbeisen, Related Result 91 (the Maiden's strategies in `G'_U`). Whenever every set the Maiden has played so far
lies in `U`, the strategy plays a set in `U`: this is the book's rule that her sets lie in `U`, required only at
positions that her legal play can reach. The empty history is such a position, so the strategy that always plays
`(0, ∅)` is excluded, as is needed for the winning-strategy notion of the glossary not to hold vacuously. new;
reading choice, see the file's flags. -/
def primedMaidenInU (U : Ultrafilter ℕ) (σ : MaidenStrategy (ℕ × Set ℕ) (Set ℕ)) : Prop :=
  ∀ h : List ((ℕ × Set ℕ) × Set ℕ), (∀ p ∈ h, p.1.2 ∈ U) → (σ h).2 ∈ U

/-- Halbeisen, Related Result 91. For every free ultrafilter `U`, `U` is Ramsey precisely when there is no strategy
for the Maiden in `G'_U` that keeps her sets inside `U` and wins every play in which Death keeps to his rules. -/
def RelatedResult.ramsey_iff_no_maiden_winning_strategy_primed : Prop :=
  ∀ U : Ultrafilter ℕ, IsFreeUltrafilter U →
    (IsRamseyUltrafilter U ↔
      ¬ ∃ σ : MaidenStrategy (ℕ × Set ℕ) (Set ℕ), primedMaidenInU U σ ∧
        IsWinningStrategy (primedDeathLegal U) (primedLegal U) (primedDeathWins U) σ)

end Halbeisen

end RR091
