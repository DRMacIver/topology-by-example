/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Code
public import TopologyByExample.Forcing.Capture.Signs.Small.Pack

/-!
# A certificate with explicit exceptional columns

When several parameters are considered at once, we select one certificate and one
exceptional set at each place. Both are coded by finite configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open CreatureQSet

variable {q d j n m : ℕ}

/-- Row indices for the certificate at `j` of order `q`. -/
abbrev Index (q j : ℕ) := Fin (w q j)

/-- The columns at a given place. -/
abbrev Col (j : ℕ) := Fin (Num.P j)

/-- A certificate together with an exceptional set for the live rows. -/
structure Ticket (q j : ℕ) extends Code (Index q j) (Col j) where
  /-- Exceptional columns. -/
  exc : Finset (Col j)

namespace Ticket

variable {u : Ticket q j} {C : Finset (Index q j)}

/-- The code has the specified quality and the chosen exceptions suffice. -/
structure Valid (u : Ticket q j) (d : ℕ) : Prop where
  /-- Quality of the underlying list. -/
  good : u.toCode.Good q d j
  /-- Size bound for the exceptional set. -/
  bound : u.exc.card ≤ q * w 4 j
  /-- The live rows already realize all the required prescriptions. -/
  regular : u.toCode.Regular q u.live u.exc

/-- Supply exceptional columns for a code. -/
theorem valid_of_good {v : Code (Index q j) (Col j)} (h : v.Good q d j) :
    ∃ D, Valid ⟨v, D⟩ d := by
  obtain ⟨D, hd, hr⟩ := h.regular v.live (Finset.Subset.refl _)
    (Nat.le_mul_of_pos_right _ (w_pos _ _))
  exact ⟨D, h, hd, hr⟩

/-- Passing to a large sublist again gives a ticket. -/
theorem Valid.restrict (h : u.Valid d) (hj : d + 1 ≤ j) (hs : C ⊆ u.live)
    (hc : u.live.card ≤ C.card * w (d + 1) j) :
    ∃ D, Valid {u with live := C, exc := D} (d + 1) :=
  valid_of_good (h.good.restrict hj hs hc)

end Ticket

namespace Code

variable (u : Code (Fin m) (Fin n))

/-- The small alphabet as a set of hereditarily finite sets. -/
def group : ZFSet.{u} := pack (pack pos) u.book

/-- The graph of the row list. -/
def graph : ZFSet.{u} :=
  pack (fun i ↦ ZFSet.pair (pos i) (pack pos (u.row i))) Finset.univ

theorem group_in : u.group ∈ V := pack_in fun _ _ ↦ pack_pos_in _

theorem graph_in : u.graph ∈ V :=
  pack_in fun i _ ↦ pair_mem (trans omega_mem (pos_omega i)) (pack_pos_in _)

theorem group_mem (h : Domain S) : u.group ∈ S :=
  pack_mem h fun _ _ ↦ pack_mem h fun i _ ↦ h.nat (pos_omega i)

theorem graph_mem (h : Domain S) : u.graph ∈ S :=
  pack_mem h fun i _ ↦ h.pair (h.nat (pos_omega i)) (pack_mem h fun a _ ↦ h.nat (pos_omega a))

theorem group_size : size u.group.{u} = u.book.card := pack_size (pack_inj pos_inj) _

theorem mem_group {x : ZFSet.{u}} : x ∈ u.group ↔ ∃ A ∈ u.book, pack pos A = x := mem_pack

theorem mem_group_iff {s : Finset (Fin n)} : pack pos.{u} s ∈ u.group ↔ s ∈ u.book :=
  mem_pack_iff (pack_inj pos_inj)

theorem pair_graph {x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ u.graph ↔ ∃ i, x = pos i ∧ y = pack pos (u.row i) := by
  rw [graph, mem_pack]
  simp [ZFSet.pair_inj, eq_comm]

theorem pair_graph_iff {i : Fin m} {y : ZFSet.{u}} :
    ZFSet.pair (pos i) y ∈ u.graph ↔ y = pack pos (u.row i) := by
  simp [pair_graph, pos_inj.eq_iff]

theorem graph_func (h : ∀ i, u.row i ∈ u.book) : ZFSet.IsFunc (zfNat.{u} m) u.group u.graph := by
  constructor
  · intro z hz
    obtain ⟨i, _, rfl⟩ := mem_pack.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨pos_mem i, u.mem_group_iff.mpr (h i)⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := mem_pos.mp hx
    exact ⟨_, u.pair_graph_iff.mpr rfl, fun y hy ↦ u.pair_graph_iff.mp hy⟩

end Code

namespace Ticket

variable (u : Ticket q j)

/-- Pack four finite sets into one configuration. -/
def bundle (E H U B : ZFSet.{u}) := ZFSet.pair E (ZFSet.pair H (ZFSet.pair U B))

/-- The hereditarily finite code of the ticket. -/
def encode : ZFSet.{u} := bundle (pack pos u.exc) u.group u.graph (pack pos u.live)

theorem encode_in : u.encode ∈ V :=
  pair_mem (pack_pos_in _) (pair_mem u.group_in (pair_mem u.graph_in (pack_pos_in _)))

theorem encode_mem (h : Domain S) : u.encode ∈ S :=
  h.pair (pack_mem h fun a _ ↦ h.nat (pos_omega a)) (h.pair (u.group_mem h)
    (h.pair (u.graph_mem h) (pack_mem h fun i _ ↦ h.nat (pos_omega i))))

theorem encode_inj : Function.Injective (encode.{u} (q := q) (j := j)) := by
  intro u v he
  obtain ⟨he, hF⟩ := ZFSet.pair_inj.mp he
  obtain ⟨hH, hF⟩ := ZFSet.pair_inj.mp hF
  obtain ⟨hU, hB⟩ := ZFSet.pair_inj.mp hF
  have hr : u.row = v.row := by
    funext i
    apply pack_inj (pos_inj.{u})
    apply (v.pair_graph_iff (i := i)).mp
    rw [← hU]
    exact u.pair_graph_iff.mpr rfl
  have ha := pack_inj pos_inj he
  have hb := pack_inj pos_inj hB
  have hc := pack_inj (pack_inj pos_inj) hH
  cases u with | mk u _ => cases v with | mk v _ =>
    cases u; cases v; congr

end Ticket

end TopologyByExample.Forcing.CaptureSmall
