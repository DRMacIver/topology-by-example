/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Decide
public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# The forcing with good families is proper

Given a countable elementary submodel, take a fusion inside it such that the parts at stage `i`
are below members of the first `i` dense sets of the submodel. Its limit is a generic condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel
open FilterMiller hiding Good par par_mem CondOn OrderOn condOn_iff orderOn_iff condOn_pure
  orderOn_pure IsStep stepGraph mem_stepGraph cond_top realP_top le_top definable_order mem_P_iff
  cd_mem_P realP_of_mem exists_cond le_iff env env_mem
open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {N E : ZFSet.{u}} {p q r : Pre} {o t : Finset ℕ}

/-! ### Closure of submodels under the operations -/

/-- A pair read off a finite set of natural numbers. -/
def unpair (α β : Type) [Coded α] [Coded β] (c : Finset ℕ) : α × β :=
  Coded.dec (Coded.enc c)

/-- Every pair is read off a finite set. -/
theorem exists_unpair {α β : Type} [Coded α] [Coded β] (x : α × β) :
    ∃ c, unpair α β c = x := ⟨Coded.dec (Coded.enc x), by simp [unpair]⟩

/-- Reading a pair off a finite set given by a natural number. -/
theorem unpair_de {α β : Type} [Coded α] [Coded β] (x : ZFSet.{u}) :
    unpair α β (de (Finset ℕ) x) = de (α × β) x := by
  simp [unpair, de]

/-- Submodels containing a suitable parameter are closed under the operations on parts. -/
theorem ev_opClosed : Ev V (fun N ↦ OpClosed (fun C ↦ cd C ∈ N)) := by
  have h1 := ev_op (V := V) (F := fun p _ c ↦
    part (unpair (Finset ℕ) ℕ c).1 (unpair (Finset ℕ) ℕ c).2 p) (by
      simp only [unpair_de]
      pdef [PTerm.part])
  have h2 := ev_op (V := V) (F := fun p C c ↦
    glue (unpair (Finset ℕ) ℕ c).1 (unpair (Finset ℕ) ℕ c).2 p C) (by
      simp only [unpair_de]
      unfold glue
      pdef [Term.low])
  have h3 := ev_op (V := V) (F := fun p _ c ↦
    restrict (fam (unpair (Finset ℕ) ℕ c).1) (unpair (Finset ℕ) ℕ c).2 p) (by
      simp only [unpair_de]
      unfold restrict
      simp only [mem_fam]
      pdef [Term.low])
  have h4 := ev_op (V := V) (F := fun p _ c ↦ trim (unpair (Finset ℕ) ℕ c).2 p) (by
      simp only [unpair_de]
      unfold trim
      pdef)
  refine (h1.and (h2.and (h3.and h4))).mono fun θ N hm ⟨h1, h2, h3, h4⟩ ↦
    ⟨fun p t w hp ↦ ?_, fun p t w C hp hC ↦ ?_, fun p T w hp ↦ ?_, fun p b hp ↦ ?_⟩
  · obtain ⟨c, hc⟩ := exists_unpair (t, w)
    simpa only [hc] using h1 p p c hp hp
  · obtain ⟨c, hc⟩ := exists_unpair (t, w)
    simpa only [hc] using h2 p C c hp hC
  · obtain ⟨F, rfl⟩ := exists_fam T
    obtain ⟨c, hc⟩ := exists_unpair (F, w)
    simpa only [hc] using h3 p p c hp hp
  · obtain ⟨c, hc⟩ := exists_unpair ((∅ : Finset ℕ), b)
    simpa only [hc] using h4 p p c hp hp

