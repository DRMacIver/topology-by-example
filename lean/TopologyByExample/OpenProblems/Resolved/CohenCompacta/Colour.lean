/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenCompacta.Branch

/-!
# Colouring the directions at nodes of a binary branch space

At a node off a branch, enumerate the predecessors and find the first one
whose coordinate disagrees with the node. Its number determines the colour.
This gives a compact Hausdorff topology for any choice of the colourings.
A set accumulating along the predecessors has infinitely many disagreement
numbers, unless infinitely many of its branches pass through the node.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BinarySplitting

/-- The ancestor of a node at a specified earlier level. -/
def ancestor (t : Node) (j : Iio t.1) : Node :=
  ⟨j.val, fun k ↦ t.2 ⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩⟩

/-- Numberings of predecessors and binary colourings of their numbers. -/
structure Colouring where
  /-- At each level, number all earlier levels without repetitions. -/
  num : ∀ i : OmegaOne, Iio i ↪ ℕ
  /-- The two colours used to split the directions at a node. -/
  paint : Node → ℕ → Bool

namespace Colouring

variable (D : Colouring)

open Classical in
/-- Compute a level from rows at earlier levels. -/
def step (x : Branch) (i : OmegaOne)
    (prev : ∀ j : OmegaOne, j < i → (Iio j → Bool) → Bool) (s : Iio i → Bool) :
    Bool :=
  if path x i = ⟨i, s⟩ then x.bit i
  else D.paint ⟨i, s⟩ (sInf {n : ℕ | ∃ j : Iio i, D.num i j = n ∧
    prev j.val j.property (ancestor ⟨i, s⟩ j).2 ≠ s j})

/-- Recursion by level on a fixed branch. -/
def row (x : Branch) : ∀ i : OmegaOne, (Iio i → Bool) → Bool :=
  wellFounded_lt.fix (C := fun i ↦ (Iio i → Bool) → Bool) (D.step x)

/-- A branch's value at a node. -/
def read (x : Branch) (t : Node) : Bool :=
  D.row x t.1 t.2

/-- The numbers of all predecessors where the branch's row disagrees
with the bit prescribed by the node. -/
def disagreements (x : Branch) (t : Node) : Set ℕ :=
  {n | ∃ j : Iio t.1, D.num t.1 j = n ∧ D.read x (ancestor t j) ≠ t.2 j}

/-- Along the branch the row records its actual choices. -/
theorem along (x : Branch) (i : OmegaOne) : D.read x (path x i) = x.bit i := by
  unfold read row
  rw [wellFounded_lt.fix_eq]
  exact ite_eq_left rfl

/-- Away from a branch, a node uses the colour of the first disagreement. -/
theorem off {x : Branch} {t : Node} (h : path x t.1 ≠ t) :
    D.read x t = D.paint t (sInf (D.disagreements x t)) := by
  unfold read row
  rw [wellFounded_lt.fix_eq]
  exact ite_eq_right h

private theorem off_of_disagreement {x : Branch} {t : Node}
    (h : (D.disagreements x t).Nonempty) : path x t.1 ≠ t := by
  rcases t with ⟨i, s⟩
  intro he
  have hs : (fun j : Iio i ↦ x.bit j.val) = s :=
    eq_of_heq (Sigma.mk.inj he).2
  subst s
  obtain ⟨_, j, _, hj⟩ := h
  exact hj (D.along x j.val)

private theorem disagreement_of_off {x : Branch} {t : Node} (h : path x t.1 ≠ t) :
    (D.disagreements x t).Nonempty := by
  let S := {j : Iio t.1 | x.bit j.val ≠ t.2 j}
  have hs : S.Nonempty := by
    by_contra hn
    exact h (congrArg (Sigma.mk t.1) (funext fun j ↦ by_contra fun hj ↦ hn ⟨j, hj⟩))
  let j := wellFounded_lt.min S hs
  have he : ancestor t j = path x j.val := by
    refine congrArg (Sigma.mk j.val) (funext fun k ↦ Eq.symm ?_)
    exact by_contra fun hk ↦ wellFounded_lt.not_lt_min S
      (show (⟨k.val, lt_trans (mem_Iio.mp k.property) (mem_Iio.mp j.property)⟩ : Iio t.1) ∈ S
        from hk) k.property
  refine ⟨D.num t.1 j, j, rfl, ?_⟩
  rw [he, D.along]
  exact wellFounded_lt.min_mem S hs

