/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TreeCentred.Limit
public import TopologyByExample.Forcing.TreeCentred.Split
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Pairs of conditions splitting in a named tree

For an uncountable family of conditions forcing a tree to be Aronszajn, choose
uncountably many pairs as in `IsAronszajnOrder.exists_split`, now with conditions
forcing the required comparisons. A single generic filter supplies all these
witnesses. Each individual assertion concerns only finitely many nodes, so we
can make the choices in the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PnRows

open TransitiveModel

/-- A family of conditions, each of which forces the relation named by `A`
to be an Aronszajn order. -/
structure AronszajnFamily (M : CTM.{u}) (P : ForcingPoset M.carrier) (A q I : ZFSet.{u}) :
    Prop where
  mem : I ∈ M.carrier
  sub : I ⊆ aleph1In M.carrier
  cofinal : IsCofinalAleph1In M.carrier I
  cond : q ∈ M.carrier
  func : ZFSet.IsFunc (aleph1In M.carrier) P.P q
  name : A ∈ M.carrier
  tree : ∀ G, ∀ hG : IsGeneric P G, ∀ i ∈ I, apply q i ∈ G →
    ∃ S ∈ (M.extend P hG).carrier, IsAronszajnOrder (M.extend P hG).carrier (aleph1In M.carrier) S ∧
      ∀ x ∈ aleph1In M.carrier, ∀ y ∈ aleph1In M.carrier, ZFSet.pair x y ∈ S ↔ Reads A G x y

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {A q I : ZFSet.{u}}
  {g : ℕ → ZFSet.{u}} {m : ℕ}

/-- Some generic contains the conditions at unboundedly many indices. -/
theorem exists_unbounded_in_filter (hp : HasCCC M.carrier P) (hi : I ∈ M.carrier)
    (hs : I ⊆ aleph1In M.carrier) (hu : IsCofinalAleph1In M.carrier I) (hq : q ∈ M.carrier)
    (hf : ZFSet.IsFunc (aleph1In M.carrier) P.P q) :
    ∃ G, ∃ hG : IsGeneric P G, ∃ J ∈ (M.extend P hG).carrier, J ⊆ I ∧
      IsCofinalAleph1In M.carrier J ∧ ∀ j ∈ J, apply q j ∈ G := by
  let W := ZFSet.pairSep (fun i p ↦ p = apply q i) I P.P
  have hw : W ∈ M.carrier := pairSep_mem (by zfdef) hi P.P_mem
  obtain ⟨G, hG, h⟩ := Filling.exists_generic_unbounded M P hp hw fun γ hγ ↦ by
    obtain ⟨i, h, he⟩ := hu _ hγ
    have hq := apply_mem_codomain hf (hs h)
    exact ⟨_, hs h, _, hq, he, pair_mem_pairSep.mpr ⟨h, hq, rfl⟩⟩
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let J := ZFSet.sep (fun j ↦ apply q j ∈ genericSet P G) I
  have hj : J ∈ (M.extend _ hG).carrier := by
    have := hsub hq
    have : genericSet P G ∈ (M.extend _ hG).carrier :=
      genericSet_mem_genericExtension P hG.toIsFilter
    exact sep_mem_of_definable (by zfdef) (hsub hi)
  refine ⟨G, hG, J, hj, ZFSet.sep_subset, fun γ hγ ↦ ?_,
    fun _ h ↦ (mem_genericSet hG.subset).mp (ZFSet.mem_sep.mp h).2⟩
  obtain ⟨i, -, p, hp, he, hw⟩ := h γ hγ
  obtain ⟨hi, -, rfl⟩ := pair_mem_pairSep.mp hw
  exact ⟨_, ZFSet.mem_sep.mpr ⟨hi, (mem_genericSet hG.subset).mpr hp⟩, he⟩

private def Yes (P : ForcingPoset M.carrier) (A p x y : ZFSet.{u}) : Prop :=
  ∃ t ∈ P.P, ZFSet.pair p t ∈ P.le ∧ ZFSet.pair t (ZFSet.pair x y) ∈ A

private def No (P : ForcingPoset M.carrier) (A p x y : ZFSet.{u}) : Prop :=
  ∀ t ∈ P.P, ZFSet.pair t p ∈ P.le → ¬ Yes P A t x y

private theorem Yes.mono {p r x y : ZFSet.{u}} (h : Yes P A p x y) (hr : P.Le r p) :
    Yes P A r x y := by
  obtain ⟨t, ht, hp, he⟩ := h
  exact ⟨t, ht, P.le_trans hr hp, he⟩

