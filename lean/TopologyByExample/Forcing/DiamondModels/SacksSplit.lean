/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiamondModels.Iteration
public import TopologyByExample.Forcing.Sacks.Spec
public import TopologyByExample.Forcing.DiamondModels.SacksRead
import TopologyByExample.Forcing.ConvergenceModels.IterationModels
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.DiamondModels.Category
import TopologyByExample.Forcing.JointProfiles.Iterations
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.DiamondModels.SacksSwap

/-!
# The splitting diamond in the Sacks model

A generic filter of perfect trees gives a binary sequence `x`, from which we read a number in each
block: the first place in the block of `n` which has the bit `1`. A binary sequence `c` of the
ground model gives an involution of the poset, which replaces `x` by `x + c`. The functions of the
ground model are not meagre in the last model of the iteration. Hence for each infinite set `X` of
the last model there is `c` such that each number is read from `x + c` in the blocks of infinitely
many members of `X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.DiamondModels

open TransitiveModel PPointLimit LaverHitting.Successor Unpredictable Runs ProperIteration

/-- A finite sequence has an extension with given values at the numbers outside its domain. -/
theorem exists_filling {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega) {h : ℕ → ZFSet.{u}}
    (hh : ∀ j, h j ∈ ZFSet.omega) (N : ℕ) : ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧
      ∀ j < N, zfNat j ∉ dom s → ZFSet.pair (zfNat j) (h j) ∈ t := by
  suffices key : ∃ t ∈ finSeqs ZFSet.omega, s ⊆ t ∧ ∃ L, dom t = zfNat L ∧ N ≤ L ∧
      ∀ j < L, zfNat j ∉ dom s → ZFSet.pair (zfNat j) (h j) ∈ t by
    obtain ⟨t, ht, hst, L, -, hN, h⟩ := key
    exact ⟨t, ht, hst, fun j hj ↦ h j (hj.trans_le hN)⟩
  induction N with
  | zero =>
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
    exact ⟨s, hs, fun _ h ↦ h, m, hm, m.zero_le, fun j hj h ↦
      (h (hm ▸ zfNat_mem_iff.mpr hj)).elim⟩
  | succ N ih =>
    obtain ⟨t, ht, hst, L, hL, hN, h'⟩ := ih
    by_cases hNL : N + 1 ≤ L
    · exact ⟨t, ht, hst, L, hL, hNL, h'⟩
    refine ⟨snoc t (h L), snoc_mem_finSeqs ht (hh L), hst.trans (subset_snoc t _), L + 1, ?_,
      by omega, fun j hj hjs ↦ ?_⟩
    · rw [dom_snoc ht (hh L), hL]
      rfl
    · rcases (Nat.lt_succ_iff_lt_or_eq.mp hj) with hj | rfl
      · exact subset_snoc t _ (h' j hj hjs)
      · exact mem_snoc.mpr (.inl (hL ▸ rfl))

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {π : ZFSet.{u}}

theorem subsetsOf_sacks : SubsetsOf (sacksIterSpec M) rndBinSeqs := fun γ hγ K hK T hT ↦ by
  rw [sacksIterStageQ_eval M hγ hK] at hT
  exact (mem_sacksP.mp hT).2.1

theorem invariant_sacks : Invariant (sacksIterSpec M) ∅ := fun γ hγ _ K K' hK hK' h ↦ by
  rw [sacksIterStageQ_eval M hγ hK, sacksIterStageQ_eval M hγ hK']
  have key : ∀ V V' : Set ZFSet.{u}, ∀ [TransitiveModel V] [TransitiveModel V'], V = V' →
      (sacksPoset V).P = (sacksPoset V').P ∧ (sacksPoset V).le = (sacksPoset V').le := by
    rintro V V' _ _ rfl
    exact ⟨rfl, rfl⟩
  exact key _ _ h

/-- The coordinates of the generic filter are generic filters of perfect trees. -/
private theorem exists_generic_coord (hG : IsGeneric (sacksIterPoset M) G) {γ : ZFSet.{u}}
    (hγ : γ ∈ aleph2In M.carrier) : ∃ V : CTM.{u}, M.carrier ⊆ V.carrier ∧
      IsGeneric (sacksPoset V.carrier) (coord G γ) := by
  have hs : insert γ γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ (isLimitOrdinal_aleph2In.2.2 γ hγ)
  have hsub := isOrdinal_aleph2In.isTransitive _ (isLimitOrdinal_aleph2In.2.2 γ hγ)
  have hu := upTo_generic (S := sacksIterSpec M) hs hsub hG
  have h := coord_generic hγ hu
  rw [sacksIterStageQ_eval M hγ, coord_upTo hsub hG (ZFSet.mem_insert _ _)] at h
  exact ⟨_, subset_genericExtension _ (IsFilter.one_mem (IsGeneric.toIsFilter
    (upTo_generic (ZFSet.mem_insert_of_mem _ hγ) subset_succ hu))), h⟩

/-- The coordinates of the generic filter read functions. -/
theorem reads_sacks_coord {Sh : ZFSet.{u}} (h : IsReading Sh) (hSh : Sh ∈ M.carrier)
    (hG : IsGeneric (sacksIterPoset M) G) :
    ∀ γ ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega, ∃ l ∈ ZFSet.omega,
      Reads Sh (coord G γ) n l ∧ ∀ l' ∈ ZFSet.omega, Reads Sh (coord G γ) n l' → l' = l :=
  fun _ hγ _ hn ↦
    let ⟨_, hV, hg⟩ := exists_generic_coord hG hγ
    reads_sacks h (hV hSh) hg hn

/-- **The filter at a coordinate can be moved to split a given infinite set.** -/
theorem canSplit_sacks (hπ : π ∈ M.carrier) (hπa : ∀ a b c : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat a) (zfNat b)) (zfNat.{u} c) ∈ π ↔ c = Nat.pair a b)
    (hG : IsGeneric (sacksIterPoset M) G) :
    CanSplit (sacksIterSpec M) rndBinSeqs (showsBlock π) G := by
  intro γ hγ X hX hinf
  have hκ := ZFSet.mem_insert (aleph2In M.carrier) (aleph2In M.carrier)
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2w := zfNat_mem_omega.{u} 2
  have hF := finSeqs_mem_of_mem hw
  have hγM := trans aleph2In_mem hγ
  obtain ⟨V, hMV, hgen⟩ := exists_generic_coord hG hγ
  -- The bits of the generic sequence.
  have hbit : ∀ j : ℕ, ∃ b ∈ zfNat 2, Reads showsValue (coord G γ) (zfNat j) b := by
    intro j
    obtain ⟨b, hb, ⟨T, hT, hTb⟩, -⟩ := reads_sacks isReading_showsValue showsValue_mem hgen
      (zfNat_mem_omega j)
    have hTs := mem_sacksP.mp (hgen.subset hT)
    obtain ⟨t, ht, -, hjt⟩ := exists_long_sacks hTs hTs.2.2.1 j
    obtain ⟨v, hv⟩ := mem_dom.mp hjt
    obtain ⟨_, -, htF⟩ := mem_finSeqs.mp (hTs.2.1 ht)
    have hv2 := (ZFSet.pair_mem_prod.mp (htF.1 hv)).2
    have hvw := isOrdinal_omega.isTransitive _ h2w hv2
    have := hTb t ht v hvw ((tr_showsValue (hTs.subset_finSeqs ht) (zfNat_mem_omega j) hvw).mpr hv)
    exact ⟨b, this ▸ hv2, T, hT, hTb⟩
  choose x hx2 hx using hbit
  have hxw (j : ℕ) : x j ∈ ZFSet.omega := isOrdinal_omega.isTransitive _ h2w (hx2 j)
  -- The sequence of the bits belongs to the last model.
  have he : ({ZFSet.pair ∅ γ} : ZFSet.{u}) ∈ M.carrier :=
    singleton_mem (pair_mem (empty_mem _) hγM)
  obtain ⟨ν, hν, hνn, hg⟩ := exists_colouring_name (hb := hκ) (W := {∅}) subsetsOf_sacks
    rndBinSeqs_mem showsValue_mem he ⟨fun z hz ↦ by
      obtain rfl := ZFSet.mem_singleton.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hγ⟩, fun a ha ↦ by
      obtain rfl := ZFSet.mem_singleton.mp ha
      exact ⟨γ, ZFSet.mem_singleton.mpr rfl, fun d hd ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hd)).2⟩⟩
  have hg := hg G hG ∅ γ (ZFSet.mem_singleton.mpr rfl)
  let W := M.extend _ hG
  have hgW : val G ν ∈ W.carrier := ⟨ν, hν, hνn, rfl⟩
  have hMW : M.carrier ⊆ W.carrier := subset_genericExtension _ hG.one_mem
  generalize val G ν = g at hg hgW
  have hgx (j : ℕ) {b : ZFSet.{u}} (hb : b ∈ ZFSet.omega) :
      ZFSet.pair ∅ (ZFSet.pair (zfNat j) b) ∈ g ↔ b = x j := by
    refine (hg _ (zfNat_mem_omega j) b hb).trans ⟨fun h ↦ ?_, fun h ↦ h ▸ hx j⟩
    obtain ⟨l, -, -, hu⟩ := reads_sacks isReading_showsValue showsValue_mem hgen
      (zfNat_mem_omega j)
    exact (hu b hb h).trans (hu _ (hxw j) (hx j)).symm
  -- The dense sets.
  let I := ZFSet.prod ZFSet.omega.{u} ZFSet.omega
  have hI : I ∈ M.carrier := prod_mem hw hw
  let D := ZFSet.pairSep (fun a s ↦ ∃ l ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, a = ZFSet.pair l m ∧
    ∃ n ∈ ZFSet.omega, m ∈ n ∧ l ∈ n ∧ n ∈ X ∧ (∀ i ∈ l, ∃ j ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair n i) j ∈ π ∧ ∃ b ∈ ZFSet.omega,
        ZFSet.pair ∅ (ZFSet.pair j b) ∈ g ∧ ZFSet.pair j b ∈ s) ∧ ∃ j ∈ ZFSet.omega,
      ZFSet.pair (ZFSet.pair n l) j ∈ π ∧ ∃ b ∈ ZFSet.omega, ∃ v ∈ zfNat 2,
        ZFSet.pair ∅ (ZFSet.pair j b) ∈ g ∧ v ≠ b ∧ ZFSet.pair j v ∈ s)
    I (finSeqs ZFSet.omega)
  have hD : D ∈ W.carrier := by
    have h1 := hMW hw
    have h2 := hMW hF
    have h3 := hMW hI
    have h4 := hMW hπ
    have h5 := empty_mem W.carrier
    have h6 := hMW (trans hw h2w)
    have hX : X ∈ W.carrier := hX
    unfold D
    generalize zfNat.{u} 2 = o at *
    exact pairSep_mem (by zfdef) h3 h2
  obtain ⟨c, hc, hcf, hcD⟩ := exists_ground_function (S := sacksIterSpec M)
    (sacksIterSpec_allProper M) isLimitOrdinal_aleph2In.2.2
    SplittingColumns.supplies_sacks_rowPreserving.stage hG (hMW hI)
    (isCountableIn_prod (hMW hw) (hMW hw) isCountableIn_omega isCountableIn_omega) hD
    fun a ha s hs ↦ by
      obtain ⟨l, hl, m, hm, rfl⟩ := ZFSet.mem_prod.mp ha
      obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨B, hB⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs)
      obtain ⟨n, hn, hmn, hnX⟩ := hinf _ (zfNat_mem_omega (max (max l m) B))
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      have hmn := zfNat_mem_iff.mp hmn
      have hv (j : ℕ) : ∃ v ∈ zfNat 2, v ≠ x j := by
        rcases mem_zfNat_two_iff.mp (hx2 j) with h | h <;> rw [h]
        exacts [⟨_, one_mem_zfNat_two, empty_ne_zfNat_one.symm⟩,
          ⟨_, empty_mem_zfNat_two, empty_ne_zfNat_one⟩]
      choose v hv2 hvx using hv
      let h (j : ℕ) : ZFSet.{u} := if j = Nat.pair n l then v j else x j
      have hh (j : ℕ) : h j ∈ ZFSet.omega := by
        unfold h
        split_ifs
        exacts [isOrdinal_omega.isTransitive _ h2w (hv2 j), hxw j]
      obtain ⟨N, hN⟩ := ((Set.finite_Iic l).image (Nat.pair n)).bddAbove
      obtain ⟨t, ht, hst, hth⟩ := exists_filling hs hh (N + 1)
      have hj {i : ℕ} (hi : i ≤ l) :
          ZFSet.pair (zfNat (Nat.pair n i)) (h (Nat.pair n i)) ∈ t := by
        refine hth _ (Nat.lt_succ_of_le (hN ⟨i, hi, rfl⟩)) fun h' ↦ ?_
        rw [hB] at h'
        have h1 := zfNat_mem_iff.mp h'
        have h2 := Nat.left_le_pair n i
        omega
      refine ⟨t, ht, ZFSet.mem_pairSep.mpr ⟨_, ha, t, ht, rfl, _, hl, _, hm, rfl, _, hn,
        zfNat_mem_iff.mpr (by omega), zfNat_mem_iff.mpr (by omega), hnX, fun i hi ↦ ?_, _,
        zfNat_mem_omega _, (hπa _ _ _).mpr rfl, _, hxw _, _, hv2 _, (hgx _ (hxw _)).mpr rfl,
        hvx _, ?_⟩, hst⟩
      · obtain ⟨i, hil, rfl⟩ := mem_zfNat_nat_iff.mp hi
        refine ⟨_, zfNat_mem_omega _, (hπa _ _ _).mpr rfl, _, hxw _, (hgx _ (hxw _)).mpr rfl, ?_⟩
        have h1 := hj hil.le
        have h2 : Nat.pair n i ≠ Nat.pair n l := fun h ↦ hil.ne (Nat.pair_eq_pair.mp h).2
        rwa [show h (Nat.pair n i) = x (Nat.pair n i) from ite_eq_right h2] at h1
      · have h1 := hj le_rfl
        rwa [show h (Nat.pair n l) = v (Nat.pair n l) from ite_eq_left rfl] at h1
  -- The involution.
  have hr := exchange_mem (V := M.carrier) hc
  have hl := exchange_levelwise (c := c)
  have hcu := (isFunction_of_isFunc hcf).2
  refine ⟨_, turns_mem (trans hw h2w) hr, turns_isInvolution hl, fun K hK ↦ ?_,
    fun l hlw m hm ↦ ?_⟩
  · rw [sacksIterStageQ_eval M hγ hK]
    exact sacks_symmetric hl (subset_genericExtension _ hK.one_mem hr)
  obtain ⟨s, -, hsD, hsc⟩ := hcD _ (ZFSet.pair_mem_prod.mpr ⟨hlw, hm⟩)
  obtain ⟨a, -, s', -, he, l', -, m', -, he', n, hn, hmn, hln, hnX, h1, h2⟩ :=
    ZFSet.mem_pairSep.mp hsD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨l, rfl⟩ := mem_omega_iff.mp hlw
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have h1 {i : ℕ} (hi : i < l) :
      ZFSet.pair (zfNat (Nat.pair n i)) (x (Nat.pair n i)) ∈ c := by
    obtain ⟨j, hj, hij, b, hb, hbg, h⟩ := h1 _ (zfNat_mem_iff.mpr hi)
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (hπa _ _ _).mp hij
    exact hsc ((hgx _ hb).mp hbg ▸ h)
  have h2 : ∃ v ∈ zfNat 2, v ≠ x (Nat.pair n l) ∧ ZFSet.pair (zfNat (Nat.pair n l)) v ∈ c := by
    obtain ⟨j, hj, hij, b, hb, v, hv, hbg, hvb, h⟩ := h2
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain rfl := (hπa _ _ _).mp hij
    exact ⟨v, hv, (hgx _ hb).mp hbg ▸ hvb, hsc h⟩
  have key : ∀ L : ℕ, ∃ T ∈ coord G γ, ∀ i < L, ∀ t ∈ T, ∀ b,
      ZFSet.pair (zfNat (Nat.pair n i)) b ∈ t → b = x (Nat.pair n i) := by
    intro L
    induction L with
    | zero => exact ⟨_, hgen.one_mem, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
    | succ L ih =>
      obtain ⟨T, hT, hTx⟩ := ih
      obtain ⟨T', hT', h'⟩ := hx (Nat.pair n L)
      obtain ⟨R, hR, h3, h4⟩ := hgen.directed hT hT'
      refine ⟨R, hR, fun i hi t ht b hb ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact hTx i hi t ((sacksPoset_le_iff.mp h3).2.2 ht) b hb
      · have htF := (mem_sacksP.mp (hgen.subset hR)).subset_finSeqs ht
        obtain ⟨_, -, htf⟩ := mem_finSeqs.mp htF
        have hbw := (ZFSet.pair_mem_prod.mp (htf.1 hb)).2
        exact h' t ((sacksPoset_le_iff.mp h4).2.2 ht) b hbw
          ((tr_showsValue htF (zfNat_mem_omega _) hbw).mpr hb)
  obtain ⟨T, hT, hTx⟩ := key (l + 1)
  refine ⟨_, hn, hmn, hnX, T, hT, fun t ht k hk hs ↦ ?_⟩
  obtain ⟨htF, htT⟩ := (mem_img_turns hl).mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨h3, h4⟩ := (tr_showsBlock hπa htF n k).mp hs
  have hturn {i : ℕ} {b : ZFSet.{u}} (hi : i ≤ l) (hb : b ∈ zfNat 2)
      (h : ZFSet.pair (zfNat (Nat.pair n i)) b ∈ t) :
      ZFSet.pair (zfNat (Nat.pair n i)) (zfNat 1) ∈ c ∧ b ≠ x (Nat.pair n i) ∨
        ¬ ZFSet.pair (zfNat (Nat.pair n i)) (zfNat 1) ∈ c ∧ b = x (Nat.pair n i) := by
    obtain ⟨b', hb'⟩ := hl.total _ (zfNat_mem_omega (Nat.pair n i)) b hb
    have h5 := hTx i (Nat.lt_succ_of_le hi) _ htT b' ((mem_turn hl htF).mpr ⟨b, h, hb'⟩)
    exact h5 ▸ (tr_exchange.mp hb').2.2.2
  have hln := zfNat_mem_iff.mp hln
  rcases lt_trichotomy k l with hkl | rfl | hkl
  · have h5 := (h4.resolve_left (by omega)).2
    rcases hturn hkl.le one_mem_zfNat_two h5 with ⟨h6, h7⟩ | ⟨h6, h7⟩
    · exact (h7 (hcu _ _ _ h6 (h1 hkl))).elim
    · exact (h6 (h7 ▸ h1 hkl)).elim
  · rfl
  · obtain ⟨v, hv, hvx, hvc⟩ := h2
    rcases hturn le_rfl empty_mem_zfNat_two (h3 l hkl) with ⟨h6, h7⟩ | ⟨h6, h7⟩
    · have h8 := (mem_zfNat_two_iff.mp (hx2 (Nat.pair n l))).resolve_left h7.symm
      exact (hvx ((hcu _ _ _ hvc h6).trans h8.symm)).elim
    · have h8 := (mem_zfNat_two_iff.mp hv).resolve_left (h7 ▸ hvx)
      exact (h6 (h8 ▸ hvc)).elim

/-- **The splitting diamond holds in the Sacks model.** -/
theorem splittingDiamondIn_sacks (hCH : CHIn M.carrier) (hG : IsGeneric (sacksIterPoset M) G) :
    SplittingDiamondIn (M.extend _ hG).carrier := by
  obtain ⟨π, hπ, hπa⟩ := CreatureQSet.exists_graph_of_primrec (V := M.carrier) Primrec₂.natPair
  exact splittingDiamondIn_iteration hG ProperIteration.allPic_sacks hCH invariant_sacks
    subsetsOf_sacks rndBinSeqs_mem isCountableIn_rndBinSeqs (showsBlock_mem hπ)
    (reads_sacks_coord (isReading_showsBlock hπa) (showsBlock_mem hπ) hG) (canSplit_sacks hπ hπa hG)

end TopologyByExample.Forcing.DiamondModels
