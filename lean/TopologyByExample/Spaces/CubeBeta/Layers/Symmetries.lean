/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeBeta.Layers.Core
public import TopologyByExample.Spaces.CubeBeta.Layers.Structure

/-!
# Lifting symmetries of the coordinates

Permutation of coordinates, changes of the two values in individual
coordinates and integer translations induce homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CubeBeta.Layers

/-! ## Permutations of coordinates and of the two values in a coordinate

Permuting coordinates and simultaneously changing values at individual
coordinates acts on the partial assignments whenever it acts on the total
assignments and preserves the family of small domains.
-/

section

open Set Topology Function

open Piece

/-- A symmetry of the upper space and of the family of small domains. -/
structure Motion (P : Setup) where
  /-- Reindexing the coordinates. -/
  b : P.B ≃ P.B
  /-- Permuting the values in each coordinate. -/
  v : P.B → (ZMod 2 ≃ ZMod 2)
  /-- Action on the upper part. -/
  f : P.T ≃ P.T
  /-- Compatibility with the coordinate actions. -/
  act : ∀ (t : P.T) c, (f t).val (b c) = v c (t.val c)
  /-- Preservation of the small domains. -/
  small : ∀ D, b '' D ∈ P.d.family ↔ D ∈ P.d.family

namespace Motion

variable {P : Setup} (e : Motion P)

