/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.Ground
public import TopologyByExample.Forcing.CaptureTheta.GoodModel
public import TopologyByExample.Forcing.Internal.HTheta

/-!
# Countable elementary models with `T₀`-generic patterns over `WideSource`

Formalizes `notes/forcing/eight-models/extensions.md` lines 59–74 ("Models and
generic objects") for `s : WideSource.{u}`:

1. `exists_marked_of_prep`: every countable pairwise-coherent family
   `a ∈ (prep hD true).P` admits a covering coherent assignment
   `t ∈ assignments V D true` with `Marked hD a t true` (taking the value from
   the least-indexed member of `a` containing each coordinate).
2. `exists_marked_override`: given `Marked hD a s₀ true` and a coherent
   assignment `s'`, extends `s'` to a covering coherent assignment `t' ⊇ s'`
   with `Marked hD a t' true`.
3. `IsElemGeneric`: genericity of a filter `H` relative to a countable
   elementary submodel `N` (without requiring `N` to satisfy Power Set).
4. `GoodCutModel s θ`: packages a countable elementary submodel
   `M₀ ≺ H(θ)^{s.ground}` containing `(distinguished hκ).P` and
   `(distinguished hκ).le`, together with a master condition `(q, t)`
   (`q ∈ s.G`, `t ∈ q`, `Marked hκ q t true`) meeting every dense subset of
   `distinguished hκ` belonging to `M₀`.
5. `GoodCutModel.generic_meets_M₀_dense`: `s.G` meets every dense subset of
   `prep aleph2In_mem true` belonging to `M₀`.
6. `exists_good_cut_model_with_params`: density in `s.ground`'s preparation
   forcing guarantees a `GoodCutModel s θ` whose `M₀` contains any countable
   parameter set `params ∈ s.ground.carrier` with `params ⊆ H(θ)^{s.ground}`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureWide CaptureTheta ZFFormula

/-! ### 1. Covering coherent assignments for `prep` conditions -/

/-- Every `a ∈ (prep hD true).P` can be covered by a single coherent
assignment `t ∈ assignments V D true` (`Marked hD a t true`). -/
theorem exists_marked_of_prep {V : Set ZFSet.{u}} [TransitiveModel V]
    {D a : ZFSet.{u}} (hD : D ∈ V) (ha : a ∈ (prep hD true).P) :
    ∃ t ∈ assignments V D true, Marked hD a t true := by
  obtain ⟨ham, hasub, hacnt, hacoh⟩ := mem_prep.mp ha
  rcases ZFSet.eq_empty_or_nonempty a with rfl | ⟨s₀, hs₀⟩
  · exact ⟨∅, empty_mem_assignments hD,
      ⟨ha, empty_mem_assignments hD,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩
  · obtain ⟨inj, hinjM, hinj⟩ := hacnt
    have hinv_def : Definable2 V fun n s ↦
        (ZFSet.pair s n ∈ inj ∧ s ∈ a) ∨
        ((¬ ∃ s' ∈ a, ZFSet.pair s' n ∈ inj) ∧ s = s₀) := by
      have _ : s₀ ∈ V := TransitiveModel.trans ham hs₀
      zfdef
    obtain ⟨enum, henumM, henumF, henumSpec⟩ :=
      exists_selector_of_definable omega_mem ham hinv_def fun n _ ↦ by
        by_cases h : ∃ s' ∈ a, ZFSet.pair s' n ∈ inj
        · obtain ⟨s', hs', hp⟩ := h; exact ⟨s', hs', .inl ⟨hp, hs'⟩⟩
        · exact ⟨s₀, hs₀, .inr ⟨h, rfl⟩⟩
    have hsurj : ∀ s ∈ a, ∃ n ∈ ZFSet.omega.{u}, apply enum n = s := by
      intro s hs
      obtain ⟨n, hn, -⟩ := hinj.1.2 s hs
      have hnw : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hinj.1.1 hn)).2
      refine ⟨n, hnw, ?_⟩
      rcases henumSpec n hnw with ⟨hp, hs'⟩ | ⟨hno, -⟩
      · exact hinj.2 _ hs' _ hs n hnw hp hn
      · exact (hno ⟨s, hs, hn⟩).elim
    let U := support a
    have hUm : U ∈ V := support_mem ham
    have hUsub : U ⊆ D := support_sub ha
    have hUcnt : IsCountableIn V U := support_countable ha
    have hEm : letters V true ∈ V := letters_mem
    let IsLeast (k n : ZFSet.{u}) : Prop :=
      n ∈ ZFSet.omega.{u} ∧ ∃ s ∈ a, ZFSet.pair n s ∈ enum ∧ k ∈ dom s ∧
        ∀ m ∈ n, ∀ s' ∈ a, ZFSet.pair m s' ∈ enum → k ∉ dom s'
    have hIsLeast_def : Definable2 V IsLeast := by
      have _ := henumM; have _ : ZFSet.omega.{u} ∈ V := omega_mem
      unfold IsLeast; zfdef
    let t := ZFSet.pairSep (fun k v ↦ ∃ n ∈ ZFSet.omega.{u}, IsLeast k n ∧
      ∃ s ∈ a, ZFSet.pair n s ∈ enum ∧ ZFSet.pair k v ∈ s) U (letters V true)
    have htm : t ∈ V := by
      have _ := henumM; have _ : ZFSet.omega.{u} ∈ V := omega_mem
      exact pairSep_mem (by zfdef [hIsLeast_def]) hUm hEm
    have hleast_ex : ∀ k ∈ U, ∃ n ∈ ZFSet.omega.{u}, IsLeast k n := by
      intro k hk
      obtain ⟨s, hsa, hks⟩ := mem_support.mp hk
      obtain ⟨n₀, hn₀, hns⟩ := hsurj s hsa
      let P : ZFSet.{u} → Prop := fun m ↦ m ∈ ZFSet.omega.{u} ∧ k ∈ dom (apply enum m)
      have hne : Set.Nonempty { m : ZFSet.{u} | P m } := ⟨n₀, hn₀, hns.symm ▸ hks⟩
      let n := ZFSet.mem_wf.min { m : ZFSet.{u} | P m } hne
      have hn_mem : P n := ZFSet.mem_wf.min_mem { m : ZFSet.{u} | P m } hne
      refine ⟨n, hn_mem.1, hn_mem.1, apply enum n, apply_mem_codomain henumF hn_mem.1,
        CaptureVertices.graph henumF hn_mem.1, hn_mem.2, fun m hmn s' _ hms' hkm ↦ ?_⟩
      have heq := apply_eq_of_mem (isFunction_of_isFunc henumF) hms'
      exact ZFSet.mem_wf.not_lt_min { m : ZFSet.{u} | P m }
        ⟨isOrdinal_omega.isTransitive n hn_mem.1 hmn, heq.symm ▸ hkm⟩ hmn
    have hleast_uniq : ∀ {k n₁ n₂}, IsLeast k n₁ → IsLeast k n₂ → n₁ = n₂ := by
      intro k n₁ n₂ h1 h2
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem h1.1)
          (isOrdinal_omega.mem h2.1) with hlt | heq | hgt
      · obtain ⟨_, s₁, hs₁, hp₁, hk₁, _⟩ := h1
        obtain ⟨_, _, _, _, _, hmin₂⟩ := h2
        exact (hmin₂ n₁ hlt s₁ hs₁ hp₁ hk₁).elim
      · exact heq
      · obtain ⟨_, s₂, hs₂, hp₂, hk₂, _⟩ := h2
        obtain ⟨_, _, _, _, _, hmin₁⟩ := h1
        exact (hmin₁ n₂ hgt s₂ hs₂ hp₂ hk₂).elim
    have htfn : ZFSet.IsFunc U (letters V true) t := by
      refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
      obtain ⟨n, hnw, hnl⟩ := hleast_ex k hk
      obtain ⟨_, s, hsa, hns, hks, hmin⟩ := hnl
      have hnl'0 : IsLeast k n := ⟨hnw, s, hsa, hns, hks, hmin⟩
      have hs_ass := (mem_assignments hD).mp (hasub hsa)
      obtain ⟨v, hv⟩ := mem_dom.mp hks
      have hve : v ∈ letters V true := (ZFSet.pair_mem_prod.mp (hs_ass.2.1 hv)).2
      refine ⟨v, Filling.pair_mem_pairSep.mpr ⟨hk, hve, n, hnw, hnl'0, s, hsa, hns, hv⟩,
        fun v' hv' ↦ ?_⟩
      obtain ⟨_, _, n', _, hnl', s', _, hns', hv'⟩ := Filling.pair_mem_pairSep.mp hv'
      have hnn := hleast_uniq hnl' hnl'0
      rw [hnn] at hns'
      have hs_eq : s' = s := (isFunction_of_isFunc henumF).2 n s' s hns' hns
      rw [hs_eq] at hv'
      exact hs_ass.2.2.1.2 k v' v hv' hv
    have ht_dom : dom t = U := dom_eq_of_isFunc htfn
    have ht_ass : t ∈ assignments V D true :=
      (mem_assignments hD).mpr
        ⟨htm, fun z hz ↦ by
            obtain ⟨k, hk, v, hv, rfl⟩ := ZFSet.mem_prod.mp (htfn.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hUsub hk, hv⟩,
          isFunction_of_isFunc htfn, ht_dom ▸ hUcnt⟩
    refine ⟨t, ht_ass, ha, ht_ass, fun s hsa k hks ↦ ?_, fun s hsa ↦ ?_⟩
    · rw [ht_dom]; exact mem_support.mpr ⟨s, hsa, hks⟩
    · obtain ⟨m, hmw, hms⟩ := hsurj s hsa
      have hcl_sub : clashes t s ⊆
          { k : ZFSet.{u} | ∃ n ∈ m, k ∈ clashes (apply enum n) s } := by
        rintro k ⟨v₁, v₂, hkt, hks, hne⟩
        obtain ⟨_, _, n, hnw, hnl, s', _, hns', hkn⟩ := Filling.pair_mem_pairSep.mp hkt
        have hs'_eq : s' = apply enum n := (apply_eq_of_mem (isFunction_of_isFunc henumF) hns').symm
        rw [hs'_eq] at hkn
        have hnm : n ∈ m := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hnw)
              (isOrdinal_omega.mem hmw) with hlt | heq | hgt
          · exact hlt
          · exfalso
            rw [heq, hms] at hkn
            exact hne (((mem_assignments hD).mp (hasub hsa)).2.2.1.2 k v₁ v₂ hkn hks)
          · exfalso
            obtain ⟨_, _, _, _, _, hmin⟩ := hnl
            exact hmin m hgt s hsa (hms ▸ CaptureVertices.graph henumF hmw)
              (mem_dom.mpr ⟨v₂, hks⟩)
        exact ⟨n, hnm, v₁, v₂, hkn, hks, hne⟩
      have hfin_m : ({ n : ZFSet.{u} | n ∈ m } : Set ZFSet.{u}).Finite := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmw
        have : ({ n : ZFSet.{u} | n ∈ zfNat k } : Set ZFSet.{u}) =
            (fun i : Fin k ↦ zfNat i.val) '' Set.univ := by
          ext n; simp only [Set.mem_ofPred_eq, Set.mem_image, Set.mem_univ, true_and]
          constructor
          · intro hn
            obtain ⟨r, rfl⟩ :=
              mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hn)
            exact ⟨⟨r, (zfNat_mem_zfNat_iff r k).mp hn⟩, rfl⟩
          · rintro ⟨i, rfl⟩; exact (zfNat_mem_zfNat_iff i.val k).mpr i.isLt
        rw [this]; exact Set.finite_univ.image _
      have hfin_u : (⋃ n ∈ ({ n : ZFSet.{u} | n ∈ m } : Set ZFSet.{u}),
          clashes (apply enum n) s).Finite :=
        hfin_m.biUnion fun n hn ↦
          hacoh _ (apply_mem_codomain henumF (isOrdinal_omega.isTransitive m hmw hn)) _ hsa
      exact hfin_u.subset fun k hk ↦ by
        obtain ⟨n, hn, hcl⟩ := hcl_sub hk
        exact Set.mem_biUnion hn hcl

/-- Given `Marked hD a s₀ true` and an assignment `s' ∈ assignments V D true`
coherent with `s₀`, extend `s'` to a covering coherent assignment `t' ⊇ s'`
with `Marked hD a t' true`. -/
theorem exists_marked_override {V : Set ZFSet.{u}} [TransitiveModel V]
    {D a s₀ s' : ZFSet.{u}} (hD : D ∈ V) (hm : Marked hD a s₀ true)
    (hs' : s' ∈ assignments V D true) (hcoh : Coherent s' s₀) :
    ∃ t' ∈ assignments V D true, s' ⊆ t' ∧ Marked hD a t' true := by
  obtain ⟨ha, hs₀, hcov, hacoh⟩ := hm
  have h1 := (mem_assignments hD).mp hs'
  have h2 := (mem_assignments hD).mp hs₀
  let rest := restrict s₀ (D \ dom s')
  let t' := s' ∪ rest
  have hrest_m : rest ∈ V := restrict_mem h2.1 (sdiff_mem hD (dom_mem h1.1))
  have ht'_m : t' ∈ V := union_mem h1.1 hrest_m
  have ht'_sub : t' ⊆ ZFSet.prod D (letters V true) := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (fun h ↦ h1.2.1 h) (fun h ↦ h2.2.1 (mem_restrict.mp h).1)
  have ht'_fn : IsFunction t' := by
    refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (h1.2.2.1.1 z)
        (fun h ↦ h2.2.2.1.1 z (mem_restrict.mp h).1),
      fun k v₁ v₂ hv₁ hv₂ ↦ ?_⟩
    rcases ZFSet.mem_union.mp hv₁ with h1' | h1' <;>
    rcases ZFSet.mem_union.mp hv₂ with h2' | h2'
    · exact h1.2.2.1.2 k v₁ v₂ h1' h2'
    · obtain ⟨_, l, hl, _, he⟩ := mem_restrict.mp h2'
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      exact ((ZFSet.mem_sdiff.mp hl).2 (mem_dom.mpr ⟨v₁, h1'⟩)).elim
    · obtain ⟨_, l, hl, _, he⟩ := mem_restrict.mp h1'
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      exact ((ZFSet.mem_sdiff.mp hl).2 (mem_dom.mpr ⟨v₂, h2'⟩)).elim
    · exact h2.2.2.1.2 k v₁ v₂ (mem_restrict.mp h1').1 (mem_restrict.mp h2').1
  have hdom_t' : dom t' = dom s' ∪ dom rest := ZFSet.ext fun k ↦ by
    simp only [mem_dom, ZFSet.mem_union]
    constructor
    · rintro ⟨v, hv⟩
      exact (ZFSet.mem_union.mp hv).elim (fun h ↦ .inl ⟨v, h⟩) (fun h ↦ .inr ⟨v, h⟩)
    · rintro (⟨v, hv⟩ | ⟨v, hv⟩)
      · exact ⟨v, ZFSet.mem_union.mpr (.inl hv)⟩
      · exact ⟨v, ZFSet.mem_union.mpr (.inr hv)⟩
  have hdom_rest_sub : dom rest ⊆ dom s₀ := fun k hk ↦ by
    obtain ⟨v, hv⟩ := mem_dom.mp hk; exact mem_dom.mpr ⟨v, (mem_restrict.mp hv).1⟩
  have ht'_cnt : IsCountableIn V (dom t') :=
    hdom_t' ▸ isCountableIn_union (dom_mem h1.1) (dom_mem hrest_m) h1.2.2.2
      (isCountableIn_of_subset (dom_mem hrest_m) (dom_mem h2.1) hdom_rest_sub h2.2.2.2)
  have ht'_ass : t' ∈ assignments V D true :=
    (mem_assignments hD).mpr ⟨ht'_m, ht'_sub, ht'_fn, ht'_cnt⟩
  refine ⟨t', ht'_ass, fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    ha, ht'_ass, fun s hsa k hks ↦ ?_, fun s hsa ↦ ?_⟩
  · have hk0 := hcov s hsa hks
    by_cases hkd : k ∈ dom s'
    · rw [hdom_t']; exact ZFSet.mem_union.mpr (.inl hkd)
    · rw [hdom_t']; refine ZFSet.mem_union.mpr (.inr ?_)
      obtain ⟨v, hv⟩ := mem_dom.mp hk0
      have hkD := (ZFSet.pair_mem_prod.mp (h2.2.1 hv)).1
      exact mem_dom.mpr ⟨v, pair_mem_restrict.mpr ⟨hv, ZFSet.mem_sdiff.mpr ⟨hkD, hkd⟩⟩⟩
  · refine (hcoh.union (hacoh s hsa).symm).symm.subset fun k ⟨v₁, v₂, hkt, hks, hne⟩ ↦ ?_
    rcases ZFSet.mem_union.mp hkt with h1' | h2'
    · obtain ⟨v₀, hv₀⟩ := mem_dom.mp (hcov s hsa (mem_dom.mpr ⟨v₂, hks⟩))
      by_cases heq : v₁ = v₀
      · exact ⟨v₀, v₂, hv₀, ZFSet.mem_union.mpr (.inr hks), heq ▸ hne⟩
      · exact ⟨v₀, v₁, hv₀, ZFSet.mem_union.mpr (.inl h1'), Ne.symm heq⟩
    · exact ⟨v₁, v₂, (mem_restrict.mp h2').1, ZFSet.mem_union.mpr (.inr hks), hne⟩

/-! ### 2. Genericity relative to a countable elementary submodel -/

/-- Genericity of a filter `H` for a forcing poset `P` relative to a
submodel `N` (typically `N ≺ H(θ)^V` countable in `V`). -/
structure IsElemGeneric {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (N : ZFSet.{u}) (H : Set ZFSet.{u}) : Prop where
  /-- Every member of `H` lies in `P.P ∩ N`. -/
  subset : ∀ p ∈ H, p ∈ P.P ∧ p ∈ N
  /-- `P.one ∈ H`. -/
  one_mem : P.one ∈ H
  /-- Upward closure inside `P.P ∩ N`. -/
  upward : ∀ {p q}, p ∈ H → q ∈ P.P → q ∈ N → P.Le p q → q ∈ H
  /-- Downward directedness inside `H`. -/
  directed : ∀ {p q}, p ∈ H → q ∈ H → ∃ r ∈ H, P.Le r p ∧ P.Le r q
  /-- Meets every dense subset of `P` belonging to `N`. -/
  meets_dense : ∀ E ∈ N, P.IsDense E → ∃ p ∈ H, p ∈ E

/-! ### 3. `GoodCutModel` for a `WideSource` -/

/-- A countable elementary submodel `M₀ ≺ H(θ)^{s.ground}` with a master
condition `(q, t) ∈ (distinguished hD).P` (`q ∈ s.G`, `t ∈ q`) supplying
a `T₀`-generic pattern `t ∈ s.base.sys.poset.P` over `N = M₀[s.G]`. -/
structure GoodCutModel (s : WideSource.{u}) (θ : ZFSet.{u}) : Type (u + 1) where
  /-- Regular uncountable cardinal `θ ∈ s.ground.carrier`. -/
  theta_mem : θ ∈ s.ground.carrier
  /-- Regularity of `θ` in `s.ground.carrier`. -/
  theta_reg : IsRegularCardinalIn s.ground.carrier θ
  /-- `ω ∈ θ`. -/
  omega_mem_theta : ZFSet.omega.{u} ∈ θ
  /-- Countable elementary submodel `M₀ ≺ H(θ)^{s.ground}`. -/
  M₀ : ZFSet.{u}
  /-- Elementarity and countability of `M₀`. -/
  M₀_elem : IsCountableElemSubmodel s.ground.carrier M₀
    (heredCardLtIn s.ground.carrier θ)
  /-- `(distinguished hκ).P ∈ M₀`. -/
  dist_P_mem : (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈ M₀
  /-- `(distinguished hκ).le ∈ M₀`. -/
  dist_le_mem : (distinguished (aleph2In_mem (M := s.ground.carrier))).le ∈ M₀
  /-- Master preparation condition `q ∈ s.G`. -/
  q : ZFSet.{u}
  /-- `q ∈ s.G`. -/
  q_mem_G : q ∈ s.G
  /-- Distinguished master pattern `t` in `s.ground.carrier`. -/
  t : ZFSet.{u}
  /-- `Marked hD q t true`. -/
  marked : Marked (aleph2In_mem (M := s.ground.carrier)) q t true
  /-- `t ∈ q`, so `t ∈ anchors s.G = s.base.sys.poset.P`. -/
  t_mem_q : t ∈ q
  /-- `(q, t)` meets every dense subset of `distinguished hD` belonging to `M₀`. -/
  master : ∀ E ∈ M₀,
    (distinguished (aleph2In_mem (M := s.ground.carrier))).IsDense E →
    ∃ r ∈ E, r ∈ M₀ ∧
      (distinguished (aleph2In_mem (M := s.ground.carrier))).Le (ZFSet.pair q t) r

namespace GoodCutModel

variable {s : WideSource.{u}} {θ : ZFSet.{u}} (gm : GoodCutModel s θ)

/-- The distinguished pattern `gm.t` lies in `anchors s.generic`. -/
theorem t_mem_anchors : gm.t ∈ anchors s.generic :=
  mem_anchors.mpr ⟨gm.q, gm.q_mem_G, gm.t_mem_q⟩

/-- The distinguished pattern `gm.t` is a valid condition of `s.base.sys.poset`. -/
theorem t_mem_threads : gm.t ∈ (threads s.generic).P :=
  (threads_P s.generic).symm ▸ gm.t_mem_anchors

/-- `s.G` meets every dense subset of `prep aleph2In_mem true` in `gm.M₀`. -/
theorem generic_meets_M₀_dense {E : ZFSet.{u}} (hE : E ∈ gm.M₀)
    (hD : (prep (aleph2In_mem (M := s.ground.carrier)) true).IsDense E) :
    ∃ r ∈ s.G, r ∈ E ∧ r ∈ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let H := heredCardLtIn s.ground.carrier θ
  have hHTrans : H.IsTransitive :=
    heredCardLtIn_isTransitive gm.theta_mem gm.theta_reg.1
  let E' := ZFSet.sep (fun p ↦ ∃ a ∈ E, ∃ t ∈ s.ground.carrier, p = ZFSet.pair a t)
    (distinguished hκ).P
  have hE'_m : E' ∈ s.ground.carrier := by
    have _ := TransitiveModel.trans (heredCardLtIn_mem gm.theta_mem)
      (gm.M₀_elem.2.2.1 hE)
    exact sep_mem_of_definable (by zfdef) (distinguished hκ).P_mem
  have hE'_H : E' ∈ H :=
    subset_mem_heredCardLtIn_of_mem gm.theta_mem gm.theta_reg.1 hE'_m
      (gm.M₀_elem.2.2.1 gm.dist_P_mem) ZFSet.sep_subset
  have hE'_M₀ : E' ∈ gm.M₀ := by
    let φ : ZFFormula := .ex (.and (.mem 0 2) (.ex (isPair 1 0 2)))
    have h0_M₀ : (∅ : ZFSet.{u}) ∈ gm.M₀ :=
      elemSubmodel_empty_mem gm.theta_mem gm.theta_reg gm.omega_mem_theta
        gm.M₀_elem.2.2 ⟨E, hE⟩
    refine elemSubmodel_sep_mem gm.M₀_elem.2.2 hHTrans (φ := φ)
      (ρ := envCons E (fun _ ↦ ∅))
      (fun i ↦ by cases i with | zero => exact hE | succ _ => exact h0_M₀)
      gm.dist_P_mem hE'_H ZFSet.sep_subset fun r hr ↦ ?_
    have hrH : r ∈ H := hHTrans _ (gm.M₀_elem.2.2.1 gm.dist_P_mem) hr
    have hE_H : E ∈ H := gm.M₀_elem.2.2.1 hE
    rw [ZFSet.mem_sep]
    simp only [φ, realize_ex, realize_and, realize_mem, Set.mem_ofPred_eq,
      envCons_zero, envCons_succ]
    refine ⟨fun ⟨_, a, haE, t, _, heq⟩ ↦ ?_, fun ⟨a, haH, haE, t, htH, hp⟩ ↦ ?_⟩
    · have haH : a ∈ H := hHTrans E hE_H haE
      have htH : t ∈ H :=
        hHTrans _ (hHTrans _ (heq ▸ hrH) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_pair.mpr (.inr rfl))
      exact ⟨a, haH, haE, t, htH,
        (realize_isPair (M := { z | z ∈ H }) (fun _ _ hx hy ↦ hHTrans _ hx hy)
          (x := 1) (y := 0) (p := 2)
          (ρ := envCons t (envCons a (envCons r (envCons E (fun _ ↦ ∅))))) hrH).mpr heq⟩
    · exact ⟨hr, a, haE, t, TransitiveModel.trans (heredCardLtIn_mem gm.theta_mem) htH,
        (realize_isPair (M := { z | z ∈ H }) (fun _ _ hx hy ↦ hHTrans _ hx hy)
          (x := 1) (y := 0) (p := 2)
          (ρ := envCons t (envCons a (envCons r (envCons E (fun _ ↦ ∅))))) hrH).mp hp⟩
  have hE'_dense : (distinguished hκ).IsDense E' := by
    intro p hp
    obtain ⟨a, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hp)
    have hm : Marked hκ a t true := mem_marked.mp hp
    have hins_le : (prep hκ true).Le (insert t a) a :=
      insert_prep hm.family hm.assignment hm.coherent
    obtain ⟨b, hbE, hb_ins⟩ := hD (insert t a) hins_le.mem_left
    have hba : a ⊆ b := fun _ h ↦ (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert_of_mem _ h)
    have htb_in : t ∈ b := (prep_le.mp hb_ins).2.2 (ZFSet.mem_insert _ _)
    obtain ⟨tb, -, htb_m⟩ := exists_marked_of_prep hκ hb_ins.mem_left
    have hcoh : Coherent t tb := (htb_m.coherent t htb_in).symm
    obtain ⟨t', ht'_a, htt', ht'_m⟩ := exists_marked_override hκ htb_m hm.assignment hcoh
    refine ⟨ZFSet.pair b t',
      ZFSet.mem_sep.mpr
        ⟨mem_marked.mpr ht'_m, b, hbE, t', ((mem_assignments hκ).mp ht'_a).1, rfl⟩,
      (marked_le ht'_m hm).mpr ⟨hba, htt'⟩⟩
  obtain ⟨r, hrE', hrM₀, hqr⟩ := gm.master E' hE'_M₀ hE'_dense
  obtain ⟨_, a, haE, t', -, rfl⟩ := ZFSet.mem_sep.mp hrE'
  have haM₀ : a ∈ gm.M₀ :=
    (elemSubmodel_pair_proj_mem gm.theta_mem gm.theta_reg gm.M₀_elem.2.2 hrM₀).1
  have hqa : (prep hκ true).Le gm.q a :=
    prep_le.mpr ⟨gm.marked.family, (mem_marked.mp (distinguished_le.mp hqr).2.1).family,
      ((marked_le gm.marked (mem_marked.mp (distinguished_le.mp hqr).2.1)).mp hqr).1⟩
  exact ⟨a, s.generic.upward gm.q_mem_G hqa.mem_right hqa, haE, haM₀⟩

end GoodCutModel

/-- Maximum variable index occurring in a `ZFFormula`, plus 1. -/
private def varBound : ZFFormula → ℕ
  | .mem a b => max a b + 1
  | .eq a b => max a b + 1
  | .not ψ => varBound ψ
  | .and ψ₁ ψ₂ => max (varBound ψ₁) (varBound ψ₂)
  | .ex ψ => varBound ψ

/-- Build a finite sequence `zfNat m → M₀` agreeing with `ρ` on `< m`. -/
private def mkFinSeq (M₀ : ZFSet.{u}) (m : ℕ) (ρ : ℕ → ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun k v ↦ ∃ i : Fin m, k = zfNat i.val ∧ v = ρ i.val) (zfNat m) M₀

private theorem mkFinSeq_isFunc {M₀ : ZFSet.{u}} {m : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M₀) : ZFSet.IsFunc (zfNat m) M₀ (mkFinSeq M₀ m ρ) := by
  refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hk)
  have hlt : r < m := (zfNat_mem_zfNat_iff r m).mp hk
  refine ⟨ρ r, Filling.pair_mem_pairSep.mpr ⟨hk, hρ r, ⟨r, hlt⟩, rfl, rfl⟩, fun v hv ↦ ?_⟩
  obtain ⟨_, _, i, he, hv'⟩ := Filling.pair_mem_pairSep.mp hv
  have hir : i.val = r := zfNat_injective he.symm
  rw [hv', hir]

/-- Extensionality for set functions with the same domain and codomain. -/
private theorem func_ext_gcm {A B f g : ZFSet.{u}} (hf : ZFSet.IsFunc A B f)
    (hg : ZFSet.IsFunc A B g) (h : ∀ x ∈ A, apply f x = apply g x) : f = g := by
  ext z; constructor
  · intro hz
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    have hy : y = apply f x := (apply_eq_of_mem (isFunction_of_isFunc hf) hz).symm
    rw [hy, h x hx]
    exact pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hx)
  · intro hz
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hg.1 hz)
    have hy : y = apply g x := (apply_eq_of_mem (isFunction_of_isFunc hg) hz).symm
    rw [hy, ← h x hx]
    exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hx)

private theorem envOfFinSeq_mkFinSeq {M₀ : ZFSet.{u}} {m : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M₀) {i : ℕ} (hi : i < m) :
    envOfFinSeq (mkFinSeq M₀ m ρ) i = ρ i := by
  have hf := mkFinSeq_isFunc (m := m) hρ
  unfold envOfFinSeq
  rw [dom_eq_of_isFunc hf, ite_eq_left ((zfNat_mem_zfNat_iff i m).mpr hi)]
  exact apply_eq_of_mem (isFunction_of_isFunc hf)
    (Filling.pair_mem_pairSep.mpr ⟨(zfNat_mem_zfNat_iff i m).mpr hi, hρ i, ⟨i, hi⟩, rfl, rfl⟩)

/-- Tarski–Vaught closure of `M₀ ⊆ H` expressed via `satRel H`
is equivalent to `IsElemSubmodel H M₀`. -/
private theorem isElemSubmodel_iff_tv {H M₀ : ZFSet.{u}} (hsub : M₀ ⊆ H)
    (h0_M₀ : (∅ : ZFSet.{u}) ∈ M₀) :
    IsElemSubmodel H M₀ ↔
      ∀ c ∈ codedFormulas.{u}, ∀ s ∈ finSeqs M₀,
        (∃ y ∈ H, ∃ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H y s s' ∧
          ZFSet.pair c s' ∈ satRel H) →
        ∃ y ∈ M₀, ∃ s' ∈ finSeqs M₀, IsConsFinSeq ZFSet.omega.{u} H y s s' ∧
          ZFSet.pair c s' ∈ satRel H := by
  constructor
  · rintro ⟨-, hiff⟩ c hc s hs ⟨y, hyH, s', hs'H, hcons, hsat⟩
    obtain ⟨φ, rfl⟩ := ZFSet.mem_range.mp hc
    obtain ⟨n, hnW, hsF⟩ := mem_finSeqs.mp hs
    have hsF_H : ZFSet.IsFunc n H s :=
      ⟨fun p hp ↦ by
          obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hj, hsub hv⟩, hsF.2⟩
    have hρM₀ : ∀ i, envOfFinSeq s i ∈ M₀ := fun i ↦ by
      unfold envOfFinSeq
      split_ifs with hi
      · rw [dom_eq_of_isFunc hsF] at hi; exact apply_mem_codomain hsF hi
      · exact h0_M₀
    have hs'_eq : s' = consFinSeq y s := by
      have hc2 := consFinSeq_isConsFinSeq hyH hnW hsF_H
      have ⟨n1, _, hf1, hs1, h01, hsc1⟩ := hcons
      have ⟨n2, _, hf2, hs2, h02, hsc2⟩ := hc2
      have hn_eq : n1 = n2 := (dom_eq_of_isFunc hf1).symm.trans (dom_eq_of_isFunc hf2)
      have hn_n : n1 = n := (dom_eq_of_isFunc hf1).symm.trans (dom_eq_of_isFunc hsF_H)
      subst hn_eq; subst hn_n
      refine func_ext_gcm hs1 hs2 fun idx hidx ↦ ?_
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hidx)
      cases r with
      | zero =>
        exact (apply_eq_of_mem (isFunction_of_isFunc hs1) h01).trans
          (apply_eq_of_mem (isFunction_of_isFunc hs2) h02).symm
      | succ k =>
        have hk : zfNat.{u} k ∈ zfNat m :=
          (zfNat_mem_zfNat_iff k m).mpr
            (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff (k + 1) (m + 1)).mp hidx))
        have hkv : ZFSet.pair (zfNat k) (apply s (zfNat k)) ∈ s :=
          pair_apply_mem (isFunction_of_isFunc hsF_H) ((dom_eq_of_isFunc hsF_H).symm ▸ hk)
        have hvm : apply s (zfNat k) ∈ H := (ZFSet.pair_mem_prod.mp (hsF_H.1 hkv)).2
        exact (apply_eq_of_mem (isFunction_of_isFunc hs1) (hsc1 _ hk _ hvm hkv)).trans
          (apply_eq_of_mem (isFunction_of_isFunc hs2) (hsc2 _ hk _ hvm hkv)).symm
    have hrealH := (pair_mem_satRel hs'H).mp hsat
    rw [hs'_eq, envOfFinSeq_consFinSeq hyH hnW hsF_H] at hrealH
    have hexH : Realize { z | z ∈ H } (.ex φ) (envOfFinSeq s) := ⟨y, hyH, hrealH⟩
    obtain ⟨y', hy'M₀, hrealM₀⟩ := (hiff (.ex φ) (envOfFinSeq s) hρM₀).mpr hexH
    have hrealH' := (hiff φ (envCons y' (envOfFinSeq s))
      (fun i ↦ by cases i <;> [exact hy'M₀; exact hρM₀ _])).mp hrealM₀
    let s'' := consFinSeq y' s
    have hs''M₀ : s'' ∈ finSeqs M₀ := consFinSeq_mem_finSeqs hy'M₀ hs
    have hs''H : s'' ∈ finSeqs H :=
      let ⟨m, hm, hf⟩ := mem_finSeqs.mp hs''M₀
      mem_finSeqs.mpr ⟨m, hm, ⟨fun p hp ↦ by
          obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hj, hsub hv⟩, hf.2⟩⟩
    have hcons' := consFinSeq_isConsFinSeq (hsub hy'M₀) hnW hsF_H
    refine ⟨y', hy'M₀, s'', hs''M₀, hcons', (pair_mem_satRel hs''H).mpr ?_⟩
    rwa [envOfFinSeq_consFinSeq (hsub hy'M₀) hnW hsF_H]
  · intro htv
    refine ⟨hsub, fun φ ρ hρ ↦ ?_⟩
    induction φ generalizing ρ with
    | mem _ _ => rfl
    | eq _ _ => rfl
    | not ψ ih => exact not_congr (ih ρ hρ)
    | and ψ₁ ψ₂ ih₁ ih₂ => exact and_congr (ih₁ ρ hρ) (ih₂ ρ hρ)
    | ex ψ ih =>
      constructor
      · rintro ⟨y, hyM₀, hreal⟩
        exact ⟨y, hsub hyM₀, (ih (envCons y ρ) (fun i ↦ by
          cases i <;> [exact hyM₀; exact hρ _])).mp hreal⟩
      · rintro ⟨y, hyH, hreal⟩
        let m := ψ.freeBound
        let s := mkFinSeq M₀ m ρ
        have hsF : ZFSet.IsFunc (zfNat m) M₀ s := mkFinSeq_isFunc hρ
        have hsM₀ : s ∈ finSeqs M₀ := mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsF⟩
        have hsF_H : ZFSet.IsFunc (zfNat m) H s :=
          ⟨fun p hp ↦ by
              obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hp)
              exact ZFSet.pair_mem_prod.mpr ⟨hj, hsub hv⟩, hsF.2⟩
        have hsH : s ∈ finSeqs H := mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsF_H⟩
        let s' := consFinSeq y s
        have hs'H : s' ∈ finSeqs H := consFinSeq_mem_finSeqs hyH hsH
        have hcons := consFinSeq_isConsFinSeq hyH (zfNat_mem_omega m) hsF_H
        have hsat : ZFSet.pair (codeFormula ψ) s' ∈ satRel H := by
          refine (pair_mem_satRel hs'H).mpr ?_
          rw [envOfFinSeq_consFinSeq hyH (zfNat_mem_omega m) hsF_H]
          refine (realize_congr (fun i hi ↦ ?_)).mp hreal
          cases i with
          | zero => rfl
          | succ j => exact (envOfFinSeq_mkFinSeq hρ (Nat.lt_of_succ_lt hi)).symm
        obtain ⟨y', hy'M₀, s'', hs''M₀, hcons', hsat'⟩ :=
          htv (codeFormula ψ) (codeFormula_mem_codedFormulas ψ) s hsM₀
            ⟨y, hyH, s', hs'H, hcons, hsat⟩
        have hs''_eq : s'' = consFinSeq y' s := by
          have hc2 := consFinSeq_isConsFinSeq (hsub hy'M₀) (zfNat_mem_omega m) hsF_H
          have ⟨n1, _, hf1, hs1, h01, hsc1⟩ := hcons'
          have ⟨n2, _, hf2, hs2, h02, hsc2⟩ := hc2
          have hn_eq : n1 = n2 := (dom_eq_of_isFunc hf1).symm.trans (dom_eq_of_isFunc hf2)
          have hn_m : n1 = zfNat m := (dom_eq_of_isFunc hf1).symm.trans (dom_eq_of_isFunc hsF_H)
          subst hn_eq; subst hn_m
          refine func_ext_gcm hs1 hs2 fun idx hidx ↦ ?_
          obtain ⟨r, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hidx)
          cases r with
          | zero =>
            exact (apply_eq_of_mem (isFunction_of_isFunc hs1) h01).trans
              (apply_eq_of_mem (isFunction_of_isFunc hs2) h02).symm
          | succ k =>
            have hk : zfNat.{u} k ∈ zfNat m :=
              (zfNat_mem_zfNat_iff k m).mpr
                (Nat.lt_of_succ_lt_succ ((zfNat_mem_zfNat_iff (k + 1) (m + 1)).mp hidx))
            have hkv : ZFSet.pair (zfNat k) (apply s (zfNat k)) ∈ s :=
              pair_apply_mem (isFunction_of_isFunc hsF_H) ((dom_eq_of_isFunc hsF_H).symm ▸ hk)
            have hvm : apply s (zfNat k) ∈ H := (ZFSet.pair_mem_prod.mp (hsF_H.1 hkv)).2
            exact (apply_eq_of_mem (isFunction_of_isFunc hs1) (hsc1 _ hk _ hvm hkv)).trans
              (apply_eq_of_mem (isFunction_of_isFunc hs2) (hsc2 _ hk _ hvm hkv)).symm
        have hs''H : s'' ∈ finSeqs H :=
          let ⟨k, hk, hf⟩ := mem_finSeqs.mp hs''M₀
          mem_finSeqs.mpr ⟨k, hk, ⟨fun p hp ↦ by
              obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
              exact ZFSet.pair_mem_prod.mpr ⟨hj, hsub hv⟩, hf.2⟩⟩
        have hreal' := (pair_mem_satRel hs''H).mp hsat'
        rw [hs''_eq, envOfFinSeq_consFinSeq (hsub hy'M₀) (zfNat_mem_omega m) hsF_H] at hreal'
        refine ⟨y', hy'M₀, (ih (envCons y' ρ) (fun i ↦ by
          cases i <;> [exact hy'M₀; exact hρ _])).mpr ?_⟩
        refine (realize_congr (fun i hi ↦ ?_)).mp hreal'
        cases i with
        | zero => rfl
        | succ j => exact envOfFinSeq_mkFinSeq hρ (Nat.lt_of_succ_lt hi)

set_option linter.longDeclaration false in
/-- Density in `s.ground`'s preparation forcing produces a `GoodCutModel s θ`
whose `M₀` contains any prescribed countable parameter set
`params ∈ s.ground.carrier` with `params ⊆ H(θ)^{s.ground}`. -/
theorem exists_good_cut_model_with_params (s : WideSource.{u}) {θ params : ZFSet.{u}}
    (hθM : θ ∈ s.ground.carrier) (hθReg : IsRegularCardinalIn s.ground.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hDP : (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈
      heredCardLtIn s.ground.carrier θ)
    (hDL : (distinguished (aleph2In_mem (M := s.ground.carrier))).le ∈
      heredCardLtIn s.ground.carrier θ)
    (hpm : params ∈ s.ground.carrier)
    (hpsub : params ⊆ heredCardLtIn s.ground.carrier θ)
    (hpcnt : IsCountableIn s.ground.carrier params) :
    ∃ gm : GoodCutModel s θ, params ⊆ gm.M₀ := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  let Q_dist := distinguished hκ
  let H := heredCardLtIn s.ground.carrier θ
  have hHm : H ∈ s.ground.carrier := heredCardLtIn_mem hθM
  have hHTrans : H.IsTransitive := heredCardLtIn_isTransitive hθM hθReg.1
  have hC_m : codedFormulas.{u} ∈ s.ground.carrier := codedFormulas_mem
  have hS_m : satRel H ∈ s.ground.carrier := satRel_mem hHm
  have hFH_m : finSeqs H ∈ s.ground.carrier := finSeqs_mem_of_mem hHm
  have hω_m : ZFSet.omega.{u} ∈ s.ground.carrier := omega_mem
  let TV (M₀ : ZFSet.{u}) : Prop :=
    ∀ c ∈ codedFormulas.{u}, ∀ s₀ ∈ finSeqs M₀,
      (∃ y ∈ H, ∃ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H y s₀ s' ∧
        ZFSet.pair c s' ∈ satRel H) →
      ∃ y ∈ M₀, ∃ s' ∈ finSeqs M₀, IsConsFinSeq ZFSet.omega.{u} H y s₀ s' ∧
        ZFSet.pair c s' ∈ satRel H
  let Good (q : ZFSet.{u}) : Prop :=
    ∃ M₀ ∈ TreePoset.ctbl s.ground.carrier H, ∃ t ∈ assignments s.ground.carrier
        (aleph2In s.ground.carrier) true,
      params ⊆ M₀ ∧ Q_dist.P ∈ M₀ ∧ Q_dist.le ∈ M₀ ∧
      TV M₀ ∧ Marked hκ q t true ∧ t ∈ q ∧
      ∀ E ∈ M₀, Q_dist.IsDense E →
        ∃ r ∈ E, r ∈ M₀ ∧ Q_dist.Le (ZFSet.pair q t) r
  have hGood_def : Definable1 s.ground.carrier Good := by
    have _ := hHm; have _ := hpm; have _ := hC_m; have _ := hS_m; have _ := hFH_m; have _ := hω_m
    have _ := Q_dist.P_mem; have _ := Q_dist.le_mem
    have _ := TreePoset.ctbl_mem hHm
    have _ := assignments_mem (wide := true) hκ
    have hfs_d : Definable2 s.ground.carrier fun M₀ F ↦ F = finSeqs M₀ := by
      have h1 : Definable2 s.ground.carrier fun M₀ F ↦
          ∀ seq ∈ s.ground.carrier, seq ∈ F ↔ ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n M₀ seq := by
        zfdef
      exact h1.of_iff fun ρ hρ ↦ by
        have hfm := finSeqs_mem_of_mem (hρ 0)
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ s.ground.carrier
          · exact (hall z hz).trans mem_finSeqs.symm
          · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hz (TransitiveModel.trans hfm h)).elim⟩
        · intro he z _; rw [he]; exact mem_finSeqs
    have hcons3 : Definable3 s.ground.carrier fun y s₀ s' ↦
        IsConsFinSeq ZFSet.omega.{u} H y s₀ s' := by
      unfold IsConsFinSeq; zfdef
    have hTV_def : Definable1 s.ground.carrier TV := by
      have _ : ∀ M₀ ∈ s.ground.carrier, finSeqs M₀ ∈ s.ground.carrier :=
        fun _ hm ↦ finSeqs_mem_of_mem hm
      have h1 : Definable1 s.ground.carrier fun M₀ ↦
          ∃ FM ∈ s.ground.carrier, FM = finSeqs M₀ ∧
          ∀ c ∈ codedFormulas.{u}, ∀ s₀ ∈ FM,
            (∃ y ∈ H, ∃ s' ∈ finSeqs H, IsConsFinSeq ZFSet.omega.{u} H y s₀ s' ∧
              ZFSet.pair c s' ∈ satRel H) →
            ∃ y ∈ M₀, ∃ s' ∈ FM, IsConsFinSeq ZFSet.omega.{u} H y s₀ s' ∧
              ZFSet.pair c s' ∈ satRel H := by
        zfdef [hfs_d, hcons3]
      exact h1.of_iff fun ρ hρ ↦ by
        change (∃ FM ∈ s.ground.carrier, FM = finSeqs (ρ 0) ∧ _) ↔ TV (ρ 0)
        exact ⟨fun ⟨_, _, he, hh⟩ ↦ by subst he; exact hh,
          fun hh ↦ ⟨finSeqs (ρ 0), finSeqs_mem_of_mem (hρ 0), rfl, hh⟩⟩
    have hMarked_def : Definable2 s.ground.carrier fun q t ↦ Marked hκ q t true := by
      have h1 : Definable2 s.ground.carrier fun q t ↦
          ZFSet.pair q t ∈ Q_dist.P := by zfdef
      exact h1.of_iff fun _ _ ↦ mem_marked (hD := hκ)
    have hDense_def : Definable1 s.ground.carrier fun E ↦ Q_dist.IsDense E := by
      unfold ForcingPoset.IsDense; zfdef [CapturePatterns.le_def Q_dist]
    unfold Good
    zfdef [hTV_def, hMarked_def, hDense_def, CapturePatterns.le_def Q_dist]
  let D_good := ZFSet.sep Good P_prep.P
  have hD_m : D_good ∈ s.ground.carrier := sep_mem_of_definable hGood_def P_prep.P_mem
  obtain ⟨q, hqG, hqD⟩ := s.generic.meets_dense D_good hD_m fun a₀ ha₀ ↦ by
    obtain ⟨t₀, ht₀, hm₀⟩ := exists_marked_of_prep hκ ha₀
    obtain ⟨a₀', ha₀'P, t₀', ht₀'P, hpeq⟩ :=
      ZFSet.mem_prod.mp (marked_sub hκ true (mem_marked.mpr hm₀))
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    have ha₀H : a₀ ∈ H :=
      hHTrans _ (hHTrans _ (hHTrans _ hDP (mem_marked.mpr hm₀)) (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    have ht₀H : t₀ ∈ H :=
      hHTrans _ (hHTrans _ (hHTrans _ hDP (mem_marked.mpr hm₀)) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_pair.mpr (.inr rfl))
    have hpairH : ZFSet.pair a₀ t₀ ∈ H := hHTrans _ hDP (mem_marked.mpr hm₀)
    let base := params ∪ {Q_dist.P, Q_dist.le, ZFSet.pair a₀ t₀}
    have hbm : base ∈ s.ground.carrier :=
      union_mem hpm (insert_mem Q_dist.P_mem (insert_mem Q_dist.le_mem
        (singleton_mem (pair_mem (mem_prep.mp ha₀).1 ((mem_assignments hκ).mp ht₀).1))))
    have hbsub : base ⊆ H := fun z hz ↦ by
      rcases ZFSet.mem_union.mp hz with h | h
      · exact hpsub h
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h'
        · exact hDP
        · rcases ZFSet.mem_insert_iff.mp h' with rfl | h''
          · exact hDL
          · rw [ZFSet.mem_singleton.mp h'']; exact hpairH
    have hpair_m : ZFSet.pair a₀ t₀ ∈ s.ground.carrier :=
      pair_mem (mem_prep.mp ha₀).1 ((mem_assignments hκ).mp ht₀).1
    have h1_m : ({ZFSet.pair a₀ t₀} : ZFSet.{u}) ∈ s.ground.carrier := singleton_mem hpair_m
    have h2_m : ({Q_dist.le, ZFSet.pair a₀ t₀} : ZFSet.{u}) ∈ s.ground.carrier :=
      insert_mem Q_dist.le_mem h1_m
    have hbcnt : IsCountableIn s.ground.carrier base :=
      isCountableIn_union hpm (insert_mem Q_dist.P_mem h2_m) hpcnt
        (isCountableIn_insert Q_dist.P_mem h2_m
          (isCountableIn_insert Q_dist.le_mem h1_m (isCountableIn_singleton hpair_m)))
    obtain ⟨M₀, hM₀m, hbM₀, hEl⟩ := exists_countable_elemSubmodel hHm hbm hbsub hbcnt
    have hQP_M₀ : Q_dist.P ∈ M₀ := hbM₀ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
    have hQL_M₀ : Q_dist.le ∈ M₀ :=
      hbM₀ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
    have hp_M₀ : ZFSet.pair a₀ t₀ ∈ M₀ :=
      hbM₀ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))))
    obtain ⟨r, hrP, hra₀, hrmaster⟩ :=
      exists_good_model_distinguished hκ hθM hθReg hEl hQP_M₀ hQL_M₀
        (mem_marked.mpr hm₀) hp_M₀
    obtain ⟨q₀, _, t, _, rfl⟩ := ZFSet.mem_prod.mp (marked_sub hκ true hrP)
    have hmq₀ : Marked hκ q₀ t true := mem_marked.mp hrP
    let q := insert t q₀
    have hq_le_q₀ : P_prep.Le q q₀ := insert_prep hmq₀.family hmq₀.assignment hmq₀.coherent
    have hmq : Marked hκ q t true :=
      ⟨hq_le_q₀.mem_left, hmq₀.assignment,
       fun s hsa k hks ↦ (ZFSet.mem_insert_iff.mp hsa).elim
         (fun he ↦ he ▸ hks) (fun h ↦ hmq₀.covers s h hks),
       fun s hsa ↦ (ZFSet.mem_insert_iff.mp hsa).elim
         (fun he ↦ by subst he; exact coherent_self ((mem_assignments hκ).mp hmq₀.assignment).2.2.1)
         (fun h ↦ hmq₀.coherent s h)⟩
    have hqt_le_r : Q_dist.Le (ZFSet.pair q t) (ZFSet.pair q₀ t) :=
      (marked_le hmq hmq₀).mpr ⟨fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun _ h ↦ h⟩
    have hq_le_a₀ : P_prep.Le q a₀ :=
      hq_le_q₀.trans (prep_le.mpr ⟨hmq₀.family, hm₀.family, ((marked_le hmq₀ hm₀).mp hra₀).1⟩)
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hq_le_q₀.mem_left,
      M₀, (TreePoset.mem_ctbl hHm).mpr ⟨hM₀m, hEl.2.2.1, hEl.2.1⟩,
      t, hmq.assignment,
      fun _ h ↦ hbM₀ (ZFSet.mem_union.mpr (.inl h)),
      hQP_M₀, hQL_M₀,
      (isElemSubmodel_iff_tv hEl.2.2.1
        (elemSubmodel_empty_mem hθM hθReg hωθ hEl.2.2 ⟨Q_dist.P, hQP_M₀⟩)).mp hEl.2.2,
      hmq, ZFSet.mem_insert _ _,
      fun E hEM₀ hED ↦
        let ⟨w, hwE, hwM₀, hqw⟩ := hrmaster E hEM₀ hED
        ⟨w, hwE, hwM₀, hqt_le_r.trans hqw⟩⟩,
      hq_le_a₀⟩
  obtain ⟨-, M₀, hM₀ctbl, t, -, hpM₀, hQP_M₀, hQL_M₀, hTV, hmq, htq, hmaster⟩ :=
    ZFSet.mem_sep.mp hqD
  obtain ⟨hM₀m, hM₀H, hM₀cnt⟩ := (TreePoset.mem_ctbl hHm).mp hM₀ctbl
  have h0_M₀ : (∅ : ZFSet.{u}) ∈ M₀ := by
    by_contra h0n
    have h0H : (∅ : ZFSet.{u}) ∈ H := empty_mem_heredCardLtIn hθM hθReg.1 hωθ
    have hf0 : ZFSet.IsFunc (zfNat 0) H ∅ :=
      ⟨ZFSet.empty_subset _, fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    have hf0M : ZFSet.IsFunc (zfNat 0) M₀ ∅ :=
      ⟨ZFSet.empty_subset _, fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    have hs0 : (∅ : ZFSet.{u}) ∈ finSeqs H := mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, hf0⟩
    have hs0M : (∅ : ZFSet.{u}) ∈ finSeqs M₀ := mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, hf0M⟩
    have hsat0 : ZFSet.pair (codeFormula (ZFFormula.isEmpty 0)) (consFinSeq ∅ ∅) ∈ satRel H := by
      refine (pair_mem_satRel (consFinSeq_mem_finSeqs h0H hs0)).mpr ?_
      rw [envOfFinSeq_consFinSeq h0H (zfNat_mem_omega 0) hf0]
      exact (realize_isEmpty (fun _ _ hx hy ↦ hHTrans _ hx hy) h0H).mpr rfl
    have hcons0 := consFinSeq_isConsFinSeq h0H (zfNat_mem_omega 0) hf0
    obtain ⟨y, hyM₀, s', hs'M₀, hcons', hsat'⟩ := hTV (codeFormula (ZFFormula.isEmpty 0))
      (codeFormula_mem_codedFormulas _) ∅ hs0M
      ⟨∅, h0H, consFinSeq ∅ ∅, consFinSeq_mem_finSeqs h0H hs0, hcons0, hsat0⟩
    have hs'H : s' ∈ finSeqs H :=
      let ⟨k, hk, hf⟩ := mem_finSeqs.mp hs'M₀
      mem_finSeqs.mpr ⟨k, hk, ⟨fun p hp ↦ by
          obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
          exact ZFSet.pair_mem_prod.mpr ⟨hj, hM₀H hv⟩, hf.2⟩⟩
    have hr := (pair_mem_satRel hs'H).mp hsat'
    have hs'_eq : s' = consFinSeq y ∅ := by
      have ⟨n1, _, hf1, hs1, h01, _⟩ := hcons'
      have ⟨n2, _, hf2, hs2, h02, _⟩ := consFinSeq_isConsFinSeq (hM₀H hyM₀) (zfNat_mem_omega 0) hf0
      have hn0 : n1 = zfNat 0 := (dom_eq_of_isFunc hf1).symm.trans (dom_eq_of_isFunc hf0)
      have hn0' : n2 = zfNat 0 := (dom_eq_of_isFunc hf2).symm.trans (dom_eq_of_isFunc hf0)
      rw [hn0] at hs1; rw [hn0'] at hs2
      exact func_ext_gcm hs1 hs2 fun idx hidx ↦ by
        have hi0 : idx = ∅ := by
          have : idx ∈ ({∅} : ZFSet.{u}) := by simpa [zfNat] using hidx
          exact ZFSet.mem_singleton.mp this
        rw [hi0]
        exact (apply_eq_of_mem (isFunction_of_isFunc hs1) h01).trans
          (apply_eq_of_mem (isFunction_of_isFunc hs2) h02).symm
    rw [hs'_eq, envOfFinSeq_consFinSeq (hM₀H hyM₀) (zfNat_mem_omega 0) hf0] at hr
    have hy0 : y = ∅ := (realize_isEmpty (fun _ _ hx hy ↦ hHTrans _ hx hy) (hM₀H hyM₀)).mp hr
    exact h0n (hy0 ▸ hyM₀)
  exact ⟨{
    theta_mem := hθM
    theta_reg := hθReg
    omega_mem_theta := hωθ
    M₀ := M₀
    M₀_elem := ⟨hM₀m, hM₀cnt,
      (isElemSubmodel_iff_tv hM₀H h0_M₀).mpr hTV⟩
    dist_P_mem := hQP_M₀
    dist_le_mem := hQL_M₀
    q := q
    q_mem_G := hqG
    t := t
    marked := hmq
    t_mem_q := htq
    master := hmaster
  }, hpM₀⟩

end TopologyByExample.Forcing.CaptureWideModels
