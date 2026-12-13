/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Amalgam

/-!
# Amalgamation with two marked vertices

Tripling a graph leaves a full copy available after two prescribed vertices have
been made exceptional. We can therefore force an entire marked pair into the same
fiber in an amalgamation.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {A B C : Graph}

namespace Graph

/-- Replace each vertex by a three-element clique. -/
def triple (B : Graph) : Graph where
  V := B.V × Fin 3
  finite := inferInstance
  nonempty := inferInstance
  adj p q := B.adj p.1 q.1
  refl _ := B.refl _
  symm := B.symm
  conn := by
    intro P h a b
    exact (h a (a.1, 0) (B.refl _)).trans
      ((B.conn (fun x => P (x, 0)) (fun x y hxy => h _ _ hxy) _ _).trans
        (h (b.1, 0) b (B.refl _)))

/-- The projection from the tripled graph. -/
def fold (B : Graph) : CEpi B.triple B where
  f := Prod.fst
  onto x := ⟨(x, 0), rfl⟩
  hom h := h
  lift x y h := ⟨(x, 0), (y, 0), rfl, rfl, h⟩
  fibers := by
    intro b P h a c ha hc
    exact h a c ha hc (by change B.adj a.1 c.1; rw [ha, hc]; exact B.refl b)

theorem spare (u v : B.triple.V) :
    ∃ σ : B.triple.V → B.triple.V,
      (∀ x, σ x ≠ u ∧ σ x ≠ v ∧ B.fold (σ x) = B.fold x) ∧
        ∀ x y, B.triple.adj x y → B.triple.adj (σ x) y ∧ B.triple.adj (σ x) (σ y) := by
  have h : ∀ i j : Fin 3, ∃ k, k ≠ i ∧ k ≠ j := by decide
  obtain ⟨k, hi, hj⟩ := h u.2 v.2
  exact ⟨fun x => (x.1, k), fun x => ⟨fun h => hi (congrArg Prod.snd h),
    fun h => hj (congrArg Prod.snd h), rfl⟩, fun _ _ ha => ⟨ha, ha⟩⟩

end Graph

/-- In an amalgam over a tripled graph, force the two given vertices to map to b
whenever their stars are entirely over the image of b. -/
theorem CEpi.reserve (f : CEpi B A) (g : CEpi C A) (u v : B.triple.V) (b : C.V)
    (h : ∀ x y, (x = u ∨ x = v) → B.triple.adj x y → f (B.fold y) = g b) :
    ∃ D : Graph, ∃ p : CEpi D B.triple, ∃ q : CEpi D C,
      (f.comp B.fold).comp p = g.comp q ∧
      ∀ x, (p x = u ∨ p x = v) → q x = b := by
  obtain ⟨σ, hs, ha⟩ := Graph.spare u v
  let F := f.comp B.fold
  let R (i : B.triple.V) (j : C.V) := F i = g j ∧ ((i = u ∨ i = v) → j = b)
  have hσ (i : B.triple.V) (j : C.V) (he : F i = g j) : R (σ i) j := by
    refine ⟨?_, fun hj => (hj.elim (hs i).1 (hs i).2.1).elim⟩
    exact (congrArg f.f (hs i).2.2).trans he
  have left : ∀ x y, B.triple.adj x y → ∃ i j, R x i ∧ R y j ∧ C.adj i j := by
    intro x y hxy
    by_cases hx : x = u ∨ x = v
    · exact ⟨b, b, ⟨h x x hx (B.triple.refl _), fun _ => rfl⟩, ⟨h x y hx hxy,
        fun _ => rfl⟩, C.refl _⟩
    by_cases hy : y = u ∨ y = v
    · exact ⟨b, b, ⟨h y x hy (B.triple.symm hxy), fun _ => rfl⟩,
        ⟨h y y hy (B.triple.refl _), fun _ => rfl⟩, C.refl _⟩
    obtain ⟨i, j, hi, hj, hij⟩ := g.lift _ _ (F.hom hxy)
    exact ⟨i, j, ⟨hi.symm, fun he => (hx he).elim⟩, ⟨hj.symm, fun he => (hy he).elim⟩, hij⟩
  have right : ∀ x y, C.adj x y → ∃ i j, R i x ∧ R j y ∧ B.triple.adj i j := by
    intro x y hxy
    obtain ⟨i, j, hi, hj, hij⟩ := F.lift _ _ (g.hom hxy)
    exact ⟨σ i, σ j, hσ i x hi, hσ j y hj, (ha i j hij).2⟩
  have row : ∀ i, Joined C (R i) := by
    intro i P hp a c h₁ h₂
    by_cases hi : i = u ∨ i = v
    · rw [h₁.2 hi, h₂.2 hi]
    exact g.fibers (F i) P (fun x y hx hy => hp x y ⟨hx.symm, fun he => (hi he).elim⟩
      ⟨hy.symm, fun he => (hi he).elim⟩) a c h₁.1.symm h₂.1.symm
  have col : ∀ j, Joined B.triple (fun i => R i j) := by
    intro j P hp i k hi hk
    have ht a (he : R a j) : P (σ a) ↔ P a :=
      hp _ _ (hσ a j he.1) he (ha a a (B.triple.refl _)).1
    refine (ht i hi).symm.trans (Iff.trans ?_ (ht k hk))
    exact F.fibers (g j) (fun x => P (σ x)) (fun a c he he' hac =>
      hp _ _ (hσ a j he) (hσ c j he') (ha a c hac).2) i k hi.1 hk.1
  let S : Span B.triple C := ⟨R, left, right, row, col⟩
  exact ⟨S.graph, S.p, S.q, CEpi.ext (fun x => (show R _ _ from S.mem x).1),
    fun x => (show R _ _ from S.mem x).2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
