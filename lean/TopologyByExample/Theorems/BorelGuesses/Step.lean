/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SubOstaszewski.TreeStage
public import TopologyByExample.Theorems.BorelGuesses.LeastNumber
import all TopologyByExample.Theorems.SubOstaszewski.TreeStage

/-!
# The step of the construction on a tree, with measurable choices

The construction of a system of neighbourhoods on a tree adds a node `d` to the system on the
earlier nodes. The choices which depend on the earlier neighbourhoods are choices of natural
numbers. If each of them is the least number with the required property, then the neighbourhoods of
`d` are a measurable function of the earlier ones.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Order

universe u v

namespace TopologyByExample.NeighbourhoodSystem

open BorelGuesses

variable {X : Type u} {L : Type v} [LinearOrder X] [LinearOrder L] [SuccOrder L]
  {P : X → X → Prop} {lev : X → L}

/-- The least number of a neighbourhood of `x j` which contains no predecessor of the nodes
`V i`, for `i ≤ j + 1`, that are not above `x j`. -/
private noncomputable def nbIndex (P : X → X → Prop) (d : X) (x V : ℕ → X) (N : X → ℕ → Set X)
    (j : ℕ) : ℕ :=
  sInf {m | ∀ p ∈ Iio d, p ∈ N (x j) m → ∀ i ≤ j + 1, ¬ P (x j) (V i) → ¬ P p (V i)}

/-- The numbers of the pieces which are given to `d`. At a limit level they are the pieces which
contain predecessors of `d`. At the other levels they split the sets `h k`. -/
private def chosen (P : X → X → Prop) (d : X) (lim : Prop) (h : ℕ → Set X) (N : X → ℕ → Set X)
    (c : ℕ → X × ℕ) : Set ℕ :=
  {j | (lim ∧ ∃ q ∈ Iio d, q ∈ piece N c j ∧ P q d) ∨ (¬ lim ∧
    ∃ n, splitIndex (fun k ↦ {j | ∃ y ∈ Iio d, y ∈ piece N c j ∧ y ∈ h k}) (2 * n) = j)}

/-- The row at `d`. -/
private noncomputable def treeRow (P : X → X → Prop) (d : X) (lim : Prop) (x V : ℕ → X)
    (h : ℕ → Set X) (N : X → ℕ → Set X) : ℕ → Set X :=
  let c := fun j ↦ (x j, nbIndex P d x V N j)
  splitRow N c (chosen P d lim h N c) d

section Measurable

variable {Ω : Type u} [MeasurableSpace Ω] {N : Ω → X → ℕ → Set X} {d : X} {x V : ℕ → X}
  {h : ℕ → Set X} {lim : Prop}

private theorem measurable_nbIndex (hd : (Iio d).Countable) (hx : ∀ j, x j < d)
    (hN : ∀ a < d, ∀ n y, Measurable fun ω ↦ y ∈ N ω a n) (j : ℕ) :
    Measurable fun ω ↦ nbIndex P d x V (N ω) j :=
  measurable_sInf_nat fun m ↦ measurable_forall_mem hd fun p _ ↦
    (hN _ (hx j) m p).imp measurable_const

