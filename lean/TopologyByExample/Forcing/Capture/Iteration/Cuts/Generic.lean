/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Forcing.Capture.Iteration.Cuts.Restriction
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction

/-!
# Interpreting regular open values on generic filters

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureCuts

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H K L S T X Y Z a b c d e f i j k l m n p q r s t u v w x y z α β γ δ : ZFSet.{u}}
  {G J : Set ZFSet.{u}}

/-- A filter meets a set of conditions. -/
def Hit (G : Set ZFSet.{u}) (A : ZFSet.{u}) := ∃ p ∈ G, p ∈ A

/-- The generic at a smaller cut. -/
def part (P : ForcingPoset V) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  {p | p ∈ P.P ∧ p ∈ G}

/-- Membership in a projected filter. -/
theorem mem_part : p ∈ part P G ↔ p ∈ P.P ∧ p ∈ G := Iff.rfl

/-- Projection at the same cut changes nothing. -/
theorem part_self (hg : IsFilter P G) : part P G = G := by
  ext p
  exact and_iff_right_of_imp fun hp ↦ hg.subset hp

/-- Monotonicity of meeting. -/
theorem Hit.mono (hh : Hit G A) (hs : A ⊆ B) : Hit G B := by
  obtain ⟨_, hp, ha⟩ := hh
  exact ⟨_, hp, hs ha⟩

/-- Meeting an intersection of regular open sets. -/
theorem hit_inter (ha : Value P A) (hb : Value P B) (hg : IsFilter P G) :
    Hit G (A ∩ B) ↔ Hit G A ∧ Hit G B := by
  refine ⟨fun h ↦ ⟨h.mono fun _ hx ↦ (ZFSet.mem_inter.mp hx).1,
    h.mono fun _ hx ↦ (ZFSet.mem_inter.mp hx).2⟩, ?_⟩
  rintro ⟨⟨p, hp, ha'⟩, q, hq, hb'⟩
  obtain ⟨r, hr, hl, hk⟩ := hg.directed hp hq
  exact ⟨_, hr, ZFSet.mem_inter.mpr ⟨ha.down hl ha', hb.down hk hb'⟩⟩

/-- A generic filter below the regularization of a family meets the family. -/
theorem hit_of_cover (hg : IsGeneric P G) (ha : A ∈ V) (hp : p ∈ G)
    (hx : p ∈ cover P P A) : Hit G A := by
  have hd : Definable1 V fun r ↦ ∃ a ∈ A, P.Le r a := by zfdef [definable_le P]
  obtain ⟨r, hr, ⟨a, ha, hl⟩, -⟩ := hg.meets_definable_denseBelow hp hd fun q hq h ↦ by
    obtain ⟨a, ha, r, hr, hrq, hra⟩ := (mem_cover.mp hx).2 q hq h
    exact ⟨_, hr, hrq, _, ha, hra⟩
  exact ⟨_, hg.upward hr hl.mem_right hl, ha⟩

/-- A generic filter sees exactly the specified join. -/
theorem hit_cover (hg : IsGeneric P G) (ha : A ∈ V) (hs : A ⊆ P.P) :
    Hit G (cover P P A) ↔ Hit G A := by
  refine ⟨?_, fun h ↦ h.mono (into_cover hs)⟩
  rintro ⟨p, hp, hx⟩
  exact hit_of_cover hg ha hp hx

/-- Generic truth of the principal value. -/
theorem hit_shadow (hg : IsGeneric P G) (ha : a ∈ P.P) :
    Hit G (shadow P P a) ↔ a ∈ G := by
  rw [shadow, hit_cover hg (singleton_mem (trans P.P_mem ha))
    (fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ ha)]
  simp only [Hit, ZFSet.mem_singleton, exists_eq_right]

/-- A semantic test for regular open values. -/
theorem Value.iff {P : ForcingPoset M.carrier} (ha : Value P A) (hp : p ∈ P.P) :
    p ∈ A ↔ ∀ G, IsGeneric P G → p ∈ G → Hit G A := by
  refine ⟨fun h _ _ hv ↦ ⟨_, hv, h⟩, fun h ↦ ha.dense hp fun q hq hl ↦ ?_⟩
  obtain ⟨G, hg, hv⟩ := exists_generic M P hq
  obtain ⟨a, hv', hx⟩ := h _ hg (hg.upward hv hp hl)
  obtain ⟨r, -, hrq, hra⟩ := hg.directed hv hv'
  exact ⟨_, ha.down hra hx, hrq⟩

