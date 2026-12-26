/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Fibres.Relations

/-!
# Joint tests as internal Borel sets

To check a relation under every pair of Borel substitutions it suffices
to check the two projections of the joint power. Indeed every pair of
substitutions lifts to a substitution into that power, coordinate by
coordinate. For a relation coded as a set of pairs, joint Borelness is
therefore first-order over the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X m n a f g A I : ZFSet.{u}} {k l : ℕ}
  {R S : ZFSet.{u} → ZFSet.{u} → Prop} {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

namespace TupleSplit

/-- Combine two substitutions with common input into one substitution. -/
theorem lift (s : TupleSplit V X k l) (hx : X ∈ V) (ha : a ∈ V)
    (hf : Substitution V X (zfNat k) a f) (hg : Substitution V X (zfNat l) a g) :
    ∃ u, Substitution V X (zfNat (k + l)) a u ∧ ∀ t ∈ tuples V X a,
      apply s.fst (apply u t) = apply f t ∧ apply s.snd (apply u t) = apply g t := by
  have h₁ := s.left.mem
  have h₂ := s.right.mem
  have h₃ := hf.mem
  have h₄ := hg.mem
  have hd : Definable2 V fun t v ↦ apply s.fst v = apply f t ∧ apply s.snd v = apply g t := by
    zfdef [def_app, app_mem]
  obtain ⟨u, hu, huf, he⟩ := exists_selector_of_definable (tuples_mem _ hx _ ha)
    (tuples_mem _ hx _ (trans omega_mem (zfNat_mem_omega (k + l)))) hd fun t ht ↦
      s.join _ (apply_mem_codomain hf.func ht) _ (apply_mem_codomain hg.func ht)
  refine ⟨_, ⟨hu, huf, ?_⟩, he⟩
  intro i hi j hj b hb
  obtain ⟨i, rfl⟩ := index_cases hi
  cases i using Fin.addCases with
  | left i =>
    refine (hf.read _ (index_mem i) _ hj _ hb).of_iff fun _ ht ↦ ?_
    rw [← (he _ ht).1, s.initial _ (apply_mem_codomain huf ht) _ (index_mem i)]
    rfl
  | right i =>
    refine (hg.read _ (index_mem i) _ hj _ hb).of_iff fun _ ht ↦ ?_
    rw [← (he _ ht).2, s.final _ (apply_mem_codomain huf ht) i]
    rfl

/-- It is enough to test the distinguished split of the joint power. -/
theorem borel_iff (s : TupleSplit V X k l) (hx : X ∈ V) :
    BorelPair V X (zfNat k) (zfNat l) R ↔
      s.pullback R ∈ CaptureTraces.borel V X (zfNat (k + l)) := by
  refine ⟨s.borel, fun h a ha f g hf hg ↦ ?_⟩
  have hv := trans (omega_mem (M := V)) ha
  obtain ⟨u, hu, he⟩ := s.lift hx hv hf hg
  have ht : Test V X (zfNat (k + l)) fun t ↦ R (apply s.fst t) (apply s.snd t) := h
  exact (ht.pull hx (trans omega_mem (zfNat_mem_omega (k + l))) hv hu.mem hu.func hu.read).of_iff
    fun _ ht ↦ by rw [(he _ ht).1, (he _ ht).2]

end TupleSplit

/-- Joint Borelness of an internal relation is first-order. -/
theorem def_borelPair (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    Definable1 V fun A ↦ BorelPair V X m n fun x z ↦ ZFSet.pair x z ∈ A := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨s⟩ := exists_tupleSplit hx k l
  have hv := trans (omega_mem (M := V)) (zfNat_mem_omega (k + l))
  have ht := tuples_mem _ hx _ hv
  have hb := borel_mem _ hx _ hv
  have hf := s.left.mem
  have hg := s.right.mem
  let P (A : ZFSet.{u}) := s.pullback fun x z ↦ ZFSet.pair x z ∈ A
  have hp : ∀ A ∈ V, P A ∈ V := fun _ ha ↦
    sep_mem_of_definable (by zfdef [def_app, app_mem]) ht
  have hd : Definable2 V fun Y A ↦ Y = P A := by
    refine definable_op₁ P hp ?_
    have h : Definable2 V fun t A ↦ t ∈ tuples V X (zfNat (k + l)) ∧
        ZFSet.pair (apply s.fst t) (apply s.snd t) ∈ A := by zfdef [def_app, app_mem]
    exact h.of_iff fun _ _ ↦ by simp only [P, TupleSplit.pullback, ZFSet.mem_sep]
  have h : Definable1 V fun A ↦ P A ∈ borel V X (zfNat (k + l)) := by zfdef [hd, hp]
  exact h.of_iff fun _ _ ↦ (s.borel_iff hx).symm

namespace BorelPair

/-- Change the relation off its domain. -/
theorem of_iff (h : BorelPair V X m n R)
    (he : ∀ x ∈ tuples V X m, ∀ y ∈ tuples V X n, R x y ↔ S x y) :
    BorelPair V X m n S :=
  fun _ ha _ _ hf hg ↦ (h _ ha _ _ hf hg).of_iff fun _ ht ↦
    he _ (apply_mem_codomain hf.func ht) _ (apply_mem_codomain hg.func ht)

/-- A jointly Borel predicate gives an internal set of pairs. -/
theorem relation_mem (h : BorelPair V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    ZFSet.pairSep R (tuples V X m) (tuples V X n) ∈ V := by
  let S x y := x ∈ tuples V X m ∧ y ∈ tuples V X n ∧ R x y
  have he : ZFSet.pairSep R (tuples V X m) (tuples V X n) =
      ZFSet.pairSep S (tuples V X m) (tuples V X n) := by
    ext z
    rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    exact ⟨fun ⟨x, hx, y, hy, e, hr⟩ ↦ ⟨x, hx, y, hy, e, hx, hy, hr⟩,
      fun ⟨x, hx, y, hy, e, _, _, hr⟩ ↦ ⟨x, hx, y, hy, e, hr⟩⟩
  rw [he]
  exact pairSep_mem (h.definable hx hm hn) (tuples_mem _ hx _ (trans omega_mem hm))
    (tuples_mem _ hx _ (trans omega_mem hn))

/-- Passing from a predicate to its internal relation preserves joint Borelness. -/
theorem relation (h : BorelPair V X m n R) :
    BorelPair V X m n fun x y ↦
      ZFSet.pair x y ∈ ZFSet.pairSep R (tuples V X m) (tuples V X n) :=
  h.of_iff fun _ hx _ hy ↦ by rw [Filling.pair_mem_pairSep, and_iff_right hx, and_iff_right hy]

/-- A Borel restriction on the first factor gives a jointly Borel test. -/
theorem left (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (ha : A ∈ borel V X m) :
    BorelPair V X m n fun x _ ↦ x ∈ A :=
  (right hx hm ha).swap

/-- Relative complementation preserves joint Borelness. -/
theorem not (h : BorelPair V X m n R) (hx : X ∈ V) :
    BorelPair V X m n fun x y ↦ ¬ R x y :=
  fun _ ha _ _ hf hg ↦ (h _ ha _ _ hf hg).not hx (trans omega_mem ha)

/-- Countable disjunction of a definable family of jointly Borel tests. -/
theorem ex (hx : X ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I) (hd : Definable3 V T)
    (h : ∀ i ∈ I, BorelPair V X m n (T i)) :
    BorelPair V X m n fun x y ↦ ∃ i ∈ I, T i x y := by
  intro a ha f g hf hg
  have hv := hf.mem
  have hw := hg.mem
  have hd' : Definable2 V fun i t ↦ T i (apply f t) (apply g t) := by
    zfdef [hd, def_app, app_mem]
  exact Test.ex hx (trans omega_mem ha) hi hc hd' fun i hii ↦ h i hii a ha f g hf hg

/-- Countable conjunction of a definable family of jointly Borel tests. -/
theorem all (hx : X ∈ V) (hi : I ∈ V) (hc : IsCountableIn V I) (hd : Definable3 V T)
    (h : ∀ i ∈ I, BorelPair V X m n (T i)) :
    BorelPair V X m n fun x y ↦ ∀ i ∈ I, T i x y := by
  intro a ha f g hf hg
  have hv := hf.mem
  have hw := hg.mem
  have hd' : Definable2 V fun i t ↦ T i (apply f t) (apply g t) := by
    zfdef [hd, def_app, app_mem]
  exact Test.all hx (trans omega_mem ha) hi hc hd' fun i hii ↦ h i hii a ha f g hf hg

end BorelPair

end TopologyByExample.Forcing.CaptureFrame
