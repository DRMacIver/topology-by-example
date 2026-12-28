/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.Proper
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
import TopologyByExample.Forcing.Definability.Tail
import TopologyByExample.Forcing.FiniteNorm.Bounding
import TopologyByExample.Forcing.FilterMiller.Souslin

/-!
# The forcing with good families preserves Souslin trees

Let a condition force a set to be dense and upward closed in a Souslin tree. We say that a condition
`C` can add a node `x` if it has an extension with the same stem all of whose parts above longer
nodes force `x` into the set. Above a countable level it does not depend on `x` whether some node
above `x` can be added. If this level is in a countable elementary submodel, then a node `z` at the
height of the submodel can be treated like its restrictions in the submodel. So one step decides
whether `z` can be added, and since the named set is dense, the answer is positive. It
follows that every condition can add all nodes above some level. A fusion inside a countable
submodel then puts a whole level into the set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PPointLimit PartitionForcing PartitionForcing.Different
open FilterMiller hiding le_cd_iff mem_P_iff cd_mem_P cd_le Puts exists_bounded

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T E x y z : ZFSet.{u}} {p q d C : Pre}
  {o s t : Finset ℕ}

/-- The condition `C` puts the node `x` into the named set. -/
private def Puts (E x : ZFSet.{u}) (C : Pre) : Prop := ZFSet.pair (cd C) x ∈ E

/-- Some extension of `C` with the stem `t` has all parts above longer nodes putting `x` into the
named set. -/
private def Adds (V : Set ZFSet.{u}) (E : ZFSet.{u}) (C : Pre) (t : Finset ℕ) (x : ZFSet.{u}) :
    Prop :=
  ∃ d, RealP V d ∧ FCond d t ∧ FLe d C ∧ AllIn (Puts E x) d t

private theorem def_puts (hE : E ∈ V) {P : (ℕ → ZFSet.{u}) → Pre} (hP : PTerm V P)
    {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm V f) :
    DefinablePred V (fun ρ ↦ Puts E (f ρ) (P ρ)) := by
  have hc := DefTerm.cd hP
  unfold Puts
  zfdef [hc, hf]

private theorem def_allIn (hE : E ∈ V) {P : (ℕ → ZFSet.{u}) → Pre} (hP : PTerm V P)
    {f : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hf : DefTerm V f) {g : (ℕ → ZFSet.{u}) → Finset ℕ}
    (hg : Term V g) : DefinablePred V (fun ρ ↦ AllIn (Puts E (f ρ)) (P ρ) (g ρ)) := by
  have h : DefinablePred V (fun ρ ↦ Puts E (f fun n ↦ ρ (n + 1))
      (above (de (Finset ℕ) (ρ 0)) (P fun n ↦ ρ (n + 1)))) :=
    def_puts hE (.above (.ofDef (.var 0)) hP.shift) hf.shift
  unfold AllIn
  exact all_coded (P := fun u ρ ↦ u ∈ (P ρ).S → u ≠ g ρ → Puts E (f ρ) (above u (P ρ)))
    (.imp (Term.mem (.ofDef (.var 0)) hP.S.shift)
      (.imp (.not (Term.eq (.ofDef (.var 0)) hg.shift)) h))

private theorem def_adds (hE : E ∈ V) :
    DefinablePred V (fun ρ ↦ Adds V E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) (ρ 0)) := by
  have h : DefinablePred V (fun ρ ↦ AllIn (Puts E (ρ 1)) (dp (ρ 0)) (de (Finset ℕ) (ρ 3))) :=
    def_allIn hE (.dp (.var 0)) (.var 1) (.ofDef (.var 3))
  unfold Adds
  exact ex_pre (.and (by pdef [PTerm.fcond]) (.and (by pdef [PTerm.fle]) h))

section Marks

variable (hE : Marks (fkPoset V) (cd p) T E)
include hE

private theorem real_of_puts (h : Puts E x C) : RealP V C ∧ (∃ o, FCond C o) ∧ x ∈ T := by
  obtain ⟨h1, h2⟩ := hE.sub _ _ h
  obtain ⟨q, o, hq, hqo, he⟩ := mem_P_iff.mp h1
  obtain rfl := cd_injective he
  exact ⟨hq, ⟨o, hqo⟩, h2⟩

