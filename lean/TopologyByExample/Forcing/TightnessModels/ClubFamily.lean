/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.QSet
public import TopologyByExample.Forcing.TightnessModels.LevelFunctions
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The family of functions given by a closed unbounded set and a relation

Let the functions `f i` increase along a tower, let `C` be a set of countable ordinals and let `h`
be a relation. For consecutive members `γ < δ` of `C` the graph of the function `f δ` on the
difference of the levels of `δ` and `γ` is divided into two parts by the row `γ` of `h`. The first
part becomes a part of the function with index `γ`, and the second part becomes a part of the
function with index `γ + 1`. All other values are given by a fixed family. The new family is again
a family of eventually different functions, and it avoids small slaloms.

So a set which separates the graphs of the functions with index in `C` from the other ones agrees
with the row `γ` of `h` at almost all points of the difference.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LevelCoding

open TransitiveModel PartitionForcing CreatureQSet Filter
open CreatureModel (Splits)

/-- The ordinals `γ < δ` are consecutive members of `C`, and `l` is `γ`, or it is `γ + 1` and not a
member of `C`. -/
@[expose] def Source (C l γ δ : ZFSet.{u}) : Prop :=
  γ ∈ C ∧ δ ∈ C ∧ γ ∈ δ ∧ (∀ β ∈ C, γ ∈ β → β ∉ δ) ∧
    (l = γ ∨ l ∉ C ∧ γ ∈ l ∧ ∀ β ∈ l, γ ∉ β)

/-- The function with index `l` has the value `a` at the place `j` because of a point of a
difference of the tower. -/
@[expose] def Coded (C h B f l j a : ZFSet.{u}) : Prop :=
  ∃ γ ∈ C, ∃ δ ∈ C, γ ∈ δ ∧ (∀ β ∈ C, γ ∈ β → β ∉ δ) ∧
    ZFSet.pair γ j ∈ B ∧ ZFSet.pair δ j ∉ B ∧ ZFSet.pair δ (ZFSet.pair j a) ∈ f ∧
    ((l = γ ∧ ZFSet.pair γ (ZFSet.pair j a) ∈ h) ∨
      ((l ∉ C ∧ γ ∈ l ∧ ∀ β ∈ l, γ ∉ β) ∧ ZFSet.pair γ (ZFSet.pair j a) ∉ h))

/-- The function with index `l` has the value `a` at the place `j`. -/
@[expose] def Value (C h B f y l j a : ZFSet.{u}) : Prop :=
  Coded C h B f l j a ∨
    (∀ b ∈ ZFSet.omega.{u}, ¬Coded C h B f l j b) ∧ ZFSet.pair l (ZFSet.pair j a) ∈ y

/-- The family of functions with indices in `I`. -/
@[expose] def clubFamily (I C h B f y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ l ∈ I, ∃ j ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
    z = ZFSet.pair l (ZFSet.pair j a) ∧ Value C h B f y l j a)
    (ZFSet.prod I (ZFSet.prod ZFSet.omega ZFSet.omega))

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  {I C h B f y φ l j a γ δ γ' δ' : ZFSet.{u}} {P : ℕ → ℕ}

/-- The members of the family. -/
theorem mem_clubFamily : ZFSet.pair l (ZFSet.pair j a) ∈ clubFamily I C h B f y ↔
    l ∈ I ∧ j ∈ ZFSet.omega ∧ a ∈ ZFSet.omega ∧ Value C h B f y l j a := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hl, hj, ha, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨hl, ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩⟩, l, hl, j, hj, a, ha, rfl, h⟩⟩
  rintro ⟨-, l', hl, j', hj, a', ha, he, h⟩
  obtain ⟨rfl, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hl, hj, ha, h⟩

/-- The family belongs to each model which contains the data. -/
theorem clubFamily_mem (hI : I ∈ N) (hC : C ∈ N) (hh : h ∈ N) (hB : B ∈ N) (hf : f ∈ N)
    (hy : y ∈ N) : clubFamily I C h B f y ∈ N := by
  have hω := omega_mem (M := N)
  exact sep_mem_of_definable (by unfold Value Coded; zfdef) (prod_mem hI (prod_mem hω hω))

