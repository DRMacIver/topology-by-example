/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ThinTreeSides
public import Mathlib.Order.CompleteBooleanAlgebra
import Mathlib.SetTheory.Ordinal.Basic

/-!
# The tree of a complete Boolean algebra that is countably distributive

Let `B` be an atomless complete Boolean algebra whose antichains have at most `ℵ₁` members and which
satisfies the distributive law for `ℕ`-indexed families of covers with `ℵ₁` members. There is a
least length for which the distributive law fails, and a family of covers of this length that no
nonzero element below some element `b` decides. The decisions of the initial segments of the family
form a tree with levels of size at most `ℵ₁`, and no countable set of levels is cofinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThinTrees

variable {B : Type} [CompleteBooleanAlgebra B] {I : Type}

/-- An element below a join meets one of the joined elements. -/
theorem exists_inf_ne_bot {ι : Sort*} {f : ι → B} {b : B} (hb : b ≠ ⊥) (h : b ≤ ⨆ i, f i) :
    ∃ i, b ⊓ f i ≠ ⊥ := by
  by_contra hc
  push Not at hc
  refine hb ?_
  rw [← inf_eq_left.2 h, inf_iSup_eq]
  simp [hc]

/-- Below every nonzero element, a `J`-indexed family of covers with members indexed by `I` can be
decided. -/
def Distributive (I B : Type) [CompleteBooleanAlgebra B] (J : Type) : Prop :=
  ∀ f : J → I → B, (∀ j, ⨆ i, f j i = ⊤) → ∀ b, b ≠ ⊥ → ∃ a, a ≠ ⊥ ∧ a ≤ b ∧ ∀ j, ∃ i, a ≤ f j i

theorem Distributive.of_surjective {J J' : Type} (h : Distributive I B J) {g : J → J'}
    (hg : Function.Surjective g) : Distributive I B J' := by
  intro f hf b hb
  obtain ⟨a, ha, hab, h⟩ := h (fun j ↦ f (g j)) (fun j ↦ hf _) b hb
  refine ⟨a, ha, hab, fun j ↦ ?_⟩
  obtain ⟨j, rfl⟩ := hg j
  exact h j

/-- The usual form of the distributive law. -/
theorem distributive_nat (h : ∀ f : ℕ → I → B, (∀ n, ⨆ i, f n i = ⊤) →
    ⨆ g : ℕ → I, ⨅ n, f n (g n) = ⊤) : Distributive I B ℕ := by
  intro f hf b hb
  obtain ⟨g, hg⟩ := exists_inf_ne_bot hb ((h f hf).symm ▸ le_top)
  exact ⟨_, hg, inf_le_left, fun n ↦ ⟨g n, inf_le_right.trans (iInf_le _ n)⟩⟩

