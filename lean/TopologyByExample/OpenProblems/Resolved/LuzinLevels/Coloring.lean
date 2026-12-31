/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LuzinLevels.Forest
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Cylinders of proper colorings

Finite colorings extend as long as the two ends of any prescribed edge are
colored differently. We use this both to amalgamate cylinders and to recover
a vertex color from its children on a comeager set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.LuzinLevels

open Set Topology TopologicalSpace Filter

variable {ι : Type} [LinearOrder ι] [Countable ι] (a : ι)

/-- Proper colorings, with all vertex colors visible. -/
def proper : Set (Node ι → ℕ) :=
  {x | ∀ s t, Edge a s t → x s ≠ x t}

lemma closed_proper : IsClosed (proper a) := by
  simp only [proper, ofPred_forall]
  exact isClosed_iInter fun s ↦ isClosed_iInter fun t ↦ isClosed_iInter fun _ ↦
    (isClosed_discrete {p : ℕ × ℕ | p.1 ≠ p.2}).preimage
      (show Continuous (fun x : Node ι → ℕ ↦ (x s, x t)) from
        (continuous_apply s).prodMk (continuous_apply t))

instance : PolishSpace (proper a) := (closed_proper a).polishSpace

variable {a}

/-- The basic cylinder prescribing the colors on a finite domain. -/
def cyl (x : proper a) (D : Set (Node ι)) : Set (proper a) :=
  {y | ∀ s ∈ D, y.val s = x.val s}

lemma cyl_self (x : proper a) (D : Set (Node ι)) : x ∈ cyl x D :=
  fun _ _ ↦ rfl

lemma cyl_open (x : proper a) {D : Set (Node ι)} (hd : D.Finite) : IsOpen (cyl x D) := by
  simp only [cyl, ofPred_forall]
  exact hd.isOpen_biInter fun s _ ↦
    (isOpen_discrete {x.val s}).preimage (show Continuous (fun y : proper a ↦ y.val s) from
      (continuous_apply s).comp continuous_subtypeVal)

lemma cyl_basis {U : Set (proper a)} (hu : IsOpen U) {x : proper a} (hx : x ∈ U) :
    ∃ D : Set (Node ι), D.Finite ∧ cyl x D ⊆ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨D, f, hf, sub⟩ := isOpen_pi_iff.mp hv x.val hx
  exact ⟨D, D.finite_toSet, fun y hy ↦ sub fun i hi ↦ hy i hi ▸ (hf i hi).2⟩

