/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.CoidealProper
public import TopologyByExample.Forcing.SouslinFree.Countable.PairRows
import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.LaverHitting.Fusion
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.GenericTables
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# Escaping pairs for Mathias forcing relative to a selective coideal

For each pair, pure decision gives a condition below which one column of
a table is predense. Shrink once more to get a countable predense set of
conditions extending members of that column. The possible columns form
a set meeting every pair. If the table and the original condition belong
to the submodel, this set belongs to it too. Pick a column also in the
external hitting set, then take both the smaller condition and the
countable set in the submodel. Fusion treats all tables at once.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel PPointLimit RowHitting TrivialInPowerRows
open LaverHitting (definable2_predense)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H K s A B D X Y C i m c₀ c₁ θ : ZFSet.{u}}

/-- Every member of the set extends a condition in the chosen column. -/
private def Under (P : ForcingPoset V) (D i C : ZFSet.{u}) : Prop :=
  ∀ w ∈ C, ∃ a ∈ P.P, ZFSet.pair a i ∈ D ∧ P.Le w a

private theorem definable_under (P : ForcingPoset V) : Definable3 V (Under P) := by
  have hP := P.P_mem
  unfold Under
  zfdef [definable_le P]

private theorem exists_column (hH : Coideal V H) (hc : Digits c₀ c₁) (hA : HCond V H s A)
    (hD : D ∈ V) (ht : SetTable (coidealPoset hH) (c₀ ∪ c₁) D) (hm : m ∈ ZFSet.omega) :
    ∃ i ∈ ZFSet.omega, ZFSet.pair m i ∈ c₀ ∪ c₁ ∧ ∃ B ∈ H, B ⊆ A ∧
      ∃ C ∈ powersetIn V (coidealPoset hH).P, IsCountableIn V C ∧
        Under (coidealPoset hH) D i C ∧ IsPredenseBelow (coidealPoset hH) C (code s B) := by
  let P := coidealPoset hH
  have hP := P.P_mem
  obtain ⟨x, hx, hux⟩ := hc.zero.1.2 m hm
  obtain ⟨y, hy, huy⟩ := hc.one.1.2 m hm
  let j : Bool → ZFSet.{u} := fun b ↦ if b then x else y
  have hj (b : Bool) : ZFSet.pair m (j b) ∈ c₀ ∪ c₁ := by
    cases b
    · exact ZFSet.mem_union.mpr (.inr hy)
    · exact ZFSet.mem_union.mpr (.inl hx)
  have hω (b : Bool) : j b ∈ ZFSet.omega := by
    cases b
    · exact (ZFSet.pair_mem_prod.mp (hc.one.1.1 hy)).2
    · exact (ZFSet.pair_mem_prod.mp (hc.zero.1.1 hx)).2
  let E (b : Bool) := ZFSet.sep (fun a ↦ ZFSet.pair a (j b) ∈ D) P.P
  have he (b : Bool) : E b ∈ V := by
    have hi := trans (M := V) omega_mem (hω b)
    exact sep_mem_of_definable (by zfdef) hP
  obtain ⟨B, hB, hBA, b, hpr⟩ := hExists_colour hH hA E he fun r hr ↦ by
    obtain ⟨i, -, hi, a, ha, har, hai⟩ := ht r hr.mem_left m hm
    rcases ZFSet.mem_union.mp hi with hi | hi
    · obtain rfl := hux i hi
      exact ⟨true, a, ZFSet.mem_sep.mpr ⟨ha, hai⟩, har⟩
    · obtain rfl := huy i hi
      exact ⟨false, a, ZFSet.mem_sep.mpr ⟨ha, hai⟩, har⟩
  let F := ZFSet.sep (fun w ↦ ∃ a ∈ E b, P.Le w a) P.P
  have hF : F ∈ V := by
    have hEb := he b
    exact sep_mem_of_definable (by zfdef [definable_le P]) hP
  obtain ⟨Y, hY, hYB, C, hC, hCF, hCc, hCp⟩ :=
    hExists_countable hH hB hF fun r hr ↦ by
      obtain ⟨a, ha, w, hw, hwr, hwa⟩ := hpr r hr
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, a, ha, hwa⟩, hwr⟩
  refine ⟨_, hω b, hj b, _, hY.part, fun _ h ↦ hBA (hYB h), C,
    (mem_powersetIn hP).mpr ⟨hC, fun _ h ↦ ZFSet.sep_subset (hCF h)⟩, hCc, ?_, hCp⟩
  intro w hw
  obtain ⟨-, a, ha, hwa⟩ := ZFSet.mem_sep.mp (hCF hw)
  exact ⟨a, (ZFSet.mem_sep.mp ha).1, (ZFSet.mem_sep.mp ha).2, hwa⟩

