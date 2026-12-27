/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.OpenColouring.Statement
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bad slices of an open colouring

Let `W` be a set of finite sequences of points of `X`. A bad slice given by `W` is a set of points
`x` in the closure of the set of `k`-th coordinates of those sequences in `W` which respect some
given data, such that no such coordinate forms a coloured pair with `x`. A bad slice contains no
coloured pair (`ocaBadSlicePred.not_openPair`). The file starts with two facts on finite initial
segments of reals.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Two finite initial segments of the same `x ∈ ω^ω` are comparable under `⊆`. -/
theorem oca_finSeq_comparable {x s₁ s₂ : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x)
    (hs₁ : s₁ ∈ finSeqs ZFSet.omega.{u}) (hs₂ : s₂ ∈ finSeqs ZFSet.omega.{u})
    (h1 : s₁ ⊆ x) (h2 : s₂ ⊆ x) : s₁ ⊆ s₂ ∨ s₂ ⊆ s₁ := by
  obtain ⟨n₁, hn₁, hs₁F⟩ := mem_finSeqs.mp hs₁
  obtain ⟨n₂, hn₂, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hSub : ∀ a b n m, ZFSet.IsFunc n ZFSet.omega.{u} a → ZFSet.IsFunc m ZFSet.omega.{u} b →
      a ⊆ x → b ⊆ x → n ⊆ m → a ⊆ b := by
    intro a b n m haF hbF hax hbx hnm p hp
    obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp (haF.1 hp)
    obtain ⟨v', hiv', _⟩ := hbF.2 i (hnm hi)
    have hvEq : v = v' := (isFunction_of_isFunc hx).2 i v v' (hax hp) (hbx hiv')
    exact hvEq ▸ hiv'
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁) (isOrdinal_omega.mem hn₂) with
    hlt | rfl | hgt
  · exact Or.inl (hSub s₁ s₂ n₁ n₂ hs₁F hs₂F h1 h2
      (fun _ h => (isOrdinal_omega.mem hn₂).isTransitive _ hlt h))
  · exact Or.inl (hSub s₁ s₂ n₁ n₁ hs₁F hs₂F h1 h2 fun _ h => h)
  · exact Or.inr (hSub s₂ s₁ n₂ n₁ hs₂F hs₁F h2 h1
      (fun _ h => (isOrdinal_omega.mem hn₁).isTransitive _ hgt h))

/-- Restriction of `x ∈ ω^ω` to `L ∈ ω` belongs to `finSeqs ω`, has domain `L`, and contains
every finite initial segment of `x` of length `⊆ L`. -/
theorem oca_restrict_omega {x L : ZFSet.{u}}
    (hx : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} x) (hL : L ∈ ZFSet.omega.{u}) :
    restrict x L ∈ finSeqs ZFSet.omega.{u} ∧ ZFSet.IsFunc L ZFSet.omega.{u} (restrict x L) ∧
      restrict x L ⊆ x ∧
      ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → dom s ⊆ L → s ⊆ restrict x L := by
  have hLSub : L ⊆ ZFSet.omega.{u} := fun _ h => isOrdinal_omega.isTransitive _ hL h
  have hRF : ZFSet.IsFunc L ZFSet.omega.{u} (restrict x L) := by
    refine ⟨fun p hp => ?_, fun i hi => ?_⟩
    · obtain ⟨hpx, _⟩ := mem_restrict.mp hp
      obtain ⟨i, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hpx)
      exact ZFSet.pair_mem_prod.mpr ⟨(pair_mem_restrict.mp hp).2, hv⟩
    · obtain ⟨v, hiv, hu⟩ := hx.2 i (hLSub hi)
      exact ⟨v, pair_mem_restrict.mpr ⟨hiv, hi⟩, fun w hw => hu w (pair_mem_restrict.mp hw).1⟩
  refine ⟨mem_finSeqs.mpr ⟨L, hL, hRF⟩, hRF, fun _ hp => (mem_restrict.mp hp).1,
    fun s hs hsx hdom p hp => ?_⟩
  obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
  exact pair_mem_restrict.mpr ⟨hsx hp, hdom (mem_dom.mpr ⟨v, hp⟩)⟩

