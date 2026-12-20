/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScatterOrder
public import TopologyByExample.Spaces.ScatterSpace
import TopologyByExample.Spaces.ScatterObstruction
import TopologyByExample.Spaces.ScatterPetal
import TopologyByExample.Spaces.ScatterSlice

/-!
# Inseparable closed fibres in the scattered space

For any proposed clopen partition a single rank and code suffice to reflect both
pieces to open sets on the real line. This contradicts connectedness if the
fibres at zero and one lie on opposite sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set Filter Cardinal Ordinal
open scoped Topology

namespace TopologyByExample.Scatter

open TopologicalSpace

private theorem evaluate {i : Tag} {P : Set ℝ} {x : X} (ho : IsOpen P)
    (hc : ∀ y, i.center = some y → r y < r x)
    (hr : read x i = (false, distFn P)) (hi : x ∈ i.input ↔ h x ∈ P) :
    test i x = target i P (h x) := by
  cases he : i.center with
  | some a =>
    have hne : x ≠ a := fun eq ↦ (hc a he).ne' (congrArg r eq)
    simp [test, target, he, hne, hr]
  | none =>
    by_cases hx : x ∈ i.input
    · simp [test, target, he, hr, hx, (distFn_ne_zero ho _).mpr (hi.mp hx)]
    · have hz := not_not.mp (mt (distFn_ne_zero ho (h x)).mp (mt hi.mpr hx))
      simp [test, target, he, hx, hz]

