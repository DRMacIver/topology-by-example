/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Join
public import TopologyByExample.Forcing.PartitionTight.Uniform
import TopologyByExample.Forcing.ProperModels.TraceReflect
import TopologyByExample.Forcing.Internal.Naturals

/-!
# Positivity of tables by bounded formulas

We code arithmetical relations between nodes and the relation of being a good extension by sets of
pairs. These sets belong to all elementary submodels which contain suitable parameters. In terms of
these sets the positivity of a table is given by a bounded formula.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel PPointLimit CreatureQSet Encodable ProperIteration PartitionForcing

variable {C Ω P R le T S p r b : ZFSet.{u}} {w₀ w u : Node} {E : Node → Node → Prop}

/-- The set of pairs of codes of nodes in the relation `E`. -/
def nodeRel (E : Node → Node → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ a b, z = ZFSet.pair (nd a) (nd b) ∧ E a b)
    (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The pairs of codes in the set. -/
@[simp] theorem mem_nodeRel : ZFSet.pair (nd w) (nd u) ∈ nodeRel.{u} E ↔ E w u := by
  rw [nodeRel, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_iff_right ⟨nd_mem_omega w, nd_mem_omega u⟩]
  refine ⟨?_, fun h ↦ ⟨w, u, rfl, h⟩⟩
  rintro ⟨a, b, he, h⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
  rwa [nd_injective h1, nd_injective h2]

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- Arithmetical relations between nodes belong to the submodel. -/
theorem ArithModel.nodeRel_mem (h : ArithModel V θ N)
    (hE : Ar (reals N) (fun p : Node × Node ↦ E p.1 p.2)) : nodeRel E ∈ N := by
  have hne := h.nonempty
  have hω := h.omega
  obtain ⟨F, hF, hFd⟩ := h.exists_rel (E := fun a b _ _ _ ↦ E a b)
    (hE.comp h.arithClosed (f := fun p : Node5 ↦ (p.1, p.2.1))
      (Primrec.pair .fst (Primrec.fst.comp .snd)))
  have := sep_mem_model h.model (prod_mem_submodel h.model hω hω)
    (R := fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u}, z = ZFSet.pair a b ∧ F a b b b b)
    (by bdef hne [hFd _ _ _ _ _ (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0) (.var hne 0)])
  convert this using 1
  unfold nodeRel
  congr 1
  funext z
  simp only [exists_node, hF]

