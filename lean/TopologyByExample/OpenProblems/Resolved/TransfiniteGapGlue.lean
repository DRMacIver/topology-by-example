/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapFinite
public import TopologyByExample.OpenProblems.Resolved.AttachCut
public import TopologyByExample.OpenProblems.Resolved.AttachSplit
public import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import Mathlib.Tactic

/-!
# Gluing cuts along the compact remainder

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Set Filter Topology TopologicalSpace
open scoped unitInterval

open ClosedUnions Attach

/-- A cutting step with a specified bound on the residual set. -/
def Step {Y : Type} [TopologicalSpace Y] (K : Set Y) (r : Set Y → Prop) : Prop :=
  ∀ A B : Set Y, IsClosed A → IsClosed B → Disjoint A B →
    ∃ P Q : Set Y, IsClosed P ∧ IsClosed Q ∧ K ⊆ P ∪ Q ∧ Disjoint P B ∧ Disjoint Q A ∧
      r (K ∩ (P ∩ Q))

/-- Cutting down to a finite bound depending on the separation problem. -/
def Limit {Y : Type} [TopologicalSpace Y] (K : Set Y) : Prop :=
  Step K (fun L ↦ ∃ k, Cut k L)

variable {X : ℕ → Type} [∀ n, TopologicalSpace (X n)] {g : ∀ n, X n → Z}

