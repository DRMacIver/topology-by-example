/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.Proper
public import TopologyByExample.Forcing.ProperModels.BigFamilyWindows
public import TopologyByExample.Forcing.ProperModels.TraceReflect
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.SouslinFree.Countable.Chains
import TopologyByExample.Forcing.Submodels.BoundedSeparation

/-!
# The forcing with big families preserves closed sets

Let `e` be a family of subsets of the naturals and let `r` be a transitive relation such that any
two members of a row of `e` have a common predecessor in the row. The forcing with big families
preserves the sets which are closed under `r` and meet all rows of `e`. In the fusion the finitely
many nodes in a window give finitely many numbers in one row. One number in the row takes care of
them, and this number can be chosen in the closed set.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel PPointLimit PartitionForcing RowHitting ProperPreservation
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N T T' J e r H : ZFSet.{u}} {p q d : Pre}
  {o s t u : Finset ℕ} {i k m : ℕ} {φ ψ : ZFSet.{u} → Prop}

/-- Any two members of a row have a common predecessor in the row. -/
@[expose] def DirectedRowsAt (J e r : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega, ZFSet.pair i j ∈ r →
    ZFSet.pair j l ∈ r → ZFSet.pair i l ∈ r) ∧
  ∀ m ∈ J, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ZFSet.pair m i ∈ e →
    ZFSet.pair m j ∈ e → ∃ l ∈ ZFSet.omega, ZFSet.pair m l ∈ e ∧ ZFSet.pair l i ∈ r ∧
      ZFSet.pair l j ∈ r

/-- The specialization to relations on the natural numbers. -/
@[expose] def DirectedRows (e r : ZFSet.{u}) : Prop :=
  DirectedRowsAt ZFSet.omega e r

/-- The pair `d` is below a condition which the table `T` relates to a number with the property
`φ`. -/
private def Reach (V : Set ZFSet.{u}) (T : ZFSet.{u}) (φ : ZFSet.{u} → Prop) (d : Pre) : Prop :=
  ∃ a, RealP V a ∧ (∃ i ∈ (ZFSet.omega : ZFSet.{u}), φ i ∧ ZFSet.pair (cd a) i ∈ T) ∧ Below' d a

omit [TransitiveModel V] in
private theorem Reach.mono (h : Reach V T φ p) (hq : Below' q p) : Reach V T φ q :=
  let ⟨a, h1, h2, h3⟩ := h
  ⟨a, h1, h2, hq.trans h3⟩

omit [TransitiveModel V] in
private theorem Reach.imp (h : Reach V T φ p) (hi : ∀ i ∈ (ZFSet.omega : ZFSet.{u}), φ i → ψ i) :
    Reach V T ψ p :=
  let ⟨a, h1, ⟨i, hiω, h2, h3⟩, h4⟩ := h
  ⟨a, h1, ⟨i, hiω, hi i hiω h2, h3⟩, h4⟩

private theorem defP_reach (hT : T ∈ V) (hφ : Definable1 V φ) : DefP V (Reach V T φ) := by
  have h1 : DefinablePred V (fun ρ ↦ ∃ i ∈ (ZFSet.omega : ZFSet.{u}), φ i ∧
      ZFSet.pair (cd (dp (ρ 0))) i ∈ T) := by
    have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 1))) := .cd (.dp (.var 1))
    zfdef [hφ, hc]
  unfold DefP Reach
  pdef [h1]

/-- Four data coded by a finite set: a number, the size of the window, a bound and the stem. -/
private def dat (t : Finset ℕ) : ℕ × ℕ × ℕ × Finset ℕ := Coded.dec (code t)

private theorem exists_dat (x : ℕ × ℕ × ℕ × Finset ℕ) : ∃ t, dat t = x :=
  ⟨fs (Coded.enc x), by rw [dat, code_fs, Coded.dec_enc]⟩

/-- The number `j` follows the number `i`. -/
private def Next (r : ZFSet.{u}) (i : ℕ) (j : ZFSet.{u}) : Prop :=
  ∃ x ∈ (ZFSet.omega : ZFSet.{u}), de ℕ x = i ∧ ZFSet.pair x j ∈ r

/-- One step of the fusion: the parts of `d` above the nodes in the next window are below
conditions related to numbers which follow the given one. -/
private def Stage (V : Set ZFSet.{u}) (r T : ZFSet.{u}) (p : Pre) (i k m : ℕ) (o : Finset ℕ)
    (d : Pre) : Prop :=
  Cond d o ∧ Below' d p ∧ (∀ s ∈ p.S, (∀ a ∈ s, a < m) → s ∈ d.S) ∧ ∃ v, m < v ∧ Window d.Z k m v ∧
    ∀ u ∈ d.S, (∃ a ∈ u, m ≤ a) → (∀ a ∈ u, a < v) → Reach V T (Next r i) (above u d)

