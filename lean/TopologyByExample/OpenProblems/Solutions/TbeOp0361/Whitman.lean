/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Setoid.Basic
public import Mathlib.Data.Nat.Init
public import Mathlib.Tactic.Order

/-!
# Whitman's theorem, preserving `0` and `1`

Every bounded lattice `M` has a lattice embedding into the lattice `Setoid X` of equivalence
relations on some type `X` that sends `⊥` to the identity relation and `⊤` to the total relation
(`exists_setoid_embedding`). This is Whitman's theorem (1946); the proof here is in the style of
Jónsson's proof (1953), through lattice-valued distances.

## Proof

An `M`-valued distance on `A` vanishes on the diagonal, is symmetric, and satisfies
`dist x z ≤ dist x y ⊔ dist y z`. Given one, `a ↦ {(x, y) | dist x y ≤ a}` preserves meets; it
preserves joins once every `dist x y ≤ a ⊔ b` is witnessed by a path `x, z₀, z₁, z₂, y` whose steps
are at most `a, b, a, b`, and it is injective once every value of `M` is a distance.

Start with `M` itself, `dist x y = x ⊔ y` for `x ≠ y`, which realises every value. One extension
step adds, for every triple `x, y, a, b` with `dist x y ≤ a ⊔ b`, three points `z₀, z₁, z₂`
hanging from `x, x, y` at heights `a, a ⊔ b, b`; two points from different triples are at the
distance of the points they hang from, joined with their heights, and the three points of one
triple are at distances `b, a, a ⊔ b` (for `z₀z₁, z₁z₂, z₀z₂`). Iterating along `ℕ` and taking the
union gives a distance with the path property; points at distance `⊥` are then identified.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0361

/-- An `M`-valued distance on a type: it vanishes on the diagonal, is symmetric, and satisfies the
triangle inequality with `⊔` in place of addition. -/
structure DistSpace (M : Type) [Lattice M] [OrderBot M] where
  /-- The underlying type. -/
  carrier : Type
  /-- The distance. -/
  dist : carrier → carrier → M
  dist_self : ∀ x, dist x x = ⊥
  dist_comm : ∀ x y, dist x y = dist y x
  dist_triangle : ∀ x y z, dist x z ≤ dist x y ⊔ dist y z

/-- The three points added for one request. -/
inductive Idx
  | z0
  | z1
  | z2
  deriving DecidableEq

namespace DistSpace

variable {M : Type} [Lattice M] [OrderBot M] (S : DistSpace M)

/-- A request: two points `x, y` and two values `a, b` with `dist x y ≤ a ⊔ b`. -/
structure Req where
  /-- The first point. -/
  x : S.carrier
  /-- The second point. -/
  y : S.carrier
  /-- The first value. -/
  a : M
  /-- The second value. -/
  b : M
  le : S.dist x y ≤ a ⊔ b

/-- The distances between the three points added for one request `(x, y, a, b)`: they form,
with `x` and `y`, the cycle `x, z0, z1, z2, y` with steps `a, b, a, b`. -/
def tab (a b : M) : Idx → Idx → M
  | .z0, .z0 => ⊥
  | .z0, .z1 => b
  | .z0, .z2 => a ⊔ b
  | .z1, .z0 => b
  | .z1, .z1 => ⊥
  | .z1, .z2 => a
  | .z2, .z0 => a ⊔ b
  | .z2, .z1 => a
  | .z2, .z2 => ⊥

/-- The points of the one-step extension: the old points and three new points per request. -/
abbrev Pt := S.carrier ⊕ (S.Req × Idx)

/-- The old point a point of the extension hangs from. -/
def anc : S.Pt → S.carrier
  | .inl u => u
  | .inr (r, .z0) => r.x
  | .inr (r, .z1) => r.x
  | .inr (r, .z2) => r.y

/-- The distance from a point of the extension to the point it hangs from. -/
def off : S.Pt → M
  | .inl _ => ⊥
  | .inr (r, .z0) => r.a
  | .inr (r, .z1) => r.a ⊔ r.b
  | .inr (r, .z2) => r.b

