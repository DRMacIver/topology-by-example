/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Pairing
public import TopologyByExample.Forcing.HechlerSplitting.Combine
public import TopologyByExample.Forcing.HechlerIteration.Centring
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements

/-!
# Single-bit stages of a finite support iteration

The codes 1 and 2 are atoms, and all remaining codes denote the weakest condition. The
generic chooses exactly one atom, and exchanging the two atoms transports generics.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Coin

open TransitiveModel Hechler

/-- The order with atoms 1 and 2. -/
def Le (i j : ZFSet.{u}) : Prop :=
  (j = zfNat 1 → i = zfNat 1) ∧ (j = zfNat 2 → i = zfNat 2)

/-- When `change` holds, swap the two atomic codes. -/
def Match (change : Prop) (i j : ZFSet.{u}) : Prop :=
  (change → ((i = zfNat 1 ↔ j = zfNat 2) ∧ (i = zfNat 2 ↔ j = zfNat 1))) ∧ (¬change → i = j)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {B : Book M}
  {β R S O i j g : ZFSet.{u}} {change : Prop}

/-- A relation presenting the two-atom order. -/
def Order (O R : ZFSet.{u}) : Prop :=
  ∀ i ∈ O, ∀ j ∈ O, ZFSet.pair i j ∈ R ↔ Le i j

private theorem diff : zfNat.{u} 1 ≠ zfNat 2 :=
  fun h ↦ absurd (zfNat_injective h) (by decide)

private theorem two : zfNat.{u} 2 ≠ ∅ :=
  fun h ↦ absurd (zfNat_injective (show zfNat.{u} 2 = zfNat 0 from h)) (by decide)

theorem Match.symm (h : Match change i j) : Match change j i :=
  ⟨fun hc ↦ ⟨(h.1 hc).2.symm, (h.1 hc).1.symm⟩, fun hc ↦ (h.2 hc).symm⟩

theorem Match.refl (h : ¬change) (i : ZFSet.{u}) : Match change i i :=
  ⟨fun hc ↦ (h hc).elim, fun _ ↦ rfl⟩

theorem Match.swap (h : change) : Match.{u} change (zfNat 1) (zfNat 2) :=
  ⟨fun _ ↦ ⟨iff_of_true rfl rfl, iff_of_false diff diff.symm⟩, fun hn ↦ (hn h).elim⟩

theorem total (hw : ZFSet.omega ⊆ O) (change : Prop) (hi : i ∈ O) :
    ∃ j ∈ O, Match change i j := by
  by_cases hc : change
  · by_cases h₁ : i = zfNat 1
    · exact ⟨_, hw (zfNat_mem_omega 2), h₁.symm ▸ Match.swap hc⟩
    by_cases h₂ : i = zfNat 2
    · exact ⟨_, hw (zfNat_mem_omega 1), h₂.symm ▸ (Match.swap hc).symm⟩
    exact ⟨i, hi, fun _ ↦ ⟨iff_of_false h₁ h₂, iff_of_false h₂ h₁⟩, fun _ ↦ rfl⟩
  exact ⟨i, hi, Match.refl hc i⟩

theorem Order.transport (hr : Order O R) (hs : Order O S) (hp : IsPre O S)
    (hw : ZFSet.omega ⊆ O) (change : Prop) : Pairing.Transport O R S (Match change) := by
  refine Pairing.Transport.of_le hp (fun _ ↦ total hw change)
    fun i hi j hj hm k hk l hl hn he ↦ (hs _ hj _ hl).mpr ?_
  have h := (hr _ hi _ hk).mp he
  by_cases hc : change
  · exact ⟨fun hl ↦ (hm.1 hc).2.mp (h.2 ((hn.1 hc).2.mpr hl)),
      fun hl ↦ (hm.1 hc).1.mp (h.1 ((hn.1 hc).1.mpr hl))⟩
  rwa [← hm.2 hc, ← hn.2 hc]

/-- The dense set formed by the two atoms. -/
abbrev atoms : ZFSet.{u} := {zfNat 1, zfNat 2}

private theorem atoms_mem : atoms.{u} ∈ V :=
  insert_mem (zfNat_mem 1) (singleton_mem (zfNat_mem 2))

private theorem atom_sub : atoms.{u} ⊆ ZFSet.omega := by
  intro x hx
  rcases ZFSet.mem_pair.mp hx with rfl | rfl <;> exact zfNat_mem_omega _

