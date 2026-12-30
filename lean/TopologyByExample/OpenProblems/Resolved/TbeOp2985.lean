/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.BernsteinMichaelLine

/-!
# Indeterminacy of the Morita `P`-space game on a Bernstein Michael line

Let `B` be a Bernstein set and refine the real line by isolating the points of `B`.

Player II has no winning strategy: let Player I play the parts outside `B` of nested dyadic
intervals. There are only countably many such finite histories, and each reply misses only a
countable compact subset of `B` from the corresponding interval. A point of `B` avoiding all these
countably many sets survives every reply, although the closed moves have empty intersection.

Player I has no winning strategy: attach to a position consistent with the strategy a small closed
ball meeting the closure of the part of the current move outside `B`. A derivative of the set of
such pairs, retaining those which split into two later pairs with disjoint balls, ends in the
empty set, since otherwise a Cantor set lies in `B`. Each pair carries an ordinal rank, and at
most one point is approached by later pairs of the same rank. Player II beats the strategy by
taking thinner and thinner neighbourhoods of the closure while removing finitely many of these
recorded points.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Function Filter Topology Metric
open TopologyByExample TopologyByExample.BernsteinUncountableClosed
open TopologyByExample.BernsteinMichaelLine TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2985

private theorem isOpen_iff_pt (s : Set Pt) :
    IsOpen s ↔
      ∀ x ∈ s, x.val ∉ bern → ∃ U : Set ℝ, IsOpen U ∧ x.val ∈ U ∧ Pt.val ⁻¹' U ⊆ s :=
  Iff.rfl

private theorem t2 : T2Space Pt := by
  refine T2Space.of_injective_continuous (f := Pt.val) (fun _ _ h ↦ Pt.ext h) ?_
  exact ⟨fun U hU x hx _ ↦ ⟨U, hU, hx, subset_rfl⟩⟩

private theorem countable_of_compact {C : Set ℝ} (hC : IsCompact C) (h : C ⊆ bern) :
    C.Countable := by
  by_contra hu
  obtain ⟨x, hx, hxb⟩ := meets_compl hC.isClosed hu
  exact hxb (h hx)

/-! ### Player II has no winning strategy -/

private def dyad (n : ℕ) (k : ℤ) : Set ℝ := Icc ((k : ℝ) / 2 ^ n) (((k : ℝ) + 1) / 2 ^ n)

private def move (n : ℕ) (k : ℤ) : Set Pt := {x | x.val ∈ dyad n k ∧ x.val ∉ bern}

private theorem isClosed_move (n : ℕ) (k : ℤ) : IsClosed (move n k) := by
  rw [← isOpen_compl_iff, isOpen_iff_pt]
  intro x hx hb
  refine ⟨(dyad n k)ᶜ, isClosed_Icc.isOpen_compl, fun h ↦ hx ⟨h, hb⟩, ?_⟩
  exact fun y hy h ↦ hy h.1

private theorem mem_dyad_floor (b : ℝ) (n : ℕ) : b ∈ dyad n ⌊b * 2 ^ n⌋ := by
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  constructor
  · rw [div_le_iff₀ h2]
    exact Int.floor_le _
  · rw [le_div_iff₀ h2]
    exact (Int.lt_floor_add_one _).le

private theorem dyad_floor_succ (b : ℝ) (n : ℕ) :
    dyad (n + 1) ⌊b * 2 ^ (n + 1)⌋ ⊆ dyad n ⌊b * 2 ^ n⌋ := by
  have h2 : (0 : ℝ) < 2 ^ n := by positivity
  have hy : b * 2 ^ (n + 1) = 2 * (b * 2 ^ n) := by ring
  have h1 : 2 * ⌊b * 2 ^ n⌋ ≤ ⌊b * 2 ^ (n + 1)⌋ := by
    rw [Int.le_floor, hy]
    push_cast
    linarith [Int.floor_le (b * 2 ^ n)]
  have h3 : ⌊b * 2 ^ (n + 1)⌋ + 1 ≤ 2 * ⌊b * 2 ^ n⌋ + 2 := by
    have : ⌊b * 2 ^ (n + 1)⌋ < 2 * ⌊b * 2 ^ n⌋ + 2 := by
      rw [Int.floor_lt, hy]
      push_cast
      linarith [Int.lt_floor_add_one (b * 2 ^ n)]
    lia
  have h1' : 2 * (⌊b * 2 ^ n⌋ : ℝ) ≤ ⌊b * 2 ^ (n + 1)⌋ := by exact_mod_cast h1
  have h3' : (⌊b * 2 ^ (n + 1)⌋ : ℝ) + 1 ≤ 2 * ⌊b * 2 ^ n⌋ + 2 := by exact_mod_cast h3
  have key : ∀ u v : ℝ, 2 * u ≤ v → v + 1 ≤ 2 * u + 2 →
      Icc (v / 2 ^ (n + 1)) ((v + 1) / 2 ^ (n + 1)) ⊆ Icc (u / 2 ^ n) ((u + 1) / 2 ^ n) := by
    intro u v hu hv
    refine Icc_subset_Icc ?_ ?_
    · rw [div_le_div_iff₀ h2 (by positivity), pow_succ]
      nlinarith
    · rw [div_le_div_iff₀ (by positivity) h2, pow_succ]
      nlinarith
  exact key _ _ h1' h3'

