/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.Miller.Definable
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7b

/-!
# Hechler forcing on finite sequences

A condition is a pair `(s, φ)` where `s` is a finite sequence of natural numbers and `φ` assigns
a natural number to each finite sequence. A stronger condition lengthens `s`, and each new value
after an initial segment `u` is at least `φ u`. The function `φ` may also increase.

The generic sequence dominates every function of the ground model. Conditions with the same
sequence `s` have common extensions, so the forcing is `σ`-centred. Under the continuum
hypothesis the conditions can be coded by countable ordinals. The property of being a coded copy
of this order is first-order.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {s t r v φ ψ χ : ZFSet.{u}}

/-- The finite sequences of natural numbers. -/
noncomputable abbrev FS : ZFSet.{u} := finSeqs ZFSet.omega.{u}

/-- The condition `(s, φ)` is stronger than `(t, ψ)`. -/
@[expose] def HLe (s φ t ψ : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ (∀ u ∈ FS.{u}, apply ψ u ⊆ apply φ u) ∧
    ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → snoc u k ⊆ s → apply ψ u ⊆ k

/-- The order is transitive. -/
theorem HLe.trans (h : HLe s φ t ψ) (h' : HLe t ψ r χ) (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u}) :
    HLe s φ r χ := by
  refine ⟨h'.1.trans h.1, fun u hu ↦ (h'.2.1 u hu).trans (h.2.1 u hu), fun u hu k hk hru hus ↦ ?_⟩
  have hsn := snoc_mem_finSeqs hu hk
  rcases finSeqs_prefix_linear hsn ht hs hus h.1 with h1 | h1
  · exact h'.2.2 u hu k hk hru h1
  · rcases (subset_snoc_iff ht hu hk).mp h1 with rfl | h2
    · exact h'.2.2 u hu k hk hru fun _ h ↦ h
    · exact (h'.2.1 u hu).trans (h.2.2 u hu k hk h2 hus)

/-- Larger values give a stronger condition with the same stem. -/
theorem HLe.of_values (h : ∀ u ∈ FS.{u}, apply ψ u ⊆ apply φ u) :
    HLe s φ s ψ := by
  refine ⟨fun _ h ↦ h, h, fun u hu k hk h1 h2 ↦ ?_⟩
  have : ZFSet.pair (dom u) k ∈ u := h1 (h2 (mem_snoc.mpr (Or.inl rfl)))
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)).elim

/-- The order is reflexive. -/
theorem HLe.refl : HLe s φ s φ := .of_values fun _ _ _ h ↦ h

/-- A sequence is determined by any extension of it by one value. -/
theorem snoc_left_inj {k j : ZFSet.{u}} (hs : s ∈ FS.{u}) (ht : t ∈ FS.{u})
    (hk : k ∈ ZFSet.omega.{u}) (hj : j ∈ ZFSet.omega.{u}) (h : snoc s k = snoc t j) : s = t := by
  have hd : insert (dom s) (dom s) = insert (dom t) (dom t) := by
    rw [← dom_snoc hs hk, h, dom_snoc ht hj]
  have hd : dom s = dom t := by
    have h1 : dom s ∈ insert (dom t) (dom t) := hd ▸ ZFSet.mem_insert _ _
    have h2 : dom t ∈ insert (dom s) (dom s) := hd ▸ ZFSet.mem_insert _ _
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
    · exact h1
    · rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact h2.symm
      · exact (ZFSet.mem_asymm h1 h2).elim
  rw [← restrict_snoc_dom hs hk, ← restrict_snoc_dom ht hj, h, hd]

/-- One more value may be added when it is large enough. -/
theorem HLe.step (ht : t ∈ FS.{u}) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (h : apply φ t ⊆ k) : HLe (snoc t k) φ t φ := by
  refine ⟨subset_snoc _ _, fun _ _ _ h ↦ h, fun u hu j hj h1 h2 ↦ ?_⟩
  rcases (subset_snoc_iff (snoc_mem_finSeqs hu hj) ht hk).mp h2 with h3 | h3
  · obtain rfl := snoc_left_inj hu ht hj hk h3
    exact snoc_inj hu hj hk h3 ▸ h
  · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h3 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim

