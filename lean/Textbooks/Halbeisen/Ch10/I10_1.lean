/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch10
import Halbeisen.Ch09.S_shattering_families_of_size_c_exist
import Halbeisen.Ch09.I9_5
import Halbeisen.Ch09.I9_16
import Halbeisen.Ch10.I10_0

/-!
# Halbeisen 10.1: additivity and covering number of the Ramsey-null ideal equal the shattering number

Item 10.1 says that the additivity and the covering number of the ideal of completely Ramsey-null sets
both equal the shattering number. The two equalities are stated as two theorems. The inequality
between the two additivity-type numbers, which the book also uses on the way, belongs to the proof and
is not stated here. The objects are the glossary's `ramseyNullAdditivity` and `ramseyNullCovering`
(both defined over `ramseyNullIdeal`, whose members are subsets of `[ω]^ω` as the book requires) and
`shatteringNumber` from Chapter 9. Nothing is cited or assumed, and no part of the item is deferred.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-! ### Auxiliary lemmas -/

/-- Two members of an almost disjoint family that meet a set `z` in ways that clash cannot both hold: if
`z` meets `a` infinitely, then `z` is not almost contained in another member `b` of the family. -/
private theorem not_almostSubset_of_infinite_inter {A : Set (Set ℕ)} (hA : IsAlmostDisjointFamily A)
    {a b z : Set ℕ} (ha : a ∈ A) (hb : b ∈ A) (hab : a ≠ b) (hza : (z ∩ a).Infinite)
    (hzb : (z \ b).Finite) : False := by
  have hab' : (a ∩ b).Finite := hA.2 a ha b hb hab
  have hfin : (z ∩ a).Finite := (hzb.union hab').subset (by
    rintro w ⟨hwz, hwa⟩
    by_cases hwb : w ∈ b
    · exact Or.inr ⟨hwa, hwb⟩
    · exact Or.inl ⟨hwz, hwb⟩)
  exact hza hfin

/-- The complement, in `[ω]^ω`, of the sets almost contained in a member of `A`. -/
private def shatterComplement (A : Set (Set ℕ)) : Set (Set ℕ) :=
  {z | z ∈ infSubsets (univ : Set ℕ) ∧ ¬ ∃ a ∈ A, AlmostSubset z a}

/-- For a mad family `A`, the complement of the sets almost contained in its members is completely
Ramsey-null: inside any `[s, x]^ω` some member `a` of `A` meets `x` infinitely, and `[s, x ∩ a]^ω`
avoids the complement, since its members differ from `a` only inside the finite set `s`. -/
private theorem shatterComplement_mem_ramseyNullIdeal {A : Set (Set ℕ)} (hA : IsMADFamily A) :
    shatterComplement A ∈ ramseyNullIdeal := by
  refine ⟨fun z hz => hz.1, ?_⟩
  intro s x hx
  have hmeet : ∃ a ∈ A, (x ∩ a).Infinite := by
    by_contra hcon
    have hfin : ∀ a ∈ A, (x ∩ a).Finite := fun a ha => by
      by_contra h
      exact hcon ⟨a, ha, h⟩
    have hxA : IsAlmostDisjointFamily (insert x A) := by
      refine ⟨insert_subset_iff.2 ⟨hx.1, hA.2.1.1⟩, ?_⟩
      intro p hp q hq hpq
      rcases mem_insert_iff.1 hp with rfl | hpA <;> rcases mem_insert_iff.1 hq with rfl | hqA
      · exact absurd rfl hpq
      · exact hfin q hqA
      · rw [AlmostDisjoint, inter_comm]
        exact hfin p hpA
      · exact hA.2.1.2 p hpA q hqA hpq
    have hsup : insert x A = A := hA.2.2 (insert x A) hxA (subset_insert x A)
    have hxmem : x ∈ A := by
      rw [← hsup]
      exact mem_insert x A
    exact ((mem_infSubsets_nat _ _).1 hx.1).2 (by simpa [inter_self] using hfin x hxmem)
  obtain ⟨a, ha, hxa⟩ := hmeet
  refine ⟨x ∩ a, (mem_infSubsets_nat _ _).2 ⟨inter_subset_left, hxa⟩, ?_⟩
  refine eq_empty_iff_forall_notMem.2 ?_
  rintro z ⟨⟨-, hsz, hzsub⟩, hzC⟩
  have hzC' : z ∈ infSubsets (univ : Set ℕ) ∧ ¬ ∃ a ∈ A, AlmostSubset z a := hzC
  apply hzC'.2
  refine ⟨a, ha, ?_⟩
  show (z \ a).Finite
  refine (Finset.finite_toSet s).subset ?_
  rintro w ⟨hwz, hwa⟩
  rcases hzsub hwz with h | h
  · exact h
  · exact absurd h.2 hwa

