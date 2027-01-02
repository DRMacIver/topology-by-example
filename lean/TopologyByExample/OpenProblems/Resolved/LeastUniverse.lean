/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Definability.PureBridges
public import TopologyByExample.Forcing.Model.Countable

/-!
# A model of set theory without Grothendieck universes

A Grothendieck universe is a transitive set which contains `ω` and is closed under pairs, unions,
power sets and images of its elements. In a transitive model `M` of ZFC, a member of `M` which is a
universe in the sense of `M` is again a transitive model of ZFC. A universe in the sense of such a
universe is a universe in the sense of `M`. So a universe of least rank in `M` is a model without
universes, and it is consistent with ZFC that there is no universe. This is the classical argument
which shows that ZFC does not prove the existence of an inaccessible cardinal.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LeastUniverse

open Forcing

/-- The part of the definition of a universe which mentions only members of the universe. -/
def Closed (U : ZFSet.{u}) : Prop :=
  (∀ x ∈ U, x ⊆ U) ∧ (∃ w ∈ U, w = ZFSet.omega) ∧
  (∀ x ∈ U, ∀ y ∈ U, ∃ p ∈ U, (x ∈ p ∧ y ∈ p) ∧ ∀ z ∈ p, z = x ∨ z = y) ∧
  (∀ x ∈ U, ∃ s ∈ U, (∀ y ∈ x, y ⊆ s) ∧ ∀ z ∈ s, ∃ y ∈ x, z ∈ y) ∧
  (∀ x ∈ U, ∃ p ∈ U, ∀ y ∈ U, y ⊆ x → y ∈ p) ∧
  ∀ a ∈ U, ∃ α ∈ U, ZFSet.IsOrdinal α ∧ ∃ f ∈ U, ZFSet.IsFunc α a f ∧
    ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f

/-- The set `z` does not witness that `U` fails to be closed under subsets or images. -/
def Passes (z U : ZFSet.{u}) : Prop :=
  (∀ x ∈ U, z ⊆ x → z ∈ U) ∧
  ∀ a ∈ U, (∀ x ∈ a, ∃ y ∈ U, ZFSet.pair x y ∈ z) → ∃ b ∈ U, ∀ x ∈ a, ∃ y ∈ b, ZFSet.pair x y ∈ z

/-- `U` is a universe in the sense of the class `M`. -/
def IsUniverseIn (M : Set ZFSet.{u}) (U : ZFSet.{u}) : Prop :=
  Closed U ∧ ∀ z ∈ M, Passes z U

theorem closed_pure : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Closed (ρ 0)) := by
  refine .and (.ball 0 (.subset 0 1)) (.and (.bex 0 (.isOmega 0)) (.and ?_ (.and ?_ (.and ?_ ?_))))
  · exact .ball 0 (.ball 1 (.bex 2 (.and (.and (.mem 2 0) (.mem 1 0))
      (.ball 0 (.or (.eq 0 3) (.eq 0 2))))))
  · exact .ball 0 (.bex 1 (.and (.ball 1 (.subset 0 1)) (.ball 0 (.bex 2 (.mem 1 0)))))
  · exact .ball 0 (.bex 1 (.ball 2 (.imp (.subset 0 2) (.mem 0 1))))
  · exact .ball 0 (.bex 1 (.and (.isOrdinal 0) (.bex 2 (.and (.isFunc 1 2 0)
      (.ball 2 (.bex 2 (.pair_mem 0 1 2)))))))

theorem passes_pure : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Passes (ρ 0) (ρ 1)) := by
  refine .and (.ball 1 (.imp (.subset 1 0) (.mem 1 2))) ?_
  exact .ball 1 (.imp (.ball 0 (.bex 3 (.pair_mem 1 0 3)))
    (.bex 2 (.ball 1 (.bex 1 (.pair_mem 1 0 4)))))

