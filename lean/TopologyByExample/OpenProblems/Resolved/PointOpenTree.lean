/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.OpenProblems.Resolved.LongGame
import Mathlib.Order.Prod.Lex.Basic
import Mathlib.Logic.Equiv.List

/-!
# The Rothberger game on a space with a tree of closed sets

A space is given a tree of closed sets indexed by the finite sequences of countable ordinals, a
countable set at each node, and one further point on each branch from a guessing system of
ladders. We show that TWO wins the game with `ω² + 1` innings and does not win the game with `ω²`
innings.

For the first part TWO covers in stage `k` a countable set of points determined by the earlier
answers, and at the end at most one point is left. For the second part, only countably many points
of the space can occur as responses to a finite sequence of answers from a countable base in a
given stage. So there are only countably many successors of a node that such a response meets, and
a ladder which avoids them gives a point that is never covered.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.PointOpenTree

open OrdinalCombinatorics LongGame SelectionPrinciples

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The node of length `n` on a branch, with the last term first. -/
@[expose] def node (η : ℕ → Ω₁) : ℕ → List Ω₁
  | 0 => []
  | n + 1 => η n :: node η n

theorem length_node (η : ℕ → Ω₁) (n : ℕ) : (node η n).length = n := by
  induction n with
  | zero => rfl
  | succ n ih => simp [node, ih]

/-- The data of a tree of closed sets with countable sets at the nodes and points on the branches.
-/
structure Tree (X : Type) [TopologicalSpace X] where
  /-- The closed set at a node. -/
  K : List Ω₁ → Set X
  /-- The countable set at a node. -/
  E : List Ω₁ → Set X
  /-- The ladder system. -/
  L : GuessingLadderSystem
  /-- The point on a branch. -/
  z : LimitStage → X
  isClosed : ∀ s, IsClosed (K s)
  sub : ∀ α s, K (α :: s) ⊆ K s
  disj : ∀ α β s, α ≠ β → Disjoint (K (α :: s)) (K (β :: s))
  countable : ∀ s, (E s).Countable
  E_sub : ∀ s, E s ⊆ K s
  small : ∀ s O, IsOpen O → E s ⊆ O → {α | ¬ K (α :: s) ⊆ O}.Countable
  mem : ∀ a n, z a ∈ K (node (L.ladder a).point n)
  cover : ∀ x, (∃ s, x ∈ E s) ∨ ∃ a, x = z a

variable {X : Type} [TopologicalSpace X] (𝒯 : Tree X)

section Positive

open Classical in
/-- A member of a family which contains a given point. -/
private noncomputable def pick (𝒰 : Set (Set X)) (x : X) : Set X :=
  if h : ∃ U ∈ 𝒰, x ∈ U then h.choose else ∅

private theorem pick_spec {𝒰 : Set (Set X)} (h : IsOpenCover 𝒰) (x : X) :
    pick 𝒰 x ∈ 𝒰 ∧ x ∈ pick 𝒰 x := by
  have hex := h.covers x
  rw [pick, dite_eq_left hex]
  exact hex.choose_spec

open Classical in
/-- An enumeration of a countable set of points. -/
private noncomputable def enum (x₀ : X) (S : Set X) : ℕ → X :=
  if h : ∃ e : ℕ → X, S ⊆ range e then h.choose else fun _ => x₀

omit [TopologicalSpace X] in
private theorem enum_spec (x₀ : X) {S : Set X} (h : S.Countable) : S ⊆ range (enum x₀ S) := by
  have hex : ∃ e : ℕ → X, S ⊆ range e := by
    rcases S.eq_empty_or_nonempty with rfl | hne
    · exact ⟨fun _ => x₀, empty_subset _⟩
    · obtain ⟨e, rfl⟩ := h.exists_eq_range hne
      exact ⟨e, Subset.rfl⟩
  rw [enum, dite_eq_left hex]
  exact hex.choose_spec

/-- The points to be covered in a stage. -/
private def pts (T : Set (List Ω₁)) : Set X :=
  (⋃ s ∈ T, 𝒯.E s) ∪ {x | ∃ a, x = 𝒯.z a ∧ ∃ s ∈ T, ∃ b ∈ s, a.val ≤ b}

/-- The union of the answers in a stage. -/
private noncomputable def ans (x₀ : X) (T : Set (List Ω₁)) (r : ℕ → Set (Set X)) : Set X :=
  ⋃ i, pick (r i) (enum x₀ (pts 𝒯 T) i)

