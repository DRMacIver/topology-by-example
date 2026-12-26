/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ContactFusedEscape
public import TopologyByExample.OpenProblems.Resolved.ContactEscapeRigid

/-!
# A non-Hausdorff realisation of the group

Two points in one class have compatible neighbourhood tests. Two distinct
points are nevertheless distinguished by a regular open set. Thus a dense
agreement set still determines a homeomorphism. Finally, a homeomorphism
fixing a nonempty open set fixes the classes of all points in its closure.
This is impossible for nonidentity elements by the choice of D.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Resolved.ContactRigid

variable {G X : Type} [Group G] [MulAction G X]
variable {R : X → X → Prop} {D : Set X} {c : X → Color}

private def test (c : X → Color) (a : G) (i : Fin 3) := {x | (c (a • x)).1 = i}

private theorem open_test (a : G) {i : Fin 3} (hi : i ≠ 2) :
    @IsOpen X (coarse G c) (test c a i) := by
  refine coarse_open.mpr fun x hx ↦ ⟨{a}, fun y hy ↦ ?_⟩
  change (c (a • x)).1 = i at hx
  exact (hy a (Finset.mem_singleton_self a) (fun h ↦ hi (hx.symm.trans h))).trans hx

private theorem disjoint_test (c : X → Color) (a : G) :
    Disjoint (test c a 0) (test c a 1) :=
  Set.disjoint_left.mpr fun x h k ↦ zero_ne_one ((show (c (a • x)).1 = 0 from h).symm.trans k)

private theorem separation (eqv : Equivalence R) (r : Rich G c D) (sep : Distinguishes G R c) :
    @Separation X (coarse G c) R := by
  classical
  let := coarse G c
  constructor
  · intro x y hn
    have h : x ≠ y := by rintro rfl; exact hn (eqv.refl _)
    obtain ⟨a, hx, _, hy⟩ := sep x y h
    exact ⟨test c a 0, test c a 1, open_test a (by decide), open_test a (by decide),
      hx, hy hn, disjoint_test c a⟩
  intro x y h
  obtain ⟨a, hx, hy, _⟩ := sep x y h
  refine ⟨test c a 0, open_test a (by decide), hx, fun hcl ↦ ?_⟩
  obtain ⟨s, hs⟩ := coarse_open.mp isOpen_interior y hcl
  let f (g : G) := if g = a then ((1, 0) : Color) else c (g • y)
  obtain ⟨z, _, _, hz⟩ := r (insert a s) f ∅ finite_empty
  have h1 : (c (a • z)).1 = 1 := by rw [hz a (Finset.mem_insert_self _ _)]; simp [f]
  have hmem : z ∈ box c y s := by
    intro g hg hn
    by_cases he : g = a
    · subst g
      rw [h1]
      omega
    rw [hz g (Finset.mem_insert_of_mem hg)]
    simp [f, he]
  obtain ⟨u, hu, hv⟩ := mem_closure_iff.mp (interior_subset (hs hmem))
    (test c a 1) (open_test a (by decide)) h1
  exact Set.disjoint_left.mp (disjoint_test c a) hv hu

