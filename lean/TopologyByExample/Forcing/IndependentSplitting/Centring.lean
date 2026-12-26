/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IndependentSplitting.Cohen
public import TopologyByExample.Forcing.HechlerQSet.Separate
public import TopologyByExample.Forcing.TowerQSet.Poset
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.PowerCollapse.Sequences
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Centred relations on `ω₁`

A relation on `ω₁` is `σ`-centred if there are countably many sets which cover `ω₁` and which are
directed for the relation. The copies of the Laver-Prikry posets have this property, and an almost
disjoint family of `ℵ₁` sets of natural numbers shows that the poset of finite partial functions
from `ω₁` to `2` has it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.IndependentSplitting

open Forcing Forcing.TransitiveModel Forcing.Hechler CccPrecaliber
open TopologyByExample.Forcing (pair_apply)

variable {N : Set ZFSet.{u}} [TransitiveModel N] {F O R I W e : ZFSet.{u}}

/-- The sections of `W` at the members of the countable set `I` cover `O`, are nonempty, and are
directed for `R`. -/
structure IsCentring (N : Set ZFSet.{u}) [TransitiveModel N] (O R I W : ZFSet.{u}) : Prop where
  index_mem : I ∈ N
  mem : W ∈ N
  countable : IsCountableIn N I
  total : ∀ ξ ∈ O, ∃ a ∈ I, ZFSet.pair a ξ ∈ W
  nonempty : ∀ a ∈ I, ∃ ξ ∈ O, ZFSet.pair a ξ ∈ W
  directed : ∀ a ∈ I, ∀ ξ ∈ O, ∀ η ∈ O, ZFSet.pair a ξ ∈ W → ZFSet.pair a η ∈ W →
    ∃ ζ ∈ O, ZFSet.pair a ζ ∈ W ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R

namespace IsCentring

/-- A poset with a centring is `σ`-centred. -/
theorem isSigmaCentredIn (h : IsCentring N O R I W) {P : ForcingPoset N} (hP : P.P = O)
    (hR : P.le = R) : IsSigmaCentredIn N P := by
  subst hP hR
  have hO := P.P_mem
  have hQ := powersetIn_mem hO
  have hI := h.index_mem
  have hW := h.mem
  have hD : Definable2 N (fun a X ↦ ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair a ξ ∈ W) := by tvdef
  let 𝒞 := ZFSet.sep (fun X ↦ ∃ a ∈ I, ∀ ξ ∈ P.P, ξ ∈ X ↔ ZFSet.pair a ξ ∈ W) (powersetIn N P.P)
  have h𝒞 : 𝒞 ∈ N := sep_mem_of_definable (by tvdef [hD]) hQ
  refine ⟨𝒞, h𝒞, isCountableIn_of_injective h𝒞 hI h.countable hD
    (fun X hX ↦ (ZFSet.mem_sep.mp hX).2) (fun a _ X hX Y hY h1 h2 ↦ ?_), fun X hX ↦ ?_,
      fun ξ hξ ↦ ?_⟩
  · have hs {X : ZFSet.{u}} (hX : X ∈ 𝒞) := ((mem_powersetIn hO).mp (ZFSet.mem_sep.mp hX).1).2
    ext ξ
    exact ⟨fun h ↦ (h2 ξ (hs hX h)).mpr ((h1 ξ (hs hX h)).mp h),
      fun h ↦ (h1 ξ (hs hY h)).mpr ((h2 ξ (hs hY h)).mp h)⟩
  · obtain ⟨hX, a, ha, hXa⟩ := ZFSet.mem_sep.mp hX
    have hXs := ((mem_powersetIn hO).mp hX).2
    refine ⟨hXs, fun A _ hA hf ↦ ?_⟩
    suffices ∀ S : Set ZFSet.{u}, S.Finite → S ⊆ {x | x ∈ X} →
        ∃ q ∈ X, ∀ p ∈ S, ZFSet.pair q p ∈ P.le by
      obtain ⟨q, hq, h1⟩ := this _ (CohenSymmetry.finite_out hf) fun _ h ↦ hA h
      exact ⟨q, hXs hq, h1⟩
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty =>
      intro _
      obtain ⟨ξ, hξ, h1⟩ := h.nonempty a ha
      exact ⟨ξ, (hXa ξ hξ).mpr h1, fun p hp ↦ hp.elim⟩
    | @insert p S _ _ ih =>
      intro hs
      obtain ⟨q, hq, h1⟩ := ih fun x hx ↦ hs (.inr hx)
      have hp : p ∈ X := hs (.inl rfl)
      obtain ⟨r, hr, h2, h3, h4⟩ := h.directed a ha q (hXs hq) p (hXs hp)
        ((hXa q (hXs hq)).mp hq) ((hXa p (hXs hp)).mp hp)
      refine ⟨r, (hXa r hr).mpr h2, fun x hx ↦ ?_⟩
      rcases hx with rfl | hx
      · exact h4
      · exact P.le_trans h3 (h1 x hx)
  · obtain ⟨a, ha, h1⟩ := h.total ξ hξ
    refine ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair a ξ ∈ W) P.P, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hO).mpr ⟨?_, ZFSet.sep_subset⟩, a, ha, fun η hη ↦
        ZFSet.mem_sep.trans (and_iff_right hη)⟩, ZFSet.mem_sep.mpr ⟨hξ, h1⟩⟩
    have ha' := trans hI ha
    exact sep_mem_of_definable (by tvdef) hO

