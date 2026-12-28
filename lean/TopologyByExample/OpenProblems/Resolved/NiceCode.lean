/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Constructible.Condensation
public import TopologyByExample.OpenProblems.Resolved.NiceFamilies

/-!
# A first-order description of the ordinals moved by a nice family

An ordinal `κ` is moved if there are a nice family of subsets of a set `X` and a function from `X`
to `κ` which is constant on no member of the family. We show that the moved ordinals are defined by
a formula of the language of set theory, and that a transitive class can be used to evaluate this
formula if it contains the necessary subsets.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Resolved.NiceFamilies

open Forcing

/-- The ordinal `κ` is moved by a nice family: some function to `κ` is constant on no member. -/
@[expose] def Moved (κ : Ordinal.{0}) : Prop :=
  ∃ (X : Type) (τ : Set (Set X)) (f : X → Ordinal.{0}), Nice τ ∧ (∀ y, f y < κ) ∧
    ∀ V ∈ τ, ∀ a, ¬ ∀ y ∈ V, f y = a

/-- The set `t` is a nice family and `F` relates its points to elements of `k`, in such a way that
no element of `k` is related to all points of a member. The quantifiers over subsets and relations
are restricted to the class `T`. -/
@[expose] def IsCode (T : Set ZFSet.{0}) (k t F w : ZFSet.{0}) : Prop :=
  w = ZFSet.omega ∧ t ≠ ∅ ∧ (∀ U ∈ t, U ≠ ∅) ∧
  (∀ U ∈ t, ∀ V ∈ t, ∀ y ∈ V, y ∈ U → ∃ W ∈ t, W ⊆ U ∧ W ⊆ V) ∧
  (∀ A ∈ T, ∀ U ∈ t, ∃ V ∈ t, V ⊆ U ∧ (V ⊆ A ∨ ∀ y ∈ V, y ∉ A)) ∧
  (∀ G ∈ T, ∀ U ∈ t, (∀ y ∈ U, ∃ n ∈ w, ZFSet.pair y n ∈ G) →
    ∃ n ∈ w, ∃ V ∈ t, V ⊆ U ∧ ∀ y ∈ V, ZFSet.pair y n ∈ G) ∧
  (∀ U ∈ t, ∀ y ∈ U, ∃ a ∈ k, ZFSet.pair y a ∈ F) ∧
  ∀ a ∈ k, ∀ U ∈ t, ∃ y ∈ U, ZFSet.pair y a ∉ F

/-- The formula for moved ordinals. -/
@[expose] def HasCode (T : Set ZFSet.{0}) (ρ : ℕ → ZFSet.{0}) : Prop :=
  ∃ t ∈ T, ∃ F ∈ T, ∃ w ∈ T, IsCode T (ρ 0) t F w

theorem pureFormula_hasCode : PureFormula HasCode := by
  have h1 := (PureDelta0.isOmega.{0} 0).toPureFormula
  have h2 := (PureDelta0.isEmpty.{0} 2).not.toPureFormula
  have h3 := (PureDelta0.ball.{0} 2 (.not (.isEmpty 0))).toPureFormula
  have h4 := (PureDelta0.ball.{0} 2 (.ball 3 (.ball 0 (.imp (.mem 0 2)
    (.bex 5 (.and (.subset 0 3) (.subset 0 2))))))).toPureFormula
  have h5 := ((PureDelta0.ball.{0} 3 (.bex 4 (.and (.subset 0 1) (.or (.subset 0 2)
    (.ball 0 (.not (.mem 0 3))))))).toPureFormula).all
  have h6 := ((PureDelta0.ball.{0} 3 (.imp (.ball 0 (.bex 3 (.pair_mem 1 0 3)))
    (.bex 2 (.bex 5 (.and (.subset 0 2) (.ball 0 (.pair_mem 0 2 4))))))).toPureFormula).all
  have h7 := (PureDelta0.ball.{0} 2 (.ball 0 (.bex 5 (.pair_mem 1 0 4)))).toPureFormula
  have h8 := (PureDelta0.ball.{0} 3 (.ball 3 (.bex 0 (.not (.pair_mem 0 2 4))))).toPureFormula
  exact (h1.and (h2.and (h3.and (h4.and (h5.and (h6.and (h7.and h8))))))).ex.ex.ex.of_iff
    fun _ _ _ _ => Iff.rfl

