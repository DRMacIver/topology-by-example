/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Forcing.TreePoset.Fusion
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Finite
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Merge
public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Space

/-!
# Outer neighbourhoods on cofinal subsets of a common height

In the two-limit form of the argument of Eisworth, Nyikos and Shelah,
the outer sequence gives neighbourhoods whose tail unions eventually
lie in every neighbourhood of its limit. We describe those tail unions
by an incidence table W. The domains can be made linearly ordered under
inclusion by internal dependent choice.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit

/-- The cofinal subsets of a countable limit ordinal. -/
def cofinals (V : Set ZFSet.{u}) [TransitiveModel V] (δ : ZFSet.{u}) :=
  ZFSet.sep (fun a ↦ ∀ ε ∈ δ, ∃ β ∈ a, ε ∈ β) (powersetIn V δ)

/-- The cofinal subsets form a set in the model. -/
theorem cofinals_mem {δ : ZFSet.{u}} (hd : δ ∈ V) : cofinals V δ ∈ V :=
  sep_mem_of_definable (by zfdef) (powersetIn_mem hd)

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

/-- Tables of subsets of the point ordinal indexed by the ordinals below δ. -/
def tails (V : Set ZFSet.{u}) [TransitiveModel V] (δ : ZFSet.{u}) :=
  powersetIn V (ZFSet.prod δ (aleph1In V))

/-- The tail tables form a set in the model. -/
theorem tails_mem (hd : δ ∈ V) : tails V δ ∈ V := powersetIn_mem (prod_mem hd aleph1In_mem)

/-- The part of the coordinate outside the ε-th tail is forbidden by late inner tests. -/
def Absorbs (i W ε β : ZFSet.{u}) : Prop :=
  ∀ u ∈ T.supports, i ∈ u → ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ∈ n →
    ∀ z ∈ T.scheme.sets, T.Inner u β n z → ∀ x ∈ aleph1In V,
      ZFSet.pair ε x ∉ W → ZFSet.pair i x ∈ z

/-- The data of a convergent outer expansion. -/
def Outer (i δ A w W : ZFSet.{u}) : Prop :=
  (∀ γ ∈ δ, T.InCore i γ w) ∧
  (∀ ε ∈ δ, ∀ γ ∈ δ, ε ∈ γ → ∀ x ∈ aleph1In V,
    ZFSet.pair γ x ∈ W → ZFSet.pair ε x ∈ W) ∧
  (∃ ε ∈ δ, ∃ s ∈ sections V, ZFSet.pair i s ∈ T.ideal ∧
    ∀ x ∈ aleph1In V, ZFSet.pair ε x ∈ W → x ∈ s) ∧
  (∀ u ∈ T.supports, i ∈ u → ∀ α ∈ aleph1In V, ∀ z ∈ T.scheme.sets,
    ZFSet.pair u (ZFSet.pair α z) ∈ T.rules → ZFSet.pair i w ∉ z →
    ∃ ε ∈ δ, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ z → ZFSet.pair ε x ∉ W) ∧
  ∀ ε ∈ δ, ∀ β ∈ A, ε ∈ β → T.Absorbs i W ε β

/-- A cofinal domain that supports an outer expansion on a given coordinate. -/
def Domain (i δ A : ZFSet.{u}) : Prop :=
  ∃ w ∈ aleph1In V, ∃ W ∈ tails V δ, T.Outer i δ A w W

/-- On either side, a cofinal subset of the height can be thinned to a domain. -/
def Expands : Prop := ∀ θ K, Model V θ K → T.scheme.tag ∈ K → ∀ i ∈ T.I, i ∈ K →
  ∀ A ∈ cofinals V (Model.height V K), ∃ B ∈ cofinals V (Model.height V K),
    B ⊆ A ∧ T.Domain i (Model.height V K) B

/-- The property to be used for internal dependent choice is first order. -/
theorem domain_def (hd : δ ∈ V) : Definable2 V (fun i A ↦ T.Domain i δ A) := by
  have hu := T.supports_mem
  have hc := T.core_mem
  have hi := T.ideal_mem
  have hr := T.rules_mem
  have hin := T.inner_mem
  have hx := T.scheme.sets_mem
  have hy : sections V ∈ V := sections_mem
  have ht := tails_mem hd
  have ho : aleph1In V ∈ V := aleph1In_mem
  unfold Domain Outer InCore Absorbs Inner
  zfdef