private theorem away {L : Set Z} (hL : IsClosed L) {B : Set (Space g)} (hB : IsClosed B)
    (hd : Disjoint L (Attach.base g ⁻¹' B)) :
    ∀ᶠ n in atTop, Disjoint (g n ⁻¹' L) (Attach.block g n ⁻¹' B) := by
  obtain ⟨E, hE⟩ := exists_finset_of_base_subset
    (((hL.preimage (continuous_proj g)).inter hB).isOpen_compl)
    fun z h ↦ disjoint_left.mp hd h.1 h.2
  filter_upwards [eventually_gt_atTop (E.sup id)] with n hn
  exact disjoint_left.mpr fun p hp hb ↦ hE n
    (fun h ↦ hn.not_ge (Finset.le_sup (f := id) h)) p ⟨hp, hb⟩

private def pieces (g : ∀ n, X n → Z) (L : Set Z) (R : ∀ n, Set (X n)) :=
  Attach.base g '' L ∪ ⋃ n, Attach.block g n '' R n

omit [∀ n, TopologicalSpace (X n)] in
private theorem block_mem {L : Set Z} {R : ∀ n, Set (X n)} {n : ℕ} {x : X n} :
    Attach.block g n x ∈ pieces g L R ↔ x ∈ R n := by
  constructor
  · rintro (⟨z, -, e⟩|h)
    · exact (block_ne_base g n x z e.symm).elim
    obtain ⟨j, y, hy, e⟩ := mem_iUnion.mp h
    obtain rfl := block_index g e
    exact block_injective g _ e ▸ hy
  · exact fun hx ↦ .inr (mem_iUnion.mpr ⟨_, x, hx, rfl⟩)

private theorem closed_pieces [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]
    (hg : ∀ n, Continuous (g n)) {L : Set Z} (hL : IsClosed L)
    {R : ∀ n, Set (X n)} (hR : ∀ n, IsClosed (R n))
    (hr : ∀ᶠ n in atTop, R n ⊆ g n ⁻¹' L) : IsClosed (pieces g L R) := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hr
  refine isClosed_pieces hg hR fun z hz ↦
    ⟨Lᶜ, Finset.range N, hL.isOpen_compl, hz, fun _ h ↦ h, fun n hn p hp h ↦ hp ?_⟩
  exact hN n (le_of_not_gt (mt Finset.mem_range.mpr hn)) h

omit [∀ n, TopologicalSpace (X n)] in
private theorem disjoint_pieces {L : Set Z} {B : Set (Space g)} {R : ∀ n, Set (X n)}
    (hd : Disjoint L (Attach.base g ⁻¹' B)) (h : ∀ n, Disjoint (R n) (Attach.block g n ⁻¹' B)) :
    Disjoint (pieces g L R) B := by
  apply disjoint_left.mpr
  rintro _ (⟨z, hz, rfl⟩|hx) hb
  · exact disjoint_left.mp hd hz hb
  obtain ⟨n, p, hp, rfl⟩ := mem_iUnion.mp hx
  exact disjoint_left.mp (h n) hp hb

/-- If the blockwise requirements can eventually be met for each test,
they can be met by the restriction of a global cut. -/
theorem glue [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)] [∀ n, NormalSpace (X n)]
    (hg : ∀ n, Continuous (g n)) (K : Set (Space g))
    (r : ∀ n, Set (X n) → Prop)
    (h : ∀ i, ∀ᶠ n in atTop, ∃ U V : Set (X n), IsClosed U ∧ IsClosed V ∧
      Attach.block g n ⁻¹' K ⊆ U ∪ V ∧ U ⊆ g n ⁻¹' (tests i).sets 0 ∧
      V ⊆ g n ⁻¹' (tests i).sets 1 ∧ r n (Attach.block g n ⁻¹' K ∩ (U ∩ V))) :
    Step K (fun L ↦ ∀ᶠ n in atTop, r n (Attach.block g n ⁻¹' L)) := by
  intro A B hA hB hd
  obtain ⟨i, h₀, h₁⟩ := tests_complete (hA.preimage (continuous_base g))
    (hB.preimage (continuous_base g)) (hd.preimage _)
  let L := (tests i).sets
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((h i).and
    ((away ((tests i).closed 0) hB h₀).and (away ((tests i).closed 1) hA h₁)))
  have aux (n : ℕ) : ∃ U V : Set (X n), IsClosed U ∧ IsClosed V ∧
      Attach.block g n ⁻¹' K ⊆ U ∪ V ∧ Disjoint U (Attach.block g n ⁻¹' B) ∧
      Disjoint V (Attach.block g n ⁻¹' A) ∧ (N ≤ n →
      U ⊆ g n ⁻¹' L 0 ∧ V ⊆ g n ⁻¹' L 1 ∧ r n (Attach.block g n ⁻¹' K ∩ (U ∩ V))) := by
    by_cases hn : N ≤ n
    · obtain ⟨⟨U,V,hu,hv,hc,ha,hb,hr⟩,ha',hb'⟩ := hN n hn
      exact ⟨_,_,hu,hv,hc,ha'.mono_left ha,hb'.mono_left hb,fun _ ↦ ⟨ha,hb,hr⟩⟩
    · obtain ⟨W, hw, ha, hb⟩ := normal_exists_closure_subset
        (hA.preimage (Attach.continuous_block hg n))
        (hB.preimage (Attach.continuous_block hg n)).isOpen_compl
        (disjoint_left.mp (hd.preimage _))
      exact ⟨closure W, Wᶜ, isClosed_closure, hw.isClosed_compl,
        fun x _ ↦ (em (x ∈ W)).imp (fun h ↦ subset_closure h) id,
        disjoint_left.mpr fun _ h ↦ hb h, disjoint_left.mpr fun _ h b ↦ h (ha b),
        fun h ↦ (hn h).elim⟩
  choose U V hu hv hc hb ha hr using aux
  refine ⟨pieces g (L 0) U, pieces g (L 1) V,
    closed_pieces hg ((tests i).closed 0) hu
      ((eventually_ge_atTop N).mono fun n hn ↦ (hr n hn).1),
    closed_pieces hg ((tests i).closed 1) hv
      ((eventually_ge_atTop N).mono fun n hn ↦ (hr n hn).2.1),
    ?_, disjoint_pieces h₀ hb, disjoint_pieces h₁ ha, ?_⟩
  · intro x hx
    rcases Attach.cases g x with ⟨z,rfl⟩|⟨n,p,rfl⟩
    · have hz := (tests i).mem z
      rcases (show ∀ b : Bit, b = 0 ∨ b = 1 by decide) ((tests i).pick z) with e|e <;> rw [e] at hz
      · exact .inl (.inl ⟨_,hz,rfl⟩)
      · exact .inr (.inl ⟨_,hz,rfl⟩)
    · exact (hc n (show p ∈ Attach.block g n ⁻¹' K from hx)).imp block_mem.mpr block_mem.mpr
  · filter_upwards [eventually_ge_atTop N] with n hn
    rw [preimage_inter, preimage_inter, show Attach.block g n ⁻¹' pieces g (L 0) U = U n
      from Set.ext fun _ ↦ block_mem, show Attach.block g n ⁻¹' pieces g (L 1) V = V n
      from Set.ext fun _ ↦ block_mem]
    exact (hr n hn).2.2

variable [∀ n, CompactSpace (X n)] [∀ n, T2Space (X n)]

private def initial (g : ∀ n, X n → Z) (N : ℕ) : Set (Space g) :=
  range (Attach.base g) ∪ ⋃ n < N, range (Attach.block g n)

private theorem initial_finite (hg : ∀ n, Continuous (g n)) (he : ∀ n, Eucl (X n)) (N : ℕ) :
    IsClosed (initial g N) ∧ ∃ k, Cut k (initial g N) := by
  induction N with
  | zero =>
    obtain ⟨k, hk⟩ := Eucl.six.finite.2
    simpa [initial] using And.intro (isClosedEmbedding_base (g := g)).isClosed_range
      (show ∃ k, Cut k (range (Attach.base g)) from
        ⟨_, by rw [← image_univ]; exact cut_image isClosedEmbedding_base hk⟩)
  | succ N ih =>
    have e : initial g (N + 1) = initial g N ∪ range (Attach.block g N) := by
      unfold initial
      rw [union_assoc]
      congr 1
      ext p
      simp only [mem_union, mem_iUnion, Nat.lt_succ_iff, le_iff_lt_or_eq]
      grind
    rw [e]
    have hd : Disjoint (initial g N) (range (Attach.block g N)) := by
      apply disjoint_left.mpr
      rintro _ (⟨z,rfl⟩|h) ⟨p,hp⟩
      · exact block_ne_base g _ _ _ hp
      obtain ⟨i, hi, x, rfl⟩ := mem_iUnion₂.mp h
      exact hi.ne (block_index g hp.symm)
    obtain ⟨hc, k, hk⟩ := ih
    obtain ⟨m, hm⟩ := (he N).finite.2
    have ht := isClosedEmbedding_block hg N
    have h' := cut_image ht hm
    rw [image_univ] at h'
    exact ⟨hc.union ht.isClosed_range, max k (m + 1),
      (GeneralPosition.cut_le (le_max_left _ _) hk).disjoint_union
        (GeneralPosition.cut_le (le_max_right _ _) h') hc ht.isClosed_range hd⟩

private theorem residual (hg : ∀ n, Continuous (g n)) (he : ∀ n, Eucl (X n))
    {K : Set (Space g)} (h : ∀ᶠ n in atTop, Attach.block g n ⁻¹' K = ∅) : ∃ k, Cut k K := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp h
  obtain ⟨k, hk⟩ := (initial_finite hg he N).2
  refine ⟨k, hk.mono ?_⟩
  intro x hx
  rcases Attach.cases g x with ⟨z,rfl⟩|⟨n,p,rfl⟩
  · exact .inl ⟨z,rfl⟩
  · have hn : n < N := lt_of_not_ge fun h ↦
      (show p ∉ Attach.block g n ⁻¹' K by rw [hN n h]; simp) hx
    exact .inr (mem_iUnion₂.mpr ⟨n,hn,p,rfl⟩)

/-- Every binary cut can be made so that the next one leaves a finite-dimensional set. -/
theorem upper (hg : ∀ n, Continuous (g n)) (he : ∀ n, Eucl (X n))
    (hs : ∀ n i, i < n → Split (g n) n i) : Step (univ : Set (Space g)) Limit := by
  have : ∀ n, NormalSpace (X n) := fun n ↦ inferInstance
  let r (n : ℕ) (K : Set (X n)) := ∀ j < n, ∃ U V : Set (X n),
    IsClosed U ∧ IsClosed V ∧ K ⊆ U ∪ V ∧ U ⊆ g n ⁻¹' (tests j).sets 0 ∧
    V ⊆ g n ⁻¹' (tests j).sets 1 ∧ Disjoint U V
  have h := glue hg univ r (fun i ↦ by
    filter_upwards [eventually_gt_atTop i] with n hn
    simpa [r, Split] using hs n i hn)
  intro A B ha hb hd
  obtain ⟨P,Q,hP,hQ,hc,h₀,h₁,hr⟩ := h A B ha hb hd
  refine ⟨_,_,hP,hQ,hc,h₀,h₁,?_⟩
  intro C D hc hd hcd
  obtain ⟨U,V,hu,hv,hw,ha,hb,ht⟩ := glue hg (univ ∩ (P ∩ Q)) (fun _ K ↦ K = ∅)
    (fun j ↦ by
      filter_upwards [hr, eventually_gt_atTop j] with n h hn
      obtain ⟨U,V,hu,hv,hw,ha,hb,ht⟩ := h j hn
      exact ⟨_,_,hu,hv,hw,ha,hb,by rw [disjoint_iff_inter_eq_empty.mp ht, inter_empty]⟩)
    C D hc hd hcd
  exact ⟨_,_,hu,hv,hw,ha,hb,residual hg he ht⟩

end TopologyByExample.OpenProblems.Resolved.Gap
