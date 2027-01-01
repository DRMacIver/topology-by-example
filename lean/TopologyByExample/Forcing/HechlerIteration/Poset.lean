/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.HechlerIteration.Centring
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Sequence.Finite
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Combinatorics.RelationCopies
import TopologyByExample.Forcing.PartitionForcing.Definability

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
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Hechler

variable {s t r v φ ψ χ : ZFSet.{u}}

/-- The condition `(s, φ)` is stronger than `(t, ψ)`. -/
@[expose] def HLe (s φ t ψ : ZFSet.{u}) : Prop :=
  t ⊆ s ∧ (∀ u ∈ natSeqs.{u}, apply ψ u ⊆ apply φ u) ∧
    ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → snoc u k ⊆ s → apply ψ u ⊆ k

/-- The order is transitive. -/
theorem HLe.trans (h : HLe s φ t ψ) (h' : HLe t ψ r χ) (hs : s ∈ natSeqs) (ht : t ∈ natSeqs) :
    HLe s φ r χ := by
  refine ⟨h'.1.trans h.1, fun u hu ↦ (h'.2.1 u hu).trans (h.2.1 u hu), fun u hu k hk hru hus ↦ ?_⟩
  have hsn := snoc_mem_finSeqs hu hk
  rcases finSeqs_prefix_linear hsn ht hs hus h.1 with h1 | h1
  · exact h'.2.2 u hu k hk hru h1
  · rcases (subset_snoc_iff ht hu hk).mp h1 with rfl | h2
    · exact h'.2.2 u hu k hk hru fun _ h ↦ h
    · exact (h'.2.1 u hu).trans (h.2.2 u hu k hk h2 hus)

/-- Larger values give a stronger condition with the same stem. -/
theorem HLe.of_values (h : ∀ u ∈ natSeqs.{u}, apply ψ u ⊆ apply φ u) :
    HLe s φ s ψ := by
  refine ⟨fun _ h ↦ h, h, fun u hu k hk h1 h2 ↦ ?_⟩
  have : ZFSet.pair (dom u) k ∈ u := h1 (h2 (mem_snoc.mpr (Or.inl rfl)))
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)).elim

/-- The order is reflexive. -/
theorem HLe.refl : HLe s φ s φ := .of_values fun _ _ _ h ↦ h

/-- A sequence is determined by any extension of it by one value. -/
theorem snoc_left_inj {k j : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (ht : t ∈ natSeqs.{u})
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
theorem HLe.step (ht : t ∈ natSeqs.{u}) {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (h : apply φ t ⊆ k) : HLe (snoc t k) φ t φ := by
  refine ⟨subset_snoc _ _, fun _ _ _ h ↦ h, fun u hu j hj h1 h2 ↦ ?_⟩
  rcases (subset_snoc_iff (snoc_mem_finSeqs hu hj) ht hk).mp h2 with h3 | h3
  · obtain rfl := snoc_left_inj hu ht hj hk h3
    exact snoc_inj hu hj hk h3 ▸ h
  · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨j, h1 (h3 (mem_snoc.mpr (Or.inl rfl)))⟩)).elim

/-- The relation `R` on `O` is a copy of the forcing in the model `N`. The set `e` pairs each
element of `O` with a condition. -/
structure IsCopy (N : Set ZFSet.{u}) [TransitiveModel N] (R O e : ZFSet.{u}) : Prop where
  total : ∀ ξ ∈ O, ∃ s ∈ natSeqs.{u}, ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  surj : ∀ s ∈ natSeqs.{u}, ∀ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ∃ ξ ∈ O,
    ZFSet.pair ξ (ZFSet.pair s φ) ∈ e
  zero : ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, (∀ u ∈ natSeqs.{u}, apply φ u = ∅) ∧
    ZFSet.pair ∅ (ZFSet.pair ∅ φ) ∈ e
  le_iff : ∀ ξ ∈ O, ∀ η ∈ O, ∀ s ∈ natSeqs, ∀ t ∈ natSeqs, ∀ φ ∈ funsIn N natSeqs ZFSet.omega.{u},
    ∀ ψ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e →
    ZFSet.pair η (ZFSet.pair t ψ) ∈ e → (ZFSet.pair ξ η ∈ R ↔ HLe s φ t ψ)

