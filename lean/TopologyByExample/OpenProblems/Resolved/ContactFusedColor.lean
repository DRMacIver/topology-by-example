/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactColor
import Mathlib.Basic.Finite.Prod
import Mathlib.Tactic.Choose
import Mathlib.Tactic.Push

/-!
# Colouring with inseparable pairs

Fix an invariant equivalence relation. Within any one class the visible first
colours must agree. It is still possible to tell two points in the same class
apart by giving one a visible colour and the other the wildcard colour.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {X : Type}

/-- Escape with no new equivalences as well as no new coincidences. -/
@[expose] public def EscapeRel (G : Type) [Group G] [MulAction G X]
    (R : X → X → Prop) (z : X) : Prop :=
  ∀ (A : Finset G) (E : Finset X) (F : Set X), F.Finite →
    ∃ g : G, (∀ y ∈ F, ¬ R (g⁻¹ • z) y) ∧
      (∀ a ∈ A, ∀ x ∈ E, (∀ y ∈ F, ¬ R (a • g • x) y) ∧ ¬ R (a • g • x) (g⁻¹ • z)) ∧
      ∀ a ∈ A, ∀ b ∈ A, ∀ x ∈ E, ∀ y ∈ E,
        (a • g • x = b • g • y → a • x = b • y) ∧
        (R (a • g • x) (b • g • y) → R (a • x) (b • y))

variable {G : Type} [Group G] [MulAction G X] {D : Set X} {R : X → X → Prop}

/-- The visible first colours agree within each equivalence class. -/
@[expose] public def Respects (R : X → X → Prop) (c : X → Color) : Prop :=
  ∀ x y, R x y → (c x).1 ≠ 2 → (c y).1 ≠ 2 → (c x).1 = (c y).1

/-- Give x a visible colour and y either a different colour or the wildcard.
Unrelated pairs always receive different visible colours. -/
@[expose] public def Distinguishes (G : Type) [Group G] [MulAction G X]
    (R : X → X → Prop) (c : X → Color) : Prop :=
  ∀ x y : X, x ≠ y → ∃ a : G, (c (a • x)).1 = 0 ∧ (c (a • y)).1 ≠ 0 ∧
    (¬ R x y → (c (a • y)).1 = 1)

/-- A compatible finite prescription using only equivalence classes disjoint
from any prescribed finite set. -/
@[expose] public def Fresh (R : X → X → Prop) (P : (X → Color) → Prop) : Prop :=
  ∀ d : Set X, d.Finite → ∃ S : Finset X, ∃ w : X → Color,
    (∀ x ∈ S, ∀ y ∈ d, ¬ R x y) ∧
    (∀ x ∈ S, ∀ y ∈ S, R x y → (w x).1 ≠ 2 → (w y).1 ≠ 2 → (w x).1 = (w y).1) ∧
    ∀ c : X → Color, (∀ x ∈ S, c x = w x) → P c

private theorem simultaneous_rel {I : Type} [Countable I] [Nonempty I] (eqv : Equivalence R)
    (P : I → (X → Color) → Prop) (hP : ∀ i, Fresh R (P i)) (z : X) :
    ∃ c : X → Color, c z = (2, 0) ∧ Respects R c ∧ ∀ i, P i c := by
  classical
  obtain ⟨a, ha⟩ := exists_surjective_nat I
  let V := Finset X × (X → Color)
  let good (n : ℕ) (v : V) :=
    (∀ x ∈ v.1, ∀ y ∈ v.1, R x y → (v.2 x).1 ≠ 2 → (v.2 y).1 ≠ 2 →
      (v.2 x).1 = (v.2 y).1) ∧ ∀ c : X → Color, (∀ x ∈ v.1, c x = v.2 x) → P (a n) c
  have step (n : ℕ) (u : ∀ m : ℕ, m < n → V) :
      ∃ v : V, (∀ x ∈ v.1, x ≠ z ∧ ∀ m (hm : m < n), ∀ y ∈ (u m hm).1, ¬ R x y) ∧
        good n v := by
    let d (m : Fin n) : Set X := ↑(u m.val m.isLt).1
    have hd (m : Fin n) : (d m).Finite := (u m.val m.isLt).1.finite_toSet
    obtain ⟨S, w, hs, hr⟩ := hP (a n) _ ((finite_iUnion hd).insert z)
    refine ⟨(S, w), fun x hx ↦ ⟨fun e ↦ hs x hx x (.inl e) (eqv.refl x), ?_⟩, hr⟩
    exact fun m hm y h ↦ hs x hx y (.inr (mem_iUnion.mpr ⟨⟨m, hm⟩, h⟩))
  choose pick hp using step
  let p := WellFoundedLT.fix (motive := fun _ ↦ V) pick
  have h (n : ℕ) :
      (∀ x ∈ (p n).1, x ≠ z ∧ ∀ m < n, ∀ y ∈ (p m).1, ¬ R x y) ∧ good n (p n) := by
    rw [show p n = pick n (fun m _ ↦ p m) from WellFoundedLT.fix_eq _ n]
    exact hp n (fun m _ ↦ p m)
  have same {n m : ℕ} {x y : X} (hx : x ∈ (p n).1) (hy : y ∈ (p m).1) (e : R x y) :
      n = m := by
    rcases lt_trichotomy n m with l | he | l
    · exact (((h m).1 y hy).2 n l x hx (eqv.symm e)).elim
    · exact he
    exact (((h n).1 x hx).2 m l y hy e).elim
  let c (x : X) := if e : ∃ n, x ∈ (p n).1 then (p e.choose).2 x else (2, 0)
  have he (n) (x) (hx : x ∈ (p n).1) : c x = (p n).2 x := by
    have hm : ∃ n, x ∈ (p n).1 := ⟨n, hx⟩
    simp only [c, dite_eq_left hm, same hm.choose_spec hx (eqv.refl x)]
  have assigned (x) (hx : (c x).1 ≠ 2) : ∃ n, x ∈ (p n).1 := by
    by_contra hn
    simp [c, hn] at hx
  refine ⟨c, ?_, ?_, fun i ↦ ?_⟩
  · have hn : ¬∃ n, z ∈ (p n).1 := fun ⟨n, hz⟩ ↦ ((h n).1 z hz).1 rfl
    simp [c, hn]
  · intro x y hxy hx hy
    obtain ⟨n, hn⟩ := assigned x hx
    obtain ⟨m, hm⟩ := assigned y hy
    obtain rfl := same hn hm hxy
    rw [he n x hn] at hx ⊢
    rw [he n y hm] at hy ⊢
    exact (h n).2.1 x hn y hm hxy hx hy
  obtain ⟨n, rfl⟩ := ha i
  exact (h n).2.2 c (he n)

