/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureTower.Decide
public import TopologyByExample.Forcing.FilterMiller.Param
import TopologyByExample.Forcing.PartitionForcing.SouslinIterate

/-!
# Mathias forcing relative to a selective coideal is proper

Given a countable elementary submodel, countably many requirements, each of which can be met by
infinite parts in the submodel, are met by a fusion outside the submodel. For the dense sets in
the submodel this gives a generic condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureTower

open TransitiveModel Mathias PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H K s t v A B D X Y f p q r k m θ : ZFSet.{u}}

/-- Closure properties of a submodel for fusion arguments. -/
structure Closed (V : Set ZFSet.{u}) (H K : ZFSet.{u}) : Prop where
  /-- The submodel belongs to the model. -/
  mem : K ∈ V
  /-- Finite sequences belong to the submodel. -/
  seqs : finSeqs ZFSet.omega ⊆ K
  /-- The submodel is closed under removing initial segments. -/
  beyond : ∀ X ∈ H, X ∈ K → ∀ n ∈ ZFSet.omega, beyond n X ∈ K
  /-- The infinite part of a condition in the submodel belongs to the submodel. -/
  part : ∀ s A, HCond V H s A → code s A ∈ K → A ∈ K

/-- Predensity is a definable relation. -/
theorem definable_predense (P : ForcingPoset V) : Definable2 V (IsPredenseBelow P) := by
  have hP := P.P_mem
  have hle := definable_le P
  have h : Definable2 V (fun D q ↦ ∀ r ∈ P.P, P.Le r q →
      ∃ a ∈ D, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a) := by
    zfdef [hle]
  exact h.of_iff fun ρ _ ↦ ⟨fun h r hr ↦ h r hr.mem_left hr, fun h r _ hr ↦ h r hr⟩

/-- Submodels with a suitable parameter are closed. -/
theorem exists_closed (hH : Coideal V H) :
    ∃ c ∈ V, ∀ θ K, Model V θ K → c ∈ K → Closed V H K := by
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hHV := hH.mem
  have hP := (towerPoset hH).P_mem
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [H, ZFSet.omega]) omega_mem
    (by simp [hHV, omega_mem]) (R := fun ν ↦ ν 0 ∈ ν 1 ∧ ν 2 ∈ ν 0) (by zfdef)
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [(towerPoset hH).P,
    finSeqs ZFSet.omega]) omega_mem (by simp [hP, hF])
    (R := fun ν ↦ snoc (ν 2) (ν 0) ∈ ν 1) (by zfdef [dt_snoc (N := V) (.var 2) (.var 0)])
  refine ⟨_, pair_mem hF (pair_mem h₁ h₂), fun θ K hm hK ↦ ?_⟩
  obtain ⟨n₁, hK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hK
  obtain ⟨n₂, n₃⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hK
  have hsub : finSeqs ZFSet.omega ⊆ K := elemSubmodel_countable_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 n₁ isCountableIn_finSeqs_omega
  have hω : ZFSet.omega ⊆ K := fun n hn ↦
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, n₁⟩ hn
  refine ⟨hm.elem.1, hsub, fun X hX hXK n hn ↦ ?_, fun s A h hA ↦ ?_⟩
  · refine Eq.mp (congrArg (· ∈ K) ?_)
      (hT₁ θ K hm n₂ [X, n] (.cons ⟨hXK, hX⟩ (.cons ⟨hω hn, hn⟩ .nil)))
    ext k
    exact ZFSet.mem_sep.trans ⟨fun h ↦ mem_beyond.mpr h.2, fun h ↦
      ⟨(hH.inf X hX).1 (beyond_subset h), mem_beyond.mp h⟩⟩
  · refine Eq.mp (congrArg (· ∈ K) ?_)
      (hT₂ θ K hm n₃ [code s A, s] (.cons ⟨hA, h.mem_P hH⟩ (.cons ⟨hsub h.seq, h.seq⟩ .nil)))
    ext k
    exact ZFSet.mem_sep.trans ⟨fun h' ↦ (snoc_mem_code h.seq h.inf.1 h'.1).mp h'.2, fun h' ↦
      ⟨h.inf.1 h', (snoc_mem_code h.seq h.inf.1 (h.inf.1 h')).mpr h'⟩⟩