private theorem not_player2 : ¬ MoritaPGamePlayer2Wins Pt := by
  rintro ⟨τ, hτ⟩
  let W : (n : ℕ) → (Fin (n + 1) → ℤ) → Set ℝ := fun n k ↦
    interior {r : ℝ | (⟨r⟩ : Pt) ∈ τ n (fun i ↦ move i.val (k i))}
  let D : (n : ℕ) → (Fin (n + 1) → ℤ) → Set ℝ := fun n k ↦ dyad n (k (Fin.last n)) \ W n k
  let E : Set ℝ := ⋃ n, ⋃ k, ⋃ (_ : D n k ⊆ bern), D n k
  have hE : E.Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun k ↦ countable_iUnion fun h ↦
      countable_of_compact (isCompact_Icc.diff isOpen_interior) h
  obtain ⟨b, hb, hbE⟩ : ∃ b ∈ bern, b ∉ E :=
    not_subset.1 fun h ↦ not_countable_bern (hE.mono h)
  let k : ℕ → ℤ := fun n ↦ ⌊b * 2 ^ n⌋
  have hanti : Antitone fun n ↦ move n (k n) :=
    antitone_nat_of_succ_le fun n x hx ↦ ⟨dyad_floor_succ b n hx.1, hx.2⟩
  obtain ⟨hU, hend⟩ := hτ (fun n ↦ move n (k n)) (fun n ↦ isClosed_move n (k n)) hanti
  rcases hend with ⟨x, hx⟩ | hempty
  · rw [mem_iInter] at hx
    have hxb : x.val = b := by
      refine eq_of_forall_dist_le fun ε hε ↦ ?_
      obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
      refine (Real.dist_le_of_mem_Icc (hx n).1 (mem_dyad_floor b n)).trans (le_trans ?_ hn.le)
      rw [div_pow, one_pow]
      apply le_of_eq
      ring
    exact (hx 0).2 (hxb ▸ hb)
  · have hmem : (⟨b⟩ : Pt) ∈ ⋂ n, τ n (fun i ↦ move i.val (k i.val)) := by
      refine mem_iInter.2 fun n ↦ ?_
      have hD : D n (fun i ↦ k i.val) ⊆ bern := by
        rintro r ⟨hr, hrW⟩
        by_contra hrb
        have hrU := (hU n).2 (show (⟨r⟩ : Pt) ∈ move n (k n) from ⟨hr, hrb⟩)
        obtain ⟨V, hV, hrV, hVU⟩ := (hU n).1 _ hrU hrb
        have hsub : V ⊆ {r : ℝ | (⟨r⟩ : Pt) ∈ τ n (fun i ↦ move i.val (k i.val))} :=
          fun s hs ↦ hVU (a := ⟨s⟩) hs
        exact hrW (interior_maximal hsub hV hrV)
      by_contra hbU
      refine hbE (mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨fun i ↦ k i.val, mem_iUnion.2 ⟨hD, ?_⟩⟩⟩)
      refine ⟨mem_dyad_floor b n, fun h ↦ hbU ?_⟩
      exact interior_subset (s := {r : ℝ | (⟨r⟩ : Pt) ∈ τ n (fun i ↦ move i.val (k i.val))}) h
    rw [hempty] at hmem
    exact hmem

/-! ### Player I has no winning strategy -/

section PlayerOne

variable (σ : (n : ℕ) → (Fin n → Set Pt) → Set Pt)

/-- The move of Player I after the replies in `h`. -/
private def F (h : List (Set Pt)) : Set Pt := σ h.length h.get

private def K (h : List (Set Pt)) : Set ℝ := closure {r : ℝ | r ∉ bern ∧ (⟨r⟩ : Pt) ∈ F σ h}

private def Legal (h : List (Set Pt)) : Prop :=
  ∀ (i : ℕ) (hi : i < h.length), IsOpen h[i] ∧ F σ (h.take i) ⊆ h[i]

private structure Pos where
  h : List (Set Pt)
  q : ℚ
  m : ℕ

private def ball (p : Pos) : Set ℝ := closedBall (p.q : ℝ) ((1 / 2) ^ p.m)

private def Good (p : Pos) : Prop := Legal σ p.h ∧ (K σ p.h ∩ ball p).Nonempty

private structure Desc (a p : Pos) : Prop where
  pre : p.h <+: a.h
  len : p.h.length < a.h.length
  sub : ball a ⊆ ball p
  lev : p.m < a.m
  good : Good σ a

