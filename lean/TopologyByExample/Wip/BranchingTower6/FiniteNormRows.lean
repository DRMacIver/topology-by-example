/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Proper
public import TopologyByExample.Forcing.TrivialInPowerRows.Escape
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Internal.ElementarySeparation
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.SouslinFree.Countable.ProperStep

/-!
# The forcing with good families keeps finite rows

Let every row of a relation on the natural numbers be finite. Given a name of a set which meets
each row, a condition and a row, there is an extension with the same stem which decides a member of
this row in the named set. The numbers which can be decided in this way form a set in each
elementary submodel containing the condition and the name, and this set meets all rows. So it
contains a member of every set `H` which meets all such sets, and extensions with the same stem in
the submodel force that `H` meets the named set. A fusion of such extensions is a generic condition
which forces this for all names in the submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel RowHitting LaverHitting
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem
open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N E D H e : ZFSet.{u}} {p q r C : Pre}
  {o t : Finset ℕ}

/-- **Limits which meet countably many requirements.** Let `Req E` be open for the members `E` of
the countable set `N`, and let every condition in `N` have extensions in `N` with the same stem
all of whose later parts satisfy it. Then some condition with the given stem forces that parts
satisfying each requirement occur. -/
theorem exists_limit_requirements (hNV : N ∈ V) (hNc : IsCountableIn V N)
    (hcl : OpClosed (fun C ↦ cd C ∈ N)) {Req : ZFSet.{u} → Pre → Prop}
    (hReq : DefinablePred V (fun ρ ↦ Req (ρ 0) (dp (ρ 1)))) (hopen : ∀ E ∈ N, IsOpenIn V (Req E))
    (hdense : ∀ E ∈ N, ∀ C t, cd C ∈ N → FCond C t →
      ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ AllIn (Req E) C' t)
    (hp : cd p ∈ N) (hpo : FCond p o) :
    ∃ q, RealP V q ∧ FCond q o ∧ FLe q p ∧ ∀ E ∈ N, ∀ r t, RealP V r → FCond r t → FLe r q →
      ∃ u ∈ r.S, Req E (above u r) := by
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hp hNc
  have hreal (C : Pre) (hC : cd C ∈ N) : RealP V C := realP_iff.mpr (trans hNV hC)
  let D (i : ℕ) (t : Finset ℕ) (C : Pre) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
    de ℕ n ≤ i → ZFSet.pair n E ∈ e → AllIn (Req E) C t
  have hD : DefinablePred V (fun ρ ↦ D (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 1)) (dp (ρ 0))) := by
    have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) ≤ de ℕ (ρ 4)) := by rdef
    have h2 : DefinablePred V (fun ρ ↦ AllIn (Req (ρ 0)) (dp (ρ 2)) (de (Finset ℕ) (ρ 3))) := by
      have hR : Definable2 V (fun x y ↦ Req x (dp y)) := hReq
      have hc : DefTerm V (fun ρ ↦ cd (above (de (Finset ℕ) (ρ 0)) (dp (ρ 3)))) :=
        .cd (by pdef)
      have h : DefinablePred V (fun ρ ↦ Req (ρ 1) (above (de (Finset ℕ) (ρ 0)) (dp (ρ 3)))) :=
        (hR.app (.var 1) hc).of_iff fun _ _ ↦ by simp only [dp_cd]
      unfold AllIn
      pdef [h]
    have h3 : DefinablePred V (fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ e) := by zfdef
    exact .ball' (.const omega_mem) (.ball' (.const hNV) (h1.imp (h3.imp h2)))
  have hcd : DefP V (fun C ↦ cd C ∈ N) := by
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    unfold DefP
    zfdef [h1]
  obtain ⟨P, w, h0, hf, hKP, hG, hPt, hw⟩ := exists_decided_fusion hcd hreal hcl hD
    (fun i t C C' _ hC' _ hc hle h n hn E hE h1 h2 ↦
      (h n hn E hE h1 h2).mono (hopen E hE) (hreal _ hC') hc hle)
    (fun i t C hC hCt ↦ by
      have key (j : ℕ) : ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
          ∀ E ∈ N, de ℕ n < j → ZFSet.pair n E ∈ e → AllIn (Req E) C' t := by
        induction j with
        | zero => exact ⟨C, hC, hCt, .refl C, fun _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ j ih =>
          obtain ⟨C₁, h1, h2, h3, h4⟩ := ih
          obtain ⟨E, hjE⟩ := hen.1.2 _ (en_mem_omega j)
          have hE : E ∈ N := (ZFSet.pair_mem_prod.mp (hen.1.1 hjE.1)).2
          obtain ⟨d', hd', h1', h2', h3'⟩ := hdense E hE C₁ t h1 h2
          refine ⟨d', hd', h1', h2'.trans h3, fun n hn E' hE' hnj hnE' ↦ ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hnj with hnj | hnj
          · exact (h4 n hn E' hE' hnj hnE').mono (hopen E' hE') (hreal _ hd') h1' h2'
          · rw [← en_de (α := ℕ) hn, hnj] at hnE'
            rwa [(isFunction_of_isFunc hen.1).2 _ _ _ hnE' hjE.1]
      obtain ⟨C', h1, h2, h3, h4⟩ := key (i + 1)
      exact ⟨C', h1, h2, h3, fun n hn E hE hni ↦ h4 n hn E hE (Nat.lt_succ_of_le hni)⟩)
    hp hpo
  have hq : RealP V (limit P w o Set.univ) :=
    realP_limit hPt hw (STerm.real (.setOf (P := fun _ _ ↦ True) (.prop' _)))
  refine ⟨_, hq, hf.limit_cond fun n ↦ ⟨n, trivial, le_rfl⟩, h0 ▸ hf.limit_le _ 0,
    fun E hE r v hr hrv hrq ↦ ?_⟩
  obtain ⟨n, hn, hnE⟩ := hen.2 E hE
  obtain ⟨i, -, hni, u, hu, s, -, -, hlow, hne, hsp, hle⟩ := hf.exists_node hrv hrq (de ℕ n)
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  have hR := hG j _ hlow (fun _ ↦ lt_of_mem_low) n hn E hE (by omega) hnE s hsp hne.symm
  exact ⟨u, hu, hopen E hE _ _ u hR (hr.above u) (hrv.above hu) hle⟩

/-! ### Names of sets which meet finite rows -/

/-- Every row of the relation has finitely many members among the natural numbers. -/
@[expose] def HasFiniteRows (e : ZFSet.{u}) : Prop :=
  ∀ m ∈ (ZFSet.omega : ZFSet.{u}), {i | i ∈ (ZFSet.omega : ZFSet.{u}) ∧ ZFSet.pair m i ∈ e}.Finite

/-- Two injections give a relation with finite rows. -/
theorem _root_.TopologyByExample.Forcing.TrivialInPowerRows.Digits.hasFiniteRows
    {c₀ c₁ : ZFSet.{u}} (h : TrivialInPowerRows.Digits c₀ c₁) : HasFiniteRows (c₀ ∪ c₁) := by
  intro m hm
  obtain ⟨i, -, hi⟩ := h.zero.1.2 m hm
  obtain ⟨j, -, hj⟩ := h.one.1.2 m hm
  refine (Set.toFinite {i, j}).subset fun k ⟨_, hk⟩ ↦ ?_
  rcases ZFSet.mem_union.mp hk with hk | hk
  exacts [.inl (hi k hk), .inr (hj k hk)]

/-- Some extension of `C` with the stem `t` puts the number `i` into the set named by `D`, in all
later parts. -/
private def Puts (V : Set ZFSet.{u}) [TransitiveModel V] (D i : ZFSet.{u}) (C : Pre)
    (t : Finset ℕ) : Prop :=
  ∃ d, RealP V d ∧ FCond d t ∧ FLe d C ∧ AllIn (Under V (column (fkPoset V) D i)) d t

private theorem column_subset {Q : ForcingPoset V} {i : ZFSet.{u}} : column Q D i ⊆ Q.P :=
  ZFSet.sep_subset

/-- **Pure decision for finite rows.** -/
private theorem exists_puts (he : HasFiniteRows e) (hD : D ∈ V) (hDt : SetTable (fkPoset V) e D)
    (hC : RealP V C) (hCt : FCond C t) {m : ZFSet.{u}} (hm : m ∈ (ZFSet.omega : ZFSet.{u})) :
    ∃ i ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair m i ∈ e ∧ Puts V D i C t := by
  obtain ⟨k, f, hf⟩ := (he m hm).fin_embedding
  have hmem (v : Fin k) : f v ∈ (ZFSet.omega : ZFSet.{u}) ∧ ZFSet.pair m (f v) ∈ e :=
    (Set.ext_iff.mp hf (f v)).mp (Set.mem_range_self v)
  let g (v : ℕ) : ZFSet.{u} := if h : v < k then f ⟨v, h⟩ else ∅
  have hgV (v : ℕ) : g v ∈ V := by
    unfold g
    split
    exacts [trans omega_mem (hmem _).1, empty_mem V]
  obtain ⟨d, hd, hdt, hdC, v, hv, h⟩ := exists_pure_decision (k := k)
    (E := fun v ↦ Under V (column (fkPoset V) D (g v)))
    (fun v ↦ def_under (.const (column_mem _ hD (hgV v))) (.dp (.var 0)))
    (fun v ↦ isOpenIn_under column_subset) (fun r u hr hru _ ↦ by
      obtain ⟨i, hi, hmi, a, ha, har, haD⟩ := hDt _ (cd_mem_P hr hru) m hm
      obtain ⟨r', u', -, hr', -, hru', -, rfl, hle⟩ := le_cd_iff.mp har
      obtain ⟨v, rfl⟩ : i ∈ Set.range f := (Set.ext_iff.mp hf i).mpr ⟨hi, hmi⟩
      refine ⟨r', u', hr', hru', hle, v, v.isLt, _, ZFSet.mem_sep.mpr ⟨ha, ?_⟩, .refl ha⟩
      simpa [g] using haD) hC hCt
  refine ⟨g v, ?_, ?_, d, hd, hdt, hdC, h⟩ <;> simp only [g, hv, dite_true]
  exacts [(hmem _).1, (hmem _).2]

/-- Submodels with a suitable parameter contain the sets of the numbers which can be decided. -/
private theorem ev_puts : ∃ c ∈ V, ∀ θ N, Model V θ N → c ∈ N → ∀ D C t, D ∈ N →
    D ⊆ ZFSet.prod (fkPoset V).P ZFSet.omega → cd C ∈ N →
      ZFSet.sep (fun i ↦ Puts V D i C t) ZFSet.omega ∈ N := by
  have hF := finSeqs_omega_mem (N := V)
  have hP := (fkPoset V).P_mem
  have hprod := prod_mem hP (omega_mem (M := V))
  have hR : DefinablePred V (fun ν ↦ Puts V (ν 1) (ν 0) (dp (ν 2)) (de (Finset ℕ) (ν 3))) := by
    have hle := definable_le (fkPoset V)
    have h : DefinablePred V (fun ρ ↦ Under V (column (fkPoset V) (ρ 3) (ρ 2))
        (above (de (Finset ℕ) (ρ 0)) (dp (ρ 1)))) := by
      have hc : DefTerm V (fun ρ ↦ cd (above (de (Finset ℕ) (ρ 1)) (dp (ρ 2)))) :=
        .cd (.above (.ofDef (.var 1)) (.dp (.var 2)))
      have h' : DefinablePred V (fun ρ ↦ ∃ x ∈ (fkPoset V).P, ZFSet.pair x (ρ 2) ∈ ρ 3 ∧
          (fkPoset V).Le (cd (above (de (Finset ℕ) (ρ 0)) (dp (ρ 1)))) x) :=
        .bex' (.const hP) (.and (by zfdef) (hle.app hc (.var 0)))
      exact h'.of_iff fun ρ _ ↦ ⟨fun ⟨x, h1, h2, h3⟩ ↦ ⟨x, ZFSet.mem_sep.mpr ⟨h1, h2⟩, h3⟩,
        fun ⟨x, h1, h3⟩ ↦ ⟨x, (ZFSet.mem_sep.mp h1).1, (ZFSet.mem_sep.mp h1).2, h3⟩⟩
    unfold Puts AllIn
    refine ex_pre (.and (PTerm.fcond (.dp (.var 0)) (.ofDef (.var 4)))
      (.and (PTerm.fle (.dp (.var 0)) (.dp (.var 3))) ?_))
    exact all_coded (P := fun u ρ ↦ u ∈ (dp (ρ 0)).S → u ≠ de (Finset ℕ) (ρ 4) →
      Under V (column (fkPoset V) (ρ 2) (ρ 1)) (above u (dp (ρ 0)))) (by pdef [h])
  obtain ⟨T, hT, h⟩ := code_sections (V := V) (domains := [powersetIn V (ZFSet.prod (fkPoset V).P
    ZFSet.omega), powersetIn V (finSeqs ZFSet.omega), ZFSet.omega]) (omega_mem (M := V)) (by
      simp [powersetIn_mem hF, powersetIn_mem hprod, omega_mem])
    (R := fun ν ↦ Puts V (ν 1) (ν 0) (dp (ν 2)) (de (Finset ℕ) (ν 3))) hR
  refine ⟨T, hT, fun θ N hm hN D C t hD hDs hC ↦ ?_⟩
  have ht : en t ∈ N :=
    elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hN⟩ (en_mem_omega t)
  have := h θ N hm hN [D, cd C, en t] (.cons ⟨hD, (mem_powersetIn hprod).mpr ⟨hm.trans hD, hDs⟩⟩
    (.cons ⟨hC, (mem_powersetIn hF).mpr ⟨hm.trans hC, cd_subset C⟩⟩
      (.cons ⟨ht, en_mem_omega t⟩ .nil)))
  convert this using 1
  ext y
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  change _ ↔ _ ∧ Puts V D y (dp (cd C)) (de (Finset ℕ) (en t))
  rw [dp_cd, de_en]

/-- **The forcing with good families keeps all relations with finite rows.** -/
theorem rowPreservingFor_fkPoset (he : HasFiniteRows e) : RowPreservingFor V (fkPoset V) e := by
  by_cases hcount : IsCountableIn V (fkPoset V).P
  · exact rowPreserving_of_countable hcount e
  have hP := (fkPoset V).P_mem
  have hinj := CoherentTree.hasInjectionIn_omega_of_not_finite hP fun hf ↦
    hcount (CccPrecaliber.isCountableIn_of_finite hP hf)
  obtain ⟨c, hc, h⟩ := (((ev_opClosed (V := V)).and ev_allIn).and
    (ev_op (V := V) (F := fun p _ t ↦ above t p) (by pdef))).and ev_puts
  have hle := definable_le (fkPoset V)
  have key : ProperPreservation.RowPreservingOn V (fkPoset V) e ∅ := by
    refine ProperIteration.rowPreservingOn_of_param hinj hc
      fun θ N hm hcN hPN hlN heN _ H hH _ hit x hxN hx ↦ ?_
    obtain ⟨⟨⟨hcl, hinto⟩, habove⟩, hputs⟩ := h θ N hm hcN
    have hNV := hm.elem.1
    have heV := hm.trans heN
    have hωN := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
    have hreal (C : Pre) (hC : cd C ∈ N) : RealP V C := realP_iff.mpr (hm.trans hC)
    obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
    let Dense (E : ZFSet.{u}) : Prop := E ⊆ (fkPoset V).P ∧ ∀ x ∈ (fkPoset V).P, ∃ y ∈ E,
      (fkPoset V).Le y x
    let Req (E : ZFSet.{u}) (C : Pre) : Prop :=
      (Dense E → ∃ y ∈ E, y ∈ N ∧ (fkPoset V).Le (cd C) y) ∧
      (SetTable (fkPoset V) e E → ∃ y ∈ (fkPoset V).P, (∃ i ∈ H, ZFSet.pair y i ∈ E) ∧
        (fkPoset V).Le (cd C) y)
    have hst : DefinablePred V (fun ρ ↦ SetTable (fkPoset V) e (ρ 0)) := by
      unfold SetTable
      zfdef [hle]
    have hReq : DefinablePred V (fun ρ ↦ Req (ρ 0) (dp (ρ 1))) := by
      have h4 : DefinablePred V (fun ρ ↦ Dense (ρ 0)) := by zfdef [hle]
      have hc1 : DefTerm V (fun ρ ↦ cd (dp (ρ 2))) := .cd (.dp (.var 2))
      exact .and (h4.imp (.bex' (.var 0) (.and (by zfdef) (hle.app hc1 (.var 0)))))
        (hst.imp (.bex' (.const hP) (.and (by zfdef) (hle.app hc1 (.var 0)))))
    have hopen (E : ZFSet.{u}) : IsOpenIn V (Req E) := by
      intro C C' u hC hC' hu hCC
      have htr {y : ZFSet.{u}} (hy : (fkPoset V).Le (cd C) y) : (fkPoset V).Le (cd C') y := by
        obtain ⟨C₀, o₀, h1, h2, h3⟩ := mem_P_iff.mp hy.mem_left
        obtain rfl := cd_injective h3
        exact (cd_le hC' h1 hu h2 hCC).trans hy
      exact ⟨fun hd ↦ let ⟨y, h1, h2, h3⟩ := hC.1 hd; ⟨y, h1, h2, htr h3⟩,
        fun hd ↦ let ⟨y, h1, h2, h3⟩ := hC.2 hd; ⟨y, h1, h2, htr h3⟩⟩
    obtain ⟨q, hq, hqo, hqp, hqR⟩ := exists_limit_requirements hNV hm.elem.2.1 hcl hReq
      (fun E _ ↦ hopen E) (fun E hE C t hC hCt ↦ by
        -- first the dense sets
        obtain ⟨C₁, hC₁, hCt₁, hCC₁, h1⟩ : ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧
            (Dense E → AllIn (Under V E) C' t) := by
          by_cases hd : Dense E
          · obtain ⟨d, hd1, hd2, hd3, hd4⟩ := exists_allIn (E := Under V E)
              (def_under (.const (hm.trans hE)) (.dp (.var 0))) (isOpenIn_under hd.1)
              (fun r u hr hru ↦ by
                obtain ⟨y, hy, hyr⟩ := hd.2 _ (cd_mem_P hr hru)
                obtain ⟨r', u', -, hr', -, hru', -, rfl, hle⟩ := le_cd_iff.mp hyr
                exact ⟨r', u', hr', hru', hle, _, hy, .refl hyr.mem_left⟩) (hreal _ hC) hCt
            obtain ⟨d', h1, h2, h3, h4⟩ := hinto E hE
              ((mem_powersetIn hP).mpr ⟨hm.trans hE, hd.1⟩) C t hC ⟨d, hd1, hd2, hd3, hd4⟩
            exact ⟨d', h1, h2, h3, fun _ ↦ h4⟩
          · exact ⟨C, hC, hCt, .refl C, fun h ↦ (hd h).elim⟩
        -- then the named sets
        obtain ⟨C₂, hC₂, hCt₂, hCC₂, h2⟩ : ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C₁ ∧
            (SetTable (fkPoset V) e E →
              ∃ i ∈ H, AllIn (Under V (column (fkPoset V) E i)) C' t) := by
          by_cases hd : SetTable (fkPoset V) e E
          · let E' := ZFSet.sep (· ∈ E) (ZFSet.prod (fkPoset V).P ZFSet.omega)
            have hE' : E' ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega
              hm.elem (ProperIteration.prod_mem_submodel hm hPN hωN) (PureDelta0.mem 0 1) [E]
              (by simpa) fun _ _ ↦ Iff.rfl
            have hcol {i : ZFSet.{u}} (hi : i ∈ (ZFSet.omega : ZFSet.{u})) :
                column (fkPoset V) E' i = column (fkPoset V) E i := by
              ext y
              simp only [column, ZFSet.mem_sep, E', ZFSet.pair_mem_prod]
              tauto
            obtain ⟨i, hiW, hiH⟩ := hit _ (hputs E' C₁ t hE' ZFSet.sep_subset hC₁)
              ⟨ZFSet.sep_subset, fun m hmω ↦ by
                obtain ⟨i, hi, hmi, d, h1, h2, h3, h4⟩ :=
                  exists_puts he (hm.trans hE) hd (hreal _ hC₁) hCt₁ hmω
                exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, d, h1, h2, h3, by rwa [hcol hi]⟩, hmi⟩⟩
            obtain ⟨hi, hd'⟩ := ZFSet.mem_sep.mp hiW
            unfold Puts at hd'
            rw [hcol hi] at hd'
            have hiN : i ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
              ⟨_, hPN⟩ hi
            have hcN' : column (fkPoset V) E i ∈ N := elemSubmodel_sep_mem_of_pureDelta0 hm.mem
              hm.regular hm.omega hm.elem hPN (PureDelta0.pair_mem 0 1 2) [i, E]
              (by simp [hiN, hE]) fun _ _ ↦ Iff.rfl
            obtain ⟨d', h1, h2, h3, h4⟩ := hinto _ hcN'
              ((mem_powersetIn hP).mpr ⟨hm.trans hcN', column_subset⟩) C₁ t hC₁ hd'
            exact ⟨d', h1, h2, h3, fun _ ↦ ⟨i, hiH, h4⟩⟩
          · exact ⟨C₁, hC₁, hCt₁, .refl C₁, fun h ↦ (hd h).elim⟩
        refine ⟨C₂, hC₂, hCt₂, hCC₂.trans hCC₁, fun u hu hut ↦ ⟨fun hd ↦ ?_, fun hd ↦ ?_⟩⟩
        · obtain ⟨y, hy, hdy⟩ :=
            (h1 hd).mono (isOpenIn_under hd.1) (hreal _ hC₂) hCt₂ hCC₂ u hu hut
          obtain ⟨y, hyN, hy'⟩ := hm.pick (hm.section_mem hE hlN (habove C₂ C₂ u hC₂ hC₂))
            ⟨y, ZFSet.mem_sep.mpr ⟨hy, hdy⟩⟩
          obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
          exact ⟨y, hy, hyN, hdy⟩
        · obtain ⟨i, hi, h⟩ := h2 hd
          obtain ⟨y, hy, hdy⟩ := h u hu hut
          obtain ⟨hy, hyi⟩ := ZFSet.mem_sep.mp hy
          exact ⟨y, hy, ⟨i, hi, hyi⟩, hdy⟩) hxN hpo
    refine ⟨cd q, cd_le hq hp hqo hpo hqp, ⟨cd_mem_P hq hqo, fun E hE hEP hEd x hx ↦ ?_⟩,
      fun D hD hDt x hx ↦ ?_⟩ <;>
      obtain ⟨r, v, -, hr, -, hrv, -, rfl, hrq⟩ := le_cd_iff.mp hx
    · obtain ⟨u, hu, hR⟩ := hqR E hE r v hr hrv hrq
      obtain ⟨y, hy, hyN, h⟩ := hR.1 ⟨hEP, fun x hx ↦ hEd x hx⟩
      exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyN⟩, _, h.mem_left,
        cd_le (hr.above u) hr (hrv.above hu) hrv (above_fle u r), h⟩
    · obtain ⟨u, hu, hR⟩ := hqR D hD r v hr hrv hrq
      obtain ⟨y, hy, hyi, h⟩ := hR.2 hDt
      exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, hyi⟩, _, h.mem_left,
        cd_le (hr.above u) hr (hrv.above hu) hrv (above_fle u r), h⟩
  exact key.rowPreservingFor

/-- The forcing with good families keeps escaping pairs. -/
theorem keepsEscape_fkPoset : TrivialInPowerRows.KeepsEscape V (fkPoset V) :=
  fun _ _ h ↦ rowPreservingFor_fkPoset h.hasFiniteRows

end TopologyByExample.Forcing.FiniteNorm