/-- The relation `R` on `O` is a copy of the forcing in the model `N`. The set `e` pairs each
element of `O` with a condition. -/
structure IsCopy (N : Set ZFSet.{u}) [TransitiveModel N] (R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ FS.{u}, ∃ φ ∈ funsIn N FS.{u} ZFSet.omega.{u},
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  surj : ∀ s ∈ FS.{u}, ∀ φ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ∃ ξ ∈ O,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  zero : ∃ φ ∈ funsIn N FS.{u} ZFSet.omega.{u}, (∀ u ∈ FS.{u}, apply φ u = ∅) ∧
    ZFSet.pair ∅ (ZFSet.pair ∅ φ) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ FS.{u}, ∀ t ∈ FS.{u}, ∀ φ ∈ funsIn N FS.{u} ZFSet.omega.{u},
    ∀ ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e →
    ZFSet.pair η (ZFSet.pair t ψ) ∈ e → (ZFSet.pair ξ η ∈ R ↔ HLe s φ t ψ)

private def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ e ∈ T,
    (∀ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ∃ φ ∈ T, ZFSet.IsFunc (ρ 2) w φ ∧ ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
    (∀ s ∈ ρ 2, ∀ φ ∈ T, ZFSet.IsFunc (ρ 2) w φ → ∃ ξ ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) ∧
    (∃ z ∈ w, ∃ φ ∈ T, z = ∅ ∧ ZFSet.IsFunc (ρ 2) w φ ∧ (∀ u ∈ ρ 2, ZFSet.pair u z ∈ φ) ∧
      ZFSet.pair z (ZFSet.pair z φ) ∈ e) ∧
    ∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ s ∈ ρ 2, ∀ t ∈ ρ 2, ∀ φ ∈ T, ∀ ψ ∈ T,
      ZFSet.IsFunc (ρ 2) w φ → ZFSet.IsFunc (ρ 2) w ψ → ZFSet.pair ξ (ZFSet.pair s φ) ∈ e →
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e → (ZFSet.pair ξ η ∈ ρ 0 ↔ t ⊆ s ∧
        (∀ u ∈ ρ 2, ∀ a ∈ w, ZFSet.pair u a ∈ ψ → ∀ b ∈ w, ZFSet.pair u b ∈ φ → a ⊆ b) ∧
        ∀ u ∈ ρ 2, ∀ k ∈ w, t ⊆ u → (∃ v ∈ ρ 2, v = snoc u k ∧ v ⊆ s) →
          ∀ a ∈ w, ZFSet.pair u a ∈ ψ → a ⊆ k)

private theorem code (ξ s φ e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ρ ξ) (ZFSet.pair (ρ s) (ρ φ)) ∈ ρ e) :=
  (PureDelta0.bex e (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (ξ + 3)).and
    (PureDelta0.isPair (s + 3) (φ + 3) 0)))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨_, h, _, _, rfl, rfl, rfl⟩
        exact h
      · exact fun h ↦ ⟨_, h, _, _, rfl, rfl, rfl⟩

private theorem delta0_le (w p t s φ ψ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ t ⊆ ρ s ∧
    (∀ u ∈ ρ p, ∀ a ∈ ρ w, ZFSet.pair u a ∈ ρ ψ → ∀ b ∈ ρ w, ZFSet.pair u b ∈ ρ φ → a ⊆ b) ∧
    ∀ u ∈ ρ p, ∀ k ∈ ρ w, ρ t ⊆ u → (∃ v ∈ ρ p, v = snoc u k ∧ v ⊆ ρ s) →
      ∀ a ∈ ρ w, ZFSet.pair u a ∈ ρ ψ → a ⊆ k) :=
  (PureDelta0.subset t s).and
    ((PureDelta0.ball p (PureDelta0.ball (w + 1) ((PureDelta0.pair_mem 1 0 (ψ + 2)).imp
      (PureDelta0.ball (w + 2) ((PureDelta0.pair_mem 2 0 (φ + 3)).imp
        (PureDelta0.subset 1 0)))))).and
    (PureDelta0.ball p (PureDelta0.ball (w + 1) ((PureDelta0.subset (t + 2) 1).imp
      ((PureDelta0.bex (p + 2) ((PureDelta0.isSnoc 2 1 0).and (PureDelta0.subset 0 (s + 3)))).imp
        (PureDelta0.ball (w + 2) ((PureDelta0.pair_mem 2 0 (ψ + 3)).imp
          (PureDelta0.subset 0 1))))))))

private theorem pureFormula_raw : PureFormula Raw.{u} := by
  have c (ξ s φ e : ℕ) := (code.{u} ξ s φ e).toPureFormula
  have f (w φ p : ℕ) := (PureDelta0.isFunc.{u} p w φ).toPureFormula
  have h1 := PureFormula.ball 3 (PureFormula.bex 5 (PureFormula.ex ((f 4 0 7).and (c 2 1 0 3))))
  have h2 := PureFormula.ball 4 (PureFormula.all ((f 3 0 6).imp (PureFormula.bex 5 (c 0 2 1 3))))
  have h3 := PureFormula.bex 1 (PureFormula.ex ((PureDelta0.isEmpty 1).toPureFormula.and
    ((f 3 0 6).and ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 2 1)).toPureFormula.and
      (c 1 1 0 2)))))
  have h4 := PureFormula.ball 3 (PureFormula.ball 4 (PureFormula.ball 6 (PureFormula.ball 7
    (PureFormula.all (PureFormula.all ((f 7 1 10).imp ((f 7 0 10).imp ((c 5 3 1 6).imp
      ((c 4 2 0 6).imp ((PureDelta0.pair_mem 5 4 8).iff
        (delta0_le 7 10 2 3 1 0)).toPureFormula)))))))))
  exact PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex (h1.and (h2.and (h3.and h4)))))

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The set of finite sequences belongs to every transitive model. -/
theorem FS_mem : FS.{u} ∈ N := finSeqs_mem_of_mem omega_mem