private def Split (S : Set Pos) (p : Pos) : Prop :=
  ∃ a ∈ S, ∃ b ∈ S, Desc σ a p ∧ Desc σ b p ∧ Disjoint (ball a) (ball b)

/-- The derivative sequence of the set of positions. -/
private def P (α : Ordinal.{0}) : Set Pos :=
  {p | Good σ p ∧ ∀ β < α, Split σ (P β) p}
termination_by α

private theorem mem_P {α : Ordinal.{0}} {p : Pos} :
    p ∈ P σ α ↔ Good σ p ∧ ∀ β < α, Split σ (P σ β) p := by
  rw [P]
  rfl

private theorem F_ofFn (n : ℕ) (f : Fin n → Set Pt) : F σ (List.ofFn f) = σ n f := by
  have key : ∀ (m : ℕ) (e : m = n), σ m (fun i ↦ f (Fin.cast e i)) = σ n f := by
    rintro m rfl
    rfl
  have : (List.ofFn f).get = fun i ↦ f (Fin.cast List.length_ofFn i) := by
    funext i
    exact List.get_ofFn f i
  rw [F, this]
  exact key _ _

private theorem ofFn_eq_of_getElem (U : ℕ → Set Pt) (h : List (Set Pt)) (n : ℕ)
    (hn : n ≤ h.length) (hU : ∀ (i : ℕ) (hi : i < h.length), U i = h[i]) :
    List.ofFn (fun i : Fin n ↦ U i.val) = h.take n := by
  refine List.ext_getElem (by simp [hn]) fun i h1 _ ↦ ?_
  have hi : i < h.length := lt_of_lt_of_le (by simpa using h1) hn
  simp [hU i hi]

