/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.Topology.Algebra.ContinuousMonoidHom
public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# `TopologyByExample.Spaces.SparseTwin057`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.UltrafilterCantorCube
section _Consolidated_001

/-!
# A compact-open, SLH, Hausdorff space that is not countable dense homogeneous

Consider the generalized Cantor cube `X := I → Bool`, where `I := {A : Set ℕ // A ∈ 𝒰}` for
a fixed non-principal ultrafilter `𝒰 := Ultrafilter.of Filter.cofinite` on `ℕ`:

* `X` is compact and Hausdorff (`T2Space`, hence `T0Space`), so `Homeo(X)` is a compact-open
  topological group by Arens's theorem (`HomeoGroups.compact_t2_compactOpenHomeoGroup`).
* `X` is strongly locally homogeneous: every basic clopen cylinder `U = {y | ∀ i ∈ F, y i = x i}`
  admits the clopen-supported involution `z ↦ (if z ∈ U then z ⊕ a ⊕ b else z)` sending `a ↦ b`.
* `X` is not countable dense homogeneous:
  - By Fichtenholz–Kantorovich on `E = Finset ℕ × Finset (Finset ℕ)`, `X` has an explicit
    countable dense sequence `e : E → X`.
  - Modifying `e` via `d (k, n) A := if n ∈ A.val then e k A else false` produces a countable
    dense subset `D₁ := insert (const true) (range d)` in which no nontrivial sequence converges
    to `const true` (using the ultrafilter property of `𝒰`).
  - On the other hand, adding finite XORs of the coordinate indicators `cs m A := decide (A = A_m)`
    (for `A_m = {m}ᶜ ∈ 𝒰`) to `range e` produces a countable dense subset `D₂` in which every point
    is the limit of a nontrivial sequence in `D₂`.
  - Hence no autohomeomorphism can map `D₁` onto `D₂`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5061

open Set Filter Topology TopologicalSpace Function
open TopologyByExample TopologyByExample.OpenProblems

namespace UltrafilterCantorCube

/-- A fixed non-principal ultrafilter on `ℕ`. -/
def freeUltra : Ultrafilter ℕ := Ultrafilter.of Filter.cofinite

/-- Every cofinite subset of `ℕ` belongs to `freeUltra`. -/
theorem mem_freeUltra_of_cofinite {A : Set ℕ} (hA : Aᶜ.Finite) : A ∈ freeUltra :=
  Ultrafilter.of_le Filter.cofinite hA

/-- Coordinate index type: members of `freeUltra`. -/
abbrev Idx : Type := {A : Set ℕ // A ∈ freeUltra}

/-- Generalized Cantor cube `Idx → Bool`. -/
abbrev Cube : Type := Idx → Bool

/-- `Cube` is strongly locally homogeneous via clopen cylinder involutions. -/
theorem slh : StronglyLocallyHomogeneousSpace Cube := by
  classical
  refine ⟨fun x W hWo hxW ↦ ?_⟩
  rw [isOpen_pi_iff] at hWo
  obtain ⟨F, t, ht, hsub⟩ := hWo x hxW
  let U : Set Cube := {y : Cube | ∀ i ∈ F, y i = x i}
  have hUclopen : IsClopen U := by
    have heq : U = ⋂ i ∈ (F : Set Idx), (fun y : Cube ↦ y i) ⁻¹' {x i} := by
      ext y; simp [U]
    rw [heq]
    refine ⟨isClosed_biInter fun i _ ↦ (isClosed_discrete {x i}).preimage (continuous_apply i),
      F.finite_toSet.isOpen_biInter fun i _ ↦
        (isOpen_discrete {x i}).preimage (continuous_apply i)⟩
  have hxU : x ∈ U := fun _ _ ↦ rfl
  have hUW : U ⊆ W := fun y hy ↦ hsub fun i hi ↦ by
    rw [hy i hi]
    exact (ht i hi).2
  refine ⟨U, hUclopen.isOpen, hxU, hUW, fun a ha b hb ↦ ?_⟩
  let g : Cube → Cube := fun z i ↦ xor (z i) (xor (a i) (b i))
  have hg_cont : Continuous g :=
    continuous_pi fun i ↦
      (continuous_of_discreteTopology (f := fun c : Bool ↦ xor c (xor (a i) (b i)))).comp
        (continuous_apply i)
  have hg_invol : Involutive g := fun z ↦ funext fun i ↦ by
    change xor (xor (z i) (xor (a i) (b i))) (xor (a i) (b i)) = z i
    cases z i <;> cases a i <;> cases b i <;> rfl
  have hg_mem : ∀ z ∈ U, g z ∈ U := fun z hz i hi ↦ by
    change xor (z i) (xor (a i) (b i)) = x i
    rw [hz i hi, ha i hi, hb i hi]
    cases x i <;> rfl
  let f : Cube → Cube := fun z ↦ if z ∈ U then g z else z
  have hf_invol : Involutive f := fun z ↦ by
    by_cases hz : z ∈ U
    · simp only [f, hz, ↓reduceIte, hg_mem z hz, hg_invol z]
    · simp only [f, hz, ↓reduceIte]
  have hf_cont : Continuous f := by
    refine continuous_def.2 fun O hOo ↦ ?_
    have heq : f ⁻¹' O = (U ∩ g ⁻¹' O) ∪ (Uᶜ ∩ O) := by
      ext z
      by_cases hz : z ∈ U <;> simp [f, hz]
    rw [heq]
    exact (hUclopen.isOpen.inter (hOo.preimage hg_cont)).union
      (hUclopen.isClosed.isOpen_compl.inter hOo)
  refine ⟨⟨⟨f, f, hf_invol, hf_invol⟩, hf_cont, hf_cont⟩, ?_,
    fun z hz ↦ by change f z = z; simp [f, hz]⟩
  change f a = b
  simp only [f, ha, ↓reduceIte]
  funext i
  change xor (a i) (xor (a i) (b i)) = b i
  cases a i <;> cases b i <;> rfl

