/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Tracked.Annuli
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Combinatorics.Often
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Samples in distinct annuli

Number the requests consisting of a set, a basic neighbourhood and a colour.
At each step choose an annulus farther out in the enumeration than all previous
choices, with index greater than the requested colour. Inside the annulus choose
one point of the given set and neighbourhood. Only active requests are recorded.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tracked.Colour

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {K B s L e g n D b i j m w z : ZFSet.{u}}

/-- The table `S` assigns colour `i` to the sample `x` in annulus `m`. -/
def Sample (S m i x : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair m i) x ∈ S

/-- Distinct requests use distinct annuli, and all active requests are met. -/
structure Samples (B s e L S : ZFSet.{u}) : Prop where
  /-- Each sample comes from a set on the list. -/
  source : ∀ {m i x}, Sample S m i x → ∃ D ∈ L, x ∈ D
  /-- There is at most one sample and colour per annulus. -/
  unique : ∀ {m i j x y}, Sample S m i x → Sample S m j y → i = j ∧ x = y
  /-- A set on the list accumulating at `s` supplies samples of every colour nearby. -/
  hit : ∀ D ∈ L, (∀ b ∈ B, s ∈ b → ∃ y ∈ D, y ∈ b) →
    ∀ b ∈ B, s ∈ b → ∀ i ∈ ZFSet.omega, ∃ x ∈ D, x ∈ b ∧
      ∃ m ∈ ZFSet.omega, i ∈ m ∧ Annulus e s x m ∧ Sample S m i x

private def Request (B s g n D b i : ZFSet.{u}) : Prop :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair D b) i) n ∈ g ∧
  (∀ a ∈ B, s ∈ a → ∃ y ∈ D, y ∈ a) ∧ s ∈ b

private def domain (L B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod L B) ZFSet.omega

private theorem Request.unique {E c : ZFSet.{u}}
    (hg : IsInjection (domain L B) ZFSet.omega g) (hn : n ∈ ZFSet.omega)
    (hD : D ∈ L) (hb : b ∈ B) (hi : i ∈ ZFSet.omega) (hq : Request B s g n D b i)
    (hE : E ∈ L) (hc : c ∈ B) (hj : j ∈ ZFSet.omega) (hq' : Request B s g n E c j) :
    D = E ∧ b = c ∧ i = j := by
  have h := hg.2 _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hb⟩, hi⟩)
    _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hE, hc⟩, hj⟩) n hn hq.1 hq'.1
  obtain ⟨h, hi⟩ := ZFSet.pair_inj.mp h
  exact ⟨(ZFSet.pair_inj.mp h).1, (ZFSet.pair_inj.mp h).2, hi⟩

private def Next (L B s g e n l m : ZFSet.{u}) : Prop :=
  l ∈ m ∧ ∀ D ∈ L, ∀ b ∈ B, ∀ i ∈ ZFSet.omega, Request B s g n D b i →
    i ∈ m ∧ ∃ x ∈ D, x ∈ b ∧ Annulus e s x m

private theorem next_exists (h : Puncture K B s) (he : Lists B e)
    (hg : IsInjection (domain L B) ZFSet.omega g)
    (hl : ∀ D ∈ L, ∀ x ∈ D, Outside B s x)
    (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) (l : ZFSet.{u}) (hlω : l ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, Next L B s g e n l m := by
  by_cases ht : ∃ D ∈ L, ∃ b ∈ B, ∃ i ∈ ZFSet.omega, Request B s g n D b i
  · obtain ⟨D, hD, b, hb, i, hi, hq⟩ := ht
    obtain ⟨c, hc, hsc, hc'⟩ := h.near he
      (Hechler.omega_union (ZFSet.omega_succ hlω) (ZFSet.omega_succ hi))
    obtain ⟨d, hd, hsd, hs⟩ := h.refine b hb c hc s hq.2.2 hsc
    obtain ⟨x, hx, hxd⟩ := hq.2.1 d hd hsd
    obtain ⟨hxb, hxc⟩ := ZFSet.mem_inter.mp (hs hxd)
    obtain ⟨m, hm, ha⟩ := he.exists_annulus (hl D hD x hx)
    have hsub := (isOrdinal_omega.mem hm).isTransitive _ (hc' x hxc m hm ha)
    refine ⟨m, hm, hsub (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
      fun E he c hc j hj hr ↦ ?_⟩
    obtain ⟨rfl, rfl, rfl⟩ := Request.unique hg hn hD hb hi hq he hc hj hr
    exact ⟨hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _))), x, hx, hxb, ha⟩
  · exact ⟨_, ZFSet.omega_succ hlω, ZFSet.mem_insert _ _, fun D hD b hb i hi hq ↦
      (ht ⟨D, hD, b, hb, i, hi, hq⟩).elim⟩

