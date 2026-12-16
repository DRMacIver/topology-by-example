/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Dowker

/-!
# Countable paracompactness from monotone normality

The argument uses the well-ordering idea in David Gao's answer to
https://math.stackexchange.com/questions/5012078. Here we index sequences by
lower bounds for the ranks, so that no subsequence extraction is necessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.MonotoneCover

variable {X : Type*} [TopologicalSpace X]

private theorem selector (r : X → ℕ) (V : X → ℕ → Set X)
    (hm : ∀ x, Antitone (V x))
    (hc : ∀ x y, y ∈ closure (V x 0) → r y ≤ r x) :
    ∃ W : X → Set X, (∀ y, IsOpen (W y) ∧ y ∈ W y) ∧
      ∀ (a : ℕ → X), (∀ n, n ≤ r (a n)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ W (a j)) →
        (∀ i j, r (a i) < r (a j) → a i ∈ V (a j) (r (a j))) →
        (∀ x y z n, r x < r y → r y < n → n ≤ r z →
          x ∈ V y (r y) → x ∈ V z (n - r x) → y ∈ V z (n - r y)) → False := by
  classical
  let A := {a : ℕ → X // ∀ n, n ≤ r (a n)}
  let R (x : X) : Set A := {b | ∀ n, r x < n → x ∈ V (b.val n) (n - r x)}
  have wf : WellFounded (WellOrderingRel : A → A → Prop) := WellOrderingRel.isWellOrder.wf
  have pick (x : X) : ∃ W : Set X, (IsOpen W ∧ x ∈ W) ∧
      ∀ b ∈ R x, (∀ c ∈ R x, ¬WellOrderingRel c b) →
        ∀ m, m < r x → r (b.val m) < r x → Disjoint W (closure (V (b.val m) 0)) := by
    by_cases h : (R x).Nonempty
    · let b := wf.min (R x) h
      let I := {m | m < r x ∧ r (b.val m) < r x}
      have hi : I.Finite := (finite_Iio (r x)).subset fun _ hm ↦ hm.1
      refine ⟨⋂ m ∈ I, (closure (V (b.val m) 0))ᶜ,
        ⟨hi.isOpen_biInter fun _ _ ↦ isClosed_closure.isOpen_compl,
        mem_iInter₂.mpr fun m hm hx ↦ hm.2.not_ge (hc _ _ hx)⟩, ?_⟩
      intro c hcr hl m hm hr
      have he : c = b := Std.Trichotomous.trichotomous (r := WellOrderingRel) c b
        (wf.not_lt_min _ hcr) (hl b (wf.min_mem _ h))
      subst c
      exact disjoint_left.mpr fun y hy hz ↦ mem_iInter₂.mp hy m ⟨hm, hr⟩ hz
    exact ⟨univ, ⟨isOpen_univ, trivial⟩, fun b hb ↦ (h ⟨b, hb⟩).elim⟩
  choose W hw hex using pick
  refine ⟨W, hw, ?_⟩
  intro a ha hw' hv hs
  let T := ⋃ i, R (a i)
  have ht : T.Nonempty := ⟨⟨a, ha⟩, mem_iUnion.mpr ⟨0, fun n hn ↦
    hm (a n) ((Nat.sub_le _ _).trans (ha n)) (hv 0 n (hn.trans_le (ha n)))⟩⟩
  let b := wf.min T ht
  obtain ⟨i, hi⟩ := mem_iUnion.mp (show b ∈ T from wf.min_mem T ht)
  let m := r (a i) + 1
  let j := r (b.val m) + 1
  have hmi : r (a i) < m := Nat.lt_succ_self _
  have hmj : r (b.val m) < r (a j) := (Nat.lt_succ_self _).trans_le (ha j)
  have hij := hmi.trans_le ((b.property m).trans hmj.le)
  have hj : b ∈ R (a j) := fun n hn ↦
    hs _ _ _ n hij hn (b.property n) (hv i j hij) (hi n (hij.trans hn))
  exact disjoint_left.mp (hex _ b hj (fun c h ↦ wf.not_lt_min T (mem_iUnion.mpr ⟨j, h⟩))
    m ((b.property m).trans_lt hmj) hmj) (hw' i j hij)
    (subset_closure (hm _ (Nat.zero_le _) (hi m hmi)))

/-- A monotonically normal space is countably paracompact. -/
theorem countablyParacompact [MonotonicallyNormalSpace X] : CountablyParacompactSpace X := by
  classical
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty fun F hf hm he ↦ ?_
  have out (x : X) : ∃ n, x ∉ F n := by
    by_contra! h
    exact (show x ∉ ⋂ n, F n by rw [he]; simp) (mem_iInter.mpr h)
  let r (x : X) := Nat.find (out x)
  have init (x : X) : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ closure U ⊆ (F (r x))ᶜ := by
    obtain ⟨U, hu, hx, h⟩ := normal_exists_closure_subset isClosed_singleton
      (hf (r x)).isOpen_compl (singleton_subset_iff.mpr (Nat.find_spec (out x)))
    exact ⟨U, hu, hx (mem_singleton _), h⟩
  choose U hu hxu hcu using init
  obtain ⟨m, ho, hcross⟩ := MonotonicallyNormalSpace.operator (X := X)
  let V (x : X) : ℕ → Set X := Nat.rec (U x) fun _ s ↦ m x s ∩ s
  have hv (x : X) (n : ℕ) : IsOpen (V x n) ∧ x ∈ V x n := by
    induction n with
    | zero => exact ⟨hu x, hxu x⟩
    | succ n ih =>
      obtain ⟨ha, hb⟩ := ho x _ ih.1 ih.2
      exact ⟨ha.inter ih.1, hb, ih.2⟩
  have hd (x : X) : Antitone (V x) :=
    antitone_nat_of_succ_le fun n ↦ inter_subset_right
  have hr (x y : X) (h : y ∈ closure (V x 0)) : r y ≤ r x :=
    Nat.find_min' (out y) (hcu x h)
  have bound {x y : X} {n : ℕ} (h : y ∈ V x n) : r y ≤ r x :=
    hr x y (subset_closure (hd x (Nat.zero_le _) h))
  obtain ⟨W, hw, hbad⟩ := selector r V hd hr
  let P (x : X) := W x ∩ V x (r x)
  have hp (x : X) : IsOpen (P x) ∧ x ∈ P x :=
    ⟨(hw x).1.inter (hv x _).1, (hw x).2, (hv x _).2⟩
  let G (n : ℕ) := ⋃ x ∈ F n, m x (P x)
  have hg (n : ℕ) : IsOpen (G n) :=
    isOpen_biUnion fun x _ ↦ (ho x _ (hp x).1 (hp x).2).1
  have hfg (n : ℕ) : F n ⊆ G n := fun x hx ↦
    mem_iUnion₂.mpr ⟨x, hx, (ho x _ (hp x).1 (hp x).2).2⟩
  choose H hH hFH hHG using fun n ↦ normal_exists_closure_subset (hf n) (hg n) (hfg n)
  refine ⟨H, hH, hFH, eq_empty_of_forall_notMem fun p h ↦ ?_⟩
  choose a ha hap using fun n ↦ mem_iUnion₂.mp (hHG n (mem_iInter.mp h n))
  have hle (n : ℕ) : n ≤ r (a n) := le_of_not_gt fun hl ↦
    Nat.find_spec (out (a n)) (hm hl.le (ha n))
  have ha' (i j : ℕ) (hij : r (a i) < r (a j)) : a i ∈ P (a j) :=
    (hcross _ _ (hp _).1 (hp _).2 _ _ (hp _).1 (hp _).2
      ⟨p, hap i, hap j⟩).resolve_right fun h ↦ hij.not_ge (bound h.2)
  refine hbad a hle (fun i j h ↦ (ha' i j h).1) (fun i j h ↦ (ha' i j h).2) ?_
  intro x y z n hxy hyn hn hxy' hxz
  have h1 : x ∈ V y (0 + 1) := hd y (show 0 + 1 ≤ r y by omega) hxy'
  have h2 : x ∈ V z (n - r y + 1) := hd z (show n - r y + 1 ≤ n - r x by omega) hxz
  exact (hcross y _ (hv y 0).1 (hv y 0).2 z _ (hv z (n - r y)).1 (hv z _).2
    ⟨x, h1.1, h2.1⟩).resolve_right fun h ↦ (hyn.trans_le hn).not_ge (bound (n := 0) h)

end TopologyByExample.MonotoneCover
