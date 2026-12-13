/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Quotient

/-!
# Homeomorphisms from finite approximations

Coordinatewise compatibility up to a single edge yields a closed relation on
threads. A path of length three projects to one edge at any prescribed earlier
stage if the path starts sufficiently far up the tower. Consequently the
relation defines a function after passing to the adjacency quotient.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq

variable (S : GraphSeq)
    (ht : ∀ {x y z : S.Point}, S.Adj x y → S.Adj y z → S.Adj x z)

/-- Pointed homomorphisms at each stage, compatible up to adjacency. -/
structure Approx (x y : S.Point) where
  /-- The proposed image in each finite graph. -/
  f : ∀ n, S.Point → (S.obj n).V
  cont : ∀ n, Continuous (f n)
  pointed : ∀ n, f n x = y.val n
  hom : ∀ n a b, S.Adj a b → (S.obj n).adj (f n a) (f n b)
  compat : ∀ {i j} (h : i ≤ j) a, (S.obj i).adj (f i a) (S.π h (f j a))

include ht in
theorem project_three (n : ℕ) :
    ∃ m, ∃ h : n ≤ m, ∀ a b c d, (S.obj m).adj a b → (S.obj m).adj b c →
      (S.obj m).adj c d → (S.obj n).adj (S.π h a) (S.π h d) := by
  let X := (S.Point × S.Point) × (S.Point × S.Point)
  let E (i : ℕ) := {p : S.Point × S.Point | (S.obj i).adj (p.1.val i) (p.2.val i)}
  have hd (i : ℕ) : E (i + 1) ⊆ E i := by
    rintro ⟨a,b⟩ e
    have h' := (S.π (Nat.le_succ i)).hom (x := a.val _) (y := b.val _) e
    rw [a.property, b.property] at h'
    exact h'
  let F (i : ℕ) : Set X := Prod.fst ⁻¹' E i ∩
    ((fun p : X => (p.1.2, p.2.1)) ⁻¹' E i ∩ Prod.snd ⁻¹' E i)
  have hc (i : ℕ) : IsClosed (F i) :=
    ((S.closed_adj_stage i).preimage continuous_fst).inter
      (((S.closed_adj_stage i).preimage
        ((continuous_snd.comp continuous_fst).prodMk (continuous_fst.comp continuous_snd))).inter
        ((S.closed_adj_stage i).preimage continuous_snd))
  have hd' (i : ℕ) : F (i + 1) ⊆ F i := by
    rintro p ⟨h,k,l⟩
    exact ⟨hd i h, hd i k, hd i l⟩
  have c : Continuous (fun p : X => (p.1.1.val n, p.2.2.val n)) :=
    ((S.continuous_proj n).comp (continuous_fst.comp continuous_fst)).prodMk
      ((S.continuous_proj n).comp (continuous_snd.comp continuous_snd))
  have ho := (isOpen_discrete {e : (S.obj n).V × (S.obj n).V |
    (S.obj n).adj e.1 e.2}).preimage c
  have hi (p : X) (hp : ∀ i, p ∈ F i) : (S.obj n).adj (p.1.1.val n) (p.2.2.val n) :=
    ht (x := p.1.1) (y := p.1.2) (z := p.2.2) (fun i => (hp i).1)
      (ht (y := p.2.1) (fun i => (hp i).2.1) (fun i => (hp i).2.2)) n
  obtain ⟨m, hm, h⟩ := closed_stage F hc hd' ho hi n
  refine ⟨m, hm, fun a b c d e f g => ?_⟩
  obtain ⟨a, rfl⟩ := S.proj_onto m a
  obtain ⟨b, rfl⟩ := S.proj_onto m b
  obtain ⟨c, rfl⟩ := S.proj_onto m c
  obtain ⟨d, rfl⟩ := S.proj_onto m d
  rw [a.property, d.property]
  exact @h ((a,b),(c,d)) ⟨e,f,g⟩

include ht in
theorem adj_of_three {a d : S.Point}
    (h : ∀ m, ∃ b c, (S.obj m).adj (a.val m) b ∧ (S.obj m).adj b c ∧
      (S.obj m).adj c (d.val m)) : S.Adj a d := by
  intro n
  obtain ⟨m, hm, e⟩ := S.project_three ht n
  obtain ⟨b,c,f,g,k⟩ := h m
  have l := e _ _ _ _ f g k
  rw [a.property, d.property] at l
  exact l

namespace Approx

variable {S} {x y : S.Point} (F : S.Approx x y)

/-- Possible image threads for this approximation. -/
def Witness (a b : S.Point) : Prop := ∀ n, (S.obj n).adj (b.val n) (F.f n a)