/-- The relevant nodes of the next level. -/
private def next (T : Set (List Ω₁)) (V : Set X) : Set (List Ω₁) :=
  {t | ∃ s ∈ T, ∃ α, t = α :: s ∧ ¬ 𝒯.K (α :: s) ⊆ V}

/-- The relevant nodes, computed from the covers played. -/
private noncomputable def rel (x₀ : X) (g : ℕ → ℕ → Set (Set X)) : ℕ → Set (List Ω₁)
  | 0 => {[]}
  | k + 1 => next 𝒯 (rel x₀ g k) (ans 𝒯 x₀ (rel x₀ g k) (g k))

private theorem rel_congr (x₀ : X) {g g' : ℕ → ℕ → Set (Set X)} (k : ℕ)
    (h : ∀ j < k, g j = g' j) : rel 𝒯 x₀ g k = rel 𝒯 x₀ g' k := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [rel, rel, ih fun j hj => h j (by omega), h k (by omega)]

private theorem countable_pts {T : Set (List Ω₁)} (hT : T.Countable) :
    (pts 𝒯 T).Countable := by
  refine (hT.biUnion fun s _ => 𝒯.countable s).union ?_
  have h1 : (⋃ s ∈ T, ⋃ b ∈ {b | b ∈ s}, Iic b).Countable :=
    hT.biUnion fun s _ => (List.finite_toSet s).countable.biUnion fun b _ => by
      obtain ⟨c, hc⟩ := exists_gt b
      exact (to_countable (Iio c)).mono fun x hx => (mem_Iic.1 hx).trans_lt hc
  have h2 : {a : LimitStage | a.val ∈ ⋃ s ∈ T, ⋃ b ∈ {b | b ∈ s}, Iic b}.Countable :=
    h1.preimage Subtype.val_injective
  refine (h2.image 𝒯.z).mono ?_
  rintro _ ⟨a, rfl, s, hs, b, hb, hab⟩
  exact ⟨a, mem_iUnion₂.2 ⟨s, hs, mem_iUnion₂.2 ⟨b, hb, hab⟩⟩, rfl⟩

private theorem isOpen_ans (x₀ : X) (T : Set (List Ω₁)) {r : ℕ → Set (Set X)}
    (hr : ∀ i, IsOpenCover (r i)) : IsOpen (ans 𝒯 x₀ T r) :=
  isOpen_iUnion fun i => (hr i).isOpen _ (pick_spec (hr i) _).1

private theorem pts_subset_ans (x₀ : X) {T : Set (List Ω₁)} (hT : T.Countable)
    {r : ℕ → Set (Set X)} (hr : ∀ i, IsOpenCover (r i)) : pts 𝒯 T ⊆ ans 𝒯 x₀ T r := by
  intro x hx
  obtain ⟨i, rfl⟩ := enum_spec x₀ (countable_pts 𝒯 hT) hx
  exact mem_iUnion.2 ⟨i, (pick_spec (hr i) _).2⟩

private theorem countable_rel (x₀ : X) {g : ℕ → ℕ → Set (Set X)}
    (hg : ∀ k i, IsOpenCover (g k i)) (k : ℕ) : (rel 𝒯 x₀ g k).Countable := by
  induction k with
  | zero => exact countable_singleton _
  | succ k ih =>
    have h : ∀ s ∈ rel 𝒯 x₀ g k,
        {α | ¬ 𝒯.K (α :: s) ⊆ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)}.Countable := fun s hs =>
      𝒯.small s _ (isOpen_ans 𝒯 x₀ _ (hg k)) fun x hx =>
        pts_subset_ans 𝒯 x₀ ih (hg k) (Or.inl (mem_biUnion hs hx))
    refine (ih.biUnion fun s hs => (h s hs).image fun α => α :: s).mono ?_
    rintro _ ⟨s, hs, α, rfl, hα⟩
    exact mem_biUnion hs ⟨α, hα, rfl⟩

/-- At most one point is not covered in the first `ω` stages. -/
private theorem uncovered_unique (x₀ : X) {g : ℕ → ℕ → Set (Set X)}
    (hg : ∀ k i, IsOpenCover (g k i)) {x y : X}
    (hx : ∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) (hy : ∀ k, y ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) :
    x = y := by
  have key : ∀ x : X, (∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) →
      ∀ t, x ∈ 𝒯.K t → t ∈ rel 𝒯 x₀ g t.length := by
    intro x hx t
    induction t with
    | nil => exact fun _ => rfl
    | cons α s ih =>
      exact fun h => ⟨s, ih (𝒯.sub α s h), α, rfl, fun hc => hx _ (hc h)⟩
  have hpts : ∀ k, pts 𝒯 (rel 𝒯 x₀ g k) ⊆ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k) := fun k =>
    pts_subset_ans 𝒯 x₀ (countable_rel 𝒯 x₀ hg k) (hg k)
  have hz : ∀ x : X, (∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) → ∃ a, x = 𝒯.z a := by
    intro x hx
    refine (𝒯.cover x).resolve_left ?_
    rintro ⟨s, hs⟩
    exact hx _ (hpts _ (Or.inl (mem_biUnion (key x hx s (𝒯.E_sub s hs)) hs)))
  have hlt : ∀ a b, (∀ k, 𝒯.z a ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) →
      (∀ k, 𝒯.z b ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)) → ¬ a.val < b.val := by
    intro a b ha hb hab
    obtain ⟨n, hn⟩ := (𝒯.L.ladder b).cofinal a.val hab
    have h1 := key _ hb _ (𝒯.mem b (n + 1))
    exact ha _ (hpts _ (Or.inr ⟨a, rfl, _, h1, (𝒯.L.ladder b).point n,
      List.mem_cons_self, hn.le⟩))
  obtain ⟨a, rfl⟩ := hz x hx
  obtain ⟨b, rfl⟩ := hz y hy
  rcases lt_trichotomy a.val b.val with h | h | h
  · exact (hlt a b hx hy h).elim
  · rw [Subtype.ext h]
  · exact (hlt b a hy hx h).elim