private def Common (P : ForcingPoset M.carrier) (A β p x y w : ZFSet.{u}) : Prop :=
  β ∈ w ∧ Yes P A p w x ∧ Yes P A p w y

private theorem AronszajnFamily.pair (h : AronszajnFamily M P A q I)
    (hp : HasCCC M.carrier P) (hg : ∀ k ≤ m, Rising M.carrier I (g k))
    {β} (hb : β ∈ aleph1In M.carrier) :
    ∃ p ∈ P.P, ∃ i ∈ I, ∃ j ∈ I, P.Le p (apply q i) ∧ P.Le p (apply q j) ∧
      β ∈ i ∧ β ∈ j ∧ apply (g m) i ∈ apply (g m) j ∧ No P A p (apply (g m) i) (apply (g m) j) ∧
      ∀ k ≤ m, ∃ w ∈ aleph1In M.carrier, Common P A β p (apply (g k) i) (apply (g k) j) w := by
  obtain ⟨G, hG, J, hj, hs, hu, hq⟩ :=
    exists_unbounded_in_filter hp h.mem h.sub h.cofinal h.cond h.func
  obtain ⟨i₀, hi₀, -⟩ := hu _ hb
  obtain ⟨S, hS, ht, he⟩ := h.tree G hG i₀ (hs hi₀) (hq _ hi₀)
  have h1 := ccc_aleph1In_eq M P hp hG
  have hjo := hs.trans h.sub
  have hr (k) (hk : k ≤ m) : Rising (M.extend _ hG).carrier J (g k) := by
    have hv := (hg k hk).mono hs
    refine ⟨subset_genericExtension P hG.one_mem hv.mem, ?_, ?_⟩
    · rw [h1]
      exact hv.func
    · rw [h1]
      exact hv.high
  have hju : IsCofinalAleph1In (M.extend _ hG).carrier J := fun γ hγ ↦ hu γ (h1 ▸ hγ)
  obtain ⟨i, hi, j, hj', hbi, hbj, hij, hno, hc⟩ :=
    IsAronszajnOrder.exists_split (h1.symm ▸ ht) hS hj (h1.symm ▸ hjo) hju hr (h1.symm ▸ hb)
  have hxi k hk := apply_mem_codomain (hg k hk).func (hjo hi)
  have hyj k hk := apply_mem_codomain (hg k hk).func (hjo hj')
  obtain ⟨p, hpg, hpi, hpj⟩ := hG.directed (hq _ hi) (hq _ hj')
  have hN : ∃ r ∈ G, No P A r (apply (g m) i) (apply (g m) j) := by
    have ha := h.name
    have hpm := P.P_mem
    have hl := P.le_mem
    have hx := trans aleph1In_mem (hxi _ le_rfl)
    have hy := trans aleph1In_mem (hyj _ le_rfl)
    let D := ZFSet.sep (fun p ↦ Yes P A p (apply (g m) i) (apply (g m) j) ∨
      No P A p (apply (g m) i) (apply (g m) j)) P.P
    have hd : D ∈ M.carrier := sep_mem_of_definable (by unfold No Yes; zfdef) hpm
    obtain ⟨r, hr, hd⟩ := hG.meets_dense D hd fun p hp ↦ by
      by_cases h : No P A p (apply (g m) i) (apply (g m) j)
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hp, .inr h⟩, P.le_refl p hp⟩
      unfold No at h
      push Not at h
      obtain ⟨t, ht, htp, h⟩ := h
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ht, .inl h⟩, htp⟩
    rcases (ZFSet.mem_sep.mp hd).2 with ⟨t, ht, hrt, h⟩ | h
    · exact (hno ((he _ (hxi _ le_rfl) _ (hyj _ le_rfl)).mpr
        ⟨t, hG.upward hr ht hrt, h⟩)).elim
    exact ⟨r, hr, h⟩
  obtain ⟨r, hr, hn⟩ := hN
  obtain ⟨s, hsG, hsp, hsr⟩ := hG.directed hpg hr
  have lows (n : ℕ) (hn : n ≤ m + 1) : ∃ t ∈ G, P.Le t s ∧
      ∀ k < n, ∃ w ∈ aleph1In M.carrier, Common P A β t (apply (g k) i) (apply (g k) j) w := by
    induction n with
    | zero => exact ⟨s, hsG, .refl (hG.subset hsG), by simp⟩
    | succ n ih =>
      obtain ⟨t, ht, hts, hl⟩ := ih (by omega)
      have hn' : n ≤ m := by omega
      obtain ⟨w, hw, hbw, h1', h2'⟩ := hc n hn'
      rw [h1] at hw
      obtain ⟨a, ha, h1'⟩ := (he w hw _ (hxi n hn')).mp h1'
      obtain ⟨b, hb, h2'⟩ := (he w hw _ (hyj n hn')).mp h2'
      obtain ⟨v, hv, hva, hvb⟩ := hG.directed ha hb
      obtain ⟨u, hu, hut, huv⟩ := hG.directed ht hv
      refine ⟨u, hu, hut.trans hts, fun k hk ↦ ?_⟩
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hk) with h | rfl
      · obtain ⟨w, hw, hbw, h1, h2⟩ := hl k h
        exact ⟨_, hw, hbw, h1.mono hut, h2.mono hut⟩
      · exact ⟨_, hw, hbw, ⟨a, hG.subset ha, huv.trans hva, h1'⟩,
          ⟨b, hG.subset hb, huv.trans hvb, h2'⟩⟩
  obtain ⟨t, ht, hts, hc⟩ := lows _ le_rfl
  exact ⟨t, hG.subset ht, i, hs hi, j, hs hj', hts.trans (hsp.trans hpi),
    hts.trans (hsp.trans hpj), hbi, hbj, hij, fun u hu hut ↦ hn u hu
      (P.le_trans hut (hts.trans hsr)), fun k hk ↦ hc k (by omega)⟩

