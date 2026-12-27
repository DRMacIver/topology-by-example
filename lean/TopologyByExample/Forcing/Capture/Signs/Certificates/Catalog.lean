/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Decode
public import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.Model.Naturals

/-!
# A definable catalogue of finite certificates

The numerical tests use only primitive recursive functions. We collect their
values into one finite record. Membership of a given ticket in the catalogue
is absolute and can be tested on configurations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}

open CreatureQSet

namespace Internal

/-- The tuple of numerical parameters for the finite tests. -/
def layout (N M Q W T R Z : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair N M)
    (ZFSet.pair Q (ZFSet.pair (ZFSet.pair W T) (ZFSet.pair R Z)))

/-- The parameters at a given place, order and root. -/
def data (q d j : ℕ) : ZFSet.{u} :=
  layout (zfNat (Num.P j)) (zfNat (w q j)) (zfNat q) (zfNat (volume q j))
    (zfNat (w d j)) (zfNat (q * w 4 j)) (zfNat (2 ^ (q + 1)))

theorem data_in (q d j : ℕ) : data q d j ∈ V :=
  pair_mem (pair_mem (zfNat_mem _) (zfNat_mem _)) (pair_mem (zfNat_mem _)
    (pair_mem (pair_mem (zfNat_mem _) (zfNat_mem _)) (pair_mem (zfNat_mem _) (zfNat_mem _))))

/-- The numeric record indexed by a pair of parameters and a place. -/
def Address (a i x : ZFSet.{u}) : Prop :=
  ∃ q d j : ℕ, a = ZFSet.pair (zfNat q) (zfNat d) ∧ i = zfNat j ∧ x = data q d j

theorem address_def : Definable3 V Address := by
  obtain ⟨π, hπ⟩ := exists_width_of_primrec (V := V) Num.primrec_P
  have hπ' := hπ.mem
  obtain ⟨γ, hγ, hg⟩ := exists_graph_of_primrec (V := V) w_primrec
  obtain ⟨ν, hν, hv⟩ := exists_graph_of_primrec (V := V) volume_primrec
  have hr : Primrec₂ (fun q j ↦ q * w 4 j) :=
    Primrec.nat_mul.comp .fst (w_primrec.comp (.const 4) .snd)
  obtain ⟨ρ, hρ, hr⟩ := exists_graph_of_primrec (V := V) hr
  have hz : Nat.Primrec (fun q ↦ 2 ^ (q + 1)) :=
    Primrec.nat_iff.mp ((Primrec₂.unpaired'.mp Nat.Primrec.pow).comp (.const 2) .succ)
  obtain ⟨ζ, hζ⟩ := exists_width_of_primrec (V := V) hz
  have hζ' := hζ.mem
  let L a i x := ∃ q ∈ ZFSet.omega, ∃ d ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega,
    ∃ N ∈ ZFSet.omega, ZFSet.pair j N ∈ π ∧
    ∃ M ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair q j) M ∈ γ ∧
    ∃ W ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair q j) W ∈ ν ∧
    ∃ T ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair d j) T ∈ γ ∧
    ∃ R ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair q j) R ∈ ρ ∧
    ∃ Z ∈ ZFSet.omega, ZFSet.pair q Z ∈ ζ ∧
    a = ZFSet.pair q d ∧ i = j ∧ x = layout N M q W T R Z
  have hd : Definable3 V L := by unfold L layout; zfdef
  refine hd.of_iff fun _ _ ↦ ?_
  simp only [L, exists_mem_omega, CreatureQSet.Width.pair_iff hπ, hg, hv, hr,
    CreatureQSet.Width.pair_iff hζ, exists_eq_left]
  rfl

variable (V)

/-- The finite tests with all parameters unpacked. -/
def Pass (l t : ZFSet.{u}) : Prop :=
  ∃ N ∈ V, ∃ M ∈ V, ∃ Q ∈ V, ∃ W ∈ V, ∃ T ∈ V, ∃ R ∈ V, ∃ Z ∈ V,
    l = layout N M Q W T R Z ∧ ∃ E ∈ V, ∃ H ∈ V, ∃ U ∈ V, ∃ C ∈ V,
    t = Ticket.bundle E H U C ∧ Shape N M E H U C ∧ Tests V N Q W T R Z E H U C

theorem pass_def : Definable2 V (Pass V) := by
  have ht : Definable3 V fun A B C ↦ HasInjectionIn V A (ZFSet.prod B C) :=
    (definable_hasInjectionIn (V := V)).app (.var 0) (.prod (.var 1) (.var 2))
  unfold Pass layout Ticket.bundle Shape Tests Closed Admits Reg Freq
  zfdef [ht, definable_hasInjectionIn (V := V)]

theorem pass_iff (q d j : ℕ) (t : ZFSet.{u}) :
    Pass V (data q d j) t ↔ ∃ u : Ticket q j, t = u.encode ∧ u.Valid d := by
  constructor
  · rintro ⟨N, _, M, _, Q, _, W, _, T, _, R, _, Z, _, he, E, _, H, _, U, _, C, _, ht, hs, h⟩
    simp only [data, layout, ZFSet.pair_inj] at he
    obtain ⟨⟨rfl, rfl⟩, rfl, ⟨rfl, rfl⟩, rfl, rfl⟩ := he
    obtain ⟨u, rfl, rfl, rfl, rfl, hu⟩ := decode hs
    exact ⟨u, ht, (tests V u d hu).mp h⟩
  · rintro ⟨u, rfl, hu⟩
    exact ⟨_, zfNat_mem _, _, zfNat_mem _, _, zfNat_mem _, _, zfNat_mem _, _, zfNat_mem _, _,
      zfNat_mem _,
      _, zfNat_mem _, rfl, _, pack_pos_in _, _, u.group_in, _, u.graph_in, _, pack_pos_in _,
      rfl, ⟨pack_sub _, (all_pack.mpr (fun _ _ ↦ pack_sub _)), u.graph_func hu.good.mem,
        pack_sub _⟩, (tests V _ _ hu.good.mem).mpr hu⟩

end Internal

/-- The finite certificates indexed by the order, root and place. -/
def Catalog (a i t : ZFSet.{u}) : Prop :=
  ∃ q d j : ℕ, a = ZFSet.pair (zfNat q) (zfNat d) ∧ i = zfNat j ∧
    ∃ u : Ticket q j, t = u.encode ∧ u.Valid d

theorem catalog_def : Definable3 V Catalog := by
  have hd : Definable3 V fun a i t ↦ ∃ x ∈ V, Internal.Address a i x ∧ Internal.Pass V x t := by
    zfdef [Internal.address_def (V := V), Internal.pass_def V]
  refine hd.of_iff fun _ _ ↦ ?_
  constructor
  · rintro ⟨_, _, ⟨q, d, j, he, hi, rfl⟩, h⟩
    exact ⟨q, d, j, he, hi, (Internal.pass_iff V _ _ _ _).mp h⟩
  · rintro ⟨q, d, j, he, hi, h⟩
    exact ⟨_, Internal.data_in q d j, ⟨q, d, j, he, hi, rfl⟩,
      (Internal.pass_iff V _ _ _ _).mpr h⟩

omit [TransitiveModel V] in
theorem catalog_iff (q d j : ℕ) (t : ZFSet.{u}) :
    Catalog (ZFSet.pair (zfNat q) (zfNat d)) (zfNat j) t ↔
      ∃ u : Ticket q j, t = u.encode ∧ u.Valid d := by
  simp [Catalog, ZFSet.pair_inj, zfNat_injective.eq_iff]

end TopologyByExample.Forcing.CaptureSmall
