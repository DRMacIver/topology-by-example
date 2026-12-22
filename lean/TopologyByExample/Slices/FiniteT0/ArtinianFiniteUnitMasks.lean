/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMaskTests
public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitCodes

/-!
# Small non-T₀ spaces over marked finite orders

Use one point over each mark and either two or three points over each
remaining point. The order tests describe the Kolmogorov quotient. The
masks and a possible prescribed motion also determine the endpoint and
action tests for the total space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Masks

open Set TopologicalSpace
open Cardinal hiding sum univ

/-- Nine coordinates of a finite quotient. -/
def Base (X : Type) [TopologicalSpace X] (w : ℕ) : Prop :=
  (NormalSpace X ↔ w.testBit 0 = true) ∧
  (CompletelyNormalSpace X ↔ w.testBit 1 = true) ∧
  (ExtremallyDisconnected X ↔ w.testBit 2 = true) ∧
  (DimAtMostOneSpace X ↔ w.testBit 3 = true) ∧
  (SemiregularSpace X ↔ w.testBit 4 = true) ∧
  (PreconnectedSpace X ↔ w.testBit 5 = true) ∧
  (HereditarilyConnectedSpace X ↔ w.testBit 6 = true) ∧
  (PreirreducibleSpace X ↔ w.testBit 7 = true) ∧
  (UltraconnectedSpace X ↔ w.testBit 8 = true)