private theorem F_anti
    (hF : ∀ U : ℕ → Set Pt, Antitone fun n ↦ σ n (fun i ↦ U i.val))
    {h h' : List (Set Pt)} (hp : h <+: h') : F σ h' ⊆ F σ h := by
  let U : ℕ → Set Pt := fun i ↦ h'.getD i ∅
  have hU : ∀ (i : ℕ) (hi : i < h'.length), U i = h'[i] := fun i hi ↦ by simp [U, hi]
  have key : ∀ n ≤ h'.length, F σ (h'.take n) = σ n (fun i ↦ U i.val) := by
    intro n hn
    rw [← ofFn_eq_of_getElem U h' n hn hU, F_ofFn]
  have h1 := key h'.length le_rfl
  have h2 := key h.length hp.length_le
  rw [List.take_length] at h1
  rw [← List.prefix_iff_eq_take.1 hp] at h2
  rw [h1, h2]
  exact hF U hp.length_le

private theorem K_anti
    (hF : ∀ U : ℕ → Set Pt, Antitone fun n ↦ σ n (fun i ↦ U i.val))
    {h h' : List (Set Pt)} (hp : h <+: h') : K σ h' ⊆ K σ h :=
  closure_mono fun _ hr ↦ ⟨hr.1, F_anti σ hF hp hr.2⟩

private theorem mem_of_mem_K {h : List (Set Pt)} (hc : IsClosed (F σ h)) {r : ℝ} (hr : r ∈ K σ h)
    (hb : r ∉ bern) : (⟨r⟩ : Pt) ∈ F σ h := by
  by_contra hn
  obtain ⟨V, hV, hrV, hVs⟩ := (isOpen_iff_pt _).1 hc.isOpen_compl ⟨r⟩ hn hb
  obtain ⟨s, hsV, hs⟩ := mem_closure_iff.1 hr V hV hrV
  exact hVs (show (⟨s⟩ : Pt) ∈ Pt.val ⁻¹' V from hsV) hs.2

private theorem F_closed
    (hc : ∀ (U : ℕ → Set Pt) (n : ℕ), IsClosed (σ n (fun i ↦ U i.val)))
    (h : List (Set Pt)) : IsClosed (F σ h) := by
  have := hc (fun i ↦ h.getD i ∅) h.length
  rwa [← F_ofFn σ, ofFn_eq_of_getElem (fun i ↦ h.getD i ∅) h _ le_rfl (fun i hi ↦ by simp [hi]),
    List.take_length] at this

private theorem Desc.trans {a b c : Pos} (h₁ : Desc σ a b) (h₂ : Desc σ b c) : Desc σ a c :=
  ⟨h₂.pre.trans h₁.pre, h₂.len.trans h₁.len, h₁.sub.trans h₂.sub, h₂.lev.trans h₁.lev, h₁.good⟩

private theorem P_desc {α : Ordinal.{0}} {a p : Pos} (hp : Good σ p) (ha : Desc σ a p)
    (h : a ∈ P σ α) : p ∈ P σ α := by
  rw [mem_P] at h ⊢
  refine ⟨hp, fun β hβ ↦ ?_⟩
  obtain ⟨c, hc, d, hd, hca, hda, hcd⟩ := h.2 β hβ
  exact ⟨c, hc, d, hd, hca.trans σ ha, hda.trans σ ha, hcd⟩

variable (hc : ∀ (U : ℕ → Set Pt) (n : ℕ), IsClosed (σ n (fun i ↦ U i.val)))
  (hF : ∀ U : ℕ → Set Pt, Antitone fun n ↦ σ n (fun i ↦ U i.val))
  (hwin : ∀ U : ℕ → Set Pt, (∀ n, IsOpen (U n) ∧ σ n (fun i ↦ U i.val) ⊆ U n) →
    (⋂ n, σ n (fun i ↦ U i.val)) = ∅ ∧ (⋂ n, U n).Nonempty)

include hc hF hwin in
/-- A point lying in all the sets `K` along an infinite legal play belongs to `bern`. -/
private theorem mem_bern_of_chain (h : ℕ → List (Set Pt)) (hl : ∀ n, Legal σ (h n))
    (hp : ∀ n, h n <+: h (n + 1)) (hlen : ∀ n, n ≤ (h n).length) {x : ℝ}
    (hx : ∀ n, x ∈ K σ (h n)) : x ∈ bern := by
  have hmono : ∀ {a b : ℕ}, a ≤ b → h a <+: h b := by
    intro a b hab
    induction hab with
    | refl => exact List.prefix_rfl
    | step _ ih => exact ih.trans (hp _)
  let U : ℕ → Set Pt := fun i ↦ (h (i + 1)).getD i ∅
  have hU : ∀ n (i : ℕ) (hi : i < (h n).length), U i = (h n)[i] := by
    intro n i hi
    have hi' : i < (h (i + 1)).length := hlen (i + 1)
    change (h (i + 1)).getD i ∅ = _
    rw [show (h (i + 1)).getD i ∅ = (h (i + 1))[i] by simp [hi']]
    rcases le_total (i + 1) n with hle | hle
    · exact (hmono hle).getElem hi'
    · exact ((hmono hle).getElem hi).symm
  have htake : ∀ n m, m ≤ (h n).length → σ m (fun i ↦ U i.val) = F σ ((h n).take m) := by
    intro n m hm
    rw [← ofFn_eq_of_getElem U (h n) m hm (hU n), F_ofFn]
  have hlegal : ∀ n, IsOpen (U n) ∧ σ n (fun i ↦ U i.val) ⊆ U n := by
    intro n
    have hn : n < (h (n + 1)).length := hlen (n + 1)
    rw [hU (n + 1) n hn, htake (n + 1) n hn.le]
    exact hl (n + 1) n hn
  by_contra hb
  have hall : (⟨x⟩ : Pt) ∈ ⋂ n, σ n (fun i ↦ U i.val) := by
    refine mem_iInter.2 fun n ↦ ?_
    rw [htake n n (hlen n)]
    exact mem_of_mem_K σ (F_closed σ hc _)
      (K_anti σ hF (List.take_prefix n (h n)) (hx n)) hb
  rw [(hwin U hlegal).1] at hall
  exact hall

include hc hF hwin in
/-- The stable part of the derivative sequence is empty. -/
private theorem exists_not_mem_P (p₀ : Pos) : ∃ α, p₀ ∉ P σ α := by
  classical
  by_contra hcon
  push Not at hcon
  let S : Set Pos := {p | ∀ α, p ∈ P σ α}
  have hstage : ∀ p : Pos, ∃ α, p ∈ P σ α → p ∈ S := by
    intro p
    by_cases hp : p ∈ S
    · exact ⟨0, fun _ ↦ hp⟩
    · obtain ⟨α, hα⟩ := not_forall.1 hp
      exact ⟨α, fun h ↦ absurd h hα⟩
  choose a ha using hstage
  have : Small.{0} Pos :=
    small_of_injective (f := fun p : Pos ↦ (p.h, p.q, p.m)) fun x y h ↦ by
      cases x
      cases y
      simp_all
  let top : Ordinal.{0} := ⨆ p, a p
  have htop : ∀ p, p ∈ P σ top → p ∈ S := by
    intro p hp
    refine ha p ((mem_P σ).2 ⟨((mem_P σ).1 hp).1, fun β hβ ↦ ?_⟩)
    exact ((mem_P σ).1 hp).2 β (hβ.trans_le (Ordinal.le_iSup a p))
  have hsplit : ∀ p : S, Split σ S p.val := by
    intro p
    obtain ⟨c, hc', d, hd, h1, h2, h3⟩ :=
      ((mem_P σ).1 (p.property (Order.succ top))).2 top (Order.lt_succ top)
    exact ⟨c, htop c hc', d, htop d hd, h1, h2, h3⟩
  choose c0 hc0 c1 hc1 hd0 hd1 hdisj using hsplit
  let child : Bool → S → S := fun b p ↦
    if b then ⟨c1 p, hc1 p⟩ else ⟨c0 p, hc0 p⟩
  have hchild : ∀ b p, Desc σ (child b p).val p.val := by
    intro b p
    cases b
    · exact hd0 p
    · exact hd1 p
  let root : S := ⟨p₀, hcon⟩
  let node : (ℕ → Bool) → ℕ → S := fun β n ↦
    Nat.rec root (fun n s ↦ child (β n) s) n
  have hnode : ∀ β n, Desc σ (node β (n + 1)).val (node β n).val := fun β n ↦ hchild _ _
  have hgood : ∀ s : S, Good σ s.val := fun s ↦ ((mem_P σ).1 (s.property 0)).1
  have hlev : ∀ β n, n ≤ (node β n).val.m := by
    intro β n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (hnode β n).lev)
  have hlen : ∀ β n, n ≤ (node β n).val.h.length := by
    intro β n
    induction n with
    | zero => exact Nat.zero_le _
    | succ n ih => exact Nat.succ_le_of_lt (ih.trans_lt (hnode β n).len)
  have hpoint : ∀ β, ∃ x : ℝ, ∀ n, x ∈ K σ (node β n).val.h ∩ ball (node β n).val := by
    intro β
    have := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      (fun n ↦ K σ (node β n).val.h ∩ ball (node β n).val)
      (fun n ↦ inter_subset_inter (K_anti σ hF (hnode β n).pre) (hnode β n).sub)
      (fun n ↦ (hgood _).2)
      ((isCompact_closedBall _ _).inter_left isClosed_closure)
      (fun n ↦ isClosed_closure.inter isClosed_closedBall)
    obtain ⟨x, hx⟩ := this
    exact ⟨x, fun n ↦ mem_iInter.1 hx n⟩
  choose f hf using hpoint
  have hfb : ∀ β, f β ∈ bern := fun β ↦
    mem_bern_of_chain σ hc hF hwin (fun n ↦ (node β n).val.h) (fun n ↦ (hgood _).1)
      (fun n ↦ (hnode β n).pre) (hlen β) (fun n ↦ (hf β n).1)
  have hagree : ∀ β γ : ℕ → Bool, ∀ n, (∀ i < n, β i = γ i) → node β n = node γ n := by
    intro β γ n
    induction n with
    | zero => exact fun _ ↦ rfl
    | succ n ih =>
      intro h
      change child (β n) (node β n) = child (γ n) (node γ n)
      rw [h n (Nat.lt_succ_self n), ih fun i hi ↦ h i (hi.trans (Nat.lt_succ_self n))]
  have hinj : Injective f := by
    intro β γ he
    by_contra hne
    have hex : ∃ n, β n ≠ γ n := Function.ne_iff.1 hne
    have hn := Nat.find_spec hex
    have hbefore : node β (Nat.find hex) = node γ (Nat.find hex) :=
      hagree β γ _ fun i hi ↦ not_not.1 (Nat.find_min hex hi)
    have h1 := (hf β (Nat.find hex + 1)).2
    have h2 := (hf γ (Nat.find hex + 1)).2
    rw [← he] at h2
    change f β ∈ ball (child (β (Nat.find hex)) (node β (Nat.find hex))).val at h1
    change f β ∈ ball (child (γ (Nat.find hex)) (node γ (Nat.find hex))).val at h2
    rw [← hbefore] at h2
    have hd := hdisj (node β (Nat.find hex))
    cases hβ : β (Nat.find hex) <;> cases hγ : γ (Nat.find hex) <;>
      rw [hβ] at h1 hn <;> rw [hγ] at h2 hn
    · exact hn rfl
    · exact disjoint_left.1 hd h1 h2
    · exact disjoint_left.1 hd h2 h1
    · exact hn rfl
  have hcont : Continuous f := by
    refine continuous_iff_continuousAt.2 fun β ↦ Metric.tendsto_nhds.2 fun ε hε ↦ ?_
    obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos hε) (show (1 / 2 : ℝ) < 1 by norm_num)
    have hcyl : ∀ᶠ γ in 𝓝 β, ∀ i ∈ Finset.range n, γ i = β i := by
      rw [Finset.eventually_all]
      intro i _
      exact (continuous_apply i).continuousAt.eventually
        ((isOpen_discrete {β i}).mem_nhds rfl)
    filter_upwards [hcyl] with γ hγ
    have he : node γ n = node β n := hagree γ β n fun i hi ↦ hγ i (Finset.mem_range.2 hi)
    have h1 := (hf γ n).2
    have h2 := (hf β n).2
    rw [he] at h1
    have hr : (1 / 2 : ℝ) ^ (node β n).val.m ≤ (1 / 2) ^ n :=
      pow_le_pow_of_le_one (by norm_num) (by norm_num) (hlev β n)
    have h1' := (mem_closedBall.1 h1).trans hr
    have h2' := (mem_closedBall.1 h2).trans hr
    have := dist_triangle_right (f γ) (f β) ((node β n).val.q : ℝ)
    linarith
  have hcount : (range f).Countable :=
    countable_of_compact (isCompact_range hcont) (range_subset_iff.2 hfb)
  have : Countable (ℕ → Bool) := by
    have := hcount.to_subtype
    exact (Injective.of_comp (f := Subtype.val) (g := rangeFactorization f)
      hinj).countable
  obtain ⟨g, hg⟩ := exists_surjective_nat (ℕ → Bool)
  obtain ⟨n, hn⟩ := hg fun n ↦ !g n n
  have := congrFun hn n
  simp at this

private noncomputable def rank (p : Pos) : Ordinal.{0} := sInf {α | p ∉ P σ α}

/-- `x` is approached by balls of later positions of the same rank as `p`. -/
private def Rec (p : Pos) (x : ℝ) : Prop :=
  ∀ ε > (0 : ℝ), ∃ a, Desc σ a p ∧ rank σ a = rank σ p ∧ x ∈ ball a ∧ (1 / 2 : ℝ) ^ a.m < ε

include hc hF hwin in
private theorem mem_P_iff_lt_rank (p : Pos) (α : Ordinal.{0}) : p ∈ P σ α ↔ α < rank σ p := by
  have hne : {α | p ∉ P σ α}.Nonempty := exists_not_mem_P σ hc hF hwin p
  constructor
  · intro h
    by_contra hle
    refine csInf_mem hne ((mem_P σ).2 ⟨((mem_P σ).1 h).1, fun β hβ ↦ ?_⟩)
    exact ((mem_P σ).1 h).2 β (hβ.trans_le (not_lt.1 hle))
  · intro h
    by_contra hn
    exact h.not_ge (csInf_le' hn)

include hc hF hwin in
private theorem rank_desc {a p : Pos} (hp : Good σ p) (ha : Desc σ a p) :
    rank σ a ≤ rank σ p := by
  refine le_of_forall_lt fun β hβ ↦ ?_
  rw [← mem_P_iff_lt_rank σ hc hF hwin] at hβ ⊢
  exact P_desc σ hp ha hβ

include hc hF hwin in
private theorem Rec_unique {p : Pos} (hp : Good σ p) {x y : ℝ} (hx : Rec σ p x)
    (hy : Rec σ p y) : x = y := by
  by_contra hne
  have hd : 0 < dist x y / 4 := by
    have := dist_pos.2 hne
    linarith
  obtain ⟨a, ha, har, hxa, has⟩ := hx _ hd
  obtain ⟨b, hb, hbr, hyb, hbs⟩ := hy _ hd
  have hdisj : Disjoint (ball a) (ball b) := by
    refine disjoint_left.2 fun z hza hzb ↦ ?_
    have h1 := mem_closedBall.1 hxa
    have h2 := mem_closedBall.1 hyb
    have h3 := mem_closedBall.1 hza
    have h4 := mem_closedBall.1 hzb
    have t1 := dist_triangle4 x (a.q : ℝ) z (b.q : ℝ)
    have t2 := dist_triangle x (b.q : ℝ) y
    rw [dist_comm (a.q : ℝ) z] at t1
    rw [dist_comm (b.q : ℝ) y] at t2
    linarith
  have hmem : p ∈ P σ (rank σ p) := by
    refine (mem_P σ).2 ⟨hp, fun β hβ ↦ ?_⟩
    refine ⟨a, ?_, b, ?_, ha, hb, hdisj⟩
    · rw [mem_P_iff_lt_rank σ hc hF hwin, har]
      exact hβ
    · rw [mem_P_iff_lt_rank σ hc hF hwin, hbr]
      exact hβ
  exact lt_irrefl _ ((mem_P_iff_lt_rank σ hc hF hwin _ _).1 hmem)

private def recorded (c : ℕ → ℚ × ℕ) (h : List (Set Pt)) : Set ℝ :=
  ⋃ j ∈ Iic h.length, ⋃ i ∈ Iic h.length,
    {x | x ∈ bern ∧ Good σ ⟨h.take j, (c i).1, (c i).2⟩ ∧
      Rec σ ⟨h.take j, (c i).1, (c i).2⟩ x}

private def reply (c : ℕ → ℚ × ℕ) (h : List (Set Pt)) : Set Pt :=
  F σ h ∪ Pt.val ⁻¹' (thickening ((1 / 2) ^ h.length) (K σ h) \ recorded σ c h)

include hc hF hwin in
private theorem finite_recorded (c : ℕ → ℚ × ℕ) (h : List (Set Pt)) :
    (recorded σ c h).Finite := by
  refine (finite_Iic _).biUnion fun j _ ↦ (finite_Iic _).biUnion fun i _ ↦ ?_
  refine Set.Subsingleton.finite fun x hx y hy ↦ ?_
  exact Rec_unique σ hc hF hwin hx.2.1 hx.2.2 hy.2.2

include hc hF hwin in
private theorem legal_reply (c : ℕ → ℚ × ℕ) (h : List (Set Pt)) :
    IsOpen (reply σ c h) ∧ F σ h ⊆ reply σ c h := by
  refine ⟨(isOpen_iff_pt _).2 fun x hx hb ↦ ?_, subset_union_left⟩
  refine ⟨thickening ((1 / 2) ^ h.length) (K σ h) \ recorded σ c h,
    isOpen_thickening.sdiff (finite_recorded σ hc hF hwin c h).isClosed, ?_, subset_union_right⟩
  rcases hx with hx | hx
  · refine ⟨self_subset_thickening (by positivity) _ (subset_closure ⟨hb, hx⟩), fun hr ↦ hb ?_⟩
    simp only [recorded, mem_iUnion] at hr
    obtain ⟨_, _, _, _, hr⟩ := hr
    exact hr.1
  · exact hx

include hc hF hwin in
private theorem false_of_winning : False := by
  classical
  obtain ⟨c, hcs⟩ := exists_surjective_nat (ℚ × ℕ)
  let hs : ℕ → List (Set Pt) := fun n ↦ Nat.rec [] (fun _ h ↦ h ++ [reply σ c h]) n
  have hsucc : ∀ n, hs (n + 1) = hs n ++ [reply σ c (hs n)] := fun _ ↦ rfl
  have hslen : ∀ n, (hs n).length = n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih => rw [hsucc, List.length_append, ih, List.length_singleton]
  have hspre : ∀ {a b : ℕ}, a ≤ b → hs a <+: hs b := by
    intro a b hab
    induction hab with
    | refl => exact List.prefix_rfl
    | step _ ih => exact ih.trans (hsucc _ ▸ List.prefix_append _ _)
  let U : ℕ → Set Pt := fun n ↦ reply σ c (hs n)
  have hof : ∀ n, List.ofFn (fun i : Fin n ↦ U i.val) = hs n := by
    intro n
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [List.ofFn_succ_last, hsucc]
      exact congrArg (· ++ [U n]) ih
  have hmove : ∀ n, σ n (fun i ↦ U i.val) = F σ (hs n) := fun n ↦ by rw [← hof n, F_ofFn]
  have hUlegal : ∀ n, IsOpen (U n) ∧ σ n (fun i ↦ U i.val) ⊆ U n := fun n ↦ by
    rw [hmove]
    exact legal_reply σ hc hF hwin c (hs n)
  have hlegal : ∀ n, Legal σ (hs n) := by
    intro n i hi
    have hin : i < n := hslen n ▸ hi
    have hget : (hs n)[i] = U i := by
      have := (hspre (Nat.succ_le_of_lt hin)).getElem (i := i)
        (lt_of_lt_of_eq (Nat.lt_succ_self i) (hslen _).symm)
      rw [← this]
      simp only [hsucc]
      rw [List.getElem_append_right (by rw [hslen])]
      simp [U]
    have htake : (hs n).take i = hs i := by
      have := List.prefix_iff_eq_take.1 (hspre hin.le)
      rw [hslen] at this
      exact this.symm
    rw [hget, htake]
    exact legal_reply σ hc hF hwin c (hs i)
  obtain ⟨hempty, x, hx⟩ := hwin U hUlegal
  rw [mem_iInter] at hx
  obtain ⟨N, hN⟩ : ∃ N, x ∉ σ N (fun i ↦ U i.val) := by
    by_contra h
    push Not at h
    have : x ∈ ⋂ n, σ n (fun i ↦ U i.val) := mem_iInter.2 h
    rw [hempty] at this
    exact this
  have hthick : ∀ n, N ≤ n →
      x.val ∈ thickening ((1 / 2) ^ (hs n).length) (K σ (hs n)) \ recorded σ c (hs n) := by
    intro n hn
    rcases hx n with h | h
    · exact absurd (hF U hn (show x ∈ σ n (fun i ↦ U i.val) by rw [hmove]; exact h)) hN
    · exact h
  have hK : ∀ n, x.val ∈ K σ (hs n) := by
    intro n
    have : x.val ∈ closure (K σ (hs n)) := by
      refine Metric.mem_closure_iff.2 fun ε hε ↦ ?_
      obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
      let m := max (max n N) k
      obtain ⟨y, hy, hxy⟩ := mem_thickening_iff.1 (hthick m (by lia)).1
      refine ⟨y, K_anti σ hF (hspre (show n ≤ m by lia)) hy, hxy.trans_le ?_⟩
      rw [hslen]
      exact (pow_le_pow_of_le_one (by norm_num) (by norm_num) (show k ≤ m by lia)).trans hk.le
    rwa [K, closure_closure] at this
  have hxb : x.val ∈ bern :=
    mem_bern_of_chain σ hc hF hwin hs hlegal (fun n ↦ hspre n.le_succ)
      (fun n ↦ (hslen n).ge) hK
  have hq : ∀ n : ℕ, ∃ q : ℚ, dist x.val (q : ℝ) < (1 / 2) ^ (2 * n + 2) := by
    intro n
    have h0 : (0 : ℝ) < (1 / 2) ^ (2 * n + 2) := by positivity
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x.val - (1 / 2) ^ (2 * n + 2) < x.val by linarith)
    refine ⟨q, ?_⟩
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith
  choose q hq using hq
  let pos : ℕ → Pos := fun n ↦ ⟨hs n, q n, 2 * n⟩
  have hxball : ∀ n, x.val ∈ ball (pos n) := by
    intro n
    refine mem_closedBall.2 ((hq n).le.trans ?_)
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right _ _)
  have hgood : ∀ n, Good σ (pos n) := fun n ↦ ⟨hlegal n, x.val, hK n, hxball n⟩
  have hstep : ∀ n, ball (pos (n + 1)) ⊆ ball (pos n) := by
    intro n z hz
    refine mem_closedBall.2 ?_
    have h1 : dist z (q (n + 1) : ℝ) ≤ (1 / 2) ^ (2 * (n + 1)) := mem_closedBall.1 hz
    have h2 := hq (n + 1)
    have h3 := hq n
    have t := dist_triangle4 z (q (n + 1) : ℝ) x.val (q n : ℝ)
    rw [dist_comm (q (n + 1) : ℝ) x.val] at t
    have e1 : (1 / 2 : ℝ) ^ (2 * (n + 1)) = (1 / 2) ^ (2 * n) * (1 / 4) := by
      rw [mul_add, pow_add]
      norm_num
    have e2 : (1 / 2 : ℝ) ^ (2 * (n + 1) + 2) = (1 / 2) ^ (2 * n) * (1 / 16) := by
      rw [mul_add, pow_add, pow_add]
      ring
    have e3 : (1 / 2 : ℝ) ^ (2 * n + 2) = (1 / 2) ^ (2 * n) * (1 / 4) := by
      rw [pow_add]
      norm_num
    have h0 : (0 : ℝ) < (1 / 2) ^ (2 * n) := by positivity
    change dist z (q n : ℝ) ≤ (1 / 2) ^ (2 * n)
    linarith
  have hballs : ∀ {a b : ℕ}, a ≤ b → ball (pos b) ⊆ ball (pos a) := by
    intro a b hab
    induction hab with
    | refl => exact subset_rfl
    | step _ ih => exact (hstep _).trans ih
  have hdesc : ∀ a b : ℕ, a < b → Desc σ (pos b) (pos a) := by
    intro a b hab
    refine ⟨hspre hab.le, ?_, hballs hab.le, ?_, hgood b⟩
    · change (hs a).length < (hs b).length
      rwa [hslen, hslen]
    · change 2 * a < 2 * b
      lia
  obtain ⟨_, ⟨n₀, rfl⟩, hmin⟩ :=
    wellFounded_lt.has_min (range fun n ↦ rank σ (pos n)) (range_nonempty _)
  have hconst : ∀ n, n₀ < n → rank σ (pos n) = rank σ (pos n₀) := fun n hn ↦
    le_antisymm (rank_desc σ hc hF hwin (hgood n₀) (hdesc n₀ n hn))
      (not_lt.1 (hmin _ ⟨n, rfl⟩))
  have hrec : Rec σ (pos n₀) x.val := by
    intro ε hε
    obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
    let m := max (n₀ + 1) k
    have hm : n₀ < m := by lia
    refine ⟨pos m, hdesc n₀ m hm, hconst m hm, hxball m, lt_of_le_of_lt ?_ hk⟩
    exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (show k ≤ 2 * m by lia)
  obtain ⟨i, hi⟩ := hcs (q n₀, 2 * n₀)
  let n := max (max n₀ i) N
  refine (hthick n (by lia)).2 ?_
  have htake : (hs n).take n₀ = hs n₀ := by
    have := List.prefix_iff_eq_take.1 (hspre (show n₀ ≤ n by lia))
    rw [hslen] at this
    exact this.symm
  have hj : n₀ ∈ Iic (hs n).length := by
    rw [mem_Iic, hslen]
    lia
  have hi' : i ∈ Iic (hs n).length := by
    rw [mem_Iic, hslen]
    lia
  refine mem_biUnion hj (mem_biUnion hi' ?_)
  rw [htake, hi]
  exact ⟨hxb, hgood n₀, hrec⟩

end PlayerOne

private theorem not_player1 : ¬ MoritaPGamePlayer1Wins Pt := by
  rintro ⟨σ, hσ⟩
  exact false_of_winning σ (fun U n ↦ (hσ U).1 n) (fun U ↦ (hσ U).2.1) (fun U ↦ (hσ U).2.2)

/-- There is a Hausdorff space on which the Morita `P`-space game is indeterminate. -/
theorem proved : NyikosMoritaPSpaceGameIndeterminate :=
  ⟨Pt, inferInstance, t2, not_player1, not_player2⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2985