private theorem mem_iff_apply {A B f x y : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (hx : x ∈ A) :
    ZFSet.pair x y ∈ f ↔ y = apply f x :=
  ⟨fun h ↦ (apply_eq_of_mem (isFunction_of_isFunc hf) h).symm, fun h ↦ h ▸
    pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)⟩

private theorem raw_le_iff (hφ : ZFSet.IsFunc FS ZFSet.omega φ)
    (hψ : ZFSet.IsFunc FS ZFSet.omega ψ) : (t ⊆ s ∧
      (∀ u ∈ FS.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair u a ∈ ψ → ∀ b ∈ ZFSet.omega.{u},
        ZFSet.pair u b ∈ φ → a ⊆ b) ∧
      ∀ u ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → (∃ v ∈ FS.{u}, v = snoc u k ∧ v ⊆ s) →
        ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair u a ∈ ψ → a ⊆ k) ↔ HLe s φ t ψ := by
  refine and_congr_right fun _ ↦ and_congr (forall₂_congr fun u hu ↦ ?_)
    (forall₂_congr fun u hu ↦ forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦ ?_)
  · constructor
    · exact fun h ↦ h _ (apply_mem_codomain hψ hu) ((mem_iff_apply hψ hu).mpr rfl) _
        (apply_mem_codomain hφ hu) ((mem_iff_apply hφ hu).mpr rfl)
    · intro h a _ ha b _ hb
      rwa [(mem_iff_apply hψ hu).mp ha, (mem_iff_apply hφ hu).mp hb]
  · constructor
    · exact fun h h1 ↦ h ⟨_, snoc_mem_finSeqs hu hk, rfl, h1⟩ _ (apply_mem_codomain hψ hu)
        ((mem_iff_apply hψ hu).mpr rfl)
    · rintro h ⟨_, _, rfl, h1⟩ a _ ha
      rw [(mem_iff_apply hψ hu).mp ha]
      exact h h1

/-- A surjection may be given any prescribed value at one point. -/
private theorem exists_pointed {A B a b : ZFSet.{u}} (hA : A ∈ N) (hB : B ∈ N) (ha : a ∈ A)
    (hb : b ∈ B) (h : HasSurjectionIn N A B) : ∃ e ∈ N, ZFSet.IsFunc A B e ∧
      (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ZFSet.pair a b ∈ e := by
  obtain ⟨g, hg, hgf, hgs⟩ := h
  obtain ⟨c, hc, hcb⟩ := hgs b hb
  have hfn := isFunction_of_isFunc hgf
  let P (x y : ZFSet.{u}) := (x = a ∧ y = b) ∨ (x = c ∧ ZFSet.pair a y ∈ g) ∨
    (x ≠ a ∧ x ≠ c ∧ ZFSet.pair x y ∈ g)
  let e := ZFSet.sep (fun p ↦ ∃ x ∈ A, ∃ y ∈ B, p = ZFSet.pair x y ∧ P x y) (ZFSet.prod A B)
  have hm (x y : ZFSet.{u}) : ZFSet.pair x y ∈ e ↔ x ∈ A ∧ y ∈ B ∧ P x y := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, x, h1, y, h2, rfl, h3⟩⟩
    rintro ⟨-, x', h1, y', h2, h, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨h1, h2, h3⟩
  have he : e ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 6)).or
      (((PureDelta0.eq 1 7).and (PureDelta0.pair_mem 5 0 8)).or
      ((PureDelta0.eq 1 5).not.and ((PureDelta0.eq 1 7).not.and (PureDelta0.pair_mem 1 0 8)))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [A, B, a, b, c, g]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem hA hB)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | assumption | exact TransitiveModel.trans hA ‹_› | exact TransitiveModel.trans hB ‹_›
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      rfl
  refine ⟨e, he, ⟨ZFSet.sep_subset, fun x hx ↦ ?_⟩, fun y hy ↦ ?_,
    (hm _ _).mpr ⟨ha, hb, Or.inl ⟨rfl, rfl⟩⟩⟩
  · by_cases hxa : x = a
    · subst hxa
      refine ⟨b, (hm _ _).mpr ⟨hx, hb, Or.inl ⟨rfl, rfl⟩⟩, fun y hy ↦ ?_⟩
      rcases ((hm _ _).mp hy).2.2 with h | ⟨rfl, h⟩ | h
      · exact h.2
      · exact hfn.2 _ _ _ h hcb
      · exact (h.1 rfl).elim
    · by_cases hxc : x = c
      · subst hxc
        obtain ⟨y, hy, hu⟩ := hgf.2 a ha
        refine ⟨y, (hm _ _).mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2, Or.inr (Or.inl
          ⟨rfl, hy⟩)⟩, fun z hz ↦ ?_⟩
        rcases ((hm _ _).mp hz).2.2 with h | ⟨-, h⟩ | h
        · exact (hxa h.1).elim
        · exact hu z h
        · exact (h.2.1 rfl).elim
      · obtain ⟨y, hy, hu⟩ := hgf.2 x hx
        refine ⟨y, (hm _ _).mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hgf.1 hy)).2, Or.inr (Or.inr
          ⟨hxa, hxc, hy⟩)⟩, fun z hz ↦ ?_⟩
        rcases ((hm _ _).mp hz).2.2 with h | h | h
        · exact (hxa h.1).elim
        · exact (hxc h.1).elim
        · exact hu z h.2.2
  · obtain ⟨x, hx, hxy⟩ := hgs y hy
    by_cases hxa : x = a
    · exact ⟨c, hc, (hm _ _).mpr ⟨hc, hy, Or.inr (Or.inl ⟨rfl, hxa ▸ hxy⟩)⟩⟩
    · by_cases hxc : x = c
      · exact ⟨a, ha, (hm _ _).mpr ⟨ha, hy, Or.inl ⟨rfl, hfn.2 _ _ _ (hxc ▸ hxy) hcb⟩⟩⟩
      · exact ⟨x, hx, (hm _ _).mpr ⟨hx, hy, Or.inr (Or.inr ⟨hxa, hxc, hxy⟩)⟩⟩

