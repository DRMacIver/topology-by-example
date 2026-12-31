/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Cycles.Neighbors
public import TopologyByExample.Theorems.PL.Surface.Degree

/-!
# Connectedness of the boundary of a shelled disk

Any vertex colouring constant along the boundary edges is constant on the whole
boundary. Replacing an edge by two edges through a new vertex preserves this test.
In reverse, the common value at the ends of the new edge determines the colour to
assign to the vertex leaving the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL.Surface

variable {V : Type*} {A B : Finset (Finset V)} {a b c : V}

private def Uniform (P : V → Prop) (e : Finset V) : Prop :=
  ∃ r : Prop, ∀ x ∈ e, P x = r

private def OneColor (A : Finset (Finset V)) : Prop :=
  ∀ P : V → Prop, (∀ e ∈ A, Uniform P e) → ∃ r : Prop, ∀ e ∈ A, ∀ x ∈ e, P x = r

variable [DecidableEq V]

private theorem color_pair {P : V → Prop} {r : Prop} :
    (∀ x ∈ ({a, b} : Finset V), P x = r) ↔ P a = r ∧ P b = r := by
  rw [forall_mem_insert]
  exact and_congr_right fun _ ↦
    ⟨fun h ↦ h _ (mem_singleton_self _), fun h _ hx ↦ (mem_singleton.mp hx).symm ▸ h⟩

private theorem uniform_pair {P : V → Prop} : Uniform P {a, b} ↔ P a = P b := by
  simp only [Uniform, color_pair]
  exact ⟨fun ⟨_, ha, hb⟩ ↦ ha.trans hb.symm, fun h ↦ ⟨_, h, rfl⟩⟩

private theorem oneColor_triangle (a b c : V) :
    OneColor ({{a, b}, {a, c}, {b, c}} : Finset (Finset V)) := by
  intro P h
  have hab := uniform_pair.mp (h _ (mem_insert_self _ _))
  have hac := uniform_pair.mp (h _ (mem_insert_of_mem (mem_insert_self _ _)))
  refine ⟨P a, ?_⟩
  rw [forall_mem_insert, forall_mem_insert (α := Finset V)]
  exact ⟨color_pair.mpr ⟨rfl, hab.symm⟩, color_pair.mpr ⟨rfl, hac.symm⟩,
    fun e he ↦ (mem_singleton.mp he).symm ▸ color_pair.mpr ⟨hab.symm, hac.symm⟩⟩