/-- The covering family of a shattering family: every infinite set lies in the complement of the
sets almost contained in the members of some `A ∈ H`, since it meets two distinct members infinitely. -/
private theorem ramseyNullCovering_le_of_isShatteringFamily {H : Set (Set (Set ℕ))}
    (hH : IsShatteringFamily H) : ramseyNullCovering ≤ #H := by
  have hsub : shatterComplement '' H ⊆ ramseyNullIdeal := by
    rintro _ ⟨A, hA, rfl⟩
    exact shatterComplement_mem_ramseyNullIdeal (hH.1 A hA).1
  have hcov : ⋃₀ (shatterComplement '' H) = infSubsets (univ : Set ℕ) := by
    refine Set.Subset.antisymm ?_ ?_
    · rintro z ⟨C, ⟨A, hA, rfl⟩, hz⟩
      have hz' : z ∈ infSubsets (univ : Set ℕ) ∧ ¬ ∃ a ∈ A, AlmostSubset z a := hz
      exact hz'.1
    · intro z hz
      obtain ⟨A, hA, a, ha, a', ha', hne, hza, hza'⟩ := hH.2 z hz
      have hAD : IsAlmostDisjointFamily A := (hH.1 A hA).1.2.1
      refine ⟨shatterComplement A, ⟨A, hA, rfl⟩, ?_⟩
      show z ∈ infSubsets (univ : Set ℕ) ∧ ¬ ∃ b ∈ A, AlmostSubset z b
      refine ⟨hz, ?_⟩
      rintro ⟨b, hb, hzb⟩
      by_cases hba : b = a
      · exact not_almostSubset_of_infinite_inter hAD ha' hb (fun h => hne (hba.symm.trans h.symm))
          hza' hzb
      · exact not_almostSubset_of_infinite_inter hAD ha hb (fun h => hba h.symm) hza hzb
  calc ramseyNullCovering ≤ #(shatterComplement '' H) := ramseyNullCovering_le_of_witness hsub hcov
    _ ≤ #H := Cardinal.mk_image_le

/-- The whole of `[ω]^ω` is not completely Ramsey-null. -/
private theorem infSubsets_univ_notMem_ramseyNullIdeal : infSubsets (univ : Set ℕ) ∉ ramseyNullIdeal := by
  rintro ⟨-, h⟩
  obtain ⟨y, hy, hempty⟩ :=
    h ∅ univ ⟨(mem_infSubsets_nat _ _).2 ⟨subset_rfl, infinite_univ⟩, by simp⟩
  have hy' : y ∈ infSubsets (univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨subset_univ y, ((mem_infSubsets_nat _ _).1 hy).2⟩
  have hmem : y ∈ basicOpen ∅ y ∩ infSubsets (univ : Set ℕ) := ⟨⟨hy', by simp, by simp⟩, hy'⟩
  rw [hempty] at hmem
  exact hmem

/-- `add(𝓡₀) ≤ cov(𝓡₀)`: a covering family of size `cov(𝓡₀)` has union `[ω]^ω`, which is not
completely Ramsey-null. -/
private theorem ramseyNullAdditivity_le_ramseyNullCovering :
    ramseyNullAdditivity ≤ ramseyNullCovering := by
  obtain ⟨𝒞, h1, h2, h3⟩ := ramseyNullCovering_exists_witness
  rw [← h3]
  refine ramseyNullAdditivity_le_of_witness h1 ?_
  rw [h2]
  exact infSubsets_univ_notMem_ramseyNullIdeal

