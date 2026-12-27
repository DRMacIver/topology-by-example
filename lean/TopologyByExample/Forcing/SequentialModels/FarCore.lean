/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.SequentialModels.FarRelationIn

/-!
# The largest interpolating part of a relation

Let `E` be a symmetric relation between sets of natural numbers in a transitive model. Suppose that
it holds only between disjoint sets, is inherited by subsets and is closed under finite unions. A
part `F` of `E` is interpolating if any two sets related by `F` are separated by a set and its
complement. The union of all interpolating parts of `E` in the model is a relation of being far.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Any two members of `p` in the relation `F` are separated by a set `C` and its complement `D` in
`w`. -/
@[expose] def IsInterpolatingOn (w p F : ZFSet.{u}) : Prop :=
  ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ F → ∃ C ∈ p, ZFSet.pair A C ∈ F ∧
    ∃ D ∈ p, (∀ n ∈ w, n ∈ D ↔ n ∉ C) ∧ ZFSet.pair D B ∈ F

/-- The relation `E` is symmetric, holds only between disjoint sets, is inherited by subsets and is
closed under finite unions. -/
structure IsPreFarOn (p E : ZFSet.{u}) : Prop where
  symm : ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ E → ZFSet.pair B A ∈ E
  disjoint : ∀ A ∈ p, ∀ B ∈ p, ZFSet.pair A B ∈ E → ∀ n ∈ A, n ∉ B
  mono : ∀ A ∈ p, ∀ A' ∈ p, ∀ B ∈ p, A ⊆ A' → ZFSet.pair A' B ∈ E → ZFSet.pair A B ∈ E
  union : ∀ A ∈ p, ∀ A' ∈ p, ∀ B ∈ p, ∀ C ∈ p, C = A ∪ A' →
    ZFSet.pair A B ∈ E → ZFSet.pair A' B ∈ E → ZFSet.pair C B ∈ E

/-- A relation of being far has the first four properties. -/
theorem IsFarOn.isPreFarOn {w p R : ZFSet.{u}} (h : IsFarOn w p R) : IsPreFarOn p R :=
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

variable (M : Set ZFSet.{u}) [TransitiveModel M]

/-- The union of the interpolating parts of `E` which belong to the model. -/
@[expose] noncomputable def farCore (E : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ F ∈ powersetIn M (ZFSet.prod (powersetIn M ZFSet.omega)
    (powersetIn M ZFSet.omega)), z ∈ F ∧ (∀ x ∈ F, x ∈ E) ∧
      IsInterpolatingOn ZFSet.omega (powersetIn M ZFSet.omega) F)
    (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))

variable {M}
variable {E : ZFSet.{u}}

/-- Being an interpolating relation is definable. -/
theorem definable_isInterpolatingOn : Definable1 M (fun F ↦
    IsInterpolatingOn ZFSet.omega (powersetIn M ZFSet.omega) F) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hω
  unfold IsInterpolatingOn
  zfdef

/-- The union of the interpolating parts belongs to the model. -/
theorem farCore_mem (hE : E ∈ M) : farCore M E ∈ M := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hω
  have hZ := prod_mem hP hP
  have hZ' := powersetIn_mem hZ
  exact sep_mem_of_definable (by zfdef [definable_isInterpolatingOn]) hZ

/-- The union of the interpolating parts is a part of the relation. -/
theorem farCore_subset : farCore M E ⊆ E := fun _ hz ↦
  let ⟨_, _, _, h, h', _⟩ := ZFSet.mem_sep.mp hz
  h' _ h

/-- An interpolating part of the relation in the model lies in the union of these parts. -/
theorem subset_farCore {F : ZFSet.{u}} (hF : F ∈ M)
    (hFZ : F ⊆ ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega)) (hFE : F ⊆ E)
    (hi : IsInterpolatingOn ZFSet.omega (powersetIn M ZFSet.omega) F) : F ⊆ farCore M E := by
  have hP := powersetIn_mem (omega_mem (M := M))
  exact fun z hz ↦ ZFSet.mem_sep.mpr ⟨hFZ hz, F,
    (mem_powersetIn (prod_mem hP hP)).mpr ⟨hF, hFZ⟩, hz, fun _ h ↦ hFE h, hi⟩

