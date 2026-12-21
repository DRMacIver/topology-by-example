/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Colour

/-!
# Splitting countable relations on the reals

A row at a node depends on earlier colours. The countable relation recording
the first directions at that node can be computed before choosing the colour
there. This allows a recursion avoiding a countable set of indices at each step.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Cardinal

namespace TopologyByExample.BinarySplitting

/-- A real used as an index. -/
abbrev Code := Set ℕ

/-- The image under a relation. -/
def numbers (R : Set (Code × ℕ)) (P : Set Code) : Set ℕ :=
  {n | ∃ a ∈ P, (a, n) ∈ R}

/-- The real `r` gives both colours infinitely often on every infinite image
of the indicated trace. -/
def SplitsImage (r : ℕ → Bool) (R : Set (Code × ℕ)) (P : Set Code) : Prop :=
  (numbers R P).Infinite → ∀ e : Bool, {n ∈ numbers R P | r n = e}.Infinite

/-- A family of colourings together with countable exceptions for each
countable relation. -/
structure Rows where
  /-- The splitting reals. -/
  row : Code → ℕ → Bool
  /-- The indices excepted for a given relation. -/
  bad : Set (Code × ℕ) → Set Code
  /-- Countable relations except only countably many indices. -/
  small : ∀ R, R.Countable → (bad R).Countable

/-- Simultaneous splitting for two traces on a countable closed set of reals. -/
def Rows.Splitting (S : Rows) : Prop :=
  ∀ (P Q : Set Code) (H : Finset Code → Set Code), (∀ F, (H F).Countable) →
    ∃ L : Set Code, L.Countable ∧ (∀ F : Finset Code, (↑F : Set Code) ⊆ L → H F ⊆ L) ∧
    ∀ R : Set (Code × ℕ), R.Countable → ∀ i ∉ L, i ∉ S.bad R →
      SplitsImage (S.row i) R (P ∩ L) ∧ SplitsImage (S.row i) R (Q ∩ L)

/-- One real code per node and next bit. -/
abbrev Label := (Node × Bool) ↪ Code

/-- The next-bit information on the branch at this level. -/
def token (x : Branch) (i : OmegaOne) : Node × Bool :=
  (path x i, x.bit i)

/-- A branch diverging from a node at this level bears this next-bit token. -/
def opposite (t : Node) (j : Iio t.1) : Node × Bool :=
  (ancestor t j, !t.2 j)

/-- The first divergence from a node. -/
theorem diverges {x : Branch} {t : Node} (h : path x t.1 ≠ t) :
    ∃ j : Iio t.1, token x j.val = opposite t j := by
  let S := {j : Iio t.1 | x.bit j.val ≠ t.2 j}
  have hs : S.Nonempty := by
    by_contra hn
    exact h (congrArg (Sigma.mk t.1) (funext fun j ↦ by_contra fun hj ↦ hn ⟨j, hj⟩))
  let j := wellFounded_lt.min S hs
  refine ⟨j, Prod.ext ?_ ?_⟩
  · change path x j.val = ancestor t j
    refine congrArg (Sigma.mk j.val) (funext fun k ↦ ?_)
    exact by_contra fun hk ↦ wellFounded_lt.not_lt_min S
      (show (⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩ :
        Iio t.1) ∈ S from hk) k.property
  · have hne : x.bit j.val ≠ t.2 j := wellFounded_lt.min_mem S hs
    change x.bit j.val = !t.2 j
    cases hx : x.bit j.val <;> cases ht : t.2 j <;> simp_all

/-- A path agrees with the node's bits below its divergence. -/
theorem bits_before {x : Branch} {t : Node} {j : Iio t.1}
    (h : token x j.val = opposite t j) (k : Iio t.1) (hk : k < j) : x.bit k.val = t.2 k := by
  have he : path x j.val = ancestor t j := congrArg Prod.fst h
  have eq : (fun s : Iio j.val ↦ x.bit s.val) = (ancestor t j).2 :=
    eq_of_heq (Sigma.mk.inj he).2
  exact congrFun eq ⟨k.val, hk⟩

/-- A node on the branch at a later level would contradict the indicated divergence. -/
theorem off_after {x : Branch} {t : Node} {j : Iio t.1}
    (h : token x j.val = opposite t j) (k : Iio t.1) (hk : j < k) :
    path x k.val ≠ ancestor t k := by
  intro he
  have eq : (fun s : Iio k.val ↦ x.bit s.val) = (ancestor t k).2 :=
    eq_of_heq (Sigma.mk.inj he).2
  have h₁ : x.bit j.val = t.2 j := congrFun eq ⟨j.val, hk⟩
  have h₂ : x.bit j.val = !t.2 j := congrArg Prod.snd h
  simp [h₁] at h₂

