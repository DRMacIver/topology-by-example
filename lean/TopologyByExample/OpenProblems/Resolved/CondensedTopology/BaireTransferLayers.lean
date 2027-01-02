/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferStems
import TopologyByExample.Forcing.Model.Recursion
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Restrict
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Layered orders of Hechler conditions

Let `Q` be a forcing order in a transitive model and `δ` an ordinal of the model. We construct a
finite-support iteration of Hechler forcing of length `δ` after `Q` in which the order is given by
explicit decisions. A condition is a condition of `Q`, or it is a triple of an earlier condition
`c`, a stage `j` and a pair of a stem and a total name for a bound function read by the conditions
of the stage `j`. The order requires that the new values of a stem lie above values of the name
decided by the earlier condition.

* `exists_class_recursion`: recursion along an ordinal with a definable class function.
* `Hechler.Layers`: the orders of all stages, with the descriptions of their conditions and order.
* `Hechler.exists_layers`: they exist in every transitive model.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable class function can be iterated along an ordinal of the model. -/
theorem exists_class_recursion {δ : ZFSet.{u}} (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ)
    {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hΦ : Definable3 M Φ)
    (h : ∀ i ∈ M, ∀ f ∈ M, ∃ y ∈ M, Φ i f y ∧ ∀ y' ∈ M, Φ i f y' → y' = y) :
    ∃ F ∈ M, IsFunction F ∧ dom F = δ ∧ ∀ i ∈ δ, Φ i (restrict F i) (apply F i) := by
  classical
  let G (i f : ZFSet.{u}) : ZFSet.{u} :=
    if hh : i ∈ M ∧ f ∈ M then (h i hh.1 f hh.2).choose else ∅
  have hG (i) (hi : i ∈ M) (f) (hf : f ∈ M) : G i f ∈ M ∧ Φ i f (G i f) ∧
      ∀ y' ∈ M, Φ i f y' → y' = G i f := by
    have he : G i f = (h i hi f hf).choose := dite_eq_left ⟨hi, hf⟩
    rw [he]
    exact (h i hi f hf).choose_spec
  have hd : Definable3 M fun i f y ↦ y = G i f := by
    refine hΦ.of_iff fun ρ hρ ↦ ?_
    have := hG _ (hρ 0) _ (hρ 1)
    exact ⟨fun he ↦ this.2.2 _ (hρ 2) he, fun he ↦ by
      have h' := this.2.1
      rwa [← he] at h'⟩
  have hF : wfRecGraph G δ ∈ M := wfRecGraph_mem (fun i hi f hf ↦ (hG i hi f hf).1) hd hδ
  obtain ⟨hf, hdom, hv⟩ := wfRecGraph_props G δ
  refine ⟨_, hF, hf, hdom, fun i hi ↦ ?_⟩
  have hr : restrict (wfRecGraph G δ) i = wfRecGraph G i := by
    ext p
    rw [mem_restrict, mem_wfRecGraph, mem_wfRecGraph]
    constructor
    · rintro ⟨⟨y, -, rfl⟩, z, hz, w, he⟩
      obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he
      exact ⟨y, hz, rfl⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨⟨y, ho.isTransitive _ hi hy, rfl⟩, y, hy, _, rfl⟩
  rw [hv i hi, hr, wfRec_eq]
  exact (hG i (trans hδ hi) _ (hr ▸ restrict_mem hF (trans hδ hi))).2.1

namespace Hechler

/-- A condition of the first order. -/
@[expose] noncomputable def base (q : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair q ∅

/-- A condition with the last stage `j`, the earlier part `c`, the stem `s` and the name `τ`. -/
@[expose] noncomputable def top (c j s τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair c (ZFSet.pair j (ZFSet.pair s τ))

/-- Each decision about the name `τ` contains a decision of a smaller value of `τ'`. -/
@[expose] def Refines (P : ForcingPoset M) (τ τ' : ZFSet.{u}) : Prop :=
  ∀ v ∈ natSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ P.P, ZFSet.pair (ZFSet.pair v m) t ∈ τ →
    ∃ m' ∈ ZFSet.omega.{u}, m' ⊆ m ∧ ∃ t' ∈ P.P, P.Le t t' ∧
      ZFSet.pair (ZFSet.pair v m') t' ∈ τ'

theorem top_inj {c j s τ c' j' s' τ' : ZFSet.{u}} (h : top c j s τ = top c' j' s' τ') :
    c = c' ∧ j = j' ∧ s = s' ∧ τ = τ' := by
  obtain ⟨h1, h⟩ := ZFSet.pair_inj.mp h
  obtain ⟨h2, h⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, h2, ZFSet.pair_inj.mp h⟩

theorem base_ne_top {q c j s τ : ZFSet.{u}} : base q ≠ top c j s τ := fun h ↦ by
  have he := (ZFSet.pair_inj.mp h).2
  have hm : ({j} : ZFSet.{u}) ∈ (∅ : ZFSet.{u}) := by
    rw [he, ZFSet.pair]
    exact ZFSet.mem_pair.mpr (.inl rfl)
  exact ZFSet.notMem_empty _ hm

theorem base_inj {q q' : ZFSet.{u}} (h : base q = base q') : q = q' := (ZFSet.pair_inj.mp h).1

/-- The orders of the stages of the layered iteration of length `δ` over the order `Q`. -/
structure Layers (Q : ForcingPoset M) (δ : ZFSet.{u}) (L : ZFSet.{u} → ForcingPoset M) :
    Prop where
  mem_iff : ∀ i ∈ insert δ δ, ∀ x, x ∈ (L i).P ↔ (∃ q ∈ Q.P, x = base q) ∨
    ∃ j ∈ i, ∃ c ∈ (L j).P, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, TotalName (L j) τ ∧ x = top c j s τ
  le_iff : ∀ i ∈ insert δ δ, ∀ x y, (L i).Le x y ↔
    (∃ q ∈ Q.P, ∃ q' ∈ Q.P, x = base q ∧ y = base q' ∧ Q.Le q q') ∨
    ∃ j ∈ i, ∃ c ∈ (L j).P, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, TotalName (L j) τ ∧ x = top c j s τ ∧
      ((L j).Le c y ∨ ∃ c' ∈ (L j).P, ∃ s' ∈ natSeqs.{u}, ∃ τ' ∈ M, TotalName (L j) τ' ∧
        y = top c' j s' τ' ∧ (L j).Le c c' ∧ Follows (L j) c s s' τ' ∧ Refines (L j) τ τ')
  one : ∀ i ∈ insert δ δ, (L i).one = base Q.one
  /-- The sequence belongs to the model. -/
  table : ∃ F ∈ M, ∀ i ∈ insert δ δ, apply F i = ZFSet.pair (L i).P (L i).le

section Raw

private def RefinesOn (A R τ τ' : ZFSet.{u}) : Prop :=
  ∀ v ∈ natSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, ∀ t ∈ A, ZFSet.pair (ZFSet.pair v m) t ∈ τ →
    ∃ m' ∈ ZFSet.omega.{u}, m' ⊆ m ∧ ∃ t' ∈ A, ZFSet.pair t t' ∈ R ∧
      ZFSet.pair (ZFSet.pair v m') t' ∈ τ'

private def CondAt (M : Set ZFSet.{u}) (Q f i x : ZFSet.{u}) : Prop :=
  (∃ q ∈ Q, x = base q) ∨ ∃ j ∈ i, ∃ A ∈ M, ∃ R ∈ M, ZFSet.pair j (ZFSet.pair A R) ∈ f ∧
    ∃ c ∈ A, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, NameOn A R τ ∧ x = top c j s τ

private def LeAt (M : Set ZFSet.{u}) (Q l f i x y : ZFSet.{u}) : Prop :=
  (∃ q ∈ Q, ∃ q' ∈ Q, x = base q ∧ y = base q' ∧ ZFSet.pair q q' ∈ l) ∨
    ∃ j ∈ i, ∃ A ∈ M, ∃ R ∈ M, ZFSet.pair j (ZFSet.pair A R) ∈ f ∧
      ∃ c ∈ A, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, NameOn A R τ ∧ x = top c j s τ ∧
        (ZFSet.pair c y ∈ R ∨ ∃ c' ∈ A, ∃ s' ∈ natSeqs.{u}, ∃ τ' ∈ M, NameOn A R τ' ∧
          y = top c' j s' τ' ∧ ZFSet.pair c c' ∈ R ∧ FollowsOn A R c s s' τ' ∧
            RefinesOn A R τ τ')

private def StepAt (M : Set ZFSet.{u}) (Q l i f y : ZFSet.{u}) : Prop :=
  ∃ A ∈ M, ∃ R ∈ M, y = ZFSet.pair A R ∧ (∀ x ∈ M, x ∈ A ↔ CondAt M Q f i x) ∧
    ∀ z ∈ M, z ∈ R ↔ ∃ x ∈ A, ∃ y ∈ A, z = ZFSet.pair x y ∧ LeAt M Q l f i x y

private theorem def_condAt {Q : ZFSet.{u}} (hQ : Q ∈ M) : Definable3 M (CondAt M Q) := by
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  unfold CondAt NameOn base top
  zfdef

private theorem def_stepAt {Q l : ZFSet.{u}} (hQ : Q ∈ M) (hl : l ∈ M) :
    Definable3 M (StepAt M Q l) := by
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  unfold StepAt LeAt NameOn FollowsOn RefinesOn base top snoc
  zfdef [def_condAt hQ]

private theorem exists_step {Q l i f : ZFSet.{u}} (hQ : Q ∈ M) (hl : l ∈ M) (hi : i ∈ M)
    (hf : f ∈ M) : ∃ y ∈ M, StepAt M Q l i f y ∧ ∀ y' ∈ M, StepAt M Q l i f y' → y' = y := by
  have hF : natSeqs.{u} ∈ M := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  let U := ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion (ZFSet.sUnion f))))
  have hU : U ∈ M := by
    iterate 5 refine sUnion_mem ?_
    exact hf
  have hsub {j A R : ZFSet.{u}} (h : ZFSet.pair j (ZFSet.pair A R) ∈ f) : A ⊆ U := by
    intro c hc
    have h1 : ZFSet.pair A R ∈ ZFSet.sUnion (ZFSet.sUnion f) :=
      ZFSet.mem_sUnion.mpr ⟨{j, ZFSet.pair A R}, ZFSet.mem_sUnion.mpr ⟨_, h, by
        unfold ZFSet.pair; simp⟩, by simp⟩
    refine ZFSet.mem_sUnion.mpr ⟨A, ZFSet.mem_sUnion.mpr ⟨{A}, ZFSet.mem_sUnion.mpr
      ⟨_, h1, ?_⟩, ZFSet.mem_singleton.mpr rfl⟩, hc⟩
    unfold ZFSet.pair; simp
  let N := powersetIn M (ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) U)
  have hUw := prod_mem (prod_mem hF hw) hU
  have hN : N ∈ M := powersetIn_mem hUw
  let B := ZFSet.prod Q {∅} ∪ ZFSet.prod U (ZFSet.prod i (ZFSet.prod natSeqs N))
  have hB : B ∈ M := union_mem (prod_mem hQ (singleton_mem (empty_mem M)))
    (prod_mem hU (prod_mem hi (prod_mem hF hN)))
  let A := ZFSet.sep (CondAt M Q f i) B
  have hdc : Definable1 M (CondAt M Q f i) := by zfdef [def_condAt hQ]
  have hA : A ∈ M := sep_mem_of_definable hdc hB
  have hAi (x : ZFSet.{u}) : x ∈ A ↔ CondAt M Q f i x := by
    refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨ZFSet.mem_union.mpr ?_, h⟩⟩
    rcases h with ⟨q, hq, rfl⟩ | ⟨j, hj, A, -, R, -, hp, c, hc, s, hs, τ, hτ, hn, rfl⟩
    · exact .inl (ZFSet.pair_mem_prod.mpr ⟨hq, ZFSet.mem_singleton.mpr rfl⟩)
    refine .inr (ZFSet.pair_mem_prod.mpr ⟨hsub hp hc, ZFSet.pair_mem_prod.mpr ⟨hj,
      ZFSet.pair_mem_prod.mpr ⟨hs, (mem_powersetIn hUw).mpr ⟨hτ, fun z hz ↦ ?_⟩⟩⟩⟩)
    obtain ⟨a, ha, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hn.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hsub hp ht⟩
  let R := ZFSet.sep (fun z ↦ ∃ x ∈ A, ∃ y ∈ A, z = ZFSet.pair x y ∧ LeAt M Q l f i x y)
    (ZFSet.prod A A)
  have hR : R ∈ M := by
    refine sep_mem_of_definable ?_ (prod_mem hA hA)
    unfold LeAt NameOn FollowsOn RefinesOn base top snoc
    zfdef
  have hRi (z : ZFSet.{u}) : z ∈ R ↔ ∃ x ∈ A, ∃ y ∈ A, z = ZFSet.pair x y ∧
      LeAt M Q l f i x y := by
    refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
    obtain ⟨x, hx, y, hy, rfl, -⟩ := h
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  refine ⟨_, pair_mem hA hR, ⟨A, hA, R, hR, rfl, fun x _ ↦ hAi x, fun z _ ↦ hRi z⟩, ?_⟩
  rintro _ - ⟨A', hA', R', hR', rfl, h1, h2⟩
  obtain rfl : A' = A := ZFSet.ext fun x ↦
    ⟨fun h ↦ (hAi x).mpr ((h1 x (trans hA' h)).mp h),
      fun h ↦ (h1 x (trans hA h)).mpr ((hAi x).mp h)⟩
  rw [show R' = R from ZFSet.ext fun z ↦
    ⟨fun h ↦ (hRi z).mpr ((h2 z (trans hR' h)).mp h),
      fun h ↦ (h2 z (trans hR h)).mpr ((hRi z).mp h)⟩]

private def IsCond (M : Set ZFSet.{u}) (Q : ZFSet.{u}) (A R : ZFSet.{u} → ZFSet.{u})
    (i x : ZFSet.{u}) : Prop :=
  (∃ q ∈ Q, x = base q) ∨ ∃ j ∈ i, ∃ c ∈ A j, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M,
    NameOn (A j) (R j) τ ∧ x = top c j s τ

private def IsLe (M : Set ZFSet.{u}) (Q l : ZFSet.{u}) (A R : ZFSet.{u} → ZFSet.{u})
    (i x y : ZFSet.{u}) : Prop :=
  (∃ q ∈ Q, ∃ q' ∈ Q, x = base q ∧ y = base q' ∧ ZFSet.pair q q' ∈ l) ∨
    ∃ j ∈ i, ∃ c ∈ A j, ∃ s ∈ natSeqs.{u}, ∃ τ ∈ M, NameOn (A j) (R j) τ ∧ x = top c j s τ ∧
      (ZFSet.pair c y ∈ R j ∨ ∃ c' ∈ A j, ∃ s' ∈ natSeqs.{u}, ∃ τ' ∈ M, NameOn (A j) (R j) τ' ∧
        y = top c' j s' τ' ∧ ZFSet.pair c c' ∈ R j ∧ FollowsOn (A j) (R j) c s s' τ' ∧
          RefinesOn (A j) (R j) τ τ')

private theorem exists_raw (Q : ForcingPoset M) {D : ZFSet.{u}} (hD : D ∈ M)
    (ho : ZFSet.IsOrdinal D) : ∃ F ∈ M, ∃ A R : ZFSet.{u} → ZFSet.{u}, ∀ i ∈ D,
      A i ∈ M ∧ R i ∈ M ∧ apply F i = ZFSet.pair (A i) (R i) ∧
      (∀ x, x ∈ A i ↔ IsCond M Q.P A R i x) ∧
      ∀ z, z ∈ R i ↔ ∃ x ∈ A i, ∃ y ∈ A i, z = ZFSet.pair x y ∧ IsLe M Q.P Q.le A R i x y := by
  obtain ⟨F, hF, hf, hd, hs⟩ := exists_class_recursion hD ho (def_stepAt Q.P_mem Q.le_mem)
    fun i hi f hf ↦ exists_step Q.P_mem Q.le_mem hi hf
  choose! A hA R hR he h1 h2 using hs
  have hp {i j a b : ZFSet.{u}} (hi : i ∈ D) (hj : j ∈ i) :
      ZFSet.pair j (ZFSet.pair a b) ∈ restrict F i ↔ a = A j ∧ b = R j := by
    have hjD := ho.isTransitive _ hi hj
    rw [pair_mem_restrict, and_iff_left hj]
    constructor
    · intro h
      exact ZFSet.pair_inj.mp ((apply_eq_of_mem hf h).symm.trans (he j hjD))
    · rintro ⟨rfl, rfl⟩
      rw [← he j hjD]
      exact pair_apply_mem hf (hd.symm ▸ hjD)
  refine ⟨F, hF, A, R, fun i hi ↦ ⟨hA i hi, hR i hi, he i hi, fun x ↦ ?_, fun z ↦ ?_⟩⟩
  · have h : CondAt M Q.P (restrict F i) i x ↔ IsCond M Q.P A R i x := by
      refine or_congr Iff.rfl (exists_congr fun j ↦ and_congr_right fun hj ↦ ?_)
      constructor
      · rintro ⟨a, -, b, -, hm, h⟩
        obtain ⟨rfl, rfl⟩ := (hp hi hj).mp hm
        exact h
      · have hjD := ho.isTransitive _ hi hj
        exact fun h ↦ ⟨_, hA j hjD, _, hR j hjD, (hp hi hj).mpr ⟨rfl, rfl⟩, h⟩
    rw [← h]
    refine ⟨fun hx ↦ (h1 i hi x (trans (hA i hi) hx)).mp hx, fun hx ↦ (h1 i hi x ?_).mpr hx⟩
    rcases hx with ⟨q, hq, rfl⟩ | ⟨j, hj, a, ha, b, -, -, c, hc, s, hs, τ, hτ, -, rfl⟩
    · exact pair_mem (trans Q.P_mem hq) (empty_mem M)
    · exact pair_mem (trans ha hc) (pair_mem (trans (trans hD hi) hj)
        (pair_mem (trans natSeqs_mem hs) hτ))
  · have h (x y : ZFSet.{u}) :
        LeAt M Q.P Q.le (restrict F i) i x y ↔ IsLe M Q.P Q.le A R i x y := by
      refine or_congr Iff.rfl (exists_congr fun j ↦ and_congr_right fun hj ↦ ?_)
      constructor
      · rintro ⟨a, -, b, -, hm, h⟩
        obtain ⟨rfl, rfl⟩ := (hp hi hj).mp hm
        exact h
      · have hjD := ho.isTransitive _ hi hj
        exact fun h ↦ ⟨_, hA j hjD, _, hR j hjD, (hp hi hj).mpr ⟨rfl, rfl⟩, h⟩
    simp only [← h]
    refine ⟨fun hz ↦ (h2 i hi z (trans (hR i hi) hz)).mp hz, fun hz ↦ (h2 i hi z ?_).mpr hz⟩
    obtain ⟨x, hx, y, hy, rfl, -⟩ := hz
    exact pair_mem (trans (hA i hi) hx) (trans (hA i hi) hy)

/-- The new values of a composite extension follow the weakest name. -/
private theorem followsOn_trans {A R c c' s s' s'' τ' τ'' : ZFSet.{u}}
    (ht : ∀ x y z, ZFSet.pair x y ∈ R → ZFSet.pair y z ∈ R → ZFSet.pair x z ∈ R)
    (hs : s ∈ natSeqs) (hs' : s' ∈ natSeqs) (hc : ZFSet.pair c c' ∈ R) (h : FollowsOn A R c s s' τ')
    (h' : FollowsOn A R c' s' s'' τ'') (hr : RefinesOn A R τ' τ'') :
    FollowsOn A R c s s'' τ'' := by
  refine ⟨h'.1.trans h.1, fun v hv k hk hsv hvs ↦ ?_⟩
  have hvk := snoc_mem_finSeqs hv hk
  have hold (hle : snoc v k ⊆ s') : ∃ m ∈ ZFSet.omega.{u}, m ⊆ k ∧ ∃ t ∈ A,
      ZFSet.pair c t ∈ R ∧ ZFSet.pair (ZFSet.pair v m) t ∈ τ'' := by
    obtain ⟨m, hm, hmk, t, ht', hct, hp⟩ := h'.2 v hv k hk hsv hle
    exact ⟨m, hm, hmk, t, ht', ht _ _ _ hc hct, hp⟩
  rcases finSeqs_prefix_linear hvk hs' hs hvs h.1 with h1 | h1
  · exact hold h1
  rcases (subset_snoc_iff hs' hv hk).mp h1 with h1 | h1
  · exact hold (h1 ▸ fun _ h ↦ h)
  obtain ⟨m, hm, hmk, t, ht', hct, hp⟩ := h.2 v hv k hk h1 hvs
  obtain ⟨m', hm', hmm, t', ht'', htt, hp'⟩ := hr v hv m hm t ht' hp
  exact ⟨m', hm', hmm.trans hmk, t', ht'', ht _ _ _ hct htt, hp'⟩

/-- No new values impose no requirement. -/
private theorem followsOn_refl {A R c s τ : ZFSet.{u}} : FollowsOn A R c s s τ := by
  refine ⟨fun _ h ↦ h, fun v _ k _ h1 h2 ↦ ?_⟩
  have : ZFSet.pair (dom v) k ∈ v := h1 (h2 (mem_snoc.mpr (.inl rfl)))
  exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨k, this⟩)).elim

private theorem raw_preorder (Q : ForcingPoset M) {D : ZFSet.{u}} (ho : ZFSet.IsOrdinal D)
    {A R : ZFSet.{u} → ZFSet.{u}} (h : ∀ i ∈ D, (∀ x, x ∈ A i ↔ IsCond M Q.P A R i x) ∧
      ∀ z, z ∈ R i ↔ ∃ x ∈ A i, ∃ y ∈ A i, z = ZFSet.pair x y ∧ IsLe M Q.P Q.le A R i x y)
    (i : ZFSet.{u}) (hi : i ∈ D) : (∀ x ∈ A i, ZFSet.pair x x ∈ R i) ∧
      (∀ x y z, ZFSet.pair x y ∈ R i → ZFSet.pair y z ∈ R i → ZFSet.pair x z ∈ R i) ∧
      (∀ x ∈ A i, ZFSet.pair x (base Q.one) ∈ R i) ∧
      ∀ j ∈ i, A j ⊆ A i ∧ ∀ x ∈ A j, ∀ y, ZFSet.pair x y ∈ R i ↔ ZFSet.pair x y ∈ R j := by
  induction i using ZFSet.inductionOn with
  | h i ih =>
  have hle {i x y : ZFSet.{u}} (hi : i ∈ D) : ZFSet.pair x y ∈ R i ↔
      x ∈ A i ∧ y ∈ A i ∧ IsLe M Q.P Q.le A R i x y := by
    refine ((h i hi).2 _).trans ⟨?_, fun ⟨hx, hy, h⟩ ↦ ⟨x, hx, y, hy, rfl, h⟩⟩
    rintro ⟨x', hx, y', hy, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hx, hy, h⟩
  have hiD {j} (hj : j ∈ i) : j ∈ D := ho.isTransitive _ hi hj
  have hbase {i q : ZFSet.{u}} (hi : i ∈ D) (hq : q ∈ Q.P) : base q ∈ A i :=
    ((h i hi).1 _).mpr (.inl ⟨q, hq, rfl⟩)
  have hsub {j} (hj : j ∈ i) : A j ⊆ A i := fun x hx ↦ by
    rcases ((h j (hiD hj)).1 x).mp hx with h' | ⟨k, hk, h'⟩
    · exact ((h i hi).1 x).mpr (.inl h')
    exact ((h i hi).1 x).mpr (.inr ⟨k, (ho.mem hi).isTransitive _ hj hk, h'⟩)
  have hcoh {j} (hj : j ∈ i) (x) (hx : x ∈ A j) (y) :
      ZFSet.pair x y ∈ R i ↔ ZFSet.pair x y ∈ R j := by
    rw [hle hi, hle (hiD hj)]
    constructor
    · rintro ⟨-, -, h' | ⟨k, hk, c, hc, s, hs, τ, hτ, hn, rfl, h'⟩⟩
      · obtain ⟨q, hq, q', hq', rfl, rfl, hl⟩ := h'
        exact ⟨hx, hbase (hiD hj) hq', .inl ⟨q, hq, q', hq', rfl, rfl, hl⟩⟩
      have hkj : k ∈ j := by
        rcases ((h j (hiD hj)).1 _).mp hx with ⟨q, -, he⟩ | ⟨k', hk', _, -, _, -, _, -, -, he⟩
        · exact (base_ne_top he.symm).elim
        exact (top_inj he).2.1 ▸ hk'
      refine ⟨hx, ?_, .inr ⟨k, hkj, c, hc, s, hs, τ, hτ, hn, rfl, h'⟩⟩
      rcases h' with h' | ⟨c', hc', s', hs', τ', hτ', hn', rfl, -⟩
      · exact ((ih j hj (hiD hj)).2.2.2 k hkj).1 ((hle (hiD hk)).mp h').2.1
      exact ((h j (hiD hj)).1 _).mpr (.inr ⟨k, hkj, c', hc', s', hs', τ', hτ', hn', rfl⟩)
    · rintro ⟨-, hy, h'⟩
      refine ⟨hsub hj hx, hsub hj hy, h'.imp id ?_⟩
      rintro ⟨k, hk, h'⟩
      exact ⟨k, (ho.mem hi).isTransitive _ hj hk, h'⟩
  refine ⟨fun x hx ↦ (hle hi).mpr ⟨hx, hx, ?_⟩, fun x y z hxy hyz ↦ ?_, fun x hx ↦
    (hle hi).mpr ⟨hx, hbase hi Q.one_mem_P, ?_⟩, fun j hj ↦ ⟨hsub hj, hcoh hj⟩⟩
  · rcases ((h i hi).1 x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩
    · exact .inl ⟨q, hq, q, hq, rfl, rfl, Q.le_refl q hq⟩
    have hr := (ih j hj (hiD hj)).1
    exact .inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, .inr ⟨c, hc, s, hs, τ, hτ, hn, rfl, hr c hc,
      followsOn_refl, fun v _ m hm t ht hp ↦ ⟨m, hm, fun _ h ↦ h, t, ht, hr t ht, hp⟩⟩⟩
  · obtain ⟨hx, hy, h1⟩ := (hle hi).mp hxy
    obtain ⟨-, hz, h2⟩ := (hle hi).mp hyz
    rcases h1 with ⟨q, hq, q', hq', rfl, rfl, h1⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, h1⟩
    · rcases h2 with ⟨r, hr, r', hr', he, rfl, h2⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, he, -⟩
      · obtain rfl := base_inj he
        exact (hle hi).mpr ⟨hx, hz, .inl ⟨q, hq, r', hr', rfl, rfl, Q.le_trans h1 h2⟩⟩
      exact (base_ne_top he).elim
    obtain ⟨-, htr, -, -⟩ := ih j hj (hiD hj)
    refine (hle hi).mpr ⟨hx, hz, .inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, ?_⟩⟩
    rcases h1 with h1 | ⟨c', hc', s', hs', τ', hτ', hn', rfl, h1, h3, h4⟩
    · have hyj := ((hle (hiD hj)).mp h1).2.1
      exact .inl (htr _ _ _ h1 ((hcoh hj _ hyj _).mp hyz))
    rcases h2 with ⟨r, -, _, -, he, -⟩ | ⟨k, hk, d, hd, t, ht, ρ, hρ, hn'', he, h2⟩
    · exact (base_ne_top he.symm).elim
    obtain ⟨rfl, rfl, rfl, rfl⟩ := top_inj he
    rcases h2 with h2 | ⟨c'', hc'', s'', hs'', τ'', hτ'', hn'', rfl, h2, h5, h6⟩
    · exact .inl (htr _ _ _ h1 h2)
    refine .inr ⟨c'', hc'', s'', hs'', τ'', hτ'', hn'', rfl, htr _ _ _ h1 h2,
      followsOn_trans htr hs hs' h1 h3 h5 h6, fun v hv m hm t ht hp ↦ ?_⟩
    obtain ⟨m', hm', hmm, t', ht', htt, hp'⟩ := h4 v hv m hm t ht hp
    obtain ⟨m'', hm'', hmm', t'', ht'', htt', hp''⟩ := h6 v hv m' hm' t' ht' hp'
    exact ⟨m'', hm'', hmm'.trans hmm, t'', ht'', htr _ _ _ htt htt', hp''⟩
  · rcases ((h i hi).1 x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩
    · exact .inl ⟨q, hq, _, Q.one_mem_P, rfl, rfl, Q.le_one q hq⟩
    exact .inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, .inl ((ih j hj (hiD hj)).2.2.1 c hc)⟩

end Raw

/-- The layered iteration of every length after every order exists in every transitive model. -/
theorem exists_layers (Q : ForcingPoset M) {δ : ZFSet.{u}} (hδ : δ ∈ M)
    (ho : ZFSet.IsOrdinal δ) : ∃ L, Layers Q δ L := by
  classical
  have hD : insert δ δ ∈ M := insert_mem hδ hδ
  have hoD : ZFSet.IsOrdinal (insert δ δ) := ZFSet.isOrdinal_succ ho
  obtain ⟨F, hF, A, R, h⟩ := exists_raw Q hD hoD
  have hp := raw_preorder Q hoD fun i hi ↦ ⟨(h i hi).2.2.2.1, (h i hi).2.2.2.2⟩
  have hsub (i) (hi : i ∈ insert δ δ) : R i ⊆ ZFSet.prod (A i) (A i) := fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl, -⟩ := ((h i hi).2.2.2.2 z).mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩
  let L (i : ZFSet.{u}) : ForcingPoset M := if hi : i ∈ insert δ δ then
    { P := A i
      le := R i
      one := base Q.one
      P_mem := (h i hi).1
      le_mem := (h i hi).2.1
      one_mem := pair_mem Q.one_mem (empty_mem M)
      one_mem_P := ((h i hi).2.2.2.1 _).mpr (.inl ⟨_, Q.one_mem_P, rfl⟩)
      le_subset := hsub i hi
      le_refl := (hp i hi).1
      le_trans := (hp i hi).2.1
      le_one := (hp i hi).2.2.1 } else Q
  have hP {i} (hi : i ∈ insert δ δ) : (L i).P = A i ∧ (L i).le = R i ∧ (L i).one = base Q.one := by
    simp only [L, hi, ↓reduceDIte, and_self]
  have hin {i j} (hi : i ∈ insert δ δ) (hj : j ∈ i) : j ∈ insert δ δ := hoD.isTransitive _ hi hj
  refine ⟨L, fun i hi x ↦ ?_, fun i hi x y ↦ ?_, fun i hi ↦ (hP hi).2.2, F, hF, fun i hi ↦ ?_⟩
  · rw [(hP hi).1, (h i hi).2.2.2.1]
    refine or_congr Iff.rfl (exists_congr fun j ↦ and_congr_right fun hj ↦ ?_)
    unfold TotalName
    rw [(hP (hin hi hj)).1, (hP (hin hi hj)).2.1]
  · have hiff : (L i).Le x y ↔ IsLe M Q.P Q.le A R i x y := by
      unfold ForcingPoset.Le
      rw [(hP hi).2.1, (h i hi).2.2.2.2]
      constructor
      · rintro ⟨x', -, y', -, he, h'⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h'
      · intro h'
        have hm := (h i hi).2.2.2.1
        rcases h' with ⟨q, hq, q', hq', rfl, rfl, hl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, h'⟩
        · exact ⟨_, (hm _).mpr (.inl ⟨q, hq, rfl⟩), _, (hm _).mpr (.inl ⟨q', hq', rfl⟩), rfl,
            .inl ⟨q, hq, q', hq', rfl, rfl, hl⟩⟩
        refine ⟨_, (hm _).mpr (.inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩), y, ?_, rfl,
          .inr ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl, h'⟩⟩
        rcases h' with h' | ⟨c', hc', s', hs', τ', hτ', hn', rfl, -⟩
        · exact ((hp i hi).2.2.2 j hj).1 (ZFSet.pair_mem_prod.mp (hsub j (hin hi hj) h')).2
        exact (hm _).mpr (.inr ⟨j, hj, c', hc', s', hs', τ', hτ', hn', rfl⟩)
    rw [hiff]
    refine or_congr Iff.rfl (exists_congr fun j ↦ and_congr_right fun hj ↦ ?_)
    unfold TotalName Follows Refines ForcingPoset.Le
    rw [(hP (hin hi hj)).1, (hP (hin hi hj)).2.1]
    exact Iff.rfl
  · rw [(hP hi).1, (hP hi).2.1]
    exact (h i hi).2.2.1

assert_standard_axioms exists_layers

end Hechler

end TopologyByExample.Forcing
