/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Shades
public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps
public import TopologyByExample.Forcing.Capture.Signs.Small.Basis

/-!
# Numbering labels by their free supports

Choose a countable set of constants sufficient for all the
arrays to be tested. The slot of a label is its index on the
list corresponding to its free support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Origin

open CaptureVertices CaptureFrame

variable {c : Construction V} {Y L A D T P K q p F e i j k t : ZFSet.{u}}

variable {x y z W v : ZFSet.{u}} {l : ℕ → ZFSet.{u}}

variable {R C : ZFSet.{u}} {s : Finset ℕ} {u : ℕ → ZFSet.{u}}

open Germ Partition

variable {E g b : ZFSet.{u}}

theorem common_constants (f : Frame V S X B) (hs : Stored V S B)
    (he : E ∈ V) (hc : IsCountableIn V E) :
    ∃ D, Constants V X B D ∧ ∀ v ∈ E, Germ.Array S B v → ∀ t ∈ S, ∀ n,
      Supported f D t (seq v t n) := by
  let O := code S fun x z ↦ x ∈ f.supp z
  have ho : O ∈ V := trans hs.tests f.occurs.test
  have hx := trans hs.tests f.vertices
  have ht := hs.domain
  have ha := arrays_mem hs
  let Q (v D : ZFSet.{u}) := v ∈ arrays S B → ∀ t ∈ S, ∀ l ∈ ZFSet.omega,
    ∀ x ∈ X, row O x (atLetter v t l) → x ∈ D ∨ row O x t
  have hq : Definable2 V Q := by unfold Q row atLetter; zfdef [def_app, app_mem]
  obtain ⟨D, hd, hdx, hdc, hh⟩ := CaptureTraces.witness_union he hc hx hq fun v _ ↦ by
    by_cases hv : v ∈ arrays S B
    · have hv' := mem_arrays.mp hv
      obtain ⟨D, hd, _, hh⟩ := hv'.support f f.no_constants
      refine ⟨_, trans hs.tests hd.test, hd.sub, hd.count,
        fun _ t ht l hl x hx' ho ↦ ?_⟩
      have hx := f.vertex hx'
      have hr := (row_code (Γ := fun x z ↦ x ∈ f.supp z)
        f.alg.toDomain hx (hv'.name ht hl)).mp ho
      exact (hh _ ht _ hl _ hr).imp_right (row_code f.alg.toDomain hx ht).mpr
    exact ⟨_, empty_mem _, fun _ he ↦ (ZFSet.notMem_empty _ he).elim,
      isCountableIn_empty, fun h ↦ (hv h).elim⟩
  refine ⟨D, ⟨hdx, hs.countable f.alg hd hdc (fun _ hx ↦ f.vertex (hdx hx)), hdc⟩,
    fun v hv hv' t ht n x hx ↦ ?_⟩
  obtain ⟨C, -, hs, ht'⟩ := hh _ hv
  have hx' := f.atom (hv'.seq_mem ht n) hx
  have hx'' := f.vertex hx'
  have h := ht' (mem_arrays.mpr hv') _ ht _ (zfNat_mem_omega n) _ hx'
    ((row_code f.alg.toDomain hx'' (hv'.seq_mem ht n)).mpr hx)
  exact h.imp (fun hy ↦ hs hy) (row_code f.alg.toDomain hx'' ht).mp

/-- The label is at index `i` of the list at its own anchor. -/
def Place (f : Frame V S X B) (D v x i : ZFSet.{u}) := i ∈ ZFSet.omega ∧
  ∃ y ∈ S, y = anchor f D x ∧ row v (ZFSet.pair y i) x

omit [TransitiveModel V] in
theorem place_graph (f : Frame V S X B) (hd : Constants V X B D)
    (hv : Basis S B S v) (hl : ListsAll f S D v) :
    ∃ R ∈ B, ZFSet.IsFunc S ZFSet.omega R ∧
      ∀ x ∈ S, atLetter v (anchor f D x) (apply R x) = x := by
  have a := f.alg
  have hn := f.naturals
  let G z := ∃ x ∈ S, ∃ i ∈ ZFSet.omega, z = ZFSet.pair x i ∧ Place f D v x i
  have hg : Unary S B G := by
    unfold G Place
    trace_def a [anchor_graph f hd, binary_row a hv.mem]
  let R := ZFSet.sep G S
  have sub : R ⊆ ZFSet.prod S ZFSet.omega := by
    intro z hz
    obtain ⟨_, hx, _, hi, rfl, _⟩ := (ZFSet.mem_sep.mp hz).2
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hi⟩
  have hr x (hx : x ∈ S) i : ZFSet.pair x i ∈ R ↔
      i ∈ ZFSet.omega ∧ atLetter v (anchor f D x) i = x := by
    have hu : anchor f D x ∈ S := anchor_mem f hx
    constructor
    · intro h
      obtain ⟨_, _, _, hi, he, _, _, _, he', hh⟩ := (ZFSet.mem_sep.mp h).2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [he'] at hh
      exact ⟨hi, (hv.at_iff hu hi).mp hh⟩
    rintro ⟨hi, he⟩
    exact ZFSet.mem_sep.mpr ⟨a.pair hx (a.nat hi), x, hx, i, hi, rfl, hi,
      _, hu, rfl, (hv.at_iff hu hi).mpr he⟩
  have hf : ZFSet.IsFunc S ZFSet.omega R := by
    refine ⟨sub, fun x hx ↦ ?_⟩
    have hu : anchor f D x ∈ S := anchor_mem f hx
    obtain ⟨n, he⟩ := hl _ hu x hx fun _ hz ↦ in_anchor f hx hz
    refine ⟨_, (hr _ hx _).mpr ⟨zfNat_mem_omega n, he⟩, fun i hi ↦ ?_⟩
    obtain ⟨hi, hi'⟩ := (hr _ hx _).mp hi
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    exact congrArg zfNat (hv.inj hu (a₁ := m) (hi'.trans he.symm))
  exact ⟨_, hg.test, hf, fun _ hx ↦ ((hr _ hx _).mp (graph hf hx)).2⟩

end Origin

end TopologyByExample.Forcing.CaptureSmall
