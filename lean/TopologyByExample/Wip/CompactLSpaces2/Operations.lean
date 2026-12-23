/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CompactLSpaces2.SystemPoset
import TopologyByExample.Forcing.QSetIteration.SeparatingPoset

/-!
# Operations on systems of nodes in a model

We carry out the operations on systems of nodes in a transitive model: a system can grow above one
of its nodes, systems can be grafted onto a level, sequences have limits, and nodes can be omitted.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel PPointLimit CccPrecaliber FilterMiller

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {T R F C P p q r E E₀ E' X a a₀ a' b e₀ ρ x y : ZFSet.{u}} {h i j k n : ℕ}

private theorem term_skip {f : (ℕ → ZFSet.{u}) → ℕ} (hf : FilterMiller.Term V f) :
    FilterMiller.Term V (fun ρ ↦ skip i k (f ρ)) :=
  .ite (FilterMiller.Term.eq hf (.const 0)) (.const i) (.add (.add (.const i) (.const k)) hf)

/-- A definable part of the set of possible nodes. -/
theorem exists_sys (hT : T ∈ V) {φ : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}
    (hφ : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ φ (de ℕ (ρ 0)) (ρ 1) (ρ 2)))
    (hs : ∀ j E a, φ j E a → (E ⊆ T ∧ {x | x ∈ E}.Finite) ∧ a ⊆ E) :
    ∃ q ∈ V, (∀ z ∈ q, ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)) ∧
      ∀ j E a, Nd q j E a ↔ φ j E a := by
  have hφ' : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ φ (de ℕ (ρ 2)) (ρ 1) (ρ 0)) :=
    (hφ.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n + 3 => n + 3)).of_iff fun _ _ ↦ Iff.rfl
  have hd : Definable1 V (fun z ↦ ∃ j : ℕ, ∃ E ∈ V, ∃ a ∈ V,
      z = ZFSet.pair (zfNat j) (ZFSet.pair E a) ∧ φ j E a) := by
    refine ex_coded (.ex' (.ex' (.and (.eq' (.var 3) (.pair (defTerm_num (.ofDef (.var 2)))
      (.pair (.var 1) (.var 0)))) hφ')))
  refine ⟨_, sep_mem_of_definable hd (amb_mem hT), fun z hz ↦ ?_, fun j E a ↦ ?_⟩
  · obtain ⟨-, j, E, -, a, -, he, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨j, E, a, he⟩
  · refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ?_⟩
    · rintro ⟨-, j', E', -, a', -, he, h⟩
      obtain ⟨hj, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact zfNat_injective hj ▸ h
    · obtain ⟨hE, ha⟩ := hs j E a h
      have hm : ZFSet.pair (zfNat j) (ZFSet.pair E a) ∈ amb V T := (pair_mem_amb hT).mpr
        ⟨hE, fun x hx ↦ hE.1 (ha hx), hE.2.subset fun x hx ↦ ha hx⟩
      have hV := mem_of_pair (mem_of_pair (TransitiveModel.trans (amb_mem hT) hm)).2
      exact ⟨hm, j, E, hV.1, a, hV.2, rfl, h⟩

/-- **Growing in the model.** The part of a system above one of its nodes can grow by a finite
antichain and by a countable set of elements. -/
theorem exists_grown (hT : T ∈ V) (hR : R ∈ V) (hpV : p ∈ V) (hp : IsSys T R p)
    (h₀ : Nd p i E₀ a₀) (hX : X ∈ V) (hXc : IsCountableIn V X) (hXT : X ⊆ T)
    (hXp : ∀ x ∈ X, ¬ InDom p x)
    (hXd : ∀ x ∈ X, ∀ y ∈ T, ZFSet.pair y x ∈ R → InDom p y ∨ y ∈ X)
    (he : e₀ ∈ V) (hef : {x | x ∈ e₀}.Finite) (heX : e₀ ⊆ X) (hρV : ρ ∈ V) (hρ : ρ ⊆ e₀)
    (hρa : ∀ x ∈ ρ, ∀ y ∈ ρ, ZFSet.pair x y ∈ R → x = y)
    (hρf : ∀ x ∈ a₀, ∀ y ∈ ρ, ZFSet.pair x y ∉ R) (k : ℕ) :
    ∃ q ∈ V, ∃ e : ℕ → ZFSet.{u}, IsGrown R p i k E₀ a₀ ρ e q ∧ Fits T R p a₀ ρ e ∧ e 0 = e₀ ∧
      ∀ x, (∃ j, x ∈ e j) ↔ x ∈ X := by
  obtain ⟨c, hc, hcf, hci⟩ := hXc
  let e (j : ℕ) := ZFSet.sep (fun x ↦ x ∈ e₀ ∨ ∃ m < j, ZFSet.pair x (zfNat m) ∈ c) X
  have hme {j x} : x ∈ e j ↔ x ∈ X ∧ (x ∈ e₀ ∨ ∃ m < j, ZFSet.pair x (zfNat m) ∈ c) :=
    ZFSet.mem_sep
  have h0 : e 0 = e₀ := ZFSet.ext fun x ↦ hme.trans
    ⟨fun h ↦ h.2.resolve_right fun ⟨m, hm, _⟩ ↦ absurd hm (Nat.not_lt_zero m),
      fun h ↦ ⟨heX h, .inl h⟩⟩
  have hex x : (∃ j, x ∈ e j) ↔ x ∈ X := by
    refine ⟨fun ⟨j, h⟩ ↦ (hme.mp h).1, fun h ↦ ?_⟩
    obtain ⟨n, hn, -⟩ := hcf.2 x h
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2
    exact ⟨m + 1, hme.mpr ⟨h, .inr ⟨m, Nat.lt_succ_self m, hn⟩⟩⟩
  have hf : Fits T R p a₀ ρ e := by
    refine ⟨fun {i j} hij x hx ↦ ?_, fun j ↦ ?_, fun j x hx ↦ hXT (hme.mp hx).1,
      fun hx ↦ hXp _ (hme.mp hx).1, h0.symm ▸ hρ, hρa, hρf, fun hx hy hxy ↦ ?_⟩
    · obtain ⟨hx, h⟩ := hme.mp hx
      exact hme.mpr ⟨hx, h.imp_right fun ⟨m, hm, h⟩ ↦ ⟨m, hm.trans_le hij, h⟩⟩
    · have h1 : {x | x ∈ X ∧ ∃ m < j, ZFSet.pair x (zfNat m) ∈ c}.Finite :=
        CohenSymmetry.finite_relation (Set.finite_lt_nat j)
          (fun m x ↦ x ∈ X ∧ ZFSet.pair x (zfNat m) ∈ c)
          (fun m _ x y hx hy ↦ hci x hx.1 y hy.1 _ (zfNat_mem_omega m) hx.2 hy.2)
          fun x ⟨hx, m, hm, h⟩ ↦ ⟨m, hm, hx, h⟩
      refine (hef.union h1).subset fun x hx ↦ ?_
      obtain ⟨hx, h⟩ := hme.mp hx
      exact h.imp id fun h ↦ ⟨hx, h⟩
    · exact (hXd _ (hme.mp hx).1 _ hy hxy).imp_right (hex _).mpr
  obtain ⟨hEV, haV⟩ := h₀.mem_model hpV
  have hET {j E a} (hn : Nd p j E a) : E ⊆ T ∧ a ⊆ T :=
    ⟨hp.sub hn, fun x hx ↦ hp.sub hn (hp.mem hn hx)⟩
  let φ (j : ℕ) (E' b : ZFSet.{u}) : Prop := ∃ E ∈ V, ∃ a ∈ V, Nd p (skip i k j) E a ∧
    Above E₀ a₀ E a ∧ Off R a E₀ {y | y ∈ ρ} ∧ (E' ⊆ T ∧ ∀ x ∈ T, x ∈ E' ↔ x ∈ E ∨
      x ∈ X ∧ (x ∈ e₀ ∨ ∃ m : ℕ, m < j ∧ ZFSet.pair x (zfNat m) ∈ c)) ∧
        b ⊆ T ∧ ∀ x ∈ T, x ∈ b ↔ x ∈ a ∨ x ∈ ρ
  have hφ {j E' b} : φ j E' b ↔ ∃ E a, Nd p (skip i k j) E a ∧ Above E₀ a₀ E a ∧
      Off R a E₀ {y | y ∈ ρ} ∧ E' = E ∪ e j ∧ b = a ∪ ρ := by
    constructor
    · rintro ⟨E, hE, a, ha, hn, h1, h2, ⟨h3, h3'⟩, h4, h4'⟩
      refine ⟨E, a, hn, h1, h2, ZFSet.ext fun x ↦ ?_, ZFSet.ext fun x ↦ ?_⟩
      · rw [ZFSet.mem_union, hme]
        refine ⟨fun hx ↦ (h3' x (h3 hx)).mp hx, fun hx ↦ (h3' x ?_).mpr hx⟩
        exact hx.elim (fun hx ↦ (hET hn).1 hx) fun hx ↦ hXT hx.1
      · rw [ZFSet.mem_union]
        refine ⟨fun hx ↦ (h4' x (h4 hx)).mp hx, fun hx ↦ (h4' x ?_).mpr hx⟩
        exact hx.elim (fun hx ↦ (hET hn).2 hx) fun hx ↦ hXT (heX (hρ hx))
    · rintro ⟨E, a, hn, h1, h2, rfl, rfl⟩
      refine ⟨E, (hn.mem_model hpV).1, a, (hn.mem_model hpV).2, hn, h1, h2, ⟨fun x hx ↦ ?_,
        fun x _ ↦ by rw [ZFSet.mem_union, hme]⟩, fun x hx ↦ ?_, fun x _ ↦ ZFSet.mem_union⟩
      · exact (ZFSet.mem_union.mp hx).elim (fun hx ↦ (hET hn).1 hx) fun hx ↦ hXT (hme.mp hx).1
      · exact (ZFSet.mem_union.mp hx).elim (fun hx ↦ (hET hn).2 hx) fun hx ↦ hXT (heX (hρ hx))
  obtain ⟨q, hq, hqs, hqn⟩ := exists_sys (V := V) hT (φ := φ)
    (by unfold φ; nddef [term_skip, def_off hR]) fun j E' b h ↦ by
      obtain ⟨E, a, hn, -, -, rfl, rfl⟩ := hφ.mp h
      refine ⟨⟨fun x hx ↦ ?_, ((hp.fin hn).union (hf.fin j)).subset fun x hx ↦
        ZFSet.mem_union.mp hx⟩, fun x hx ↦ ZFSet.mem_union.mpr ?_⟩
      · exact (ZFSet.mem_union.mp hx).elim (fun hx ↦ hp.sub hn hx) fun hx ↦ hf.sub j hx
      · exact (ZFSet.mem_union.mp hx).imp (fun hx ↦ hp.mem hn hx)
          fun hx ↦ hf.mono (Nat.zero_le j) (hf.mem hx)
  exact ⟨q, hq, e, ⟨hqs, fun {j E' b} ↦ (hqn j E' b).trans hφ⟩, hf, h0, hex⟩

/-- **Grafting in the model.** -/
theorem exists_graft {D : ZFSet.{u} → Prop} (hT : T ∈ V) (hFV : F ∈ V) (hC : C ∈ V)
    (hF : Grafts T R F h C D) : ∃ G ∈ V, IsGraft F h C G := by
  obtain ⟨G, hG, hGs, hGn⟩ := exists_sys (V := V) hT (φ := fun j E a ↦ (j ≤ h ∧ Nd F j E a) ∨
    ∃ i, j = h + 1 + i ∧ ∃ q ∈ C, Nd q i E a) (by nddef) fun j E a h' ↦ by
      rcases h' with ⟨-, h'⟩ | ⟨i, -, q, hq, h'⟩
      · exact ⟨⟨hF.base.sub h', hF.base.fin h'⟩, hF.base.mem h'⟩
      · exact ⟨⟨(hF.sys q hq).sub h', (hF.sys q hq).fin h'⟩, (hF.sys q hq).mem h'⟩
  exact ⟨G, hG, hGs, fun {j E a} ↦ hGn j E a⟩

/-- **Limits in the model.** -/
theorem exists_limit {s : ℕ → ZFSet.{u}} (hT : T ∈ V) (hP : P ∈ V)
    (hs : ∀ j q, ZFSet.pair (zfNat j) q ∈ P ↔ q = s j) (hsys : ∀ j, IsSys T R (s j)) :
    ∃ L ∈ V, IsLimitSys s L := by
  have hV (j) : s j ∈ V := (mem_of_pair (TransitiveModel.trans hP ((hs j _).mpr rfl))).2
  obtain ⟨L, hL, hLs, hLn⟩ := exists_sys (V := V) hT (φ := fun j E a ↦ ∃ q ∈ V,
    ZFSet.pair (zfNat j) q ∈ P ∧ Nd q j E a) (by nddef) fun j E a h' ↦ by
      obtain ⟨q, -, hq, h'⟩ := h'
      obtain rfl := (hs j q).mp hq
      exact ⟨⟨(hsys j).sub h', (hsys j).fin h'⟩, (hsys j).mem h'⟩
  refine ⟨L, hL, hLs, fun {j E a} ↦ (hLn j E a).trans ⟨?_, fun h ↦ ⟨_, hV j, (hs j _).mpr rfl, h⟩⟩⟩
  rintro ⟨q, -, hq, h⟩
  exact (hs j q).mp hq ▸ h

/-- **Thin parts in the model.** -/
theorem exists_thinned (hT : T ∈ V) (hqV : q ∈ V) (hq : IsSys T R q)
    {φ : ℕ → ZFSet.{u} → ZFSet.{u} → Prop}
    (hφ : DefinablePred V (fun ρ : ℕ → ZFSet.{u} ↦ φ (de ℕ (ρ 0)) (ρ 1) (ρ 2))) :
    ∃ q' ∈ V, (∀ z ∈ q', ∃ j E a, z = ZFSet.pair (zfNat j) (ZFSet.pair E a)) ∧
      ∀ j E a, Nd q' j E a ↔ Nd q j E a ∧ φ j E a :=
  exists_sys (V := V) hT (φ := fun j E a ↦ Nd q j E a ∧ φ j E a)
    (.and (def_nd (.const hqV) (.ofDef (.var 0)) (.var 1) (.var 2)) hφ)
      fun _ _ _ h ↦ ⟨⟨hq.sub h.1, hq.fin h.1⟩, hq.mem h.1⟩

end TopologyByExample.Forcing.CompactLSpaces
