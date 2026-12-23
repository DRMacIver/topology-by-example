/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.SplittingColumns

/-!
# An equivalent form of the splitting columns condition

The splitting columns condition speaks of sequences of filters which agree on larger and larger
families of sets of naturals. It is equivalent to a condition on a single free filter `F` and a
single dense family `K` of infinite sets: some family `C` of fewer than `𝔠` sets is such that, if
`A ∈ F` and all members of `C` which contain `B` belong to `F`, then a member of `K` meets both `A`
and `B` in infinite sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

/-- The *reflecting columns* condition. Every cardinal `κ < 𝔠` satisfies `2 ^ κ ≤ 𝔠`. For every free
filter `F` and every family `K` such that each infinite set contains an infinite member of `K`,
there is a family `C` of fewer than `𝔠` sets with the following property. If `A ∈ F`, and all
members of `C` which contain `B` belong to `F`, then some member of `K` meets `A` and `B` in
infinite sets. -/
@[expose] def ReflectingColumns : Prop :=
  (∀ κ < (𝔠 : Cardinal.{0}), 2 ^ κ ≤ (𝔠 : Cardinal.{0})) ∧
    ∀ (F : Filter ℕ) (K : Set (Set ℕ)), F.NeBot → F ≤ cofinite →
      (∀ S : Set ℕ, S.Infinite → ∃ T ∈ K, T ⊆ S ∧ T.Infinite) →
      ∃ C : Set (Set ℕ), #C < 𝔠 ∧ ∀ A ∈ F, ∀ B : Set ℕ, (∀ E ∈ C, B ⊆ E → E ∈ F) →
        ∃ T ∈ K, (T ∩ A).Infinite ∧ (T ∩ B).Infinite

/-- If `2 ^ κ ≤ 𝔠` for all `κ < 𝔠` then `𝔠` is regular. -/
private theorem continuum_le_cof (h : ∀ κ < (𝔠 : Cardinal.{0}), 2 ^ κ ≤ (𝔠 : Cardinal.{0})) :
    (𝔠 : Cardinal.{0}) ≤ (𝔠 : Cardinal.{0}).ord.cof := by
  by_contra! hc
  have h₁ := lt_power_cof_ord aleph0_le_continuum
  have h₂ : (𝔠 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}).ord.cof ≤ 𝔠 := by
    rw [← two_power_aleph0, ← power_mul, two_power_aleph0]
    exact h _ (mul_lt_of_lt aleph0_le_continuum aleph0_lt_continuum hc)
  exact absurd h₁ h₂.not_gt