/-- `cov(𝓡₀) ≤ 𝔥`: the sets built from a shattering family of size `𝔥` cover `[ω]^ω`. The family
is nonempty by the existence of shattering families of size the continuum. -/
private theorem ramseyNullCovering_le_shatteringNumber : ramseyNullCovering ≤ shatteringNumber := by
  unfold shatteringNumber
  obtain ⟨H, hH, -⟩ := exists_shatteringFamily_card_continuum
  refine le_csInf ⟨#H, H, hH, rfl⟩ ?_
  rintro κ ⟨H', hH', rfl⟩
  exact ramseyNullCovering_le_of_isShatteringFamily hH'

/-- The sets `y` of infinite subsets of `ω` such that no infinite member of `C` is almost contained in `y`. -/
private def ramseyDualSet (C : Set (Set ℕ)) : Set (Set ℕ) :=
  {y | y ∈ infSubsets (univ : Set ℕ) ∧ ∀ w ∈ C, ¬ (w.Infinite ∧ AlmostSubset w y)}

/-- A mad family `A` of `[ω]^ω` meets every infinite set `x` in an infinite set. -/
private theorem exists_meet_infinite_of_mad {A : Set (Set ℕ)} (hA : IsMADFamily A)
    {x : Set ℕ} (hx : x ∈ infSubsets (univ : Set ℕ)) : ∃ a ∈ A, (x ∩ a).Infinite := by
  by_contra hcon
  have hfin : ∀ a ∈ A, (x ∩ a).Finite := fun a ha => by
    by_contra h
    exact hcon ⟨a, ha, h⟩
  have hxA : IsAlmostDisjointFamily (insert x A) := by
    refine ⟨insert_subset_iff.2 ⟨hx, hA.2.1.1⟩, ?_⟩
    intro p hp q hq hpq
    rcases mem_insert_iff.1 hp with rfl | hpA <;> rcases mem_insert_iff.1 hq with rfl | hqA
    · exact absurd rfl hpq
    · exact hfin q hqA
    · rw [AlmostDisjoint, inter_comm]
      exact hfin p hpA
    · exact hA.2.1.2 p hpA q hqA hpq
  have hsup : insert x A = A := hA.2.2 (insert x A) hxA (subset_insert x A)
  have hxmem : x ∈ A := by
    rw [← hsup]
    exact mem_insert x A
  exact ((mem_infSubsets_nat _ _).1 hx).2 (by simpa [inter_self] using hfin x hxmem)

