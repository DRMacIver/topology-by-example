/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Copies
public import TopologyByExample.Forcing.ProperIteration.Masters
import TopologyByExample.Forcing.ThinSets.Joint.Masters
import TopologyByExample.Forcing.NoNewReals.Masters

/-!
# The proper isomorphism condition for the labelling order

The master for a pair of models is the union of a directed family
meeting all dense sets of the first model, together with its image
in the second. An index is a set of hereditarily countable tags.
Thus any active index shared by the two unions is fixed by the
isomorphism, and the two orders on the branches agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel FarRelationRows ProperIteration TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I θ K L h D E p q : ZFSet.{u}} {hI : I ∈ V}

local notation "HC" => heredCardLtIn V (aleph1In V)

private theorem mark_hc (hs : ∀ i ∈ I, i ⊆ HC) {v : ZFSet.{u}}
    (hv : v ∈ marks I (aleph1In V)) : v ∈ HC := by
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hv
  obtain ⟨i, hi, hai⟩ := ZFSet.mem_sUnion.mp ha
  exact pair_mem_heredCardLtIn aleph1In_mem isRegularCardinalIn_aleph1In omega_mem_aleph1In
    (hs i hi hai) (ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In hb)

private theorem copy_unions (hs : ∀ i ∈ I, i ⊆ HC) (H : IsoPair V θ K L h)
    (hD : Systems hI D) (hK : D ⊆ K) (hE : Systems hI E)
    (he : ∀ t, t ∈ E ↔ ∃ r ∈ D, apply h r = t) :
    Copies I (ZFSet.sUnion D) (ZFSet.sUnion E) ∧ Copies I (ZFSet.sUnion E) (ZFSet.sUnion D) := by
  have sub {i v} (hv : ZFSet.pair i v ∈ ZFSet.sUnion D) : i ∈ K := by
    obtain ⟨r, hr, ha⟩ := ZFSet.mem_sUnion.mp hv
    exact (H.model₁.unpair (H.model₁.countable_subset (hK hr)
      (mem_prep.mp (hD.sub hr)).2.2.1 ha)).1
  have move {j v} : ZFSet.pair j v ∈ ZFSet.sUnion E ↔
      ∃ i ∈ K, apply h i = j ∧ ZFSet.pair i v ∈ ZFSet.sUnion D := by
    constructor
    · intro hv
      obtain ⟨t, ht, ha⟩ := ZFSet.mem_sUnion.mp hv
      obtain ⟨r, hr, rfl⟩ := (he _).mp ht
      obtain ⟨-, hrsub, hc, -⟩ := mem_prep.mp (hD.sub hr)
      obtain ⟨a, hz, hpair⟩ := (H.mem_image (hK hr) hc).mp ha
      obtain ⟨i, -, w, hw, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp (hrsub hz)).1
      obtain ⟨hi, hw'⟩ := H.model₁.unpair (H.model₁.countable_subset (hK hr) hc hz)
      rw [H.map_pair hi hw', H.fix hw' (mark_hc hs hw)] at hpair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      exact ⟨i, hi, rfl, ZFSet.mem_sUnion.mpr ⟨r, hr, hz⟩⟩
    rintro ⟨i, hi, rfl, hv⟩
    have hc := mark_hc hs (pair_mem_records.mp (hD.records_sub hv)).2.1
    obtain ⟨r, hr, ha⟩ := ZFSet.mem_sUnion.mp hv
    have ht := (mem_prep.mp (hD.sub hr)).2.2.1
    have hk := (H.model₁.unpair (H.model₁.countable_subset (hK hr) ht ha)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, (he _).mpr ⟨r, hr, rfl⟩, (H.mem_image (hK hr) ht).mpr
      ⟨_, ha, by rw [H.map_pair hi hk, H.fix hk hc]⟩⟩
  have list (i) (hi : i ∈ K) (v) :
      ZFSet.pair i v ∈ ZFSet.sUnion D ↔ ZFSet.pair (apply h i) v ∈ ZFSet.sUnion E := by
    rw [move]
    exact ⟨fun hv ↦ ⟨i, hi, rfl, hv⟩, fun ⟨j, hj, hji, hv⟩ ↦ H.inj hj hi hji ▸ hv⟩
  constructor
  · rintro i hi ⟨a, ha, rfl⟩
    have hv := ((parts (hD.records_sub ha)).2.2.2 ▸ ha :
      ZFSet.pair (fst a) (snd a) ∈ ZFSet.sUnion D)
    have hk := sub hv
    have hj := (pair_mem_records.mp (hE.records_sub ((list _ hk _).mp hv))).1
    refine ⟨_, hj, ?_, list _ hk⟩
    rintro ⟨b, hb, he⟩
    have hw := ((parts (hE.records_sub hb)).2.2.2 ▸ hb :
      ZFSet.pair (fst b) (snd b) ∈ ZFSet.sUnion E)
    rw [he] at hw
    obtain ⟨j, hjK, hji, hbj⟩ := move.mp hw
    have hjI := (pair_mem_records.mp (hD.records_sub hbj)).1
    have hj' := ThinSets.IdealFamily.index_eq H hjK (hji.symm ▸ hk) (hs _ hjI)
      (hji.symm ▸ hs _ hi)
    exact (congrArg (apply h) (hj'.trans hji).symm).trans hji
  rintro j hj ⟨b, hb, rfl⟩
  have hw := ((parts (hE.records_sub hb)).2.2.2 ▸ hb :
    ZFSet.pair (fst b) (snd b) ∈ ZFSet.sUnion E)
  obtain ⟨i, hk, hi, hv⟩ := move.mp hw
  have hi' := (pair_mem_records.mp (hD.records_sub hv)).1
  refine ⟨_, hi', ?_, fun v ↦ by rw [← hi]; exact (list _ hk v).symm⟩
  rintro ⟨a, ha, he⟩
  have ht := ((parts (hD.records_sub ha)).2.2.2 ▸ ha :
    ZFSet.pair (fst a) (snd a) ∈ ZFSet.sUnion D)
  rw [he] at ht
  exact (ThinSets.IdealFamily.index_eq H hk (hi.symm ▸ sub ht) (hs _ hi')
    (hi.symm ▸ hs _ hj)).trans hi

/-- For indices consisting of hereditarily countable tags, the preparation
satisfies the proper isomorphism condition. -/
theorem pic (hI : I ∈ V) (hs : ∀ i ∈ I, i ⊆ HC) : IsPicIn V (prep hI) := by
  apply HasPairedMasters.isPicIn
  intro θ K L h H hp hpf hl hlf p hpp hpk
  obtain ⟨D, hD, hpd⟩ := NoNewReals.exists_directed_meeting (P := prep hI) H.model₁ hp hl hpk hpp
  have hK : D ⊆ K := fun _ h ↦ (ZFSet.mem_inter.mp (hD.sub h)).2
  have hx : Systems hI D :=
    ⟨fun _ h ↦ (ZFSet.mem_inter.mp (hD.sub h)).1, hD.directed⟩
  have hc := isCountableIn_of_subset hD.mem H.left.1 hK H.left.2.1
  let E := ZFSet.sep (fun t ↦ ∃ r ∈ D, ZFSet.pair r t ∈ h) L
  have hm : E ∈ V := by
    have hdm := hD.mem
    have := H.map_mem
    exact sep_mem_of_definable (by zfdef) H.right.1
  have hd := isCountableIn_of_subset hm H.right.1 ZFSet.sep_subset H.right.2.1
  have he t : t ∈ E ↔ ∃ r ∈ D, apply h r = t := by
    unfold E
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, r, hr, ha⟩
      exact ⟨r, hr, (H.pair_mem_iff.mp ha).2⟩
    rintro ⟨r, hr, rfl⟩
    exact ⟨H.image (hK hr), r, hr, H.pair_mem (hK hr)⟩
  have ht {a b} (ha : a ∈ D) (hb : b ∈ D) (hab : (prep hI).Le a b) :
      (prep hI).Le (apply h a) (apply h b) := by
    have h₁ := hK ha
    have h₂ := hK hb
    have ht := (H.transfer (PureDelta0.pair_mem 0 1 2)
      (ρ := fun | 0 => a | 1 => b | _ => (prep hI).le)
      (by rintro (_ | _ | _) <;> assumption)).mp hab
    change ZFSet.pair (apply h a) (apply h b) ∈ (prep hI).le
    rwa [← hlf]
  have hy : Systems hI E := by
    refine ⟨fun t ht ↦ ?_, fun a ha b hb ↦ ?_⟩
    · obtain ⟨r, hr, rfl⟩ := (he _).mp ht
      exact hpf ▸ (H.mem_iff (hK hr) hp).mp (hx.sub hr)
    obtain ⟨x, h₁, rfl⟩ := (he _).mp ha
    obtain ⟨y, h₂, rfl⟩ := (he _).mp hb
    obtain ⟨z, hz, hzx, hzy⟩ := hD.directed x h₁ y h₂
    exact ⟨_, (he _).mpr ⟨z, hz, rfl⟩, ht hz h₁ hzx, ht hz h₂ hzy⟩
  obtain ⟨h₁, h₂⟩ := copy_unions hs H hx hK hy he
  obtain ⟨hlx, hly⟩ := compatible_of_copies (hx.mem hD.mem hc) (hy.mem hm hd) h₂ h₁
  refine ⟨_, hlx.trans (hx.le hD.mem hc hpd), fun A hA hs ha ↦ ?_⟩
  obtain ⟨r, hr, hrA, -⟩ := hD.meets A hA hs ha p hpd
  exact ⟨r, hrA, hK hr, hlx.trans (hx.le hD.mem hc hr),
    hly.trans (hy.le hm hd ((he _).mpr ⟨r, hr, rfl⟩))⟩

end TopologyByExample.Forcing.FreeBranches