theorem witness (a : S.Point) : ∃ b, F.Witness a b := by
  let E (n : ℕ) : Set S.Point := {b | (S.obj n).adj (b.val n) (F.f n a)}
  have he (n : ℕ) : IsClosed (E n) :=
    (isClosed_discrete {u : (S.obj n).V | (S.obj n).adj u (F.f n a)}).preimage
      (S.continuous_proj n)
  let D (n : ℕ) := ⋂ i ≤ n, E i
  have hc (n : ℕ) : IsClosed (D n) := isClosed_iInter fun i => isClosed_iInter fun _ => he i
  have hn (n : ℕ) : (D n).Nonempty := by
    obtain ⟨b,hb⟩ := S.proj_onto n (F.f n a)
    refine ⟨b, mem_iInter₂.mpr fun i hi => ?_⟩
    have e := (S.obj i).symm (F.compat hi a)
    rw [← hb, b.property] at e
    exact e
  have hd (n : ℕ) : D (n + 1) ⊆ D n := fun _ h =>
    mem_iInter₂.mpr fun i hi => mem_iInter₂.mp h i (Nat.le_succ_of_le hi)
  obtain ⟨b,hb⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    D hd hn (hc 0).isCompact hc
  exact ⟨b, fun n => mem_iInter₂.mp (mem_iInter.mp hb n) n le_rfl⟩

theorem closed_witness : IsClosed {p : S.Point × S.Point | F.Witness p.1 p.2} := by
  simp only [Witness, ofPred_forall]
  refine isClosed_iInter fun n => ?_
  have c : Continuous (fun p : S.Point × S.Point => (p.2.val n, F.f n p.1)) :=
    ((S.continuous_proj n).comp continuous_snd).prodMk ((F.cont n).comp continuous_fst)
  exact (isClosed_discrete {e : (S.obj n).V × (S.obj n).V | (S.obj n).adj e.1 e.2}).preimage c

include ht in
theorem respects {a b c d : S.Point} (h : S.Adj a b)
    (i : F.Witness a c) (j : F.Witness b d) : S.q ht c = S.q ht d :=
  (S.q_eq_iff ht).mpr (S.adj_of_three ht fun n =>
    ⟨_, _, i n, F.hom n a b h, (S.obj n).symm (j n)⟩)

/-- A witness can be chosen arbitrarily once we take the quotient. -/
def induced : S.Space ht → S.Space ht :=
  Quotient.lift (fun a => S.q ht (F.witness a).choose)
    (fun a b h => F.respects ht h (F.witness a).choose_spec (F.witness b).choose_spec)

theorem apply_witness {a b : S.Point} (h : F.Witness a b) :
    F.induced ht (S.q ht a) = S.q ht b :=
  F.respects ht (fun n => (S.obj n).refl (a.val n)) (F.witness a).choose_spec h

theorem continuous_induced : Continuous (F.induced ht) := by
  apply continuous_iff_isClosed.mpr
  intro U hu
  let f (p : S.Point × S.Point) := S.q ht p.1
  have e : F.induced ht ⁻¹' U = f '' ({p : S.Point × S.Point | F.Witness p.1 p.2} ∩
      (fun p : S.Point × S.Point => S.q ht p.2) ⁻¹' U) := by
    ext a
    constructor
    · obtain ⟨a,rfl⟩ := S.surjective_q ht a
      obtain ⟨b,hb⟩ := F.witness a
      intro ha
      exact ⟨(a,b), ⟨hb, show S.q ht b ∈ U from F.apply_witness ht hb ▸ ha⟩, rfl⟩
    · rintro ⟨⟨a,b⟩, ⟨hb,hu'⟩, rfl⟩
      change F.induced ht (S.q ht a) ∈ U
      rw [F.apply_witness ht hb]
      exact hu'
  rw [e]
  exact ((F.closed_witness.inter
    (hu.preimage ((S.continuous_q ht).comp continuous_snd))).isCompact.image
      ((S.continuous_q ht).comp continuous_fst)).isClosed

theorem left_inverse (G : S.Approx y x)
    (h : ∀ a b : S.Point, F.Witness a b → ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧
      (S.obj n).adj c (G.f n b)) : LeftInverse (G.induced ht) (F.induced ht) := by
  intro p
  obtain ⟨a,rfl⟩ := S.surjective_q ht p
  obtain ⟨b,hb⟩ := F.witness a
  obtain ⟨d,hd⟩ := G.witness b
  rw [F.apply_witness ht hb, G.apply_witness ht hd, eq_comm, S.q_eq_iff ht]
  apply S.adj_of_three ht
  intro n
  obtain ⟨c,e,k⟩ := h a b hb n
  exact ⟨_, _, e, k, (S.obj n).symm (hd n)⟩

end Approx

theorem exists_homeo {x y : S.Point} (F : S.Approx x y) (G : S.Approx y x)
    (h : ∀ a b : S.Point, (∀ n, (S.obj n).adj (b.val n) (F.f n a)) →
      ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧ (S.obj n).adj c (G.f n b))
    (k : ∀ a b : S.Point, (∀ n, (S.obj n).adj (b.val n) (G.f n a)) →
      ∀ n, ∃ c, (S.obj n).adj (a.val n) c ∧ (S.obj n).adj c (F.f n b)) :
    ∃ e : S.Space ht ≃ₜ S.Space ht, e (S.q ht x) = S.q ht y := by
  let e : S.Space ht ≃ₜ S.Space ht :=
    { toFun := F.induced ht
      invFun := G.induced ht
      left_inv := F.left_inverse ht G h
      right_inv := G.left_inverse ht F k
      continuous_toFun := F.continuous_induced ht
      continuous_invFun := G.continuous_induced ht }
  refine ⟨e, F.apply_witness ht ?_⟩
  intro n
  rw [F.pointed]
  exact (S.obj n).refl _

end TopologyByExample.OpenProblems.Solutions.TbeOp0172.GraphSeq
