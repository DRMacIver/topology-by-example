/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.Spaces.CombSpace
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# TBE-OP-5562: the comb space has infinitely many homeomorphism orbits

We disprove `FrontierMined.PartialMatchCombSpaceHasFinitelyManyOrbits`. Define a point `x` of
`CombSpace` to be a *branch point* if its punctured complement `{z : CombSpace // z ≠ x}` admits a
partition into three nonempty pairwise disjoint open sets. Direct inspection shows that the branch
points are precisely the tooth feet `foot n = (1 / (n + 1), 0)` for `n ≥ 1`.

For each `n ≥ 2`, the punctured complement of `foot n` splits into three connected clopen
components: the tooth above `foot n` (containing `0` branch points), the right side
`{z | 1 / (n + 1) < z.1}` (containing exactly `n - 1` branch points `foot 1, …, foot (n - 1)`),
and the left side `{z | z.1 < 1 / (n + 1)}` (containing infinitely many branch points). Since both
the set of branch points and the sizes of finite branch-point intersections with connected clopen
components of the punctured complement are homeomorphism invariants, the points `foot n` (`n ≥ 2`)
lie in pairwise distinct homeomorphism orbits.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5562

open Set Filter Topology TopologicalSpace TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.CombSpace

/-- A point `x` is a branch point if its punctured complement splits into three nonempty pairwise
disjoint open sets. -/
private def isBranchPoint (x : CombSpace) : Prop :=
  ∃ U V W : Set {z : CombSpace // z ≠ x},
    IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
    U.Nonempty ∧ V.Nonempty ∧ W.Nonempty ∧
    Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
    U ∪ V ∪ W = univ

/-- Homeomorphism between punctured complements induced by an autohomeomorphism. -/
private def punctureHomeo (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) :
    {z : CombSpace // z ≠ x} ≃ₜ {z : CombSpace // z ≠ h x} where
  toFun z := ⟨h z.val, fun heq ↦ z.property (h.injective heq)⟩
  invFun z := ⟨h.symm z.val, fun heq ↦ z.property (by simp [← heq])⟩
  left_inv z := Subtype.ext (h.symm_apply_apply z.val)
  right_inv z := Subtype.ext (h.apply_symm_apply z.val)
  continuous_toFun := (h.continuous.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (h.symm.continuous.comp continuous_subtypeVal).subtype_mk _

/-- Autohomeomorphisms preserve branch points. -/
private theorem isBranchPoint_map (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) :
    isBranchPoint (h x) ↔ isBranchPoint x := by
  have hfwd : ∀ (k : CombSpace ≃ₜ CombSpace) (a : CombSpace),
      isBranchPoint a → isBranchPoint (k a) := by
    rintro k a ⟨U, V, W, hUo, hVo, hWo, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩
    let e := punctureHomeo k a
    refine ⟨e '' U, e '' V, e '' W,
      e.isOpenMap _ hUo, e.isOpenMap _ hVo, e.isOpenMap _ hWo,
      hUn.image e, hVn.image e, hWn.image e,
      disjoint_image_of_injective e.injective hUV,
      disjoint_image_of_injective e.injective hUW,
      disjoint_image_of_injective e.injective hVW, ?_⟩
    rw [← image_union, ← image_union, hcov, image_univ, e.surjective.range_eq]
  refine ⟨fun hx ↦ ?_, hfwd h x⟩
  have := hfwd h.symm (h x) hx
  simpa using this

/-- The foot `(1 / (n + 1), 0)` of the `n`-th tooth. -/
private noncomputable def foot (n : ℕ) : CombSpace :=
  ⟨(1 / ((n : ℝ) + 1), 0), Or.inl ⟨one_div_succ_mem_Icc n, rfl⟩⟩

private theorem foot_injective : Function.Injective foot := by
  intro m n h
  have h1 : 1 / ((m : ℝ) + 1) = 1 / ((n : ℝ) + 1) :=
    congrArg (fun p : CombSpace ↦ p.val.1) h
  have h2 : (m : ℝ) + 1 = (n : ℝ) + 1 := inv_injective (by simpa [one_div] using h1)
  exact_mod_cast (by linarith : (m : ℝ) = (n : ℝ))

private theorem one_div_succ_strictAnti : StrictAnti (fun n : ℕ ↦ 1 / ((n : ℝ) + 1)) := by
  intro m n hmn
  exact one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right hmn 1)

/-- Any partition of a union of at most two preconnected sets into three pairwise disjoint open sets
is impossible if all three sets are nonempty. -/
private theorem not_isBranchPoint_of_two_preconnected {x : CombSpace}
    {A B : Set (Subtype fun z : CombSpace ↦ z ≠ x)} (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAB : A ∪ B = univ) : ¬isBranchPoint x := by
  rintro ⟨U, V, W, hUo, hVo, hWo, ⟨u, hu⟩, ⟨v, hv⟩, ⟨w, hw⟩, hUV, hUW, hVW, hcov⟩
  have hsub : ∀ S : Set {z : CombSpace // z ≠ x}, IsPreconnected S →
      S ⊆ U ∨ S ⊆ V ∨ S ⊆ W := by
    intro S hS
    have h1 : S ⊆ U ∪ (V ∪ W) := by
      intro z _; have hz : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z; rwa [union_assoc] at hz
    have hdisj1 : S ∩ (U ∩ (V ∪ W)) = ∅ := by
      ext z; simp only [mem_inter_iff, mem_union, mem_empty_iff_false, iff_false, not_and]
      rintro _ hzU (hzV | hzW)
      · exact Set.disjoint_left.1 hUV hzU hzV
      · exact Set.disjoint_left.1 hUW hzU hzW
    rcases isPreconnected_iff_subset_of_disjoint.1 hS U (V ∪ W) hUo (hVo.union hWo) h1 hdisj1
        with hSU | hSVW
    · exact Or.inl hSU
    · right
      have hdisj2 : S ∩ (V ∩ W) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
        intro _ hzV hzW; exact Set.disjoint_left.1 hVW hzV hzW
      exact isPreconnected_iff_subset_of_disjoint.1 hS V W hVo hWo hSVW hdisj2
  have hAu := hsub A hA
  have hBu := hsub B hB
  have huAB : u ∈ A ∪ B := hAB ▸ mem_univ u
  have hvAB : v ∈ A ∪ B := hAB ▸ mem_univ v
  have hwAB : w ∈ A ∪ B := hAB ▸ mem_univ w
  rcases hAu with hAU | hAV | hAW <;> rcases hBu with hBU | hBV | hBW
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hUV (hAU hvA) hv
    · exact Set.disjoint_left.1 hUV (hBU hvB) hv
  · rcases hwAB with hwA | hwB
    · exact Set.disjoint_left.1 hUW (hAU hwA) hw
    · exact Set.disjoint_left.1 hVW (hBV hwB) hw
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hUV (hAU hvA) hv
    · exact Set.disjoint_left.1 hVW hv (hBW hvB)
  · rcases hwAB with hwA | hwB
    · exact Set.disjoint_left.1 hVW (hAV hwA) hw
    · exact Set.disjoint_left.1 hUW (hBU hwB) hw
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUV hu (hAV huA)
    · exact Set.disjoint_left.1 hUV hu (hBV huB)
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUV hu (hAV huA)
    · exact Set.disjoint_left.1 hUW hu (hBW huB)
  · rcases hvAB with hvA | hvB
    · exact Set.disjoint_left.1 hVW hv (hAW hvA)
    · exact Set.disjoint_left.1 hUV (hBU hvB) hv
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUW hu (hAW huA)
    · exact Set.disjoint_left.1 hUV hu (hBV huB)
  · rcases huAB with huA | huB
    · exact Set.disjoint_left.1 hUW hu (hAW huA)
    · exact Set.disjoint_left.1 hUW hu (hBW huB)

/-- Helper: a subset `S ⊆ comb` is preconnected in `CombSpace` iff it is preconnected in `ℝ × ℝ`. -/
private theorem isPreconnected_preimage_subtypeVal {S : Set (ℝ × ℝ)} (hSc : S ⊆ comb)
    (hS : IsPreconnected S) : IsPreconnected (Subtype.val ⁻¹' S : Set CombSpace) := by
  have heq : (Subtype.val '' (Subtype.val ⁻¹' S : Set CombSpace)) = S := by
    rw [Subtype.image_preimage_coe, inter_eq_right.2 hSc]
  have hind : Topology.IsInducing (Subtype.val : CombSpace → ℝ × ℝ) := ⟨rfl⟩
  exact hind.isPreconnected_image.1 (heq.symm ▸ hS)

/-- Helper: pulling back preconnectedness to `{z : CombSpace // z ≠ x}`. -/
private theorem isPreconnected_puncture {x : CombSpace} {S : Set (ℝ × ℝ)}
    (hSc : S ⊆ comb) (hxS : x.val ∉ S) (hS : IsPreconnected S) :
    IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} := by
  have h1 : IsPreconnected (Subtype.val ⁻¹' S : Set CombSpace) :=
    isPreconnected_preimage_subtypeVal hSc hS
  have heq : (Subtype.val '' {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S}) =
      (Subtype.val ⁻¹' S : Set CombSpace) := by
    ext w
    simp only [mem_image, mem_ofPred_eq, mem_preimage]
    constructor
    · rintro ⟨z, hz, rfl⟩; exact hz
    · intro hw
      exact ⟨⟨w, fun heq ↦ hxS (heq ▸ hw)⟩, hw, rfl⟩
  have hind : Topology.IsInducing (Subtype.val : {w : CombSpace // w ≠ x} → CombSpace) := ⟨rfl⟩
  exact hind.isPreconnected_image.1 (heq.symm ▸ h1)

/-- Helper: `S = {p ∈ comb | p.1 < a}` is path-connected for `0 < a`. -/
private theorem isPathConnected_comb_lt {a : ℝ} (ha : 0 < a) :
    IsPathConnected {p ∈ comb | p.1 < a} := by
  set S := {p ∈ comb | p.1 < a}
  have h0 : ((0 : ℝ), (0 : ℝ)) ∈ S := ⟨Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩, ha⟩
  have hbase : Convex ℝ (Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ)) :=
    (convex_Ico 0 (min a 1)).prod (convex_singleton 0)
  have hbase_sub : Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) ⊆ S := by
    rintro ⟨x, y⟩ ⟨⟨hx0, hxa⟩, rfl⟩
    have hx1 : x ≤ 1 := (hxa.trans_le (min_le_right a 1)).le
    exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, hxa.trans_le (min_le_left a 1)⟩
  have hjoin : ∀ p ∈ S, JoinedIn S p (0, 0) := by
    rintro p ⟨hp, hpa⟩
    have hp1 : p.1 ∈ Icc (0 : ℝ) 1 := by
      rcases hp with ⟨h1, _⟩ | ⟨ht, _⟩
      · exact h1
      · exact teeth_subset_Icc ht
    have h0m : ((0 : ℝ), (0 : ℝ)) ∈ Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) :=
      ⟨⟨le_rfl, lt_min ha zero_lt_one⟩, rfl⟩
    by_cases hlt1 : p.1 < 1
    · have hfoot : (p.1, (0 : ℝ)) ∈ Ico (0 : ℝ) (min a 1) ×ˢ ({0} : Set ℝ) :=
        ⟨⟨hp1.1, lt_min hpa hlt1⟩, rfl⟩
      rcases hp with ⟨_, hp2⟩ | ⟨ht, hp2⟩
      · have hp_eq : p = (p.1, 0) := Prod.ext rfl (mem_singleton_iff.1 hp2)
        rw [hp_eq]
        exact joinedIn_of_convex hbase hbase_sub hfoot h0m
      · refine JoinedIn.trans ?_ (joinedIn_of_convex hbase hbase_sub hfoot h0m)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
    · have hp1eq : p.1 = 1 := le_antisymm hp1.2 (not_lt.1 hlt1)
      have h1a : 1 < a := hp1eq ▸ hpa
      have hbase' : Convex ℝ (Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)) :=
        (convex_Icc 0 1).prod (convex_singleton 0)
      have hbase'_sub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) ⊆ S := by
        rintro ⟨x, y⟩ ⟨⟨hx0, hx1⟩, rfl⟩
        exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, hx1.trans_lt h1a⟩
      rcases hp with ⟨h1, hp2⟩ | ⟨ht, hp2⟩
      · exact joinedIn_of_convex hbase' hbase'_sub ⟨h1, hp2⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
      · have hfoot' : (p.1, (0 : ℝ)) ∈ Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) := ⟨hp1, rfl⟩
        refine JoinedIn.trans ?_
          (joinedIn_of_convex hbase' hbase'_sub hfoot' ⟨⟨le_rfl, zero_le_one⟩, rfl⟩)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          (x := p) (y := (p.1, 0)) ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
  exact isPathConnected_iff.2 ⟨⟨(0, 0), h0⟩, fun x hx y hy ↦ (hjoin x hx).trans (hjoin y hy).symm⟩

/-- Helper: `S = {p ∈ comb | a < p.1}` is path-connected for `a < 1`. -/
private theorem isPathConnected_comb_gt {a : ℝ} (ha : a < 1) :
    IsPathConnected {p ∈ comb | a < p.1} := by
  set S := {p ∈ comb | a < p.1}
  have h1 : ((1 : ℝ), (0 : ℝ)) ∈ S := ⟨Or.inl ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, ha⟩
  have hbase : Convex ℝ (Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ)) :=
    (convex_Ioc (max a 0) 1).prod (convex_singleton 0)
  have hbase_sub : Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) ⊆ S := by
    rintro ⟨x, y⟩ ⟨⟨hxa, hx1⟩, rfl⟩
    have hx0 : 0 ≤ x := (le_max_right a 0).trans hxa.le
    exact ⟨Or.inl ⟨⟨hx0, hx1⟩, rfl⟩, (le_max_left a 0).trans_lt hxa⟩
  by_cases ha0 : a < 0
  · have hSeq : S = comb := by
      ext p; simp only [S, mem_ofPred_eq, and_iff_left_iff_imp]
      intro hp
      rcases hp with ⟨h1', _⟩ | ⟨ht, _⟩
      · exact ha0.trans_le h1'.1
      · exact ha0.trans_le (teeth_subset_Icc ht).1
    rw [hSeq]
    exact isPathConnected_comb
  · have ha0' : 0 ≤ a := not_lt.1 ha0
    have hjoin' : ∀ p ∈ S, JoinedIn S p (1, 0) := by
      rintro p ⟨hp, hpa⟩
      have hp1 : p.1 ∈ Icc (0 : ℝ) 1 := by
        rcases hp with ⟨h1', _⟩ | ⟨ht, _⟩
        · exact h1'
        · exact teeth_subset_Icc ht
      have h1m : ((1 : ℝ), (0 : ℝ)) ∈ Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) :=
        ⟨⟨max_lt ha zero_lt_one, le_rfl⟩, rfl⟩
      have hfoot : (p.1, (0 : ℝ)) ∈ Ioc (max a 0) 1 ×ˢ ({0} : Set ℝ) :=
        ⟨⟨max_lt hpa (ha0'.trans_lt hpa), hp1.2⟩, rfl⟩
      rcases hp with ⟨_, hp2⟩ | ⟨ht, hp2⟩
      · have hp_eq : p = (p.1, 0) := Prod.ext rfl (mem_singleton_iff.1 hp2)
        rw [hp_eq]
        exact joinedIn_of_convex hbase hbase_sub hfoot h1m
      · refine JoinedIn.trans ?_ (joinedIn_of_convex hbase hbase_sub hfoot h1m)
        refine joinedIn_of_convex (E := ℝ × ℝ) ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
          ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
        rintro q ⟨hq1, hq2⟩
        have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
        exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, hq1' ▸ hpa⟩
    exact isPathConnected_iff.2
      ⟨⟨(1, 0), h1⟩, fun x hx y hy ↦ (hjoin' x hx).trans (hjoin' y hy).symm⟩

/-- For `n ≥ 1`, `foot n` is a branch point, and its punctured complement splits into three
preconnected clopen components. -/
private theorem foot_split (n : ℕ) (hn : 1 ≤ n) :
    let x := foot n
    let U : Set {z : CombSpace // z ≠ x} := {z | z.val.val.1 < 1 / ((n : ℝ) + 1)}
    let V : Set {z : CombSpace // z ≠ x} := {z | 1 / ((n : ℝ) + 1) < z.val.val.1}
    let W : Set {z : CombSpace // z ≠ x} :=
      {z | z.val.val.1 = 1 / ((n : ℝ) + 1) ∧ 0 < z.val.val.2}
    IsOpen U ∧ IsOpen V ∧ IsOpen W ∧
    IsPreconnected U ∧ IsPreconnected V ∧ IsPreconnected W ∧
    U.Nonempty ∧ V.Nonempty ∧ W.Nonempty ∧
    Disjoint U V ∧ Disjoint U W ∧ Disjoint V W ∧
    U ∪ V ∪ W = univ := by
  intro x U V W
  have hc1 : Continuous (fun z : {w : CombSpace // w ≠ x} ↦ z.val.val.1) :=
    continuous_fst.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hc2 : Continuous (fun z : {w : CombSpace // w ≠ x} ↦ z.val.val.2) :=
    continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)
  have hUo : IsOpen U := isOpen_lt hc1 continuous_const
  have hVo : IsOpen V := isOpen_lt continuous_const hc1
  have hWo : IsOpen W := by
    let a : ℝ := 1 / ((n : ℝ) + 2)
    let b : ℝ := 1 / (n : ℝ)
    have hEq : W = {z | a < z.val.val.1 ∧ z.val.val.1 < b ∧ 0 < z.val.val.2} := by
      ext z
      simp only [W, mem_ofPred_eq]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨?_, ?_, h2⟩
        · rw [h1]; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
        · rw [h1]; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      · rintro ⟨ha, hb, h2⟩
        refine ⟨?_, h2⟩
        rcases z.val.property with ⟨_, hy0⟩ | ⟨ht, _⟩
        · exact absurd (mem_singleton_iff.1 hy0) h2.ne'
        · rcases ht with h0 | ⟨k, hk⟩
          · change z.val.val.1 = 0 at h0
            have hapos : 0 < a := by positivity
            linarith
          · change 1 / ((k : ℝ) + 1) = z.val.val.1 at hk
            have hk_le : k ≤ n := by
              by_contra hgt
              have hle : (n : ℝ) + 2 ≤ (k : ℝ) + 1 := by
                exact_mod_cast (show n + 2 ≤ k + 1 by omega)
              have := one_div_le_one_div_of_le (by positivity) hle
              linarith
            have hn_le : n ≤ k := by
              by_contra hlt
              have hle : (k : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast (show k + 1 ≤ n by omega)
              have := one_div_le_one_div_of_le (by positivity) hle
              linarith
            have hkn : k = n := by omega
            rw [← hk, hkn]
    rw [hEq]
    exact (isOpen_lt continuous_const hc1).inter
      ((isOpen_lt hc1 continuous_const).inter (isOpen_lt continuous_const hc2))
  have hUc : IsPreconnected U := by
    have h := (isPathConnected_comb_lt (a := 1 / ((n : ℝ) + 1)) (by positivity)).isConnected.2
    have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < 1 / ((n : ℝ) + 1)})
      (fun _ hp ↦ hp.1) (fun hmem ↦ lt_irrefl _ hmem.2) h
    convert h' using 1
    ext z; simp [U]
  have hVc : IsPreconnected V := by
    have hlt1 : 1 / ((n : ℝ) + 1) < 1 := by
      rw [div_lt_one (by positivity)]
      exact_mod_cast (show 1 < n + 1 by omega)
    have h := (isPathConnected_comb_gt hlt1).isConnected.2
    have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | 1 / ((n : ℝ) + 1) < p.1})
      (fun _ hp ↦ hp.1) (fun hmem ↦ lt_irrefl _ hmem.2) h
    convert h' using 1
    ext z; simp [V]
  have hWc : IsPreconnected W := by
    let S : Set (ℝ × ℝ) := ({1 / ((n : ℝ) + 1)} : Set ℝ) ×ˢ Ioc (0 : ℝ) 1
    have hSconn : IsPreconnected S :=
      ((convex_singleton _).prod (convex_Ioc 0 1)).isPreconnected
    have hSc : S ⊆ comb := fun p ⟨hp1, hp2⟩ ↦
      Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ one_div_succ_mem_teeth n, ⟨hp2.1.le, hp2.2⟩⟩
    have hxS : x.val ∉ S := fun h ↦ lt_irrefl (0 : ℝ) h.2.1
    have hEq : W = {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} := by
      ext z
      simp only [W, S, mem_ofPred_eq, mem_prod, mem_singleton_iff, mem_Ioc]
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨h1, h2, ?_⟩
        rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
        · exact absurd (mem_singleton_iff.1 hy0) h2.ne'
        · exact hy.2
      · rintro ⟨h1, h2, _⟩
        exact ⟨h1, h2⟩
    rw [hEq]
    exact isPreconnected_puncture hSc hxS hSconn
  have hUn : U.Nonempty := by
    refine ⟨⟨origin, fun h ↦
      one_div_succ_ne_zero n (congrArg (fun p : CombSpace ↦ p.val.1) h.symm)⟩, ?_⟩
    change (0 : ℝ) < 1 / ((n : ℝ) + 1)
    positivity
  have hVn : V.Nonempty := by
    have hlt1 : 1 / ((n : ℝ) + 1) < 1 := by
      rw [div_lt_one (by positivity)]
      exact_mod_cast (show 1 < n + 1 by omega)
    refine ⟨⟨foot 0, fun h ↦ hlt1.ne (by
      have := congrArg (fun p : CombSpace ↦ p.val.1) h
      simpa [foot, x] using this.symm)⟩, ?_⟩
    simpa [V, foot] using hlt1
  have hWn : W.Nonempty := by
    refine ⟨⟨tip n, fun h ↦ by
      have := congrArg (fun p : CombSpace ↦ p.val.2) h
      norm_num [tip, x, foot] at this⟩, rfl, by norm_num [tip]⟩
  have hUV : Disjoint U V := Set.disjoint_left.2 fun _ h1 h2 ↦
    lt_asymm (show _ < 1 / ((n : ℝ) + 1) from h1) h2
  have hUW : Disjoint U W := Set.disjoint_left.2 fun _ h1 h2 ↦ h1.ne h2.1
  have hVW : Disjoint V W := Set.disjoint_left.2 fun _ h1 h2 ↦ h1.ne' h2.1
  have hcov : U ∪ V ∪ W = univ := by
    ext z
    simp only [U, V, W, mem_union, mem_ofPred_eq, mem_univ, iff_true]
    rcases lt_trichotomy z.val.val.1 (1 / ((n : ℝ) + 1)) with hlt | heq | hgt
    · exact Or.inl (Or.inl hlt)
    · right
      refine ⟨heq, ?_⟩
      have hge : 0 ≤ z.val.val.2 := by
        rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
        · exact (mem_singleton_iff.1 hy0).ge
        · exact hy.1
      rcases hge.eq_or_lt with h0 | hpos
      · exfalso
        exact z.property (Subtype.ext (Prod.ext heq h0.symm))
      · exact hpos
    · exact Or.inl (Or.inr hgt)
  exact ⟨hUo, hVo, hWo, hUc, hVc, hWc, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩

/-- Points strictly above the base on a nonzero tooth are not branch points. -/
private theorem not_isBranchPoint_of_snd_ne_zero {x : CombSpace}
    (hxne0 : x.val.1 ≠ 0) (hyne0 : x.val.2 ≠ 0) : ¬isBranchPoint x := by
  intro hx
  have hy_pos : 0 < x.val.2 := by
    have hge : 0 ≤ x.val.2 := by
      rcases x.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
      · exact (mem_singleton_iff.1 hy').ge
      · exact hy'.1
    exact lt_of_le_of_ne hge (Ne.symm hyne0)
  have hxt : x.val.1 ∈ teeth := by
    rcases x.property with ⟨_, hy'⟩ | ⟨ht, _⟩
    · exact absurd (mem_singleton_iff.1 hy') hyne0
    · exact ht
  let S_hi : Set (ℝ × ℝ) := ({x.val.1} : Set ℝ) ×ˢ Ioc x.val.2 1
  have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S_hi} :=
    isPreconnected_puncture (fun p ⟨hp1, hp2⟩ ↦
      Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ hxt, ⟨hy_pos.le.trans hp2.1.le, hp2.2⟩⟩)
      (fun h ↦ lt_irrefl _ h.2.1)
      (((convex_singleton x.val.1).prod (convex_Ioc x.val.2 1)).isPreconnected)
  let S_lo : Set (ℝ × ℝ) := {p ∈ comb | p.1 ≠ x.val.1 ∨ p.2 < x.val.2}
  have hSlo_pc : IsPathConnected S_lo := by
    have h0 : ((0 : ℝ), (0 : ℝ)) ∈ S_lo :=
      ⟨Or.inl ⟨⟨le_rfl, zero_le_one⟩, rfl⟩, Or.inl (Ne.symm hxne0)⟩
    have hbase : Convex ℝ (Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ)) :=
      (convex_Icc 0 1).prod (convex_singleton 0)
    have hbase_sub : Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) ⊆ S_lo := by
      rintro ⟨u, v⟩ ⟨h1, rfl⟩
      exact ⟨Or.inl ⟨h1, rfl⟩, Or.inr hy_pos⟩
    have hjoin : ∀ p ∈ S_lo, JoinedIn S_lo p (0, 0) := by
      rintro p ⟨hp, hcond⟩
      rcases hp with ⟨h1, hp2⟩ | ⟨ht, hp2⟩
      · exact joinedIn_of_convex hbase hbase_sub ⟨h1, hp2⟩ ⟨⟨le_rfl, zero_le_one⟩, rfl⟩
      · have hfoot : (p.1, (0 : ℝ)) ∈ Icc (0 : ℝ) 1 ×ˢ ({0} : Set ℝ) :=
          ⟨teeth_subset_Icc ht, rfl⟩
        refine JoinedIn.trans ?_
          (joinedIn_of_convex hbase hbase_sub hfoot ⟨⟨le_rfl, zero_le_one⟩, rfl⟩)
        rcases hcond with hne | hlt
        · refine joinedIn_of_convex (E := ℝ × ℝ)
            ((convex_singleton p.1).prod (convex_Icc 0 1)) ?_
            ⟨rfl, hp2⟩ ⟨rfl, ⟨le_rfl, zero_le_one⟩⟩
          rintro q ⟨hq1, hq2⟩
          have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
          exact ⟨Or.inr ⟨hq1' ▸ ht, hq2⟩, Or.inl (hq1' ▸ hne)⟩
        · refine joinedIn_of_convex (E := ℝ × ℝ)
            ((convex_singleton p.1).prod (convex_Ico 0 x.val.2)) ?_
            ⟨rfl, ⟨hp2.1, hlt⟩⟩ ⟨rfl, ⟨le_rfl, hy_pos⟩⟩
          rintro q ⟨hq1, hq2⟩
          have hq1' : q.1 = p.1 := mem_singleton_iff.1 hq1
          have hx2le : x.val.2 ≤ 1 := by
            rcases x.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
            · rw [mem_singleton_iff.1 hy']; exact zero_le_one
            · exact hy'.2
          exact ⟨Or.inr ⟨hq1' ▸ ht, ⟨hq2.1, hq2.2.le.trans hx2le⟩⟩, Or.inr hq2.2⟩
    exact isPathConnected_iff.2
      ⟨⟨(0, 0), h0⟩, fun a ha b hb ↦ (hjoin a ha).trans (hjoin b hb).symm⟩
  have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S_lo} :=
    isPreconnected_puncture (fun _ hp ↦ hp.1)
      (fun h ↦ h.2.elim (fun hne ↦ hne rfl) (lt_irrefl _)) hSlo_pc.isConnected.2
  refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
  ext z
  simp only [mem_union, mem_ofPred_eq, S_hi, S_lo, mem_prod, mem_singleton_iff, mem_Ioc,
    mem_univ, iff_true]
  by_cases h1 : z.val.val.1 = x.val.1
  · rcases lt_trichotomy z.val.val.2 x.val.2 with hlt | heq | hgt
    · exact Or.inr ⟨z.val.property, Or.inr hlt⟩
    · exact (z.property (Subtype.ext (Prod.ext h1 heq))).elim
    · refine Or.inl ⟨h1, hgt, ?_⟩
      rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
      · rw [mem_singleton_iff.1 hy']; exact zero_le_one
      · exact hy'.2
  · exact Or.inr ⟨z.val.property, Or.inl h1⟩

/-- Complete classification of branch points in `CombSpace`: they are precisely `foot n` for
`n ≥ 1`. -/
private theorem isBranchPoint_iff (x : CombSpace) :
    isBranchPoint x ↔ ∃ n : ℕ, 1 ≤ n ∧ x = foot n := by
  constructor
  · intro hx
    by_contra hnot
    push Not at hnot
    rcases eq_or_ne x.val.1 0 with hx0 | hxne0
    · -- `x` lies on the limit tooth `{0} × [0, 1]`: `{z ≠ x}` is preconnected!
      have hS_pc : IsPreconnected {z : {w : CombSpace // w ≠ x} | 0 < z.val.val.1} := by
        have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | 0 < p.1}) (fun _ hp ↦ hp.1)
          (fun h ↦ lt_irrefl (0 : ℝ) (hx0 ▸ h.2))
          (isPathConnected_comb_gt zero_lt_one).isConnected.2
        convert h' using 1
        ext z; simp
      have hcl : (univ : Set {w : CombSpace // w ≠ x}) ⊆
          closure {z : {w : CombSpace // w ≠ x} | 0 < z.val.val.1} := by
        intro z _
        by_cases hz0 : 0 < z.val.val.1
        · exact subset_closure hz0
        · have hz_eq0 : z.val.val.1 = 0 := by
            have hge : 0 ≤ z.val.val.1 := by
              rcases z.val.property with ⟨h1, _⟩ | ⟨ht, _⟩
              · exact h1.1
              · exact (teeth_subset_Icc ht).1
            exact le_antisymm (not_lt.1 hz0) hge
          have hzy : z.val.val.2 ∈ Icc (0 : ℝ) 1 := by
            rcases z.val.property with ⟨_, hy0⟩ | ⟨_, hy⟩
            · rw [mem_singleton_iff.1 hy0]; exact ⟨le_rfl, zero_le_one⟩
            · exact hy
          let seq : ℕ → {w : CombSpace // w ≠ x} := fun n ↦
            ⟨⟨(1 / ((n : ℝ) + 1), z.val.val.2), Or.inr ⟨one_div_succ_mem_teeth n, hzy⟩⟩,
              fun heq ↦ one_div_succ_ne_zero n
                ((congrArg (fun p : CombSpace ↦ p.val.1) heq).trans hx0)⟩
          have htend : Tendsto seq atTop (𝓝 z) := by
            rw [tendsto_subtype_rng, tendsto_subtype_rng]
            have h1 : Tendsto (fun n : ℕ ↦ ((1 / ((n : ℝ) + 1), z.val.val.2) : ℝ × ℝ))
                atTop (𝓝 (0, z.val.val.2)) :=
              tendsto_one_div_add_atTop_nhds_zero_nat.prodMk_nhds tendsto_const_nhds
            have hzeq : z.val.val = (0, z.val.val.2) := Prod.ext hz_eq0 rfl
            rw [hzeq]
            exact h1
          exact mem_closure_of_tendsto htend (.of_forall fun n ↦ by
            change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity)
      have huniv_pc : IsPreconnected (univ : Set {w : CombSpace // w ≠ x}) :=
        hS_pc.subset_closure (subset_univ _) hcl
      exact not_isBranchPoint_of_two_preconnected huniv_pc isPreconnected_empty (union_empty _) hx
    · have hx1_pos : 0 < x.val.1 := by
        have hge : 0 ≤ x.val.1 := by
          rcases x.property with ⟨h1, _⟩ | ⟨ht, _⟩
          · exact h1.1
          · exact (teeth_subset_Icc ht).1
        exact lt_of_le_of_ne hge (Ne.symm hxne0)
      rcases eq_or_ne x.val.2 0 with hy0 | hyne0
      · -- `x = (a, 0)` with `0 < a ≤ 1`, and `x ≠ foot n` for `n ≥ 1`.
        by_cases hx1 : x.val.1 = 1
        · -- `x = (1, 0) = foot 0`
          have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val.1 < 1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < 1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl (1 : ℝ) (hx1 ▸ h.2))
              (isPathConnected_comb_lt zero_lt_one).isConnected.2
            convert h' using 1
            ext z; simp
          let S : Set (ℝ × ℝ) := ({1} : Set ℝ) ×ˢ Ioc (0 : ℝ) 1
          have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val ∈ S} :=
            isPreconnected_puncture (fun p ⟨hp1, hp2⟩ ↦
              Or.inr ⟨(mem_singleton_iff.1 hp1) ▸ (by simpa using one_div_succ_mem_teeth 0),
                ⟨hp2.1.le, hp2.2⟩⟩)
              (fun h ↦ lt_irrefl (0 : ℝ) (hy0 ▸ h.2.1))
              (((convex_singleton (1 : ℝ)).prod (convex_Ioc 0 1)).isPreconnected)
          refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
          ext z
          simp only [mem_union, mem_ofPred_eq, S, mem_prod, mem_singleton_iff, mem_Ioc,
            mem_univ, iff_true]
          have hle1 : z.val.val.1 ≤ 1 := by
            rcases z.val.property with ⟨h1, _⟩ | ⟨ht, _⟩
            · exact h1.2
            · exact (teeth_subset_Icc ht).2
          rcases hle1.lt_or_eq with hlt | heq
          · exact Or.inl hlt
          · right
            refine ⟨heq, ?_, ?_⟩
            · have hge : 0 ≤ z.val.val.2 := by
                rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
                · exact (mem_singleton_iff.1 hy').ge
                · exact hy'.1
              rcases hge.eq_or_lt with h0 | hpos
              · exfalso
                exact z.property
                  (Subtype.ext (Prod.ext (heq.trans hx1.symm) (h0.symm.trans hy0.symm)))
              · exact hpos
            · rcases z.val.property with ⟨_, hy'⟩ | ⟨_, hy'⟩
              · rw [mem_singleton_iff.1 hy']; exact zero_le_one
              · exact hy'.2
        · -- `0 < x.1 < 1`, `x.2 = 0`, and `x.1 ∉ teeth`!
          have hxlt1 : x.val.1 < 1 := by
            have hle : x.val.1 ≤ 1 := by
              rcases x.property with ⟨h1, _⟩ | ⟨ht, _⟩
              · exact h1.2
              · exact (teeth_subset_Icc ht).2
            exact lt_of_le_of_ne hle hx1
          have hxnot_teeth : x.val.1 ∉ teeth := by
            rintro (h0 | ⟨n, hn⟩)
            · exact hxne0 h0
            · rcases eq_or_ne n 0 with rfl | hn0
              · exact hx1 (by simpa using hn.symm)
              · exact hnot n (Nat.pos_of_ne_zero hn0)
                  (Subtype.ext (Prod.ext hn.symm hy0))
          have hA : IsPreconnected {z : {w : CombSpace // w ≠ x} | z.val.val.1 < x.val.1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | p.1 < x.val.1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl _ h.2)
              (isPathConnected_comb_lt hx1_pos).isConnected.2
            convert h' using 1
            ext z; simp
          have hB : IsPreconnected {z : {w : CombSpace // w ≠ x} | x.val.1 < z.val.val.1} := by
            have h' := isPreconnected_puncture (x := x) (S := {p ∈ comb | x.val.1 < p.1})
              (fun _ hp ↦ hp.1) (fun h ↦ lt_irrefl _ h.2)
              (isPathConnected_comb_gt hxlt1).isConnected.2
            convert h' using 1
            ext z; simp
          refine not_isBranchPoint_of_two_preconnected hA hB ?_ hx
          ext z
          simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]
          rcases lt_trichotomy z.val.val.1 x.val.1 with hlt | heq | hgt
          · exact Or.inl hlt
          · exfalso
            rcases z.val.property with ⟨_, hy'⟩ | ⟨ht, _⟩
            · exact z.property
                (Subtype.ext (Prod.ext heq ((mem_singleton_iff.1 hy').trans hy0.symm)))
            · exact hxnot_teeth (heq ▸ ht)
          · exact Or.inr hgt
      · exact not_isBranchPoint_of_snd_ne_zero hxne0 hyne0 hx
  · rintro ⟨n, hn, rfl⟩
    obtain ⟨hUo, hVo, hWo, -, -, -, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩ := foot_split n hn
    exact ⟨_, _, _, hUo, hVo, hWo, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩

/-- The topological invariant distinguishing `foot n` for `n ≥ 2`: there exists a nonempty
preconnected clopen subset of the punctured complement of `x` containing finitely many branch
points, with cardinality `k`. -/
private def hasFiniteBranchComp (x : CombSpace) (k : ℕ) : Prop :=
  ∃ C : Set {z : CombSpace // z ≠ x},
    IsClopen C ∧ IsPreconnected C ∧ C.Nonempty ∧
    let S : Set {z : CombSpace // z ≠ x} := {z ∈ C | isBranchPoint z.val}
    S.Finite ∧ S.ncard = k

/-- `hasFiniteBranchComp` is invariant under autohomeomorphisms. -/
private theorem hasFiniteBranchComp_map (h : CombSpace ≃ₜ CombSpace) (x : CombSpace) (k : ℕ) :
    hasFiniteBranchComp (h x) k ↔ hasFiniteBranchComp x k := by
  have hfwd : ∀ (m : CombSpace ≃ₜ CombSpace) (a : CombSpace),
      hasFiniteBranchComp a k → hasFiniteBranchComp (m a) k := by
    rintro m a ⟨C, hCcl, hCpc, hCne, hSfin, hScard⟩
    let e := punctureHomeo m a
    refine ⟨e '' C, ⟨e.isClosedMap _ hCcl.1, e.isOpenMap _ hCcl.2⟩,
      hCpc.image e e.continuous.continuousOn, hCne.image e, ?_, ?_⟩
    · have heq : {z : {w : CombSpace // w ≠ m a} | z ∈ e '' C ∧ isBranchPoint z.val} =
          e '' {z : {w : CombSpace // w ≠ a} | z ∈ C ∧ isBranchPoint z.val} := by
        ext z
        simp only [mem_ofPred_eq, mem_image]
        constructor
        · rintro ⟨⟨w, hwC, rfl⟩, hbp⟩
          exact ⟨w, ⟨hwC, (isBranchPoint_map m w.val).1 hbp⟩, rfl⟩
        · rintro ⟨w, ⟨hwC, hbp⟩, rfl⟩
          exact ⟨⟨w, hwC, rfl⟩, (isBranchPoint_map m w.val).2 hbp⟩
      rw [heq]
      exact hSfin.image e
    · have heq : {z : {w : CombSpace // w ≠ m a} | z ∈ e '' C ∧ isBranchPoint z.val} =
          e '' {z : {w : CombSpace // w ≠ a} | z ∈ C ∧ isBranchPoint z.val} := by
        ext z
        simp only [mem_ofPred_eq, mem_image]
        constructor
        · rintro ⟨⟨w, hwC, rfl⟩, hbp⟩
          exact ⟨w, ⟨hwC, (isBranchPoint_map m w.val).1 hbp⟩, rfl⟩
        · rintro ⟨w, ⟨hwC, hbp⟩, rfl⟩
          exact ⟨⟨w, hwC, rfl⟩, (isBranchPoint_map m w.val).2 hbp⟩
      rw [heq, Set.ncard_image_of_injective _ e.injective, hScard]
  refine ⟨fun hx ↦ ?_, hfwd h x⟩
  have := hfwd h.symm (h x) hx
  simpa using this

/-- For `n ≥ 2` and `k ≥ 1`, `hasFiniteBranchComp (foot n) k` holds iff `k = n - 1`. -/
private theorem hasFiniteBranchComp_foot_iff {n k : ℕ} (hn : 2 ≤ n) (hk : 1 ≤ k) :
    hasFiniteBranchComp (foot n) k ↔ k = n - 1 := by
  obtain ⟨hUo, hVo, hWo, hUc, hVc, hWc, hUn, hVn, hWn, hUV, hUW, hVW, hcov⟩ :=
    foot_split n (by omega)
  set x := foot n
  set U : Set {z : CombSpace // z ≠ x} := {z | z.val.val.1 < 1 / ((n : ℝ) + 1)}
  set V : Set {z : CombSpace // z ≠ x} := {z | 1 / ((n : ℝ) + 1) < z.val.val.1}
  set W : Set {z : CombSpace // z ≠ x} :=
    {z | z.val.val.1 = 1 / ((n : ℝ) + 1) ∧ 0 < z.val.val.2}
  have hVcl : IsClopen V := by
    refine ⟨isOpen_compl_iff.1 ?_, hVo⟩
    have hEq : Vᶜ = U ∪ W := by
      ext z
      have hmem : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z
      simp only [mem_compl_iff, mem_union] at hmem ⊢
      constructor
      · intro hV; rcases hmem with (hU | hV') | hW
        · exact Or.inl hU
        · exact (hV hV').elim
        · exact Or.inr hW
      · rintro (hU | hW) hV
        · exact Set.disjoint_left.1 hUV hU hV
        · exact Set.disjoint_left.1 hVW hV hW
    rw [hEq]
    exact hUo.union hWo
  have hSV : {z ∈ V | isBranchPoint z.val} =
      (fun i : Fin (n - 1) ↦
        (⟨foot (i.val + 1), fun h ↦ by
          have := foot_injective h; omega⟩ : {z : CombSpace // z ≠ x})) '' univ := by
    ext z
    simp only [mem_ofPred_eq, mem_image, mem_univ, true_and]
    constructor
    · rintro ⟨hzV, hbp⟩
      obtain ⟨m, hm1, hm_eq⟩ := (isBranchPoint_iff z.val).1 hbp
      have hm_lt : m < n := by
        by_contra hge
        have hle : 1 / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity)
            (by exact_mod_cast Nat.add_le_add_right (not_lt.1 hge) 1)
        have hval : z.val.val.1 = 1 / ((m : ℝ) + 1) := by rw [hm_eq]; rfl
        linarith [show 1 / ((n : ℝ) + 1) < z.val.val.1 from hzV]
      refine ⟨⟨m - 1, by omega⟩, Subtype.ext ?_⟩
      change foot (m - 1 + 1) = z.val
      rw [Nat.sub_add_cancel hm1, ← hm_eq]
    · rintro ⟨i, rfl⟩
      refine ⟨?_, (isBranchPoint_iff _).2 ⟨i.val + 1, by omega, rfl⟩⟩
      exact one_div_succ_strictAnti (by omega : i.val + 1 < n)
  have hSV_card : ({z ∈ V | isBranchPoint z.val}).ncard = n - 1 := by
    rw [hSV, Set.ncard_image_of_injective _ (fun a b h ↦ by
      have := foot_injective (congrArg Subtype.val h)
      exact Fin.ext (by omega)), Set.ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin]
  have hSV_fin : ({z ∈ V | isBranchPoint z.val}).Finite := by
    rw [hSV]; exact finite_univ.image _
  constructor
  · rintro ⟨C, hCcl, hCpc, ⟨c, hcC⟩, hSfin, hScard⟩
    have hC_eq : C = U ∨ C = V ∨ C = W := by
      have h1 : C ⊆ U ∪ (V ∪ W) := fun z _ ↦ by
        have hz : z ∈ U ∪ V ∪ W := hcov ▸ mem_univ z; rwa [union_assoc] at hz
      have hdisj1 : C ∩ (U ∩ (V ∪ W)) = ∅ := by
        ext z; simp only [mem_inter_iff, mem_union, mem_empty_iff_false, iff_false, not_and]
        rintro _ hU (hV | hW)
        · exact Set.disjoint_left.1 hUV hU hV
        · exact Set.disjoint_left.1 hUW hU hW
      have hcl_eq : ∀ {A : Set (Subtype fun z : CombSpace ↦ z ≠ x)},
          IsPreconnected A → C ⊆ A → C = A := by
        intro A hApc hCA
        refine Subset.antisymm hCA fun a haA ↦ ?_
        by_contra haC
        have hcovA : A ⊆ C ∪ Cᶜ := fun z _ ↦ em (z ∈ C)
        obtain ⟨z, _, hz1, hz2⟩ := hApc C Cᶜ hCcl.2 hCcl.1.isOpen_compl hcovA
          ⟨c, hCA hcC, hcC⟩ ⟨a, haA, haC⟩
        exact hz2 hz1
      rcases isPreconnected_iff_subset_of_disjoint.1 hCpc U (V ∪ W) hUo (hVo.union hWo) h1 hdisj1
          with hCU | hCVW
      · exact Or.inl (hcl_eq hUc hCU)
      · have hdisj2 : C ∩ (V ∩ W) = ∅ := by
          ext z; simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
          intro _ hV hW; exact Set.disjoint_left.1 hVW hV hW
        rcases isPreconnected_iff_subset_of_disjoint.1 hCpc V W hVo hWo hCVW hdisj2
            with hCV | hCW
        · exact Or.inr (Or.inl (hcl_eq hVc hCV))
        · exact Or.inr (Or.inr (hcl_eq hWc hCW))
    rcases hC_eq with rfl | rfl | rfl
    · exfalso
      let f : ℕ → {z : CombSpace // z ≠ x} := fun m ↦
        ⟨foot (n + 1 + m), fun h ↦ by have := foot_injective h; omega⟩
      have hf_inj : Function.Injective f := fun a b h ↦ by
        have := foot_injective (congrArg Subtype.val h); omega
      have hsub : range f ⊆ {z ∈ U | isBranchPoint z.val} := by
        rintro _ ⟨m, rfl⟩
        exact ⟨one_div_succ_strictAnti (by omega : n < n + 1 + m),
          (isBranchPoint_iff _).2 ⟨n + 1 + m, by omega, rfl⟩⟩
      exact Set.infinite_range_of_injective hf_inj (hSfin.subset hsub)
    · exact hScard.symm.trans hSV_card
    · exfalso
      have hemp : {z ∈ W | isBranchPoint z.val} = ∅ := by
        ext z
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
        intro hzW hbp
        obtain ⟨m, _, hm⟩ := (isBranchPoint_iff z.val).1 hbp
        have h0 : z.val.val.2 = 0 := by rw [hm]; rfl
        exact hzW.2.ne' h0
      rw [hemp, Set.ncard_empty] at hScard
      omega
  · rintro rfl
    exact ⟨V, hVcl, hVc, hVn, hSV_fin, hSV_card⟩

/-- TBE-OP-5562 fails: the comb space has infinitely many homeomorphism orbits, witnessed by the
tooth feet `foot (m + 2)` (`m : ℕ`). -/
theorem disproved : ¬FrontierMined.PartialMatchCombSpaceHasFinitelyManyOrbits := by
  intro hfin
  have _ : Finite (Quotient (homeoOrbitSetoid CombSpace)) := hfin.out
  let g : ℕ → Quotient (homeoOrbitSetoid CombSpace) :=
    fun m ↦ Quotient.mk (homeoOrbitSetoid CombSpace) (foot (m + 2))
  have hg_inj : Function.Injective g := by
    intro a b hab
    obtain ⟨h, hh⟩ := Quotient.exact hab
    have h1 : hasFiniteBranchComp (foot (a + 2)) (a + 1) :=
      (hasFiniteBranchComp_foot_iff (by omega) (by omega)).2 (by omega)
    have h2 : hasFiniteBranchComp (foot (b + 2)) (a + 1) := by
      rw [← hh]
      exact (hasFiniteBranchComp_map h (foot (a + 2)) (a + 1)).2 h1
    have h3 : a + 1 = b + 2 - 1 :=
      (hasFiniteBranchComp_foot_iff (by omega) (by omega)).1 h2
    omega
  exact not_injective_infinite_finite g hg_inj

end TopologyByExample.OpenProblems.Solutions.TbeOp5562