private theorem stable_min {x y : Branch} {t : Node}
    (hx : (D.disagreements x t).Nonempty)
    (h : ∀ j : Iio t.1, D.num t.1 j ≤ sInf (D.disagreements x t) →
      D.read y (ancestor t j) = D.read x (ancestor t j)) : D.read y t = D.read x t := by
  have hs : sInf (D.disagreements x t) ∈ D.disagreements y t := by
    obtain ⟨j, hj, hd⟩ := Nat.sInf_mem hx
    exact ⟨j, hj, by rwa [h j hj.le]⟩
  have hy : (D.disagreements y t).Nonempty := ⟨_, hs⟩
  have he : sInf (D.disagreements y t) = sInf (D.disagreements x t) := by
    refine le_antisymm (Nat.sInf_le hs) (Nat.sInf_le ?_)
    obtain ⟨j, hj, hd⟩ := Nat.sInf_mem hy
    rw [h j (hj.le.trans (Nat.sInf_le hs))] at hd
    exact ⟨j, hj, hd⟩
  rw [D.off (D.off_of_disagreement hy), D.off (D.off_of_disagreement hx), he]

/-- Every row entry is locally determined by finitely many tests on the branch. -/
theorem localRead (x : Branch) (t : Node) :
    ∃ F : Finset OmegaOne, ∀ y, (∀ i ∈ F, D.read y (path x i) = x.bit i) →
      D.read y t = D.read x t := by
  classical
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    by_cases hp : path x i = ⟨i, s⟩
    · refine ⟨{i}, fun y hy ↦ ?_⟩
      rw [← hp, D.along]
      exact hy i (by simp)
    let t : Node := ⟨i, s⟩
    have hx : (D.disagreements x t).Nonempty := D.disagreement_of_off hp
    let J := ((finite_Iic (sInf (D.disagreements x t))).preimage_embedding
      (D.num t.1)).toFinset
    choose F hF using fun j : Iio t.1 ↦ ih j.val j.property (ancestor t j).2
    refine ⟨J.biUnion F, fun y hy ↦ D.stable_min hx (fun j hj ↦ ?_)⟩
    have hjJ : j ∈ J := by
      simpa only [J, Set.Finite.mem_toFinset, mem_preimage, mem_Iic] using hj
    exact hF j y (fun k hk ↦ hy k (Finset.mem_biUnion.mpr ⟨j, hjJ, hk⟩))

/-- Every choice of colourings determines a branch matrix. -/
def chart : Chart where
  read := D.read
  along := D.along
  localRead := D.localRead

/-- The first-disagreement numbers of the rows in `C` off `t`. -/
def directions (C : Set Branch) (t : Node) : Set ℕ :=
  {n | ∃ x ∈ C, path x t.1 ≠ t ∧ sInf (D.disagreements x t) = n}


/-- Infinite traces force infinitely many different disagreement numbers. -/
theorem infinite_directions {C : Set Branch} {x : Branch} {i : OmegaOne}
    (hthin : {y ∈ C | path y i = path x i}.Finite)
    (hacc : ∀ F : Finset OmegaOne, (∀ j ∈ F, j < i) → (D.chart.trace C x F).Infinite) :
    (D.directions C (path x i)).Infinite := by
  classical
  apply infinite_of_forall_exists_gt
  intro n
  let P := ((finite_Iic n).preimage_embedding (D.num i)).toFinset
  let F := P.image Subtype.val
  have hF : ∀ j ∈ F, j < i := by
    intro j hj
    obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hj
    exact k.property
  obtain ⟨y, ⟨hy, hyF⟩, hy'⟩ := ((hacc F hF).sdiff hthin).nonempty
  have hoff : path y i ≠ path x i := fun h ↦ hy' ⟨hy, h⟩
  refine ⟨sInf (D.disagreements y (path x i)), ⟨y, hy, hoff, rfl⟩, ?_⟩
  by_contra! hle
  obtain ⟨j, hj, hd⟩ := Nat.sInf_mem (D.disagreement_of_off (x := y) (t := path x i) hoff)
  have hj' : D.num i j ≤ n := hj.le.trans hle
  have hjP : j ∈ P := by
    exact (Set.Finite.mem_toFinset ((finite_Iic n).preimage_embedding (D.num i))).mpr hj'
  exact hd (hyF j.val (Finset.mem_image_of_mem _ hjP))