/-- Countable index type for the Fichtenholz–Kantorovich dense family. -/
abbrev FKIdx : Type := Finset ℕ × Finset (Finset ℕ)

open Classical in
/-- Explicit countable dense map `FKIdx → Cube`. -/
def fkMap (p : FKIdx) : Cube :=
  fun A ↦ decide ((p.1.filter (· ∈ A.val)) ∈ p.2)

open Classical in
private theorem exists_sep_finset (G : Finset Idx) :
    ∃ F : Finset ℕ, ∀ A ∈ G, ∀ B ∈ G, A ≠ B → F.filter (· ∈ A.val) ≠ F.filter (· ∈ B.val) := by
  induction G using Finset.induction_on with
  | empty => exact ⟨∅, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | insert A₀ S hA₀S ih =>
    obtain ⟨F₀, hF₀⟩ := ih
    have hex : ∀ B : S, ∃ n : ℕ, (n ∈ A₀.val) ≠ (n ∈ B.val.val) := fun B ↦ by
      by_contra hall
      push Not at hall
      have heq : A₀.val = B.val.val := Set.ext fun n ↦ by simpa using hall n
      exact hA₀S ((Subtype.ext heq).symm ▸ B.property)
    choose sep hsep using hex
    let F : Finset ℕ := F₀ ∪ S.attach.image sep
    refine ⟨F, fun A hA B hB hAB ↦ ?_⟩
    rcases Finset.mem_insert.1 hA with rfl | hAS
    · rcases Finset.mem_insert.1 hB with rfl | hBS
      · exact (hAB rfl).elim
      · intro heq
        let B' : S := ⟨B, hBS⟩
        have hmemF : sep B' ∈ F := Finset.mem_union_right _ (Finset.mem_image_of_mem sep
          (Finset.mem_attach S B'))
        have h1 := Finset.ext_iff.1 heq (sep B')
        simp only [Finset.mem_filter, hmemF, true_and] at h1
        exact hsep B' (propext h1)
    · rcases Finset.mem_insert.1 hB with rfl | hBS
      · intro heq
        let A' : S := ⟨A, hAS⟩
        have hmemF : sep A' ∈ F := Finset.mem_union_right _ (Finset.mem_image_of_mem sep
          (Finset.mem_attach S A'))
        have h1 := Finset.ext_iff.1 heq (sep A')
        simp only [Finset.mem_filter, hmemF, true_and] at h1
        exact hsep A' (propext h1.symm)
      · intro heq
        apply hF₀ A hAS B hBS hAB
        ext n
        simp only [Finset.mem_filter]
        constructor
        · rintro ⟨hnF₀, hnA⟩
          have h1 := (Finset.ext_iff.1 heq n).1
            (Finset.mem_filter.2 ⟨Finset.mem_union_left _ hnF₀, hnA⟩)
          exact ⟨hnF₀, (Finset.mem_filter.1 h1).2⟩
        · rintro ⟨hnF₀, hnB⟩
          have h1 := (Finset.ext_iff.1 heq n).2
            (Finset.mem_filter.2 ⟨Finset.mem_union_left _ hnF₀, hnB⟩)
          exact ⟨hnF₀, (Finset.mem_filter.1 h1).2⟩

open Classical in
private theorem dense_range_fkMap : Dense (range fkMap) := by
  rw [dense_iff_inter_open]
  intro W hWo ⟨x, hxW⟩
  rw [isOpen_pi_iff] at hWo
  obtain ⟨G, t, ht, hsub⟩ := hWo x hxW
  obtain ⟨F, hFsep⟩ := exists_sep_finset G
  let 𝒜 : Finset (Finset ℕ) :=
    (G.filter (fun A ↦ x A = true)).image (fun A ↦ F.filter (· ∈ A.val))
  refine ⟨fkMap (F, 𝒜), hsub fun A hAG ↦ ?_, ⟨(F, 𝒜), rfl⟩⟩
  have heq : fkMap (F, 𝒜) A = x A := by
    change decide ((F.filter (· ∈ A.val)) ∈ 𝒜) = x A
    cases hxA : x A with
    | true =>
      rw [decide_eq_true_iff]
      exact Finset.mem_image.2 ⟨A, Finset.mem_filter.2 ⟨hAG, hxA⟩, rfl⟩
    | false =>
      rw [decide_eq_false_iff_not]
      intro hmem
      obtain ⟨B, hB, hBA⟩ := Finset.mem_image.1 hmem
      obtain ⟨hBG, hxB⟩ := Finset.mem_filter.1 hB
      have hAB : A = B := by
        by_contra hne
        exact hFsep B hBG A hAG (Ne.symm hne) hBA
      rw [← hAB, hxA] at hxB
      exact Bool.false_ne_true hxB
  rw [heq]
  exact (ht A hAG).2

open Classical in
/-- Modified dense sequence `d (p, n) A := if n ∈ A then fkMap p A else false`. -/
def modMap (q : FKIdx × ℕ) : Cube :=
  fun A ↦ if q.2 ∈ A.val then fkMap q.1 A else false

open Classical in
private theorem dense_range_modMap : Dense (range modMap) := by
  rw [dense_iff_inter_open]
  intro W hWo hWne
  obtain ⟨y, hyW, p, rfl⟩ := dense_range_fkMap.inter_open_nonempty W hWo hWne
  rw [isOpen_pi_iff] at hWo
  obtain ⟨G, t, ht, hsub⟩ := hWo (fkMap p) hyW
  have hmemU : (⋂ A ∈ (G : Set Idx), A.val) ∈ freeUltra :=
    (Filter.biInter_mem G.finite_toSet).2 fun A _ ↦ A.property
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hmemU
  refine ⟨modMap (p, n), hsub fun A hAG ↦ ?_, ⟨(p, n), rfl⟩⟩
  have hnA : n ∈ A.val := mem_iInter₂.1 hn A hAG
  have heq : modMap (p, n) A = fkMap p A := by simp [modMap, hnA]
  rw [heq]
  exact (ht A hAG).2

open Classical in
private theorem not_tendsto_constTrue (u : ℕ → Cube) (hu : ∀ m, u m ∈ range modMap) :
    ¬Tendsto u atTop (𝓝 (fun _ : Idx ↦ true)) := by
  intro htend
  choose q hq using hu
  let ns : ℕ → ℕ := fun m ↦ (q m).2
  by_cases hfin : (range ns).Finite
  · have hinf : ∃ n₀ : ℕ, {m : ℕ | ns m = n₀}.Infinite := by
      by_contra hall
      push Not at hall
      have huniv : (univ : Set ℕ) = ⋃ n₀ ∈ range ns, {m : ℕ | ns m = n₀} := by
        ext m; simp
      have hufin : (univ : Set ℕ).Finite := huniv ▸ hfin.biUnion fun n₀ _ ↦ hall n₀
      exact Set.infinite_univ hufin
    obtain ⟨n₀, hn₀inf⟩ := hinf
    let A : Idx := ⟨{n₀}ᶜ, mem_freeUltra_of_cofinite (by simp)⟩
    have htA : Tendsto (fun m ↦ u m A) atTop (𝓝 true) :=
      (continuous_apply A).continuousAt.tendsto.comp htend
    rw [tendsto_atTop_nhds] at htA
    obtain ⟨N, hN⟩ := htA {true} rfl (isOpen_discrete _)
    obtain ⟨m, hm, hmN⟩ := (hn₀inf.sdiff (Set.finite_lt_nat N)).nonempty
    have hge : N ≤ m := not_lt.1 hmN
    have htrue : u m A = true := hN m hge
    rw [← hq m] at htrue
    have hnot : (q m).2 ∉ A.val := fun hmem ↦ hmem hm
    simp [modMap, hnot] at htrue
  · have hrinf : (range ns).Infinite := hfin
    have : Infinite (range ns) := hrinf.to_subtype
    let ι := Infinite.natEmbedding (range ns)
    let B₁ : Set ℕ := range (fun k : ℕ ↦ (ι (2 * k)).val)
    let B₂ : Set ℕ := range (fun k : ℕ ↦ (ι (2 * k + 1)).val)
    have hB₁inf : B₁.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hB₂inf : B₂.Infinite := Set.infinite_range_of_injective fun a b hab ↦ by
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hdisj : Disjoint B₁ B₂ := by
      rw [Set.disjoint_left]
      rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
      have h1 := ι.injective (Subtype.ext hab)
      omega
    have hB_ex : ∃ B : Set ℕ, B ⊆ range ns ∧ B.Infinite ∧ Bᶜ ∈ freeUltra := by
      by_cases h1 : B₁ ∈ freeUltra
      · have h2 : B₂ ∉ freeUltra := fun h2 ↦ by
          have hemp : (B₁ ∩ B₂) ∈ freeUltra := Filter.inter_mem h1 h2
          rw [hdisj.inter_eq] at hemp
          exact freeUltra.empty_notMem hemp
        exact ⟨B₂, by rintro _ ⟨k, rfl⟩; exact (ι (2 * k + 1)).property, hB₂inf,
          (Ultrafilter.compl_mem_iff_notMem).2 h2⟩
      · exact ⟨B₁, by rintro _ ⟨k, rfl⟩; exact (ι (2 * k)).property, hB₁inf,
          (Ultrafilter.compl_mem_iff_notMem).2 h1⟩
    obtain ⟨B, hBsub, hBinf, hBcU⟩ := hB_ex
    let A : Idx := ⟨Bᶜ, hBcU⟩
    have htA : Tendsto (fun m ↦ u m A) atTop (𝓝 true) :=
      (continuous_apply A).continuousAt.tendsto.comp htend
    rw [tendsto_atTop_nhds] at htA
    obtain ⟨N, hN⟩ := htA {true} rfl (isOpen_discrete _)
    have hpre_inf : {m : ℕ | ns m ∈ B}.Infinite := by
      intro hpre_fin
      have hB_sub_img : B ⊆ ns '' {m : ℕ | ns m ∈ B} := fun b hb ↦ by
        obtain ⟨m, rfl⟩ := hBsub hb
        exact ⟨m, hb, rfl⟩
      exact hBinf ((hpre_fin.image ns).subset hB_sub_img)
    obtain ⟨m, hmB, hmN⟩ := (hpre_inf.sdiff (Set.finite_lt_nat N)).nonempty
    have hge : N ≤ m := not_lt.1 hmN
    have htrue : u m A = true := hN m hge
    rw [← hq m] at htrue
    have hnot : (q m).2 ∉ A.val := fun h ↦ h hmB
    simp [modMap, hnot] at htrue

/-- Distinct coordinate sequence `A_m = {m}ᶜ ∈ freeUltra`. -/
def coordSeq (m : ℕ) : Idx :=
  ⟨{m}ᶜ, mem_freeUltra_of_cofinite (by simp)⟩

private theorem coordSeq_injective : Injective coordSeq := fun m n h ↦ by
  have h1 : ({m}ᶜ : Set ℕ) = ({n}ᶜ : Set ℕ) := congrArg Subtype.val h
  have h2 : m ∉ ({n}ᶜ : Set ℕ) := by rw [← h1]; simp
  simpa using h2

open Classical in
/-- Coordinate indicator sequence converging to `const false`. -/
def indSeq (m : ℕ) : Cube :=
  fun A ↦ decide (A = coordSeq m)

/-- Pointwise XOR of a `Cube` point with a finite list of `indSeq` indicators. -/
def xorList (x : Cube) (l : List ℕ) : Cube :=
  fun A ↦ l.foldr (fun m b ↦ xor (indSeq m A) b) (x A)

/-- `Cube` is not countable dense homogeneous. -/
theorem not_cdh : ¬CountableDenseHomogeneousSpace Cube := by
  intro hcdh
  let p0 : Cube := fun _ ↦ true
  let D1 : Set Cube := insert p0 (range modMap)
  have hD1c : D1.Countable := (countable_range modMap).insert p0
  have hD1d : Dense D1 := dense_range_modMap.mono (subset_insert p0 _)
  let D2 : Set Cube := range fun pair : FKIdx × List ℕ ↦ xorList (fkMap pair.1) pair.2
  have hD2c : D2.Countable := countable_range _
  have hD2d : Dense D2 :=
    dense_range_fkMap.mono (by rintro x ⟨p, rfl⟩; exact ⟨(p, []), rfl⟩)
  obtain ⟨h, hh⟩ := hcdh.out D1 D2 hD1c hD1d hD2c hD2d
  have hhp0 : h p0 ∈ D2 := hh ▸ ⟨p0, mem_insert p0 _, rfl⟩
  obtain ⟨⟨p, l⟩, hpl⟩ := hhp0
  let v : ℕ → Cube := fun m ↦ xorList (fkMap p) (m :: l)
  have hv_mem : ∀ m, v m ∈ D2 := fun m ↦ ⟨(p, m :: l), rfl⟩
  have hv_ne : ∀ m, v m ≠ h p0 := fun m heq ↦ by
    have hA := congrFun heq (coordSeq m)
    rw [← hpl] at hA
    change xor (indSeq m (coordSeq m)) (xorList (fkMap p) l (coordSeq m)) =
      xorList (fkMap p) l (coordSeq m) at hA
    have hind : indSeq m (coordSeq m) = true := by simp [indSeq]
    rw [hind] at hA
    cases xorList (fkMap p) l (coordSeq m) <;> simp at hA
  have hv_tend : Tendsto v atTop (𝓝 (h p0)) := by
    rw [← hpl, tendsto_pi_nhds]
    intro A
    by_cases hA : ∃ m₀ : ℕ, A = coordSeq m₀
    · obtain ⟨m₀, rfl⟩ := hA
      refine tendsto_atTop_nhds.2 fun U hU _ ↦ ⟨m₀ + 1, fun m hm ↦ ?_⟩
      have hne : coordSeq m₀ ≠ coordSeq m := fun heq ↦ by
        have := coordSeq_injective heq
        omega
      have hind : indSeq m (coordSeq m₀) = false := by simp [indSeq, hne]
      have heq : v m (coordSeq m₀) = xorList (fkMap p) l (coordSeq m₀) := by
        change xor (indSeq m (coordSeq m₀)) (xorList (fkMap p) l (coordSeq m₀)) = _
        rw [hind]; cases xorList (fkMap p) l (coordSeq m₀) <;> rfl
      rwa [heq]
    · push Not at hA
      refine tendsto_atTop_nhds.2 fun U hU _ ↦ ⟨0, fun m _ ↦ ?_⟩
      have hind : indSeq m A = false := by simp [indSeq, hA m]
      have heq : v m A = xorList (fkMap p) l A := by
        change xor (indSeq m A) (xorList (fkMap p) l A) = _
        rw [hind]; cases xorList (fkMap p) l A <;> rfl
      rwa [heq]
  let u : ℕ → Cube := fun m ↦ h.symm (v m)
  have hu_mem : ∀ m, u m ∈ range modMap := fun m ↦ by
    have hm1 : u m ∈ D1 := by
      have hv_img : v m ∈ h '' D1 := hh.symm ▸ hv_mem m
      obtain ⟨w, hwD1, hwm⟩ := hv_img
      have : u m = w := by simp [u, ← hwm]
      exact this ▸ hwD1
    rcases hm1 with hEq | hmem
    · exfalso
      apply hv_ne m
      have := congrArg h hEq
      simpa [u] using this
    · exact hmem
  have hu_tend : Tendsto u atTop (𝓝 p0) := by
    have h1 : Tendsto (fun m ↦ h.symm (v m)) atTop (𝓝 (h.symm (h p0))) :=
      h.symm.continuous.continuousAt.tendsto.comp hv_tend
    simpa [u] using h1
  exact not_tendsto_constTrue u hu_mem hu_tend

end UltrafilterCantorCube

end TopologyByExample.OpenProblems.Solutions.TbeOp5061

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.VanMill.Profile
section _Consolidated_002

/-!
# Consequences of van Mill's translation property

When every homeomorphism of a topological group is a translation, evaluation at the
identity identifies its compact-open homeomorphism group with the original space.
The extension property in §3.3 of van Mill's *A topological group having no
homeomorphisms other than translations* also makes each one-point deletion rigid.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.VanMillProfile

section Group

variable {G : Type} [AddCommGroup G] [TopologicalSpace G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

/-- A compatible additive group gives a compatible multiplicative group. -/
theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure G := by
  let : Group G := inferInstanceAs (Group (Multiplicative G))
  exact ⟨inferInstance, { continuous_mul := continuous_add, continuous_inv := continuous_neg }⟩

include bool in
/-- Translation by the sum of two points interchanges them. -/
theorem bihomogeneous : BihomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (x + y), ?_, ?_⟩⟩
  · change x + (x + y) = y
    rw [← add_assoc, bool, zero_add]
  · change y + (x + y) = x
    rw [add_comm x y, ← add_assoc, bool, zero_add]

include translations

omit [IsTopologicalAddGroup G] in
/-- The image of zero determines a translation. -/
theorem apply_eq_add_zero (e : G ≃ₜ G) (x : G) : e x = x + e 0 := by
  obtain ⟨a, ha⟩ := translations e
  rw [ha x, ha 0, zero_add]

/-- The action on points is sharply transitive. -/
theorem uniquelyHomogeneous : UniquelyHomogeneousSpace G := by
  refine ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), ?_, ?_⟩⟩
  · exact add_sub_cancel x y
  · intro e he
    obtain ⟨a, ha⟩ := translations e
    apply Homeomorph.ext
    intro z
    change e z = z + (y - x)
    rw [ha, ← he, ha x, add_sub_cancel_left]

omit [IsTopologicalAddGroup G] in
/-- All homeomorphisms commute. -/
theorem abelian : AbelianHomeomorphismGroup G := by
  refine ⟨fun e f ↦ Homeomorph.ext fun x ↦ ?_⟩
  change f (e x) = e (f x)
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨b, hb⟩ := translations f
  rw [hb, ha, ha, hb, add_right_comm]

include bool in
omit [IsTopologicalAddGroup G] in
/-- Every homeomorphism squares to the identity. -/
theorem torsion : TorsionHomeomorphismGroup G := by
  refine ⟨fun e ↦ ⟨2, by decide, funext fun x ↦ ?_⟩⟩
  obtain ⟨a, ha⟩ := translations e
  change e (e x) = x
  rw [ha, ha x, add_assoc, bool, add_zero]

/-- Evaluation at zero is a homeomorphism for the compact-open topology. -/
def evalZeroHomeomorph :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { toFun := fun e ↦ e 0
      invFun := Homeomorph.addRight
      left_inv := fun e ↦ Homeomorph.ext fun x ↦ (apply_eq_add_zero translations e x).symm
      right_inv := fun a ↦ zero_add a
      continuous_toFun := by
        have h : Continuous (fun e : G ≃ₜ G ↦ e.toContinuousMap) := continuous_induced_dom
        exact (continuous_eval_const (F := C(G, G)) (0 : G)).comp h
      continuous_invFun := by
        rw [continuous_induced_rng]
        exact ContinuousMap.continuous_of_continuous_uncurry _ (continuous_snd.add continuous_fst) }

omit [IsTopologicalAddGroup G] in
/-- Van Mill §5. A topological automorphism fixes zero and is therefore trivial. -/
theorem automorphism_eq_id (e : G ≃ₜ+ G) (x : G) : e x = x := by
  have h : e x = x + e 0 := apply_eq_add_zero translations e.toHomeomorph x
  rwa [map_zero, add_zero] at h

/-- Van Mill §7. Evaluation at zero identifies the entire homeomorphism group,
with its compact-open topology, with the original topological group. -/
def evalZeroIso :
    let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
    (G ≃ₜ G) ≃ₜ* Multiplicative G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  exact
    { (evalZeroHomeomorph translations : (G ≃ₜ G) ≃ₜ Multiplicative G) with
      map_mul' := fun e f ↦ by
        change e (f 0) = e 0 + f 0
        exact (apply_eq_add_zero translations e (f 0)).trans (add_comm _ _) }

/-- Composition and inversion are continuous even without local compactness. -/
theorem compactOpenHomeoGroup : CompactOpenHomeoGroup G := by
  let : TopologicalSpace (G ≃ₜ G) := compactOpenHomeoTopology G
  let e := evalZeroHomeomorph translations
  have h : Continuous (fun f : G ≃ₜ G ↦ f 0) := e.continuous
  refine ⟨?_, ?_⟩
  · apply (e.symm.continuous.comp ((h.comp continuous_fst).add (h.comp continuous_snd))).congr
    intro p
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    exact (apply_eq_add_zero translations p.2 (p.1 0)).symm
  · apply (e.symm.continuous.comp h.neg).congr
    intro f
    apply e.injective
    rw [comp_apply, e.apply_symm_apply]
    change -(f 0) = f.symm 0
    apply f.injective
    rw [apply_eq_add_zero translations f, neg_add_cancel, f.apply_symm_apply]

omit translations [IsTopologicalAddGroup G]

omit [TopologicalSpace G] in
private theorem punctured_eq_id (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (a : G)
    (ha : ∀ x, (e x).val = x.val + a) : ∀ x, e x = x := by
  have hzero : a = 0 := by
    by_contra hn
    have hx : p - a ∈ ({p}ᶜ : Set G) := by
      change p - a ≠ p
      exact fun h ↦ hn (by simpa [h] using (sub_add_cancel p a))
    exact (e ⟨p - a, hx⟩).property ((ha _).trans (sub_add_cancel p a))
  exact fun x ↦ Subtype.ext <| (ha x).trans (by rw [hzero, add_zero])

omit [AddCommGroup G] in
private theorem extend_punctured (p : G)
    (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    ∃ f : G → G, ContinuousOn f {p}ᶜ ∧ ∀ x, f x.val = (e x).val := by
  classical
  let D : Set G := {p}ᶜ
  let f : G → G := fun x ↦ if h : x ∈ D then e ⟨x, h⟩ else p
  have he : ∀ x : D, f x = e x := fun x ↦ dite_eq_left x.property
  refine ⟨f, ?_, he⟩
  rw [continuousOn_iff_continuous_domRestrict]
  exact (continuous_subtypeVal.comp hc).congr fun x ↦ (he x).symm

/-- Van Mill's Theorem 6.1. A translation preserving the complement of one point must
fix the missing point. -/
theorem punctured_rigid
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      Set.InjOn f Aᶜ → ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) : RigidSpace ({p}ᶜ : Set G) := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, hc, he⟩ := extend_punctured p e e.continuous
  have hi : Set.InjOn f {p}ᶜ := by
    intro x hx y hy h
    exact congrArg Subtype.val <| e.injective <| Subtype.ext <|
      (he ⟨x, hx⟩).symm.trans (h.trans (he ⟨y, hy⟩))
  obtain ⟨a, ha⟩ := extend {p} (countable_singleton p) f hc hi
  exact Homeomorph.ext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property))

/-- The strengthening following Theorem 6.1. A constant-or-translation dichotomy
on cocountable domains makes each punctured space rigid even for nonconstant
continuous self-maps. -/
theorem punctured_constant_or_id
    (extend : ∀ A : Set G, A.Countable → ∀ f : G → G, ContinuousOn f Aᶜ →
      (∃ a : G, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a : G, ∀ x ∈ Aᶜ, f x = x + a)
    (p : G) (e : ({p}ᶜ : Set G) → ({p}ᶜ : Set G)) (hc : Continuous e) :
    (∀ x y, e x = e y) ∨ e = id := by
  obtain ⟨f, hf, he⟩ := extend_punctured p e hc
  rcases extend {p} (countable_singleton p) f hf with ⟨a, ha⟩ | ⟨a, ha⟩
  · have h : ∀ x, (e x).val = a := fun x ↦ (he x).symm.trans (ha x x.property)
    exact Or.inl fun x y ↦ Subtype.ext ((h x).trans (h y).symm)
  · exact Or.inr (funext (punctured_eq_id p e a fun x ↦ (he x).symm.trans (ha x x.property)))

end Group

/-- A proper subgroup meeting every uncountable closed set has only countable compacta.
Translate a putative uncountable compactum into another coset. -/
theorem compact_countable {X : Type} [TopologicalSpace X] [AddCommGroup X]
    [IsTopologicalAddGroup X] [T2Space X] (H : AddSubgroup X)
    (hproper : (H : Set X) ≠ Set.univ)
    (hhit : ∀ K : Set X, IsClosed K → ¬K.Countable → (K ∩ (H : Set X)).Nonempty) :
    ∀ K : Set H, IsCompact K → K.Countable := by
  intro K hk
  by_contra hu
  apply hproper
  refine eq_univ_of_forall fun x ↦ ?_
  let f : H → X := fun y ↦ y.val + x
  have hf : Continuous f := continuous_subtypeVal.add continuous_const
  have hi : Injective f := fun _ _ h ↦ Subtype.ext (add_right_cancel h)
  have huc : ¬(f '' K).Countable :=
    fun hc ↦ hu (countable_of_injective_of_countable_image hi.injOn hc)
  obtain ⟨_, ⟨y, _, rfl⟩, hy⟩ := hhit _ (hk.image hf).isClosed huc
  simpa [f] using H.sub_mem hy y.property

section Compacta

variable {G : Type} [TopologicalSpace G] [MetrizableSpace G]
  (hcompact : ∀ K : Set G, IsCompact K → K.Countable)

include hcompact

/-- Countability of compacta excludes nondegenerate subcontinua. -/
theorem punctiform : PunctiformSpace G :=
  ⟨fun K hk hp ↦ (hcompact K hk).isTotallyDisconnected K (Subset.refl K) hp⟩

/-- In particular no two distinct points are joined by a path. -/
theorem totallyPathDisconnected : TotallyPathDisconnectedSpace G := by
  let := punctiform hcompact
  exact PolishSpaces.punctiform_totallyPathDisconnected

variable [ConnectedSpace G] [Nontrivial G]

omit hcompact in
/-- A connected metrizable space with two distinct points is uncountable. -/
theorem not_countable : ¬Countable G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

/-- Countably many compacta cannot cover the space. -/
theorem not_sigmaCompact : ¬SigmaCompactSpace G := by
  intro h
  apply not_countable (G := G)
  rw [← countable_univ_iff, ← iUnion_compactCovering G]
  exact countable_iUnion fun n ↦ hcompact _ (isCompact_compactCovering G n)

/-- The whole space cannot be compact. -/
theorem not_compact : ¬CompactSpace G := by
  intro h
  exact not_sigmaCompact hcompact inferInstance

/-- A Polish space with these properties would contain a compact Cantor copy. -/
theorem not_polish : ¬PolishSpace G := by
  intro h
  have hu : ¬(univ : Set G).Countable := fun hc ↦ not_countable (countable_univ_iff.mp hc)
  obtain ⟨f, _, hc, hi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable hu
  have hr := hcompact _ (isCompact_range hc)
  have hcard : #(ℕ → Bool) = 𝔠 := by simp
  have : Countable (ℕ → Bool) := countable_univ_iff.mp (by simpa using hr.preimage hi)
  have hle := Cardinal.mk_le_aleph0 (α := ℕ → Bool)
  rw [hcard] at hle
  exact aleph0_lt_continuum.not_ge hle

/-- A second-countable such space has no compatible complete metric. -/
theorem not_completelyMetrizable [SecondCountableTopology G] :
    ¬IsCompletelyMetrizableSpace G := by
  intro h
  exact not_polish hcompact inferInstance

end Compacta

section Negatives

variable {G : Type} [TopologicalSpace G] [Nontrivial G] [ConnectedSpace G]

/-- A connected nontrivial space is not discrete. -/
theorem not_discrete : ¬DiscreteTopology G := by
  intro h
  exact not_subsingleton G ⟨fun x y ↦ isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

variable [AddCommGroup G] [IsTopologicalAddGroup G]
  (bool : ∀ x : G, x + x = 0)
  (translations : ∀ e : G ≃ₜ G, ∃ a : G, ∀ x, e x = x + a)

omit [ConnectedSpace G] in
/-- Nonzero translations have no fixed points. -/
theorem not_hfpp : ¬HomeomorphismFixedPointProperty G := by
  intro h
  let := admitsTopologicalGroupStructure (G := G)
  exact not_subsingleton G HomeoGroups.admitsGroup_hfpp_subsingleton

/-- Distinct points give distinct translations. -/
theorem not_countableHomeomorphismGroup [MetrizableSpace G] :
    ¬CountableHomeomorphismGroup G := by
  intro h
  have hc := CountableHomeomorphismGroup.out (X := G)
  have hr := countable_range (fun e : G ≃ₜ G ↦ e 0)
  apply not_countable (G := G)
  refine countable_univ_iff.mp (hr.mono fun x _ ↦ ?_)
  exact ⟨Homeomorph.addRight x, zero_add x⟩

omit [IsTopologicalAddGroup G]

variable [T2Space G]

include translations

/-- Sharp transitivity rules out strong local homogeneity here. -/
theorem not_slh : ¬StronglyLocallyHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.slh_abelian_t0_discrete

/-- The action cannot be doubly transitive. -/
theorem not_stronglyTwoHomogeneous : ¬StronglyTwoHomogeneousSpace G := by
  intro h
  let := abelian translations
  exact not_discrete (G := G) HomeoGroups.stronglyTwoHomogeneous_abelian_t0_discrete

omit [T2Space G] in
include bool in
/-- An involution cannot carry a countable dense set onto a proper superset. -/
theorem not_cdh [MetrizableSpace G] [SecondCountableTopology G] :
    ¬CountableDenseHomogeneousSpace G := by
  intro h
  obtain ⟨D, hc, hd⟩ := SeparableSpace.exists_countable_dense (α := G)
  obtain ⟨p, hp⟩ : ∃ p, p ∉ D := by
    by_contra! hn
    exact not_countable (G := G) (countable_univ_iff.mp (hc.mono fun x _ ↦ hn x))
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out D (insert p D) hc hd (hc.insert p)
    (hd.mono (subset_insert p D))
  obtain ⟨a, ha⟩ := translations e
  obtain ⟨x, hx, hxp⟩ := show p ∈ e '' D by rw [he]; exact mem_insert p D
  obtain ⟨y, hy, hyx⟩ := show x ∈ e '' D by
    rw [he]
    exact mem_insert_of_mem p hx
  have hpy : p = y := by rw [← hxp, ← hyx, ha, ha y, add_assoc, bool, add_zero]
  exact hp (hpy.symm ▸ hy)

end Negatives

end TopologyByExample.VanMillProfile

end
end _Consolidated_002
