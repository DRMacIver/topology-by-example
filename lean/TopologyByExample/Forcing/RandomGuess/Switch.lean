/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Tree
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Selection

/-!
# Selection for one poset

The selection for an iteration of two posets, applied to the poset with one condition and a poset
`Q`, gives a selection for `Q` alone. Here tables for the first poset are functions. So a condition
of `Q` with an interpretation of a table which avoids the bad tests can be strengthened such that
it fulfils a given task, and has again such an interpretation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V} {T : TestSystem.{u}}
  {θ N I A W D C g p x Z : ZFSet.{u}}

/-- The set `g` is a function from pairs of numbers to `A` with graph contained in `W`. -/
structure Values (A W g : ZFSet.{u}) : Prop where
  func : ZFSet.IsFunc natPairs A g
  small : ∀ z ∈ g, z ∈ W

/-- The function `g` interprets the table `D` below the condition `C`: any finite part of `g` is
decided by some stronger condition. -/
def ReadsF (A : ZFSet.{u}) (Q : ForcingPoset V) (g D C : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∃ r ∈ Q.P, ZFSet.pair r C ∈ Q.le ∧ ∀ e ∈ i, ∀ m ∈ i, ∃ a ∈ A,
    ZFSet.pair (ZFSet.pair e m) a ∈ g ∧ ZFSet.pair r (ZFSet.pair (ZFSet.pair e m) a) ∈ D

/-- The function `g` has no bad values in `Z`. -/
def FreeF (bad g Z : ZFSet.{u}) : Prop := ∀ z ∈ Z, ∀ a, ZFSet.pair z a ∈ g → a ∉ bad

/-- The poset with one condition as a first stage. -/
theorem proj_one : Proj (pointPoset V) Q ∅ where
  res _ := by
    rw [restrict_empty_right]
    exact ZFSet.mem_singleton.mpr rfl
  mono _ := by
    rw [restrict_empty_right, restrict_empty_right]
    exact ForcingPoset.onePoint_le.mpr ⟨rfl, rfl⟩
  meet {r s} hr hs := by
    rw [restrict_empty_right] at hs
    obtain ⟨rfl, -⟩ := ForcingPoset.onePoint_le.mp hs
    exact ⟨r, .refl hr, restrict_empty_right r, fun x hx _ ↦ hx⟩
  top {s} hs := by
    rw [restrict_empty_right]
    exact ForcingPoset.onePoint_le.mpr ⟨ZFSet.mem_singleton.mp hs, rfl⟩

private theorem pair_mem_one {y : ZFSet.{u}} :
    ZFSet.pair ∅ y ∈ ZFSet.prod ({∅} : ZFSet.{u}) g ↔ y ∈ g :=
  ZFSet.pair_mem_prod.trans (and_iff_right (ZFSet.mem_singleton.mpr rfl))

/-- Functions are tables for the poset with one condition. -/
theorem Values.table (h : Values A W g) : Table (pointPoset V) natPairs A W (ZFSet.prod {∅} g) where
  sub z hz := by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, h.func.1 hb⟩
  down {q r y} hle hr := by
    obtain ⟨rfl, rfl⟩ := ForcingPoset.onePoint_le.mp hle
    exact hr
  unique {q y a b} h1 h2 := (isFunction_of_isFunc h.func).2 _ _ _
    (ZFSet.pair_mem_prod.mp h1).2 (ZFSet.pair_mem_prod.mp h2).2
  small h1 := h.small _ (ZFSet.pair_mem_prod.mp h1).2
  dense q hq y hy := ⟨q, apply g y, .refl hq, ZFSet.pair_mem_prod.mpr ⟨hq,
    pair_apply_mem (isFunction_of_isFunc h.func) ((dom_eq_of_isFunc h.func).symm ▸ hy)⟩⟩

/-- Tables for the poset with one condition are functions. -/
theorem exists_values {E : ZFSet.{u}} (h : Table (pointPoset V) natPairs A W E) :
    E = ZFSet.prod {∅} (ZFSet.sep (fun y ↦ ZFSet.pair ∅ y ∈ E) (ZFSet.prod natPairs A)) ∧
      Values A W (ZFSet.sep (fun y ↦ ZFSet.pair ∅ y ∈ E) (ZFSet.prod natPairs A)) := by
  have h0 : (∅ : ZFSet.{u}) ∈ (pointPoset V).P := ZFSet.mem_singleton.mpr rfl
  refine ⟨ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩, ⟨⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩,
    fun z hz ↦ ?_⟩⟩
  · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (h.sub hz)
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hy, hz⟩⟩
  · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain rfl := ZFSet.mem_singleton.mp ha
    exact (ZFSet.mem_sep.mp hy).2
  · obtain ⟨q, a, h1, h2⟩ := h.dense ∅ h0 y hy
    obtain ⟨rfl, -⟩ := ForcingPoset.onePoint_le.mp h1
    refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, (h.mem h2).2.2⟩, h2⟩,
      fun b hb ↦ h.unique (ZFSet.mem_sep.mp hb).2 h2⟩
  · obtain ⟨hz, h1⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨y, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hz
    exact h.small h1

/-- The two notions of interpretation agree. -/
theorem reads_iff : Reads A (pointPoset V) Q ∅ (ZFSet.prod {∅} g) D ∅ C ↔ ReadsF A Q g D C := by
  have h0 : (∅ : ZFSet.{u}) ∈ (pointPoset V).P := ZFSet.mem_singleton.mpr rfl
  constructor
  · intro h i hi
    obtain ⟨r, hr, h1, -, h2⟩ := h i hi ∅ h0 (.refl h0)
    refine ⟨r, hr, h1, fun e he m hm ↦ ?_⟩
    obtain ⟨a, ha, h3, h4⟩ := h2 e he m hm
    rw [restrict_empty_right] at h3
    exact ⟨a, ha, pair_mem_one.mp h3, h4⟩
  · intro h i hi s hs _
    obtain rfl := ZFSet.mem_singleton.mp hs
    obtain ⟨r, hr, h1, h2⟩ := h i hi
    refine ⟨r, hr, h1, ?_, fun e he m hm ↦ ?_⟩
    · rw [restrict_empty_right]
      exact .refl h0
    · obtain ⟨a, ha, h3, h4⟩ := h2 e he m hm
      refine ⟨a, ha, ?_, h4⟩
      rw [restrict_empty_right]
      exact pair_mem_one.mpr h3

/-- The two notions of freeness agree. -/
theorem freeOn_one : FreeOn (pointPoset V) T.bad (ZFSet.prod {∅} g) Z ∅ ↔ FreeF T.bad g Z := by
  have h0 : (∅ : ZFSet.{u}) ∈ (pointPoset V).P := ZFSet.mem_singleton.mpr rfl
  constructor
  · exact fun h z hz a ha ↦ h ∅ (.refl h0) z hz a (pair_mem_one.mpr ha)
  · intro h w hw z hz a ha
    obtain ⟨rfl, -⟩ := ForcingPoset.onePoint_le.mp hw
    exact h z hz a (pair_mem_one.mp ha)

/-- **Interpretations exist below every condition.** -/
theorem exists_interpretation (hA : A ∈ V) (hD : Table Q natPairs A W D) (hDV : D ∈ V)
    (hC : C ∈ Q.P) :
    ∃ g ∈ V, Values A W g ∧ ReadsF A Q g D C := by
  have h0 : (∅ : ZFSet.{u}) ∈ (pointPoset V).P := ZFSet.mem_singleton.mpr rfl
  have hF : Start (pointPoset V) Q ∅ (ZFSet.prod {∅} {C}) := by
    refine ⟨fun z hz ↦ ?_, fun hle h ↦ ?_, fun h h' ↦ ?_, fun s hs ↦ ?_, fun h' ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain rfl := ZFSet.mem_singleton.mp hb
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hC⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨hle.mem_left, (ZFSet.pair_mem_prod.mp h).2⟩
    · rw [ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2,
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').2]
    · exact ⟨s, _, .refl hs, ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩⟩
    · rw [restrict_empty_right, ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h').1]
      exact .refl h0
  have he := empty_mem V
  obtain ⟨E, hE, h3, h4⟩ := exists_reads he proj_one hA hD hDV hF
    (prod_mem (singleton_mem he) (singleton_mem (trans Q.P_mem hC)))
  have h5 := h4 _ _ (ZFSet.pair_mem_prod.mpr ⟨h0, ZFSet.mem_singleton.mpr rfl⟩)
  obtain ⟨h6, h7⟩ := exists_values h3
  rw [h6] at h5
  have hg : natPairs ∈ V := prod_mem (omega_mem (M := V)) omega_mem
  exact ⟨_, sep_mem_of_definable (by zfdef) (prod_mem hg hA), h7, reads_iff.mp h5⟩

/-- Interpretations avoid the bad tests in the places which are decided. -/
theorem ReadsF.weaken {C' : ZFSet.{u}} (h : ReadsF A Q g D C) (hC : Q.Le C C') :
    ReadsF A Q g D C' := fun i hi ↦
  let ⟨r, hr, h1, h2⟩ := h i hi
  ⟨r, hr, ForcingPoset.Le.trans h1 hC, h2⟩

private theorem one_mem_model (hm : Model V θ N) (hQN : Has N Q) :
    (∅ : ZFSet.{u}) ∈ N ∧ ({∅} : ZFSet.{u}) ∈ N ∧ Has N (pointPoset V) := by
  have h0 : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega
    hm.elem.2.2 ⟨_, hQN.carrier⟩ (zfNat_mem_omega 0)
  have hs {y : ZFSet.{u}} (hy : y ∈ N) : ({y} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hy hy
    simpa using this
  exact ⟨h0, hs h0, hs h0, hs (elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 h0 h0)⟩

/-- **Selection for one poset.** A condition with an interpretation which avoids the bad tests in
the first `c` rows can be strengthened to fulfil a given task. -/
theorem exists_switch (hm : Model V θ N) (hQN : Has N Q) (hT : T.Mem N) (hG : T.Good N) {c : ℕ}
    (hW : Rated {T.W} W) (hWN : W ∈ N) (hD : Table Q natPairs T.A W D) (hDN : D ∈ N)
    (hg : Values T.A W g) (hgN : g ∈ N) (hZN : Z ∈ N) (hZ : Demand (zfNat c) Z) (hp : p ∈ Q.P)
    (hpN : p ∈ N) (hr : ReadsF T.A Q g D p) (hfree : FreeF T.bad g Z) (hx : x ∈ N) (j : ℕ) :
    ∃ p' ∈ N, ∃ W' ∈ N, ∃ D' ∈ N, ∃ g' ∈ N, ∃ Z' ∈ N, Q.Le p' p ∧ Rated {T.W} W' ∧
      Table Q natPairs T.A W' D' ∧ Values T.A W' g' ∧ Demand (zfNat (c + 1)) Z' ∧
      ReadsF T.A Q g' D' p' ∧ FreeF T.bad g' Z' ∧ Z ⊆ Z' ∧ SameRows (zfNat c) D D' ∧
      Safe T.bad D' Z (zfNat j) p' ∧ Done T {T.W} Q x (zfNat j) (zfNat c) D' p' := by
  obtain ⟨h0, h1, hO⟩ := one_mem_model hm hQN
  have hne : ∃ a, a ∈ N := ⟨_, h0⟩
  have hP0 : (∅ : ZFSet.{u}) ∈ (pointPoset V).P := ZFSet.mem_singleton.mpr rfl
  have hR : ({T.W} : ZFSet.{u}) ∈ N := by
    have := elemSubmodel_upair_mem hm.mem hm.regular hm.omega hm.elem.2.2 hT.W hT.W
    simpa using this
  have hle {u : ZFSet.{u}} (hu : (pointPoset V).Le u ∅) : u = ∅ :=
    (ForcingPoset.onePoint_le.mp hu).1
  have hq : IsNGenericIn V (pointPoset V) N ∅ := by
    refine ⟨hP0, fun X _ hXs hXd v hv ↦ ?_⟩
    obtain rfl := hle hv
    obtain ⟨d, hd, hd'⟩ := hXd ∅ hP0
    obtain rfl := hle hd'
    exact ⟨∅, ZFSet.mem_inter.mpr ⟨hd, h0⟩, ∅, hP0, .refl hP0, .refl hP0⟩
  have hgood : GoodAt T {T.W} (pointPoset V) N ∅ := by
    have hgr := grid_in hm hQN
    have hωN := omega_in hm hQN
    have hA := hT.A
    have hB := hT.B
    constructor
    · intro ρ hρ H hH hHt u hu
      obtain rfl := hle hu
      obtain rfl := ZFSet.mem_singleton.mp hρ
      obtain ⟨h2, h3⟩ := exists_values hHt
      have hdom (i m : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ natPairs :=
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
      have hfn := isFunction_of_isFunc h3.func
      obtain ⟨k, hk⟩ := hG.avoid _ (sep_mem_model hm (Model.prod_mem hm hgr hA) (by bdef hne))
        ⟨h3.func, fun i m ↦ (mem_wide.mp (h3.small _ (pair_apply_mem hfn
          ((dom_eq_of_isFunc h3.func).symm ▸ hdom i m)))).2.2.2⟩
      refine ⟨∅, .refl hP0, k, fun i hi m hm w hw a ha ↦ ?_⟩
      obtain rfl := hle hw
      have h4 := hk i hi m hm
      rwa [apply_eq_of_mem hfn (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hdom i m, (hHt.mem ha).2.2⟩, ha⟩)] at h4
    · intro t ht htt u hu k
      obtain rfl := hle hu
      have hf : ZFSet.IsFunc ZFSet.omega T.B
          (ZFSet.sep (fun y ↦ ZFSet.pair ∅ y ∈ t) (ZFSet.prod ZFSet.omega T.B)) := by
        refine ⟨ZFSet.sep_subset, fun y hy ↦ ?_⟩
        obtain ⟨q, a, h1, h2⟩ := htt.dense ∅ hP0 y hy
        obtain rfl := hle h1
        exact ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, (htt.mem h2).2.2⟩, h2⟩,
          fun b hb ↦ htt.unique (ZFSet.mem_sep.mp hb).2 h2⟩
      have hmem (n : ℕ) := (ZFSet.mem_sep.mp (pair_apply_mem (isFunction_of_isFunc hf)
        ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega.{u} n))).2
      obtain ⟨n, hn, h2⟩ := hG.catch_ _ (sep_mem_model hm (Model.prod_mem hm hωN hB) (by bdef hne))
        ⟨hf, fun n ↦ htt.small (hmem n)⟩ k
      exact ⟨∅, .refl hP0, n, hn, _, h2, hmem n⟩
  obtain ⟨a', ha', p', hp', W', hW', D', hD', E', hE', Z', hZ', h4, h5, h6, h7, h8, h9, -, h11,
    h12, h13, h14, h15⟩ := select hm hO hQN h0 proj_one hT hR hq hgood hW hWN hD hDN
      (hg.table (V := V)) (Model.prod_mem hm h1 hgN) hZN hZ hp hpN
      ((restrict_empty_right p).symm ▸ h0) ((restrict_empty_right p).symm ▸ reads_iff.mpr hr)
      (.refl hP0)
      ((restrict_empty_right p).symm ▸ .refl hP0) (freeOn_one.mpr hfree) hx j
  obtain rfl := hle ha'
  obtain ⟨h16, h17⟩ := exists_values h7
  rw [restrict_empty_right, h16] at h9
  rw [h16] at h11
  have hgr := grid_in hm hQN
  have hA := hT.A
  exact ⟨p', hp', W', hW', D', hD', _, sep_mem_model hm (Model.prod_mem hm hgr hA) (by bdef hne),
    Z', hZ',
    h4, h5, h6, h17, h8, reads_iff.mp h9, freeOn_one.mp h11, h12, h13, h14, h15⟩

end TopologyByExample.Forcing.RandomGuess