/-- A single section realises all the sets recorded in the root from earlier stages. -/
theorem reflect_root {ξ : Stage} {p : Cond} (hp : p.Legal ξ) :
    ∃ b : ℝ → X, (∀ t, h (b t) = t) ∧
      ∀ i P, (i, P) ∈ p.root → i.stage < ξ → b ⁻¹' i.input = P := by
  classical
  obtain ⟨u, hu, hl, he, hobs⟩ := build_chain hp
  obtain ⟨δ, hδ, z, hz, hr, hc, ht⟩ := (hobs.and (slice_exists u he)).exists
  let b : ℝ → X := fun t ↦ (δ, t, z)
  let M := support u
  have huniq {n m : ℕ} {i : Tag} {P Q : Set ℝ} (hi : (i, P) ∈ (u n).root)
      (hj : (i, Q) ∈ (u m).root) : P = Q :=
    (u (max n m)).root_unique ((he n _ (le_max_left n m)).1 hi)
      ((he m _ (le_max_right n m)).1 hj)
  have pick (i : Tag) : ∃ P : Set ℝ, ∀ n Q, (i, Q) ∈ (u n).root → P = Q := by
    by_cases hi : i ∈ M
    · obtain ⟨n, P, hP⟩ := hi
      exact ⟨P, fun _ _ hQ ↦ huniq hP hQ⟩
    · exact ⟨∅, fun n Q hQ ↦ (hi ⟨n, Q, hQ⟩).elim⟩
  choose P hP using pick
  let f := fun i ↦ target i (P i)
  have refl (η : Stage) : ∀ n i Q, (i, Q) ∈ (u n).root → i.stage = η → η < ξ →
      ∀ t, b t ∈ i.input ↔ t ∈ Q := by
    induction η using WellFoundedLT.induction with
    | ind η ih =>
      rintro n i Q hi rfl hlt t
      obtain ⟨hv, _, hQ⟩ := (hl n).root_iff hi hlt
      have good (m : ℕ) (j : Tag) (R : Set ℝ) (hj : (j, R) ∈ (u m).root)
          (hjlt : j.stage < i.stage) : test j (b t) = target j R t := by
        obtain ⟨_, _, hR⟩ := (hl m).root_iff hj (hjlt.trans hlt)
        apply evaluate (i := j) (x := b t) (P := R)
        · rw [← hR]
          exact (u m).trace_open _ _
        · exact hc m j R hj
        · exact hz m j R hj
        · exact ih j.stage hjlt m j R hj rfl (hjlt.trans hlt) t
      constructor
      · intro hb
        have hg (j) (hj : j ∈ M) (hjlt : j.stage < i.stage) (_ : Valid j) :
            test j (b t) = f j (h (b t)) := by
          obtain ⟨m, R, hm⟩ := hj
          unfold f
          rw [hP j m R hm]
          exact good m j R hm hjlt
        obtain ⟨K, U, s, E, hk, hk', ho, htU, hs, hs', hinj, hE, hmem⟩ :=
          petal hv hb M f hg
        obtain ⟨J, hJ, htJ, hJU⟩ :=
          (isBasis_countableBasis ℝ).exists_subset_of_mem_open htU ho
        have late : ∀ᶠ m in atTop, ∀ j ∈ K, (j, P j) ∈ (u m).root := by
          apply (eventually_all_finite hk).mpr
          intro j hj
          obtain ⟨m, R, hm⟩ := (hk' j hj).1
          filter_upwards [eventually_ge_atTop m] with l hml
          rw [hP j m R hm]
          exact (he m l hml).1 hm
        obtain ⟨m, hm, hnm⟩ := (late.and (eventually_ge_atTop n)).exists
        refine hδ m i Q ((he n m hnm).1 hi) hlt J hJ ?_ htJ
        refine ⟨E, hE, fun a ha he' ↦ ⟨s, hs, hs', hinj, ?_⟩⟩
        intro x hx htest hread hJx
        exact hmem x (hx.trans_lt ha) (hx ▸ he') hread (hJU hJx) fun j hj ↦
          htest.1 j (P j) (hm j hj) (hk' j hj).2.1
      · intro hq
        exact ht n i Q hi (b t) rfl
          ⟨good n, fun j c hj _ ↦ hr n j c hj⟩ (hQ.symm ▸ hq)
  refine ⟨b, fun _ ↦ rfl, fun i Q hi hlt ↦ Set.ext ?_⟩
  exact refl i.stage 0 i Q (hu.symm ▸ hi) rfl hlt

/-- The fibres over zero and one have no clopen separator. -/
theorem no_separator (A : Set X) (ha : finalOpen A) (hb : finalOpen Aᶜ)
    (h0 : h ⁻¹' {0} ⊆ A) (h1 : Disjoint A (h ⁻¹' {1})) : False := by
  obtain ⟨α, ha⟩ := ha
  obtain ⟨β, hb⟩ := hb
  obtain ⟨ξ, hξ⟩ := stage_gt (max α β)
  let i : Tag := ⟨α, A, none⟩
  let j : Tag := ⟨β, Aᶜ, none⟩
  have hi : i.stage < ξ := (le_max_left α β).trans_lt hξ
  have hj : j.stage < ξ := (le_max_right α β).trans_lt hξ
  obtain ⟨p, _, hp, P, hP⟩ := (Cond.empty_legal ξ).add_tag (i := i) ha hi
  obtain ⟨q, he, hq, Q, hQ⟩ := hp.add_tag (i := j) hb hj
  obtain ⟨b, hl, hr⟩ := reflect_root hq
  have ho (k : Tag) (R) (hk : (k, R) ∈ q.root) (hlt : k.stage < ξ) :
      IsOpen (b ⁻¹' k.input) := by
    rw [hr k R hk hlt, ← (hq.root_iff hk hlt).2.2]
    exact q.trace_open _ _
  have hc : IsClopen (b ⁻¹' A) :=
    ⟨isOpen_compl_iff.mp (ho j Q hQ hj), ho i P (he.1 hP) hi⟩
  have hu := (isClopen_iff.mp hc).resolve_left
    (show (b ⁻¹' A).Nonempty from ⟨0, h0 (hl 0)⟩).ne_empty
  exact Set.disjoint_left.mp h1 (show b 1 ∈ A from
    show (1 : ℝ) ∈ b ⁻¹' A by rw [hu]; trivial) (hl 1)

end TopologyByExample.Scatter
