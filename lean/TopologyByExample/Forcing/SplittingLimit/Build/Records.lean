/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingLimit.Build.Multiplicity

/-!
# Records of finite witnesses in a binary inverse system

A record specifies two levels b ≤ c and a point at c. At each index n it supplies
finitely many points at b. These blocks are disjoint and approach the projection of the
specified point. At all later levels and in every neighbourhood of every lift of the
specified point, the number of whole b-fibres captured from the nth block eventually
exceeds every fixed multiple of n. Usually c = b. Two levels let us ask for whole
fibres at b while testing the neighbourhoods of just one later lift.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingLimit.Build

open TransitiveModel FarRelationRows

/-- Code for a record, or for a family of requests before choosing witnesses. -/
def pack (b c z f : ZFSet.{u}) := ZFSet.pair b (ZFSet.pair c (ZFSet.pair z f))

/-- The rank of the witnesses. -/
def low (r : ZFSet.{u}) := fst r

/-- The rank of the specified point. -/
def high (r : ZFSet.{u}) := fst (snd r)

/-- The specified point, or set of possible points for a request. -/
def pin (r : ZFSet.{u}) := fst (snd (snd r))

/-- The sequence of finite blocks, or the sequence of available families. -/
def book (r : ZFSet.{u}) := snd (snd (snd r))

/-- The projection of the specified point. -/
def centre (r : ZFSet.{u}) := pin r ∩ low r

/-- The witnesses used at index n. -/
def block (r n : ZFSet.{u}) := apply (book r) n

/-- A whole fibre is inside the indicated neighbourhood. -/
def Inside (K b d U : ZFSet.{u}) : Prop :=
  ∀ x ∈ K, x ∩ b = d → Hits x U

/-- The indicated neighbourhood meets the fibre. -/
def Meets (K b d U : ZFSet.{u}) : Prop :=
  ∃ x ∈ K, x ∩ b = d ∧ Hits x U

/-- The fibre has already split at the current level. -/
def Fork (K b d : ZFSet.{u}) : Prop :=
  ∃ x ∈ K, ∃ y ∈ K, x ∩ b = d ∧ y ∩ b = d ∧ x ≠ y

/-- The witnesses supplying whole fibres inside U. -/
def good (K r U n : ZFSet.{u}) :=
  ZFSet.sep (fun d ↦ Inside K (low r) d U) (block r n)

