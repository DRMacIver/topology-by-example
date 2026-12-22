/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Layer026
import TopologyByExample.Forcing.Proper.CountableWitnesses

/-!
# Finite antichains of a tree without uncountable chains

Let `D` be a strict order on `Y` in which any two elements below a third one are comparable.
Suppose that every element has only countably many predecessors and that `D` has no uncountable
chain. Then in every uncountable family of finite sets without comparable elements, some two
members have a union without comparable elements.

For a function `g` on a family `C` of finite sets, which selects an element from each, consider the
elements of `Y` which lie below `g(q)` for uncountably many `q ∈ C`. Given two such pairs `C₁, g₁`
and `C₂, g₂` we can shrink `C₁` and `C₂` to uncountable families for which only countably many
elements of `Y` have the property for both. Doing this for more families than a member `p` has
elements, we find `p` so far out that each of these families contributes a different element of `p`,
which is absurd.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoherentTree

open TransitiveModel

variable {K : Set ZFSet.{u}} [TransitiveModel K] {Y D A B C C₁ C₂ g g₁ g₂ x y z p q : ZFSet.{u}}

/-- A strict order `D` on `Y` for which the predecessors of each element form a countable chain, and
without uncountable chains. -/
structure ThinOrder (K : Set ZFSet.{u}) [TransitiveModel K] (Y D : ZFSet.{u}) : Prop where
  irrefl : ∀ x, ZFSet.pair x x ∉ D
  trans : ∀ x y z, ZFSet.pair x y ∈ D → ZFSet.pair y z ∈ D → ZFSet.pair x z ∈ D
  tree : ∀ x y z, ZFSet.pair x z ∈ D → ZFSet.pair y z ∈ D →
    x = y ∨ ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D
  preds : ∀ y ∈ Y, IsCountableIn K (ZFSet.sep (fun x ↦ ZFSet.pair x y ∈ D) Y)
  chain : ∀ C ∈ K, C ⊆ Y → (∀ x ∈ C, ∀ y ∈ C, x ≠ y → ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) →
    IsCountableIn K C

/-- Members of the family `C` whose element selected by `g` lies above `x`. -/
private def above (Y D C g x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∃ y ∈ Y, ZFSet.pair q y ∈ g ∧ ZFSet.pair x y ∈ D) C

/-- Elements lying below the selected element for uncountably many members of the family. -/
private def wide (K : Set ZFSet.{u}) [TransitiveModel K] (Y D C g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ¬ IsCountableIn K (above Y D C g x)) Y

private theorem above_mem (hY : Y ∈ K) (hD : D ∈ K) (hC : C ∈ K) (hg : g ∈ K) (hx : x ∈ K) :
    above Y D C g x ∈ K := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2 ∧
      ZFSet.pair (ρ 3) y ∈ ρ 4) :=
    PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 4 0 5))
  exact sep_mem_of_definable ((h.toDefinable1 (M := K) [Y, g, x, D]
    (by simp [hY, hD, hg, hx])).of_iff fun _ _ ↦ Iff.rfl) hC

private theorem wide_mem (hY : Y ∈ K) (hD : D ∈ K) (hC : C ∈ K) (hg : g ∈ K) :
    wide K Y D C g ∈ K := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  have hR (i j : ℕ) : DefinablePred K (fun ρ ↦ ∃ y ∈ Y, ZFSet.pair (ρ i) y ∈ g ∧
      ZFSet.pair (ρ j) y ∈ D) :=
    DefinablePred.bex_const ht hY ((Delta0Pred.pair_mem_const ht hn hg (i + 1) 0).toDefinable.and
      (Delta0Pred.pair_mem_const ht hn hD (j + 1) 0).toDefinable)
  have h : Definable1 K (fun x ↦ ∃ s ∈ K, ((∀ q ∈ s, q ∈ C ∧ ∃ y ∈ Y, ZFSet.pair q y ∈ g ∧
      ZFSet.pair x y ∈ D) ∧ ∀ q ∈ C, (∃ y ∈ Y, ZFSet.pair q y ∈ g ∧
      ZFSet.pair x y ∈ D) → q ∈ s) ∧ IsCountableIn K s) :=
    (DefinablePred.ex (((DefinablePred.ball ht 0 ((DefinablePred.mem_const hC 0).and (hR 0 2))).and
      (DefinablePred.ball_const ht hC ((hR 0 2).imp (DefinablePred.mem hn 0 1)))).and
      (definable1_isCountableIn.reindex (fun _ ↦ 0)))).of_iff fun _ _ ↦ Iff.rfl
  refine sep_mem_of_definable (h.not.of_iff fun ρ hρ ↦ not_congr ?_) hY
  constructor
  · rintro ⟨s, -, ⟨h₁, h₂⟩, h⟩
    have : above Y D C g (ρ 0) = s := ZFSet.ext fun q ↦ ZFSet.mem_sep.trans
      ⟨fun hq ↦ h₂ q hq.1 hq.2, h₁ q⟩
    exact this ▸ h
  exact fun h ↦ ⟨_, above_mem hY hD hC hg (hρ 0), ⟨fun _ hq ↦ ZFSet.mem_sep.mp hq,
    fun q hq h ↦ ZFSet.mem_sep.mpr ⟨hq, h⟩⟩, h⟩

