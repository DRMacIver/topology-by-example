/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch09
import Halbeisen.Ch09.I9_5
import Halbeisen.Ch09.I9_13

/-!
# Halbeisen 9.16: a mad family refining a small family of mad families

The item states that when fewer than `𝔥` mad families, each of cardinality `𝔠`, are given, indexed by the
ordinals below some cardinal `κ < 𝔥`, there is a mad family of cardinality `𝔠` that refines every one of
them. The index set is `Set.Iio κ.ord`, the usual rendering of the book's `ξ ∈ κ`. The shattering number
`𝔥` is the glossary's `shatteringNumber`.

Refinement is the glossary's `Refines`, which is defined for arbitrary families. The book applies it only to
mad families of cardinality `𝔠`, so both the given families and the refining family `𝔄'` carry the mad and
cardinality conditions explicitly, as the glossary entry for refinement requires. No degenerate-case
hypothesis is added: the empty index set is covered by the statement as written.

The proof follows the book's argument. Call an infinite set `y` good when it lies in `[ω]^ω` and, for every
index `ξ < κ`, some member of `𝒜_ξ` almost contains `y`. Every infinite set `z` has a good subset: otherwise
the family of mad families obtained by transporting the `𝒜_ξ` along a bijection between `ℕ` and `z` would be
a shattering family of cardinality at most `κ`, against `κ < 𝔥`. The good sets are then made into a mad family
by a Zorn argument, starting from a family of `𝔠` good subsets of the members of a mad family of cardinality
`𝔠`. Maximality of that family among almost disjoint families of good sets, together with the existence of
good subsets, makes it mad in `ω`.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set
open scoped Cardinal

/-- Pairwise almost disjointness of a family of sets. The members need not be infinite; the glossary's
`IsAlmostDisjointFamily` is this property together with the requirement that the members are infinite. -/
private def PairAD (B : Set (Set ℕ)) : Prop :=
  ∀ x ∈ B, ∀ y ∈ B, x ≠ y → AlmostDisjoint x y

