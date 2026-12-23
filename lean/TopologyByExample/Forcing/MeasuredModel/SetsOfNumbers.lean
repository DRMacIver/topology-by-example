/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointKept.System

/-!
# Arithmetical sets of tuples of natural numbers

Relations between natural numbers which are arithmetical in the real numbers of a transitive model
give sets of pairs and triples in the model, and sets of sets of pairs.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MeasuredModel

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PointKept Encodable

/-- The set of triples `((i, j), k)` in the relation. -/
@[expose] def triples (P : ℕ → ℕ → ℕ → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i j k : ℕ, z = ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat k) ∧
    P i j k) (ZFSet.prod (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega)

/-- The set of pairs in the relation. -/
@[expose] def pairs (P : ℕ → ℕ → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ i j : ℕ, z = ZFSet.pair (zfNat i) (zfNat j) ∧ P i j)
    (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The set of the relations with first index `e`. -/
@[expose] def family (P : ℕ → ℕ → ℕ → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun ρ ↦ ∃ e : ℕ, ρ = pairs (P e)) (ZFSet.powerset (ZFSet.prod ZFSet.omega ZFSet.omega))

variable {P : ℕ → ℕ → ℕ → Prop} {Q : ℕ → ℕ → Prop}

/-- Members of the set of triples. -/
theorem mem_triples {z : ZFSet.{u}} : z ∈ triples P ↔
    ∃ i j k : ℕ, z = ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat k) ∧ P i j k := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨i, j, k, rfl, -⟩
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
    zfNat_mem_omega _⟩

/-- Triples of numbers in the set. -/
theorem triple_mem {i j k : ℕ} :
    ZFSet.pair (ZFSet.pair (zfNat.{u} i) (zfNat j)) (zfNat k) ∈ triples P ↔ P i j k := by
  refine mem_triples.trans ⟨?_, fun h ↦ ⟨_, _, _, rfl, h⟩⟩
  rintro ⟨i', j', k', h1, h⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h1
  obtain ⟨h1, h3⟩ := ZFSet.pair_inj.mp h1
  rwa [zfNat_injective h1, zfNat_injective h2, zfNat_injective h3]

/-- Members of the set of pairs. -/
theorem mem_pairs {z : ZFSet.{u}} :
    z ∈ pairs Q ↔ ∃ i j : ℕ, z = ZFSet.pair (zfNat i) (zfNat j) ∧ Q i j := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨i, j, rfl, -⟩
  exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩

/-- Pairs of numbers in the set. -/
theorem pair_mem {i j : ℕ} : ZFSet.pair (zfNat.{u} i) (zfNat j) ∈ pairs Q ↔ Q i j := by
  refine mem_pairs.trans ⟨?_, fun h ↦ ⟨_, _, rfl, h⟩⟩
  rintro ⟨i', j', h1, h⟩
  obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h1
  rwa [zfNat_injective h1, zfNat_injective h2]

/-- Members of the family. -/
theorem mem_family {ρ : ZFSet.{u}} : ρ ∈ family P ↔ ∃ e : ℕ, ρ = pairs (P e) := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨e, rfl⟩
  exact ZFSet.mem_powerset.mpr ZFSet.sep_subset

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Arithmetical sets of triples belong to the model. -/
theorem triples_mem (h : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ P p.1 p.2.1 p.2.2) :
    triples.{u} P ∈ V := by
  have hA := arithClosed_reals (V := V)
  have hω := omega_mem (M := V)
  obtain ⟨φ, hφ, hp⟩ := exists_graph_of_primrec (V := V) (f := Nat.pair) Primrec₂.natPair
  have hG : natSet.{u} {q | P q.unpair.1 q.unpair.2.unpair.1 q.unpair.2.unpair.2} ∈ V :=
    natSet_mem (h.comp hA (f := fun q : ℕ ↦
      (q.unpair.1, q.unpair.2.unpair.1, q.unpair.2.unpair.2)) (by arith hA [Primrec.unpair]))
  generalize hGe : {q : ℕ | P q.unpair.1 q.unpair.2.unpair.1 q.unpair.2.unpair.2} = G at hG
  have hGm (i j k : ℕ) : Nat.pair i (Nat.pair j k) ∈ G ↔ P i j k := by simp [← hGe]
  have h1 := sep_mem_of_definable (P := fun z ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
    ∃ k ∈ ZFSet.omega.{u}, z = ZFSet.pair (ZFSet.pair i j) k ∧ ∃ q ∈ ZFSet.omega.{u},
      ∃ r ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair j k) q ∈ φ ∧
        ZFSet.pair (ZFSet.pair i q) r ∈ φ ∧ r ∈ natSet G) (by zfdef) (prod_mem (prod_mem hω hω) hω)
  refine Eq.mp (congrArg (· ∈ V) ?_) h1
  ext z
  rw [mem_triples, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, i, hi, j, hj, k, hk, rfl, q, hq, r, hr, h1, h2, h3⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
    obtain ⟨r, rfl⟩ := mem_omega_iff.mp hr
    rw [hp] at h1
    subst h1
    rw [hp] at h2
    exact ⟨i, j, k, rfl, (hGm _ _ _).mp (h2 ▸ zfNat_mem_natSet.mp h3)⟩
  · rintro ⟨i, j, k, rfl, h⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
      zfNat_mem_omega _⟩, _, zfNat_mem_omega i, _, zfNat_mem_omega j, _, zfNat_mem_omega k, rfl, _,
      zfNat_mem_omega _, _, zfNat_mem_omega _, (hp _ _ _).mpr rfl, (hp _ _ _).mpr rfl,
      zfNat_mem_natSet.mpr ((hGm _ _ _).mpr h)⟩

/-- Arithmetical families of relations belong to the model. -/
theorem family_mem (h : Ar (reals V) fun p : ℕ × ℕ × ℕ ↦ P p.1 p.2.1 p.2.2) :
    family.{u} P ∈ V := by
  have hω := omega_mem (M := V)
  have hT := triples_mem h
  have hsec (e : ℕ) : pairs.{u} (P e) ∈ V := by
    have he : zfNat.{u} e ∈ V := trans hω (zfNat_mem_omega e)
    have h1 := sep_mem_of_definable (P := fun z ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ a ∈ ZFSet.omega.{u},
      z = ZFSet.pair m a ∧ ZFSet.pair (ZFSet.pair (zfNat e) m) a ∈ triples P) (by zfdef)
      (prod_mem hω hω)
    refine Eq.mp (congrArg (· ∈ V) ?_) h1
    ext z
    rw [mem_pairs, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, m, hm, a, ha, rfl, h⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact ⟨m, a, rfl, triple_mem.mp h⟩
    · rintro ⟨m, a, rfl, h⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, _, zfNat_mem_omega m,
        _, zfNat_mem_omega a, rfl, triple_mem.mpr h⟩
  have h1 := sep_mem_of_definable (P := fun ρ ↦ ∃ e ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u},
    ∀ a ∈ ZFSet.omega.{u}, (ZFSet.pair m a ∈ ρ ↔
      ZFSet.pair (ZFSet.pair e m) a ∈ triples P)) (by zfdef) (powersetIn_mem (prod_mem hω hω))
  refine Eq.mp (congrArg (· ∈ V) ?_) h1
  ext ρ
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hω hω), mem_family]
  constructor
  · rintro ⟨⟨-, hρ⟩, e, he, h⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    refine ⟨e, ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩⟩
    · obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hρ hz)
      have h2 := (h m hm a ha).mp hz
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact pair_mem.mpr (triple_mem.mp h2)
    · obtain ⟨m, a, rfl, h2⟩ := mem_pairs.mp hz
      exact (h _ (zfNat_mem_omega m) _ (zfNat_mem_omega a)).mpr (triple_mem.mpr h2)
  · rintro ⟨e, rfl⟩
    refine ⟨⟨hsec e, ZFSet.sep_subset⟩, _, zfNat_mem_omega e, fun m hm a ha ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    rw [pair_mem, triple_mem]

/-- Arithmetical sets of pairs belong to the model. -/
theorem pairs_mem (h : Ar (reals V) fun p : ℕ × ℕ ↦ Q p.1 p.2) : pairs.{u} Q ∈ V := by
  have hA := arithClosed_reals (V := V)
  exact trans (family_mem (P := fun _ ↦ Q) (h.comp hA (f := fun p : ℕ × ℕ × ℕ ↦ p.2)
    (by arith hA))) (mem_family.mpr ⟨0, rfl⟩)

end TopologyByExample.Forcing.MeasuredModel