private theorem exists_mem_of_ne_empty {x : ZFSet.{0}} (h : x ≠ ∅) : ∃ y, y ∈ x := by
  by_contra! h1
  exact h ((ZFSet.eq_empty x).mpr h1)

/-- A code whose subsets and relations are contained in the class describes a moved ordinal. -/
theorem IsCode.moved {T : Set ZFSet.{0}} {κ : Ordinal.{0}} {t F w : ZFSet.{0}}
    (h : IsCode T κ.toZFSet t F w) (hA : ∀ A ⊆ ZFSet.sUnion t, A ∈ T)
    (hG : ∀ G ⊆ (ZFSet.sUnion t).prod ZFSet.omega, G ∈ T) : Moved κ := by
  classical
  obtain ⟨rfl, h2, h3, h4, h5, h6, h7, h8⟩ := h
  let e : Shrink.{0} (ZFSet.sUnion t) → ZFSet.{0} := fun x => ((equivShrink _).symm x).val
  have he : Function.Injective e := Subtype.val_injective.comp (Equiv.injective _)
  have het (x) : e x ∈ ZFSet.sUnion t := ((equivShrink _).symm x).property
  have hes {y : ZFSet.{0}} {U : ZFSet.{0}} (hU : U ∈ t) (hy : y ∈ U) : ∃ x, e x = y :=
    ⟨equivShrink _ ⟨y, ZFSet.mem_sUnion.mpr ⟨U, hU, hy⟩⟩, by simp [e]⟩
  have hf (x) : ∃ a < κ, ZFSet.pair (e x) a.toZFSet ∈ F := by
    obtain ⟨U, hU, hx⟩ := ZFSet.mem_sUnion.mp (het x)
    obtain ⟨a, ha, haF⟩ := h7 U hU _ hx
    obtain ⟨b, hb, rfl⟩ := Ordinal.mem_toZFSet_iff.mp ha
    exact ⟨b, hb, haF⟩
  choose f hfκ hfF using hf
  have hne {U : ZFSet.{0}} (hU : U ∈ t) : ∃ x, e x ∈ U := by
    obtain ⟨y, hy⟩ := exists_mem_of_ne_empty (h3 U hU)
    obtain ⟨x, rfl⟩ := hes hU hy
    exact ⟨x, hy⟩
  refine ⟨_, {V | ∃ U ∈ t, V = {x | e x ∈ U}}, f, ⟨?_, ?_, ?_, ?_, ?_⟩, hfκ, ?_⟩
  · obtain ⟨U, hU⟩ := exists_mem_of_ne_empty h2
    exact ⟨_, U, hU, rfl⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact hne hU
  · rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ ⟨x, hx, hx'⟩
    obtain ⟨W, hW, hWU, hWV⟩ := h4 U hU V hV _ hx' hx
    exact ⟨_, ⟨W, hW, rfl⟩, fun y hy => ⟨hWU hy, hWV hy⟩⟩
  · rintro A _ ⟨U, hU, rfl⟩
    let A' : ZFSet.{0} := ZFSet.sep (fun y => ∃ x ∈ A, e x = y) (ZFSet.sUnion t)
    have hA' (x) : e x ∈ A' ↔ x ∈ A := by
      simp only [A', ZFSet.mem_sep, het x, true_and]
      exact ⟨fun ⟨y, hy, hyx⟩ => he hyx ▸ hy, fun hx => ⟨x, hx, rfl⟩⟩
    obtain ⟨V, hV, hVU, hVA⟩ := h5 A' (hA A' (ZFSet.sep_subset)) U hU
    refine ⟨_, ⟨V, hV, rfl⟩, fun y hy => hVU hy, hVA.imp (fun h x hx => ?_) fun h x hx => ?_⟩
    · exact (hA' x).mp (h hx)
    · exact fun hxA => h _ hx ((hA' x).mpr hxA)
  · rintro g _ ⟨U, hU, rfl⟩
    let G : ZFSet.{0} := ZFSet.sep (fun p => ∃ x, p = ZFSet.pair (e x) (zfNat (g x)))
      ((ZFSet.sUnion t).prod ZFSet.omega)
    have hG' (x) (n : ℕ) : ZFSet.pair (e x) (zfNat n) ∈ G ↔ g x = n := by
      simp only [G, ZFSet.mem_sep, ZFSet.pair_mem_prod, het x, zfNat_mem_omega n, true_and,
        ZFSet.pair_inj]
      refine ⟨fun ⟨y, hy, hyn⟩ => ?_, fun h => ⟨x, rfl, h ▸ rfl⟩⟩
      rw [he hy]
      exact (zfNat_injective hyn).symm
    obtain ⟨n, hn, V, hV, hVU, hVG⟩ := h6 G (hG G ZFSet.sep_subset) U hU fun y hy => by
      obtain ⟨x, rfl⟩ := hes hU hy
      exact ⟨zfNat (g x), zfNat_mem_omega _, (hG' x _).mpr rfl⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, ⟨V, hV, rfl⟩, fun y hy => hVU hy, n, fun x hx => (hG' x n).mp (hVG _ hx)⟩
  · rintro _ ⟨U, hU, rfl⟩ a ha
    obtain ⟨x₀, hx₀⟩ := hne hU
    have haκ : a < κ := ha x₀ hx₀ ▸ hfκ x₀
    obtain ⟨y, hy, hyF⟩ := h8 _ (Ordinal.toZFSet_mem_toZFSet_iff.mpr haκ) U hU
    obtain ⟨x, rfl⟩ := hes hU hy
    exact hyF (ha x hy ▸ hfF x)

/-- Every moved ordinal has a code. -/
theorem Moved.exists_isCode {κ : Ordinal.{0}} (h : Moved κ) :
    ∃ t F : ZFSet.{0}, ∀ T : Set ZFSet.{0}, IsCode T κ.toZFSet t F ZFSet.omega := by
  classical
  obtain ⟨X, τ, f, hτ, hf, hfτ⟩ := h
  let c (x : X) : ZFSet.{0} := (Ordinal.typein (WellOrderingRel (α := X)) x).toZFSet
  have hc : Function.Injective c :=
    Ordinal.toZFSet_injective.comp (Ordinal.typein_injective WellOrderingRel)
  let s (V : Set X) : ZFSet.{0} := ZFSet.range fun x : V => c x
  have hs {V : Set X} {y : ZFSet.{0}} : y ∈ s V ↔ ∃ x ∈ V, c x = y := by
    simp only [s, ZFSet.mem_range, Subtype.exists, exists_prop]
  have hsc {V : Set X} {x : X} : c x ∈ s V ↔ x ∈ V := by
    rw [hs]
    exact ⟨fun ⟨y, hy, h⟩ => hc h ▸ hy, fun h => ⟨x, h, rfl⟩⟩
  have hss {V W : Set X} (h : V ⊆ W) : s V ⊆ s W := by
    intro y hy
    obtain ⟨x, hx, rfl⟩ := hs.mp hy
    exact hsc.mpr (h hx)
  let t : ZFSet.{0} := ZFSet.range fun V : τ => s V
  have ht {U : ZFSet.{0}} : U ∈ t ↔ ∃ V ∈ τ, s V = U := by
    simp only [t, ZFSet.mem_range, Subtype.exists, exists_prop]
  let F : ZFSet.{0} := ZFSet.range fun x : X => ZFSet.pair (c x) (f x).toZFSet
  have hF {x : X} {a : Ordinal.{0}} : ZFSet.pair (c x) a.toZFSet ∈ F ↔ f x = a := by
    simp only [F, ZFSet.mem_range, ZFSet.pair_inj]
    exact ⟨fun ⟨y, hy, h⟩ => hc hy ▸ Ordinal.toZFSet_injective h, fun h => ⟨x, rfl, h ▸ rfl⟩⟩
  refine ⟨t, F, fun T => ⟨rfl, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩⟩
  · obtain ⟨V, hV⟩ := hτ.nonempty
    intro h
    exact ZFSet.notMem_empty _ (h ▸ ht.mpr ⟨V, hV, rfl⟩)
  · intro U hU h
    obtain ⟨V, hV, rfl⟩ := ht.mp hU
    obtain ⟨x, hx⟩ := hτ.nonempty_of_mem V hV
    exact ZFSet.notMem_empty _ (h ▸ hsc.mpr hx)
  · intro U hU V hV y hy hyU
    obtain ⟨U, hU', rfl⟩ := ht.mp hU
    obtain ⟨V, hV', rfl⟩ := ht.mp hV
    obtain ⟨x, hx, rfl⟩ := hs.mp hy
    obtain ⟨W, hW, hWUV⟩ := hτ.inter U hU' V hV' ⟨x, hsc.mp hyU, hx⟩
    exact ⟨_, ht.mpr ⟨W, hW, rfl⟩, hss (hWUV.trans inter_subset_left),
      hss (hWUV.trans inter_subset_right)⟩
  · intro A _ U hU
    obtain ⟨U, hU', rfl⟩ := ht.mp hU
    obtain ⟨V, hV, hVU, hVA⟩ := hτ.decide {x | c x ∈ A} U hU'
    refine ⟨_, ht.mpr ⟨V, hV, rfl⟩, hss hVU, hVA.imp (fun h y hy => ?_) fun h y hy => ?_⟩
    · obtain ⟨x, hx, rfl⟩ := hs.mp hy
      exact h hx
    · obtain ⟨x, hx, rfl⟩ := hs.mp hy
      exact h hx
  · intro G _ U hU hUG
    obtain ⟨U, hU', rfl⟩ := ht.mp hU
    have hn (x : X) : ∃ n : ℕ, x ∈ U → ZFSet.pair (c x) (zfNat n) ∈ G := by
      by_cases hx : x ∈ U
      · obtain ⟨n, hn, h⟩ := hUG _ (hsc.mpr hx)
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
        exact ⟨n, fun _ => h⟩
      · exact ⟨0, fun h => absurd h hx⟩
    choose g hg using hn
    obtain ⟨V, hV, hVU, n, hn⟩ := hτ.nat g U hU'
    refine ⟨zfNat n, zfNat_mem_omega n, _, ht.mpr ⟨V, hV, rfl⟩, hss hVU, fun y hy => ?_⟩
    obtain ⟨x, hx, rfl⟩ := hs.mp hy
    exact hn x hx ▸ hg x (hVU hx)
  · intro U hU y hy
    obtain ⟨U, hU', rfl⟩ := ht.mp hU
    obtain ⟨x, hx, rfl⟩ := hs.mp hy
    exact ⟨_, Ordinal.toZFSet_mem_toZFSet_iff.mpr (hf x), hF.mpr rfl⟩
  · intro a ha U hU
    obtain ⟨U, hU', rfl⟩ := ht.mp hU
    obtain ⟨a, -, rfl⟩ := Ordinal.mem_toZFSet_iff.mp ha
    have h1 := hfτ U hU' a
    push Not at h1
    obtain ⟨x, hx, hxa⟩ := h1
    exact ⟨_, hsc.mpr hx, fun h => hxa (hF.mp h)⟩

end TopologyByExample.OpenProblems.Resolved.NiceFamilies
