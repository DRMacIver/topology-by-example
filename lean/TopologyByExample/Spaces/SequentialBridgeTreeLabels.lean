/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequentialBridgeTree
public import TopologyByExample.Theorems.SequentialCube

/-!
# Deleting apexes in the sequential bridge tree

After deleting a large set of apexes, a single coordinate can realise any
binary labels of the remaining marks together with the desired value at the
centre. A defective point can be distinguished from every mark by a clopen
test on two coordinates. Propagating these tests through the tree leaves
every connected subset of the remaining space trivial.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.SequentialBridge TopologyByExample.UniformUltrafilterOmegaOne

namespace TopologyByExample.SequentialBridgeTree

/-- A coordinate realising the prescribed values on all surviving marks. -/
private def coord (D : Set I) (a : I → Bool) (b : Bool) : Set I :=
  {i | (i ∈ D ∧ b = true) ∨ (i ∉ D ∧ a i = true)}

private theorem centre_coord {D : Set I} (hd : D ∈ ultra) (a : I → Bool) (b : Bool) :
    centre (coord D a b) = b := by
  cases b
  · apply Bool.eq_false_iff.mpr
    intro h
    rw [centre_eq_true] at h
    obtain ⟨i, hi, h'⟩ := ultra.nonempty_of_mem (ultra.inter_mem hd h)
    simp [coord, hi] at h'
  · exact (centre_eq_true _).mpr (mem_of_superset hd fun _ h ↦ Or.inl ⟨h, rfl⟩)

private theorem mark_coord {D : Set I} (a : I → Bool) (b : Bool) {i : I} (hi : i ∉ D) :
    mark i (coord D a b) = a i := by
  simp [mark, coord, hi]

/-- Extend the apex labels by applying one cube function at each parent. -/
private def read (a : I → Bool) (g : SequentialBridgeTree → Bool → Cube → Bool) :
    SequentialBridgeTree → Bool :=
  fun x ↦ x.rec a (fun w z b ↦ g w b z.val)

/-- The inherited labels vary continuously on the part avoiding deleted apexes. -/
private theorem continuousOn_read {D : Set I} {a : I → Bool}
    {g : SequentialBridgeTree → Bool → Cube → Bool}
    (hg : ∀ w b, Continuous (g w b)) (hc : ∀ w b, g w b centre = b)
    (hm : ∀ w b, ∀ i ∉ D, g w b (mark i) = a i) :
    ContinuousOn (read a g) (apex '' D)ᶜ := by
  apply (continuousOn_open_iff (isClosed_apex _).isOpen_compl).mpr
  intro V hv
  apply isOpen_iff.mpr
  intro w x hx hw u hu ht
  have he : g w (read a g w) x = read a g (point w x) := by
    rcases hx with rfl | ⟨i, rfl⟩ | hb
    · rw [point_centre, hc]
    · rw [point_mark]
      exact hm _ _ _ fun hi ↦ hw.1 (by rw [point_mark]; exact mem_image_of_mem _ hi)
    · rw [point_bad _ hb]
      rfl
  have hmem : g w (read a g w) x ∈ V := he.symm ▸ hw.2
  refine (((hg _ _).seqContinuous ht).eventually (hv.mem_nhds hmem)).mono fun n hn ↦ ?_
  rw [point_bad _ (hu n)]
  refine ⟨?_, hn⟩
  rintro ⟨i, -, he'⟩
  cases he'

/-- A clopen cylinder can detect any single defective point, simultaneously
avoiding every mark, the centre and all other points with a prescribed
different coordinate. -/
theorem detect {x y : Cube} (hx : Bad x) (hxy : x ≠ y) :
    ∃ f : Cube → Bool, Continuous f ∧ f x = true ∧ f y = false ∧ ∀ z, ¬Bad z → f z = false := by
  obtain ⟨A, ha⟩ := hx
  obtain ⟨B, hb⟩ := Function.ne_iff.mp hxy
  let C := {z : Cube | z A = z Aᶜ} ∩ {z | z B = x B}
  have hc : IsClopen C := by
    have h₁ : IsClopen {z : Cube | z A = z Aᶜ} :=
      (isClopen_discrete {t : Bool × Bool | t.1 = t.2}).preimage
        (f := fun z : Cube ↦ (z A, z Aᶜ)) ((continuous_apply A).prodMk (continuous_apply Aᶜ))
    exact h₁.inter ((isClopen_discrete ({x B} : Set Bool)).preimage (continuous_apply B))
  exact ⟨C.boolIndicator, (continuous_boolIndicator_iff_isClopen _).mpr hc,
    (C.mem_iff_boolIndicator _).mp ⟨ha, rfl⟩,
    (C.notMem_iff_boolIndicator _).mp fun h ↦ hb h.2.symm,
    fun _ hz ↦ (C.notMem_iff_boolIndicator _).mp fun h ↦ hz ⟨A, h.1⟩⟩

/-- Number of steps from the root. -/
private def depth : SequentialBridgeTree → ℕ
  | apex _ => 0
  | child w _ => depth w + 1

