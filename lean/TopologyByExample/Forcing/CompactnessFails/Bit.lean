/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.QSetIteration.Hit
public import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.Examples.SigmaCentredModel7a
import all TopologyByExample.Forcing.Examples.SigmaCentredModel7a

/-!
# A stage which adds one bit

In the relation `bitRel` on `ω₁` the conditions `1` and `2` are incompatible, and all other
conditions are equivalent to the largest one. So forcing with it chooses one of `1` and `2`. The
relation belongs to the class used by the iterations of `TopologyByExample.Forcing.QSetIteration`
when the parameters are trivial, and it has a name which gives it at all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace CompactnessFails

/-- The condition is one of the two incompatible ones. -/
@[expose] def IsBit (ξ : ZFSet.{u}) : Prop := ξ = zfNat 1 ∨ ξ = zfNat 2

/-- The preorder on `W` in which `1` and `2` are minimal and all others are largest elements. -/
@[expose] noncomputable def bitRel (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ η ↦ η = zfNat 1 ∨ η = zfNat 2 → ξ = η) W W

/-- The definition of the preorder. -/
theorem mem_bitRel {W ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ bitRel W ↔ ξ ∈ W ∧ η ∈ W ∧ (IsBit η → ξ = η) := by
  rw [bitRel, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨a, ha, b, hb, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ha, hb, h⟩
  · exact fun ⟨h1, h2, h⟩ ↦ ⟨ξ, h1, η, h2, rfl, h⟩

/-- The colouring of the conditions. -/
private noncomputable def bitColour (W : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ n ↦ ((ξ = zfNat 1 ∨ ξ = zfNat 2) ∧ n = ξ) ∨
    (¬ (ξ = zfNat 1 ∨ ξ = zfNat 2) ∧ n = ∅)) W ZFSet.omega

private theorem mem_bitColour {W ξ n : ZFSet.{u}} (h : ZFSet.pair ξ n ∈ bitColour W) :
    (IsBit ξ ∧ n = ξ) ∨ (¬ IsBit ξ ∧ n = ∅) := by
  obtain ⟨a, -, b, -, he, h⟩ := ZFSet.mem_pairSep.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

private theorem not_isBit_empty : ¬ IsBit (∅ : ZFSet.{u}) := by
  have h (n : ℕ) : (∅ : ZFSet.{u}) ≠ zfNat (n + 1) := fun h ↦
    ZFSet.notMem_empty (zfNat n) (h ▸ by simp [zfNat])
  rintro (h' | h')
  exacts [h 0 h', h 1 h']

private theorem isBit_mem_omega {ξ : ZFSet.{u}} (h : IsBit ξ) : ξ ∈ ZFSet.omega.{u} := by
  rcases h with rfl | rfl <;> exact zfNat_mem_omega _

/-- Conditions of one colour have the same bits below them. -/
private theorem same_colour {W ξ η n : ZFSet.{u}} (h : ZFSet.pair ξ n ∈ bitColour W)
    (h' : ZFSet.pair η n ∈ bitColour W) : ξ = η ∨ (¬ IsBit ξ ∧ ¬ IsBit η) := by
  rcases mem_bitColour h with ⟨h1, rfl⟩ | ⟨h1, rfl⟩ <;>
    rcases mem_bitColour h' with ⟨h2, h3⟩ | ⟨h2, h3⟩
  · exact .inl h3
  · exact (not_isBit_empty (h3 ▸ h1)).elim
  · exact (not_isBit_empty (h3 ▸ h2)).elim
  · exact .inr ⟨h1, h2⟩

/-- Data with one parameter and one neighbourhood. -/
structure Trivial (d : EscapeData.{u}) : Prop where
  labels : d.Z = {∅}
  finite : d.F = {∅}

/-- For trivial parameters a linked relation has a countable colouring. -/
theorem Trivial.coloured {d : EscapeData.{u}} (h : Trivial d) {R c e : ZFSet.{u}}
    (hL : Linked d R c e) : Coloured d.W R c := by
  have h0 : ∅ ∈ d.Z := h.labels ▸ ZFSet.mem_singleton.mpr rfl
  have he (ξ : ZFSet.{u}) (hξ : ξ ∈ d.W) : ZFSet.pair ξ ∅ ∈ e := by
    obtain ⟨z, hz, -⟩ := hL.label.2 ξ hξ
    have hz' := (ZFSet.pair_mem_prod.mp (hL.label.1 hz)).2
    rw [h.labels, ZFSet.mem_singleton] at hz'
    exact hz' ▸ hz
  refine ⟨hL.colour, fun ζ hζ η hη hle n hn hηn ξ hξ hξn ↦ ?_⟩
  obtain ⟨O, hO, -, hc⟩ := hL.compat ζ hζ η hη hle n hn hηn ∅ h0 (he η hη)
  rw [h.finite, ZFSet.mem_singleton] at hO
  subst hO
  exact hc ξ hξ hξn ∅ h0 (he ξ hξ) fun _ h ↦ (ZFSet.notMem_empty _ h).elim

/-- The relation belongs to the class. -/
theorem Trivial.nice_bitRel {N : Set ZFSet.{u}} [TransitiveModel N] {d : EscapeData.{u}}
    (h : Trivial d) (hd : d.In N) (hW : ZFSet.omega ⊆ d.W)
    {Fn I : ZFSet.{u}} {s : Prop} : Nice d Fn I s N (bitRel d.W) := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 := trans hω (zfNat_mem_omega 1)
  have h2 := trans hω (zfNat_mem_omega 2)
  have h0W : ∅ ∈ d.W := hW (zfNat_mem_omega 0)
  have hbW {ξ : ZFSet.{u}} (h : IsBit ξ) : ξ ∈ d.W := hW (isBit_mem_omega h)
  have hb : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (ρ 0 = ρ 2 ∨ ρ 0 = ρ 3) ∧ ρ 1 = ρ 0 ∨
      ¬ (ρ 0 = ρ 2 ∨ ρ 0 = ρ 3) ∧ ρ 1 = ρ 4) :=
    (((PureDelta0.eq 0 2).or (PureDelta0.eq 0 3)).and (PureDelta0.eq 1 0)).or
      (((PureDelta0.eq 0 2).or (PureDelta0.eq 0 3)).not.and (PureDelta0.eq 1 4))
  have hc : bitColour d.W ∈ N := pairSep_mem ((hb.toDefinable2 (M := N)
    [zfNat 1, zfNat 2, ∅] (by simp [h1, h2, empty_mem])).of_iff fun _ _ ↦ Iff.rfl) hd.W hω
  have hcm {ξ n : ZFSet.{u}} (hξ : ξ ∈ d.W) (hn : n ∈ ZFSet.omega)
      (h : (IsBit ξ ∧ n = ξ) ∨ (¬ IsBit ξ ∧ n = ∅)) : ZFSet.pair ξ n ∈ bitColour d.W :=
    ZFSet.mem_pairSep.mpr ⟨ξ, hξ, n, hn, rfl, h⟩
  refine ⟨_, hc, ZFSet.prod d.W d.Z, prod_mem hd.W hd.Z, ⟨fun ξ hξ ↦ ?_, fun ξ hξ ↦ ?_,
    fun ξ hξ η hη ζ hζ h1 h2 ↦ ?_, fun A hA hanti ↦ ?_⟩, .inl ⟨⟨⟨fun z hz ↦ ?_, fun ξ hξ ↦ ?_⟩,
      ⟨fun _ h ↦ h, fun ξ hξ ↦ ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hξ, ?_⟩, fun z hz ↦ ?_⟩⟩,
      fun ζ hζ η hη hle n _ hηn z _ _ ↦ ⟨∅, ?_, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun ξ hξ hξn _ _ _ _ ↦ ⟨ζ, hζ, mem_bitRel.mpr ⟨hζ, hζ, fun _ ↦ rfl⟩, ?_⟩⟩⟩,
      fun n _ A _ hAn ↦ ?_⟩⟩
  · exact mem_bitRel.mpr ⟨hξ, hξ, fun _ ↦ rfl⟩
  · exact mem_bitRel.mpr ⟨hξ, h0W, fun h ↦ (not_isBit_empty h).elim⟩
  · have h1 := (mem_bitRel.mp h1).2.2
    have h2 := (mem_bitRel.mp h2).2.2
    exact mem_bitRel.mpr ⟨hξ, hζ, fun h ↦ by
      obtain rfl := h2 h
      exact h1 h⟩
  · by_cases hx : ∃ ξ ∈ A, ¬ IsBit ξ
    · obtain ⟨ξ, hξ, hξb⟩ := hx
      refine ⟨ξ, (hanti ξ hξ).1, fun η hη hξη ↦ (hanti ξ hξ).2 η hη ?_ ⟨η, (hanti η hη).1, ?_, ?_⟩⟩
      · rintro rfl
        exact ZFSet.mem_irrefl _ hξη
      · exact mem_bitRel.mpr ⟨(hanti η hη).1, (hanti ξ hξ).1, fun h ↦ (hξb h).elim⟩
      · exact mem_bitRel.mpr ⟨(hanti η hη).1, (hanti η hη).1, fun _ ↦ rfl⟩
    · push Not at hx
      refine ⟨zfNat 2, hbW (.inr rfl), fun ξ hξ h ↦ ?_⟩
      have h12 : zfNat.{u} 1 ∈ zfNat 2 := by simp [zfNat]
      rcases hx ξ hξ with rfl | rfl
      · exact ZFSet.mem_asymm h h12
      · exact ZFSet.mem_irrefl _ h
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · by_cases hb : IsBit ξ
    · refine ⟨ξ, hcm hξ (isBit_mem_omega hb) (.inl ⟨hb, rfl⟩), fun n hn ↦ ?_⟩
      rcases mem_bitColour hn with h | h
      exacts [h.2, (h.1 hb).elim]
    · refine ⟨∅, hcm hξ (zfNat_mem_omega 0) (.inr ⟨hb, rfl⟩), fun n hn ↦ ?_⟩
      rcases mem_bitColour hn with h | h
      exacts [(hb h.1).elim, h.2]
  · exact h.labels ▸ ZFSet.mem_singleton.mpr rfl
  · have hz := (ZFSet.pair_mem_prod.mp hz).2
    rwa [h.labels, ZFSet.mem_singleton] at hz
  · exact h.finite ▸ ZFSet.mem_singleton.mpr rfl
  · rcases same_colour hηn hξn with rfl | ⟨-, hξb⟩
    · exact hle
    · exact mem_bitRel.mpr ⟨hζ, hξ, fun h ↦ (hξb h).elim⟩
  · by_cases hx : ∃ ξ ∈ A, IsBit ξ
    · obtain ⟨ξ, hξ, hb⟩ := hx
      refine ⟨ξ, hbW hb, fun η hη ↦ ?_⟩
      rcases same_colour (hAn ξ hξ) (hAn η hη) with rfl | h
      · exact mem_bitRel.mpr ⟨hbW hb, hbW hb, fun _ ↦ rfl⟩
      · exact (h.1 hb).elim
    · push Not at hx
      refine ⟨∅, h0W, fun η hη ↦ mem_bitRel.mpr ⟨h0W, ?_, fun h ↦ (hx η hη h).elim⟩⟩
      obtain ⟨a, ha, b, -, he, -⟩ := ZFSet.mem_pairSep.mp (hAn η hη)
      exact (ZFSet.pair_inj.mp he).1 ▸ ha

/-- A ground-model relation on `ω₁` has a name which gives it at all stages. -/
theorem exists_constant_name {M : Set ZFSet.{u}} [TransitiveModel M] {R : ZFSet.{u}} (hR : R ∈ M)
    (hRs : R ⊆ ZFSet.prod (aleph1In M) (aleph1In M)) :
    ∃ F ∈ fsNicePreorders M, ∀ g : ZFSet.{u}, ∅ ∈ g → fsEvalRel M F g = R := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have hP2 : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hD := cntSubsetsIn_mem hP2
  have h0 := empty_mem M
  let Q (z A : ZFSet.{u}) : Prop := (z ∈ R ∧ A = {∅}) ∨ (z ∉ R ∧ A = ∅)
  have hQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ (ρ 0 ∈ ρ 2 ∧ ρ 1 = ρ 3) ∨
      (ρ 0 ∉ ρ 2 ∧ ρ 1 = ρ 4)) :=
    ((PureDelta0.mem 0 2).and (PureDelta0.eq 1 3)).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.eq 1 4))
  have hF : ZFSet.pairSep Q (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M (fsDomain M (aleph2In M))) ∈ M :=
    pairSep_mem ((hQ.toDefinable2 (M := M) [R, {∅}, ∅]
      (by simp [hR, h0, singleton_mem h0])).of_iff fun _ _ ↦ Iff.rfl) h1 hD
  have hm {z A : ZFSet.{u}} : ZFSet.pair z A ∈ ZFSet.pairSep Q
      (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (fsDomain M (aleph2In M))) ↔
      (z ∈ ZFSet.prod (aleph1In M) (aleph1In M) ∧ A ∈ cntSubsetsIn M (fsDomain M (aleph2In M))) ∧
        Q z A := by
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨a, ha, b, hb, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨⟨ha, hb⟩, h⟩
    · exact fun ⟨h, h'⟩ ↦ ⟨z, h.1, A, h.2, rfl, h'⟩
  have hs1 : ({∅} : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn hP2).mpr ⟨singleton_mem h0, fun x h ↦ by
      rw [ZFSet.mem_singleton.mp h]
      exact empty_mem_fsDomain aleph2In_mem, isCountableIn_singleton h0⟩
  have hs0 : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn hP2).mpr ⟨h0, ZFSet.empty_subset _, isCountableIn_empty⟩
  have hf : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M (fsDomain M (aleph2In M))) (ZFSet.pairSep Q
      (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (fsDomain M (aleph2In M)))) := by
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · by_cases h : z ∈ R
      · exact ⟨{∅}, hm.mpr ⟨⟨hz, hs1⟩, .inl ⟨h, rfl⟩⟩, fun A hA ↦
          ((hm.mp hA).2.resolve_right fun h' ↦ h'.1 h).2⟩
      · exact ⟨∅, hm.mpr ⟨⟨hz, hs0⟩, .inr ⟨h, rfl⟩⟩, fun A hA ↦
          ((hm.mp hA).2.resolve_left fun h' ↦ h h'.1).2⟩
  refine ⟨_, (mem_funsIn h1 hD).mpr ⟨hF, hf⟩, fun g hg ↦ ?_⟩
  have hff := isFunction_of_isFunc hf
  ext z
  rw [fsEvalRel, ZFSet.mem_sep]
  constructor
  · rintro ⟨hz, t, ht, -⟩
    have h := (hm.mp (pair_apply_mem hff (dom_eq_of_isFunc hf ▸ hz))).2
    rcases h with h | h
    · exact h.1
    · rw [h.2] at ht
      exact (ZFSet.notMem_empty _ ht).elim
  · intro hz
    refine ⟨hRs hz, ∅, ?_, hg⟩
    rw [apply_eq_of_mem hff (hm.mpr ⟨⟨hRs hz, hs1⟩, .inl ⟨hz, rfl⟩⟩)]
    exact ZFSet.mem_singleton.mpr rfl

end CompactnessFails

end TopologyByExample.Forcing