/-- The index set of a centring can be replaced by the natural numbers. -/
theorem exists_map (h : IsCentring N O R I W) (hO : O ∈ N) : ∃ c ∈ N,
    (∀ p ∈ O, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair n p ∈ c) ∧
      ∀ n ∈ (ZFSet.omega : ZFSet.{u}), ∀ p ∈ O, ∀ q ∈ O, ZFSet.pair n p ∈ c → ZFSet.pair n q ∈ c →
        ∃ r ∈ O, ZFSet.pair r p ∈ R ∧ ZFSet.pair r q ∈ R := by
  obtain ⟨f, hf, hff, hfi⟩ := h.countable
  have hI := h.index_mem
  have hW := h.mem
  refine ⟨ZFSet.pairSep (fun n p ↦ ∃ a ∈ I, ZFSet.pair a n ∈ f ∧ ZFSet.pair a p ∈ W) ZFSet.omega O,
    pairSep_mem (by tvdef) omega_mem hO, fun p hp ↦ ?_, fun n hn p hp q hq h1 h2 ↦ ?_⟩
  · obtain ⟨a, ha, h1⟩ := h.total p hp
    exact ⟨_, apply_mem_codomain hff ha, pair_mem_pairSep.mpr
      ⟨apply_mem_codomain hff ha, hp, a, ha, pair_apply hff ha, h1⟩⟩
  · obtain ⟨-, -, a, ha, h3, h4⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, b, hb, h5, h6⟩ := pair_mem_pairSep.mp h2
    obtain rfl := hfi a ha b hb n hn h3 h5
    obtain ⟨r, hr, -, h7⟩ := h.directed a ha p hp q hq h4 h6
    exact ⟨r, hr, h7⟩

end IsCentring

/-- Pairs with the same finite sequence form a directed set. -/
theorem isCentring_of_copy (h : Avoid.IsCopy F R O e) (hF : F ∈ N) (h0 : ∅ ∈ F)
    (hu : ∀ φ ∈ F, ∀ ψ ∈ F, φ ∪ ψ ∈ F) (hO : O ∈ N) (he : e ∈ N) :
    IsCentring N O R FS (ZFSet.pairSep (fun s ξ ↦ ∃ φ ∈ F, ZFSet.pair ξ (ZFSet.pair s φ) ∈ e) FS
      O) where
  index_mem := FS_mem
  mem := pairSep_mem (by tvdef) FS_mem hO
  countable := isCountableIn_finSeqs_omega
  total ξ hξ := by
    obtain ⟨s, hs, φ, hφ, h1⟩ := h.total ξ hξ
    exact ⟨s, hs, pair_mem_pairSep.mpr ⟨hs, hξ, φ, hφ, h1⟩⟩
  nonempty s hs := by
    obtain ⟨ξ, hξ, h1⟩ := h.surj s hs ∅ h0
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨hs, hξ, _, h0, h1⟩⟩
  directed s hs ξ hξ η hη h1 h2 := by
    obtain ⟨-, -, φ, hφ, h1⟩ := pair_mem_pairSep.mp h1
    obtain ⟨-, -, ψ, hψ, h2⟩ := pair_mem_pairSep.mp h2
    have hχ := hu φ hφ ψ hψ
    obtain ⟨ζ, hζ, h3⟩ := h.surj s hs _ hχ
    exact ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hs, hζ, _, hχ, h3⟩,
      (h.le_iff ζ hζ ξ hξ s hs s hs _ hχ φ hφ h3 h1).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h)),
      (h.le_iff ζ hζ η hη s hs s hs _ hχ ψ hψ h3 h2).mpr
        (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h))⟩

