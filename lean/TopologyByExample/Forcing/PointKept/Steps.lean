/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.Meaning
import TopologyByExample.Forcing.CreatureQSet.Proper
import TopologyByExample.Forcing.ProperModels.TraceReflect
import all TopologyByExample.Forcing.CreatureQSet.Primitive
import all TopologyByExample.Forcing.Examples.PFADefs

/-!
# Sequences of good steps

A condition which decides the values of finitely many tables has good steps to the levels of
arbitrarily large indices, and there are sequences of such steps in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable

/-- The set `H` is transitive and closed under pairs and under small subsets, and it contains the
set `P` of conditions. -/
structure Large (V : Set ZFSet.{u}) (P H : ZFSet.{u}) : Prop where
  mem : H ∈ V
  trans : H.IsTransitive
  sub : ∀ {a b}, a ∈ V → b ∈ H → a ⊆ b → a ∈ H
  pair : ∀ {a b}, a ∈ H → b ∈ H → ZFSet.pair a b ∈ H
  insert : ∀ {a b}, a ∈ H → b ∈ H → insert a b ∈ H
  prod : ∀ {a b}, a ∈ H → b ∈ H → ZFSet.prod a b ∈ H
  omega : ZFSet.omega ∈ H
  poset : P ∈ H

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H S S' F F' G P a : ZFSet.{u}} {l : ℕ → ℕ} {e i j k m n L : ℕ}

/-- Sets of sets of small hereditary cardinality are large. -/
theorem large_heredCardLtIn {κ : ZFSet.{u}} (hκ : IsRegularCardinalIn V κ)
    (hκV : κ ∈ V) (hω : ZFSet.omega ∈ κ) (hP : P ∈ heredCardLtIn V κ) :
    Large V P (heredCardLtIn V κ) where
  mem := heredCardLtIn_mem hκV
  trans := heredCardLtIn_isTransitive hκV hκ.1
  sub := fun ha hb h ↦ subset_mem_heredCardLtIn_of_mem hκV hκ.1 ha hb h
  pair := pair_mem_heredCardLtIn hκV hκ hω
  insert := insert_mem_heredCardLtIn hκV hκ hω
  prod := prod_mem_heredCardLtIn hκV hκ hω
  omega := omega_mem_heredCardLtIn hκV hκ.1 hω
  poset := hP

omit [TransitiveModel V] in
/-- The components of a pair in a large set. -/
theorem Large.of_pair (h : Large V P H) {x y : ZFSet.{u}} (hx : ZFSet.pair x y ∈ H) :
    x ∈ H ∧ y ∈ H := by
  have h1 : ({x, y} : ZFSet.{u}) ∈ H := h.trans.mem_trans (by simp [ZFSet.pair]) hx
  exact ⟨h.trans.mem_trans (by simp) h1, h.trans.mem_trans (by simp) h1⟩

/-- The set of all codes of lists belongs to every model. -/
theorem codeSet_mem : codeSet.{u} ∈ V := by
  have h𝒩 := arithClosed_reals (V := V)
  have : Ar (reals V) fun a : ℕ ↦ ∃ t : List Str, encode t = a := by arith h𝒩
  unfold Ar at this
  have : {a : ℕ | ∃ t : List Str, encode t = a} ∈ reals V := by simpa using this
  exact this