private theorem raw_iff {R O : ZFSet.{u}} : Raw N (FSBook.env R O FS.{u}) ↔
    ∃ e ∈ N, IsCopy N R O e := by
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) FS_mem omega_mem
  have h1 : FSBook.env R O FS.{u} 1 = O := rfl
  have h2 : FSBook.env R O FS.{u} 2 = FS := rfl
  have h0 : FSBook.env R O FS.{u} 0 = R := rfl
  unfold Raw
  rw [h0, h1, h2]
  constructor
  · rintro ⟨_, -, rfl, e, he, ha, hb, ⟨_, hz, φ, hφ, rfl, hφf, hφz, hφe⟩, hd⟩
    refine ⟨e, he, fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ hb s hs φ (hF.mp hφ).1 (hF.mp hφ).2,
      ⟨φ, hF.mpr ⟨hφ, hφf⟩, fun u hu ↦ ((mem_iff_apply hφf hu).mp (hφz u hu)).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ h h' ↦ ?_⟩
    · obtain ⟨s, hs, φ, hφ, hf, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, hF.mpr ⟨hφ, hf⟩, h⟩
    · rw [hF] at hφ hψ
      rw [hd ξ hξ η hη s hs t ht φ hφ.1 ψ hψ.1 hφ.2 hψ.2 h h', raw_le_iff hφ.2 hψ.2]
  · rintro ⟨e, he, ha, hb, ⟨φ, hφ, hz, hφe⟩, hd⟩
    refine ⟨_, omega_mem, rfl, e, he, fun ξ hξ ↦ ?_, fun s hs φ h h' ↦ hb s hs φ (hF.mpr ⟨h, h'⟩),
      ⟨∅, ZFSet.omega_zero, φ, (hF.mp hφ).1, rfl, (hF.mp hφ).2, fun u hu ↦
        (mem_iff_apply (hF.mp hφ).2 hu).mpr (hz u hu).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ hφf hψf h h' ↦ ?_⟩
    · obtain ⟨s, hs, φ, hφ, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, (hF.mp hφ).1, (hF.mp hφ).2, h⟩
    · rw [raw_le_iff hφf hψf]
      exact hd ξ hξ η hη s hs t ht φ (hF.mpr ⟨hφ, hφf⟩) ψ (hF.mpr ⟨hψ, hψf⟩) h h'