/-- The finite partial functions which are separated by a finite set of numbers. -/
@[expose] def Sep (N : Set ZFSet.{u}) [TransitiveModel N] (B A p : ZFSet.{u}) : Prop :=
  ∀ ξ ∈ aleph1In N, (ZFSet.pair ξ {∅} ∈ p → ∃ k ∈ A, ZFSet.pair ξ k ∈ B) ∧
    (ZFSet.pair ξ ∅ ∈ p → ∀ k ∈ A, ZFSet.pair ξ k ∉ B)

theorem exists_sep {x i B p : ZFSet.{u}} (h : Avoid.Codes N x i B) (hp : p ∈ cohen N) :
    ∃ A ∈ b3FinSubsetsIn N ZFSet.omega, Sep N B A p := by
  obtain ⟨hf, hs, hd⟩ := mem_cohen.mp hp
  have hT : {ξ : ZFSet.{u} | ZFSet.pair ξ {∅} ∈ p}.Finite :=
    (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ {∅}) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)
  have hZ : {ξ : ZFSet.{u} | ZFSet.pair ξ ∅ ∈ p}.Finite :=
    (hf.preimage (f := fun ξ ↦ ZFSet.pair ξ ∅) fun a _ b _ h ↦ (ZFSet.pair_inj.mp h).1)
  have key (ξ : ZFSet.{u}) (hξ : ZFSet.pair ξ {∅} ∈ p) : ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair ξ k ∈ B ∧ ∀ η, ZFSet.pair η ∅ ∈ p → ZFSet.pair η k ∉ B := by
    have hξO := (ZFSet.pair_mem_prod.mp (hs hξ)).1
    by_contra hno
    push Not at hno
    -- some `η` has infinitely many numbers in common with `ξ`
    suffices ∀ Z : Set ZFSet.{u}, Z.Finite → (∀ η ∈ Z, ZFSet.pair η ∅ ∈ p) →
        ¬ Often fun k ↦ ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B by
      refine this _ hZ (fun _ h ↦ h) ((h.often hξO).mono fun k hk h1 ↦ ⟨h1, ?_⟩)
      obtain ⟨η, h2, h3⟩ := hno k hk h1
      exact ⟨η, h2, h3⟩
    intro Z hZ
    induction Z, hZ using Set.Finite.induction_on with
    | empty =>
      intro _ ho
      obtain ⟨k, _, _, _, η, hη, _⟩ := ho _ ZFSet.omega_zero
      exact hη
    | @insert η Z _ _ ih =>
      intro hZp ho
      have hη := hZp η (.inl rfl)
      have : Often fun k ↦ (ZFSet.pair ξ k ∈ B ∧ ZFSet.pair η k ∈ B) ∨
          (ZFSet.pair ξ k ∈ B ∧ ∃ η ∈ Z, ZFSet.pair η k ∈ B) := ho.mono fun k _ ⟨h1, ζ, h2, h3⟩ ↦ by
        rcases h2 with rfl | h2
        exacts [.inl ⟨h1, h3⟩, .inr ⟨h1, ζ, h2, h3⟩]
      rcases Avoid.often_or this with h1 | h1
      · refine h.almost_disjoint hξO (ZFSet.pair_mem_prod.mp (hs hη)).1 (fun he ↦ ?_) h1
        exact hd η hη (he ▸ hξ)
      · exact ih (fun ζ hζ ↦ hZp ζ (.inr hζ)) h1
  choose! k hk h1 h2 using key
  obtain ⟨A, hA, hAk⟩ := exists_fin (M := N) omega_mem (hT.image k) (by
    rintro _ ⟨ξ, hξ, rfl⟩
    exact hk ξ hξ)
  refine ⟨A, hA, fun ξ _ ↦ ⟨fun h3 ↦ ⟨k ξ, (hAk _).mpr ⟨ξ, h3, rfl⟩, h1 ξ h3⟩, fun h3 j hj ↦ ?_⟩⟩
  obtain ⟨η, h4, rfl⟩ := (hAk _).mp hj
  exact h2 η h4 ξ h3