/-- The sequence `u` of length `n` belongs to `W`, its entries extend the entries of `V`, and its
first `k` entries form coloured pairs with the entries of `z`. -/
@[expose] def ocaInW' (X B W n k z V u : ZFSet.{u}) : Prop :=
  u ∈ W ∧ ZFSet.IsFunc n X u ∧ (∀ i ∈ n, apply V i ⊆ apply u i) ∧
    ∀ j ∈ k, OCAOpenPair B (apply u j) (apply z j)

/-- All finite parts of `x` are contained in reals `u k` of good sequences `u ∈ W`, but no such real
forms an open pair with `x`. -/
@[expose] def ocaBadSlicePred (X B W n k z V x : ZFSet.{u}) : Prop :=
  (∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → ∃ u ∈ W, ocaInW' X B W n k z V u ∧ s ⊆ apply u k) ∧
    ¬ ∃ u ∈ W, ocaInW' X B W n k z V u ∧ OCAOpenPair B (apply u k) x

/-- Two points of one bad slice do not form a coloured pair. -/
theorem ocaBadSlicePred.not_openPair {X B W n k z V x y : ZFSet.{u}}
    (hx : ocaBadSlicePred X B W n k z V x) (hy : ocaBadSlicePred X B W n k z V y) :
    ¬ OCAOpenPair B x y := fun ⟨s, hs, t, ht, hst, hsx, hty⟩ ↦
  let ⟨u, huW, huIn, hsu⟩ := hx.1 s hs hsx
  hy.2 ⟨u, huW, huIn, s, hs, t, ht, hst, hsu, hty⟩

section Definable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X B : ZFSet.{u}}
  {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- Forming a coloured pair is definable. -/
theorem definable_ocaOpenPair (hB : B ∈ M) (ht : DefTerm M t) (hs : DefTerm M s) :
    DefinablePred M fun ρ ↦ OCAOpenPair B (t ρ) (s ρ) := by
  have hF := finSeqs_mem_of_mem (omega_mem (M := M))
  refine Definable2.app (P := OCAOpenPair B) ?_ ht hs
  unfold OCAOpenPair
  generalize finSeqs ZFSet.omega = F at *
  zfdef

variable {W n k z V u x : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The conditions on a sequence in the definition of a bad slice are definable. -/
theorem definable_ocaInW' (hX : X ∈ M) (hB : B ∈ M) (hW : DefTerm M W) (hn : DefTerm M n)
    (hk : DefTerm M k) (hz : DefTerm M z) (hV : DefTerm M V) (hu : DefTerm M u) :
    DefinablePred M fun ρ ↦ ocaInW' X B (W ρ) (n ρ) (k ρ) (z ρ) (V ρ) (u ρ) :=
  .and (.mem' hu hW) (.and (.isFunc' hn (.const hX) hu) (.and
    (.ball' hn (.subset' (.apply hV.shift (.var 0)) (.apply hu.shift (.var 0))))
    (.ball' hk (definable_ocaOpenPair hB (.apply hu.shift (.var 0)) (.apply hz.shift (.var 0))))))

/-- Membership in a bad slice is definable. -/
theorem definable_ocaBadSlicePred (hX : X ∈ M) (hB : B ∈ M) (hW : DefTerm M W) (hn : DefTerm M n)
    (hk : DefTerm M k) (hz : DefTerm M z) (hV : DefTerm M V) (hx : DefTerm M x) :
    DefinablePred M fun ρ ↦ ocaBadSlicePred X B (W ρ) (n ρ) (k ρ) (z ρ) (V ρ) (x ρ) :=
  .and (.ball' (.const (finSeqs_mem_of_mem omega_mem)) (.imp (.subset' (.var 0) hx.shift)
      (.bex' hW.shift (.and (definable_ocaInW' hX hB (hW.lift 2) (hn.lift 2) (hk.lift 2) (hz.lift 2)
        (hV.lift 2) (.var 0)) (.subset' (.var 1) (.apply (.var 0) (hk.lift 2)))))))
    (.not (.bex' hW (.and (definable_ocaInW' hX hB hW.shift hn.shift hk.shift hz.shift hV.shift
      (.var 0)) (definable_ocaOpenPair hB (.apply (.var 0) hk.shift) hx.shift))))

end Definable

end TopologyByExample.Forcing
