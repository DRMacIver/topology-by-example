/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2656.Powers

/-!
# Encoding a well-order in the labels of a subgroup

The labels on a tuple are pairs indexed by weakly increasing pairs of vertices.
The label at an edge lists the values of a single vertex labelling at its two endpoints.
The dense kernel product forces the components of a pointed homeomorphism to be
projections. The labels force these projections to preserve the well-order.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Cardinal Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2656

open RecentProgress3Part1

variable {G : Type} [Group G] (ε : G →* Label × Label)

/-- A coordinate carries the two endpoint labels of an ordered pair. -/
abbrev Edge (J : Type) [LinearOrder J] := {p : J × J // p.1 ≤ p.2}

variable {J : Type} [LinearOrder J]

/-- A diagonal edge. -/
def loop (j : J) : Edge J := ⟨(j, j), le_rfl⟩

theorem loop_injective : Function.Injective (loop : J → Edge J) :=
  fun _ _ he ↦ congrArg (fun e : Edge J ↦ e.val.1) he

/-- The subgroup of tuples labelled consistently on all edges. -/
def pattern (J : Type) [LinearOrder J] : Subgroup (Edge J → G) where
  carrier := {x | ∃ s : J → Label, ∀ i : Edge J, ε (x i) = (s i.val.1, s i.val.2)}
  one_mem' := ⟨fun _ ↦ 1, fun _ ↦ map_one ε⟩
  mul_mem' := by
    rintro x y ⟨s, hs⟩ ⟨t, ht⟩
    refine ⟨s * t, fun i ↦ ?_⟩
    rw [Pi.mul_apply, map_mul, hs, ht]
    rfl
  inv_mem' := by
    rintro x ⟨s, hs⟩
    refine ⟨s⁻¹, fun i ↦ ?_⟩
    rw [Pi.inv_apply, map_inv, hs]
    rfl

variable {ε}

/-- The full kernel product lies inside the subgroup. -/
def includeKernel (x : Edge J → ε.ker) : pattern ε J :=
  ⟨fun i ↦ (x i).val, fun _ ↦ 1, fun i ↦ (x i).property⟩

/-- A vertex label read from a diagonal edge. -/
def tag (x : pattern ε J) (j : J) : Label := (ε (x.val (loop j))).1

theorem label_edge (x : pattern ε J) (i : Edge J) :
    ε (x.val i) = (tag x i.val.1, tag x i.val.2) := by
  obtain ⟨s, hs⟩ := x.property
  simp [tag, hs, loop]

variable [TopologicalSpace G]

theorem Strong.tag_onto (h : Strong ε) (s : J → Label) : ∃ x : pattern ε J, tag x = s := by
  choose f hf using h.onto
  let x : pattern ε J := ⟨fun i ↦ f (s i.val.1, s i.val.2), s, fun _ ↦ hf _⟩
  exact ⟨x, by funext j; simp [tag, x, hf, loop]⟩

theorem Strong.tag_separates (h : Strong ε) {i j : J}
    (he : ∀ x : pattern ε J, tag x i = tag x j) : i = j := by
  by_contra hne
  obtain ⟨a, b, hab⟩ := exists_pair_ne Label
  obtain ⟨x, hx⟩ := h.tag_onto (fun k ↦ if k = i then a else b)
  exact hab (by simpa [hx, Ne.symm hne] using he x)

theorem Strong.dense_includeKernel (h : Strong ε) :
    DenseRange (includeKernel (J := J) (ε := ε)) := by
  have hd : DenseRange (Subtype.val : ε.ker → G) := by
    change Dense (range _)
    rw [Subtype.range_val]
    exact h.dense
  have hp : DenseRange (Pi.map (fun _ : Edge J ↦ (Subtype.val : ε.ker → G))) :=
    DenseRange.piMap (fun _ ↦ hd)
  apply IsEmbedding.subtypeVal.toIsInducing.dense_iff.mpr
  intro x
  rw [← range_comp]
  exact hp x.val

theorem continuous_includeKernel :
    Continuous (includeKernel (J := J) (ε := ε)) :=
  (continuous_pi fun i ↦ continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _

theorem Strong.pattern_left (h : Strong ε) : IsLeftTopologicalGroup (pattern ε J) := by
  intro a
  exact (continuous_pi fun i ↦
    (h.left (a.val i)).comp ((continuous_apply i).comp continuous_subtypeVal)).subtype_mk _

theorem Strong.component [T2Space G] (h : Strong ε) (f : pattern ε J ≃ₜ pattern ε J)
    (hf : f 1 = 1) (i : Edge J) :
    ∃ j : Edge J, ∀ x, (f x).val i = x.val j := by
  let g := fun x : pattern ε J ↦ (f x).val i
  have hg : Continuous g :=
    (continuous_apply i).comp (continuous_subtypeVal.comp f.continuous)
  rcases h.powers (hg.comp continuous_includeKernel) with ⟨a, ha⟩ | ⟨j, a, ha⟩
  · have he : g = fun _ ↦ a :=
      h.dense_includeKernel.equalizer hg continuous_const (funext ha)
    have ha' : a = 1 := by simpa [g, hf] using (congrFun he 1).symm
    obtain ⟨b, hb⟩ := h.ne_one
    obtain ⟨x, hx⟩ := f.surjective (includeKernel fun _ ↦ b)
    have he' := congrFun he x
    unfold g at he'
    rw [hx, ha'] at he'
    exact (hb (Subtype.ext he')).elim
  · have he : g = fun x ↦ a * x.val j :=
      h.dense_includeKernel.equalizer hg
        ((h.left a).comp ((continuous_apply j).comp continuous_subtypeVal)) (funext ha)
    have ha' : a = 1 := by simpa [g, hf] using (congrFun he 1).symm
    exact ⟨j, fun x ↦ (congrFun he x).trans (by rw [ha', one_mul])⟩

theorem Strong.vertex_map [T2Space G] (h : Strong ε) (f : pattern ε J ≃ₜ pattern ε J)
    (hf : f 1 = 1) :
    ∃ p : J → J, Monotone p ∧ (∀ x j, tag (f x) j = tag x (p j)) ∧
      ∀ i : Edge J, ∃ k : Edge J, k.val = (p i.val.1, p i.val.2) ∧
        ∀ x, (f x).val i = x.val k := by
  choose σ hσ using h.component f hf
  let p := fun j ↦ (σ (loop j)).val.1
  have ht (x : pattern ε J) (j : J) : tag (f x) j = tag x (p j) := by
    rw [tag, hσ, label_edge]
  have he (i : Edge J) : (σ i).val = (p i.val.1, p i.val.2) := by
    have hh (x : pattern ε J) :
        (tag x (σ i).val.1, tag x (σ i).val.2) =
        (tag x (p i.val.1), tag x (p i.val.2)) := by
      rw [← label_edge, ← hσ, label_edge, ht, ht]
    exact Prod.ext (h.tag_separates fun x ↦ (Prod.mk.inj (hh x)).1)
      (h.tag_separates fun x ↦ (Prod.mk.inj (hh x)).2)
  refine ⟨p, ?_, ht, fun i ↦ ⟨σ i, he i, hσ i⟩⟩
  intro i j hij
  let k : Edge J := ⟨(i, j), hij⟩
  have hk := (σ k).property
  change (σ k).val.1 ≤ (σ k).val.2 at hk
  rw [he] at hk
  exact hk

theorem Strong.pattern_unique [T2Space G] [WellFoundedLT J] (h : Strong ε) :
    IsUniquelyHomogeneous (pattern ε J) := by
  apply unique_of_left h.pattern_left
  intro f hf x
  obtain ⟨p, hp, ht, he⟩ := h.vertex_map f hf
  obtain ⟨q, hq, hs, -⟩ := h.vertex_map f.symm (f.symm_apply_eq.mpr hf.symm)
  have hqp : Function.LeftInverse q p := fun i ↦
    h.tag_separates fun y ↦ by rw [← hs, ← ht, f.apply_symm_apply]
  have hpq : Function.LeftInverse p q := fun i ↦
    h.tag_separates fun y ↦ by rw [← ht, ← hs, f.symm_apply_apply]
  have hpid (j : J) : p j = j := by
    have h₁ : p j ≤ q (p j) := (hq.strictMono_of_injective hpq.injective).le_apply
    exact le_antisymm (h₁.trans_eq (hqp j)) (hp.strictMono_of_injective hqp.injective).le_apply
  apply Subtype.ext
  funext i
  obtain ⟨k, hk, hfk⟩ := he i
  rw [hpid, hpid] at hk
  exact (hfk x).trans (congrArg x.val (Subtype.ext hk))

theorem Strong.pattern_weight [T2Space G] (h : Strong ε) :
    #J ≤ topWeight (pattern ε J) := by
  classical
  unfold topWeight
  refine le_csInf ?_ ?_
  · exact ⟨_, _, TopologicalSpace.isTopologicalBasis_opens, rfl⟩
  rintro _ ⟨B, hb, rfl⟩
  obtain ⟨a, ha⟩ := h.ne_one
  let d : J → pattern ε J := fun j ↦ includeKernel (Function.update 1 (loop j) a)
  let U := fun j : J ↦ {x : pattern ε J | x.val (loop j) ≠ 1}
  have ho (j : J) : IsOpen (U j) :=
    isOpen_ne.preimage ((continuous_apply (loop j)).comp continuous_subtypeVal)
  have hm (j : J) : d j ∈ U j := by
    change (Function.update (1 : Edge J → ε.ker) (loop j) a (loop j)).val ≠ 1
    rw [Function.update_self]
    exact fun he ↦ ha (Subtype.ext he)
  choose V hV hd hu using fun j ↦ hb.exists_subset_of_mem_open (hm j) (ho j)
  apply mk_le_of_injective (f := fun j ↦ (⟨V j, hV j⟩ : B))
  intro i j he
  have hmem : d i ∈ U j := hu j ((show V i = V j from congrArg Subtype.val he) ▸ hd i)
  by_contra hne
  apply hmem
  change (Function.update (1 : Edge J → ε.ker) (loop i) a (loop j)).val = 1
  rw [Function.update_of_ne (fun he ↦ hne (loop_injective he.symm))]
  rfl

/-- Problem 17.13(a) of Arhangel'skii and van Mill, TBE-OP-3806. -/
theorem largeWeight : UniquelyHomogeneousSpacesArbitrarilyLargeWeight := by
  obtain ⟨G, _, _, ε, hT, h⟩ := exists_strong
  intro κ
  refine ⟨pattern ε κ.ord.ToType, inferInstance, inferInstance, h.pattern_unique, ?_⟩
  exact (mk_ord_toType κ).symm.le.trans h.pattern_weight

end TopologyByExample.OpenProblems.Solutions.TbeOp2656
