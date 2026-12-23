/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.Constructible.Axioms
import TopologyByExample.Forcing.Examples.OCADefs
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A continuous sequence of stages

Above each stage `g` below `ω₂` there are the stages `v e = g ∪ {v j : j < e}` for `e < ω₁`, that
is, the ordinals `g + e`, and their supremum `x`. If a countable elementary submodel contains the
sequence and `e` is its intersection with `ω₁`, then all its members below `x` are below `v e`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Unpredictable

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- **A continuous sequence of stages of length `ω₁`.** -/
theorem exists_stage_sequence {g : ZFSet.{u}} (hg : g ∈ aleph2In V) :
    ∃ x ∈ aleph2In V, (∀ c ∈ x, insert c c ∈ x) ∧ ∃ v ∈ V,
      ZFSet.IsFunc (aleph1In V) x v ∧
      (∀ e ∈ aleph1In V, g ⊆ apply v e) ∧
      (∀ e ∈ aleph1In V, ∅ ∈ e → (∀ b ∈ e, insert b b ∈ e) →
        apply v e ≠ ∅ ∧ ∀ c ∈ apply v e, insert c c ∈ apply v e) ∧
      ∀ θ N e, Model V θ N → e ∈ aleph1In V → (∀ α ∈ aleph1In V, α ∈ N ↔ α ∈ e) → v ∈ N →
        ∀ y ∈ N, y ∈ x → y ∈ apply v e := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hgV : g ∈ V := trans aleph2In_mem hg
  have hgo := isOrdinal_aleph2In.mem hg
  have h1o := isOrdinal_aleph1In (M := V)
  let Γ (_ r : ZFSet.{u}) : ZFSet.{u} := g ∪ ran r
  have hΓ : ∀ x ∈ V, ∀ r ∈ V, Γ x r ∈ V := fun _ _ _ hr ↦ union_mem hgV (ran_mem hr)
  have hΓd : Definable3 V (fun x r y ↦ y = Γ x r) := by
    have h : Definable3 V (fun _ r y ↦ (∀ z ∈ y, z ∈ g ∨ ∃ i, i ∈ V ∧ ZFSet.pair i z ∈ r) ∧
        (∀ z ∈ g, z ∈ y) ∧ ∀ i ∈ V, ∀ z ∈ V, ZFSet.pair i z ∈ r → z ∈ y) := by zfdef
    refine h.of_iff fun ρ hρ ↦ ⟨?_, ?_⟩
    · rintro ⟨h1, h2, h3⟩
      refine ZFSet.ext fun z ↦ ?_
      rw [ZFSet.mem_union, mem_ran]
      constructor
      · exact fun hz ↦ (h1 z hz).imp id fun ⟨i, _, hi⟩ ↦ ⟨i, hi⟩
      · rintro (hz | ⟨i, hi⟩)
        · exact h2 z hz
        · have hp := trans (hρ 1) hi
          exact h3 i (oca_fst_mem_of_pair_mem hp) z (oca_snd_mem_of_pair_mem hp) hi
    · intro h
      have hm (z) : z ∈ ρ 2 ↔ z ∈ g ∨ ∃ i, ZFSet.pair i z ∈ ρ 1 := by
        rw [h, ZFSet.mem_union, mem_ran]
      refine ⟨fun z hz ↦ ((hm z).mp hz).imp id fun ⟨i, hi⟩ ↦
        ⟨i, oca_fst_mem_of_pair_mem (trans (hρ 1) hi), hi⟩, fun z hz ↦ (hm z).mpr (.inl hz),
        fun i _ z _ hi ↦ (hm z).mpr (.inr ⟨i, hi⟩)⟩
  let w := wfRec Γ
  have hw {i y : ZFSet.{u}} : y ∈ w i ↔ y ∈ g ∨ ∃ j ∈ i, y = w j := by
    change y ∈ wfRec Γ i ↔ _
    rw [wfRec_eq, ZFSet.mem_union, mem_ran]
    refine or_congr_right ⟨?_, ?_⟩
    · rintro ⟨j, hj⟩
      obtain ⟨j', hj', he⟩ := mem_wfRecGraph.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨_, hj', rfl⟩
    · rintro ⟨j, hj, rfl⟩
      exact ⟨j, mem_wfRecGraph.mpr ⟨j, hj, rfl⟩⟩
  have hwo : ∀ i : ZFSet.{u}, i.IsOrdinal → (w i).IsOrdinal := by
    intro i
    induction hr : i.rank using WellFoundedLT.induction generalizing i with
    | ind r ih =>
      intro hi
      have hm {y : ZFSet.{u}} (hy : y ∈ w i) : y.IsOrdinal ∧ y ⊆ w i := by
        rcases hw.mp hy with h | ⟨j, hj, rfl⟩
        · exact ⟨hgo.mem h, fun z hz ↦ hw.mpr (.inl (hgo.isTransitive y h hz))⟩
        · refine ⟨ih j.rank (hr ▸ ZFSet.rank_lt_of_mem hj) j rfl (hi.mem hj), fun z hz ↦
            hw.mpr ((hw.mp hz).imp id fun ⟨k, hk, h⟩ ↦ ⟨k, hi.isTransitive j hj hk, h⟩)⟩
      exact ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
        ⟨fun y hy ↦ (hm hy).2, fun y hy ↦ (hm hy).1⟩
  -- The stages at limit ordinals are limit stages.
  have hwl (e : ZFSet.{u}) (heo : e.IsOrdinal) (h0 : ∅ ∈ e) (hl : ∀ b ∈ e, insert b b ∈ e) :
      w e ≠ ∅ ∧ ∀ c ∈ w e, insert c c ∈ w e := by
    have hg0 : g ∈ w e := by
      refine hw.mpr (.inr ⟨∅, h0, ZFSet.ext fun z ↦ ?_⟩)
      rw [hw]
      exact ⟨.inl, fun h ↦ h.resolve_right fun ⟨j, hj, _⟩ ↦ ZFSet.notMem_empty j hj⟩
    refine ⟨fun h ↦ ZFSet.notMem_empty g (h ▸ hg0), fun c hc ↦ ?_⟩
    have hweo := hwo e heo
    rcases hw.mp hc with h | ⟨j, hj, rfl⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hgo.mem h)) hgo
        with h' | h' | h'
      · exact hweo.isTransitive g hg0 h'
      · exact h' ▸ hg0
      · rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
        · exact (ZFSet.mem_irrefl _ h).elim
        · exact (ZFSet.mem_irrefl _ (hgo.isTransitive c h h')).elim
    · refine hw.mpr (.inr ⟨_, hl j hj, ZFSet.ext fun z ↦ ?_⟩)
      rw [ZFSet.mem_insert_iff, hw, hw]
      constructor
      · rintro (rfl | h | ⟨k, hk, rfl⟩)
        · exact .inr ⟨j, ZFSet.mem_insert _ _, rfl⟩
        · exact .inl h
        · exact .inr ⟨k, ZFSet.mem_insert_of_mem _ hk, rfl⟩
      · rintro (h | ⟨k, hk, rfl⟩)
        · exact .inr (.inl h)
        · rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
          · exact .inl rfl
          · exact .inr (.inr ⟨k, hk, rfl⟩)
  have hwV {i : ZFSet.{u}} (hi : i ∈ V) : w i ∈ V := wfRec_mem hΓ hΓd hi
  let x := w (aleph1In V)
  let v := wfRecGraph Γ (aleph1In V)
  have hvV : v ∈ V := wfRecGraph_mem hΓ hΓd h1
  have hvm {i y : ZFSet.{u}} : ZFSet.pair i y ∈ v ↔ i ∈ aleph1In V ∧ y = w i := by
    refine mem_wfRecGraph.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨i, h, by rw [h']⟩⟩
    rintro ⟨j, hj, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hj, rfl⟩
  have hvf : ZFSet.IsFunc (aleph1In V) x v := by
    refine ⟨fun p hp ↦ ?_, fun i hi ↦ ⟨w i, hvm.mpr ⟨hi, rfl⟩, fun y hy ↦ (hvm.mp hy).2⟩⟩
    obtain ⟨j, hj, rfl⟩ := mem_wfRecGraph.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hj, hw.mpr (.inr ⟨j, hj, rfl⟩)⟩
  have hva {i : ZFSet.{u}} (hi : i ∈ aleph1In V) : apply v i = w i :=
    apply_eq_of_mem (isFunction_of_isFunc hvf) (hvm.mpr ⟨hi, rfl⟩)
  have hxl := hwl _ h1o (omega_subset_aleph1In ZFSet.omega_zero) isLimitOrdinal_aleph1In.2.2
  refine ⟨x, ?_, hxl.2, v, hvV, hvf, fun e he ↦ ?_, fun e he h0 hl ↦ ?_,
    fun θ N e H he hN hvN y hy hyx ↦ ?_⟩
  · -- The supremum has size at most `ℵ₁`.
    have hg1 : HasInjectionIn V g (aleph1In V) := hasInjectionIn_of_mem_cardSuccIn h1 hg
    have hxV := hwV h1
    have hs : HasInjectionIn V x (aleph1In V) := by
      have hvr := ran_mem hvV
      have hr := hasInjectionIn_ran_of_func h1 hvV hvf
      have hfr : IsFiniteIn V {ran v} := by
        simpa using isFiniteIn_insert hvr (empty_mem V) isFiniteIn_empty
      have h1r := isCardinalIn_alephNatIn (M := V) 1
      obtain ⟨k, hk, hi⟩ := hasInjectionIn_sUnion_lt_of_regular aleph2In_mem
        (isRegularCardinalIn_cardSuccIn h1 h1r omega_subset_aleph1In).1
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In)
        (a := {g, ran v}) (TransitiveModel.insert_mem hgV (TransitiveModel.singleton_mem
          (ran_mem hvV)))
        ⟨_, isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In omega_mem_aleph1In,
          isCountableIn_of_isFiniteIn (TransitiveModel.insert_mem hgV
            (TransitiveModel.singleton_mem hvr)) (isFiniteIn_insert hgV
              (TransitiveModel.singleton_mem hvr) hfr)⟩ fun y hy ↦ by
          rcases ZFSet.mem_pair.mp hy with rfl | rfl
          exacts [⟨_, aleph1In_mem_aleph2In, hg1⟩, ⟨_, aleph1In_mem_aleph2In, hr⟩]
      have hx : x = ZFSet.sUnion {g, ran v} := by
        rw [ZFSet.sUnion_pair]
        exact wfRec_eq Γ _
      rw [← hx] at hi
      exact hasInjectionIn_trans hxV (trans aleph2In_mem hk) h1 hi
        (hasInjectionIn_of_mem_cardSuccIn h1 hk)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hwo _ h1o) (isOrdinal_aleph2In (M := V))
      with h | h | h
    · exact h
    · change x = _ at h
      rw [h] at hs
      exact (not_hasInjectionIn_cardSuccIn h1 hs).elim
    · exact (not_hasInjectionIn_cardSuccIn h1 (hasInjectionIn_trans aleph2In_mem hxV h1
        (hasInjectionIn_of_subset aleph2In_mem ((hwo _ h1o).isTransitive _ h)) hs)).elim
  · rw [hva he]
    exact fun z hz ↦ hw.mpr (.inl hz)
  · rw [hva he]
    exact hwl e (h1o.mem he) h0 hl
  · rw [hva he]
    rcases hw.mp hyx with h | ⟨j, hj, hyj⟩
    · exact hw.mpr (.inl h)
    · obtain ⟨φ, -, hφ⟩ := PureDelta0.pair_mem.{u} 0 1 2
      have hh := heredCardLtIn_isTransitive H.mem H.regular.1
      have ht : ∀ z ∈ {z | z ∈ heredCardLtIn V θ}, ∀ y ∈ z, y ∈ {z | z ∈ heredCardLtIn V θ} :=
        fun z hz y hy ↦ hh _ hz hy
      let ρ : ℕ → ZFSet.{u} := fun | 0 => y | _ => v
      have hρ (i) : ρ i ∈ N := by cases i <;> assumption
      have hρ' {j : ZFSet.{u}} (hj : j ∈ heredCardLtIn V θ) (i) :
          envCons j ρ i ∈ heredCardLtIn V θ := by
        cases i
        exacts [hj, H.elem.2.2.1 (hρ _)]
      have hjy := hvm.mpr ⟨hj, hyj⟩
      have hjH : j ∈ heredCardLtIn V θ := by
        have h2 := hh _ (H.elem.2.2.1 hvN) hjy
        exact hh _ (hh _ h2 (show {j} ∈ ZFSet.pair j y by simp [ZFSet.pair])) (by simp)
      obtain ⟨k, hk, hr⟩ := elemSubmodel_witness H.elem.2.2 hρ (φ := φ)
        ⟨j, hjH, (hφ _ (fun _ _ a b ↦ ht _ a _ b) _ (hρ' hjH)).mpr hjy⟩
      have hr' := hvm.mp ((hφ _ (fun _ _ a b ↦ ht _ a _ b) _ (hρ' (H.elem.2.2.1 hk))).mp hr)
      exact hw.mpr (.inr ⟨k, (hN k hr'.1).mp hk, hr'.2⟩)

end TopologyByExample.Forcing.Unpredictable
