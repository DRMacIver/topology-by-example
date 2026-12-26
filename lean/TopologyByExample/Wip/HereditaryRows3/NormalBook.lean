/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.StageRule
public import TopologyByExample.Wip.HereditaryRows3.StageTwins
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.IndependentSplitting.StageBook
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Ground
import TopologyByExample.Wip.HereditaryRows3.NormalFormula
import TopologyByExample.Wip.HereditaryRows3.StageSet
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HereditaryRows.FreeFormula
import all TopologyByExample.Forcing.HereditaryRows.StageRule

/-!
# An iteration of normal copies

There is a finite support iteration of length `ω₂` which uses at each stage a normal copy of Hechler
forcing or of the poset of finite free sets of a thin relation. The coding is the same at all
stages. Each listed thin relation is used at arbitrarily late stages, and so is Hechler forcing.

* `exists_coding`: codings in a model.
* `NormalBook`, `exists_normalBook`: the iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Every model has a coding. -/
theorem exists_coding {N : Set ZFSet.{u}} [TransitiveModel N] : ∃ J ∈ N, ∃ L ∈ N,
    Coding (aleph1In N) J L := by
  have h1 := aleph1In_mem (M := N)
  have hF : Hechler.FS.{u} ∈ N := Hechler.FS_mem
  have hQ := nsvFinSubsetsIn_mem h1
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hw := omega_mem (M := N)
  obtain ⟨Q, hQe⟩ : ∃ Q, Q = nsvFinSubsetsIn N (aleph1In N) := ⟨_, rfl⟩
  have hQi : HasInjectionIn N (nsvFinSubsetsIn N (aleph1In N)) (aleph1In N) :=
    hasInjectionIn_nsvFinSubsetsIn h1 h1 isCardinalIn_aleph1In omega_subset_aleph1In
      (hasInjectionIn_refl h1)
  rw [← hQe] at hQ hQi
  have hQm {a : ZFSet.{u}} : a ∈ Q ↔ a ⊆ aleph1In N ∧ {x | x ∈ a}.Finite := by
    rw [hQe, mem_nsvFinSubsetsIn h1]
    refine ⟨fun ⟨_, h2, h3⟩ ↦ ⟨h2, CohenSymmetry.finite_out h3⟩, fun ⟨h2, h3⟩ ↦ ?_⟩
    obtain ⟨b, hb, hbf, hbm⟩ := CohenSymmetry.realise_finite (M := N) h3 fun x hx ↦
      TransitiveModel.trans h1 (h2 hx)
    obtain rfl : b = a := ZFSet.ext hbm
    exact ⟨hb, h2, hbf⟩
  have hsq : HasInjectionIn N (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) :=
    hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In
  have hFi : HasInjectionIn N Hechler.FS.{u} (aleph1In N) :=
    hasInjectionIn_trans hF hw h1 isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hw omega_subset_aleph1In)
  have hQF := prod_mem hQ hF
  have hQFi : HasInjectionIn N (ZFSet.prod Q Hechler.FS) (aleph1In N) :=
    hasInjectionIn_trans hQF (prod_mem h1 h1) h1 (hasInjectionIn_prod_map hQ hF h1 h1 hQi hFi) hsq
  let C := ZFSet.prod (ZFSet.prod Q Hechler.FS) (aleph1In N)
  have hC : C ∈ N := prod_mem hQF h1
  have hz : ZFSet.pair (ZFSet.pair ∅ ∅) ∅ ∈ C := ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hQm.mpr ⟨ZFSet.empty_subset _, by simp⟩, empty_mem_finSeqs_omega⟩, h0⟩
  obtain ⟨E, hE, hEf, hEs, hE0⟩ := Hechler.exists_pointed h1 hC h0 hz
    (hasSurjectionIn_of_hasInjectionIn hC h1 hz (hasInjectionIn_trans hC (prod_mem h1 h1) h1
      (hasInjectionIn_prod_map hQF h1 h1 h1 hQFi (hasInjectionIn_refl h1)) hsq))
  let J := ZFSet.sep (fun p ↦ ∃ ζ ∈ aleph1In N, ∃ a ∈ Q, ∃ i ∈ aleph1In N,
    p = ZFSet.pair ζ (ZFSet.pair a i) ∧ ∃ s ∈ Hechler.FS.{u},
      ZFSet.pair ζ (ZFSet.pair (ZFSet.pair a s) i) ∈ E)
        (ZFSet.prod (aleph1In N) (ZFSet.prod Q (aleph1In N)))
  let L := ZFSet.sep (fun p ↦ ∃ ζ ∈ aleph1In N, ∃ s ∈ Hechler.FS.{u}, ∃ i ∈ aleph1In N,
    p = ZFSet.pair ζ (ZFSet.pair s i) ∧ ∃ a ∈ Q,
      ZFSet.pair ζ (ZFSet.pair (ZFSet.pair a s) i) ∈ E)
        (ZFSet.prod (aleph1In N) (ZFSet.prod Hechler.FS (aleph1In N)))
  have hJ : J ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 (prod_mem hQ h1))
  have hL : L ∈ N := sep_mem_of_definable (by zfdef) (prod_mem h1 (prod_mem hF h1))
  have hEd {ζ a s i : ZFSet.{u}} (h : ZFSet.pair ζ (ZFSet.pair (ZFSet.pair a s) i) ∈ E) :
      ζ ∈ aleph1In N ∧ a ∈ Q ∧ s ∈ Hechler.FS.{u} ∧ i ∈ aleph1In N := by
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hEf.1 h)
    obtain ⟨h2, h3⟩ := ZFSet.pair_mem_prod.mp h2
    obtain ⟨h2, h4⟩ := ZFSet.pair_mem_prod.mp h2
    exact ⟨h1, h2, h4, h3⟩
  have hJm {ζ a i : ZFSet.{u}} : ZFSet.pair ζ (ZFSet.pair a i) ∈ J ↔
      ∃ s, ZFSet.pair ζ (ZFSet.pair (ZFSet.pair a s) i) ∈ E := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨s, h⟩ ↦ ?_⟩
    · rintro ⟨-, ζ', -, a', -, i', -, hp, s, -, h⟩
      obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨s, h⟩
    · obtain ⟨h2, h3, h4, h5⟩ := hEd h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h2, ZFSet.pair_mem_prod.mpr ⟨h3, h5⟩⟩, ζ, h2, a, h3, i, h5,
        rfl, s, h4, h⟩
  have hLm {ζ s i : ZFSet.{u}} : ZFSet.pair ζ (ZFSet.pair s i) ∈ L ↔
      ∃ a, ZFSet.pair ζ (ZFSet.pair (ZFSet.pair a s) i) ∈ E := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨a, h⟩ ↦ ?_⟩
    · rintro ⟨-, ζ', -, s', -, i', -, hp, a, -, h⟩
      obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact ⟨a, h⟩
    · obtain ⟨h2, h3, h4, h5⟩ := hEd h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨h2, ZFSet.pair_mem_prod.mpr ⟨h4, h5⟩⟩, ζ, h2, s, h4, i, h5,
        rfl, a, h3, h⟩
  have hu := (isFunction_of_isFunc hEf).2
  refine ⟨J, hJ, L, hL, fun ζ hζ ↦ ?_, fun a ha haf s hs i hi ↦ ?_, fun ζ a a' i i' h h' ↦ ?_,
    fun ζ s s' i i' h h' ↦ ?_, hJm.mpr ⟨_, hE0⟩, hLm.mpr ⟨_, hE0⟩⟩
  · obtain ⟨c, hc, -⟩ := hEf.2 ζ hζ
    obtain ⟨p, hp, i, hi, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hEf.1 hc)).2
    obtain ⟨a, ha, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ⟨a, (hQm.mp ha).1, (hQm.mp ha).2, s, hs, i, hi, hJm.mpr ⟨s, hc⟩, hLm.mpr ⟨a, hc⟩⟩
  · obtain ⟨ζ, hζ, h⟩ := hEs _ (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hQm.mpr ⟨ha, haf⟩, hs⟩, hi⟩)
    exact ⟨ζ, hζ, hJm.mpr ⟨s, h⟩, hLm.mpr ⟨a, h⟩⟩
  · obtain ⟨s, h⟩ := hJm.mp h
    obtain ⟨s', h'⟩ := hJm.mp h'
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp (hu _ _ _ h h')
    exact ⟨(ZFSet.pair_inj.mp h2).1, h3⟩
  · obtain ⟨a, h⟩ := hLm.mp h
    obtain ⟨a', h'⟩ := hLm.mp h'
    obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp (hu _ _ _ h h')
    exact ⟨(ZFSet.pair_inj.mp h2).2, h3⟩

/-- An iteration of normal copies for one coding. -/
structure NormalBook (M : CTM.{u}) (B : Book M) (J L Q : ZFSet.{u}) : Prop where
  J_mem : J ∈ M.carrier
  L_mem : L ∈ M.carrier
  Q_mem : Q ∈ M.carrier
  coding : Coding (aleph1In M.carrier) J L
  finite : ∀ a, a ∈ Q ↔ a ⊆ aleph1In M.carrier ∧ {x | x ∈ a}.Finite
  stage : ∀ α, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
    IsStage (M.extend _ hK).carrier (aleph1In M.carrier) J L Q (B.rel hα K)
  late : ∃ H ∈ M.carrier, H ⊆ aleph2In M.carrier ∧ (∀ γ ∈ aleph2In M.carrier, ∃ α ∈ H, γ ∈ α) ∧
    ∀ α ∈ H, ∀ hα : α ∈ aleph2In M.carrier, ∀ K, ∀ hK : IsGeneric (B.poset (B.index_lt hα)) K,
      ∃ e φ, Hechler.NormalCopy (M.extend _ hK).carrier (aleph1In M.carrier) L (B.rel hα K) e φ

section Rule

/-- The rule for the iteration. No relation is nice. -/
private noncomputable def rule (M : Set ZFSet.{u}) [TransitiveModel M]
    (Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop) : StageRule.{u} where
  data := ⟨aleph1In M, idFunc (aleph1In M), aleph1In M, ∅, ∅⟩
  finite := ∅
  questions := ∅
  settling := False
  default := Φ
  param := Hechler.FS

private theorem rule_in {M : Set ZFSet.{u}} [TransitiveModel M]
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} : (rule M Φ).In M where
  data := ⟨aleph1In_mem, idFunc_mem aleph1In_mem, aleph1In_mem, empty_mem M, empty_mem M,
    (isBijection_idFunc _).1.1⟩
  index := rfl
  finite := empty_mem M
  questions := empty_mem M
  param := Hechler.FS_mem

private theorem not_nice {M : Set ZFSet.{u}} [TransitiveModel M]
    {Φ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} {N : Set ZFSet.{u}} {S : ZFSet.{u}} :
    ¬(rule M Φ).IsNice N S := by
  rintro ⟨c, -, e, -, -, h | h⟩
  · obtain ⟨z, hz, -⟩ := h.1.label.2 ∅ (omega_subset_aleph1In ZFSet.omega_zero)
    exact ZFSet.notMem_empty _ (ZFSet.pair_mem_prod.mp (h.1.label.1 hz)).2
  · exact h.1

end Rule

/-- **The iteration.** Over a model of the generalised continuum hypothesis there is an iteration of
normal copies. All stages are ccc, and in the extension each relation on `ω₁` has an uncountable set
which is free or bounded. -/
theorem exists_normalBook (M : CTM.{u}) (hGCH : GCHIn M.carrier) : ∃ B : Book M, ∃ J L Q,
    NormalBook M B J L Q ∧ (∀ α ∈ aleph2In M.carrier, B.Good α) ∧
      ∃ r : StageRule.{u}, r.In M.carrier ∧ r.Governs B := by
  have hCH := gchIn_implies_chIn hGCH
  have h1 := aleph1In_mem (M := M.carrier)
  obtain ⟨J, hJ, L, hL, hc⟩ := exists_coding (N := M.carrier)
  obtain ⟨Q, hQe⟩ : ∃ Q, Q = nsvFinSubsetsIn M.carrier (aleph1In M.carrier) := ⟨_, rfl⟩
  have hQ : Q ∈ M.carrier := hQe ▸ nsvFinSubsetsIn_mem h1
  have hQm (a : ZFSet.{u}) : a ∈ Q ↔ a ⊆ aleph1In M.carrier ∧ {x | x ∈ a}.Finite := by
    rw [hQe, mem_nsvFinSubsetsIn h1]
    refine ⟨fun ⟨_, h2, h3⟩ ↦ ⟨h2, CohenSymmetry.finite_out h3⟩, fun ⟨h2, h3⟩ ↦ ?_⟩
    obtain ⟨b, hb, hbf, hbm⟩ := CohenSymmetry.realise_finite (M := M.carrier) h3 fun x hx ↦
      TransitiveModel.trans h1 (h2 hx)
    obtain rfl : b = a := ZFSet.ext hbm
    exact ⟨hb, h2, hbf⟩
  obtain ⟨Φ, hΦ, hΦs⟩ := Hechler.exists_property.{u}
  obtain ⟨Φ₁, _, hΦ₁, -, hF⟩ := FreePoset.exists_property.{u}
  obtain ⟨Φ₂, hΦ₂, hF₂⟩ := FreePoset.exists_normal_property.{u}
  obtain ⟨Φ₃, hΦ₃, hF₃⟩ := Hechler.exists_normal_property.{u}
  -- the variables are `ω, FS, Q, L, J, R, S, O`
  have h2 := (PureDelta0.isEmpty.{u} 6).toPureFormula.not.and
    (hΦ₁.reindex (fun | 0 => 5 | 1 => 6 | 2 => 7 | _ => 0))
  obtain ⟨Θ, hΘ, hΘs⟩ := StageRule.exists_coded 5 ((h2.and hΦ₂).or (h2.not.and hΦ₃))
  let l : List ZFSet.{u} := [J, L, Q, Hechler.FS, ZFSet.omega]
  have hl : ∀ a ∈ l, a ∈ M.carrier := by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hJ, hL, hQ, Hechler.FS_mem, omega_mem⟩
  let Copy (N : Set ZFSet.{u}) [TransitiveModel N] (R S : ZFSet.{u}) : Prop :=
    ((S ≠ ∅ ∧ FreePoset.Thin N S) ∧ ∃ e ∈ N, FreePoset.IsCopy (FreePoset.freeParts N S)
      (FreePoset.promises N S) R (aleph1In N) e ∧ ∃ φ ∈ N, FreePoset.Normal
        (FreePoset.freeParts N S) (FreePoset.boundedSets N S) (FreePoset.promises N S) (aleph1In N)
          Q J e φ) ∨
    (¬(S ≠ ∅ ∧ FreePoset.Thin N S) ∧ ∃ e ∈ N, Hechler.IsCopy N R (aleph1In N) e ∧ ∃ φ ∈ N,
      Hechler.Normal (funsIn N Hechler.FS ZFSet.omega) (aleph1In N) L e φ)
  have hsp (N : Set ZFSet.{u}) [TransitiveModel N] (hMN : M.carrier ⊆ N) (R S : ZFSet.{u})
      (hS : S ∈ N) : (Θ N (envCons (StageRule.code l) (Avoid.env R S (aleph1In N)
        (StageRule.code l))) ↔ Copy N R S) := by
    refine (hΘs N l rfl (fun a ha ↦ hMN (hl a ha)) _).trans ?_
    let v := StageRule.push l (Avoid.env R S (aleph1In N) (StageRule.code l))
    have hT : Φ₁ N (v ∘ fun | 0 => 5 | 1 => 6 | 2 => 7 | _ => 0) ↔ FreePoset.Thin N S :=
      (hF N _ hS rfl rfl).1
    exact or_congr (and_congr (and_congr Iff.rfl hT) (hF₂ N v rfl rfl hS))
      (and_congr (not_congr (and_congr Iff.rfl hT)) (hF₃ N v rfl rfl))
  have hΘ' := hΘ.reindex (fun | 0 => 3 | i + 1 => i)
  have hcomp (R S O c : ZFSet.{u}) : (Avoid.env R S O c ∘ fun | 0 => 3 | i + 1 => i :
      ℕ → ZFSet.{u}) = envCons c (Avoid.env R S O c) := by
    funext i
    cases i <;> rfl
  obtain ⟨B, hB1, hB2⟩ := Book.exists_companions M hGCH hΘ' (StageRule.code_mem l hl)
    fun B α hα K hK S hS hSs ↦ by
      have ha := B.aleph1_stage (B.index_lt hα) hK
      have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
      have hCHK := B.chIn_stage hCH hα hK
      suffices h : ∃ R ∈ (M.extend _ hK).carrier,
          R ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∧
            Copy (M.extend _ hK).carrier R S by
        obtain ⟨R, hR, hRs, h⟩ := h
        refine ⟨R, hR, hRs, ?_⟩
        rw [hcomp, ← ha]
        exact (hsp _ hMK R S hS).mpr h
      by_cases h2 : S ≠ ∅ ∧ FreePoset.Thin (M.extend _ hK).carrier S
      · obtain ⟨R, hR, hRs, h⟩ := FreePoset.exists_normal hCHK h2.2 (ha.symm ▸ hc) (hMK hJ)
          (hMK hQ) fun a ↦ ha.symm ▸ hQm a
        exact ⟨R, hR, ha ▸ hRs, .inl ⟨h2, h⟩⟩
      · obtain ⟨R, hR, hRs, h⟩ := Hechler.exists_normal hCHK (ha.symm ▸ hc) (hMK hL)
        exact ⟨R, hR, ha ▸ hRs, .inr ⟨h2, h⟩⟩
  have hlist {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K) :
      B.listed (B.index_lt hα) F K ∈ (M.extend _ hK).carrier :=
    fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem) hF
      (genericSet_mem_genericExtension _ hK.toIsFilter)
  have hcopy {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
      (hF : F ∈ fsNicePreorders M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K)
      (h : (Θ (M.extend _ hK).carrier) (Avoid.env (B.rel hα K) (B.listed (B.index_lt hα) F K)
        (aleph1In M.carrier) (StageRule.code l) ∘ fun | 0 => 3 | i + 1 => i)) :
      Copy (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K) := by
    rw [hcomp, ← B.aleph1_stage (B.index_lt hα) hK] at h
    exact (hsp (M.extend _ hK).carrier (subset_genericExtension _ hK.one_mem) _ _
      (hlist hα hF hK)).mp h
  let r := rule M.carrier Φ
  have hr : r.In M.carrier := rule_in
  have hused {α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K)
      (h : Copy (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K)) :
      r.Companion (M.extend _ hK).carrier (B.rel hα K) (B.listed (B.index_lt hα) F K) := by
    rcases h with ⟨h2, e, he, h3, -⟩ | ⟨h2, e, he, h3, -⟩
    · exact .inr (.inl ⟨h2, e, he, h3⟩)
    · exact .inr (.inr ⟨⟨not_nice, h2⟩, (hΦs _ _ _).mpr ⟨e, he, h3⟩⟩)
  have hG : r.Governs B := by
    refine ⟨fun α hα ↦ ?_, fun F hF γ hγ ↦ ?_, fun F hF γ hγ h ↦ ?_⟩
    · obtain ⟨F, hF, h⟩ := hB1 α hα
      exact ⟨F, hF, fun K hK ↦ hused hα hK (hcopy hα hF hK (h K hK))⟩
    · obtain ⟨α, hα, hγα, h⟩ := hB2 F hF γ hγ
      exact ⟨α, hα, hγα, fun K hK ↦ hused hα hK (hcopy hα hF hK (h K hK))⟩
    · obtain ⟨α, hα, hγα, -⟩ := hB2 F hF γ hγ
      obtain ⟨K, hK, -⟩ := exists_generic M (B.poset (B.index_lt hα))
        (B.poset (B.index_lt hα)).one_mem_P
      exact (not_nice (h α hα hγα K hK)).elim
  have hsub {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (K : Set ZFSet.{u}) :
      B.rel hα K ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) :=
    IndependentSplitting.rel_subset B hα K
  have hhech {α S : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) {K : Set ZFSet.{u}}
      (hK : IsGeneric (B.poset (B.index_lt hα)) K)
      (hS : ¬(S ≠ ∅ ∧ FreePoset.Thin (M.extend _ hK).carrier S))
      (h : Copy (M.extend _ hK).carrier (B.rel hα K) S) : ∃ e φ, Hechler.NormalCopy
        (M.extend _ hK).carrier (aleph1In M.carrier) L (B.rel hα K) e φ := by
    have ha := B.aleph1_stage (B.index_lt hα) hK
    rcases h with ⟨h2, -⟩ | ⟨-, e, he, h3, φ, -, h4⟩
    · exact (hS h2).elim
    · rw [ha] at h3 h4
      exact ⟨e, φ, ha, hsub hα K, he, h3, h4⟩
  refine ⟨B, J, L, Q, ⟨hJ, hL, hQ, hc, hQm, fun α hα K hK ↦ ?_, ?_⟩, ?_, r, hr, hG⟩
  · have ha := B.aleph1_stage (B.index_lt hα) hK
    obtain ⟨F, hF, h⟩ := hB1 α hα
    have h2 := hcopy hα hF hK (h K hK)
    by_cases h3 : B.listed (B.index_lt hα) F K ≠ ∅ ∧
        FreePoset.Thin (M.extend _ hK).carrier (B.listed (B.index_lt hα) F K)
    · rcases h2 with ⟨-, e, he, h4, φ, -, h5⟩ | ⟨h4, -⟩
      · rw [ha] at h4 h5
        exact .inl ⟨_, e, φ, ha, h3.2, hsub hα K, he, h4, h5⟩
      · exact (h4 h3).elim
    · exact .inr (hhech hα hK h3 h2)
  · obtain ⟨F, hF, hF0⟩ := Book.exists_listed_empty M
    obtain ⟨H, hH, hHe⟩ := B.exists_stage_set hΘ' (StageRule.code_mem l hl) hF
    have h2M := aleph2In_mem (M := M.carrier)
    refine ⟨ZFSet.sep (· ∈ aleph2In M.carrier) H, sep_mem_of_definable
      (((PureDelta0.mem 0 1).toDefinable1 (M := M.carrier) [aleph2In M.carrier]
        (by simp [h2M])).of_iff fun _ _ ↦ Iff.rfl) hH, fun α hα ↦ (ZFSet.mem_sep.mp hα).2,
        fun γ hγ ↦ ?_, fun α hαH hα K hK ↦ ?_⟩
    · obtain ⟨α, hα, hγα, h⟩ := hB2 F hF γ hγ
      exact ⟨α, ZFSet.mem_sep.mpr ⟨(hHe α hα).mpr h, hα⟩, hγα⟩
    · exact hhech hα hK (fun h ↦ h.1 (hF0 B α (B.index_lt hα) K))
        (hcopy hα hF hK ((hHe α hα).mp (ZFSet.mem_sep.mp hαH).1 K hK))
  · refine hG.good hr fun α hα K hK h ↦ ?_
    obtain ⟨e, he, h3⟩ := (hΦs _ _ _).mp h
    have ha := B.aleph1_stage (B.index_lt hα) hK
    rw [← ha] at h3
    have h0 : (∅ : ZFSet.{u}) ∈ aleph1In (M.extend _ hK).carrier :=
      omega_subset_aleph1In ZFSet.omega_zero
    have hRs := ha.symm ▸ hsub hα K
    have hR : B.rel hα K ∈ (M.extend _ hK).carrier :=
      fsEvalRel_mem_ext (N := (M.extend _ hK).carrier) (subset_genericExtension _ hK.one_mem)
        (Book.name_mem hα) (genericSet_mem_genericExtension _ hK.toIsFilter)
    let P : ForcingPoset (M.extend _ hK).carrier := ⟨aleph1In (M.extend _ hK).carrier, B.rel hα K,
      ∅, aleph1In_mem, hR, empty_mem _, h0, hRs, fun ξ ↦ h3.refl, fun ξ η ζ h1 h2 ↦
        h3.trans (ZFSet.pair_mem_prod.mp (hRs h1)).1 (ZFSet.pair_mem_prod.mp (hRs h1)).2
          (ZFSet.pair_mem_prod.mp (hRs h2)).2 h1 h2, fun ξ ↦ h3.le_zero h0⟩
    refine ⟨fun ξ ↦ h3.refl, fun ξ ↦ h3.le_zero h0, fun ξ h1 η h2 ζ h4 ↦ h3.trans h1 h2 h4,
      fun A hA hAW hanti ↦ isSigmaCentredIn_implies_hasCCC P (h3.isSigmaCentredIn rfl rfl he) A hA
        ⟨hAW, fun p hp q hq hpq hc ↦ hanti p hp q hq hpq hc⟩⟩

end TopologyByExample.Forcing
