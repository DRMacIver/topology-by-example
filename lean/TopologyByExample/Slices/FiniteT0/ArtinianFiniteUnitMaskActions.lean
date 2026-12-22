/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMaps
public import TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import all TopologyByExample.Slices.FiniteT0.ArtinianFiniteUnitMarkers
import all TopologyByExample.Theorems.ArtinianFiniteUnitFibreActions
import TopologyByExample.Theorems.ArtinianMarked

/-!
# Controlling the symmetries of a marked finite order

Use the sizes of the principal ideals and filters, both before and
after intersecting with the distinguished subset. If no signature
occurs more than twice, the group preserving the marks is abelian.
A marked point with a unique signature is fixed by this group.
Conversely, an explicit permutation may witness failure of the fixed
point property after thickening the unmarked points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Extended.Masks

open SmallModels

variable {c : Code}

/-- A mask designates the points with singleton fibres. -/
def marked (p : ℕ) (x : c.Space) : Bool := p.testBit x.val

/-- Sizes seen by a mark-preserving automorphism. -/
def signature (p : ℕ) (x : c.Space) : Bool × (ℕ × ℕ) × ℕ × ℕ :=
  (marked p x, degrees x,
    Fintype.card {y : c.Space // y ≤ x ∧ marked p y},
    Fintype.card {y : c.Space // x ≤ y ∧ marked p y})

/-- The fibre sizes for a choice of multiplicity at every unmarked point. -/
def multiplicity (p : ℕ) (a : Bool) (x : c.Space) : ℕ :=
  if marked p x then 1 else if a then 2 else 3

/-- The cardinal-valued function used by the fibre construction. -/
def size (p : ℕ) (a : Bool) (x : c.Space) : Cardinal.{0} := multiplicity p a x

variable {p : ℕ} {a : Bool}

theorem one (x : c.Space) : size p a x = 1 ↔ marked p x = true := by
  unfold size multiplicity
  cases marked p x <;> cases a <;> norm_num

theorem pair {x : c.Space} (hx : size p a x ≠ 1) : size p a x = 2 ↔ a = true := by
  have k := mt (one _).mpr hx
  unfold size multiplicity
  rw [ite_eq_right k]
  cases a <;> norm_num

theorem preserve {e : c.Space ≃ₜ c.Space} (he : ∀ x, size p a x = size p a (e x))
    (x : c.Space) : signature p x = signature p (e x) := by
  have keep (z : c.Space) : marked p z = true ↔ marked p (e z) = true := by
    rw [← one (a := a), ← one (a := a), he]
  have ho := preservesOrder_toEquiv e
  unfold signature
  refine Prod.ext (Bool.eq_iff_iff.mpr (keep x))
    (Prod.ext (Markers.sizes_apply ho x).symm (Prod.ext ?_ ?_))
  · exact Fintype.card_congr (e.toEquiv.subtypeEquiv (p := fun y ↦ y ≤ x ∧ marked p y)
      (q := fun y ↦ y ≤ e x ∧ marked p y) (fun y ↦ and_congr (ho y x).symm (keep y)))
  exact Fintype.card_congr (e.toEquiv.subtypeEquiv (p := fun y ↦ x ≤ y ∧ marked p y)
    (q := fun y ↦ e x ≤ y ∧ marked p y) (fun y ↦ and_congr (ho x y).symm (keep y)))

/-- This signature occurs only once. -/
def unique (p : ℕ) (x : c.Space) : Bool :=
  decide (∀ y, signature p x = signature p y → y = x)

/-- Only marks can have a partner with the same signature, and there
can be at most one such partner. -/
def pairs (c : Code) (p : ℕ) : Bool :=
  decide (∀ x y : c.Space, signature p x = signature p y → y ≠ x →
    marked p x ∧ ∀ z, signature p x = signature p z → z ≠ x → z = y)

theorem fixed (h : pairs c p = true) (e : c.Space ≃ₜ c.Space)
    (he : ∀ x, size p a x = size p a (e x)) (x : c.Space) (hx : size p a x ≠ 1) : e x = x := by
  by_contra k
  exact hx ((one _).mpr ((of_decide_eq_true h) x (e x) (preserve he x) k).1)

theorem commute (h : pairs c p = true) : IndiscreteFibres.Commute (size (c := c) p a) := by
  intro e d he hd
  apply Homeomorph.ext
  intro x
  change d (e x) = e (d x)
  have same (f g : c.Space ≃ₜ c.Space)
      (hf : ∀ z, size p a z = size p a (f z)) (hg : ∀ z, size p a z = size p a (g z))
      (hn : f x ≠ x) (hk : g x ≠ x) : g x = f x :=
    ((of_decide_eq_true h) x _ (preserve hf x) hn).2 _ (preserve hg x) hk
  have law (f : c.Space ≃ₜ c.Space)
      (hf : ∀ z, size p a z = size p a (f z)) (hn : f x ≠ x) :
      d (e x) = x ∨ d (e x) = f x :=
    or_iff_not_imp_left.mpr fun k ↦
      same f (e.trans d) hf (fun z ↦ (he z).trans (hd _)) hn k
  have rev (f : c.Space ≃ₜ c.Space)
      (hf : ∀ z, size p a z = size p a (f z)) (hn : f x ≠ x) :
      e (d x) = x ∨ e (d x) = f x :=
    or_iff_not_imp_left.mpr fun k ↦
      same f (d.trans e) hf (fun z ↦ (hd z).trans (he _)) hn k
  by_cases hn : e x = x
  · rw [hn]
    by_cases hk : d x = x
    · rw [hk, hn]
    exact ((rev d hd hk).resolve_left fun k ↦ hk (e.injective (k.trans hn.symm))).symm
  by_cases hk : d x = x
  · rw [hk]
    exact (law e he hn).resolve_left fun k ↦ hn (d.injective (k.trans hk.symm))
  exact ((law d hd hk).resolve_right fun k ↦ hn (d.injective k)).trans
    ((rev e he hn).resolve_right fun k ↦ hk (e.injective k)).symm

/-- A mark-preserving permutation moving every mark. -/
def moves (c : Code) (p : ℕ) (g : List ℕ) : Bool :=
  c.isMapList g && c.monotoneList g && c.reflectsList g &&
    decide (∀ x : c.Space, (p.testBit (g.getD x.val 0) = marked p x) ∧
      (marked p x → g.getD x.val 0 ≠ x.val))

/-- One of two certificates, according to the requested fixed-point sign. -/
def motion (c : Code) (p : ℕ) (g : List ℕ) (f : Bool) : Bool :=
  if f then decide (∃ x : c.Space, marked p x ∧ unique p x) else moves c p g

variable {Y : Type} [TopologicalSpace Y] {q : Y → c.Space} {g : List ℕ} {f t : Bool}
  (h : IndiscreteFibres (size p a) q)

include h

theorem fixed_point (ht : motion c p g f = true) :
    HomeomorphismFixedPointProperty Y ↔ f = true := by
  rw [h.hfpp_iff]
  cases f with
  | true =>
    obtain ⟨x, hx, hx'⟩ := of_decide_eq_true ht
    refine iff_of_true ?_ rfl
    exact fun e he ↦ ⟨x, (of_decide_eq_true hx') _ (preserve he x), (one _).mpr hx⟩
  | false =>
    simp only [motion, Bool.false_eq_true, ↓reduceIte, moves, Bool.and_eq_true,
      decide_eq_true_eq] at ht
    obtain ⟨⟨⟨hm, hn⟩, hr⟩, hk⟩ := ht
    obtain ⟨e, he, hv⟩ := Code.exists_perm_of_lists hm hn hr
    have hs (x : c.Space) : size p a x = size p a (e x) := by
      unfold size multiplicity marked
      rw [hv, (hk x).1]
      rfl
    refine iff_of_false ?_ Bool.false_ne_true
    intro k
    obtain ⟨x, hx, hd⟩ := k (toHomeomorph e he) hs
    exact (hk x).2 ((one _).mp hd) ((hv x).symm.trans (congrArg Code.Space.val hx))

theorem abelian (hp : ∃ x : c.Space, marked p x = false) (ha : a = true → pairs c p = true) :
    AbelianHomeomorphismGroup Y ↔ a = true := by
  rw [h.abelian_iff]
  obtain ⟨x, hx⟩ := hp
  have hm : size p a x ≠ 1 := mt (one _).mp (by simp [hx])
  exact ⟨fun k ↦ (pair hm).mp (k.2 x hm).1, fun k ↦ ⟨commute (ha k),
    fun z hz ↦ ⟨(pair hz).mpr k, fun e he ↦ fixed (ha k) e he z hz⟩⟩⟩

/-- A point with trivial stabilizer is forced by one exceptional pair
and distinct signatures. In the opposite direction we use either two
nonsingletons, a larger fibre or a permutation moving all the marks. -/
def stabilizerCheck (c : Code) (p : ℕ) (a f t : Bool) : Bool :=
  if t then
    !a || decide (∃ x y : c.Space, x ≠ y ∧ marked p x = false ∧ marked p y = false) ||
      (!f && decide (∃ x : c.Space, marked p x))
  else
    a && decide (∀ x : c.Space, unique p x = true) &&
      decide (∀ x y : c.Space, marked p x = false → marked p y = false → x = y)

theorem stabilizers (hp : ∃ x : c.Space, marked p x = false)
    (hs : stabilizerCheck c p a f t = true) (hf : HomeomorphismFixedPointProperty Y ↔ f = true)
    (hn : ¬ T0Space Y) :
    (∀ y : Y, ∃ e : Y ≃ₜ Y, e y = y ∧ e ≠ Homeomorph.refl Y) ↔ t = true := by
  obtain ⟨x, hx⟩ := hp
  have hm : size p a x ≠ 1 := mt (one _).mp (by simp [hx])
  cases t with
  | false =>
    simp only [stabilizerCheck, Bool.false_eq_true, ↓reduceIte, Bool.and_eq_true,
      decide_eq_true_eq] at hs
    refine iff_of_false ?_ Bool.false_ne_true
    refine (h.trivial_stabilizer_iff hn).mpr
      ⟨?_, x, (pair hm).mpr hs.1.1, fun z hz ↦ (one _).mpr ?_⟩
    · intro e he
      exact Homeomorph.ext fun z ↦ (of_decide_eq_true (hs.1.2 z)) _ (preserve he z)
    exact Bool.eq_true_of_not_eq_false (fun k ↦ hz (hs.2 z x k hx))
  | true =>
    simp only [stabilizerCheck, ↓reduceIte, Bool.or_eq_true, Bool.and_eq_true,
      Bool.not_eq_true', decide_eq_true_eq] at hs
    refine iff_of_true ?_ rfl
    by_contra k
    obtain ⟨hr, z, hz, hu⟩ := (h.trivial_stabilizer_iff hn).mp k
    have h₁ (u : c.Space) (k : marked p u = false) : u = z := by
      by_contra l
      exact Bool.false_ne_true (k.symm.trans ((one _).mp (hu u l)))
    have he := h₁ x hx
    rcases hs with (na | ⟨u, v, l, i, j⟩) | ⟨nf, u, wu⟩
    · exact Bool.false_ne_true (na.symm.trans ((pair hm).mp (he.symm ▸ hz)))
    · exact l ((h₁ u i).trans (h₁ v j).symm)
    exact Bool.false_ne_true (nf.symm.trans (hf.mp (h.hfpp_iff.mpr fun e he ↦
      ⟨u, DFunLike.congr_fun (hr e he) u, (one _).mpr wu⟩)))

end TopologyByExample.FinitePoset.Extended.Masks
