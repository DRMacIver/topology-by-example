/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SheetStrata
public import TopologyByExample.Theorems.TailStrata
public import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Two sheets of a power stratified by a crown

The crown of order `n` has lower elements `(i, false)` and upper elements `(i, true)` for
`i : ZMod n`, and the lower element of index `i` lies below the upper ones of index `i` and
`i + 1`. We stratify two sheets of a power by a crown in such a way that corresponding points lie
in strata that are half a turn apart. The refinement is Hausdorff for `n = 4` and `n = 6`, and
corresponding points have disjoint closed neighbourhoods only for `n = 6`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The crown of order `n`. -/
def Crown (n : ℕ) := ZMod n × Bool

namespace Crown

variable {n : ℕ}

instance : DecidableEq (Crown n) := inferInstanceAs (DecidableEq (ZMod n × Bool))

instance [NeZero n] : Fintype (Crown n) := inferInstanceAs (Fintype (ZMod n × Bool))

instance : PartialOrder (Crown n) where
  le p q := p = q ∨ p.2 = false ∧ q.2 = true ∧ (q.1 = p.1 ∨ q.1 = p.1 + 1)
  le_refl _ := .inl rfl
  le_trans p q r := by
    rintro (rfl | h) (rfl | h')
    exacts [.inl rfl, .inr h', .inr h, absurd (h.2.1.symm.trans h'.1) nofun]
  le_antisymm p q := by
    rintro (rfl | h) (h' | h')
    exacts [rfl, rfl, h'.symm, absurd (h.1.symm.trans h'.2.1) nofun]

instance : DecidableLE (Crown n) := fun p q ↦
  inferInstanceAs (Decidable (p = q ∨ p.2 = false ∧ q.2 = true ∧ (q.1 = p.1 ∨ q.1 = p.1 + 1)))

/-- The lower element of index zero. -/
def zero : Crown n := (0, false)

/-- The lower element of index one. -/
def one : Crown n := (1, false)

instance : Nonempty (Crown n) := ⟨zero⟩

/-- The element of index `i`, which is an upper one if `j` is true. -/
def elt (i : ZMod n) (j : Bool) : Crown n := (i, j)

/-- Rotation by `c`, applied if `j` is true. -/
def shift (c : ZMod n) (j : Bool) (p : Crown n) : Crown n := bif j then (p.1 + c, p.2) else p

theorem shift_shift {c : ZMod n} (hc : c + c = 0) (j : Bool) (p : Crown n) :
    shift c j (shift c j p) = p := by
  cases j
  · rfl
  · exact Prod.ext ((add_assoc _ _ _).trans ((congrArg _ hc).trans (add_zero _))) rfl

theorem exists_shift_zero_lt (c : ZMod n) (j : Bool) : ∃ q, shift c j (zero : Crown n) < q := by
  refine ⟨elt (shift c j (zero : Crown n)).1 true, lt_of_le_of_ne (.inr ⟨?_, rfl, .inl rfl⟩) ?_⟩
  · cases j <;> rfl
  · intro h
    have := congrArg Prod.snd h
    cases j <;> exact absurd this nofun

theorem orderConnected [NeZero n] : OrderConnected (Crown n) := by
  let r : Crown n → Crown n → Prop := fun a b ↦ a ≤ b ∨ b ≤ a
  have hs : ∀ p q, Relation.ReflTransGen r p q → Relation.ReflTransGen r q p := fun p q h ↦ by
    induction h with
    | refl => exact .refl
    | tail _ h ih => exact .head h.symm ih
  have low : ∀ k : ℕ, Relation.ReflTransGen r zero (((k : ZMod n), false) : Crown n) := fun k ↦ by
    induction k with
    | zero =>
      rw [Nat.cast_zero]
      exact .refl
    | succ k ih =>
      refine (ih.tail (b := (((k : ZMod n), false) : Crown n)) (c := ((k : ZMod n) + 1, true))
        (.inl (.inr ⟨rfl, rfl, .inr rfl⟩))).tail (.inr (.inr ⟨rfl, rfl, .inl ?_⟩))
      push_cast
      rfl
  have all : ∀ p, Relation.ReflTransGen r zero p := by
    rintro ⟨i, j⟩
    have h := low i.val
    rw [ZMod.natCast_zmod_val] at h
    cases j
    · exact h
    · exact h.tail (.inl (.inr ⟨rfl, rfl, .inl rfl⟩))
  exact fun p q ↦ (hs _ _ (all p)).trans (all q)