private theorem OneColor.subdivide (h : OneColor A) (he : {a, b} ∈ A) (c : V) :
    OneColor (insert {a, c} (insert {b, c} (A.erase {a, b}))) := by
  intro P hp
  rw [forall_mem_insert, forall_mem_insert, uniform_pair, uniform_pair] at hp
  obtain ⟨hac, hbc, hrest⟩ := hp
  have hold (e : Finset V) (he' : e ∈ A) : Uniform P e := by
    by_cases heq : e = {a, b}
    · rw [heq, uniform_pair]
      exact hac.trans hbc.symm
    exact hrest e (mem_erase.mpr ⟨heq, he'⟩)
  obtain ⟨r, hr⟩ := h P hold
  obtain ⟨ha, hb⟩ := color_pair.mp (hr _ he)
  have hc := hac.symm.trans ha
  refine ⟨r, ?_⟩
  rw [forall_mem_insert, forall_mem_insert (α := Finset V), color_pair, color_pair]
  exact ⟨⟨ha, hc⟩, ⟨hb, hc⟩, fun e he' ↦ hr e (mem_erase.mp he').2⟩

private theorem OneColor.suppress (h : OneColor A) (ht : Triple a b c)
    (hx : {a, c} ∈ A) (hy : {b, c} ∈ A)
    (hc : {c} ∉ spanned (insert {a, b} ((A.erase {a, c}).erase {b, c}))) :
    OneColor (insert {a, b} ((A.erase {a, c}).erase {b, c})) := by
  intro P hp
  rw [forall_mem_insert, uniform_pair] at hp
  let Q : V → Prop := fun x ↦ if x = c then P a else P x
  have hQa : Q a = P a := ite_eq_right ht.ac
  have hQb : Q b = P b := ite_eq_right ht.bc
  have hQc : Q c = P a := ite_eq_left rfl
  have hfix (e : Finset V) (he : e ∈ (A.erase {a, c}).erase {b, c})
      (x : V) (hx : x ∈ e) : Q x = P x := by
    refine ite_eq_right (fun hxc ↦ hc ?_)
    exact ⟨singleton_nonempty _, e, mem_insert_of_mem he, singleton_subset_iff.mpr (hxc ▸ hx)⟩
  have hold (e : Finset V) (he : e ∈ A) : Uniform Q e := by
    by_cases he₁ : e = {a, c}
    · rw [he₁, uniform_pair, hQa, hQc]
    by_cases he₂ : e = {b, c}
    · rw [he₂, uniform_pair, hQb, hQc, hp.1]
    have hmem := mem_erase.mpr ⟨he₂, mem_erase.mpr ⟨he₁, he⟩⟩
    obtain ⟨r, hr⟩ := hp.2 e hmem
    exact ⟨r, fun x hx ↦ (hfix e hmem x hx).trans (hr x hx)⟩
  obtain ⟨r, hr⟩ := h Q hold
  have ha := (color_pair.mp (hr _ hx)).1
  have hb := (color_pair.mp (hr _ hy)).1
  refine ⟨r, ?_⟩
  rw [forall_mem_insert, color_pair]
  refine ⟨⟨hQa.symm.trans ha, hQb.symm.trans hb⟩, ?_⟩
  intro e he x hxe
  exact (hfix e he x hxe).symm.trans (hr e (mem_erase.mp (mem_erase.mp he).2).2 x hxe)

variable [Finite V]

private theorem oneColor_rim (h : Shelling A) : OneColor (rim A) := by
  induction h with
  | @triangle a b c h =>
    rw [rim_triangle h]
    exact oneColor_triangle a b c
  | @edge A a b c h _ he hc ih =>
    rw [rim_edge h he hc]
    exact ih.subdivide (mem_rim.mpr he) c
  | @corner A a b c h old hx hy he ih =>
    have hn := old.corner_notMem_boundary h hx hy he
    rw [rim_corner h hx hy he] at hn ⊢
    exact ih.suppress h (mem_rim.mpr hx) (mem_rim.mpr hy) hn

/-- The exposed boundary of a shelled disk is connected along its edges. -/
theorem Shelling.rim_connected (h : Shelling A) : VerticesConnected (spanned (rim A)) := by
  intro P hp a b ha hb hpa
  have uniform (e : Finset V) (he : e ∈ rim A) : Uniform P e := by
    have hpair (x y : V) (hx : x ∈ e) (hy : y ∈ e) : P x → P y := by
      by_cases hxy : y = x
      · rw [hxy]; exact id
      exact hp x y (mem_neighbors.mpr ⟨hxy, insert_nonempty _ _, e, he,
        insert_subset hx (singleton_subset_iff.mpr hy)⟩)
    obtain ⟨x, hx⟩ := card_pos.mp (show 0 < #e by rw [(mem_rim.mp he).1]; decide)
    exact ⟨P x, fun y hy ↦ propext ⟨hpair _ _ hy hx, hpair _ _ hx hy⟩⟩
  obtain ⟨r, hr⟩ := oneColor_rim h P uniform
  obtain ⟨e, he, hae⟩ := ha.2
  obtain ⟨f, hf, hbf⟩ := hb.2
  exact (hr f hf b (singleton_subset_iff.mp hbf)).symm ▸
    (hr e he a (singleton_subset_iff.mp hae)) ▸ hpa

end TopologyByExample.PL.Surface
