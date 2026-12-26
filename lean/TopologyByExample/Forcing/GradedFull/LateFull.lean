/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.OneStep
import TopologyByExample.Forcing.OstaszewskiFull.Usable
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.RandomGuess.TotallyProper
import TopologyByExample.Forcing.SouslinFree.Countable.Family
import TopologyByExample.Forcing.TreePoset.Params

/-!
# Totally proper posets which keep full systems

In a full system of neighbourhoods all late points are limits of each unbounded family of finite
sets, not only of the small ones. Hence each set of graded finite sets which meets all rows has a
countable subset which meets all rows. A totally proper poset adds no countable sets. If it keeps
the system full, then it has guarded generic conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski TreePoset

section Families

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T Y Z : ZFSet.{u}}

/-- Assignments given by lists of members of a submodel have values in the submodel. -/
theorem envOfList_mem {θ N d : ZFSet.{u}} (hm : Model V θ N) {l : List ZFSet.{u}}
    (hl : ∀ x ∈ l, x ∈ N) (hd : d ∈ N) (i : ℕ) : envOfList l i ∈ N := by
  unfold envOfList
  by_cases hj : i < l.length
  · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
  simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
    using elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨d, hd⟩

/-- **Families of unbounded size.** All late points are limits of each unbounded family. -/
theorem _root_.TopologyByExample.Forcing.SubOstaszewski.IsFullIn.hasLimits (hf : IsFullIn V T)
    (h : IsDenseSystemIn V T) (hT : T ∈ V) (hY : Y ∈ V) (hYs : Y ⊆ finSets V)
    (hu : Unbdd V T Y) : HasLimits V T Y := by
  have hω := omega_mem (M := V)
  have hle : ∀ a ∈ aleph1In V, ∀ n ∈ ZFSet.omega.{u}, ∀ b, Nb T a n b → b = a ∨ b ∈ a :=
    fun _ _ _ hn _ hb ↦ h.nb_le hn hb
  -- the sizes of the members
  let s := ZFSet.pairSep (fun G n ↦ HasInjectionIn V G n) Y ZFSet.omega
  have hs : s ∈ V := pairSep_mem (by unfold HasInjectionIn IsInjection; zfdef) hY hω
  have hsize {G : ZFSet.{u}} (hG : G ∈ Y) (k : ℕ) :
      HasInjectionIn V G (zfNat k) ↔ {x | x ∈ G}.encard ≤ k := by
    rw [PartitionForcing.hasInjectionIn_iff_size (trans hY hG) (trans hω (zfNat_mem_omega k))
      (PartitionForcing.size_zfNat k ▸ ENat.natCast_ne_top k), PartitionForcing.size_zfNat,
      PartitionForcing.size]
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [Y, T, codes V, finSets V, s]
    (by simp [hY, hT, codes_mem, finSets_mem, hs])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hYK, hTK, hCK, hSK, hsK⟩ := hk
  have hδ := hK.height_mem
  have hδV := trans aleph1In_mem hδ
  -- the traces on the submodel
  let W := ZFSet.sep (fun E ↦ ∃ F ∈ Y, (∀ x ∈ F, x ∈ E ↔ x ∈ Model.height V K) ∧ E ⊆ F)
    (finSets V)
  have hW : W ∈ V := sep_mem_of_definable (by zfdef) finSets_mem
  have hWi {D : ZFSet.{u}} (hD : D ∈ W) : ∃ F ∈ Y, D = F ∩ Model.height V K := by
    obtain ⟨-, F, hF, hx, hDF⟩ := ZFSet.mem_sep.mp hD
    exact ⟨F, hF, ZFSet.ext fun x ↦ ⟨fun hxD ↦ ZFSet.mem_inter.mpr
      ⟨hDF hxD, (hx x (hDF hxD)).mp hxD⟩, fun hxF ↦
        (hx x (ZFSet.mem_inter.mp hxF).1).mpr (ZFSet.mem_inter.mp hxF).2⟩⟩
  have hWm {F : ZFSet.{u}} (hF : F ∈ Y) : F ∩ Model.height V K ∈ W := by
    have hFf := mem_finSets.mp (hYs hF)
    have hs : F ∩ Model.height V K ⊆ F := fun x hx ↦ (ZFSet.mem_inter.mp hx).1
    refine ZFSet.mem_sep.mpr ⟨mem_finSets.mpr ⟨fun x hx ↦ hFf.1 (hs hx), hFf.2.subset
      fun x hx ↦ hs hx⟩, F, hF, fun x hx ↦ ?_, hs⟩
    rw [ZFSet.mem_inter, and_iff_right hx]
  obtain ⟨β, hβ, hl⟩ := hf W hW ZFSet.sep_subset (.inl ⟨_, hδ, fun D hD x hx ↦ by
    obtain ⟨F, -, rfl⟩ := hWi hD
    exact (ZFSet.mem_inter.mp hx).2⟩) fun c hc ↦ by
      obtain ⟨F, hF, hm⟩ := hu c hc
      exact ⟨_, hWm hF, fun x hx ↦ hm x (ZFSet.mem_inter.mp hx).1⟩
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨γ, hγ, hβγ, hδγ⟩ : ∃ γ ∈ aleph1In V, (β = γ ∨ β ∈ γ) ∧
      (Model.height V K = γ ∨ Model.height V K ∈ γ) := by
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hδ) with h | h | h
    exacts [⟨_, hδ, .inr h, .inl rfl⟩, ⟨_, hδ, .inl h, .inl rfl⟩, ⟨_, hβ, .inl rfl, .inr h⟩]
  refine ⟨γ, hγ, fun a ha hγa n hn ↦ ?_⟩
  have hin {j : ZFSet.{u}} (hj : j = γ ∨ j ∈ γ) : j ∈ a := by
    rcases hj with rfl | hj
    exacts [hγa, (ho.mem ha).isTransitive.mem_trans hj hγa]
  obtain ⟨D, hD, hDa⟩ := hl a ha (hin hβγ) n hn
  obtain ⟨F, hF, rfl⟩ := hWi hD
  obtain ⟨k, hk⟩ := (mem_finSets.mp (hYs hF)).2.exists_encard_eq_coe
  -- the members with at most as many elements as `F`
  let B := ZFSet.sep (fun G ↦ ZFSet.pair G (zfNat k) ∈ s) Y
  have hkK : zfNat k ∈ K :=
    hK.countable_subset (hK.omega_mem hTK) isCountableIn_omega (zfNat_mem_omega k)
  have hB : B ∈ K := hK.sep hYK (PureDelta0.pair_mem 0 1 2) [zfNat k, s] (by simp [hkK, hsK])
    fun _ _ ↦ Iff.rfl
  have hBi {G : ZFSet.{u}} (hG : G ∈ Y) : G ∈ B ↔ {x | x ∈ G}.encard ≤ k := by
    refine ZFSet.mem_sep.trans ((and_iff_right hG).trans (pair_mem_sep.trans ?_))
    rw [and_iff_right hG, and_iff_right (zfNat_mem_omega k), hsize hG]
  have hBY : B ⊆ Y := ZFSet.sep_subset
  have hFB : F ∈ B := (hBi hF).mpr hk.le
  obtain ⟨G, hG, -, hGa⟩ := (usable_cut hle hK hTK hB hCK (fun _ h ↦ hYs (hBY h)) hFB).reflect h hf
    hK hTK hB hSK (fun _ h ↦ hYs (hBY h)) (.inr ⟨k, fun G hG ↦ (hBi (hBY hG)).mp hG⟩)
    (hK.finite_mem hTK ((mem_finSets.mp (hYs hF)).2.subset fun x hx ↦ (ZFSet.mem_inter.mp hx).1)
      fun x hx ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hx).2).1) hn ha
    (fun h ↦ ZFSet.mem_asymm h (hin hδγ)) hDa
  exact ⟨G, hBY hG, hGa⟩