/-- The relation `ρ 0` on `ρ 1` is a copy of Hechler forcing with sequences in `ρ 2`, written with
quantifiers over the transitive set `T`. -/
@[expose] def Raw (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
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

theorem delta0_le (w p t s φ ψ : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ t ⊆ ρ s ∧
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

theorem pureFormula_raw : PureFormula Raw.{u} := by
  have c (ξ s φ e : ℕ) := (pair_pair_mem.{u} ξ s φ e).toPureFormula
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

theorem raw_le_iff (hφ : ZFSet.IsFunc natSeqs ZFSet.omega φ)
    (hψ : ZFSet.IsFunc natSeqs ZFSet.omega ψ) : (t ⊆ s ∧
      (∀ u ∈ natSeqs.{u}, ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair u a ∈ ψ → ∀ b ∈ ZFSet.omega.{u},
        ZFSet.pair u b ∈ φ → a ⊆ b) ∧
      ∀ u ∈ natSeqs.{u}, ∀ k ∈ ZFSet.omega.{u}, t ⊆ u → (∃ v ∈ natSeqs.{u}, v = snoc u k ∧ v ⊆ s) →
        ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair u a ∈ ψ → a ⊆ k) ↔ HLe s φ t ψ := by
  refine and_congr_right fun _ ↦ and_congr (forall₂_congr fun u hu ↦ ?_)
    (forall₂_congr fun u hu ↦ forall₂_congr fun k hk ↦ imp_congr_right fun _ ↦ ?_)
  · constructor
    · exact fun h ↦ h _ (apply_mem_codomain hψ hu) ((pair_mem_iff_eq_apply hψ hu).mpr rfl) _
        (apply_mem_codomain hφ hu) ((pair_mem_iff_eq_apply hφ hu).mpr rfl)
    · intro h a _ ha b _ hb
      rwa [(pair_mem_iff_eq_apply hψ hu).mp ha, (pair_mem_iff_eq_apply hφ hu).mp hb]
  · constructor
    · exact fun h h1 ↦ h ⟨_, snoc_mem_finSeqs hu hk, rfl, h1⟩ _ (apply_mem_codomain hψ hu)
        ((pair_mem_iff_eq_apply hψ hu).mpr rfl)
    · rintro h ⟨_, _, rfl, h1⟩ a _ ha
      rw [(pair_mem_iff_eq_apply hψ hu).mp ha]
      exact h h1

theorem raw_iff {R O : ZFSet.{u}} : Raw N (FSBook.env R O natSeqs.{u}) ↔
    ∃ e ∈ N, IsCopy N R O e := by
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) natSeqs_mem omega_mem
  have h1 : FSBook.env R O natSeqs.{u} 1 = O := rfl
  have h2 : FSBook.env R O natSeqs.{u} 2 = natSeqs := rfl
  have h0 : FSBook.env R O natSeqs.{u} 0 = R := rfl
  unfold Raw
  rw [h0, h1, h2]
  constructor
  · rintro ⟨_, -, rfl, e, he, ha, hb, ⟨_, hz, φ, hφ, rfl, hφf, hφz, hφe⟩, hd⟩
    refine ⟨e, he, fun ξ hξ ↦ ?_, fun s hs φ hφ ↦ hb s hs φ (hF.mp hφ).1 (hF.mp hφ).2,
      ⟨φ, hF.mpr ⟨hφ, hφf⟩, fun u hu ↦ ((pair_mem_iff_eq_apply hφf hu).mp (hφz u hu)).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ h h' ↦ ?_⟩
    · obtain ⟨s, hs, φ, hφ, hf, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, hF.mpr ⟨hφ, hf⟩, h⟩
    · rw [hF] at hφ hψ
      rw [hd ξ hξ η hη s hs t ht φ hφ.1 ψ hψ.1 hφ.2 hψ.2 h h', raw_le_iff hφ.2 hψ.2]
  · rintro ⟨e, he, ha, hb, ⟨φ, hφ, hz, hφe⟩, hd⟩
    refine ⟨_, omega_mem, rfl, e, he, fun ξ hξ ↦ ?_, fun s hs φ h h' ↦ hb s hs φ (hF.mpr ⟨h, h'⟩),
      ⟨∅, ZFSet.omega_zero, φ, (hF.mp hφ).1, rfl, (hF.mp hφ).2, fun u hu ↦
        (pair_mem_iff_eq_apply (hF.mp hφ).2 hu).mpr (hz u hu).symm, hφe⟩,
      fun ξ hξ η hη s hs t ht φ hφ ψ hψ hφf hψf h h' ↦ ?_⟩
    · obtain ⟨s, hs, φ, hφ, h⟩ := ha ξ hξ
      exact ⟨s, hs, φ, (hF.mp hφ).1, (hF.mp hφ).2, h⟩
    · rw [raw_le_iff hφf hψf]
      exact hd ξ hξ η hη s hs t ht φ (hF.mpr ⟨hφ, hφf⟩) ψ (hF.mpr ⟨hψ, hψf⟩) h h'

/-- A set of size at least the continuum has at least as many elements as there are finite
sequences, and as there are relations between finite sequences and numbers. -/
theorem hasInjectionIn_finSeqs_and_powersetIn {O : ZFSet.{u}} (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O) : HasInjectionIn N natSeqs O ∧
      HasInjectionIn N (powersetIn N (ZFSet.prod natSeqs ZFSet.omega)) O := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hC := prod_mem hFS hW
  exact ⟨hasInjectionIn_trans hFS hW hO isCountableIn_finSeqs_omega
    (hasInjectionIn_of_subset hW hωO), hasInjectionIn_trans (powersetIn_mem hC) (powersetIn_mem hW)
      hO (hasInjectionIn_powersetIn_of_hasInjectionIn hC hW
        (isCountableIn_prod hFS hW isCountableIn_finSeqs_omega isCountableIn_omega)) hp⟩

/-- The forcing has a copy on every infinite set `O` of size at least the continuum with `O × O` of
the size of `O`. -/
theorem exists_isCopy_of_power {O : ZFSet.{u}} (hO : O ∈ N) (hωO : ZFSet.omega ⊆ O)
    (hOO : HasInjectionIn N (ZFSet.prod O O) O)
    (hp : HasInjectionIn N (powersetIn N ZFSet.omega) O) : ∃ R ∈ N, R ⊆ ZFSet.prod O O ∧
    ∃ e ∈ N, IsCopy N R O e := by
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : natSeqs.{u} ∈ N := natSeqs_mem
  have hFM : funsIn N natSeqs.{u} ZFSet.omega.{u} ∈ N := funsIn_mem hFS hW
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) hFS hW
  have hC := prod_mem hFS hW
  obtain ⟨hFi, hPi⟩ := hasInjectionIn_finSeqs_and_powersetIn hO hωO hp
  let z : ZFSet.{u} := ZFSet.prod natSeqs {∅}
  have hzf : ZFSet.IsFunc natSeqs.{u} ZFSet.omega.{u} z := by
    refine ⟨fun x hx ↦ ?_, fun x hx ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  have hz : z ∈ funsIn N natSeqs.{u} ZFSet.omega.{u} :=
    hF.mpr ⟨prod_mem hFS (singleton_mem (empty_mem N)), hzf⟩
  obtain ⟨R, hR, hRO, e, he, -, h1, h2, h3, h4⟩ := exists_relation_copy_prod hO hFS hFM hOO hFi
    (hasInjectionIn_trans hFM (powersetIn_mem hC) hO (hasInjectionIn_of_subset hFM fun f hf ↦
      (mem_powersetIn hC).mpr ⟨(hF.mp hf).1, (hF.mp hf).2.1⟩) hPi) (hωO ZFSet.omega_zero)
    empty_mem_finSeqs_omega hz (L := HLe) (by unfold HLe snoc; zfdef)
  refine ⟨R, hR, hRO, e, he, h1, h2, ⟨z, hz, fun u hu ↦ ((pair_mem_iff_eq_apply hzf hu).mp
    (ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩)).symm, h3⟩,
    fun _ _ _ _ _ _ _ _ _ _ _ _ h h' ↦ h4 _ _ _ _ _ _ h h'⟩