private theorem def_stage (hr : r ∈ V) : DefinablePred V (fun ρ ↦
    Stage V r (ρ 0) (dp (ρ 1)) (de ℕ (ρ 2)) (de ℕ (ρ 3)) (de ℕ (ρ 4)) (de (Finset ℕ) (ρ 5))
      (dp (ρ 6))) := by
  have he : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) = de ℕ (ρ 7)) :=
    (Term.ofDef (.var 0)).eq (.ofDef (.var 7))
  have h1 : DefinablePred V (fun ρ ↦ ∃ j ∈ (ZFSet.omega : ZFSet.{u}), Next r (de ℕ (ρ 5)) j ∧
      ZFSet.pair (cd (dp (ρ 0))) j ∈ ρ 3) := by
    have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 1))) := .cd (.dp (.var 1))
    unfold Next
    zfdef [he, hc]
  unfold Stage Reach
  pdef [STerm.window, h1]

/-- The subsets of the product of the poset with `ω`. -/
@[expose] noncomputable def tables (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V (ZFSet.prod (fmPoset V).P ZFSet.omega)

theorem tables_mem : tables V ∈ V :=
  powersetIn_mem (prod_mem (fmPoset V).P_mem omega_mem)

/-- Submodels with a suitable parameter contain the possible results of the steps. -/
private theorem ev_stage (hr : r ∈ V) : Ev V (fun N ↦ ∀ T ∈ N, T ∈ tables V → ∀ p, cd p ∈ N →
    ∀ i k m o, (∃ d, RealP V d ∧ Stage V r T p i k m o d) →
      ∃ d, cd d ∈ N ∧ Stage V r T p i k m o d) := by
  have h2 : DefinablePred V (fun ρ ↦ Stage V r (ρ 4) (dp (ρ 5)) (de ℕ (ρ 3)) (de ℕ (ρ 2))
      (de ℕ (ρ 1)) (de (Finset ℕ) (ρ 0)) (dp (ρ 7))) :=
    ((def_stage hr).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 7)).of_iff
        fun _ _ ↦ Iff.rfl
  have h3 : Term V (fun ρ ↦ dat (de (Finset ℕ) (ρ 6))) := .dec (.code (.ofDef (.var 6)))
  refine (ev_pick tables_mem (R := fun T p t d ↦ ∃ i k m o, dat t = (i, k, m, o) ∧
    Stage V r T p i k m o d) (by pdef [h2, h3])).mono fun θ N hm h T hT hT' p hp i k m o hd ↦ ?_
  obtain ⟨t, ht⟩ := exists_dat (i, k, m, o)
  obtain ⟨d, hd, i', k', m', o', he, h⟩ := h T hT hT' p t hp
    (hd.imp fun d h ↦ ⟨h.1, i, k, m, o, ht, h.2⟩)
  rw [ht] at he
  simp only [Prod.mk.injEq] at he
  obtain ⟨rfl, rfl, rfl, rfl⟩ := he
  exact ⟨d, hd, h⟩