/-- Every mad family of cardinality `𝔠` inside the sets described by `ramseyDualSet C` for a completely
Ramsey-null `C`: choose for each infinite set a subset avoiding `C` (Lemma 10.0), transport a mad
family of size `𝔠` into these subsets, and extend the resulting almost disjoint family maximally inside
`ramseyDualSet C`. The extension is mad in `[ω]^ω`, because every infinite set `x` that is almost
disjoint from it has a subset in `ramseyDualSet C` (Lemma 10.0 again) which would extend it. -/
private theorem exists_mad_inside_ramseyDualSet {C : Set (Set ℕ)} (hC : C ∈ ramseyNullIdeal) :
    ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧ A ⊆ ramseyDualSet C := by
  have hCsub : C ⊆ infSubsets (univ : Set ℕ) := hC.1
  have hnull : IsCompletelyRamseyNull C := hC.2
  have hdown : ∀ m : Set ℕ, ∃ y, m ∈ infSubsets (univ : Set ℕ) →
      (y ∈ infSubsets m ∧ y ∈ ramseyDualSet C) := by
    intro m
    by_cases hm : m ∈ infSubsets (univ : Set ℕ)
    · obtain ⟨y, hy, hyC⟩ := exists_infinite_subset_avoiding_of_isCompletelyRamseyNull hCsub hnull m hm
      have hyU : y ∈ infSubsets (univ : Set ℕ) :=
        (mem_infSubsets_nat _ _).2 ⟨subset_univ y, ((mem_infSubsets_nat _ _).1 hy).2⟩
      exact ⟨y, fun _ => ⟨hy, hyU, fun w hw h => hyC ⟨w, hw, h.1, h.2⟩⟩⟩
    · exact ⟨∅, fun h => absurd h hm⟩
  choose g hg using hdown
  obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
  have hM0sub : M0 ⊆ infSubsets (univ : Set ℕ) := hM0.2.1.1
  have hgsub : ∀ m ∈ M0, g m ⊆ m := fun m hm => ((mem_infSubsets_nat _ _).1 (hg m (hM0sub hm)).1).1
  have hginf : ∀ m ∈ M0, (g m).Infinite := fun m hm =>
    ((mem_infSubsets_nat _ _).1 (hg m (hM0sub hm)).1).2
  have hginj : Set.InjOn g M0 := by
    intro m hm n hn hmn
    by_contra hne
    have hsub : g m ⊆ m ∩ n := fun t ht =>
      ⟨hgsub m hm ht, by rw [hmn] at ht; exact hgsub n hn ht⟩
    exact hginf m hm ((hM0.2.1.2 m hm n hn hne).subset hsub)
  set Y0 : Set (Set ℕ) := g '' M0 with hY0def
  have hY0c : #Y0 = Cardinal.continuum := by
    rw [hY0def, Cardinal.mk_image_eq_of_injOn g M0 hginj]
    exact hM0c
  have hY0inf : Y0.Infinite := (Set.infinite_image_iff hginj).2 hM0.1
  have hY0sub : Y0 ⊆ ramseyDualSet C := by
    rintro _ ⟨m, hm, rfl⟩
    exact (hg m (hM0sub hm)).2
  have hY0AD : ∀ y1 ∈ Y0, ∀ y2 ∈ Y0, y1 ≠ y2 → AlmostDisjoint y1 y2 := by
    rintro _ ⟨m, hm, rfl⟩ _ ⟨n, hn, rfl⟩ hne
    have hmn : m ≠ n := by
      rintro rfl
      exact hne rfl
    exact Set.Finite.subset (hM0.2.1.2 m hm n hn hmn)
      (Set.inter_subset_inter (hgsub m hm) (hgsub n hn))
  -- the maximal extension inside `ramseyDualSet C`
  let S : Set (Set (Set ℕ)) :=
    {B | B ⊆ ramseyDualSet C ∧ (∀ x ∈ B, ∀ y ∈ B, x ≠ y → AlmostDisjoint x y) ∧ Y0 ⊆ B}
  have hZ : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty → ∃ ub ∈ S, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · exact Set.sUnion_subset fun s hs => (hcS hs).1
    · intro x hx y hy hxy
      obtain ⟨s1, hs1, hx1⟩ := Set.mem_sUnion.1 hx
      obtain ⟨s2, hs2, hy2⟩ := Set.mem_sUnion.1 hy
      rcases hchain.total hs1 hs2 with h | h
      · exact (hcS hs2).2.1 x (h hx1) y hy2 hxy
      · exact (hcS hs1).2.1 x hx1 y (h hy2) hxy
    · exact (hcS hs0).2.2.trans (Set.subset_sUnion_of_mem hs0)
  have hY0S : Y0 ∈ S := ⟨hY0sub, hY0AD, subset_rfl⟩
  obtain ⟨M, hY0M, hMmax⟩ := zorn_subset_nonempty S hZ Y0 hY0S
  have hMS : M ∈ S := hMmax.1
  have hMsub : M ⊆ ramseyDualSet C := hMS.1
  have hMAD : ∀ x ∈ M, ∀ y ∈ M, x ≠ y → AlmostDisjoint x y := hMS.2.1
  have hYM : Y0 ⊆ M := hMS.2.2
  have hMmax' : ∀ B ∈ S, M ⊆ B → B ⊆ M := fun B hB hMB => hMmax.2 hB hMB
  have hMmad : IsMADFamily M := by
    refine ⟨hY0inf.mono hYM, ⟨hMsub.trans fun y hy => hy.1, hMAD⟩, ?_⟩
    intro A' hA' hMA'
    apply Set.Subset.antisymm _ hMA'
    intro x hxA'
    by_contra hxM
    have hxU : x ∈ infSubsets (univ : Set ℕ) := hA'.1 hxA'
    have hxAD : ∀ m ∈ M, AlmostDisjoint x m := fun m hm =>
      hA'.2 x hxA' m (hMA' hm) (fun h => hxM (h ▸ hm))
    have hyx : g x ⊆ x := ((mem_infSubsets_nat _ _).1 (hg x hxU).1).1
    have hyinf : (g x).Infinite := ((mem_infSubsets_nat _ _).1 (hg x hxU).1).2
    have hyM : g x ∉ M := by
      intro hyM
      exact hyinf ((hxAD _ hyM).subset (fun t ht => ⟨hyx ht, ht⟩))
    have hins : insert (g x) M ∈ S := by
      refine ⟨Set.insert_subset_iff.2 ⟨(hg x hxU).2, hMsub⟩, ?_, hYM.trans (Set.subset_insert _ _)⟩
      intro p hp q hq hpq
      rcases mem_insert_iff.1 hp with rfl | hpM <;> rcases mem_insert_iff.1 hq with rfl | hqM
      · exact absurd rfl hpq
      · exact Set.Finite.subset (hxAD q hqM) (fun t ht => ⟨hyx ht.1, ht.2⟩)
      · rw [AlmostDisjoint, inter_comm]
        exact Set.Finite.subset (hxAD p hpM) (fun t ht => ⟨hyx ht.1, ht.2⟩)
      · exact hMAD p hpM q hqM hpq
    have hle : insert (g x) M ⊆ M := hMmax' _ hins (Set.subset_insert _ _)
    exact hyM (hle (mem_insert _ _))
  have hMc : #M = Cardinal.continuum := by
    apply le_antisymm
    · exact (Cardinal.mk_le_mk_of_subset (hMsub.trans fun y hy => hy.1)).trans
        mk_infSubsets_le_continuum
    · rw [← hY0c]
      exact Cardinal.mk_le_mk_of_subset hYM
  exact ⟨M, hMmad, hMc, hMsub⟩

/-- The union of a family of fewer than `𝔥` members of `𝓡₀` lies in `𝓡₀`: the book's argument. Index the
family by the ordinals below its cardinality, take a refining mad family (Lemma 9.16) for the mad families
attached to the members, and use it to find, inside every basic set, an infinite part avoiding the union. -/
private theorem sUnion_mem_ramseyNullIdeal_of_lt {𝒞 : Set (Set (Set ℕ))} (h𝒞 : 𝒞 ⊆ ramseyNullIdeal)
    (hlt : #𝒞 < shatteringNumber) : ⋃₀ 𝒞 ∈ ramseyNullIdeal := by
  classical
  obtain ⟨r, wo, hr⟩ := Cardinal.exists_ord_eq (↥𝒞 : Type)
  have hκord : (#(↥𝒞 : Type)).ord = Ordinal.type r := hr
  let e : ↥𝒞 → Ordinal.{0} := Ordinal.typein r
  have hedec : ∀ D : ↥𝒞, e D < (#(↥𝒞 : Type)).ord := fun D => by
    rw [hκord]
    exact Ordinal.typein_lt_type r D
  have heinj : Function.Injective e := Ordinal.typein_injective r
  let Cf : Ordinal.{0} → Set (Set ℕ) := fun ξ =>
    if h : ∃ D : ↥𝒞, e D = ξ then h.choose.val else ∅
  have hCf : ∀ D : ↥𝒞, Cf (e D) = D.val := by
    intro D
    have hex : ∃ E : ↥𝒞, e E = e D := ⟨D, rfl⟩
    dsimp only [Cf]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    rw [heinj hex.choose_spec]
  have hex2 : ∀ C : Set (Set ℕ), ∃ A : Set (Set ℕ), IsMADFamily A ∧ #A = Cardinal.continuum ∧
      (C ∈ ramseyNullIdeal → A ⊆ ramseyDualSet C) := by
    intro C
    by_cases hC : C ∈ ramseyNullIdeal
    · obtain ⟨A, hA1, hA2, hA3⟩ := exists_mad_inside_ramseyDualSet hC
      exact ⟨A, hA1, hA2, fun _ => hA3⟩
    · obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
      exact ⟨M0, hM0, hM0c, fun h => absurd h hC⟩
  choose Amk hAmk1 hAmk2 hAmk3 using hex2
  obtain ⟨A', hA'mad, -, hA'ref⟩ := exists_mad_refining_of_lt_shatteringNumber (#(↥𝒞 : Type)) hlt
    (fun ξ => Amk (Cf ξ)) (fun ξ _ => ⟨hAmk1 _, hAmk2 _⟩)
  have href : ∀ D ∈ 𝒞, Refines A' (Amk D) := by
    intro D hD
    have h2 : Refines A' (Amk (Cf (e ⟨D, hD⟩))) := hA'ref _ (hedec _)
    rw [hCf] at h2
    exact h2
  rw [mem_ramseyNullIdeal]
  refine ⟨Set.sUnion_subset fun C hC => (h𝒞 hC).1, ?_⟩
  unfold IsCompletelyRamseyNull
  intro s x hx
  obtain ⟨a, ha, hxa⟩ := exists_meet_infinite_of_mad hA'mad hx.1
  refine ⟨x ∩ a, (mem_infSubsets_nat _ _).2 ⟨Set.inter_subset_left, hxa⟩, ?_⟩
  refine eq_empty_iff_forall_notMem.2 ?_
  rintro w ⟨⟨hwU, hsw, hwy⟩, hwC⟩
  obtain ⟨D, hD, hwD⟩ := Set.mem_sUnion.1 hwC
  obtain ⟨b, hb, hab⟩ := href D hD a ha
  have hbD : b ∈ ramseyDualSet D := hAmk3 D (h𝒞 hD) hb
  have hsub : w \ b ⊆ ↑s ∪ (a \ b) := by
    rintro t ⟨htw, htb⟩
    rcases hwy htw with hts | ⟨-, hta⟩
    · exact Or.inl hts
    · exact Or.inr ⟨hta, htb⟩
  exact hbD.2 w hwD ⟨((mem_infSubsets_nat _ _).1 hwU).2, (s.finite_toSet.union hab).subset hsub⟩

/-- `𝔥 ≤ add(𝓡₀)`: a family of fewer than `𝔥` members of `𝓡₀` has union in `𝓡₀`, so every family
witnessing `add(𝓡₀)` has at least `𝔥` members. -/
private theorem shatteringNumber_le_ramseyNullAdditivity :
    shatteringNumber ≤ ramseyNullAdditivity := by
  obtain ⟨𝒞, h1, h2, h3⟩ := ramseyNullAdditivity_exists_witness
  rw [← h3]
  by_contra hlt
  exact h2 (sUnion_mem_ramseyNullIdeal_of_lt h1 (not_le.1 hlt))

/-! ### The theorems of item 10.1 -/


/-- Halbeisen 10.1. The additivity of the ideal of completely Ramsey-null sets equals the shattering
number `𝔥`. -/
theorem ramseyNullAdditivity_eq_shatteringNumber :
    ramseyNullAdditivity = shatteringNumber :=
  le_antisymm (ramseyNullAdditivity_le_ramseyNullCovering.trans ramseyNullCovering_le_shatteringNumber)
    shatteringNumber_le_ramseyNullAdditivity

/-- Halbeisen 10.1. The covering number of the ideal of completely Ramsey-null sets equals the
shattering number `𝔥`. -/
theorem ramseyNullCovering_eq_shatteringNumber :
    ramseyNullCovering = shatteringNumber :=
  le_antisymm ramseyNullCovering_le_shatteringNumber
    (shatteringNumber_le_ramseyNullAdditivity.trans ramseyNullAdditivity_le_ramseyNullCovering)

end Halbeisen
