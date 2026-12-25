/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.WeakLines
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03
public import TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PointGames

/-!
# A uniquely homogeneous LC¹ space that is not a W-space

We coarsen the weak topology of the rigid system of lines. A proper closed set must be covered by
finitely many lines, a finite set, and a countable subset of finitely many translates of a
transversal, which is a set with one point for each column. The lines are remembered, so the space
is uniquely homogeneous.

A second transversal meets each proper closed set in a finite set. Hence each map from the
boundary of the square to an open set extends to the square: map the interior injectively to the
second transversal. So the space is `LC¹`. The countable subsets of the first transversal are
closed, and each neighbourhood of a point contains points of the first transversal. Hence
the opponent wins the convergence game at the empty set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology unitInterval
open scoped symmDiff

namespace TopologyByExample.OpenProblems.Resolved.RigidLines

/-! ### Transversals -/

/-- The two vertices `(c, 0)` and `(c, k + 2)`. -/
@[expose] def gap (k : ℕ) (c : ℕ → Bool) : Finset Vertex := {(c, 0), (c, k + 2)}

theorem card_gap (k : ℕ) (c : ℕ → Bool) : (gap k c).card = 2 :=
  Finset.card_pair (by simp)

/-- The points with one gap of a fixed length. -/
@[expose] def gapPoint (k : ℕ) (c : ℕ → Bool) : Pt := ⟨gap k c, by rw [card_gap]; exact even_two⟩

theorem mem_gap {k : ℕ} {c : ℕ → Bool} {v : Vertex} :
    v ∈ gap k c ↔ v = (c, 0) ∨ v = (c, k + 2) := by
  rw [gap, Finset.mem_insert, Finset.mem_singleton]

theorem gap_injective {k l : ℕ} {c d : ℕ → Bool} (h : gap k c = gap l d) : c = d ∧ k = l := by
  have h1 : ((c, k + 2) : Vertex) ∈ gap l d := h ▸ mem_gap.mpr (Or.inr rfl)
  rcases mem_gap.mp h1 with h1 | h1
  · simp at h1
  · simpa using h1

theorem gapPoint_injective (k : ℕ) : Function.Injective (gapPoint k) := fun _ _ h ↦
  (gap_injective (congrArg Subtype.val h)).1

/-- Sets in one column. -/
private def OneColumn (e : Finset Vertex) : Prop := ∀ v ∈ e, ∀ w ∈ e, v.1 = w.1

private theorem oneColumn_seg (c : ℕ → Bool) (n w : ℕ) : OneColumn (seg c n w) :=
  fun _ hv _ hw ↦ (mem_seg.mp hv).1.trans (mem_seg.mp hw).1.symm

private theorem oneColumn_gap (k : ℕ) (c : ℕ → Bool) : OneColumn (gap k c) := by
  have h (v : Vertex) (hv : v ∈ gap k c) : v.1 = c := by
    rcases mem_gap.mp hv with rfl | rfl <;> rfl
  exact fun v hv w hw ↦ (h v hv).trans (h w hw).symm

private theorem eq_empty_of_gap {k : ℕ} {c : ℕ → Bool} {a : Finset Vertex}
    (hc : ∀ v ∈ a, v.1 ≠ c) (h : OneColumn (gap k c ∆ a)) : a = ∅ := by
  by_contra hne
  obtain ⟨v, hv⟩ := Finset.nonempty_of_ne_empty hne
  have h1 : v ∈ gap k c ∆ a := by
    refine Finset.mem_symmDiff.mpr (Or.inr ⟨hv, fun h ↦ hc v hv ?_⟩)
    rcases mem_gap.mp h with rfl | rfl <;> rfl
  have h2 : ((c, 0) : Vertex) ∈ gap k c ∆ a :=
    Finset.mem_symmDiff.mpr (Or.inl ⟨mem_gap.mpr (Or.inl rfl), fun h ↦ hc _ h rfl⟩)
  exact hc v hv (h _ h1 _ h2)

private theorem finite_gap {k : ℕ} (a : Finset Vertex) {B : Set (Finset Vertex)}
    (hB : ∀ e ∈ B, OneColumn e) (hk : ∀ c, gap k c ∉ B) : {c | gap k c ∆ a ∈ B}.Finite := by
  refine (a.finite_toSet.image Prod.fst).subset fun c hc ↦ ?_
  by_contra h
  have h1 : a = ∅ := eq_empty_of_gap (fun v hv hvc ↦ h ⟨v, hv, hvc⟩) (hB _ hc)
  have hc : gap k c ∆ a ∈ B := hc
  rw [h1, ← Finset.bot_eq_empty, symmDiff_bot] at hc
  exact hk c hc

