/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Sequence
public import TopologyByExample.Forcing.PartitionForcing.Slalom
import TopologyByExample.Forcing.CreatureQSet.Fusion
import TopologyByExample.Forcing.CreatureQSet.Thin
import TopologyByExample.Forcing.RandomGuess.Stages
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Enumerations of the sequences of a submodel

All sequences of conditions in a countable elementary submodel are parts of a single sequence in
the model. This sequence, and enumerations of the tables and of the countable ordinals in the
submodel, belong to a larger countable elementary submodel.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N s : ZFSet.{u}} {l : ℕ → ℕ} {n e : ℕ}

/-- Tables of names, with bounded quantifiers. -/
theorem table_iff {Q : ForcingPoset V} {C W G : ZFSet.{u}} : Table Q grid C W G ↔
    (∀ z ∈ G, z ∈ ZFSet.prod Q.P (ZFSet.prod grid C)) ∧
    (∀ p ∈ Q.P, ∀ q ∈ Q.P, ∀ y ∈ ZFSet.prod grid C, ZFSet.pair q p ∈ Q.le → ZFSet.pair p y ∈ G →
      ZFSet.pair q y ∈ G) ∧
    (∀ p ∈ Q.P, ∀ x ∈ grid, ∀ a ∈ C, ∀ b ∈ C, ZFSet.pair p (ZFSet.pair x a) ∈ G →
      ZFSet.pair p (ZFSet.pair x b) ∈ G → a = b) ∧
    (∀ p ∈ Q.P, ∀ y ∈ ZFSet.prod grid C, ZFSet.pair p y ∈ G → y ∈ W) ∧
    ∀ p ∈ Q.P, ∀ x ∈ grid, ∃ q ∈ Q.P, ∃ a ∈ C, ZFSet.pair q p ∈ Q.le ∧
      ZFSet.pair q (ZFSet.pair x a) ∈ G := by
  constructor
  · intro h
    refine ⟨fun z hz ↦ h.sub hz, fun p _ q _ y _ h1 h2 ↦ h.down h1 h2, fun p _ x _ a _ b _ ↦
      h.unique, fun p _ y hy hp ↦ ?_, fun p hp x hx ↦ ?_⟩
    · obtain ⟨x, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hy
      exact h.small hp
    · obtain ⟨q, a, h1, h2⟩ := h.dense p hp x hx
      exact ⟨q, h1.mem_left, a, (h.mem h2).2.2, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, h5⟩
    have hm {p y : ZFSet.{u}} (h : ZFSet.pair p y ∈ G) := ZFSet.pair_mem_prod.mp (h1 _ h)
    refine ⟨fun z hz ↦ h1 z hz, fun {p q y} hq hp ↦ h2 p (hm hp).1 q hq.mem_left y (hm hp).2 hq hp,
      fun {p x a b} ha hb ↦ ?_, fun {p x a} hp ↦ h4 p (hm hp).1 _ (hm hp).2 hp, fun p hp x hx ↦ ?_⟩
    · obtain ⟨hx, ha'⟩ := ZFSet.pair_mem_prod.mp (hm ha).2
      exact h3 p (hm ha).1 x hx a ha' b (ZFSet.pair_mem_prod.mp (hm hb).2).2 ha hb
    · obtain ⟨q, -, a, -, h6, h7⟩ := h5 p hp x hx
      exact ⟨q, a, h6, h7⟩

/-- **The set of all tables in a set belongs to the model.** -/
theorem exists_tables {Q : ForcingPoset V} (hl : rates.{u} l ∈ V) (hN : N ∈ V) :
    ∃ 𝒯 ∈ V, ∀ G, G ∈ 𝒯 ↔ G ∈ N ∧ ∃ e, IsTable l e Q G := by
  have hC : codeSet.{u} ∈ V := codeSet_mem
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hg : grid.{u} ∈ V := prod_mem hω hω
  have hgC := prod_mem hg hC
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hPg := prod_mem hP hgC
  have hWs : wides V codeSet (rates.{u} l) ∈ V := wides_mem hC hl
  refine ⟨ZFSet.sep (fun G ↦ ∃ W ∈ wides V codeSet (rates.{u} l), Table Q grid codeSet W G) N, ?_,
    fun G ↦ ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)⟩
  · simp only [table_iff]
    exact sep_mem_of_definable (by zfdef) hN
  · constructor
    · rintro ⟨W, hW, hG⟩
      obtain ⟨ρ, hρ, rfl⟩ := (mem_wides hC hl).mp hW
      obtain ⟨e, rfl⟩ := mem_rates.mp hρ
      exact ⟨e, hG⟩
    · rintro ⟨e, he⟩
      exact ⟨_, (mem_wides hC hl).mpr ⟨_, mem_rates.mpr ⟨e, rfl⟩, rfl⟩, he⟩

