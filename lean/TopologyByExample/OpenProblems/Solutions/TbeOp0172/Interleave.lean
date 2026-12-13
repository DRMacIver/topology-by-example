/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Collapse

/-!
# Pointed back-and-forth for inverse sequences of finite graphs

Extend a finite map alternately in either direction. The two resulting cofinal
subsequences determine mutually inverse maps on threads.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

namespace Tower

variable {S R : Tower}

theorem at_stage (x : S.seq.Point) {m n : ℕ} (h : m ≤ n) :
    S.π h (x.val n) = x.val m := x.property h

private theorem extend {x : S.seq.Point} (hx : S.PointedGeneric x) (n k : ℕ)
    (B : Graph) (f : CEpi B (S.obj n)) (b : B.V) (e : f b = x.val n) :
    ∃ m, ∃ h : n ≤ m, k ≤ m ∧ ∃ g : CEpi (S.obj m) B,
      f.comp g = S.π h ∧ g (x.val m) = b := by
  obtain ⟨m,h,g,hg,he⟩ := hx n B f b e
  let i : m ≤ max m k := le_max_left _ _
  refine ⟨_, h.trans i, le_max_right _ _, g.comp (S.π i), ?_, ?_⟩
  · rw [← CEpi.comp_assoc, hg, ← S.comp]
  · erw [CEpi.comp_apply, at_stage, he]

private structure Link (x : S.seq.Point) (y : R.seq.Point) where
  m : ℕ
  n : ℕ
  f : CEpi (S.obj m) (R.obj n)
  eq : f (x.val m) = y.val n

variable {x : S.seq.Point} {y : R.seq.Point}

private structure Next (a b : Link x y) where
  hm : a.m < b.m
  hn : a.n < b.n
  g : CEpi (R.obj b.n) (S.obj a.m)
  fg : a.f.comp g = R.π hn.le
  gf : g.comp b.f = S.π hm.le

private theorem step (hx : S.PointedGeneric x) (hy : R.PointedGeneric y) (a : Link x y) :
    ∃ b : Link x y, Nonempty (Next a b) := by
  obtain ⟨l,_,hl,g,fg,he⟩ := extend hy a.n (a.n + 1) _ a.f _ a.eq
  obtain ⟨k,_,hk,f,gf,he'⟩ := extend hx a.m (a.m+1) _ g _ he
  exact ⟨⟨k,l,f,he'⟩, ⟨⟨hk,hl,g,fg,gf⟩⟩⟩

/-- Assemble compatible values at a strictly increasing sequence of stages. -/
private theorem assemble (S : Tower) (m : ℕ → ℕ) (h : StrictMono m)
    (v : ∀ i, (S.obj (m i)).V)
    (e : ∀ i, S.π (h (Nat.lt_succ_self i)).le (v (i + 1)) = v i) :
    ∃ z : S.seq.Point, ∀ i, z.val (m i) = v i := by
  have down (i j : ℕ) (hij : i ≤ j) : S.π (h.monotone hij) (v j) = v i := by
    induction j, hij using Nat.le_induction with
    | base => rw [S.self, CEpi.id_apply]
    | succ j hj ih =>
      rw [S.comp (h.monotone hj) (h (Nat.lt_succ_self j)).le, CEpi.comp_apply, e, ih]
  let z := fun i => S.π (h.id_le i) (v i)
  have hz {i j} (hij : i ≤ j) : S.π hij (z j) = z i := by
    change (S.π hij).comp (S.π (h.id_le j)) (v j) = _
    rw [← S.comp, S.comp (h.id_le i) (h.monotone hij), CEpi.comp_apply, down i j hij]
  refine ⟨⟨z,fun {_ _} i => hz i⟩, fun i => ?_⟩
  exact down i (m i) (h.id_le i)