/-- Countably many requirements, each of which can be met inside a submodel, can be met densely
below one condition. -/
theorem Closed.fusion (hH : Coideal V H) (hcl : Closed V H K) (h : HCond V H s A) (hAK : A ∈ K)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (hs : ∀ n, HHereditary V H s A (R n))
    (hd : ∀ n : ℕ, ∀ t X, Node s A t → HCond V H t X → X ∈ K → X ⊆ A →
      ∃ Y ∈ H, Y ∈ K ∧ Y ⊆ X ∧ R (zfNat n) t Y) :
    ∃ B, HCond V H s B ∧ B ⊆ A ∧ ∀ (n : ℕ) r, (towerPoset hH).Le r (code s B) →
      ∃ t X, HCond V H t X ∧ (towerPoset hH).Le (code t X) r ∧ Node s A t ∧ X ⊆ A ∧
        R (zfNat n) t X := by
  let R' (n t X : ZFSet.{u}) := ∀ i ∈ insert n n, R i t X
  have hR' : Definable3 V R' := by unfold R'; zfdef [hR]
  have hs' (n) : HHereditary V H s A (R' n) := fun t X Y ht hX hY hXA hYX h' i hi ↦
    hs i t X Y ht hX hY hXA hYX (h' i hi)
  obtain ⟨B, hB, hBA, hBR⟩ := hFusion_within hH h hR' hs' (S := H ∩ K)
    (inter_mem hH.mem hcl.mem) (fun _ h ↦ (ZFSet.mem_inter.mp h).1)
    (ZFSet.mem_inter.mpr ⟨h.part, hAK⟩) (fun X hX n hn ↦ by
      obtain ⟨hX, hXK⟩ := ZFSet.mem_inter.mp hX
      exact ZFSet.mem_inter.mpr ⟨hH.beyond_mem hX hn, hcl.beyond X hX hXK n hn⟩)
    fun n t X ht hX hXK hXA ↦ by
      have key (j : ℕ) : ∃ Y ∈ H, Y ∈ K ∧ Y ⊆ X ∧ ∀ i < j, R (zfNat i) t Y := by
        induction j with
        | zero => exact ⟨X, hX.part, (ZFSet.mem_inter.mp hXK).2, fun _ h ↦ h, by simp⟩
        | succ j ih =>
          obtain ⟨Y, hY, hYK, hYX, hYR⟩ := ih
          have hYc := hX.shrink hH hY hYX
          have hYA : Y ⊆ A := fun _ h ↦ hXA (hYX h)
          obtain ⟨Z, hZ, hZK, hZY, hZR⟩ := hd j t Y ht hYc hYK hYA
          refine ⟨Z, hZ, hZK, fun _ h ↦ hYX (hZY h), fun i hi ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
          · exact hs _ _ _ _ ht hYc (hYc.shrink hH hZ hZY) hYA hZY (hYR i hi)
          · exact hZR
      obtain ⟨Y, hY, hYK, hYX, hYR⟩ := key (n + 1)
      refine ⟨Y, ZFSet.mem_inter.mpr ⟨hY, hYK⟩, hYX, fun i hi ↦ ?_⟩
      obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp (show i ∈ zfNat (n + 1) from hi)
      exact hYR i hi'
  refine ⟨B, hB, hBA, fun n r hr ↦ ?_⟩
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := hB.of_le hH hr
  obtain ⟨k, hk, hnk⟩ := hX.inf.2 _ (zfNat_mem_omega n)
  have hak := hX.above k hk
  have hn : Node t X (snoc t k) := .step .base hk hak
  have hnB : Node s B (snoc t k) := .step ht (hXB hk) hak
  have hXt := hX.node hH hn
  have hXA : tail (snoc t k) X ⊆ A := fun _ h ↦ hBA (hXB (tail_subset _ _ h))
  exact ⟨_, _, hXt, hX.le hH hXt hn (tail_subset _ _), hnB.mono hBA, hXA,
    hs _ _ _ _ (hnB.mono hBA) (hB.node hH hnB) hXt (fun _ h ↦ hBA (tail_subset _ _ h))
      (tail_mono hXB) (hBR.last hB.inf.1 ht (hXB hk) hak _ (ZFSet.mem_insert_of_mem _ hnk))⟩

/-- **Mathias forcing relative to a selective coideal is proper.** -/
theorem towerPoset_isProper (hH : Coideal V H) : IsProperIn V (towerPoset hH) := by
  let P := towerPoset hH
  have hP := P.P_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hHV := hH.mem
  have hW : powersetIn V P.P ∈ V := powersetIn_mem hP
  have hpre := definable_predense P
  have hco := definable1_isCountableIn (M := V)
  obtain ⟨c, hc, hclc⟩ := exists_closed hH
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [powersetIn V P.P, H,
    finSeqs ZFSet.omega]) hHV (by simp [hHV, hF, hW]) (R := fun ν ↦ ν 0 ⊆ ν 2 ∧
      ∃ C ∈ powersetIn V P.P, C ⊆ ν 1 ∧ IsCountableIn V C ∧
        IsPredenseBelow P C (code (ν 3) (ν 0)))
    (by zfdef [hpre, hco, dt_code (N := V) (.var 4) (.var 1)])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [powersetIn V P.P, H,
    finSeqs ZFSet.omega]) hW (by simp [hHV, hF, hW]) (R := fun ν ↦ ν 0 ⊆ ν 1 ∧
      IsCountableIn V (ν 0) ∧ IsPredenseBelow P (ν 0) (code (ν 3) (ν 2)))
    (by zfdef [hpre, hco, dt_code (N := V) (.var 3) (.var 2)])
  refine FilterMiller.isProperIn_of_param (pair_mem hc (pair_mem h₁ h₂))
    fun θ K hm hPK _ hcK x hx hxK ↦ ?_
  obtain ⟨hcK, hK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hcK
  obtain ⟨n₁, n₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hK
  have hcl := hclc θ K hm hcK
  have hKV := hcl.mem
  obtain ⟨s, A, h, rfl⟩ := (mem_towerP hH).mp hx
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hKV omega_mem hxK hm.elem.2.1
  let Good (D : ZFSet.{u}) := D ⊆ P.P ∧ ∀ x ∈ P.P, ∃ y ∈ D, P.Le y x
  let R (n t X : ZFSet.{u}) := ∀ D ∈ K, ZFSet.pair n D ∈ e → Good D →
    IsPredenseBelow P (D ∩ K) (code t X)
  have hle := definable_le P
  have hint : Definable3 V (fun D t X ↦ IsPredenseBelow P (D ∩ K) (code t X)) := by
    have : Definable2 V (fun D q ↦ ∀ r ∈ P.P, P.Le r q →
        ∃ a ∈ D, a ∈ K ∧ ∃ w ∈ P.P, P.Le w r ∧ P.Le w a) := by zfdef [hle]
    have h2 : Definable2 V (fun D q ↦ IsPredenseBelow P (D ∩ K) q) := this.of_iff fun ρ _ ↦
      ⟨fun h r hr ↦ let ⟨a, h1, h2, h3⟩ := h r hr.mem_left hr
        ⟨a, ZFSet.mem_inter.mpr ⟨h1, h2⟩, h3⟩, fun h r _ hr ↦ let ⟨a, h1, h3⟩ := h r hr
          ⟨a, (ZFSet.mem_inter.mp h1).1, (ZFSet.mem_inter.mp h1).2, h3⟩⟩
    exact h2.app (.var 0) (dt_code (.var 1) (.var 2))
  have hR : Definable3 V R := by unfold R Good; zfdef [hint, hle]
  obtain ⟨B, hB, hBA, hall⟩ := hcl.fusion hH h (hcl.part s A h hxK) hR
    (fun n t X Y _ hX hY _ hYX h' D hD hn hg ↦
      predense_mono _ (h' D hD hn hg) (hX.le_shrink hH hY hYX)) fun n t X ht hX hXK hXA ↦ by
      by_cases hex : ∃ D ∈ K, ZFSet.pair (zfNat n) D ∈ e ∧ Good D
      · obtain ⟨D, hD, hnD, hDP, hDd⟩ := hex
        have hDV := hm.trans hD
        have hDW : D ∈ powersetIn V P.P := (mem_powersetIn hP).mpr ⟨hDV, hDP⟩
        have htF := hX.seq
        obtain ⟨Y, hYK, hY⟩ := hm.pick (hT₁ θ K hm n₁ [D, X, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hXK, hX.part⟩ (.cons ⟨hcl.seqs htF, htF⟩ .nil)))) (by
            obtain ⟨Y, hY, hYX, C, hC, hCD, hCc, hCp⟩ := hExists_countable hH hX hDV
              fun r hr ↦ hDd r hr.mem_left
            exact ⟨Y, ZFSet.mem_sep.mpr ⟨hY.part, hYX, C, (mem_powersetIn hP).mpr
              ⟨hC, fun _ h ↦ hDP (hCD h)⟩, hCD, hCc, hCp⟩⟩)
        obtain ⟨hYH, hYX, hC⟩ := ZFSet.mem_sep.mp hY
        obtain ⟨C, hCK, hC⟩ := hm.pick (hT₂ θ K hm n₂ [D, Y, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hYK, hYH⟩ (.cons ⟨hcl.seqs htF, htF⟩ .nil)))) (by
            obtain ⟨C, hC, h'⟩ := hC
            exact ⟨C, ZFSet.mem_sep.mpr ⟨hC, h'⟩⟩)
        obtain ⟨-, hCD, hCc, hCp⟩ := ZFSet.mem_sep.mp hC
        have hCK' := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hCK hCc
        refine ⟨Y, hYH, hYK, hYX, fun D' _ hnD' _ r hr ↦ ?_⟩
        obtain rfl := (isFunction_of_isFunc hen.1).2 _ _ _ hnD hnD'
        obtain ⟨a, ha, h'⟩ := hCp r hr
        exact ⟨a, ZFSet.mem_inter.mpr ⟨hCD ha, hCK' ha⟩, h'⟩
      · exact ⟨X, hX.part, hXK, fun _ h ↦ h, fun D hD hn hg ↦ (hex ⟨D, hD, hn, hg⟩).elim⟩
  refine ⟨_, hB.mem_P hH, h.le_shrink hH hB hBA, hB.mem_P hH, fun D hD hDP hDd r hr ↦ ?_⟩
  obtain ⟨n, hn, hnD⟩ := hen.2 D hD
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, X, hX, hXr, -, -, hXR⟩ := hall n r hr
  obtain ⟨a, ha, w, hw, hwX, hwa⟩ := hXR D hD hnD ⟨hDP, hDd⟩ _ (.refl hXr.mem_left)
  exact ⟨a, ha, w, hw, hwX.trans hXr, hwa⟩

end TopologyByExample.Forcing.CreatureTower