/-- Under the continuum hypothesis the forcing has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) : ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy N R (aleph1In N) e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := funsIn N FS.{u} ZFSet.omega.{u}
  have hFM : F ∈ N := funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) hFS hW
  have hFi : HasInjectionIn N F (aleph1In N) := by
    have hp := prod_mem hFS hW
    refine hasInjectionIn_trans hFM (powersetIn_mem hp) h1 (hasInjectionIn_of_subset hFM
      fun f hf ↦ (mem_powersetIn hp).mpr ⟨(hF.mp hf).1, (hF.mp hf).2.1⟩)
      (hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hW) h1
        (hasInjectionIn_powersetIn_of_hasInjectionIn hp hW ?_) hCH)
    exact hasInjectionIn_trans hp (prod_mem hW hW) hW
      (hasInjectionIn_prod_map hFS hW hW hW isCountableIn_finSeqs_omega (hasInjectionIn_refl hW))
      (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) fun _ h ↦ h)
  let z : ZFSet.{u} := ZFSet.prod FS {∅}
  have hzf : ZFSet.IsFunc FS.{u} ZFSet.omega.{u} z := by
    refine ⟨fun x hx ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  have hz : z ∈ F := hF.mpr ⟨prod_mem hFS (singleton_mem (empty_mem N)), hzf⟩
  let S := ZFSet.prod FS.{u} F
  have hS : S ∈ N := prod_mem hFS hFM
  have hz0 : ZFSet.pair ∅ z ∈ S := ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_omega, hz⟩
  have hSi : HasInjectionIn N S (aleph1In N) :=
    hasInjectionIn_trans hS (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hFS hFM h1 h1
      (hasInjectionIn_trans hFS hW h1 isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)) hFi)
      (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
  obtain ⟨e, he, hef, hes, he0⟩ := exists_pointed h1 hS (omega_subset_aleph1In ZFSet.omega_zero)
    hz0 (hasSurjectionIn_of_hasInjectionIn hS h1 hz0 hSi)
  let R := ZFSet.sep (fun p ↦ ∃ ξ ∈ aleph1In N, ∃ η ∈ aleph1In N, p = ZFSet.pair ξ η ∧
    ∃ s ∈ FS.{u}, ∃ t ∈ FS.{u}, ∃ φ ∈ F, ∃ ψ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e ∧
      ZFSet.pair η (ZFSet.pair t ψ) ∈ e ∧ HLe s φ t ψ) (ZFSet.prod (aleph1In N) (aleph1In N))
  have hR : R ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 8
        ((code 5 3 1 10).and ((code 4 2 0 10).and (delta0_le 11 8 2 3 1 0)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [aleph1In N, FS, F, e, ZFSet.omega]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem h1 h1)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ ↦ and_congr_right fun _ ↦ exists_congr fun η ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun s ↦
        and_congr_right fun _ ↦ exists_congr fun t ↦ and_congr_right fun _ ↦
        exists_congr fun φ ↦ and_congr_right fun hφ ↦ exists_congr fun ψ ↦
        and_congr_right fun hψ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          raw_le_iff (hF.mp hφ).2 (hF.mp hψ).2
  refine ⟨R, hR, ZFSet.sep_subset, e, he, ⟨fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ ?_, ⟨z, hz, fun u hu ↦
    ((mem_iff_apply hzf hu).mp (ZFSet.pair_mem_prod.mpr
      ⟨hu, ZFSet.mem_singleton.mpr rfl⟩)).symm, he0⟩, ?_⟩⟩
  · obtain ⟨c, hc, -⟩ := hef.2 ξ hξ
    obtain ⟨s, hs, φ, hφ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hc)).2
    exact ⟨s, hs, φ, hφ, hc⟩
  · obtain ⟨ξ, hξ, h⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hs, hφ⟩)
    exact ⟨ξ, hξ, h⟩
  · intro ξ hξ η hη s hs t ht φ hφ ψ hψ h h'
    constructor
    · intro hp
      obtain ⟨-, ξ', -, η', -, hp, s', -, t', -, φ', -, ψ', -, h1, h2, hle⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ h' h2)
      exact hle
    · exact fun hle ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, ξ, hξ, η, hη, rfl,
        s, hs, t, ht, φ, hφ, ψ, hψ, h, h', hle⟩

/-- The first-order property that defines the iterands. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O : ZFSet.{u}),
      Φ N (FSBook.env R O FS) ↔ ∃ e ∈ N, IsCopy N R O e :=
  ⟨Raw, pureFormula_raw, fun _ _ _ _ ↦ raw_iff⟩

