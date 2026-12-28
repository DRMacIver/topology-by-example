/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp0172
import Mathlib.Tactic

/-!
# Approximate back and forth for marked graph towers

The marked set consists of the projections of all representatives of a
point in the adjacency quotient. We allow errors inside that set, keeping
the same set at each level. This extends the approach in TBE-OP-0172
to towers with larger adjacency classes.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
namespace TopologyByExample.OpenProblems.Resolved.SquareTower


open Solutions.TbeOp0172

variable {S : GraphSeq} {x y : S.Point} {m n : ℕ}

/-- The vertices representing the given point. -/
def Mark (x : S.Point) (n : ℕ) (u : (S.obj n).V) : Prop :=
  ∃ z : S.Point, S.Adj x z ∧ z.val n = u

/-- Equality modulo the marked set. -/
def Same (x : S.Point) (n : ℕ) (u v : (S.obj n).V) : Prop :=
  u = v ∨ (Mark x n u ∧ Mark x n v)

/-- Equality modulo a set is transitive. -/
theorem Same.trans {u v w : (S.obj n).V} (h : Same x n u v) (k : Same x n v w) :
    Same x n u w := by
  rcases h with rfl | h
  · exact k
  rcases k with rfl | k
  · exact Or.inr h
  exact Or.inr ⟨h.1, k.2⟩

/-- Every projection respects the marked set. -/
theorem Mark.down {u : (S.obj n).V} (h : Mark x n u) (i : m ≤ n) :
    Mark x m (S.π i u) := by
  obtain ⟨z, hz, rfl⟩ := h
  exact ⟨z, hz, (z.property i).symm⟩

/-- Every projection respects equality modulo a marked set. -/
theorem Same.down {u v : (S.obj n).V} (h : Same x n u v) (i : m ≤ n) :
    Same x m (S.π i u) (S.π i v) := by
  rcases h with rfl | ⟨ha, hb⟩
  · exact Or.inl rfl
  exact Or.inr ⟨ha.down i, hb.down i⟩

/-- This discrepancy is invisible to the adjacency quotient. -/
theorem Same.edge {u v : (S.obj n).V} (h : Same x n u v)
    (ht : ∀ {a b c : S.Point}, S.Adj a b → S.Adj b c → S.Adj a c) :
    (S.obj n).adj u v := by
  rcases h with rfl | ⟨⟨a, ha, rfl⟩, b, hb, rfl⟩
  · exact (S.obj n).refl _
  exact ht (a := a) (fun i ↦ (S.obj i).symm (ha i)) hb n

/-- An arrow sends a whole marked fiber to the chosen representative. -/
structure Arrow (x y : S.Point) where
  /-- Domain level. -/
  src : ℕ
  /-- Range level. -/
  dst : ℕ
  /-- Finite arrow. -/
  f : GraphEpi (S.obj src) (S.obj dst)
  /-- Control on representatives. -/
  mark : ∀ u, Mark x src u → f u = y.val dst

/-- A next arrow in the other direction, inverse up to a marked discrepancy. -/
structure Back (a : Arrow x y) (b : Arrow y x) : Prop where
  /-- Levels line up. -/
  meet : b.dst = a.src
  /-- The new source is higher. -/
  lt : a.dst < b.src
  /-- The composition agrees with projection outside the marked set. -/
  back : ∀ t : S.Point, ∀ u : S.Point, u.val b.dst = b.f (t.val b.src) →
    Same y a.dst (a.f (u.val a.src)) (t.val a.dst)

private theorem Back.next {a : Arrow x y} {b : Arrow y x} {c : Arrow x y}
    (h : Back a b) (k : Back b c) : a.dst < c.dst :=
  k.meet.symm ▸ h.lt