/-- The inverse coordinate transformation. -/
def symm : Motion P where
  b := e.b.symm
  v c := (e.v (e.b.symm c)).symm
  f := e.f.symm
  act t c := by
    apply (e.v (e.b.symm c)).injective
    rw [Equiv.apply_symm_apply, ← e.act, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  small D := by
    rw [← e.small (e.b.symm '' D), image_image]
    simp

open Classical in
/-- The transformed partial assignment. -/
def push (p : Piece P) : Piece P where
  dom := e.b '' p.dom
  val c := if e.b.symm c ∈ p.dom then e.v (e.b.symm c) (p.val (e.b.symm c)) else 0
  valid := p.valid.imp (e.small _).mpr fun h ↦ by simp [h]
  realized := by
    obtain ⟨t, ht⟩ := p.realized
    refine ⟨e.f t, ?_⟩
    rintro _ ⟨c, hc, rfl⟩
    simp [hc, e.act, ht hc]
  zero c hc := ite_eq_right fun h ↦ hc ⟨e.b.symm c, h, Equiv.apply_symm_apply _ _⟩

theorem mem (p : Piece P) {c : P.B} : e.b c ∈ (e.push p).dom ↔ c ∈ p.dom :=
  e.b.injective.mem_set_image

theorem value (p : Piece P) {c : P.B} (hc : c ∈ p.dom) :
    (e.push p).val (e.b c) = e.v c (p.val c) := by simp [push, hc]

theorem push_inverse (p : Piece P) : e.symm.push (e.push p) = p := by
  refine ext_of_eqOn ?_ ?_
  · change e.b.symm '' (e.b '' p.dom) = _
    rw [image_image]
    simp
  intro c hc
  obtain ⟨a, ha, rfl⟩ := hc
  rw [e.symm.value _ ha]
  obtain ⟨c, hc, rfl⟩ := ha
  simp [symm, e.value p hc]

theorem push_cut {t u : P.T} {D E : P.d.family} (hf : e.f t = u)
    (hb : e.b '' D.val = E.val) : e.push (cut t D) = cut u E := by
  subst u
  refine ext_of_eqOn hb ?_
  rintro _ ⟨c, hc, rfl⟩
  exact (e.value _ hc).trans <| (congrArg (e.v c) (cut_val t D hc)).trans <|
    (e.act t c).symm.trans (cut_val _ E (hb ▸ mem_image_of_mem _ hc)).symm

theorem push_full (t : P.T) : e.push (full t) = full (e.f t) := by
  refine ext_of_eqOn (show e.b '' Set.univ = Set.univ by simp) ?_
  rintro _ ⟨c, hc, rfl⟩
  exact (e.value _ hc).trans (e.act t c).symm

theorem mono {p q : Piece P} (hp : p ≤ q) : e.push p ≤ e.push q := by
  refine ⟨image_mono (dom_mono hp), ?_⟩
  rintro _ ⟨c, hc, rfl⟩
  rw [e.value p hc, e.value q (dom_mono hp hc), val_eq hp hc]

theorem clash {p q : Piece P} (h : p.Clash q) : (e.push p).Clash (e.push q) := by
  obtain ⟨c, hc, hc', hne⟩ := h
  refine ⟨e.b c, (e.mem _).mpr hc, (e.mem _).mpr hc', ?_⟩
  rw [e.value _ hc, e.value _ hc']
  exact (e.v c).injective.ne hne

/-- Pullback of a finite test in transformed coordinates. -/
def pull (F : Finset P.B) := F.map e.b.symm.toEmbedding

theorem pull_subset {F : Finset P.B} {p : Piece P} :
    (e.pull F : Set P.B) ⊆ p.dom ↔ (F : Set P.B) ⊆ (e.push p).dom := by
  constructor
  · intro h c hc
    exact ⟨e.b.symm c, h (Finset.mem_map_of_mem _ hc), Equiv.apply_symm_apply _ _⟩
  intro h c hc
  obtain ⟨a, ha, rfl⟩ := Finset.mem_map.mp hc
  obtain ⟨d, hd, rfl⟩ := h ha
  simpa using hd

theorem push_match {F : Finset P.B} {p q : Piece P} (h : p.Match q (e.pull F)) :
    (e.push p).Match (e.push q) F := by
  intro b hb
  refine ⟨e.pull_subset.mp h.left hb, e.pull_subset.mp h.right hb, ?_⟩
  obtain ⟨c, rfl⟩ := e.b.surjective b
  have hm : c ∈ e.pull F := Finset.mem_map.mpr
    ⟨e.b c, hb, Equiv.symm_apply_apply _ _⟩
  obtain ⟨hc, hc', he⟩ := h _ hm
  rw [e.value _ hc, e.value _ hc', he]

end Motion

end

/-! ## Lifting coordinate transformations to homeomorphisms

Combine a coordinate symmetry with a translation of the integer levels
and a permutation of the pair of leaf labels. The finite tests at each
point transport by the inverse permutation of coordinates.
-/

section

open Set Topology Function

open Piece Core Leaves

namespace Motion

variable {P : Setup} (e : Motion P) (k : ℤ) (σ : Bool ≃ Bool)

/-- Simultaneous action on every level and on the upper space. -/
def onCore : Core P → Core P
  | tip t => tip (e.f t)
  | node n p => node (n + k) (e.push p)

theorem piece_eq (x : Core P) : (e.onCore k x).piece = e.push x.piece := by
  cases x with
  | tip t => exact (e.push_full t).symm
  | node _ _ => rfl

theorem admit {t : P.T} {p : Piece P} {F : Finset P.B} (h : Admit p t (e.pull F)) :
    Admit (e.push p) (e.f t) F := by
  rcases h with hd | ⟨hs, hc | hd⟩
  · exact .inl (show e.b '' p.dom = Set.univ by simp [hd])
  · exact .inr ⟨hs, .inl (e.push_full t ▸ e.clash hc)⟩
  exact .inr ⟨hs, .inr (e.pull_subset.mp hd)⟩

theorem continuous_onCore : Continuous (e.onCore k) := by
  apply continuous_def.mpr
  intro U ho
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro n p hx
    obtain ⟨F, hf, h⟩ := (rules ho).hor (n + k) (e.push p) hx
    exact ⟨_, e.pull_subset.mpr hf, fun q hq hd ↦ h _ (e.mono hq) (e.pull_subset.mp hd)⟩
  · intro hs n p hx
    obtain ⟨F, hf, h⟩ := (rules ho).cross hs (n + k) (e.push p) hx
    refine ⟨_, e.pull_subset.mpr hf, fun y hy hm hc ↦ h (e.onCore k y) ?_ ?_ ?_⟩
    · cases y with
      | tip _ => trivial
      | node _ _ => exact add_lt_add_left hy k
    · rw [piece_eq]
      exact e.push_match hm
    rw [piece_eq]
    exact e.clash hc
  · intro hs n p hx t hp
    apply (rules ho).fiber hs (n + k) (e.push p) hx (e.f t)
    rw [← e.push_full]
    exact e.mono hp
  intro t hx
  obtain ⟨F, l, φ, ht, hn⟩ := (rules ho).top (e.f t) hx
  refine ⟨e.pull F, l - k, fun m ↦ e.pull (φ (m + k)), ?_, ?_⟩
  · intro u hu
    apply ht (e.f u)
    rw [← e.push_full, ← e.push_full]
    exact e.push_match hu
  intro m hm p hp ha
  apply hn (m + k) (by omega) (e.push p) _ (e.admit ha)
  rw [← e.push_full]
  exact e.push_match hp

theorem joint (r : joints P) : e.onCore k r.val ∈ joints P := by
  change (e.onCore k r.val).piece.dom ∈ P.d.family
  rw [piece_eq]
  exact (e.small _).mpr r.property

/-- The action including the leaf permutations. -/
def move : Space P → Space P
  | hub => hub
  | old x => old (e.onCore k x)
  | leaf r i => leaf ⟨_, e.joint k r⟩ (σ i)

theorem continuous_move : Continuous (e.move k σ) := by
  apply continuous_def.mpr
  intro U ho
  exact ⟨ho.1.preimage (e.continuous_onCore k), fun x h ↦ ho.2.1 (e.onCore k x) h,
    fun r h i ↦ ho.2.2 ⟨_, e.joint k r⟩ h (σ i)⟩

theorem onCore_inv (x : Core P) : e.symm.onCore (-k) (e.onCore k x) = x := by
  cases x with
  | tip t => exact congrArg tip (e.f.symm_apply_apply t)
  | node n p => simp [onCore, push_inverse]

theorem move_inv : LeftInverse (e.symm.move (-k) σ.symm) (e.move k σ) := by
  rintro (_ | x | ⟨r, i⟩)
  · rfl
  · exact congrArg old (e.onCore_inv k x)
  exact congrArg₂ leaf (Subtype.ext (e.onCore_inv k r.val)) (σ.symm_apply_apply i)

theorem symm_symm : e.symm.symm = e := by
  cases e
  simp [symm]

/-- A homeomorphism of the layered space. -/
def lift : Space P ≃ₜ Space P where
  toFun := e.move k σ
  invFun := e.symm.move (-k) σ.symm
  left_inv := e.move_inv k σ
  right_inv := by
    intro x
    simpa [symm_symm] using e.symm.move_inv (-k) σ.symm x
  continuous_toFun := e.continuous_move _ _
  continuous_invFun := e.symm.continuous_move _ _

end Motion

end

end TopologyByExample.CubeBeta.Layers
