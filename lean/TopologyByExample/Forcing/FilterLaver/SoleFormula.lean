/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.StepFormula
public import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.Model.DependentChoice

/-!
# One formula for the forcings which fill families

At a stage of an iteration a bookkeeping function gives a name for a family of sets of natural
numbers. If the family is sequential, we use Laver forcing with the coideal of its positive sets.
Otherwise we use the coideal of all infinite sets, which belongs to the family with the set of all
natural numbers as its only member. The conditions are coded by subsets of the set of finite
sequences, and the order is given by one formula in all models.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FilterLaver.Iteration

open TransitiveModel Mathias ProperIteration CoidealTree CreatureTower

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J o c g v F G s t x : ZFSet.{u}}
  {ρ : ℕ → ZFSet.{u}}

/-- Below each infinite set of a decreasing sequence there is almost all of one infinite set. -/
private theorem exists_diagonal {A : ZFSet.{u}} (hA : A ∈ N)
    (hd : ∀ i ∈ ZFSet.omega, ∀ j ∈ i, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ A → ZFSet.pair j n ∈ A)
    (hi : ∀ i ∈ ZFSet.omega, ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ ZFSet.pair i n ∈ A) :
    ∃ B ∈ N, (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ n ∈ B) ∧
      ∀ i ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, k ∈ n → n ∈ B →
        ZFSet.pair i n ∈ A := by
  have hω := omega_mem (M := N)
  obtain ⟨f, hf, hff, -, hfs⟩ := exists_sequence_of_definable hω ZFSet.omega_zero
    (R := fun i x y ↦ x ∈ y ∧ ZFSet.pair i y ∈ A) (by zfdef) fun i hi' x hx ↦ hi i hi' x hx
  have hfi := isFunction_of_isFunc hff
  choose g hg using fun n : ℕ ↦ mem_omega_iff.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  have hgs (n : ℕ) : g n < g (n + 1) ∧ ZFSet.pair (zfNat n) (zfNat (g (n + 1))) ∈ A := by
    have h := hfs _ (zfNat_mem_omega n)
    rw [hg, show insert (zfNat n) (zfNat n) = zfNat (n + 1) from rfl, hg] at h
    exact ⟨zfNat_mem_iff.mp h.1, h.2⟩
  have hgm : StrictMono g := strictMono_nat_of_lt_succ fun n ↦ (hgs n).1
  have hgf (n : ℕ) : ZFSet.pair (zfNat n) (zfNat (g n)) ∈ f := by
    rw [← hg]
    exact pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n)
  have hgA {i m : ℕ} (h : i ≤ m) : ZFSet.pair (zfNat i) (zfNat (g (m + 1))) ∈ A := by
    rcases h.eq_or_lt with rfl | h
    · exact (hgs i).2
    · exact hd _ (zfNat_mem_omega m) _ (zfNat_mem_iff.mpr h) _ (zfNat_mem_omega _) (hgs m).2
  refine ⟨ZFSet.sep (fun y ↦ ∃ i ∈ ZFSet.omega, ZFSet.pair (insert i i) y ∈ f) ZFSet.omega,
    sep_mem_of_definable (by zfdef) hω, fun k hk ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨zfNat (g (k + 1)), zfNat_mem_omega _, zfNat_mem_iff.mpr (hgm.le_apply (x := k + 1)),
      ZFSet.mem_sep.mpr ⟨zfNat_mem_omega _, _, hk, hgf (k + 1)⟩⟩
  · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    refine ⟨_, zfNat_mem_omega (g (i + 1)), fun n _ hin hnB ↦ ?_⟩
    obtain ⟨-, m, hm, h⟩ := ZFSet.mem_sep.mp hnB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain rfl := hfi.2 _ _ _ h (hgf (m + 1))
    have h1 := hgm.lt_iff_lt.mp (zfNat_mem_iff.mp hin)
    exact hgA (by omega)

