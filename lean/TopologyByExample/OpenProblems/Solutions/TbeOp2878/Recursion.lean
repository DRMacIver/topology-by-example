/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2878.Split
public import TopologyByExample.OpenProblems.Definitions

/-!
# A two-colouring from splits

Let `X` be a countable space without isolated points in which every open set `P ∋ x` can be
split at `x` (`IsSplit`): there are a clopen `U ∋ x` inside `P`, a continuous involution `t`
fixing `x` and leaving `U` invariant, and an open `D` with `U \ {x} = D ⊔ t '' D`. Then `X` is
resolvable.

The colouring is built in countably many steps. A state consists of a partial colouring with
domain `K` and a set of *families*; a family is an open set `P` with a set of *copies* `(f, s)`,
`f` a continuous self-map of `X` and `s` a bit. The images `f '' P` of all copies of all families
are pairwise disjoint, disjoint from `K`, and cover the complement of `K`. Points `f p`, `f' p`
of one family at the same parameter `p` are bound to receive colours differing by `s + s'`.

A step colours a given point `g = f x` with `x ∈ P`: split `P` at `x`, colour each `f' x` by its
bit `s'`, and replace the family by `P \ U` with the same copies and by `D` with the copies
`(f', s')` together with `(f' ∘ t, s' + 1)`. The relation `Q` recording the bound pairs only
grows, and every neighbourhood of `g` contains a bound pair `f d`, `f (t d)` with `d ∈ D` whose
colours must differ. Colouring the points of an enumeration of `X` one after another gives a
colouring whose two colour classes are dense.

Applied to reflections `y ↦ x y⁻¹ x` in a countable Hausdorff group without elements of order `2`,
this answers a question attributed to I. V. Protasov and recorded in A. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures* (2008), Chapter 4; the answer is a
published theorem of Y. Zelenyuk (Canad. J. Math. 61 (2009), Corollary 3.4), proved there by a
different method. The direct argument formalized here was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ResolvableSplit

variable {X : Type*} [TopologicalSpace X]

/-- A copy of a family: a continuous self-map together with a bit. -/
abbrev Copy (X : Type*) [TopologicalSpace X] := C(X, X) × ZMod 2

/-- A family: an open set of parameters together with a set of copies. -/
structure Fam (X : Type*) [TopologicalSpace X] where
  /-- The parameter set. -/
  P : Set X
  /-- The copies. -/
  cs : Set (Copy X)

/-- A state of the construction: families, the coloured set `K` and the colouring. -/
structure State (X : Type*) [TopologicalSpace X] where
  /-- The families. -/
  fams : Set (Fam X)
  /-- The set of points already coloured. -/
  K : Set X
  /-- The colouring (meaningful on `K`). -/
  col : X → ZMod 2

/-- The relation "the final colours of `a` and `b` add up to `δ`", as recorded by a state:
either both points are coloured accordingly, or they are copies of one parameter in a family. -/
def Q (S : State X) (a b : X) (δ : ZMod 2) : Prop :=
  (a ∈ S.K ∧ b ∈ S.K ∧ S.col a + S.col b = δ) ∨
    ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ c' ∈ F.cs, ∃ p ∈ F.P, a = c.1 p ∧ b = c'.1 p ∧ δ = c.2 + c'.2

/-- Well-formed states. -/
structure WF (S : State X) : Prop where
  /-- Parameter sets are open. -/
  isOpen : ∀ F ∈ S.fams, IsOpen F.P
  /-- Every point is coloured or a copy of a parameter. -/
  cover : ∀ g, g ∈ S.K ∨ ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ p ∈ F.P, g = c.1 p
  /-- Copies of parameters are not coloured. -/
  notMemK : ∀ F ∈ S.fams, ∀ c ∈ F.cs, ∀ p ∈ F.P, c.1 p ∉ S.K
  /-- Distinct copies of parameters are distinct points. -/
  inj : ∀ F ∈ S.fams, ∀ F' ∈ S.fams, ∀ c ∈ F.cs, ∀ c' ∈ F'.cs, ∀ p ∈ F.P, ∀ p' ∈ F'.P,
    c.1 p = c'.1 p' → F = F' ∧ c = c' ∧ p = p'
  /-- Every neighbourhood of a coloured point contains a pair bound to differ. -/
  dense : ∀ g ∈ S.K, ∀ W, IsOpen W → g ∈ W → ∃ a ∈ W, ∃ b ∈ W, Q S a b 1