/-- A simultaneous family of domains on the two sides. -/
structure Chain (K L δ R : ZFSet.{u}) : Prop where
  /-- The family is internal. -/
  mem : R ∈ V
  /-- At least one domain is present. -/
  nonempty : ∃ A, A ∈ R
  /-- Every member is cofinal. -/
  cof : R ⊆ cofinals V δ
  /-- Two domains have a common refinement. -/
  refine : ∀ A ∈ R, ∀ B ∈ R, ∃ C ∈ R, C ⊆ A ∧ C ⊆ B
  /-- Every active coordinate admits an expansion on one of the domains. -/
  supply : ∀ i ∈ T.I, i ∈ K ∪ L → ∃ A ∈ R, T.Domain i δ A

/-- Simultaneously thin on both sides, retaining all previously chosen domains. -/
theorem exists_chain (H : Pair T.scheme T.I θ K L h) (he : T.Expands) :
    ∃ R, T.Chain K L (Model.height V K) R := by
  let δ := Model.height V K
  have hm := H.iso.model₁
  have hd : δ ∈ V := trans aleph1In_mem hm.height_mem
  have hδ : δ ∈ cofinals V δ := ZFSet.mem_sep.mpr
    ⟨(mem_powersetIn hd).mpr ⟨hd, fun _ h ↦ h⟩, fun _ h ↦ above hm h⟩
  let Q (i A B : ZFSet.{u}) := B ⊆ A ∧ (i ∈ T.I → T.Domain i δ B)
  have hQ : Definable3 V Q := by
    have hi := T.labels
    unfold Q
    zfdef [T.domain_def hd]
  have total : ∀ i ∈ K ∪ L, ∀ A ∈ cofinals V δ, ∃ B ∈ cofinals V δ, Q i A B := by
    intro i hi A ha
    by_cases h : i ∈ T.I
    · have hs : ∃ B ∈ cofinals V δ, B ⊆ A ∧ T.Domain i δ B := by
        rcases ZFSet.mem_union.mp hi with hi | hi
        · exact he _ _ hm H.tag.1 i h hi A ha
        have htag : T.scheme.tag ∈ L := H.tag.2 ▸ H.iso.image H.tag.1
        have h' := he _ _ H.iso.model₂ htag i h hi
        rw [← H.iso.height_eq] at h'
        exact h' A ha
      obtain ⟨B, hb, hs', hd'⟩ := hs
      exact ⟨B, hb, hs', fun _ ↦ hd'⟩
    exact ⟨A, ha, fun _ h ↦ h, fun h' ↦ (h h').elim⟩
  have hK := H.iso.left
  have hL := H.iso.right
  obtain ⟨f, hf, -, r, v, hr, hx, -, ht, hw⟩ := TreePoset.exists_run (cofinals_mem hd) hδ
    (union_mem hK.1 hL.1) (isCountableIn_union hK.1 hL.1 hK.2.1 hL.2.1)
    (ZFSet.mem_union.mpr (.inl H.left)) hQ total
  have sub (i j : ℕ) (hij : i ≤ j) : r j ⊆ r i := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((ht j).1 h)
  have hmem (n : ℕ) := (hr (r n)).mpr ⟨n, rfl⟩
  refine ⟨ran f, ran_mem hf, ⟨_, hmem 0⟩, ?_, ?_, ?_⟩
  · intro A ha
    obtain ⟨n, rfl⟩ := (hr A).mp ha
    exact hx n
  · intro A ha B hb
    obtain ⟨i, rfl⟩ := (hr A).mp ha
    obtain ⟨j, rfl⟩ := (hr B).mp hb
    exact ⟨_, hmem (max i j), sub _ _ (le_max_left _ _), sub _ _ (le_max_right _ _)⟩
  intro i hi hk
  obtain ⟨n, -, hn⟩ := hw i hk 0
  have hs := (ht n).2
  rw [hn] at hs
  exact ⟨_, hmem (n + 1), hs hi⟩

end SpaceData

end TopologyByExample.Forcing.ENS