/-- Under the continuum hypothesis the forcing has a copy on `ω₁`. -/
theorem exists_isCopy (hCH : CHIn N) : ∃ R ∈ N, R ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧
    ∃ e ∈ N, IsCopy N R (aleph1In N) e :=
  exists_isCopy_of_power aleph1In_mem omega_subset_aleph1In
    (hasInjectionIn_card_prod_self aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In) hCH

/-- The first-order property that defines the iterands. -/
theorem exists_property : ∃ Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (R O : ZFSet.{u}),
      Φ N (FSBook.env R O natSeqs) ↔ ∃ e ∈ N, IsCopy N R O e :=
  ⟨Raw, pureFormula_raw, fun _ _ _ _ ↦ raw_iff⟩

/-- Two functions have a common upper bound. -/
theorem exists_upper (hφ : φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u})
    (hψ : ψ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}) : ∃ χ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u},
      ∀ u ∈ natSeqs.{u}, apply φ u ⊆ apply χ u ∧ apply ψ u ⊆ apply χ u := by
  have hF {φ : ZFSet.{u}} := mem_funsIn (M := N) (f := φ) natSeqs_mem omega_mem
  have hW : ZFSet.omega.{u} ∈ N := omega_mem
  rw [hF] at hφ hψ
  let P (u c : ZFSet.{u}) := (c = apply φ u ∨ c = apply ψ u) ∧ apply φ u ⊆ c ∧ apply ψ u ⊆ c
  let χ := ZFSet.sep (fun p ↦ ∃ u ∈ natSeqs.{u}, ∃ c ∈ ZFSet.omega.{u}, p = ZFSet.pair u c ∧ P u c)
    (ZFSet.prod natSeqs ZFSet.omega)
  have hm (u c : ZFSet.{u}) : ZFSet.pair u c ∈ χ ↔ u ∈ natSeqs ∧ c ∈ ZFSet.omega.{u} ∧ P u c := by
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
    refine sep_mem_of_definable ((hraw.toDefinable1 (M := N) [natSeqs, ZFSet.omega, φ, ψ]
      fun z hz ↦ ?_).of_iff fun p hp ↦ ?_) (prod_mem natSeqs_mem omega_mem)
    · simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      exacts [natSeqs_mem, omega_mem, hφ.1, hψ.1]
    · simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun u ↦ and_congr_right fun hu ↦ exists_congr fun c ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦ ⟨?_, fun h ↦ ⟨_,
          apply_mem_codomain hφ.2 hu, _, apply_mem_codomain hψ.2 hu,
          (pair_mem_iff_eq_apply hφ.2 hu).mpr rfl, (pair_mem_iff_eq_apply hψ.2 hu).mpr rfl, h⟩⟩
      rintro ⟨a, -, b, -, ha, hb, h⟩
      rw [pair_mem_iff_eq_apply hφ.2 hu] at ha
      rw [pair_mem_iff_eq_apply hψ.2 hu] at hb
      rwa [ha, hb] at h
  have hf : ZFSet.IsFunc natSeqs ZFSet.omega χ := by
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
  exact ((hm _ _).mp ((pair_mem_iff_eq_apply hf hu).mpr rfl)).2.2.2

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

