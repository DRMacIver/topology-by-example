/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyRecognition
public import TopologyByExample.Spaces.CayleyRelabel

/-!
# Cayley graphs with the prescribed full homeomorphism group

Index vertices by the group G and optionally add a finite family of fixed
vertices. For each possible destination from the identity use a family of
distinctly labelled arrows. Translate this system by each element of G.
Every symmetry must take the identity to a group vertex. The labels and the
rigid square coordinates then force its behaviour on all other points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


open Cardinal Equiv

/-- The labels on a rigid square accommodate any index type of cardinality
at most the continuum. -/
class Fits (A : Type) : Prop where
  bound : #A ≤ 𝔠

instance (A : Type) [Countable A] : Fits A :=
  ⟨(mk_le_aleph0_iff.mpr (inferInstance : Countable A)).trans aleph0_le_continuum⟩

instance : Fits ℝ := ⟨mk_real.le⟩

variable (G : Type) (n : ℕ) (J : Type) [Group G]

/-- Ordinary group vertices and n fixed vertices. -/
abbrev Nodes := G ⊕ Fin n

/-- Destination relative to an ordinary source, together with the index
distinguishing parallel arrows. -/
abbrev Labels := {v : Nodes G n // v ≠ Sum.inl 1} × J

/-- An arrow is determined by its source and label. -/
abbrev Arrows := G × Labels G n J

variable [Fits G] [Fits J]

private theorem labels_small : #(Labels G n J) ≤ 𝔠 := by
  have hv : #(Nodes G n) ≤ 𝔠 := by
    rw [Nodes, mk_sum, lift_id, lift_id]
    exact (add_le_add (Fits.bound (A := G)) (Fits.bound (A := Fin n))).trans
      continuum_add_self.le
  rw [Labels, mk_prod, lift_id, lift_id]
  exact (mul_le_mul' ((mk_subtype_le _).trans hv) (Fits.bound (A := J))).trans
    continuum_mul_self.le

/-- Assign positive distinct heights to the labels. -/
def paint : Labels G n J ↪ Ioc (0 : ℝ) 1 :=
  Classical.choice (show #(Labels G n J) ≤ #(Ioc (0 : ℝ) 1) by
    rw [mk_Ioc_real zero_lt_one]
    exact labels_small G n J)

/-- Read a label as a point of the unit interval. -/
def color (l : Labels G n J) : I :=
  ⟨paint G n J l, (paint G n J l).property.1.le, (paint G n J l).property.2⟩

theorem color_injective : Injective (color G n J) :=
  fun _ _ h ↦ (paint G n J).injective (Subtype.ext (congrArg (fun x : I ↦ x.val) h))

theorem color_ne (l : Labels G n J) : color G n J l ≠ 0 :=
  fun h ↦ (paint G n J l).property.1.ne' (congrArg Subtype.val h)

/-- Left translation extended by the identity on the extra vertices. -/
def slide (a : G) : Perm (Nodes G n) :=
  (Equiv.mulLeft a).sumCongr (Equiv.refl _)

omit [Fits G] in
theorem slide_one (v : Nodes G n) : slide G n 1 v = v := by
  cases v <;> simp [slide]

omit [Fits G] in
theorem slide_mul (a b : G) (v : Nodes G n) :
    slide G n (a * b) v = slide G n a (slide G n b v) := by
  cases v <;> simp [slide, mul_assoc]

variable [Nontrivial G] [Infinite J]

instance : Nonempty (Labels G n J) := by
  obtain ⟨a, ha⟩ := exists_ne (1 : G)
  exact ⟨⟨Sum.inl a, fun h ↦ ha (Sum.inl_injective h)⟩, Classical.arbitrary J⟩

omit [Fits G] [Fits J] in
theorem many (v : Nodes G n) :
    {e : Arrows G n J | Sum.inl e.1 = v ∨ slide G n e.1 e.2.1.val = v}.Infinite := by
  let w : {u : Nodes G n // u ≠ Sum.inl 1} :=
    (Classical.arbitrary (Labels G n J)).1
  by_cases hv : v = Sum.inl 1
  · let f (j : J) : Arrows G n J := (1, w, j)
    have hf : Injective f := fun _ _ h ↦ congrArg (fun e ↦ e.2.2) h
    exact (infinite_range_of_injective hf).mono (by rintro _ ⟨j, rfl⟩; exact Or.inl hv.symm)
  let f (j : J) : Arrows G n J := (1, ⟨v, hv⟩, j)
  have hf : Injective f := fun _ _ h ↦ congrArg (fun e ↦ e.2.2) h
  exact (infinite_range_of_injective hf).mono (by
    rintro _ ⟨j, rfl⟩
    exact Or.inr (slide_one G n v))

variable (weak : Bool)

/-- The labelled directed graph on G and n fixed vertices. -/
def graph : Plan (Nodes G n) (Arrows G n J) where
  src e := Sum.inl e.1
  dst e := slide G n e.1 e.2.1.val
  distinct e := by
    intro h
    apply e.2.1.property
    apply (slide G n e.1).injective
    rw [← h]
    simp [slide]
  many := many G n J
  mark e := color G n J e.2
  nz e := color_ne G n J e.2
  weak := weak

/-- The rigid square network for the specified group. -/
abbrev Space := (graph G n J weak).Space

/-- The distinguished group vertex. -/
def origin : Space G n J weak := (graph G n J weak).vertex (Sum.inl 1)

instance : Nonempty (Space G n J weak) := ⟨origin G n J weak⟩

/-- Symmetry corresponding to left multiplication. -/
def symmetry (a : G) : (graph G n J weak).Symmetry where
  nodes := slide G n a
  edges := (Equiv.mulLeft a).prodCongr (Equiv.refl _)
  src _ := rfl
  dst e := (slide_mul G n a e.1 e.2.1.val).symm
  mark _ := rfl

/-- Extend a group element over the entire graph. -/
def shift (a : G) := (symmetry G n J weak a).act

theorem shift_vertex (a : G) (v : Nodes G n) :
    shift G n J weak a ((graph G n J weak).vertex v) = (graph G n J weak).vertex (slide G n a v) :=
  (symmetry G n J weak a).act_vertex v

theorem shift_put (a : G) (e : Arrows G n J) (x : RigidSquare) :
    shift G n J weak a ((graph G n J weak).put e x) = (graph G n J weak).put (a * e.1, e.2) x :=
  (symmetry G n J weak a).act_put e x

theorem shift_origin (a : G) :
    shift G n J weak a (origin G n J weak) = (graph G n J weak).vertex (Sum.inl a) := by
  rw [origin, shift_vertex]
  simp [slide]

private theorem stabilizer (h : Space G n J weak ≃ₜ Space G n J weak)
    (hh : h (origin G n J weak) = origin G n J weak) : h = Homeomorph.refl _ := by
  let P := graph G n J weak
  have edge (e : Arrows G n J) (he : h (P.vertex (P.src e)) = P.vertex (P.src e)) :
      h (P.vertex (P.dst e)) = P.vertex (P.dst e) ∧ ∀ x, h (P.put e x) = P.put e x := by
    obtain ⟨f, ht, ha, hb, hc⟩ := P.preserves h e
    have hf : f = e := Prod.ext (Sum.inl_injective (P.vertex_injective (ha.symm.trans he)))
      (color_injective G n J ht)
    subst f
    exact ⟨hb, hc⟩
  have vertex (v : Nodes G n) : h (P.vertex v) = P.vertex v := by
    by_cases hv : v = Sum.inl 1
    · subst v
      exact hh
    let e : Arrows G n J := (1, ⟨v, hv⟩, Classical.arbitrary J)
    have he : P.dst e = v := slide_one G n v
    have he' := (edge e hh).1
    rwa [he] at he'
  apply Homeomorph.ext
  intro z
  obtain ⟨e, x, rfl⟩ := P.edge_cases z
  exact (edge e (vertex _)).2 x

theorem shift_bijective : Bijective (shift G n J weak) := by
  let P := graph G n J weak
  constructor
  · intro a b h
    have he := DFunLike.congr_fun h (origin G n J weak)
    rw [shift_origin, shift_origin] at he
    exact Sum.inl_injective (P.vertex_injective he)
  intro h
  let e : Arrows G n J := (1, Classical.arbitrary _)
  obtain ⟨f, -, ha, -⟩ := P.preserves h e
  have hh : h (origin G n J weak) = shift G n J weak f.1 (origin G n J weak) :=
    ha.trans (shift_origin G n J weak _).symm
  have hs := stabilizer G n J weak (h.trans (shift G n J weak f.1).symm)
    (by rw [Homeomorph.trans_apply, hh, Homeomorph.symm_apply_apply])
  refine ⟨f.1, Homeomorph.ext fun z ↦ ?_⟩
  exact ((shift G n J weak f.1).symm_apply_eq.mp (DFunLike.congr_fun hs z)).symm

end TopologyByExample.Cayley