/-- The set `w` is a graded finite set with the finite set `E` and with a number including `m`. -/
private def Of (m w E : ZFSet.{u}) : Prop :=
  ∃ x r, w = ZFSet.pair x r ∧ m ⊆ x ∧ ∃ i s, r = ZFSet.pair i s ∧ ∃ z F, s = ZFSet.pair z F ∧ F = E

private theorem delta0_of (m w E : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Of (ρ m) (ρ w) (ρ E) :=
  .bex_pair w ((PureDelta0.subset (m + 2) 1).and (.bex_pair 0 (.bex_pair 0
    (PureDelta0.eq 0 (E + 6)))))

private theorem of_tup {m x i z F E : ZFSet.{u}} : Of m (Tup x i z F) E ↔ m ⊆ x ∧ F = E := by
  constructor
  · rintro ⟨_, _, h, hm, _, _, rfl, _, _, rfl, rfl⟩
    obtain ⟨rfl, -, -, rfl⟩ := tup_inj.mp h
    exact ⟨hm, rfl⟩
  · rintro ⟨hm, rfl⟩
    exact ⟨_, _, rfl, hm, _, _, rfl, _, _, rfl, rfl⟩

/-- **A countable subset.** If a set of graded finite sets meets all rows, then a sequence of its
members meets all rows. -/
theorem exists_sequence (hf : IsFullIn V T) (h : IsDenseSystemIn V T) (hT : T ∈ V) (hZ : Z ∈ V)
    (hZm : Meets (graded V) (rows V) (rel V T) Z) : ∃ f ∈ V, ZFSet.IsFunc ZFSet.omega Z f ∧
      ∀ m ∈ rows V, ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ Z, ZFSet.pair n i ∈ f ∧
        ZFSet.pair m i ∈ rel V T := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  let Y (m : ZFSet.{u}) := ZFSet.sep (fun E ↦ ∃ w ∈ Z, Of m w E) (finSets V)
  have hYl {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega.{u}) : HasLimits V T (Y m) := by
    have hmV := trans hω hm
    refine hf.hasLimits h hT (sep_mem_of_definable (((PureDelta0.bex 1
      (delta0_of 3 0 1)).toDefinable1 (M := V) [Z, m] (by simp [hZ, hmV])).of_iff
        fun _ _ ↦ Iff.rfl) finSets_mem) ZFSet.sep_subset fun c hc ↦ ?_
    obtain ⟨w, hw, hr⟩ := hZm.2 _ (ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩)
    obtain ⟨x, hx, i, hi, z, hz, E, hE, rfl⟩ := exists_tup (hZm.1 hw)
    obtain ⟨-, -, hmx, hmiss⟩ := pair_mem_rel.mp hr
    exact ⟨E, ZFSet.mem_sep.mpr ⟨hE, _, hw, of_tup.mpr ⟨hmx, rfl⟩⟩, hmiss⟩
  obtain ⟨θ, K, hK, hk⟩ := exists_model_list (V := V) [Z, T, finSets V]
    (by simp [hZ, hT, finSets_mem])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hk
  obtain ⟨hZK, hTK, hSK⟩ := hk
  have hωK := hK.omega_mem hTK
  have ho := isOrdinal_aleph1In (M := V)
  -- the members in the submodel meet all rows
  have key : ∀ m ∈ rows V, ∃ i ∈ Z, i ∈ K ∧ ZFSet.pair m i ∈ rel V T := by
    intro mc hmc
    obtain ⟨m, hm, c, hc, rfl⟩ := ZFSet.mem_prod.mp hmc
    have hmK : m ∈ K := hK.countable_subset hωK isCountableIn_omega hm
    obtain ⟨β, hβ, hcβ⟩ := exists_bound_cov (fun _ _ _ hn _ hb ↦ h.nb_le hn hb) hc
    obtain ⟨γ, hγ, hβγ, hδγ⟩ : ∃ γ ∈ aleph1In V, (β = γ ∨ β ∈ γ) ∧
        (Model.height V K = γ ∨ Model.height V K ∈ γ) := by
      rcases (ho.mem hβ).mem_trichotomous (ho.mem hK.height_mem) with h | h | h
      exacts [⟨_, hK.height_mem, .inr h, .inl rfl⟩, ⟨_, hK.height_mem, .inl h, .inl rfl⟩,
        ⟨_, hβ, .inl rfl, .inr h⟩]
    have hno {j : ZFSet.{u}} (hj : j = γ ∨ j ∈ γ) : γ ∉ j := by
      rcases hj with rfl | hj
      exacts [ZFSet.mem_irrefl _, ZFSet.mem_asymm hj]
    obtain ⟨n, hn⟩ := h.exists_nb_disjoint (h.cpt_cov (mem_codes.mp hc).2) hγ
      fun hx ↦ hno hβγ (hcβ γ hx)
    have hYK : Y m ∈ K := hK.sep hSK (.bex 1 (delta0_of 3 0 1)) [Z, m] (by simp [hZK, hmK])
      fun _ _ ↦ Iff.rfl
    obtain ⟨E, hE, hEK, hEa⟩ := h.reflect_family hK hTK hYK (hYl hm) hγ (hno hδγ)
      (zfNat_mem_omega n)
    obtain ⟨hEf, hex⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨w, hwK, hwZ, hw⟩ := hK.witness hZK (delta0_of 1 0 2) [m, E] (by simp [hmK, hEK])
      (fun _ _ ↦ Iff.rfl) hex
    obtain ⟨x, hx, i, hi, z, hz, F, hF, rfl⟩ := exists_tup (hZm.1 hwZ)
    obtain ⟨hmx, rfl⟩ := of_tup.mp hw
    exact ⟨_, hwZ, hwK, pair_mem_rel.mpr ⟨⟨hm, hc⟩, hZm.1 hwZ, hmx,
      fun x hx hcx ↦ hn x hcx (hEa x hx)⟩⟩
  have hKV := hK.elem.1
  have hZK' := TransitiveModel.inter_mem hZ hKV
  obtain ⟨i₀, hi₀, hi₀K, -⟩ := key (ZFSet.pair ∅ ∅) (ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.omega_zero, mem_codes.mpr ⟨ZFSet.empty_subset _, by simp⟩⟩)
  obtain ⟨f, hf, hff⟩ := hasSurjectionIn_of_hasInjectionIn hZK' hω
    (ZFSet.mem_inter.mpr ⟨hi₀, hi₀K⟩) (isCountableIn_of_subset hZK' hKV
      (fun x hx ↦ (ZFSet.mem_inter.mp hx).2) hK.elem.2.1)
  refine ⟨f, hf, ⟨fun w hw ↦ ?_, hff.1.2⟩, fun m hm ↦ ?_⟩
  · obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hff.1.1 hw)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, (ZFSet.mem_inter.mp hi).1⟩
  · obtain ⟨i, hi, hiK, hr⟩ := key m hm
    obtain ⟨n, hn, hni⟩ := hff.2 i (ZFSet.mem_inter.mpr ⟨hi, hiK⟩)
    exact ⟨n, hn, i, hi, hni, hr⟩