/-- Arithmetical relations between nodes belong to the model. -/
theorem nodeRel_mem (hE : Ar (reals V) (fun p : Node × Node ↦ E p.1 p.2)) :
    nodeRel E ∈ V := by
  have hf (f : Node × Node → Node) (hf : Primrec f) : ∃ c : ℕ, ∀ (q : Node × Node) (w : Node),
      ZFSet.pair (zfNat c) (ZFSet.pair (zfNat (encode q)) (nd w)) ∈ primSet.{u} ↔ w = f q := by
    obtain ⟨c, hc⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.encode.comp (hf.comp
      (Primrec.option_getD.comp (Primrec.decode (α := Node × Node)) (Primrec.const ([], []))))))
    refine ⟨c, fun q w ↦ ?_⟩
    rw [nd, hc, encodek, Option.getD_some, encode_inj]
  obtain ⟨c₁, h1⟩ := hf Prod.fst .fst
  obtain ⟨c₂, h2⟩ := hf Prod.snd .snd
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hp : primSet.{u} ∈ V := primSet_mem
  have hc₁ : zfNat.{u} c₁ ∈ V := nat_mem _
  have hc₂ : zfNat.{u} c₂ ∈ V := nat_mem _
  have hA : natSet _ ∈ V := hE
  have h3 := pairSep_mem (P := fun a b ↦ ∃ q ∈ ZFSet.omega.{u}, q ∈ natSet {n | ∃ p : Node × Node,
      decode n = some p ∧ E p.1 p.2} ∧ ZFSet.pair (zfNat c₁) (ZFSet.pair q a) ∈ primSet ∧
      ZFSet.pair (zfNat c₂) (ZFSet.pair q b) ∈ primSet) (by zfdef) hω hω
  convert h3 using 1
  ext z
  rw [nodeRel, ZFSet.mem_sep, ZFSet.mem_pairSep]
  have key (a b : Node) : (∃ q ∈ ZFSet.omega.{u}, q ∈ natSet {n | ∃ p : Node × Node,
      decode n = some p ∧ E p.1 p.2} ∧ ZFSet.pair (zfNat c₁) (ZFSet.pair q (nd a)) ∈ primSet ∧
      ZFSet.pair (zfNat c₂) (ZFSet.pair q (nd b)) ∈ primSet) ↔ E a b := by
    rw [exists_mem_omega]
    constructor
    · rintro ⟨n, hn, e1, e2⟩
      obtain ⟨p, hp, hE⟩ := zfNat_mem_natSet.mp hn
      obtain rfl : encode p = n := by
        have := Denumerable.decode_eq_ofNat (Node × Node) n
        rw [show (decode n : Option (Node × Node)) = some p from hp] at this
        rw [Option.some.inj this]
        exact Denumerable.encode_ofNat n
      rw [h1] at e1
      rw [h2] at e2
      subst e1 e2
      exact hE
    · exact fun hE ↦ ⟨encode (a, b), zfNat_mem_natSet.mpr ⟨_, encodek _, hE⟩,
        (h1 _ _).mpr rfl, (h2 _ _).mpr rfl⟩
  constructor
  · rintro ⟨-, a, b, rfl, h⟩
    exact ⟨_, nd_mem_omega a, _, nd_mem_omega b, rfl, (key a b).mpr h⟩
  · rintro ⟨a, ha, b, hb, rfl, h⟩
    obtain ⟨a, rfl⟩ : ∃ w, a = nd w := exists_node.mp ⟨a, ha, rfl⟩
    obtain ⟨b, rfl⟩ : ∃ w, b = nd w := exists_node.mp ⟨b, hb, rfl⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, a, b, rfl, (key a b).mp h⟩

/-! ### Good extensions -/

/-- The set of all `((b, m), (w, u))` such that `u` extends `w` by one label which is good for the
requirement given by `b` and `m`. -/
def stepSet (C Ω : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ b m w x, z = ZFSet.pair (ZFSet.pair b (zfNat m))
    (ZFSet.pair (nd w) (nd (w ++ [x]))) ∧ Good C b m x)
    (ZFSet.prod (ZFSet.prod Ω ZFSet.omega) (ZFSet.prod ZFSet.omega ZFSet.omega))

/-- The members of the set of good extensions. -/
theorem mem_stepSet {m : ℕ} : ZFSet.pair (ZFSet.pair b (zfNat m)) (ZFSet.pair (nd w) (nd u)) ∈
    stepSet C Ω ↔ b ∈ Ω ∧ ∃ x, Good C b m x ∧ u = w ++ [x] := by
  simp only [stepSet, ZFSet.mem_sep, ZFSet.pair_mem_prod, zfNat_mem_omega, nd_mem_omega, and_true]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨b', m', w', x, he, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
    obtain ⟨hb, hm⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hw, hu⟩ := ZFSet.pair_inj.mp h2
    rw [hb, zfNat_injective hm, nd_injective hw]
    exact ⟨x, h, nd_injective hu⟩
  · rintro ⟨x, h, rfl⟩
    exact ⟨b, m, w, x, rfl, h⟩