/-- The members of `C` are determined by the index. -/
private theorem Source.unique (hC : ∀ x ∈ C, ZFSet.IsOrdinal x) (h : Source C l γ δ)
    (h' : Source C l γ' δ') : γ = γ' ∧ δ = δ' := by
  obtain ⟨hγ, hδ, hγδ, hs, hl⟩ := h
  obtain ⟨hγ', hδ', hγδ', hs', hl'⟩ := h'
  have he : γ = γ' := by
    rcases hl with rfl | ⟨hlC, h₁, h₂⟩ <;> rcases hl' with rfl | ⟨hlC', h₁', h₂'⟩
    · rfl
    · exact (hlC' hγ).elim
    · exact (hlC hγ').elim
    · rcases (hC γ hγ).mem_trichotomous (hC γ' hγ') with h | h | h
      exacts [(h₂ _ h₁' h).elim, h, (h₂' _ h₁ h).elim]
  subst he
  rcases (hC δ hδ).mem_trichotomous (hC δ' hδ') with h | h | h
  exacts [(hs' δ hδ hγδ h).elim, ⟨rfl, h⟩, (hs δ' hδ' hγδ' h).elim]

private theorem Coded.source (h' : Coded C h B f l j a) : ∃ γ δ, Source C l γ δ ∧
    ZFSet.pair γ j ∈ B ∧ ZFSet.pair δ j ∉ B ∧ ZFSet.pair δ (ZFSet.pair j a) ∈ f ∧
    (l = γ ↔ ZFSet.pair γ (ZFSet.pair j a) ∈ h) := by
  obtain ⟨γ, hγ, δ, hδ, hγδ, hs, h₁, h₂, h₃, ⟨h₄, h₅⟩ | ⟨h₄, h₅⟩⟩ := h'
  · exact ⟨γ, δ, ⟨hγ, hδ, hγδ, hs, .inl h₄⟩, h₁, h₂, h₃, iff_of_true h₄ h₅⟩
  · exact ⟨γ, δ, ⟨hγ, hδ, hγδ, hs, .inr h₄⟩, h₁, h₂, h₃,
      iff_of_false (fun h ↦ ZFSet.mem_irrefl _ (h ▸ h₄.2.1)) h₅⟩

/-- Smaller ordinals than the index are at most `γ`. -/
private theorem Source.mem_insert (hC : ∀ x ∈ C, ZFSet.IsOrdinal x) (h : Source C l γ δ)
    (hl : ZFSet.IsOrdinal l) {i : ZFSet.{u}} (hi : i ∈ l) : i ∈ insert γ γ := by
  obtain ⟨hγ, -, -, -, rfl | ⟨-, -, h₂⟩⟩ := h
  · exact ZFSet.mem_insert_iff.mpr (.inr hi)
  · rcases (hl.mem hi).mem_trichotomous (hC γ hγ) with h | h | h
    exacts [ZFSet.mem_insert_iff.mpr (.inr h), ZFSet.mem_insert_iff.mpr (.inl h), (h₂ i hi h).elim]

/-- The values of the function with index `δ` outside the level are different from the values of the
function with index `l` in the fixed family. -/
private theorem IsLevelTower.disjoint (hT : IsLevelTower M P φ B f y) (hδ : δ ∈ aleph1In M)
    (hl : l ∈ aleph1In M) : ∀ᶠ k : ℕ in atTop, ZFSet.pair δ (zfNat k) ∉ B →
      ∀ a, ZFSet.pair δ (ZFSet.pair (zfNat k) a) ∈ f →
        ZFSet.pair l (ZFSet.pair (zfNat k) a) ∉ y := by
  have ho := isOrdinal_aleph1In (M := M)
  rcases (ho.mem hl).mem_trichotomous (ho.mem hδ) with h | rfl | h
  · filter_upwards [hT.new δ hδ l h l (ZFSet.mem_insert _ _), hT.agree δ hδ l h, hT.old l hl]
      with k h₁ h₂ h₃ _ a ha
    by_cases hB : ZFSet.pair l (zfNat k) ∈ B
    exacts [h₁ hB a ha, h₃ a (h₂ hB a ha)]
  · exact (hT.old l hl).mono fun k h _ ↦ h
  · filter_upwards [hT.agree l hl δ h, hT.old l hl] with k h₁ h₂ hB a ha
    obtain ⟨b, -, hb⟩ := hT.val l hl k
    obtain ⟨c, -, hc⟩ := hT.val δ hδ k
    have hbf := (hb _).mpr rfl
    exact h₂ a ((hc a).mp ha ▸ (hc _).mp (h₁ hB _ hbf) ▸ hbf)

/-- The new family is a family of eventually different functions. -/
theorem IsLevelTower.isFamily (hT : IsLevelTower M P φ B f y) (hMN : M ⊆ N)
    (h1 : aleph1In N = aleph1In M) (hC : C ∈ N) (hCI : C ⊆ aleph1In M) (hh : h ∈ N) :
    IsFamily N P (clubFamily (aleph1In M) C h B f y) := by
  have ho := isOrdinal_aleph1In (M := M)
  have hCo : ∀ x ∈ C, ZFSet.IsOrdinal x := fun x hx ↦ ho.mem (hCI hx)
  refine ⟨clubFamily_mem (hMN aleph1In_mem) hC hh (hMN hT.memB) (hMN hT.memf)
    (hMN hT.family.mem), h1 ▸ ZFSet.sep_subset, fun l hl k ↦ ?_, fun l hl l' hl' ↦ ?_⟩
  · have hl := h1 ▸ hl
    have hm (b : ZFSet.{u}) : ZFSet.pair l (ZFSet.pair (zfNat k) b) ∈
        clubFamily (aleph1In M) C h B f y ↔ b ∈ ZFSet.omega ∧ Value C h B f y l (zfNat k) b :=
      mem_clubFamily.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hl, zfNat_mem_omega k, h⟩⟩
    by_cases hex : ∃ b ∈ ZFSet.omega.{u}, Coded C h B f l (zfNat k) b
    · obtain ⟨b, hb, hbc⟩ := hex
      obtain ⟨γ, δ, hs, -, -, hbf, -⟩ := hbc.source
      obtain ⟨a, ha, hu⟩ := hT.val δ (hCI hs.2.1) k
      obtain rfl := (hu b).mp hbf
      refine ⟨a, ha, fun c ↦ (hm c).trans ⟨?_, ?_⟩⟩
      · rintro ⟨-, hc | ⟨hc, -⟩⟩
        · obtain ⟨γ', δ', hs', -, -, hcf, -⟩ := hc.source
          obtain ⟨rfl, rfl⟩ := hs.unique hCo hs'
          exact (hu c).mp hcf
        · exact (hc _ hb hbc).elim
      · rintro rfl
        exact ⟨hb, .inl hbc⟩
    · obtain ⟨a, ha, hu⟩ := hT.family.val l hl k
      refine ⟨a, ha, fun c ↦ (hm c).trans ⟨?_, ?_⟩⟩
      · rintro ⟨hcω, hc | ⟨-, hc⟩⟩
        exacts [(hex ⟨c, hcω, hc⟩).elim, (hu c).mp hc]
      · rintro rfl
        exact ⟨zfNat_mem_omega a, .inr ⟨fun b hb h ↦ hex ⟨b, hb, h⟩, (hu _).mpr rfl⟩⟩
  · have hl := h1 ▸ hl
    have hl1 := ho.isTransitive _ hl hl'
    have hlo := ho.mem hl
    -- Two values given by points of differences are different.
    have h₁ : ∀ᶠ k : ℕ in atTop, ∀ a, Coded C h B f l (zfNat k) a →
        ¬Coded C h B f l' (zfNat k) a := by
      by_cases hex : ∃ γ δ γ' δ', Source C l γ δ ∧ Source C l' γ' δ'
      · obtain ⟨γ, δ, γ', δ', hs, hs'⟩ := hex
        have hle : γ' = γ ∨ γ' ∈ γ := by
          rcases hs'.2.2.2.2 with h | h
          · exact ZFSet.mem_insert_iff.mp (hs.mem_insert hCo hlo (h ▸ hl'))
          · exact ZFSet.mem_insert_iff.mp
              (hs.mem_insert hCo hlo (hlo.isTransitive _ hl' h.2.1))
        have hB : ∀ᶠ k : ℕ in atTop, γ' ∈ γ → ZFSet.pair γ (zfNat k) ∈ B →
            ZFSet.pair δ' (zfNat k) ∈ B := by
          by_cases hγ : γ' ∈ γ
          · rcases (hCo _ hs'.2.1).mem_trichotomous (hCo _ hs.1) with h | rfl | h
            · exact (hT.anti γ (hCI hs.1) δ' h).mono fun k h _ ↦ h
            · exact .of_forall fun _ _ h ↦ h
            · exact (hs'.2.2.2.1 γ hs.1 hγ h).elim
          · exact .of_forall fun _ h ↦ (hγ h).elim
        filter_upwards [hB] with k hk a ha ha'
        obtain ⟨_, _, ht, h₁, -, -, h₂⟩ := ha.source
        obtain ⟨rfl, rfl⟩ := hs.unique hCo ht
        obtain ⟨_, _, ht', -, h₃, -, h₄⟩ := ha'.source
        obtain ⟨rfl, rfl⟩ := hs'.unique hCo ht'
        rcases hle with rfl | hle
        · have he := h₂.trans h₄.symm
          by_cases hlg : l = γ'
          · exact ZFSet.mem_irrefl _ (((he.mp hlg).trans hlg.symm) ▸ hl')
          · have h₅ := hs.2.2.2.2.resolve_left hlg
            have h₆ := hs'.2.2.2.2.resolve_left (mt he.mpr hlg)
            exact h₅.2.2 l' hl' h₆.2.1
        · exact h₃ (hk hle h₁)
      · refine .of_forall fun k a ha ha' ↦ ?_
        obtain ⟨γ, δ, hs, -⟩ := ha.source
        obtain ⟨γ', δ', hs', -⟩ := ha'.source
        exact hex ⟨γ, δ, γ', δ', hs, hs'⟩
    have h₂ : ∀ᶠ k : ℕ in atTop, ∀ a, Coded C h B f l (zfNat k) a →
        ZFSet.pair l' (ZFSet.pair (zfNat k) a) ∉ y := by
      by_cases hex : ∃ γ δ, Source C l γ δ
      · obtain ⟨γ, δ, hs⟩ := hex
        filter_upwards [hT.new δ (hCI hs.2.1) γ hs.2.2.1 l' (hs.mem_insert hCo hlo hl')]
          with k hk a ha
        obtain ⟨_, _, ht, h₁, -, h₂, -⟩ := ha.source
        obtain ⟨rfl, rfl⟩ := hs.unique hCo ht
        exact hk h₁ a h₂
      · refine .of_forall fun k a ha ↦ ?_
        obtain ⟨γ, δ, hs, -⟩ := ha.source
        exact (hex ⟨γ, δ, hs⟩).elim
    have h₃ : ∀ᶠ k : ℕ in atTop, ∀ a, Coded C h B f l' (zfNat k) a →
        ZFSet.pair l (ZFSet.pair (zfNat k) a) ∉ y := by
      by_cases hex : ∃ γ δ, Source C l' γ δ
      · obtain ⟨γ, δ, hs⟩ := hex
        filter_upwards [hT.disjoint (hCI hs.2.1) hl] with k hk a ha
        obtain ⟨_, _, ht, -, h₁, h₂, -⟩ := ha.source
        obtain ⟨rfl, rfl⟩ := hs.unique hCo ht
        exact hk h₁ a h₂
      · refine .of_forall fun k a ha ↦ ?_
        obtain ⟨γ, δ, hs, -⟩ := ha.source
        exact (hex ⟨γ, δ, hs⟩).elim
    filter_upwards [h₁, h₂, h₃, hT.family.diff l hl l' hl'] with k h₁ h₂ h₃ h₄ a ha ha'
    obtain ⟨-, -, -, ha⟩ := mem_clubFamily.mp ha
    obtain ⟨-, -, -, ha'⟩ := mem_clubFamily.mp ha'
    rcases ha with ha | ⟨-, ha⟩ <;> rcases ha' with ha' | ⟨-, ha'⟩
    exacts [h₁ a ha ha', h₂ a ha ha', h₃ a ha' ha, h₄ a ha ha']

/-- The new family avoids the slaloms in the list. -/
theorem IsLevelTower.misses (hT : IsLevelTower M P φ B f y) (hCI : C ⊆ aleph1In M)
    {v S : ZFSet.{u}} (hS : ZFSet.pair v S ∈ φ) (hl : l ∈ aleph1In M) (hv : v ∈ l) :
    ∀ᶠ k : ℕ in atTop, Misses (clubFamily (aleph1In M) C h B f y) l S (zfNat k) := by
  have ho := isOrdinal_aleph1In (M := M)
  have hCo : ∀ x ∈ C, ZFSet.IsOrdinal x := fun x hx ↦ ho.mem (hCI hx)
  have h₁ : ∀ᶠ k : ℕ in atTop, ∀ a, Coded C h B f l (zfNat k) a → ZFSet.pair (zfNat k) a ∉ S := by
    by_cases hex : ∃ γ δ, Source C l γ δ
    · obtain ⟨γ, δ, hs⟩ := hex
      filter_upwards [hT.slalom_new δ (hCI hs.2.1) γ hs.2.2.1 v
        (hs.mem_insert hCo (ho.mem hl) hv) S hS] with k hk a ha
      obtain ⟨_, _, ht, h₁, -, h₂, -⟩ := ha.source
      obtain ⟨rfl, rfl⟩ := hs.unique hCo ht
      exact hk h₁ a h₂
    · refine .of_forall fun k a ha ↦ ?_
      obtain ⟨γ, δ, hs, -⟩ := ha.source
      exact (hex ⟨γ, δ, hs⟩).elim
  filter_upwards [h₁, hT.slalom_family l hl v (ZFSet.mem_insert_iff.mpr (.inr hv)) S hS]
    with k h₁ h₂ a ha
  obtain ⟨-, -, -, ha | ⟨-, ha⟩⟩ := mem_clubFamily.mp ha
  exacts [h₁ a ha, h₂ a ha]

/-- **Separation.** A set which separates the graphs of the functions with index in `C` from the
other ones agrees with the rows of `h` on the differences of the tower along `C`. -/
theorem IsLevelTower.agrees_of_splits (hT : IsLevelTower M P φ B f y) (hCI : C ⊆ aleph1In M)
    (hCs : ∀ γ ∈ C, ∀ δ ∈ C, γ ∈ δ → ∃ ξ ∈ δ, γ ∈ ξ) {D : ZFSet.{u}}
    (hD : Splits (aleph1In M) (clubFamily (aleph1In M) C h B f y) D C) (hγ : γ ∈ C) (hδ : δ ∈ C)
    (hγδ : γ ∈ δ) (hs : ∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) :
    ∀ᶠ k : ℕ in atTop, ZFSet.pair γ (zfNat k) ∈ B → ZFSet.pair δ (zfNat k) ∉ B →
      ∀ a, ZFSet.pair δ (ZFSet.pair (zfNat k) a) ∈ f →
        (ZFSet.pair (zfNat k) a ∈ D ↔ ZFSet.pair γ (ZFSet.pair (zfNat k) a) ∈ h) := by
  have hn : insert γ γ ∉ C := fun h ↦ by
    obtain ⟨ξ, hξ, hγξ⟩ := hCs γ hγ _ h (ZFSet.mem_insert γ γ)
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
    exacts [ZFSet.mem_irrefl _ hγξ, ZFSet.mem_asymm hξ hγξ]
  have hn' : ∀ β ∈ insert γ γ, γ ∉ β := fun β hβ hγβ ↦ by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβ
    exacts [ZFSet.mem_irrefl _ hγβ, ZFSet.mem_asymm hβ hγβ]
  have hγ1 := isLimitOrdinal_aleph1In.2.2 γ (hCI hγ)
  filter_upwards [hD γ (hCI hγ), hD _ hγ1] with k h₁ h₂ hB hB' a ha
  obtain ⟨b, -, hb⟩ := hT.val δ (hCI hδ) k
  have haω : a ∈ ZFSet.omega := (hb a).mp ha ▸ zfNat_mem_omega b
  by_cases hh : ZFSet.pair γ (ZFSet.pair (zfNat k) a) ∈ h
  · refine iff_of_true ((h₁ a (mem_clubFamily.mpr ⟨hCI hγ, zfNat_mem_omega k, haω, .inl
      ⟨γ, hγ, δ, hδ, hγδ, hs, hB, hB', ha, .inl ⟨rfl, hh⟩⟩⟩)).mpr hγ) hh
  · refine iff_of_false (mt (h₂ a (mem_clubFamily.mpr ⟨hγ1, zfNat_mem_omega k, haω, .inl
      ⟨γ, hγ, δ, hδ, hγδ, hs, hB, hB', ha, .inr ⟨⟨hn, ZFSet.mem_insert _ _, hn'⟩, hh⟩⟩⟩)).mp hn) hh

end TopologyByExample.Forcing.LevelCoding
