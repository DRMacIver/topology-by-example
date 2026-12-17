/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.OCA
public import TopologyByExample.Axioms.ProperForcingAxiom
public import TopologyByExample.Forcing.Examples.PFAModel
import Mathlib.Tactic.TypeStar

/-!
# Proper Forcing Axiom (`PFA`): faithfulness and relative consistency from a supercompact cardinal

The forcing library formalizes Baumgartner's Proper Forcing Axiom by the closed first-order
sentence `pfaSentence`, equivalent in every transitive model `M` of ZFC to `PFAIn M`, and proves
its relative consistency from a supercompact cardinal (`exists_ctm_model12_pfa_of_supercompact`
in `TopologyByExample.Forcing.Examples.PFAModel`). Elsewhere in `TopologyByExample`, `PFA` is
stated via the Baumgartner–Shelah properness game as `TopologyByExample.SetTheory.PFA`
(`TopologyByExample.Axioms.ProperForcingAxiom`).

This file proves that the two definitions agree in the ambient universe `Set.univ : Set ZFSet.{0}`
and packages an explicit relative-consistency bundle `ConsistentRelativeToSupercompact`:

* `ConsistentRelativeToSupercompact H`: like `ConsistentWithZFC H`, except model existence is
  conditional on a ground CTM `M` carrying a supercompact cardinal `κ` (`IsSupercompactIn`).
* `isProperIn_univ_iff_isProper`: in `Set.univ`, internal properness (`IsProperIn Set.univ poset`,
  equivalently `∃ g, IsClubProperWitness Set.univ poset g`) agrees with the Baumgartner–Shelah
  properness game (`SetTheory.IsProper poset.Conditions`).
* `pfaIn_univ_iff` and `satisfies_pfaSentence_univ_iff`:
  `Satisfies Set.univ pfaSentence ↔ SetTheory.PFA`.
* `pfaConsistentRelativeToSupercompact`: relative consistency of `SetTheory.PFA` from a
  supercompact cardinal (Model 12).
* `exists_ctm_not_pfa`: Model 1 (`L` / `CH`) refutes `pfaSentence`.