private theorem measurable_treeRow (hd : (Iio d).Countable) (hx : ∀ j, x j < d)
    (hN : ∀ a < d, ∀ n y, Measurable fun ω ↦ y ∈ N ω a n) (n : ℕ) (y : X) :
    Measurable fun ω ↦ y ∈ treeRow P d lim x V h (N ω) n := by
  have hc (y : X) (j : ℕ) : Measurable fun ω ↦ y ∈ N ω (x j) (nbIndex P d x V (N ω) j) :=
    measurable_subst (measurable_nbIndex hd hx hN j) (p := fun k ω ↦ y ∈ N ω (x j) k)
      fun k ↦ hN _ (hx j) k y
  have hp (y : X) (j : ℕ) : Measurable fun ω ↦
      y ∈ piece (N ω) (fun j ↦ (x j, nbIndex P d x V (N ω) j)) j :=
    (hc y j).and (.forall fun i ↦ .forall fun _ ↦ (hc y i).not)
  refine measurable_const.or (.exists fun j ↦ .and ?_ (measurable_const.and (hp y j)))
  refine (measurable_const.and (measurable_exists_mem hd fun q _ ↦
    (hp q j).and measurable_const)).or (measurable_const.and (.exists fun m ↦ ?_))
  exact measurableSet_setOfPred.mp (measurable_splitIndex (fun k j ↦ measurable_exists_mem hd
    fun q _ ↦ (hp q j).and measurable_const) (2 * m) (measurableSet_singleton j))

end Measurable

namespace IsLevelTree

variable (hT : IsLevelTree P lev)

include hT