private theorem index_injective (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega w)
    (ht : ∀ n ∈ ZFSet.omega, apply w n ∈ apply w (insert n n))
    (hi : i ∈ ZFSet.omega) (hj : j ∈ ZFSet.omega) (he : apply w i = apply w j) : i = j := by
  have hmono (n) (hn : n ∈ ZFSet.omega) : ∀ i ∈ n, apply w i ∈ apply w n := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    clear hn
    induction n with
    | zero => exact fun i hi ↦ (ZFSet.notMem_empty i hi).elim
    | succ n ih =>
      intro i hi
      have h := ht _ (zfNat_mem_omega n)
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
      · exact h
      · exact (isOrdinal_omega.mem (apply_mem_codomain hf (zfNat_mem_omega (n + 1)))).isTransitive
          _ h (ih i hi)
  rcases (isOrdinal_omega.mem hi).mem_trichotomous (isOrdinal_omega.mem hj) with hl | rfl | hl
  · exact (ZFSet.mem_irrefl _ (he ▸ hmono j hj i hl : apply w j ∈ apply w j)).elim
  · rfl
  · exact (ZFSet.mem_irrefl _ (he.symm ▸ hmono i hi j hl : apply w i ∈ apply w i)).elim

private theorem choose_points (hK : K ∈ V) (hB : B ∈ V) (h : Puncture K B s)
    (he : e ∈ V) (hL : L ∈ V) (hg : g ∈ V) (hgi : IsInjection (domain L B) ZFSet.omega g)
    (hw : w ∈ V) (ht : ∀ n ∈ ZFSet.omega, Next L B s g e n (apply w n) (apply w (insert n n))) :
    ∃ z ∈ V, ∀ n ∈ ZFSet.omega, ∀ D ∈ L, ∀ b ∈ B, ∀ i ∈ ZFSet.omega,
      Request B s g n D b i → apply z n ∈ D ∧ apply z n ∈ b ∧
        Annulus e s (apply z n) (apply w (insert n n)) := by
  have hs := trans hK h.point
  have hd : Definable2 V fun n x ↦ ∀ D ∈ L, ∀ b ∈ B, ∀ i ∈ ZFSet.omega,
      Request B s g n D b i → x ∈ D ∧ x ∈ b ∧ Annulus e s x (apply w (insert n n)) := by
    unfold Request Annulus
    zfdef
  obtain ⟨z, hz, _, hz'⟩ := exists_selector_of_definable omega_mem hK hd fun n hn ↦ by
    by_cases ha : ∃ D ∈ L, ∃ b ∈ B, ∃ i ∈ ZFSet.omega, Request B s g n D b i
    · obtain ⟨D, hD, b, hb, i, hi, hq⟩ := ha
      obtain ⟨_, x, hx, hxb, hx'⟩ := (ht n hn).2 D hD b hb i hi hq
      refine ⟨x, h.sub b hb hxb, fun E hE c hc j hj hr ↦ ?_⟩
      obtain ⟨rfl, rfl, rfl⟩ := Request.unique hgi hn hD hb hi hq hE hc hj hr
      exact ⟨hx, hxb, hx'⟩
    exact ⟨s, h.point, fun D hD b hb i hi hq ↦ (ha ⟨D, hD, b, hb, i, hi, hq⟩).elim⟩
  exact ⟨z, hz, hz'⟩