namespace Colouring

private theorem read_eq_on_ancestors {D E : Colouring} {x y : Branch}
    {t : Node} (hn : D.num = E.num)
    (hp : ∀ j : Iio t.1, D.paint (ancestor t j) = E.paint (ancestor t j))
    (halign : ∀ j : Iio t.1,
      (path x j.val = ancestor t j ∧ path y j.val = ancestor t j ∧ x.bit j.val = y.bit j.val) ∨
      (path x j.val ≠ ancestor t j ∧ path y j.val ≠ ancestor t j)) (j : Iio t.1) :
    D.read x (ancestor t j) = E.read y (ancestor t j) := by
  induction j using WellFoundedLT.induction with
  | ind j ih =>
    rcases halign j with ⟨hx, hy, he⟩ | ⟨hx, hy⟩
    · exact (congrArg (D.read x) hx.symm).trans
        ((D.along x _).trans (he.trans ((E.along y _).symm.trans (congrArg (E.read y) hy))))
    rw [D.off (t := ancestor t j) hx, E.off (t := ancestor t j) hy, hp j]
    have hd : D.disagreements x (ancestor t j) = E.disagreements y (ancestor t j) := by
      have hr (k : Iio (ancestor t j).1) :
          D.read x (ancestor (ancestor t j) k) = E.read y (ancestor (ancestor t j) k) :=
        ih ⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩ k.property
      ext n
      simp only [disagreements, mem_ofPred_eq, hn, hr]
    rw [hd]

/-- Equal first divergences give identical sets of disagreement numbers. -/
theorem same_direction {D : Colouring} {x y : Branch} {t : Node} {j : Iio t.1}
    (hx : token x j.val = opposite t j) (hy : token y j.val = opposite t j) :
    D.disagreements x t = D.disagreements y t := by
  have ha (k : Iio t.1) :
      (path x k.val = ancestor t k ∧ path y k.val = ancestor t k ∧ x.bit k.val = y.bit k.val) ∨
      (path x k.val ≠ ancestor t k ∧ path y k.val ≠ ancestor t k) := by
    rcases lt_trichotomy k j with hk | rfl | hk
    · have ha' (z : Branch) (hz : token z j.val = opposite t j) :
          path z k.val = ancestor t k := by
        refine congrArg (Sigma.mk k.val) (funext fun i ↦ ?_)
        exact bits_before hz ⟨i.val, lt_trans (mem_Iio.mp i.property)
          (mem_Iio.mp k.property)⟩ (lt_trans (mem_Iio.mp i.property) (show k.val < j.val from hk))
      exact Or.inl ⟨ha' x hx, ha' y hy, (bits_before hx k hk).trans (bits_before hy k hk).symm⟩
    · exact Or.inl ⟨congrArg Prod.fst hx, congrArg Prod.fst hy,
        congrArg Prod.snd (hx.trans hy.symm)⟩
    · exact Or.inr ⟨off_after hx k hk, off_after hy k hk⟩
  have hr := read_eq_on_ancestors (D := D) (E := D) rfl (fun _ ↦ rfl) ha
  ext n
  simp only [disagreements, mem_ofPred_eq, hr]

/-- The countable relation coding all first disagreement numbers at a given node. -/
def relation (D : Colouring) (e : Label) (t : Node) : Set (Code × ℕ) :=
  ⋃ j : Iio t.1, {p | ∃ x, token x j.val = opposite t j ∧
    p = (e (opposite t j), sInf (D.disagreements x t))}

/-- For each possible first ordinal of divergence there is at most one number. -/
theorem countable_relation (D : Colouring) (e : Label) (t : Node) :
    (D.relation e t).Countable := by
  have : Countable (Iio t.1) := (OmegaOne.countable_Iio _).to_subtype
  apply countable_iUnion
  intro j
  apply Set.Subsingleton.countable
  rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
  rw [same_direction hx hy]

/-- Computing this relation never needs the colour being chosen. -/
theorem relation_eq {D E : Colouring} (e : Label) (t : Node) (hn : D.num = E.num)
    (hp : ∀ j : Iio t.1, D.paint (ancestor t j) = E.paint (ancestor t j)) :
    D.relation e t = E.relation e t := by
  have hd (x : Branch) : D.disagreements x t = E.disagreements x t := by
    have ha (k : Iio t.1) :
        (path x k.val = ancestor t k ∧ path x k.val = ancestor t k ∧ x.bit k.val = x.bit k.val) ∨
        (path x k.val ≠ ancestor t k ∧ path x k.val ≠ ancestor t k) := by
      by_cases h : path x k.val = ancestor t k <;> simp [h]
    have hr := read_eq_on_ancestors hn hp ha
    ext n
    simp only [disagreements, mem_ofPred_eq, hn, hr]
  simp only [relation, hd]