private theorem unique {m : ℕ → ℕ} (h : StrictMono m) (x y : S.seq.Point)
    (e : ∀ i, x.val (m i) = y.val (m i)) : x = y := by
  apply Subtype.ext
  funext i
  erw [← at_stage x (h.id_le i), ← at_stage y (h.id_le i), e]

theorem PointedGeneric.interleave (hx : S.PointedGeneric x) (hy : R.PointedGeneric y)
    (hs : Subsingleton (S.obj 0).V) (hr : Subsingleton (R.obj 0).V) :
    ∃ F : S.seq.Point ≃ R.seq.Point, F x = y ∧
      (∀ n, ∃ m, ∃ f : CEpi (S.obj m) (R.obj n), ∀ z, (F z).val n = f (z.val m)) ∧
      (∀ n, ∃ m, ∃ g : CEpi (R.obj m) (S.obj n), ∀ z, (F.symm z).val n = g (z.val m)) := by
  let f₀ : CEpi (S.obj 0) (R.obj 0) := {
    f := fun _ => y.val 0
    onto := fun _ => ⟨x.val 0,hr.elim _ _⟩
    hom := fun _ => (R.obj 0).refl _
    lift := fun _ _ _ => ⟨_, _, hr.elim _ _, hr.elim _ _, (S.obj 0).refl (x.val 0)⟩
    fibers := fun _ _ _ a b _ _ => hs.elim a b ▸ Iff.rfl }
  choose b hb using step hx hy
  let a : ℕ → Link x y := Nat.rec ⟨0,0,f₀,rfl⟩ fun _ u => b u
  let r (i : ℕ) : Next (a i) (a (i + 1)) := (hb (a i)).some
  have hm : StrictMono (fun i => (a i).m) := strictMono_nat_of_lt_succ fun i => (r i).hm
  have hn : StrictMono (fun i => (a i).n) := strictMono_nat_of_lt_succ fun i => (r i).hn
  have hf (u : S.seq.Point) (i : ℕ) :
      R.π (r i).hn.le ((a (i + 1)).f (u.val (a (i + 1)).m)) = (a i).f (u.val (a i).m) := by
    erw [← (r i).fg, CEpi.comp_apply, ← CEpi.comp_apply (r i).g, (r i).gf, at_stage]
  have hg (v : R.seq.Point) (i : ℕ) :
      S.π (r i).hm.le ((r (i + 1)).g (v.val (a (i + 2)).n)) = (r i).g (v.val (a (i + 1)).n) := by
    erw [← (r i).gf, CEpi.comp_apply, ← CEpi.comp_apply (a (i + 1)).f, (r (i + 1)).fg, at_stage]
  choose F hF using fun u : S.seq.Point =>
    assemble R _ hn (fun i => (a i).f (u.val (a i).m)) (hf u)
  choose G hG using fun v : R.seq.Point =>
    assemble S _ hm (fun i => (r i).g (v.val (a (i + 1)).n)) (hg v)
  have l : LeftInverse G F := by
    intro u
    apply unique hm
    intro i
    exact (hG (F u) i).trans ((congrArg (r i).g (hF u (i + 1))).trans
      ((congrArg (fun t => t.f (u.val (a (i + 1)).m)) (r i).gf).trans (at_stage u (r i).hm.le)))
  have t : RightInverse G F := by
    intro v
    apply unique hn
    intro i
    erw [hF, hG, ← CEpi.comp_apply, (r i).fg, at_stage]
  refine ⟨⟨F,G,l,t⟩, unique hn _ _ (fun i => (hF x i).trans (a i).eq), ?_, ?_⟩
  · intro n
    refine ⟨_, (R.π (hn.id_le n)).comp (a n).f, fun u => ?_⟩
    exact (at_stage (F u) (hn.id_le n)).symm.trans (congrArg (R.π _) (hF u n))
  · intro n
    refine ⟨_, (S.π (hm.id_le n)).comp (r n).g, fun v => ?_⟩
    exact (at_stage (G v) (hm.id_le n)).symm.trans (congrArg (S.π _) (hG v n))

end Tower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