end Families

section Step

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {T θ N H D d : ZFSet.{u}}

/-- Below `d` each member of the range of `f` can be put into the set named by `D`, and the range
of `f` meets all rows. -/
private def Decides (I J e w P l D d f : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc w I f ∧ (∀ m ∈ J, ∃ n ∈ w, ∃ i ∈ I, ZFSet.pair n i ∈ f ∧ ZFSet.pair m i ∈ e) ∧
    ∀ n ∈ w, ∀ i ∈ I, ZFSet.pair n i ∈ f → ∀ r ∈ P, ZFSet.pair r d ∈ l →
      ∃ v ∈ P, ∃ a ∈ P, ZFSet.pair v r ∈ l ∧ ZFSet.pair v a ∈ l ∧ ZFSet.pair a i ∈ D

private theorem delta0_decides (I J e w P l D d f : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
    Decides (ρ I) (ρ J) (ρ e) (ρ w) (ρ P) (ρ l) (ρ D) (ρ d) (ρ f) :=
  (PureDelta0.isFunc w I f).and ((PureDelta0.ball J (.bex (w + 1) (.bex (I + 2)
    ((PureDelta0.pair_mem 1 0 (f + 3)).and (PureDelta0.pair_mem 2 0 (e + 3)))))).and
      (PureDelta0.ball w (.ball (I + 1) ((PureDelta0.pair_mem 1 0 (f + 2)).imp (.ball (P + 2)
        ((PureDelta0.pair_mem 0 (d + 3) (l + 3)).imp (.bex (P + 3) (.bex (P + 4)
          ((PureDelta0.pair_mem 1 2 (l + 5)).and ((PureDelta0.pair_mem 1 0 (l + 5)).and
            (PureDelta0.pair_mem 0 3 (D + 5))))))))))))

/-- **Countable sets which meet all rows are decided densely.** -/
private theorem exists_decides (h : RowHitting.TotallyProper M.carrier Q) (hT : T ∈ M.carrier)
    (hTd : IsDenseSystemIn M.carrier T)
    (hfull : ∀ K (hK : IsGeneric Q K), IsFullIn (M.extend Q hK).carrier T) (hD : D ∈ M.carrier)
    (hDT : Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D) {r : ZFSet.{u}}
    (hr : r ∈ Q.P) : ∃ d ∈ Q.P, Q.Le d r ∧ ∃ f ∈ M.carrier, Decides (graded M.carrier)
      (rows M.carrier) (rel M.carrier T) ZFSet.omega Q.P Q.le D d f := by
  obtain ⟨K, hK, hrK⟩ := exists_generic M Q hr
  have : TransitiveModel (M.extend Q hK).carrier := (M.extend Q hK).model
  have hsub := subset_genericExtension Q hK.one_mem
  have h1 := proper_preserves_aleph1 M Q h.isProperIn hK
  have hPM := Q.P_mem
  have hLM := Q.le_mem
  have hgM := graded_mem (V := M.carrier)
  have hrM := rel_mem hT
  let g := genericSet Q K
  have hg : g ∈ (M.extend Q hK).carrier := genericSet_mem_genericExtension _ hK.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ K := mem_genericSet hK.subset
  let Z := ZFSet.sep (fun i ↦ ∃ a ∈ g, ZFSet.pair a i ∈ D) (graded M.carrier)
  have hZ : Z ∈ (M.extend Q hK).carrier := by
    have hD' : D ∈ (M.extend Q hK).carrier := hsub hD
    exact sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)).toDefinable1
      (M := (M.extend Q hK).carrier) [g, D] (by simp [hg, hD'])).of_iff fun _ _ ↦ Iff.rfl)
        (hsub hgM)
  have hZm : Meets (graded M.carrier) (rows M.carrier) (rel M.carrier T) Z := by
    refine ⟨ZFSet.sep_subset, fun m hm ↦ ?_⟩
    have hmM := trans rows_mem hm
    obtain ⟨a, haK, ⟨i, hi, hmi, hai⟩, -⟩ := hK.meets_definable_denseBelow hK.one_mem
      (Q := fun a ↦ ∃ i ∈ graded M.carrier, ZFSet.pair m i ∈ rel M.carrier T ∧ ZFSet.pair a i ∈ D)
      (((PureDelta0.bex 1 ((PureDelta0.pair_mem 3 0 4).and
        (PureDelta0.pair_mem 1 0 5))).toDefinable1 (M := M.carrier)
          [graded M.carrier, m, rel M.carrier T, D]
          (by simp [hgM, hmM, hrM, hD])).of_iff fun _ _ ↦ Iff.rfl) fun q hq _ ↦ by
        obtain ⟨i, hi, hmi, a, ha, haq, hai⟩ := hDT q hq m hm
        exact ⟨a, ha, haq, i, hi, hmi, hai⟩
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, a, hgm.mpr haK, hai⟩, hmi⟩
  have hf := hfull K hK
  obtain ⟨f, hfW, hff, hfr⟩ := exists_sequence hf (hTd.mono_full hsub h1 hf) (hsub hT) hZ (by
    rw [graded_congr h1, rows_congr h1, rel_congr h1]
    exact hZm)
  rw [rows_congr h1, rel_congr h1] at hfr
  have hfI : ZFSet.IsFunc ZFSet.omega (graded M.carrier) f := by
    refine ⟨fun w hw ↦ ?_, hff.2⟩
    obtain ⟨n, hn, i, hi, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hw)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.sep_subset hi⟩
  have hfM : f ∈ M.carrier := by
    have hran := countable_ran_of_isFunction hfW (isFunction_of_isFunc hff)
      ((dom_eq_of_isFunc hff).symm ▸ isCountableIn_omega)
    refine (RandomGuess.hasMasters_of_totallyProper h).noNew _ hK _
      (prod_mem omega_mem hgM) _ hfW hfI.1 (isCountableIn_of_subset hfW
        (prod_mem omega_mem (ran_mem hfW)) (fun z hz ↦ ?_)
        (isCountableIn_prod omega_mem (ran_mem hfW) isCountableIn_omega hran))
    obtain ⟨a, ha, b, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hz⟩⟩
  let Bad (d : ZFSet.{u}) := ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ graded M.carrier, ZFSet.pair n i ∈ f ∧
    ¬ ∃ v ∈ Q.P, ∃ a ∈ Q.P, ZFSet.pair v d ∈ Q.le ∧ ZFSet.pair v a ∈ Q.le ∧ ZFSet.pair a i ∈ D
  have hω := omega_mem (M := M.carrier)
  obtain ⟨d, hdK, hd, hdr⟩ := hK.meets_definable_denseBelow hrK
    (Q := fun d ↦ Bad d ∨ ∀ v ∈ Q.P, ZFSet.pair v d ∈ Q.le → ¬ Bad v) (by unfold Bad; zfdef)
    fun q hq _ ↦ by
      by_cases hb : ∃ v ∈ Q.P, ZFSet.pair v q ∈ Q.le ∧ Bad v
      · obtain ⟨v, hv, hvq, hb⟩ := hb
        exact ⟨v, hv, hvq, .inl hb⟩
      · exact ⟨q, hq, .refl hq, .inr fun v hv hvq hb' ↦ hb ⟨v, hv, hvq, hb'⟩⟩
  rcases hd with ⟨n, hn, i, hi, hni, hno⟩ | hd
  · obtain ⟨-, a, ha, hai⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hff.1 hni)).2
    obtain ⟨v, hv, hvd, hva⟩ := hK.directed hdK (hgm.mp ha)
    exact (hno ⟨v, hK.subset hv, a, hK.subset (hgm.mp ha), hvd, hva, hai⟩).elim
  · refine ⟨d, hK.subset hdK, hdr, f, hfM, hfI, fun m hm ↦ ?_, fun n hn i hi hni v hv hvd ↦ ?_⟩
    · obtain ⟨n, hn, i, hi, h⟩ := hfr m hm
      exact ⟨n, hn, i, ZFSet.sep_subset hi, h⟩
    · by_contra hno
      exact hd v hv hvd ⟨n, hn, i, hi, hni, hno⟩