private theorem wide_mono (hY : Y ∈ K) (hD : D ∈ K) (hC : C ∈ K) (hB : B ∈ K) (hg : g ∈ K)
    (h : B ⊆ C) : wide K Y D B g ⊆ wide K Y D C g := by
  intro x hx
  obtain ⟨hxY, hx⟩ := ZFSet.mem_sep.mp hx
  have hxK := TransitiveModel.trans hY hxY
  refine ZFSet.mem_sep.mpr ⟨hxY, fun hc ↦ hx (isCountableIn_of_subset
    (above_mem hY hD hB hg hxK) (above_mem hY hD hC hg hxK) (fun q hq ↦ ?_) hc)⟩
  obtain ⟨hq, h'⟩ := ZFSet.mem_sep.mp hq
  exact ZFSet.mem_sep.mpr ⟨h hq, h'⟩

private theorem nonempty_of_uncountable (hx : ¬ IsCountableIn K C) : ∃ q, q ∈ C := by
  by_contra h
  push Not at h
  exact hx ((ZFSet.eq_empty C).mpr h ▸ isCountableIn_empty)

/-- The elements which are not strictly above `t`, but comparable with it. -/
private theorem below_countable (T : ThinOrder K Y D) (hY : Y ∈ K) (hD : D ∈ K) (hx : x ∈ Y) :
    ∃ E ∈ K, IsCountableIn K E ∧ x ∈ E ∧ ∀ y ∈ Y, ZFSet.pair y x ∈ D → y ∈ E := by
  have hxK := TransitiveModel.trans hY hx
  have h : ZFSet.sep (fun z ↦ ZFSet.pair z x ∈ D) Y ∈ K := sep_mem_of_definable
    (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := K) [x, D] (by simp [hxK, hD])).of_iff
      fun _ _ ↦ Iff.rfl) hY
  exact ⟨_, insert_mem hxK h, isCountableIn_insert hxK h (T.preds x hx), ZFSet.mem_insert _ _,
    fun y hy hyx ↦ ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hy, hyx⟩)⟩