/-- The set of attainable indices belongs to the submodel. A selected index has
a new infinite part and a countable predense set in the same submodel. -/
private theorem exists_column_param (hH : Coideal V H) :
    ∃ π ∈ V, ∀ θ K, Model V θ K → π ∈ K → Closed V H K ∧
      ∀ D ∈ K, D ⊆ ZFSet.prod (coidealPoset hH).P ZFSet.omega →
      ∀ s A, HCond V H s A → A ∈ K → ∀ c₀ c₁, Digits c₀ c₁ →
      SetTable (coidealPoset hH) (c₀ ∪ c₁) D → ∀ X : ZFSet.{u},
        (∀ W ∈ K, MeetsSet (c₀ ∪ c₁) W → ∃ i ∈ W, i ∈ X) →
        ∃ B ∈ H, B ∈ K ∧ B ⊆ A ∧ ∃ i ∈ X,
          ∃ C ∈ powersetIn V (coidealPoset hH).P, C ⊆ K ∧ Under (coidealPoset hH) D i C ∧
            IsPredenseBelow (coidealPoset hH) C (code s B) := by
  let P := coidealPoset hH
  let Z := powersetIn V (ZFSet.prod P.P ZFSet.omega)
  have hP := P.P_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hH' := hH.mem
  have hZ : Z ∈ V := powersetIn_mem (prod_mem hP hω)
  have hPP := powersetIn_mem hP
  have hpre := definable2_predense P
  have hco := definable1_isCountableIn (M := V)
  have hu := definable_under P
  have hc := dt_code (N := V) (.var 4) (.var 1)
  obtain ⟨c, hcv, hcl⟩ := exists_closed hH
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [Z, finSeqs ZFSet.omega, H])
    hω (by simp [hF, hH', hZ]) (R := fun ν ↦ ∃ B ∈ H, B ⊆ ν 3 ∧
      ∃ C ∈ powersetIn V P.P, IsCountableIn V C ∧ Under P (ν 1) (ν 0) C ∧
        IsPredenseBelow P C (code (ν 2) B)) (by zfdef [hpre, hco, hu, hc])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V)
    (domains := [Z, finSeqs ZFSet.omega, H, ZFSet.omega])
    (prod_mem hH' hPP) (by simp [hF, hH', hZ, hω])
    (R := fun ν ↦ ∃ B ∈ H, B ⊆ ν 3 ∧ ∃ C ∈ powersetIn V P.P, ν 0 = ZFSet.pair B C ∧
      IsCountableIn V C ∧ Under P (ν 1) (ν 4) C ∧ IsPredenseBelow P C (code (ν 2) B))
    (by zfdef [hpre, hco, hu, hc])
  refine ⟨_, pair_mem hcv (pair_mem h₁ h₂), fun θ K hm hπ ↦ ?_⟩
  obtain ⟨hcK, hπ'⟩ := hm.unpair hπ
  obtain ⟨h₁K, h₂K⟩ := hm.unpair hπ'
  have hcl' := hcl θ K hm hcK
  refine ⟨hcl', fun D hDK hD s A hA hAK c₀ c₁ hd ht X hit ↦ ?_⟩
  have hDZ : D ∈ Z := (mem_powersetIn (prod_mem hP hω)).mpr ⟨hm.trans hDK, hD⟩
  obtain ⟨i, hi, hix⟩ := hit _ (hT₁ θ K hm h₁K [D, s, A] (.cons ⟨hDK, hDZ⟩
    (.cons ⟨hcl'.seqs hA.seq, hA.seq⟩ (.cons ⟨hAK, hA.part⟩ .nil))))
    ⟨ZFSet.sep_subset, fun m hm' ↦ by
      obtain ⟨i, hi, hmi, h⟩ := exists_column hH hd hA (hm.trans hDK) ht hm'
      exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hmi⟩⟩
  obtain ⟨hi, B, hB, hBA, C, hC, hCc, hU, hCp⟩ := ZFSet.mem_sep.mp hi
  have hiK := hm.countable_subset (hm.omega_mem hDK) isCountableIn_omega hi
  obtain ⟨e, he, he'⟩ := hm.pick (hT₂ θ K hm h₂K [D, s, A, i] (.cons ⟨hDK, hDZ⟩
    (.cons ⟨hcl'.seqs hA.seq, hA.seq⟩ (.cons ⟨hAK, hA.part⟩ (.cons ⟨hiK, hi⟩ .nil)))))
    ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hB, hC⟩, B, hB, hBA, C, hC, rfl, hCc,
      hU, hCp⟩⟩
  obtain ⟨-, B, hB, hBA, C, hC, rfl, hCc, hU, hCp⟩ := ZFSet.mem_sep.mp he'
  obtain ⟨hBK, hCK⟩ := hm.unpair he
  exact ⟨B, hB, hBK, hBA, i, hix, C, hC, hm.countable_subset hCK hCc, hU, hCp⟩

/-- **Mathias forcing relative to a selective coideal preserves escapes.** -/
theorem coidealPoset_keepsEscape (hH : Coideal V H) : KeepsEscape V (coidealPoset hH) := by
  let P := coidealPoset hH
  by_cases hcount : IsCountableIn V P.P
  · exact (rowPreserving_of_countable (Q := P) hcount).keepsEscape
  have hP := P.P_mem
  have hinj := hasInjectionIn_trans omega_mem aleph1In_mem hP
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_aleph1_of_not_isCountableIn hP hcount)
  intro c₀ c₁ hc
  by_cases hne : MeetsSet (c₀ ∪ c₁) ZFSet.omega
  swap
  · intro _ _ _ _ _ _ _ _ h
    exact (hne h).elim
  obtain ⟨π, hπ, h⟩ := exists_column_param hH
  refine (ProperIteration.rowPreservingOn_of_param (Q := P) (e := c₀ ∪ c₁) (r := ∅) hinj hπ
    ?_).rowPreservingFor
  intro θ K hm hπK hPK hlK hEK _ X hX _ hit p hpK hp
  obtain ⟨hcl, hh⟩ := h θ K hm hπK
  obtain ⟨s, A, hA, rfl⟩ := (mem_coidealP hH).mp hp
  obtain ⟨f, hf, hfi⟩ := hm.elem.2.1
  let Z := ZFSet.prod P.P ZFSet.omega
  let T := ZFSet.sep (fun D ↦ D ⊆ Z ∧ SetTable P (c₀ ∪ c₁) D) K
  have hT : T ∈ V := by
    have hZ : Z ∈ V := prod_mem hP omega_mem
    have hE := hm.trans hEK
    have hl := P.le_mem
    refine sep_mem_of_definable ?_ hcl.mem
    unfold SetTable ForcingPoset.Le
    zfdef
  let R (n t B : ZFSet.{u}) := ∀ D ∈ T, ZFSet.pair D n ∈ f → ∃ i ∈ X,
    ∃ C ∈ powersetIn V P.P, C ⊆ K ∧ Under P D i C ∧ IsPredenseBelow P C (code t B)
  have hR : Definable3 V R := by
    have hK := hcl.mem
    have hPP := powersetIn_mem hP
    unfold R
    zfdef [definable_under P, definable2_predense P, dt_code (N := V) (.var 4) (.var 5)]
  have hstep (n : ℕ) (t Y) (_ : Node s A t) (hY : HCond V H t Y) (hYK : Y ∈ K) (_ : Y ⊆ A) :
      ∃ B ∈ H, B ∈ K ∧ B ⊆ Y ∧ R (zfNat n) t B := by
    by_cases he : ∃ D ∈ T, ZFSet.pair D (zfNat n) ∈ f
    · obtain ⟨D, hD, hDn⟩ := he
      obtain ⟨hDK, hD, ht⟩ := ZFSet.mem_sep.mp hD
      obtain ⟨B, hB, hBK, hBY, hr⟩ := hh D hDK hD t Y hY hYK _ _ hc ht X hit
      refine ⟨B, hB, hBK, hBY, fun D' hD' hD'n ↦ ?_⟩
      obtain rfl := hfi.2 _ hDK _ (ZFSet.mem_sep.mp hD').1 _ (zfNat_mem_omega n) hDn hD'n
      exact hr
    · exact ⟨Y, hY.part, hYK, fun _ h ↦ h, fun D hD hn ↦ (he ⟨D, hD, hn⟩).elim⟩
  obtain ⟨B, hB, hBA, hall⟩ := hcl.fusion hH hA (hcl.part s A hA hpK) hR
    (fun n t Y Z _ hY hZ _ hZY h D hD hn ↦ by
      obtain ⟨i, hi, C, hC, hCK, hU, hpre⟩ := h D hD hn
      exact ⟨i, hi, C, hC, hCK, hU, predense_mono P hpre (hY.le_shrink hH hZ hZY)⟩) hstep
  have hb := hA.le_shrink hH hB hBA
  refine ⟨_, hb, generic_of_tables hm hPK hne hb.mem_left ?_⟩
  intro D hDK hD ht r hr
  obtain ⟨n, hn, -⟩ := hfi.1.2 D hDK
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hfi.1.1 hn)).2
  obtain ⟨t, Y, -, hYr, -, -, hR'⟩ := hall n r hr
  obtain ⟨i, hi, C, -, hCK, hU, hpr⟩ := hR' D (ZFSet.mem_sep.mpr ⟨hDK, hD, ht⟩) hn
  obtain ⟨w, hw, u, hu, huY, huw⟩ := hpr _ (.refl hYr.mem_left)
  obtain ⟨a, ha, hai, hwa⟩ := hU w hw
  have hwK := hCK hw
  have hiK := hm.countable_subset (hm.omega_mem hDK) isCountableIn_omega
    (ZFSet.pair_mem_prod.mp (hD hai)).2
  have hnonempty : ∃ x, x ∈ K := ⟨D, hDK⟩
  obtain ⟨b, hbK, hb⟩ := hm.pick (PartitionTight.sep_mem_model hm hPK
    (R := fun b ↦ ZFSet.pair b i ∈ D ∧ ZFSet.pair w b ∈ P.le) (by bdef hnonempty))
    ⟨a, ZFSet.mem_sep.mpr ⟨ha, hai, hwa⟩⟩
  obtain ⟨hb, hbi, hwb⟩ := ZFSet.mem_sep.mp hb
  exact ⟨i, hi, b, hbK, hb, hbi, u, hu, huY.trans hYr, huw.trans hwb⟩

end TopologyByExample.Forcing.Mathias