private theorem patch_rel (hd : D.Infinite)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    (t : Finset G) (f : ↥t → Color) (s : Finset X) :
    Fresh R (fun c ↦ ∃ x ∈ D, x ∉ s ∧ ∀ g : t, c (g.val • x) = f g) := by
  classical
  intro d dfin
  let bad (g h : t) := {x ∈ D | g ≠ h ∧ R (g.val • x) (h.val • x)}
  have hb (g h : t) : (bad g h).Finite := by
    by_cases e : g = h
    · simp [bad, e]
    refine (fin (h.val⁻¹ * g.val) ?_).subset ?_
    · exact fun hh ↦ e (Subtype.ext (inv_mul_eq_one.mp hh).symm)
    · intro x hx
      refine ⟨hx.1, ?_⟩
      simpa [mul_smul] using inv h.val⁻¹ _ _ hx.2.2
  have hf (g : t) : (⋃ y ∈ d, {x ∈ D | R (g.val • x) y}).Finite := by
    refine dfin.biUnion fun y _ ↦ (small (g.val⁻¹ • y)).subset ?_
    intro x hx
    exact ⟨hx.1, by simpa using inv g.val⁻¹ _ _ hx.2⟩
  obtain ⟨x, hx, hn⟩ := hd.exists_notMem_finite
    ((s.finite_toSet.union (finite_iUnion hf)).union
      (finite_iUnion fun g ↦ finite_iUnion (hb g)))
  let u (g : t) := g.val • x
  have hi (g h : t) (e : R (u g) (u h)) : g = h := by
    by_contra hne
    exact hn (.inr (mem_iUnion.mpr ⟨g, mem_iUnion.mpr ⟨h, hx, hne, e⟩⟩))
  have hu : Function.Injective u := by
    intro g h e
    exact hi g h (e ▸ eqv.refl _)
  have hs : (range u).Finite := finite_range _
  let w := Function.extend u f (fun _ ↦ (0, 0))
  refine ⟨hs.toFinset, w, ?_, ?_, fun c hc ↦ ⟨x, hx, fun e ↦ hn (.inl (.inl e)), ?_⟩⟩
  · intro z hz y hy e
    obtain ⟨g, rfl⟩ := hs.mem_toFinset.mp hz
    exact hn (.inl (.inr (mem_iUnion.mpr ⟨g, mem_biUnion hy ⟨hx, e⟩⟩)))
  · intro z hz y hy e _ _
    obtain ⟨g, rfl⟩ := hs.mem_toFinset.mp hz
    obtain ⟨h, rfl⟩ := hs.mem_toFinset.mp hy
    rw [hi g h e]
  exact fun g ↦ (hc _ (hs.mem_toFinset.mpr (mem_range_self g))).trans
    (hu.extend_apply f (fun _ ↦ (0, 0)) g)

