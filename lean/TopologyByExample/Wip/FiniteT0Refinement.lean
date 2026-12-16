/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Strict refinement of direct products of connected orders

Given an isomorphism from `A × B` to `C × D`, transport the operation taking the first
coordinate of one argument and the second coordinate of another. Opposite edges of an
order rectangle have the same constant coordinates, by the join and meet of the two
middle corners. Hence the transported operation acts separately on `A` and `B`. Splitting
each of these operations gives a common refinement in which the isomorphism is the
interchange of the two middle factors.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Refinement

variable {A B C D : Type*} [PartialOrder A] [PartialOrder B] [PartialOrder C] [PartialOrder D]

/-- A predicate constant along comparable pairs is constant throughout the order. -/
def ZigzagConnected (A : Type*) [PartialOrder A] : Prop :=
  ∀ p : A → Prop, (∀ x y, x ≤ y → (p x ↔ p y)) → ∀ x y, p x → p y

/-- Connectedness in the topology of upper sets gives connectedness by zigzags. -/
theorem zigzagConnected_of_preconnected (A : Type*) [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [PreconnectedSpace A] : ZigzagConnected A := by
  intro p hp x y hx
  have h : IsClopen {a | p a} := by
    constructor
    · apply isOpen_compl_iff.mp
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
        fun a b hab ha hb ↦ ha ((hp a b hab).mpr hb)
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun a b hab ↦ (hp a b hab).mp
  exact Set.eq_univ_iff_forall.mp (h.eq_univ ⟨x, hx⟩) y

/-- The two parallel edges have simultaneously constant first coordinate. -/
theorem parallel (g : C × D ≃o A × B) {c c' : C} {d d' : D}
    (hc : c ≤ c') (hd : d ≤ d') :
    (g (c, d)).1 = (g (c', d)).1 ↔ (g (c, d')).1 = (g (c', d')).1 := by
  have h₁ := g.monotone (show (c, d) ≤ (c', d) from ⟨hc, le_rfl⟩)
  have h₂ := g.monotone (show (c, d) ≤ (c, d') from ⟨le_rfl, hd⟩)
  have h₃ := g.monotone (show (c', d) ≤ (c', d') from ⟨le_rfl, hd⟩)
  have h₄ := g.monotone (show (c, d') ≤ (c', d') from ⟨hc, le_rfl⟩)
  constructor
  · intro h
    let z := ((g (c, d')).1, (g (c', d')).2)
    have l := (g.le_symm_apply).mpr (show g (c', d) ≤ z from ⟨h.ge.trans h₂.1, h₃.2⟩)
    have r := (g.le_symm_apply).mpr (show g (c, d') ≤ z from ⟨le_rfl, h₄.2⟩)
    exact le_antisymm h₄.1 ((g.le_symm_apply).mp
      (show (c', d') ≤ g.symm z from ⟨l.1, r.2⟩)).1
  · intro h
    let z := ((g (c', d)).1, (g (c, d)).2)
    have l := (g.symm_apply_le).mpr (show z ≤ g (c', d) from ⟨le_rfl, h₁.2⟩)
    have r := (g.symm_apply_le).mpr (show z ≤ g (c, d') from ⟨h₃.1.trans h.ge, h₂.2⟩)
    exact le_antisymm h₁.1 ((g.symm_apply_le).mp
      (show g.symm z ≤ (c, d) from ⟨r.1, l.2⟩)).1

private def mix (e : A × B ≃o C × D) (x y : A × B) :=
  e.symm ((e x).1, (e y).2)

private theorem mix_left_local (e : A × B ≃o C × D) (hb : ZigzagConnected B)
    (a : A) (b b' : B) (y : A × B)
    (hd : ∀ p : D → Prop, (∀ x y, x ≤ y → (p x ↔ p y)) → ∀ u, p (e (a, u)).2 → p (e y).2) :
    (mix e (a, b) y).1 = (mix e (a, b') y).1 := by
  have step (u v : B) (huv : u ≤ v) : (mix e (a, u) y).1 = (mix e (a, v) y).1 := by
    have h := e.monotone (show (a, u) ≤ (a, v) from ⟨le_rfl, huv⟩)
    apply hd (fun d ↦ (e.symm ((e (a, u)).1, d)).1 = (e.symm ((e (a, v)).1, d)).1)
      (fun _ _ h' ↦ parallel e.symm h.1 h') u
    have l := e.symm.monotone (show e (a, u) ≤ ((e (a, v)).1, (e (a, u)).2)
      from ⟨h.1, le_rfl⟩)
    have r := e.symm.monotone (show ((e (a, v)).1, (e (a, u)).2) ≤ e (a, v)
      from ⟨le_rfl, h.2⟩)
    rw [e.symm_apply_apply] at l r
    simp only [Prod.mk.eta, e.symm_apply_apply]
    exact le_antisymm l.1 r.1
  exact hb (fun u ↦ (mix e (a, b) y).1 = (mix e (a, u) y).1)
    (fun u v h ↦ by rw [step u v h]) b b' rfl

/-- The image of a connected slice is closed under taking cross corners, even when
the rest of the product is disconnected. -/
theorem slice_closed (e : A × B ≃o C × D) (ha : ZigzagConnected A) (b : B) (x y : A) :
    (e.symm ((e (x, b)).1, (e (y, b)).2)).2 = b := by
  have h := mix_left_local (OrderIso.prodComm.trans e) ha b x y (b, y)
    (fun p hp u ↦ ha (fun t ↦ p (e (t, b)).2)
      (fun s t hst ↦ hp _ _ (e.monotone (show (s, b) ≤ (t, b) from ⟨hst, le_rfl⟩)).2) u y)
  change (mix e (x, b) (y, b)).2 = (mix e (y, b) (y, b)).2 at h
  simpa only [mix, Prod.mk.eta, e.symm_apply_apply] using h

private theorem mix_left (e : A × B ≃o C × D) (hb : ZigzagConnected B)
    (hd : ZigzagConnected D) (a : A) (b b' : B) (y : A × B) :
    (mix e (a, b) y).1 = (mix e (a, b') y).1 :=
  mix_left_local e hb a b b' y (fun p hp _ ↦ hd p hp _ _)

private theorem mix_fst (e : A × B ≃o C × D) (hb : ZigzagConnected B)
    (hc : ZigzagConnected C) (hd : ZigzagConnected D) (b : B) (x y : A × B) :
    (mix e x y).1 = (mix e (x.1, b) (y.1, b)).1 :=
  (mix_left e hb hd x.1 x.2 b y).trans
    (mix_left (e.trans OrderIso.prodComm) hb hc y.1 y.2 b (x.1, b))

private theorem split (m : A → A → A)
    (hm : ∀ {x y z w}, x ≤ z → y ≤ w → m x y ≤ m z w)
    (hi : ∀ x, m x x = x) (hr : ∀ x y z w, m (m x y) (m z w) = m x w) (a : A) :
    ∃ U V : Set A, ∃ f : A ≃o U × V, ∀ x y, f (m x y) = ((f x).1, (f y).2) := by
  let U := Set.range fun x ↦ m x a
  let V := Set.range fun x ↦ m a x
  have inv (x : A) : m (m x a) (m a x) = x := (hr _ _ _ _).trans (hi _)
  have left (x y : A) : m (m x y) a = m x a := by
    simpa only [hi] using hr x y a a
  have right (x y : A) : m a (m x y) = m a y := by
    simpa only [hi] using hr a a x y
  let f : A ≃o U × V :=
    { toFun := fun x ↦ (⟨m x a, x, rfl⟩, ⟨m a x, x, rfl⟩)
      invFun := fun p ↦ m p.1 p.2
      left_inv := inv
      right_inv := by
        rintro ⟨⟨_, x, rfl⟩, ⟨_, y, rfl⟩⟩
        exact Prod.ext (Subtype.ext (by change m (m (m x a) (m a y)) a = _; rw [hr, left]))
          (Subtype.ext (by change m a (m (m x a) (m a y)) = _; rw [hr, right]))
      map_rel_iff' := by
        intro x y
        constructor
        · intro h
          exact (inv x).ge.trans ((hm h.1 h.2).trans (inv y).le)
        · exact fun h ↦ ⟨hm h le_rfl, hm le_rfl h⟩ }
  exact ⟨U, V, f, fun x y ↦ Prod.ext (Subtype.ext (left x y)) (Subtype.ext (right x y))⟩

private theorem row (e : A × B ≃o C × D) (hb : ZigzagConnected B)
    (hc : ZigzagConnected C) (hd : ZigzagConnected D) (a : A) (b : B) :
    ∃ U V : Set A, ∃ f : A ≃o U × V, ∀ x y, f (mix e x y).1 = ((f x.1).1, (f y.1).2) := by
  let m := fun u v ↦ (mix e (u, b) (v, b)).1
  have hm : ∀ {x y z w}, x ≤ z → y ≤ w → m x y ≤ m z w := by
    intro x y z w h k
    exact (e.symm.monotone (show ((e (x, b)).1, (e (y, b)).2) ≤ ((e (z, b)).1, (e (w, b)).2)
      from ⟨(e.monotone (show (x, b) ≤ (z, b) from ⟨h, le_rfl⟩)).1,
        (e.monotone (show (y, b) ≤ (w, b) from ⟨k, le_rfl⟩)).2⟩)).1
  have hi (x) : m x x = x := by simp [m, mix]
  have hr (x y z w) : m (m x y) (m z w) = m x w := by
    refine (mix_fst e hb hc hd b (mix e (x, b) (y, b)) (mix e (z, b) (w, b))).symm.trans ?_
    simp [m, mix]
  obtain ⟨U, V, f, hf⟩ := split m hm hi hr a
  exact ⟨U, V, f, fun x y ↦ (congrArg f (mix_fst e hb hc hd b x y)).trans (hf _ _)⟩

private theorem column (g : A × B ≃o C × D)
    (hg : ∀ x y : A × B, g (x.1, y.2) = ((g x).1, (g y).2)) (a : A) (b : B) :
    ∃ f : A ≃o C, ∀ x : A × B, f x.1 = (g x).1 := by
  let f := fun x ↦ (g (x, b)).1
  have hf (x : A × B) : f x.1 = (g x).1 := by
    have h := congrArg Prod.fst (hg x (x.1, b))
    exact h
  have h (x y) : f x ≤ f y ↔ x ≤ y := by
    constructor
    · intro hxy
      have eq := congrArg Prod.snd (hg (x, b) (y, b))
      exact ((g.le_iff_le).mp (show g (x, b) ≤ g (y, b) from ⟨hxy, eq.le⟩)).1
    · exact fun hxy ↦ (g.monotone (show (x, b) ≤ (y, b) from ⟨hxy, le_rfl⟩)).1
  have bij : Function.Bijective f := by
    constructor
    · exact fun x y e ↦ le_antisymm ((h x y).mp e.le) ((h y x).mp e.ge)
    · intro c
      let d := (g (a, b)).2
      obtain ⟨x, hx⟩ := g.surjective (c, d)
      exact ⟨x.1, (hf x).trans (congrArg Prod.fst hx)⟩
  exact ⟨⟨Equiv.ofBijective f bij, h _ _⟩, hf⟩

private def transpose : (A × B) × (C × D) ≃o (A × C) × (B × D) where
  toFun p := ((p.1.1, p.2.1), (p.1.2, p.2.2))
  invFun p := ((p.1.1, p.2.1), (p.1.2, p.2.2))
  left_inv _ := rfl
  right_inv _ := rfl
  map_rel_iff' := ⟨fun h ↦ ⟨⟨h.1.1, h.2.1⟩, ⟨h.1.2, h.2.2⟩⟩,
    fun h ↦ ⟨⟨h.1.1, h.2.1⟩, ⟨h.1.2, h.2.2⟩⟩⟩

/-- Binary strict refinement. Both source factors split into rows of a common array,
both target factors into columns, and the given isomorphism reads the array by columns. -/
theorem strictRefinement [Nonempty A] [Nonempty B] (e : A × B ≃o C × D)
    (ha : ZigzagConnected A) (hb : ZigzagConnected B)
    (hc : ZigzagConnected C) (hd : ZigzagConnected D) :
    ∃ (U V : Set A) (W Z : Set B) (f : A ≃o U × V) (g : B ≃o W × Z)
      (h : C ≃o U × W) (k : D ≃o V × Z), ∀ a b,
      h (e (a, b)).1 = ((f a).1, (g b).1) ∧ k (e (a, b)).2 = ((f a).2, (g b).2) := by
  obtain ⟨a⟩ : Nonempty A := inferInstance
  obtain ⟨b⟩ : Nonempty B := inferInstance
  obtain ⟨U, V, f, hf⟩ := row e hb hc hd a b
  obtain ⟨W, Z, g, hg⟩ := row (OrderIso.prodComm.trans e) ha hc hd b a
  let l := e.symm.trans ((f.prodCongr g).trans transpose)
  have hl (x y : C × D) : l (x.1, y.2) = ((l x).1, (l y).2) := by
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    have h := hg x.swap y.swap
    change g (mix e x y).2 = ((g x.2).1, (g y.2).2) at h
    change (((f (mix e x y).1).1, (g (mix e x y).2).1),
      ((f (mix e x y).1).2, (g (mix e x y).2).2)) =
      (((f (e.symm (e x)).1).1, (g (e.symm (e x)).2).1),
      ((f (e.symm (e y)).1).2, (g (e.symm (e y)).2).2))
    rw [hf, h, e.symm_apply_apply, e.symm_apply_apply]
  obtain ⟨h, hh⟩ := column l hl (e (a, b)).1 (e (a, b)).2
  let r := (OrderIso.prodComm.trans l).trans OrderIso.prodComm
  have hr (x y : D × C) : r (x.1, y.2) = ((r x).1, (r y).2) := by
    have t := congrArg Prod.swap (hl y.swap x.swap)
    exact t
  obtain ⟨k, hk⟩ := column r hr (e (a, b)).2 (e (a, b)).1
  refine ⟨U, V, W, Z, f, g, h, k, fun u v ↦ ?_⟩
  have t := hk (e (u, v)).swap
  change k (e (u, v)).2 = (l (e (u, v))).2 at t
  rw [hh, t]
  change ((f (e.symm (e (u, v))).1).1, (g (e.symm (e (u, v))).2).1) = _ ∧
    ((f (e.symm (e (u, v))).1).2, (g (e.symm (e (u, v))).2).2) = _
  rw [e.symm_apply_apply]
  exact ⟨rfl, rfl⟩

universe u

/-- Every binary product representation has a factor of size at most one. -/
def Indecomposable (X : Type u) [PartialOrder X] : Prop :=
  ∀ {U V : Type u} [PartialOrder U] [PartialOrder V], (X ≃o U × V) →
    Subsingleton U ∨ Subsingleton V

private theorem aligned {U V W Z : Type*} [PartialOrder U] [PartialOrder V]
    [PartialOrder W] [PartialOrder Z] [Nonempty A] [Nonempty B]
    (e : A × B ≃o C × D) (f : A ≃o U × V) (g : B ≃o W × Z)
    (h : C ≃o U × W) (k : D ≃o V × Z)
    (he : ∀ a b, h (e (a, b)).1 = ((f a).1, (g b).1) ∧
      k (e (a, b)).2 = ((f a).2, (g b).2)) [Subsingleton V] [Subsingleton W] :
    ∃ (i : A ≃o C) (j : B ≃o D), ∀ a b, e (a, b) = (i a, j b) := by
  obtain ⟨a⟩ : Nonempty A := inferInstance
  obtain ⟨b⟩ : Nonempty B := inferInstance
  let : Unique V := ⟨⟨(f a).2⟩, fun _ ↦ Subsingleton.elim _ _⟩
  let : Unique W := ⟨⟨(g b).1⟩, fun _ ↦ Subsingleton.elim _ _⟩
  let i := f.trans (OrderIso.prodUnique U V)
  let j := g.trans (OrderIso.uniqueProd Z W)
  let l := h.trans (OrderIso.prodUnique U W)
  let r := k.trans (OrderIso.uniqueProd Z V)
  refine ⟨i.trans l.symm, j.trans r.symm, fun x y ↦ Prod.ext ?_ ?_⟩
  · apply l.injective
    change l (e (x, y)).1 = l (l.symm (i x))
    rw [l.apply_symm_apply]
    have t := congrArg Prod.fst (he x y).1
    exact t
  · apply r.injective
    change r (e (x, y)).2 = r (r.symm (j y))
    rw [r.apply_symm_apply]
    have t := congrArg Prod.snd (he x y).2
    exact t

variable {X Y S T : Type u} [PartialOrder X] [PartialOrder Y] [PartialOrder S] [PartialOrder T]

/-- An indecomposable factor either matches the first indecomposable target factor
or occurs as a direct factor of the second target. -/
theorem split_or_factor [Nontrivial X] [Nonempty Y] (e : X × Y ≃o S × T)
    (hx : ZigzagConnected X) (hy : ZigzagConnected Y)
    (hs : ZigzagConnected S) (ht : ZigzagConnected T)
    (ix : Indecomposable X) (is : Indecomposable S) :
    (∃ (i : X ≃o S) (j : Y ≃o T), ∀ x y, e (x, y) = (i x, j y)) ∨
      ∃ Z : Set Y, Nonempty (T ≃o X × Z) := by
  obtain ⟨U, V, W, Z, f, g, h, k, he⟩ := strictRefinement e hx hy hs ht
  by_cases hu : Subsingleton U
  · obtain ⟨x⟩ : Nonempty X := inferInstance
    let : Unique U := ⟨⟨(f x).1⟩, fun _ ↦ Subsingleton.elim _ _⟩
    let i := f.trans (OrderIso.uniqueProd V U)
    exact Or.inr ⟨Z, ⟨k.trans (i.symm.prodCongr (OrderIso.refl Z))⟩⟩
  · have hv := (ix f).resolve_left hu
    have hw := (is h).resolve_left hu
    exact Or.inl (aligned e f g h k he)

/-- For indecomposable factors the given map acts coordinatewise, possibly after a swap.
Only the first source factor and the two target factors need be indecomposable. -/
theorem factorPermutation [Nontrivial X] [Nonempty Y] (e : X × Y ≃o S × T)
    (hx : ZigzagConnected X) (hy : ZigzagConnected Y)
    (hs : ZigzagConnected S) (ht : ZigzagConnected T)
    (ix : Indecomposable X) (is : Indecomposable S) (it : Indecomposable T) :
    (∃ (i : X ≃o S) (j : Y ≃o T), ∀ x y, e (x, y) = (i x, j y)) ∨
      ∃ (i : X ≃o T) (j : Y ≃o S), ∀ x y, e (x, y) = (j y, i x) := by
  obtain ⟨U, V, W, Z, f, g, h, k, he⟩ := strictRefinement e hx hy hs ht
  by_cases hu : Subsingleton U
  · have hv : ¬ Subsingleton V := by
      intro hv
      obtain ⟨x, y, hxy⟩ := exists_pair_ne X
      exact hxy (f.injective (Subsingleton.elim _ _))
    have hz := (it k).resolve_left hv
    obtain ⟨i, j, hij⟩ := aligned (e.trans OrderIso.prodComm) (f.trans OrderIso.prodComm)
      (g.trans OrderIso.prodComm) k h (fun x y ↦ ⟨(he x y).2, (he x y).1⟩)
    exact Or.inr ⟨i, j, fun x y ↦ congrArg Prod.swap (hij x y)⟩
  · have hv := (ix f).resolve_left hu
    have hw := (is h).resolve_left hu
    exact Or.inl (aligned e f g h k he)

private theorem rigid_factor [Nonempty Y] (r : OrderRigid Y) (k : Y ≃o X × T) :
    OrderRigid X := by
  intro p hp x
  obtain ⟨y⟩ : Nonempty Y := inferInstance
  let i : X ≃o X := ⟨p, hp _ _⟩
  let j := (k.trans (i.prodCongr (OrderIso.refl T))).trans k.symm
  let w := (x, (k y).2)
  have h := r j.toEquiv (fun _ _ ↦ j.le_iff_le) (k.symm w)
  change k.symm ((i.prodCongr (OrderIso.refl T)) (k (k.symm w))) = k.symm w at h
  rw [k.apply_symm_apply] at h
  have eq := congrArg Prod.fst (k.symm.injective h)
  exact eq

/-- Automorphisms split off a rigid connected factor in the presence of a nonrigid
indecomposable connected factor. No semiregularity hypothesis is needed. -/
theorem rigidProduct [Nonempty Y] (hx : ZigzagConnected X) (hy : ZigzagConnected Y)
    (ix : Indecomposable X) (nx : ¬ OrderRigid X) (ry : OrderRigid Y)
    (e : X × Y ≃o X × Y) : ∃ i : X ≃o X, ∀ x y, e (x, y) = (i x, y) := by
  have : Nontrivial X := by
    by_contra! h
    exact nx fun _ _ _ ↦ Subsingleton.elim _ _
  rcases split_or_factor e hx hy hx hy ix ix with ⟨i, j, hij⟩ | ⟨Z, ⟨k⟩⟩
  · refine ⟨i, fun x y ↦ (hij x y).trans ?_⟩
    exact Prod.ext rfl (ry j.toEquiv (fun _ _ ↦ j.le_iff_le) y)
  · exact (nx (rigid_factor ry k)).elim

/-- A connected order with two distinct points having identical strict upper sets,
the first minimal, cannot split into two nontrivial factors. -/
theorem indecomposable_of_paired_minima (hx : ZigzagConnected X) (a b : X) (ma : IsMin a)
    (ne : a ≠ b) (same : ∀ x, a < x ↔ b < x) : Indecomposable X := by
  intro U V _ _ f
  have ma' : IsMin (f a) := by
    intro t ht
    obtain ⟨x, rfl⟩ := f.surjective t
    exact f.monotone (ma (f.le_iff_le.mp ht))
  have up (p) (hp : f a < p) : f b ≤ p := by
    obtain ⟨x, rfl⟩ := f.surjective p
    exact f.monotone (((same x).mp (f.lt_iff_lt.mp hp)).le)
  by_cases h : (f b).1 ≤ (f a).1
  · have n : ¬ (f b).2 ≤ (f a).2 := fun k ↦
      ne (f.injective (le_antisymm (ma' ⟨h, k⟩) ⟨h, k⟩))
    have fixed (x : X) : (f x).1 = (f a).1 := by
      apply hx (fun t ↦ (f t).1 = (f a).1) _ a x rfl
      intro s t hst
      have l := (f.monotone hst).1
      constructor
      · intro hs
        by_contra hn
        exact n (up ((f t).1, (f a).2) (lt_of_le_of_ne ⟨hs.ge.trans l, le_rfl⟩
          (fun e ↦ by have eq := congrArg Prod.fst e.symm; exact hn eq))).2
      · intro ht
        have k : ((f s).1, (f a).2) ≤ f a := ⟨l.trans ht.le, le_rfl⟩
        exact le_antisymm k.1 (ma' k).1
    left
    constructor
    intro x y
    obtain ⟨u, hu⟩ := f.surjective (x, (f a).2)
    obtain ⟨v, hv⟩ := f.surjective (y, (f a).2)
    simpa only [hu, hv] using (fixed u).trans (fixed v).symm
  · have fixed (x : X) : (f x).2 = (f a).2 := by
      apply hx (fun t ↦ (f t).2 = (f a).2) _ a x rfl
      intro s t hst
      have l := (f.monotone hst).2
      constructor
      · intro hs
        by_contra hn
        exact h (up ((f a).1, (f t).2) (lt_of_le_of_ne ⟨le_rfl, hs.ge.trans l⟩
          (fun e ↦ by have eq := congrArg Prod.snd e.symm; exact hn eq))).1
      · intro ht
        have k : ((f a).1, (f s).2) ≤ f a := ⟨le_rfl, l.trans ht.le⟩
        exact le_antisymm k.2 (ma' k).2
    right
    constructor
    intro x y
    obtain ⟨u, hu⟩ := f.surjective ((f a).1, x)
    obtain ⟨v, hv⟩ := f.surjective ((f a).1, y)
    simpa only [hu, hv] using (fixed u).trans (fixed v).symm

/-- For upper-set spaces the rigid product criterion applies directly to permutations. -/
theorem split_of_paired_minima [TopologicalSpace X] [Topology.IsUpperSet X]
    [PreconnectedSpace X] [TopologicalSpace Y] [Topology.IsUpperSet Y] [PreconnectedSpace Y]
    [Nonempty Y] (a b : X) (ma : IsMin a) (ne : a ≠ b) (same : ∀ x, a < x ↔ b < x)
    (nx : ¬ OrderRigid X) (ry : OrderRigid Y) (e : Equiv.Perm (X × Y)) (he : PreservesOrder e) :
    ∃ f : Equiv.Perm X, PreservesOrder f ∧ ∀ p : X × Y, e p = (f p.1, p.2) := by
  have hx := zigzagConnected_of_preconnected X
  have ix : Indecomposable X := indecomposable_of_paired_minima hx a b ma ne same
  obtain ⟨i, hi⟩ := rigidProduct hx (zigzagConnected_of_preconnected Y) ix nx ry ⟨e, he _ _⟩
  exact ⟨i.toEquiv, fun _ _ ↦ i.le_iff_le, fun p ↦ hi p.1 p.2⟩

end TopologyByExample.FinitePoset.Refinement