/-- After a large deletion, distinguish a child from every different
vertex of at most the same depth. -/
private theorem label_child {D : Set I} (hd : D ∈ ultra)
    (v : SequentialBridgeTree) (x : {x : Cube // Bad x}) (y : SequentialBridgeTree)
    (hne : child v x ≠ y) (hle : depth y ≤ depth (child v x)) :
    ∃ f : SequentialBridgeTree → Bool, ContinuousOn f (apex '' D)ᶜ ∧
      f (child v x) = true ∧ f y = false := by
  classical
  let z := match y with
    | apex _ => centre
    | child w t => if w = v then t.val else centre
  have hx : x.val ≠ z := by
    cases y with
    | apex _ =>
      change x.val ≠ centre
      exact fun e ↦ not_bad_centre (e ▸ x.property)
    | child w t =>
      by_cases hw : w = v
      · subst w
        simp only [z, ite_eq_left rfl]
        exact fun e ↦ hne (congrArg (child v) (Subtype.ext e))
      simp only [z, ite_eq_right hw]
      exact fun e ↦ not_bad_centre (e ▸ x.property)
  obtain ⟨d, hdcont, hdx, hdz, hd0⟩ := detect x.property hx
  let a := fun _ : I ↦ false
  let g (w : SequentialBridgeTree) (b : Bool) (t : Cube) :=
    if b = false then (if w = v then d t else false) else t D
  let f := read a g
  have hcont : ContinuousOn f (apex '' D)ᶜ := by
    apply continuousOn_read
    · intro w b
      cases b
      · by_cases h : w = v
        · simpa [g, h] using hdcont
        simpa [g, h] using
          (continuous_const : Continuous fun _ : Cube ↦ false)
      simpa only [g, Bool.true_eq_false, ite_false] using
        (continuous_apply D : Continuous fun t : Cube ↦ t D)
    · intro w b
      cases b <;> simp [g, hd0 _ not_bad_centre, hd]
    · intro w b i hi
      cases b <;> simp [g, a, hd0 _ (not_bad_mark i), mark, hi]
  have small (w : SequentialBridgeTree) (hw : depth w ≤ depth v) : f w = false := by
    induction w with
    | apex _ => rfl
    | child w t ih =>
      have hlt : depth w < depth v := hw
      have hne' : w ≠ v := fun h ↦ (lt_irrefl _) (h ▸ hlt)
      change g w (f w) t.val = false
      simp [g, hne', ih hlt.le]
  refine ⟨f, hcont, ?_, ?_⟩
  · change g v (f v) _ = true
    simp [g, small v le_rfl, hdx]
  · cases y with
    | apex _ => rfl
    | child w t =>
      change g w (f w) _ = false
      rw [small w (Nat.le_of_succ_le_succ hle)]
      by_cases hw : w = v
      · subst w
        simpa [g, z] using hdz
      simp [g, hw]

/-- The complement of any large family of apexes is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex {D : Set I} (hd : D ∈ ultra) :
    IsTotallyDisconnected (apex '' D)ᶜ := by
  classical
  intro C hs hc
  have labels (x y : SequentialBridgeTree) (hx : x ∈ C) (hy : y ∈ C)
      (f : SequentialBridgeTree → Bool) (hf : ContinuousOn f (apex '' D)ᶜ) : f x = f y :=
    (hc.image _ (hf.mono hs)).subsingleton (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  intro x hx y hy
  wlog hle : depth y ≤ depth x generalizing x y
  · exact (this hy hx (le_of_not_ge hle)).symm
  by_contra hne
  cases x with
  | child v z =>
    obtain ⟨f, hf, he, he'⟩ := label_child hd v z y hne hle
    exact Bool.false_ne_true (he'.symm.trans ((labels _ _ hy hx f hf).trans he))
  | apex i =>
    cases y with
    | child _ _ => simp [depth] at hle
    | apex j =>
      let a (k : I) : Bool := decide (k = i)
      let g (_ : SequentialBridgeTree) (b : Bool) (t : Cube) := t (coord D a b)
      have hf : ContinuousOn (read a g) (apex '' D)ᶜ :=
        continuousOn_read (fun _ b ↦ continuous_apply (coord D a b))
          (fun _ b ↦ centre_coord hd a b) (fun _ b _ hi ↦ mark_coord _ b hi)
      have he : a i = a j := labels _ _ hx hy _ hf
      have hji : j ≠ i := fun h ↦ hne (congrArg apex h.symm)
      simp [a, hji] at he

/-- Any connected subset with two distinct points contains almost all apexes. -/
theorem large_apex {C : Set SequentialBridgeTree} (hc : IsPreconnected C)
    (hn : ¬C.Subsingleton) : {i | apex i ∈ C} ∈ ultra := by
  by_contra h
  have hD := (ultra.mem_or_compl_mem {i | apex i ∈ C}).resolve_left h
  apply hn
  apply isTotallyDisconnected_compl_apex hD C _ hc
  rintro _ ha ⟨i, hi, rfl⟩
  exact hi ha

/-- The sequential tree is biconnected when the binary cube has the
sequential continuity property. -/
theorem biconnected_of_cube
    (hfull : ∀ {f : Cube → Bool}, SeqContinuous f → Continuous f) :
    BiconnectedSpace SequentialBridgeTree where
  toPreconnectedSpace := ⟨descendants hfull (fun _ _ _ ↦ trivial) univ_mem⟩
  partition_subsingleton S T hS hT hd _ := by
    by_contra! h
    obtain ⟨i, hi, hi'⟩ := ultra.nonempty_of_mem (ultra.inter_mem
      (large_apex hS h.1.not_subsingleton) (large_apex hT h.2.not_subsingleton))
    exact disjoint_left.mp hd hi hi'

instance : BiconnectedSpace SequentialBridgeTree :=
  biconnected_of_cube continuous_of_seqContinuous_cube

/-- The sequential bridge tree has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet SequentialBridgeTree :=
  not_hasCountableDispersionSet_of_cube continuous_of_seqContinuous_cube

end TopologyByExample.SequentialBridgeTree
