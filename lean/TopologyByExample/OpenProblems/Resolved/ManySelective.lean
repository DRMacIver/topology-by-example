/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InequivalentUltrafilters
public import TopologyByExample.OpenProblems.Resolved.TowerTree
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Spaces.OmegaOne

/-!
# Many inequivalent selective ultrafilters

Under the continuum hypothesis there are `2 ^ 𝔠` free selective ultrafilters on the natural
numbers, no two of which are isomorphic. For every branch of the full binary tree of height `ω₁`
one constructs a tower of infinite sets: at step `ξ` one shrinks a pseudo-intersection of the
earlier sets so that the function number `ξ` becomes constant or injective, and then takes one of
two disjoint infinite subsets. This is a well-known construction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


@[expose] public section

open Set Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.SelectiveLimits

open TopologyByExample.UltrafilterProperties TopologyByExample.CardinalCharacteristics
open FinitePowerDrop (Equivalent exists_injOn_map_of_map_eq)
open PathSpace (AlmostSub exists_half)

/-- Any infinite set has two disjoint infinite subsets, on both of which a given function is
constant or injective. -/
theorem exists_step {S : Set ℕ} (hS : S.Infinite) (f : ℕ → ℕ) : ∃ H : Bool → Set ℕ,
    (∀ i, H i ⊆ S ∧ (H i).Infinite ∧ ((∃ k, ∀ n ∈ H i, f n = k) ∨ InjOn f (H i))) ∧
      Disjoint (H false) (H true) := by
  obtain ⟨S', hS', hinf, hf⟩ : ∃ S' ⊆ S, S'.Infinite ∧
      ((∃ k, ∀ n ∈ S', f n = k) ∨ InjOn f S') := by
    by_cases hfin : (f '' S).Finite
    · obtain ⟨k, hk⟩ : ∃ k, (S ∩ f ⁻¹' {k}).Infinite := by
        by_contra! hcon
        refine hS ((hfin.biUnion fun k _ ↦ hcon k).subset fun n hn ↦ ?_)
        exact mem_iUnion₂.2 ⟨f n, mem_image_of_mem f hn, hn, rfl⟩
      exact ⟨S ∩ f ⁻¹' {k}, inter_subset_left, hk, Or.inl ⟨k, fun n hn ↦ hn.2⟩⟩
    · obtain ⟨S', hS', hb⟩ := (surjOn_image f S).exists_bijOn_subset
      refine ⟨S', hS', fun h ↦ hfin ?_, Or.inr hb.injOn⟩
      rw [← hb.image_eq]
      exact h.image f
  obtain ⟨E, hE, h1, h2⟩ := exists_half hinf
  refine ⟨fun i ↦ if i then E else S' \ E, fun i ↦ ?_, disjoint_sdiff_left⟩
  cases i
  · exact ⟨sdiff_subset.trans hS', h2, hf.imp (fun ⟨k, hk⟩ ↦ ⟨k, fun n hn ↦ hk n hn.1⟩)
      fun h ↦ h.mono sdiff_subset⟩
  · exact ⟨hE.trans hS', h1, hf.imp (fun ⟨k, hk⟩ ↦ ⟨k, fun n hn ↦ hk n (hE hn)⟩)
      fun h ↦ h.mono hE⟩

open Classical in
/-- A pseudo-intersection of a family of sets, if there is one. -/
noncomputable def pseudo (F : Set (Set ℕ)) : Set ℕ :=
  if h : HasPseudoIntersection F then h.choose else univ

open Classical in
/-- One of the two sets of `exists_step`. -/
noncomputable def shrink (f : ℕ → ℕ) (i : Bool) (S : Set ℕ) : Set ℕ :=
  if h : S.Infinite then (exists_step h f).choose i else S

/-- The tower which belongs to the branch `b`. -/
noncomputable def tower (e : OmegaOne → ℕ → ℕ) (b : OmegaOne → Bool) : OmegaOne → Set ℕ :=
  WellFoundedLT.fix fun ξ A ↦
    shrink (e ξ) (b ξ) (pseudo (range fun η : Iio ξ ↦ A η.val η.property))

theorem tower_eq (e : OmegaOne → ℕ → ℕ) (b : OmegaOne → Bool) (ξ : OmegaOne) :
    tower e b ξ = shrink (e ξ) (b ξ) (pseudo (range fun η : Iio ξ ↦ tower e b η.val)) :=
  WellFoundedLT.fix_eq _ _

theorem tower_spec (e : OmegaOne → ℕ → ℕ) (b : OmegaOne → Bool) (ξ : OmegaOne) :
    (pseudo (range fun η : Iio ξ ↦ tower e b η.val)).Infinite ∧ (tower e b ξ).Infinite ∧
      ∀ η < ξ, AlmostSub (tower e b ξ) (tower e b η) := by
  classical
  induction ξ using WellFoundedLT.induction with
  | ind ξ ih =>
    have hpi : HasPseudoIntersection (range fun η : Iio ξ ↦ tower e b η.val) := by
      refine hasPseudoIntersection_of_countable (fun G hG ↦ ?_) ?_
      · rcases G.eq_empty_or_nonempty with rfl | hne
        · simpa using infinite_univ
        have : Nonempty (Iio ξ) := by
          obtain ⟨x, hx⟩ := hne
          obtain ⟨η, -⟩ := hG hx
          exact ⟨η⟩
        choose! η hη using fun x (hx : x ∈ G) ↦ hG hx
        dsimp only at hη
        obtain ⟨x₀, hx₀, hmax⟩ := G.exists_max_image (fun x ↦ (η x).val) hne
        have h1 (x) (hx : x ∈ G) : AlmostSub x₀ x := by
          rw [← hη x hx, ← hη x₀ hx₀]
          rcases (hmax x hx).eq_or_lt with h | h
          · rw [h]
            exact AlmostSub.refl _
          · exact (ih _ (η x₀).property).2.2 _ h
        have h2 : x₀.Infinite := by
          rw [← hη x₀ hx₀]
          exact (ih _ (η x₀).property).2.1
        refine fun hfin ↦ h2 ((hfin.union (G.finite_toSet.biUnion h1)).subset fun a ha ↦ ?_)
        by_cases h3 : a ∈ ⋂ x ∈ G, x
        · exact Or.inl h3
        · simp only [mem_iInter, not_forall] at h3
          obtain ⟨x, hx, hax⟩ := h3
          exact Or.inr (mem_iUnion₂.2 ⟨x, hx, ha, hax⟩)
      · have : Countable (Iio ξ) := (OmegaOne.countable_Iio ξ).to_subtype
        exact countable_range _
    have hP : pseudo (range fun η : Iio ξ ↦ tower e b η.val) = hpi.choose := dite_eq_left hpi
    have hPinf : (pseudo (range fun η : Iio ξ ↦ tower e b η.val)).Infinite := by
      rw [hP]
      exact hpi.choose_spec.1
    have hstep := (exists_step hPinf (e ξ)).choose_spec.1 (b ξ)
    have heq : tower e b ξ = (exists_step hPinf (e ξ)).choose (b ξ) := by
      rw [tower_eq]
      exact dite_eq_left hPinf
    refine ⟨hPinf, by rw [heq]; exact hstep.2.1, fun η hη ↦ ?_⟩
    have h1 : AlmostSub hpi.choose (tower e b η) := hpi.choose_spec.2 _ ⟨⟨η, hη⟩, rfl⟩
    refine (AlmostSub.of_subset ?_).trans h1
    rw [heq, ← hP]
    exact hstep.1

theorem tower_const_or_inj (e : OmegaOne → ℕ → ℕ) (b : OmegaOne → Bool) (ξ : OmegaOne) :
    (∃ k, ∀ n ∈ tower e b ξ, e ξ n = k) ∨ InjOn (e ξ) (tower e b ξ) := by
  have h := (tower_spec e b ξ).1
  have heq : tower e b ξ = (exists_step h (e ξ)).choose (b ξ) := by
    rw [tower_eq]
    exact dite_eq_left h
  rw [heq]
  exact ((exists_step h (e ξ)).choose_spec.1 (b ξ)).2.2

theorem exists_disjoint_tower (e : OmegaOne → ℕ → ℕ) {b c : OmegaOne → Bool} (h : b ≠ c) :
    ∃ ξ, Disjoint (tower e b ξ) (tower e c ξ) := by
  obtain ⟨ξ, hξ, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := OmegaOne)) {ξ | b ξ ≠ c ξ}
    (Function.ne_iff.1 h)
  have hbc (η) (hη : η < ξ) : b η = c η := of_not_not fun h' ↦ hmin η h' hη
  have hag (η) (hη : η < ξ) : tower e b η = tower e c η := by
    induction η using WellFoundedLT.induction with
    | ind η ih =>
      rw [tower_eq, tower_eq, hbc η hη]
      congr 3
      exact funext fun ζ ↦ ih ζ ζ.property (lt_trans ζ.property hη)
  have hF : (range fun η : Iio ξ ↦ tower e b η.val) = range fun η : Iio ξ ↦ tower e c η.val :=
    congrArg range (funext fun η ↦ hag η η.property)
  have hinf := (tower_spec e c ξ).1
  have h1 : tower e b ξ = (exists_step hinf (e ξ)).choose (b ξ) := by
    rw [tower_eq, hF]
    exact dite_eq_left hinf
  have h2 : tower e c ξ = (exists_step hinf (e ξ)).choose (c ξ) := by
    rw [tower_eq]
    exact dite_eq_left hinf
  have hd := (exists_step hinf (e ξ)).choose_spec.2
  refine ⟨ξ, ?_⟩
  rw [h1, h2]
  have hne : b ξ ≠ c ξ := hξ
  cases hb : b ξ <;> cases hc : c ξ
  · exact absurd (hb.trans hc.symm) hne
  · exact hd
  · exact hd.symm
  · exact absurd (hb.trans hc.symm) hne

