/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Order.OrderIsoNat

/-!
# Character and tightness of `wrb`-spaces

A Noetherian family of subinfinite rank all of whose members contain a point `x` is well
quasi-ordered by reverse inclusion, so its upwards closed subfamilies satisfy the descending chain
condition. A minimal upwards closed subfamily which cannot be refined by few neighbourhoods of `x`
is then split into few smaller subfamilies, using a small set with `x` in its closure. Hence `χ(X)
= t(X)` for every `T₁` `wrb`-space, which settles TBE-OP-4068 positively.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.WrbSpaces

open PearlTopologyProceedings1

variable {X : Type} [TopologicalSpace X]

/-- `𝒟` is refined by at most `t` open neighbourhoods of `x`. -/
def Good (t : Cardinal.{0}) (x : X) (𝒟 : Set (Set X)) : Prop :=
  ∃ 𝒞 : Set (Set X), #𝒞 ≤ t ∧ (∀ C ∈ 𝒞, IsOpen C ∧ x ∈ C) ∧ ∀ W ∈ 𝒟, ∃ C ∈ 𝒞, C ⊆ W

theorem Good.mono {t : Cardinal.{0}} {x : X} {𝒟 ℰ : Set (Set X)} (h : Good t x ℰ) (hs : 𝒟 ⊆ ℰ) :
    Good t x 𝒟 := by
  obtain ⟨𝒞, h1, h2, h3⟩ := h
  exact ⟨𝒞, h1, h2, fun W hW => h3 W (hs hW)⟩

theorem good_iUnion {t : Cardinal.{0}} (ht : ℵ₀ ≤ t) {x : X} {ι : Type} (hι : #ι ≤ t)
    {𝒟 : ι → Set (Set X)} (h : ∀ i, Good t x (𝒟 i)) : Good t x (⋃ i, 𝒟 i) := by
  choose 𝒞 h1 h2 h3 using h
  refine ⟨⋃ i, 𝒞 i, ?_, ?_, ?_⟩
  · calc #(⋃ i, 𝒞 i) ≤ #ι * ⨆ i, #(𝒞 i) := mk_iUnion_le _
      _ ≤ t * t := mul_le_mul' hι (ciSup_le' h1)
      _ = t := mul_eq_self ht
  · intro C hC
    obtain ⟨i, hi⟩ := mem_iUnion.1 hC
    exact h2 i C hi
  · intro W hW
    obtain ⟨i, hi⟩ := mem_iUnion.1 hW
    obtain ⟨C, hC, hCW⟩ := h3 i W hi
    exact ⟨C, mem_iUnion.2 ⟨i, hC⟩, hCW⟩

/-- `𝒟` is an upwards closed subfamily of `ℬ`. -/
def UpClosed (ℬ 𝒟 : Set (Set X)) : Prop :=
  𝒟 ⊆ ℬ ∧ ∀ W ∈ 𝒟, ∀ V ∈ ℬ, W ⊆ V → V ∈ 𝒟

