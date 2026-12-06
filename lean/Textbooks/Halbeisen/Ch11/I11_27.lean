/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch11
import Halbeisen.Ch11.I11_13

/-!
# Halbeisen 11.27: Ramsey ultrafilters are Rudin–Keisler minimal among free ultrafilters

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

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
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