open Classical in
/-- The answers of TWO as a function of the whole play. -/
private noncomputable def answer (x₀ : X) (g : WithTop (ℕ ×ₗ ℕ) → Set (Set X)) :
    WithTop (ℕ ×ₗ ℕ) → Set X
  | some p => pick (g (some p))
      (enum x₀ (pts 𝒯 (rel 𝒯 x₀ (fun k i => g (some (toLex (k, i)))) (ofLex p).1)) (ofLex p).2)
  | none => pick (g none)
      (if h : ∃ x, ∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ (fun k i => g (some (toLex (k, i)))) k)
          (fun i => g (some (toLex (k, i)))) then h.choose else x₀)

private theorem answer_congr (x₀ : X) {g g' : WithTop (ℕ ×ₗ ℕ) → Set (Set X)}
    (β : WithTop (ℕ ×ₗ ℕ)) (h : ∀ γ ≤ β, g γ = g' γ) : answer 𝒯 x₀ g β = answer 𝒯 x₀ g' β := by
  cases β with
  | top =>
    have : g = g' := funext fun γ => h γ le_top
    rw [this]
  | coe p =>
    change pick (g (some p)) _ = pick (g' (some p)) _
    rw [h (some p) le_rfl]
    have : rel 𝒯 x₀ (fun k i => g (some (toLex (k, i)))) (ofLex p).1 =
        rel 𝒯 x₀ (fun k i => g' (some (toLex (k, i)))) (ofLex p).1 := by
      refine rel_congr 𝒯 x₀ _ fun j hj => funext fun i => h _ ?_
      exact WithTop.coe_le_coe.2 (Prod.Lex.le_iff.2 (Or.inl hj))
    rw [this]

include 𝒯 in
/-- TWO wins in `ω² + 1` innings. -/
theorem win [Nonempty X] : Win (WithTop (ℕ ×ₗ ℕ)) X := by
  classical
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  let ext : ∀ β : WithTop (ℕ ×ₗ ℕ), ({γ // γ ≤ β} → Set (Set X)) →
      WithTop (ℕ ×ₗ ℕ) → Set (Set X) := fun β hist γ =>
    if h : γ ≤ β then hist ⟨γ, h⟩ else ∅
  have hσ : ∀ (g : WithTop (ℕ ×ₗ ℕ) → Set (Set X)) (β),
      answer 𝒯 x₀ (ext β fun γ => g γ.val) β = answer 𝒯 x₀ g β := fun g β =>
    answer_congr 𝒯 x₀ β fun γ hγ => dite_eq_left hγ
  refine ⟨fun β hist => answer 𝒯 x₀ (ext β hist) β, fun β hist hh => ?_, fun play hp => ?_⟩
  · have hβ : ext β hist β = hist ⟨β, le_rfl⟩ := dite_eq_left le_rfl
    dsimp only
    rw [← hβ]
    have hc : IsOpenCover (ext β hist β) := by
      rw [hβ]
      exact hh _
    cases β with
    | top => exact (pick_spec hc _).1
    | coe p => exact (pick_spec hc _).1
  · dsimp only
    simp only [hσ]
    refine eq_univ_of_forall fun x => ?_
    let g : ℕ → ℕ → Set (Set X) := fun k i => play (some (toLex (k, i)))
    have hg : ∀ k i, IsOpenCover (g k i) := fun k i => hp _
    by_cases hx : ∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k)
    · refine mem_iUnion.2 ⟨none, ?_⟩
      have hex : ∃ x, ∀ k, x ∉ ans 𝒯 x₀ (rel 𝒯 x₀ g k) (g k) := ⟨x, hx⟩
      have h1 : answer 𝒯 x₀ play none = pick (play none) hex.choose :=
        congrArg (pick (play none)) (dite_eq_left hex)
      rw [h1, uncovered_unique 𝒯 x₀ hg hx hex.choose_spec]
      exact (pick_spec (hp none) _).2
    · push Not at hx
      obtain ⟨k, hk⟩ := hx
      obtain ⟨i, hi⟩ := mem_iUnion.1 hk
      exact mem_iUnion.2 ⟨some (toLex (k, i)), hi⟩

end Positive

section Negative

variable [T1Space X] [SecondCountableTopology X] [Nontrivial X]

/-- The covers that ONE may play. -/
private abbrev Cov (X : Type) [TopologicalSpace X] := {𝒰 : Set (Set X) // IsOpenCover 𝒰}

omit [SecondCountableTopology X] in
private theorem nonempty_cov : Nonempty (Cov X) := by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  refine ⟨⟨{{x}ᶜ, {y}ᶜ}, ⟨⟨⟨_, Or.inl rfl⟩, fun w => ?_, ?_⟩, ?_⟩⟩⟩
  · by_cases hw : w = x
    · exact ⟨{y}ᶜ, Or.inr rfl, fun h => hxy (hw.symm.trans h)⟩
    · exact ⟨{x}ᶜ, Or.inl rfl, hw⟩
  · rintro (h | h)
    · exact (h ▸ mem_univ x : x ∈ ({x}ᶜ : Set X)) rfl
    · exact (h ▸ mem_univ y : y ∈ ({y}ᶜ : Set X)) rfl
  · rintro _ (rfl | rfl)
    · exact isOpen_compl_singleton
    · exact isOpen_compl_singleton

omit [T1Space X] [SecondCountableTopology X] [Nontrivial X] in
/-- Duality: at each moment some point can only be answered by its neighbourhoods. -/
private theorem exists_point [Nonempty X] {L : Type} [DecidableEq L]
    (σ : L → (L → Cov X) → Set X) (hσ : ∀ β g, σ β g ∈ (g β).val) (β : L) (g : L → Cov X) :
    ∃ x, ∀ W, IsOpen W → x ∈ W → W ≠ univ → ∃ 𝒰, σ β (Function.update g β 𝒰) = W := by
  by_contra! h
  choose W hWo hxW hWu hW using h
  let 𝒰 : Cov X := ⟨range W, ⟨⟨range_nonempty _, fun x => ⟨_, mem_range_self x, hxW x⟩, by
    rintro ⟨x, hx⟩
    exact hWu x hx⟩, by
    rintro _ ⟨x, rfl⟩
    exact hWo x⟩⟩
  have h1 := hσ β (Function.update g β 𝒰)
  rw [Function.update_self] at h1
  obtain ⟨x, hx⟩ := h1
  exact hW x 𝒰 hx.symm

/-- A history of plays, extended in one stage by prescribed answers. -/
private noncomputable def fold (C : ℕ ×ₗ ℕ → (ℕ ×ₗ ℕ → Cov X) → Set X → Cov X) (n : ℕ)
    (g : ℕ ×ₗ ℕ → Cov X) : List (Set X) → ℕ ×ₗ ℕ → Cov X
  | [] => g
  | B :: l => Function.update (fold C n g l) (toLex (n, l.length))
      (C (toLex (n, l.length)) (fold C n g l) B)

include 𝒯 in
/-- TWO does not win in `ω²` innings. -/
theorem not_win : ¬ Win (ℕ ×ₗ ℕ) X := by
  classical
  rintro ⟨σ₀, hσ₀, hwin⟩
  let σ : ∀ β : ℕ ×ₗ ℕ, (ℕ ×ₗ ℕ → Cov X) → Set X := fun β g => σ₀ β fun γ => (g γ.val).val
  have hσ : ∀ β g, σ β g ∈ (g β).val := fun β g =>
    hσ₀ β (fun γ => (g γ.val).val) fun γ => (g γ.val).property
  have hcongr : ∀ β g g', (∀ γ ≤ β, g γ = g' γ) → σ β g = σ β g' := fun β g g' h =>
    congrArg (σ₀ β) (funext fun γ => by rw [h γ.val γ.property])
  choose P hP using exists_point σ hσ
  obtain ⟨g₀⟩ : Nonempty (Cov X) := nonempty_cov
  have hC : ∀ β g W, ∃ 𝒰, IsOpen W → P β g ∈ W → W ≠ univ →
      σ β (Function.update g β 𝒰) = W := by
    intro β g W
    by_cases h : IsOpen W ∧ P β g ∈ W ∧ W ≠ univ
    · obtain ⟨𝒰, h𝒰⟩ := hP β g W h.1 h.2.1 h.2.2
      exact ⟨𝒰, fun _ _ _ => h𝒰⟩
    · exact ⟨g₀, fun h1 h2 h3 => (h ⟨h1, h2, h3⟩).elim⟩
  choose C hC using hC
  obtain ⟨ℬ, hℬc, -, hℬ⟩ := exists_countable_basis X
  -- the answers used at a node
  have hρ : ∀ s x, ∃ B ∈ ℬ, x ∈ B ∧ B ≠ univ ∧ (x ∉ 𝒯.K s → Disjoint B (𝒯.K s)) := by
    intro s x
    obtain ⟨y, hy⟩ := exists_ne x
    by_cases hx : x ∈ 𝒯.K s
    · obtain ⟨B, hB, hxB, hBy⟩ := hℬ.exists_subset_of_mem_open
        (show x ∈ ({y}ᶜ : Set X) from hy.symm) isOpen_compl_singleton
      exact ⟨B, hB, hxB, fun h => hBy (h ▸ mem_univ y) rfl, fun h => (h hx).elim⟩
    · obtain ⟨B, hB, hxB, hBy⟩ := hℬ.exists_subset_of_mem_open
        (show x ∈ ({y}ᶜ ∩ (𝒯.K s)ᶜ : Set X) from ⟨hy.symm, hx⟩)
        (isOpen_compl_singleton.inter (𝒯.isClosed s).isOpen_compl)
      exact ⟨B, hB, hxB, fun h => (hBy (h ▸ mem_univ y)).1 rfl,
        fun _ => disjoint_left.2 fun w hw => (hBy hw).2⟩
  choose ρ hρℬ hρx hρu hρK using hρ
  -- the run of one stage, governed by a node
  let ans : ℕ → List Ω₁ → (ℕ ×ₗ ℕ → Cov X) → ℕ → List (Set X) := fun n s g i =>
    Nat.rec [] (fun i l => ρ s (P (toLex (n, i)) (fold C n g l)) :: l) i
  have hans : ∀ n s g i, (ans n s g i).length = i := fun n s g i => by
    induction i with
    | zero => rfl
    | succ i ih => exact congrArg (· + 1) ih
  let st : ℕ → List Ω₁ → (ℕ ×ₗ ℕ → Cov X) → ℕ → ℕ ×ₗ ℕ → Cov X := fun n s g i =>
    fold C n g (ans n s g i)
  have hst : ∀ n s g i, st n s g (i + 1) = Function.update (st n s g i) (toLex (n, i))
      (C (toLex (n, i)) (st n s g i) (ρ s (P (toLex (n, i)) (st n s g i)))) := by
    intro n s g i
    have gen : ∀ m, m = i → Function.update (st n s g i) (toLex (n, m))
        (C (toLex (n, m)) (st n s g i) (ρ s (P (toLex (n, i)) (st n s g i)))) =
        Function.update (st n s g i) (toLex (n, i))
        (C (toLex (n, i)) (st n s g i) (ρ s (P (toLex (n, i)) (st n s g i)))) := by
      rintro _ rfl
      rfl
    exact gen _ (hans n s g i)
  -- the history at a node
  let H : List Ω₁ → ℕ ×ₗ ℕ → Cov X := fun s => List.rec (fun _ => g₀)
    (fun α s h p => if (ofLex p).1 = s.length then st s.length (α :: s) h ((ofLex p).2 + 1) p
      else h p) s
  have hHne : ∀ α s p, (ofLex p).1 ≠ s.length → H (α :: s) p = H s p := fun α s p h =>
    ite_eq_right h
  have hHeq : ∀ α s i, H (α :: s) (toLex (s.length, i)) =
      st s.length (α :: s) (H s) (i + 1) (toLex (s.length, i)) := fun α s i => ite_eq_left rfl
  -- the possible points at a node
  let S : List Ω₁ → Set X := fun s =>
    {x | ∃ l : List (Set X), (∀ B ∈ l, B ∈ ℬ) ∧
      x = P (toLex (s.length, l.length)) (fold C s.length (H s) l)}
  have hS : ∀ s, (S s).Countable := by
    intro s
    have : Countable ℬ := hℬc.to_subtype
    refine (countable_range fun l : List ℬ => P (toLex (s.length, (l.map Subtype.val).length))
      (fold C s.length (H s) (l.map Subtype.val))).mono ?_
    rintro _ ⟨l, hl, rfl⟩
    lift l to List ℬ using hl
    exact ⟨l, rfl⟩
  let Bad : List Ω₁ → Set Ω₁ := fun s => {α | ∃ x ∈ S s, x ∈ 𝒯.K (α :: s)}
  have hBad : ∀ s, (Bad s).Countable := by
    intro s
    refine ((hS s).biUnion (t := fun x _ => {α | x ∈ 𝒯.K (α :: s)}) fun x _ => ?_).mono ?_
    · refine Subsingleton.countable fun α hα β hβ => ?_
      by_contra hne
      exact disjoint_left.1 (𝒯.disj α β s hne) hα hβ
    · rintro α ⟨x, hx, hα⟩
      exact mem_biUnion hx hα
  -- a ladder that avoids the bad successors
  obtain ⟨a, ha⟩ : ∃ a : LimitStage, ∀ n,
      (𝒯.L.ladder a).point n ∉ Bad (node (𝒯.L.ladder a).point n) := by
    have hF : ∀ μ : Ω₁, ∃ ν, ∀ s : List Ω₁, (∀ x ∈ s, x ≤ μ) → ∀ b ∈ Bad s, b < ν := by
      intro μ
      obtain ⟨c, hc⟩ := exists_gt μ
      have hcount : (⋃ l : List (Iio c), Bad (l.map Subtype.val)).Countable :=
        countable_iUnion fun l => hBad _
      obtain ⟨ν, hν⟩ := exists_bound_of_countable hcount
      refine ⟨ν, fun s hs b hb => hν ?_⟩
      have hs' : ∀ x ∈ s, x ∈ Iio c := fun x hx => (hs x hx).trans_lt hc
      lift s to List (Iio c) using hs'
      exact mem_iUnion.2 ⟨s, hb⟩
    choose F hF using hF
    have hcf : Order.cof Ω₁ ≠ Cardinal.aleph0 := by
      simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
        Cardinal.aleph0_lt_aleph_one.ne'
    have hclub : IsClub {δ : Ω₁ | ∀ μ < δ, F μ < δ} :=
      IsClub.diag hcf fun μ => isClub_Ioi (F μ)
    obtain ⟨ν₀, hν₀⟩ := exists_bound_of_countable (hBad [])
    obtain ⟨a, haS⟩ := 𝒯.L.guesses ({δ : Ω₁ | ∀ μ < δ, F μ < δ} ∩ Ioi ν₀) fun hcount => by
      obtain ⟨b, hb⟩ := exists_bound_of_countable hcount
      obtain ⟨c, hc, hbc⟩ := (hclub.inter hcf (isClub_Ioi ν₀)).isCofinal b
      exact (hb hc).not_ge hbc
    refine ⟨a, fun n hn => ?_⟩
    set η := (𝒯.L.ladder a).point with hη
    cases n with
    | zero =>
      exact lt_asymm (hν₀ hn) (mem_Ioi.1 (haS (mem_range_self 0)).2)
    | succ n =>
      have hle : ∀ x ∈ node η (n + 1), x ≤ η n := by
        have gen : ∀ m ≤ n + 1, ∀ x ∈ node η m, x ≤ η n := by
          intro m
          induction m with
          | zero => exact fun _ x hx => absurd hx List.not_mem_nil
          | succ m ih =>
            intro hm x hx
            rcases List.mem_cons.1 hx with rfl | hx
            · exact (𝒯.L.ladder a).strictMono.monotone (by omega)
            · exact ih (by omega) x hx
        exact gen _ le_rfl
      have h1 := hF (η n) _ hle _ hn
      have h2 := (haS (mem_range_self (n + 1))).1 (η n) ((𝒯.L.ladder a).strictMono (by omega))
      exact lt_asymm h1 h2
  set η := (𝒯.L.ladder a).point with hη
  -- the play of ONE along the ladder
  let G : ℕ ×ₗ ℕ → Cov X := fun p => H (node η ((ofLex p).1 + 1)) p
  have hrow : ∀ n m j, m < n → H (node η n) (toLex (m, j)) = G (toLex (m, j)) := by
    intro n m j hmn
    induction n, hmn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      rw [← ih]
      refine hHne _ _ _ ?_
      rw [length_node]
      change m ≠ n
      omega
  have hstne : ∀ n s g i p, (ofLex p).1 ≠ n → st n s g i p = g p := by
    intro n s g i p hp
    induction i with
    | zero => rfl
    | succ i ih =>
      rw [hst, Function.update_of_ne, ih]
      rintro rfl
      exact hp rfl
  have hstle : ∀ n s g i j, j < i →
      st n s g i (toLex (n, j)) = st n s g (j + 1) (toLex (n, j)) := by
    intro n s g i j hji
    induction i, hji using Nat.le_induction with
    | base => rfl
    | succ i hi ih =>
      rw [hst, Function.update_of_ne, ih]
      intro h
      have : j = i := congrArg (fun p => (ofLex p).2) h
      omega
  have hGst : ∀ n i, ∀ p ≤ toLex (n, i),
      G p = st n (node η (n + 1)) (H (node η n)) (i + 1) p := by
    intro n i p hp
    obtain ⟨⟨m, j⟩, rfl⟩ := toLex.surjective p
    rcases Prod.Lex.le_iff.1 hp with h | ⟨h, hj⟩
    · change m < n at h
      exact (hrow n m j h).symm.trans
        (hstne n (node η (n + 1)) (H (node η n)) (i + 1) (toLex (m, j))
          (show m ≠ n by omega)).symm
    · change m = n at h
      change j ≤ i at hj
      subst h
      rw [hstle _ _ _ _ _ (Nat.lt_succ_of_le hj)]
      have := hHeq (η m) (node η m) j
      rw [length_node] at this
      exact this
  have hmiss : ∀ n i, 𝒯.z a ∉ σ (toLex (n, i)) G := by
    intro n i
    let x := P (toLex (n, i)) (st n (node η (n + 1)) (H (node η n)) i)
    have hσeq : σ (toLex (n, i)) G = ρ (node η (n + 1)) x := by
      rw [hcongr _ _ _ (hGst n i), hst]
      exact hC _ _ _ (hℬ.isOpen (hρℬ _ _)) (hρx _ _) (hρu _ _)
    have hxS : x ∈ S (node η n) := by
      refine ⟨ans n (node η (n + 1)) (H (node η n)) i, ?_, ?_⟩
      · have gen : ∀ i, ∀ B ∈ ans n (node η (n + 1)) (H (node η n)) i, B ∈ ℬ := by
          intro i
          induction i with
          | zero => exact fun B hB => absurd hB List.not_mem_nil
          | succ i ih =>
            intro B hB
            rcases List.mem_cons.1 hB with rfl | hB
            · exact hρℬ _ _
            · exact ih B hB
        exact gen i
      · rw [hans, length_node]
    have hxK : x ∉ 𝒯.K (node η (n + 1)) := fun h => ha n ⟨x, hxS, h⟩
    rw [hσeq]
    exact fun h => disjoint_left.1 (hρK _ _ hxK) h (𝒯.mem a (n + 1))
  have huniv := hwin (fun p => (G p).val) fun p => (G p).property
  obtain ⟨p, hp⟩ := mem_iUnion.1 (huniv.ge (mem_univ (𝒯.z a)))
  exact hmiss (ofLex p).1 (ofLex p).2 hp

end Negative

end TopologyByExample.OpenProblems.Resolved.PointOpenTree
