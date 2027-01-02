/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Relabel
public import TopologyByExample.Forcing.Internal.RelabelSeparation
public import TopologyByExample.Forcing.Internal.Frechet
public import TopologyByExample.Forcing.Internal.Alternatives

/-!
# Sequences on a relabelled space

A single calculation transports convergence for sequences in arbitrary
subsets along arbitrary sets of natural numbers. This also covers the two
complementary sets of indices in the βℕ test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Relabel

open TransitiveModel Internal

variable {M : Set ZFSet.{u}} [TransitiveZF M] {X τ A B U V x y f : ZFSet.{u}} (e : Relabel M X)
variable (h : τ ∈ powersetIn M (powersetIn M X))
include h

theorem sequence_mem (ha : A ∈ powersetIn M X) (hf : f ∈ funsIn M ZFSet.omega A)
    (hx : x ∈ ZFSet.omega) (hu : U ∈ τ) :
    apply ((e.part ha).sequence f) x ∈ e.image U ↔ apply f x ∈ U := by
  rw [(e.part ha).sequence_apply hf hx]
  exact e.label_part (e.sub ha ((e.part ha).sequence_point hf hx)) (e.power.sub h hu)

theorem converges (ha : A ∈ powersetIn M X) (hf : f ∈ funsIn M ZFSet.omega A)
    (hb : B ⊆ ZFSet.omega) (hx : x ∈ X) :
    ConvergesAlong (e.family τ) ((e.part ha).sequence f) B (e.label x) ↔
      ConvergesAlong τ f B x := by
  rw [ConvergesAlong, ConvergesAlong, e.forall_family]
  refine forall₂_congr fun U hu ↦ imp_congr (e.label_part hx (e.power.sub h hu)) <|
    exists_congr fun k ↦ and_congr_right' <| forall₂_congr fun n hn ↦
      imp_congr_right fun _ ↦ e.sequence_mem h ha hf (hb hn) hu

theorem seqCompact : SeqCompact M (e.image X) (e.family τ) ↔ SeqCompact M X τ := by
  rw [SeqCompact, SeqCompact, e.forall_sequences]
  refine forall₂_congr fun f hf ↦ exists_congr fun A ↦ and_congr_right fun ha ↦
    and_congr_right' <| e.exists_image.trans <| exists_congr fun x ↦ and_congr_right fun hx ↦ ?_
  exact e.converges h e.whole hf ((mem_powersetIn omega_mem).mp ha).2 hx

theorem sequential : Sequential M (e.image X) (e.family τ) ↔ Sequential M X τ := by
  rw [Sequential, Sequential, e.forall_power]
  refine forall₂_congr fun A ha ↦ imp_congr ?_ (e.complement_open h ha)
  refine (e.part ha).forall_sequences.trans <| forall₂_congr fun f hf ↦ e.forall_image.trans <|
    forall₂_congr fun x hx ↦ imp_congr (e.converges h ha hf (fun _ h ↦ h) hx) (e.label_part hx ha)

theorem frechet : FrechetUrysohn M (e.image X) (e.family τ) ↔ FrechetUrysohn M X τ := by
  rw [FrechetUrysohn, FrechetUrysohn, e.forall_power]
  refine forall₂_congr fun A ha ↦ e.forall_image.trans <| forall₂_congr fun x hx ↦
    imp_congr (e.adherent h ha hx) <| (e.part ha).exists_sequences.trans <|
      exists_congr fun f ↦ and_congr_right fun hf ↦ e.converges h ha hf (fun _ h ↦ h) hx

theorem adherent_image (hf : f ∈ funsIn M ZFSet.omega X) (ha : A ⊆ ZFSet.omega) (hx : x ∈ X) :
    AdherentImage (e.family τ) (e.sequence f) A (e.label x) ↔ AdherentImage τ f A x := by
  rw [AdherentImage, AdherentImage, e.forall_family]
  refine forall₂_congr fun U hu ↦ imp_congr (e.label_part hx (e.power.sub h hu)) <|
    exists_congr fun n ↦ and_congr_right fun hn ↦ e.sequence_mem h e.whole hf (ha hn) hu

theorem betaSequence (hf : f ∈ funsIn M ZFSet.omega X) :
    BetaSequence M (e.image X) (e.family τ) (e.sequence f) ↔ BetaSequence M X τ f := by
  refine forall₂_congr fun A ha ↦ e.forall_image.trans <| forall₂_congr fun x hx ↦
    imp_congr (e.adherent_image h hf ((mem_powersetIn omega_mem).mp ha).2 hx) <|
      not_congr (e.adherent_image h hf (fun _ hn ↦ (ZFSet.mem_sdiff.mp hn).1) hx)

theorem piCharacter (hx : x ∈ X) :
    CountablePiCharacter M (e.family τ) (e.label x) ↔ CountablePiCharacter M τ x := by
  rw [CountablePiCharacter, CountablePiCharacter, e.exists_families h]
  refine exists_congr fun B ↦ and_congr_right fun hb ↦
    and_congr (e.power.countable_part (e.power.subpart h hb)) <|
      and_congr ?_ (e.refines_at h hb hx)
  rw [e.forall_family]
  refine forall₂_congr fun V hv ↦ not_congr ?_
  have he : e.image ∅ = ∅ := by ext; simp [mem_image]
  exact (show e.image V = ∅ ↔ e.image V = e.image ∅ by rw [he]).trans
    (e.image_eq (e.sub (e.power.sub (e.power.subpart h hb) hv)) (fun _ h ↦ by simp at h))

theorem nontrivial :
    NontrivialSequence M (e.image X) (e.family τ) ↔ NontrivialSequence M X τ := by
  rw [NontrivialSequence, NontrivialSequence, e.exists_sequences]
  refine exists_congr fun f ↦ and_congr_right fun hf ↦ e.exists_image.trans <|
    exists_congr fun x ↦ and_congr_right fun hx ↦
      and_congr ?_ (e.converges h e.whole hf (fun _ h ↦ h) hx)
  refine forall₂_congr fun n hn ↦ forall₂_congr fun k hk ↦ ?_
  rw [e.sequence_apply hf hn, e.sequence_apply hf hk,
    e.label_eq (e.sequence_point hf hn) (e.sequence_point hf hk)]

end TopologyByExample.Forcing.Relabel