/-- A single sentence says, in every transitive class with an element, that there is no universe. -/
theorem exists_sentence : ∃ s : ZFFormula, s.IsSentence ∧
    ∀ M : Set ZFSet.{u}, IsTransitiveClass M → ∅ ∈ M →
      (Satisfies M s ↔ ¬∃ U ∈ M, IsUniverseIn M U) := by
  obtain ⟨φ, -, hφ⟩ := closed_pure.{u}.exists_formula
  obtain ⟨ψ, -, hψ⟩ := passes_pure.{u}.exists_formula
  let θ : ZFFormula := .not (.ex (.and φ (.all ψ)))
  refine ⟨closeAll θ.freeBound θ, isSentence_closeAll θ, fun M hM h0 ↦ ?_⟩
  refine realize_closeAll ⟨∅, h0⟩ _ θ _ (fun ρ hρ ↦ ?_) _ fun _ ↦ h0
  have hcons {x : ZFSet.{u}} (hx : x ∈ M) {η : ℕ → ZFSet.{u}} (hη : ∀ i, η i ∈ M) (i : ℕ) :
      envCons x η i ∈ M := by
    cases i
    · exact hx
    · exact hη _
  refine not_congr (exists_congr fun U ↦ and_congr_right fun hU ↦ ?_)
  refine and_congr (hφ M hM _ (hcons hU hρ)) ?_
  rw [realize_all]
  exact forall₂_congr fun z hz ↦ hψ M hM _ (hcons hz (hcons hU hρ))

/-! ### A universe of a model is a model -/

/-- All but the first `k` variables of a definable predicate may be replaced by constants. -/
theorem spec_tail {M : Set ZFSet.{u}} {Q : (ℕ → ZFSet.{u}) → Prop}
    (hQ : DefinablePred M Q) (k : ℕ) {ν : ℕ → ZFSet.{u}} (hν : ∀ i, ν i ∈ M) :
    DefinablePred M (fun ρ ↦ Q (fun i ↦ if i < k then ρ i else ν (i - k))) := by
  obtain ⟨ψ, σ, hσ, hψ⟩ := hQ
  let f (n : ℕ) : ℕ := if n % 2 = 1 then 2 * (2 * (n / 2) + 1) + 1 else
    if n / 2 < k then n else 2 * (2 * (n / 2 - k)) + 1
  refine ⟨ψ.reindex f, interleave ν σ, interleave_mem hν hσ, fun η hη ↦ ?_⟩
  rw [realize_reindex]
  have he : interleave η (interleave ν σ) ∘ f =
      interleave (fun i ↦ if i < k then η i else ν (i - k)) σ := by
    funext n
    rcases Nat.even_or_odd' n with ⟨i, rfl | rfl⟩
    · by_cases hi : i < k
      · have h : f (2 * i) = 2 * i := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_even, interleave_even, ite_eq_left hi]
      · have h : f (2 * i) = 2 * (2 * (i - k)) + 1 := by simp only [f]; split_ifs <;> omega
        rw [Function.comp_apply, h, interleave_odd, interleave_even, interleave_even,
          ite_eq_right hi]
    · have h : f (2 * i + 1) = 2 * (2 * i + 1) + 1 := by
        simp only [f]; split_ifs <;> omega
      rw [Function.comp_apply, h, interleave_odd, interleave_odd, interleave_odd]
  rw [he, ← hψ _ fun i ↦ ?_]
  split_ifs
  exacts [hη i, hν _]

variable {M : Set ZFSet.{u}} [TransitiveModel M] {U : ZFSet.{u}}

/-- Truth in a member of a transitive model is definable in the model. -/
theorem definable_realize (hU : U ∈ M) (φ : ZFFormula) :
    DefinablePred M (fun ρ ↦ Realize {x | x ∈ U} φ ρ) := by
  have hne := TransitiveModel.nonempty (M := M)
  induction φ with
  | mem i j => exact .mem hne i j
  | eq i j => exact .eq hne i j
  | not φ ih => exact ih.not
  | and φ ψ ih ih' => exact ih.and ih'
  | ex φ ih => exact .bex_const TransitiveModel.trans hU ih

theorem closed_pair (h : Closed U) {x y : ZFSet.{u}} (hx : x ∈ U) (hy : y ∈ U) :
    ({x, y} : ZFSet.{u}) ∈ U := by
  obtain ⟨p, hp, ⟨h1, h2⟩, h3⟩ := h.2.2.1 x hx y hy
  convert! hp
  ext z
  rw [ZFSet.mem_pair]
  constructor
  · rintro (rfl | rfl) <;> assumption
  · exact h3 z

theorem closed_singleton (h : Closed U) {x : ZFSet.{u}} (hx : x ∈ U) : ({x} : ZFSet.{u}) ∈ U := by
  simpa using closed_pair h hx hx

theorem closed_ordered (h : Closed U) {x y : ZFSet.{u}} (hx : x ∈ U) (hy : y ∈ U) :
    ZFSet.pair x y ∈ U :=
  closed_pair h (closed_singleton h hx) (closed_pair h hx hy)

