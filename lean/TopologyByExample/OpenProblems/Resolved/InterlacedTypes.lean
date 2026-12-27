/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.InterlacedHausdorff
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# The space of interlaced pairs is not para-Lindelöf

Let `g` be a function on the countable ordinals with uncountable fibres. Cover the space of
interlaced pairs by the set of all pairs and by the basic neighbourhoods `tube y (g (y 0))`. Assume
that there is a locally countable open refinement. For each sequence `y` it has a member which
contains `y` and also a smaller basic neighbourhood `tube y (m y)`. The finite sequences
`y 0, …, y (m y)` are given the type `0`, and a finite sequence gets the type `n + 1` if it has
uncountably many one-term extensions of type `n`. As every branch ends in a sequence of type `0`,
each one-term sequence has a type.

So for each `k` there are a number `N k ≥ k` and uncountably many ordinals `a` of type `N k` with
`g a = k`. We construct a sequence `z` which is interlaced with sequences which start at such
ordinals, for all `k`. Then each basic neighbourhood of `z` contains points of uncountably many
members of the refinement.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Resolved.InterlacedPairs

/-! ### Types of finite sequences -/

/-- The types of finite sequences with respect to a set of finite sequences. -/
def Typ (Z : Set (List OmegaOne)) : ℕ → List OmegaOne → Prop
  | 0, s => s ∈ Z
  | n + 1, s => ¬ {c | Typ Z n (s ++ [c])}.Countable