lemma extend {D : Set (Node ι)} (hd : D.Finite) (f : Node ι → ℕ)
    (h : ∀ s ∈ D, ∀ t ∈ D, Edge a s t → f s ≠ f t) :
    ∃ x : proper a, ∀ s ∈ D, x.val s = f s := by
  classical
  let := Encodable.ofCountable (Node ι)
  obtain ⟨m, hm⟩ := (hd.image f).bddAbove
  let g (s : Node ι) := if s ∈ D then f s else m + 1 + Encodable.encode s
  refine ⟨⟨g, ?_⟩, fun _ hs ↦ ite_eq_left hs⟩
  intro s t he
  by_cases hs : s ∈ D
  · have hle : f s ≤ m := hm (mem_image_of_mem f hs)
    by_cases ht : t ∈ D
    · simpa only [g, ite_eq_left hs, ite_eq_left ht] using h s hs t ht he
    · simp only [g, ite_eq_left hs, ite_eq_right ht]
      omega
  · by_cases ht : t ∈ D
    · have hle : f t ≤ m := hm (mem_image_of_mem f ht)
      simp only [g, ite_eq_right hs, ite_eq_left ht]
      omega
    · simp only [g, ite_eq_right hs, ite_eq_right ht]
      intro hst
      have hst' := Encodable.encode_injective (Nat.add_left_cancel hst)
      exact (he.lt a).ne (congrArg (rank a) hst'.symm)

lemma cyl_variation (x : proper a) {D : Set (Node ι)} (hd : D.Finite)
    {s : Node ι} (hs : s ∉ D) (k : ℕ) :
    ∃ y ∈ cyl x D, y.val s ≠ k := by
  obtain ⟨m, hm⟩ := ((hd.image x.val).insert k).bddAbove
  classical
  let f := Function.update x.val s (m + 1)
  have eq (t) (ht : t ∈ D) : f t = x.val t :=
    Function.update_of_ne (show t ≠ s from fun h ↦ hs (h ▸ ht)) _ _
  have lt (t) (ht : t ∈ D) : f t < f s := by
    rw [eq t ht, show f s = m + 1 by simp [f]]
    exact Nat.lt_succ_of_le (hm (mem_insert_of_mem _ (mem_image_of_mem _ ht)))
  obtain ⟨y, hy⟩ := extend (a := a) (hd.insert s) f (by
    rintro u (rfl | hu) v (rfl | hv) he
    · exact (lt_irrefl _ (he.lt a)).elim
    · exact (lt _ hv).ne'
    · exact (lt _ hu).ne
    · rw [eq _ hu, eq _ hv]
      exact x.property _ _ he)
  refine ⟨y, fun t ht ↦ (hy t (mem_insert_of_mem _ ht)).trans (eq t ht), ?_⟩
  rw [hy s (mem_insert _ _), show f s = m + 1 by simp [f]]
  exact (Nat.lt_succ_of_le (hm (mem_insert _ _))).ne'

/-- The low-rank part of a cylinder can be made to preserve compatibility
with every cylinder of strictly lower rank. -/
lemma restrict_cyl (x : proper a) {D : Set (Node ι)} (hd : D.Finite) (j : WithBot ι) :
    ∃ E : Set (Node ι), E.Finite ∧ (∀ s ∈ E, rank a s ≤ j) ∧
      ∀ z ∈ cyl x E, ∀ F : Set (Node ι), F.Finite → (∀ s ∈ F, rank a s < j) →
      (cyl x D ∩ cyl z F).Nonempty := by
  classical
  obtain ⟨E, he, hle, hmem, hcross⟩ := restrict_domain a D hd j
  refine ⟨E, he, hle, fun z hz F hf hlt ↦ ?_⟩
  let f (s) := if s ∈ D then x.val s else z.val s
  have eq (s) (hs : s ∈ D) : f s = x.val s := ite_eq_left hs
  have eq' (s) (hs : s ∈ F) : f s = z.val s := by
    by_cases h : s ∈ D
    · exact (eq s h).trans (hz _ (hmem s h (hlt _ hs).le)).symm
    · exact ite_eq_right h
  have good : ∀ s ∈ D ∪ F, ∀ t ∈ D ∪ F, Edge a s t → f s ≠ f t := by
    rintro s (hs | hs) t (ht | ht) h
    · rw [eq _ hs, eq _ ht]
      exact x.property _ _ h
    · rw [eq _ hs, eq' _ ht]
      rcases le_or_gt (rank a s) j with hc | hc
      · rw [← hz _ (hmem s hs hc)]
        exact z.property _ _ h
      · rw [hz _ (hcross s hs hc t h (hlt t ht))]
        exact x.property _ _ h
    · rw [eq' _ hs, eq _ ht, ← hz _ (hmem t ht ((h.lt a).trans (hlt _ hs)).le)]
      exact z.property _ _ h
    · rw [eq' _ hs, eq' _ ht]
      exact z.property _ _ h
  obtain ⟨w, hw⟩ := extend (hd.union hf) f good
  exact ⟨w, fun s h ↦ (hw _ (.inl h)).trans (eq s h),
    fun s h ↦ (hw _ (.inr h)).trans (eq' s h)⟩

lemma no_isolated (x : proper a) : ¬ IsOpen ({x} : Set (proper a)) := by
  intro h
  obtain ⟨D, hd, sub⟩ := cyl_basis h (mem_singleton x)
  obtain ⟨s, hs⟩ := hd.exists_notMem
  obtain ⟨y, hy, hn⟩ := cyl_variation x hd hs (x.val s)
  exact hn (congrArg (fun z : proper a ↦ z.val s) (mem_singleton_iff.mp (sub hy)))

/-- A coloring in which every available color is used by a child. -/
def Full (x : proper a) : Prop :=
  ∀ s, rank a s ≠ ⊥ → ∀ k : ℕ, x.val s ≠ k → ∃ n, x.val (child a s n) = k

lemma full_residual (a : ι) : ∀ᶠ x in residual (proper a), Full x := by
  simp only [Full, eventually_countable_forall]
  intro s hs k
  let U := {x : proper a | x.val s = k} ∪
    ⋃ n, {x : proper a | x.val (child a s n) = k}
  have ho (t) : IsOpen {x : proper a | x.val t = k} :=
    (isOpen_discrete {k}).preimage (show Continuous (fun x : proper a ↦ x.val t) from
      (continuous_apply t).comp continuous_subtypeVal)
  have hd : Dense U := by
    apply dense_iff_inter_open.mpr
    rintro V hv ⟨x, hx⟩
    by_cases hsk : x.val s = k
    · exact ⟨x, hx, .inl hsk⟩
    obtain ⟨D, hD, hsub⟩ := cyl_basis hv hx
    have hf := hD.union (hD.image List.tail)
    obtain ⟨n, hn⟩ := (hf.preimage (child_injective a s).injOn).exists_notMem
    let t := child a s n
    have ht : t ∉ D ∪ List.tail '' D := hn
    classical
    let f := Function.update x.val t k
    have hg : f t = k := Function.update_self _ _ _
    have he (u) (hu : u ∈ D) : f u = x.val u :=
      Function.update_of_ne (show u ≠ t from fun h ↦ ht (.inl (h ▸ hu))) _ _
    obtain ⟨y, hy⟩ := extend (a := a) (hD.insert t) f (by
      intro u hu v hv' e
      rcases mem_insert_iff.mp hu with rfl | hu
      · rcases mem_insert_iff.mp hv' with rfl | hv'
        · exact (lt_irrefl _ (e.lt a)).elim
        · exact (ht (.inr ⟨_, hv', e.tail a⟩)).elim
      · rcases mem_insert_iff.mp hv' with rfl | hv'
        · rw [he _ hu, hg, ← e.tail a]
          exact hsk
        · rw [he _ hu, he _ hv']
          exact x.property _ _ e)
    refine ⟨y, hsub (fun u hu ↦ (hy _ (mem_insert_of_mem _ hu)).trans (he u hu)),
      .inr (mem_iUnion.mpr ⟨n, (hy _ (mem_insert _ _)).trans hg⟩)⟩
  filter_upwards [residual_of_dense_open ((ho s).union (isOpen_iUnion fun n ↦
    ho (child a s n))) hd] with x hx h
  exact mem_iUnion.mp (hx.resolve_left h)

end TopologyByExample.OpenProblems.Resolved.LuzinLevels
