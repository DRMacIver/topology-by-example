/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorOrder
public import TopologyByExample.Forcing.RandomGuess.Join
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.RandomGuess.TablesInModel

/-!
# Extending generic filters to later stages

A generic filter for a stage of a countable support iteration is the restriction of a generic filter
for each later stage. The later filter can be chosen to contain a given condition whose restriction
lies in the given filter. At a successor stage it can be chosen to have a given generic filter for
the iterand as its last coordinate.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit LaverHitting.Successor

/-! ### Generic filters inside a class of conditions -/

/-- If each condition in a class `C` has for each dense set an extension in `C` and in the dense
set, then each member of `C` lies in a generic filter in which the members of `C` are cofinal. -/
theorem exists_generic_in (M : CTM.{u}) (Q : ForcingPoset M.carrier) {C : Set ZFSet.{u}}
    (hC : C ⊆ (Q.P : Set ZFSet.{u}))
    (hd : ∀ D ∈ M.carrier, Q.IsDense D → ∀ q ∈ C, ∃ r ∈ C, r ∈ D ∧ Q.Le r q) {p : ZFSet.{u}}
    (hp : p ∈ C) : ∃ G, IsGeneric Q G ∧ p ∈ G ∧ ∀ q ∈ G, ∃ r ∈ C, r ∈ G ∧ Q.Le r q := by
  have : Nonempty M.carrier := ⟨⟨∅, empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  have hstep (n : ℕ) (q : C) : ∃ r : C, Q.Le r.val q.val ∧
      (Q.IsDense (enum n).val → r.val ∈ (enum n).val) := by
    by_cases h : Q.IsDense (enum n).val
    · obtain ⟨r, hr, hrD, hle⟩ := hd _ (enum n).property h q.val q.property
      exact ⟨⟨r, hr⟩, hle, fun _ ↦ hrD⟩
    · exact ⟨q, .refl (hC q.property), fun h' ↦ (h h').elim⟩
  choose step h1 h2 using hstep
  let s : ℕ → C := fun n ↦ Nat.rec ⟨p, hp⟩ step n
  have hm {m n : ℕ} (h : m ≤ n) : Q.Le (s n).val (s m).val := by
    induction h with
    | refl => exact .refl (hC (s m).property)
    | step _ ih => exact (h1 _ _).trans ih
  refine ⟨{q | q ∈ Q.P ∧ ∃ n, Q.Le (s n).val q}, ⟨⟨fun q hq ↦ hq.1,
    ⟨Q.one_mem_P, 0, ForcingPoset.le_one' (hC (s 0).property)⟩,
    fun q r ⟨_, n, hn⟩ hr hle ↦ ⟨hr, n, hn.trans hle⟩, fun q r ⟨_, n, hn⟩ ⟨_, k, hk⟩ ↦ ?_⟩,
    fun D hD hDd ↦ ?_⟩, ⟨hC hp, 0, .refl (hC hp)⟩, fun q ⟨_, n, hn⟩ ↦
      ⟨_, (s n).property, ⟨hC (s n).property, n, .refl (hC (s n).property)⟩, hn⟩⟩
  · exact ⟨_, ⟨hC (s (max n k)).property, _, .refl (hC (s (max n k)).property)⟩,
      (hm (le_max_left n k)).trans hn, (hm (le_max_right n k)).trans hk⟩
  · obtain ⟨n, hn⟩ := henum ⟨D, hD⟩
    have hv : (enum n).val = D := congrArg Subtype.val hn
    refine ⟨_, ⟨hC (s (n + 1)).property, n + 1, .refl (hC (s (n + 1)).property)⟩, ?_⟩
    have h := h2 n (s n) (hv.symm ▸ hDd)
    rw [hv] at h
    exact h