/-- Two functions have a common upper bound. -/
theorem exists_upper (hφ : φ ∈ funsIn N FS.{u} ZFSet.omega.{u})
    (hψ : ψ ∈ funsIn N FS.{u} ZFSet.omega.{u}) : ∃ χ ∈ funsIn N FS.{u} ZFSet.omega.{u},
      ∀ u ∈ FS.{u}, apply φ u ⊆ apply χ u ∧ apply ψ u ⊆ apply χ u := by
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) FS_mem omega_mem
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  rw [hF] at hφ hψ
  let P (u c : ZFSet.{u}) := (c = apply φ u ∨ c = apply ψ u) ∧ apply φ u ⊆ c ∧ apply ψ u ⊆ c
  let χ := ZFSet.sep (fun p ↦ ∃ u ∈ FS.{u}, ∃ c ∈ ZFSet.omega.{u}, p = ZFSet.pair u c ∧ P u c)
    (ZFSet.prod FS ZFSet.omega)
  have hm (u c : ZFSet.{u}) : ZFSet.pair u c ∈ χ ↔ u ∈ FS.{u} ∧ c ∈ ZFSet.omega.{u} ∧ P u c := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, u, h1, c, h2, rfl, h3⟩⟩
    rintro ⟨-, x', h1, y', h2, h, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact ⟨h1, h2, h3⟩
  have hχ : χ ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
        ((PureDelta0.pair_mem 3 0 8).and (((PureDelta0.eq 2 1).or (PureDelta0.eq 2 0)).and
          ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 2)))))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [FS, ZFSet.omega, φ, ψ]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem FS_mem omega_mem)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      exacts [FS_mem, omega_mem, hφ.1, hψ.1]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun u ↦ and_congr_right fun hu ↦ exists_congr fun c ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_,
          apply_mem_codomain hφ.2 hu, _, apply_mem_codomain hψ.2 hu,
          (mem_iff_apply hφ.2 hu).mpr rfl, (mem_iff_apply hψ.2 hu).mpr rfl, h⟩⟩
      rintro ⟨a, -, b, -, ha, hb, h⟩
      rw [mem_iff_apply hφ.2 hu] at ha
      rw [mem_iff_apply hψ.2 hu] at hb
      rwa [ha, hb] at h
  have hf : ZFSet.IsFunc FS ZFSet.omega χ := by
    refine ⟨ZFSet.sep_subset, fun u hu ↦ ?_⟩
    have h1 := apply_mem_codomain hφ.2 hu
    have h2 := apply_mem_codomain hψ.2 hu
    have : ∃ c ∈ ZFSet.omega.{u}, P u c := by
      rcases (isOrdinal_omega.mem h1).subset_total (isOrdinal_omega.mem h2) with h | h
      · exact ⟨_, h2, Or.inr rfl, h, fun _ h ↦ h⟩
      · exact ⟨_, h1, Or.inl rfl, fun _ h ↦ h, h⟩
    obtain ⟨c, hc, hP⟩ := this
    refine ⟨c, (hm _ _).mpr ⟨hu, hc, hP⟩, fun d hd ↦ ?_⟩
    obtain ⟨-, -, hd1, hd2, hd3⟩ := (hm _ _).mp hd
    obtain ⟨hc1, hc2, hc3⟩ := hP
    have {x y : ZFSet.{u}} (h : x = apply φ u ∨ x = apply ψ u) (h1 : apply φ u ⊆ y)
        (h2 : apply ψ u ⊆ y) : x ⊆ y := by
      rcases h with rfl | rfl
      exacts [h1, h2]
    exact (this hd1 hc2 hc3).antisymm (this hc1 hd2 hd3)
  refine ⟨χ, hF.mpr ⟨hχ, hf⟩, fun u hu ↦ ?_⟩
  exact ((hm _ _).mp ((mem_iff_apply hf hu).mpr rfl)).2.2.2

namespace IsCopy

variable {R O e : ZFSet.{u}} (h : IsCopy N R O e)
include h