private theorem Back.compat {a : Arrow x y} {b : Arrow y x} {c : Arrow x y}
    (h : Back a b) (k : Back b c) (t : S.Point) :
    Same y a.dst (a.f (t.val a.src)) (S.π (h.next k).le (c.f (t.val c.src))) := by
  obtain ⟨v, hv⟩ := S.proj_onto c.dst (c.f (t.val c.src))
  obtain ⟨u, hu⟩ := S.proj_onto b.dst (b.f (v.val b.src))
  have he := k.back t v hv
  have eq : a.f (u.val a.src) = a.f (t.val a.src) := by
    have hs : Same x b.dst (u.val b.dst) (t.val b.dst) := by rw [← hu] at he; exact he
    rw [h.meet] at hs
    rcases hs with hs | ⟨hs, hs'⟩
    · rw [hs]
    rw [a.mark _ hs, a.mark _ hs']
  rw [← eq, ← hv, v.property]
  exact h.back v u hu

private theorem approx (ht : ∀ {a b c : S.Point}, S.Adj a b → S.Adj b c → S.Adj a c)
    (a : ℕ → Arrow x y)
    (step : ∀ i, ∃ b, Back (a i) b ∧ Back b (a (i + 1))) :
    ∃ F : S.Approx x y, (∀ i t, F.f (a i).dst t = (a i).f (t.val (a i).src)) ∧
      ∀ n, ∃ i, ∃ h : n ≤ (a i).dst, ∀ t, F.f n t = S.π h ((a i).f (t.val (a i).src)) := by
  let d (i : ℕ) := (a i).dst
  have hd : StrictMono d := strictMono_nat_of_lt_succ fun i ↦ by
    obtain ⟨_, h, k⟩ := step i
    exact h.next k
  let f (i : ℕ) (t : S.Point) := (a i).f (t.val (a i).src)
  have coh (t : S.Point) (i j : ℕ) (hij : i ≤ j) :
      Same y (d i) (f i t) (S.π (hd.monotone hij) (f j t)) := by
    induction j, hij using Nat.le_induction with
    | base => rw [S.self]; exact Or.inl rfl
    | succ j h ih =>
      obtain ⟨_, h₁, h₂⟩ := step j
      rw [S.comp (hd.monotone h) (h₁.next h₂).le, GraphEpi.comp_apply]
      exact ih.trans ((h₁.compat h₂ t).down (hd.monotone h))
  have ex (n : ℕ) : ∃ i, n ≤ d i := ⟨n, hd.id_le n⟩
  let r (n : ℕ) := Nat.find (ex n)
  have hr (n : ℕ) : n ≤ d (r n) := Nat.find_spec (ex n)
  have mono : Monotone r := fun i j hij ↦ Nat.find_min' (ex i) (hij.trans (hr j))
  have he (i : ℕ) : r (d i) = i :=
    le_antisymm (Nat.find_min' (ex (d i)) le_rfl) (hd.le_iff_le.mp (hr _))
  refine ⟨{
    f := fun n t ↦ S.π (hr n) (f (r n) t)
    cont := fun n ↦ continuous_of_discreteTopology.comp
      (show Continuous (f (r n)) from continuous_of_discreteTopology.comp
        (S.continuous_proj (a (r n)).src))
    pointed := ?_
    hom := fun n _ _ h ↦ (S.π _).hom ((a _).f.hom (h _))
    compat := ?_ }, ?_, fun n ↦ ⟨r n, hr n, fun _ ↦ rfl⟩⟩
  · intro n
    unfold f
    rw [(a _).mark _ ⟨x, fun i ↦ (S.obj i).refl _, rfl⟩, y.property]
  · intro i j hij t
    have h := (coh t _ _ (mono hij)).down (hr i)
    rw [← GraphEpi.comp_apply (S.π (hr i)) (S.π (hd.monotone (mono hij))),
      ← S.comp, S.comp hij (hr j), GraphEpi.comp_apply] at h
    exact h.edge ht
  · intro i t
    change S.π (hr (d i)) (f (r (d i)) t) = f i t
    suffices ∀ j, j = i → ∀ h : d i ≤ d j, S.π h (f j t) = f i t from
      this _ (he i) (hr _)
    rintro _ rfl h
    rw [S.self]
    rfl

private theorem inverse (ht : ∀ {a b c : S.Point}, S.Adj a b → S.Adj b c → S.Adj a c)
    (a : ℕ → Arrow x y) (b : ℕ → Arrow y x) (F : S.Approx x y) (G : S.Approx y x)
    (back : ∀ i, ∃ j, Back (a i) (b j))
    (hf : ∀ n, ∃ i, ∃ h : n ≤ (a i).dst, ∀ t, F.f n t = S.π h ((a i).f (t.val (a i).src)))
    (hg : ∀ i t, G.f (b i).dst t = (b i).f (t.val (b i).src)) :
    ∀ t u : S.Point, G.Witness t u →
      ∀ n, ∃ c, (S.obj n).adj (t.val n) c ∧ (S.obj n).adj c (F.f n u) := by
  intro t u hw n
  obtain ⟨i, hi, he⟩ := hf n
  obtain ⟨j, hj⟩ := back i
  obtain ⟨v, hv⟩ := S.proj_onto (b j).dst ((b j).f (t.val (b j).src))
  have edge := hw (b j).dst
  rw [hg, ← hv, hj.meet] at edge
  have left := (S.π hi).hom ((hj.back t v hv).edge ht)
  rw [t.property] at left
  rw [he]
  exact ⟨_, (S.obj n).symm left, (S.π hi).hom ((a i).f.hom ((S.obj _).symm edge))⟩

/-- Existence of a family of arrows admitting arbitrarily long back and forth. -/
def Flexible (S : GraphSeq) : Prop :=
  ∃ R : ∀ {x y : S.Point}, Arrow x y → Prop,
    (∀ x y : S.Point, ∃ a : Arrow x y, R a) ∧
    ∀ {x y : S.Point} (a : Arrow x y), R a → ∃ b : Arrow y x, R b ∧ Back a b

/-- Pointed back and forth modulo the marked classes gives homogeneity. -/
theorem homogeneous (ht : ∀ {a b c : S.Point}, S.Adj a b → S.Adj b c → S.Adj a c)
    (hf : Flexible S) : IsHomogeneousSpace (S.Space ht) := by
  obtain ⟨R, start, ext⟩ := hf
  intro p q
  obtain ⟨x, rfl⟩ := S.surjective_q ht p
  obtain ⟨y, rfl⟩ := S.surjective_q ht q
  obtain ⟨a₀, ha₀⟩ := start x y
  let A := {a : Arrow x y // R a}
  let B := {b : Arrow y x // R b}
  have one (a : A) : ∃ b : B, Back a.val b.val := by
    obtain ⟨b, hb, h⟩ := ext a.val a.property
    exact ⟨⟨b, hb⟩, h⟩
  have two (b : B) : ∃ a : A, Back b.val a.val := by
    obtain ⟨a, ha, h⟩ := ext b.val b.property
    exact ⟨⟨a, ha⟩, h⟩
  choose f hf using one
  choose g hg using two
  let l : ℕ → A := Nat.rec ⟨a₀, ha₀⟩ fun _ a ↦ g (f a)
  let a (n : ℕ) := (l n).val
  let b (n : ℕ) := (f (l n)).val
  have h (i : ℕ) : Back (a i) (b i) := hf _
  have k (i : ℕ) : Back (b i) (a (i + 1)) := hg _
  obtain ⟨F, hF, hF'⟩ := approx ht a fun i ↦ ⟨_, h i, k i⟩
  obtain ⟨G, hG, hG'⟩ := approx ht b fun i ↦ ⟨_, k i, h (i + 1)⟩
  exact S.exists_homeo ht F G (inverse ht b a G F (fun i ↦ ⟨i + 1, k i⟩) hG' hF)
    (inverse ht a b F G (fun i ↦ ⟨i, h i⟩) hF' hG)

end TopologyByExample.OpenProblems.Resolved.SquareTower
