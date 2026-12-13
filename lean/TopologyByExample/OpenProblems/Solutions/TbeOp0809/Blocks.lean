/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Batch

/-!
# Normality forbids uncountably many isolated infinite blocks

Each block can be detected by one probe with a gap to the other blocks. Pairing
blocks gives two disjoint closed families. A separation would force continuum many
branches to be discrete in the closure of a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


/-- Two blocks for each index. -/
abbrev Cell := O × Bool × ℕ

variable {X : Type} [MetricSpace X] {f : Spaced Cell X}

/-- Each block lies inside its own inner trace and no other block touches the outer one. -/
@[expose] def Detect (f : Spaced Cell X) : Prop :=
  ∀ i v, ∃ p : Probe X, (∀ n, (i, v, n) ∈ near f p) ∧
    ∀ j w n, (j, w, n) ∈ trace f p → i = j ∧ v = w

private def Hits (A : Spot f) := ∀ i v, ∃ n, (i, v, n) ∈ A.s

private theorem closed_hits (det : Detect f) : IsClosed {A : Spot f | Hits A} := by
  refine closed_all fun i ↦ closed_all fun v ↦ ?_
  obtain ⟨p, h, k⟩ := det i v
  have eq : {A : Spot f | ∃ n, (i, v, n) ∈ A.s} =
      {A | infDist p.x (f.pt '' A.s) ≤ p.r} := by
    ext A
    constructor
    · rintro ⟨n, hn⟩
      exact (infDist_le_dist_of_mem (mem_image_of_mem f.pt hn)).trans (h n)
    · intro hl
      obtain ⟨_, ⟨⟨j, w, n⟩, hj, rfl⟩, hd⟩ :=
        (infDist_lt_iff (A.ne.image f.pt)).mp (lt_of_le_of_lt hl p.gap)
      obtain ⟨rfl, rfl⟩ := k j w n hd
      exact ⟨n, hj⟩
  rw [eq]
  exact isClosed_le (spot_cont _) continuous_const

private def tag (A : Spot f) (i : O) (v : Bool) : Prop :=
  if v then (i, true, 0) ∉ A.s else (i, true, 0) ∈ A.s

private def Family (f : Spaced Cell X) (v : Bool) : Set (Spot f) :=
  {A | Hits A ∧ ∀ i j, i ≠ j → ∀ k, tag A i v → tag A j v →
    (i, v, k) ∈ A.s → (j, v, k) ∉ A.s}

private theorem closed_family (det : Detect f) (v : Bool) : IsClosed (Family f v) := by
  have ht (i : O) : IsClosed {A : Spot f | ¬tag A i v} := by
    cases v
    · exact closed_miss _
    · simpa [tag] using (closed_bit (f := f) (i, true, 0))
  refine closed_and (closed_hits det) (closed_all fun i ↦ closed_all fun j ↦
    closed_all fun _ ↦ closed_all fun k ↦ ?_)
  exact closed_imp (ht i) (closed_imp (ht j) (closed_imp (closed_miss _) (closed_miss _)))

private theorem tags_countable {v : Bool} {A : Spot f} (h : A ∈ Family f v) :
    {i | tag A i v}.Countable := by
  choose g hg using fun i : {i | tag A i v} ↦ h.1 i v
  refine Set.countable_iff_exists_injective.mpr ⟨g, ?_⟩
  intro i j he
  apply Subtype.ext
  by_contra hn
  exact h.2 _ _ hn _ i.property j.property (hg i) (he.symm ▸ hg j)

private theorem disjoint_family (f : Spaced Cell X) :
    Disjoint (Family f true) (Family f false) := by
  apply disjoint_left.mpr
  intro A ha hb
  apply not_countable_univ (α := O)
  apply Countable.mono _ ((tags_countable ha).union (tags_countable hb))
  intro i _
  exact or_iff_not_imp_left.mpr (by simp [tag])

/-- At two successive stages the choices use opposite values of a single bit. -/
private def bit (b : Branch) (n : ℕ) : Bool :=
  if n % 2 = 0 then b (n / 2) else !(b (n / 2))

private theorem bit_det {b c : Branch} (h : ∀ n, bit b n = true → bit c n = true) :
    b = c := by
  funext n
  have h₁ := h (2*n)
  have h₂ := h (2*n+1)
  have hy : (2*n+1) / 2 = n := by omega
  simp [bit, hy] at h₁ h₂
  cases hb : b n <;> cases hc : c n <;> simp_all

open Classical in
private def mode (a : Plan) (b : Branch) (i : O) :=
  if i ∈ a.dom then bit b (a.lev i) else true

private theorem mode_cont (a : Plan) (i : O) : Continuous (fun b ↦ mode a b i) := by
  unfold mode bit
  split_ifs
  · exact continuous_apply _
  · exact (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply _)
  · exact continuous_const

