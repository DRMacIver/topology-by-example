/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Branching
import TopologyByExample.Forcing.FilterMiller.Coding
import TopologyByExample.Forcing.Internal.DependentChoice
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Fusion for Miller forcing along definable steps

A state consists of a node, a condition of Miller forcing whose elements are comparable with the
node, and further data. Suppose that a definable relation admits infinitely many steps from each
state, to immediate successors of one node and stronger conditions. Then there is a condition
which forces that the generic filter follows a run of steps starting from a given state.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {L Z v C z x y k u S : ZFSet.{u}}

/-- A state with node `v`, condition `C` and data `z`. -/
abbrev state (v C z : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair v (ZFSet.pair C z)

/-- The set `L` consists of states whose conditions are comparable with the node. -/
structure States (V : Set ZFSet.{u}) [TransitiveModel V] (L Z : ZFSet.{u}) : Prop where
  mem : L ∈ V
  data : Z ∈ V
  sub : L ⊆ ZFSet.prod (finSeqs ZFSet.omega) (ZFSet.prod (millerP V) Z)
  node : ∀ {v C z}, state v C z ∈ L → v ∈ C
  comp : ∀ {v C z}, state v C z ∈ L → ∀ t ∈ C, t ⊆ v ∨ v ⊆ t

/-- The set `S` consists of successors of the state `x` at time `k`, whose nodes are infinitely many
different immediate successors of one node. -/
private def Fan (Z P : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (k x S : ZFSet.{u}) : Prop :=
  ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ P, ∃ z ∈ Z, x = ZFSet.pair v (ZFSet.pair C z) ∧
    ∃ u ∈ finSeqs ZFSet.omega, v ⊆ u ∧
      (∀ y ∈ S, R k x y ∧ ∃ j ∈ ZFSet.omega, ∃ C' ∈ P, ∃ z' ∈ Z, C' ⊆ C ∧
        y = ZFSet.pair (snoc u j) (ZFSet.pair C' z')) ∧
      (∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' ∈ P, ∃ z' ∈ Z,
        ZFSet.pair (snoc u j) (ZFSet.pair C' z') ∈ S) ∧
      ∀ j ∈ ZFSet.omega, ∀ y ∈ S, ∀ y' ∈ S, (∃ a ∈ ZFSet.prod P Z, y = ZFSet.pair (snoc u j) a) →
        (∃ a ∈ ZFSet.prod P Z, y' = ZFSet.pair (snoc u j) a) → y = y'

private theorem state_mem (h : States V L Z) (hx : x ∈ L) : ∃ v ∈ finSeqs ZFSet.omega,
    ∃ C ∈ millerP V, ∃ z ∈ Z, x = state v C z := by
  obtain ⟨v, hv, w, hw, rfl⟩ := ZFSet.mem_prod.mp (h.sub hx)
  obtain ⟨C, hC, z, hz, rfl⟩ := ZFSet.mem_prod.mp hw
  exact ⟨v, hv, C, hC, z, hz, rfl⟩

private theorem state_inj {v' C' z' : ZFSet.{u}} (h : state v C z = state v' C' z') :
    v = v' ∧ C = C' ∧ z = z' := by
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h
  exact ⟨h1, ZFSet.pair_inj.mp h2⟩

/-- The successors of a state contain a fan. -/
private theorem exists_fan (h : States V L Z) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R) (hk : k ∈ ZFSet.omega) (hx : x ∈ L)
    (hst : ∀ v C z, x = state v C z → ∃ u ∈ finSeqs ZFSet.omega, v ⊆ u ∧
      ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z', state (snoc u j) C' z' ∈ L ∧
        C' ⊆ C ∧ R k (state v C z) (state (snoc u j) C' z')) :
    ∃ S ∈ powersetIn V L, Fan Z (millerP V) R k x S := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := millerP_mem (M := V)
  have hL := h.mem
  have hZ := h.data
  obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h hx
  obtain ⟨u, hu, hvu, hn⟩ := hst v C z rfl
  have hkV := trans hω hk
  have huV := trans hF hu
  have hCV := trans hP hC
  have hxV := trans hL hx
  let Q (j y : ZFSet.{u}) : Prop := R k (state v C z) y ∧ ∃ C' ∈ millerP V, ∃ z' ∈ Z, C' ⊆ C ∧
    y = ZFSet.pair (snoc u j) (ZFSet.pair C' z')
  have hsu {i : ℕ} : DefTerm V (fun ρ ↦ snoc u (ρ i)) := .snoc (.const huV) (.var i)
  have hQ : Definable2 V Q := by
    unfold Q
    have hxV' : ZFSet.pair v (ZFSet.pair C z) ∈ V := hxV
    zfdef [hR, hsu, DefTerm.const hxV']
  let J := ZFSet.sep (fun j ↦ ∃ y ∈ L, Q j y) ZFSet.omega
  have hJ : J ∈ V := sep_mem_of_definable (by zfdef [hQ]) hω
  obtain ⟨f, hf, hff, hfQ⟩ := exists_selector_of_definable hJ hL hQ
    fun j hj ↦ (ZFSet.mem_sep.mp hj).2
  have hfn := isFunction_of_isFunc hff
  have hfr {y} : y ∈ ran f ↔ ∃ j ∈ J, y = apply f j := by
    rw [mem_ran]
    constructor
    · rintro ⟨j, hj⟩
      exact ⟨j, (ZFSet.pair_mem_prod.mp (hff.1 hj)).1, (apply_eq_of_mem hfn hj).symm⟩
    · rintro ⟨j, hj, rfl⟩
      exact ⟨j, pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hj)⟩
  refine ⟨ran f, (mem_powersetIn hL).mpr ⟨ran_mem hf, fun y hy ↦ ?_⟩, v, hv, C, hC, z, hz,
    rfl, u, hu, hvu, fun y hy ↦ ?_, fun n hn' ↦ ?_,
    fun j hj y hy y' hy' ha ha' ↦ ?_⟩
  · obtain ⟨j, hj, rfl⟩ := hfr.mp hy
    exact apply_mem_codomain hff hj
  · obtain ⟨j, hj, rfl⟩ := hfr.mp hy
    obtain ⟨h1, C', hC', z', hz', h2, h3⟩ := hfQ j hj
    exact ⟨h1, j, (ZFSet.mem_sep.mp hj).1, C', hC', z', hz', h2, h3⟩
  · obtain ⟨j, hj, hnj, C', z', h1, h2, h3⟩ := hn n hn'
    obtain ⟨-, h4⟩ := ZFSet.pair_mem_prod.mp (h.sub h1)
    obtain ⟨h4, h5⟩ := ZFSet.pair_mem_prod.mp h4
    have hjJ : j ∈ J := ZFSet.mem_sep.mpr ⟨hj, _, h1, h3, C', h4, z', h5, h2, rfl⟩
    obtain ⟨-, C'', hC'', z'', hz'', -, h6⟩ := hfQ j hjJ
    exact ⟨j, hj, hnj, C'', hC'', z'', hz'', hfr.mpr ⟨j, hjJ, h6.symm⟩⟩
  · obtain ⟨i, hi, rfl⟩ := hfr.mp hy
    obtain ⟨i', hi', rfl⟩ := hfr.mp hy'
    have key {i} (hi : i ∈ J) (ha : ∃ a ∈ ZFSet.prod (millerP V) Z,
        apply f i = ZFSet.pair (snoc u j) a) : i = j := by
      obtain ⟨-, C', -, z', -, -, h1⟩ := hfQ i hi
      obtain ⟨a, -, h2⟩ := ha
      have h3 := (ZFSet.pair_inj.mp (h1.symm.trans h2)).1
      exact snoc_index_eq_of_subset (snoc_mem_finSeqs hu hj) (fun _ hb ↦ h3 ▸ hb) fun _ hb ↦ hb
    rw [key hi ha, key hi' ha']

/-- **Fusion along definable steps.** -/
theorem exists_game (h : States V L Z) {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable3 V R)
    (hstep : ∀ k ∈ ZFSet.omega, ∀ v C z, state v C z ∈ L → ∃ u ∈ finSeqs ZFSet.omega, v ⊆ u ∧
      ∀ n ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, n ∈ j ∧ ∃ C' z', state (snoc u j) C' z' ∈ L ∧
        C' ⊆ C ∧ R k (state v C z) (state (snoc u j) C' z'))
    {v₀ C₀ z₀ : ZFSet.{u}} (h₀ : state v₀ C₀ z₀ ∈ L) :
    ∃ q, (millerPoset V).Le q C₀ ∧ ∀ G, IsGeneric (millerPoset V) G → q ∈ G →
      ∃ s : ℕ → ZFSet.{u}, s 0 = state v₀ C₀ z₀ ∧ ∀ k, s k ∈ L ∧
        (∃ v C z, s k = state v C z ∧ C ∈ G) ∧ R (zfNat k) (s k) (s (k + 1)) := by
  have hω := omega_mem (M := V)
  have hF := finSeqs_mem_of_mem hω
  have hP := millerP_mem (M := V)
  have hL := h.mem
  have hZ := h.data
  have hPZ := prod_mem hP hZ
  have hPL := powersetIn_mem hL
  have hI := prod_mem hω hL
  have hsn {i j : ℕ} : DefTerm V (fun ρ ↦ snoc (ρ i) (ρ j)) := .snoc (.var i) (.var j)
  let RR (p S : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega, ∃ x ∈ L, p = ZFSet.pair k x ∧
    Fan Z (millerP V) R k x S
  have hRR : Definable2 V RR := by
    unfold RR Fan
    zfdef [hR, hsn]
  obtain ⟨g, hg, hgf, hgR⟩ := exists_selector_of_definable hI hPL hRR fun p hp ↦ by
    obtain ⟨k, hk, x, hx, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨S, hS, hf⟩ := exists_fan h hR hk hx fun v C z he ↦ he ▸ hstep k hk v C z (he ▸ hx)
    exact ⟨S, hS, k, hk, x, hx, rfl, hf⟩
  have hgn := isFunction_of_isFunc hgf
  have hgI {k x} (hk : k ∈ ZFSet.omega) (hx : x ∈ L) : ZFSet.pair k x ∈ ZFSet.prod ZFSet.omega L :=
    ZFSet.pair_mem_prod.mpr ⟨hk, hx⟩
  have hfan {k x} (hk : k ∈ ZFSet.omega) (hx : x ∈ L) :
      Fan Z (millerP V) R k x (apply g (ZFSet.pair k x)) := by
    obtain ⟨k', -, x', -, he, hf⟩ := hgR _ (hgI hk hx)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact hf
  have hgL {k x y} (hk : k ∈ ZFSet.omega) (hx : x ∈ L) (hy : y ∈ apply g (ZFSet.pair k x)) :
      y ∈ L :=
    ((mem_powersetIn hL).mp (apply_mem_codomain hgf (hgI hk hx))).2 hy
  -- the sets of states at all times
  let W (k S S' : ZFSet.{u}) : Prop := ∀ y ∈ L, (y ∈ S' ↔ ∃ x ∈ S, ∃ p ∈ ZFSet.prod ZFSet.omega L,
    p = ZFSet.pair k x ∧ ∃ Y ∈ powersetIn V L, ZFSet.pair p Y ∈ g ∧ y ∈ Y)
  have hW : Definable3 V W := by unfold W; zfdef
  have hx₀ : ({state v₀ C₀ z₀} : ZFSet.{u}) ∈ powersetIn V L := (mem_powersetIn hL).mpr
    ⟨singleton_mem (trans hL h₀), fun y hy ↦ ZFSet.mem_singleton.mp hy ▸ h₀⟩
  obtain ⟨e, he, hef, he0, heW⟩ := exists_sequence_of_definable hPL hx₀ hW fun k hk S hS ↦
    ⟨ZFSet.sep (fun y ↦ ∃ x ∈ S, ∃ p ∈ ZFSet.prod ZFSet.omega L,
      p = ZFSet.pair k x ∧ ∃ Y ∈ powersetIn V L, ZFSet.pair p Y ∈ g ∧ y ∈ Y) L, by
        have hkV := trans hω hk
        have hSV := trans hPL hS
        exact (mem_powersetIn hL).mpr ⟨sep_mem_of_definable (by zfdef) hL, ZFSet.sep_subset⟩,
      fun y hy ↦ ZFSet.mem_sep.trans (and_iff_right hy)⟩
  let H (k : ℕ) (x : ZFSet.{u}) : Prop := x ∈ apply e (zfNat k)
  let Fn (k : ℕ) (x y : ZFSet.{u}) : Prop := y ∈ apply g (ZFSet.pair (zfNat k) x)
  have hHL {k x} (hx : H k x) : x ∈ L :=
    ((mem_powersetIn hL).mp (apply_mem_codomain hef (zfNat_mem_omega k))).2 hx
  -- the components of the states
  have hcomp (x : ZFSet.{u}) : ∃ a : ZFSet.{u} × ZFSet.{u} × ZFSet.{u}, x ∈ L →
      x = state a.1 a.2.1 a.2.2 := by
    by_cases hx : x ∈ L
    · obtain ⟨v, -, C, -, z, -, hx⟩ := state_mem h hx
      exact ⟨(v, C, z), fun _ ↦ hx⟩
    · exact ⟨default, fun hx' ↦ (hx hx').elim⟩
  choose a ha using hcomp
  let nd (x : ZFSet.{u}) := (a x).1
  let cn (x : ZFSet.{u}) := (a x).2.1
  have hnc {v C z} (hx : state v C z ∈ L) : nd (state v C z) = v ∧ cn (state v C z) = C := by
    obtain ⟨h1, h2, -⟩ := state_inj (ha _ hx)
    exact ⟨h1.symm, h2.symm⟩
  have hB : Branching V H Fn nd cn (state v₀ C₀ z₀) := by
    refine ⟨fun {k x} hx ↦ ?_, fun {k x} hx ↦ ?_, fun {k x} hx ↦ ?_, fun {x} ↦ ?_,
      fun {k y} ↦ ?_, fun {k x y} hx hy ↦ ?_, fun {k x} hx ↦ ?_⟩
    · obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h (hHL hx)
      rw [(hnc (hHL hx)).2]
      exact mem_millerP.mp hC
    · obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h (hHL hx)
      rw [(hnc (hHL hx)).1, (hnc (hHL hx)).2]
      exact h.node (hHL hx)
    · obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h (hHL hx)
      rw [(hnc (hHL hx)).1, (hnc (hHL hx)).2]
      exact h.comp (hHL hx)
    · change x ∈ apply e (zfNat 0) ↔ _
      rw [show (zfNat 0 : ZFSet.{u}) = ∅ from rfl, he0, ZFSet.mem_singleton]
    · have h1 := heW _ (zfNat_mem_omega k)
      constructor
      · intro hy
        obtain ⟨x, hx, p, -, rfl, Y, -, h2, h3⟩ := (h1 y (hHL hy)).mp hy
        refine ⟨x, hx, ?_⟩
        change y ∈ apply g _
        rwa [apply_eq_of_mem hgn h2]
      · rintro ⟨x, hx, hy⟩
        have hxL := hHL hx
        have hp := hgI (zfNat_mem_omega k) hxL
        exact (h1 y (hgL (zfNat_mem_omega k) hxL hy)).mpr ⟨x, hx, _, hp, rfl, _,
          apply_mem_codomain hgf hp, pair_apply_mem hgn ((dom_eq_of_isFunc hgf).symm ▸ hp), hy⟩
    · have hyL := hgL (zfNat_mem_omega k) (hHL hx) hy
      obtain ⟨v, -, C, -, z, -, rfl, u, -, -, h1, -⟩ := hfan (zfNat_mem_omega k) (hHL hx)
      obtain ⟨-, j, -, C', -, z', -, h2, rfl⟩ := h1 y hy
      rw [(hnc (hHL hx)).2, (hnc hyL).2]
      exact h2
    · have hgl {y} := hgL (y := y) (zfNat_mem_omega k) (hHL hx)
      obtain ⟨v, -, C, -, z, -, rfl, u, hu, hvu, h1, h2, h3⟩ := hfan (zfNat_mem_omega k) (hHL hx)
      rw [(hnc (hHL hx)).1]
      refine ⟨u, hu, hvu, fun y hy ↦ ?_, fun n hn ↦ ?_, fun y y' hy hy' hyy ↦ ?_⟩
      · obtain ⟨-, j, hj, C', -, z', -, -, rfl⟩ := h1 y hy
        exact ⟨j, hj, (hnc (hgl hy)).1⟩
      · obtain ⟨j, hj, hnj, C', -, z', -, h4⟩ := h2 n hn
        exact ⟨j, hj, hnj, _, h4, (hnc (hgl h4)).1⟩
      · obtain ⟨-, j, hj, C', hC', z', hz', -, rfl⟩ := h1 y hy
        obtain ⟨-, j', hj', D, hD, w, hw, -, rfl⟩ := h1 y' hy'
        rw [(hnc (hgl hy)).1, (hnc (hgl hy')).1] at hyy
        exact h3 j hj _ hy _ hy' ⟨_, ZFSet.pair_mem_prod.mpr ⟨hC', hz'⟩, rfl⟩
          ⟨_, ZFSet.pair_mem_prod.mpr ⟨hD, hw⟩, by rw [hyy]⟩
  let q := ZFSet.sep (fun w ↦ ∃ k ∈ ZFSet.omega, ∃ S ∈ powersetIn V L, ZFSet.pair k S ∈ e ∧
    ∃ x ∈ S, ∃ v ∈ finSeqs ZFSet.omega, ∃ b ∈ ZFSet.prod (millerP V) Z, x = ZFSet.pair v b ∧ w ⊆ v)
    (finSeqs ZFSet.omega)
  have hqV : q ∈ V := sep_mem_of_definable (by zfdef) hF
  have hq : Branching.Trace H nd q := fun w ↦ by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ⟨?_, ?_⟩)
    · rintro ⟨k, hk, S, -, hS, x, hx, v, -, b, hb, rfl, hw⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      have hx' : H k (ZFSet.pair v b) := by
        change _ ∈ apply e _
        rwa [apply_eq_of_mem (isFunction_of_isFunc hef) hS]
      obtain ⟨C, -, z, -, rfl⟩ := ZFSet.mem_prod.mp hb
      exact ⟨k, _, hx', (hnc (hHL hx')).1.symm ▸ hw⟩
    · rintro ⟨k, x, hx, hw⟩
      obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h (hHL hx)
      exact ⟨_, zfNat_mem_omega k, _, apply_mem_codomain hef (zfNat_mem_omega k),
        pair_apply_mem (isFunction_of_isFunc hef) ((dom_eq_of_isFunc hef).symm ▸
          zfNat_mem_omega k), _, hx, v, hv, _, ZFSet.pair_mem_prod.mpr ⟨hC, hz⟩, rfl,
        (hnc (hHL hx)).1 ▸ hw⟩
  refine ⟨q, (hnc h₀).2 ▸ hB.trace_le hq hqV, fun G hG hqG ↦ ?_⟩
  have hnext (k : ℕ) (x : ZFSet.{u}) (hx : H k x ∧ cn x ∈ G) :
      ∃ y, (H (k + 1) y ∧ cn y ∈ G) ∧ Fn k x y := by
    obtain ⟨hx, hxG⟩ := hx
    obtain ⟨r, hrG, hrq, hrx⟩ := hG.directed hqG hxG
    let D := apply g (ZFSet.pair (zfNat k) x)
    have hD : D ∈ V := trans hPL (apply_mem_codomain hgf (hgI (zfNat_mem_omega k) (hHL hx)))
    have hle := definable_le (millerPoset V)
    obtain ⟨s, hsG, ⟨y, hy, v, -, C, -, z, -, rfl, hsC⟩, -⟩ := hG.meets_definable_denseBelow hrG
      (Q := fun s ↦ ∃ y ∈ D, ∃ v ∈ finSeqs ZFSet.omega, ∃ C ∈ millerP V, ∃ z ∈ Z,
        y = ZFSet.pair v (ZFSet.pair C z) ∧ (millerPoset V).Le s C) (by zfdef [hle])
      fun t _ ht ↦ by
        obtain ⟨y, hy, s, hst, hsy⟩ := hB.exists_succ hq hx (ht.trans hrq) (ht.trans hrx)
        have hyL := hgL (zfNat_mem_omega k) (hHL hx) hy
        obtain ⟨v, hv, C, hC, z, hz, rfl⟩ := state_mem h hyL
        exact ⟨s, hst.mem_left, hst, _, hy, v, hv, C, hC, z, hz, rfl, (hnc hyL).2 ▸ hsy⟩
    have hyL := hgL (zfNat_mem_omega k) (hHL hx) hy
    exact ⟨_, ⟨hB.succ.mpr ⟨x, hx, hy⟩, (hnc hyL).2.symm ▸ hG.upward hsG hsC.mem_right hsC⟩, hy⟩
  have h0G : cn (state v₀ C₀ z₀) ∈ G := by
    have h1 := hB.trace_le hq hqV
    exact hG.upward hqG h1.mem_right h1
  choose nx hnx hnxF using hnext
  let s : ∀ k : ℕ, {x // H k x ∧ cn x ∈ G} := fun k ↦ Nat.rec ⟨_, hB.zero.mpr rfl, h0G⟩
    (fun k x ↦ ⟨nx k x.val x.property, hnx k x.val x.property⟩) k
  refine ⟨fun k ↦ (s k).val, rfl, fun k ↦ ⟨hHL (s k).property.1, ?_, ?_⟩⟩
  · obtain ⟨v, -, C, -, z, -, hx⟩ := state_mem h (hHL (s k).property.1)
    refine ⟨v, C, z, hx, ?_⟩
    have h1 := (s k).property.2
    have h2 := (hnc (hx ▸ hHL (s k).property.1)).2
    rw [hx, h2] at h1
    exact h1
  · obtain ⟨v, -, C, -, z, -, -, u, -, -, h1, -⟩ := hfan (zfNat_mem_omega k) (hHL (s k).property.1)
    exact (h1 _ (hnxF k _ (s k).property)).1

end TopologyByExample.Forcing.RandomGuess
