/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsUniversal
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A continuous map reading dense decisions

A sequence of arbitrary suggestions for stronger forcing conditions determines
a descending chain. At each step follow the suggestion if it strengthens the
current condition and then decide the next digit. This allows one to test a
name for a real using a continuous map on a power of the discrete forcing poset.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {L G f x y m n p : ZFSet.{u}}

/-- Conditions deciding individual digits. A decision at p need not be explicitly
recorded at each stronger condition. -/
structure DigitTable (Q : ForcingPoset V) (L : ZFSet.{u}) : Prop where
  mem : L ∈ V
  dense : ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
    ∃ i ∈ ZFSet.omega, ZFSet.pair q (ZFSet.pair n i) ∈ L
  unique : ∀ p ∈ Q.P, ∀ n ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ZFSet.pair p (ZFSet.pair n i) ∈ L → ZFSet.pair p (ZFSet.pair n j) ∈ L → i = j

/-- Sequences of suggestions. -/
abbrev inputs (Q : ForcingPoset V) := funsIn V ZFSet.omega Q.P

theorem inputs_mem (Q : ForcingPoset V) : inputs Q ∈ V :=
  funsIn_mem omega_mem Q.P_mem

theorem mem_inputs : x ∈ inputs Q ↔ x ∈ V ∧ ZFSet.IsFunc ZFSet.omega Q.P x :=
  mem_funsIn omega_mem Q.P_mem

/-- The condition after n suggestions. -/
abbrev position (G x n : ZFSet.{u}) := apply (apply G x) n

/-- A continuous reading of a table that can be guided below any stronger condition. -/
structure Reading (Q : ForcingPoset V) (L G f : ZFSet.{u}) : Prop where
  paths : G ∈ funsIn V (inputs Q) (inputs Q)
  output : f ∈ funsIn V (inputs Q) (omegaFunsIn V)
  start : ∀ x ∈ inputs Q, position G x ∅ = Q.one
  same : ∀ x ∈ inputs Q, ∀ y ∈ inputs Q, ∀ n ∈ ZFSet.omega,
    Same n x y → position G x n = position G y n
  desc : ∀ x ∈ inputs Q, ∀ n ∈ ZFSet.omega,
    Q.Le (position G x (insert n n)) (position G x n)
  follow : ∀ x ∈ inputs Q, ∀ n ∈ ZFSet.omega, Q.Le (apply x n) (position G x n) →
    Q.Le (position G x (insert n n)) (apply x n)
  decides : ∀ x ∈ inputs Q, ∀ n ∈ ZFSet.omega,
    ZFSet.pair (position G x (insert n n)) (ZFSet.pair n (apply (apply f x) n)) ∈ L

theorem Reading.pos (h : Reading Q L G f) (hx : x ∈ inputs Q) (hn : n ∈ ZFSet.omega) :
    position G x n ∈ Q.P := (h.desc x hx n hn).mem_right

theorem Reading.out (h : Reading Q L G f) (hx : x ∈ inputs Q) :
    apply f x ∈ omegaFunsIn V :=
  apply_mem_codomain ((mem_funsIn (inputs_mem _) omegaFunsIn_mem).mp h.output).2 hx

theorem Reading.continuous (h : Reading Q L G f) (ht : DigitTable Q L) :
    BranchContinuous (inputs Q) f := by
  intro x hx i hi
  refine ⟨_, ZFSet.omega_succ hi, fun y hy hs ↦ ?_⟩
  have he := h.same x hx y hy _ (ZFSet.omega_succ hi) hs
  exact ht.unique _ (h.pos hy (ZFSet.omega_succ hi)) _ hi
    _ (apply_mem_codomain (mem_omegaFunsIn.mp (h.out hx)).2 hi)
    _ (apply_mem_codomain (mem_omegaFunsIn.mp (h.out hy)).2 hi)
    (he ▸ h.decides x hx i hi) (h.decides y hy i hi)

private def move (g n p t : ZFSet.{u}) :=
  apply g (ZFSet.pair n (ZFSet.pair p t))