/-- Inclusion of regular open values may be tested on all generics. -/
theorem Value.subset {P : ForcingPoset M.carrier} (ha : Value P A) (hb : Value P B)
    (h : ∀ G, IsGeneric P G → Hit G A → Hit G B) : A ⊆ B :=
  fun _ hx ↦ (hb.iff (ha.sub hx)).mpr fun _ hg hp ↦ h _ hg ⟨_, hp, hx⟩

namespace Cut

open CapturePatterns.System

/-- The identity graph realizes a complete embedding. -/
def inclusion (h : Cut P Q) : CompleteEmbedding P Q where
  fn := idFunc P.P
  fn_mem := idFunc_mem P.P_mem
  isFunc := CaptureVertices.enlarge (isBijection_idFunc P.P).1.1 h.sub
  map_one := (eval_id P.one_mem_P).trans h.top
  mono := by
    intro p hp q hq hl
    rw [eval_id hp, eval_id hq]
    exact h.mono hl
  incompat := by
    intro p hp q hq hn
    rw [eval_id hp, eval_id hq]
    exact fun hc ↦ hn (h.reflect hp hq hc)
  reduction := by
    intro q hq
    obtain ⟨p, hp, hr⟩ := h.reduce _ hq
    exact ⟨p, hp, fun _ hx hl ↦ by rw [eval_id hx]; exact hr _ hx hl⟩

variable (h : Cut P Q)
include h

/-- Projection along the identity graph agrees with restriction. -/
theorem part_eq (G : Set ZFSet.{u}) : part P G = h.inclusion.preimage G := by
  ext p
  exact and_congr_right fun hp ↦ by change p ∈ G ↔ apply (idFunc P.P) p ∈ G; rw [eval_id hp]

/-- Genericity at an earlier cut. -/
theorem generic (hg : IsGeneric Q G) : IsGeneric P (part P G) := by
  rw [h.part_eq]
  exact h.inclusion.preimage_isGeneric hg

/-- Restriction twice agrees with restriction. -/
theorem part_part (G : Set ZFSet.{u}) : part P (part Q G) = part P G := by
  ext p
  exact and_congr_right fun hp ↦ and_iff_right (h.sub hp)

/-- The generic extensions increase along the cuts. -/
theorem extension (G : Set ZFSet.{u}) :
    genericExtension V P.P (part P G) ⊆ genericExtension V Q.P G := by
  rw [h.part_eq]
  exact h.inclusion.genericExtension_subset _

/-- The generic at the smaller cut meets an old family precisely when the
full generic meets its regular open image. -/
theorem image (hg : IsGeneric Q G) (ha : A ∈ V) (hs : A ⊆ P.P) :
    Hit G (cover Q Q A) ↔ Hit (part P G) A := by
  rw [hit_cover hg ha (fun _ hx ↦ h.sub (hs hx))]
  exact exists_congr fun _ ↦ ⟨fun ⟨hv, hx⟩ ↦ ⟨⟨hs hx, hv⟩, hx⟩, fun ⟨hv, hx⟩ ↦ ⟨hv.2, hx⟩⟩

/-- The projection of a family holds whenever that family is met. -/
theorem projects (hg : IsGeneric Q G) (ha : A ∈ V) (hs : A ⊆ Q.P)
    (hh : Hit G A) : Hit (part P G) (cover P Q A) :=
  (h.image hg (cover_mem P Q ha) (h.value A).sub).mp (hh.mono (h.unit hs))

/-- Every actual condition of the generic has a reduction in the earlier generic. -/
theorem reduction (hg : IsGeneric Q G) (hp : p ∈ G) : Hit (part P G) (shadow P Q p) :=
  h.projects hg (singleton_mem (TransitiveModel.trans Q.P_mem (hg.subset hp)))
    (fun _ hx ↦ (ZFSet.mem_singleton.mp hx).symm ▸ hg.subset hp)
    ⟨_, hp, ZFSet.mem_singleton.mpr rfl⟩

end Cut

end TopologyByExample.Forcing.CaptureCuts