/-- A free ultrafilter which contains the tower of a branch. -/
theorem exists_ultrafilter (e : OmegaOne → ℕ → ℕ) (b : OmegaOne → Bool) :
    ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ ∀ ξ, tower e b ξ ∈ U := by
  let F : Filter ℕ :=
    { sets := {S | ∃ ξ, AlmostSub (tower e b ξ) S}
      univ_sets := ⟨Classical.arbitrary _, AlmostSub.of_subset (subset_univ _)⟩
      sets_of_superset := fun ⟨ξ, h⟩ hST ↦ ⟨ξ, h.trans (AlmostSub.of_subset hST)⟩
      inter_sets := by
        rintro S S' ⟨ξ, h⟩ ⟨η, h'⟩
        have key (ζ) (hξ : ξ ≤ ζ) : AlmostSub (tower e b ζ) S := by
          rcases hξ.eq_or_lt with rfl | hlt
          · exact h
          · exact ((tower_spec e b ζ).2.2 ξ hlt).trans h
        have key' (ζ) (hη : η ≤ ζ) : AlmostSub (tower e b ζ) S' := by
          rcases hη.eq_or_lt with rfl | hlt
          · exact h'
          · exact ((tower_spec e b ζ).2.2 η hlt).trans h'
        have h1 : (tower e b (max ξ η) \ S ∪ tower e b (max ξ η) \ S').Finite :=
          (key _ (le_max_left _ _)).union (key' _ (le_max_right _ _))
        refine ⟨max ξ η, h1.subset ?_⟩
        rintro a ⟨ha, ha'⟩
        by_cases h1 : a ∈ S
        · exact Or.inr ⟨ha, fun h2 ↦ ha' ⟨h1, h2⟩⟩
        · exact Or.inl ⟨ha, h1⟩ }
  have hF : F.NeBot := by
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨ξ, hξ⟩ : ∅ ∈ F := h ▸ mem_bot
    refine (tower_spec e b ξ).2.1 ?_
    rwa [AlmostSub, sdiff_empty] at hξ
  refine ⟨Ultrafilter.of F, fun S hS ↦ Ultrafilter.of_le F ?_, fun ξ ↦ Ultrafilter.of_le F
    ⟨ξ, AlmostSub.refl _⟩⟩
  exact ⟨Classical.arbitrary _, (mem_cofinite.1 hS).subset fun a ha ↦ ha.2⟩

private theorem mk_omegaOne : #OmegaOne = (ℵ₁ : Cardinal.{0}) := by
  simp [OmegaOne]

/-- Under the continuum hypothesis there are `2 ^ 𝔠` free selective ultrafilters. -/
theorem two_pow_le_mk_selective (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) :
    (2 : Cardinal.{0}) ^ 𝔠 ≤
      #{U : Ultrafilter ℕ | (U : Filter ℕ) ≤ cofinite ∧ IsSelective U} := by
  have hcard : #OmegaOne = #(ℕ → ℕ) := by
    rw [mk_omegaOne, ← hCH]
    simp
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  choose U hU hUt using exists_ultrafilter e
  have hsel (b) : IsSelective (U b) := fun f ↦ by
    refine ⟨tower e b (e.symm f), hUt b _, ?_⟩
    have := tower_const_or_inj e b (e.symm f)
    rwa [e.apply_symm_apply] at this
  have hinj : Function.Injective U := fun b c h ↦ by
    by_contra hbc
    obtain ⟨ξ, hξ⟩ := exists_disjoint_tower e hbc
    have h1 := inter_mem (hUt b ξ) (h ▸ hUt c ξ)
    rw [hξ.inter_eq] at h1
    exact (U b).empty_notMem h1
  have h1 : #(OmegaOne → Bool) = 2 ^ 𝔠 := by
    rw [← power_def, mk_omegaOne, hCH, mk_bool]
  rw [← h1]
  exact mk_le_of_injective (f := fun b ↦ (⟨U b, hU b, hsel b⟩ :
    {U : Ultrafilter ℕ | (U : Filter ℕ) ≤ cofinite ∧ IsSelective U}))
    fun b c h ↦ hinj (congrArg Subtype.val h)

theorem equivalent_refl (U : Ultrafilter ℕ) : Equivalent U U :=
  ⟨id, univ, univ_mem, injOn_id _, U.map_id.symm⟩

/-- Under the continuum hypothesis there are `2 ^ 𝔠` pairwise inequivalent free selective
ultrafilters. -/
theorem exists_many (hCH : 𝔠 = (ℵ₁ : Cardinal.{0})) : ∃ D : Set (Ultrafilter ℕ),
    #D = (2 : Cardinal.{0}) ^ 𝔠 ∧ (∀ d ∈ D, (d : Filter ℕ) ≤ cofinite ∧ IsSelective d) ∧
      ∀ d ∈ D, ∀ d' ∈ D, Equivalent d d' → d = d' := by
  let S := {U : Ultrafilter ℕ // (U : Filter ℕ) ≤ cofinite ∧ IsSelective U}
  let r : Setoid S :=
    { r := fun U V ↦ Equivalent U.val V.val
      iseqv := ⟨fun U ↦ equivalent_refl _, fun h ↦ h.symm, fun h h' ↦ h.trans h'⟩ }
  have hfib (q : Quotient r) : #((Quotient.mk r) ⁻¹' {q}) ≤ 𝔠 := by
    have h1 : (Subtype.val '' ((Quotient.mk r) ⁻¹' {q})) ⊆
        range fun f : ℕ → ℕ ↦ q.out.val.map f := by
      rintro _ ⟨V, hV, rfl⟩
      have h2 : Quotient.mk r q.out = Quotient.mk r V := (Quotient.out_eq q).trans hV.symm
      obtain ⟨f, -, -, -, h⟩ : Equivalent q.out.val V.val := Quotient.exact h2
      exact ⟨f, h.symm⟩
    rw [← mk_image_eq Subtype.val_injective]
    refine (mk_le_mk_of_subset h1).trans (mk_range_le.trans ?_)
    simp
  have hle : (2 : Cardinal.{0}) ^ 𝔠 ≤ #(Quotient r) := by
    by_contra! hlt
    have h1 := (two_pow_le_mk_selective hCH).trans (mk_le_mk_mul_of_mk_preimage_le _ hfib)
    exact absurd h1 (not_le.2 (mul_lt_of_lt (aleph0_le_continuum.trans (cantor _).le) hlt
      (cantor _)))
  refine ⟨range fun q : Quotient r ↦ q.out.val, ?_, ?_, ?_⟩
  · have hinj : Function.Injective fun q : Quotient r ↦ q.out.val := fun q q' h ↦
      Quotient.out_injective (Subtype.ext h)
    rw [mk_range_eq _ hinj]
    refine le_antisymm ((mk_quotient_le).trans ((mk_subtype_le _).trans ?_)) hle
    have h1 : Function.Injective fun U : Ultrafilter ℕ ↦ (U : Filter ℕ).sets := fun U V h ↦
      Ultrafilter.coe_injective (Filter.filter_eq h)
    refine (mk_le_of_injective h1).trans ?_
    rw [mk_set, mk_set, mk_nat, two_power_aleph0]
  · rintro _ ⟨q, rfl⟩
    exact q.out.property
  · rintro _ ⟨q, rfl⟩ _ ⟨q', rfl⟩ h
    have h1 : Quotient.mk r q.out = Quotient.mk r q'.out := Quotient.sound h
    rw [Quotient.out_eq, Quotient.out_eq] at h1
    exact congrArg (fun q ↦ (Quotient.out q).val) h1

end TopologyByExample.OpenProblems.Resolved.SelectiveLimits

end