private theorem fresh_pair_rel (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (x y : X) (d : Set X) (h : d.Finite) :
    ∃ a : G, (∀ b ∈ d, ¬ R (a • x) b) ∧ ∀ b ∈ d, ¬ R (a • y) b := by
  have avoid (s : Set X) (hs : s.Finite) : ∃ z : X, ∀ b ∈ s, ¬ R z b := by
    obtain ⟨z, hz, hn⟩ := hd.exists_notMem_finite (hs.biUnion fun b _ ↦ small b)
    exact ⟨z, fun b hb e ↦ hn (mem_biUnion hb ⟨hz, e⟩)⟩
  obtain ⟨z, hz⟩ := avoid d h
  choose b hb using fun u ↦ trans u z
  obtain ⟨v, hv⟩ := avoid _ (h.union (h.biUnion fun u _ ↦
    h.image (fun w ↦ (b u)⁻¹ • w)))
  obtain ⟨a, ha⟩ := trans y v
  by_cases h0 : ∀ u ∈ d, ¬ R (a • x) u
  · exact ⟨a, h0, fun t ht ↦ by rw [ha]; exact hv t (.inl ht)⟩
  push Not at h0
  obtain ⟨u, hu, hr⟩ := h0
  refine ⟨b u * a, ?_, ?_⟩
  · intro t ht he
    apply hz t ht
    have h1 := inv (b u) _ _ hr
    rw [hb] at h1
    rw [mul_smul] at he
    exact eqv.trans (eqv.symm h1) he
  · intro t ht he
    rw [mul_smul, ha] at he
    apply hv ((b u)⁻¹ • t) (.inr (mem_biUnion hu ⟨t, ht, rfl⟩))
    simpa using inv (b u)⁻¹ _ _ he

private theorem distinguish_rel (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    {x y : X} (hne : x ≠ y) :
    Fresh R (fun c ↦ ∃ a : G, (c (a • x)).1 = 0 ∧ (c (a • y)).1 ≠ 0 ∧
      (¬ R x y → (c (a • y)).1 = 1)) := by
  classical
  intro d h
  obtain ⟨a, hx, hy⟩ := fresh_pair_rel hd trans eqv inv small x y d h
  have he : a • x ≠ a • y := (MulAction.injective a).ne hne
  let w (v : X) : Color := if v = a • x then (0, 0) else if R x y then (2, 0) else (1, 0)
  have hw : w (a • x) = (0, 0) := by simp [w]
  have hw' : w (a • y) = (if R x y then (2, 0) else (1, 0)) := by simp [w, he.symm]
  have key (hr : R (a • x) (a • y)) : (w (a • y)).1 = 2 := by
    have hxy : R x y := by simpa using inv a⁻¹ _ _ hr
    simp [hw', hxy]
  refine ⟨{a • x, a • y}, w, ?_, ?_, fun c hc ↦ ⟨a, ?_⟩⟩
  · intro v hv
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv
    rcases hv with rfl | rfl
    · exact hx
    exact hy
  · intro v hv u hu hr h1 h2
    simp only [Finset.mem_insert, Finset.mem_singleton] at hv hu
    rcases hv with rfl | rfl <;> rcases hu with rfl | rfl
    · rfl
    · exact (h2 (key hr)).elim
    · exact (h1 (key (eqv.symm hr))).elim
    · rfl
  · rw [hc _ (Finset.mem_insert_self _ _), hc _ (by simp), hw, hw']
    by_cases hxy : R x y <;> simp [hxy]

/-- A colouring satisfying all local requests, including the separation tests
and every finite colour pattern on the transversal D. -/
public theorem paint_rel (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    [Countable G] [Countable X] {I : Type} [Countable I]
    (P : I → (X → Color) → Prop) (hP : ∀ i, Fresh R (P i)) (z : X) :
    ∃ c : X → Color, Rich G c D ∧ Distinguishes G R c ∧ Respects R c ∧
      c z = (2, 0) ∧ ∀ i, P i c := by
  classical
  let J := (Σ t : Finset G, ↥t → Color) × Finset X
  let K := {v : X × X // v.1 ≠ v.2}
  let : Nonempty (J ⊕ K ⊕ I) := ⟨.inl ⟨⟨∅, fun _ ↦ (0, 0)⟩, ∅⟩⟩
  let p (q : J) (c : X → Color) :=
    ∃ x ∈ D, x ∉ q.2 ∧ ∀ g : q.1.1, c (g.val • x) = q.1.2 g
  let k (q : K) (c : X → Color) := ∃ a : G,
    (c (a • q.val.1)).1 = 0 ∧ (c (a • q.val.2)).1 ≠ 0 ∧
      (¬ R q.val.1 q.val.2 → (c (a • q.val.2)).1 = 1)
  have h : ∀ i, Fresh R (Sum.elim p (Sum.elim k P) i) := by
    rintro (q | q | i)
    · exact patch_rel hd eqv inv small fin _ _ _
    · exact distinguish_rel hd trans eqv inv small q.property
    exact hP i
  obtain ⟨c, hz, hr, hc⟩ := simultaneous_rel eqv _ h z
  refine ⟨c, fun t f s hs ↦ ?_, fun x y e ↦ hc (.inr (.inl ⟨(x, y), e⟩)),
    hr, hz, fun i ↦ hc (.inr (.inr i))⟩
  obtain ⟨x, hx, hxs, he⟩ := hc (.inl ⟨⟨t, fun g ↦ f g.val⟩, hs.toFinset⟩)
  exact ⟨x, hx, fun hh ↦ hxs (hs.mem_toFinset.mpr hh), fun g hg ↦ he ⟨g, hg⟩⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
