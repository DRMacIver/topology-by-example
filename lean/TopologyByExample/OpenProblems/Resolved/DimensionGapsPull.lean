/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.DimensionGapsFlat
import Mathlib.Tactic

/-!
# Pullbacks of connected graph epimorphisms

Guarded assignments survive pullback. Keep track of the factorization of
both projections, a prescribed vertex and joint injectivity.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {A B C D : Graph}

/-- Amalgamation over any chosen compatible pair. The projection opposite
a map retains its factorization type. -/
def Joint (f : GraphEpi B A) (g : GraphEpi C A) (i j : Shape) : Prop :=
  ∀ x y, f x = g y → ∃ (D : Graph) (p : GraphEpi D B) (q : GraphEpi D C),
    Has p j ∧ Has q i ∧ (∀ z, f (p z) = g (q z)) ∧
    (∀ z w, p z = p w → q z = q w → z = w) ∧ ∃ z, p z = x ∧ q z = y

/-- Exchange the two factors. -/
theorem Joint.symm {f : GraphEpi B A} {g : GraphEpi C A} {i j} (h : Joint f g i j) :
    Joint g f j i := by
  intro y x e
  obtain ⟨D, p, q, hp, hq, he, hi, z, hz, hw⟩ := h _ _ e.symm
  exact ⟨D, q, p, hq, hp, fun z ↦ (he z).symm, fun a b h k ↦ hi a b k h, z, hw, hz⟩

private theorem pull {f : CEpi B A} (hf : Relative f) (g : GraphEpi C A)
    (p : GraphEpi D B) (q : GraphEpi D C)
    (comm : ∀ z, f (p z) = g (q z))
    (inj : ∀ z w, p z = p w → q z = q w → z = w)
    (onto : ∀ x y, f x = g y → ∃ z, p z = x ∧ q z = y)
    (edge : ∀ z w, B.adj (p z) (p w) → C.adj (q z) (q w) → D.adj z w) :
    Has q .connected := by
  have conn (y : C.V) (P : D.V → Prop)
      (e : ∀ z w, q z = y → q w = y → D.adj z w → (P z ↔ P w)) :
      ∀ z w, q z = y → q w = y → (P z ↔ P w) := by
    let T x := ∃ z, p z = x ∧ q z = y ∧ P z
    have eq (z) (hz : q z = y) : T (p z) ↔ P z :=
      ⟨fun ⟨w, h, k, hw⟩ ↦ inj w z h (k.trans hz.symm) ▸ hw, fun h ↦ ⟨z, rfl, hz, h⟩⟩
    have step (x x') (h : f x = g y) (h' : f x' = g y) (a : B.adj x x') :
        T x ↔ T x' := by
      obtain ⟨u, rfl, hu⟩ := onto x y h
      obtain ⟨v, rfl, hv⟩ := onto x' y h'
      exact (eq u hu).trans ((e u v hu hv
        (edge u v a (by rw [hu, hv]; exact C.refl _))).trans (eq v hv).symm)
    intro z w hz hw
    exact (eq z hz).symm.trans ((f.fibers (g y) T step _ _
      (by rw [comm, hz]) (by rw [comm, hw])).trans (eq w hw))
  let t : CEpi D C := ⟨q.f, q.onto, q.hom, q.lift, conn⟩
  suffices Relative t from Has.con t this
  intro l hl a r hr ha
  let u (z : Q) (x : B.V) := ∃ w, a z w ∧ p w = x
  have guard : Guard (A := B) (B := A) f (g ∘ l) u r := by
    rintro z _ ⟨w, hw, rfl⟩ z' he
    obtain ⟨e, h⟩ := ha z w hw z' he
    refine ⟨(congrArg g.f e).trans (comm _).symm, ?_⟩
    rintro _ ⟨v, hv, rfl⟩
    exact congrArg p.f (h v hv)
  obtain ⟨δ, hδ, h⟩ := hl
  have fine : Fine A (g ∘ l) := ⟨δ, hδ, fun z w e ↦ g.hom (h z w e)⟩
  obtain ⟨k, ⟨d, hd, hk⟩, ek, fix⟩ := hf _ fine _ _ hr guard
  choose pair hp hq using onto
  let v z := pair (k z) (l z) (ek z)
  have e₁ z : p (v z) = k z := hp _ _ _
  have e₂ z : q (v z) = l z := hq _ _ _
  refine ⟨v, ⟨_, lt_min hd hδ, fun z w e ↦ edge _ _ ?_ ?_⟩, e₂, fun z x hx ↦ ?_⟩
  · rw [e₁, e₁]; exact hk _ _ (lt_min_iff.mp e).1
  · rw [e₂, e₂]; exact h _ _ (lt_min_iff.mp e).2
  · exact inj _ _ ((e₁ z).trans (fix z (p x) ⟨x, hx, rfl⟩))
      ((e₂ z).trans (ha z x hx z (by simpa using hr)).1)