/-- `S'` extends `S`: the colouring is extended and the recorded relation only grows. -/
structure Le (S S' : State X) : Prop where
  /-- The coloured set grows. -/
  K_subset : S.K ⊆ S'.K
  /-- Colours already given are kept. -/
  col_eq : ∀ a ∈ S.K, S'.col a = S.col a
  /-- The recorded relation grows. -/
  Q_mono : ∀ a b δ, Q S a b δ → Q S' a b δ

/-- `Le` is reflexive. -/
theorem Le.refl (S : State X) : Le S S := ⟨subset_rfl, fun _ _ => rfl, fun _ _ _ h => h⟩

/-- `Le` is transitive. -/
theorem Le.trans {S S' S'' : State X} (h : Le S S') (h' : Le S' S'') : Le S S'' :=
  ⟨h.K_subset.trans h'.K_subset, fun a ha => (h'.col_eq a (h.K_subset ha)).trans (h.col_eq a ha),
    fun a b δ hQ => h'.Q_mono a b δ (h.Q_mono a b δ hQ)⟩

/-- The copy `(f ∘ t, s + 1)` of a copy `(f, s)`. -/
def tcopy (t : C(X, X)) (c : Copy X) : Copy X := (c.1.comp t, c.2 + 1)

open scoped Classical in
/-- One step: split the family `F` at `x ∈ F.P`, colouring all copies of `x`. -/
noncomputable def step (S : State X) (F : Fam X) (x : X) (t : C(X, X)) (U D : Set X) :
    State X where
  fams := insert ⟨F.P \ U, F.cs⟩ (insert ⟨D, F.cs ∪ tcopy t '' F.cs⟩ (S.fams \ {F}))
  K := S.K ∪ {y | ∃ c ∈ F.cs, y = c.1 x}
  col y := if h : ∃ c ∈ F.cs, y = c.1 x then h.choose.2 else S.col y

section Step

variable {S : State X} {F : Fam X} {x : X} {t : C(X, X)} {U D : Set X}