/-- A table of samples in distinct annuli for all the requests coming from `L`. -/
theorem exists_samples (hK : K ∈ V) (hB : B ∈ V) (hc : IsCountableIn V B)
    (h : Puncture K B s) (he : e ∈ V) (he' : Lists B e) (hL : L ∈ V)
    (hlc : IsCountableIn V L) (hl : ∀ D ∈ L, ∀ x ∈ D, Outside B s x) :
    ∃ S ∈ V, Samples B s e L S := by
  have hs := trans hK h.point
  have hω : ZFSet.omega ∈ V := omega_mem
  have hc' : IsCountableIn V (domain L B) :=
    isCountableIn_prod (prod_mem hL hB) hω (isCountableIn_prod hL hB hlc hc) isCountableIn_omega
  obtain ⟨g, hg, hgi⟩ := hc'
  have hd : Definable3 V (Next L B s g e) := by
    unfold Next Request Annulus
    zfdef
  obtain ⟨w, hw, hwf, _, ht⟩ :=
    exists_sequence_of_definable hω ZFSet.omega_zero hd (next_exists h he' hgi hl)
  obtain ⟨z, hz, hp⟩ := choose_points hK hB h he hL hg hgi hw ht
  let R (a x : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ D ∈ L, ∃ b ∈ B, ∃ i ∈ ZFSet.omega,
    Request B s g n D b i ∧ a = ZFSet.pair (apply w (insert n n)) i ∧ x = apply z n
  have hR : Definable2 V R := by
    unfold R Request
    zfdef
  let S := ZFSet.pairSep R (ZFSet.prod ZFSet.omega ZFSet.omega) K
  have read {m i x} (h : Sample S m i x) :
      ∃ n ∈ ZFSet.omega, ∃ D ∈ L, ∃ b ∈ B,
        i ∈ ZFSet.omega ∧ Request B s g n D b i ∧ m = apply w (insert n n) ∧ x = apply z n := by
    obtain ⟨_, _, n, hn, D, hD, b, hb, j, hj, hq, heq, hx⟩ :=
      (pair_mem_pairSep (R := R)).mp h
    obtain ⟨hm, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨n, hn, D, hD, b, hb, hj, hq, hm, hx⟩
  refine ⟨S, pairSep_mem hR (prod_mem hω hω) hK, ?_, ?_, ?_⟩
  · intro m i x hx
    obtain ⟨n, hn, D, hD, b, hb, hi, hq, _, rfl⟩ := read hx
    exact ⟨D, hD, (hp n hn D hD b hb i hi hq).1⟩
  · intro m i j x y hx hy
    obtain ⟨n, hn, D, hD, b, hb, hi, hq, hm, rfl⟩ := read hx
    obtain ⟨k, hk, E, hE, c, hc, hj, hr, hm', rfl⟩ := read hy
    have heq := index_injective hwf (fun n hn ↦ (ht n hn).1)
      (ZFSet.omega_succ hn) (ZFSet.omega_succ hk) (hm.symm.trans hm')
    obtain rfl := insert_self_inj heq
    exact ⟨(Request.unique hgi hn hD hb hi hq hE hc hj hr).2.2, rfl⟩
  · intro D hD ha b hb hsb i hi
    have hd : ZFSet.pair (ZFSet.pair D b) i ∈ domain L B :=
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hb⟩, hi⟩
    obtain ⟨n, hn, _⟩ := hgi.1.2 _ hd
    have hnω := (ZFSet.pair_mem_prod.mp (hgi.1.1 hn)).2
    have hq : Request B s g n D b i := ⟨hn, ha, hsb⟩
    obtain ⟨hx, hxb, hxa⟩ := hp n hnω D hD b hb i hi hq
    have hm := apply_mem_codomain hwf (ZFSet.omega_succ hnω)
    refine ⟨_, hx, hxb, _, hm, ((ht n hnω).2 D hD b hb i hi hq).1, hxa, ?_⟩
    exact pair_mem_pairSep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hi⟩, h.sub b hb hxb,
      n, hnω, D, hD, b, hb, i, hi, hq, rfl, rfl⟩

end TopologyByExample.Forcing.Tracked.Colour