/-- Submodels with a suitable parameter contain the sets of numbers for which a step is possible. -/
private theorem ev_numbers (hr : r ∈ V) : Ev V (fun N ↦ ∀ T ∈ N, T ∈ tables V → ∀ p, cd p ∈ N →
    ∀ k m o, ZFSet.sep (fun x ↦ ∃ d, RealP V d ∧ Stage V r T p (de ℕ x) k m o d)
      ZFSet.omega ∈ N) := by
  have hF := natSeqs_mem (V := V)
  have h2 : DefinablePred V (fun ρ ↦ Stage V r (ρ 2) (dp (ρ 3)) (de ℕ (ρ 1)) (de ℕ (ρ 4))
      (de ℕ (ρ 5)) (de (Finset ℕ) (ρ 6)) (dp (ρ 0))) :=
    ((def_stage hr).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 1 | 3 => 4 | 4 => 5 | 5 => 6 | _ => 0)).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨c, hc, h⟩ := code_sections (V := V) (domains := [tables V,
    powersetIn V (finSeqs ZFSet.omega), ZFSet.omega, ZFSet.omega, ZFSet.omega]) omega_mem (by
      simp [powersetIn_mem hF, omega_mem, tables_mem]) (R := fun ν ↦ ∃ d, RealP V d ∧
        Stage V r (ν 1) (dp (ν 2)) (de ℕ (ν 0)) (de ℕ (ν 3)) (de ℕ (ν 4)) (de (Finset ℕ) (ν 5)) d)
      (by pdef [h2])
  refine ⟨c, hc, fun θ N hm hN T hT hT' p hp k m o ↦ ?_⟩
  have hω {x : ZFSet.{u}} (hx : x ∈ ZFSet.omega) : x ∈ N ∧ x ∈ ZFSet.omega :=
    ⟨elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hT⟩ hx, hx⟩
  have := h θ N hm hN [T, cd p, en k, en m, en o] (.cons ⟨hT, hT'⟩ (.cons ⟨hp,
    (mem_powersetIn hF).mpr ⟨hm.trans hp, cd_subset p⟩⟩ (.cons (hω (en_mem_omega k))
      (.cons (hω (en_mem_omega m)) (.cons (hω (en_mem_omega o)) .nil)))))
  convert this using 1
  ext x
  rw [ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists_congr fun d ↦ and_congr_right fun _ ↦ ?_
  change _ ↔ Stage V r T (dp (cd p)) (de ℕ x) (de ℕ (en k)) (de ℕ (en m)) (de (Finset ℕ) (en o)) d
  rw [dp_cd, de_en, de_en, de_en]

/-- The table puts numbers of every row into the set below each condition. -/
@[expose] def TableAt (V : Set ZFSet.{u}) [TransitiveModel V] (J e T : ZFSet.{u}) : Prop :=
  T ⊆ ZFSet.prod (fmPoset V).P ZFSet.omega ∧ IndexedRows.SetTable J (fmPoset V) e T

/-- A table for the rows of a relation on the natural numbers. -/
@[expose] def Table (V : Set ZFSet.{u}) [TransitiveModel V] (e T : ZFSet.{u}) : Prop :=
  TableAt V ZFSet.omega e T

private theorem TableAt.reach (hT : TableAt V J e T) {n : ZFSet.{u}} (hn : n ∈ J)
    (hp : RealP V p) (hpo : Cond p o) :
    ∃ d t, RealP V d ∧ Cond d t ∧ Below' d p ∧ Reach V T (fun i ↦ ZFSet.pair n i ∈ e) d := by
  obtain ⟨i, hi, hie, a, -, hap, hai⟩ := hT.2 _ (cd_mem_P hp hpo) n hn
  obtain ⟨d, t, -, hd, -, hdt, -, rfl, hdp⟩ := le_cd_iff.mp hap
  exact ⟨d, t, hd, hdt, hdp, d, hd, ⟨i, hi, hie, hai⟩, .refl d⟩

/-- One number in a row precedes given numbers in the row. -/
private theorem exists_common (h : DirectedRowsAt J e r) {n : ZFSet.{u}} (hn : n ∈ J)
    (hne : ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ e) {ι : Type*} (F : Finset ι)
    (Q : ι → ZFSet.{u} → Prop)
    (hF : ∀ x ∈ F, ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ e ∧ ∀ j ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair j i ∈ r → Q x j) :
    ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ e ∧ ∀ x ∈ F, ∀ j ∈ (ZFSet.omega : ZFSet.{u}),
      ZFSet.pair j i ∈ r → Q x j := by
  classical
  induction F using Finset.induction_on with
  | empty => exact hne.imp fun i ⟨h1, h2⟩ ↦ ⟨h1, h2, by simp⟩
  | insert x F _ ih =>
    obtain ⟨i, hi, hie, h1⟩ := ih fun y hy ↦ hF y (Finset.mem_insert_of_mem hy)
    obtain ⟨j, hj, hje, h2⟩ := hF x (Finset.mem_insert_self _ _)
    obtain ⟨l, hl, hle, hli, hlj⟩ := h.2 n hn i hi j hj hie hje
    refine ⟨l, hl, hle, fun y hy k hk hkl ↦ ?_⟩
    rcases Finset.mem_insert.mp hy with rfl | hy
    · exact h2 k hk (h.1 k hk l hl j hj hkl hlj)
    · exact h1 y hy k hk (h.1 k hk l hl i hi hkl hli)

/-- In each row there is a number for which the step is possible. -/
private theorem exists_stage (hdir : DirectedRowsAt J e r) (hJ : J ∈ V) (he : e ∈ V)
    (hne : IndexedRows.MeetsSet J e ZFSet.omega) (hTV : T ∈ V) (hT : TableAt V J e T)
    (hp : RealP V p) (hpo : Cond p o) (ho : ∀ a ∈ o, a < m) {n : ZFSet.{u}} (hn : n ∈ J) :
    ∃ i ∈ ZFSet.omega, ZFSet.pair n i ∈ e ∧
      ∃ d, RealP V d ∧ Stage V r T p (de ℕ i) k m o d := by
  classical
  have hnV : n ∈ V := trans hJ hn
  obtain ⟨d, hd, hdo, hdp, hkeep, -, hD⟩ := exists_extend_short hp hpo ho
    (defP_reach (φ := fun i ↦ ZFSet.pair n i ∈ e) hTV (by zfdef)) (fun _ _ h h' ↦ h.mono h')
    fun q s hq hqs _ ↦ hT.reach hn hq hqs
  obtain ⟨v, hv⟩ := hdo.big.exists_window k m
  let w := max v (m + 1)
  let F := (Finset.range w).powerset.filter fun u ↦ u ∈ d.S ∧ ∃ a ∈ u, m ≤ a
  obtain ⟨i, hi, hie, h⟩ := exists_common hdir hn (hne.2 n hn) F
    (fun u j ↦ Reach V T (fun x ↦ ZFSet.pair j x ∈ r) (above u d)) fun u hu ↦ by
    obtain ⟨-, hu, hum⟩ := Finset.mem_filter.mp hu
    obtain ⟨a, ha, ⟨i, hi, hie, hai⟩, hle⟩ := hD u hu hum
    exact ⟨i, hi, hie, fun j hj hji ↦ ⟨a, ha, ⟨i, hi, hji, hai⟩, hle⟩⟩
  obtain ⟨l, hl, hle, hli, -⟩ := hdir.2 n hn i hi i hi hie hie
  refine ⟨l, hl, hle, d, hd, hdo, hdp, hkeep, w, (Nat.lt_succ_self m).trans_le (le_max_right _ _),
    hv _ (le_max_left _ _), fun u hu hum huw ↦ ?_⟩
  refine (h u (Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr fun a ha ↦
    Finset.mem_range.mpr (huw a ha), hu, hum⟩) l hl hli).imp fun x _ hx ↦ ⟨l, hl, rfl, hx⟩

/-- Below the pair, some condition is related by `T` to a number which follows `i`. -/
private def Follow (V : Set ZFSet.{u}) [TransitiveModel V] (r T a i : ZFSet.{u}) : Prop :=
  ∃ b ∈ (fmPoset V).P, ∃ j ∈ ZFSet.omega, ZFSet.pair a b ∈ (fmPoset V).le ∧ ZFSet.pair i j ∈ r ∧
    ZFSet.pair b j ∈ T

/-- A table whose numbers precede numbers in two given tables. -/
private noncomputable def comb (V : Set ZFSet.{u}) [TransitiveModel V] (r T T' : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a ∈ (fmPoset V).P, ∃ i ∈ ZFSet.omega, z = ZFSet.pair a i ∧
    Follow V r T a i ∧ Follow V r T' a i) (ZFSet.prod (fmPoset V).P ZFSet.omega)

private theorem mem_comb {a i : ZFSet.{u}} (h : ZFSet.pair a i ∈ comb V r T T') :
    Follow V r T a i ∧ Follow V r T' a i := by
  obtain ⟨-, b, -, j, -, he, h⟩ := ZFSet.mem_sep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

private theorem comb_mem {θ : ZFSet.{u}} (hm : Model V θ N) (hP : (fmPoset V).P ∈ N)
    (hle : (fmPoset V).le ∈ N) (hr : r ∈ N) (hT : T ∈ N) (hT' : T' ∈ N)
    (hpr : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ N) : comb V r T T' ∈ N := by
  have hω := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have hF (t : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ b ∈ ρ 3, ∃ j ∈ ρ 4,
      ZFSet.pair (ρ 1) b ∈ ρ 5 ∧ ZFSet.pair (ρ 0) j ∈ ρ 6 ∧ ZFSet.pair b j ∈ ρ t) :=
    PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
      ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.pair_mem 1 0 (t + 2)))))
  refine elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hpr
    (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and ((hF 7).and (hF 8)))))
    [(fmPoset V).P, ZFSet.omega, (fmPoset V).le, r, T, T'] ?_ fun _ _ ↦ Iff.rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption

private theorem TableAt.comb (hdir : DirectedRowsAt J e r) (hT : TableAt V J e T)
    (hT' : TableAt V J e T') : TableAt V J e (comb V r T T') := by
  refine ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun x hx n hn ↦ ?_⟩
  obtain ⟨i, hi, hie, a, ha, hax, hai⟩ := hT.2 x hx n hn
  obtain ⟨j, hj, hje, b, hb, hba, hbj⟩ := hT'.2 a ha n hn
  obtain ⟨l, hl, hle, hli, hlj⟩ := hdir.2 n hn i hi j hj hie hje
  exact ⟨l, hl, hle, b, hb, hba.trans hax, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hl⟩,
    b, hb, l, hl, rfl, ⟨a, ha, i, hi, hba, hli, hai⟩,
    ⟨b, hb, j, hj, (fmPoset V).le_refl b hb, hlj, hbj⟩⟩⟩

private theorem Reach.follow (hH : ClosedUnder r H) (h : Reach V T' (· ∈ H) d)
    (hT : ∀ a i, ZFSet.pair a i ∈ T' → Follow V r T a i) : Reach V T (· ∈ H) d := by
  obtain ⟨a, -, ⟨i, hi, hiH, hai⟩, hda⟩ := h
  obtain ⟨b, -, j, hj, hab, hij, hbj⟩ := hT _ _ hai
  obtain ⟨a', b, -, -, -, hb, -, -, he, rfl, hle⟩ := mem_fmLe.mp hab
  obtain rfl := cd_injective he
  exact ⟨b, hb, ⟨j, hj, hH i hi j hj hij hiH, hbj⟩, hda.trans hle⟩

/-- The pair `d` is below a condition in `N` which `T` relates to a member of `H`. -/
private def Meets (N T H : ZFSet.{u}) (d : Pre) : Prop :=
  ∃ a, cd a ∈ N ∧ (∃ i ∈ (ZFSet.omega : ZFSet.{u}), i ∈ H ∧ ZFSet.pair (cd a) i ∈ T) ∧ Below' d a

private theorem Meets.mono (h : Meets N T H p) (hq : Below' q p) : Meets N T H q :=
  let ⟨a, h1, h2, h3⟩ := h
  ⟨a, h1, h2, hq.trans h3⟩

private theorem Reach.meets {θ : ZFSet.{u}} (hm : Model V θ N) (hP : (fmPoset V).P ∈ N)
    (hle : (fmPoset V).le ∈ N) (hT : T ∈ N) (hTt : T ⊆ ZFSet.prod (fmPoset V).P ZFSet.omega)
    (hd : cd d ∈ N) (hdo : Cond d o)
    (h : Reach V T (· ∈ H) d) : Meets N T H d := by
  obtain ⟨a, ha, ⟨i, hi, hiH, hai⟩, hda⟩ := h
  have haP := (ZFSet.pair_mem_prod.mp (hTt hai)).1
  obtain ⟨a', oa, -, hao, he⟩ := mem_P_iff.mp haP
  obtain rfl := cd_injective he
  have hiN := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩ hi
  have hs : ZFSet.sep (fun x ↦ ZFSet.pair x i ∈ T ∧ ZFSet.pair (cd d) x ∈ (fmPoset V).le)
      (fmPoset V).P ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hP
      ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.pair_mem 3 0 4))
      [i, T, cd d, (fmPoset V).le] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  have hdr : RealP V d := realP_iff.mpr (hm.trans hd)
  obtain ⟨b, hb, hb'⟩ := hm.pick hs ⟨_, ZFSet.mem_sep.mpr ⟨haP, hai, cd_le hdr ha hdo hao hda⟩⟩
  obtain ⟨-, hbi, hdb⟩ := ZFSet.mem_sep.mp hb'
  obtain ⟨d', b, -, -, -, -, -, -, he, rfl, hle⟩ := mem_fmLe.mp hdb
  obtain rfl := cd_injective he
  exact ⟨b, hb, ⟨i, hi, hiH, hbi⟩, hle⟩

/-- The pair reaches all tables with a number up to `k`. -/
private def All (V : Set ZFSet.{u}) [TransitiveModel V] (N ε J e H : ZFSet.{u}) (k : ℕ)
    (d : Pre) : Prop :=
  ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ T ∈ N, de ℕ n ≤ k → ZFSet.pair n T ∈ ε → TableAt V J e T →
    Meets N T H d

/-- The row-table test is definable for any set of indices in the ground model. -/
theorem TableAt.definable (hJ : J ∈ V) (he : e ∈ V) : Definable1 V (TableAt V J e) := by
  have hle := definable_le (fmPoset V)
  have hP := (fmPoset V).P_mem
  have hpr : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ V := prod_mem hP omega_mem
  unfold TableAt IndexedRows.SetTable
  zfdef [hle]

private theorem def_all {ε : ZFSet.{u}} (hN : N ∈ V) (hε : ε ∈ V) (hJ : J ∈ V) (he : e ∈ V)
    (hH : H ∈ V) : DefNP V (All V N ε J e H) := by
  have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) ≤ de ℕ (ρ 2)) := by rdef
  have h2 := TableAt.definable hJ he
  have h3 : DefinablePred V (fun ρ ↦ Meets N (ρ 0) H (dp (ρ 3))) := by
    have h : DefinablePred V (fun ρ ↦ ∃ x ∈ N, x = cd (dp x) ∧ (∃ i ∈ (ZFSet.omega : ZFSet.{u}),
        i ∈ H ∧ ZFSet.pair x i ∈ ρ 0) ∧ Below' (dp (ρ 3)) (dp x)) := by
      have hc : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
      have hb : DefinablePred V (fun ρ ↦ Below' (dp (ρ 4)) (dp (ρ 0))) := by pdef
      zfdef [hc, hb]
    refine h.of_iff fun ρ _ ↦ ⟨fun ⟨x, hx, he, h, hb⟩ ↦ ⟨dp x, he ▸ hx, he ▸ h, hb⟩, ?_⟩
    rintro ⟨a, ha, h, hb⟩
    exact ⟨cd a, ha, by rw [dp_cd], h, by rwa [dp_cd]⟩
  unfold DefNP All
  zfdef [h1, h2, h3]

/-- One table in the submodel takes care of finitely many tables. -/
private theorem exists_table {θ ε : ZFSet.{u}} (hm : Model V θ N) (hP : (fmPoset V).P ∈ N)
    (hle : (fmPoset V).le ∈ N) (hr : r ∈ N) (hpr : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ N)
    (hdir : DirectedRowsAt J e r) (hne : IndexedRows.MeetsSet J e ZFSet.omega)
    (hH : ClosedUnder r H) (hε : IsSurjection ZFSet.omega N ε) (k : ℕ) :
    ∃ T ∈ N, TableAt V J e T ∧ ∀ d, Reach V T (· ∈ H) d → ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
      ∀ T' ∈ N, de ℕ n < k → ZFSet.pair n T' ∈ ε → TableAt V J e T' → Reach V T' (· ∈ H) d := by
  induction k with
  | zero =>
    refine ⟨_, hpr, ⟨fun _ h ↦ h, fun x hx n hn ↦ ?_⟩, fun _ _ _ _ _ _ h ↦ absurd h (by simp)⟩
    obtain ⟨i, hi, hie⟩ := hne.2 n hn
    exact ⟨i, hi, hie, x, hx, .refl hx, ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩⟩
  | succ k ih =>
    obtain ⟨T, hT, hTt, h⟩ := ih
    have hfn := isFunction_of_isFunc hε.1
    by_cases hS : TableAt V J e (apply ε (en k))
    · have hSN : apply ε (en k) ∈ N := apply_mem_codomain hε.1 (en_mem_omega k)
      refine ⟨_, comb_mem hm hP hle hr hT hSN hpr, hTt.comb hdir hS, fun d hd n hn T' hT' hnk hnT
        hT't ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hnk with hnk | hnk
      · exact h d (hd.follow hH fun _ _ h ↦ (mem_comb h).1) n hn T' hT' hnk hnT hT't
      · rw [← en_de (α := ℕ) hn, hnk] at hnT
        rw [← apply_eq_of_mem hfn hnT]
        exact hd.follow hH fun _ _ h ↦ (mem_comb h).2
    · refine ⟨T, hT, hTt, fun d hd n hn T' hT' hnk hnT hT't ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hnk with hnk | hnk
      · exact h d hd n hn T' hT' hnk hnT hT't
      · rw [← en_de (α := ℕ) hn, hnk] at hnT
        exact (hS (apply_eq_of_mem hfn hnT ▸ hT't)).elim

/-- For each condition in a suitable submodel there is an extension whose further extensions reach
all tables of the submodel. -/
private theorem exists_reaching {θ : ZFSet.{u}} (hm : Model V θ N) (hP : (fmPoset V).P ∈ N)
    (hle : (fmPoset V).le ∈ N) (hJ : J ∈ N) (he : e ∈ N) (hr : r ∈ N)
    (hpr : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ N)
    (hcl : ∀ p t, cd p ∈ N → cd (above t p) ∈ N)
    (h1 : ∀ T ∈ N, T ∈ tables V → ∀ p, cd p ∈ N → ∀ i k m o,
      (∃ d, RealP V d ∧ Stage V r T p i k m o d) → ∃ d, cd d ∈ N ∧ Stage V r T p i k m o d)
    (h2 : ∀ T ∈ N, T ∈ tables V → ∀ p, cd p ∈ N → ∀ k m o,
      ZFSet.sep (fun x ↦ ∃ d, RealP V d ∧ Stage V r T p (de ℕ x) k m o d) ZFSet.omega ∈ N)
    (hdir : DirectedRowsAt J e r) (hne : IndexedRows.MeetsSet J e ZFSet.omega)
    (hHV : H ∈ V) (hH : ClosedUnder r H)
    (hit : ∀ W ∈ N, IndexedRows.MeetsSet J e W → ∃ i ∈ W, i ∈ H) (hpN : cd p ∈ N) (hpo : Cond p o) :
    ∃ q, RealP V q ∧ Cond q o ∧ Below' q p ∧ ∀ s t, Cond s t → Below' s q →
      ∀ T ∈ N, TableAt V J e T → ∃ t ∈ s.S, Meets N T H (above t s) := by
  have hNV := hm.elem.1
  have heV := hm.trans he
  have hreal {d : Pre} (hd : cd d ∈ N) : RealP V d := realP_iff.mpr (hm.trans hd)
  obtain ⟨ε, hε, hεs⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hpN hm.elem.2.1
  have hall := def_all hNV hε (hm.trans hJ) heV hHV
  obtain ⟨m, ho⟩ := exists_bound o
  obtain ⟨P, n, h0, hn0, hX, hR, hPt, hnt⟩ := exists_seq_nat (V := V)
    (X := fun d m ↦ cd d ∈ N ∧ Cond d o ∧ ∀ a ∈ o, a < m)
    (R := fun k p m d v ↦ Below' d p ∧ (∀ s ∈ p.S, (∀ a ∈ s, a < m) → s ∈ d.S) ∧ m < v ∧
      Window d.Z k m v ∧ ∀ u ∈ d.S, (∃ a ∈ u, m ≤ a) → (∀ a ∈ u, a < v) →
        All V N ε J e H k (above u d))
    (by
      have h : DefP V (fun d ↦ cd d ∈ N) := by
        have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
        unfold DefP
        zfdef [h1]
      have h' : DefinablePred V (fun ρ ↦ cd (dp (ρ 1)) ∈ N) :=
        (h.reindex fun _ ↦ 1).of_iff fun _ _ ↦ Iff.rfl
      pdef [h'])
    (by
      have h : DefinablePred V (fun ρ ↦ All V N ε J e H (de ℕ (ρ 5))
          (above (de (Finset ℕ) (ρ 0)) (dp (ρ 3)))) := by
        have h3 : DefinablePred V (fun ρ ↦ All V N ε J e H (de ℕ (ρ 6)) (dp (ρ 0))) :=
          (hall.reindex (fun | 0 => 6 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
        have h4 : DefinablePred V (fun ρ ↦ ∃ d, RealP V d ∧ (d = above (de (Finset ℕ) (ρ 0))
          (dp (ρ 3)) ∧ All V N ε J e H (de ℕ (ρ 5)) d)) := by pdef [h3]
        refine h4.of_iff fun ρ hρ ↦ ⟨fun ⟨d, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, ?_, rfl, h⟩⟩
        exact (RealP.dp (hρ 3)).above _
      pdef [STerm.window, h])
    (hreal hpN) ⟨hpN, hpo, ho⟩ fun k p m _ ⟨hpN, hpo, ho⟩ ↦ by
      obtain ⟨T, hT, hTt, h⟩ := exists_table hm hP hle hr hpr hdir hne hH hεs (k + 1)
      have hTt' : T ∈ tables V :=
        (mem_powersetIn (hm.trans hpr)).mpr ⟨hm.trans hT, hTt.1⟩
      obtain ⟨i, hi, hiH⟩ := hit _ (h2 T hT hTt' p hpN k m o) ⟨ZFSet.sep_subset, fun x hx ↦ by
        obtain ⟨i, hi, hie, h⟩ := exists_stage (k := k) hdir (hm.trans hJ) heV hne
          (hm.trans hT) hTt (hreal hpN) hpo ho hx
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, h⟩, hie⟩⟩
      obtain ⟨hi, hd⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨d, hd, hdo, hdp, hkeep, v, hmv, hw, hu⟩ := h1 T hT hTt' p hpN _ k m o hd
      refine ⟨d, v, hreal hd, ⟨hd, hdo, fun a ha ↦ (ho a ha).trans hmv⟩, hdp, hkeep, hmv, hw,
        fun u hu1 hu2 hu3 n hn T' hT' hnk hnT hT't ↦ ?_⟩
      refine Reach.meets hm hP hle hT' hT't.1 (hcl d u hd) (hdo.above hu1)
        (h _ ((hu u hu1 hu2 hu3).imp fun j hj ⟨x, hx, hxi, hxj⟩ ↦ ?_) n hn T' hT'
          (Nat.lt_succ_of_le hnk) hnT hT't)
      obtain rfl : x = i := by rw [← en_de (α := ℕ) hx, hxi, en_de hi]
      exact hH x hi j hj hxj hiH
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_window_fusion hPt hnt (fun k ↦ (hX k).2.1) (hX 0).2.2
    (fun k ↦ (hR k).1) (fun k ↦ (hR k).2.2.1) (fun k ↦ (hR k).2.1) fun k ↦ (hR k).2.2.2.1
  refine ⟨q, hq, hqo, h0 ▸ hqp, fun s t hst hsq T hT hTt ↦ ?_⟩
  obtain ⟨x, hx, hxT⟩ := hεs.2 T hT
  obtain ⟨l, hl, t, ht, htP, h3, h4, hle'⟩ := h s t hst hsq (de ℕ x)
  exact ⟨t, ht, ((hR l).2.2.2.2 t htP h3 h4 x hx T hT hl hxT hTt).mono hle'⟩

/-- Natural numbers inject into the conditions. -/
theorem omega_injects : HasInjectionIn V ZFSet.omega (fmPoset V).P := by
  let c (m : ℕ) : Pre := ⟨{z | z.Nonempty ∧ ∀ a ∈ z, m ≤ a}, {_s | True}⟩
  have hc : PTerm V (fun ρ ↦ c (de ℕ (ρ 0))) := by
    unfold c
    pdef
  have hcr (m : ℕ) : RealP V (c m) := by
    have := hc.real (ρ := fun _ ↦ en m) fun _ ↦ trans omega_mem (en_mem_omega m)
    rwa [de_en] at this
  have hcc (m : ℕ) : Cond (c m) ∅ := by
    refine ⟨fun k f hf l ↦ ?_, trivial, fun s _ ↦ ⟨by simp, by simp⟩, fun s _ z hz _ ↦
      ⟨z, subset_rfl, hz.1, trivial⟩⟩
    exact ⟨{max m l}, by simp [c], by simp, by simp, f (max m l), by simp⟩
  have hd : Definable2 V (fun x y ↦ y = cd (c (de ℕ x))) := by
    have h := DefTerm.cd hc
    have h' : DefinablePred V (fun ρ ↦ ρ 1 = cd (c (de ℕ (ρ 0)))) := by zfdef [h]
    exact h'.of_iff fun _ _ ↦ Iff.rfl
  let f := ZFSet.pairSep (fun x y ↦ y = cd (c (de ℕ x))) ZFSet.omega (fmPoset V).P
  have hf {x y : ZFSet.{u}} : ZFSet.pair x y ∈ f ↔ x ∈ ZFSet.omega ∧ y ∈ (fmPoset V).P ∧
      y = cd (c (de ℕ x)) := by
    rw [ZFSet.mem_pairSep]
    refine ⟨?_, fun ⟨h1, h2, h⟩ ↦ ⟨x, h1, y, h2, rfl, h⟩⟩
    rintro ⟨a, ha, b, hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  refine ⟨f, pairSep_mem hd omega_mem (fmPoset V).P_mem, ⟨fun z hz ↦ ?_, fun x hx ↦
    ⟨_, hf.mpr ⟨hx, cd_mem_P (hcr _) (hcc _), rfl⟩, fun y hy ↦ (hf.mp hy).2.2⟩⟩,
    fun x hx y hy z _ hxz hyz ↦ ?_⟩
  · obtain ⟨x, hx, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  · have h := cd_injective ((hf.mp hxz).2.2.symm.trans (hf.mp hyz).2.2)
    have key (m n : ℕ) (h : c m = c n) : n ≤ m := by
      have h1 : ({m} : Finset ℕ) ∈ (c m).Z := by simp [c]
      rw [h] at h1
      simpa [c] using h1
    rw [← en_de (α := ℕ) hx, ← en_de (α := ℕ) hy, le_antisymm (key _ _ h.symm) (key _ _ h)]

/-- **The forcing with big families preserves closed sets** which meet the rows of a relation with
directed rows. -/
theorem fmPoset_retains (hdir : DirectedRowsAt J e r) (hrV : r ∈ V) (hHc : ClosedUnder r H) :
    IndexedRows.Retains J V (fmPoset V) e r H := by
  intro θ N t hθ hreg h1 hpow hN hP hle hJ he hr hne hH hit ht htP
  have hprV : ZFSet.prod (fmPoset V).P ZFSet.omega ∈ V := prod_mem (fmPoset V).P_mem omega_mem
  obtain ⟨c, hc, h⟩ := ((ev_stage hrV).and (ev_numbers hrV)).and
    ((Ev.mem hprV).and ev_closed)
  refine ProperIteration.retains_of_param omega_injects hc ?_ hHc hθ hreg h1 hpow hN hP hle hJ
    he hr hne hH hit ht htP
  intro θ N hm hcN hP hle hJ heN hrN H hH hHc hit x hx hxP
  obtain ⟨⟨h1, h2⟩, hpr, hcl⟩ := h θ N hm hcN
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hxP
  obtain ⟨q, hq, hqo, hqp, h⟩ := exists_reaching hm hP hle hJ heN hrN hpr hcl.above h1 h2
    hdir hne hH hHc hit hx hpo
  have hω := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have key {T : ZFSet.{u}} (hT : T ∈ N) (hTt : TableAt V J e T) {v : ZFSet.{u}}
      (hv : (fmPoset V).Le v (cd q)) : ∃ a i, a ∈ N ∧ i ∈ H ∧ ZFSet.pair a i ∈ T ∧
        a ∈ (fmPoset V).P ∧ (fmPoset V).Compat v a := by
    obtain ⟨s, t, -, hs, -, hst, -, rfl, hsq⟩ := le_cd_iff.mp hv
    obtain ⟨t', ht', a, haN, ⟨i, hi, hiH, hai⟩, hle⟩ := h s t hst hsq T hT hTt
    have haP := (ZFSet.pair_mem_prod.mp (hTt.1 hai)).1
    obtain ⟨a', oa, -, hao, he⟩ := mem_P_iff.mp haP
    obtain rfl := cd_injective he
    have ha : RealP V a := realP_iff.mpr (hm.trans haN)
    exact ⟨_, i, haN, hiH, hai, haP, _, cd_mem_P (hs.above t') (hst.above ht'),
      cd_le (hs.above t') hs (hst.above ht') hst (above_le t' s),
      cd_le (hs.above t') ha (hst.above ht') hao hle⟩
  refine ⟨cd q, cd_le hq hp hqo hpo hqp, ⟨cd_mem_P hq hqo, fun E hE hEP hEd v hv ↦ ?_⟩,
    fun D hD hDt v hv ↦ ?_⟩
  · obtain ⟨a, i, haN, -, hai, haP, hva⟩ := key (T := ZFSet.prod E ZFSet.omega)
      (Model.prod_mem hm hE hω) ⟨fun z hz ↦ by
        obtain ⟨a, ha, i, hi, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hEP ha, hi⟩, fun x hx n hn ↦ by
        obtain ⟨i, hi, hie⟩ := hne.2 n hn
        obtain ⟨a, ha, hax⟩ := hEd x hx
        exact ⟨i, hi, hie, a, hEP ha, hax, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩ hv
    exact ⟨a, ZFSet.mem_inter.mpr ⟨(ZFSet.pair_mem_prod.mp hai).1, haN⟩, hva⟩
  · have hD' : D ∩ ZFSet.prod (fmPoset V).P ZFSet.omega ∈ N :=
      elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hD (PureDelta0.mem 0 1)
        [ZFSet.prod (fmPoset V).P ZFSet.omega] (by simpa using hpr) fun _ _ ↦ Iff.rfl
    obtain ⟨a, i, -, hiH, hai, haP, hva⟩ := key hD' ⟨fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      fun x hx n hn ↦ by
        obtain ⟨i, hi, hie, a, ha, hax, hai⟩ := hDt x hx n hn
        exact ⟨i, hi, hie, a, ha, hax, ZFSet.mem_inter.mpr
          ⟨hai, ZFSet.pair_mem_prod.mpr ⟨ha, hi⟩⟩⟩⟩ hv
    exact ⟨a, ZFSet.mem_sep.mpr ⟨haP, i, hiH, (ZFSet.mem_inter.mp hai).1⟩, hva⟩

/-- Specialize to the relations on natural numbers. -/
theorem fmPoset_rowPreservingOn (hdir : DirectedRows e r) (hr : r ∈ V) :
    RowPreservingOn V (fmPoset V) e r :=
  .of_retains fun _ ↦ fmPoset_retains hdir hr

/-- Every chain has a common predecessor for each pair of answers. -/
theorem fmPoset_chainPreserving {d : ZFSet.{u}} : IndexedRows.ChainPreserving V (fmPoset V) d := by
  intro J e r H ht hc hH θ N T hθ hreg h1 hpow hN hP hle hJ he hr
  have hdir : DirectedRowsAt J e r := by
    refine ⟨fun _ _ _ _ _ _ h h' ↦ ht h h', fun m hm i hi j hj hmi hmj ↦ ?_⟩
    have refl (k) (hk : k ∈ ZFSet.omega) (hmk : ZFSet.pair m k ∈ e) :=
      or_self_iff.mp (hc m hm k hk k hk hmk hmk)
    rcases hc m hm i hi j hj hmi hmj with hij | hji
    exacts [⟨i, hi, hmi, refl i hi hmi, hij⟩, ⟨j, hj, hmj, hji, refl j hj hmj⟩]
  have hrN := (elemSubmodel_pair_proj_mem hθ hreg hN.2.2 hr).1
  exact fmPoset_retains hdir (trans hN.1 hrN) hH hθ hreg h1 hpow hN hP hle hJ he hrN

end TopologyByExample.Forcing.FilterMiller