/-- The set of good extensions belongs to the submodel. -/
theorem ArithModel.stepSet_mem (h : ArithModel V θ N) (hC : C ∈ N) (hΩ : Ω ∈ N) :
    stepSet C Ω ∈ N := by
  have hne := h.nonempty
  have hω := h.omega
  have h𝒩 := h.arithClosed
  have hZ := prod_mem_submodel h.model hΩ hω
  have hW := prod_mem_submodel h.model hω hω
  obtain ⟨F, hF, hFd⟩ := h.exists_rel (E := fun m w u _ _ ↦ ∃ x, mark x = encode m ∧ u = w ++ [x])
    (by arith h𝒩 [primrec_mark])
  obtain ⟨K, hK, hKd⟩ := h.exists_rel (E := fun u s _ _ _ ↦ ∃ (w : Node) (x : ℕ), u = w ++ [x] ∧
    encode s ∈ strs x) (by arith h𝒩 [primrec_strs])
  have := sep_mem_model h.model (prod_mem_submodel h.model hZ hW) (R := fun z ↦
    ∃ z₁ ∈ ZFSet.prod Ω ZFSet.omega, ∃ z₂ ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
      z = ZFSet.pair z₁ z₂ ∧ ∃ b ∈ Ω, ∃ m ∈ ZFSet.omega.{u}, z₁ = ZFSet.pair b m ∧
        ∃ w ∈ ZFSet.omega.{u}, ∃ u ∈ ZFSet.omega.{u}, z₂ = ZFSet.pair w u ∧ F m w u u u ∧
          ∀ s ∈ ZFSet.omega.{u}, K u s s s s → ¬ ZFSet.pair b s ∈ C)
    (by bdef hne [hFd _ _ _ _ _ (.var hne 2) (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0),
          hKd _ _ _ _ _ (.var hne 1) (.var hne 0) (.var hne 0) (.var hne 0) (.var hne 0)])
  convert this using 1
  ext z
  rw [stepSet, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  simp only [exists_node, forall_node, hF, hK]
  constructor
  · rintro ⟨b, m, w, x, rfl, hg⟩
    obtain ⟨m, rfl⟩ := exists_encode m
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp hz
    refine ⟨_, h1, _, h2, rfl, b, (ZFSet.pair_mem_prod.mp h1).1, m, rfl, w, _, rfl,
      ⟨x, hg.1, rfl⟩, ?_⟩
    rintro s ⟨w', x', he, hs⟩
    obtain ⟨-, he⟩ := List.append_inj' he rfl
    obtain rfl : x = x' := by simpa using he
    exact hg.2 _ hs
  · rintro ⟨_, -, _, -, rfl, b, -, m, rfl, w, _, rfl, ⟨x, hx, rfl⟩, h⟩
    refine ⟨b, encode m, w, x, rfl, hx, fun s hs ↦ ?_⟩
    obtain ⟨s, rfl⟩ := exists_encode s
    exact h s ⟨w, x, rfl, hs⟩

/-! ### Positive tables -/

/-- The formula for positivity. The parameters `s`, `e`, `i` and `Z` stand for the set of good
extensions, the extensions by one label, the initial segments and the requirements. -/
def PosF (s e i Z R le T p w₀ : ZFSet.{u}) : Prop :=
  (∀ r ∈ R, ∀ r' ∈ R, ∀ w ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le → ZFSet.pair r' r ∈ le →
    ZFSet.pair r w ∈ T → ZFSet.pair r' w ∈ T) ∧
  (∀ r ∈ R, ∀ w ∈ ZFSet.omega.{u}, ∀ u ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le →
    ZFSet.pair w₀ w ∈ i → ZFSet.pair w u ∈ e → ZFSet.pair r u ∈ T → ZFSet.pair r w ∈ T) ∧
  ∀ r ∈ R, ∀ w ∈ ZFSet.omega.{u}, ZFSet.pair r p ∈ le → ZFSet.pair w₀ w ∈ i →
    ZFSet.pair r w ∈ T → ∀ z ∈ Z, ∃ r' ∈ R, ZFSet.pair r' r ∈ le ∧ ∃ u ∈ ZFSet.omega.{u},
      ZFSet.pair z (ZFSet.pair w u) ∈ s ∧ ZFSet.pair r' u ∈ T

/-- The extensions of nodes by one label. -/
def oneStep : ZFSet.{u} := nodeRel fun w u ↦ ∃ x : ℕ, u = w ++ [x]

/-- The initial segments of nodes. -/
def initial : ZFSet.{u} := nodeRel fun w u ↦ w <+: u

/-- The formula describes positive tables. -/
theorem posF_iff : PosF (stepSet C Ω) oneStep initial (ZFSet.prod Ω ZFSet.omega) R le T p (nd w₀) ↔
    PosTable C Ω R le T p w₀ := by
  simp only [PosF, oneStep, initial, forall_node, exists_node, mem_nodeRel]
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ⟨h1, fun r hr w x hrp hw hT ↦ h2 r hr w _ hrp hw ⟨x, rfl⟩ hT,
      fun r hr w hrp hw hT b hb m ↦ ?_⟩
    obtain ⟨r', hr', hle, u, hu, hT'⟩ := h3 r hr w hrp hw hT _
      (ZFSet.pair_mem_prod.mpr ⟨hb, zfNat_mem_omega m⟩)
    obtain ⟨-, x, hx, rfl⟩ := mem_stepSet.mp hu
    exact ⟨r', hr', hle, x, hx, hT'⟩
  · intro h
    refine ⟨h.down, ?_, fun r hr w hrp hw hT z hz ↦ ?_⟩
    · rintro r hr w _ hrp hw ⟨x, rfl⟩ hT
      exact h.closed r hr w x hrp hw hT
    · obtain ⟨b, hb, m, hm, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨r', hr', hle, x, hx, hT'⟩ := h.ext r hr w hrp hw hT b hb m
      exact ⟨r', hr', hle, _, mem_stepSet.mpr ⟨hb, x, hx, rfl⟩, hT'⟩

/-- The extensions by one label belong to the submodel. -/
theorem ArithModel.oneStep_mem (h : ArithModel V θ N) : oneStep ∈ N := by
  have h𝒩 := h.arithClosed
  exact h.nodeRel_mem (by arith h𝒩)

/-- The initial segments belong to the submodel. -/
theorem ArithModel.initial_mem (h : ArithModel V θ N) : initial ∈ N := by
  have h𝒩 := h.arithClosed
  exact h.nodeRel_mem (by arith h𝒩)

/-- Positivity is definable over the model. -/
theorem definable_posF {s e i Z : ZFSet.{u}} (hs : s ∈ V) (he : e ∈ V) (hi : i ∈ V) (hZ : Z ∈ V)
    (hR : R ∈ V) (hle : le ∈ V) : Definable3 V (PosF s e i Z R le) := by
  unfold PosF
  zfdef

/-- For every requirement there is a good label. -/
theorem exists_good (C b : ZFSet.{u}) (m : ℕ) : ∃ x, Good C b m x :=
  ⟨label m [] 0, by simp, by simp⟩

/-- The table of all pairs is positive. -/
theorem posTable_full (hle : ∀ r ∈ R, ZFSet.pair r r ∈ le) (hRP : R ⊆ P) :
    PosTable C Ω R le (ZFSet.prod P ZFSet.omega) p w₀ := by
  have h {r : ZFSet.{u}} (hr : r ∈ R) (w : Node) : ZFSet.pair r (nd w) ∈ ZFSet.prod P ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨hRP hr, nd_mem_omega w⟩
  refine ⟨fun _ _ _ hr' _ _ _ _ ↦ h hr' _, fun _ hr _ _ _ _ _ ↦ h hr _,
    fun r hr w _ _ _ b _ m ↦ ?_⟩
  obtain ⟨x, hx⟩ := exists_good C b m
  exact ⟨r, hr, hle r hr, x, hx, h hr _⟩

end TopologyByExample.Forcing.PartitionTight