theorem Distributive.of_countable [Nonempty I] (h : Distributive I B ℕ) {J : Type} [Countable J] :
    Distributive I B J := by
  intro f hf b hb
  obtain ⟨c, hc⟩ := Countable.exists_injective_nat J
  obtain ⟨a, ha, hab, h⟩ := h (Function.extend c f fun _ _ ↦ ⊤) (fun n ↦ by
    by_cases hn : ∃ j, c j = n
    · obtain ⟨j, rfl⟩ := hn
      rw [hc.extend_apply]
      exact hf j
    · rw [Function.extend_apply' _ _ _ hn]
      exact iSup_const) b hb
  refine ⟨a, ha, hab, fun j ↦ ?_⟩
  have := h (c j)
  rwa [hc.extend_apply] at this

/-- An algebra without atoms does not decide all its elements. -/
theorem not_distributive (hat : ∀ b : B, b ≠ ⊥ → ∃ a, a ≠ ⊥ ∧ a < b) (h01 : (⊥ : B) ≠ ⊤)
    (hI : Nontrivial I) : ¬ Distributive I B B := by
  classical
  intro h
  obtain ⟨i, j, hij⟩ := hI
  obtain ⟨a, ha, -, h⟩ := h (fun b l ↦ if l = i then b else bᶜ) (fun b ↦ by
    refine top_unique ((sup_compl_eq_top (x := b)).ge.trans (sup_le ?_ ?_))
    · exact le_iSup_of_le i (by simp)
    · exact le_iSup_of_le j (by simp [hij.symm])) ⊤ h01.symm
  obtain ⟨c, hc, hca⟩ := hat a ha
  obtain ⟨l, hl⟩ := h c
  by_cases hli : l = i
  · rw [ite_eq_left hli] at hl
    exact hca.not_ge hl
  · rw [ite_eq_right hli] at hl
    exact hc (by simpa using hca.le.trans hl)

variable (B) in
/-- Sets of pairwise disjoint nonzero elements have at most `ℵ₁` members. -/
def SmallAntichains : Prop := ∀ A : Set B, (∀ a ∈ A, a ≠ ⊥) →
  (∀ a ∈ A, ∀ b ∈ A, a ≠ b → a ⊓ b = ⊥) → #A ≤ ℵ₁

/-- Every dense set contains the nonzero members of a partition indexed by `I`. -/
theorem exists_partition (hB : SmallAntichains B) (hI : #I = ℵ₁) {D : Set B}
    (h0 : ∀ a ∈ D, a ≠ ⊥) (hD : ∀ b : B, b ≠ ⊥ → ∃ a ∈ D, a ≤ b) :
    ∃ g : I → B, ⨆ i, g i = ⊤ ∧ (∀ i, g i ≠ ⊥ → g i ∈ D) ∧
      ∀ i j, g i ⊓ g j ≠ ⊥ → g i = g j := by
  classical
  let S : Set (Set B) := {A | A ⊆ D ∧ ∀ a ∈ A, ∀ b ∈ A, a ≠ b → a ⊓ b = ⊥}
  obtain ⟨A, hA⟩ : ∃ A, Maximal (· ∈ S) A := by
    apply zorn_subset
    intro c hcS hch
    refine ⟨⋃₀ c, ⟨sUnion_subset fun s hs ↦ (hcS hs).1, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    rintro x ⟨s, hs, hxs⟩ y ⟨t, ht, hyt⟩ hxy
    rcases hch.total hs ht with h | h
    · exact (hcS ht).2 x (h hxs) y hyt hxy
    · exact (hcS hs).2 x hxs y (h hyt) hxy
  have hsup : sSup A = ⊤ := by
    by_contra hne
    obtain ⟨a, haD, ha⟩ := hD (sSup A)ᶜ (by simpa using hne)
    have hd (b) (hb : b ∈ A) : a ⊓ b = ⊥ :=
      disjoint_iff.1 ((le_compl_iff_disjoint_right.1 ha).mono_right (le_sSup hb))
    have hins : insert a A ∈ S := by
      refine ⟨insert_subset haD hA.1.1, ?_⟩
      rintro x (rfl | hx) y (rfl | hy) hxy
      · exact (hxy rfl).elim
      · exact hd y hy
      · rw [inf_comm]
        exact hd x hx
      · exact hA.1.2 x hx y hy hxy
    have haA : a ∈ A := hA.2 hins (subset_insert _ _) (mem_insert _ _)
    exact h0 a haD (by simpa using hd a haA)
  obtain ⟨e⟩ : #A ≤ #I := hI ▸ hB A (fun a ha ↦ h0 a (hA.1.1 ha)) hA.1.2
  have hg (i : I) : Function.extend e Subtype.val (fun _ ↦ ⊥) i = ⊥ ∨
      Function.extend e Subtype.val (fun _ ↦ ⊥) i ∈ A := by
    by_cases hi : ∃ a, e a = i
    · obtain ⟨a, rfl⟩ := hi
      rw [e.injective.extend_apply]
      exact .inr a.property
    · exact .inl (Function.extend_apply' _ _ _ hi)
  refine ⟨Function.extend e Subtype.val fun _ ↦ ⊥,
    top_unique (hsup.ge.trans (sSup_le fun a ha ↦ ?_)),
    fun i hi ↦ hA.1.1 ((hg i).resolve_left hi), fun i j hij ↦ ?_⟩
  · exact le_iSup_of_le (e ⟨a, ha⟩)
      (e.injective.extend_apply Subtype.val (fun _ ↦ ⊥) ⟨a, ha⟩).ge
  · by_contra hne
    exact hij (hA.1.2 _ ((hg i).resolve_left fun h ↦ hij (by simp [h])) _
      ((hg j).resolve_left fun h ↦ hij (by simp [h])) hne)

/-- If the distributive law fails for some index set, then there is a shortest well-ordered index
set for which it fails. -/
theorem exists_least {J : Type} (h : ¬ Distributive I B J) :
    ∃ (W : Type) (_ : LinearOrder W) (_ : WellFoundedLT W), ¬ Distributive I B W ∧
      ∀ x : W, Distributive I B (Iio x) := by
  classical
  let _ : LinearOrder J := IsWellOrder.linearOrder (WellOrderingRel : J → J → Prop)
  have : WellFoundedLT J := ⟨(IsWellOrder.wf (r := (WellOrderingRel : J → J → Prop))).apply⟩
  by_cases hJ : ∀ x : J, Distributive I B (Iio x)
  · exact ⟨J, inferInstance, inferInstance, h, hJ⟩
  push Not at hJ
  have hJ' : {x : J | ¬ Distributive I B (Iio x)}.Nonempty := hJ
  let x := wellFounded_lt.min {x : J | ¬ Distributive I B (Iio x)} hJ'
  refine ⟨Iio x, inferInstance, inferInstance, wellFounded_lt.min_mem _ hJ', fun y ↦ ?_⟩
  by_contra hy
  refine wellFounded_lt.not_lt_min {x : J | ¬ Distributive I B (Iio x)} (x := y.val)
    (fun hd ↦ hy ?_) y.property
  exact hd.of_surjective (g := fun z ↦ ⟨⟨z.val, lt_trans (mem_Iio.1 z.property)
    (mem_Iio.1 y.property)⟩, z.property⟩) fun z ↦ ⟨⟨z.val.val, z.property⟩, rfl⟩

/-- A family of covers of least length that cannot be decided below `b`. -/
structure BadMatrix (W : Type) [LinearOrder W] (I B : Type) [CompleteBooleanAlgebra B] where
  /-- The covers. -/
  cover : W → I → B
  /-- The element below which nothing decides all covers. -/
  base : B
  base_ne : base ≠ ⊥
  bounded : CountablyBounded W
  disjoint : ∀ x i j, cover x i ⊓ cover x j ≠ ⊥ → cover x i = cover x j
  iSup_eq : ∀ x, ⨆ i, cover x i = ⊤
  distributive : ∀ x : W, Distributive I B (Iio x)
  bad : ∀ a, a ≠ ⊥ → a ≤ base → ∃ x, ∀ i, ¬ a ≤ cover x i

theorem exists_badMatrix (hB : SmallAntichains B) (hI : #I = ℵ₁) (hN : Distributive I B ℕ)
    (hat : ∀ b : B, b ≠ ⊥ → ∃ a, a ≠ ⊥ ∧ a < b) (h01 : (⊥ : B) ≠ ⊤) :
    ∃ (W : Type) (_ : LinearOrder W) (_ : WellFoundedLT W), Nonempty (BadMatrix W I B) := by
  classical
  have hI2 : Nontrivial I := by
    rw [← one_lt_iff_nontrivial, hI]
    exact one_lt_aleph0.trans aleph0_lt_aleph_one
  obtain ⟨W, _, _, hW, hx⟩ := exists_least (not_distributive hat h01 hI2)
  refine ⟨W, inferInstance, inferInstance, ?_⟩
  have hbdd : CountablyBounded W := by
    intro S hS
    by_contra hc
    push Not at hc
    refine hW fun f hf b hb ↦ ?_
    let D (s : W) : Set B := {a | a ≠ ⊥ ∧ ∀ x ≤ s, ∃ i, a ≤ f x i}
    have hD (s : W) (b : B) (hb : b ≠ ⊥) : ∃ a ∈ D s, a ≤ b := by
      obtain ⟨a, ha, hab, h⟩ := hx s (fun y ↦ f y) (fun y ↦ hf _) b hb
      obtain ⟨i, hi⟩ := exists_inf_ne_bot ha ((hf s).symm ▸ le_top)
      refine ⟨_, ⟨hi, fun x hxs ↦ ?_⟩, inf_le_left.trans hab⟩
      rcases hxs.eq_or_lt with rfl | hlt
      · exact ⟨i, inf_le_right⟩
      · obtain ⟨j, hj⟩ := h ⟨x, hlt⟩
        exact ⟨j, inf_le_left.trans hj⟩
    choose g hg hgD _ using fun s ↦ exists_partition hB hI (fun a (ha : a ∈ D s) ↦ ha.1) (hD s)
    have := hS.to_subtype
    obtain ⟨a, ha, hab, h⟩ := hN.of_countable (J := S) (fun s ↦ g s) (fun s ↦ hg s) b hb
    refine ⟨a, ha, hab, fun x ↦ ?_⟩
    obtain ⟨s, hs, hxs⟩ := hc x
    obtain ⟨i, hi⟩ := h ⟨s, hs⟩
    obtain ⟨j, hj⟩ := (hgD s i (ne_bot_of_le_ne_bot ha hi)).2 x hxs
    exact ⟨j, hi.trans hj⟩
  unfold Distributive at hW
  push Not at hW
  obtain ⟨f, hf, b, hb, hbad⟩ := hW
  choose g hg hgD hgd using fun x ↦ exists_partition hB hI
    (D := {a | a ≠ ⊥ ∧ ∃ i, a ≤ f x i}) (fun a ha ↦ ha.1) (fun b hb ↦ by
      obtain ⟨i, hi⟩ := exists_inf_ne_bot hb ((hf x).symm ▸ le_top)
      exact ⟨_, ⟨hi, i, inf_le_right⟩, inf_le_left⟩)
  refine ⟨⟨g, b, hb, hbdd, hgd, hg, hx, fun a ha hab ↦ ?_⟩⟩
  obtain ⟨x, hx⟩ := hbad a ha hab
  refine ⟨x, fun i hi ↦ ?_⟩
  obtain ⟨j, hj⟩ := (hgD x i (ne_bot_of_le_ne_bot ha hi)).2
  exact hx j (hi.trans hj)

namespace BadMatrix

variable {W : Type} [LinearOrder W] (M : BadMatrix W I B)

/-- The element that decides the covers below `x` according to `s`. -/
def cell (x : W) (s : W → I) : B := M.base ⊓ ⨅ y : Iio x, M.cover y (s y)

theorem cell_le_base (x : W) (s : W → I) : M.cell x s ≤ M.base := inf_le_left

theorem cell_le {x y : W} (h : y < x) (s : W → I) : M.cell x s ≤ M.cover y (s y) :=
  inf_le_right.trans (iInf_le (fun y : Iio x ↦ M.cover y (s y)) ⟨y, h⟩)

theorem le_cell {x : W} {s : W → I} {a : B} (h : a ≤ M.base)
    (h' : ∀ y < x, a ≤ M.cover y (s y)) : a ≤ M.cell x s :=
  le_inf h (le_iInf fun y ↦ h' y y.property)

theorem cell_anti {x y : W} (h : x ≤ y) (s : W → I) : M.cell y s ≤ M.cell x s :=
  M.le_cell (M.cell_le_base _ _) fun _ hz ↦ M.cell_le (hz.trans_le h) s

theorem cell_eq {x : W} {s s' : W → I} (h : M.cell x s ⊓ M.cell x s' ≠ ⊥) :
    M.cell x s = M.cell x s' := by
  have h1 (y) (hy : y < x) : M.cover y (s y) = M.cover y (s' y) :=
    M.disjoint y _ _ (ne_bot_of_le_ne_bot h (inf_le_inf (M.cell_le hy s) (M.cell_le hy s')))
  exact (M.le_cell (M.cell_le_base _ _) fun y hy ↦ h1 y hy ▸ M.cell_le hy s).antisymm
    (M.le_cell (M.cell_le_base _ _) fun y hy ↦ h1 y hy ▸ M.cell_le hy s')

theorem exists_cell [Nonempty I] {a : B} (ha : a ≠ ⊥) (hab : a ≤ M.base) (x : W) :
    ∃ s, a ⊓ M.cell x s ≠ ⊥ := by
  classical
  obtain ⟨c, hc, hca, h⟩ := M.distributive x (fun y ↦ M.cover y) (fun y ↦ M.iSup_eq _) a ha
  choose s hs using h
  refine ⟨fun y ↦ if h : y < x then s ⟨y, h⟩ else Classical.arbitrary I,
    ne_bot_of_le_ne_bot hc (le_inf hca (M.le_cell (hca.trans hab) fun y hy ↦ ?_))⟩
  simpa only [dite_eq_left hy] using hs ⟨y, hy⟩

/-- The nodes of the tree of decisions. -/
@[ext] structure Node where
  /-- The length of the decided initial segment. -/
  level : W
  /-- The element that decides it. -/
  val : B
  ne_bot : val ≠ ⊥
  exists_eq : ∃ s, val = M.cell level s

/-- Longer decisions are larger. -/
instance instPartialOrderNode : PartialOrder M.Node where
  le p q := p.level ≤ q.level ∧ q.val ≤ p.val
  le_refl _ := ⟨le_rfl, le_rfl⟩
  le_trans _ _ _ h h' := ⟨h.1.trans h'.1, h'.2.trans h.2⟩
  le_antisymm _ _ h h' := Node.ext (h.1.antisymm h'.1) (h'.2.antisymm h.2)

variable {M}

theorem Node.le_def {p q : M.Node} : p ≤ q ↔ p.level ≤ q.level ∧ q.val ≤ p.val := Iff.rfl

theorem Node.val_le_base (p : M.Node) : p.val ≤ M.base := by
  obtain ⟨s, hs⟩ := p.exists_eq
  exact hs ▸ M.cell_le_base _ _

/-- A node on a lower level that meets a node is below it. -/
theorem Node.le_of_inf_ne_bot {p q : M.Node} (h : p.level ≤ q.level) (hpq : p.val ⊓ q.val ≠ ⊥) :
    p ≤ q := by
  obtain ⟨s, hs⟩ := p.exists_eq
  obtain ⟨s', hs'⟩ := q.exists_eq
  have h1 := M.cell_anti h s'
  refine ⟨h, ?_⟩
  rw [hs, hs'] at hpq ⊢
  exact h1.trans (M.cell_eq (ne_bot_of_le_ne_bot hpq (inf_le_inf le_rfl h1))).ge

theorem exists_node [Nonempty I] {a : B} (ha : a ≠ ⊥) (hab : a ≤ M.base) (x : W) :
    ∃ p : M.Node, p.level = x ∧ a ⊓ p.val ≠ ⊥ := by
  obtain ⟨s, hs⟩ := M.exists_cell ha hab x
  exact ⟨⟨x, _, ne_bot_of_le_ne_bot hs inf_le_right, s, rfl⟩, rfl, hs⟩

theorem isThinTree (hB : SmallAntichains B) : IsThinTree (Node.level : M.Node → W) := by
  refine ⟨fun {s t} h ↦ ?_, fun t x hx ↦ ?_, fun {s s' t} h h' ↦ ?_, M.bounded, fun x ↦ ?_⟩
  · refine h.le.1.lt_of_ne fun he ↦ h.not_ge (Node.le_of_inf_ne_bot he.ge ?_)
    rw [inf_eq_left.2 h.le.2]
    exact t.ne_bot
  · obtain ⟨s, hs⟩ := t.exists_eq
    have h1 : t.val ≤ M.cell x s := hs ▸ M.cell_anti hx s
    exact ⟨⟨x, _, ne_bot_of_le_ne_bot t.ne_bot h1, s, rfl⟩, ⟨hx, h1⟩, rfl⟩
  · have h1 := ne_bot_of_le_ne_bot t.ne_bot (le_inf h.2 h'.2)
    rcases le_total s.level s'.level with h2 | h2
    · exact .inl (Node.le_of_inf_ne_bot h2 h1)
    · exact .inr (Node.le_of_inf_ne_bot h2 (inf_comm s.val s'.val ▸ h1))
  · have hinj : InjOn Node.val (Node.level ⁻¹' {x} : Set M.Node) := by
      intro p hp q hq h
      exact Node.ext (hp.trans (Eq.symm hq)) h
    rw [← mk_image_eq_of_injOn _ _ hinj]
    refine hB _ ?_ ?_
    · rintro _ ⟨p, -, rfl⟩
      exact p.ne_bot
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hne
      by_contra hpq
      have hl : p.level = q.level := hp.trans (Eq.symm hq)
      exact hne ((Node.le_of_inf_ne_bot hl.ge (inf_comm p.val q.val ▸ hpq)).2.antisymm
        (Node.le_of_inf_ne_bot hl.le hpq).2)

end BadMatrix

end TopologyByExample.OpenProblems.Resolved.ThinTrees
