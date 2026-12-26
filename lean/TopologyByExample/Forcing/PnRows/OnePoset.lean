/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.TwoStep
import TopologyByExample.Forcing.Examples.SuslinNSVModel
import TopologyByExample.Forcing.Iteration.NamedPoset
import TopologyByExample.Forcing.Iteration.ValuationGraph
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.ProperTreeAxiom.NamedPoset

/-!
# Two generic extensions are one

A generic extension of a generic extension of `M` is a generic extension of `M`. The second poset
has a name which is forced to be a poset. A generic filter `H` of the first poset and a generic
filter `H'` of the second one give the filter of all pairs `(p, τ)` in the two-step iteration with
`p ∈ H` such that the value of `τ` belongs to `H'`. This filter is generic.

* `exists_forcedPosetData`: each poset of the extension is the value of a name for a poset.
* `extend_twoStep_eq`: the extension by the iteration is the extension by the two steps.
* `exists_extend_eq`: two extensions are one.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : CTM.{u}} {P : ForcingPoset M.carrier}

/-- The relation of a poset is definable. -/
private theorem definable_order (P : ForcingPoset M.carrier) :
    Definable2 M.carrier fun p q ↦ P.Le p q := by
  have := P.le_mem
  unfold ForcingPoset.Le
  zfdef

section Names

variable {A L o : ZFSet.{u}}