private theorem open_puts (x : ZFSet.{u}) : IsOpenIn V (Puts E x) := fun C C' u h hC' hu hle ↦ by
  obtain ⟨h1, ⟨o, h2⟩, -⟩ := real_of_puts hE h
  exact hE.down _ _ _ h (cd_le hC' h1 hu h2 hle)

private theorem Puts.up (h : Puts E x C) (hy : y ∈ T) (hxy : x ⊆ y) : Puts E y C :=
  hE.up _ _ _ hy h hxy

private theorem Adds.up (h : Adds V E C t x) (hy : y ∈ T) (hxy : x ⊆ y) : Adds V E C t y :=
  let ⟨d, h1, h2, h3, h4⟩ := h
  ⟨d, h1, h2, h3, fun u hu hut ↦ Puts.up hE (h4 u hu hut) hy hxy⟩

private theorem def_adds_fixed (hC : RealP V C) (t : Finset ℕ) : Definable1 V (Adds V E C t) := by
  refine (DefinablePred.spec_tail (def_adds hE.mem) 1 (ν := fun | 0 => cd C | _ => en t) (by
    rintro (_ | _)
    · exact hC.cd
    · exact trans omega_mem (en_mem_omega t))).of_iff fun ρ _ ↦ ?_
  change Adds V E (dp (cd C)) (de (Finset ℕ) (en t)) (ρ 0) ↔ _
  rw [dp_cd, de_en]

/-- Above some level it does not depend on the node whether some node above it can be added. -/
private theorem exists_settled (hT : T ∈ V) (hTS : IsBinarySouslinTreeIn V T) (hC : RealP V C)
    (t : Finset ℕ) : ∃ γ ∈ aleph1In V, ∀ x ∈ T, γ ⊆ dom x →
      Adds V E C t x ∨ ∀ y ∈ T, x ⊆ y → ¬ Adds V E C t y := by
  have hd := def_adds_fixed hE hC t
  refine hTS.exists_level hT (P := fun x ↦ Adds V E C t x ∨ ∀ y ∈ T, x ⊆ y → ¬ Adds V E C t y)
    (by zfdef [hd]) (fun y _ z hz hyz h ↦ h.imp (fun h ↦ Adds.up hE h hz hyz) fun h w hw hzw ↦
      h w hw fun _ h ↦ hzw (hyz h)) fun x hx ↦ ?_
  by_cases h : ∃ y ∈ T, x ⊆ y ∧ Adds V E C t y
  · obtain ⟨y, hy, hxy, h⟩ := h
    exact ⟨y, hy, hxy, .inl h⟩
  · push Not at h
    exact ⟨x, hx, fun _ h ↦ h, .inr h⟩

end Marks

/-- Submodels containing a suitable parameter contain witnesses for the nodes which can be added. -/
private theorem ev_adds (hT : T ∈ V) (hE : E ∈ V) :
    Ev V (fun N ↦ ∀ e ∈ N, e ∈ T → ∀ C t, cd C ∈ N → Adds V E C t e →
      ∃ d, cd d ∈ N ∧ FCond d t ∧ FLe d C ∧ AllIn (Puts E e) d t) :=
  ev_pick (V := V) hT (R := fun e C t d ↦ FCond d t ∧ FLe d C ∧ AllIn (Puts E e) d t)
    (.and (by pdef [PTerm.fcond]) (.and (by pdef [PTerm.fle])
      (def_allIn hE (.dp (.var 3)) (.var 0) (.ofDef (.var 2)))))

/-- **Nodes which can be added.** Every condition below `p` can add nodes above any given node. -/
private theorem exists_adds (M : CTM.{u}) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hp : RealP M.carrier p) (hpo : FCond p o)
    (hE : Marks (fkPoset M.carrier) (cd p) T E) (hC : RealP M.carrier C) (hCt : FCond C t)
    (hle : FLe C p) (hy : y ∈ T) : ∃ z ∈ T, y ⊆ z ∧ Adds M.carrier E C t z := by
  have hEm := hE.mem
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨A, hA, hnodes⟩ := exists_nodeList M hT hTS
  have hlevel : DefinablePred M.carrier (fun ρ ↦ ∀ x ∈ T, ρ 0 ⊆ dom x →
      Adds M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) x ∨
        ∀ y ∈ T, x ⊆ y → ¬ Adds M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) y) := by
    have h1 : DefinablePred M.carrier (fun ρ ↦
        Adds M.carrier E (dp (ρ 2)) (de (Finset ℕ) (ρ 3)) (ρ 0)) :=
      ((def_adds hEm).reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred M.carrier (fun ρ ↦
        Adds M.carrier E (dp (ρ 3)) (de (Finset ℕ) (ρ 4)) (ρ 0)) :=
      ((def_adds hEm).reindex (fun | 0 => 0 | n + 1 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [h1, h2]
  obtain ⟨θ, N, hm, hcl, hlv, hpick, hAN, hCN⟩ := ((ev_opClosed (V := M.carrier)).and
    ((ev_pick_set h1M (R := fun C t γ ↦ ∀ x ∈ T, γ ⊆ dom x →
      Adds M.carrier E C t x ∨ ∀ y ∈ T, x ⊆ y → ¬ Adds M.carrier E C t y) hlevel).and
      ((ev_adds hT hEm).and ((Ev.mem hA).and (Ev.mem hC.cd))))).exists_model
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm hAN
  have ho := isOrdinal_aleph1In (M := M.carrier)
  obtain ⟨z, hzT, hdz, hyz⟩ := hTS.2.2.2.2.1 y hy (δ ∪ dom y)
    (union_mem_of_isOrdinal ho hL.level (hTS.isOrdinal_dom hy)) fun _ h ↦
      ZFSet.mem_union.mpr (.inr h)
  obtain ⟨i, hiz⟩ := hL.cover z hzT fun _ h ↦ hdz.symm ▸ ZFSet.mem_union.mpr (.inl h)
  have hreal (C) (h : cd C ∈ N) : RealP M.carrier C := realP_iff.mpr (hm.trans h)
  have hNm := hm.elem.1
  have hzV := trans hT hzT
  obtain ⟨q, hq, hqt, hqC, h⟩ := exists_oneStep_of (K := fun C ↦ cd C ∈ N) (E := Puts E z)
    (E' := fun C ↦ ∃ z' ∈ T, z ⊆ z' ∧ Puts E z' C) (by
      have hc : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
      unfold DefP
      zfdef [hc]) hreal hcl (def_puts hEm (.dp (.var 0)) (.const hzV)) (by
      have h : DefinablePred M.carrier (fun ρ ↦ Puts E (ρ 0) (dp (ρ 1))) :=
        def_puts hEm (.dp (.var 1)) (.var 0)
      unfold DefP
      zfdef [h]) (open_puts hE z) (fun C C' u ⟨z', h1, h2, h3⟩ h4 h5 h6 ↦
        ⟨z', h1, h2, open_puts hE z' C C' u h3 h4 h5 h6⟩)
    (fun C h ↦ ⟨z, hzT, fun _ h ↦ h, h⟩) (fun t D hD hDt ↦ by
      obtain ⟨γ, hγN, hγ, h⟩ := hlv D t hD (exists_settled hE hT hTS (hreal D hD) t)
      obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ i
      have haz : a ⊆ z := fun _ h ↦ hiz (hae h)
      rcases h a haT hγa with h | h
      · obtain ⟨d, hdN, h1, h2, h3⟩ := hpick a haN haT D t hD h
        exact ⟨d, hdN, h1, h2, .inl fun u hu hut ↦ Puts.up hE (h3 u hu hut) hzT haz⟩
      · refine ⟨D, hD, hDt, .refl D, .inr fun C' h1 h2 h3 ↦ ⟨fun h4 ↦
          h z hzT haz ⟨C', h1, h2, h3, h4⟩, ?_⟩⟩
        rintro ⟨z', hz', hzz', h4⟩
        exact h z' hz' (fun _ h ↦ hzz' (haz h)) ⟨C', h1, h2, h3, fun u hu _ ↦
          open_puts hE z' _ _ u h4 (h1.above u) (h2.above hu) (above_fle _ _)⟩) hCN hCt
  rcases h with h | h
  · exact ⟨z, hzT, hyz, q, hq, hqt, hqC, h⟩
  · obtain ⟨x, hx, z', hz', hzz', h'⟩ := hE.dense _ (cd_le hq hp hqt hpo (hqC.trans hle)) z hzT
    obtain ⟨r, u, -, hr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hx
    exact (h r u hr hru hrq ⟨z', hz', hzz', h'⟩).elim

/-- A named dense upward closed set contains all nodes above some level, for some condition. -/
private theorem exists_bounded (M : CTM.{u}) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hx : x ∈ (fkPoset M.carrier).P)
    (hE : Marks (fkPoset M.carrier) x T E) :
    ∃ y, (fkPoset M.carrier).Le y x ∧
      ∃ γ ∈ aleph1In M.carrier, Bounded (fkPoset M.carrier) T E y γ := by
  obtain ⟨p, o, hp, hpo, rfl⟩ := mem_P_iff.mp hx
  have hEm := hE.mem
  have h1M := aleph1In_mem (M := M.carrier)
  obtain ⟨A, hA, hnodes⟩ := exists_nodeList M hT hTS
  have hlevel : DefinablePred M.carrier (fun ρ ↦ ∀ x ∈ T, ρ 0 ⊆ dom x →
      Adds M.carrier E (dp (ρ 1)) (de (Finset ℕ) (ρ 2)) x) := by
    have h1 : DefinablePred M.carrier (fun ρ ↦
        Adds M.carrier E (dp (ρ 2)) (de (Finset ℕ) (ρ 3)) (ρ 0)) :=
      ((def_adds hEm).reindex (fun | 0 => 0 | n + 1 => n + 2)).of_iff fun _ _ ↦ Iff.rfl
    zfdef [h1]
  obtain ⟨θ, N, hm, hcl, hlv, hpick, hAN, hpN⟩ := ((ev_opClosed (V := M.carrier)).and
    ((ev_pick_set h1M (R := fun C t γ ↦ ∀ x ∈ T, γ ⊆ dom x → Adds M.carrier E C t x) hlevel).and
      ((ev_adds hT hEm).and ((Ev.mem hA).and (Ev.mem hp.cd))))).exists_model
  obtain ⟨δ, e, hL⟩ := hnodes θ N hm hAN
  have he := hL.mem
  have hNm := hm.elem.1
  have hpM := hp.cd
  have heT (i : ℕ) : apply e (zfNat i) ∈ T := apply_mem_codomain hL.func (zfNat_mem_omega i)
  have hef := isFunction_of_isFunc hL.func
  have hent (i : ℕ) : ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e := pair_apply_mem hef
    ((dom_eq_of_isFunc hL.func).symm ▸ zfNat_mem_omega i)
  have hreal (C) (h : cd C ∈ N) : RealP M.carrier C := realP_iff.mpr (hm.trans h)
  -- each node of the list can be added inside the submodel
  have key (i : ℕ) (t C) (hC : cd C ∈ N) (hCt : FCond C t) (hle : FLe C p) :
      ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ AllIn (Puts E (apply e (zfNat i))) C' t := by
    obtain ⟨γ, hγN, hγ, h⟩ := hlv C t hC (hTS.exists_level hT (P := Adds M.carrier E C t)
      (def_adds_fixed hE (hreal C hC) t) (fun y _ z hz hyz h ↦ Adds.up hE h hz hyz) fun x hx ↦
        exists_adds M hT hTS hp hpo hE (hreal C hC) hCt hle hx)
    obtain ⟨a, haN, haT, hae, hγa⟩ := hL.low γ hγN hγ i
    obtain ⟨d, hdN, h1, h2, h3⟩ := hpick a haN haT C t hC (h a haT hγa)
    exact ⟨d, hdN, h1, h2, fun u hu hut ↦ Puts.up hE (h3 u hu hut) (heT i) hae⟩
  let D (i : ℕ) (t : Finset ℕ) (C : Pre) : Prop :=
    ∀ n < i, AllIn (Puts E (apply e (zfNat n))) C t
  have hDo {i t C C'} (hC' : cd C' ∈ N) (h' : FCond C' t) (hle : FLe C' C) (h : D i t C) :
      D i t C' := fun n hn ↦ (h n hn).mono (open_puts hE _) (hreal _ hC') h' hle
  have hDd (i : ℕ) (t C) (hC : cd C ∈ N) (hCt : FCond C t) (hle : FLe C p) :
      ∃ C', cd C' ∈ N ∧ FCond C' t ∧ FLe C' C ∧ D i t C' := by
    induction i with
    | zero => exact ⟨C, hC, hCt, .refl C, fun n hn ↦ absurd hn (Nat.not_lt_zero n)⟩
    | succ i ih =>
      obtain ⟨C₁, h1, h2, h3, h4⟩ := ih
      obtain ⟨C₂, h1', h2', h3', h4'⟩ := key i t C₁ h1 h2 (h3.trans hle)
      refine ⟨C₂, h1', h2', h3'.trans h3, fun n hn ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hn with hn | rfl
      exacts [hDo h1' h2' h3' h4 n hn, h4']
  -- the fusion
  obtain ⟨P, w, h0, hf, -, hG, hP, hw⟩ := exists_decided_fusion (V := M.carrier) (p := p) (o := o)
    (K := fun C ↦ cd C ∈ N ∧ RealP M.carrier C ∧ FLe C p)
    (D := fun i t C ↦ ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ a ∈ T, de ℕ n < i →
      ZFSet.pair n a ∈ e → AllIn (Puts E a) C t) (by
      have h1 : DefinablePred M.carrier (fun ρ ↦ cd (dp (ρ 0)) ∈ N) := by
        have hc : DefTerm M.carrier (fun ρ ↦ cd (dp (ρ 0))) := .cd (.dp (.var 0))
        zfdef [hc]
      exact h1.and (def_realP.and (PTerm.fle (.dp (.var 0)) (.const hp)))) (fun C h ↦ h.2.1)
    ⟨fun p t w h ↦ ⟨hcl.part p t w h.1, (opClosed_below _).part p t w h.2⟩,
      fun p t w C h h' ↦ ⟨hcl.glue p t w C h.1 h'.1, (opClosed_below _).glue p t w C h.2 h'.2⟩,
      fun p T w h ↦ ⟨hcl.restrict p T w h.1, (opClosed_below _).restrict p T w h.2⟩,
      fun p b h ↦ ⟨hcl.trim p b h.1, (opClosed_below _).trim p b h.2⟩⟩ (by
      have h : DefinablePred M.carrier (fun ρ ↦
          AllIn (Puts E (ρ 0)) (dp (ρ 2)) (de (Finset ℕ) (ρ 3))) :=
        def_allIn hEm (.dp (.var 2)) (.var 0) (.ofDef (.var 3))
      have h' : DefinablePred M.carrier (fun ρ ↦ de ℕ (ρ 1) < de ℕ (ρ 4)) := by rdef
      zfdef [h, h']) (fun i t C C' _ hC' _ hc' hle h n hn a ha hni hna ↦
        (h n hn a ha hni hna).mono (open_puts hE _) hC'.2.1 hc' hle) (fun i t C hC hCt ↦ by
      obtain ⟨C', h1, h2, h3, h4⟩ := hDd i t C hC.1 hCt hC.2.2
      refine ⟨C', ⟨h1, hreal _ h1, h3.trans hC.2.2⟩, h2, h3, fun n hn a ha hni hna ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [show de ℕ (zfNat.{u} n) = n from nt_zfNat n] at hni
      rw [← apply_eq_of_mem hef hna]
      exact h4 n hni) ⟨hpN, hp, .refl p⟩ hpo
  have hr := realP_limit hP hw (o := o) (I := Set.univ) (STerm.real (.setOf (P := fun _ _ ↦ True)
    (.prop' _)))
  have hc := hf.limit_cond (I := Set.univ) fun n ↦ ⟨n, trivial, le_rfl⟩
  have hle : FLe (limit P w o Set.univ) p := h0 ▸ hf.limit_le Set.univ 0
  refine ⟨_, cd_le hr hp hc hpo hle, δ, hL.level, hL.bounded hE fun i s hs ↦ ?_⟩
  obtain ⟨r, u, -, hrr, -, hru, -, rfl, hrq⟩ := le_cd_iff.mp hs
  obtain ⟨v, hv, -, a, ha, hwa⟩ := hru.exists_longer hru.stem (w (i + 2))
  have hrP := hrq.trans (hf.limit_le Set.univ (i + 2))
  have ht := (hf.step (i + 1)).tidy v (hrP.sub hv)
  have h := hG (i + 1) _ ht (fun _ ↦ lt_of_mem_low) _ (zfNat_mem_omega i) _ (heT i)
    (by rw [show de ℕ (zfNat.{u} i) = i from nt_zfNat i]; exact Nat.lt_succ_self i) (hent i)
      v ⟨hrP.sub hv, rfl⟩ fun he ↦ absurd (lt_of_mem_low (he ▸ ha)) (not_lt.mpr hwa)
  exact ⟨_, cd_le (hrr.above v) hrr (hru.above hv) hru (above_fle v r), open_puts hE _ _ _ v h
    (hrr.above v) (hru.above hv) ((hrP.above v).trans (above_le_part ha hwa _))⟩

/-- **Souslin trees remain Souslin after forcing with good families.** -/
theorem fkPoset_souslin (N : CTM.{u}) : PreservesSouslin N (fkPoset N.carrier) :=
  fun _ hG _ hS hST ↦ souslin_of_bounded N hG hS hST
    (proper_preserves_aleph1 N _ fkPoset_isProper hG) fun _ _ hE hp ↦ exists_bounded N hS hST hp hE

end TopologyByExample.Forcing.FiniteNorm