private theorem exists_split (T : ThinOrder K Y D) (hY : Y ∈ K) (hD : D ∈ K)
    (hC₁ : C₁ ∈ K) (hC₂ : C₂ ∈ K) (hg₁ : g₁ ∈ K) (hg₂ : g₂ ∈ K)
    (hf₁ : ∀ q y z, ZFSet.pair q y ∈ g₁ → ZFSet.pair q z ∈ g₁ → y = z)
    (hf₂ : ∀ q y z, ZFSet.pair q y ∈ g₂ → ZFSet.pair q z ∈ g₂ → y = z)
    (hu₁ : ¬ IsCountableIn K C₁) (hu₂ : ¬ IsCountableIn K C₂) :
    ∃ B₁ ∈ K, ∃ B₂ ∈ K, B₁ ⊆ C₁ ∧ B₂ ⊆ C₂ ∧ ¬ IsCountableIn K B₁ ∧ ¬ IsCountableIn K B₂ ∧
      IsCountableIn K (wide K Y D B₁ g₁ ∩ wide K Y D B₂ g₂) := by
  have ht := TransitiveModel.trans (M := K)
  have hW₁ := wide_mem hY hD hC₁ hg₁
  have hW₂ := wide_mem hY hD hC₂ hg₂
  -- comparability of two elements which are wide for a family of members above `t`
  have hcmp {C g t y : ZFSet.{u}} (hf : ∀ q y z, ZFSet.pair q y ∈ g → ZFSet.pair q z ∈ g → y = z)
      (hy : y ∈ wide K Y D (above Y D C g t) g) :
      y = t ∨ ZFSet.pair y t ∈ D ∨ ZFSet.pair t y ∈ D := by
    obtain ⟨q, hq⟩ := nonempty_of_uncountable (ZFSet.mem_sep.mp hy).2
    obtain ⟨hq, a, -, ha, hya⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨-, b, -, hb, htb⟩ := ZFSet.mem_sep.mp hq
    obtain rfl := hf q a b ha hb
    exact T.tree y t a hya htb
  by_cases h₁ : ∀ x ∈ wide K Y D C₁ g₁, ∀ y ∈ wide K Y D C₁ g₁, x ≠ y →
      ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D
  · exact ⟨C₁, hC₁, C₂, hC₂, fun _ h ↦ h, fun _ h ↦ h, hu₁, hu₂,
      isCountableIn_of_subset (inter_mem hW₁ hW₂) hW₁ (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
        (T.chain _ hW₁ ZFSet.sep_subset h₁)⟩
  push Not at h₁
  obtain ⟨t, htW, t', ht'W, hne, htt', ht't⟩ := h₁
  obtain ⟨htY, htu⟩ := ZFSet.mem_sep.mp htW
  obtain ⟨ht'Y, ht'u⟩ := ZFSet.mem_sep.mp ht'W
  have hB := above_mem hY hD hC₁ hg₁ (ht hY htY)
  have hB' := above_mem hY hD hC₁ hg₁ (ht hY ht'Y)
  by_cases h₂ : IsCountableIn K (wide K Y D (above Y D C₁ g₁ t) g₁ ∩ wide K Y D C₂ g₂)
  · exact ⟨_, hB, C₂, hC₂, ZFSet.sep_subset, fun _ h ↦ h, htu, hu₂, h₂⟩
  obtain ⟨E, hE, hEc, htE, hEt⟩ := below_countable T hY hD htY
  obtain ⟨x, hx, hxE⟩ : ∃ x ∈ wide K Y D (above Y D C₁ g₁ t) g₁ ∩ wide K Y D C₂ g₂, x ∉ E := by
    by_contra h
    push Not at h
    exact h₂ (isCountableIn_of_subset (inter_mem (wide_mem hY hD hB hg₁) hW₂) hE h hEc)
  obtain ⟨hx₁, hx₂⟩ := ZFSet.mem_inter.mp hx
  obtain ⟨hxY, hxu⟩ := ZFSet.mem_sep.mp hx₂
  have htx : ZFSet.pair t x ∈ D := by
    rcases hcmp hf₁ hx₁ with rfl | h | h
    · exact (hxE htE).elim
    · exact (hxE (hEt x hxY h)).elim
    exact h
  have hB₂ := above_mem hY hD hC₂ hg₂ (ht hY hxY)
  obtain ⟨F, hF, hFc, hxF, hFx⟩ := below_countable T hY hD hxY
  obtain ⟨F', hF', hFc', htF', hFt'⟩ := below_countable T hY hD ht'Y
  refine ⟨_, hB', _, hB₂, ZFSet.sep_subset, ZFSet.sep_subset, ht'u, hxu,
    isCountableIn_of_subset (inter_mem (wide_mem hY hD hB' hg₁) (wide_mem hY hD hB₂ hg₂))
      (union_mem hF hF') (fun y hy ↦ ?_) (isCountableIn_union hF hF' hFc hFc')⟩
  obtain ⟨hy₁, hy₂⟩ := ZFSet.mem_inter.mp hy
  have hyY := (ZFSet.mem_sep.mp hy₁).1
  rcases hcmp hf₁ hy₁ with rfl | h | h
  · exact ZFSet.mem_union.mpr (.inr htF')
  · exact ZFSet.mem_union.mpr (.inr (hFt' y hyY h))
  rcases hcmp hf₂ hy₂ with rfl | h' | h'
  · exact ZFSet.mem_union.mpr (.inl hxF)
  · exact ZFSet.mem_union.mpr (.inl (hFx y hyY h'))
  exfalso
  rcases T.tree t' x y h h' with rfl | h' | h'
  · exact htt' htx
  · rcases T.tree t t' x htx h' with h | h | h
    exacts [hne h, htt' h, ht't h]
  exact htt' (T.trans _ _ _ htx h')

/-- Shrink finitely many copies of a family to make the wide sets almost disjoint. -/
private theorem exists_family (T : ThinOrder K Y D) (hY : Y ∈ K) (hD : D ∈ K) (hB : B ∈ K)
    {g : ℕ → ZFSet.{u}} (hg : ∀ j, g j ∈ K)
    (hf : ∀ j q y z, ZFSet.pair q y ∈ g j → ZFSet.pair q z ∈ g j → y = z)
    (hu : ¬ IsCountableIn K B) (L : List (ℕ × ℕ × ℕ × ℕ)) :
    ∃ F : ℕ → ZFSet.{u}, (∀ i, F i ∈ K ∧ F i ⊆ B ∧ ¬ IsCountableIn K (F i)) ∧
      ∀ i j i' j', (i, j, i', j') ∈ L → i ≠ i' →
        IsCountableIn K (wide K Y D (F i) (g j) ∩ wide K Y D (F i') (g j')) := by
  induction L with
  | nil => exact ⟨fun _ ↦ B, fun _ ↦ ⟨hB, fun _ h ↦ h, hu⟩, fun _ _ _ _ h ↦ by simp at h⟩
  | cons c L ih =>
    obtain ⟨F, hF, hL⟩ := ih
    obtain ⟨a, b, a', b'⟩ := c
    by_cases ha : a = a'
    · refine ⟨F, hF, fun i j i' j' h hi ↦ ?_⟩
      rcases List.mem_cons.mp h with h | h
      · simp only [Prod.mk.injEq] at h
        exact (hi (h.1.trans (ha.trans h.2.2.1.symm))).elim
      exact hL i j i' j' h hi
    obtain ⟨B₁, hB₁, B₂, hB₂, hs₁, hs₂, hu₁, hu₂, hc⟩ := exists_split T hY hD (hF a).1 (hF a').1
      (hg b) (hg b') (hf b) (hf b') (hF a).2.2 (hF a').2.2
    let F' : ℕ → ZFSet.{u} := fun i ↦ if i = a then B₁ else if i = a' then B₂ else F i
    have hF' (i) : F' i ∈ K ∧ F' i ⊆ F i ∧ ¬ IsCountableIn K (F' i) := by
      dsimp only [F']
      split_ifs with h h'
      · exact h ▸ ⟨hB₁, hs₁, hu₁⟩
      · exact h' ▸ ⟨hB₂, hs₂, hu₂⟩
      exact ⟨(hF i).1, fun _ h ↦ h, (hF i).2.2⟩
    refine ⟨F', fun i ↦ ⟨(hF' i).1, fun _ h ↦ (hF i).2.1 ((hF' i).2.1 h), (hF' i).2.2⟩,
      fun i j i' j' h hi ↦ ?_⟩
    rcases List.mem_cons.mp h with h | h
    · simp only [Prod.mk.injEq] at h
      obtain ⟨rfl, rfl, rfl, rfl⟩ := h
      have h1 : F' i = B₁ := by simp [F']
      have h2 : F' i' = B₂ := by simp [F', Ne.symm ha]
      rwa [h1, h2]
    refine isCountableIn_of_subset
      (inter_mem (wide_mem hY hD (hF' i).1 (hg j)) (wide_mem hY hD (hF' i').1 (hg j')))
      (inter_mem (wide_mem hY hD (hF i).1 (hg j)) (wide_mem hY hD (hF i').1 (hg j')))
      (fun x hx ↦ ?_) (hL i j i' j' h hi)
    obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
    exact ZFSet.mem_inter.mpr ⟨wide_mono hY hD (hF i).1 (hF' i).1 (hg j) (hF' i).2.1 hx,
      wide_mono hY hD (hF i').1 (hF' i').1 (hg j') (hF' i').2.1 hx'⟩

/-- An uncountable set sorted by a definable relation into countably many classes has an
uncountable class. -/
theorem exists_uncountable_class {I : ZFSet.{u}} (hA : A ∈ K) (hI : I ∈ K)
    (hc : IsCountableIn K I) (hu : ¬ IsCountableIn K A) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 K R) (h : ∀ a ∈ A, ∃ i ∈ I, R a i) :
    ∃ i ∈ I, ¬ IsCountableIn K (ZFSet.sep (fun a ↦ R a i) A) := by
  by_contra hn
  push Not at hn
  let S := ZFSet.sep (fun s ↦ ∃ i ∈ I, (∀ a ∈ s, a ∈ A ∧ R a i) ∧ ∀ a ∈ A, R a i → a ∈ s)
    (powersetIn K A)
  have hS : S ∈ K := sep_mem_of_definable ((DefinablePred.bex_const TransitiveModel.trans hI
    ((DefinablePred.ball TransitiveModel.trans 1 ((DefinablePred.mem_const hA 0).and
      (hR.reindex (fun | 0 => 0 | _ => 1)))).and
      (DefinablePred.ball_const TransitiveModel.trans hA ((hR.reindex (fun | 0 => 0 | _ => 1)).imp
        (DefinablePred.mem TransitiveModel.nonempty 0 2))))).of_iff fun _ _ ↦ Iff.rfl)
    (powersetIn_mem hA)
  have hcl {i} (hi : i ∈ I) : ZFSet.sep (fun a ↦ R a i) A ∈ K := sep_mem_of_definable
    ((((hR.reindex (fun | 0 => 1 | _ => 0)).spec (TransitiveModel.trans hI hi))).of_iff
      fun _ _ ↦ Iff.rfl) hA
  have he {s i} (h₁ : ∀ a ∈ s, a ∈ A ∧ R a i) (h₂ : ∀ a ∈ A, R a i → a ∈ s) :
      s = ZFSet.sep (fun a ↦ R a i) A :=
    ZFSet.ext fun a ↦ ⟨fun h ↦ ZFSet.mem_sep.mpr (h₁ a h), fun h ↦
      h₂ a (ZFSet.mem_sep.mp h).1 (ZFSet.mem_sep.mp h).2⟩
  have hSc : IsCountableIn K S := by
    refine SouslinPair.countable_of_relation hS hI hc
      (R := fun s i ↦ (∀ a ∈ s, a ∈ A ∧ R a i) ∧ ∀ a ∈ A, R a i → a ∈ s) ?_ (fun s hs ↦
        (ZFSet.mem_sep.mp hs).2) fun s _ s' _ i _ h h' ↦ (he h.1 h.2).trans (he h'.1 h'.2).symm
    exact ((DefinablePred.ball TransitiveModel.trans 0 ((DefinablePred.mem_const hA 0).and
      (hR.reindex (fun | 0 => 0 | _ => 2)))).and
      (DefinablePred.ball_const TransitiveModel.trans hA ((hR.reindex (fun | 0 => 0 | _ => 2)).imp
        (DefinablePred.mem TransitiveModel.nonempty 0 1)))).of_iff fun _ _ ↦ Iff.rfl
  refine hu (isCountableIn_of_subset hA (sUnion_mem hS) (fun a ha ↦ ?_)
    (isCountableIn_sUnion_of_isCountableIn hS hSc fun s hs ↦ ?_))
  · obtain ⟨i, hi, h⟩ := h a ha
    refine ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hA).mpr
      ⟨hcl hi, ZFSet.sep_subset⟩, i, hi, fun _ ↦ ZFSet.mem_sep.mp,
        fun b hb h ↦ ZFSet.mem_sep.mpr ⟨hb, h⟩⟩, ZFSet.mem_sep.mpr ⟨ha, h⟩⟩
  obtain ⟨-, i, hi, h₁, h₂⟩ := ZFSet.mem_sep.mp hs
  exact he h₁ h₂ ▸ hn i hi

private theorem exists_countable_cover {ι : Type*} (L : List ι) {s : ι → ZFSet.{u}}
    (h : ∀ a ∈ L, s a ∈ K ∧ IsCountableIn K (s a)) :
    ∃ U ∈ K, IsCountableIn K U ∧ ∀ a ∈ L, s a ⊆ U := by
  induction L with
  | nil => exact ⟨∅, empty_mem K, isCountableIn_empty, fun _ h ↦ by simp at h⟩
  | cons b L ih =>
    obtain ⟨U, hU, hUc, hL⟩ := ih fun a ha ↦ h a (List.mem_cons_of_mem _ ha)
    obtain ⟨hb, hbc⟩ := h b List.mem_cons_self
    refine ⟨s b ∪ U, union_mem hb hU, isCountableIn_union hb hU hbc hUc, fun a ha x hx ↦ ?_⟩
    rcases List.mem_cons.mp ha with rfl | ha
    · exact ZFSet.mem_union.mpr (.inl hx)
    exact ZFSet.mem_union.mpr (.inr (hL a ha hx))

/-- Number the elements outside the root of the members of an uncountable subfamily. -/
private theorem exists_numbering {r : ZFSet.{u}} (hY : Y ∈ K) (hB : B ∈ K) (hr : r ∈ K)
    (hu : ¬ IsCountableIn K B) (hfin : ∀ p ∈ B, IsFiniteIn K p) (hsub : ∀ p ∈ B, p ⊆ Y) :
    ∃ k : ℕ, ∃ g : ℕ → ZFSet.{u}, ∃ C ∈ K, C ⊆ B ∧ ¬ IsCountableIn K C ∧ (∀ j, g j ∈ K) ∧
      (∀ j q y z, ZFSet.pair q y ∈ g j → ZFSet.pair q z ∈ g j → y = z) ∧
      (∀ j q y, ZFSet.pair q y ∈ g j → y ∈ q ∧ y ∉ r) ∧
      ∀ q ∈ C, ∀ y ∈ q, y ∉ r → ∃ j < k, ZFSet.pair q y ∈ g j := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  have hw : ZFSet.omega.{u} ∈ K := omega_mem
  have hP := powersetIn_mem (prod_mem hw hY)
  have hR : Definable2 K (fun q f ↦ ∃ n ∈ ZFSet.omega, IsBijection n q f) :=
    (DefinablePred.bex_const ht hw (Delta0Pred.isBijection ht hn 0 1 2).toDefinable).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨h, hh, hhf, hhs⟩ := Singular.select_rel hB hP hR fun q hq ↦ by
    obtain ⟨k, f, hf, hb⟩ := hfin q hq
    refine ⟨f, (mem_powersetIn (prod_mem hw hY)).mpr ⟨hf, fun z hz ↦ ?_⟩, _,
      zfNat_mem_omega k, hb⟩
    obtain ⟨a, ha, b, hb', rfl⟩ := ZFSet.mem_prod.mp (hb.1.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha,
      hsub q hq hb'⟩
  have hhi := isFunction_of_isFunc hhf
  obtain ⟨n, hn', hC⟩ := exists_uncountable_class hB hw isCountableIn_omega hu
    (R := fun q n ↦ ∃ f ∈ powersetIn K (ZFSet.prod ZFSet.omega Y), ZFSet.pair q f ∈ h ∧
      IsBijection n q f)
    ((DefinablePred.bex_const ht hP ((Delta0Pred.pair_mem_const ht hn hh 1 0).toDefinable.and
      (Delta0Pred.isBijection ht hn 2 1 0).toDefinable)).of_iff fun _ _ ↦ Iff.rfl)
    fun q hq ↦ by
      obtain ⟨f, hf, -⟩ := hhf.2 q hq
      obtain ⟨n, hn, h'⟩ := hhs q f hf
      exact ⟨n, hn, f, (ZFSet.pair_mem_prod.mp (hhf.1 hf)).2, hf, h'⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn'
  have hCK : ZFSet.sep (fun q ↦ ∃ f ∈ powersetIn K (ZFSet.prod ZFSet.omega Y),
      ZFSet.pair q f ∈ h ∧ IsBijection (zfNat k) q f) B ∈ K := by
    refine sep_mem_of_definable (((DefinablePred.bex_const ht hP
      ((Delta0Pred.pair_mem_const ht hn hh 2 0).toDefinable.and
      (Delta0Pred.isBijection ht hn 1 2 0).toDefinable)).spec (ht hw hn')).of_iff
        fun _ _ ↦ Iff.rfl) hB
  let S (j : ℕ) (q y : ZFSet.{u}) : Prop := y ∈ q ∧ y ∉ r ∧
    ∃ f ∈ powersetIn K (ZFSet.prod ZFSet.omega Y), ZFSet.pair q f ∈ h ∧
      ZFSet.pair (zfNat j) y ∈ f
  have hS (j) : Definable2 K (S j) := by
    refine ((((DefinablePred.mem hn 2 1).and ((DefinablePred.mem_const hr 2).not.and
      (DefinablePred.bex_const ht hP ((Delta0Pred.pair_mem_const ht hn hh 2 0).toDefinable.and
        (Delta0Pred.pair_mem ht hn 1 3 0).toDefinable)))).spec
          (ht hw (zfNat_mem_omega j)))).of_iff fun _ _ ↦ Iff.rfl
  have hg (j q y) : ZFSet.pair q y ∈ ZFSet.pairSep (S j) B Y ↔ q ∈ B ∧ y ∈ Y ∧ S j q y := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨q, ha, y, hb, rfl, h⟩⟩
  refine ⟨k, fun j ↦ ZFSet.pairSep (S j) B Y, _, hCK, ZFSet.sep_subset, hC,
    fun j ↦ pairSep_mem (hS j) hB hY, fun j q y z hy hz ↦ ?_, fun j q y h ↦ ?_,
    fun q hq y hy hyr ↦ ?_⟩
  · obtain ⟨hq, -, -, -, f, -, hf, hy⟩ := (hg j q y).mp hy
    obtain ⟨-, -, -, -, f', -, hf', hz⟩ := (hg j q z).mp hz
    obtain rfl := hhi.2 _ _ _ hf hf'
    obtain ⟨_, -, hb⟩ := hhs q f hf
    exact (isFunction_of_isFunc hb.1.1).2 _ _ _ hy hz
  · obtain ⟨-, -, h, h', -⟩ := (hg j q y).mp h
    exact ⟨h, h'⟩
  obtain ⟨hq, f, hfP, hf, hb⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨a, ha, hay⟩ := hb.2.2 y hy
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha)
  have hj := zfNat_mem_iff.mp ha
  exact ⟨j, hj, (hg j q y).mpr ⟨hq, hsub q hq hy, hy, hyr, f, hfP, hf, hay⟩⟩

/-- Members of the family which meet the predecessors of the finite set `p`. -/
private theorem exists_wide (T : ThinOrder K Y D) (hY : Y ∈ K) (hD : D ∈ K) (hC : C ∈ K)
    {r : ZFSet.{u}} (hr : r ∈ K) (hu : ¬ IsCountableIn K C) (hCY : ∀ q ∈ C, q ⊆ Y)
    (hΔ : ∀ q ∈ C, ∀ q' ∈ C, ∀ y ∈ q, y ∈ q' → y ∉ r → q = q')
    (hp : p ∈ K) (hpY : p ⊆ Y) (hpf : IsFiniteIn K p)
    (hbad : ∀ q ∈ C, p ≠ q → ∃ x ∈ p, ∃ y ∈ q, x ∉ r ∧ y ∉ r ∧
      (ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D))
    {g : ℕ → ZFSet.{u}} (hg : ∀ j, g j ∈ K) {k : ℕ}
    (hgs : ∀ q ∈ C, ∀ y ∈ q, y ∉ r → ∃ j < k, ZFSet.pair q y ∈ g j) :
    ∃ x ∈ p, x ∉ r ∧ ∃ j < k, x ∈ wide K Y D C (g j) := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  have hpc := isCountableIn_of_isFiniteIn hp hpf
  let E := ZFSet.sep (fun y ↦ ∃ x ∈ p, ZFSet.pair y x ∈ D) Y
  have hE : E ∈ K := sep_mem_of_definable ((DefinablePred.bex_const ht hp
    (Delta0Pred.pair_mem_const ht hn hD 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl) hY
  have hEc : IsCountableIn K E := by
    by_contra h
    obtain ⟨x, hx, hxu⟩ := exists_uncountable_class hE hp hpc h
      (R := fun y x ↦ ZFSet.pair y x ∈ D)
      ((Delta0Pred.pair_mem_const ht hn hD 0 1).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
      fun y hy ↦ (ZFSet.mem_sep.mp hy).2
    have hs {A : ZFSet.{u}} (hA : A ∈ K) : ZFSet.sep (fun y ↦ ZFSet.pair y x ∈ D) A ∈ K :=
      sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := K) [x, D]
        (by simp [ht hp hx, hD])).of_iff fun _ _ ↦ Iff.rfl) hA
    exact hxu (isCountableIn_of_subset (hs hE) (hs hY) (fun y hy ↦ ZFSet.mem_sep.mpr
      ⟨ZFSet.sep_subset (ZFSet.mem_sep.mp hy).1, (ZFSet.mem_sep.mp hy).2⟩) (T.preds x (hpY hx)))
  let Z := ZFSet.sep (fun q ↦ q = p ∨ ∃ y ∈ E, y ∈ q ∧ y ∉ r) C
  have hZd : Definable1 K (fun q ↦ ∃ y ∈ E, y ∈ q ∧ y ∉ r) := (DefinablePred.bex_const ht hE
    ((DefinablePred.mem hn 0 1).and (DefinablePred.mem_const hr 0).not)).of_iff fun _ _ ↦ Iff.rfl
  have hZ' := sep_mem_of_definable hZd hC
  have hZ'c : IsCountableIn K (ZFSet.sep (fun q ↦ ∃ y ∈ E, y ∈ q ∧ y ∉ r) C) := by
    refine SouslinPair.countable_of_relation hZ' hE hEc (R := fun q y ↦ y ∈ q ∧ y ∉ r)
      (((DefinablePred.mem hn 1 0).and (DefinablePred.mem_const hr 1).not).of_iff
        fun _ _ ↦ Iff.rfl) (fun q hq ↦ (ZFSet.mem_sep.mp hq).2) fun q hq q' hq' y _ h h' ↦
          hΔ q (ZFSet.sep_subset hq) q' (ZFSet.sep_subset hq') y h.1 h'.1 h.2
  have hZK := insert_mem hp hZ'
  have hZc := isCountableIn_insert hp hZ' hZ'c
  let C' := C \ insert p (ZFSet.sep (fun q ↦ ∃ y ∈ E, y ∈ q ∧ y ∉ r) C)
  have hC' : C' ∈ K := sdiff_mem hC hZK
  have hC'u : ¬ IsCountableIn K C' := fun h ↦ hu (isCountableIn_of_subset hC
    (union_mem hC' hZK) (fun q hq ↦ by
      by_cases h : q ∈ insert p (ZFSet.sep (fun q ↦ ∃ y ∈ E, y ∈ q ∧ y ∉ r) C)
      · exact ZFSet.mem_union.mpr (.inr h)
      exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_sdiff.mpr ⟨hq, h⟩)))
    (isCountableIn_union hC' hZK h hZc))
  have hC's {q} (hq : q ∈ C') : q ∈ C := (ZFSet.mem_sdiff.mp hq).1
  obtain ⟨x, hx, hxu⟩ := exists_uncountable_class hC' hp hpc hC'u
    (R := fun q x ↦ x ∉ r ∧ ∃ y ∈ q, y ∉ r ∧ ZFSet.pair x y ∈ D)
    (((DefinablePred.mem_const hr 1).not.and (DefinablePred.bex ht 0
      ((DefinablePred.mem_const hr 0).not.and
        (Delta0Pred.pair_mem_const ht hn hD 2 0).toDefinable))).of_iff fun _ _ ↦ Iff.rfl)
    fun q hq ↦ by
      obtain ⟨hqC, hq⟩ := ZFSet.mem_sdiff.mp hq
      obtain ⟨x, hx, y, hy, hxr, hyr, h | h⟩ := hbad q hqC fun h ↦ hq (h ▸ ZFSet.mem_insert _ _)
      · exact ⟨x, hx, hxr, y, hy, hyr, h⟩
      exact (hq (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr ⟨hqC, y,
        ZFSet.mem_sep.mpr ⟨hCY q hqC hy, x, hx, h⟩, hy, hyr⟩))).elim
  obtain ⟨q₀, hq₀⟩ := nonempty_of_uncountable hxu
  have hxr := (ZFSet.mem_sep.mp hq₀).2.1
  have hxK := ht hp hx
  refine ⟨x, hx, hxr, ?_⟩
  by_contra hno
  push Not at hno
  obtain ⟨U, hU, hUc, hUs⟩ := exists_countable_cover (List.range k)
    (s := fun j ↦ above Y D C (g j) x) fun j hj ↦ ⟨above_mem hY hD hC (hg j) hxK, by
      by_contra h
      exact hno j (List.mem_range.mp hj) (ZFSet.mem_sep.mpr ⟨hpY hx, h⟩)⟩
  refine hxu (isCountableIn_of_subset ?_ hU (fun q hq ↦ ?_) hUc)
  · exact sep_mem_of_definable ((((((DefinablePred.mem_const hr 0).not.and
      (DefinablePred.bex ht 1 ((DefinablePred.mem_const hr 0).not.and
        (Delta0Pred.pair_mem_const ht hn hD 1 0).toDefinable)))).spec hxK)).of_iff
          fun _ _ ↦ Iff.rfl) hC'
  obtain ⟨hq, -, y, hy, hyr, h⟩ := ZFSet.mem_sep.mp hq
  obtain ⟨j, hj, hjg⟩ := hgs q (hC's hq) y hy hyr
  exact hUs j (List.mem_range.mpr hj)
    (ZFSet.mem_sep.mpr ⟨hC's hq, y, hCY q (hC's hq) hy, hjg, h⟩)

/-- **Finite antichains of a thin order.** Let `A` be a family of finite sets without comparable
elements, such that the union of any two of them has comparable elements. If the order has no
uncountable chain, then `A` is countable. -/
theorem ThinOrder.isCountableIn_of_crossing (T : ThinOrder K Y D) (hY : Y ∈ K) (hD : D ∈ K)
    (hA : A ∈ K) (hfin : ∀ p ∈ A, IsFiniteIn K p) (hsub : ∀ p ∈ A, p ⊆ Y)
    (hfree : ∀ p ∈ A, ∀ x ∈ p, ∀ y ∈ p, ZFSet.pair x y ∉ D)
    (hbad : ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
      ∃ x ∈ p, ∃ y ∈ q, ZFSet.pair x y ∈ D ∨ ZFSet.pair y x ∈ D) : IsCountableIn K A := by
  have ht := TransitiveModel.trans (M := K)
  have hn := TransitiveModel.nonempty (M := K)
  by_contra hu
  obtain ⟨B, hB, hBA, hBu, r, hr, hBr⟩ := delta_system_lemma hA hu hfin
  obtain ⟨k, g, C, hC, hCB, hCu, hg, hgf, hgr, hgs⟩ := exists_numbering hY hB hr hBu
    (fun p h ↦ hfin p (hBA h)) fun p h ↦ hsub p (hBA h)
  have hCA {p} (h : p ∈ C) : p ∈ A := hBA (hCB h)
  have hΔ {p q y} (hp : p ∈ C) (hq : q ∈ C) (h : y ∈ p) (h' : y ∈ q) (hyr : y ∉ r) : p = q := by
    by_contra hne
    exact hyr (hBr p (hCB hp) q (hCB hq) hne ▸ ZFSet.mem_inter.mpr ⟨h, h'⟩)
  have hrs {p q y} (hp : p ∈ C) (hq : q ∈ C) (hne : p ≠ q) (h : y ∈ r) : y ∈ p ∧ y ∈ q :=
    ZFSet.mem_inter.mp (hBr p (hCB hp) q (hCB hq) hne ▸ h)
  let L := (Finset.range (k + 1) ×ˢ Finset.range k ×ˢ Finset.range (k + 1) ×ˢ
    Finset.range k).toList
  obtain ⟨F, hF, hFL⟩ := exists_family T hY hD hC hg hgf hCu L
  classical
  obtain ⟨U, hU, hUc, hUs⟩ := exists_countable_cover L
    (s := fun a ↦ if a.1 = a.2.2.1 then ∅ else
      wide K Y D (F a.1) (g a.2.1) ∩ wide K Y D (F a.2.2.1) (g a.2.2.2)) fun a ha ↦ by
    split_ifs with h
    · exact ⟨empty_mem K, isCountableIn_empty⟩
    exact ⟨inter_mem (wide_mem hY hD (hF _).1 (hg _)) (wide_mem hY hD (hF _).1 (hg _)),
      hFL _ _ _ _ ha h⟩
  obtain ⟨p, hp, hpU⟩ : ∃ p ∈ C, ∀ u ∈ U, u ∈ p → u ∈ r := by
    by_contra h
    push Not at h
    exact hCu (SouslinPair.countable_of_relation hC hU hUc (R := fun p u ↦ u ∈ p ∧ u ∉ r)
      (((DefinablePred.mem hn 1 0).and (DefinablePred.mem_const hr 1).not).of_iff
        fun _ _ ↦ Iff.rfl) h fun p hp q hq u _ h h' ↦ hΔ hp hq h.1 h'.1 h.2)
  have hpK := ht hC hp
  have key (i : ℕ) : ∃ x ∈ p, x ∉ r ∧ ∃ j < k, x ∈ wide K Y D (F i) (g j) := by
    have hFC := (hF i).2.1
    refine exists_wide T hY hD (hF i).1 hr (hF i).2.2 (fun q hq ↦ hsub q (hCA (hFC hq)))
      (fun q hq q' hq' y h h' ↦ hΔ (hFC hq) (hFC hq') h h') hpK (hsub p (hCA hp))
      (hfin p (hCA hp)) (fun q hq hne ↦ ?_) hg fun q hq ↦ hgs q (hFC hq)
    have hqC := hFC hq
    obtain ⟨x, hx, y, hy, h⟩ := hbad p (hCA hp) q (hCA hqC) hne
    refine ⟨x, hx, y, hy, fun hxr ↦ ?_, fun hyr ↦ ?_, h⟩
    · have := (hrs hp hqC hne hxr).2
      exact h.elim (hfree q (hCA hqC) x this y hy) (hfree q (hCA hqC) y hy x this)
    have := (hrs hp hqC hne hyr).1
    exact h.elim (hfree p (hCA hp) x hx y this) (hfree p (hCA hp) y this x hx)
  choose x hxp hxr j hj hxw using key
  choose l hl hlx using fun i ↦ hgs p hp (x i) (hxp i) (hxr i)
  obtain ⟨i, hi, i', hi', hne, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (k + 1)) (t := Finset.range k) (f := l) (by simp)
    fun i _ ↦ Finset.mem_coe.mpr (Finset.mem_range.mpr (hl i))
  have hxx : x i = x i' := hgf (l i) p _ _ (hlx i) (he ▸ hlx i')
  refine hxr i (hpU _ (hUs (i, j i, i', j i') ?_ ?_) (hxp i))
  · simp only [L, Finset.mem_toList, Finset.mem_product]
    exact ⟨hi, Finset.mem_range.mpr (hj i), hi', Finset.mem_range.mpr (hj i')⟩
  simp only [ite_eq_right hne]
  exact ZFSet.mem_inter.mpr ⟨hxw i, hxx ▸ hxw i'⟩

end TopologyByExample.Forcing.CoherentTree