private def Chooses (Q : ForcingPoset V) (L g : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∀ t ∈ Q.P, Q.Le (move g n p t) p ∧
    (Q.Le t p → Q.Le (move g n p t) t) ∧
    ∃ i ∈ ZFSet.omega, ZFSet.pair (move g n p t) (ZFSet.pair n i) ∈ L

private theorem DigitTable.choices (h : DigitTable Q L) : ∃ g ∈ V, Chooses Q L g := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := Q.P_mem
  have hl := h.mem
  let R z q := ∀ n ∈ ZFSet.omega, ∀ p ∈ Q.P, ∀ t ∈ Q.P, z = ZFSet.pair n (ZFSet.pair p t) →
    Q.Le q p ∧ (Q.Le t p → Q.Le q t) ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair q (ZFSet.pair n i) ∈ L
  have hd : Definable2 V R := by unfold R; zfdef [definable_le Q]
  obtain ⟨g, hg, -, hsel⟩ := exists_selector_of_definable (prod_mem hw (prod_mem hp hp)) hp hd
    (fun z hz ↦ by
      obtain ⟨n, hn, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨q, hq, hqp, hqt, hi⟩ : ∃ q ∈ Q.P, Q.Le q p ∧ (Q.Le t p → Q.Le q t) ∧
          ∃ i ∈ ZFSet.omega, ZFSet.pair q (ZFSet.pair n i) ∈ L := by
        by_cases htp : Q.Le t p
        · obtain ⟨q, hq, hqt, hi⟩ := h.dense n hn t ht
          exact ⟨q, hq, hqt.trans htp, fun _ ↦ hqt, hi⟩
        obtain ⟨q, hq, hqp, hi⟩ := h.dense n hn p hp
        exact ⟨q, hq, hqp, fun h ↦ (htp h).elim, hi⟩
      refine ⟨q, hq, fun _ _ _ _ _ _ e ↦ ?_⟩
      obtain ⟨rfl, e2⟩ := ZFSet.pair_inj.mp e
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
      exact ⟨hqp, hqt, hi⟩)
  exact ⟨g, hg, fun n hn p hp t ht ↦ hsel _
    (ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hp, ht⟩⟩) n hn p hp t ht rfl⟩

/-- Any dense table admits a continuous reading. -/
theorem DigitTable.reading (h : DigitTable Q L) : ∃ G f, Reading Q L G f := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := Q.P_mem
  have ho := Q.one_mem
  have hL := h.mem
  obtain ⟨g, hg, hc⟩ := h.choices
  let Path x r := apply r ∅ = Q.one ∧
    ∀ n ∈ ZFSet.omega, apply r (insert n n) = move g n (apply r n) (apply x n)
  have hd : Definable2 V Path := by
    have he : (∅ : ZFSet.{u}) ∈ V := empty_mem _
    unfold Path move
    zfdef
  obtain ⟨G, hG, hgf, hs⟩ := exists_selector_of_definable (inputs_mem Q) (inputs_mem Q) hd
    (fun x hx ↦ by
      obtain ⟨hx, hfx⟩ := mem_inputs.mp hx
      obtain ⟨r, hr, hrf, h0, hstep⟩ := exists_sequence_of_definable hp Q.one_mem_P
        (R := fun n p q ↦ q = move g n p (apply x n)) (by unfold move; zfdef)
        (fun n hn p hp ↦ ⟨_, (hc n hn p hp _ (apply_mem_codomain hfx hn)).1.mem_left, rfl⟩)
      exact ⟨r, mem_inputs.mpr ⟨hr, hrf⟩, h0, hstep⟩)
  have hpos {x} (hx : x ∈ inputs Q) {n} (hn : n ∈ ZFSet.omega) : position G x n ∈ Q.P :=
    apply_mem_codomain (mem_inputs.mp (apply_mem_codomain hgf hx)).2 hn
  have hm (x) (hx : x ∈ inputs Q) (n) (hn : n ∈ ZFSet.omega) :
      Q.Le (position G x (insert n n)) (position G x n) ∧
      (Q.Le (apply x n) (position G x n) → Q.Le (position G x (insert n n)) (apply x n)) ∧
      ∃ i ∈ ZFSet.omega, ZFSet.pair (position G x (insert n n)) (ZFSet.pair n i) ∈ L := by
    unfold position
    rw [(hs x hx).2 _ hn]
    exact hc n hn _ (hpos hx hn) _ (apply_mem_codomain (mem_inputs.mp hx).2 hn)
  let Digit x n i := ZFSet.pair (position G x (insert n n)) (ZFSet.pair n i) ∈ L
  let F x r := ∀ n ∈ ZFSet.omega, Digit x n (apply r n)
  have hF : Definable2 V F := by unfold F Digit position; zfdef
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable (inputs_mem Q) omegaFunsIn_mem hF
    (fun x hx ↦ by
      have hxm := (mem_inputs.mp hx).1
      obtain ⟨r, hr, hrf, hrs⟩ := exists_selector_of_definable hw hw
        (P := Digit x) (by unfold Digit position; zfdef) (fun n hn ↦ (hm x hx n hn).2.2)
      exact ⟨r, mem_omegaFunsIn.mpr ⟨hr, hrf⟩, hrs⟩)
  refine ⟨G, f, (mem_funsIn (inputs_mem Q) (inputs_mem Q)).mpr ⟨hG, hgf⟩,
    (mem_funsIn (inputs_mem Q) omegaFunsIn_mem).mpr ⟨hf, hff⟩, fun x hx ↦ (hs x hx).1, ?_,
    fun x hx n hn ↦ (hm x hx n hn).1, fun x hx n hn ↦ (hm x hx n hn).2.1, hsel⟩
  intro x hx y hy n hn he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  induction k with
  | zero => exact (hs x hx).1.trans (hs y hy).1.symm
  | succ k ih =>
    have hk := zfNat_mem_omega.{u} k
    have hi := ih hk (fun i hi ↦ he i (ZFSet.mem_insert_of_mem _ hi))
    change position G x (insert (zfNat k) (zfNat k)) = position G y (insert (zfNat k) (zfNat k))
    unfold position at hi ⊢
    rw [(hs x hx).2 _ hk, (hs y hy).2 _ hk, hi, he _ (ZFSet.mem_insert _ _)]

end TopologyByExample.Forcing.UniversalBaire