What these bundles certify is the relative consistency (and ZFC unprovability) of `pfaSentence`,
not independence of Lean-level consequences of `SetTheory.PFA`
(see `TopologyByExample.Forcing.Bridge.Basic`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

open SetTheory

/-! ### Relative consistency from a supercompact cardinal -/

/-- The Lean proposition `H` is expressed, in the ambient universe `ZFSet.{0}`, by a closed
first-order sentence of set theory that holds in a countable transitive model of ZFC whenever a
ground countable transitive model of ZFC carries a supercompact cardinal.

This makes the large-cardinal consistency strength explicit rather than hiding it behind an axiom.
-/
structure ConsistentRelativeToSupercompact (H : Prop) where
  /-- The set-theoretic sentence expressing `H`. -/
  sentence : ZFFormula
  /-- The sentence has no free variables. -/
  isSentence : sentence.IsSentence
  /-- Faithfulness: read in the universe `ZFSet.{0}`, the sentence says exactly `H`. -/
  faithful : Satisfies (Set.univ : Set ZFSet.{0}) sentence ↔ H
  /-- From any CTM carrying a supercompact cardinal, there is a CTM satisfying the sentence. -/
  model : ∀ (M : CTM.{0}) {κ : ZFSet.{0}}, IsSupercompactIn M.carrier κ →
    ∃ M' : CTM.{0}, Satisfies M'.carrier sentence

/-- Relative to the existence of a CTM with a supercompact cardinal, ZFC does not refute the
sentence of a `ConsistentRelativeToSupercompact` bundle. -/
theorem ConsistentRelativeToSupercompact.not_provable_not {H : Prop}
    (h : ConsistentRelativeToSupercompact H) (M : CTM.{0}) {κ : ZFSet.{0}}
    (hSC : IsSupercompactIn M.carrier κ) : ¬ Provable zfcTheory (.not h.sentence) :=
  not_provable_not_of_exists_ctm (h.model M hSC)

/-! ### Order transfers for `SetTheory.IsProper` -/

private theorem isProper_of_orderIso {α β : Type*} [Preorder α] [Preorder β]
    (e : α ≃o β) (h : IsProper α) : IsProper β := by
  intro b₀
  obtain ⟨σ, hσcnt, hσwin⟩ := h (e.symm b₀)
  refine ⟨fun L => e '' σ (L.map fun s => e.symm '' s), fun L => (hσcnt _).image e, fun D hD => ?_⟩
  let D' : ℕ → Set α := fun n => e.symm '' D n
  have hD' : ∀ n, IsCofinal (D' n) := fun n a => by
    obtain ⟨b, hbD, hab⟩ := hD n (e a)
    exact ⟨e.symm b, ⟨b, hbD, rfl⟩, by simpa using e.symm.monotone hab⟩
  obtain ⟨q, hqge, hqpred⟩ := hσwin D' hD'
  refine ⟨e q, by simpa using e.monotone hqge, fun n r hr => ?_⟩
  obtain ⟨a, ⟨⟨b, hbD, rfl⟩, haU⟩, r', hr'r, hr'a⟩ :=
    hqpred n (e.symm r) (by simpa using e.symm.monotone hr)
  refine ⟨b, ⟨hbD, ?_⟩, e r', by simpa using e.monotone hr'r, by simpa using e.monotone hr'a⟩
  obtain ⟨k, hk⟩ := Set.mem_iUnion.mp haU
  refine Set.mem_iUnion.mpr ⟨k, e.symm b, ?_, e.apply_symm_apply b⟩
  simpa [D', List.map_map, Function.comp_def] using hk

private theorem isProper_withBot {P : Type*} [Preorder P] [Nonempty P] (h : IsProper P) :
    IsProper (WithBot P) := by
  intro x₀
  let p₀ : P := match x₀ with
    | ⊥ => Classical.arbitrary P
    | (a : P) => a
  have hp₀ge : x₀ ≤ (p₀ : WithBot P) := by
    cases x₀ with
    | bot => exact bot_le
    | coe a => exact le_rfl
  obtain ⟨σ, hσcnt, hσwin⟩ := h p₀
  refine ⟨fun L => ((↑) : P → WithBot P) '' σ (L.map fun s => ((↑) : P → WithBot P) ⁻¹' s),
    fun L => (hσcnt _).image _, fun D hD => ?_⟩
  let D' : ℕ → Set P := fun n => ((↑) : P → WithBot P) ⁻¹' D n
  have hD' : ∀ n, IsCofinal (D' n) := fun n a => by
    obtain ⟨y, hyD, hay⟩ := hD n (a : WithBot P)
    cases y with
    | bot => exact (WithBot.not_coe_le_bot a hay).elim
    | coe b => exact ⟨b, hyD, WithBot.coe_le_coe.mp hay⟩
  obtain ⟨q, hqge, hqpred⟩ := hσwin D' hD'
  refine ⟨(q : WithBot P), hp₀ge.trans (WithBot.coe_le_coe.mpr hqge), fun n r hr => ?_⟩
  cases r with
  | bot => exact (WithBot.not_coe_le_bot q hr).elim
  | coe r' =>
    obtain ⟨a, ⟨haD', haU⟩, w, hwr, hwa⟩ := hqpred n r' (WithBot.coe_le_coe.mp hr)
    refine ⟨(a : WithBot P), ⟨haD', ?_⟩, (w : WithBot P),
      WithBot.coe_le_coe.mpr hwr, WithBot.coe_le_coe.mpr hwa⟩
    obtain ⟨k, hk⟩ := Set.mem_iUnion.mp haU
    refine Set.mem_iUnion.mpr ⟨k, a, ?_, rfl⟩
    simpa [D', List.map_map, Function.comp_def] using hk

/-! ### Finite-list coding and equivalence of `IsProperIn Set.univ` with `SetTheory.IsProper` -/

private theorem zfNat_lt_iff_mem' {m n : ℕ} :
    zfNat.{0} m ∈ zfNat.{0} n ↔ m < n := by
  rw [zfNat_eq_toZFSet, zfNat_eq_toZFSet, Ordinal.toZFSet_mem_toZFSet_iff, Nat.cast_lt]

private def codeZFList (L : List ZFSet.{0}) : ZFSet.{0} :=
  ZFSet.range fun i : Fin L.length => ZFSet.pair (zfNat.{0} i.val) (L[i.val])

private theorem pair_mem_codeZFList_iff {L : List ZFSet.{0}} {x y : ZFSet.{0}} :
    ZFSet.pair x y ∈ codeZFList L ↔
      ∃ i : Fin L.length, x = zfNat.{0} i.val ∧ y = L[i.val] := by
  rw [codeZFList, ZFSet.mem_range]
  constructor
  · rintro ⟨i, hi⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi.symm
    exact ⟨i, rfl, rfl⟩
  · rintro ⟨i, rfl, rfl⟩
    exact ⟨i, rfl⟩

private theorem isFunc_codeZFList {L : List ZFSet.{0}} {A : ZFSet.{0}}
    (hL : ∀ x ∈ L, x ∈ A) : ZFSet.IsFunc (zfNat.{0} L.length) A (codeZFList L) := by
  refine ⟨fun p hp => ?_, fun x hx => ?_⟩
  · obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨zfNat_lt_iff_mem'.mpr i.isLt, hL _ (List.getElem_mem i.isLt)⟩
  · have hxW : x ∈ ZFSet.omega.{0} :=
      isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega L.length)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
    have hi : i < L.length := zfNat_lt_iff_mem'.mp hx
    refine ⟨L[i], pair_mem_codeZFList_iff.mpr ⟨⟨i, hi⟩, rfl, rfl⟩, fun y hy => ?_⟩
    obtain ⟨j, hij, rfl⟩ := pair_mem_codeZFList_iff.mp hy
    have heq : i = j.val := zfNat_injective hij
    subst heq
    rfl

private theorem codeZFList_mem_finSeqs {L : List ZFSet.{0}} {A : ZFSet.{0}}
    (hL : ∀ x ∈ L, x ∈ A) : codeZFList L ∈ finSeqs A :=
  mem_finSeqs.mpr ⟨zfNat.{0} L.length, zfNat_mem_omega L.length, isFunc_codeZFList hL⟩

private theorem apply_codeZFList {L : List ZFSet.{0}} {i : ℕ} (hi : i < L.length) :
    apply (codeZFList L) (zfNat.{0} i) = L[i] := by
  have hFun : IsFunction (codeZFList L) := by
    refine ⟨fun p hp => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hp
      exact ⟨_, _, rfl⟩
    · obtain ⟨j₁, rfl, rfl⟩ := pair_mem_codeZFList_iff.mp h1
      obtain ⟨j₂, hj, rfl⟩ := pair_mem_codeZFList_iff.mp h2
      have hEq : j₁.val = j₂.val := zfNat_injective hj
      have : j₁ = j₂ := Fin.ext hEq
      subst this
      rfl
  exact apply_eq_of_mem hFun (pair_mem_codeZFList_iff.mpr ⟨⟨i, hi⟩, rfl, rfl⟩)

private theorem exists_codeZFList_of_mem_finSeqs {A s : ZFSet.{0}} (hs : s ∈ finSeqs A) :
    ∃ L : List ZFSet.{0}, (∀ x ∈ L, x ∈ A) ∧ codeZFList L = s := by
  obtain ⟨wn, hwn, hsFunc⟩ := mem_finSeqs.mp hs
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hwn
  let L : List ZFSet.{0} := List.ofFn fun i : Fin n => apply s (zfNat.{0} i.val)
  have hLA : ∀ x ∈ L, x ∈ A := by
    intro x hx
    obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hx
    exact apply_mem_codomain hsFunc (zfNat_lt_iff_mem'.mpr i.isLt)
  refine ⟨L, hLA, ?_⟩
  ext p
  constructor
  · intro hp
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
    have hi : i.val < n := by simpa [L] using i.isLt
    have hget : L[i.val] = apply s (zfNat.{0} i.val) := by simp [L]
    rw [hget]
    exact pair_apply_mem (isFunction_of_isFunc hsFunc)
      ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_lt_iff_mem'.mpr hi)
  · intro hp
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
    have hxW : x ∈ ZFSet.omega.{0} :=
      isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n)
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hxW
    have hi : i < n := zfNat_lt_iff_mem'.mp hx
    have hy : apply s (zfNat.{0} i) = y := apply_eq_of_mem (isFunction_of_isFunc hsFunc) hp
    refine pair_mem_codeZFList_iff.mpr ⟨⟨i, by simpa [L] using hi⟩, rfl, ?_⟩
    simp [L, hy]

private theorem isProper_conditions_of_clubProperWitness
    {poset : ForcingPoset (Set.univ : Set ZFSet.{0})} {g : ZFSet.{0}}
    (hg : IsClubProperWitness (Set.univ : Set ZFSet.{0}) poset g) :
    IsProper poset.Conditions := by
  let μ : ZFSet.{0} := poset.P ∪ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) poset.P
  obtain ⟨_, _, hgVals, hgGen⟩ := hg
  let hcode (d : Set poset.Conditions) : ZFSet.{0} :=
    ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ d) poset.P
  have hcode_mem_μ (d : Set poset.Conditions) : hcode d ∈ μ :=
    ZFSet.mem_union.mpr (Or.inr (mem_powersetIn_univ.mpr ZFSet.sep_subset))
  let step (A : Set ZFSet.{0}) : Set ZFSet.{0} :=
    A ∪ ⋃ L : {L : List ZFSet.{0} // ∀ x ∈ L, x ∈ A},
      (apply g (codeZFList L.val) : Set ZFSet.{0})
  have hstep_sub : ∀ {A : Set ZFSet.{0}}, A ⊆ (μ : Set ZFSet.{0}) →
      step A ⊆ (μ : Set ZFSet.{0}) := by
    intro A hA x hx
    rcases hx with hxA | hxU
    · exact hA hxA
    · obtain ⟨L, hL⟩ := Set.mem_iUnion.mp hxU
      exact (hgVals (codeZFList L.val)
        (codeZFList_mem_finSeqs fun y hy => hA (L.property y hy))).1 hL
  have hstep_cnt : ∀ {A : Set ZFSet.{0}}, A ⊆ (μ : Set ZFSet.{0}) → A.Countable →
      (step A).Countable := by
    intro A hA hAcnt
    refine hAcnt.union ?_
    have : Countable A := hAcnt.to_subtype
    have hListCnt : Countable {L : List ZFSet.{0} // ∀ x ∈ L, x ∈ A} := by
      let toListA (L : {L : List ZFSet.{0} // ∀ x ∈ L, x ∈ A}) : List A :=
        L.val.attach.map fun ⟨x, hx⟩ => ⟨x, L.property x hx⟩
      have hinj : Function.Injective toListA := by
        intro L₁ L₂ hEq
        apply Subtype.ext
        have hmap := congrArg (List.map Subtype.val) hEq
        simpa [toListA, List.map_map, Function.comp_def] using hmap
      exact hinj.countable
    refine Set.countable_iUnion fun L => ?_
    have hcnt := (hgVals (codeZFList L.val)
      (codeZFList_mem_finSeqs fun y hy => hA (L.property y hy))).2
    rw [isCountableIn_univ_iff] at hcnt
    rw [← Cardinal.le_aleph0_iff_set_countable]
    have hcard : #((apply g (codeZFList L.val) : Set ZFSet.{0})) =
        Cardinal.lift.{1, 0} (ZFSet.card (apply g (codeZFList L.val))) :=
      ZFSet.cardinalMk_coe_sort
    rw [hcard, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_le]
    exact hcnt
  have hstep_mono : Monotone step := by
    intro A B hAB x hx
    rcases hx with hxA | hxU
    · exact Or.inl (hAB hxA)
    · obtain ⟨L, hL⟩ := Set.mem_iUnion.mp hxU
      exact Or.inr (Set.mem_iUnion.mpr ⟨⟨L.val, fun y hy => hAB (L.property y hy)⟩, hL⟩)
  have hiter_sub : ∀ {A : Set ZFSet.{0}}, A ⊆ (μ : Set ZFSet.{0}) →
      ∀ n, step^[n] A ⊆ (μ : Set ZFSet.{0}) := fun hA n => by
    induction n with
    | zero => exact hA
    | succ n ih => simpa only [Function.iterate_succ_apply'] using hstep_sub ih
  have hiter_cnt : ∀ {A : Set ZFSet.{0}}, A ⊆ (μ : Set ZFSet.{0}) → A.Countable →
      ∀ n, (step^[n] A).Countable := fun hA hAcnt n => by
    induction n with
    | zero => exact hAcnt
    | succ n ih => simpa only [Function.iterate_succ_apply'] using hstep_cnt (hiter_sub hA n) ih
  have hiter_mono_n : ∀ (A : Set ZFSet.{0}) {m n : ℕ}, m ≤ n → step^[m] A ⊆ step^[n] A := by
    intro A m n hmn
    induction hmn with
    | refl => exact Set.Subset.rfl
    | @step k _ ih =>
      exact ih.trans (by
        simpa only [Function.iterate_succ_apply'] using Set.subset_union_left)
  intro p₀
  let base (Ds : List (Set poset.Conditions)) : Set ZFSet.{0} :=
    {p₀.val} ∪ hcode '' {d | d ∈ Ds}
  have hbase_sub (Ds : List (Set poset.Conditions)) : base Ds ⊆ (μ : Set ZFSet.{0}) := by
    rintro x (rfl | ⟨d, _, rfl⟩)
    · exact ZFSet.mem_union.mpr (Or.inl p₀.property)
    · exact hcode_mem_μ d
  have hbase_cnt (Ds : List (Set poset.Conditions)) : (base Ds).Countable :=
    (Set.countable_singleton _).union ((Ds.finite_toSet.countable).image hcode)
  let cl (Ds : List (Set poset.Conditions)) : Set ZFSet.{0} :=
    ⋃ n : ℕ, step^[n] (base Ds)
  let σ (Ds : List (Set poset.Conditions)) : Set poset.Conditions :=
    {p | p.val ∈ cl Ds}
  refine ⟨σ, fun Ds => ?_, fun D hD => ?_⟩
  · have hcl_cnt : (cl Ds).Countable :=
      Set.countable_iUnion fun n => hiter_cnt (hbase_sub Ds) (hbase_cnt Ds) n
    exact hcl_cnt.preimage Subtype.val_injective
  · let seq (k : ℕ) : List (Set poset.Conditions) := (List.range (k + 1)).map D
    let X_set : Set ZFSet.{0} := ⋃ k : ℕ, cl (seq k)
    have hX_sub : X_set ⊆ (μ : Set ZFSet.{0}) := Set.iUnion_subset fun k =>
      Set.iUnion_subset fun n => hiter_sub (hbase_sub (seq k)) n
    have hX_cnt : X_set.Countable := Set.countable_iUnion fun k =>
      Set.countable_iUnion fun n => hiter_cnt (hbase_sub (seq k)) (hbase_cnt (seq k)) n
    let X : ZFSet.{0} := ZFSet.sep (fun z => z ∈ X_set) μ
    have hX_mem_iff : ∀ z, z ∈ X ↔ z ∈ X_set := fun z =>
      ⟨fun hz => (ZFSet.mem_sep.mp hz).2, fun hz => ZFSet.mem_sep.mpr ⟨hX_sub hz, hz⟩⟩
    have hX_zf_cnt : IsCountableIn (Set.univ : Set ZFSet.{0}) X := by
      rw [isCountableIn_univ_iff]
      have hcoe : (X : Set ZFSet.{0}) = X_set := Set.ext hX_mem_iff
      have hcard : #((X : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card X) :=
        ZFSet.cardinalMk_coe_sort
      rw [hcoe] at hcard
      have hle : #X_set ≤ Cardinal.lift.{1, 0} (ℵ₀ : Cardinal.{0}) := by
        rw [Cardinal.lift_aleph0, Cardinal.le_aleph0_iff_set_countable]
        exact hX_cnt
      rw [hcard, Cardinal.lift_le] at hle
      exact hle
    have hseq_mono : ∀ {k₁ k₂ : ℕ}, k₁ ≤ k₂ → base (seq k₁) ⊆ base (seq k₂) := by
      intro k₁ k₂ hk x hx
      rcases hx with rfl | ⟨d, hd, rfl⟩
      · exact Or.inl rfl
      · right
        obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hd
        refine ⟨D i, List.mem_map.mpr ⟨i, List.mem_range.mpr ?_, rfl⟩, rfl⟩
        exact Nat.lt_of_lt_of_le (List.mem_range.mp hi) (Nat.add_le_add_right hk 1)
    have hX_closed : ∀ s ∈ finSeqs X, apply g s ⊆ X := by
      intro s hs
      obtain ⟨L, hLX, rfl⟩ := exists_codeZFList_of_mem_finSeqs hs
      have hL_bound : ∀ L' : List ZFSet.{0}, (∀ x ∈ L', x ∈ X) →
          ∃ K N : ℕ, ∀ x ∈ L', x ∈ step^[N] (base (seq K)) := by
        intro L' hL'X
        induction L' with
        | nil => exact ⟨0, 0, fun _ hx => (List.not_mem_nil hx).elim⟩
        | cons a tl ih =>
          obtain ⟨K₁, N₁, htl⟩ := ih (fun x hx => hL'X x (List.mem_cons_of_mem a hx))
          have haX : a ∈ X_set := (hX_mem_iff a).mp (hL'X a List.mem_cons_self)
          obtain ⟨K₂, haK₂⟩ := Set.mem_iUnion.mp haX
          obtain ⟨N₂, haN₂⟩ := Set.mem_iUnion.mp haK₂
          refine ⟨max K₁ K₂, max N₁ N₂, fun x hx => ?_⟩
          rcases List.mem_cons.mp hx with rfl | hxtl
          · exact hiter_mono_n _ (le_max_right N₁ N₂)
              (hstep_mono.iterate N₂ (hseq_mono (le_max_right K₁ K₂)) haN₂)
          · exact hiter_mono_n _ (le_max_left N₁ N₂)
              (hstep_mono.iterate N₁ (hseq_mono (le_max_left K₁ K₂)) (htl x hxtl))
      obtain ⟨K, N, hLKN⟩ := hL_bound L hLX
      intro y hy
      rw [hX_mem_iff]
      refine Set.mem_iUnion.mpr ⟨K, Set.mem_iUnion.mpr ⟨N + 1, ?_⟩⟩
      rw [Function.iterate_succ_apply']
      exact Or.inr (Set.mem_iUnion.mpr ⟨⟨L, hLKN⟩, hy⟩)
    have hp₀X : p₀.val ∈ X := by
      rw [hX_mem_iff]
      exact Set.mem_iUnion.mpr ⟨0, Set.mem_iUnion.mpr ⟨0, Or.inl rfl⟩⟩
    obtain ⟨q, hqP, hqp₀, _, hqGen⟩ := hgGen X (Set.mem_univ _) ZFSet.sep_subset hX_zf_cnt
      hX_closed p₀.val p₀.property hp₀X
    refine ⟨⟨q, hqP⟩, hqp₀, fun n r hr => ?_⟩
    have hDnX : hcode (D n) ∈ X := by
      rw [hX_mem_iff]
      refine Set.mem_iUnion.mpr ⟨n, Set.mem_iUnion.mpr ⟨0, Or.inr ⟨D n, ?_, rfl⟩⟩⟩
      exact List.mem_map.mpr ⟨n, List.mem_range.mpr (Nat.lt_succ_self n), rfl⟩
    have hDnDense : poset.IsDense (hcode (D n)) := fun p hp => by
      obtain ⟨b, hbD, hpb⟩ := hD n ⟨p, hp⟩
      exact ⟨b.val, ZFSet.mem_sep.mpr ⟨b.property, b.property, hbD⟩, hpb⟩
    obtain ⟨a, haInter, w, hwP, hwr, hwa⟩ :=
      hqGen (hcode (D n)) hDnX ZFSet.sep_subset hDnDense r.val hr
    obtain ⟨haCode, haX⟩ := ZFSet.mem_inter.mp haInter
    obtain ⟨haP, _, haD⟩ := ZFSet.mem_sep.mp haCode
    obtain ⟨k, hak⟩ := Set.mem_iUnion.mp ((hX_mem_iff a).mp haX)
    exact ⟨⟨a, haP⟩, ⟨haD, Set.mem_iUnion.mpr ⟨k, hak⟩⟩, ⟨w, hwP⟩, hwr, hwa⟩

private theorem exists_clubProperWitness_of_isProper_conditions
    {poset : ForcingPoset (Set.univ : Set ZFSet.{0})}
    (hProp : IsProper poset.Conditions) :
    ∃ g, IsClubProperWitness (Set.univ : Set ZFSet.{0}) poset g := by
  classical
  let μ : ZFSet.{0} := poset.P ∪ TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) poset.P
  let σ (p : poset.Conditions) : List (Set poset.Conditions) → Set poset.Conditions :=
    (hProp p).choose
  have hσcnt (p : poset.Conditions) (L : List (Set poset.Conditions)) : (σ p L).Countable :=
    (hProp p).choose_spec.1 L
  have hσwin (p : poset.Conditions) (D : ℕ → Set poset.Conditions) (hD : ∀ n, IsCofinal (D n)) :
      ∃ q : poset.Conditions, p ≤ q ∧ ∀ n : ℕ,
        IsPredenseAbove q (D n ∩ ⋃ k : ℕ, σ p ((List.range (k + 1)).map D)) :=
    (hProp p).choose_spec.2 D hD
  let valOf (s : ZFSet.{0}) : ZFSet.{0} :=
    if hlen : ∃ m : ℕ, dom s = zfNat.{0} (m + 1) ∧ apply s (zfNat.{0} 0) ∈ poset.P then
      let m := hlen.choose
      let hp0 : apply s (zfNat.{0} 0) ∈ poset.P := hlen.choose_spec.2
      let p₀ : poset.Conditions := ⟨apply s (zfNat.{0} 0), hp0⟩
      let Ds : List (Set poset.Conditions) :=
        (List.range m).map fun i => {a : poset.Conditions | a.val ∈ apply s (zfNat.{0} (i + 1))}
      ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, (⟨x, hx⟩ : poset.Conditions) ∈ σ p₀ Ds) poset.P
    else ∅
  let g : ZFSet.{0} := funGraph (finSeqs μ) fun s => valOf s.val
  refine ⟨g, isFunction_funGraph _, dom_eq_of_isFunc (isFunc_funGraph
      (b := TransitiveModel.powersetIn (Set.univ : Set ZFSet.{0}) μ) fun s => ?_),
    fun s hs => ?_, fun X _ hXsub hXcnt hXcl p₀ hp₀P hp₀X => ?_⟩
  · rw [mem_powersetIn_univ]
    dsimp only [valOf]
    split_ifs
    · exact fun x hx => ZFSet.mem_union.mpr (Or.inl (ZFSet.sep_subset hx))
    · exact ZFSet.empty_subset _
  · rw [apply_funGraph _ hs]
    dsimp only [valOf]
    split_ifs with hlen
    · refine ⟨fun x hx => ZFSet.mem_union.mpr (Or.inl (ZFSet.sep_subset hx)), ?_⟩
      rw [isCountableIn_univ_iff]
      let p₀ : poset.Conditions := ⟨apply s (zfNat.{0} 0), hlen.choose_spec.2⟩
      let Ds : List (Set poset.Conditions) :=
        (List.range hlen.choose).map fun i =>
          {a : poset.Conditions | a.val ∈ apply s (zfNat.{0} (i + 1))}
      have hsub : ((ZFSet.sep (fun x => ∃ hx : x ∈ poset.P,
          (⟨x, hx⟩ : poset.Conditions) ∈ σ p₀ Ds) poset.P : Set ZFSet.{0})) ⊆
          Subtype.val '' (σ p₀ Ds) := by
        intro x hx
        obtain ⟨hxP, _, hxσ⟩ := ZFSet.mem_sep.mp hx
        exact ⟨⟨x, hxP⟩, hxσ, rfl⟩
      have hcnt : ((ZFSet.sep (fun x => ∃ hx : x ∈ poset.P,
          (⟨x, hx⟩ : poset.Conditions) ∈ σ p₀ Ds) poset.P : Set ZFSet.{0})).Countable :=
        ((hσcnt p₀ Ds).image Subtype.val).mono hsub
      rw [← Cardinal.le_aleph0_iff_set_countable] at hcnt
      have hcard : #((ZFSet.sep (fun x => ∃ hx : x ∈ poset.P,
          (⟨x, hx⟩ : poset.Conditions) ∈ σ p₀ Ds) poset.P : Set ZFSet.{0})) =
          Cardinal.lift.{1, 0} (ZFSet.card (ZFSet.sep (fun x => ∃ hx : x ∈ poset.P,
            (⟨x, hx⟩ : poset.Conditions) ∈ σ p₀ Ds) poset.P)) :=
        ZFSet.cardinalMk_coe_sort
      rw [hcard, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_le] at hcnt
      exact hcnt
    · exact ⟨ZFSet.empty_subset _, by rw [isCountableIn_univ_iff, ZFSet.card_empty]; exact bot_le⟩
  · let 𝒟X : Set ZFSet.{0} := {E | E ∈ X ∧ E ⊆ poset.P ∧ poset.IsDense E}
    by_cases hEmpty : 𝒟X = ∅
    · refine ⟨p₀, hp₀P, poset.le_refl p₀ hp₀P, hp₀P, fun E hEX hEsub hEdense => ?_⟩
      have hmem : E ∈ 𝒟X := ⟨hEX, hEsub, hEdense⟩
      exact (hEmpty ▸ hmem).elim
    · have h𝒟Xcnt : 𝒟X.Countable := by
        rw [isCountableIn_univ_iff] at hXcnt
        have hXset : (X : Set ZFSet.{0}).Countable := by
          rw [← Cardinal.le_aleph0_iff_set_countable]
          have hcard : #((X : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card X) :=
            ZFSet.cardinalMk_coe_sort
          rw [hcard, ← Cardinal.lift_aleph0.{1, 0}, Cardinal.lift_le]
          exact hXcnt
        exact hXset.mono fun E hE => hE.1
      obtain ⟨Eenum, hEenum⟩ := h𝒟Xcnt.exists_eq_range (Set.ne_empty_iff_nonempty.mp hEmpty)
      have hEprop :
          ∀ n : ℕ, Eenum n ∈ X ∧ Eenum n ⊆ poset.P ∧ poset.IsDense (Eenum n) := fun n => by
        have hmem : Eenum n ∈ 𝒟X := hEenum ▸ Set.mem_range_self n
        exact hmem
      let D : ℕ → Set poset.Conditions := fun n => {a | a.val ∈ Eenum n}
      have hD : ∀ n, IsCofinal (D n) := fun n a => by
        obtain ⟨q, hqE, hqa⟩ := (hEprop n).2.2 a.val a.property
        exact ⟨⟨q, (hEprop n).2.1 hqE⟩, hqE, hqa⟩
      obtain ⟨q, hqge, hqpred⟩ := hσwin ⟨p₀, hp₀P⟩ D hD
      refine ⟨q.val, q.property, hqge, q.property, fun E hEX hEsub hEdense r hrq => ?_⟩
      have hEmem : E ∈ Set.range Eenum := hEenum ▸ ⟨hEX, hEsub, hEdense⟩
      obtain ⟨n, rfl⟩ := hEmem
      obtain ⟨a, ⟨haD, haU⟩, w, hwr, hwa⟩ := hqpred n ⟨r, hrq.mem_left⟩ hrq
      obtain ⟨k, hak⟩ := Set.mem_iUnion.mp haU
      -- Show `a.val ∈ X` via closure of `X` under `g` on `[p₀, Eenum 0, ..., Eenum k]`
      let L : List ZFSet.{0} := p₀ :: (List.range (k + 1)).map Eenum
      have hLX : ∀ z ∈ L, z ∈ X := by
        intro z hz
        rcases List.mem_cons.mp hz with rfl | hztl
        · exact hp₀X
        · obtain ⟨i, _, rfl⟩ := List.mem_map.mp hztl
          exact (hEprop i).1
      have hLfs : codeZFList L ∈ finSeqs X := codeZFList_mem_finSeqs hLX
      have hLfsμ : codeZFList L ∈ finSeqs μ := codeZFList_mem_finSeqs fun z hz => hXsub (hLX z hz)
      have hLdom : dom (codeZFList L) = zfNat.{0} ((k + 1) + 1) := by
        have hlen : L.length = (k + 1) + 1 := by simp [L]
        rw [← hlen]
        exact dom_eq_of_isFunc (isFunc_codeZFList hLX)
      have hL0 : apply (codeZFList L) (zfNat.{0} 0) = p₀ := by
        have h0 : 0 < L.length := by simp [L]
        rw [apply_codeZFList h0]
        rfl
      have hLsucc : ∀ i < k + 1, apply (codeZFList L) (zfNat.{0} (i + 1)) = Eenum i := by
        intro i hi
        have hlt : i + 1 < L.length := by simp [L]; omega
        rw [apply_codeZFList hlt]
        simp [L]
      have haInVal : a.val ∈ apply g (codeZFList L) := by
        rw [apply_funGraph _ hLfsμ]
        have hlen : ∃ m : ℕ, dom (codeZFList L) = zfNat.{0} (m + 1) ∧
            apply (codeZFList L) (zfNat.{0} 0) ∈ poset.P :=
          ⟨k + 1, hLdom, hL0.symm ▸ hp₀P⟩
        dsimp only [valOf]
        simp only [hlen, ↓reduceDIte]
        have hmEq : hlen.choose = k + 1 := by
          have h1 := hlen.choose_spec.1.symm.trans hLdom
          exact Nat.succ.inj (zfNat_injective h1)
        have hListEq : ((List.range hlen.choose).map fun i =>
            {x : poset.Conditions | x.val ∈ apply (codeZFList L) (zfNat.{0} (i + 1))}) =
            (List.range (k + 1)).map D := by
          rw [hmEq]
          refine List.map_congr_left fun i hi => ?_
          have hlt : i < k + 1 := List.mem_range.mp hi
          ext x
          simp only [D, Set.mem_ofPred_eq, hLsucc i hlt]
        have hp₀Eq : (⟨apply (codeZFList L) (zfNat.{0} 0), hlen.choose_spec.2⟩ : poset.Conditions) =
            ⟨p₀, hp₀P⟩ := Subtype.ext hL0
        refine ZFSet.mem_sep.mpr ⟨a.property, a.property, ?_⟩
        rw [hListEq, hp₀Eq]
        exact hak
      have haX : a.val ∈ X := hXcl (codeZFList L) hLfs haInVal
      exact ⟨a.val, ZFSet.mem_inter.mpr ⟨haD, haX⟩, w.val, w.property, hwr, hwa⟩

/-- In the ambient universe `Set.univ : Set ZFSet.{0}`, internal properness `IsProperIn Set.univ`
agrees with the Baumgartner–Shelah properness game `SetTheory.IsProper`. -/
theorem isProperIn_univ_iff_isProper (poset : ForcingPoset (Set.univ : Set ZFSet.{0})) :
    IsProperIn (Set.univ : Set ZFSet.{0}) poset ↔ IsProper poset.Conditions := by
  rw [isProperIn_iff_exists_clubProperWitness]
  exact ⟨fun ⟨_, _, hg⟩ => isProper_conditions_of_clubProperWitness hg,
    fun h =>
      let ⟨g, hg⟩ := exists_clubProperWitness_of_isProper_conditions h
      ⟨g, Set.mem_univ _, hg⟩⟩

/-! ### Faithfulness and relative consistency of `PFA` -/

/-- `PFAIn` evaluated in the ambient universe `Set.univ : Set ZFSet.{0}` agrees with
`TopologyByExample.SetTheory.PFA`. -/
theorem pfaIn_univ_iff : PFAIn (Set.univ : Set ZFSet.{0}) ↔ PFA := by
  rw [pfa_iff_cofinal]
  constructor
  · intro hPFA P _ hPne hPprop D hD hDκ
    have ⟨p₀⟩ := hPne
    by_cases hDempty : D = ∅
    · refine ⟨{q | q ≤ p₀}, ⟨⟨p₀, le_rfl⟩, fun a ha b hb => ⟨p₀, le_rfl, ha, hb⟩,
        fun a b hba ha => hba.trans ha⟩, fun d hd => (hDempty ▸ hd).elim⟩
    · let D' : Set (Set (WithBot P)) := (fun d : Set P => ((↑) : P → WithBot P) '' d) '' D
      have hD'cof : ∀ d' ∈ D', IsCofinal d' := by
        rintro _ ⟨d, hdD, rfl⟩ x
        cases x with
        | bot =>
          obtain ⟨q, hqd, _⟩ := hD d hdD p₀
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, bot_le⟩
        | coe a =>
          obtain ⟨q, hqd, haq⟩ := hD d hdD a
          exact ⟨(q : WithBot P), ⟨q, hqd, rfl⟩, WithBot.coe_le_coe.mpr haq⟩
      have hD'le : #D' ≤ Cardinal.aleph 1 := Cardinal.mk_image_le.trans hDκ
      let poset := univPosetOfPreorder (WithBot P)
      let eIso : WithBot P ≃o poset.Conditions :=
        { toFun := fun a => ⟨preorderCode a, preorderCode_mem_preorderConditions a⟩
          invFun := fun x => (mem_preorderConditions.mp x.property).choose
          left_inv := fun a => preorderCode_injective
            (mem_preorderConditions.mp (preorderCode_mem_preorderConditions a)).choose_spec
          right_inv := fun x =>
            Subtype.ext (mem_preorderConditions.mp x.property).choose_spec
          map_rel_iff' := fun {a b} => univPosetOfPreorder_le_iff }
      have hProper : IsProperIn (Set.univ : Set ZFSet.{0}) poset :=
        (isProperIn_univ_iff_isProper poset).mpr
          (isProper_of_orderIso eIso (isProper_withBot hPprop))
      have hInj : HasInjectionIn (Set.univ : Set ZFSet.{0}) (codeFamily D')
          (aleph1In (Set.univ : Set ZFSet.{0})) := by
        rw [hasInjectionIn_univ_iff, card_aleph1In_univ]
        exact (card_codeFamily_le D').trans hD'le
      have hDense : ∀ X ∈ codeFamily D', poset.IsDense X := by
        intro X hX
        obtain ⟨d', hd', rfl⟩ := mem_codeFamily.mp hX
        exact isDense_codeSet (hD'cof d' hd')
      obtain ⟨H, -, hHP, _, hup, hdir, hmeet⟩ :=
        hPFA poset hProper (codeFamily D') (Set.mem_univ _) hInj hDense
      let G : Set P := {a | preorderCode (a : WithBot P) ∈ H}
      refine ⟨G, ⟨?_, ?_, ?_⟩, fun d hdD => ?_⟩
      · obtain ⟨d₀, hd₀D⟩ := Set.ne_empty_iff_nonempty.mp hDempty
        obtain ⟨x, hxH, hxd₀⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d₀, hd₀D, rfl⟩, rfl⟩)
        obtain ⟨_, ⟨a, _, rfl⟩, rfl⟩ := mem_codeSet.mp hxd₀
        exact ⟨a, hxH⟩
      · intro a ha b hb
        obtain ⟨r, hrH, hra, hrb⟩ :=
          hdir (preorderCode (a : WithBot P)) ha (preorderCode (b : WithBot P)) hb
        obtain ⟨z, rfl⟩ := mem_preorderConditions.mp (hHP hrH)
        cases z with
        | bot =>
          exact (WithBot.not_coe_le_bot a (univPosetOfPreorder_le_iff.mp hra)).elim
        | coe c =>
          exact ⟨c, hrH, WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hra),
            WithBot.coe_le_coe.mp (univPosetOfPreorder_le_iff.mp hrb)⟩
      · intro a b hba ha
        exact hup _ ha _ (preorderCode_mem_preorderConditions (b : WithBot P))
          (univPosetOfPreorder_le_iff.mpr (WithBot.coe_le_coe.mpr hba))
      · obtain ⟨x, hxH, hxd⟩ := hmeet _ (mem_codeFamily.mpr ⟨_, ⟨d, hdD, rfl⟩, rfl⟩)
        obtain ⟨_, ⟨a, had, rfl⟩, rfl⟩ := mem_codeSet.mp hxd
        exact ⟨a, hxH, had⟩
  · intro hPFA poset hProper 𝒟 _ hInj hDense
    rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hInj
    have hPprop : IsProper poset.Conditions := (isProperIn_univ_iff_isProper poset).mp hProper
    let e : poset.Conditions ≃ Shrink.{0} poset.Conditions := equivShrink poset.Conditions
    let : Preorder (Shrink.{0} poset.Conditions) := Preorder.lift e.symm
    let eIso : poset.Conditions ≃o Shrink.{0} poset.Conditions :=
      { toEquiv := e
        map_rel_iff' := by
          intro a b
          change e.symm (e a) ≤ e.symm (e b) ↔ a ≤ b
          rw [e.symm_apply_apply, e.symm_apply_apply] }
    let mkC (x : ZFSet.{0}) (hx : x ∈ poset.P) : poset.Conditions := ⟨x, hx⟩
    have : Nonempty (Shrink.{0} poset.Conditions) := ⟨e (mkC poset.one poset.one_mem_P)⟩
    have hShrinkProp : IsProper (Shrink.{0} poset.Conditions) :=
      isProper_of_orderIso eIso hPprop
    let toSet (X : ZFSet.{0}) : Set (Shrink.{0} poset.Conditions) :=
      {x | (e.symm x).val ∈ X}
    let D : Set (Set (Shrink.{0} poset.Conditions)) := toSet '' (𝒟 : Set ZFSet.{0})
    have hD_cof : ∀ d ∈ D, IsCofinal d := by
      rintro _ ⟨X, hX𝒟, rfl⟩ x
      obtain ⟨q, hqX, hqLe⟩ := hDense X hX𝒟 (e.symm x).val (e.symm x).property
      refine ⟨e (mkC q hqLe.mem_left), ?_, ?_⟩
      · change (e.symm (e (mkC q hqLe.mem_left))).val ∈ X
        rw [e.symm_apply_apply]
        exact hqX
      · change e.symm x ≤ e.symm (e (mkC q hqLe.mem_left))
        rw [e.symm_apply_apply]
        exact hqLe
    have hD_card : #D ≤ Cardinal.aleph 1 := by
      have hle : Cardinal.lift.{1, 0} #D ≤ #((𝒟 : Set ZFSet.{0})) := by
        simpa [D] using Cardinal.mk_image_le_lift (f := toSet) (s := (𝒟 : Set ZFSet.{0}))
      have hcard : #((𝒟 : Set ZFSet.{0})) = Cardinal.lift.{1, 0} (ZFSet.card 𝒟) :=
        ZFSet.cardinalMk_coe_sort
      exact (Cardinal.lift_le.mp (hle.trans_eq hcard)).trans hInj
    obtain ⟨G, ⟨⟨g, hg⟩, hdir, hlow⟩, hmeet⟩ :=
      hPFA (Shrink.{0} poset.Conditions) hShrinkProp D hD_cof hD_card
    have hone : e (mkC poset.one poset.one_mem_P) ∈ G := by
      have hle : e (mkC poset.one poset.one_mem_P) ≤ g := by
        change e.symm (e (mkC poset.one poset.one_mem_P)) ≤ e.symm g
        rw [e.symm_apply_apply]
        exact poset.le_one (e.symm g).val (e.symm g).property
      exact hlow hle hg
    refine ⟨ZFSet.sep (fun x => ∃ hx : x ∈ poset.P, e (mkC x hx) ∈ G) poset.P,
      Set.mem_univ _, ZFSet.sep_subset, ZFSet.mem_sep.mpr ⟨poset.one_mem_P, _, hone⟩, ?_, ?_, ?_⟩
    · intro p hp q hq hpq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      have hle : e (mkC q hq) ≤ e (mkC p hpP) := by
        change e.symm (e (mkC q hq)) ≤ e.symm (e (mkC p hpP))
        rw [e.symm_apply_apply, e.symm_apply_apply]
        exact hpq
      exact ZFSet.mem_sep.mpr ⟨hq, hq, hlow hle hpG⟩
    · intro p hp q hq
      obtain ⟨-, hpP, hpG⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨-, hqP, hqG⟩ := ZFSet.mem_sep.mp hq
      obtain ⟨z, hzG, hpz, hqz⟩ := hdir _ hpG _ hqG
      refine ⟨(e.symm z).val, ZFSet.mem_sep.mpr ⟨(e.symm z).property, (e.symm z).property, ?_⟩,
        ?_, ?_⟩
      · have hmk : mkC (e.symm z).val (e.symm z).property = e.symm z := rfl
        rw [hmk, e.apply_symm_apply]
        exact hzG
      · have h1 : e.symm (e (mkC p hpP)) ≤ e.symm z := hpz
        rw [e.symm_apply_apply] at h1
        exact h1
      · have h2 : e.symm (e (mkC q hqP)) ≤ e.symm z := hqz
        rw [e.symm_apply_apply] at h2
        exact h2
    · intro X hX
      obtain ⟨x, hxG, hxX⟩ := hmeet (toSet X) ⟨X, hX, rfl⟩
      have hmk : mkC (e.symm x).val (e.symm x).property = e.symm x := rfl
      refine ⟨(e.symm x).val,
        ZFSet.mem_sep.mpr ⟨(e.symm x).property, (e.symm x).property, ?_⟩, hxX⟩
      rw [hmk, e.apply_symm_apply]
      exact hxG

/-- The sentence `pfaSentence`, read in the universe `ZFSet.{0}`, says
`TopologyByExample.SetTheory.PFA`. -/
theorem satisfies_pfaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) pfaSentence ↔ PFA :=
  satisfies_pfaSentence.trans pfaIn_univ_iff

/-- **Relative consistency of `PFA` from a supercompact cardinal (Model 12)**: `pfaSentence`, which
in `ZFSet.{0}` says `TopologyByExample.SetTheory.PFA`, holds in a countable transitive model of ZFC
whenever a ground CTM carries a supercompact cardinal. -/
def pfaConsistentRelativeToSupercompact : ConsistentRelativeToSupercompact PFA where
  sentence := pfaSentence
  isSentence := isSentence_pfaSentence
  faithful := satisfies_pfaSentence_univ_iff
  model := fun M _ hSC =>
    let ⟨M₁₂, _, hSat, _⟩ := exists_ctm_model12_pfa_of_supercompact M hSC
    ⟨M₁₂, hSat⟩

/-- **Unprovability of `PFA` in ZFC**: Model 1 (`L` / `CH`) refutes `pfaSentence` because `PFA`
implies `MA(ℵ₁)`, which refutes `CH`. -/
theorem exists_ctm_not_pfa : ∃ M : CTM.{0}, ¬ Satisfies M.carrier pfaSentence := by
  obtain ⟨M, hCH, -⟩ := exists_ctm_model1_L_profile.{0}
  exact ⟨M, fun hSat => chIn_implies_not_martinAxiomAleph1In hCH
    (pfaIn_implies_martinAxiomAleph1In (satisfies_pfaSentence.mp hSat))⟩

/-- The three hypotheses used in the sequence-closure argument hold together in Model 12. -/
def sequenceClosureModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠 ∧ SetTheory.OCAAleph1) where
  sentence := .and pfaSentence (.and towerNumberEqContinuumSentence ocaAleph1Sentence)
  isSentence := by
    change max _ (max _ _) = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence,
      isSentence_ocaAleph1Sentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    (and_congr satisfies_towerNumberEqContinuumSentence_univ_iff
      satisfies_ocaAleph1Sentence_univ_iff)
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, ho, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht,
      satisfies_ocaAleph1Sentence.mpr ho⟩

/-- The two hypotheses used for the negative direction hold together in a countable
transitive model, relative to a countable transitive ground model with a supercompact.
This projects the joint model certificate used for sequence closures. -/
def weakSeparationModel : ConsistentRelativeToSupercompact
    (SetTheory.PFA ∧ towerNumber = 𝔠) where
  sentence := .and pfaSentence towerNumberEqContinuumSentence
  isSentence := by
    change max _ _ = 0
    rw [isSentence_pfaSentence, isSentence_towerNumberEqContinuumSentence]
    rfl
  faithful := and_congr satisfies_pfaSentence_univ_iff
    satisfies_towerNumberEqContinuumSentence_univ_iff
  model := by
    intro M κ hκ
    obtain ⟨N, _, hp, _, _, _, _, _, _, _, _, _, _, ht, _⟩ :=
      exists_ctm_model12_pfa_of_supercompact M hκ
    have : TransitiveModel N.carrier := N.model
    exact ⟨N, hp, satisfies_towerNumberEqContinuumSentence_iff.mpr ht⟩

end TopologyByExample.Forcing