/-- **Guarded generic conditions for totally proper posets.** It is enough that the system stays
full in the generic extensions. -/
theorem oneStep_of_isFullIn (h : RowHitting.TotallyProper M.carrier Q) (hT : T ∈ M.carrier)
    (hTd : IsDenseSystemIn M.carrier T)
    (hfull : ∀ K (hK : IsGeneric Q K), IsFullIn (M.extend Q hK).carrier T) :
    OneStep M.carrier Q θ N (graded M.carrier) (rows M.carrier) (rel M.carrier T) H := by
  intro hctx hP hL hpow hhits p hpN hp
  have hm := hctx.model
  obtain ⟨q, hqp, hq⟩ := h θ hm.mem hm.regular hm.large hpow N hm.elem hP hL p hp hpN
  refine ⟨q, hqp, ⟨hqp.mem_left, fun D hDN hs hd r hr ↦ ?_⟩, fun D hDN hDT n hn r _ hrq ↦ ?_⟩
  · obtain ⟨d, hdD, hdN, hqd⟩ := hq D hDN hs hd
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hdD, hdN⟩, r, hr.mem_left, .refl hr.mem_left, hr.trans hqd⟩
  have hDM := hm.trans hDN
  have hωN := hm.omega_mem hP
  have hH : IsTransitiveClass {z | z ∈ heredCardLtIn M.carrier θ} :=
    fun _ _ hu hv ↦ heredCardLtIn_isTransitive hm.mem hm.regular.1 _ hu hv
  let Dec := Decides (graded M.carrier) (rows M.carrier) (rel M.carrier T) ZFSet.omega Q.P Q.le D
  have hhered {d f : ZFSet.{u}} (hf : f ∈ M.carrier) (h : Dec d f) :
      f ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hf (prod_mem_heredCardLtIn hm.mem
      hm.regular hm.omega (hm.hered hωN) (hm.hered hctx.index)) h.1.1
  let l := [graded M.carrier, rows M.carrier, rel M.carrier T, ZFSet.omega, Q.P, Q.le, D]
  have hl := envOfList_mem hm (l := l) (by
    simp [l, hctx.index, hctx.rows, hctx.rel, hωN, hP, hL, hDN]) hP
  -- the set of deciding conditions belongs to the submodel
  let A := ZFSet.sep (fun d ↦ ∃ f ∈ heredCardLtIn M.carrier θ, Dec d f) Q.P
  have hA : A ∈ N := by
    obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
      ((PureDelta0.mem 0 6).toPureFormula.and
        (PureFormula.ex (delta0_decides.{u} 3 4 5 6 7 8 9 1 0).toPureFormula)))
    have hθM := heredCardLtIn_mem (M := M.carrier) hm.mem
    have hgM := graded_mem (V := M.carrier)
    have hrM := rows_mem (V := M.carrier)
    have heM := rel_mem hT
    have hωM := omega_mem (M := M.carrier)
    have hPM := Q.P_mem
    have hLM := Q.le_mem
    have hAM : A ∈ M.carrier := sep_mem_of_definable (((PureDelta0.bex 8
      (delta0_decides.{u} 2 3 4 5 6 7 8 1 0)).toDefinable1 (M := M.carrier)
        [graded M.carrier, rows M.carrier, rel M.carrier T, ZFSet.omega, Q.P, Q.le, D,
          heredCardLtIn M.carrier θ] (by
            simp [hθM, hgM, hrM, heM, hωM, hPM, hLM, hDM])).of_iff fun _ _ ↦ Iff.rfl) hPM
    have hAH := subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hAM (hm.hered hP)
      ZFSet.sep_subset
    refine elemSubmodel_mem_of_unique_def hm.elem.2.2 (φ := φ) hl hAH fun x hx ↦ ?_
    rw [hφ _ hH _ fun i ↦ by
      cases i with
      | zero => exact hx
      | succ i => exact hm.hered (hl i)]
    change (∀ y ∈ heredCardLtIn M.carrier θ, y ∈ x ↔ y ∈ Q.P ∧
      ∃ f ∈ heredCardLtIn M.carrier θ, Dec y f) ↔ _
    constructor
    · intro h
      refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
      · exact ZFSet.mem_sep.mpr ((h y (hH hx hy)).mp hy)
      · exact (h y (hH hAH hy)).mpr (ZFSet.mem_sep.mp hy)
    · rintro rfl y _
      exact ZFSet.mem_sep
  obtain ⟨d, hdA, hdN, hqd⟩ := hq A hA ZFSet.sep_subset fun v hv ↦ by
    obtain ⟨d, hd, hdv, f, hf, h⟩ := exists_decides h hT hTd hfull hDM hDT hv
    exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, f, hhered hf h, h⟩, hdv⟩
  -- the submodel contains a sequence for the condition `d`
  obtain ⟨φ, hφ⟩ := (delta0_decides.{u} 2 3 4 5 6 7 8 1 0).toPureFormula
  have hl' (i) : envCons d (envOfList l) i ∈ N := by
    cases i with
    | zero => exact hdN
    | succ i => exact hl i
  have hreal {f : ZFSet.{u}} (hf : f ∈ heredCardLtIn M.carrier θ) :=
    hφ _ hH (envCons f (envCons d (envOfList l))) fun i ↦ by
      cases i with
      | zero => exact hf
      | succ i => exact hm.hered (hl' i)
  obtain ⟨-, f, hf, hdf⟩ := ZFSet.mem_sep.mp hdA
  obtain ⟨f, hfN, hr'⟩ := elemSubmodel_witness hm.elem.2.2 hl' (φ := φ)
    ⟨f, hf, (hreal hf).mpr hdf⟩
  obtain ⟨hff, hfr, hfd⟩ : Dec d f := (hreal (hm.hered hfN)).mp hr'
  -- its range contains a hit
  let W := ZFSet.sep (fun i ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n i ∈ f) (graded M.carrier)
  have hW : W ∈ N := hm.sep hctx.index (.bex 1 (PureDelta0.pair_mem 0 1 3)) [ZFSet.omega, f]
    (by simp [hωN, hfN]) fun _ _ ↦ Iff.rfl
  obtain ⟨i, hi, hni⟩ := hhits W hW ⟨ZFSet.sep_subset, fun m hm' ↦ by
    obtain ⟨n, hn, i, hi, h, h'⟩ := hfr m hm'
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, n, hn, h⟩, h'⟩⟩ n hn
  obtain ⟨hi, j, hj, hji⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨v, hv, a, ha, hvr, hva, hai⟩ := hfd j hj i hi hji r hrq.mem_left (hrq.trans hqd)
  exact ⟨v, hv, hvr, a, ha, hva, i, hi, hai, hni⟩

end Step

end TopologyByExample.Forcing.GradedFull