/-- The family with the set of all natural numbers as its only member is sequential. -/
theorem isSequentialIn_prod (ho : o.Nonempty) :
    IsSequentialIn N o (ZFSet.prod o ZFSet.omega) := by
  have hω := omega_mem (M := N)
  obtain ⟨a₀, ha₀⟩ := ho
  have hi {P : ZFSet.{u} → Prop} : PositiveOn o (ZFSet.prod o ZFSet.omega) P ↔
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ∈ n ∧ P n := by
    refine ⟨fun h k hk ↦ ?_, fun h a ha k hk ↦ ?_⟩
    · obtain ⟨n, hn, hkn, h, -⟩ := h a₀ ha₀ k hk
      exact ⟨n, hn, hkn, h⟩
    · obtain ⟨n, hn, hkn, h⟩ := h k hk
      exact ⟨n, hn, hkn, h, ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩⟩
  have hm {k n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hk : k ∈ n) {l : ZFSet.{u}} (hl : l ∈ k) :
      l ∈ n := (isOrdinal_omega.mem hn).isTransitive _ hk hl
  constructor
  · exact hi.mpr fun k hk ↦ ⟨_, ZFSet.omega_succ hk, ZFSet.mem_insert _ _, trivial⟩
  · intro A _ Y _ h
    rw [hi] at h
    rw [hi, hi]
    by_contra hno
    obtain ⟨h1, h2⟩ := not_or.mp hno
    push Not at h1 h2
    obtain ⟨k, hk, h1⟩ := h1
    obtain ⟨l, hl, h2⟩ := h2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp hl
    obtain ⟨n, hn, hkn, hnA⟩ := h _ (zfNat_mem_omega (max k l))
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    have h3 := zfNat_mem_iff.mp hkn
    by_cases hY : zfNat n ∈ Y
    · exact h1 _ hn (zfNat_mem_iff.mpr (by omega)) hnA hY
    · exact hY (h2 _ hn (zfNat_mem_iff.mpr (by omega)) hnA)
  · intro A hA hd h
    obtain ⟨B, hB, hBi, h⟩ := exists_diagonal hA hd fun i hi' ↦ hi.mp (h i hi')
    exact ⟨B, hB, hi.mpr hBi, h⟩
  · intro B hB h
    rw [hi] at h
    refine ⟨ZFSet.prod ZFSet.omega B, prod_mem hω hB, fun i hi' ↦ ⟨fun n _ hn ↦
      (ZFSet.pair_mem_prod.mp hn).2, fun k hk ↦ ?_⟩, fun C _ _ hC ↦ hi.mpr fun k hk ↦ ?_⟩
    · obtain ⟨n, hn, hkn, hnB⟩ := h k hk
      exact ⟨n, hn, hkn, ZFSet.pair_mem_prod.mpr ⟨hi', hnB⟩⟩
    · obtain ⟨n, hn, hkn, hnC, -⟩ := hC ∅ ZFSet.omega_zero k hk
      exact ⟨n, hn, hkn, hnC⟩

open Classical in
/-- The family `v` if it is sequential, and otherwise the family with the set of all natural numbers
as its only member. -/
def soleFam (N : Set ZFSet.{u}) (o v : ZFSet.{u}) : ZFSet.{u} :=
  if IsSequentialIn N o v then v else ZFSet.prod o ZFSet.omega

omit [TransitiveModel N] in
/-- A sequential family is not changed. -/
theorem soleFam_pos (h : IsSequentialIn N o v) : soleFam N o v = v := ite_eq_left h

/-- The family is sequential. -/
theorem isSequentialIn_soleFam (hne : o.Nonempty) : IsSequentialIn N o (soleFam N o v) := by
  unfold soleFam
  split
  exacts [‹_›, isSequentialIn_prod hne]

/-- The family belongs to the model. -/
theorem soleFam_mem (ho : o ∈ N) (hv : v ∈ N) : soleFam N o v ∈ N := by
  unfold soleFam
  split
  exacts [hv, prod_mem ho omega_mem]

/-- The coideal of the positive sets of the family. -/
theorem coideal_soleFam (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N) :
    Coideal N (positives N o (soleFam N o v)) :=
  coideal_positives (isSequentialIn_soleFam hne) ho (soleFam_mem ho hv) hne

