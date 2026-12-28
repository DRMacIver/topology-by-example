/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Set.Finite.Lattice
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Delta
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Lift
public import TopologyByExample.OpenProblems.Resolved.TreeIncidence.Rare
import TopologyByExample.Forcing.Combinatorics.DeltaSystem

/-!
# A double Δ-system with numbered tokens

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Incidence

open TransitiveModel PureDelta0

open CoherentTree

/-- The entries of a condition, unpacked. -/
def Entry (p s a n : Z) : Prop := ZFSet.pair (ZFSet.pair s a) n ∈ p

/-- A family thinned so that both tokens and deviations have fixed pairwise
intersections. The nonroot tokens have a uniform finite enumeration. -/
structure Packet (K : Set Z) (X B A u v : Z) (k : ℕ) (g : ℕ → Z) : Prop where
  /-- An internal family. -/
  mem : A ∈ K
  /-- It is still uncountable. -/
  large : ¬ IsCountableIn K A
  /-- All conditions are finite. -/
  fin : ∀ p ∈ A, IsFiniteIn K p
  /-- All tokens are on the selected sites. -/
  sub : ∀ p ∈ A, p ⊆ Tokens X
  /-- Token root. -/
  root : u ∈ K
  /-- Token intersection. -/
  common : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → p ∩ q = u
  /-- Deviation root. -/
  bits : v ∈ K
  /-- Repeated deviations are in the root. -/
  overlap : ∀ p ∈ A, ∀ q ∈ A, p ≠ q → ∀ z, Deviation B p z → Deviation B q z → z ∈ v
  /-- Root deviations occur in every member. -/
  share : ∀ p ∈ A, ∀ z ∈ v, Deviation B p z
  /-- The coordinate maps belong to the model. -/
  numbered : ∀ i, g i ∈ K
  /-- The numbering is functional. -/
  unique : ∀ i p y z, ZFSet.pair p y ∈ g i → ZFSet.pair p z ∈ g i → y = z
  /-- Every token outside the root is covered. -/
  cover : ∀ p ∈ A, ∀ y ∈ p, y ∉ u → ∃ i < k, ZFSet.pair p y ∈ g i

variable {K : Set Z} [TransitiveModel K] {X B A u v S κ f r : Z} {k : ℕ} {g : ℕ → Z}

private theorem other (ha : A ∈ K) (hu : ¬ IsCountableIn K A) (p : Z) :
    ∃ q ∈ A, q ≠ p :=
  (rare_single ha (P := fun q ↦ q = p) (fun _ _ _ _ h h' ↦ h.trans h'.symm)).avoid ha
    (fun _ h ↦ h) hu

/-- Every condition contains the common root. -/
theorem Packet.root_sub (d : Packet K X B A u v k g) {p : Z} (hp : p ∈ A) : u ⊆ p := by
  obtain ⟨q, hq, hn⟩ := other d.mem d.large p
  rw [← d.common _ hp _ hq hn.symm]
  exact fun _ h ↦ (ZFSet.mem_inter.mp h).1

/-- The token root is finite. -/
theorem Packet.root_fin (d : Packet K X B A u v k g) : IsFiniteIn K u := by
  obtain ⟨p, hp, -⟩ := other d.mem d.large ∅
  exact isFiniteIn_of_subset d.root (trans d.mem hp) (d.root_sub hp) (d.fin _ hp)

/-- Every root token is a token on the chosen sites. -/
theorem Packet.root_tokens (d : Packet K X B A u v k g) : u ⊆ Tokens X := by
  obtain ⟨p, hp, -⟩ := other d.mem d.large ∅
  exact fun _ h ↦ d.sub p hp (d.root_sub hp h)

omit [TransitiveModel K] in
/-- The deviations of a finite condition form a finite set. -/
theorem finite_deviations {p : Z} (hf : IsFiniteIn K p)
    (hs : p ⊆ Tokens (Sites S κ f r))
    (h : ∀ s ∈ S, {z | z ∈ s ∧ z ∉ B}.Finite) : {z | Deviation B p z}.Finite := by
  classical
  have hex (y) (hy : y ∈ p) : ∃ s ∈ S, ∃ a n, y = ZFSet.pair (ZFSet.pair s a) n := by
    obtain ⟨x, hx, n, -, rfl⟩ := ZFSet.mem_prod.mp (hs hy)
    obtain ⟨s, hss, a, -, rfl⟩ := ZFSet.mem_prod.mp (site_subset hx)
    exact ⟨_, hss, _, _, rfl⟩
  choose! s hS a n he using hex
  apply ((IsFiniteIn.finite hf).biUnion (fun y hy ↦ h _ (hS y hy))).subset
  rintro z ⟨hz, y, hy, x, m, rfl, t, b, rfl, hzt⟩
  have eq := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (he _ hy)).1).1
  exact Set.mem_iUnion₂.mpr ⟨_, hy, eq ▸ hzt, hz⟩

/-- Thin twice and number the remaining nonroot tokens. -/
theorem packet_of_uncountable (hS : S ∈ K) (hx : Sites S κ f r ∈ K) (hb : B ∈ K)
    (hd : ∀ s ∈ S, {z | z ∈ s ∧ z ∉ B}.Finite)
    (ha : A ∈ K) (hs : ∀ p ∈ A, p ⊆ Tokens (Sites S κ f r))
    (hf : ∀ p ∈ A, IsFiniteIn K p) (hu : ¬ IsCountableIn K A) :
    ∃ C ⊆ A, ∃ u v k g, Packet K (Sites S κ f r) B C u v k g := by
  obtain ⟨D, hD, hda, hdu, u, hu', hc⟩ := delta_system_lemma ha hu hf
  have hm (p) (hp : p ∈ D) (z) (hz : Deviation B p z) : z ∈ ZFSet.sUnion S := by
    obtain ⟨-, _, ht, _, _, rfl, _, _, rfl, hz⟩ := hz
    exact ZFSet.mem_sUnion.mpr ⟨_, (site.mp (ZFSet.pair_mem_prod.mp (hs p (hda hp) ht)).1).1, hz⟩
  obtain ⟨E, hE, hed, heu, v, hv, hv'⟩ := delta_deviations hD hdu hb (sUnion_mem hS) hm
    (fun p hp ↦ finite_deviations (hf p (hda hp)) (hs p (hda hp)) hd)
  obtain ⟨k, g, C, hC, hce, hcu, hg, hi, -, he⟩ := exists_numbering
    (prod_mem hx omega_mem) hE hu' heu (fun p hp ↦ hf p (hda (hed hp)))
    (fun p hp ↦ hs p (hda (hed hp)))
  have hcd : C ⊆ D := fun _ h ↦ hed (hce h)
  have hca : C ⊆ A := fun _ h ↦ hda (hcd h)
  refine ⟨C, hca, u, v, k, g, hC, hcu, fun p hp ↦ hf p (hca hp), fun p hp ↦ hs p (hca hp),
    hu', fun p hp q hq ↦ hc p (hcd hp) q (hcd hq), hv,
    fun p hp q hq h ↦ (hv' p (hce hp) q (hce hq) h).1, ?_, hg, hi, he⟩
  intro p hp
  obtain ⟨q, hq, hn⟩ := other hC hcu p
  exact (hv' p (hce hp) q (hce hq) hn.symm).2

end TopologyByExample.Forcing.Incidence