/-- A generic filter contained in another filter is equal to it. -/
theorem eq_of_subset {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
    {G H : Set ZFSet.{u}} (hG : IsGeneric Q G) (hH : IsFilter Q H) (h : G ⊆ H) : G = H := by
  refine h.antisymm fun p hp ↦ ?_
  have hpM : p ∈ V := trans Q.P_mem (hH.subset hp)
  have h1 : Definable1 V fun r ↦ Q.Le r p := ((Q.delta0_le 1 0).spec hpM).toDefinable
  have h2 : Definable1 V fun r ↦ Q.Incompat r p := ((Q.delta0_incompat 1 0).spec hpM).toDefinable
  obtain ⟨r, hr, hr', -⟩ := hG.meets_definable_denseBelow hG.one_mem
      (Q := fun r ↦ Q.Le r p ∨ Q.Incompat r p) (h1.or h2) fun q hq _ ↦ by
    by_cases hc : Q.Compat q p
    · obtain ⟨r, hr, hrq, hrp⟩ := hc
      exact ⟨r, hr, hrq, .inl hrp⟩
    · exact ⟨q, hq, .refl hq, .inr hc⟩
  rcases hr' with hr' | hr'
  · exact hG.upward hr hr'.mem_right hr'
  · exact (hr' (hH.compat (h hr) hp)).elim

/-- The value of a name depends on the conditions of the poset in the filter only. -/
theorem val_congr {A : ZFSet.{u}} {G H : Set ZFSet.{u}} (h : ∀ p ∈ A, p ∈ G ↔ p ∈ H)
    {τ : ZFSet.{u}} (hτ : IsName A τ) : val G τ = val H τ := by
  induction hr : τ.rank using WellFoundedLT.induction generalizing τ with
  | ind r ih =>
    ext y
    rw [mem_val, mem_val]
    refine exists_congr fun σ ↦ exists_congr fun p ↦ and_congr_right fun hσ ↦ ?_
    obtain ⟨h1, h2⟩ := hτ.of_pair_mem hσ
    rw [h p h2, ih σ.rank (hr ▸ rank_lt_of_pair_mem_left hσ) h1 rfl]

/-! ### Later stages -/

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {b c : ZFSet.{u}}
  {hb : b ∈ insert κ κ} {hc : c ∈ insert κ κ} {K G : Set ZFSet.{u}}

/-- Zero is a stage. -/
theorem zero_mem (S : CSIterSpec M κ) : ∅ ∈ insert κ κ := by
  by_cases h : κ = ∅
  · exact h ▸ ZFSet.mem_insert κ κ
  · obtain ⟨y, hy, he⟩ := ZFSet.regularity κ h
    have hyκ := (csIter_isOrdinal S (ZFSet.mem_insert κ κ)).isTransitive y hy
    have h0 : y = ∅ := (ZFSet.eq_empty y).mpr fun z hz ↦
      ZFSet.notMem_empty z (he ▸ ZFSet.mem_inter.mpr ⟨hyκ hz, hz⟩)
    exact ZFSet.mem_insert_of_mem κ (h0 ▸ hy)

/-- The conditions of stage `c` in a set. -/
@[expose] def upTo (S : CSIterSpec M κ) (hc : c ∈ insert κ κ) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} := {p | p ∈ (P S hc).P ∧ p ∈ G}

theorem upTo_generic (hc : c ∈ insert κ κ) (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G) :
    IsGeneric (P S hc) (upTo S hc G) := csIter_generic_restrict S hc hb hcb hG

theorem mem_mono (hb : b ∈ insert κ κ) (hcb : c ⊆ b) {p : ZFSet.{u}} (hp : p ∈ (P S hc).P) :
    p ∈ (P S hb).P := (lift_le hb hcb (.refl hp)).mem_left

theorem upTo_upTo (hcb : c ⊆ b) : upTo S hc (upTo S hb G) = upTo S hc G :=
  Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, h.2.2⟩, fun h ↦ ⟨h.1, mem_mono hb hcb h.1, h.2⟩⟩

theorem upTo_self (hG : IsGeneric (P S hb) G) : upTo S hb G = G :=
  Set.ext fun _ ↦ ⟨fun h ↦ h.2, fun h ↦ ⟨hG.subset h, h⟩⟩

/-- A condition of a generic filter restricts to members of the filter. -/
theorem restrict_mem_generic (hc : c ∈ insert κ κ) (hcb : c ⊆ b) (hG : IsGeneric (P S hb) G)
    {p : ZFSet.{u}} (hp : p ∈ G) : restrict p c ∈ upTo S hc G := by
  have h := csIter_le_restrict_self S hc hb hcb (hG.subset hp)
  exact ⟨res_mem hc (hG.subset hp), hG.upward hp h.mem_right h⟩

/-- **Extension of generic filters.** -/
theorem exists_generic_extending (hcb : c ⊆ b) (hK : IsGeneric (P S hc) K) {p : ZFSet.{u}}
    (hp : p ∈ (P S hb).P) (hpK : restrict p c ∈ K) :
    ∃ G, IsGeneric (P S hb) G ∧ p ∈ G ∧ upTo S hc G = K := by
  have hcM := csIter_mem_M S hc
  have hPb := (P S hb).P_mem
  have hle := definable_le (P S hb)
  obtain ⟨G, hG, hpG, hcof⟩ := exists_generic_in M (P S hb)
    (C := {s | s ∈ (P S hb).P ∧ restrict s c ∈ K}) (fun _ h ↦ h.1) (fun D hD hd q hq ↦ by
      have hqM := trans hPb hq.1
      obtain ⟨_, hu, ⟨r, hr, hrq, rfl⟩, -⟩ := hK.meets_definable_denseBelow hq.2
        (Q := fun u ↦ ∃ r ∈ D, (P S hb).Le r q ∧ u = restrict r c) (by zfdef [hle])
        fun v _ hv ↦ by
          obtain ⟨h1, h2, h3, -⟩ := csIterConcat_props S hc hb hcb hv.mem_left hq.1 hv
          obtain ⟨r, hr, h4⟩ := hd _ h1
          have h5 := csIter_le_restrict S hc hb h4
          rw [h2] at h5
          exact ⟨_, h5.mem_left, h5, r, hr, h4.trans h3, rfl⟩
      exact ⟨r, ⟨hrq.mem_left, hu⟩, hr, hrq⟩) (p := p) ⟨hp, hpK⟩
  refine ⟨G, hG, hpG, eq_of_subset (upTo_generic hc hcb hG) hK.toIsFilter fun q hq ↦ ?_⟩
  obtain ⟨r, hr, -, hrq⟩ := hcof q hq.2
  have h := proj_le hc hrq hq.1
  exact hK.upward hr.2 hq.1 h

/-! ### The last coordinate -/

variable {γ : ZFSet.{u}} {hγ : γ ∈ κ} {hs : insert γ γ ∈ insert κ κ} {H : Set ZFSet.{u}}

/-- A generic filter for a stage and a generic filter for the next iterand give a generic filter for
the next stage. -/
theorem join_generic (hs : insert γ γ ∈ insert κ κ) (hK : IsGeneric (stage S hγ) K)
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) :
    IsGeneric (P S hs) (RandomGuess.join S hs K H) := by
  obtain ⟨θ, N, hm, hN⟩ := PartitionForcing.exists_model (V := M.carrier)
    (xs := [γ, (steps S hγ).P, (P S hs).P, (stage S hγ).one]) fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl
      exacts [csIter_mem_M S (ZFSet.mem_insert_of_mem κ hγ), (steps S hγ).P_mem, (P S hs).P_mem,
        (stage S hγ).one_mem]
  obtain ⟨Y, hY, hYl⟩ := RandomGuess.exists_last (S := S) (hγ := hγ) (hs := hs)
    hm (hN _ (by simp)) (hN _ (by simp))
    (hN _ (by simp)) (hN _ (by simp))
  exact RandomGuess.join_isGeneric hK hH hYl (hm.trans hY)

/-- The restriction of the joint filter is the first filter. -/
theorem upTo_join (hs : insert γ γ ∈ insert κ κ) (hK : IsGeneric (stage S hγ) K)
    (hH : IsGeneric ((csIterStageQ M S hγ).eval hK) H) :
    upTo S (ZFSet.mem_insert_of_mem κ hγ) (RandomGuess.join S hs K H) = K := by
  have hsub : γ ⊆ insert γ γ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  refine eq_of_subset (upTo_generic _ hsub (join_generic hs hK hH)) hK.toIsFilter fun p hp ↦ ?_
  exact res_self hp.1 ▸ hp.2.2.1

end TopologyByExample.Forcing.Unpredictable