/-- A family of subsets of `ℕ` of cardinality `𝔠` is infinite. -/
private theorem infinite_of_card_eq_continuum {S : Set (Set ℕ)} (h : #S = Cardinal.continuum) :
    S.Infinite := by
  apply Set.infinite_coe_iff.1
  apply Cardinal.infinite_iff.2
  rw [h]
  exact Cardinal.aleph0_le_continuum

/-- In a mad family every infinite set meets some member in an infinite set: otherwise the set could be
added to the family, and maximality would force it to be a member, where it meets itself infinitely. -/
private theorem mad_meets_infinite {A : Set (Set ℕ)} (hA : IsMADFamily A) {X : Set ℕ}
    (hX : X.Infinite) : ∃ a ∈ A, (X ∩ a).Infinite := by
  by_contra h
  have h' : ∀ a ∈ A, (X ∩ a).Finite := fun a ha => Set.not_infinite.1 (fun hi => h ⟨a, ha, hi⟩)
  have hXin : X ∈ infSubsets (Set.univ : Set ℕ) :=
    (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hX⟩
  have hfam : IsAlmostDisjointFamily (insert X A) := by
    refine ⟨Set.insert_subset_iff.2 ⟨hXin, hA.2.1.1⟩, ?_⟩
    intro u hu v hv huv
    rcases Set.mem_insert_iff.1 hu with hu' | hu <;> rcases Set.mem_insert_iff.1 hv with hv' | hv
    · exact absurd (hu'.trans hv'.symm) huv
    · rw [hu']
      exact h' v hv
    · rw [hv']
      show (u ∩ X).Finite
      rw [Set.inter_comm]
      exact h' u hu
    · exact hA.2.1.2 u hu v hv huv
  have heq : insert X A = A := hA.2.2 (insert X A) hfam (Set.subset_insert X A)
  have hXA : X ∈ A := by
    have hmem : X ∈ insert X A := Set.mem_insert X A
    rw [heq] at hmem
    exact hmem
  exact hX (by simpa using h' X hXA)

/-- Zorn's lemma inside a bound `X`: a pairwise almost disjoint family `U` contained in `X` extends to a
pairwise almost disjoint `M ⊆ X` that is maximal among such families. -/
private theorem exists_maximal_pairwiseAD (X U : Set (Set ℕ)) (hU : PairAD U) (hUX : U ⊆ X) :
    ∃ M : Set (Set ℕ), U ⊆ M ∧ M ⊆ X ∧ PairAD M ∧
      ∀ B : Set (Set ℕ), B ⊆ X → PairAD B → M ⊆ B → B = M := by
  have hH : ∀ c ⊆ {B : Set (Set ℕ) | B ⊆ X ∧ PairAD B ∧ U ⊆ B}, IsChain (· ⊆ ·) c →
      c.Nonempty → ∃ ub ∈ {B : Set (Set ℕ) | B ⊆ X ∧ PairAD B ∧ U ⊆ B}, ∀ s ∈ c, s ⊆ ub := by
    intro c hcS hchain hne
    obtain ⟨s0, hs0⟩ := hne
    obtain ⟨hs0X, hs0P, hs0U⟩ := hcS hs0
    refine ⟨⋃₀ c, ⟨?_, ?_, ?_⟩, fun s hs => Set.subset_sUnion_of_mem hs⟩
    · intro x hx
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨h1, -, -⟩ := hcS hs
      exact h1 hxs
    · intro x hx y hy hxy
      obtain ⟨s, hs, hxs⟩ := hx
      obtain ⟨t, ht, hyt⟩ := hy
      obtain ⟨-, hsP, -⟩ := hcS hs
      obtain ⟨-, htP, -⟩ := hcS ht
      rcases hchain.total hs ht with hst | hst
      · exact htP x (hst hxs) y hyt hxy
      · exact hsP x hxs y (hst hyt) hxy
    · exact hs0U.trans (Set.subset_sUnion_of_mem hs0)
  obtain ⟨M, hUM, hmax⟩ := zorn_subset_nonempty _ hH U ⟨hUX, hU, subset_rfl⟩
  obtain ⟨hMX, hMP, -⟩ := hmax.1
  refine ⟨M, hUM, hMX, hMP, fun B hBX hBP hMB => ?_⟩
  have hBle : B ≤ M := hmax.2 ⟨hBX, hBP, hUM.trans hMB⟩ hMB
  exact Set.Subset.antisymm hBle hMB

/-- Transport of a mad family along an injection `e : ℕ → ℕ` whose range is the infinite set `p`: the images
of the members form a family inside `p` that is mad inside `p` (every infinite subset of `p` meets one of
its members infinitely), and has cardinality `𝔠`. -/
private theorem fiber_image_family {p : Set ℕ} {e : ℕ → ℕ} (he_inj : Function.Injective e)
    (he_mem : ∀ n, e n ∈ p) (he_surj : ∀ m ∈ p, ∃ n, e n = m) {M0 : Set (Set ℕ)}
    (hM0 : IsMADFamily M0) (hM0c : #M0 = Cardinal.continuum) :
    ∃ F : Set (Set ℕ), IsAlmostDisjointFamily F ∧ (∀ f ∈ F, f ⊆ p) ∧
      (∀ s ⊆ p, s.Infinite → ∃ f ∈ F, (s ∩ f).Infinite) ∧ #F = Cardinal.continuum := by
  refine ⟨(fun m : Set ℕ => e '' m) '' M0, ?_, ?_, ?_, ?_⟩
  · refine ⟨?_, ?_⟩
    · rintro _ ⟨m, hm, rfl⟩
      show e '' m ∈ infSubsets (Set.univ : Set ℕ)
      rw [mem_infSubsets_nat]
      exact ⟨Set.subset_univ _,
        Set.Infinite.image he_inj.injOn ((mem_infSubsets_nat _ _).1 (hM0.2.1.1 hm)).2⟩
    · rintro _ ⟨m, hm, rfl⟩ _ ⟨m', hm', rfl⟩ hne
      have hmm : m ≠ m' := fun h => hne (by rw [h])
      show (e '' m ∩ e '' m').Finite
      rw [← Set.image_inter he_inj]
      exact Set.Finite.image e (hM0.2.1.2 m hm m' hm' hmm)
  · rintro _ ⟨m, _, rfl⟩
    show e '' m ⊆ p
    rintro _ ⟨n, _, rfl⟩
    exact he_mem n
  · intro s hs hsinf
    have hrange : s ⊆ Set.range e := fun y hy => by
      obtain ⟨n, hn⟩ := he_surj y (hs hy)
      exact ⟨n, hn⟩
    have hpre : e '' (e ⁻¹' s) = s := by
      rw [Set.image_preimage_eq_inter_range]
      exact Set.inter_eq_left.2 hrange
    have hpreinf : (e ⁻¹' s).Infinite := by
      intro hfin
      apply hsinf
      rw [← hpre]
      exact hfin.image e
    obtain ⟨m, hm, hmi⟩ := mad_meets_infinite hM0 hpreinf
    refine ⟨e '' m, ⟨m, hm, rfl⟩, ?_⟩
    have hsub2 : e '' (e ⁻¹' s ∩ m) ⊆ s ∩ e '' m := by
      rintro _ ⟨n, ⟨hn1, hn2⟩, rfl⟩
      exact ⟨hn1, ⟨n, hn2, rfl⟩⟩
    exact Set.Infinite.mono hsub2 (Set.Infinite.image he_inj.injOn hmi)
  · have hinj : Set.InjOn (fun m : Set ℕ => e '' m) M0 := (Set.image_injective.2 he_inj).injOn
    rw [Cardinal.mk_image_eq_of_injOn _ _ hinj, hM0c]

/-- Every infinite `p ⊆ ℕ` carries a family of cardinality `𝔠`, inside `p`, that is mad inside `p`. -/
private theorem exists_fiber_family (p : Set ℕ) :
    ∃ F : Set (Set ℕ), p.Infinite → (IsAlmostDisjointFamily F ∧ (∀ f ∈ F, f ⊆ p) ∧
      (∀ s ⊆ p, s.Infinite → ∃ f ∈ F, (s ∩ f).Infinite) ∧ #F = Cardinal.continuum) := by
  by_cases hp : p.Infinite
  · obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
    have hpi : (Set.ofPred (fun n => n ∈ p)).Infinite := hp
    have hsurj : ∀ m ∈ p, ∃ n, Nat.nth (fun n => n ∈ p) n = m := by
      intro m hm
      have hmr : m ∈ Set.range (Nat.nth (fun n => n ∈ p)) := by
        rw [Nat.range_nth_of_infinite hpi]
        exact hm
      exact hmr
    obtain ⟨F, h1, h2, h3, h4⟩ := fiber_image_family (Nat.nth_strictMono hpi).injective
      (fun n => Nat.nth_mem_of_infinite hpi n) hsurj hM0 hM0c
    exact ⟨F, fun _ => ⟨h1, h2, h3, h4⟩⟩
  · exact ⟨∅, fun h => absurd h hp⟩

/-- Replacement of a nonempty almost disjoint family `P` of infinite sets by a mad family `T` of
cardinality `𝔠`, such that every set shattered by `P` is shattered by `T`. The members of `T` are the
members of mad families inside the members of `P`, extended to a mad family. -/
private theorem exists_mad_replacing {P : Set (Set ℕ)} (hP : IsAlmostDisjointFamily P)
    (hne : P.Nonempty) :
    ∃ T : Set (Set ℕ), IsMADFamily T ∧ #T = Cardinal.continuum ∧
      ∀ s : Set ℕ, Shatters P s → Shatters T s := by
  choose F hF using exists_fiber_family
  have hPinf : ∀ p ∈ P, p.Infinite := fun p hp => ((mem_infSubsets_nat _ _).1 (hP.1 hp)).2
  obtain ⟨p0, hp0⟩ := hne
  have hUpair : PairAD (⋃ p ∈ P, F p) := by
    intro x hx y hy hxy
    obtain ⟨p, hp, hxp⟩ := Set.mem_iUnion₂.1 hx
    obtain ⟨q, hq, hyq⟩ := Set.mem_iUnion₂.1 hy
    by_cases hpq : p = q
    · subst hpq
      exact (hF p (hPinf p hp)).1.2 x hxp y hyq hxy
    · have hpq' : (p ∩ q).Finite := hP.2 p hp q hq hpq
      have hxsub := (hF p (hPinf p hp)).2.1 x hxp
      have hysub := (hF q (hPinf q hq)).2.1 y hyq
      exact Set.Finite.subset hpq' (Set.inter_subset_inter hxsub hysub)
  have hUX : (⋃ p ∈ P, F p) ⊆ infSubsets (Set.univ : Set ℕ) := by
    intro f hf
    obtain ⟨p, hp, hfp⟩ := Set.mem_iUnion₂.1 hf
    exact (hF p (hPinf p hp)).1.1 hfp
  obtain ⟨T, hUT, hTX, hTP, hTmax⟩ :=
    exists_maximal_pairwiseAD (infSubsets (Set.univ : Set ℕ)) _ hUpair hUX
  have hF0sub : F p0 ⊆ T := fun f hf => hUT (Set.mem_iUnion₂.2 ⟨p0, hp0, hf⟩)
  have hTc : #T = Cardinal.continuum := by
    apply le_antisymm
    · exact le_trans (Cardinal.mk_le_mk_of_subset hTX) mk_infSubsets_le_continuum
    · rw [← (hF p0 (hPinf p0 hp0)).2.2.2]
      exact Cardinal.mk_le_mk_of_subset hF0sub
  have hTinf : T.Infinite := infinite_of_card_eq_continuum hTc
  refine ⟨T, ⟨hTinf, ⟨hTX, hTP⟩, fun A' hA' hsub => hTmax A' hA'.1 hA'.2 hsub⟩, hTc, ?_⟩
  intro s hs
  unfold Shatters at hs
  obtain ⟨p, hp, p', hp', hpp', hsp, hsp'⟩ := hs
  have hpp'fin : (p ∩ p').Finite := hP.2 p hp p' hp' hpp'
  obtain ⟨f, hf, hfs⟩ := (hF p (hPinf p hp)).2.2.1 (s ∩ p) (fun y (hy : y ∈ s ∩ p) => hy.2) hsp
  obtain ⟨f', hf', hfs'⟩ := (hF p' (hPinf p' hp')).2.2.1 (s ∩ p') (fun y (hy : y ∈ s ∩ p') => hy.2) hsp'
  have hfinf : f.Infinite := ((mem_infSubsets_nat _ _).1 ((hF p (hPinf p hp)).1.1 hf)).2
  have hne : f ≠ f' := by
    intro heq
    apply hfinf
    apply Set.Finite.subset hpp'fin
    intro y hy
    have hyp : y ∈ p := (hF p (hPinf p hp)).2.1 f hf hy
    have hyp' : y ∈ p' := (hF p' (hPinf p' hp')).2.1 f' hf' (by rw [← heq]; exact hy)
    exact ⟨hyp, hyp'⟩
  unfold Shatters
  exact ⟨f, hUT (Set.mem_iUnion₂.2 ⟨p, hp, hf⟩), f', hUT (Set.mem_iUnion₂.2 ⟨p', hp', hf'⟩), hne,
    Set.Infinite.mono (fun y (hy : y ∈ (s ∩ p) ∩ f) => (⟨hy.1.1, hy.2⟩ : y ∈ s ∩ f)) hfs,
    Set.Infinite.mono (fun y (hy : y ∈ (s ∩ p') ∩ f') => (⟨hy.1.1, hy.2⟩ : y ∈ s ∩ f')) hfs'⟩

/-- The image of an index set of size `κ` under any map into families of subsets of `ℕ` has cardinality at
most `κ`. The index type lives one universe up, so the comparison goes through lifts. -/
private theorem card_image_Iio_le (κ : Cardinal.{0}) (S : Set Ordinal.{0}) (hS : S ⊆ Set.Iio κ.ord)
    (F : Ordinal.{0} → Set (Set ℕ)) : #(F '' S) ≤ κ := by
  have h1 : Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{0} #S := Cardinal.mk_image_le_lift
  have h2 : #S ≤ #(Set.Iio κ.ord) := Cardinal.mk_le_mk_of_subset hS
  rw [Ordinal.cardinalMk_Iio, Cardinal.card_ord] at h2
  have h4 : Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{1} κ := by
    calc Cardinal.lift.{1} #(F '' S) ≤ Cardinal.lift.{0} #S := h1
      _ ≤ Cardinal.lift.{0} (Cardinal.lift.{1} κ) := Cardinal.lift_le.2 h2
      _ = Cardinal.lift.{1} κ := Cardinal.lift_uzero _
  exact Cardinal.lift_le.1 h4

/-- The sets whose images under a strictly increasing `ψ` are transported: the preimages of the
infinite members of `A` (the family of preimages is almost disjoint when `A` is). -/
private def transportFamily (ψ : ℕ → ℕ) (A : Set (Set ℕ)) : Set (Set ℕ) :=
  (fun a : Set ℕ => ψ ⁻¹' a) '' {a | a ∈ A ∧ (ψ ⁻¹' a).Infinite}

/-- If the sets `A ξ` for `ξ < κ` (mad families) cannot be shattered on every subset of `z`, the family of
their transports along a bijection with `z` is a shattering family of size at most `κ` in `ℕ`, which is
impossible when `κ < 𝔥`. -/
private theorem false_of_shatter_cover (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum)
    (z : Set ℕ) (hz : z.Infinite)
    (hQ : ∀ y : Set ℕ, y ⊆ z → y.Infinite → ∃ ξ < κ.ord, Shatters (A ξ) y) : False := by
  have hpi : (Set.ofPred (fun n => n ∈ z)).Infinite := hz
  obtain ⟨ψ, hψmono, hψrange⟩ : ∃ ψ : ℕ → ℕ, StrictMono ψ ∧ Set.range ψ = z :=
    ⟨Nat.nth (fun n => n ∈ z), Nat.nth_strictMono hpi, by
      rw [Nat.range_nth_of_infinite hpi]; exact Set.ext fun _ => Iff.rfl⟩
  have hψinj : Function.Injective ψ := hψmono.injective
  have hψmem : ∀ n, ψ n ∈ z := fun n => by
    rw [← hψrange]
    exact Set.mem_range_self n
  have hPAD : ∀ ξ < κ.ord, IsAlmostDisjointFamily (transportFamily ψ (A ξ)) := by
    intro ξ hξ
    refine ⟨?_, ?_⟩
    · rintro _ ⟨a, ⟨-, ha⟩, rfl⟩
      show ψ ⁻¹' a ∈ infSubsets (Set.univ : Set ℕ)
      exact (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, ha⟩
    · rintro _ ⟨a, ⟨ha, -⟩, rfl⟩ _ ⟨a', ⟨ha', -⟩, rfl⟩ hne
      have haa : a ≠ a' := fun h => hne (by rw [h])
      have hfin : (a ∩ a').Finite := (hA ξ hξ).1.2.1.2 a ha a' ha' haa
      show (ψ ⁻¹' a ∩ ψ ⁻¹' a').Finite
      rw [← Set.preimage_inter]
      exact Set.Finite.preimage hψinj.injOn hfin
  have hpre : ∀ s a : Set ℕ, ψ '' (s ∩ ψ ⁻¹' a) = ψ '' s ∩ a := by
    intro s a
    ext y
    constructor
    · rintro ⟨n, ⟨hn, hna⟩, rfl⟩
      exact ⟨⟨n, hn, rfl⟩, hna⟩
    · rintro ⟨⟨n, hn, rfl⟩, hya⟩
      exact ⟨n, ⟨hn, hya⟩, rfl⟩
  have hinfpre : ∀ s a : Set ℕ, (ψ '' s ∩ a).Infinite → (s ∩ ψ ⁻¹' a).Infinite := by
    intro s a h hfin
    apply h
    rw [← hpre s a]
    exact hfin.image ψ
  have htrans : ∀ (ξ : Ordinal.{0}) (s : Set ℕ), ξ < κ.ord → Shatters (A ξ) (ψ '' s) →
      Shatters (transportFamily ψ (A ξ)) s := by
    intro ξ s hξ hsh
    unfold Shatters at hsh
    obtain ⟨a, ha, a', ha', haa', hi, hi'⟩ := hsh
    have hfin : (a ∩ a').Finite := (hA ξ hξ).1.2.1.2 a ha a' ha' haa'
    unfold Shatters transportFamily
    refine ⟨ψ ⁻¹' a, ⟨a, ⟨ha, ?_⟩, rfl⟩, ψ ⁻¹' a', ⟨a', ⟨ha', ?_⟩, rfl⟩, ?_,
      hinfpre s a hi, hinfpre s a' hi'⟩
    · exact Set.Infinite.mono (fun y (hy : y ∈ s ∩ ψ ⁻¹' a) => hy.2) (hinfpre s a hi)
    · exact Set.Infinite.mono (fun y (hy : y ∈ s ∩ ψ ⁻¹' a') => hy.2) (hinfpre s a' hi')
    · intro heq
      have hsame : ψ '' s ∩ a = ψ '' s ∩ a' := by
        rw [← hpre s a, ← hpre s a', heq]
      apply hi
      apply Set.Finite.subset hfin
      intro y hy
      refine ⟨hy.2, ?_⟩
      have hy' : y ∈ ψ '' s ∩ a' := by
        rw [← hsame]
        exact hy
      exact hy'.2
  have hK : ∀ ξ : Ordinal.{0}, ∃ T : Set (Set ℕ), ξ < κ.ord →
      (transportFamily ψ (A ξ)).Nonempty →
      (IsMADFamily T ∧ #T = Cardinal.continuum ∧
        ∀ s : Set ℕ, Shatters (transportFamily ψ (A ξ)) s → Shatters T s) := by
    intro ξ
    by_cases h : ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty
    · obtain ⟨T, hT⟩ := exists_mad_replacing (hPAD ξ h.1) h.2
      exact ⟨T, fun _ _ => hT⟩
    · exact ⟨∅, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩
  choose Tf hTf using hK
  have hshat : IsShatteringFamily
      (Tf '' {ξ : Ordinal.{0} | ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty}) := by
    refine ⟨?_, ?_⟩
    · rintro T ⟨ξ, ⟨hξ, hne⟩, rfl⟩
      exact ⟨(hTf ξ hξ hne).1, (hTf ξ hξ hne).2.1⟩
    · intro x hx
      have hxi : x.Infinite := ((mem_infSubsets_nat _ _).1 hx).2
      have hyi : (ψ '' x).Infinite := Set.Infinite.image hψinj.injOn hxi
      have hyz : ψ '' x ⊆ z := by
        rintro _ ⟨n, -, rfl⟩
        exact hψmem n
      obtain ⟨ξ, hξ, hsh⟩ := hQ (ψ '' x) hyz hyi
      have hsh' := htrans ξ x hξ hsh
      have hne : (transportFamily ψ (A ξ)).Nonempty := by
        unfold Shatters at hsh'
        obtain ⟨p, hp, -⟩ := hsh'
        exact ⟨p, hp⟩
      exact ⟨Tf ξ, ⟨ξ, ⟨hξ, hne⟩, rfl⟩, (hTf ξ hξ hne).2.2 x (htrans ξ x hξ hsh)⟩
  have hHcard := card_image_Iio_le κ
    {ξ : Ordinal.{0} | ξ < κ.ord ∧ (transportFamily ψ (A ξ)).Nonempty}
    (fun ξ hξ => hξ.1) Tf
  exact lt_irrefl κ (lt_of_lt_of_le hκ (le_trans (shatteringNumber_le_of_witness hshat) hHcard))

/-- A good set: an infinite subset of `ℕ` such that for every index `ξ < κ.ord` some member of `A ξ`
almost contains it. -/
private def IsGoodSet (κ : Cardinal.{0}) (A : Ordinal.{0} → Set (Set ℕ)) (y : Set ℕ) : Prop :=
  y ∈ infSubsets (Set.univ : Set ℕ) ∧ ∀ ξ < κ.ord, ∃ a ∈ A ξ, AlmostSubset y a

/-- Every infinite set has an infinite subset that is good. -/
private theorem exists_good_subset (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum)
    (z : Set ℕ) (hz : z.Infinite) : ∃ y, y ⊆ z ∧ IsGoodSet κ A y := by
  by_contra hno
  refine false_of_shatter_cover κ hκ A hA z hz (fun y hyz hyi => ?_)
  have hyi' : y ∈ infSubsets (Set.univ : Set ℕ) := (mem_infSubsets_nat _ _).2 ⟨Set.subset_univ _, hyi⟩
  have hex : ∃ ξ < κ.ord, ¬ ∃ a ∈ A ξ, AlmostSubset y a := by
    by_contra hc
    refine hno ⟨y, hyz, hyi', fun ξ hξ => ?_⟩
    by_contra hc2
    exact hc ⟨ξ, hξ, hc2⟩
  obtain ⟨ξ, hξ, hnex⟩ := hex
  refine ⟨ξ, hξ, ?_⟩
  by_contra hns
  exact hnex ((not_shatters_iff_exists_almostSubset (hA ξ hξ).1 hyi').1 hns)

/-- Halbeisen 9.16. Suppose `κ < 𝔥` and, for each ordinal `ξ` below `κ.ord`, `A ξ` is a mad family of
cardinality `𝔠`. Then some mad family of cardinality `𝔠` refines every `A ξ`. -/
theorem exists_mad_refining_of_lt_shatteringNumber
    (κ : Cardinal.{0}) (hκ : κ < shatteringNumber)
    (A : Ordinal.{0} → Set (Set ℕ))
    (hA : ∀ ξ < κ.ord, IsMADFamily (A ξ) ∧ #(A ξ) = Cardinal.continuum) :
    ∃ A' : Set (Set ℕ), IsMADFamily A' ∧ #A' = Cardinal.continuum ∧
      ∀ ξ < κ.ord, Refines A' (A ξ) := by
  have hgood : ∀ z : Set ℕ, ∃ y : Set ℕ, z.Infinite → (y ⊆ z ∧ IsGoodSet κ A y) := by
    intro z
    by_cases hz : z.Infinite
    · obtain ⟨y, hy, hg⟩ := exists_good_subset κ hκ A hA z hz
      exact ⟨y, fun _ => ⟨hy, hg⟩⟩
    · exact ⟨∅, fun h => absurd h hz⟩
  choose g hg using hgood
  obtain ⟨M0, hM0, hM0c⟩ := exists_mad_family_card_continuum
  have hM0inf : ∀ z ∈ M0, z.Infinite := fun z hz => ((mem_infSubsets_nat _ _).1 (hM0.2.1.1 hz)).2
  have hUpair : PairAD (g '' M0) := by
    rintro _ ⟨z, hz, rfl⟩ _ ⟨z', hz', rfl⟩ hne
    have hzz : z ≠ z' := fun h => hne (by rw [h])
    obtain ⟨h1, -⟩ := hg z (hM0inf z hz)
    obtain ⟨h2, -⟩ := hg z' (hM0inf z' hz')
    have hfin : (z ∩ z').Finite := hM0.2.1.2 z hz z' hz' hzz
    show (g z ∩ g z').Finite
    exact Set.Finite.subset hfin (Set.inter_subset_inter h1 h2)
  have hUX : g '' M0 ⊆ {y | IsGoodSet κ A y} := by
    rintro _ ⟨z, hz, rfl⟩
    exact (hg z (hM0inf z hz)).2
  have hinjg : Set.InjOn g M0 := by
    intro z hz z' hz' hgz
    by_contra hne
    have hfin : (z ∩ z').Finite := hM0.2.1.2 z hz z' hz' hne
    obtain ⟨h1, hG⟩ := hg z (hM0inf z hz)
    obtain ⟨h2, -⟩ := hg z' (hM0inf z' hz')
    have hgi : (g z).Infinite := ((mem_infSubsets_nat _ _).1 hG.1).2
    apply hgi
    apply hfin.subset
    intro x hx
    refine ⟨h1 hx, ?_⟩
    have hx' : x ∈ g z' := by
      rw [← hgz]
      exact hx
    exact h2 hx'
  have hcard : #(g '' M0) = Cardinal.continuum := by
    rw [Cardinal.mk_image_eq_of_injOn _ _ hinjg, hM0c]
  obtain ⟨M, hUM, hMX, hMpair, hMmax⟩ :=
    exists_maximal_pairwiseAD {y | IsGoodSet κ A y} (g '' M0) hUpair hUX
  have hUinf : (g '' M0).Infinite := infinite_of_card_eq_continuum hcard
  have hMinf : M.Infinite := Set.Infinite.mono hUM hUinf
  have hMsub : M ⊆ infSubsets (Set.univ : Set ℕ) := fun y hy => (show IsGoodSet κ A y from hMX hy).1
  have hmaxAll : ∀ B : Set (Set ℕ), IsAlmostDisjointFamily B → M ⊆ B → B = M := by
    intro B hB hMB
    refine Set.Subset.antisymm ?_ hMB
    intro y hyB
    by_contra hyM
    have hyinf : y.Infinite := ((mem_infSubsets_nat _ _).1 (hB.1 hyB)).2
    obtain ⟨y', hy'y, hy'G⟩ := exists_good_subset κ hκ A hA y hyinf
    have hY' : insert y' M ⊆ {y | IsGoodSet κ A y} := Set.insert_subset_iff.2 ⟨hy'G, hMX⟩
    have hPair' : PairAD (insert y' M) := by
      intro a ha b hb hab
      rcases Set.mem_insert_iff.1 ha with ha' | ha <;> rcases Set.mem_insert_iff.1 hb with hb' | hb
      · exact absurd (ha'.trans hb'.symm) hab
      · rw [ha']
        have hbne : b ≠ y := fun h => hyM (by rw [← h]; exact hb)
        exact Set.Finite.subset (hB.2 b (hMB hb) y hyB hbne) (fun t ht => ⟨ht.2, hy'y ht.1⟩)
      · rw [hb']
        have hane : a ≠ y := fun h => hyM (by rw [← h]; exact ha)
        show (a ∩ y').Finite
        rw [Set.inter_comm]
        exact Set.Finite.subset (hB.2 a (hMB ha) y hyB hane) (fun t ht => ⟨ht.2, hy'y ht.1⟩)
      · exact hMpair a ha b hb hab
    have hMle : insert y' M = M := hMmax (insert y' M) hY' hPair' (Set.subset_insert _ _)
    have hy'M : y' ∈ M := by
      have hmem : y' ∈ insert y' M := Set.mem_insert _ _
      rw [hMle] at hmem
      exact hmem
    have hyne : y' ≠ y := fun h => hyM (by rw [← h]; exact hy'M)
    obtain ⟨hy'mem, -⟩ := hy'G
    have hy'inf : y'.Infinite := ((mem_infSubsets_nat _ _).1 hy'mem).2
    apply hy'inf
    have hfin : (y' ∩ y).Finite := hB.2 y' (hMB hy'M) y hyB hyne
    rw [← Set.inter_eq_left.2 hy'y]
    exact hfin
  have hMad : IsMADFamily M := ⟨hMinf, ⟨hMsub, hMpair⟩, hmaxAll⟩
  have hMc : #M = Cardinal.continuum := by
    apply le_antisymm
    · exact le_trans (Cardinal.mk_le_mk_of_subset hMsub) mk_infSubsets_le_continuum
    · rw [← hcard]
      exact Cardinal.mk_le_mk_of_subset hUM
  refine ⟨M, hMad, hMc, fun ξ hξ y hy => ?_⟩
  obtain ⟨-, hG⟩ : IsGoodSet κ A y := hMX hy
  exact hG ξ hξ

end Halbeisen
