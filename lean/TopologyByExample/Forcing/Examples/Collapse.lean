/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mostowski
public import TopologyByExample.Forcing.Preservation

/-!
# Collapse Forcing and the Consistency of `CH`

This file formalizes the `σ`-closed forcing poset `Col(ω₁, P(ω))` inside any transitive model `M`
of ZFC as the forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)` ordered by reverse
inclusion (`p ≤ q ↔ q ⊆ p`):

* `collapsePoset M`: the collapse forcing poset in `M`.
* `collapsePoset_isSigmaClosed`: `collapsePoset M` is `σ`-closed in `M`.
* `collapsePoset_CH`: for any countable transitive model `M` and `M`-generic filter `G` on
  `collapsePoset M.carrier`, `CHIn (M.extend (collapsePoset M.carrier) hG).carrier`.
* `exists_extension_CH`: every CTM has a generic extension satisfying `CH`.
* `exists_ctm_CH`: there exists a countable transitive model of ZFC satisfying `CH`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### The Collapse Forcing Poset -/

/-- The `σ`-closed forcing poset of countable partial functions `ω₁^M ⇀ P^M(ω)`, ordered by
reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collapsePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega))
      (cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega)))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∈ M :=
      cntPartialFunsIn_mem aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]
    exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        cntPartialFunsIn M (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
      rw [mem_cntPartialFunsIn aleph1In_mem
        (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collapsePoset_P {p : ZFSet.{u}} :
    p ∈ (collapsePoset M).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) ∧
        IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)

theorem collapsePoset_le_iff {p q : ZFSet.{u}} :
    (collapsePoset M).Le p q ↔
      p ∈ (collapsePoset M).P ∧ q ∈ (collapsePoset M).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collapsePoset M).le ↔ _
  dsimp only [collapsePoset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-! ### `collapsePoset M` is `σ`-Closed -/

/-- `collapsePoset M` is `σ`-closed in `M`: the union of any descending `ω`-sequence of countable
partial functions is a countable partial function extending all of them. -/
theorem collapsePoset_isSigmaClosed : IsSigmaClosed M (collapsePoset M) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m
    induction m with
    | zero =>
      intro n hn
      have : n = 0 := by omega
      subst this; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := (collapsePoset_le_iff.mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collapsePoset M).P := by
    intro p hp
    obtain ⟨w, hwp⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) := by
    intro z hz
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact (mem_collapsePoset_P.mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact (mem_collapsePoset_P.mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      have hw₁w : w₁ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩
      have hw₂w : w₂ ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hw₁w
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hw₂w
      have hp₁eq : p₁ = apply s (zfNat.{u} n₁) := (apply_eq_of_mem hsFn hw₁).symm
      have hp₂eq : p₂ = apply s (zfNat.{u} n₂) := (apply_eq_of_mem hsFn hw₂).symm
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) (hp₁eq ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) (hp₂eq ▸ h2')
      have hmP : apply s (zfNat.{u} m) ∈ (collapsePoset M).P :=
        apply_mem_codomain hsFunc (zfNat_mem_omega m)
      exact (mem_collapsePoset_P.mp hmP).2.2.1.2 a b₁ b₂ h1m h2m
  -- `dom q = ⋃_{n ∈ ω} dom (s(n))` is a countable union of countable sets in `M`!
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  have hDomFuncDef : Definable2 M (fun n d =>
      (n ∈ ZFSet.omega ∧ d = dom (apply s n)) ∨ (n ∉ ZFSet.omega ∧ d = ∅)) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => or_congr (and_congr_right fun hn => ?_) Iff.rfl
    constructor
    · rintro ⟨p, _, hnp, hdeq⟩; rw [hdeq, apply_eq_of_mem hsFn hnp]
    · intro hd
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    refine hDomFuncDef.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    split_ifs with hn
    · simp [hn]
    · simp [hn]
  have hDomAtMem : ∀ n ∈ ZFSet.omega, domAt n ∈ M := fun n hn => by
    dsimp only [domAt]; split_ifs
    exact dom_mem (apply_mem hsM (hTrans hW hn))
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW hDomAtMem hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x
    rw [mem_dom, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      have hpeq : p = apply s n := (apply_eq_of_mem hsFn hnp).symm
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]
      dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, hpeq ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this
        exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]
    dsimp only [domAt]; split_ifs
    exact (mem_collapsePoset_P.mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collapsePoset M).P := mem_collapsePoset_P.mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  refine ⟨q, hqP, fun n => collapsePoset_le_iff.mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-! ### Density and `CH` in the Generic Extension -/

/-- For every `x ∈ P^M(ω)`, the set of conditions in `collapsePoset M` having `x` in their range
is in `M` and dense in `collapsePoset M`. -/
private theorem collapsePoset_dense_surj {x : ZFSet.{u}}
    (hx : x ∈ TransitiveModel.powersetIn M ZFSet.omega) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) (collapsePoset M).P
    D ∈ M ∧ (collapsePoset M).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hPowM := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have hxM : x ∈ M := hTrans hPowM hx
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α x ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hxM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collapsePoset M).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := mem_collapsePoset_P.mp hpP
  -- Since `dom p` is countable and `ω₁^M` is uncountable, pick `α ∈ ω₁^M \ dom p`.
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno
    push Not at hno
    exact not_isCountableIn_aleph1In
      (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
        (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α x) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hxM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, x, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨y, hp⟩),
      fun h => h.elim (fun h1 => ⟨x, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨y, hp⟩ => ⟨y, Or.inr hp⟩)⟩
  have hqP : q ∈ (collapsePoset M).P := by
    rw [mem_collapsePoset_P]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hx⟩
    · exact hpsub h'
  have hqD : q ∈ D := ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩
  exact ⟨q, hqD, collapsePoset_le_iff.mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

/-- **Consistency of `CH` via `σ`-closed collapse forcing:** forcing with `collapsePoset M.carrier`
over any countable transitive model `M` produces a generic extension `M[G]` satisfying `CH`. -/
theorem collapsePoset_CH (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (collapsePoset M.carrier) G) :
    CHIn (M.extend (collapsePoset M.carrier) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hclosed : IsSigmaClosed M.carrier poset := collapsePoset_isSigmaClosed
  have hPowEq : TransitiveModel.powersetIn MG ZFSet.omega =
      TransitiveModel.powersetIn M.carrier ZFSet.omega :=
    sigmaClosed_powersetIn_omega_eq M poset hclosed hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M poset hclosed hG
  -- `F = ⋃₀ G ∈ MG` is a partial function `ω₁^{M[G]} ⇀ P^{M[G]}(ω)` surjective onto `P^{M[G]}(ω)`.
  let F := ZFSet.sUnion (genericSet poset G)
  have hFMG : F ∈ MG :=
    TransitiveModel.sUnion_mem (genericSet_mem_genericExtension poset hG.toIsFilter)
  have hFsub : F ⊆ ZFSet.prod (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    rw [h1Eq, hPowEq]
    intro z hz
    obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
    rw [mem_genericSet hG.subset] at hpG
    exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.1 hzp
  have hFFn : IsFunction F := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hpG, hzp⟩ := ZFSet.mem_sUnion.mp hz
      rw [mem_genericSet hG.subset] at hpG
      exact (mem_collapsePoset_P.mp (hG.subset hpG)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁G, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂G, h2'⟩ := ZFSet.mem_sUnion.mp h2
      rw [mem_genericSet hG.subset] at hp₁G hp₂G
      obtain ⟨r, hrG, hr1, hr2⟩ := hG.directed hp₁G hp₂G
      have hrsub1 := (collapsePoset_le_iff.mp hr1).2.2
      have hrsub2 := (collapsePoset_le_iff.mp hr2).2.2
      have hrFn := (mem_collapsePoset_P.mp (hG.subset hrG)).2.2.1
      exact hrFn.2 a b₁ b₂ (hrsub1 h1') (hrsub2 h2')
  -- Extend `F` by mapping every `α ∈ ω₁^{M[G]} \ dom F` to `∅ ∈ P^{M[G]}(ω)`.
  have h0MG : (∅ : ZFSet.{u}) ∈ MG := TransitiveModel.empty_mem MG
  have h0Pow : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn MG ZFSet.omega :=
    (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr
      ⟨h0MG, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  let domF := dom F
  have hdomFMG : domF ∈ MG := dom_mem hFMG
  let pad := ZFSet.sep (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅)
    (ZFSet.prod (aleph1In MG) {∅})
  have hpadMG : pad ∈ MG := by
    have hP : Definable1 MG (fun pr => ∃ α ∈ aleph1In MG, α ∉ domF ∧ pr = ZFSet.pair α ∅) :=
      (Delta0Pred.bex_const hTransMG (aleph1In_mem (M := MG))
        ((Delta0Pred.mem_const hdomFMG 0).not.and
          ((Delta0Pred.isPair hTransMG hNeMG 1 0 2).spec h0MG))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP
      (TransitiveModel.prod_mem (aleph1In_mem (M := MG)) (TransitiveModel.singleton_mem h0MG))
  let g := F ∪ pad
  have hgMG : g ∈ MG := TransitiveModel.union_mem hFMG hpadMG
  have hgFunc : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) g := by
    refine ⟨fun z hz => ?_, fun α hα => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hF | hpad
      · exact hFsub hF
      · obtain ⟨_, α, hα1, _, rfl⟩ := ZFSet.mem_sep.mp hpad
        exact ZFSet.pair_mem_prod.mpr ⟨hα1, h0Pow⟩
    · by_cases hαF : α ∈ domF
      · obtain ⟨y, hαy⟩ := mem_dom.mp hαF
        refine ⟨y, ZFSet.mem_union.mpr (Or.inl hαy), fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact hFFn.2 α y' y h1 hαy
        · obtain ⟨_, α', _, hα'n, heq⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp heq
          exact (hα'n hαF).elim
      · refine ⟨∅, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.mem_singleton.mpr rfl⟩, α, hα, hαF, rfl⟩)),
          fun y' hy' => ?_⟩
        rcases ZFSet.mem_union.mp hy' with h1 | h2
        · exact (hαF (mem_dom.mpr ⟨y', h1⟩)).elim
        · obtain ⟨_, α', _, _, heq⟩ := ZFSet.mem_sep.mp h2
          exact (ZFSet.pair_inj.mp heq).2
  have hgSurj : HasSurjectionIn MG (aleph1In MG) (TransitiveModel.powersetIn MG ZFSet.omega) := by
    refine ⟨g, hgMG, hgFunc, fun x hx => ?_⟩
    have hxM : x ∈ TransitiveModel.powersetIn M.carrier ZFSet.omega := hPowEq ▸ hx
    obtain ⟨hDM, hDdense⟩ := collapsePoset_dense_surj (M := M.carrier) hxM
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDdense
    obtain ⟨_, α, hα1, hαxp⟩ := ZFSet.mem_sep.mp hpD
    have hαxF : ZFSet.pair α x ∈ F :=
      ZFSet.mem_sUnion.mpr ⟨p, (mem_genericSet hG.subset).mpr hpG, hαxp⟩
    exact ⟨α, h1Eq ▸ hα1, ZFSet.mem_union.mpr (Or.inl hαxF)⟩
  exact (chIn_iff_hasSurjectionIn (M := MG)).mpr hgSurj

/-- Every countable transitive model of ZFC has a generic extension in which `CH` holds. -/
theorem exists_extension_CH (M : CTM.{u}) :
    ∃ (poset : ForcingPoset M.carrier) (G : Set ZFSet.{u}) (hG : IsGeneric poset G),
      CHIn (M.extend poset hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let poset := collapsePoset M.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M poset poset.one_mem_P
  exact ⟨poset, G, hG, collapsePoset_CH M hG⟩

/-- There exists a countable transitive model of ZFC in which the Continuum Hypothesis holds. -/
theorem exists_ctm_CH : ∃ M : CTM.{u}, CHIn M.carrier := by
  obtain ⟨M₀⟩ := exists_ctm.{u}
  obtain ⟨poset, G, hG, hCH⟩ := exists_extension_CH M₀
  exact ⟨M₀.extend poset hG, hCH⟩

end TopologyByExample.Forcing