/-- Signs of the eight properties of the total space that require the
marks in addition to the order. -/
def Total (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] (u : ℕ) : Prop :=
  Nonempty (SeparationQuotient Y ≃ₜ X) ∧ Finite Y ∧ 4 ≤ #Y ∧ ¬ T0Space Y ∧
  (HasIsolatedPoint Y ↔ u.testBit 0 = true) ∧
  (HasClosedPoint Y ↔ u.testBit 1 = true) ∧
  (CollectionwiseHausdorffSpace Y ↔ u.testBit 2 = true) ∧
  (VanDouwenDSpace Y ↔ u.testBit 3 = true) ∧
  (HomeomorphismFixedPointProperty Y ↔ u.testBit 4 = true) ∧
  (AbelianHomeomorphismGroup Y ↔ u.testBit 5 = true) ∧
  ((∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ↔ u.testBit 6 = true) ∧
  (HasCutPoint Y ↔ u.testBit 7 = true)

/-- The order tests using the down masks. -/
def baseCheck (c : Code) (w : ℕ) : Bool :=
  c.checkNormal == w.testBit 0 && c.checkCompletelyNormal == w.testBit 1 &&
  c.checkExtremallyDisconnected == w.testBit 2 && c.checkDimAtMostOne == w.testBit 3 &&
  c.checkSemiregular == w.testBit 4 && c.checkConnected == w.testBit 5 &&
  c.checkHereditarilyConnected == w.testBit 6 && c.checkHyperconnected == w.testBit 7 &&
  c.checkUltraconnected == w.testBit 8

variable {c : Code} {w p s u : ℕ} {g : List ℕ}

theorem base (h : baseCheck c w = true) : Base c.Space w := by
  simp only [baseCheck, Bool.and_eq_true, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨⟨⟨⟨⟨h₀, h₁⟩, h₂⟩, h₃⟩, h₄⟩, h₅⟩, h₆⟩, h₇⟩, h₈⟩ := h
  simp only [Base, ← h₀, ← h₁, ← h₂, ← h₃, ← h₄, ← h₅, ← h₆, ← h₇, ← h₈,
    Code.checkNormal_eq_true_iff, Code.checkCompletelyNormal_eq_true_iff,
    Code.checkExtremallyDisconnected_eq_true_iff, Code.checkDimAtMostOne_eq_true_iff,
    Code.checkSemiregular_eq_true_iff, Code.checkConnected_eq_true_iff,
    Code.checkHereditarilyConnected_eq_true_iff, Code.checkHyperconnected_eq_true_iff,
    Code.checkUltraconnected_eq_true_iff, iff_self, and_self]

/-- The size, endpoint, group and cut tests. -/
def totalCheck (c : Code) (p s : ℕ) (g : List ℕ) (u : ℕ) : Bool :=
  (decide (4 ≤ ∑ x : c.Space, multiplicity p (u.testBit 5) x) &&
    decide (∃ x : c.Space, marked p x = false)) &&
  (endpoints c p (u.testBit 0) (u.testBit 1) && separation c p == u.testBit 2 &&
    kernel c p == u.testBit 3) &&
  (motion c p g (u.testBit 4) && (!u.testBit 5 || pairs c p) &&
    stabilizerCheck c p (u.testBit 5) (u.testBit 4) (u.testBit 6)) &&
  cut c p s (u.testBit 7)

private theorem inflate (c : Code) (p : ℕ) (a : Bool) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (q : Y → c.Space), Finite Y ∧
      #Y = ↑(∑ x : c.Space, multiplicity p a x) ∧ IndiscreteFibres (size p a) q := by
  let n := multiplicity (c := c) p a
  let Y := Σ x, Fin (n x)
  let q : Y → c.Space := Sigma.fst
  let : TopologicalSpace Y := induced q inferInstance
  refine ⟨Y, inferInstance, q, inferInstance, ?_, ⟨rfl⟩, ?_, ?_⟩
  · rw [← Nat.cast_card, Nat.card_eq_fintype_card, Fintype.card_sigma]
    simp only [Fintype.card_fin, n]
  · intro x
    have hn : 0 < n x := by simp only [n, multiplicity]; split_ifs <;> decide
    exact ⟨⟨x, ⟨0, hn⟩⟩, rfl⟩
  intro x
  let f : Fin (n x) → {y // q y = x} := fun z ↦ ⟨⟨x, z⟩, rfl⟩
  have hf : Function.Bijective f := by
    refine ⟨fun _ _ e ↦ eq_of_heq (Sigma.mk.inj (congrArg Subtype.val e)).2, ?_⟩
    rintro ⟨⟨i, v⟩, h⟩
    change i = x at h
    subst i
    exact ⟨v, rfl⟩
  exact (mk_congr (Equiv.ofBijective f hf)).symm.trans (by simp [size, n])

/-- Realise the prescribed total space over the given order. -/
theorem total (h : totalCheck c p s g u = true) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), Total c.Space Y u := by
  simp only [totalCheck, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    decide_eq_true_eq, beq_iff_eq] at h
  obtain ⟨⟨⟨⟨h₄, hp⟩, ⟨⟨he, h₂⟩, h₃⟩⟩, ⟨⟨hm, ha⟩, hs⟩⟩, hc⟩ := h
  obtain ⟨Y, _, q, hy, hn, k⟩ := inflate c p (u.testBit 5)
  have hY : 4 ≤ #Y := by rw [hn]; exact_mod_cast h₄
  have nt : ¬ T0Space Y := by
    obtain ⟨x, hx⟩ := hp
    exact fun ht ↦ Bool.false_ne_true (hx.symm.trans ((one _).mp (k.t0_iff.mp ht x)))
  obtain ⟨h₀, h₁⟩ := endpoints_iff k he
  have hf := fixed_point k hm
  exact ⟨Y, inferInstance, ⟨k.quotientHomeomorph⟩, hy, hY, nt, h₀, h₁,
    (separation_iff k).trans (by rw [h₂]), (kernel_iff k).trans (by rw [h₃]),
    hf, abelian k hp (fun h ↦ ha.resolve_left (by simp [h])),
    stabilizers k hp hs hf nt, cut_iff k hc⟩

/-- A finite order and a finite total space with specified signs. -/
def Realizes (w u : ℕ) : Prop :=
  ∃ (X Y : Type) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
    Base X w ∧ Total X Y u

/-- Decode a proposed permutation from the successive blocks of the
packed natural number. Each block has as many bits as the order has points. -/
def check (n d p s m w u : ℕ) : Bool :=
  if h : rowsWF (SmallModels.rows n d) = true then
    let c : Code := ⟨SmallModels.rows n d, h⟩
    baseCheck c w && totalCheck c p s (SmallModels.rows n m) u
  else false

/-- The packed order, marks, separation and motion give a finite model
whenever the corresponding tests succeed. -/
theorem from_bits (n d p s m : ℕ) {w u : ℕ} (h : check n d p s m w u = true) :
    Realizes w u := by
  unfold check at h
  split_ifs at h with k
  let c : Code := ⟨SmallModels.rows n d, k⟩
  change (baseCheck c w && totalCheck c p s (SmallModels.rows n m) u) = true at h
  rw [Bool.and_eq_true] at h
  obtain ⟨hb, ht⟩ := h
  obtain ⟨Y, _, hy⟩ := total ht
  exact ⟨c.Space, Y, inferInstance, inferInstance, base hb, hy⟩

end TopologyByExample.FinitePoset.Extended.Masks