/-- The initial segments of an enumeration of the sets of naturals. -/
private theorem exists_cover : ∃ C : (𝔠 : Cardinal.{0}).ord.ToType → Set (Set ℕ),
    Monotone C ∧ (∀ i, #(C i) < 𝔠) ∧ ∀ E, ∃ i, E ∈ C i := by
  have he : #(Set ℕ) = #((𝔠 : Cardinal.{0}).ord.ToType) := by
    rw [mk_ord_toType, mk_set, mk_nat, two_power_aleph0]
  obtain ⟨e⟩ := Cardinal.eq.mp he
  refine ⟨fun i ↦ {E | e E ≤ i}, fun i j hij E hE ↦ le_trans hE hij, fun i ↦ ?_,
    fun E ↦ ⟨e E, le_refl (e E)⟩⟩
  have h : #{E | e E ≤ i} ≤ #(Iio i) + 1 := by
    have h₁ : #{E | e E ≤ i} ≤ #(Iic i) := mk_le_of_injective (f := fun E ↦ ⟨e E.val, E.property⟩)
      fun E E' h ↦ Subtype.ext (e.injective (congrArg Subtype.val h))
    refine h₁.trans ?_
    rw [← insert_Iio]
    exact mk_insert_le
  exact h.trans_lt (add_lt_of_lt aleph0_le_continuum
    ((mk_Iio_lt i (by simp)).trans_eq (mk_ord_toType _)) (one_lt_aleph0.trans aleph0_lt_continuum))

theorem ReflectingColumns.splittingColumns (h : ReflectingColumns) : SplittingColumns := by
  obtain ⟨hp, h⟩ := h
  obtain ⟨C, hC, hc, hE⟩ := exists_cover
  refine ⟨hp, C, hC, hc, hE, fun L L' hL hLc _ hLL A B hA hB ↦ ?_⟩
  by_contra! hno
  obtain ⟨D, hD, hAB⟩ := h L {T | ∀ i, (T ∩ A i).Infinite → ¬ (T ∩ B i).Infinite} hL hLc
    fun S hS ↦ by
      obtain ⟨M, hM, hMi, h⟩ := hno S hS
      exact ⟨M, fun i h₁ ↦ (h i h₁).not_infinite, hM, hMi⟩
  choose g hg using hE
  obtain ⟨i, hi⟩ : ∃ i, ∀ E ∈ D, g E ≤ i := by
    have hs : #(g '' D) < (𝔠 : Cardinal.{0}).ord.cof :=
      (mk_image_le.trans_lt hD).trans_le (continuum_le_cof hp)
    rw [← Ordinal.cof_toType] at hs
    obtain ⟨i, hi⟩ := not_isCofinal_iff.mp fun h ↦ (Order.cof_le h).not_gt hs
    exact ⟨i, fun E hE ↦ (hi _ (mem_image_of_mem _ hE)).le⟩
  obtain ⟨T, hT, h₁, h₂⟩ := hAB (A i) (hA i) (B i) fun E hE hBE ↦
    (hLL i E (hC (hi E hE) (hg E))).mpr (mem_of_superset (hB i) hBE)
  exact hT i h₁ h₂

/-- The members of a family of sets, enlarged by the complement of a finite intersection of members
and by a finite initial segment. -/
private def enlarge (C : Set (Set ℕ)) : Set (Set ℕ) :=
  range fun p : ↥(insert ∅ C) × Finset C × ℕ ↦ p.1.val ∪ (⋂ E ∈ p.2.1, E.val)ᶜ ∪ Iio p.2.2

private theorem mk_enlarge {C : Set (Set ℕ)} (hC : #C < 𝔠) : #(enlarge C) < 𝔠 := by
  have h : #(Finset C) < 𝔠 := by
    rcases finite_or_infinite C with hf | hi
    · exact (lt_aleph0_of_finite _).trans aleph0_lt_continuum
    · rwa [mk_finset_of_infinite]
  have h₁ : #↥(insert ∅ C) < 𝔠 := mk_insert_le.trans_lt
    (add_lt_of_lt aleph0_le_continuum hC (one_lt_aleph0.trans aleph0_lt_continuum))
  refine mk_range_le.trans_lt ?_
  simp only [mk_prod, lift_id, mk_nat]
  exact mul_lt_of_lt aleph0_le_continuum h₁
    (mul_lt_of_lt aleph0_le_continuum h aleph0_lt_continuum)

/-- If all members of the enlarged family which contain `B` belong to the free filter `F`, then
some free filter agrees with `F` on the family and contains `B`. -/
private theorem exists_filter {F : Filter ℕ} (hF : F.NeBot) (hFc : F ≤ cofinite) {C : Set (Set ℕ)}
    {B : Set ℕ} (h : ∀ E ∈ enlarge C, B ⊆ E → E ∈ F) :
    ∃ F' : Filter ℕ, (F'.NeBot ∧ F' ≤ cofinite) ∧ (∀ E ∈ C, E ∈ F ↔ E ∈ F') ∧ B ∈ F' := by
  classical
  let F' : Filter ℕ := generate {E | E ∈ C ∧ E ∈ F} ⊓ cofinite ⊓ 𝓟 B
  have key {E : Set ℕ} (hE : E ∈ insert ∅ C) (hE' : E ∈ F') : E ∈ F := by
    obtain ⟨V, hV, hVE⟩ := mem_inf_principal.mp hE' |> fun h ↦ (⟨_, h, fun _ hx ↦ hx⟩ :
      ∃ V ∈ generate {E | E ∈ C ∧ E ∈ F} ⊓ cofinite, V ⊆ {x | x ∈ B → x ∈ E})
    obtain ⟨V₁, h₁, V₂, h₂, rfl⟩ := mem_inf_iff.mp hV
    obtain ⟨s, hs, hsf, hsV⟩ := mem_generate_iff.mp h₁
    obtain ⟨n, hn⟩ := (mem_cofinite.mp h₂).bddAbove
    let t : Finset C := (hsf.toFinset).subtype (· ∈ C)
    have ht : (⋂ E ∈ t, E.val) ⊆ V₁ := fun x hx ↦ hsV fun S hS ↦ by
      have := mem_iInter₂.mp hx ⟨S, (hs hS).1⟩ (by simpa [t] using hS)
      exact this
    have htF : (⋂ E ∈ t, E.val) ∈ F := by
      rw [biInter_finset_mem]
      intro S hS
      have : S.val ∈ s := by simpa [t] using hS
      exact (hs this).2
    have hm := h (E ∪ (⋂ E ∈ t, E.val)ᶜ ∪ Iio (n + 1)) ⟨(⟨E, hE⟩, t, n + 1), rfl⟩ fun x hx ↦ by
      by_cases h₁ : x ∈ ⋂ E ∈ t, E.val
      · by_cases h₂ : x ∈ V₂
        · exact .inl (.inl (hVE ⟨ht h₁, h₂⟩ hx))
        · exact .inr (Nat.lt_succ_of_le (hn h₂))
      · exact .inl (.inr h₁)
    have hco : (Iio (n + 1))ᶜ ∈ F := hFc (by simp)
    filter_upwards [hm, htF, hco] with x hx h₁ h₂
    rcases hx with (hx | hx) | hx
    exacts [hx, (hx h₁).elim, (h₂ hx).elim]
  refine ⟨F', ⟨⟨fun hb ↦ ?_⟩, inf_le_left.trans inf_le_right⟩, fun E hE ↦ ⟨fun hEF ↦ ?_,
    key (mem_insert_of_mem _ hE)⟩, mem_inf_of_right (mem_principal_self B)⟩
  · exact hF.ne (empty_mem_iff_bot.mp (key (mem_insert _ _) (hb ▸ mem_bot)))
  · exact mem_inf_of_left (mem_inf_of_left (mem_generate_of_mem ⟨hE, hEF⟩))

theorem SplittingColumns.reflectingColumns (h : SplittingColumns) : ReflectingColumns := by
  obtain ⟨hp, C, -, hc, -, h⟩ := h
  refine ⟨hp, fun F K hF hFc hK ↦ ?_⟩
  by_contra! hno
  choose A hA B hB hAB using fun i ↦ hno (enlarge (C i)) (mk_enlarge (hc i))
  choose L' hL' hLL hBL using fun i ↦ exists_filter hF hFc (hB i)
  obtain ⟨M₀, hM₀, hM⟩ := h F L' hF hFc hL' hLL A B hA hBL
  obtain ⟨T, hT, hTM, hTi⟩ := hK M₀ hM₀
  obtain ⟨i, h₁, h₂⟩ := hM T hTM hTi
  exact h₂ (hAB i T hT h₁)

/-- The splitting columns condition is equivalent to the reflecting columns condition. -/
theorem splittingColumns_iff : SplittingColumns ↔ ReflectingColumns :=
  ⟨SplittingColumns.reflectingColumns, ReflectingColumns.splittingColumns⟩

end TopologyByExample