/-- Tables of names of double sequences, with one index instead of two. -/
theorem IsTable.exists_flat {Q : ForcingPoset V} (h : IsTable l e Q G) (hG : G ∈ V)
    {p : ZFSet.{u}} : ∃ E, PartitionForcing.Table Q p codeSet E ∧ ∀ (i j : ℕ) (s x : ZFSet.{u}),
      ZFSet.pair s (ZFSet.pair (zfNat (Nat.pair i j)) x) ∈ E ↔
        ZFSet.pair s (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) x) ∈ G := by
  obtain ⟨π, hπ, hpi⟩ := exists_pairing (V := V)
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := Q.P_mem
  have hC : codeSet.{u} ∈ V := codeSet_mem
  have hg : grid.{u} ∈ V := prod_mem hω hω
  let E := ZFSet.pairSep (fun s y ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ x ∈ codeSet.{u},
    y = ZFSet.pair n x ∧ ∃ z ∈ grid.{u}, ZFSet.pair z n ∈ π ∧ ZFSet.pair s (ZFSet.pair z x) ∈ G)
      Q.P (ZFSet.prod ZFSet.omega codeSet)
  have hE : E ∈ V := pairSep_mem (by zfdef) hP (prod_mem hω hC)
  have hiff (i j : ℕ) (s x : ZFSet.{u}) : ZFSet.pair s (ZFSet.pair (zfNat (Nat.pair i j)) x) ∈ E ↔
      ZFSet.pair s (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) x) ∈ G := by
    constructor
    · intro hs
      obtain ⟨s', -, y, -, he, n, -, x', -, rfl, z, hz, h1, h2⟩ := ZFSet.mem_pairSep.mp hs
      obtain ⟨h3, he⟩ := ZFSet.pair_inj.mp he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨i', hi, j', hj, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨i', rfl⟩ := mem_omega_iff.mp hi
      obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨rfl, rfl⟩ := Nat.pair_eq_pair.mp ((hpi _ _ _).mp h1)
      exact h3 ▸ h2
    · intro hs
      obtain ⟨h1, h2, h3⟩ := h.mem hs
      exact ZFSet.mem_pairSep.mpr ⟨s, h1, _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, h3⟩, rfl,
        _, zfNat_mem_omega _, x, h3, rfl, _, h2, (hpi _ _ _).mpr rfl, hs⟩
  have hex {s n x : ZFSet.{u}} (hs : ZFSet.pair s (ZFSet.pair n x) ∈ E) :
      ∃ i j : ℕ, n = zfNat (Nat.pair i j) := by
    obtain ⟨s', -, y, hy, he, -⟩ := ZFSet.mem_pairSep.mp hs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp hy).1
    exact ⟨n.unpair.1, n.unpair.2, by rw [Nat.pair_unpair]⟩
  refine ⟨E, ⟨hE, hC, fun s n x hs ↦ ?_, fun s t n x hs hts ↦ ?_, fun s n x y hx hy ↦ ?_,
    fun n hn s hs ↦ ?_⟩, hiff⟩
  · obtain ⟨i, j, rfl⟩ := hex hs
    obtain ⟨h1, -, h3⟩ := h.mem ((hiff i j s x).mp hs)
    exact ⟨h1, zfNat_mem_omega _, h3⟩
  · obtain ⟨i, j, rfl⟩ := hex hs
    exact (hiff i j t x).mpr (h.down hts ((hiff i j s x).mp hs))
  · obtain ⟨i, j, rfl⟩ := hex hx
    exact h.unique ((hiff i j s x).mp hx) ((hiff i j s y).mp hy)
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨t, x, h1, h2⟩ := h.dense s (hs.mem_left) (ZFSet.pair (zfNat n.unpair.1)
      (zfNat n.unpair.2)) (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩)
    refine ⟨t, h1, x, ?_⟩
    have := (hiff n.unpair.1 n.unpair.2 t x).mpr h2
    rwa [Nat.pair_unpair] at this

variable {hMV : M ⊆ V} {hT : T ∈ V} {hY : Y ∈ V}

