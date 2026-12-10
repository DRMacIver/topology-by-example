/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# TBE-OP-4343: no nondegenerate connected normal `T₁` space is weakly `σ`-discrete

We disprove `PearlTopologyProceedings1.PearlK03WeaklySigmaDiscreteConnectedNormal`, Nyikos's
question (Problem K3 in Pearl's *Problems from Topology Proceedings*) whether some connected
normal space is weakly `σ`-discrete, that is, the union of discrete subspaces `D 0, D 1, …` such
that each finite union `⋃ i < n, D i` is closed.

Given two points, separate them by disjoint closed sets and enlarge these along the exhaustion.
At each step, the part of the new layer outside the interiors of the two closed sets is closed and
discrete, so all of its subsets are closed; normality assigns its points to the two sides and
enlarges both sets. The unions of the interiors split the space.

The argument is elementary for the question as printed; no published source recording this answer
was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4343

variable {X : Type*} [TopologicalSpace X]

private structure Separation (F : Set X) where
  left : Set X
  right : Set X
  closedLeft : IsClosed left
  closedRight : IsClosed right
  separate : Disjoint left right
  cover : F ⊆ interior left ∪ interior right

private theorem extend [NormalSpace X] {F D : Set X} (p : Separation F)
    (hc : IsClosed (F ∪ D)) (hd : IsDiscrete D) :
    ∃ q : Separation (F ∪ D), p.left ⊆ interior q.left ∧ p.right ⊆ interior q.right := by
  classical
  let R := (F ∪ D) \ (interior p.left ∪ interior p.right)
  have hRc : IsClosed R := hc.sdiff (isOpen_interior.union isOpen_interior)
  have hRD : R ⊆ D := fun _ h ↦ h.1.resolve_left (fun hf ↦ h.2 (p.cover hf))
  let : DiscreteTopology R := (hd.mono hRD).to_subtype
  have hclosed : IsClosed (R \ p.right) := by
    have h := hRc.isClosedEmbedding_subtypeVal.isClosedMap
      (Subtype.val ⁻¹' p.rightᶜ : Set R) (isClosed_discrete _)
    simpa only [Subtype.image_preimage_coe, inter_comm, sdiff_eq] using h
  let A := p.left ∪ (R \ p.right)
  have hA : IsClosed A := p.closedLeft.union hclosed
  have hAB : A ⊆ p.rightᶜ := by
    rintro _ (hl | hr)
    · exact fun h ↦ disjoint_left.mp p.separate hl h
    · exact hr.2
  obtain ⟨U, hUo, hAU, hUB⟩ := normal_exists_closure_subset hA p.closedRight.isOpen_compl hAB
  obtain ⟨V, hVo, hBV, hVU⟩ := normal_exists_closure_subset p.closedRight
    (s := p.right) (t := (closure U)ᶜ) isClosed_closure.isOpen_compl
    (fun _ hb hu ↦ hUB hu hb)
  have hA' : A ⊆ interior (closure U) :=
    hAU.trans (interior_maximal subset_closure hUo)
  have hB' : p.right ⊆ interior (closure V) :=
    hBV.trans (interior_maximal subset_closure hVo)
  refine ⟨⟨closure U, closure V, isClosed_closure, isClosed_closure,
    disjoint_left.mpr (fun _ hu hv ↦ hVU hv hu), ?_⟩, subset_union_left.trans hA', hB'⟩
  intro x hx
  by_cases hr : x ∈ p.right
  · exact Or.inr (hB' hr)
  · apply Or.inl
    apply hA'
    by_cases hl : x ∈ p.left
    · exact Or.inl hl
    · exact Or.inr ⟨⟨hx, fun h ↦ h.elim (fun hi ↦ hl (interior_subset hi))
        (fun hi ↦ hr (interior_subset hi))⟩, hr⟩

/-- A connected normal T₁ space with the stated discrete exhaustion is a subsingleton. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlK03WeaklySigmaDiscreteConnectedNormal := by
  classical
  rintro ⟨X, t, D, hnt, hnormal, ht1, hconn, hdisc, hclosed, hcover⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let F (n : ℕ) := ⋃ i < n, D i
  have hstep (n : ℕ) (p : Separation (F n)) :
      ∃ q : Separation (F (n + 1)), p.left ⊆ interior q.left ∧ p.right ⊆ interior q.right := by
    have he : F (n + 1) = F n ∪ D n := biUnion_lt_succ D n
    have hc : IsClosed (F (n + 1)) := hclosed _
    rw [he] at hc ⊢
    exact extend p hc (hdisc n)
  let start : Separation (F 0) :=
    ⟨{a}, {b}, isClosed_singleton, isClosed_singleton, disjoint_singleton.mpr hab, by simp [F]⟩
  let seq : (n : ℕ) → Separation (F n) := Nat.rec start (fun n p ↦ (hstep n p).choose)
  have hg (n : ℕ) : (seq n).left ⊆ interior (seq (n + 1)).left ∧
      (seq n).right ⊆ interior (seq (n + 1)).right := (hstep n (seq n)).choose_spec
  have hL : Monotone (fun n ↦ (seq n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hg n).1.trans interior_subset
  have hR : Monotone (fun n ↦ (seq n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hg n).2.trans interior_subset
  let U := ⋃ n, interior (seq n).left
  let V := ⋃ n, interior (seq n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (seq (max i j)).separate
      (hL (le_max_left i j) (interior_subset hi)) (hR (le_max_right i j) (interior_subset hj))
  have hc : univ ⊆ U ∪ V := by
    intro x _
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
    have hx : x ∈ F (n + 1) := mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self n, hn⟩
    exact ((seq (n + 1)).cover hx).imp (fun h ↦ mem_iUnion.mpr ⟨n + 1, h⟩)
      (fun h ↦ mem_iUnion.mpr ⟨n + 1, h⟩)
  have ha : a ∈ U := mem_iUnion.mpr ⟨1, (hg 0).1 (mem_singleton a)⟩
  have hb : b ∈ V := mem_iUnion.mpr ⟨1, (hg 0).2 (mem_singleton b)⟩
  rcases isPreconnected_univ.subset_or_subset (isOpen_iUnion fun _ ↦ isOpen_interior)
    (isOpen_iUnion fun _ ↦ isOpen_interior) hd hc with h | h
  · exact disjoint_left.mp hd (h (mem_univ b)) hb
  · exact disjoint_left.mp hd ha (h (mem_univ a))

end TopologyByExample.OpenProblems.Solutions.TbeOp4343