/-- The families after a step. -/
theorem mem_fams_step {F' : Fam X} :
    F' ∈ (step S F x t U D).fams ↔ F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩ ∨
      (F' ∈ S.fams ∧ F' ≠ F) := by
  simp [step]

variable (hS : WF S) (hF : F ∈ S.fams) (hx : x ∈ F.P) (hsp : IsSplit F.P x t U D)
include hS hF hx hsp

omit hS hF hx in
/-- Points of the new family `D` are points of `F` at parameters in `U \ {x}`. -/
theorem piece_D {c' : Copy X} (hc' : c' ∈ F.cs ∪ tcopy t '' F.cs) {p' : X} (hp' : p' ∈ D) :
    ∃ c ∈ F.cs, ∃ p ∈ U, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hc' with hc' | ⟨c, hc, rfl⟩
  · exact ⟨c', hc', p', (hsp.D_subset p' hp').1, (hsp.D_subset p' hp').2, rfl⟩
  · refine ⟨c, hc, t p', hsp.t_U _ (hsp.D_subset p' hp').1, fun h => ?_, rfl⟩
    exact (hsp.D_subset p' hp').2 (by rw [← hsp.t_t p', h, hsp.t_x])

omit hS hF hx in
/-- Points of the two new families are points of `F` at parameters other than `x`. -/
theorem piece {F' : Fam X} (hF' : F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩)
    {c' : Copy X} (hc' : c' ∈ F'.cs) {p' : X} (hp' : p' ∈ F'.P) :
    ∃ c ∈ F.cs, ∃ p ∈ F.P, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hF' with rfl | rfl
  · exact ⟨c', hc', p', hp'.1, fun h => hp'.2 (h ▸ hsp.mem_U), rfl⟩
  · obtain ⟨c, hc, p, hpU, hpx, he⟩ := piece_D hsp hc' hp'
    exact ⟨c, hc, p, hsp.U_subset hpU, hpx, he⟩

omit hsp in
/-- A step keeps the colours already given. -/
theorem col_step_of_mem {y : X} (hy : y ∈ S.K) : (step S F x t U D).col y = S.col y := by
  have : ¬ ∃ c ∈ F.cs, y = c.1 x := by
    rintro ⟨c, hc, rfl⟩
    exact hS.notMemK F hF c hc x hx hy
  simp [step, this]

omit hsp in
/-- A step colours each copy of the centre by its bit. -/
theorem col_step_center {c : Copy X} (hc : c ∈ F.cs) :
    (step S F x t U D).col (c.1 x) = c.2 := by
  have h : ∃ c' ∈ F.cs, c.1 x = c'.1 x := ⟨c, hc, rfl⟩
  have hc' := h.choose_spec
  have := (hS.inj F hF F hF c hc _ hc'.1 x hx x hx hc'.2).2.1
  simp only [step, h, ↓reduceDIte]
  rw [← this]

/-- A step preserves the recorded relation. -/
theorem Q_step {a b : X} {δ : ZMod 2} (hQ : Q S a b δ) : Q (step S F x t U D) a b δ := by
  rcases hQ with ⟨ha, hb, hab⟩ | ⟨F', hF', c, hc, c', hc', p, hp, rfl, rfl, rfl⟩
  · refine Or.inl ⟨Or.inl ha, Or.inl hb, ?_⟩
    rw [col_step_of_mem hS hF hx ha, col_step_of_mem hS hF hx hb, hab]
  by_cases hFF : F' = F
  swap
  · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, c', hc', p, hp,
      rfl, rfl, rfl⟩
  subst hFF
  by_cases hpU : p ∈ U
  swap
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, c', hc', p, ⟨hp, hpU⟩, rfl, rfl, rfl⟩
  by_cases hpx : p = x
  · subst hpx
    refine Or.inl ⟨Or.inr ⟨c, hc, rfl⟩, Or.inr ⟨c', hc', rfl⟩, ?_⟩
    rw [col_step_center hS hF hx hc, col_step_center hS hF hx hc']
  rcases hsp.cover p hpU hpx with hpD | hpD
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, c', Or.inl hc', p,
      hpD, rfl, rfl, rfl⟩
  · refine Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
      Or.inr (mem_image_of_mem _ hc), tcopy t c', Or.inr (mem_image_of_mem _ hc'), t p, hpD, ?_,
      ?_, ?_⟩
    · simp [tcopy, hsp.t_t]
    · simp [tcopy, hsp.t_t]
    · simp only [tcopy]
      generalize c.2 = u
      generalize c'.2 = v
      revert u v
      decide

/-- A step extends the state. -/
theorem le_step : Le S (step S F x t U D) :=
  ⟨subset_union_left, fun _ ha => col_step_of_mem hS hF hx ha,
    fun _ _ _ hQ => Q_step hS hF hx hsp hQ⟩

/-- A step preserves well-formedness. -/
theorem wf_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y) :
    WF (step S F x t U D) where
  isOpen F' hF' := by
    rcases mem_fams_step.1 hF' with rfl | rfl | ⟨hF', -⟩
    · exact (hS.isOpen F hF).sdiff hsp.isClopen_U.isClosed
    · exact hsp.isOpen_D
    · exact hS.isOpen F' hF'
  cover g := by
    rcases hS.cover g with hg | ⟨F', hF', c, hc, p, hp, rfl⟩
    · exact Or.inl (Or.inl hg)
    by_cases hFF : F' = F
    swap
    · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, p, hp, rfl⟩
    subst hFF
    by_cases hpU : p ∈ U
    swap
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, p, ⟨hp, hpU⟩, rfl⟩
    by_cases hpx : p = x
    · exact Or.inl (Or.inr ⟨c, hc, by rw [hpx]⟩)
    rcases hsp.cover p hpU hpx with hpD | hpD
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, p, hpD, rfl⟩
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
        Or.inr (mem_image_of_mem _ hc), t p, hpD, by simp [tcopy, hsp.t_t]⟩
  notMemK F' hF' c' hc' p' hp' := by
    rintro (hK | ⟨c, hc, he⟩)
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', -⟩
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inl h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inr h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · exact hS.notMemK F' hF' c' hc' p' hp' hK
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', hne⟩
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inl h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inr h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · exact hne (hS.inj F' hF' F hF c' hc' c hc p' hp' x hx he).1
  inj F₁ hF₁ F₂ hF₂ c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he := by
    rcases mem_fams_step.1 hF₁ with h₁ | h₁ | ⟨hF₁', hne₁⟩ <;>
      rcases mem_fams_step.1 hF₂ with h₂ | h₂ | ⟨hF₂', hne₂⟩
    -- the family `P \ U` with itself
    · subst h₁ h₂
      obtain ⟨-, hc, hp⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁.1 p₂ hp₂.1 he
      exact ⟨rfl, hc, hp⟩
    -- `P \ U` against `D`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₂ hp₂
      exact (hp₁.2 ((hS.inj F hF F hF c₁ hc₁ c hc p₁ hp₁.1 p (hsp.U_subset hpU)
        (he.trans he')).2.2 ▸ hpU)).elim
    -- `P \ U` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- `D` against `P \ U`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₁ hp₁
      exact (hp₂.2 ((hS.inj F hF F hF c hc c₂ hc₂ p (hsp.U_subset hpU) p₂ hp₂.1
        (he'.symm.trans he)).2.2 ▸ hpU)).elim
    -- `D` with itself
    · subst h₁ h₂
      refine ⟨rfl, ?_⟩
      have hp₁U := hsp.U_subset (hsp.D_subset p₁ hp₁).1
      have hp₂U := hsp.U_subset (hsp.D_subset p₂ hp₂).1
      have htp₁U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₁ hp₁).1)
      have htp₂U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₂ hp₂).1)
      rcases hc₁ with hc₁ | ⟨c₁, hc₁, rfl⟩ <;> rcases hc₂ with hc₂ | ⟨c₂, hc₂, rfl⟩
      · exact (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U p₂ hp₂U he).2
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U (t p₂) htp₂U he).2.2
        exact (hsp.t_D p₂ hp₂ (this ▸ hp₁)).elim
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U p₂ hp₂U he).2.2
        exact (hsp.t_D p₁ hp₁ (this ▸ hp₂)).elim
      · obtain ⟨-, rfl, h⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U (t p₂) htp₂U he
        exact ⟨rfl, by rw [← hsp.t_t p₁, h, hsp.t_t]⟩
    -- `D` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- an old family against the new ones
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    -- two old families
    · exact hS.inj F₁ hF₁' F₂ hF₂' c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he
  dense g hg W hW hgW := by
    rcases hg with hg | ⟨c, hc, rfl⟩
    · obtain ⟨a, ha, b, hb, hQ⟩ := hS.dense g hg W hW hgW
      exact ⟨a, ha, b, hb, Q_step hS hF hx hsp hQ⟩
    let A := c.1 ⁻¹' W ∩ U
    have hA : IsOpen A := (hW.preimage c.1.continuous).inter hsp.isClopen_U.isOpen
    have hxA : x ∈ A := ⟨hgW, hsp.mem_U⟩
    obtain ⟨y, ⟨hyA, htyA⟩, hyx⟩ := hiso x (A ∩ t ⁻¹' A) (hA.inter (hA.preimage t.continuous))
      ⟨hxA, by simpa [hsp.t_x] using hxA⟩
    obtain ⟨d, hdD, hdA, htdA⟩ : ∃ d ∈ D, d ∈ A ∧ t d ∈ A := by
      rcases hsp.cover y hyA.2 hyx with h | h
      · exact ⟨y, h, hyA, htyA⟩
      · exact ⟨t y, h, htyA, by rwa [hsp.t_t]⟩
    refine ⟨c.1 d, hdA.1, c.1 (t d), htdA.1, Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)),
      c, Or.inl hc, tcopy t c, Or.inr (mem_image_of_mem _ hc), d, hdD, rfl, rfl, ?_⟩⟩
    simp only [tcopy]
    generalize c.2 = u
    revert u
    decide

end Step

/-- Every well-formed state can be extended to a well-formed state colouring a given point. -/
theorem exists_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D)
    {S : State X} (hS : WF S) (g : X) : ∃ S', WF S' ∧ Le S S' ∧ g ∈ S'.K := by
  rcases hS.cover g with hg | ⟨F, hF, c, hc, p, hp, rfl⟩
  · exact ⟨S, hS, Le.refl S, hg⟩
  obtain ⟨t, U, D, hsp⟩ := hsplit F.P (hS.isOpen F hF) p hp
  exact ⟨step S F p t U D, wf_step hS hF hp hsp hiso, le_step hS hF hp hsp,
    Or.inr ⟨c, hc, rfl⟩⟩

/-- The initial state: one family, the whole space with the identity copy. -/
def initState (X : Type*) [TopologicalSpace X] : State X :=
  ⟨{⟨univ, {(ContinuousMap.id X, 0)}⟩}, ∅, fun _ => 0⟩

/-- The initial state is well formed. -/
theorem wf_initState : WF (initState X) where
  isOpen F hF := by
    simp only [initState, mem_singleton_iff] at hF
    subst hF
    exact isOpen_univ
  cover g := Or.inr ⟨_, rfl, _, rfl, g, mem_univ g, rfl⟩
  notMemK _ _ _ _ _ _ h := h
  inj F hF F' hF' c hc c' hc' p _ p' _ he := by
    simp only [initState, mem_singleton_iff] at hF hF'
    subst hF hF'
    simp only [mem_singleton_iff] at hc hc'
    subst hc hc'
    exact ⟨rfl, rfl, he⟩
  dense _ h := h.elim

/-- A countable space without isolated points, in which every open set can be split at each
of its points, is resolvable. -/
theorem isResolvableSpace_of_split [Countable X] [Nonempty X]
    (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D) :
    TopologyByExample.OpenProblems.IsResolvableSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose nxt hnxt using fun (S : {S : State X // WF S}) (g : X) =>
    exists_step hiso hsplit S.property g
  let seq : ℕ → {S : State X // WF S} := fun n =>
    Nat.rec ⟨initState X, wf_initState⟩ (fun n S => ⟨nxt S (e n), (hnxt S (e n)).1⟩) n
  have hseq : ∀ n, seq (n + 1) = ⟨nxt (seq n) (e n), (hnxt (seq n) (e n)).1⟩ := fun _ => rfl
  have hle : ∀ n m, n ≤ m → Le (seq n).val (seq m).val := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Le.refl _
    | succ m _ ih => exact ih.trans (by rw [hseq]; exact (hnxt (seq m) (e m)).2.1)
  have hmem : ∀ n, e n ∈ (seq (n + 1)).val.K := fun n => by
    rw [hseq]
    exact (hnxt (seq n) (e n)).2.2
  let k : X → ℕ := Function.surjInv he
  have hk : ∀ g, g ∈ (seq (k g + 1)).val.K := fun g => by
    simpa [k, Function.surjInv_eq he g] using hmem (k g)
  let col : X → ZMod 2 := fun g => (seq (k g + 1)).val.col g
  have hcol : ∀ g m, k g + 1 ≤ m → (seq m).val.col g = col g := fun g m hm =>
    (hle _ _ hm).col_eq g (hk g)
  have hfinal : ∀ n a b δ, Q (seq n).val a b δ → col a + col b = δ := by
    intro n a b δ hQ
    let m := max n (max (k a + 1) (k b + 1))
    have hQm := (hle n m (le_max_left _ _)).Q_mono a b δ hQ
    have ham : k a + 1 ≤ m := (le_max_left _ _).trans (le_max_right _ _)
    have hbm : k b + 1 ≤ m := (le_max_right _ _).trans (le_max_right _ _)
    have haK : a ∈ (seq m).val.K := (hle _ _ ham).K_subset (hk a)
    rcases hQm with ⟨-, -, h⟩ | ⟨F, hF, c, hc, -, -, p, hp, rfl, -, -⟩
    · rw [← hcol a m ham, ← hcol b m hbm, h]
    · exact ((seq m).property.notMemK F hF c hc p hp haK).elim
  have hsplit01 : ∀ u v : ZMod 2, u + v = 1 → (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0) := by decide
  have hboth : ∀ W : Set X, IsOpen W → W.Nonempty →
      (∃ a ∈ W, col a = 0) ∧ ∃ b ∈ W, col b = 1 := by
    rintro W hW ⟨g, hg⟩
    obtain ⟨a, ha, b, hb, hQ⟩ := (seq (k g + 1)).property.dense g (hk g) W hW hg
    rcases hsplit01 _ _ (hfinal (k g + 1) a b 1 hQ) with ⟨h0, h1⟩ | ⟨h1, h0⟩
    · exact ⟨⟨a, ha, h0⟩, b, hb, h1⟩
    · exact ⟨⟨b, hb, h0⟩, a, ha, h1⟩
  refine ⟨{g | col g = 0}, {g | col g = 1}, ?_, ?_, ?_⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨a, ha, h⟩ := (hboth W hW hne).1
    exact ⟨a, ha, h⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨b, hb, h⟩ := (hboth W hW hne).2
    exact ⟨b, hb, h⟩
  · refine disjoint_left.2 fun g h0 h1 => ?_
    have : (0 : ZMod 2) = 1 := (show col g = 0 from h0).symm.trans h1
    exact absurd this (by decide)

end TopologyByExample.ResolvableSplit