/-- A point at b occurs as the projection of a witness of r. -/
def Occurs (r b d : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ x ∈ block r n, x ∩ b = d

/-- Members of a block lost on avoiding the projections of another record. -/
def lost (r q n : ZFSet.{u}) :=
  ZFSet.sep (Occurs q (low r)) (block r n)

/-- The specified point of r lifts to s. -/
def Under (s r : ZFSet.{u}) : Prop := s ∩ high r = pin r

/-- Intrinsic conditions on a record. -/
def Sound (V : Set ZFSet.{u}) [TransitiveModel V] (a r : ZFSet.{u}) : Prop :=
  (low r).IsOrdinal ∧ low r ⊆ high r ∧ high r ⊆ a ∧ pin r ⊆ high r ∧
  (∀ n ∈ ZFSet.omega, block r n ∈ finSubsetsIn V (powersetIn V (low r)) ∧
    centre r ∉ block r n) ∧
  (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ d ∈ block r n, d ∈ block r m → n = m) ∧
  ∀ U ∈ basic V (low r), Hits (centre r) U → Late fun n ↦ ∀ d ∈ block r n, Hits d U

/-- Growth at a level of the inverse system. -/
def Grows (V : Set ZFSet.{u}) [TransitiveModel V] (a K r : ZFSet.{u}) : Prop :=
  ∀ U ∈ basic V a, Meets K (high r) (pin r) U → ∀ k ∈ ZFSet.omega,
    Late fun n ↦ Many V k n (good K r U n)

/-- A comparable record can consume at most n witnesses from every late enough block. -/
def Sparse (V : Set ZFSet.{u}) (r q : ZFSet.{u}) : Prop :=
  r ≠ q → low r ⊆ low q → centre q ∩ low r = centre r →
    Late fun n ↦ HasInjectionIn V (lost r q n) n

/-- All active records at a level. -/
structure Active (V : Set ZFSet.{u}) [TransitiveModel V] (a K R : ZFSet.{u}) : Prop where
  mem : R ∈ V
  count : IsCountableIn V R
  sound : ∀ r ∈ R, Sound V a r
  grows : ∀ r ∈ R, Grows V a K r
  sparse : ∀ r ∈ R, ∀ q ∈ R, Sparse V r q
/-- Activation is confined to centres with at least two lifts. -/
def Engaged (K R : ZFSet.{u}) : Prop := ∀ r ∈ R, Fork K (low r) (centre r)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {a b c d z f r q s x U K R n m : ZFSet.{u}}

@[simp] theorem low_pack : low (pack b c z f) = b := fst_pair

@[simp] theorem high_pack : high (pack b c z f) = c := by
  rw [high, pack, snd_pair, fst_pair]

@[simp] theorem pin_pack : pin (pack b c z f) = z := by
  rw [pin, pack, snd_pair, snd_pair, fst_pair]

@[simp] theorem book_pack : book (pack b c z f) = f := by
  rw [book, pack, snd_pair, snd_pair, snd_pair]

@[simp] theorem centre_pack : centre (pack b c z f) = z ∩ b := by
  rw [centre, low_pack, pin_pack]

@[simp] theorem block_pack : block (pack b c z f) n = apply f n := by
  rw [block, book_pack]

theorem pack_mem (hb : b ∈ V) (hc : c ∈ V) (hz : z ∈ V) (hf : f ∈ V) :
    pack b c z f ∈ V :=
  pair_mem hb (pair_mem hc (pair_mem hz hf))

theorem low_mem (hr : r ∈ V) : low r ∈ V := fst_mem hr

theorem high_mem (hr : r ∈ V) : high r ∈ V := fst_mem (snd_mem hr)

theorem pin_mem (hr : r ∈ V) : pin r ∈ V := fst_mem (snd_mem (snd_mem hr))

theorem book_mem (hr : r ∈ V) : book r ∈ V := snd_mem (snd_mem (snd_mem hr))

theorem centre_mem (hr : r ∈ V) : centre r ∈ V := inter_mem (pin_mem hr) (low_mem hr)

theorem block_mem (hr : r ∈ V) (hn : n ∈ ZFSet.omega) : block r n ∈ V :=
  apply_mem (book_mem hr) (trans omega_mem hn)

theorem mem_good : d ∈ good K r U n ↔ d ∈ block r n ∧ Inside K (low r) d U := ZFSet.mem_sep

theorem mem_lost : d ∈ lost r q n ↔ d ∈ block r n ∧ Occurs q (low r) d := ZFSet.mem_sep

theorem good_mem (hK : K ∈ V) (hr : r ∈ V) (hu : U ∈ V) (hn : n ∈ ZFSet.omega) :
    good K r U n ∈ V :=
  have hb := low_mem hr
  sep_mem_of_definable (by unfold Inside; zfdef [definable_hits]) (block_mem hr hn)

theorem lost_mem (hr : r ∈ V) (hq : q ∈ V) (hn : n ∈ ZFSet.omega) : lost r q n ∈ V :=
  have hb := low_mem hr
  have hf := book_mem hq
  sep_mem_of_definable (by unfold Occurs block; zfdef) (block_mem hr hn)

theorem Sound.ord (h : Sound V a r) : (low r).IsOrdinal := h.1

theorem Sound.le (h : Sound V a r) : low r ⊆ high r := h.2.1

theorem Sound.top (h : Sound V a r) : high r ⊆ a := h.2.2.1

theorem Sound.sub (h : Sound V a r) : low r ⊆ a := fun _ hx ↦ h.top (h.le hx)

theorem Sound.pin_sub (h : Sound V a r) : pin r ⊆ high r := h.2.2.2.1

theorem Sound.valid (h : Sound V a r) (hn : n ∈ ZFSet.omega) :
    block r n ∈ finSubsetsIn V (powersetIn V (low r)) := (h.2.2.2.2.1 n hn).1

theorem Sound.finite (h : Sound V a r) (hr : r ∈ V) (hn : n ∈ ZFSet.omega) :
    {d | d ∈ block r n}.Finite :=
  finite_of_mem_finSubsetsIn (powersetIn_mem (low_mem hr)) (h.valid hn)

theorem Sound.below (h : Sound V a r) (hr : r ∈ V)
    (hn : n ∈ ZFSet.omega) (hd : d ∈ block r n) : d ⊆ low r :=
  ((mem_powersetIn (low_mem hr)).mp
    (((mem_finSubsetsIn_iff (powersetIn_mem (low_mem hr))).mp (h.valid hn)).1 hd)).2

theorem Sound.away (h : Sound V a r) (hn : n ∈ ZFSet.omega) (hd : d ∈ block r n) :
    d ≠ centre r := fun he ↦ (h.2.2.2.2.1 n hn).2 (he ▸ hd)

theorem Sound.disjoint (h : Sound V a r) (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
    (hd : d ∈ block r n) (hd' : d ∈ block r m) : n = m := h.2.2.2.2.2.1 n hn m hm d hd hd'

theorem Sound.converges (h : Sound V a r) (hu : U ∈ basic V (low r))
    (hh : Hits (centre r) U) : Late (fun n ↦ ∀ d ∈ block r n, Hits d U) :=
  h.2.2.2.2.2.2 U hu hh

theorem Sound.mono (h : Sound V a r) (hab : a ⊆ b) : Sound V b r :=
  ⟨h.1, h.le, fun _ hx ↦ hab (h.top hx), h.2.2.2⟩

theorem Under.centre_eq (h : Under s r) (hs : Sound V a r) : s ∩ low r = centre r :=
  cut_eq h hs.le

theorem Under.related (h : Under s r) (h' : Under s q)
    (hs : Sound V a r) (ht : Sound V a q) (hle : low r ⊆ low q) :
    centre q ∩ low r = centre r := by
  rw [← h.centre_eq hs, ← h'.centre_eq ht, cut_cut hle]

theorem Sound.lost_finite (h : Sound V a r) (hr : r ∈ V) (hn : n ∈ ZFSet.omega) :
    {d | d ∈ lost r q n}.Finite :=
  (h.finite hr hn).subset fun _ hd ↦ (mem_lost.mp hd).1

theorem Sound.good_finite (h : Sound V a r) (hr : r ∈ V) (hn : n ∈ ZFSet.omega) :
    {d | d ∈ good K r U n}.Finite :=
  (h.finite hr hn).subset fun _ hd ↦ (mem_good.mp hd).1

end TopologyByExample.Forcing.SplittingLimit.Build