/-- The order of the finite partial functions, coded by countable ordinals, has a centring. -/
theorem isCentring_cohen {x i B c : ZFSet.{u}} (h : Avoid.Codes N x i B) (hc : c ∈ N)
    (ht : ∀ ξ ∈ aleph1In N, ∃ q ∈ cohen N, ZFSet.pair ξ q ∈ c)
    (hs : ∀ q ∈ cohen N, ∃ ξ ∈ aleph1In N, ZFSet.pair ξ q ∈ c)
    (hR : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N, ZFSet.pair ξ η ∈ R ↔ ∃ p ∈ cohen N, ∃ q ∈ cohen N,
      ZFSet.pair ξ p ∈ c ∧ ZFSet.pair η q ∈ c ∧ q ⊆ p) :
    ∃ I W, IsCentring N (aleph1In N) R I W := by
  have hB := h.B_mem
  have hO := aleph1In_mem (M := N)
  have hQ := cohen_mem (N := N)
  have h0 := empty_mem N
  have h1 := one_mem N
  have hw := omega_mem (M := N)
  have hD : Definable2 N (Sep N B) := by
    unfold Sep
    generalize aleph1In N = O, ({∅} : ZFSet.{u}) = o at *
    tvdef
  refine ⟨b3FinSubsetsIn N ZFSet.omega, ZFSet.pairSep (fun A ξ ↦ ∃ p ∈ cohen N,
    ZFSet.pair ξ p ∈ c ∧ Sep N B A p) (b3FinSubsetsIn N ZFSet.omega) (aleph1In N),
    b3FinSubsetsIn_mem hw, pairSep_mem ?_ (b3FinSubsetsIn_mem hw) hO,
    b3_hasInjectionIn_finSubsetsIn hw hw (isCardinalIn_alephNatIn 0) (fun _ h ↦ h)
      isCountableIn_omega, fun ξ hξ ↦ ?_, fun A hA ↦ ?_, fun A hA ξ hξ η hη h2 h3 ↦ ?_⟩
  · generalize cohen N = Q at *
    tvdef [hD]
  · obtain ⟨p, hp, h2⟩ := ht ξ hξ
    obtain ⟨A, hA, h3⟩ := exists_sep h hp
    exact ⟨A, hA, pair_mem_pairSep.mpr ⟨hA, hξ, p, hp, h2, h3⟩⟩
  · have hz : (∅ : ZFSet.{u}) ∈ cohen N := mem_cohen.mpr ⟨by simp, ZFSet.empty_subset _,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨ξ, hξ, h2⟩ := hs ∅ hz
    exact ⟨ξ, hξ, pair_mem_pairSep.mpr ⟨hA, hξ, _, hz, h2, fun η _ ↦
      ⟨fun h ↦ (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩⟩
  · obtain ⟨-, -, p, hp, h2, h4⟩ := pair_mem_pairSep.mp h2
    obtain ⟨-, -, q, hq, h3, h5⟩ := pair_mem_pairSep.mp h3
    have hpq : p ∪ q ∈ cohen N := by
      refine union_mem_cohen hp hq fun ζ j hj l hl h6 h7 ↦ ?_
      have hζ := (ZFSet.pair_mem_prod.mp ((mem_cohen.mp hp).2.1 h6)).1
      rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hl with rfl | rfl
      · rfl
      · obtain ⟨k, hk, h8⟩ := (h5 ζ hζ).1 h7
        exact ((h4 ζ hζ).2 h6 k hk h8).elim
      · obtain ⟨k, hk, h8⟩ := (h4 ζ hζ).1 h6
        exact ((h5 ζ hζ).2 h7 k hk h8).elim
      · rfl
    obtain ⟨ζ, hζ, h6⟩ := hs _ hpq
    refine ⟨ζ, hζ, pair_mem_pairSep.mpr ⟨hA, hζ, _, hpq, h6, fun θ hθ ↦
      ⟨fun h ↦ (ZFSet.mem_union.mp h).elim (h4 θ hθ).1 (h5 θ hθ).1,
        fun h ↦ (ZFSet.mem_union.mp h).elim (h4 θ hθ).2 (h5 θ hθ).2⟩⟩,
      (hR ζ hζ ξ hξ).mpr ⟨_, hpq, p, hp, h6, h2, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      (hR ζ hζ η hη).mpr ⟨_, hpq, q, hq, h6, h3, fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

end TopologyByExample.IndependentSplitting