/-- Nonempty countable sets are enumerated in the model. -/
theorem exists_enum {X x₀ : ZFSet.{u}} (hX : X ∈ V) (hc : IsCountableIn V X) (hx : x₀ ∈ X) :
    ∃ e ∈ V, ∃ E : ℕ → ZFSet.{u}, (∀ i, E i ∈ X) ∧ (∀ (i : ℕ) y, ZFSet.pair (zfNat i) y ∈ e ↔
      y = E i) ∧ ∀ x ∈ X, ∀ m, ∃ i ≥ m, E i = x := by
  obtain ⟨ν, hν, hf, hr⟩ := exists_repeating hX hc hx
  have hfn := isFunction_of_isFunc hf
  have h1 (i : ℕ) : ZFSet.pair (zfNat i) (apply ν (zfNat i)) ∈ ν :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega i)
  refine ⟨ν, hν, fun i ↦ apply ν (zfNat i), fun i ↦ apply_mem_codomain hf (zfNat_mem_omega i),
    fun i y ↦ ⟨fun hy ↦ (apply_eq_of_mem hfn hy).symm, fun hy ↦ hy ▸ h1 i⟩, fun x hx m ↦ ?_⟩
  obtain ⟨i, hi, h2⟩ := hr x hx m
  exact ⟨i, hi, apply_eq_of_mem hfn h2⟩