/-- The distance between points of the extension that do not come from the same request. -/
def gen (p q : S.Pt) : M := S.dist (S.anc p) (S.anc q) ⊔ S.off p ⊔ S.off q

open scoped Classical in
/-- The distance on the one-step extension. -/
noncomputable def dist' : S.Pt → S.Pt → M
  | .inr (r, i), .inr (s, j) => if r = s then tab r.a r.b i j else S.gen (.inr (r, i)) (.inr (s, j))
  | .inl u, .inl v => S.gen (.inl u) (.inl v)
  | .inl u, .inr z => S.gen (.inl u) (.inr z)
  | .inr z, .inl v => S.gen (.inr z) (.inl v)

/-- Two points of the extension coming from the same request. -/
def Sib (p q : S.Pt) : Prop := ∃ r i j, p = .inr (r, i) ∧ q = .inr (r, j)

lemma gen_comm (p q : S.Pt) : S.gen p q = S.gen q p := by
  simp only [gen, S.dist_comm (S.anc p)]
  order

lemma gen_triangle (p q s : S.Pt) : S.gen p s ≤ S.gen p q ⊔ S.gen q s := by
  have := S.dist_triangle (S.anc p) (S.anc q) (S.anc s)
  simp only [gen]
  order

lemma dist'_of_not_sib {p q : S.Pt} (h : ¬ S.Sib p q) : S.dist' p q = S.gen p q := by
  rcases p with u | ⟨r, i⟩ <;> rcases q with v | ⟨s, j⟩
  · rfl
  · rfl
  · rfl
  · have hrs : r ≠ s := by rintro rfl; exact h ⟨r, i, j, rfl, rfl⟩
    simp [dist', hrs]

lemma dist'_sib (r : S.Req) (i j : Idx) :
    S.dist' (.inr (r, i)) (.inr (r, j)) = tab r.a r.b i j := by
  simp [dist']

lemma tab_le_gen (r : S.Req) (i j : Idx) :
    tab r.a r.b i j ≤ S.gen (.inr (r, i)) (.inr (r, j)) := by
  have h := r.le
  have h' := S.dist_comm r.x r.y
  cases i <;> cases j <;> simp only [tab, gen, anc, off] <;> order

lemma sib_le (r : S.Req) (i j : Idx) :
    S.dist (S.anc (.inr (r, i))) (S.anc (.inr (r, j))) ⊔ S.off (.inr (r, i)) ≤
      tab r.a r.b i j ⊔ S.off (.inr (r, j)) := by
  have h := r.le
  have h' := S.dist_comm r.x r.y
  cases i <;> cases j <;> simp only [tab, anc, off, S.dist_self] <;> order

lemma tab_triangle (a b : M) (i j k : Idx) : tab a b i k ≤ tab a b i j ⊔ tab a b j k := by
  cases i <;> cases j <;> cases k <;> simp only [tab] <;> order

lemma dist'_triangle (p q s : S.Pt) : S.dist' p s ≤ S.dist' p q ⊔ S.dist' q s := by
  by_cases hps : S.Sib p s
  · obtain ⟨r, i, j, rfl, rfl⟩ := hps
    rw [dist'_sib]
    by_cases hq : ∃ k, q = .inr (r, k)
    · obtain ⟨k, rfl⟩ := hq
      rw [dist'_sib, dist'_sib]
      exact tab_triangle _ _ _ _ _
    · have h1 : ¬ S.Sib (.inr (r, i)) q := by
        rintro ⟨r', i', j', h, rfl⟩
        cases h
        exact hq ⟨j', rfl⟩
      have h2 : ¬ S.Sib q (.inr (r, j)) := by
        rintro ⟨r', i', j', rfl, h⟩
        cases h
        exact hq ⟨i', rfl⟩
      rw [S.dist'_of_not_sib h1, S.dist'_of_not_sib h2]
      exact (S.tab_le_gen r i j).trans (S.gen_triangle _ _ _)
  · rw [S.dist'_of_not_sib hps]
    by_cases hpq : S.Sib p q
    · obtain ⟨r, i, j, rfl, rfl⟩ := hpq
      have hqs : ¬ S.Sib (.inr (r, j)) s := by
        rintro ⟨r', i', j', h, rfl⟩
        cases h
        exact hps ⟨r, i, j', rfl, rfl⟩
      rw [dist'_sib, S.dist'_of_not_sib hqs]
      have := S.sib_le r i j
      have := S.dist_triangle (S.anc (.inr (r, i))) (S.anc (.inr (r, j))) (S.anc s)
      simp only [gen] at *
      order
    · rw [S.dist'_of_not_sib hpq]
      by_cases hqs : S.Sib q s
      · obtain ⟨r, i, j, rfl, rfl⟩ := hqs
        rw [dist'_sib]
        have := S.sib_le r j i
        have := S.dist_triangle (S.anc p) (S.anc (.inr (r, i))) (S.anc (.inr (r, j)))
        have : tab r.a r.b j i = tab r.a r.b i j := by cases i <;> cases j <;> rfl
        have := S.dist_comm (S.anc (.inr (r, i))) (S.anc (.inr (r, j)))
        simp only [gen] at *
        order
      · rw [S.dist'_of_not_sib hqs]
        exact S.gen_triangle _ _ _

/-- The one-step extension: three new points for every request. -/
noncomputable def extend : DistSpace M where
  carrier := S.Pt
  dist := S.dist'
  dist_self p := by
    rcases p with u | ⟨r, i⟩
    · simp [dist', gen, anc, off, S.dist_self]
    · rw [dist'_sib]; cases i <;> rfl
  dist_comm p q := by
    by_cases h : S.Sib p q
    · obtain ⟨r, i, j, rfl, rfl⟩ := h
      rw [dist'_sib, dist'_sib]; cases i <;> cases j <;> rfl
    · have h' : ¬ S.Sib q p := fun ⟨r, i, j, h1, h2⟩ => h ⟨r, j, i, h2, h1⟩
      rw [S.dist'_of_not_sib h, S.dist'_of_not_sib h', gen_comm]
  dist_triangle := S.dist'_triangle

lemma extend_dist_inl (u v : S.carrier) :
    S.extend.dist (.inl u) (.inl v) = S.dist u v := by
  simp [extend, dist', gen, anc, off]

lemma extend_witness (r : S.Req) :
    S.extend.dist (.inl r.x) (.inr (r, .z0)) ≤ r.a ∧
    S.extend.dist (.inr (r, .z0)) (.inr (r, .z1)) ≤ r.b ∧
    S.extend.dist (.inr (r, .z1)) (.inr (r, .z2)) ≤ r.a ∧
    S.extend.dist (.inr (r, .z2)) (.inl r.y) ≤ r.b := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [extend, dist', gen, anc, off, tab, S.dist_self]

/-- A distance space has the *join property* if `dist x y ≤ a ⊔ b` is always witnessed by a path
`x, z0, z1, z2, y` with steps at most `a, b, a, b`. -/
def JoinProp : Prop :=
  ∀ x y a b, S.dist x y ≤ a ⊔ b →
    ∃ z0 z1 z2, S.dist x z0 ≤ a ∧ S.dist z0 z1 ≤ b ∧ S.dist z1 z2 ≤ a ∧ S.dist z2 y ≤ b

/-- Every value of `M` is a distance. -/
def Realizes : Prop := ∀ a, ∃ x y, S.dist x y = a

/-- The relation "at distance `⊥`". -/
def zeroSetoid : Setoid S.carrier where
  r x y := S.dist x y = ⊥
  iseqv :=
    ⟨S.dist_self, fun h => (S.dist_comm _ _).trans h, fun {x y z} h₁ h₂ =>
      le_bot_iff.1 ((S.dist_triangle x y z).trans (by simp [h₁, h₂]))⟩

lemma dist_congr {x₁ y₁ x₂ y₂ : S.carrier} (hx : S.dist x₁ x₂ = ⊥) (hy : S.dist y₁ y₂ = ⊥) :
    S.dist x₁ y₁ = S.dist x₂ y₂ := by
  have h1 := S.dist_triangle x₁ x₂ y₁
  have h2 := S.dist_triangle x₂ y₂ y₁
  have h3 := S.dist_triangle x₂ x₁ y₂
  have h4 := S.dist_triangle x₁ y₁ y₂
  have h5 := S.dist_comm x₁ x₂
  have h6 := S.dist_comm y₁ y₂
  have h7 := S.dist_comm y₂ y₁
  apply le_antisymm
  · rw [hx] at h1; rw [← h6, hy] at h2; order
  · rw [← h5, hx] at h3; rw [hy] at h4; order

/-- The quotient of a distance space by the relation "at distance `⊥`". -/
noncomputable def sep : DistSpace M where
  carrier := Quotient S.zeroSetoid
  dist := Quotient.lift₂ S.dist fun _ _ _ _ hx hy => S.dist_congr hx hy
  dist_self x := Quotient.inductionOn x S.dist_self
  dist_comm x y := Quotient.inductionOn₂ x y S.dist_comm
  dist_triangle x y z := Quotient.inductionOn₃ x y z S.dist_triangle

lemma sep_dist_mk (x y : S.carrier) : S.sep.dist ⟦x⟧ ⟦y⟧ = S.dist x y := rfl

lemma sep_eq_of_dist_eq_bot {x y : S.sep.carrier} (h : S.sep.dist x y = ⊥) : x = y := by
  induction x using Quotient.inductionOn
  induction y using Quotient.inductionOn
  exact Quotient.sound h

lemma sep_joinProp (h : S.JoinProp) : S.sep.JoinProp := by
  intro x y a b hxy
  induction x using Quotient.inductionOn with | h x => ?_
  induction y using Quotient.inductionOn with | h y => ?_
  obtain ⟨z0, z1, z2, h0, h1, h2, h3⟩ := h x y a b hxy
  exact ⟨⟦z0⟧, ⟦z1⟧, ⟦z2⟧, h0, h1, h2, h3⟩

lemma sep_realizes (h : S.Realizes) : S.sep.Realizes := fun a => by
  obtain ⟨x, y, hxy⟩ := h a
  exact ⟨⟦x⟧, ⟦y⟧, hxy⟩

/-- The equivalence relation "at distance at most `a`". -/
def ball (a : M) : Setoid S.carrier where
  r x y := S.dist x y ≤ a
  iseqv :=
    ⟨fun x => by simp [S.dist_self], fun {x y} h => (S.dist_comm y x).le.trans h,
      fun {x y z} h₁ h₂ => (S.dist_triangle x y z).trans (sup_le h₁ h₂)⟩

@[simp]
lemma ball_apply (a : M) (x y : S.carrier) : S.ball a x y ↔ S.dist x y ≤ a := Iff.rfl

lemma ball_inf (a b : M) : S.ball (a ⊓ b) = S.ball a ⊓ S.ball b := by
  ext x y
  simp [Setoid.inf_iff_and]

lemma ball_sup (h : S.JoinProp) (a b : M) : S.ball (a ⊔ b) = S.ball a ⊔ S.ball b := by
  apply le_antisymm
  · intro x y hxy
    obtain ⟨z0, z1, z2, h0, h1, h2, h3⟩ := h x y a b hxy
    have ha : S.ball a ≤ S.ball a ⊔ S.ball b := le_sup_left
    have hb : S.ball b ≤ S.ball a ⊔ S.ball b := le_sup_right
    exact (S.ball a ⊔ S.ball b).trans (ha h0)
      ((S.ball a ⊔ S.ball b).trans (hb h1) ((S.ball a ⊔ S.ball b).trans (ha h2) (hb h3)))
  · exact sup_le (fun x y h => le_sup_of_le_left h) (fun x y h => le_sup_of_le_right h)

lemma ball_bot (h : ∀ x y, S.dist x y = ⊥ → x = y) : S.ball ⊥ = ⊥ := by
  ext x y
  simp only [Setoid.bot_def]
  exact ⟨fun hxy => h x y (le_bot_iff.1 hxy), fun hxy => by subst hxy; simp⟩

lemma ball_top {M : Type} [Lattice M] [BoundedOrder M] (S : DistSpace M) : S.ball ⊤ = ⊤ :=
  top_unique fun _ _ _ => le_top

lemma ball_injective (h : S.Realizes) : Function.Injective S.ball := by
  intro a b hab
  apply le_antisymm
  · obtain ⟨x, y, hxy⟩ := h a
    have : S.ball a x y := hxy.le
    rw [hab, ball_apply, hxy] at this
    exact this
  · obtain ⟨x, y, hxy⟩ := h b
    have : S.ball b x y := hxy.le
    rw [← hab, ball_apply, hxy] at this
    exact this

end DistSpace

section Chain

open DistSpace

variable (M : Type) [Lattice M] [BoundedOrder M]

open scoped Classical in
/-- The starting space: `M` itself, with `dist x y = x ⊔ y` for `x ≠ y`. -/
noncomputable def base : DistSpace M where
  carrier := M
  dist x y := if x = y then ⊥ else x ⊔ y
  dist_self x := by simp
  dist_comm x y := by
    by_cases h : x = y
    · simp [h]
    · simp [h, Ne.symm h, sup_comm]
  dist_triangle x y z := by
    by_cases hxz : x = z
    · simp [hxz]
    by_cases hxy : x = y
    · subst hxy; simp [hxz]
    by_cases hyz : y = z
    · subst hyz; simp [hxy]
    simp only [hxz, hxy, hyz, ite_false]
    order

/-- The `n`-th stage of the construction. -/
noncomputable def stage : ℕ → DistSpace M
  | 0 => base M
  | n + 1 => (stage n).extend

variable {M}

/-- The inclusion of an earlier stage into a later one. -/
noncomputable def lift {n m : ℕ} (h : n ≤ m) : (stage M n).carrier → (stage M m).carrier :=
  Nat.leRecOn (motive := fun k => (stage M k).carrier) h fun {k} x => (Sum.inl x : (stage M k).Pt)

lemma lift_self {n : ℕ} (x : (stage M n).carrier) : lift (le_refl n) x = x :=
  Nat.leRecOn_self _

lemma lift_succ {n m : ℕ} (h : n ≤ m) (x : (stage M n).carrier) :
    lift (h.trans m.le_succ) x = (Sum.inl (lift h x) : (stage M m).Pt) :=
  Nat.leRecOn_succ h _

lemma lift_trans {n m k : ℕ} (h₁ : n ≤ m) (h₂ : m ≤ k) (x : (stage M n).carrier) :
    lift (h₁.trans h₂) x = lift h₂ (lift h₁ x) :=
  Nat.leRecOn_trans h₁ h₂ _

lemma dist_lift {n m : ℕ} (h : n ≤ m) (u v : (stage M n).carrier) :
    (stage M m).dist (lift h u) (lift h v) = (stage M n).dist u v := by
  induction m, h using Nat.le_induction with
  | base => rw [lift_self, lift_self]
  | succ m hm ih =>
    rw [lift_succ hm, lift_succ hm]
    exact ((stage M m).extend_dist_inl _ _).trans ih

/-- The distance between points of the union of all stages, computed at a common stage. -/
noncomputable def ldist (p q : Σ n, (stage M n).carrier) : M :=
  (stage M (max p.1 q.1)).dist (lift (le_max_left _ _) p.2) (lift (le_max_right _ _) q.2)

lemma ldist_eq (p q : Σ n, (stage M n).carrier) (N : ℕ) (hp : p.1 ≤ N) (hq : q.1 ≤ N) :
    ldist p q = (stage M N).dist (lift hp p.2) (lift hq q.2) := by
  have hm := max_le hp hq
  rw [ldist, ← dist_lift hm, ← lift_trans, ← lift_trans]

variable (M) in
/-- The union of all stages, as a distance space (distinct points may be at distance `⊥`). -/
noncomputable def limit : DistSpace M where
  carrier := Σ n, (stage M n).carrier
  dist := ldist
  dist_self p := by rw [ldist_eq p p p.1 le_rfl le_rfl]; exact (stage M p.1).dist_self _
  dist_comm p q := by
    rw [ldist_eq q p (max p.1 q.1) (le_max_right _ _) (le_max_left _ _), ldist]
    exact (stage M _).dist_comm _ _
  dist_triangle p q s := by
    have h₁ : p.1 ≤ max (max p.1 q.1) s.1 := (le_max_left _ _).trans (le_max_left _ _)
    have h₂ : q.1 ≤ max (max p.1 q.1) s.1 := (le_max_right _ _).trans (le_max_left _ _)
    have h₃ : s.1 ≤ max (max p.1 q.1) s.1 := le_max_right _ _
    rw [ldist_eq p s _ h₁ h₃, ldist_eq p q _ h₁ h₂, ldist_eq q s _ h₂ h₃]
    exact (stage M _).dist_triangle _ _ _

lemma limit_joinProp : (limit M).JoinProp := by
  rintro ⟨n, u⟩ ⟨m, v⟩ a b h
  let r : (stage M (max n m)).Req := ⟨lift (le_max_left n m) u, lift (le_max_right n m) v, a, b, h⟩
  have hN : max n m ≤ max n m + 1 := Nat.le_succ _
  obtain ⟨h0, h1, h2, h3⟩ := (stage M (max n m)).extend_witness r
  refine ⟨⟨max n m + 1, .inr (r, .z0)⟩, ⟨max n m + 1, .inr (r, .z1)⟩,
    ⟨max n m + 1, .inr (r, .z2)⟩, ?_, ?_, ?_, ?_⟩
  · change ldist _ _ ≤ a
    rw [ldist_eq _ _ (max n m + 1) ((le_max_left n m).trans hN) le_rfl,
      lift_succ (le_max_left n m), lift_self]
    exact h0
  · change ldist _ _ ≤ b
    rw [ldist_eq _ _ (max n m + 1) le_rfl le_rfl, lift_self, lift_self]
    exact h1
  · change ldist _ _ ≤ a
    rw [ldist_eq _ _ (max n m + 1) le_rfl le_rfl, lift_self, lift_self]
    exact h2
  · change ldist _ _ ≤ b
    rw [ldist_eq _ _ (max n m + 1) le_rfl ((le_max_right n m).trans hN),
      lift_succ (le_max_right n m), lift_self]
    exact h3

lemma limit_realizes : (limit M).Realizes := by
  intro a
  refine ⟨⟨0, by exact (⊥ : M)⟩, ⟨0, by exact a⟩, ?_⟩
  refine (ldist_eq ⟨0, by exact (⊥ : M)⟩ ⟨0, by exact a⟩ 0 le_rfl le_rfl).trans ?_
  rw [lift_self, lift_self]
  classical
  change (if (⊥ : M) = a then ⊥ else ⊥ ⊔ a) = a
  split_ifs with h
  · exact h
  · exact bot_sup_eq a

end Chain

/-- **Whitman's theorem, preserving `0` and `1`**: every bounded lattice has an embedding into the
lattice of equivalence relations on some type, sending `⊥` to the identity relation and `⊤` to the
total relation. -/
theorem exists_setoid_embedding (M : Type) [Lattice M] [BoundedOrder M] :
    ∃ (X : Type) (e : M → Setoid X), Function.Injective e ∧ e ⊥ = ⊥ ∧ e ⊤ = ⊤ ∧
      (∀ a b, e (a ⊓ b) = e a ⊓ e b) ∧ ∀ a b, e (a ⊔ b) = e a ⊔ e b := by
  let S := (limit M).sep
  exact ⟨S.carrier, S.ball, S.ball_injective ((limit M).sep_realizes limit_realizes),
    S.ball_bot fun _ _ => (limit M).sep_eq_of_dist_eq_bot, S.ball_top, S.ball_inf,
    S.ball_sup ((limit M).sep_joinProp limit_joinProp)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0361