private theorem compatible (r : Rich G c D) (hr : Respects R c)
    (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    {x y : X} (hxy : R x y) (s t : Finset G) :
    (box c x s ∩ box c y t).Nonempty := by
  classical
  let f (g : G) := if (c (g • x)).1 = 2 then c (g • y) else c (g • x)
  obtain ⟨z, _, _, hz⟩ := r (s ∪ t) f ∅ finite_empty
  refine ⟨z, fun g hg hn ↦ ?_, fun g hg hn ↦ ?_⟩
  · rw [hz g (Finset.mem_union_left _ hg)]
    simp [f, hn]
  · rw [hz g (Finset.mem_union_right _ hg)]
    by_cases he : (c (g • x)).1 = 2
    · simp [f, he]
    simpa [f, he] using hr _ _ (inv g x y hxy) he hn

private def Bounds (R : X → X → Prop) (D : Set X) : TopologicalSpace X → Prop :=
  fun t ↦ letI := t
    T1Space X ∧ ¬ T2Space X ∧ Contact X D ∧
    ∀ x y : X, ¬ R x y → ∃ U V : Set X,
      IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧ Disjoint U V

private theorem preserved (r : Rich G c D) (hr : Respects R c)
    (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (same : ∃ x y : X, x ≠ y ∧ R x y) (sep : @Separation X (coarse G c) R) :
    letI := coarse G c
    ∀ F : Set (Ultrafilter X), ThinTopology.Hits F → Bounds R D (ThinTopology.topology F) := by
  let := coarse G c
  intro F hits
  refine ⟨?_, ?_, contact_refinement (coarse_contact r) hits, ?_⟩
  · rw [@t1Space_iff_exists_open X (ThinTopology.topology F)]
    intro x y h
    obtain ⟨U, hu, hx, hy⟩ := sep.2 x y h
    exact ⟨U, ThinTopology.isOpen F hu, hx,
      fun he ↦ hy (interior_maximal subset_closure hu he)⟩
  · intro h
    obtain ⟨x, y, hxy, he⟩ := same
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
      @t2_separation X (ThinTopology.topology F) h x y hxy
    obtain ⟨A, S, ha, hxa, hs, _, hi⟩ := (ThinTopology.isOpen_iff F).mp hu x hx
    obtain ⟨B, T, hb, hyb, ht, _, hj⟩ := (ThinTopology.isOpen_iff F).mp hv y hy
    obtain ⟨s, h1⟩ := coarse_open.mp ha x hxa
    obtain ⟨t, h2⟩ := coarse_open.mp hb y hyb
    obtain ⟨q, hq, hmem⟩ := hits _ (ha.inter hb)
      ((compatible r hr inv he s t).mono (inter_subset_inter h1 h2))
    obtain ⟨z, ⟨hz, hw⟩, hzs, hzt⟩ :=
      Ultrafilter.nonempty_of_mem (inter_mem hmem (inter_mem (hs _ hq) (ht _ hq)))
    exact Set.disjoint_left.mp hd (hi ⟨hz, hzs⟩) (hj ⟨hw, hzt⟩)
  intro x y hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := sep.1 _ _ hn
  exact ⟨U, V, ThinTopology.isOpen F hu, ThinTopology.isOpen F hv, hx, hy, hd⟩

private theorem no_support [t : TopologicalSpace X] (bound : Bounds R D t) (hd : D.Infinite)
    (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite)
    (all : ∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) :
    ¬ StronglyLocallyHomogeneousSpace X := by
  obtain ⟨ht, _, contact, sep⟩ := bound
  intro slh
  obtain ⟨x, _⟩ := hd.nonempty
  obtain ⟨y, hy, h⟩ := hd.exists_notMem_finite (small x)
  obtain ⟨W, V, hw, hv, hyw, hxv, hdj⟩ := sep y x (fun e ↦ h ⟨hy, e⟩)
  obtain ⟨U, hu, hyu, hs, hom⟩ := slh.out _ W hw hyw
  have diff : ∃ b ∈ U, b ≠ y := by
    by_contra! hf
    apply contact U U hu hu ⟨y, hyu⟩ ⟨y, hyu⟩
    have hc : closure U ⊆ {y} := closure_minimal (fun z hz ↦ hf z hz) isClosed_singleton
    exact (finite_singleton y).subset fun _ hz ↦ hc hz.2.1
  obtain ⟨b, hb, hne⟩ := diff
  obtain ⟨e, he, hfix⟩ := hom y hyu b hb
  obtain ⟨g, hg⟩ := all e
  have ng : g ≠ 1 := by
    rintro rfl
    exact hne (he.symm.trans ((hg y).trans (one_smul G y)))
  apply contact V V hv hv ⟨x, hxv⟩ ⟨x, hxv⟩
  refine (fin g ng).subset fun z hz ↦ ⟨hz.1, ?_⟩
  rw [← hg]
  by_contra hn
  obtain ⟨A, B, ha, hB, hzA, hzB, hd'⟩ := sep _ _ hn
  obtain ⟨w, ⟨hwa, hwb⟩, hwv⟩ := mem_closure_iff.mp hz.2.1 _
    ((ha.preimage e.continuous).inter hB) ⟨hzA, hzB⟩
  have hew := hfix w (fun hwu ↦ Set.disjoint_left.mp hdj (hs hwu) hwv)
  exact Set.disjoint_left.mp hd' (hew ▸ (show e w ∈ A from hwa)) hwb

/-- A T₁ but non-Hausdorff realisation with discontinuous inversion. -/
public theorem fused_on [Countable G] [Countable X] [Infinite X]
    (hd : D.Infinite) (trans : ∀ x y : X, ∃ g : G, g • x = y)
    (eqv : Equivalence R) (inv : ∀ (g : G) (x y : X), R x y → R (g • x) (g • y))
    (same : ∃ x y : X, x ≠ y ∧ R x y) (small : ∀ x : X, {y ∈ D | R y x}.Finite)
    (fin : ∀ g : G, g ≠ 1 → {x ∈ D | R (g • x) x}.Finite) {z : X} (esc : EscapeRel G R z) :
    ∃ (_ : TopologicalSpace X), T1Space X ∧ ¬ T2Space X ∧ ¬ CompactSpace X ∧
      ¬ StronglyLocallyHomogeneousSpace X ∧ PreconnectedSpace X ∧
      (∀ g : G, Continuous (fun x : X ↦ g • x)) ∧
      (∀ e : X ≃ₜ X, ∃ g : G, ∀ x, e x = g • x) ∧ ¬ CompactOpenHomeoGroup X := by
  obtain ⟨c, r, dis, hr, hz, he⟩ := fused_color hd trans eqv inv small fin esc
  obtain ⟨u, bad, inj, conv, marks⟩ := sequence_of_arrays he
  have sep := separation eqv r dis
  obtain ⟨t, bound, hp, hc, hall, hf, hn⟩ :=
    escape_from_sequence trans eqv inv fin u r sep (show (c z).2 = 0 by rw [hz])
      bad inj conv marks (Bounds R D) (preserved r hr inv same sep)
  exact ⟨t, bound.1, bound.2.1, fun _ ↦ infinite_univ (hf _ isCompact_univ),
    no_support bound hd small fin hall, hp, hc, hall, hn⟩

end TopologyByExample.OpenProblems.Resolved.ContactRigid