/-- **Good steps are possible for all indices.** -/
theorem Readable.exists_good (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (hG : IsTable l e (D.poset hMV hT hY) G) (hGV : G ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n L : ℕ) : ∃ k, ∃ S' ∈ D.conds V T Y,
      Good D T Y S F a n G L k S' (insert (ZFSet.pair (zfNat L) G) F) := by
  obtain ⟨hSV, hSc⟩ := (mem_conds_of_valid hMV hv).mp h.cond
  obtain ⟨E, hE, hEi⟩ := hG.exists_flat hGV (p := S)
  obtain ⟨l₀, hl₀⟩ := hSc.exists_step_levels hv hMV hT hY hSV hE haV ha haf n
  choose f hf using h.exists_level_all hv
  let k := max (max l₀ (L + 1)) ((Finset.range L).sup f)
  obtain ⟨S', hS'V, hstep, hd⟩ := hl₀ k (by omega)
  refine ⟨k, S', (mem_conds_of_valid hMV hv).mpr ⟨hS'V, hstep.cond⟩, by omega,
    fun z ↦ by rw [ZFSet.mem_insert_iff, or_comm], hstep, fun j hj i hi L' G' hG' ↦ ?_,
    fun i j ↦ ?_⟩
  · exact hf j k ((Finset.le_sup (f := f) (Finset.mem_range.mpr hj)).trans (le_max_right _ _))
      L' G' hG' i hi
  · obtain ⟨m, hm⟩ := hd (Nat.pair i j)
    refine ⟨m, fun v hvS hvm ↦ ?_⟩
    obtain ⟨x, hx, h1⟩ := hm v hvS hvm
    exact ⟨x, hx, (hEi i j _ x).mp h1⟩

/-- **The next condition decides the values of the next tables.** -/
theorem Good.readable (hg : Good D T Y S F a n G L k S' F')
    (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (hG : IsTable l e (D.poset hMV hT hY) G) (hS' : S' ∈ D.conds V T Y) :
    Readable l e (D.poset hMV hT hY) S' F' where
  cond := hS'
  finite := (h.finite.insert (ZFSet.pair (zfNat L) G)).subset fun z hz ↦
    ((hg.mem z).mp hz).symm
  table := fun z hz ↦ by
    rcases (hg.mem z).mp hz with hz | rfl
    · obtain ⟨L', G', h1, h2, h3⟩ := h.table z hz
      refine ⟨L', G', h1, h2, fun i j ↦ ?_⟩
      obtain ⟨m, hm⟩ := h3 i j
      exact ⟨m, hm.mono hv h2 h.cond hS' hg.step.sub le_rfl⟩
    · exact ⟨L, G, rfl, hG, hg.all⟩

/-- The set `s` is a function from the natural numbers to triples of a number, a member of `K.C`
and a member of `K.H`. -/
def Env.Fun (K : Env.{u}) (s : ZFSet.{u}) : Prop :=
  (∀ q ∈ s, q ∈ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (ZFSet.prod K.C K.H))) ∧
    ∀ L ∈ ZFSet.omega.{u}, ∀ y ∈ ZFSet.prod ZFSet.omega (ZFSet.prod K.C K.H),
      ∀ y' ∈ ZFSet.prod ZFSet.omega (ZFSet.prod K.C K.H), ZFSet.pair L y ∈ s →
        ZFSet.pair L y' ∈ s → y = y'

/-- Sequences of triples with a definable property exist. -/
theorem Env.exists_all {K : Env.{u}} (hK : K.In V)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V fun L y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ S' ∈ K.C, ∃ F' ∈ K.H,
      y = ZFSet.pair l (ZFSet.pair S' F') ∧ R L l S' F')
    (h : ∀ L ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u}, ∃ S' ∈ K.C, ∃ F' ∈ K.H, R L l S' F') :
    ∃ s ∈ V, K.Fun s ∧ K.All R s := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨s, hs, hf, hR⟩ := exists_selector_of_definable hω
    (prod_mem hω hK.entry) hd fun L hL ↦ by
      obtain ⟨l, hl, S', hS', F', hF', hR⟩ := h L hL
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, ZFSet.pair_mem_prod.mpr ⟨hS', hF'⟩⟩, l, hl, S', hS',
        F', hF', rfl, hR⟩
  have hs' (L : ZFSet.{u}) (hL : L ∈ ZFSet.omega) : ZFSet.pair L (apply s L) ∈ s := by
    obtain ⟨y, hy, -⟩ := hf.2 L hL
    exact pair_apply_mem (isFunction_of_isFunc hf) (mem_dom.mpr ⟨y, hy⟩)
  refine ⟨s, hs, ⟨fun q hq ↦ hf.1 hq, fun L hL y _ y' _ hy hy' ↦ (hf.2 L hL).unique hy hy'⟩,
    fun L hL ↦ ?_⟩
  obtain ⟨l, hl, S', hS', F', hF', he, hR⟩ := hR L hL
  exact ⟨l, hl, _, ZFSet.pair_mem_prod.mpr ⟨hS', hF'⟩, he ▸ hs' L hL, S', hS', F', hF',
    rfl, hR⟩

end TopologyByExample.Forcing.PointKept