/-- A universe in the sense of a transitive model is a transitive model. -/
theorem transitiveModel (hU : U ∈ M) (h : IsUniverseIn M U) :
    TransitiveModel {x | x ∈ U} := by
  have hT := TransitiveModel.trans (M := M)
  have hne := TransitiveModel.nonempty (M := M)
  obtain ⟨hc, hp⟩ := h
  have hsub {x y : ZFSet.{u}} (hy : y ∈ M) (hx : x ∈ U) (hyx : y ⊆ x) : y ∈ U :=
    (hp y hy).1 x hx hyx
  have hUM {x : ZFSet.{u}} (hx : x ∈ U) : x ∈ M := hT hU hx
  have hom : ZFSet.omega ∈ U := by
    obtain ⟨w, hw, rfl⟩ := hc.2.1
    exact hw
  refine { toTransitiveZF := ⟨fun x y hx hy ↦ hc.1 x hx hy, ⟨_, hom⟩, fun x y ↦ closed_pair hc,
             fun x hx ↦ ?_, hom, fun x hx ↦ ?_, fun φ ρ hρ a ha ↦ ?_, fun φ ρ hρ a ha hex ↦ ?_⟩
           holds := fun a ha ↦ hc.2.2.2.2.2 a ha }
  · obtain ⟨s, hs, h1, h2⟩ := hc.2.2.2.1 x hx
    refine hsub (TransitiveModel.sUnion_mem (hUM hx)) hs fun z hz ↦ ?_
    obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
    exact h1 y hy hzy
  · obtain ⟨p, hpU, h1⟩ := hc.2.2.2.2.1 x hx
    have hd : Definable1 M (fun y ↦ y ⊆ x) :=
      (((PureDelta0.subset 1 0).toDefinablePred (M := M)).spec (hUM hx)).of_iff fun _ _ ↦ Iff.rfl
    refine ⟨ZFSet.sep (fun y ↦ y ⊆ x) p,
      hsub (TransitiveModel.sep_mem_of_definable hd (hUM hpU)) hpU ZFSet.sep_subset, fun y ↦ ?_⟩
    rw [ZFSet.mem_sep]
    exact ⟨fun hy ↦ ⟨hc.1 p hpU hy.1, hy.2⟩, fun hy ↦ ⟨h1 y hy.1 hy.2, hy.2⟩⟩
  · have hd : Definable1 M (fun x ↦ Realize {x | x ∈ U} φ (envCons x ρ)) := by
      refine (spec_tail (definable_realize hU φ) 1 fun i ↦ hUM (hρ i)).of_iff fun η _ ↦ ?_
      have he : (fun i ↦ if i < 1 then η i else ρ (i - 1)) = envCons (η 0) ρ := by
        funext i
        cases i <;> simp
      rw [he]
    exact ⟨_, hsub (TransitiveModel.sep_mem_of_definable hd (hUM ha)) ha ZFSet.sep_subset,
      fun x ↦ ZFSet.mem_sep⟩
  · let R : ZFSet.{u} := ZFSet.sep (fun p ↦ ∃ x ∈ a, ∃ y ∈ U, p = ZFSet.pair x y ∧
      Realize {x | x ∈ U} φ (envCons x (envCons y ρ))) (ZFSet.prod a U)
    have hR {x y : ZFSet.{u}} (hx : x ∈ a) (hy : y ∈ U) : ZFSet.pair x y ∈ R ↔
        Realize {x | x ∈ U} φ (envCons x (envCons y ρ)) := by
      constructor
      · intro h
        obtain ⟨-, x', -, y', -, he, h'⟩ := ZFSet.mem_sep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h'
      · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, x, hx, y, hy, rfl, h⟩
    have hd : Definable1 M (fun p ↦ ∃ x ∈ a, ∃ y ∈ U, p = ZFSet.pair x y ∧
        Realize {x | x ∈ U} φ (envCons x (envCons y ρ))) := by
      have h1 : DefinablePred M (fun η ↦
          Realize {x | x ∈ U} φ (envCons (η 1) (envCons (η 0) ρ))) := by
        refine ((spec_tail (definable_realize hU φ) 2 fun i ↦ hUM (hρ i)).reindex
          (fun | 0 => 1 | 1 => 0 | n + 2 => n + 2)).of_iff fun η _ ↦ ?_
        have he : (fun i ↦ if i < 2 then (η ∘ (fun | 0 => 1 | 1 => 0 | n + 2 => n + 2)) i
            else ρ (i - 2)) = envCons (η 1) (envCons (η 0) ρ) := by
          funext i
          rcases i with - | - | i <;> simp
        rw [he]
      exact .bex_const hT (hUM ha) (.bex_const hT hU
        (((PureDelta0.isPair 1 0 2).toDefinablePred (M := M)).and h1))
    have hRM : R ∈ M :=
      TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem (hUM ha) hU)
    obtain ⟨b, hb, h1⟩ := (hp R hRM).2 a ha fun x hx ↦ by
      obtain ⟨y, hy, h⟩ := hex x hx
      exact ⟨y, hy, (hR hx hy).mpr h⟩
    refine ⟨b, hb, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, h⟩ := h1 x hx
    exact ⟨y, hy, (hR hx (hc.1 b hb hy)).mp h⟩

