/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Family
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FormulaMeta.Lib
import TopologyByExample.Forcing.Model.Elements

/-!
# Combining two families of iterands

Tag the metadata of a presentation by a natural number. The tag is ignored when reading
a stem, but elementary bridges preserve it, so the projections always compare two members
of the same family.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book.PresentationFamily

open TransitiveModel Elementary TreePoset

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {θ K R x y z n m : ZFSet.{u}}

private def Tagged (V : Set ZFSet.{u}) (n x z : ZFSet.{u}) : Prop :=
  ∃ S ∈ V, ∃ e ∈ V, ∃ L ∈ V, x = ZFSet.pair (ZFSet.pair S e) L ∧
    z = ZFSet.pair (ZFSet.pair (ZFSet.pair n S) e) L

omit [TransitiveModel V] in
private theorem Tagged.unique (h : Tagged V n x z) (h' : Tagged V m y z) : n = m ∧ x = y := by
  obtain ⟨_, -, _, -, _, -, rfl, rfl⟩ := h
  obtain ⟨_, -, _, -, _, -, rfl, he⟩ := h'
  simpa only [ZFSet.pair_inj, and_assoc] using he

omit [TransitiveModel V] in
private theorem Tagged.untag {i s} (h : Tagged V n x z) (hs : HasStem V z i s) :
    HasStem V x i s := by
  obtain ⟨S, hS, _, -, _, -, rfl, rfl⟩ := h
  obtain ⟨_, -, e, he, A, ha, P, hp, eq, h⟩ := hs
  obtain ⟨⟨-, rfl⟩, rfl⟩ := (by simpa only [ZFSet.pair_inj] using eq :
    (_ = _ ∧ _ = _) ∧ _ = _)
  exact ⟨S, hS, _, he, A, ha, P, hp, rfl, h⟩

private theorem Tagged.stem {i s} (h : Tagged V n x z) (hn : n ∈ ZFSet.omega)
    (hs : HasStem V x i s) : HasStem V z i s := by
  obtain ⟨S, hS, _, -, _, -, rfl, rfl⟩ := h
  obtain ⟨_, -, e, he, A, ha, P, hp, eq, h⟩ := hs
  obtain ⟨⟨-, rfl⟩, rfl⟩ := (by simpa only [ZFSet.pair_inj] using eq :
    (_ = _ ∧ _ = _) ∧ _ = _)
  exact ⟨_, pair_mem (trans omega_mem hn) hS, _, he, A, ha, P, hp, rfl, h⟩

private theorem Tagged.map (b : ElemBridge V W θ K) (h : Tagged V n x z)
    (hn : n ∈ ZFSet.omega) (hz : z ∈ K) : x ∈ K ∧ Tagged W n (b.map x) (b.map z) := by
  obtain ⟨S, -, e, -, L, -, rfl, rfl⟩ := h
  have k := b.source
  obtain ⟨ht, hL⟩ := k.unpair hz
  obtain ⟨hp, he⟩ := k.unpair ht
  obtain ⟨hnk, hs⟩ := k.unpair hp
  rw [b.pair ht hL, b.pair hp he, b.pair hnk hs, b.fixed_omega hn,
    b.pair (k.pair hs he) hL, b.pair hs he]
  exact ⟨k.pair (k.pair hs he) hL, _, b.target.sub (b.image hs),
    _, b.target.sub (b.image he), _, b.target.sub (b.image hL), rfl, rfl⟩

variable (F G : PresentationFamily.{u})

private def Either (V : Set ZFSet.{u}) [TransitiveModel V] (R z : ZFSet.{u}) : Prop :=
  ∃ n ∈ V, n ∈ ZFSet.omega ∧ ∃ x ∈ V, Tagged V n x z ∧
    ((n = ∅ ∧ F.holds V R x) ∨ (n ≠ ∅ ∧ G.holds V R x))

open Classical in
private theorem unpack (h : Either F G V R z) :
    ∃ n ∈ ZFSet.omega, ∃ x, Tagged V n x z ∧ (if n = ∅ then F else G).holds V R x := by
  obtain ⟨n, -, hn, x, -, ht, h⟩ := h
  refine ⟨n, hn, x, ht, ?_⟩
  rcases h with ⟨he, h⟩ | ⟨he, h⟩ <;> simpa [he]

open Classical in
/-- A presentation family admitting precisely tagged members of either given family. -/
def sum : PresentationFamily.{u} where
  holds := Either F G
  uniform := by
    have ht : Uniform.{u} fun V _ ρ ↦ Tagged V (ρ 1) (ρ 0) (ρ 2) := by
      unfold Tagged
      uform_auto
    have hn : Uniform.{u} fun _ _ ρ ↦ ρ 0 ∈ ZFSet.omega := by uform_auto
    have hz := Uniform.bounded (PureDelta0.isEmpty.{u} 1)
    let f : ℕ → ℕ := fun | 0 => 0 | _ => 3
    exact (hn.and (ht.and ((hz.and (F.uniform.reindex f)).or
      (hz.not.and (G.uniform.reindex f)))).ex).ex
  incompatible h := by
    obtain ⟨n, -, x, -, h⟩ := unpack F G h
    exact (if n = ∅ then F else G).incompatible h
  stem h ho hi := by
    obtain ⟨n, hn, x, ht, h⟩ := unpack F G h
    obtain ⟨s, hs, hp⟩ := (if n = ∅ then F else G).stem h ho hi
    exact ⟨s, hs, ht.stem hn hp⟩
  projects b hk ho hb hfix hfs hr hr' hpre hpre' hz h h' := by
    obtain ⟨n, hn, x, ht, h⟩ := unpack F G h
    obtain ⟨m, -, y, ht', h'⟩ := unpack F G h'
    obtain ⟨hx, hx'⟩ := ht.map b hn hz
    obtain ⟨rfl, rfl⟩ := hx'.unique ht'
    obtain ⟨C, l, r, p, q⟩ := (if n = ∅ then F else G).projects b hk ho hb hfix hfs
      hr hr' hpre hpre' hx h h'
    exact ⟨C, l, r, p, fun i s hs hs' ↦ q i s (ht.untag hs) (ht'.untag hs')⟩

open Classical in
private theorem pack (h : ∃ x ∈ V, (if n = ∅ then F else G).holds V R x)
    (hn : n ∈ ZFSet.omega) : ∃ z ∈ V, (F.sum G).holds V R z := by
  obtain ⟨x, hx, h⟩ := h
  obtain ⟨_, -, S, hS, e, he, A, ha, P, hp, rfl, -⟩ :=
    (if n = ∅ then F else G).stem h (U := V) rfl (omega_subset_aleph1In ZFSet.omega_zero)
  have hL := pair_mem ha hp
  refine ⟨_, pair_mem (pair_mem (pair_mem (trans omega_mem hn) hS) he) hL, n,
    trans omega_mem hn, hn, _, hx, ⟨_, hS, _, he, _, hL, rfl, rfl⟩, ?_⟩
  split at h
  · exact .inl ⟨by assumption, h⟩
  · exact .inr ⟨by assumption, h⟩

/-- Introduce a presentation from the left family. -/
theorem left (h : ∃ x ∈ V, F.holds V R x) : ∃ z ∈ V, (F.sum G).holds V R z :=
  pack F G (n := ∅) (by simpa using h) ZFSet.omega_zero

/-- Introduce a presentation from the right family. -/
theorem right (h : ∃ x ∈ V, G.holds V R x) : ∃ z ∈ V, (F.sum G).holds V R z :=
  pack F G (n := zfNat 1) (by simpa [zfNat_one_ne_empty] using h) (zfNat_mem_omega 1)

end TopologyByExample.Forcing.Book.PresentationFamily