open Classical in
private def before (f : Spaced Cell X) (a : Plan) (S : Set O) : Spot f :=
  ⟨{z | z.1 ∈ a.dom → z.2.1 = decide (z.1 ∈ S) → z.2.2 = a.lab z.1 + 1},
    (⊥, true, a.lab ⊥ + 1), fun _ _ ↦ rfl⟩

private theorem before_mem (a : Plan) (S : Set O) :
    before f a S ∈ Family f true := by
  classical
  have restrict (i : O) (h : tag (before f a S) i true) {k : ℕ}
      (hk : (i, true, k) ∈ (before f a S).s) : i ∈ a.dom ∧ k = a.lab i + 1 := by
    have hi : i ∈ a.dom := by
      by_contra hn
      exact h (fun h' _ ↦ (hn h').elim)
    have he : true = decide (i ∈ S) := by
      by_contra hn
      exact h (fun _ h' ↦ (hn h').elim)
    exact ⟨hi, hk hi he⟩
  refine ⟨fun i v ↦ ⟨a.lab i + 1, fun _ _ ↦ rfl⟩, ?_⟩
  intro i j hn k hi hj hki hkj
  obtain ⟨h₁, h₂⟩ := restrict i hi hki
  obtain ⟨h₃, h₄⟩ := restrict j hj hkj
  exact hn (a.inj h₁ h₃ (Nat.succ.inj (h₂.symm.trans h₄)))

private def after (f : Spaced Cell X) (a : Plan) (b : Branch) : Spot f :=
  ⟨{z | z.2.1 = mode a b z.1 → z.2.2 = a.lab z.1 + 1},
    (⊥, true, a.lab ⊥ + 1), fun _ ↦ rfl⟩

private theorem after_mem (a : Plan) (b : Branch) : after f a b ∈ Family f false := by
  classical
  have restrict (i : O) (h : tag (after f a b) i false) {k : ℕ}
      (hk : (i, false, k) ∈ (after f a b).s) : i ∈ a.dom ∧ k = a.lab i + 1 := by
    have hm : mode a b i ≠ true := fun he ↦ Nat.zero_ne_add_one _ (h he.symm)
    have hi : i ∈ a.dom := by
      by_contra hn
      exact hm (by simp [mode, hn])
    exact ⟨hi, hk (Bool.eq_false_iff.mpr hm).symm⟩
  refine ⟨fun i v ↦ ⟨a.lab i + 1, fun _ ↦ rfl⟩, ?_⟩
  intro i j hn k hi hj hki hkj
  obtain ⟨h₁, h₂⟩ := restrict i hi hki
  obtain ⟨h₃, h₄⟩ := restrict j hj hkj
  exact hn (a.inj h₁ h₃ (Nat.succ.inj (h₂.symm.trans h₄)))

private theorem cut (f : Spaced Cell X) {U : Set (Spot f)} (hu : IsOpen U)
    (hp : Family f true ⊆ U) :
    ∃ a : Plan, a.dom.Countable ∧ ∀ b c : Branch, b ≠ c →
      ∃ A ∈ U, (after f a b).s ⊆ A.s ∧ A.s ⊆ (after f a b).s ∪ (after f a c).s := by
  classical
  let t (a : Plan) (S : Set O) :=
    (getTests hu (hp (before_mem (f := f) a S))).some
  obtain ⟨p, a, hc, he, hl, hf⟩ :=
    batches (fun a S ↦ Prod.fst '' (t a S).F) (fun a S ↦ (t a S).fin.image _)
  refine ⟨a, hc, ?_⟩
  intro b c hbc
  obtain ⟨n, hb, hc⟩ : ∃ n, bit b n = true ∧ bit c n ≠ true := by
    by_contra! h
    exact hbc (bit_det h)
  let S := {i | i ∈ (p n).dom ∧ mode a b i = true}
  have hs : S ⊆ (p n).dom := fun _ h ↦ h.1
  let A : Spot f := ⟨(after f a b).s ∪ (t (p n) S).F,
    (after f a b).ne.mono subset_union_left⟩
  have eq (i : O) (hi : i ∈ (p n).dom) :
      @decide (i ∈ S) (Classical.propDecidable _) = mode a b i := by
    simp [S, hi]
  have sub : (after f a b).s ⊆ (before f (p n) S).s := by
    rintro ⟨i, v, k⟩ h hi hv
    exact (h (hv.trans (eq i hi))).trans (congrArg Nat.succ (he n i hi).2.1.symm)
  refine ⟨A, (t (p n) S).down subset_union_right (union_subset sub (t (p n) S).sub),
    subset_union_left, union_subset subset_union_left ?_⟩
  rintro ⟨i, v, k⟩ hk
  by_cases hi : i ∈ (p n).dom
  · left
    intro hv
    exact ((t (p n) S).sub hk hi (hv.trans (eq i hi).symm)).trans
      (congrArg Nat.succ (he n i hi).2.1)
  have hj : i ∈ (p (n+1)).dom := hf n S hs ⟨_, hk, rfl⟩
  have hd := (he (n+1) i hj).1
  have hr := hl n i hj hi
  cases v
  · left
    change false = mode a b i → _
    simp [mode, hd, hr, hb]
  · right
    change true = mode a c i → _
    simp [mode, hd, hr, hc]

