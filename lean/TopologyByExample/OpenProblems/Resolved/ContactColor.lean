/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Group.Action.Basic
public import Mathlib.Basic.Countable.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Logic.Equiv.List
import Mathlib.Basic.Finite.Sum
import Mathlib.Tactic.Choose

/-!
# Colouring countable actions

If every nonidentity element has only finitely many fixed points on an infinite
set D, finite patches
of the action can be placed disjointly on the space. We can therefore arrange
for every finite pattern to occur away from every prescribed finite set.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

/-- The first coordinate is used for separation and the second for markers. -/
public abbrev Color := Fin 3 × Fin 3

variable (G : Type) {X : Type} [Group G] [MulAction G X]

/-- Any prescribed finite pattern occurs infinitely often on D. -/
@[expose] public def Rich (c : X → Color) (D : Set X) : Prop :=
  ∀ (t : Finset G) (f : G → Color) (s : Set X), s.Finite →
    ∃ x ∈ D, x ∉ s ∧ ∀ g ∈ t, c (g • x) = f g

private theorem patch {D : Set X} (hD : D.Infinite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (t : Finset G) (s d : Set X) (hs : s.Finite) (hd : d.Finite) :
    ∃ x ∈ D, x ∉ s ∧ (∀ g : t, g.val • x ∉ d) ∧
      Function.Injective (fun g : t ↦ g.val • x) := by
  let bad (g h : t) := {x ∈ D | g ≠ h ∧ g.val • x = h.val • x}
  have hb (g h : t) : (bad g h).Finite := by
    by_cases e : g = h
    · simp [bad, e]
    refine (fin (h.val⁻¹ * g.val) ?_).subset ?_
    · exact fun hh ↦ e (Subtype.ext (inv_mul_eq_one.mp hh).symm)
    · intro x hx
      refine ⟨hx.1, ?_⟩
      rw [mul_smul, hx.2.2, inv_smul_smul]
  have hd' (g : t) : ((fun x ↦ g.val • x) ⁻¹' d).Finite :=
    hd.preimage (MulAction.injective _).injOn
  obtain ⟨x, hxD, hx⟩ := hD.exists_notMem_finite ((hs.union (finite_iUnion hd')).union
    (finite_iUnion fun g ↦ finite_iUnion (hb g)))
  refine ⟨x, hxD, fun h ↦ hx (.inl (.inl h)), fun g h ↦ ?_, fun g h he ↦ ?_⟩
  · exact hx (.inl (.inr (mem_iUnion.mpr ⟨g, h⟩)))
  · by_contra hn
    exact hx (.inr (mem_iUnion.mpr ⟨g, mem_iUnion.mpr ⟨h, hxD, hn, he⟩⟩))

/-- Two points can be moved simultaneously off any prescribed finite set.
Otherwise all second images would lie in a finite union of translates of that set. -/
private theorem fresh_pair [Infinite X] (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (x y : X) (d : Set X) (hd : d.Finite) :
    ∃ g : G, g • x ∉ d ∧ g • y ∉ d := by
  obtain ⟨z, hz⟩ := hd.exists_notMem
  choose b hb using fun u ↦ trans u z
  have hf : (⋃ u ∈ d, (fun v : X ↦ b u • v) ⁻¹' d).Finite :=
    hd.biUnion fun u _ ↦ hd.preimage (MulAction.injective _).injOn
  obtain ⟨v, hv⟩ := (hd.union hf).exists_notMem
  obtain ⟨g, hg⟩ := trans y v
  by_cases h : g • x ∈ d
  · refine ⟨b (g • x) * g, ?_, ?_⟩
    · rwa [mul_smul, hb]
    · rw [mul_smul, hg]
      exact fun e ↦ hv (.inr (mem_biUnion h e))
  exact ⟨g, h, by rw [hg]; exact fun e ↦ hv (.inl e)⟩

/-- Besides realising all patterns, separate points by a translated test. -/
@[expose] public def Separates (c : X → Color) : Prop :=
  ∀ x y : X, x ≠ y → ∃ a : G, c (a • x) = (0, 0) ∧ c (a • y) = (1, 0)

private def block (t : Finset G) (x y : X) (u : X × G) : ↥t ⊕ Bool → X
  | .inl g => g.val • u.1
  | .inr false => u.2 • x
  | .inr true => u.2 • y

private theorem fresh_block [Infinite X] (trans : ∀ x y : X, ∃ g : G, g • x = y)
    {D : Set X} (hD : D.Infinite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    (t : Finset G) {x y : X} (hne : x ≠ y) (s d : Set X) (hs : s.Finite) (hd : d.Finite) :
    ∃ u : X × G, (u.1 ∈ D ∧ u.1 ∉ s) ∧ (∀ j, block G t x y u j ∉ d) ∧
      Function.Injective (block G t x y u) := by
  obtain ⟨z, hz, hzs, hnew, hi⟩ := patch G hD fin t s d hs hd
  let e := range (fun g : t ↦ g.val • z)
  obtain ⟨a, hx, hy⟩ := fresh_pair G trans x y (d ∪ e) (hd.union (finite_range _))
  refine ⟨(z, a), ⟨hz, hzs⟩, ?_, ?_⟩
  · rintro (g | (_ | _))
    · exact hnew g
    · exact fun h ↦ hx (.inl h)
    exact fun h ↦ hy (.inl h)
  rintro (g | (_ | _)) (h | (_ | _)) he
  · exact congrArg Sum.inl (hi he)
  · exact (hx (.inr ⟨g, he⟩)).elim
  · exact (hy (.inr ⟨g, he⟩)).elim
  · exact (hx (.inr ⟨h, he.symm⟩)).elim
  · rfl
  · exact (hne (MulAction.injective a he)).elim
  · exact (hy (.inr ⟨h, he.symm⟩)).elim
  · exact (hne (MulAction.injective a he.symm)).elim
  · rfl

/-- A request can be met by prescribing a finite patch away from any given
finite set. -/
@[expose] public def LocalRequest (R : (X → Color) → Prop) : Prop :=
  ∀ d : Set X, d.Finite → ∃ S : Finset X, ∃ w : X → Color,
    (∀ x ∈ S, x ∉ d) ∧ ∀ c : X → Color, (∀ x ∈ S, c x = w x) → R c

private theorem simultaneous {I : Type} [Countable I] [Nonempty I]
    (R : I → (X → Color) → Prop) (localR : ∀ i, LocalRequest (R i)) (z : X) :
    ∃ c : X → Color, c z = (0, 0) ∧ ∀ i, R i c := by
  classical
  obtain ⟨a, ha⟩ := exists_surjective_nat I
  let V := Finset X × (X → Color)
  have step (n : ℕ) (u : ∀ m : ℕ, m < n → V) :
      ∃ v : V, (∀ x ∈ v.1, x ≠ z ∧ ∀ m (hm : m < n), x ∉ (u m hm).1) ∧
        ∀ c : X → Color, (∀ x ∈ v.1, c x = v.2 x) → R (a n) c := by
    let d (m : Fin n) : Set X := ↑(u m.val m.isLt).1
    have hd (m : Fin n) : (d m).Finite := (u m.val m.isLt).1.finite_toSet
    obtain ⟨S, w, hs, hr⟩ := localR (a n) _ ((finite_iUnion hd).insert z)
    refine ⟨(S, w), fun x hx ↦ ⟨fun e ↦ hs x hx (.inl e), ?_⟩, hr⟩
    exact fun m hm h ↦ hs x hx (.inr (mem_iUnion.mpr ⟨⟨m, hm⟩, h⟩))
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ V) pick
  have h (n : ℕ) :
      (∀ x ∈ (p n).1, x ≠ z ∧ ∀ m < n, x ∉ (p m).1) ∧
        ∀ c : X → Color, (∀ x ∈ (p n).1, c x = (p n).2 x) → R (a n) c := by
    rw [show p n = pick n (fun m _ ↦ p m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ p m)
  let b (i : Σ n, ↥(p n).1) := i.2.val
  have hi : Function.Injective b := by
    rintro ⟨n, x, hx⟩ ⟨m, y, hy⟩ (e : x = y)
    subst y
    rcases lt_trichotomy n m with l | rfl | l
    · exact (((h m).1 x hy).2 n l hx).elim
    · rfl
    · exact (((h n).1 x hx).2 m l hy).elim
  let w (i : Σ n, ↥(p n).1) := (p i.1).2 i.2.val
  let c := Function.extend b w (fun _ ↦ (0, 0))
  refine ⟨c, Function.extend_apply' w (fun _ ↦ (0, 0)) z ?_, fun i ↦ ?_⟩
  · rintro ⟨⟨n, x, hx⟩, he⟩
    exact ((h n).1 x hx).1 he
  obtain ⟨n, rfl⟩ := ha i
  exact (h n).2 c fun x hx ↦ hi.extend_apply w (fun _ ↦ (0, 0)) ⟨n, x, hx⟩

/-- Simultaneously realise the finite patterns, separate all pairs and meet
any additional countable list of local requests. -/
public theorem rich_extra (X : Type) [Countable G] [Countable X] [Infinite X] [MulAction G X]
    {D : Set X} (hD : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite)
    {I : Type} [Countable I] (R : I → (X → Color) → Prop)
    (localR : ∀ i, LocalRequest (R i)) (z : X) :
    ∃ c : X → Color, Rich G c D ∧ Separates G c ∧ c z = (0, 0) ∧ ∀ i, R i c := by
  classical
  let P := (Σ t : Finset G, ↥t → Color) × Finset X
  let J := {v : X × X // v.1 ≠ v.2}
  obtain ⟨x₀, y₀, h₀⟩ := exists_pair_ne X
  let j₀ : J := ⟨(x₀, y₀), h₀⟩
  let q₀ : P := ⟨⟨∅, fun _ ↦ (0, 0)⟩, ∅⟩
  let : Nonempty ((P × J) ⊕ I) := ⟨.inl (q₀, j₀)⟩
  let W (q : P × J) (c : X → Color) : Prop :=
    (∃ x ∈ D, x ∉ q.1.2 ∧ ∀ g : q.1.1.1, c (g.val • x) = q.1.1.2 g) ∧
    ∃ g : G, c (g • q.2.val.1) = (0, 0) ∧ c (g • q.2.val.2) = (1, 0)
  have hw : ∀ i, LocalRequest (Sum.elim W R i) := by
    rintro (q | i)
    · intro d hd
      obtain ⟨v, hv, hnew, hi⟩ := fresh_block G trans hD fin q.1.1.1 q.2.property _ _
        q.1.2.finite_toSet hd
      let f := block G q.1.1.1 q.2.val.1 q.2.val.2 v
      let w : ↥q.1.1.1 ⊕ Bool → Color :=
        Sum.elim q.1.1.2 (fun b ↦ if b then (1, 0) else (0, 0))
      have hs : (range f).Finite := finite_range _
      refine ⟨hs.toFinset, Function.extend f w (fun _ ↦ (0, 0)), ?_, fun c hc ↦ ?_⟩
      · intro x hx
        obtain ⟨j, rfl⟩ := hs.mem_toFinset.mp hx
        exact hnew j
      have he (j) : c (f j) = w j :=
        (hc _ (hs.mem_toFinset.mpr (mem_range_self j))).trans
          (hi.extend_apply w (fun _ ↦ (0, 0)) j)
      exact ⟨⟨v.1, hv.1, hv.2, fun g ↦ he (.inl g)⟩,
        v.2, he (.inr false), he (.inr true)⟩
    exact localR i
  obtain ⟨c, hz, hc⟩ := simultaneous (Sum.elim W R) hw z
  have h (q : P × J) : W q c := hc (.inl q)
  refine ⟨c, fun u f s hs ↦ ?_, fun x y e ↦ (h (q₀, ⟨(x, y), e⟩)).2,
    hz, fun i ↦ hc (.inr i)⟩
  obtain ⟨x, hx, hxs, he⟩ := (h (⟨⟨u, fun g ↦ f g.val⟩, hs.toFinset⟩, j₀)).1
  exact ⟨x, hx, fun hh ↦ hxs (hs.mem_toFinset.mpr hh), fun g hg ↦ he ⟨g, hg⟩⟩

/-- There exists a separating colouring with all finite patterns on D. -/
public theorem rich_exists (X : Type) [Countable G] [Countable X] [Infinite X] [MulAction G X]
    {D : Set X} (hD : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | g • x = x}.Finite) :
    ∃ c : X → Color, Rich G c D ∧ Separates G c := by
  obtain ⟨z, _⟩ := hD.nonempty
  obtain ⟨c, r, h, _⟩ := rich_extra G X hD trans fin (fun _ : Empty ↦ fun _ ↦ True)
    (fun i ↦ i.elim) z
  exact ⟨c, r, h⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