theorem not_countable_and_lt {S : Set OmegaOne} (h : ¬ S.Countable) (b : OmegaOne) :
    ¬ {c | c ∈ S ∧ b < c}.Countable := fun h' ↦
  h ((h'.union (OmegaOne.countable_Iic b)).mono fun c hc ↦
    (lt_or_ge b c).imp (fun hb ↦ ⟨hc, hb⟩) id)

theorem exists_gt_of_not_countable {S : Set OmegaOne} (h : ¬ S.Countable) (b : OmegaOne) :
    ∃ c ∈ S, b < c := by
  by_contra! hcon
  exact h ((OmegaOne.countable_Iic b).mono fun c hc ↦ hcon c hc)

theorem exists_type {Z : Set (List OmegaOne)} (hZ : ∀ y : Seq, ∃ m, res y.val m ∈ Z)
    (a : OmegaOne) : ∃ n, Typ Z n [a] := by
  by_contra! hcon
  have hstep : ∀ st : {st : List OmegaOne × OmegaOne // ∀ n, ¬ Typ Z n st.1}, ∃ c,
      st.val.2 < c ∧ ∀ n, ¬ Typ Z n (st.val.1 ++ [c]) := fun st ↦ by
    have hc : (⋃ n, {c | Typ Z n (st.val.1 ++ [c])}).Countable :=
      countable_iUnion fun n ↦ not_not.1 (st.property (n + 1))
    by_contra! h
    refine not_countable_univ ((hc.union (OmegaOne.countable_Iic st.val.2)).mono fun c _ ↦ ?_)
    rcases lt_or_ge st.val.2 c with hb | hb
    · exact Or.inl (mem_iUnion.2 (h c hb))
    · exact Or.inr hb
  choose N hN hN' using hstep
  let st : ℕ → {st : List OmegaOne × OmegaOne // ∀ n, ¬ Typ Z n st.1} := fun n ↦
    Nat.rec ⟨([a], a), hcon⟩ (fun _ st ↦ ⟨(st.val.1 ++ [N st], N st), hN' st⟩) n
  let y : Seq := ⟨fun n ↦ (st n).val.2, strictMono_nat_of_lt_succ fun n ↦ hN (st n)⟩
  have hy : ∀ n, res y.val n = (st n).val.1 := fun n ↦ by
    induction n with
    | zero => rfl
    | succ n ih => rw [res_succ, ih]
  obtain ⟨m, hm⟩ := hZ y
  rw [hy] at hm
  exact (st m).property 0 hm

/-- An interlaced pair of finite sequences, the first of which has a type, is a part of a pair the
first member of which goes through the given set. -/
theorem exists_completion {Z : Set (List OmegaOne)} : ∀ (n j : ℕ) (p q : ℕ → OmegaOne),
    (∀ i ≤ j, p i < q i) → (∀ i < j, q i < p (i + 1)) → Typ Z n (res p j) →
      ∃ d : Pair, (∀ i ≤ j, d.val.1 i = p i) ∧ (∀ i ≤ j, d.val.2 i = q i) ∧
        res d.val.1 (j + n) ∈ Z := by
  intro n
  induction n with
  | zero =>
    intro j p q h1 h2 hZ
    obtain ⟨u, hu, hu0⟩ := Nat.exists_strictMono' (q j)
    let p' (i : ℕ) : OmegaOne := if i ≤ j then p i else u (2 * (i - j) - 1)
    let q' (i : ℕ) : OmegaOne := if i ≤ j then q i else u (2 * (i - j))
    have hp : ∀ i ≤ j, p' i = p i := fun i hi ↦ ite_eq_left hi
    have hq : ∀ i ≤ j, q' i = q i := fun i hi ↦ ite_eq_left hi
    have hp' : ∀ i, j < i → p' i = u (2 * (i - j) - 1) := fun i hi ↦ ite_eq_right (not_le.2 hi)
    have hq' : ∀ i, j < i → q' i = u (2 * (i - j)) := fun i hi ↦ ite_eq_right (not_le.2 hi)
    refine ⟨⟨(p', q'), fun i ↦ ?_⟩, hp, hq, by rwa [add_zero, res_congr hp]⟩
    simp only
    rcases lt_trichotomy i j with h | rfl | h
    · rw [hp i h.le, hq i h.le, hp (i + 1) h]
      exact ⟨h1 i h.le, h2 i h⟩
    · rw [hp i le_rfl, hq i le_rfl, hp' (i + 1) (Nat.lt_succ_self i), ← hu0]
      exact ⟨hu0 ▸ h1 i le_rfl, hu (by omega)⟩
    · rw [hp' i h, hq' i h, hp' (i + 1) (h.trans (Nat.lt_succ_self i))]
      exact ⟨hu (by omega), hu (by omega)⟩
  | succ n ih =>
    intro j p q h1 h2 hZ
    obtain ⟨c, hc, hqc⟩ := exists_gt_of_not_countable hZ (q j)
    obtain ⟨c', hc'⟩ := exists_gt c
    have hp : ∀ i ≤ j, update p (j + 1) c i = p i := fun i hi ↦ update_of_ne (by omega) _ _
    have hq : ∀ i ≤ j, update q (j + 1) c' i = q i := fun i hi ↦ update_of_ne (by omega) _ _
    obtain ⟨d, hd1, hd2, hd⟩ := ih (j + 1) (update p (j + 1) c) (update q (j + 1) c')
      (fun i hi ↦ by
        rcases hi.eq_or_lt with rfl | hi
        · rwa [update_self, update_self]
        · rw [hp i (Nat.lt_succ_iff.1 hi), hq i (Nat.lt_succ_iff.1 hi)]
          exact h1 i (Nat.lt_succ_iff.1 hi))
      (fun i hi ↦ by
        rw [hq i (Nat.lt_succ_iff.1 hi)]
        rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | hi
        · rwa [update_self]
        · rw [hp (i + 1) hi]
          exact h2 i hi)
      (by rwa [res_succ, res_congr hp, update_self])
    refine ⟨d, fun i hi ↦ (hd1 i (hi.trans j.le_succ)).trans (hp i hi),
      fun i hi ↦ (hd2 i (hi.trans j.le_succ)).trans (hq i hi), ?_⟩
    rwa [show j + (n + 1) = j + 1 + n by omega]

theorem exists_fibres : ∃ g : OmegaOne → ℕ, ∀ n, ¬ {a | g a = n}.Countable := by
  have h : Cardinal.mk (OmegaOne × ℕ) = Cardinal.mk OmegaOne := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_nat]
    exact Cardinal.mul_aleph0_eq (Cardinal.aleph0_le_mk OmegaOne)
  obtain ⟨e⟩ := Cardinal.eq.1 h
  refine ⟨fun a ↦ (e.symm a).2, fun n hn ↦ not_countable_univ (α := OmegaOne) ?_⟩
  have hi : Injective fun a : OmegaOne ↦ e (a, n) := fun a b hab ↦
    congrArg Prod.fst (e.injective hab)
  refine (hn.preimage hi).mono fun a _ ↦ ?_
  simp

/-! ### The space is not para-Lindelöf -/

/-- A sequence which is interlaced, for each `k`, with a sequence whose initial segments have
types. -/
theorem exists_interlaced {Z : Set (List OmegaOne)} (N : ℕ → ℕ) (P : ℕ → OmegaOne → Prop)
    (hP : ∀ k, ¬ {a | P k a}.Countable) (hPt : ∀ k a, P k a → Typ Z (N k) [a]) :
    ∃ (s : ℕ → ℕ → OmegaOne) (z : ℕ → OmegaOne), (∀ k, P k (s k 0)) ∧
      (∀ k j, s k j < z j) ∧ (∀ k j, z j < s k (j + 1)) ∧ (∀ k, N k ≤ rho (s k 0) (z 0)) ∧
        ∀ k j, j ≤ N k → Typ Z (N k - j) (res (s k) j) := by
  -- the first term of `z`
  have hu : ∀ k, ∃ u : ℕ → OmegaOne, Injective u ∧ ∀ n, P k (u n) := fun k ↦ by
    have hi : {a | P k a}.Infinite := fun h ↦ hP k h.countable
    exact ⟨fun n ↦ hi.natEmbedding _ n, fun m n h ↦ (hi.natEmbedding _).injective
      (Subtype.ext h), fun n ↦ (hi.natEmbedding _ n).property⟩
  choose u hu huP using hu
  obtain ⟨z₀, hz₀⟩ : ∃ z₀, ∀ k n, u k n < z₀ := by
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range fun p : ℕ × ℕ ↦ u p.1 p.2)
    obtain ⟨c, hc⟩ := exists_gt b
    exact ⟨c, fun k n ↦ (hb ⟨(k, n), rfl⟩).trans_lt hc⟩
  have ha : ∀ k, ∃ a, P k a ∧ a < z₀ ∧ N k ≤ rho a z₀ := fun k ↦ by
    by_contra! hcon
    refine infinite_range_of_injective (hu k) ((finite_enum_lt z₀ (N k)).subset ?_)
    rintro _ ⟨n, rfl⟩
    exact ⟨hz₀ k n, rho_of_lt (hz₀ k n) ▸ hcon _ (huP k n) (hz₀ k n)⟩
  choose a haP ha haN using ha
  -- the strategy
  have hnx : ∀ (l : List OmegaOne) (b : OmegaOne) (n : ℕ), ∃ c, b < c ∧
      (Typ Z (n + 1) l → Typ Z n (l ++ [c])) := fun l b n ↦ by
    by_cases h : Typ Z (n + 1) l
    · obtain ⟨c, hc, hb⟩ := exists_gt_of_not_countable h b
      exact ⟨c, hb, fun _ ↦ hc⟩
    · obtain ⟨c, hc⟩ := exists_gt b
      exact ⟨c, hc, fun h' ↦ (h h').elim⟩
  choose nx hnx hnx' using hnx
  have hub : ∀ f : ℕ → OmegaOne, ∃ b, ∀ k, f k < b := fun f ↦
    (OmegaOne.exists_gt_and_forall_gt ⊥ f).imp fun _ h ↦ h.2
  choose ub hub using hub
  let st : ℕ → (ℕ → List OmegaOne) × OmegaOne := fun n ↦ Nat.rec (fun k ↦ [a k], z₀)
    (fun j st ↦ (fun k ↦ st.1 k ++ [nx (st.1 k) st.2 (N k - (j + 1))],
      ub fun k ↦ nx (st.1 k) st.2 (N k - (j + 1)))) n
  let s : ℕ → ℕ → OmegaOne := fun k j ↦
    Nat.casesOn j (a k) fun j ↦ nx ((st j).1 k) (st j).2 (N k - (j + 1))
  have hs : ∀ k j, res (s k) j = (st j).1 k := fun k j ↦ by
    induction j with
    | zero => rfl
    | succ j ih => rw [res_succ, ih]
  refine ⟨s, fun j ↦ (st j).2, haP, fun k j ↦ ?_, fun k j ↦ hnx _ _ _, haN, fun k j ↦ ?_⟩
  · cases j with
    | zero => exact ha k
    | succ j => exact hub (fun k ↦ nx ((st j).1 k) (st j).2 (N k - (j + 1))) k
  · induction j with
    | zero => exact fun _ ↦ hPt k _ (haP k)
    | succ j ih =>
      intro hj
      have h := ih (Nat.le_of_succ_le hj)
      rw [show N k - j = N k - (j + 1) + 1 by omega, hs] at h
      rw [hs]
      exact hnx' _ _ _ h

theorem not_isParaLindelof : ¬ IsParaLindelof Space := by
  intro h
  obtain ⟨g, hg⟩ := exists_fibres
  obtain ⟨ι, V, hlc, hV, hcov⟩ := h
    (insert (range Sum.inr) (range fun y : Seq ↦ tube y.val (g (y.val 0)))) (by
      rintro _ (rfl | ⟨y, rfl⟩)
      · exact isOpen_iff.2 fun y ⟨d, hd⟩ ↦ (Sum.inr_ne_inl hd).elim
      · exact isOpen_tube _ _) (eq_univ_of_forall fun x ↦ by
      rcases x with y | d
      · exact ⟨_, Or.inr ⟨y, rfl⟩, mem_tube_self y _⟩
      · exact ⟨_, Or.inl rfl, d, rfl⟩)
  choose c hc using fun y : Seq ↦ mem_iUnion.1 (hcov.symm.subset (mem_univ (Sum.inl y : Space)))
  have hcV : ∀ y : Seq, V (c y) ⊆ tube y.val (g (y.val 0)) := fun y ↦ by
    obtain ⟨U, rfl | ⟨z, rfl⟩, hs⟩ := (hV (c y)).2
    · obtain ⟨d, hd⟩ := hs (hc y)
      exact (Sum.inr_ne_inl hd).elim
    · have h1 : ∀ i ≤ g (z.val 0), y.val i = z.val i := hs (hc y)
      rw [h1 0 (Nat.zero_le _), tube_congr h1]
      exact hs
  have hm : ∀ y : Seq, ∃ m, g (y.val 0) ≤ m ∧ tube y.val m ⊆ V (c y) := fun y ↦ by
    obtain ⟨m, hm⟩ := isOpen_iff.1 (hV (c y)).1 y (hc y)
    exact ⟨max (g (y.val 0)) m, le_max_left _ _, (tube_anti _ (le_max_right _ _)).trans hm⟩
  choose m hgm hmV using hm
  let Z : Set (List OmegaOne) := range fun y : Seq ↦ res y.val (m y)
  choose t ht using exists_type (Z := Z) fun y ↦ ⟨m y, y, rfl⟩
  have hgt : ∀ a, g a ≤ t a := fun a ↦ by
    obtain ⟨b, hb⟩ := exists_gt a
    obtain ⟨d, hd, -, y, hy⟩ := exists_completion (t a) 0 (fun _ ↦ a) (fun _ ↦ b)
      (fun _ _ ↦ hb) (fun i hi ↦ (Nat.not_lt_zero i hi).elim) (ht a)
    obtain ⟨h1, h2⟩ := res_inj hy
    have h3 : y.val 0 = a := (h2 0 (Nat.zero_le _)).trans (hd 0 le_rfl)
    have h4 := hgm y
    rw [h3] at h4
    omega
  have hN : ∀ k, ∃ N, k ≤ N ∧ ¬ {a | g a = k ∧ t a = N}.Countable := fun k ↦ by
    by_contra! hcon
    refine hg k (Countable.mono (s₂ := ⋃ N, {a | g a = k ∧ t a = N})
      (fun a ha ↦ mem_iUnion.2 ⟨t a, ha, rfl⟩) (countable_iUnion fun N ↦ ?_))
    rcases le_or_gt k N with hk | hk
    · exact hcon N hk
    · refine countable_empty.mono fun a ha ↦ ?_
      have := hgt a
      have h1 : g a = k := ha.1
      have h2 : t a = N := ha.2
      omega
  choose N hkN hN using hN
  obtain ⟨s, z, hs0, hsz, hzs, hsN, hst⟩ := exists_interlaced (Z := Z) N
    (fun k a ↦ g a = k ∧ t a = N k) hN fun k a ha ↦ ha.2 ▸ ht a
  let w : Seq := ⟨z, strictMono_nat_of_lt_succ fun j ↦ (hzs 0 j).trans (hsz 0 (j + 1))⟩
  obtain ⟨U, hU, hwU, hUc⟩ := hlc (Sum.inl w)
  obtain ⟨k, hk⟩ := isOpen_iff.1 hU w hwU
  have hkN' := hkN (k + 1)
  have hΓ := hst (k + 1) k (by omega)
  rw [show N (k + 1) - k = N (k + 1) - (k + 1) + 1 by omega] at hΓ
  have key : ∀ b ∈ {b | b ∈ {b | Typ Z (N (k + 1) - (k + 1)) (res (s (k + 1)) k ++ [b])} ∧
      z k < b}, ∃ y : Seq, (U ∩ V (c y)).Nonempty ∧ g (y.val 0) = k + 1 ∧ y.val (k + 1) = b := by
    rintro b ⟨hb, hzb⟩
    obtain ⟨b', hb'⟩ := exists_gt b
    have hp : ∀ i ≤ k, update (s (k + 1)) (k + 1) b i = s (k + 1) i := fun i hi ↦
      update_of_ne (by omega) _ _
    have hq : ∀ i ≤ k, update z (k + 1) b' i = z i := fun i hi ↦ update_of_ne (by omega) _ _
    obtain ⟨d, hd1, hd2, y, hy⟩ := exists_completion (N (k + 1) - (k + 1)) (k + 1)
      (update (s (k + 1)) (k + 1) b) (update z (k + 1) b') (fun i hi ↦ by
        rcases hi.eq_or_lt with rfl | hi
        · rwa [update_self, update_self]
        · rw [hp i (Nat.lt_succ_iff.1 hi), hq i (Nat.lt_succ_iff.1 hi)]
          exact hsz _ _) (fun i hi ↦ by
        rw [hq i (Nat.lt_succ_iff.1 hi)]
        rcases (Nat.lt_succ_iff.1 hi).eq_or_lt with rfl | hi
        · rwa [update_self]
        · rw [hp (i + 1) hi]
          exact hzs _ _) (by rwa [res_succ, res_congr hp, update_self])
    obtain ⟨h1, h2⟩ := res_inj hy
    have hmN : m y = N (k + 1) := by omega
    have h10 : d.val.1 0 = s (k + 1) 0 := (hd1 0 (Nat.zero_le _)).trans (hp 0 (Nat.zero_le _))
    have h20 : d.val.2 0 = z 0 := (hd2 0 (Nat.zero_le _)).trans (hq 0 (Nat.zero_le _))
    have hr : N (k + 1) ≤ rho (d.val.1 0) (d.val.2 0) := by
      rw [h10, h20]
      exact hsN _
    refine ⟨y, ⟨Sum.inr d, hk ⟨by omega, Or.inr fun i hi ↦
      (hd2 i (hi.trans k.le_succ)).trans (hq i hi)⟩, hmV y ⟨by omega, Or.inl fun i hi ↦
        (h2 i hi).symm⟩⟩, ?_, ?_⟩
    · rw [h2 0 (Nat.zero_le _), h10]
      exact (hs0 (k + 1)).1
    · rw [h2 (k + 1) (by omega), hd1 (k + 1) le_rfl, update_self]
  have : Nonempty Seq := ⟨w⟩
  choose! y hyU hyg hyb using key
  refine not_countable_and_lt hΓ (z k) (MapsTo.countable_of_injOn (f := fun b ↦ c (y b))
    (t := {i | (U ∩ V i).Nonempty}) (fun b hb ↦ hyU b hb) (fun b hb b' hb' hbb ↦ ?_) hUc)
  have h1 : (Sum.inl (y b') : Space) ∈ V (c (y b)) := by
    rw [show c (y b) = c (y b') from hbb]
    exact hc _
  have h2 := hcV _ h1 (k + 1) (hyg b hb).ge
  rw [hyb b hb, hyb b' hb'] at h2
  exact h2.symm

/-- TBE-OP-2468: a regular `T₁` metacompact space in which the discrete families of closed Lindelöf
sets can be separated by disjoint open sets need not be para-Lindelöf. -/
theorem op2468 : ¬ HoustonAndNadlerContinua.FleissnerReedSlCwhMetacompactIsParaLindelof :=
  fun h ↦ not_isParaLindelof
    (h Space inferInstance inferInstance isSlCollectionwiseHausdorff inferInstance)

end TopologyByExample.OpenProblems.Resolved.InterlacedPairs