omit [TopologicalSpace X] in
/-- The descending chain condition for upwards closed subfamilies. -/
theorem wellFounded_upClosed {ℬ : Set (Set X)} (hℬ : IsNoetherianSubinfRank ℬ) {x : X}
    (hx : ∀ U ∈ ℬ, x ∈ U) :
    WellFounded fun 𝒟 ℰ : {𝒟 : Set (Set X) // UpClosed ℬ 𝒟} => 𝒟.val ⊂ ℰ.val := by
  rw [wellFounded_iff_isEmpty_descending_chain]
  refine ⟨fun ⟨D, hD⟩ => ?_⟩
  have hanti : ∀ i j, i ≤ j → (D j).val ⊆ (D i).val := fun i j hij => by
    induction hij with
    | refl => exact Subset.rfl
    | step _ ih => exact (hD _).1.trans ih
  have hex : ∀ i, ∃ P ∈ (D i).val, P ∉ (D (i + 1)).val := fun i => exists_of_ssubset (hD i)
  choose P hP hP' using hex
  have hPB : ∀ i, P i ∈ ℬ := fun i => (D i).property.1 (hP i)
  have key : ∀ i j, i < j → ¬ P j ⊆ P i := fun i j hij hs =>
    hP' i ((D (i + 1)).property.2 _ (hanti _ _ hij (hP j)) _ (hPB i) hs)
  obtain ⟨g, hg | hg⟩ := exists_increasing_or_nonincreasing_subseq (fun A B : Set X => A ⊂ B) P
  · exact hℬ.1 ⟨fun n => P (g n), fun n => hPB _, fun n => hg n (n + 1) n.lt_succ_self⟩
  · have hinc : ∀ m n, m ≠ n → ¬ P (g m) ⊆ P (g n) := by
      intro m n hmn hs
      rcases lt_or_gt_of_ne hmn with h | h
      · refine hg m n h ⟨hs, key _ _ (g.strictMono h)⟩
      · exact key _ _ (g.strictMono h) hs
    have hinj : Function.Injective fun n => P (g n) := fun m n hmn => by
      by_contra hne
      exact hinc m n hne (Eq.subset hmn)
    have := hℬ.2 (range fun n => P (g n)) (by rintro _ ⟨n, rfl⟩; exact hPB _)
      (infinite_range_of_injective hinj) (by
        rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
        exact hinc m n fun h => hne (by rw [h]))
    have hmem : x ∈ ⋂₀ range fun n => P (g n) := by
      rintro _ ⟨n, rfl⟩
      exact hx _ (hPB _)
    rw [this] at hmem
    exact hmem

/-- One Noetherian family of subinfinite rank of neighbourhoods of `x` is refined by few
neighbourhoods. -/
theorem good_of_noetherian {t : Cardinal.{0}} (ht : ℵ₀ ≤ t) {x : X}
    (htight : ∀ A : Set X, x ∈ closure A → ∃ B ⊆ A, #B ≤ t ∧ x ∈ closure B)
    {ℬ : Set (Set X)} (hℬ : IsNoetherianSubinfRank ℬ) (hx : ∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) :
    Good t x ℬ := by
  suffices ∀ 𝒟 : {𝒟 : Set (Set X) // UpClosed ℬ 𝒟}, Good t x 𝒟.val from
    this ⟨ℬ, Subset.rfl, fun _ _ V hV _ => hV⟩
  intro 𝒟
  induction 𝒟 using (wellFounded_upClosed hℬ fun U hU => (hx U hU).2).induction with
  | _ 𝒟 ih =>
  by_cases hint : x ∈ interior (⋂₀ 𝒟.val)
  · refine ⟨{interior (⋂₀ 𝒟.val)}, ?_, ?_, ?_⟩
    · rw [mk_singleton]
      exact one_le_aleph0.trans ht
    · rintro _ rfl
      exact ⟨isOpen_interior, hint⟩
    · exact fun W hW => ⟨_, rfl, interior_subset.trans (sInter_subset_of_mem hW)⟩
  · have hcl : x ∈ closure (⋂₀ 𝒟.val)ᶜ := by
      rw [closure_compl]
      exact hint
    obtain ⟨B, hBA, hB, hxB⟩ := htight _ hcl
    have hex : ∀ b : B, ∃ U ∈ 𝒟.val, b.val ∉ U := fun b => by
      have := hBA b.property
      simpa only [mem_compl_iff, mem_sInter, not_forall, exists_prop] using this
    choose U hU hbU using hex
    have hgood : ∀ b : B, Good t x {W ∈ 𝒟.val | ¬ W ⊆ U b} := fun b => by
      refine ih ⟨{W ∈ 𝒟.val | ¬ W ⊆ U b}, fun W hW => 𝒟.property.1 hW.1, fun W hW V hV hWV =>
        ⟨𝒟.property.2 W hW.1 V hV hWV, fun h => hW.2 (hWV.trans h)⟩⟩ ?_
      exact ⟨fun W hW => hW.1, fun h => (h (hU b)).2 Subset.rfl⟩
    refine (good_iUnion ht hB hgood).mono fun W hW => ?_
    have hWx := hx W (𝒟.property.1 hW)
    obtain ⟨b, hbW, hbB⟩ := mem_closure_iff.1 hxB W hWx.1 hWx.2
    exact mem_iUnion.2 ⟨⟨b, hbB⟩, hW, fun h => hbU ⟨b, hbB⟩ (h hbW)⟩

/-- The infimum in the definition of tightness is attained. -/
theorem tight_spec (A : Set X) (x : X) (h : x ∈ closure A) :
    ∃ B ⊆ A, #B ≤ topTightness X ∧ x ∈ closure B := by
  have : topTightness X ∈ {κ : Cardinal.{0} | ∀ (A : Set X) (x : X), x ∈ closure A →
      ∃ B ⊆ A, #B ≤ κ ∧ x ∈ closure B} :=
    csInf_mem ⟨#X, fun A x hx => ⟨A, Subset.rfl, mk_set_le A, hx⟩⟩
  exact this A x h

/-- The infimum in the definition of the character at a point is attained. -/
theorem character_spec (x : X) : ∃ ℬ : Set (Set X),
    (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = topCharacterAt X x := by
  have : topCharacterAt X x ∈ {κ : Cardinal.{0} | ∃ ℬ : Set (Set X),
      (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
      (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ} :=
    csInf_mem ⟨_, {U | IsOpen U ∧ x ∈ U}, fun U hU => hU,
      fun U h1 h2 => ⟨U, ⟨h1, h2⟩, Subset.rfl⟩, rfl⟩
  exact this

theorem tightness_le_character : topTightness X ≤ topCharacter X := by
  refine csInf_le' fun A x hx => ?_
  obtain ⟨ℬ, h1, h2, h3⟩ := character_spec x
  have hex : ∀ U : ℬ, ∃ a, a ∈ U.val ∧ a ∈ A := fun U =>
    mem_closure_iff.1 hx U.val (h1 U.val U.property).1 (h1 U.val U.property).2
  choose a haU haA using hex
  refine ⟨range a, by rintro _ ⟨U, rfl⟩; exact haA U, ?_, ?_⟩
  · calc #(range a) ≤ #ℬ := mk_range_le
      _ = topCharacterAt X x := h3
      _ ≤ topCharacter X := le_ciSup (bddAbove_of_small (s := range fun x => topCharacterAt X x)) x
  · refine mem_closure_iff.2 fun O hO hxO => ?_
    obtain ⟨V, hV, hVO⟩ := h2 O hO hxO
    exact ⟨a ⟨V, hV⟩, hVO (haU ⟨V, hV⟩), mem_range_self _⟩

theorem characterAt_le_tightness [T1Space X] (hX : IsWrbSpace X) (x : X) :
    topCharacterAt X x ≤ topTightness X := by
  by_cases hiso : IsOpen ({x} : Set X)
  · have h1 : topCharacterAt X x ≤ 1 := by
      refine csInf_le' ⟨{{x}}, ?_, fun U _ hU => ⟨_, rfl, by simpa using hU⟩, by simp⟩
      rintro _ rfl
      exact ⟨hiso, rfl⟩
    refine h1.trans (Cardinal.one_le_iff_ne_zero.2 fun h0 => ?_)
    obtain ⟨B, -, hB, hxB⟩ := tight_spec {x} x (subset_closure rfl)
    rw [h0, nonpos_iff_eq_zero, mk_set_eq_zero_iff] at hB
    simp [hB] at hxB
  · have hinf : ℵ₀ ≤ topTightness X := by
      by_contra hlt
      have hcl : x ∈ closure ({x}ᶜ : Set X) := by
        rw [closure_compl, mem_compl_iff]
        intro h
        apply hiso
        have : interior ({x} : Set X) = {x} :=
          interior_subset.antisymm (by simpa using h)
        exact interior_eq_iff_isOpen.1 this
      obtain ⟨B, hBA, hB, hxB⟩ := tight_spec _ x hcl
      have hfin : B.Finite := lt_aleph0_iff_set_finite.1 (hB.trans_lt (not_le.1 hlt))
      rw [hfin.isClosed.closure_eq] at hxB
      exact hBA hxB rfl
    obtain ⟨ℬ, h1, h2⟩ := hX x
    have hgood : Good (topTightness X) x (⋃ n, ℬ n) :=
      good_iUnion hinf (mk_le_aleph0.trans hinf) fun n =>
        good_of_noetherian hinf (fun A hA => tight_spec A x hA) (h1 n).1 (h1 n).2
    obtain ⟨𝒞, hc, hC, hr⟩ := hgood
    refine (csInf_le' ⟨𝒞, hC, fun W hW hxW => ?_, rfl⟩ : topCharacterAt X x ≤ #𝒞).trans hc
    obtain ⟨n, U, hU, hUW⟩ := h2 W hW hxW
    obtain ⟨C, hCC, hCU⟩ := hr U (mem_iUnion.2 ⟨n, hU⟩)
    exact ⟨C, hCC, hCU.trans hUW⟩

/-- **TBE-OP-4068**: character and tightness agree for Hausdorff `wrb`-spaces. -/
theorem op4068 : PearlA11WrbSpaceCharacterEqualsTightness := fun _ _ _ hX =>
  (ciSup_le' (characterAt_le_tightness hX)).antisymm tightness_le_character

end TopologyByExample.OpenProblems.Resolved.WrbSpaces