/-- The intersection of two classes which are closed under the operations is closed. -/
theorem OpClosed.and {K K' : Pre → Prop} (h : OpClosed K) (h' : OpClosed K') :
    OpClosed (fun C ↦ K C ∧ K' C) where
  part p t w hp := ⟨h.part p t w hp.1, h'.part p t w hp.2⟩
  glue p t w C hp hC := ⟨h.glue p t w C hp.1 hC.1, h'.glue p t w C hp.2 hC.2⟩
  restrict p T w hp := ⟨h.restrict p T w hp.1, h'.restrict p T w hp.2⟩
  trim p b hp := ⟨h.trim p b hp.1, h'.trim p b hp.2⟩

/-! ### Dense sets in a submodel -/

/-- The pair `C` is below a member of `E`. -/
def Under (V : Set ZFSet.{u}) [TransitiveModel V] (E : ZFSet.{u}) (C : Pre) : Prop :=
  ∃ x ∈ E, (fkPoset V).Le (cd C) x

/-- Being below a member of a set is definable. -/
theorem def_under {E : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hE : DefTerm V E)
    {P : (ℕ → ZFSet.{u}) → Pre} (hP : PTerm V P) :
    DefinablePred V (fun ρ ↦ Under V (E ρ) (P ρ)) := by
  have hle := definable_le (fkPoset V)
  have h := (DefTerm.cd hP).shift
  unfold Under
  exact .bex' hE (hle.app h (.var 0))

/-- The conditions below a member of a set form an open set. -/
theorem isOpenIn_under (hE : E ⊆ (fkPoset V).P) : IsOpenIn V (Under V E) := by
  rintro C C' u ⟨x, hx, h⟩ hC' hc hle
  obtain ⟨p, o, -, -, rfl⟩ := mem_P_iff.mp (hE hx)
  obtain ⟨C₀, o₁, -, h1, -, h2, -, he, -⟩ := le_cd_iff.mp h
  obtain rfl := cd_injective he
  exact ⟨_, hx, (cd_le hC' h1 hc h2 hle).trans h⟩

/-- Submodels containing a suitable parameter reflect the extensions which have all parts below
members of a set belonging to the submodel. -/
theorem ev_allIn : Ev V (fun N ↦ ∀ E ∈ N, E ∈ powersetIn V (fkPoset V).P → ∀ p t, cd p ∈ N →
    (∃ d, RealP V d ∧ FCond d t ∧ FLe d p ∧ AllIn (Under V E) d t) →
      ∃ d, cd d ∈ N ∧ FCond d t ∧ FLe d p ∧ AllIn (Under V E) d t) := by
  refine ev_pick (powersetIn_mem (fkPoset V).P_mem)
    (R := fun E p t d ↦ FCond d t ∧ FLe d p ∧ AllIn (Under V E) d t) ?_
  have h : DefinablePred V (fun ρ ↦ Under V (ρ 1) (above (de (Finset ℕ) (ρ 0)) (dp (ρ 4)))) :=
    def_under (.var 1) (by pdef)
  unfold AllIn
  pdef [PTerm.fcond, PTerm.fle, h]

/-- The forcing with good families is proper. -/
theorem fkPoset_isProper : IsProperIn V (fkPoset V) := by
  obtain ⟨c, hc, h⟩ := ((ev_opClosed (V := V)).and ev_allIn).and
    (ev_op (V := V) (F := fun p _ t ↦ above t p) (by pdef))
  refine isProperIn_of_param hc fun θ N hm hPN hlN hcN x hx hxN ↦ ?_
  obtain ⟨⟨hcl, hinto⟩, habove⟩ := h θ N hm hcN
  have hNV := hm.elem.1
  have hP := (fkPoset V).P_mem
  have hle := definable_le (fkPoset V)
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hNV omega_mem hxN hm.elem.2.1
  have hreal (C : Pre) (hC : cd C ∈ N) : RealP V C := realP_iff.mpr (hm.trans hC)
  let Dense (E : ZFSet.{u}) : Prop := E ⊆ (fkPoset V).P ∧ ∀ x ∈ (fkPoset V).P, ∃ y ∈ E,
    (fkPoset V).Le y x
  let D (i : ℕ) (t : Finset ℕ) (C : Pre) : Prop := ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ E ∈ N,
    de ℕ n ≤ i → ZFSet.pair n E ∈ e → Dense E → AllIn (Under V E) C t
  have hD : DefinablePred V (fun ρ ↦ D (de ℕ (ρ 2)) (de (Finset ℕ) (ρ 1)) (dp (ρ 0))) := by
    have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) ≤ de ℕ (ρ 4)) := by rdef
    have h2 : DefinablePred V (fun ρ ↦ AllIn (Under V (ρ 0)) (dp (ρ 2)) (de (Finset ℕ) (ρ 3))) := by
      have h : DefinablePred V (fun ρ ↦ Under V (ρ 1) (above (de (Finset ℕ) (ρ 0)) (dp (ρ 3)))) :=
        def_under (.var 1) (by pdef)
      unfold AllIn
      pdef [h]
    have h3 : DefinablePred V (fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ e) := by zfdef
    have h4 : DefinablePred V (fun ρ ↦ Dense (ρ 0)) := by zfdef [hle]
    exact .ball' (.const omega_mem) (.ball' (.const hNV) (h1.imp (h3.imp (h4.imp h2))))
  have hcd : DefP V (fun C ↦ cd C ∈ N) := by
    have h1 : DefTerm V (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
    unfold DefP
    zfdef [h1]
  obtain ⟨P, w, h0, hf, hKP, hG, hPt, hw⟩ := exists_decided_fusion hcd hreal hcl hD
    (fun i t C C' _ hC' _ hc hle h n hn E hE h1 h2 h3 ↦
      (h n hn E hE h1 h2 h3).mono (isOpenIn_under h3.1) (hreal _ hC') hc hle)
    (fun i t C hC hCt ↦ by
      have key (j : ℕ) : ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
          ∀ E ∈ N, de ℕ n < j → ZFSet.pair n E ∈ e → Dense E → AllIn (Under V E) C' t := by
        induction j with
        | zero => exact ⟨C, hC, hCt, .refl C, fun _ _ _ _ h ↦ (Nat.not_lt_zero _ h).elim⟩
        | succ j ih =>
          obtain ⟨C₁, h1, h2, h3, h4⟩ := ih
          by_cases hj : ∃ E ∈ N, ZFSet.pair (en j) E ∈ e ∧ Dense E
          · obtain ⟨E, hE, hjE, hEP, hEd⟩ := hj
            obtain ⟨d, hd, hdt, hdC, hdE⟩ := exists_allIn (E := Under V E)
              (def_under (.const (hm.trans hE)) (.dp (.var 0))) (isOpenIn_under hEP)
              (fun r u hr hru ↦ by
                obtain ⟨y, hy, hyr⟩ := hEd _ (cd_mem_P hr hru)
                obtain ⟨r', u', -, hr', -, hru', -, rfl, hle⟩ := le_cd_iff.mp hyr
                exact ⟨r', u', hr', hru', hle, _, hy, .refl hyr.mem_left⟩) (hreal _ h1) h2
            obtain ⟨d', hd', h1', h2', h3'⟩ := hinto E hE
              ((mem_powersetIn hP).mpr ⟨hm.trans hE, hEP⟩) C₁ t h1 ⟨d, hd, hdt, hdC, hdE⟩
            refine ⟨d', hd', h1', h2'.trans h3, fun n hn E' hE' hnj hnE' hd'' ↦ ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hnj with hnj | hnj
            · exact (h4 n hn E' hE' hnj hnE' hd'').mono (isOpenIn_under hd''.1)
                (hreal _ hd') h1' h2'
            · rw [← en_de (α := ℕ) hn, hnj] at hnE'
              rwa [(isFunction_of_isFunc hen.1).2 _ _ _ hnE' hjE]
          · refine ⟨C₁, h1, h2, h3, fun n hn E' hE' hnj hnE' hd'' ↦ ?_⟩
            rcases Nat.lt_succ_iff_lt_or_eq.mp hnj with hnj | hnj
            · exact h4 n hn E' hE' hnj hnE' hd''
            · rw [← en_de (α := ℕ) hn, hnj] at hnE'
              exact (hj ⟨E', hE', hnE', hd''⟩).elim
      obtain ⟨C', h1, h2, h3, h4⟩ := key (i + 1)
      exact ⟨C', h1, h2, h3, fun n hn E hE hni ↦ h4 n hn E hE (Nat.lt_succ_of_le hni)⟩)
    hxN hpo
  have hq : RealP V (limit P w o Set.univ) :=
    realP_limit hPt hw (STerm.real (.setOf (P := fun _ _ ↦ True) (.prop' _)))
  have hqo : FCond (limit P w o Set.univ) o := hf.limit_cond fun n ↦ ⟨n, trivial, le_rfl⟩
  refine ⟨_, cd_mem_P hq hqo, cd_le hq hp hqo hpo (h0 ▸ hf.limit_le _ 0), cd_mem_P hq hqo,
    fun E hE hEP hEd x hx ↦ ?_⟩
  obtain ⟨r, v, -, hr, -, hrv, -, rfl, hrq⟩ := le_cd_iff.mp hx
  obtain ⟨n, hn, hnE⟩ := hen.2 E hE
  obtain ⟨i, -, hni, u, hu, s, -, -, hlow, hne, hsp, hle⟩ := hf.exists_node hrv hrq (de ℕ n)
  obtain ⟨j, rfl⟩ : ∃ j, i = j + 1 := ⟨i - 1, by omega⟩
  have hB : FCond (above s (part (low (w (j + 1)) s) (w (j + 1)) (P (j + 1)))) s :=
    ((hf.cond (j + 1)).part hlow fun _ ↦ lt_of_mem_low).above hsp
  have hBN := habove _ p s (hcl.part _ (low (w (j + 1)) s) (w (j + 1)) (hKP (j + 1))) hxN
  obtain ⟨y, hy, hdy⟩ := hG j _ hlow (fun _ ↦ lt_of_mem_low) n hn E hE (by omega) hnE
    ⟨hEP, fun x hx ↦ hEd x hx⟩ s hsp hne.symm
  obtain ⟨y, hyN, hy'⟩ := hm.pick (hm.section_mem hE hlN hBN) ⟨y, ZFSet.mem_sep.mpr ⟨hy, hdy⟩⟩
  obtain ⟨hy, hdy⟩ := ZFSet.mem_sep.mp hy'
  exact ⟨y, ZFSet.mem_inter.mpr ⟨hy, hyN⟩, _, cd_mem_P (hr.above u) (hrv.above hu),
    cd_le (hr.above u) hr (hrv.above hu) hrv (above_fle u r),
    (cd_le (hr.above u) (hreal _ hBN) (hrv.above hu) hB hle).trans hdy⟩

/-- The forcing with good families satisfies the isomorphism condition. -/
theorem fkPoset_isPicIn : ProperIteration.IsPicIn V (fkPoset V) :=
  ProperIteration.isPicIn_of_finSeqs fkPoset_isProper fun x hx ↦ by
    obtain ⟨p, -, -, -, rfl⟩ := mem_P_iff.mp hx
    exact cd_subset p

end TopologyByExample.Forcing.FiniteNorm