/-- Normality rules out the paired configuration with distinguishing probes. -/
theorem no_detect (hn : WNormal X) (det : Detect f) : False := by
  classical
  have inst := normal_spots f hn
  obtain ⟨U, V, hu, hv, hp, hq, hd⟩ := normal_separation
    (closed_family det true) (closed_family det false) (disjoint_family f)
  obtain ⟨a, hdom, hcut⟩ := cut f hu hp
  let q := after f a
  have hclosed : IsClosed (range q) := by
    apply closed_branches
    rintro ⟨i, v, k⟩
    exact (isClopen_discrete {w : Bool | v = w → k = a.lab i + 1}).preimage (mode_cont a i)
  have hdisc (b : Branch) : ∃ W : Set (Spot f), IsOpen W ∧ q b ∈ W ∧
      ∀ c, q c ∈ W → b = c := by
    obtain ⟨t⟩ := getTests hv (hq (after_mem a b))
    obtain ⟨W, hw, hb, hs⟩ := t.lower
    refine ⟨W, hw, hb, fun c hc ↦ ?_⟩
    by_contra hne
    obtain ⟨A, ha, hsub, hbound⟩ := hcut b c hne
    refine disjoint_left.mp hd ha (t.capture A (t.sub.trans hsub) (fun p h ↦ ?_))
    exact (disjoint_union_right.mpr ⟨hs _ hb p h, hs _ hc p h⟩).mono_right hbound
  have hsmall : (a.dom ×ˢ (univ : Set (Bool × ℕ))).Countable :=
    hdom.prod countable_univ
  obtain ⟨D, hD, hden⟩ := common_closure q _ hsmall (by
    rintro b c ⟨i, v, k⟩ hi
    have h : i ∉ a.dom := fun h ↦ hi ⟨h, mem_univ _⟩
    simp [q, after, mode, h])
  exact jones q hclosed hdisc D hD hden

/-- A countably infinite block of points, with its positive test. -/
structure Block (f : Spaced O X) where
  /-- Probe distinguishing this block. -/
  p : Probe X
  /-- Indices of the selected points. -/
  B : Set O
  /-- Enough points to code all positive integers. -/
  inf : B.Infinite
  /-- Countability is needed in the subsequent recursions. -/
  small : B.Countable
  /-- The test sees its own points. -/
  hit : B ⊆ near f p

/-- A separated family cannot support uncountably many such infinite blocks. -/
theorem no_blocks (hn : WNormal X) {g : Spaced O X} (C : O → Block g)
    (off : ∀ i j, i ≠ j → Disjoint (trace g (C i).p) (C j).B) : False := by
  classical
  obtain ⟨e⟩ := repeat_requests
  obtain ⟨u, v, huv⟩ := exists_pair_ne O
  let code (i : O) (w : Bool) := e.symm (i, if w then u else v)
  have inj {i j : O} {w z : Bool} (h : code i w = code j z) : i = j ∧ w = z := by
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj (e.symm.injective h)
    refine ⟨h₁, ?_⟩
    cases w <;> cases z <;> simp_all
  let t (i : O) := Set.Infinite.natEmbedding (C i).B (C i).inf
  let a (z : Cell) := (t (code z.1 z.2.1) z.2.2).val
  have unique {i j w z n} (h : a (j, z, n) ∈ trace g (C (code i w)).p) :
      i = j ∧ w = z := by
    apply inj
    by_contra ne
    exact disjoint_left.mp (off _ _ ne) h (t _ n).property
  have ai : Injective a := by
    rintro ⟨i, w, m⟩ ⟨j, z, n⟩ he
    have hm : a (i, w, m) ∈ trace g (C (code i w)).p :=
      near_sub _ _ ((C _).hit (t _ m).property)
    obtain ⟨rfl, rfl⟩ := unique (i := i) (w := w) (j := j) (z := z) (n := n) (he ▸ hm)
    exact congrArg (fun k ↦ (i, w, k)) ((t _).injective (Subtype.ext he))
  obtain ⟨ε, hε, hg⟩ := g.sep
  let f : Spaced Cell X := ⟨g.pt ∘ a, ε, hε, fun _ _ h ↦ hg (fun he ↦ h (ai he))⟩
  apply no_detect hn (f := f)
  intro i w
  exact ⟨(C (code i w)).p, fun n ↦ (C _).hit (t _ n).property,
    fun _ _ _ h ↦ unique h⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