local notation "O" => aleph1In M.carrier

/-- Select pairs of indices above each countable ordinal, together with common
extensions of the corresponding conditions and high common predecessors.
Their last two nodes are forced to split. -/
theorem AronszajnFamily.pairs (h : AronszajnFamily M P A q I)
    (hp : HasCCC M.carrier P) (hg : ∀ k ≤ m, Rising M.carrier I (g k)) :
    ∃ r i j : ZFSet.{u}, ∃ w : ℕ → ZFSet.{u}, AronszajnFamily M P A r O ∧
      i ∈ M.carrier ∧ j ∈ M.carrier ∧ ZFSet.IsFunc O I i ∧ ZFSet.IsFunc O I j ∧
      (∀ k ≤ m, Rising M.carrier O (w k)) ∧ ∀ β ∈ O, β ∈ apply i β ∧ β ∈ apply j β ∧
        ∀ G, IsGeneric P G → apply r β ∈ G →
          apply q (apply i β) ∈ G ∧ apply q (apply j β) ∈ G ∧
          apply (g m) (apply i β) ∈ apply (g m) (apply j β) ∧
          ¬ Reads A G (apply (g m) (apply i β)) (apply (g m) (apply j β)) ∧
          ∀ k ≤ m, β ∈ apply (w k) β ∧ Reads A G (apply (w k) β) (apply (g k) (apply i β)) ∧
            Reads A G (apply (w k) β) (apply (g k) (apply j β)) := by
  have ho := aleph1In_mem (M := M.carrier)
  have hI := h.mem
  have hA := h.name
  have hq := h.cond
  have hP := P.P_mem
  have hl := P.le_mem
  have hm := (hg m le_rfl).mem
  let C (β z : ZFSet.{u}) (k : ℕ) := ∃ p ∈ P.P, ∃ i ∈ I, ∃ j ∈ I,
    z = ZFSet.pair p (ZFSet.pair i j) ∧
      ∃ w ∈ O, Common P A β p (apply (g k) i) (apply (g k) j) w
  have hc (n : ℕ) (hn : n ≤ m + 1) : Definable2 M.carrier (fun β z ↦ ∀ k < n, C β z k) := by
    induction n with
    | zero => simp only [Nat.not_lt_zero, IsEmpty.forall_iff, implies_true]; zfdef
    | succ n ih =>
      have hk := (hg n (by omega)).mem
      have hD : Definable2 M.carrier (fun β z ↦ C β z n) := by unfold C Common Yes; zfdef
      refine ((ih (by omega)).and hD).of_iff fun _ _ ↦ ?_
      exact Nat.forall_lt_succ_right.symm
  let Good (β z : ZFSet.{u}) := (∃ p ∈ P.P, ∃ i ∈ I, ∃ j ∈ I,
    z = ZFSet.pair p (ZFSet.pair i j) ∧ ZFSet.pair p (apply q i) ∈ P.le ∧
      ZFSet.pair p (apply q j) ∈ P.le ∧ β ∈ i ∧ β ∈ j ∧
      apply (g m) i ∈ apply (g m) j ∧ No P A p (apply (g m) i) (apply (g m) j)) ∧
      ∀ k < m + 1, C β z k
  have hd : Definable2 M.carrier Good := by
    have hc := hc _ le_rfl
    unfold Good No Yes
    zfdef [hc]
  obtain ⟨r, hr, hrf, hrp⟩ := exists_selector_of_definable ho hP
    (P := fun β p ↦ ∃ i ∈ I, ∃ j ∈ I, Good β (ZFSet.pair p (ZFSet.pair i j)))
    (by zfdef [hd]) fun β hb ↦ by
      obtain ⟨p, hp, i, hi, j, hj, h1, h2, h3, h4, h5, h6, h7⟩ := h.pair hp hg hb
      exact ⟨p, hp, i, hi, j, hj, ⟨p, hp, i, hi, j, hj, rfl, h1, h2, h3, h4, h5, h6⟩,
        fun k hk ↦ ⟨p, hp, i, hi, j, hj, rfl, h7 k (by omega)⟩⟩
  obtain ⟨i, hi, hif, hip⟩ := exists_selector_of_definable ho hI
    (P := fun β i ↦ ∃ j ∈ I, Good β (ZFSet.pair (apply r β) (ZFSet.pair i j)))
    (by zfdef [hd]) hrp
  obtain ⟨j, hj, hjf, hjp⟩ := exists_selector_of_definable ho hI
    (P := fun β j ↦ Good β (ZFSet.pair (apply r β) (ZFSet.pair (apply i β) j)))
    (by zfdef [hd]) hip
  have hrec β hb := (hjp β hb).1
  have facts (β) (hb : β ∈ O) : P.Le (apply r β) (apply q (apply i β)) ∧
      P.Le (apply r β) (apply q (apply j β)) ∧ β ∈ apply i β ∧ β ∈ apply j β ∧
      apply (g m) (apply i β) ∈ apply (g m) (apply j β) ∧
      No P A (apply r β) (apply (g m) (apply i β)) (apply (g m) (apply j β)) := by
    obtain ⟨p, -, u, -, v, -, he, h⟩ := hrec β hb
    simp only [ZFSet.pair_inj] at he
    rwa [he.1, he.2.1, he.2.2]
  have hws (k) (hk : k ≤ m) : ∃ f ∈ M.carrier, ZFSet.IsFunc O O f ∧
      ∀ β ∈ O, Common P A β (apply r β) (apply (g k) (apply i β))
        (apply (g k) (apply j β)) (apply f β) := by
    have := (hg k hk).mem
    refine exists_selector_of_definable ho ho (by unfold Common Yes; zfdef) fun β hb ↦ ?_
    obtain ⟨p, -, u, -, v, -, he, h⟩ := (hjp β hb).2 k (by omega)
    simp only [ZFSet.pair_inj] at he
    rwa [he.1, he.2.1, he.2.2]
  choose! w hw hwf he using hws
  refine ⟨r, i, j, w, ⟨ho, fun _ h ↦ h, isCofinalAleph1In_aleph1In, hr, hrf, hA,
    fun G hG β hb hrG ↦ ?_⟩, hi, hj, hif, hjf, fun k hk ↦ ⟨hw k hk, hwf k hk,
      fun β hb ↦ ⟨β, hb, fun δ hd hβδ ↦ ?_⟩⟩, fun β hb ↦ ?_⟩
  · have hri := (facts β hb).1
    exact h.tree G hG _ (apply_mem_codomain hif hb) (hG.upward hrG hri.mem_right hri)
  · exact (isOrdinal_aleph1In.mem (apply_mem_codomain (hwf k hk) hd)).isTransitive.mem_trans
      hβδ (he k hk δ hd).1
  · obtain ⟨h1, h2, h3, h4, h5, h6⟩ := facts β hb
    refine ⟨h3, h4, fun G hG hrG ↦ ⟨hG.upward hrG h1.mem_right h1,
      hG.upward hrG h2.mem_right h2, h5, ?_, fun k hk ↦ ?_⟩⟩
    · rintro ⟨t, ht, h⟩
      obtain ⟨u, hu, hur, hut⟩ := hG.directed hrG ht
      exact h6 _ (hG.subset hu) hur ⟨t, hG.subset ht, hut, h⟩
    · obtain ⟨hw, a, b⟩ := he k hk β hb
      have read {x y} (h : Yes P A (apply r β) x y) : Reads A G x y := by
        obtain ⟨t, ht, hrt, h⟩ := h
        exact ⟨t, hG.upward hrG ht hrt, h⟩
      exact ⟨hw, read a, read b⟩

assert_standard_axioms AronszajnFamily.pairs

end TopologyByExample.Forcing.PnRows