/-- The coideal of positive sets is used at each finite sequence. -/
theorem family_soleFam (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N) :
    Family N (mixed N (positives N o (soleFam N o v)) (positives N o (soleFam N o v))) :=
  family_mixed (coideal_soleFam ho hne hv) (coideal_soleFam ho hne hv)

/-- The sections of the family of coideals. -/
theorem sec_soleFam (ho : o ∈ N) (hne : o.Nonempty) (hv : v ∈ N) (ht : t ∈ finSeqs ZFSet.omega) :
    sectionOf (mixed N (positives N o (soleFam N o v)) (positives N o (soleFam N o v))) t =
      positives N o (soleFam N o v) := by
  have h := coideal_soleFam ho hne hv
  by_cases he : dom t ∈ evens ZFSet.omega
  exacts [sec_mixed_even h h ht he, sec_mixed_odd h h ht he]

/-- Laver forcing with the coideal of the positive sets of the family. -/
def solePoset (N : Set ZFSet.{u}) [TransitiveModel N] (hJ : J ∈ N) (hJc : IsCoding J) (ho : o ∈ N)
    (hne : o.Nonempty) (hv : v ∈ N) : ForcingPoset N :=
  codedPoset (family_soleFam ho hne hv) hJ hJc

/-- The formula for the sets of permitted terms. -/
def SoleBodyOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (v F : ZFSet.{u}) : Prop :=
  F ⊆ ρ 12 ∧ ∀ t ∈ ρ 2, ∃ Y ∈ W, Y ⊆ ρ 7 ∧ (∀ k ∈ ρ 7, k ∈ Y → ZFSet.pair t k ∈ F) ∧
    (∀ k ∈ ρ 7, ZFSet.pair t k ∈ F → k ∈ Y) ∧ FamPosOn ρ v Y

/-- The formula for the order on codes. -/
def SoleLeOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) (v : ZFSet.{u}) : Prop :=
  ∃ t ∈ ρ 2, ∃ G ∈ W, ∃ s ∈ ρ 2, ∃ F ∈ W, SoleBodyOn W ρ v G ∧ SoleBodyOn W ρ v F ∧
    CodeOn W ρ t G (ρ 0) ∧ CodeOn W ρ s F (ρ 1) ∧ StrongerOn ρ t G s F