/-- Conditions with the same finite sequence form directed sets, and there are countably many
finite sequences. -/
theorem isCentring (hO : O ∈ N) (he : e ∈ N) : IsCentring N O R natSeqs (ZFSet.pairSep (fun s ξ ↦
    ∃ φ ∈ funsIn N natSeqs.{u} ZFSet.omega.{u}, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) natSeqs O) where
  index_mem := natSeqs_mem
  mem := by
    have hF := funsIn_mem (M := N) natSeqs_mem omega_mem
    exact pairSep_mem (by zfdef) natSeqs_mem hO
  countable := isCountableIn_finSeqs_omega
  total ξ hξ := by
    obtain ⟨s, hs, φ, hφ, h1⟩ := h.total ξ hξ
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hs, hξ, φ, hφ, h1⟩⟩
  nonempty s hs := by
    obtain ⟨z, hz, -⟩ := h.zero
    obtain ⟨ξ, hξ, h1⟩ := h.surj s hs z hz
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨hs, hξ, z, hz, h1⟩⟩
  directed s hs ξ hξ η hη h1 h2 := by
    obtain ⟨-, -, φ, hφ, h1⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, ψ, hψ, h2⟩ := pair_mem_pairSep.mp h2
    obtain ⟨χ, hχ, hu⟩ := exists_upper hφ hψ
    obtain ⟨ζ, hζ, h3⟩ := h.surj s hs χ hχ
    exact ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hs, hζ, χ, hχ, h3⟩,
      (h.le_iff ζ hζ ξ hξ s hs s hs χ hχ φ hφ h3 h1).mpr (.of_values fun u hu' ↦ (hu u hu').1),
      (h.le_iff ζ hζ η hη s hs s hs χ hχ ψ hψ h3 h2).mpr (.of_values fun u hu' ↦ (hu u hu').2)⟩

/-- The copies are `σ`-centred posets. -/
theorem isSigmaCentredIn {P : ForcingPoset N} (hP : P.P = O) (hR : P.le = R) (he : e ∈ N) :
    IsSigmaCentredIn N P :=
  (h.isCentring (hP ▸ P.P_mem) he).isSigmaCentredIn hP hR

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
  obtain ⟨book, hb, hbf, h⟩ := FSBook.exists_book M hΦ (p := natSeqs) natSeqs_mem
      fun book hb hbf α hα K hK ↦ by
    have hccc := fsIter_hasCCC M hb hbf α (ZFSet.mem_insert_of_mem _ hα)
    have h1 : aleph1In (M.extend _ hK).carrier = aleph1In M.carrier :=
      ccc_aleph1In_eq M _ hccc hK
    have hCH' : CHIn (M.extend _ hK).carrier := fsIter_chIn M hb hbf hα hCH hK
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
