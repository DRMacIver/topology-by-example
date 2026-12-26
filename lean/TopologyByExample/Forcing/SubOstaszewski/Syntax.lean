/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SubOstaszewski.Internal
public import TopologyByExample.Forcing.LindelofCones.Syntax
import TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# A sentence for dense systems of neighbourhoods

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open PureDelta0 SparseAgreementIn TransitiveModel NeighbourhoodSystem

/-- `F` is the set of all finite sets of pairs in `κ × w`. -/
@[expose] public def FinAt (T : Set ZFSet.{u}) (w κ F : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, s ∈ F ↔ Below s κ w ∧ ∃ n ∈ w, HasInjectionIn T s n

public theorem fin_def (w κ F : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FinAt T (ρ w) (ρ κ) (ρ F)) :=
  PureFormula.all ((mem 0 (F + 1)).toPureFormula.iff
    ((delta0_below 0 (κ + 1) (w + 1)).toPureFormula.and
      (PureFormula.bex (w + 1) (PureFormula.hasInjectionIn 1 0))))

/-- `S` is the code of a function on `κ` whose values are relations between `w` and `κ`, and the
neighbourhoods of each point contain the point. -/
@[expose] public def CodeAt (w κ S : ZFSet.{u}) : Prop :=
  (∀ p ∈ S, ∃ a ∈ κ, ∃ r ∈ ran S, p = ZFSet.pair a r ∧ Below r w κ) ∧
  (∀ a ∈ κ, ∃ r ∈ ran S, ZFSet.pair a r ∈ S ∧ ∀ r' ∈ ran S, ZFSet.pair a r' ∈ S → r' = r) ∧
  ∀ a ∈ κ, ∀ n ∈ w, Nb S a n a

public theorem code_def (w κ S : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ CodeAt (ρ w) (ρ κ) (ρ S)) :=
  (ball S (bex (κ + 1) (bex_ran (S + 2) ((isPair 1 0 2).and
    (delta0_below 0 (w + 3) (κ + 3)))))).and
  ((ball κ (bex_ran (S + 1) ((pair_mem 1 0 (S + 2)).and
    (ball_ran (S + 2) ((pair_mem 2 0 (S + 3)).imp (eq 0 1)))))).and
  (ball κ (ball (w + 1) (delta0_nb (S + 2) 1 0 1))))

/-- Each value of `S` satisfies the condition for its stage. -/
@[expose] public def StagesAt (w κ E F S : ZFSet.{u}) : Prop :=
  ∀ d ∈ κ, ∀ y ∈ ran S, ZFSet.pair d y ∈ S → StageIn w κ E F d S y

public theorem stages_def (w κ E F S : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ StagesAt (ρ w) (ρ κ) (ρ E) (ρ F) (ρ S)) :=
  ball κ (ball_ran (S + 1) ((pair_mem 1 0 (S + 2)).imp
    ((delta0_stageIn.reindex fun | 0 => 1 | 1 => S + 2 | 2 => 0 | 3 => w + 2 | 4 => κ + 2
                                 | 5 => E + 2 | _ => F + 2).of_iff fun _ ↦ Iff.rfl)))

/-- Every uncountable subset of `κ` meets all neighbourhoods of all points above some `c ∈ κ`. -/
@[expose] public def DenseAt (T : Set ZFSet.{u}) (w κ S : ZFSet.{u}) : Prop :=
  ∀ Y ∈ T, Y ⊆ κ → ¬ HasInjectionIn T Y w → ∃ c ∈ κ, ∀ a ∈ κ, c ∈ a → ∀ n ∈ w, ∃ b ∈ Y, Nb S a n b

public theorem dense_def (w κ S : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ DenseAt T (ρ w) (ρ κ) (ρ S)) :=
  PureFormula.all ((subset 0 (κ + 1)).toPureFormula.imp
    ((PureFormula.hasInjectionIn 0 (w + 1)).not.imp
      (bex (κ + 1) (ball (κ + 2) ((mem 1 0).imp (ball (w + 3) (bex 3
        (delta0_nb (S + 5) 2 1 0)))))).toPureFormula))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ κ ∈ T, PureFormula.AlephAt T w κ ∧ ∃ F ∈ T, FinAt T w κ F ∧
    ∃ E ∈ T, E = ∅ ∧ ∃ S ∈ T, (CodeAt w κ S ∧ StagesAt w κ E F S) ∧ DenseAt T w κ S

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and
    (PureFormula.ex ((PureFormula.alephAt 1 0).and
      (PureFormula.ex ((fin_def 2 1 0).and
        (PureFormula.ex ((isEmpty 0).toPureFormula.and
          (PureFormula.ex (((code_def 4 3 0).and (stages_def 4 3 1 2 0)).toPureFormula.and
            (dense_def 4 3 0))))))))))

variable {M : Set ZFSet.{u}} [TransitiveModel M]

public theorem fin_iff {F : ZFSet.{u}} (hF : F ∈ M) :
    FinAt M ZFSet.omega (aleph1In M) F ↔
      F = nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hA := prod_mem (aleph1In_mem (M := M)) hw
  have hb (s : ZFSet.{u}) : Below s (aleph1In M) ZFSet.omega ↔
      s ⊆ ZFSet.prod (aleph1In M) ZFSet.omega :=
    forall_congr' fun p ↦ imp_congr_right fun _ ↦ ZFSet.mem_prod.symm
  have hf {s : ZFSet.{u}} (hs : s ∈ M) :
      (∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M s n) ↔ IsFiniteIn M s := by
    constructor
    · rintro ⟨n, hn, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact isFiniteIn_of_hasInjectionIn_zfNat hs h
    · rintro ⟨n, h⟩
      obtain ⟨g, hg, hgb⟩ := hasBijectionIn_symm (trans hw (zfNat_mem_omega n)) hs h
      exact ⟨_, zfNat_mem_omega n, g, hg, hgb.1⟩
  constructor
  · intro h
    ext s
    rw [mem_nsvFinSubsetsIn hA]
    constructor
    · intro hs
      have hsM := trans hF hs
      obtain ⟨h₁, h₂⟩ := (h s hsM).mp hs
      exact ⟨hsM, (hb s).mp h₁, (hf hsM).mp h₂⟩
    · rintro ⟨hsM, h₁, h₂⟩
      exact (h s hsM).mpr ⟨(hb s).mpr h₁, (hf hsM).mpr h₂⟩
  · rintro rfl s hs
    rw [mem_nsvFinSubsetsIn hA, and_iff_right hs, hb, hf hs]

public theorem code_iff {S : ZFSet.{u}} (hS : S ∈ M) :
    CodeAt ZFSet.omega (aleph1In M) S ↔ ZFSet.IsFunc (aleph1In M) (rows M) S ∧
      ∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega.{u}, Nb S a n a := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hA := prod_mem hw (aleph1In_mem (M := M))
  have hb (s : ZFSet.{u}) : Below s ZFSet.omega (aleph1In M) ↔
      s ⊆ ZFSet.prod ZFSet.omega (aleph1In M) :=
    forall_congr' fun p ↦ imp_congr_right fun _ ↦ ZFSet.mem_prod.symm
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    refine ⟨⟨fun p hp ↦ ?_, fun a ha ↦ ?_⟩, h₃⟩
    · obtain ⟨a, ha, r, hr, rfl, hrb⟩ := h₁ p hp
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn hA).mpr
        ⟨trans (ran_mem hS) hr, (hb r).mp hrb⟩⟩
    · obtain ⟨r, -, har, h⟩ := h₂ a ha
      exact ⟨r, har, fun r' h' ↦ h r' (mem_ran.mpr ⟨_, h'⟩) h'⟩
  · rintro ⟨h, h₃⟩
    refine ⟨fun p hp ↦ ?_, fun a ha ↦ ?_, h₃⟩
    · obtain ⟨a, ha, r, hr, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
      exact ⟨a, ha, r, mem_ran.mpr ⟨_, hp⟩, rfl, (hb r).mpr ((mem_powersetIn hA).mp hr).2⟩
    · obtain ⟨r, hr, hu⟩ := h.2 a ha
      exact ⟨r, mem_ran.mpr ⟨_, hr⟩, hr, fun r' _ h' ↦ hu r' h'⟩