/-- A universe in the sense of a universe is a universe in the sense of the model. -/
theorem universe_of_universe (hU : U ∈ M) (h : IsUniverseIn M U) {V : ZFSet.{u}} (hV : V ∈ U)
    (h' : IsUniverseIn {x | x ∈ U} V) : IsUniverseIn M V := by
  have := transitiveModel hU h
  refine ⟨h'.1, fun z hz ↦ ⟨fun x hx hzx ↦ ?_, fun a ha hex ↦ ?_⟩⟩
  · have hxU : x ∈ U := h.1.1 V hV hx
    exact (h'.2 z ((h.2 z hz).1 x hxU hzx)).1 x hx hzx
  · have haU : a ∈ U := h.1.1 V hV ha
    have hprod : ZFSet.prod a V ∈ U := TransitiveModel.prod_mem (M := {x | x ∈ U}) haU hV
    have hz' : z ∩ ZFSet.prod a V ∈ U := by
      refine (h.2 _ ?_).1 _ hprod fun p hp ↦ (ZFSet.mem_inter.mp hp).2
      have hd : Definable1 M (fun p ↦ p ∈ z) := .mem_const hz 0
      convert! TransitiveModel.sep_mem_of_definable hd
        (TransitiveModel.trans (M := M) hU hprod) using 1
      ext p
      rw [ZFSet.mem_inter, ZFSet.mem_sep, and_comm]
    obtain ⟨b, hb, h1⟩ := (h'.2 _ hz').2 a ha fun x hx ↦ by
      obtain ⟨y, hy, hxy⟩ := hex x hx
      exact ⟨y, hy, ZFSet.mem_inter.mpr ⟨hxy, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩⟩⟩
    refine ⟨b, hb, fun x hx ↦ ?_⟩
    obtain ⟨y, hy, hxy⟩ := h1 x hx
    exact ⟨y, hy, (ZFSet.mem_inter.mp hxy).1⟩

/-- Some countable transitive model has no universe. -/
theorem exists_model : ∃ M : CTM.{u}, ¬∃ U ∈ M.carrier, IsUniverseIn M.carrier U := by
  obtain ⟨M⟩ := exists_ctm.{u}
  by_cases h : ∃ U ∈ M.carrier, IsUniverseIn M.carrier U
  · obtain ⟨U, ⟨hU, hUu⟩, hmin⟩ := ZFSet.mem_wf.has_min
      {U | U ∈ M.carrier ∧ IsUniverseIn M.carrier U} h
    have := transitiveModel hU hUu
    refine ⟨⟨{x | x ∈ U}, M.countable.mono fun x hx ↦ TransitiveModel.trans hU hx⟩, ?_⟩
    rintro ⟨V, hV, hVu⟩
    exact hmin V ⟨TransitiveModel.trans hU hV, universe_of_universe hU hUu hV hVu⟩ hV
  · exact ⟨M, h⟩

/-- It is consistent with ZFC that there is no Grothendieck universe. -/
def noUniverseConsistentWithZFC :
    ConsistentWithZFC (¬∃ U : ZFSet.{0}, IsUniverseIn Set.univ U) where
  sentence := exists_sentence.choose
  isSentence := exists_sentence.choose_spec.1
  faithful := by
    refine (exists_sentence.choose_spec.2 Set.univ (fun _ _ _ _ ↦ trivial) trivial).trans ?_
    simp only [Set.mem_univ, true_and]
  model := by
    obtain ⟨M, hM⟩ := exists_model.{0}
    exact ⟨M, (exists_sentence.choose_spec.2 M.carrier TransitiveModel.trans
      (TransitiveModel.empty_mem _)).mpr hM⟩

end TopologyByExample.OpenProblems.Resolved.LeastUniverse