/-- A colour attained on infinitely many directions survives every finite path test. -/
theorem infinite_hits {C : Set Branch} {x : Branch} {i : OmegaOne}
    {e : Bool} (h : {n ∈ D.directions C (path x i) | D.paint (path x i) n = e}.Infinite)
    (F : Finset OmegaOne) (hF : ∀ j ∈ F, j < i) :
    {y ∈ D.chart.trace C x F | D.chart.read y (path x i) = e}.Infinite := by
  classical
  let N := F.attach.sup fun j ↦ D.num i ⟨j.val, hF j.val j.property⟩
  intro hfin
  apply h
  apply ((finite_Iic N).union
    (hfin.image fun y ↦ sInf (D.disagreements y (path x i)))).subset
  rintro n ⟨⟨y, hy, hoff, rfl⟩, he⟩
  by_cases hn : sInf (D.disagreements y (path x i)) ≤ N
  · exact Or.inl hn
  right
  refine ⟨y, ⟨⟨hy, ?_⟩, (D.off hoff).trans he⟩, rfl⟩
  intro j hj
  by_contra hne
  let k : Iio i := ⟨j, hF j hj⟩
  have hk : D.num i k ∈ D.disagreements y (path x i) := ⟨k, rfl, hne⟩
  have hle := Nat.sInf_le hk
  exact hn (hle.trans (Finset.le_sup (f := fun j : ↥F ↦ D.num i ⟨j.val, hF j.val j.property⟩)
    (Finset.mem_attach _ ⟨j, hj⟩)))

/-- The branches meeting a given node below the cut. -/
def agreesBelow (x : Branch) (t : Node) (δ : OmegaOne) : Prop :=
  ∀ j : Iio t.1, j.val < δ → x.bit j.val = t.2 j

/-- Extend the restriction to the cut with a fixed zero tail. -/
def shorten (δ : OmegaOne) (x : Branch) : Branch :=
  ⟨fun i ↦ if i < δ then x.bit i else false⟩

private theorem lower_agree (x : Branch) (i δ : OmegaOne) (h : i ≤ δ) :
    path (shorten δ x) i = path x i := by
  refine congrArg (Sigma.mk i) (funext fun j ↦ ?_)
  exact ite_eq_left (lt_of_lt_of_le (mem_Iio.mp j.property) h)

private theorem shorter_read (x : Branch) (δ : OmegaOne) (t : Node)
    (h : t.1 < δ ∨ ¬ agreesBelow x t δ) : D.read (shorten δ x) t = D.read x t := by
  rcases t with ⟨i, s⟩
  induction i using WellFoundedLT.induction with
  | ind i ih =>
    let t : Node := ⟨i, s⟩
    by_cases hp : path x i = t
    · have hi : i < δ := h.resolve_right (fun hd ↦ hd (by
        change agreesBelow x t δ
        rw [← hp]
        exact fun _ _ ↦ rfl))
      change D.read _ t = D.read _ t
      rw [← hp, D.along, ← lower_agree x i δ hi.le, D.along]
      exact ite_eq_left hi
    refine D.stable_min (D.disagreement_of_off (x := x) (t := t) hp) (fun j _ ↦ ?_)
    apply ih j.val j.property (ancestor t j).2
    by_cases hj : j.val < δ
    · exact Or.inl hj
    right
    intro hag
    apply h.resolve_left (fun hi ↦ hj (lt_trans j.property hi))
    intro k hk
    exact hag ⟨k.val, lt_of_lt_of_le hk (le_of_not_gt hj)⟩ hk

/-- Truncation after a divergence leaves all disagreements unchanged. -/
theorem shorter_disagreements {x : Branch} {δ : OmegaOne} {t : Node}
    (h : ¬ agreesBelow x t δ) :
    D.disagreements (shorten δ x) t = D.disagreements x t := by
  have he (j : Iio t.1) :
      D.read (shorten δ x) (ancestor t j) = D.read x (ancestor t j) := by
    apply D.shorter_read
    by_cases hj : j.val < δ
    · exact Or.inl hj
    right
    intro hag
    exact h fun k hk ↦ hag ⟨k.val, lt_of_lt_of_le hk (le_of_not_gt hj)⟩ hk
  ext n
  simp only [disagreements, mem_ofPred_eq, he]

/-- The disagreement numbers that can be computed just from truncated branches. -/
def truncated (C : Set Branch) (δ : OmegaOne) (t : Node) : Set ℕ :=
  {n | ∃ x ∈ C, ¬ agreesBelow x t δ ∧ sInf (D.disagreements (shorten δ x) t) = n}

private theorem truncated_subset (C : Set Branch) (δ : OmegaOne) (t : Node) :
    D.truncated C δ t ⊆ D.directions C t := by
  rintro n ⟨x, hx, hd, he⟩
  refine ⟨x, hx, fun heq ↦ hd ?_, (congrArg sInf (D.shorter_disagreements hd)).symm.trans he⟩
  rcases t with ⟨i, s⟩
  change path x i = ⟨i, s⟩ at heq
  rw [← heq]
  exact fun _ _ ↦ rfl