public theorem stages_iff {S : ZFSet.{u}} (hS : ZFSet.IsFunc (aleph1In M) (rows M) S)
    (hself : ∀ a ∈ aleph1In M, ∀ n ∈ ZFSet.omega.{u}, Nb S a n a) :
    StagesAt ZFSet.omega (aleph1In M) ∅
      (nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)) S ↔ IsSystem (sys S) := by
  have h1 := aleph1In_mem (M := M)
  obtain ⟨o, ho⟩ : ∃ o : Ordinal.{u}, o.toZFSet = aleph1In M :=
    ⟨_, (isOrdinal_aleph1In (M := M)).toZFSet_rank_eq⟩
  have hsub {y : ZFSet.{u}} (hy : y ∈ rows M) : y ⊆ ZFSet.prod ZFSet.omega (aleph1In M) :=
    ((mem_powersetIn (prod_mem omega_mem h1)).mp hy).2
  have hnb {a n b : ZFSet.{u}} (h : Nb S a n b) : a ∈ aleph1In M ∧ b ∈ aleph1In M := by
    obtain ⟨ha, h⟩ := (nb_iff hS).mp h
    exact ⟨ha, (ZFSet.pair_mem_prod.mp (hsub (apply_mem_codomain hS ha) h)).2⟩
  have hlist (b : Ordinal.{u}) (h : Set Ordinal.{u}) : ¬ listed ∅ b h := fun ⟨_, hz, _⟩ ↦
    ZFSet.notMem_empty _ hz
  have key {d : Ordinal.{u}} (hd : d < o) {y : ZFSet.{u}} (hy : ZFSet.pair d.toZFSet y ∈ S) :
      StageIn ZFSet.omega (aleph1In M) ∅
        (nsvFinSubsetsIn M (ZFSet.prod (aleph1In M) ZFSet.omega)) d.toZFSet S y ↔
        IsRow (sys S) d := by
    have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
    have hyr := (ZFSet.pair_mem_prod.mp (hS.1 hy)).2
    have h := stageIn_iff (M := M) (o := o) (r := S) (H := ∅) (ho ▸ h1) hd
      (fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim) (ho ▸ hsub hyr)
      (fun _ _ _ h ↦ ho ▸ (hnb h).2) fun a ha n ↦ hself _
        (ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr (ha.trans hd)) _ (zfNat_mem_omega n)
    rw [ho] at h
    have hrow : sys S d = rowOf y := by
      rw [← apply_eq_of_mem (isFunction_of_isFunc hS) hy]
      funext n
      ext b
      refine ⟨?_, fun hb ↦ Or.inr ((nb_iff hS).mpr ⟨hdo, hb⟩)⟩
      rintro (rfl | hb)
      · exact ((nb_iff hS).mp (hself _ hdo _ (zfNat_mem_omega n))).2
      · exact ((nb_iff hS).mp hb).2
    rw [h, ← hrow]
    exact ⟨IsStage.isRow, fun h ↦ ⟨h.mem, h.le, h.anti, h.disjoint, h.sdiff,
      fun h ↦ (hlist _ _ h).elim, fun h ↦ (hlist _ _ h).elim⟩⟩
  constructor
  · intro h
    refine isSystem_sys (d := o) (fun a n b h ↦ ho ▸ (hnb h).1) fun d hd ↦ ?_
    have hdo : d.toZFSet ∈ aleph1In M := ho ▸ Ordinal.toZFSet_mem_toZFSet_iff.mpr hd
    obtain ⟨y, hy, -⟩ := hS.2 _ hdo
    exact (key hd hy).mp (h _ hdo y (mem_ran.mpr ⟨_, hy⟩) hy)
  · intro h d hd y _ hy
    obtain ⟨d, hdo, rfl⟩ := exists_toZFSet_eq (ho.symm ▸ hd)
    exact (key hdo hy).mpr (h d)

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ ExistsDenseSystemIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 := aleph1In_mem (M := M)
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, F, hF, hFs, _, _, rfl, S, hS, ⟨hc, hs⟩, hd⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    subst ek
    rw [fin_iff hF] at hFs
    subst hFs
    obtain ⟨hf, hself⟩ := (code_iff hS).mp hc
    exact ⟨S, hS, hf, hself, (stages_iff hf hself).mp hs, hd⟩
  · rintro ⟨S, hS, hf, hself, hs, hd⟩
    have hF := nsvFinSubsetsIn_mem (prod_mem h1 hw)
    exact ⟨_, hw, rfl, _, h1, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, hF, (fin_iff hF).mpr rfl, ∅,
      empty_mem M, rfl, S, hS, ⟨(code_iff hS).mpr ⟨hf, hself⟩, (stages_iff hf hself).mpr hs⟩, hd⟩

/-- A single closed sentence expresses the existence of a dense system of neighbourhoods in every
transitive model. -/
public theorem ExistsDenseSystemIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ ExistsDenseSystemIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end TopologyByExample.Forcing.SubOstaszewski