/-- The formula for the order of the forcing of a stage. -/
def SoleOn (W : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ v ∈ W, (v ⊆ ρ 13 ∧ (∀ z ∈ ρ 13, z ∈ v → ∃ p ∈ ρ 10, ZFSet.pair p z ∈ ρ 9) ∧
    ∀ z ∈ ρ 13, (∃ p ∈ ρ 10, ZFSet.pair p z ∈ ρ 9) → z ∈ v) ∧
      ∃ w ∈ W, (SeqOn W (ρ 7) (ρ 5) v ∧ w = v ∨ ¬ SeqOn W (ρ 7) (ρ 5) v ∧ w = ρ 13) ∧
        SoleLeOn W ρ w

open CanjarIteration in
/-- Show that a predicate is given by a formula. -/
local macro "pure_sole" : tactic => `(tactic| repeat' first
    | with_reducible exact (PureDelta0.isSnoc _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.isPair _ _ _).toPureFormula
    | with_reducible exact pure_seqOn _ _ _
    | with_reducible refine pure_bex _ ?_
    | with_reducible refine pure_ball _ ?_
    | with_reducible refine pure_ex ?_
    | with_reducible refine pure_all ?_
    | with_reducible refine PureFormula.and ?_ ?_
    | with_reducible refine PureFormula.or ?_ ?_
    | with_reducible refine PureFormula.not ?_
    | with_reducible refine PureFormula.imp ?_ ?_
    | with_reducible exact (PureDelta0.pair_mem _ _ _).toPureFormula
    | with_reducible exact (PureDelta0.subset _ _).toPureFormula
    | with_reducible exact (PureDelta0.isEmpty _).toPureFormula
    | with_reducible exact (PureDelta0.eq _ _).toPureFormula
    | with_reducible exact (PureDelta0.mem _ _).toPureFormula)

/-- The order is given by a formula. -/
theorem pure_soleOn : PureFormula (SoleOn.{u}) := by
  unfold SoleOn SoleLeOn StrongerOn CodeOn SoleBodyOn FamPosOn
  pure_sole

private theorem soleBodyOn_iff (h2 : ρ 2 = finSeqs ZFSet.omega) (h5 : ρ 5 = o)
    (h7 : ρ 7 = ZFSet.omega) (h12 : ρ 12 = full) (h1 : Coideal N (positives N o v)) (hF : F ∈ N) :
    SoleBodyOn N ρ v F ↔ Body N (mixed N (positives N o v) (positives N o v)) F := by
  unfold SoleBodyOn FamPosOn
  rw [h2, h5, h7, h12]
  have hsub (hF' : F ⊆ full) (t : ZFSet.{u}) : sectionOf F t ⊆ ZFSet.omega := fun k hk ↦
    (ZFSet.pair_mem_prod.mp (hF' (mem_sectionOf.mp hk))).2
  have hsec {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega) :
      sectionOf F t ∈ sectionOf (mixed N (positives N o v) (positives N o v)) t ↔ sectionOf F t ∈
      positives N o v :=
    (mem_sec_mixed h1 h1 ht).trans ⟨fun h ↦ (em _).elim h.1 h.2, fun h ↦ ⟨fun _ ↦ h, fun _ ↦ h⟩⟩
  constructor
  · rintro ⟨h, h'⟩
    refine ⟨hF, h, fun t ht ↦ (hsec ht).mpr ?_⟩
    obtain ⟨Y, hY, hYo, h3, h4, h5⟩ := h' t ht
    obtain rfl : Y = sectionOf F t :=
      ZFSet.ext fun k ↦ ⟨fun hk ↦ mem_sectionOf.mpr (h3 k (hYo hk) hk),
      fun hk ↦ h4 k (hsub h t hk) (mem_sectionOf.mp hk)⟩
    exact mem_positives.mpr ⟨hY, hYo, h5⟩
  · intro h
    exact ⟨h.sub, fun t ht ↦ ⟨sectionOf F t, sectionOf_mem hF (seq_mem ht), hsub h.sub t,
      fun k _ hk ↦ mem_sectionOf.mp hk, fun k _ hk ↦ mem_sectionOf.mpr hk,
        (mem_positives.mp ((hsec ht).mp (h.part t ht))).2.2⟩⟩

private theorem soleOn_iff (hJ : J ∈ N) (hJc : IsCoding J) (ho : o ∈ N) (hne : o.Nonempty)
    (hc : c ∈ N) (hg : g ∈ N) (h2 : ρ 2 = finSeqs ZFSet.omega)
    (h5 : ρ 5 = o) (h6 : ρ 6 = J) (h7 : ρ 7 = ZFSet.omega) (h9 : ρ 9 = c) (h10 : ρ 10 = g)
    (h11 : ρ 11 = code ∅ ZFSet.omega) (h12 : ρ 12 = full)
    (h13 : ρ 13 = ZFSet.prod o ZFSet.omega) :
    SoleOn N ρ ↔ (solePoset N hJ hJc ho hne (famOf_mem ho hc hg)).Le (ρ 0) (ρ 1) := by
  have hv := famOf_mem ho hc hg
  have hst : SoleOn N ρ ↔ SoleLeOn N ρ (soleFam N o (famOf o c g)) := by
    unfold SoleOn soleFam
    rw [h9, h10, h13, h7, h5]
    simp only [seqOn_iff]
    constructor
    · rintro ⟨v, -, ⟨hv1, hv2, hv3⟩, w, -, hw, h⟩
      obtain rfl : v = famOf o c g := ZFSet.ext fun z ↦
        ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hv1 hz, hv2 z (hv1 hz) hz⟩, fun hz ↦
          hv3 z (ZFSet.mem_sep.mp hz).1 (ZFSet.mem_sep.mp hz).2⟩
      rcases hw with ⟨hs, rfl⟩ | ⟨hs, rfl⟩
      exacts [(ite_eq_left hs).symm ▸ h, (ite_eq_right hs).symm ▸ h]
    · intro h
      refine ⟨_, hv, ⟨ZFSet.sep_subset, fun z _ h ↦ (ZFSet.mem_sep.mp h).2, fun z hz h ↦
        ZFSet.mem_sep.mpr ⟨hz, h⟩⟩, _, soleFam_mem ho hv, ?_, h⟩
      by_cases hs : IsSequentialIn N o (famOf o c g)
      exacts [.inl ⟨hs, ite_eq_left hs⟩, .inr ⟨hs, ite_eq_right hs⟩]
  rw [hst, solePoset, codedPoset_le]
  have hb {F} (hF : F ∈ N) := soleBodyOn_iff h2 h5 h7 h12 (coideal_soleFam ho hne hv) hF
  have hcd {s F x} (hs : s ∈ N) (hF : F ∈ N) := codeOn_iff (x := x) h2 h6 h11 h12 hs hF
  have hle {s t F G C} {hC : Family N C} (hs : s ∈ finSeqs ZFSet.omega) (hF : Body N C F)
      (ht : t ∈ finSeqs ZFSet.omega) (hG : Body N C G) :
      (poset hC).Le (ZFSet.pair t G) (ZFSet.pair s F) ↔ Reach s F t ∧ Thin t G F := by
    refine ⟨fun h ↦ ?_, fun h ↦ hF.le hC hs hG ht h.1 h.2⟩
    obtain ⟨_, -, _, -, he, h⟩ := of_le hC h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  unfold SoleLeOn
  rw [h2]
  constructor
  · rintro ⟨t, ht, G, hG, s, hs, F, hF, h1, h3, h4, h5, h6⟩
    have h1 := (hb hG).mp h1
    have h3 := (hb hF).mp h3
    exact ⟨_, _, ⟨t, ht, G, h1, rfl, (hcd (seq_mem ht) hG).mp h4⟩,
      ⟨s, hs, F, h3, rfl, (hcd (seq_mem hs) hF).mp h5⟩, (hle hs h3 ht h1).mpr
        ((strongerOn_iff h2 h7 h1.sub).mp h6)⟩
  · rintro ⟨_, _, ⟨t, ht, G, h1, rfl, h4⟩, ⟨s, hs, F, h3, rfl, h5⟩, h6⟩
    exact ⟨t, ht, G, h1.mem, s, hs, F, h3.mem, (hb h1.mem).mpr h1, (hb h3.mem).mpr h3,
      (hcd (seq_mem ht) h1.mem).mpr h4, (hcd (seq_mem hs) h3.mem).mpr h5,
        (strongerOn_iff h2 h7 h1.sub).mpr ((hle hs h3 ht h1).mp h6)⟩

/-- The forcings of the stages, as posets given by a formula. -/
def soleData (M : Set ZFSet.{u}) [TransitiveModel M] (ho : o ∈ M) (hne : o.Nonempty) (hJ : J ∈ M)
    (hJc : IsCoding J) : Iterand.Described M where
  form := SoleOn
  par := fillConsts ∅ o J
  X := finSeqs ZFSet.omega
  one := code ∅ ZFSet.omega
  pure := pure_soleOn
  par_mem := fillConsts_mem (empty_mem _) ho hJ
  X_mem := finSeqs_mem_of_mem omega_mem
  one_mem := code_mem (empty_mem _) omega_mem
  one_subset := ZFSet.sep_subset
  poset := fun N _ hN _ _ hc hg ↦ solePoset N (hN hJ) hJc (hN ho) hne (famOf_mem (hN ho) hc hg)
  poset_one := fun _ _ _ _ _ _ _ ↦ rfl
  poset_subset := fun _ _ hN _ _ _ _ ↦ codedPoset_subset _ (hN hJ) hJc
  form_iff := fun N _ hN c g hc hg σ _ τ _ ↦ by
    exact soleOn_iff (ρ := Iterand.assign (fillConsts ∅ o J) c g σ τ) (hN hJ) hJc (hN ho) hne
      hc hg rfl rfl rfl rfl rfl rfl rfl rfl rfl

end TopologyByExample.Forcing.FilterLaver.Iteration
