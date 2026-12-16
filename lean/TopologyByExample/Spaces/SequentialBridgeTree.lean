/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SequentialBridgeCylinder

/-!
# A sequential tree without a countable dispersion set

Each vertex has children indexed by the defective points of a binary cube.
A sequence of children converging in the cube to the centre must converge
to the parent. If it converges to a principal mark it must converge to the
corresponding global apex. Clopen labels on the children extend over the
whole cube, so nonempty clopen sets contain almost all apexes.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample

/-- The tree of sequential attachments to the common apex set. -/
inductive SequentialBridgeTree where
  /-- A principal mark shared by every generation. -/
  | apex (i : I)
  /-- Ordinary point in the cube attached at a vertex. -/
  | child (w : SequentialBridgeTree) (z : {x : Cube // Bad x})

namespace SequentialBridgeTree

instance : Nontrivial SequentialBridgeTree := by
  obtain ⟨i, -⟩ := ultra.nonempty_of_mem univ_mem
  exact ⟨apex i, child (apex i) ⟨shift i centre, shift_bad _ _⟩, by simp⟩

/-- The apexes are distinct. -/
theorem apex_injective : Function.Injective apex := fun _ _ he ↦ by cases he; rfl

/-- The image of a point of the cube attached at a given vertex.
Only the centre, principal marks and defective points are used. -/
def point (w : SequentialBridgeTree) (x : Cube) : SequentialBridgeTree := by
  classical
  exact if hx : Bad x then child w ⟨x, hx⟩
    else if h : ∃ i, mark i = x then apex h.choose else w

/-- The centre is the attaching vertex. -/
@[simp] theorem point_centre (w : SequentialBridgeTree) : point w centre = w := by
  simp [point, not_bad_centre, mark_ne_centre]

/-- Each mark maps to its global apex. -/
@[simp] theorem point_mark (w : SequentialBridgeTree) (i : I) : point w (mark i) = apex i := by
  have h : ∃ j, mark j = mark i := ⟨i, rfl⟩
  simp only [point, dite_eq_right (not_bad_mark i), dite_eq_left h]
  exact congrArg apex (mark_injective h.choose_spec)

/-- Ordinary points map to children. -/
@[simp] theorem point_bad (w : SequentialBridgeTree) {x : Cube} (hx : Bad x) :
    point w x = child w ⟨x, hx⟩ := dite_eq_left hx

/-- Points of the cube used by a single attachment. -/
def Used (x : Cube) : Prop := x = centre ∨ (∃ i, x = mark i) ∨ Bad x

/-- Test openness along all convergent sequences of ordinary points. -/
def OpenTest (U : Set SequentialBridgeTree) : Prop :=
  ∀ w x, Used x → point w x ∈ U → ∀ u : ℕ → Cube, (∀ n, Bad (u n)) →
    Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, point w (u n) ∈ U

instance : TopologicalSpace SequentialBridgeTree where
  IsOpen := OpenTest
  isOpen_univ := fun _ _ _ _ _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial
  isOpen_inter _ _ hV hW := fun w x hx h u hu ht ↦
    (hV w x hx h.1 u hu ht).and (hW w x hx h.2 u hu ht)
  isOpen_sUnion F h := by
    intro w x hx hw u hu ht
    obtain ⟨U, hU, hwU⟩ := mem_sUnion.mp hw
    exact (h _ hU _ _ hx hwU u hu ht).mono fun _ hn ↦ mem_sUnion.mpr ⟨U, hU, hn⟩

/-- The sequence test characterises openness. -/
theorem isOpen_iff {U : Set SequentialBridgeTree} : IsOpen U ↔ OpenTest U := Iff.rfl

/-- Attaching preserves each convergent sequence of ordinary points. -/
theorem tendsto_point (w : SequentialBridgeTree) {x : Cube} (hx : Used x)
    {u : ℕ → Cube} (hu : ∀ n, Bad (u n)) (ht : Tendsto u atTop (𝓝 x)) :
    Tendsto (point w ∘ u) atTop (𝓝 (point w x)) :=
  tendsto_nhds.mpr fun _ ho h ↦ isOpen_iff.mp ho w x hx h u hu ht

instance : SequentialSpace SequentialBridgeTree where
  isClosed_of_seq F h := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff.mpr
    intro w x hx hw u hu ht
    by_contra hn
    obtain ⟨φ, hm, hφ⟩ := extraction_of_frequently_atTop
      (show ∃ᶠ n in atTop, point w (u n) ∈ F from hn)
    exact hw (h hφ ((tendsto_point w hx hu ht).comp hm.tendsto_atTop))

/-- Any collection of apexes is closed. -/
theorem isClosed_apex (D : Set I) : IsClosed (apex '' D) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro w x _ _ u hu _
  refine Eventually.of_forall fun n ↦ ?_
  rw [point_bad w (hu n)]
  rintro ⟨i, -, he⟩
  cases he

/-- A subtree containing the children of all its vertices and almost all apexes
is connected, using the extension theorem for binary functions. -/
theorem descendants
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f)
    {S : Set SequentialBridgeTree} (hs : ∀ w ∈ S, ∀ z, child w z ∈ S)
    (ha : {i | apex i ∈ S} ∈ ultra) : IsPreconnected S := by
  rw [isPreconnected_iff_preconnectedSpace]
  have visit {V : Set S} (hv : IsClopen V) (w : S) (hw : w ∈ V) :
      {i | ∃ hi : apex i ∈ S, (⟨apex i, hi⟩ : S) ∈ V} ∈ ultra := by
    let T := {x | Used x ∧ point w.val x ∈ S}
    have hT : {x | Bad x} ⊆ T := by
      intro x hx
      exact ⟨Or.inr (Or.inr hx), (point_bad _ hx).symm ▸ hs _ w.property _⟩
    let r (x : T) : S := ⟨point w.val x.val, x.property.2⟩
    let f := V.boolIndicator ∘ r
    have hf (u : ℕ → T) (x : T) (hu : ∀ n, Bad (u n).val)
        (ht : Tendsto u atTop (𝓝 x)) : Tendsto (f ∘ u) atTop (𝓝 (f x)) := by
      have hr : Tendsto (r ∘ u) atTop (𝓝 (r x)) :=
        tendsto_subtype_rng.mpr (tendsto_point w.val x.property.1 hu (tendsto_subtype_rng.mp ht))
      exact ((continuous_boolIndicator_iff_isClopen _).mpr hv).seqContinuous hr
    obtain ⟨g, hg, he⟩ := exists_continuous_extension_of_bad hfull hT hf
    have hc : centre ∈ T := ⟨Or.inl rfl, by rw [point_centre]; exact w.property⟩
    have hgc : g centre = true := by
      rw [he ⟨centre, hc⟩]
      exact (V.mem_iff_boolIndicator _).mp (show r ⟨centre, hc⟩ ∈ V by
        rwa [show r ⟨centre, hc⟩ = w from Subtype.ext (point_centre _)])
    have hh : {i | g (mark i) = true} ∈ ultra :=
      ((hg.tendsto _).comp tendsto_mark) (isOpen_discrete ({true} : Set Bool) |>.mem_nhds hgc)
    refine mem_of_superset (ultra.inter_mem ha hh) ?_
    rintro i ⟨hi, hgi⟩
    have hi' : mark i ∈ T := ⟨Or.inr (Or.inl ⟨i, rfl⟩), by rw [point_mark]; exact hi⟩
    refine ⟨hi, (V.mem_iff_boolIndicator _).mpr ?_⟩
    have hr : r ⟨mark i, hi'⟩ = ⟨apex i, hi⟩ := Subtype.ext (point_mark _ _)
    rw [← hr]
    exact (he ⟨mark i, hi'⟩).symm.trans hgi
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨i, ⟨_, hi⟩, ⟨_, hi'⟩⟩ := ultra.nonempty_of_mem
    (ultra.inter_mem (visit hv x hx) (visit hv.compl y hy))
  exact hi' hi

/-- The root of a branch. -/
def root : SequentialBridgeTree → I
  | apex i => i
  | child w _ => root w

/-- Deleting countably many roots and their descendants leaves a nondegenerate
connected subspace. -/
theorem not_hasCountableDispersionSet_of_cube
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f) :
    ¬HasCountableDispersionSet SequentialBridgeTree := by
  rintro ⟨D, hc, hd⟩
  let J := (root '' D)ᶜ
  let S := root ⁻¹' J
  have hJ : J ∈ ultra := mem_ultra_of_countable_compl (by simpa [J] using hc.image root)
  have hs : IsPreconnected S := descendants hfull (fun _ h _ ↦ h) hJ
  have hsub : S ⊆ Dᶜ := fun _ hx h ↦ hx (mem_image_of_mem _ h)
  exact notMem_ultra_of_countable (Set.Subsingleton.countable
    (show J.Subsingleton from fun _ hi _ hj ↦ apex_injective (hd S hsub hs hi hj))) hJ

end SequentialBridgeTree

end TopologyByExample