private theorem dense (h : Order O R) (hw : ZFSet.omega ⊆ O) :
    ∀ i ∈ O, ∃ j ∈ atoms, ZFSet.pair j i ∈ R := by
  intro i hi
  by_cases e : i = zfNat 1
  · exact ⟨i, ZFSet.mem_pair.mpr (.inl e), (h i hi i hi).mpr ⟨id, id⟩⟩
  exact ⟨_, ZFSet.mem_pair.mpr (.inr rfl), (h _ (hw (zfNat_mem_omega 2)) i hi).mpr
    ⟨fun he ↦ (e he).elim, fun _ ↦ rfl⟩⟩

theorem Order.opposite (h : Order O R) (hw : ZFSet.omega ⊆ O) (hg : IsGenericSet V O R g) :
    zfNat 2 ∈ g ↔ zfNat 1 ∉ g := by
  constructor
  · intro h₂ h₁
    obtain ⟨k, hk, hk₁, hk₂⟩ := hg.dir _ h₁ _ h₂
    exact diff (((h _ (hg.sub hk) _ (hg.sub h₁)).mp hk₁).1 rfl |>.symm.trans
      (((h _ (hg.sub hk) _ (hg.sub h₂)).mp hk₂).2 rfl))
  intro hn
  obtain ⟨x, hx, ha⟩ := hg.meets _ atoms_mem (dense h hw)
  rcases ZFSet.mem_pair.mp ha with rfl | rfl
  exacts [(hn hx).elim, hx]

theorem Order.centred (h : Order O R) (hr : R ∈ V) (hw : ZFSet.omega ⊆ O) :
    IsCentring V O R atoms R where
  index_mem := atoms_mem
  mem := hr
  countable := isCountableIn_of_subset atoms_mem omega_mem atom_sub isCountableIn_omega
  total := dense h hw
  nonempty i hi := ⟨i, hw (atom_sub hi), (h _ (hw (atom_sub hi)) _ (hw (atom_sub hi))).mpr
    ⟨id, id⟩⟩
  directed i hi _ _ _ _ h1 h2 := ⟨i, hw (atom_sub hi),
    (h _ (hw (atom_sub hi)) _ (hw (atom_sub hi))).mpr ⟨id, id⟩, h1, h2⟩

/-- A stage using the two-atom order. -/
def Stage (B : Book M) {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) :=
  ∀ G, IsGeneric (B.poset (B.index_lt hβ)) G → Order (aleph1In M.carrier) (B.rel hβ G)

theorem Stage.good {hβ : β ∈ aleph2In M.carrier} (h : Stage B hβ) : B.Good β := by
  have hi := B.index_lt hβ
  have hf := Book.name_mem (B := B) hβ
  have hp : FSIsPreorder M.carrier β (fsIterLe M.carrier B.f β) (apply B.f β) := by
    refine (fsIter_isPreorder_iff M B.mem B.func hi hf).mpr fun G hg ↦
      ⟨fun i h' ↦ (h G hg _ h' _ h').mpr ⟨id, id⟩, fun i h' ↦
        (h G hg _ h' _ (omega_subset_aleph1In ZFSet.omega_zero)).mpr
          ⟨fun he ↦ (zfNat_one_ne_empty he.symm).elim, fun he ↦ (two he.symm).elim⟩,
        fun i j k hij hjk ↦ ?_⟩
    obtain ⟨hi, hj, -⟩ := mem_fsEvalRel.mp hij
    have hk := (mem_fsEvalRel.mp hjk).2.1
    obtain ⟨a, b⟩ := (h G hg _ hi _ hj).mp hij
    obtain ⟨c, d⟩ := (h G hg _ hj _ hk).mp hjk
    exact (h G hg _ hi _ hk).mpr ⟨a ∘ c, b ∘ d⟩
  refine ⟨hp, (fsIter_isCCC_iff M B.mem B.func hi hf hp
    (fsIter_hasCCC M B.mem B.func β hi)).mpr fun G hg ↦ ?_⟩
  let P := fsStagePoset M B.mem B.func hi hf hp hg
  exact isSigmaCentredIn_implies_hasCCC _ (((h G hg).centred P.le_mem
    omega_subset_aleph1In).isSigmaCentredIn rfl rfl)

end TopologyByExample.Forcing.Coin