theorem exists_label [NeZero n] : ∃ z : {p : WithBot (Crown n) // p ≠ ⊥} → ℕ → Bool,
    Function.Injective z := by
  have : Finite (WithBot (Crown n)) := inferInstanceAs (Finite (Option (Crown n)))
  obtain ⟨f, hf⟩ := exists_injective_nat {p : WithBot (Crown n) // p ≠ ⊥}
  refine ⟨fun p k ↦ decide (k = f p), fun p q h ↦ hf ?_⟩
  simpa using congrFun h (f p)

/-- A labelling of the elements of the crown by binary sequences. -/
noncomputable def label [NeZero n] : {p : WithBot (Crown n) // p ≠ ⊥} → ℕ → Bool :=
  exists_label.choose

theorem label_injective [NeZero n] : Function.Injective (label (n := n)) :=
  exists_label.choose_spec

end Crown

namespace CrownStrata

open Crown

variable {n : ℕ} [NeZero n] {A : Type*} [TopologicalSpace A] {a b : A}

/-- The element of the crown given by the tail of a sequence. -/
noncomputable def base (n : ℕ) [NeZero n] (a b : A) (x : ℕ → A) : Crown n :=
  (TailStrata.rank (label (n := n)) a b x).unbotD zero

omit [TopologicalSpace A] in
theorem base_eq (h : a ≠ b) {x : ℕ → A} {p : Crown n}
    (hx : x ∈ powerTail (TailStrata.target label a b (p : WithBot (Crown n)))) :
    base n a b x = p := by
  rw [base, TailStrata.rank_eq h label_injective hx, WithBot.unbotD_coe]

/-- The stratification of two sheets, where the second is rotated by `c`. -/
noncomputable def data (c : ZMod n) (h : a ≠ b) :
    DenseStrata (Sheets (ℕ → A) Bool) (Crown n) where
  rank x := shift c x.2 (base n a b x.1)
  dense_fibre p := Sheets.dense_of_sheet false
    ((dense_powerTail (TailStrata.target label a b (p : WithBot (Crown n)))).mono
      fun _ hx ↦ base_eq h hx)

/-- The sequence whose tails in the sheet `j` lie in the stratum `p`. -/
noncomputable def target (c : ZMod n) (a b : A) (j : Bool) (p : Crown n) : ℕ → A :=
  TailStrata.target label a b (shift c j p : WithBot (Crown n))

variable {c : ZMod n} (h : a ≠ b)

theorem rank_eq (hc : c + c = 0) (j : Bool) (p : Crown n) :
    ∀ x ∈ powerTail (target c a b j p), (data c h).rank (x, j) = p := fun x hx ↦ by
  change shift c j (base n a b x) = p
  rw [base_eq h hx, shift_shift hc]

/-- The space of two sheets. -/
abbrev Space (c : ZMod n) (h : a ≠ b) := (data c h).Space

instance : Nonempty (Space c h) := ⟨(data c h).forget.symm (fun _ ↦ a, false)⟩

theorem t2Space [T2Space A] (hs : ∀ p s : Crown n, p ≤ s → ¬shift c true p ≤ s) :
    T2Space (Space c h) := by
  refine SheetStrata.t2Space _ fun x i j hij s hi hj ↦ ?_
  cases i <;> cases j
  exacts [hij rfl, hs _ s hi hj, hs _ s hj hi, hij rfl]

theorem t25Space [T3Space A] (hs : ∀ p q : Crown n, p ≤ q → ∀ s ≤ q, ∀ q', shift c true p ≤ q' →
    ¬s ≤ q') : T25Space (Space c h) := by
  refine SheetStrata.t25Space _ fun x i j hij s q q' hi hiq hj hjq ↦ ?_
  cases i <;> cases j
  exacts [hij rfl, hs _ q hi s hiq q' hj hjq, hs _ q' hj s hjq q hi hiq, hij rfl]

/-- If some stratum lies below strata above `zero` and above its rotation then corresponding points
over the stratum of `zero` have no disjoint closed neighbourhoods. -/
theorem not_t25Space {s q q' : Crown n} (hq : zero ≤ q) (hsq : s ≤ q)
    (hq' : shift c true zero ≤ q') (hsq' : s ≤ q') : ¬T25Space (Space c h) := by
  intro _
  set D := data c h
  let x := TailStrata.target (label (n := n)) a b ((zero : Crown n) : WithBot (Crown n))
  have hx : base n a b x = zero := base_eq h ⟨0, fun _ _ ↦ rfl⟩
  have hne : D.forget.symm (x, false) ≠ D.forget.symm (x, true) :=
    D.forget.symm.injective.ne fun h ↦ Bool.false_ne_true (congrArg Prod.snd h)
  obtain ⟨S, hS, S', hS', hd⟩ := (((𝓝 _).basis_sets.lift'_closure).disjoint_iff
    ((𝓝 _).basis_sets.lift'_closure)).1 (T25Space.t2_5 hne)
  obtain ⟨U, hU, hxU, hUS⟩ := D.mem_nhds_iff.1 hS
  obtain ⟨U', hU', hxU', hUS'⟩ := D.mem_nhds_iff.1 hS'
  have hxU'' : ((x, false) : Sheets (ℕ → A) Bool) ∈ U' := by
    obtain ⟨V, hV, rfl⟩ := Sheets.isOpen_iff.1 hU'
    exact hxU'
  obtain ⟨w, hw, hws⟩ := (D.dense_fibre s).inter_open_nonempty _ (hU.inter hU')
    ⟨(x, false), hxU, hxU''⟩
  have hws : D.rank w = s := hws
  have h₁ : D.rank (x, false) = zero := hx
  have h₂ : D.rank (x, true) = shift c true zero := congrArg (shift c true) hx
  have key := Set.disjoint_left.1 hd
  refine @key (D.forget.symm w) ?_ ?_
  · refine closure_mono ?_ (D.mem_closure_fibre hU hw.1 (hws.trans_le hsq))
    exact fun z hz ↦ hUS z hz.1 (h₁.trans_le (hq.trans_eq hz.2.symm))
  · refine closure_mono ?_ (D.mem_closure_fibre hU' hw.2 (hws.trans_le hsq'))
    exact fun z hz ↦ hUS' z hz.1 (h₂.trans_le (hq'.trans_eq hz.2.symm))

theorem not_functionallyHausdorffSpace : ¬FunctionallyHausdorffSpace (Space c h) :=
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  SheetStrata.not_functionallyHausdorffSpace _ orderConnected

theorem pseudocompactSpace [CompactSpace A] : PseudocompactSpace (Space c h) := by
  refine ((data c h).pseudocompactSpace_iff_of_orderConnected orderConnected).2 ⟨fun f ↦ ?_⟩
  have : CompactSpace (Sheets (ℕ → A) Bool) := ⟨Sheets.isInducing_fst.isCompact_iff.2 (by
    rw [image_univ, Sheets.surjective_fst.range_eq]
    exact isCompact_univ)⟩
  exact ⟨(isCompact_range f.continuous).bddAbove, (isCompact_range f.continuous).bddBelow⟩

instance [T3Space A] [SecondCountableTopology A] : MetacompactSpace (Space c h) :=
  (data c h).metacompactSpace fun _ ↦ toFinite _

theorem isMeagre_univ [T2Space A] : IsMeagre (univ : Set (Space c h)) := by
  set D := data c h
  have hz := label_injective (n := n)
  have hb : ∀ (m : ℕ) (p : Crown n), (TailStrata.data h hz).rank ⁻¹' {(p : WithBot (Crown n))} \
      TailStrata.codeTails a b m ⊆ {x | base n a b x = p ∧ x ∉ TailStrata.codeTails a b m} :=
    fun m p x hx ↦ ⟨by
      have hx' : TailStrata.rank label a b x = (p : WithBot (Crown n)) := hx.1
      change base n a b x = p
      rw [base, hx', WithBot.unbotD_coe], hx.2⟩
  have ht : ∀ m, IsNowhereDense (D.forget ⁻¹' (Sheets.fst ⁻¹' TailStrata.codeTails a b m)) :=
    fun m ↦ (((TailStrata.isClosed_codeTails m).preimage Sheets.continuous_fst).preimage
      D.continuous_forget).isNowhereDense_iff.2 (D.interior_eq_empty fun p ↦
        Sheets.dense_of_sheet false
          ((TailStrata.dense_diff_codeTails h hz m (p : WithBot (Crown n))).mono (hb m p)))
  refine ((isMeagre_iUnion fun j : Bool ↦
    (D.isNowhereDense_fibre (exists_shift_zero_lt c j)).isMeagre).union
    (isMeagre_iUnion fun m ↦ (ht m).isMeagre)).mono fun y _ ↦ ?_
  by_cases hy : TailStrata.rank (label (n := n)) a b (D.forget y).1 = ⊥
  · refine .inl (mem_iUnion.2 ⟨(D.forget y).2, ?_⟩)
    change shift c _ (base n a b _) = _
    rw [base, hy, WithBot.unbotD_bot]
  · obtain ⟨w, m, hm⟩ := TailStrata.mem_powerTail_of_rank_ne h hz hy
    exact .inr (mem_iUnion.2 ⟨m, w, hm⟩)

/-- Compact sets have a projection with empty interior, since a sequence of points over the
stratum of `one` cannot converge to a point over the stratum of `zero`. -/
theorem not_sigmaCompactSpace [T3Space A] [SecondCountableTopology A] [CompactSpace A]
    (hs : ∀ i j, ¬shift c i zero ≤ shift c j (one : Crown n)) :
    ¬SigmaCompactSpace (Space c h) := by
  intro _
  set D := data c h
  have hd : ∀ p : Crown n, Dense {x : ℕ → A | base n a b x = p} := fun p ↦
    (dense_powerTail (TailStrata.target label a b (p : WithBot (Crown n)))).mono
      fun _ hx ↦ base_eq h hx
  have : Nonempty (ℕ → A) := ⟨fun _ ↦ a⟩
  have hc := SheetStrata.continuous_proj D
  obtain ⟨m, y, hy⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun m ↦ SheetStrata.proj D '' compactCovering D.Space m)
    (fun m ↦ ((isCompact_compactCovering _ m).image hc).isClosed)
    (by
      rw [← image_iUnion, iUnion_compactCovering, image_univ, range_eq_univ]
      exact fun x ↦ ⟨D.forget.symm (x, false), rfl⟩)
  obtain ⟨x, hx, hx0⟩ := (hd zero).inter_open_nonempty _ isOpen_interior ⟨y, hy⟩
  obtain ⟨u, hu, hux⟩ := mem_closure_iff_seq_limit.1 (hd one x)
  obtain ⟨N, hN⟩ := (hux.eventually (isOpen_interior.mem_nhds hx)).exists_forall_of_atTop
  choose v hv hvu using fun k ↦ interior_subset (hN (N + k) (Nat.le_add_right N k))
  obtain ⟨w, -, hw⟩ := (isCompact_compactCovering D.Space m).exists_mapClusterPt
    (f := atTop) (u := v) (tendsto_principal.2 (.of_forall hv))
  have hpw : MapClusterPt (SheetStrata.proj D w) atTop fun k ↦ u (N + k) := by
    have := hw.continuousAt_comp hc.continuousAt
    simpa only [Function.comp_def, hvu] using this
  have hux' : Tendsto (fun k ↦ u (N + k)) atTop (𝓝 x) := by
    simpa only [Nat.add_comm N, Function.comp_def] using hux.comp (tendsto_add_atTop_nat N)
  have hwx : SheetStrata.proj D w = x := by
    by_contra hne
    exact (hpw.clusterPt.mono hux').ne (disjoint_nhds_nhds.2 hne).eq_bot
  obtain ⟨k, -, hk⟩ := (hw.frequently ((D.isOpen_basic isOpen_univ
    (D.rank (D.forget w))).mem_nhds ⟨mem_univ _, le_rfl⟩)).exists.imp fun _ h ↦ h
  refine hs (D.forget w).2 (D.forget (v k)).2 ?_
  have h₁ : D.rank (D.forget w) = shift c (D.forget w).2 zero :=
    congrArg (shift c _) ((congrArg _ hwx).trans hx0)
  have h₂ : D.rank (D.forget (v k)) = shift c (D.forget (v k)).2 one :=
    congrArg (shift c _) ((congrArg _ (hvu k)).trans (hu _))
  exact h₁.symm.trans_le (hk.trans_eq h₂)

end CrownStrata

end TopologyByExample