/-- The sequence `S', F', ℓ'` is the part with index `k` of the sequence `S, F, ℓ`. -/
def IsPart (ℓ : ℕ → ℕ) (S F : ℕ → ZFSet.{u}) (k : ℕ) (ℓ' : ℕ → ℕ) (S' F' : ℕ → ZFSet.{u}) : Prop :=
  ∀ L, ℓ (Nat.pair k L) = ℓ' L ∧ S (Nat.pair k L) = S' L ∧ F (Nat.pair k L) = F' L

namespace Setting

variable (h : Setting D V T Y H θ N l)

include h

/-- **All sequences of the submodel are parts of a sequence in the model.** The second component
of the index of a part is arbitrary, and each sequence occurs infinitely often. -/
theorem exists_all_seqs (hs : s ∈ N) (hsf : (PointKept.env D V T Y H).Fun s)
    (hst : ∀ L : ℕ, ∃ y, ZFSet.pair (zfNat L) y ∈ s) :
    ∃ f ∈ V, ∃ (ℓ : ℕ → ℕ) (S F : ℕ → ZFSet.{u}), IsSeq (D.conds V T Y) H H f ℓ S F ∧
      (∀ k, ∃ s ∈ N, ∃ ℓ' S' F', IsSeq (D.conds V T Y) H H s ℓ' S' F' ∧
        IsPart ℓ S F k ℓ' S' F') ∧
      ∀ s ∈ N, (PointKept.env D V T Y H).Fun s → ∀ ℓ' S' F', IsSeq (D.conds V T Y) H H s ℓ' S' F' →
        ∀ m c : ℕ, ∃ k ≥ m, k.unpair.2 = c ∧ IsPart ℓ S F k ℓ' S' F' := by
  have hNV : N ∈ V := h.model.model.elem.1
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := h.env_mem.entry
  have hp := prod_mem hω hE
  have hpp := prod_mem hω hp
  have hCV := h.env_mem.C
  have hHV := h.env_mem.H
  dsimp only [PointKept.env] at hE hp hpp hCV hHV
  let 𝒮 := ZFSet.sep (fun s ↦ (PointKept.env D V T Y H).Fun s ∧ ∀ L ∈ ZFSet.omega.{u},
    ∃ y ∈ ZFSet.prod ZFSet.omega (ZFSet.prod (D.conds V T Y) H), ZFSet.pair L y ∈ s) N
  have h𝒮 : 𝒮 ∈ V := by
    refine sep_mem_of_definable ?_ hNV
    unfold Env.Fun
    dsimp only [PointKept.env]
    zfdef
  have hmem {s : ZFSet.{u}} (hs : s ∈ N) (hsf : (PointKept.env D V T Y H).Fun s)
      (hst : ∀ L : ℕ, ∃ y, ZFSet.pair (zfNat L) y ∈ s) : s ∈ 𝒮 :=
    ZFSet.mem_sep.mpr ⟨hs, hsf, fun L hL ↦ by
      obtain ⟨L, rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨y, hy⟩ := hst L
      exact ⟨y, (ZFSet.pair_mem_prod.mp (hsf.1 _ hy)).2, hy⟩⟩
  obtain ⟨ν, hν, E, hE1, hE2, hE3⟩ := exists_enum h𝒮 (isCountableIn_of_subset h𝒮 hNV
    ZFSet.sep_subset h.model.model.elem.2.1) (hmem hs hsf hst)
  have hEs (k : ℕ) := (ZFSet.mem_sep.mp (hE1 k)).2.1
  have hEt (k L : ℕ) : ∃ y, ZFSet.pair (zfNat L) y ∈ E k := by
    obtain ⟨y, -, hy⟩ := (ZFSet.mem_sep.mp (hE1 k)).2.2 _ (zfNat_mem_omega L)
    exact ⟨y, hy⟩
  obtain ⟨π, hπ, hpi⟩ := exists_pairing (V := V)
  let f := ZFSet.pairSep (fun i y ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ L ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair k L) i ∈ π ∧ ∃ a ∈ ZFSet.omega.{u}, ∃ c ∈ ZFSet.omega.{u},
      ZFSet.pair (ZFSet.pair a c) k ∈ π ∧ ∃ s ∈ 𝒮, ZFSet.pair a s ∈ ν ∧ ZFSet.pair L y ∈ s)
    ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod (D.conds V T Y) H))
  have hf : f ∈ V := pairSep_mem (by zfdef) hω hp
  have hfi (k L : ℕ) (y : ZFSet.{u}) : ZFSet.pair (zfNat (Nat.pair k L)) y ∈ f ↔
      ZFSet.pair (zfNat L) y ∈ E k.unpair.1 := by
    constructor
    · intro h1
      obtain ⟨_, -, _, -, he, k', hk, L', hL, h2, a, ha, c, hc, h3, s, -, h4, h5⟩ :=
        ZFSet.mem_pairSep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨k', rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨L', rfl⟩ := mem_omega_iff.mp hL
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp ((hpi _ _ _).mp h2)
      rw [(hpi _ _ _).mp h3, Nat.unpair_pair]
      exact (hE2 _ _).mp h4 ▸ h5
    · intro h1
      refine ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega _, y, (ZFSet.pair_mem_prod.mp
        ((hEs _).1 _ h1)).2, rfl, _, zfNat_mem_omega k, _, zfNat_mem_omega L, (hpi _ _ _).mpr rfl,
        _, zfNat_mem_omega k.unpair.1, _, zfNat_mem_omega k.unpair.2, (hpi _ _ _).mpr
          (Nat.pair_unpair k).symm, _, hE1 _, (hE2 _ _).mpr rfl, h1⟩
  have hff : (PointKept.env D V T Y H).Fun f := by
    refine ⟨fun q hq ↦ ?_, fun i hi y _ y' _ hy hy' ↦ ?_⟩
    · obtain ⟨i, hi, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩
    · obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
      rw [← Nat.pair_unpair i, hfi] at hy hy'
      exact (hEs _).2 _ (zfNat_mem_omega _) _ (ZFSet.pair_mem_prod.mp ((hEs _).1 _ hy)).2 _
        (ZFSet.pair_mem_prod.mp ((hEs _).1 _ hy')).2 hy hy'
  obtain ⟨ℓ, S, F, hseq⟩ := h.exists_isSeq hff fun i ↦ by
    obtain ⟨y, hy⟩ := hEt i.unpair.1.unpair.1 i.unpair.2
    exact ⟨y, by rw [← Nat.pair_unpair i, hfi]; exact hy⟩
  have hpart {k : ℕ} {ℓ' : ℕ → ℕ} {S' F' : ℕ → ZFSet.{u}}
      (h1 : IsSeq (D.conds V T Y) H H (E k.unpair.1) ℓ' S' F') : IsPart ℓ S F k ℓ' S' F' := by
    intro L
    have h2 := h1.unique L _ ((hfi k L _).mp (hseq.mem (Nat.pair k L)))
    obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp h2
    exact ⟨zfNat_injective h3, ZFSet.pair_inj.mp h4⟩
  refine ⟨f, hf, ℓ, S, F, hseq, fun k ↦ ?_, fun s hs hsf ℓ' S' F' h1 m c ↦ ?_⟩
  · obtain ⟨ℓ', S', F', h1⟩ := h.exists_isSeq (hEs k.unpair.1) (hEt _)
    exact ⟨_, (ZFSet.mem_sep.mp (hE1 _)).1, ℓ', S', F', h1, hpart h1⟩
  · obtain ⟨a, ha, h2⟩ := hE3 s (hmem hs hsf fun L ↦ ⟨_, h1.mem L⟩) m
    refine ⟨Nat.pair a c, ha.trans (Nat.left_le_pair a c), by rw [Nat.unpair_pair], hpart ?_⟩
    rwa [Nat.unpair_pair, h2]

/-- **There is a larger submodel which contains given sets.** -/
theorem exists_larger {xs : List ZFSet.{u}} (hxs : ∀ x ∈ xs, x ∈ V) :
    ∃ θ' N', Setting D V T Y H θ' N' l ∧ ∀ x ∈ xs, x ∈ N' := by
  have hlV : natSet.{u} {n | ∃ p : ℕ × ℕ, encode p = n ∧ l p.1 = p.2} ∈ V := by
    have h𝒩 := h.model.arithClosed
    obtain ⟨F, hF, hFl⟩ : ∃ F : ℕ × ℕ → Prop, Ar (reals N) F ∧ ∀ m v, l m = v ↔ F (m, v) :=
      ⟨_, h.ar, fun _ _ ↦ Iff.rfl⟩
    have : Ar (reals N) fun n : ℕ ↦ ∃ p : ℕ × ℕ, encode p = n ∧ l p.1 = p.2 := by
      simp only [hFl]
      arith h𝒩 [hF]
    unfold Ar at this
    have : {n : ℕ | ∃ p : ℕ × ℕ, encode p = n ∧ l p.1 = p.2} ∈ reals N := by simpa using this
    exact h.model.model.trans this
  have hE := h.env_mem
  obtain ⟨θ', N', hm, hN'⟩ := exists_model (V := V) (xs := [primSet, D.conds V T Y, H, D.full, D.β,
    D.E, aleph1In M, T, Y, ZFSet.omega, ∅, lengths, extensions, codeSet, grid,
    ZFSet.prod (aleph1In M) ZFSet.omega, ZFSet.prod (D.conds V T Y) H, D.x,
    natSet.{u} {n | ∃ p : ℕ × ℕ, encode p = n ∧ l p.1 = p.2}] ++ xs) (by
      simp only [List.cons_append, List.nil_append, List.forall_mem_cons]
      exact ⟨primSet_mem, hE.C, hE.H, hE.full, hE.β, hE.E, hE.Ω, hE.T, hE.Y, hE.omega, hE.empty,
        hE.lengths, hE.extensions, hE.code, hE.grid, hE.index, hE.entry,
        h.model.model.trans h.x_mem, hlV, hxs⟩)
  simp only [List.cons_append, List.nil_append, List.forall_mem_cons] at hN'
  obtain ⟨h0, h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12, h13, h14, h15, h16, h17, h18, h19⟩
    := hN'
  have hN : ArithModel V θ' N' := ⟨hm, h0⟩
  refine ⟨θ', N', ⟨h.sub, h.T_mem, h.Y_mem, hN, h.valid, h.large, ⟨h1, h2, h3, h4, h5, h6, h7, h8,
    h9, h10, h11, h12, h13, h14, h15, h16⟩, h17, ?_, h.labels, h.thins, h.narrow⟩, h19⟩
  refine ((MeasuredQSet.ar_mem (𝒩 := reals N') h18).comp hN.arithClosed Primrec.encode).of_iff
    fun p ↦ ?_
  constructor
  · rintro ⟨p', hp, h20⟩
    exact encode_injective hp ▸ h20
  · exact fun h20 ↦ ⟨p, rfl, h20⟩

end Setting

end TopologyByExample.Forcing.PointKept