private theorem gap_notMem_sing (k : ℕ) (c : ℕ → Bool) : gap k c ∉ Sing := by
  rintro ⟨v, hv⟩
  have := congrArg Finset.card hv
  rw [card_gap] at this
  simp at this

private theorem gap_notMem_code (k : ℕ) (c : ℕ → Bool) : gap k c ∉ Code := by
  rintro ⟨d, n, h | ⟨-, h⟩⟩
  · have h1 := mem_seg.mp (h ▸ mem_gap.mpr (Or.inl rfl) : ((c, 0) : Vertex) ∈ _)
    have h2 := mem_seg.mp (h ▸ mem_gap.mpr (Or.inr rfl) : ((c, k + 2) : Vertex) ∈ _)
    have h3 := h1.2.1
    have h4 := h2.2.2
    dsimp only at h3 h4
    omega
  · have := congrArg Finset.card h
    rw [card_gap, card_seg] at this
    omega

/-- A transversal meets each line in a finite set. -/
theorem finite_gap_line (k : ℕ) {L : Set Pt} (hL : IsLine L) : (gapPoint k ⁻¹' L).Finite := by
  obtain ⟨a, ⟨-, rfl⟩ | ⟨-, rfl⟩⟩ := hL
  · refine finite_gap a (fun e he ↦ ?_) (gap_notMem_sing k)
    obtain ⟨v, rfl⟩ := he
    intro x hx y hy
    rw [Finset.mem_singleton.mp hx, Finset.mem_singleton.mp hy]
  · refine finite_gap a (fun e he ↦ ?_) (gap_notMem_code k)
    obtain ⟨d, n, rfl | ⟨-, rfl⟩⟩ := he <;> exact oneColumn_seg _ _ _

/-- The second transversal meets each translate of the first in a finite set. -/
theorem finite_gap_translate (a : Pt) :
    (gapPoint 1 ⁻¹' (translate a '' range (gapPoint 0))).Finite := by
  refine (finite_gap (k := 1) a.val (B := range (gap 0)) ?_ ?_).subset ?_
  · rintro _ ⟨c, rfl⟩
    exact oneColumn_gap 0 c
  · rintro c ⟨d, h⟩
    exact absurd (gap_injective h).2 (by decide)
  · rintro c ⟨_, ⟨d, rfl⟩, h⟩
    refine ⟨d, ?_⟩
    have h1 : gap 0 d ∆ a.val = gap 1 c := congrArg Subtype.val h
    rw [← h1, symmDiff_symmDiff_cancel_right]

/-! ### The topology -/

/-- Countable subsets of a finite set and finitely many translates of the first transversal. -/
@[expose] def Thin (D : Set Pt) : Prop :=
  D.Countable ∧ ∃ A : Set Pt, A.Finite ∧ D ⊆ A ∪ ⋃ a ∈ A, translate a '' range (gapPoint 0)

theorem Thin.mono {D E : Set Pt} (hE : Thin E) (h : D ⊆ E) : Thin D :=
  ⟨hE.1.mono h, hE.2.imp fun _ hA ↦ ⟨hA.1, h.trans hA.2⟩⟩

theorem Thin.union {D E : Set Pt} (hD : Thin D) (hE : Thin E) : Thin (D ∪ E) := by
  obtain ⟨hD, A, hA, hDA⟩ := hD
  obtain ⟨hE, B, hB, hEB⟩ := hE
  refine ⟨hD.union hE, A ∪ B, hA.union hB, union_subset ?_ ?_⟩
  · exact hDA.trans (union_subset_union subset_union_left
      (biUnion_subset_biUnion_left subset_union_left))
  · exact hEB.trans (union_subset_union subset_union_right
      (biUnion_subset_biUnion_left subset_union_right))

theorem thin_of_finite {D : Set Pt} (hD : D.Finite) : Thin D :=
  ⟨hD.countable, D, hD, subset_union_left⟩

theorem Thin.preimage {D : Set Pt} (hD : Thin D) (a : Pt) : Thin (translate a ⁻¹' D) := by
  obtain ⟨hD, A, hA, hDA⟩ := hD
  refine ⟨hD.preimage (translate a).injective, translate a ⁻¹' A,
    hA.preimage (translate a).injective.injOn, fun x hx ↦ ?_⟩
  rcases hDA hx with h | h
  · exact Or.inl h
  · obtain ⟨b, hb, t, ht, htx⟩ := mem_iUnion₂.mp h
    refine Or.inr (mem_iUnion₂.mpr ⟨translate a b, ?_, t, ht, ?_⟩)
    · change translate a (translate a b) ∈ A
      rwa [show translate a (translate a b) = b from (translate a).left_inv b]
    · refine (translate a).injective (Eq.trans ?_ htx)
      refine Subtype.ext ?_
      change (t.val ∆ (b.val ∆ a.val)) ∆ a.val = t.val ∆ b.val
      rw [← symmDiff_assoc, symmDiff_symmDiff_cancel_right]

/-- Finitely many lines cover a set up to a thin set. -/
@[expose] def Covered (C : Set Pt) : Prop :=
  ∃ 𝓛 : Set (Set Pt), 𝓛.Finite ∧ (∀ L ∈ 𝓛, IsLine L) ∧ Thin (C \ ⋃₀ 𝓛)

theorem Covered.mono {C D : Set Pt} (hD : Covered D) (h : C ⊆ D) : Covered C := by
  obtain ⟨𝓛, h1, h2, h3⟩ := hD
  exact ⟨𝓛, h1, h2, h3.mono (sdiff_subset_sdiff_left h)⟩

theorem Covered.union {C D : Set Pt} (hC : Covered C) (hD : Covered D) : Covered (C ∪ D) := by
  obtain ⟨𝓛, h1, h2, h3⟩ := hC
  obtain ⟨𝓜, h4, h5, h6⟩ := hD
  refine ⟨𝓛 ∪ 𝓜, h1.union h4, fun L hL ↦ hL.elim (h2 L) (h5 L), (h3.union h6).mono ?_⟩
  rintro x ⟨hx, hxL⟩
  rw [sUnion_union, mem_union, not_or] at hxL
  exact hx.elim (fun h ↦ Or.inl ⟨h, hxL.1⟩) fun h ↦ Or.inr ⟨h, hxL.2⟩

theorem Covered.preimage {C : Set Pt} (hC : Covered C) (a : Pt) :
    Covered (translate a ⁻¹' C) := by
  obtain ⟨𝓛, h1, h2, h3⟩ := hC
  refine ⟨(translate a '' ·) '' 𝓛, h1.image _, ?_, (h3.preimage a).mono ?_⟩
  · rintro _ ⟨L, hL, rfl⟩
    exact isLine_translate a (h2 L hL)
  · rintro x ⟨hx, hxL⟩
    refine ⟨hx, fun ⟨L, hL, hxL'⟩ ↦ hxL ⟨_, mem_image_of_mem _ hL, translate a x, hxL', ?_⟩⟩
    exact (translate a).left_inv x

/-- The second transversal meets each covered set in a finite set. -/
theorem Covered.finite {C : Set Pt} (hC : Covered C) : (gapPoint 1 ⁻¹' C).Finite := by
  obtain ⟨𝓛, h1, h2, -, A, hA, h3⟩ := hC
  refine ((h1.biUnion fun L hL ↦ finite_gap_line 1 (h2 L hL)).union
    ((hA.preimage (gapPoint_injective 1).injOn).union
      (hA.biUnion fun a _ ↦ finite_gap_translate a))).subset fun c hc ↦ ?_
  by_cases h : gapPoint 1 c ∈ ⋃₀ 𝓛
  · obtain ⟨L, hL, hcL⟩ := h
    exact Or.inl (mem_iUnion₂.mpr ⟨L, hL, hcL⟩)
  · rcases h3 ⟨hc, h⟩ with h | h
    · exact Or.inr (Or.inl h)
    · obtain ⟨a, ha, h⟩ := mem_iUnion₂.mp h
      exact Or.inr (Or.inr (mem_iUnion₂.mpr ⟨a, ha, h⟩))

/-- The first transversal meets each covered set in a countable set. -/
theorem Covered.countable {C : Set Pt} (hC : Covered C) : (gapPoint 0 ⁻¹' C).Countable := by
  obtain ⟨𝓛, h1, h2, h3, -⟩ := hC
  refine ((h1.biUnion fun L hL ↦ finite_gap_line 0 (h2 L hL)).countable.union
    (h3.preimage (gapPoint_injective 0))).mono fun c hc ↦ ?_
  by_cases h : gapPoint 0 c ∈ ⋃₀ 𝓛
  · obtain ⟨L, hL, hcL⟩ := h
    exact Or.inl (mem_iUnion₂.mpr ⟨L, hL, hcL⟩)
  · exact Or.inr ⟨hc, h⟩

/-- Proper closed sets are covered and contain the lines that they meet infinitely often. -/
@[expose, reducible] def coarseTopology : TopologicalSpace Pt :=
  .ofClosed {C | C = univ ∨ IsClosed[weakTopology] C ∧ Covered C}
    (Or.inr ⟨@isClosed_empty _ weakTopology, ∅, finite_empty, by simp,
      (thin_of_finite finite_empty).mono (by simp)⟩)
    (by
      intro S hS
      by_cases h : ∃ C ∈ S, C ≠ univ
      · obtain ⟨C, hC, hne⟩ := h
        refine Or.inr ⟨@isClosed_sInter _ weakTopology _ fun D hD ↦ ?_,
          ((hS hC).resolve_left hne).2.mono (sInter_subset_of_mem hC)⟩
        rcases hS hD with rfl | h
        · exact @isClosed_univ _ weakTopology
        · exact h.1
      · push Not at h
        exact Or.inl (sInter_eq_univ.mpr h))
    (by
      rintro C (rfl | hC) D (rfl | hD)
      · exact Or.inl (univ_union _)
      · exact Or.inl (univ_union _)
      · exact Or.inl (union_univ _)
      · exact Or.inr ⟨@IsClosed.union _ _ _ weakTopology hC.1 hD.1, hC.2.union hD.2⟩)

theorem isClosed_coarse_iff {C : Set Pt} : IsClosed[coarseTopology] C ↔
    C = univ ∨ IsClosed[weakTopology] C ∧ Covered C := by
  rw [← @isOpen_compl_iff _ _ coarseTopology]
  change Cᶜᶜ ∈ {C | C = univ ∨ IsClosed[weakTopology] C ∧ Covered C} ↔ _
  rw [compl_compl]
  rfl

/-- The coarse topology remembers the lines. -/
theorem remembers_coarse : Remembers coarseTopology := by
  have hline (L : Set Pt) (hL : IsLine L) : IsClosed[coarseTopology] L :=
    isClosed_coarse_iff.mpr (Or.inr ⟨remembers.isClosed L hL, {L}, finite_singleton L,
      by rintro _ rfl; exact hL, (thin_of_finite finite_empty).mono (by simp)⟩)
  refine ⟨hline, fun L hL B hB hBc hBi ↦ ?_, fun A hA hAi hAm ↦ ?_, fun a ↦ ?_⟩
  · rcases isClosed_coarse_iff.mp hBc with rfl | h
    · exact (univ_subset_iff.mp hB).symm
    · exact remembers.minimal L hL B hB h.1 hBi
  · by_contra hcon
    have h1 (L : Set Pt) (hL : IsLine L) : ¬ L ⊆ A := fun h ↦
      hcon (hAm L h (hline L hL) hL.infinite ▸ hL)
    obtain ⟨hAw, hAc⟩ := (isClosed_coarse_iff.mp hA).resolve_left fun h ↦
      h1 (line Sing {((fun _ ↦ true), 0)})
        ⟨_, Or.inl ⟨by rw [Finset.card_singleton]; exact odd_one, rfl⟩⟩ (h ▸ subset_univ _)
    obtain ⟨p, hp⟩ := hAi.nonempty
    have h2 : A \ {p} = A := by
      refine hAm _ sdiff_subset (isClosed_coarse_iff.mpr (Or.inr ⟨?_, hAc.mono sdiff_subset⟩))
        (hAi.sdiff (finite_singleton p))
      refine isClosed_iff.mpr fun L hL ↦ Or.inl ?_
      exact ((isClosed_iff.mp hAw L hL).resolve_right (h1 L hL)).subset
        (inter_subset_inter_right _ sdiff_subset)
    exact (h2.symm.subset hp).2 rfl
  · refine (@continuous_iff_isClosed _ _ coarseTopology coarseTopology _).mpr fun C hC ↦ ?_
    rcases isClosed_coarse_iff.mp hC with rfl | h
    · exact isClosed_coarse_iff.mpr (Or.inl rfl)
    · refine isClosed_coarse_iff.mpr (Or.inr ⟨?_, h.2.preimage a⟩)
      exact (@continuous_iff_isClosed _ _ weakTopology weakTopology _).mp
        (remembers.continuous a) C h.1

attribute [local instance] coarseTopology

/-! ### Extension of maps -/

/-- An open set contains the image of a transversal, reparametrized. -/
theorem exists_generic {U : Set Pt} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ g : (ℕ → Bool) → Pt, (∀ c, g c ∈ U) ∧
      ∀ C, IsClosed C → C ≠ univ → (g ⁻¹' C).Finite := by
  have hfin (C : Set Pt) (hC : IsClosed C) (h : C ≠ univ) : (gapPoint 1 ⁻¹' C).Finite :=
    ((isClosed_coarse_iff.mp hC).resolve_left h).2.finite
  have h1 : (gapPoint 1 ⁻¹' Uᶜ).Finite :=
    hfin _ hU.isClosed_compl fun h ↦ hne.ne_empty (compl_univ_iff.mp h)
  have h2 : Cardinal.mk ((gapPoint 1 ⁻¹' Uᶜ)ᶜ : Set (ℕ → Bool)) = Cardinal.mk (ℕ → Bool) :=
    Cardinal.mk_compl_of_infinite _ (h1.lt_aleph0.trans_le (Cardinal.aleph0_le_mk _))
  obtain ⟨e⟩ := Cardinal.eq.mp h2.symm
  refine ⟨fun c ↦ gapPoint 1 (e c), fun c ↦ not_not.mp (e c).property, fun C hC h ↦ ?_⟩
  exact Set.Finite.preimage (f := fun c ↦ (e c).val)
    (Subtype.val_injective.comp e.injective).injOn (hfin C hC h)

private theorem joinedIn {U : Set Pt} (hU : IsOpen U) {y z : Pt} (hy : y ∈ U) (hz : z ∈ U) :
    JoinedIn U y z := by
  classical
  obtain ⟨g, hg, hfin⟩ := exists_generic hU ⟨y, hy⟩
  obtain ⟨i, hi⟩ := exists_code_interval
  let f (t : I) : Pt := if t = 0 then y else if t = 1 then z else g (i t)
  have h0 : f 0 = y := ite_eq_left rfl
  have h1 : f 1 = z := by
    dsimp only [f]
    rw [ite_eq_right (by simp), ite_eq_left rfl]
  have hmem (t : I) : f t ∈ U := by
    dsimp only [f]
    split_ifs
    exacts [hy, hz, hg _]
  have hc : Continuous f := by
    refine continuous_iff_isClosed.mpr fun C hC ↦ ?_
    by_cases hne : C = univ
    · rw [hne]; exact isClosed_univ
    refine ((((hfin C hC hne).preimage hi.injOn).insert 1).insert 0).subset
      (fun t ht ↦ ?_) |>.isClosed
    by_cases h0 : t = 0
    · exact Or.inl h0
    by_cases h1 : t = 1
    · exact Or.inr (Or.inl h1)
    refine Or.inr (Or.inr ?_)
    have ht : f t ∈ C := ht
    dsimp only [f] at ht
    rwa [ite_eq_right h0, ite_eq_right h1] at ht
  exact ⟨⟨⟨f, hc⟩, h0, h1⟩, hmem⟩

private theorem exists_code_square : ∃ i : I × I → (ℕ → Bool), Function.Injective i := by
  obtain ⟨i, hi⟩ := exists_code_interval
  have h : Cardinal.mk ((ℕ → Bool) × (ℕ → Bool)) = Cardinal.mk (ℕ → Bool) := by
    rw [← Cardinal.mul_def]
    exact Cardinal.mul_eq_self (Cardinal.aleph0_le_mk _)
  obtain ⟨e⟩ := Cardinal.eq.mp h
  exact ⟨fun z ↦ e (i z.1, i z.2), e.injective.comp (hi.prodMap hi)⟩

/-- Two paths in an open set with the same ends are homotopic in this set. -/
theorem homotopic {U : Set Pt} (hU : IsOpen U) {x y : U} (p q : Path x y) : p.Homotopic q := by
  classical
  obtain ⟨g, hg, hfin⟩ := exists_generic hU ⟨x, x.property⟩
  obtain ⟨i, hi⟩ := exists_code_square
  let f (z : I × I) : Pt := if z.1 = 0 then p z.2 else if z.1 = 1 then q z.2 else
    if z.2 = 0 then x else if z.2 = 1 then y else g (i z)
  have hmem (z : I × I) : f z ∈ U := by
    dsimp only [f]
    split_ifs
    exacts [(p z.2).property, (q z.2).property, x.property, y.property, hg _]
  have h0 (t : I) : f (0, t) = p t := ite_eq_left rfl
  have h1 (t : I) : f (1, t) = q t := by
    dsimp only [f]
    rw [ite_eq_right (by simp), ite_eq_left rfl]
  have h2 (s : I) : f (s, 0) = x := by
    by_cases hs : s = 0
    · rw [hs, h0, p.source]
    by_cases hs' : s = 1
    · rw [hs', h1, q.source]
    · dsimp only [f]
      rw [ite_eq_right hs, ite_eq_right hs', ite_eq_left rfl]
  have h3 (s : I) : f (s, 1) = y := by
    by_cases hs : s = 0
    · rw [hs, h0, p.target]
    by_cases hs' : s = 1
    · rw [hs', h1, q.target]
    · dsimp only [f]
      rw [ite_eq_right hs, ite_eq_right hs', ite_eq_right (by simp), ite_eq_left rfl]
  have hc : Continuous f := by
    refine continuous_iff_isClosed.mpr fun C hC ↦ ?_
    by_cases hne : C = univ
    · rw [hne]; exact isClosed_univ
    have hpre (r : Path x y) (a : I) : IsClosed {z : I × I | z.1 = a ∧ (r z.2 : Pt) ∈ C} :=
      (isClosed_eq continuous_fst continuous_const).inter
        (hC.preimage (continuous_subtypeVal.comp (r.continuous.comp continuous_snd)))
    have hside (w : Pt) (a : I) : IsClosed {z : I × I | z.2 = a ∧ w ∈ C} := by
      by_cases hw : w ∈ C
      · simpa only [hw, and_true] using isClosed_eq continuous_snd continuous_const
      · simp [hw]
    have h : f ⁻¹' C = {z | z.1 = 0 ∧ (p z.2 : Pt) ∈ C} ∪ {z | z.1 = 1 ∧ (q z.2 : Pt) ∈ C} ∪
        {z | z.2 = 0 ∧ (x : Pt) ∈ C} ∪ {z | z.2 = 1 ∧ (y : Pt) ∈ C} ∪
        (f ⁻¹' C ∩ i ⁻¹' (g ⁻¹' C)) := by
      ext ⟨s, t⟩
      constructor
      · intro hz
        have hz' : f (s, t) ∈ C := hz
        by_cases hs : s = 0
        · subst hs
          exact Or.inl (Or.inl (Or.inl (Or.inl ⟨rfl, h0 t ▸ hz'⟩)))
        by_cases hs' : s = 1
        · subst hs'
          exact Or.inl (Or.inl (Or.inl (Or.inr ⟨rfl, h1 t ▸ hz'⟩)))
        by_cases ht : t = 0
        · subst ht
          exact Or.inl (Or.inl (Or.inr ⟨rfl, h2 s ▸ hz'⟩))
        by_cases ht' : t = 1
        · subst ht'
          exact Or.inl (Or.inr ⟨rfl, h3 s ▸ hz'⟩)
        refine Or.inr ⟨hz, ?_⟩
        dsimp only [f] at hz'
        rwa [ite_eq_right hs, ite_eq_right hs', ite_eq_right ht, ite_eq_right ht'] at hz'
      · change _ → f (s, t) ∈ C
        rintro ((((⟨rfl, h⟩ | ⟨rfl, h⟩) | ⟨rfl, h⟩) | ⟨rfl, h⟩) | h)
        · rwa [h0]
        · rwa [h1]
        · rwa [h2]
        · rwa [h3]
        · exact h.1
    rw [h]
    exact ((((hpre p 0).union (hpre q 1)).union (hside x 0)).union (hside y 1)).union
      (((hfin C hC hne).preimage hi.injOn).subset inter_subset_right).isClosed
  refine ⟨{
    toFun := fun z ↦ ⟨f z, hmem z⟩
    continuous_toFun := hc.subtype_mk _
    map_zero_left := fun t ↦ Subtype.ext (h0 t)
    map_one_left := fun t ↦ Subtype.ext (h1 t)
    prop' := ?_ }⟩
  rintro s t (rfl | rfl)
  · exact Subtype.ext ((h2 s).trans (congrArg Subtype.val p.source).symm)
  · exact Subtype.ext ((h3 s).trans (congrArg Subtype.val p.target).symm)

/-- The coarse topology is `LC¹`. -/
theorem lcOne : LocalHomotopy.LCOne Pt := by
  intro x u hu
  obtain ⟨U, hUu, hU, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨U, hUu, hU.mem_nhds hx, ⟨x, hx, fun _ hy ↦ joinedIn hU hx hy⟩,
    fun a b p q ↦ (homotopic hU p q).map _⟩

/-- The opponent wins the convergence game at the empty set. -/
theorem not_wSpace : ¬ WSpace Pt := by
  intro h
  obtain ⟨S, hS, hwin⟩ := h.out zero
  have hex (n : ℕ) (past : Fin n → Pt) : ∃ c, gapPoint 0 c ∈ S n past := by
    obtain ⟨U, hUS, hU, h0⟩ := mem_nhds_iff.mp (hS n past)
    have h1 := (isClosed_coarse_iff.mp hU.isClosed_compl).resolve_left fun h ↦
      (h.symm.subset (mem_univ zero)) h0
    by_contra! hcon
    have h2 : (univ : Set (ℕ → Bool)).Countable :=
      h1.2.countable.mono fun c _ ↦ show gapPoint 0 c ∈ Uᶜ from fun h ↦ hcon c (hUS h)
    have h3 := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp h2)
    refine h3.not_gt ?_
    simpa using Cardinal.cantor Cardinal.aleph0
  choose c hc using hex
  let s : ℕ → Pt := fun n ↦ Nat.strongRec (fun n ih ↦ gapPoint 0 (c n fun i ↦ ih i i.isLt)) n
  have hs (n : ℕ) : s n = gapPoint 0 (c n fun i ↦ s i) := by
    dsimp only [s]
    rw [Nat.strongRec_eq]
  have hr : range s ⊆ range (gapPoint 0) := by
    rintro _ ⟨n, rfl⟩
    exact ⟨_, (hs n).symm⟩
  have hclosed : IsClosed (range s) := by
    refine isClosed_coarse_iff.mpr (Or.inr ⟨?_, ∅, finite_empty, by simp, ?_⟩)
    · refine isClosed_iff.mpr fun L hL ↦ Or.inl ?_
      refine ((finite_gap_line 0 hL).image (gapPoint 0)).subset ?_
      rintro x ⟨hxL, hx⟩
      obtain ⟨d, rfl⟩ := hr hx
      exact ⟨d, hxL, rfl⟩
    · refine ⟨(countable_range s).mono sdiff_subset, {zero}, finite_singleton zero, ?_⟩
      rintro x ⟨hx, -⟩
      refine Or.inr (mem_iUnion₂.mpr ⟨zero, rfl, x, hr hx, Subtype.ext ?_⟩)
      change x.val ∆ (∅ : Finset Vertex) = x.val
      rw [← Finset.bot_eq_empty, symmDiff_bot]
  have h0 : zero ∉ range s := by
    intro h
    obtain ⟨d, hd⟩ := hr h
    have h1 : gap 0 d = ∅ := congrArg Subtype.val hd
    have h2 := card_gap 0 d
    rw [h1] at h2
    simp at h2
  have h1 := hwin s fun n ↦ by
    rw [hs n]
    exact hc n _
  obtain ⟨n, hn⟩ := (h1.eventually (hclosed.isOpen_compl.mem_nhds h0)).exists
  exact hn (mem_range_self n)

/-- There is a uniquely homogeneous `LC¹` space that is not a `W`-space. -/
theorem op11447 : FrontierMined.RankedTriple0775 :=
  ⟨Pt, coarseTopology, lcOne, remembers_coarse.uniquelyHomogeneous, not_wSpace⟩

end TopologyByExample.OpenProblems.Resolved.RigidLines