end Colouring

/-- Code branches, node labels and pairwise disjoint uncountable sets of
indices for all the nodes. -/
theorem exists_codes (hc : (2 : Cardinal.{0}) ^ ℵ₁ = 𝔠) :
    Nonempty (Branch ↪ Code) ∧ Nonempty Label ∧ Nonempty ((Node × OmegaOne) ↪ Code) := by
  have hb : #Branch = 𝔠 := card_branch.trans hc
  have ho : #OmegaOne ≤ 𝔠 := by
    change #((Ordinal.omega 1 : Ordinal.{0}).ToType) ≤ 𝔠
    rw [Cardinal.mk_toType, Ordinal.card_omega]
    exact aleph_one_le_continuum
  have hn : #Node ≤ 𝔠 := by
    have hs : Surjective (fun p : Branch × OmegaOne ↦ path p.1 p.2) := by
      rintro ⟨i, s⟩
      refine ⟨(⟨fun j ↦ if h : j < i then s ⟨j, h⟩ else false⟩, i), ?_⟩
      exact congrArg (Sigma.mk i) (funext fun j ↦ dite_eq_left (mem_Iio.mp j.property))
    apply (mk_le_of_surjective hs).trans
    rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le aleph0_le_continuum hb.le ho
  refine ⟨(le_def _ _).mp ?_, (le_def _ _).mp ?_, (le_def _ _).mp ?_⟩
  · rw [hb, mk_set_nat]
  · rw [mk_prod, lift_id, lift_id, mk_set_nat]
    exact mul_le_of_le aleph0_le_continuum hn (mk_le_aleph0.trans aleph0_le_continuum)
  · rw [mk_prod, lift_id, lift_id, mk_set_nat]
    exact mul_le_of_le aleph0_le_continuum hn ho

/-- Recursively assign fresh colours using the pool of indices at each node. -/
theorem Rows.assign (S : Rows) (e : Label) (pool : (Node × OmegaOne) ↪ Code) :
    ∃ (D : Colouring) (a : Node ↪ Code), (∀ t, D.paint t = S.row (a t)) ∧
      ∀ t, a t ∉ S.bad (D.relation e t) := by
  have hc (i : OmegaOne) : Countable (Iio i) := (OmegaOne.countable_Iio _).to_subtype
  choose num hnum using fun i : OmegaOne ↦ Countable.exists_injective_nat (Iio i)
  let mkD (f : Node → OmegaOne) : Colouring :=
    ⟨fun i ↦ ⟨num i, hnum i⟩, fun t ↦ S.row (pool (t, f t))⟩
  have fresh (D : Colouring) (t : Node) : ∃ j, pool (t, j) ∉ S.bad (D.relation e t) := by
    by_contra! h
    have hf := S.small _ (D.countable_relation e t)
    have hi : Injective (fun j ↦ pool (t, j)) :=
      fun _ _ he ↦ (Prod.mk.inj (pool.injective he)).2
    have hpre := hf.preimage hi
    apply not_countable (α := OmegaOne)
    exact countable_univ_iff.mp (hpre.mono fun j _ ↦ h j)
  let prior (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → OmegaOne)
      (t : Node) := if h : t.1 < i then prev t.1 h t else ⊥
  let step (i : OmegaOne) (prev : ∀ j : OmegaOne, j < i → Node → OmegaOne)
      (t : Node) := (fresh (mkD (prior i prev)) t).choose
  let stages : OmegaOne → Node → OmegaOne := wellFounded_lt.fix step
  have he (i : OmegaOne) : stages i = step i (fun j _ ↦ stages j) :=
    wellFounded_lt.fix_eq step i
  let f (t : Node) := stages t.1 t
  let a : Node ↪ Code :=
    ⟨fun t ↦ pool (t, f t), fun _ _ h ↦ (Prod.mk.inj (pool.injective h)).1⟩
  refine ⟨mkD f, a, fun _ ↦ rfl, fun t ↦ ?_⟩
  let g := prior t.1 (fun j _ ↦ stages j)
  have hp (j : Iio t.1) :
      (mkD f).paint (ancestor t j) = (mkD g).paint (ancestor t j) := by
    have hg : g (ancestor t j) = f (ancestor t j) := dite_eq_left j.property
    change S.row (pool (_, f _)) = S.row (pool (_, g _))
    rw [hg]
  rw [Colouring.relation_eq (D := mkD f) (E := mkD g) e t rfl hp]
  change pool (t, stages t.1 t) ∉ _
  rw [he t.1]
  exact (fresh (mkD g) t).choose_spec

end TopologyByExample.BinarySplitting