/-- The copied relation is reflexive. -/
theorem refl {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ξ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  exact (h.le_iff ξ hξ ξ hξ s hs s hs φ hφ φ hφ hc hc).mpr .refl

/-- The element `∅` is the weakest condition. -/
theorem le_zero (h0 : ∅ ∈ O) {ξ : ZFSet.{u}} (hξ : ξ ∈ O) : ZFSet.pair ξ ∅ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  obtain ⟨z, hz, hz0, hc0⟩ := h.zero
  refine (h.le_iff ξ hξ ∅ h0 s hs ∅ empty_mem_finSeqs_omega φ hφ z hz hc hc0).mpr
    ⟨ZFSet.empty_subset _, fun u hu ↦ ?_, fun u hu _ _ _ _ ↦ ?_⟩
  all_goals rw [hz0 u hu]; exact ZFSet.empty_subset _

/-- The copied relation is transitive. -/
theorem trans {ξ η ζ : ZFSet.{u}} (hξ : ξ ∈ O) (hη : η ∈ O) (hζ : ζ ∈ O)
    (h1 : ZFSet.pair ξ η ∈ R) (h2 : ZFSet.pair η ζ ∈ R) : ZFSet.pair ξ ζ ∈ R := by
  obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
  obtain ⟨t, ht, ψ, hψ, hc'⟩ := h.total η hη
  obtain ⟨r, hr, χ, hχ, hc''⟩ := h.total ζ hζ
  exact (h.le_iff ξ hξ ζ hζ s hs r hr φ hφ χ hχ hc hc'').mpr
    (((h.le_iff ξ hξ η hη s hs t ht φ hφ ψ hψ hc hc').mp h1).trans
      ((h.le_iff η hη ζ hζ t ht r hr ψ hψ χ hχ hc' hc'').mp h2) hs ht)

/-- Conditions with the same finite sequence form centred sets, and there are countably many
finite sequences. -/
theorem isSigmaCentredIn {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) :
    IsSigmaCentredIn N P := by
  subst hP hR
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  let F := funsIn N FS.{u} ZFSet.omega.{u}
  have hFM : F ∈ N := funsIn_mem hFS hW
  have hQ : powersetIn N P.P ∈ N := powersetIn_mem P.P_mem
  let C (s : ZFSet.{u}) := ZFSet.sep (fun ξ ↦ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) P.P
  have hC {s : ZFSet.{u}} (hs : s ∈ FS.{u}) : C s ∈ powersetIn N P.P := by
    refine (mem_powersetIn P.P_mem).mpr ⟨?_, ZFSet.sep_subset⟩
    have hraw := PureDelta0.bex.{u} 1 (code 1 3 0 4)
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [F, s, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) P.P_mem
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      exacts [hFM, TransitiveModel.trans hFS hs, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  let g := ZFSet.sep (fun p ↦ ∃ s ∈ FS.{u}, ∃ X ∈ powersetIn N P.P, p = ZFSet.pair s X ∧
    ∀ ξ ∈ P.P, ξ ∈ X ↔ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e)
      (ZFSet.prod FS (powersetIn N P.P))
  have hg : g ∈ N := by
    have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff (PureDelta0.bex 7 (code 1 3 0 9))))))
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [FS, powersetIn N P.P, P.P, F, e]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem hFS hQ)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      exacts [hFS, hQ, P.P_mem, hFM, he]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  have hgm {s X : ZFSet.{u}} : ZFSet.pair s X ∈ g ↔ s ∈ FS.{u} ∧ X = C s := by
    constructor
    · intro hp
      obtain ⟨hp, s', hs, X', hX, he, hi⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨hs, ZFSet.ext fun ξ ↦ ⟨fun hξ ↦ ?_, fun hξ ↦ ?_⟩⟩
      · have := ((mem_powersetIn P.P_mem).mp hX).2 hξ
        exact ZFSet.mem_sep.mpr ⟨this, (hi ξ this).mp hξ⟩
      · exact (hi ξ (ZFSet.mem_sep.mp hξ).1).mpr (ZFSet.mem_sep.mp hξ).2
    · rintro ⟨hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hC hs⟩, s, hs, _, hC hs, rfl,
        fun ξ hξ ↦ ZFSet.mem_sep.trans (and_iff_right hξ)⟩
  have hr : ran g ∈ N := ran_mem hg
  refine ⟨ran g, hr, ?_, fun X hX ↦ ?_, fun ξ hξ ↦ ?_⟩
  · refine hasInjectionIn_trans hr hFS hW (hasInjectionIn_of_hasSurjectionIn hr hFS
      ⟨g, hg, ⟨fun p hp ↦ ?_, fun s hs ↦ ⟨C s, hgm.mpr ⟨hs, rfl⟩, fun X hX ↦ (hgm.mp hX).2⟩⟩,
        fun X hX ↦ ?_⟩) isCountableIn_finSeqs_omega
    · obtain ⟨s, hs, X, hX, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hp⟩⟩
    · obtain ⟨s, hs⟩ := mem_ran.mp hX
      exact ⟨s, (hgm.mp hs).1, hs⟩
  · obtain ⟨s, hsX⟩ := mem_ran.mp hX
    obtain ⟨hs, rfl⟩ := hgm.mp hsX
    refine ⟨ZFSet.sep_subset, fun A hA hAC ⟨n, f, hf, hfb⟩ ↦ ?_⟩
    have aux (k : ℕ) : ∀ B ∈ N, B ⊆ C s → ∀ g ∈ N, IsBijection (zfNat k) B g →
        ∃ ξ ∈ C s, ∀ η ∈ B, ZFSet.pair ξ η ∈ P.le := by
      induction k with
      | zero =>
        intro B _ _ g _ hgB
        obtain ⟨z, hz, -⟩ := h.zero
        obtain ⟨ξ, hξ, hc⟩ := h.surj s hs z hz
        refine ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, z, hz, hc⟩, fun η hη ↦ ?_⟩
        obtain ⟨i, hi, _⟩ := hgB.2.2 η hη
        exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B hB hBC g hg hgB
        obtain ⟨η, hη, h1, h2, h3⟩ := b3_isBijection_sdiff_singleton hB hg hgB
        obtain ⟨ξ, hξ, hle⟩ := ih _ h1 (fun x hx ↦ hBC (ZFSet.mem_sdiff.mp hx).1) _ h2 h3
        obtain ⟨hξP, φ, hφ, hcξ⟩ := ZFSet.mem_sep.mp hξ
        obtain ⟨hηP, ψ, hψ, hcη⟩ := ZFSet.mem_sep.mp (hBC hη)
        obtain ⟨χ, hχ, hu⟩ := exists_upper hφ hψ
        obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hs χ hχ
        refine ⟨ζ, ZFSet.mem_sep.mpr ⟨hζ, χ, hχ, hcζ⟩, fun x hx ↦ ?_⟩
        by_cases hxη : x = η
        · subst hxη
          exact (h.le_iff ζ hζ x hηP s hs s hs χ hχ ψ hψ hcζ hcη).mpr
            (.of_values fun u hu' ↦ (hu u hu').2)
        · exact h.trans hζ hξP (ZFSet.mem_sep.mp (hBC hx)).1
            ((h.le_iff ζ hζ ξ hξP s hs s hs χ hχ φ hφ hcζ hcξ).mpr
              (.of_values fun u hu' ↦ (hu u hu').1))
            (hle x (ZFSet.mem_sdiff.mpr ⟨hx, fun h ↦ hxη (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨ξ, hξ, hle⟩ := aux n A hA hAC f hf hfb
    exact ⟨ξ, (ZFSet.mem_sep.mp hξ).1, hle⟩
  · obtain ⟨s, hs, φ, hφ, hc⟩ := h.total ξ hξ
    exact ⟨C s, mem_ran.mpr ⟨s, hgm.mpr ⟨hs, rfl⟩⟩, ZFSet.mem_sep.mpr ⟨hξ, φ, hφ, hc⟩⟩

end IsCopy

/-- Over a model of the continuum hypothesis there is a finite support iteration of length `ω₂`
whose iterands are copies of the forcing. -/
theorem exists_book (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ (book : ZFSet.{u}) (hb : book ∈ M.carrier)
      (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book),
      ∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
        ∃ hG : FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α),
          ∀ (K : Set ZFSet.{u}) (hK : IsGeneric (FSBook.before M hb hbf hα) K),
            IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf
              (ZFSet.mem_insert_of_mem _ hα) (apply_mem_codomain hbf hα) hG.1 hK) ∧
            ∃ e ∈ (M.extend _ hK).carrier, IsCopy (M.extend _ hK).carrier
              (fsEvalRel M.carrier (apply book α) (genericSet (FSBook.before M hb hbf hα) K))
              (aleph1In M.carrier) e := by
  obtain ⟨Φ, hΦ, hspec⟩ := exists_property.{u}
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M hΦ (p := FS) FS_mem
      fun book hb hbf α hα K hK ↦ by
    have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ hccc hK
    have hCH' : CHIn (M.extend _ hK).carrier := by
      have := b3_ch_ccc_powerset_omega_bound M _ hccc aleph1In_mem omega_subset_aleph1In
        (b3_hasInjectionIn_funsIn_omega_aleph1_of_ch hCH) (b3_hasInjectionIn_fsDomain_aleph1 hα) hK
      change HasInjectionIn _ (powersetIn _ ZFSet.omega) (aleph1In _)
      rwa [h1]
    obtain ⟨R, hR, hRs, h⟩ := exists_isCopy hCH'
    rw [h1] at hRs h
    exact ⟨R, hR, hRs, (hspec _ _ _).mpr h⟩
  refine ⟨book, hb, hbf, fun α hα ↦ ?_⟩
  have hα' := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  have hF := apply_mem_codomain hbf hα
  have hc (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) := (hspec _ _ _).mp (h α hα K hK)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hpre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    refine (fsIter_isPreorder_iff M hb hbf hα' hF).mpr fun K hK ↦ ?_
    obtain ⟨e, he, hc⟩ := hc K hK
    refine ⟨fun ξ hξ ↦ hc.refl hξ, fun ξ hξ ↦ hc.le_zero h0 hξ, fun ξ η ζ h1 h2 ↦ ?_⟩
    obtain ⟨hξ, hη, -⟩ := mem_fsEvalRel.mp h1
    exact hc.trans hξ hη (mem_fsEvalRel.mp h2).2.1 h1 h2
  have hs (K) (hK : IsGeneric (FSBook.before M hb hbf hα) K) :
      IsSigmaCentredIn (M.extend _ hK).carrier (fsStagePoset M hb hbf hα' hF hpre hK) := by
    obtain ⟨e, he, hc⟩ := hc K hK
    exact hc.isSigmaCentredIn rfl rfl he
  exact ⟨⟨hpre, (fsIter_isCCC_iff M hb hbf hα' hF hpre (fsIter_hasCCC M hb hbf α hα')).mpr
    fun K hK ↦ isSigmaCentredIn_implies_hasCCC _ (hs K hK)⟩, fun K hK ↦ ⟨hs K hK, hc K hK⟩⟩

end Hechler

end TopologyByExample.Forcing