/-- The row satisfies the requirements at `d`. -/
private theorem isTreeStage_treeRow [WellFoundedLT X] [NoMaxOrder L] {N : X → ℕ → Set X} {d : X}
    {x V : ℕ → X} {H : ℕ → Set X} (hx : range x = Iio d) (hV0 : V 0 = d)
    (hwl : lev (V 1) = lev d) (hw : IsSuccLimit (lev d) → d < V 1)
    (hVs : ∀ t, lev t = lev d → ∃ i, V i = t)
    (hHc : ∀ b ≤ d, ∀ h, Cones P lev b h → ∃ k, H k = h)
    (hHd : ∀ b ≤ d, ∀ h, Cones P lev b h → ∀ k, ∃ b ≤ d, Cones P lev b (H k))
    (hN : IsSystem N) (hS : ∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) :
    IsTreeStage P lev (fun _ ↦ ∅) N d (treeRow P d (IsSuccLimit (lev d)) x V H N) := by
  classical
  have hSt (x : X) (hx : x < d) := (hS x hx).stage
  have hH (b : X) (h : Set X) (hb : Cones P lev b h) := hT.cones_cofinal hb
  have hHlt {b : X} {h : Set X} (hb : Cones P lev b h) {x : X} (hx : x ∈ h) : x < b := by
    obtain ⟨a, v, -, -, hba, -, rfl⟩ := hb
    exact hT.lt_of_lev (hx.1 ▸ hba ▸ lt_succ a)
  have hxd (j : ℕ) : x j < d := (hx ▸ mem_range_self j : x j ∈ Iio d)
  have hxs {y : X} (hy : y < d) : ∃ j, x j = y := (hx.symm ▸ hy : y ∈ range x)
  -- small neighbourhoods of the earlier points
  have hn₀ (j : ℕ) : ∃ n, ∀ i ≤ j + 1, ¬ P (x j) (V i) → ∀ p ∈ N (x j) n, ¬ P p (V i) := by
    have h (i : ℕ) : ∃ n, ¬ P (x j) (V i) → ∀ p ∈ N (x j) n, ¬ P p (V i) := by
      by_cases hP : P (x j) (V i)
      · exact ⟨0, fun h ↦ (h hP).elim⟩
      · obtain ⟨n, hn⟩ := (hS _ (hxd j)).sep hP
        exact ⟨n, fun _ ↦ hn⟩
    choose m hm using h
    refine ⟨(Finset.range (j + 2)).sup m, fun i hi hP p hp ↦ hm i hP p ((hN _).anti ?_ hp)⟩
    exact Finset.le_sup (f := m) (Finset.mem_range.mpr (by lia))
  let n := nbIndex P d x V N
  have hn (j : ℕ) : ∀ i ≤ j + 1, ¬ P (x j) (V i) → ∀ p ∈ N (x j) (n j), ¬ P p (V i) := by
    obtain ⟨m, hm⟩ := hn₀ j
    exact fun i hi hP p hp ↦ Nat.sInf_mem (s := {m | ∀ p ∈ Iio d, p ∈ N (x j) m →
      ∀ i ≤ j + 1, ¬ P (x j) (V i) → ¬ P p (V i)}) ⟨m, fun p _ hp i hi hP ↦ hm i hi hP p hp⟩ p
        (((hN _).le hp).trans_lt (hxd j)) hp i hi hP
  let c : ℕ → X × ℕ := fun j ↦ (x j, n j)
  have hcd (j : ℕ) : (c j).1 < d := hxd j
  have hc (y : X) (hy : y < d) : ∃ i, y ∈ N (c i).1 (c i).2 := by
    obtain ⟨j, rfl⟩ := hxs hy
    exact ⟨j, (hN _).mem _⟩
  have hpd {j : ℕ} {p : X} (hp : p ∈ piece N c j) : p < d := ((hN _).le hp.1).trans_lt (hcd j)
  have hcV {i j : ℕ} (hij : i ≤ j + 1) {p : X} (hp : p ∈ piece N c j) (hP : P p (V i)) :
      P (x j) (V i) := by
    by_contra h
    exact hn j i hij h p hp.1 hP
  have hfin {s : X} (hs : ∀ p, P p s → p < d) := hT.exists_forall_piece_disjoint hN hS hc hs
  have hbelow {s : X} (hs : lev s < lev d) (p : X) (hp : P p s) : p < d :=
    hT.lt_of_lev ((hT.lev_le hp).trans_lt hs)
  -- the sets are met by infinitely many pieces
  have hinf {b : X} {h : Set X} (hb : Cones P lev b h) (hbd : b ≤ d) (m : ℕ) :=
    exists_piece_inter hc hcd hSt hH hb (fun y hy ↦ (hHlt hb hy).trans_le hbd) m
  -- it is enough to consider the set of pieces
  let a : Set ℕ := chosen P d (IsSuccLimit (lev d)) H N c
  suffices h : (∀ b h, Cones P lev b h → b ≤ d → ∀ m,
      (∃ j ∈ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧
        ∃ j ∉ a, m ≤ j ∧ (piece N c j ∩ h).Nonempty) ∧
      (IsSuccLimit (lev d) → ∀ m, ∃ e < lev d, ∀ p, P p d → p ≠ d → e ≤ lev p →
        ∃ j ∈ a, m ≤ j ∧ p ∈ piece N c j) ∧
      (∀ t, lev t = lev d → t ≠ d → ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p t) by
    obtain ⟨ha, hat, has⟩ := h
    refine ⟨isStage_splitRow hN hc hcd ha, fun hd m ↦ ?_, fun {t} ht ↦ ?_,
      fun _ _ _ hE ↦ (hE finite_empty).elim⟩
    · obtain ⟨e, he, h⟩ := hat hd m
      refine ⟨e, he, fun p hp hep ↦ ?_⟩
      by_cases hpe : p = d
      · exact Or.inl hpe
      · exact Or.inr (h p hp hpe hep)
    · obtain ⟨k, hk⟩ : ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p t := by
        rcases lt_or_ge (lev t) (lev d) with hlt | hle
        · obtain ⟨k, hk⟩ := hfin (hbelow hlt)
          exact ⟨k, fun j _ ↦ hk j⟩
        · obtain ⟨s, hs, hst⟩ := hT.exists_pred t hle
          obtain ⟨k, hk⟩ := has s hs fun he ↦ ht (he ▸ hst)
          exact ⟨k, fun j hj hkj p hp hpt ↦ hk j hj hkj p hp
            (hT.lin hpt hst (hs ▸ hT.lev_mono (hpd hp).le))⟩
      refine ⟨k, ?_⟩
      rintro p (rfl | ⟨j, hj, hkj, hp⟩)
      · exact ht
      · exact hk j hj hkj p hp
  rcases isMin_or_mem_range_succ_or_isSuccLimit (lev d) with hmin | hsucc | hlim
  rotate_right
  · -- a limit level: take the pieces which contain predecessors of the new node
    have ham {j : ℕ} : j ∈ a ↔ ∃ q ∈ piece N c j, P q d := by
      constructor
      · rintro (⟨-, q, -, hq⟩ | ⟨h, -⟩)
        exacts [⟨q, hq⟩, (h hlim).elim]
      · exact fun ⟨q, hq, h⟩ ↦ Or.inl ⟨hlim, q, hpd hq, hq, h⟩
    have hsep {i : ℕ} (hil : lev (V i) = lev d) (hid : V i ≠ d) :
        ∃ k, ∀ j ∈ a, k ≤ j → ∀ p ∈ piece N c j, ¬ P p (V i) := by
      obtain ⟨s, hsd, hsl, hsV⟩ : ∃ s, P s d ∧ lev s < lev d ∧ ¬ P s (V i) := by
        by_contra! h
        exact hid (hT.eq_of_limit hlim hil.symm h).symm
      obtain ⟨k, hk⟩ := hfin (hbelow hsl)
      refine ⟨max k i, ?_⟩
      intro j hja hkj p hp hpV
      obtain ⟨q, hq, hqd⟩ := ham.mp hja
      have hxd' : P (x j) d := hV0 ▸ hcV (Nat.zero_le _) hq (hV0.symm ▸ hqd)
      have hxV := hcV ((le_max_right k i).trans (hkj.trans (Nat.le_succ j))) hp hpV
      have hlt : lev (x j) < lev s := by
        by_contra hle
        exact hsV (hT.trans (hT.lin hsd hxd' (not_lt.mp hle)) hxV)
      exact hk j ((le_max_left k i).trans hkj) p hp (hT.trans
        (hT.lin hpV hxV (hT.lev_mono ((hN _).le hp.1))) (hT.lin hxd' hsd hlt.le))
    have hlow {b : X} {h : Set X} (hb : Cones P lev b h) (hbd : b ≤ d) : lev b < lev d := by
      refine (hT.lev_mono hbd).lt_of_ne fun he ↦ ?_
      obtain ⟨e, v, -, -, hbe, -⟩ := hb
      exact hlim.isSuccPrelimit e (by
        rw [← he, hbe]
        exact covBy_succ e)
    -- high predecessors of a node which is not yet treated give pieces meeting the listed sets
    have hhit {i : ℕ} (hi : i ≤ 1) (hil : lev (V i) = lev d) (hid : ¬ V i < d) {b : X} {h : Set X}
        (hb : Cones P lev b h) (hbd : b ≤ d) (m : ℕ) :
        ∃ q, P q (V i) ∧ ∃ j, m ≤ j ∧ q ∈ piece N c j ∧ (piece N c j ∩ h).Nonempty := by
      obtain ⟨e, he, hem⟩ := hT.exists_lev_bound (hil ▸ hlim) hN hcd hid
        (fun j ↦ hn j i (hi.trans (by lia))) m
      have hbl := hlow hb hbd
      have hlt : max e (succ (lev b)) < lev (V i) :=
        max_lt he (hil ▸ hlim.succ_lt hbl)
      obtain ⟨q, hql, hq⟩ := hT.exists_pred (V i) hlt.le
      have hqd : q < d := hT.lt_of_lev (hql ▸ hil ▸ hlt)
      obtain ⟨j, hj⟩ := exists_mem_piece hc hqd
      refine ⟨q, hq, j, hem q hq (hql ▸ le_max_left _ _) j hj, hj, ?_⟩
      obtain ⟨r, hr⟩ := (isCompact_piece (c := c) hN j).2 q hj
      have hbq : b < q := hT.lt_of_lev (hql ▸ lt_max_of_lt_right (lt_succ _))
      exact ((hSt q hqd).meets hb hbq.le r).mono (inter_subset_inter_left _ hr)
    refine ⟨fun b h hb hbd m ↦ ⟨?_, ?_⟩, fun _ m ↦ ?_, fun t ht htd ↦ ?_⟩
    · obtain ⟨q, hq, j, hmj, hj, h⟩ :=
        hhit zero_le_one (hV0.symm ▸ rfl) (hV0 ▸ lt_irrefl d) hb hbd m
      exact ⟨j, ham.mpr ⟨q, hj, hV0 ▸ hq⟩, hmj, h⟩
    · obtain ⟨k, hk⟩ := hsep (i := 1) hwl (hw hlim).ne'
      obtain ⟨q, hq, j, hmj, hj, h⟩ := hhit le_rfl hwl (hw hlim).not_gt
        hb hbd (max m k)
      exact ⟨j, fun hja ↦ hk j hja ((le_max_right _ _).trans hmj) q hj hq,
        (le_max_left _ _).trans hmj, h⟩
    · obtain ⟨e, he, hem⟩ := hT.exists_lev_bound hlim hN hcd (lt_irrefl d)
        (fun j ↦ hV0 ▸ hn j 0 (Nat.zero_le _)) m
      refine ⟨e, he, fun p hp hpd hep ↦ ?_⟩
      obtain ⟨j, hj⟩ := exists_mem_piece hc (hT.lt_of_pred hp hpd)
      exact ⟨j, ham.mpr ⟨p, hj, hp⟩, hem p hp hep j hj, hj⟩
    · obtain ⟨i, rfl⟩ := hVs t ht
      exact hsep ht htd
  -- the other levels: split the listed sets
  all_goals
    have hnl : ¬ IsSuccLimit (lev d) := fun hlim ↦ by
      first
      | exact hlim.not_isMin hmin
      | exact hsucc.elim fun e he ↦ hlim.isSuccPrelimit e (he ▸ covBy_succ e)
    have ham {j : ℕ} : j ∈ a ↔ ∃ n, splitIndex
        (fun k ↦ {j | ∃ y ∈ Iio d, y ∈ piece N c j ∧ y ∈ H k}) (2 * n) = j :=
      ⟨fun h ↦ h.elim (fun h ↦ (hnl h.1).elim) And.right, fun h ↦ Or.inr ⟨hnl, h⟩⟩
    refine ⟨fun b h hb hbd m ↦ ?_, fun h ↦ (hnl h).elim, fun t ht htd ↦ ?_⟩
    · obtain ⟨k, rfl⟩ := hHc b hbd h hb
      have hJ (k m : ℕ) : ∃ j ∈ {j | ∃ y ∈ Iio d, y ∈ piece N c j ∧ y ∈ H k}, m ≤ j := by
        obtain ⟨b, hbd, hb⟩ := hHd b hbd _ hb k
        obtain ⟨j, hmj, y, hy, hyh⟩ := hinf hb hbd m
        exact ⟨j, ⟨y, hpd hy, hy, hyh⟩, hmj⟩
      obtain ⟨⟨i, hi, hmi, y, -, hy⟩, j, hj, hmj, z, -, hz⟩ := splitIndex_spec hJ k m
      exact ⟨⟨i, ham.mpr hi, hmi, y, hy⟩, j, mt ham.mp hj, hmj, z, hz⟩
    by_cases hlt : t < d
    · obtain ⟨k, hk⟩ := hfin (s := t) fun p hp ↦ by
        by_cases hpt : p = t
        · exact hpt ▸ hlt
        · exact (hT.lt_of_pred hp hpt).trans hlt
      exact ⟨k, fun j _ ↦ hk j⟩
  · -- the lowest level
    refine ⟨0, fun j _ _ p hp hpt ↦ hlt ?_⟩
    rw [← hT.eq_of_lev hpt ((hT.lev_le hpt).antisymm (ht ▸ hmin (ht ▸ hT.lev_le hpt)))]
    exact hpd hp
  · -- a successor level
    obtain ⟨e, he⟩ := hsucc
    have hed : e < lev t := ht ▸ he ▸ lt_succ e
    obtain ⟨s, rfl, hst⟩ := hT.exists_pred t hed.le
    obtain ⟨k, hk⟩ := hfin (hbelow (ht ▸ hed))
    refine ⟨k, fun j _ hkj p hp hpt ↦ ?_⟩
    rcases (hT.lev_le hpt).lt_or_eq with h | h
    · exact hk j hkj p hp (hT.lin hpt hst (lt_succ_iff.mp (he.symm ▸ ht ▸ h)))
    · exact hlt (hT.eq_of_lev hpt h ▸ hpd hp)

/-- **The step of the construction, with measurable choices.** The row at `d` is a function of the
system on the earlier points. If the earlier rows depend on a parameter in a measurable way, then so
does the row at `d`. -/
theorem exists_measurable_isTreeStage [WellFoundedLT X] [NoMaxOrder L] (d : X) :
    ∃ S : (X → ℕ → Set X) → ℕ → Set X,
      (∀ N, IsSystem N → (∀ x < d, IsTreeStage P lev (fun _ ↦ ∅) N x (N x)) →
        IsTreeStage P lev (fun _ ↦ ∅) N d (S N)) ∧
      ∀ {Ω : Type u} [MeasurableSpace Ω] (N : Ω → X → ℕ → Set X),
        (∀ a < d, ∀ n y, Measurable fun ω ↦ y ∈ N ω a n) →
          ∀ n y, Measurable fun ω ↦ y ∈ S (N ω) n := by
  classical
  have hH (b : X) (h : Set X) (hb : Cones P lev b h) := hT.cones_cofinal hb
  have hHlt {b : X} {h : Set X} (hb : Cones P lev b h) {x : X} (hx : x ∈ h) : x < b := by
    obtain ⟨a, v, -, -, hba, -, rfl⟩ := hb
    exact hT.lt_of_lev (hx.1 ▸ hba ▸ lt_succ a)
  rcases (Iio d).eq_empty_or_nonempty with he | hne
  · -- the first point is isolated
    have hno {x : X} (hx : x < d) : False := (he ▸ hx : x ∈ (∅ : Set X))
    refine ⟨fun _ _ ↦ {d}, fun N _ _ ↦ ⟨⟨fun _ ↦ rfl, fun hb ↦ (hb : _ = d).le, fun _ ↦ subset_rfl,
      fun hb ↦ (hno hb).elim, fun _ _ ↦ ⟨∅, by simp⟩, fun hb hbd ↦ ?_, fun hb hbd ↦ ?_⟩,
      fun hd n ↦ ?_, fun {t} ht ↦ ⟨0, ?_⟩, fun _ _ hz ↦ (hno hz).elim⟩,
      fun _ _ _ _ ↦ measurable_const⟩
    · obtain ⟨x, hx⟩ := (hH _ _ hb).1
      exact (hno ((hHlt hb hx).trans_le hbd)).elim
    · obtain ⟨x, hx⟩ := (hH _ _ hb).1
      exact (hno ((hHlt hb hx).trans_le hbd)).elim
    · obtain ⟨a, ha⟩ := not_isMin_iff.mp hd.not_isMin
      obtain ⟨s, rfl, -⟩ := hT.exists_pred d ha.le
      exact (hno (hT.lt_of_lev ha)).elim
    · rintro p rfl
      exact ht
  obtain ⟨x, hx⟩ := (hT.countable_Iio d).exists_eq_range hne
  -- another node of the level, not yet treated if the level is a limit
  obtain ⟨w, hwl, hw⟩ : ∃ w, lev w = lev d ∧ (IsSuccLimit (lev d) → d < w) := by
    by_cases hlim : IsSuccLimit (lev d)
    · obtain ⟨a, ha⟩ := not_isMin_iff.mp hlim.not_isMin
      obtain ⟨s, rfl⟩ := hT.exists_lev a
      obtain ⟨w, hw, hwd⟩ := (hT.infinite_cone hlim ha).exists_notMem_finite (hT.finite_le d)
      exact ⟨w, hw.1, fun _ ↦ not_le.mp fun hle ↦ hwd ⟨hw.1, hle⟩⟩
    · exact ⟨d, rfl, fun h ↦ (hlim h).elim⟩
  obtain ⟨V, hV0, hV1, hVs⟩ : ∃ V : ℕ → X, V 0 = d ∧ V 1 = w ∧
      ∀ t, lev t = lev d → ∃ i, V i = t := by
    obtain ⟨b, hb⟩ := hT.exists_lev (succ (lev d))
    have hc : {t | lev t = lev d}.Countable := (hT.countable_Iio b).mono fun t ht ↦
      hT.lt_of_lev (hb ▸ (ht : lev t = lev d) ▸ lt_succ _)
    obtain ⟨V, hV⟩ := hc.exists_eq_range ⟨d, rfl⟩
    refine ⟨fun | 0 => d | 1 => w | i + 2 => V i, rfl, rfl, fun t ht ↦ ?_⟩
    obtain ⟨i, hi⟩ := (hV ▸ ht : t ∈ range V)
    exact ⟨i + 2, hi⟩
  -- the sets to be kept dense
  let I : Set (Set X) := {h | ∃ b ≤ d, Cones P lev b h}
  have hI : I.Countable := by
    refine (((hT.countable_Iio d).prod (hT.countable_Iio d)).image
      fun p ↦ {s | lev s = lev p.1 ∧ P p.2 s}).mono ?_
    rintro h ⟨b, hbd, hb⟩
    obtain ⟨z, hz⟩ := (hH _ _ hb).1
    have hzb := hHlt hb hz
    obtain ⟨e, v, -, hv, hbe, -, rfl⟩ := hb
    refine ⟨(z, v), ⟨hzb.trans_le hbd, ?_⟩, by simp only [hz.1]⟩
    exact (hT.lt_of_lev (hbe ▸ hv.trans (lt_succ e))).trans_le hbd
  obtain ⟨H, hH₁, hH₂⟩ : ∃ H : ℕ → Set X, (∀ b ≤ d, ∀ h, Cones P lev b h → ∃ k, H k = h) ∧
      ∀ b ≤ d, ∀ h, Cones P lev b h → ∀ k, ∃ b ≤ d, Cones P lev b (H k) := by
    rcases I.eq_empty_or_nonempty with he | hne
    · have hno (b) (hb : b ≤ d) (h) (hh : Cones P lev b h) : False :=
        (he ▸ ⟨b, hb, hh⟩ : h ∈ (∅ : Set (Set X)))
      exact ⟨fun _ ↦ ∅, fun b hb h hh ↦ (hno b hb h hh).elim, fun b hb h hh ↦ (hno b hb h hh).elim⟩
    · obtain ⟨H, hH⟩ := hI.exists_eq_range hne
      exact ⟨H, fun b hb h hh ↦ (hH ▸ ⟨b, hb, hh⟩ : h ∈ range H),
        fun _ _ _ _ k ↦ (hH.symm ▸ mem_range_self k : H k ∈ I)⟩
  exact ⟨treeRow P d (IsSuccLimit (lev d)) x V H,
    fun N hN hS ↦ hT.isTreeStage_treeRow hx.symm hV0 (hV1.symm ▸ hwl) (hV1.symm ▸ hw) hVs hH₁ hH₂
      hN hS,
    fun N hN n y ↦ measurable_treeRow (hT.countable_Iio d)
      (fun j ↦ (hx ▸ mem_range_self j : x j ∈ Iio d)) hN n y⟩

end IsLevelTree

end TopologyByExample.NeighbourhoodSystem