/-- Two names are mixed according to whether other names give a poset. -/
private theorem exists_mixed (hA : A ∈ M.carrier) (hL : L ∈ M.carrier) (ho : o ∈ M.carrier)
    (hAn : IsName P.P A) (hLn : IsName P.P L) (hon : IsName P.P o) {σ a : ZFSet.{u}}
    (hσ : σ ∈ M.carrier) (hσn : IsName P.P σ) (ha : a ∈ M.carrier) :
    ∃ τ ∈ M.carrier, IsName P.P τ ∧ ∀ G, IsGeneric P G →
      (IsRawForcingPoset (val G A) (val G L) (val G o) → val G τ = val G σ) ∧
        (¬ IsRawForcingPoset (val G A) (val G L) (val G o) → val G τ = a) := by
  have h0 := empty_mem M.carrier
  have hP := P.P_mem
  have hle := definable_order P
  obtain ⟨E, hE, h1, h2⟩ := exists_forcing_relation M P (Z := {∅}) (names := [A, L, o])
    (consts := []) (T := fun _ ρ ↦ IsRawForcingPoset (ρ 2) (ρ 3) (ρ 4))
    (pureDelta0_isRawForcingPoset 2 3 4).toPureFormula (singleton_mem h0) (by
      simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
      exact ⟨⟨hA, hAn⟩, ⟨hL, hLn⟩, ho, hon⟩) (by simp)
  have h1 (p) : ZFSet.pair p ∅ ∈ E ↔ p ∈ P.P ∧ ∀ G, IsGeneric P G → p ∈ G →
      IsRawForcingPoset (val G A) (val G L) (val G o) :=
    (h1 p ∅).trans ⟨fun h ↦ ⟨h.1, fun G hG hp ↦ h.2.2 G hG hp⟩, fun h ↦
      ⟨h.1, ZFSet.mem_singleton.mpr rfl, fun G hG hp ↦ h.2 G hG hp⟩⟩
  have h2 (G) (hG : IsGeneric P G) : IsRawForcingPoset (val G A) (val G L) (val G o) ↔
      ∃ p ∈ G, ZFSet.pair p ∅ ∈ E := h2 G hG ∅ (ZFSet.mem_singleton.mpr rfl)
  have hcM := check_mem P.one_mem ha
  let c := check P.one a
  obtain ⟨C, τ, hC, hCa, hCs, hCp, hτ, hτn⟩ := mixName_exists M P P.one_mem_P
    (B := {σ, c}) (insert_mem hσ (singleton_mem hcM)) (fun s hs ↦ by
      rcases ZFSet.mem_pair.mp hs with rfl | rfl
      exacts [hσn, isName_check P.one_mem_P _])
    (Φ := fun r s ↦ (ZFSet.pair r ∅ ∈ E ∧ s = σ) ∨
      ((∀ r' ∈ P.P, P.Le r' r → ZFSet.pair r' ∅ ∉ E) ∧ s = c)) (by zfdef [hle]) fun r hr _ ↦ by
        by_cases h : ∃ r' ∈ P.P, P.Le r' r ∧ ZFSet.pair r' ∅ ∈ E
        · obtain ⟨r', hr', h, h'⟩ := h
          exact ⟨r', hr', h, σ, ZFSet.mem_pair.mpr (.inl rfl), .inl ⟨h', rfl⟩⟩
        · push Not at h
          exact ⟨r, hr, P.le_refl r hr, c, ZFSet.mem_pair.mpr (.inr rfl), .inr ⟨h, rfl⟩⟩
  refine ⟨τ, hτ, hτn, fun G hG ↦ ?_⟩
  obtain ⟨q, hq, ⟨b, hb, hqb⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ b ∈ C, P.Le q b) (by zfdef [hle]) fun r hr hr1 ↦ by
      obtain ⟨b, hb, w, hw, hwr, hwb⟩ := hCp r hr1
      exact ⟨w, hw, hwr, b, hb, hwb⟩
  have hbG := hG.upward hq hqb.mem_right hqb
  obtain ⟨-, s, hs, hΦ, he⟩ := hCs b hb
  have hv {s} (hs : s ∈ M.carrier) (hsn : IsName P.P s) (he : ForcesEq P b τ s) :
      val G τ = val G s := (truth_eq hG hτ hs hτn hsn).mpr ⟨b, hbG, he⟩
  rcases hΦ with ⟨hbE, rfl⟩ | ⟨hbE, rfl⟩
  · exact ⟨fun _ ↦ hv hσ hσn he, fun h ↦ (h (((h1 b).mp hbE).2 G hG hbG)).elim⟩
  · refine ⟨fun h ↦ ?_, fun _ ↦ (hv hcM (isName_check P.one_mem_P _) he).trans
      (val_check hG.one_mem _)⟩
    obtain ⟨p, hp, hpE⟩ := (h2 G hG).mp h
    obtain ⟨r, hr, hrp, hrb⟩ := hG.directed hp hbG
    exact (hbE r hrp.mem_left hrb ((h1 r).mpr ⟨hrp.mem_left, fun K hK hrK ↦
      ((h1 p).mp hpE).2 K hK (hK.upward hrK hrp.mem_right hrp)⟩)).elim

/-- The poset with one element. -/
private theorem raw_trivial :
    IsRawForcingPoset ({∅} : ZFSet.{u}) {ZFSet.pair ∅ ∅} ∅ := by
  have hm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ ({ZFSet.pair ∅ ∅} : ZFSet.{u}) ↔ x = ∅ ∧ y = ∅ :=
    ZFSet.mem_singleton.trans ZFSet.pair_inj
  refine ⟨ZFSet.mem_singleton.mpr rfl, fun z hz ↦ ?_, fun p hp ↦ ?_, fun p _ q _ r _ h h' ↦ ?_,
    fun p hp ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.mem_singleton.mpr rfl⟩
  · exact hm.mpr ⟨ZFSet.mem_singleton.mp hp, ZFSet.mem_singleton.mp hp⟩
  · exact hm.mpr ⟨(hm.mp h).1, (hm.mp h').2⟩
  · exact hm.mpr ⟨ZFSet.mem_singleton.mp hp, rfl⟩

end Names

/-- **Names for posets.** Each poset of a generic extension is the value of a name which is forced
to be a poset. -/
theorem exists_forcedPosetData {H : Set ZFSet.{u}} (hH : IsGeneric P H)
    (Q : ForcingPoset (M.extend P hH).carrier) :
    ∃ Qd : ForcedPosetData M P, Qd.eval hH = Q := by
  obtain ⟨A, hA, hAn, hAv⟩ := Q.P_mem
  obtain ⟨L, hL, hLn, hLv⟩ := Q.le_mem
  obtain ⟨o, ho, hon, hov⟩ := Q.one_mem
  have h0 := empty_mem M.carrier
  have hm {σ a} := exists_mixed (σ := σ) (a := a) hA hL ho hAn hLn hon
  obtain ⟨A', hA', hAn', hAv'⟩ := hm hA hAn (singleton_mem h0)
  obtain ⟨L', hL', hLn', hLv'⟩ := hm hL hLn (singleton_mem (pair_mem h0 h0))
  obtain ⟨o', ho', hon', hov'⟩ := hm ho hon h0
  obtain ⟨Qd, h1, h2, h3, -⟩ := ForcedPosetData.exists_of_names
    hA' hL' ho' hAn' hLn' hon' fun G hG ↦ by
    by_cases h : IsRawForcingPoset (val G A) (val G L) (val G o)
    · rwa [(hAv' G hG).1 h, (hLv' G hG).1 h, (hov' G hG).1 h]
    · rw [(hAv' G hG).2 h, (hLv' G hG).2 h, (hov' G hG).2 h]
      exact raw_trivial
  have hraw : IsRawForcingPoset (val H A) (val H L) (val H o) := by
    rw [hAv, hLv, hov]
    exact ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h h' ↦ Q.le_trans h h', Q.le_one⟩
  refine ⟨Qd, forcingPoset_ext ?_ ?_ ?_⟩
  · rw [Qd.eval_P, h1, (hAv' H hH).1 hraw, hAv]
  · rw [Qd.eval_le, h2, (hLv' H hH).1 hraw, hLv]
  · rw [Qd.eval_one, h3, (hov' H hH).1 hraw, hov]

variable {Q : ForcedPosetData M P}

/-- The extension by a two-step iteration is the extension by the two steps. -/
theorem extend_twoStep_eq {G : Set ZFSet.{u}} (hG : IsGeneric (twoStepPoset M P Q) G)
    (h₁ : IsGeneric P (fstFilter P Q G)) (h₂ : IsGeneric (Q.eval h₁) (sndFilter P Q G)) :
    ((M.extend P h₁).extend _ h₂).carrier = (M.extend _ hG).carrier := by
  refine subset_antisymm ?_ (extend_twoStep_subset hG h₁ h₂)
  have hs : (M.extend P h₁).carrier ⊆ (M.extend _ hG).carrier :=
    (twoStepFstEmbedding M P Q).genericExtension_subset G
  have hs₀ : M.carrier ⊆ (M.extend P h₁).carrier := subset_genericExtension P h₁.one_mem
  have hg₁ : genericSet P (fstFilter P Q G) ∈ (M.extend _ hG).carrier :=
    hs (genericSet_mem_genericExtension P h₁.toIsFilter)
  have hg : genericSet (twoStepPoset M P Q) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hB := hs (hs₀ Q.B_mem)
  obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := (M.extend _ hG).carrier) hg₁
    (fun p ↦ mem_genericSet h₁.subset) hB
  refine genericExtension_subset_of_mem _ h₂.subset hs ?_
  refine CSIter.genericSet_mem h₂ (hs (Q.eval h₁).P_mem)
    (Q := fun y ↦ ∃ p ∈ genericSet P (fstFilter P Q G), ∃ τ ∈ Q.B,
      ZFSet.pair p τ ∈ genericSet (twoStepPoset M P Q) G ∧ ZFSet.pair τ y ∈ E)
    (by zfdef) fun y _ ↦ ?_
  constructor
  · rintro ⟨p, hp, τ, hτ, rfl⟩
    have hτB := (mem_twoStepP.mp (hG.subset hτ)).2.1
    exact ⟨p, (mem_genericSet h₁.subset).mpr hp, τ, hτB, (mem_genericSet hG.subset).mpr hτ,
      (hEv τ hτB _).mpr rfl⟩
  · rintro ⟨p, hp, τ, hτB, hτ, hy⟩
    exact ⟨p, (mem_genericSet h₁.subset).mp hp, τ, (mem_genericSet hG.subset).mp hτ,
      ((hEv τ hτB _).mp hy).symm⟩

section Filter

variable {H H' : Set ZFSet.{u}} (hH : IsGeneric P H) (hH' : IsGeneric (Q.eval hH) H')

/-- The pairs whose parts belong to two filters. -/
private def joined (P : ForcingPoset M.carrier) (Q : ForcedPosetData M P) (H H' : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  {x | x ∈ twoStepP M P Q ∧ ∃ p ∈ H, ∃ τ, x = ZFSet.pair p τ ∧ val H τ ∈ H'}

private theorem mem_joined {p τ : ZFSet.{u}} : ZFSet.pair p τ ∈ joined P Q H H' ↔
    ZFSet.pair p τ ∈ twoStepP M P Q ∧ p ∈ H ∧ val H τ ∈ H' := by
  refine and_congr_right fun _ ↦ ⟨?_, fun ⟨h, h'⟩ ↦ ⟨p, h, τ, rfl, h'⟩⟩
  rintro ⟨p, hp, τ, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨hp, h⟩

include hH in
/-- The order of the values of names. -/
private theorem le_iff {τ σ : ZFSet.{u}} (hτ : τ ∈ Q.B) (hσ : σ ∈ Q.B) :
    (Q.eval hH).Le (val H τ) (val H σ) ↔
      ∃ p ∈ H, ForcesMem P p (opairName P.one τ σ) Q.qLe := by
  have hm {τ} (h : τ ∈ Q.B) := trans Q.B_mem h
  refine Iff.trans ?_ (truth_mem hH (opairName_mem P.one_mem (hm hτ) (hm hσ)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (Q.B_names τ hτ) (Q.B_names σ hσ)) Q.Q_le_name)
  rw [val_opairName hH.one_mem, ← Q.eval_le hH]
  exact Iff.rfl

/-- Forcing passes to stronger conditions. -/
private theorem forcesMem_mono {p q σ τ : ZFSet.{u}} (hσ : σ ∈ M.carrier) (hτ : τ ∈ M.carrier)
    (hσn : IsName P.P σ) (hτn : IsName P.P τ) (h : ForcesMem P p σ τ) (hq : P.Le q p) :
    ForcesMem P q σ τ :=
  (forcesMem_iff_forall_generic M P hq.mem_left hσ hτ hσn hτn).mpr fun K hK hqK ↦
    (forcesMem_iff_forall_generic M P hq.mem_right hσ hτ hσn hτn).mp h K hK
      (hK.upward hqK hq.mem_right hq)

include hH in
/-- Each condition of the second poset has a name with a condition in the first filter. -/
private theorem exists_name_pair {y : ZFSet.{u}} (hy : y ∈ (Q.eval hH).P) :
    ∃ p ∈ H, ∃ τ, ZFSet.pair p τ ∈ twoStepP M P Q ∧ val H τ = y := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := trans (Q.eval hH).P_mem hy
  rw [Q.eval_P hH] at hy
  obtain ⟨p, hp, hf⟩ := (truth_mem hH hσ Q.Q_P_mem hσn Q.Q_P_name).mp hy
  obtain ⟨τ, hτ, he⟩ := Q.B_full p (hH.subset hp) σ hσ hσn hf
  have hv := (truth_eq hH (trans Q.B_mem hτ) hσ (Q.B_names τ hτ) hσn).mpr ⟨p, hp, he⟩
  refine ⟨p, hp, τ, mem_twoStepP.mpr ⟨hH.subset hp, hτ, ?_⟩, hv⟩
  refine (forcesMem_iff_forall_generic M P (hH.subset hp) (trans Q.B_mem hτ) Q.Q_P_mem
    (Q.B_names τ hτ) Q.Q_P_name).mpr fun K hK hpK ↦ ?_
  rw [(truth_eq hK (trans Q.B_mem hτ) hσ (Q.B_names τ hτ) hσn).mpr ⟨p, hpK, he⟩]
  exact (truth_mem hK hσ Q.Q_P_mem hσn Q.Q_P_name).mpr ⟨p, hpK, hf⟩

/-- A pair stays in the iteration when its first part becomes stronger. -/
private theorem pair_strengthen {p q τ : ZFSet.{u}} (h : ZFSet.pair p τ ∈ twoStepP M P Q)
    (hq : P.Le q p) : (twoStepPoset M P Q).Le (ZFSet.pair q τ) (ZFSet.pair p τ) := by
  obtain ⟨hp, hτ, hf⟩ := mem_twoStepP.mp h
  have hτM := trans Q.B_mem hτ
  have hτn := Q.B_names τ hτ
  refine twoStepPoset_le_iff.mpr ⟨mem_twoStepP.mpr ⟨hq.mem_left, hτ,
    forcesMem_mono hτM Q.Q_P_mem hτn Q.Q_P_name hf hq⟩, h, hq, ?_⟩
  refine (forcesMem_iff_forall_generic M P hq.mem_left (opairName_mem P.one_mem hτM hτM)
    Q.Q_le_mem (isName_opairName P.one_mem_P hτn hτn) Q.Q_le_name).mpr fun K hK hqK ↦ ?_
  rw [val_opairName hK.one_mem, ← Q.eval_le hK]
  refine (Q.eval hK).le_refl _ ?_
  rw [Q.eval_P hK]
  exact (truth_mem hK hτM Q.Q_P_mem hτn Q.Q_P_name).mpr ⟨p, hK.upward hqK hp hq, hf⟩

include hH' in
/-- The pairs form a filter. -/
private theorem isFilter_joined : IsFilter (twoStepPoset M P Q) (joined P Q H H') where
  subset _ hx := hx.1
  one_mem := mem_joined.mpr ⟨(twoStepPoset M P Q).one_mem_P, hH.one_mem, by
    rw [← Q.eval_one hH]
    exact hH'.one_mem⟩
  upward x y hx hy hxy := by
    obtain ⟨hxP, p, hp, τ, rfl, hτ⟩ := hx
    obtain ⟨q, -, σ, -, rfl⟩ := ZFSet.mem_prod.mp
      (ZFSet.sep_subset (show y ∈ twoStepP M P Q from hy))
    obtain ⟨-, -, h1, h2⟩ := twoStepPoset_le_iff.mp hxy
    have hτB := (mem_twoStepP.mp hxP).2.1
    have hσB := (mem_twoStepP.mp hy).2.1
    have hle := (le_iff hH hτB hσB).mpr ⟨p, hp, h2⟩
    exact mem_joined.mpr ⟨hy, hH.upward hp h1.mem_right h1, hH'.upward hτ hle.mem_right hle⟩
  directed x y hx hy := by
    obtain ⟨hxP, p, hp, τ, rfl, hτ⟩ := hx
    obtain ⟨hyP, q, hq, σ, rfl, hσ⟩ := hy
    have hτB := (mem_twoStepP.mp hxP).2.1
    have hσB := (mem_twoStepP.mp hyP).2.1
    obtain ⟨z, hz, hzτ, hzσ⟩ := hH'.directed hτ hσ
    obtain ⟨r, hr, ρ, hρ, rfl⟩ := exists_name_pair hH (hH'.subset hz)
    have hρB := (mem_twoStepP.mp hρ).2.1
    obtain ⟨s, hs, hsf⟩ := (le_iff hH hρB hτB).mp hzτ
    obtain ⟨t, ht, htf⟩ := (le_iff hH hρB hσB).mp hzσ
    obtain ⟨a, ha, hap, haq⟩ := hH.directed hp hq
    obtain ⟨b, hb, hbs, hbt⟩ := hH.directed hs ht
    obtain ⟨c, hc, hca, hcb⟩ := hH.directed ha hb
    obtain ⟨d, hd, hdc, hdr⟩ := hH.directed hc hr
    have hdρ := (twoStepPoset_le_iff.mp (pair_strengthen hρ hdr)).1
    have hm {τ} (h : τ ∈ Q.B) := trans Q.B_mem h
    refine ⟨_, mem_joined.mpr ⟨hdρ, hd, hz⟩, twoStepPoset_le_iff.mpr ⟨hdρ, hxP,
      hdc.trans (hca.trans hap), ?_⟩, twoStepPoset_le_iff.mpr ⟨hdρ, hyP,
        hdc.trans (hca.trans haq), ?_⟩⟩
    · exact forcesMem_mono (opairName_mem P.one_mem (hm hρB) (hm hτB)) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names _ hρB) (Q.B_names _ hτB)) Q.Q_le_name hsf
          (hdc.trans (hcb.trans hbs))
    · exact forcesMem_mono (opairName_mem P.one_mem (hm hρB) (hm hσB)) Q.Q_le_mem
        (isName_opairName P.one_mem_P (Q.B_names _ hρB) (Q.B_names _ hσB)) Q.Q_le_name htf
          (hdc.trans (hcb.trans hbt))

include hH' in
/-- **The joined filter is generic.** -/
private theorem isGeneric_joined : IsGeneric (twoStepPoset M P Q) (joined P Q H H') where
  toIsFilter := isFilter_joined hH hH'
  meets_dense D hD hDd := by
    have hs : M.carrier ⊆ (M.extend P hH).carrier := subset_genericExtension P hH.one_mem
    have hg : genericSet P H ∈ (M.extend P hH).carrier :=
      genericSet_mem_genericExtension P hH.toIsFilter
    have hB := hs Q.B_mem
    have hDs := hs hD
    have hBM := Q.B_mem
    have hPs := hs (twoStepP_mem M P Q)
    have h2 := definable_order (twoStepPoset M P Q)
    obtain ⟨E, hE, hEv⟩ := CSIter.valuation_graph (M := (M.extend P hH).carrier) hg
      (fun p ↦ mem_genericSet hH.subset) hB
    obtain ⟨y, hy, ⟨p, hp, τ, hτB, hpP, hpτ, hτy⟩, -⟩ := hH'.meets_definable_denseBelow hH'.one_mem
      (Q := fun y ↦ ∃ p ∈ genericSet P H, ∃ τ ∈ Q.B, ZFSet.pair p τ ∈ twoStepP M P Q ∧
        ZFSet.pair p τ ∈ D ∧ ZFSet.pair τ y ∈ E)
      (by zfdef) fun x hx _ ↦ by
        obtain ⟨p₀, hp₀, ρ, hρ, rfl⟩ := exists_name_pair hH hx
        have hx₀ := pair_mem (trans P.P_mem (hH.subset hp₀))
          (trans Q.B_mem (mem_twoStepP.mp hρ).2.1)
        obtain ⟨p, hp, ⟨τ, hτB, hpD, hle⟩, -⟩ := hH.meets_definable_denseBelow hp₀
          (Q := fun p ↦ ∃ τ ∈ Q.B, ZFSet.pair p τ ∈ D ∧
            (twoStepPoset M P Q).Le (ZFSet.pair p τ) (ZFSet.pair p₀ ρ))
          (by
            generalize ZFSet.pair p₀ ρ = x₀ at hx₀ ⊢
            refine DefinablePred.of_iff (P := fun σ ↦ ∃ τ ∈ Q.B, ∃ z ∈ D, z = ZFSet.pair (σ 0) τ ∧
              (twoStepPoset M P Q).Le z x₀) (by zfdef [h2]) fun σ _ ↦ ?_
            exact exists_congr fun τ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨z, h, he, h'⟩ ↦ he ▸ ⟨h, h'⟩, fun h ↦ ⟨_, h.1, rfl, h.2⟩⟩)
          fun r hr hrp ↦ by
            have hrρ := pair_strengthen hρ hrp
            obtain ⟨z, hz, hzr⟩ := hDd _ hrρ.mem_left
            obtain ⟨q, hq, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp
              (ZFSet.sep_subset (show z ∈ twoStepP M P Q from hzr.mem_left))
            exact ⟨q, hq, (twoStepPoset_le_iff.mp hzr).2.2.1, τ, hτ, hz, hzr.trans hrρ⟩
        obtain ⟨hpP, -, -, hf⟩ := twoStepPoset_le_iff.mp hle
        have hle := (le_iff hH hτB (mem_twoStepP.mp hρ).2.1).mpr ⟨p, hp, hf⟩
        exact ⟨val H τ, hle.mem_left, hle, p, (mem_genericSet hH.subset).mpr hp, τ, hτB, hpP, hpD,
          (hEv τ hτB _).mpr rfl⟩
    obtain rfl := (hEv τ hτB _).mp hτy
    exact ⟨_, mem_joined.mpr ⟨hpP, (mem_genericSet hH.subset).mp hp, hy⟩, hpτ⟩

end Filter

/-- **Two extensions are one.** A generic extension of a generic extension of `M` is a generic
extension of `M`. -/
theorem exists_extend_eq {H : Set ZFSet.{u}} (hH : IsGeneric P H)
    (Q : ForcingPoset (M.extend P hH).carrier) {H' : Set ZFSet.{u}} (hH' : IsGeneric Q H') :
    ∃ (R : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric R G),
      (M.extend R hG).carrier = ((M.extend P hH).extend Q hH').carrier := by
  obtain ⟨Qd, rfl⟩ := exists_forcedPosetData hH Q
  have hj := isGeneric_joined hH hH'
  obtain ⟨G, hG, e₁, e₂⟩ : ∃ G, ∃ _ : IsGeneric (twoStepPoset M P Qd) G,
      fstFilter P Qd G = H ∧ sndFilter P Qd G = H' := by
    have e₁ : fstFilter P Qd (joined P Qd H H') = H := by
      ext p
      constructor
      · rintro ⟨hp, h⟩
        rw [twoStepFstEmbedding_apply hp] at h
        exact (mem_joined.mp h).2.1
      · intro hp
        refine ⟨hH.subset hp, ?_⟩
        rw [twoStepFstEmbedding_apply (hH.subset hp)]
        refine mem_joined.mpr ⟨pair_one_mem_twoStepP (hH.subset hp), hp, ?_⟩
        rw [← Qd.eval_one hH]
        exact hH'.one_mem
    refine ⟨_, hj, e₁, ?_⟩
    ext y
    change (∃ p ∈ fstFilter P Qd (joined P Qd H H'), ∃ τ, ZFSet.pair p τ ∈ joined P Qd H H' ∧
      val (fstFilter P Qd (joined P Qd H H')) τ = y) ↔ _
    rw [e₁]
    constructor
    · rintro ⟨p, -, τ, h, rfl⟩
      exact (mem_joined.mp h).2.2
    · intro hy
      obtain ⟨p, hp, τ, h, rfl⟩ := exists_name_pair hH (hH'.subset hy)
      exact ⟨p, hp, τ, mem_joined.mpr ⟨h, hp, hy⟩, rfl⟩
  clear hj
  subst e₁ e₂
  exact ⟨_, G, hG, (extend_twoStep_eq hG hH hH').symm⟩

assert_standard_axioms exists_extend_eq

end TopologyByExample.Forcing