/-- **The union of the interpolating parts is a relation of being far.** -/
theorem isFarOn_farCore (hE : IsPreFarOn (powersetIn M ZFSet.omega) E) :
    IsFarOn ZFSet.omega (powersetIn M ZFSet.omega) (farCore M E) := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := powersetIn_mem hω
  have hZ := prod_mem hP hP
  have hs {a : ZFSet.{u}} (h : a ∈ powersetIn M ZFSet.omega) : a ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp h).2
  have hi {a b : ZFSet.{u}} (ha : a ∈ powersetIn M ZFSet.omega)
      (hb : b ∈ powersetIn M ZFSet.omega) : a ∩ b ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨inter_mem (trans hP ha) (trans hP hb),
      fun _ h ↦ hs ha (ZFSet.mem_inter.mp h).1⟩
  have hu {a b : ZFSet.{u}} (ha : a ∈ powersetIn M ZFSet.omega)
      (hb : b ∈ powersetIn M ZFSet.omega) : a ∪ b ∈ powersetIn M ZFSet.omega :=
    (mem_powersetIn hω).mpr ⟨union_mem (trans hP ha) (trans hP hb),
      fun _ h ↦ (ZFSet.mem_union.mp h).elim (hs ha ·) (hs hb ·)⟩
  have key {A B : ZFSet.{u}} (h : ZFSet.pair A B ∈ farCore M E) : ∃ F ∈ M,
      ZFSet.pair A B ∈ F ∧ F ⊆ E ∧
        IsInterpolatingOn ZFSet.omega (powersetIn M ZFSet.omega) F := by
    obtain ⟨-, F, hF, h, h', hi⟩ := ZFSet.mem_sep.mp h
    exact ⟨F, ((mem_powersetIn hZ).mp hF).1, h, fun _ h ↦ h' _ h, hi⟩
  refine ⟨fun A hA B hB h ↦ ?_, fun A hA B hB h ↦ hE.disjoint A hA B hB (farCore_subset h),
    fun A hA A' hA' B hB hAA h ↦ ?_, fun A hA A' hA' B hB C hC hCA h h' ↦ ?_,
    fun A hA B hB h ↦ ?_⟩
  · obtain ⟨F, hF, h, hFE, hFi⟩ := key h
    let F' := ZFSet.sep (fun z ↦ ∃ X ∈ powersetIn M ZFSet.omega, ∃ Y ∈ powersetIn M ZFSet.omega,
      z = ZFSet.pair X Y ∧ ZFSet.pair Y X ∈ F)
      (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))
    have hF' : F' ∈ M := sep_mem_of_definable (by zfdef) hZ
    have hm {X Y : ZFSet.{u}} (hX : X ∈ powersetIn M ZFSet.omega)
        (hY : Y ∈ powersetIn M ZFSet.omega) : ZFSet.pair X Y ∈ F' ↔ ZFSet.pair Y X ∈ F := by
      refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, X, hX, Y, hY,
        rfl, h⟩⟩
      rintro ⟨-, X', -, Y', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    refine subset_farCore hF' ZFSet.sep_subset (fun z hz ↦ ?_) (fun X hX Y hY h ↦ ?_)
      ((hm hB hA).mpr h)
    · obtain ⟨-, X, hX, Y, hY, rfl, h⟩ := ZFSet.mem_sep.mp hz
      exact hE.symm _ hY _ hX (hFE h)
    · obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hFi Y hY X hX ((hm hX hY).mp h)
      exact ⟨D, hD, (hm hX hD).mpr h2, C, hC, fun n hn ↦ by rw [hDC n hn, not_not],
        (hm hC hY).mpr h1⟩
  · obtain ⟨F, hF, h, hFE, hFi⟩ := key h
    let F' := ZFSet.sep (fun z ↦ ∃ X ∈ powersetIn M ZFSet.omega, ∃ Y ∈ powersetIn M ZFSet.omega,
      z = ZFSet.pair X Y ∧ ∃ X' ∈ powersetIn M ZFSet.omega, X ⊆ X' ∧ ZFSet.pair X' Y ∈ F)
      (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))
    have hF' : F' ∈ M := sep_mem_of_definable (by zfdef) hZ
    have hm {X X' Y : ZFSet.{u}} (hX : X ∈ powersetIn M ZFSet.omega)
        (hX' : X' ∈ powersetIn M ZFSet.omega)
        (hY : Y ∈ powersetIn M ZFSet.omega) (hs : X ⊆ X') (h : ZFSet.pair X' Y ∈ F) :
        ZFSet.pair X Y ∈ F' :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, X, hX, Y, hY, rfl, X', hX', hs, h⟩
    refine subset_farCore hF' ZFSet.sep_subset (fun z hz ↦ ?_) (fun X hX Y hY h ↦ ?_)
      (hm hA hA' hB hAA h)
    · obtain ⟨-, X, hX, Y, hY, rfl, X', hX', hs, h⟩ := ZFSet.mem_sep.mp hz
      exact hE.mono _ hX _ hX' _ hY hs (hFE h)
    · obtain ⟨-, _, -, _, -, he, X', hX', hs, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hFi X' hX' Y hY h
      exact ⟨C, hC, hm hX hX' hC hs h1, D, hD, hDC, hm hD hD hY (fun _ h ↦ h) h2⟩
  · obtain ⟨F, hF, h, hFE, hFi⟩ := key h
    obtain ⟨G, hG, h', hGE, hGi⟩ := key h'
    let F' := ZFSet.sep (fun z ↦ ∃ X ∈ powersetIn M ZFSet.omega, ∃ Y ∈ powersetIn M ZFSet.omega,
      z = ZFSet.pair X Y ∧ ∃ X₁ ∈ powersetIn M ZFSet.omega, ∃ Y₁ ∈ powersetIn M ZFSet.omega,
        ∃ X₂ ∈ powersetIn M ZFSet.omega, ∃ Y₂ ∈ powersetIn M ZFSet.omega,
          (∀ n ∈ ZFSet.omega.{u}, n ∈ X ↔ n ∈ X₁ ∨ n ∈ X₂) ∧
          (∀ n ∈ ZFSet.omega.{u}, n ∈ Y ↔ n ∈ Y₁ ∧ n ∈ Y₂) ∧
          ZFSet.pair X₁ Y₁ ∈ F ∧ ZFSet.pair X₂ Y₂ ∈ G)
      (ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega))
    have hF' : F' ∈ M := sep_mem_of_definable (by zfdef) hZ
    have hm {X₁ Y₁ X₂ Y₂ : ZFSet.{u}} (hX₁ : X₁ ∈ powersetIn M ZFSet.omega)
        (hY₁ : Y₁ ∈ powersetIn M ZFSet.omega) (hX₂ : X₂ ∈ powersetIn M ZFSet.omega)
        (hY₂ : Y₂ ∈ powersetIn M ZFSet.omega) (h : ZFSet.pair X₁ Y₁ ∈ F)
        (h' : ZFSet.pair X₂ Y₂ ∈ G) : ZFSet.pair (X₁ ∪ X₂) (Y₁ ∩ Y₂) ∈ F' :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu hX₁ hX₂, hi hY₁ hY₂⟩, _, hu hX₁ hX₂, _,
        hi hY₁ hY₂, rfl, X₁, hX₁, Y₁, hY₁, X₂, hX₂, Y₂, hY₂, fun _ _ ↦ ZFSet.mem_union,
        fun _ _ ↦ ZFSet.mem_inter, h, h'⟩
    have hF₂ {z : ZFSet.{u}} (hz : z ∈ F') : ∃ X₁ ∈ powersetIn M ZFSet.omega,
        ∃ Y₁ ∈ powersetIn M ZFSet.omega, ∃ X₂ ∈ powersetIn M ZFSet.omega,
          ∃ Y₂ ∈ powersetIn M ZFSet.omega, z = ZFSet.pair (X₁ ∪ X₂) (Y₁ ∩ Y₂) ∧
            ZFSet.pair X₁ Y₁ ∈ F ∧ ZFSet.pair X₂ Y₂ ∈ G := by
      obtain ⟨-, X, hX, Y, hY, rfl, X₁, hX₁, Y₁, hY₁, X₂, hX₂, Y₂, hY₂, h1, h2, h, h'⟩ :=
        ZFSet.mem_sep.mp hz
      refine ⟨X₁, hX₁, Y₁, hY₁, X₂, hX₂, Y₂, hY₂, ZFSet.pair_inj.mpr ⟨?_, ?_⟩, h, h'⟩
      · ext n
        exact ⟨fun h ↦ ZFSet.mem_union.mpr ((h1 n (hs hX h)).mp h),
          fun h ↦ (h1 n (hs (hu hX₁ hX₂) h)).mpr (ZFSet.mem_union.mp h)⟩
      · ext n
        exact ⟨fun h ↦ ZFSet.mem_inter.mpr ((h2 n (hs hY h)).mp h),
          fun h ↦ (h2 n (hs (hi hY₁ hY₂) h)).mpr (ZFSet.mem_inter.mp h)⟩
    have hB' : B ∩ B = B := by ext; simp
    have hmain := hm hA hB hA' hB h h'
    rw [hB', ← hCA] at hmain
    refine subset_farCore hF' ZFSet.sep_subset (fun z hz ↦ ?_) (fun X hX Y hY hXY ↦ ?_) hmain
    · obtain ⟨X₁, hX₁, Y₁, hY₁, X₂, hX₂, Y₂, hY₂, rfl, h, h'⟩ := hF₂ hz
      have hY := hi hY₁ hY₂
      have aux {X Y' : ZFSet.{u}} (hX : X ∈ powersetIn M ZFSet.omega)
          (hY' : Y' ∈ powersetIn M ZFSet.omega) (h : Y₁ ∩ Y₂ ⊆ Y')
          (h' : ZFSet.pair X Y' ∈ E) : ZFSet.pair X (Y₁ ∩ Y₂) ∈ E :=
        hE.symm _ hY _ hX (hE.mono _ hY _ hY' _ hX h (hE.symm _ hX _ hY' h'))
      exact hE.union _ hX₁ _ hX₂ _ hY _ (hu hX₁ hX₂) rfl
        (aux hX₁ hY₁ (fun _ h ↦ (ZFSet.mem_inter.mp h).1) (hFE h))
        (aux hX₂ hY₂ (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (hGE h'))
    · obtain ⟨X₁, hX₁, Y₁, hY₁, X₂, hX₂, Y₂, hY₂, he, h, h'⟩ := hF₂ hXY
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hFi X₁ hX₁ Y₁ hY₁ h
      obtain ⟨C', hC', h1', D', hD', hDC', h2'⟩ := hGi X₂ hX₂ Y₂ hY₂ h'
      refine ⟨C ∩ C', hi hC hC', hm hX₁ hC hX₂ hC' h1 h1', D ∪ D', hu hD hD', fun n hn ↦ ?_,
        hm hD hY₁ hD' hY₂ h2 h2'⟩
      rw [ZFSet.mem_union, ZFSet.mem_inter, hDC n hn, hDC' n hn, not_and_or]
  · obtain ⟨F, hF, h, hFE, hFi⟩ := key h
    let F' := F ∩ ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega)
    have hm {X Y : ZFSet.{u}} (hX : X ∈ powersetIn M ZFSet.omega)
        (hY : Y ∈ powersetIn M ZFSet.omega) (h : ZFSet.pair X Y ∈ F) : ZFSet.pair X Y ∈ F' :=
      ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩⟩
    have hF' : F' ⊆ farCore M E := subset_farCore (inter_mem hF hZ)
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) (fun _ h ↦ hFE (ZFSet.mem_inter.mp h).1)
      fun X hX Y hY h ↦ by
        obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hFi X hX Y hY (ZFSet.mem_inter.mp h).1
        exact ⟨C, hC, hm hX hC h1, D, hD, hDC, hm hD hY h2⟩
    obtain ⟨C, hC, h1, D, hD, hDC, h2⟩ := hFi A hA B hB h
    exact ⟨C, hC, hF' (hm hA hC h1), D, hD, hDC, hF' (hm hD hB h2)⟩

end TopologyByExample.Forcing