private theorem infinite_truncated {C : Set Branch} {δ : OmegaOne} {t : Node}
    (hthin : {y ∈ C | agreesBelow y t δ}.Finite) (h : (D.directions C t).Infinite) :
    (D.truncated C δ t).Infinite := by
  intro hfin
  apply h
  apply (hfin.union (hthin.image fun y ↦ sInf (D.disagreements y t))).subset
  rintro n ⟨x, hx, _, rfl⟩
  by_cases ha : agreesBelow x t δ
  · exact Or.inr ⟨x, ⟨hx, ha⟩, rfl⟩
  exact Or.inl ⟨x, hx, ha, congrArg sInf (D.shorter_disagreements ha)⟩

/-- The node's colouring splits every infinite set of disagreement numbers
read from the indicated trace. -/
def SplitsTruncation (C : Set Branch) (δ : OmegaOne) (K : Set Node) : Prop :=
  ∀ t ∉ K, (D.truncated C δ t).Infinite →
    ∀ e : Bool, {n ∈ D.truncated C δ t | D.paint t n = e}.Infinite

/-- The colouring of the first disagreement preserves both choices if at most
finitely many branches are still indistinguishable at the cut. -/
theorem splits {C : Set Branch} {δ : OmegaOne} {K : Set Node}
    (hthin : ∀ t ∉ K, {y ∈ C | agreesBelow y t δ}.Finite)
    (hs : D.SplitsTruncation C δ K) : D.chart.Splits C K := by
  intro x i hi hacc F hF e
  have h : {y ∈ C | path y i = path x i}.Finite := by
    apply (hthin (path x i) hi).subset
    rintro y ⟨hy, hp⟩
    exact ⟨hy, by rw [← hp]; exact fun _ _ ↦ rfl⟩
  have hd := D.infinite_directions h hacc
  have ht := D.infinite_truncated (hthin _ hi) hd
  apply D.infinite_hits _ F hF
  apply (hs _ hi ht e).mono
  exact fun _ h ↦ ⟨D.truncated_subset C δ _ h.1, h.2⟩

/-- A finite set of nodes gives the same pattern on two branches. -/
def samePattern (T : Finset Node) (x y : Branch) : Prop :=
  ∀ t ∈ T, D.read y t = D.read x t

/-- A countable selection from one family, retaining all finite patterns
on the subtree and splitting the truncated directions elsewhere. -/
structure Selection (A C : Set Branch) (δ : OmegaOne) (K : Set Node) : Prop where
  /-- The selection is countable. -/
  small : C.Countable
  /-- All selected points come from the given family. -/
  subset : C ⊆ A
  /-- Patterns at omitted branches are repeated infinitely often. -/
  recurs : ∀ x ∈ A, x ∉ C → ∀ T : Finset Node, (∀ t ∈ T, t ∈ K) →
    {y ∈ C | D.samePattern T x y}.Infinite
  /-- Only finitely many selected branches agree with a node outside the subtree. -/
  thin : ∀ t ∉ K, {y ∈ C | agreesBelow y t δ}.Finite
  /-- At such nodes the colouring splits infinite sets of truncated directions. -/
  split : D.SplitsTruncation C δ K

/-- The joint selection principle for two families of branches. -/
def SelectionPrinciple : Prop :=
  ∀ A B : Set Branch, ∃ (C E : Set Branch) (δ : OmegaOne) (K : Set Node),
    K.Countable ∧ (∀ x i j, path x i ∈ K → j < i → path x j ∈ K) ∧
    D.Selection A C δ K ∧ D.Selection B E δ K ∧
    ∀ x ∈ C, ∀ y ∈ E, (∀ t ∈ K, D.read x t = D.read y t) → x = y

private theorem captures {A C : Set Branch} {δ : OmegaOne} {K : Set Node}
    (hc : D.Selection A C δ K) : D.chart.Captures A C K where
  small := hc.small
  subset := hc.subset
  splits := D.splits hc.thin hc.split
  hits x hx hn F hF := by
    classical
    have hK : ∀ t ∈ F.image (path x), t ∈ K := by
      intro t ht
      obtain ⟨i, hi, rfl⟩ := Finset.mem_image.mp ht
      exact hF i hi
    apply (hc.recurs x hx hn _ hK).mono
    rintro y ⟨hy, h⟩
    exact ⟨hy, fun i hi ↦ (h _ (Finset.mem_image_of_mem _ hi)).trans (D.along x i)⟩

/-- Splitting the first disagreements gives the required reflection of traces. -/
theorem reflection (h : D.SelectionPrinciple) : D.chart.Reflection := by
  intro A B
  obtain ⟨C, E, δ, K, hk, hdown, hc, he, hd⟩ := h A B
  exact ⟨C, E, K, hk, hdown, D.captures hc, D.captures he, hd⟩

end Colouring

end TopologyByExample.BinarySplitting