/-- Amalgamate two relative connected epimorphisms. -/
theorem joint_con {f : CEpi B A} {g : CEpi C A} (hf : Relative f) (hg : Relative g) :
    Joint f.toGraphEpi g.toGraphEpi .connected .connected := by
  let S : Span B C := {
    R := fun x y ↦ f x = g y
    left := fun x y h ↦ by
      obtain ⟨i, j, hi, hj, e⟩ := g.lift _ _ (f.hom h)
      exact ⟨i, j, hi.symm, hj.symm, e⟩
    right := fun _ _ h ↦ f.lift _ _ (g.hom h)
    row := fun x P e y z hy hz ↦ g.fibers (f x) P
      (fun i j hi hj ↦ e i j hi.symm hj.symm) y z hy.symm hz.symm
    col := fun y ↦ f.fibers (g y) }
  let p := S.p.toGraphEpi
  let q := S.q.toGraphEpi
  have eq (z) : f (p z) = g (q z) := S.mem z
  have inj (z w) (h : p z = p w) (k : q z = q w) : z = w := Subtype.ext (Prod.ext h k)
  have onto (x y) (h : f x = g y) : ∃ z, p z = x ∧ q z = y := ⟨⟨(x,y), h⟩, rfl, rfl⟩
  exact fun x y e ↦ ⟨S.graph, p, q,
    pull hg f.toGraphEpi q p (fun z ↦ (eq z).symm) (fun _ _ h k ↦ inj _ _ k h)
      (fun x y he ↦ ⟨⟨(y,x), he.symm⟩, rfl, rfl⟩) (fun _ _ h k ↦ ⟨k,h⟩),
    pull hf g.toGraphEpi p q eq inj onto (fun _ _ h k ↦ ⟨h,k⟩), eq, inj, onto x y e⟩

/-- Amalgamate a relative connected epimorphism and a flat cover. -/
theorem joint_mixed {f : CEpi B A} {C : Cover A} (hf : Relative f) (hc : Flat C) :
    Joint f.toGraphEpi (proj C) .connected .covering := by
  let U := C.pullback f
  let p := proj U
  let q := Cover.Map.epi f (C.pullMap f)
  have hu : Flat U := by
    intro x y z h k e
    refine ⟨e, hc _ _ _ h.2 k.2 ?_⟩
    rw [← x.property, ← z.property]
    exact f.hom e
  have eq (z) : f (p z) = C (q z) := z.property
  have inj (z w) (h : p z = p w) (k : q z = q w) : z = w := Subtype.ext (Prod.ext h k)
  have onto (x y) (h : f x = C y) : ∃ z, p z = x ∧ q z = y := ⟨⟨(x,y), h⟩, rfl, rfl⟩
  exact fun x y e ↦ ⟨U.E, p, q, Has.cov U hu, pull hf (proj C) p q eq inj onto
    (fun _ _ h k ↦ ⟨h, k⟩), eq, inj, onto x y e⟩

end TopologyByExample.OpenProblems.Resolved.SquareTower
