/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Spaces.UpperVietorisFinite
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality

/-!
# A fully T₄ non-coherent space without nontrivial convergent sequences

Fix a free ultrafilter `p ∈ βℕ`. The space `ForkPt` is `βℕ` with two further points
`top true`, `top false` lying over `p`; the point `base p` plays the role of a bottom point below
both. Writing `trace U = {y | y = p ∨ base y ∈ U}`, a set `U` is open when it contains both top
points as soon as it contains `base p`, and `trace U` is a neighbourhood in `βℕ` of every point
`y` with `base y ∈ U`, and of `p` as soon as `U` contains a top point.

* The projection to `βℕ` is continuous. Point-star refinements in `βℕ`, which is compact
  Hausdorff, pull back to point-star refinements of covers of `ForkPt`, because the member of a
  cover containing `base p` contains the whole fibre over `p`. So `ForkPt` is fully T₄.
* For each `b`, replacing `p` by `top b` gives an open copy of `βℕ`: a compact open, hence
  saturated, set. The two copies meet in `βℕ \ {p}`, which is not compact since `p` is not
  isolated. So `ForkPt` is not coherent.
* An injective convergent sequence would project, after dropping the at most three terms over
  `p`, to an injective convergent sequence in `βℕ`, which has none.

The declarations are in the namespace `TopologyByExample.BetaNatFork`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BetaNatFork

/-- The free ultrafilter over which the fork sits. -/
def p : Ultrafilter ℕ := hyperfilter ℕ

/-- `βℕ` with two extra points over `p`. -/
inductive ForkPt : Type where
  /-- A point of `βℕ`; `base p` is the bottom of the fork. -/
  | base (y : Ultrafilter ℕ)
  /-- One of the two top points over `p`. -/
  | top (b : Bool)

namespace ForkPt

/-- The trace in `βℕ` of a set of points, with `p` always added. -/
def trace (U : Set ForkPt) : Set (Ultrafilter ℕ) := {y | y = p ∨ base y ∈ U}

/-- The topology of the fork. -/
instance instTopologicalSpace : TopologicalSpace ForkPt where
  IsOpen U := (base p ∈ U → top true ∈ U ∧ top false ∈ U) ∧
    (∀ y, base y ∈ U → trace U ∈ 𝓝 y) ∧ (∀ b, top b ∈ U → trace U ∈ 𝓝 p)
  isOpen_univ := ⟨fun _ ↦ ⟨mem_univ _, mem_univ _⟩,
    fun _ _ ↦ univ_mem' fun _ ↦ Or.inr (mem_univ _),
    fun _ _ ↦ univ_mem' fun _ ↦ Or.inr (mem_univ _)⟩
  isOpen_inter U V hU hV := by
    have htr : trace (U ∩ V) = trace U ∩ trace V := by
      ext y; simp only [trace, mem_ofPred_eq, mem_inter_iff]; tauto
    refine ⟨fun h ↦ ⟨⟨(hU.1 h.1).1, (hV.1 h.2).1⟩, ⟨(hU.1 h.1).2, (hV.1 h.2).2⟩⟩,
      fun y hy ↦ ?_, fun b hb ↦ ?_⟩
    · rw [htr]; exact inter_mem (hU.2.1 y hy.1) (hV.2.1 y hy.2)
    · rw [htr]; exact inter_mem (hU.2.2 b hb.1) (hV.2.2 b hb.2)
  isOpen_sUnion S hS := by
    have hmono : ∀ U ∈ S, trace U ⊆ trace (⋃₀ S) := fun U hUS y hy ↦
      hy.imp_right fun h ↦ ⟨U, hUS, h⟩
    refine ⟨fun ⟨U, hUS, hU⟩ ↦ ?_, fun y ⟨U, hUS, hU⟩ ↦ ?_, fun b ⟨U, hUS, hU⟩ ↦ ?_⟩
    · exact ⟨⟨U, hUS, ((hS U hUS).1 hU).1⟩, ⟨U, hUS, ((hS U hUS).1 hU).2⟩⟩
    · exact mem_of_superset ((hS U hUS).2.1 y hU) (hmono U hUS)
    · exact mem_of_superset ((hS U hUS).2.2 b hU) (hmono U hUS)

/-- The projection to `βℕ`. -/
def proj : ForkPt → Ultrafilter ℕ
  | base y => y
  | top _ => p

open scoped Classical in
/-- The copy of `βℕ` in which `p` is replaced by `top b`. -/
def copy (b : Bool) (y : Ultrafilter ℕ) : ForkPt := if y = p then top b else base y

/-- The free ultrafilter `p` is not principal. -/
theorem p_ne_pure (n : ℕ) : p ≠ pure n := by
  intro h
  have : ({n} : Set ℕ) ∈ (p : Filter ℕ) := by rw [h]; exact Ultrafilter.mem_pure.2 rfl
  exact notMem_hyperfilter_of_finite (finite_singleton n) this

/-- The point `p` is not isolated in `βℕ`. -/
theorem not_isOpen_singleton_p : ¬ IsOpen ({p} : Set (Ultrafilter ℕ)) := by
  intro h
  obtain ⟨_, ⟨s, rfl⟩, hps, hsub⟩ :=
    ultrafilterBasis_is_basis.exists_subset_of_mem_open (mem_singleton p) h
  have hinf : s.Nonempty := Ultrafilter.nonempty_of_mem hps
  obtain ⟨n, hn⟩ := hinf
  have : (pure n : Ultrafilter ℕ) ∈ ({p} : Set (Ultrafilter ℕ)) :=
    hsub (Ultrafilter.mem_pure.2 hn)
  exact p_ne_pure n (mem_singleton_iff.1 this).symm

/-- The projection to `βℕ` is continuous. -/
theorem continuous_proj : Continuous proj := by
  refine continuous_def.2 fun W hW ↦ ⟨fun h ↦ ⟨h, h⟩, fun y hy ↦ ?_, fun b hb ↦ ?_⟩
  · exact mem_of_superset (hW.mem_nhds hy) fun z hz ↦ Or.inr hz
  · exact mem_of_superset (hW.mem_nhds hb) fun z hz ↦ Or.inr hz

/-- Each copy of `βℕ` is embedded continuously. -/
theorem continuous_copy (b : Bool) : Continuous (copy b) := by
  refine continuous_def.2 fun U hU ↦ isOpen_iff_mem_nhds.2 fun y hy ↦ ?_
  by_cases hyp : y = p
  · subst hyp
    have hb : top b ∈ U := by simpa [copy] using hy
    refine mem_of_superset (hU.2.2 b hb) fun z hz ↦ ?_
    by_cases hzp : z = p
    · subst hzp; simpa [copy] using hb
    · simpa [copy, hzp] using hz.resolve_left hzp
  · have hyU : base y ∈ U := by simpa [copy, hyp] using hy
    refine mem_of_superset (inter_mem (hU.2.1 y hyU) (isOpen_compl_singleton.mem_nhds hyp))
      fun z ⟨hz, hzp⟩ ↦ ?_
    have hzp : z ≠ p := hzp
    simpa [copy, hzp] using hz.resolve_left hzp

/-- Each copy of `βℕ` is open. -/
theorem isOpen_range_copy (b : Bool) : IsOpen (range (copy b)) := by
  have htr : trace (range (copy b)) = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hyp : y = p
    · exact Or.inl hyp
    · exact Or.inr ⟨y, by simp [copy, hyp]⟩
  refine ⟨fun ⟨y, hy⟩ ↦ ?_, fun y _ ↦ htr ▸ univ_mem, fun _ _ ↦ htr ▸ univ_mem⟩
  by_cases hyp : y = p
  · simp [copy, hyp] at hy
  · simp only [copy, hyp, ite_false, base.injEq] at hy

/-- The fork is not coherent. -/
theorem not_coherentSpace : ¬ CoherentSpace ForkPt := by
  intro h
  have hK := h.isCompact_inter _ _ (isCompact_range (continuous_copy true))
    (IsOpen.isSaturated (isOpen_range_copy true)) (isCompact_range (continuous_copy false))
    (IsOpen.isSaturated (isOpen_range_copy false))
  have himg : proj '' (range (copy true) ∩ range (copy false)) = {p}ᶜ := by
    ext y
    constructor
    · rintro ⟨z, ⟨⟨a, rfl⟩, ⟨c, hc⟩⟩, rfl⟩
      by_cases hap : a = p
      · subst hap
        by_cases hcp : c = p
        · subst hcp; simp [copy] at hc
        · simp [copy, hcp] at hc
      · simp [copy, proj, hap]
    · intro hy
      have hyp : y ≠ p := hy
      exact ⟨base y, ⟨⟨y, by simp [copy, hyp]⟩, ⟨y, by simp [copy, hyp]⟩⟩, rfl⟩
  have hc : IsCompact ({p}ᶜ : Set (Ultrafilter ℕ)) := himg ▸ hK.image continuous_proj
  exact not_isOpen_singleton_p (isClosed_compl_iff.1 hc.isClosed)

/-- The fork is fully T₄. -/
theorem fullyT4Space : FullyT4Space ForkPt := by
  classical
  have hβ : FullyT4Space (Ultrafilter ℕ) := fullyT4Space_of_normalSpace_of_paracompactSpace
  refine ⟨fun 𝒰 h𝒰o h𝒰 ↦ ?_⟩
  obtain ⟨u₀, hu₀𝒰, hpu₀⟩ : ∃ u ∈ 𝒰, base p ∈ u := by
    have : base p ∈ ⋃₀ 𝒰 := h𝒰 ▸ mem_univ _
    exact this
  have hu₀ := h𝒰o u₀ hu₀𝒰
  let 𝒲 : Set (Set (Ultrafilter ℕ)) := insert (trace u₀) ((fun u ↦ trace u \ {p}) '' 𝒰)
  have hW₀ : IsOpen (trace u₀) := isOpen_iff_mem_nhds.2 fun y hy ↦ by
    rcases hy with rfl | hy
    · exact hu₀.2.1 _ hpu₀
    · exact hu₀.2.1 y hy
  have hWo : ∀ w ∈ 𝒲, IsOpen w := by
    rintro w (rfl | ⟨u, hu𝒰, rfl⟩)
    · exact hW₀
    · refine isOpen_iff_mem_nhds.2 fun y ⟨hy, hyp⟩ ↦ ?_
      have hyp : y ≠ p := hyp
      have hyu : base y ∈ u := hy.resolve_left hyp
      exact inter_mem ((h𝒰o u hu𝒰).2.1 y hyu) (isOpen_compl_singleton.mem_nhds hyp)
  have hW : ⋃₀ 𝒲 = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    by_cases hyp : y = p
    · exact ⟨trace u₀, mem_insert _ _, Or.inl hyp⟩
    · have : base y ∈ ⋃₀ 𝒰 := h𝒰 ▸ mem_univ _
      obtain ⟨u, hu𝒰, hyu⟩ := this
      exact ⟨trace u \ {p}, Or.inr ⟨u, hu𝒰, rfl⟩, Or.inr hyu, hyp⟩
  obtain ⟨𝒱, h𝒱o, h𝒱, hstar⟩ := hβ.pointStar_refinement 𝒲 hWo hW
  have hpre : ∀ w ∈ 𝒲, ∃ u ∈ 𝒰, proj ⁻¹' w ⊆ u := by
    rintro w (rfl | ⟨u, hu𝒰, rfl⟩)
    · refine ⟨u₀, hu₀𝒰, fun z hz ↦ ?_⟩
      cases z with
      | base y =>
        rcases hz with hz | hz
        · change y = p at hz
          subst hz; exact hpu₀
        · exact hz
      | top b => cases b
                 · exact (hu₀.1 hpu₀).2
                 · exact (hu₀.1 hpu₀).1
    · refine ⟨u, hu𝒰, fun z ⟨hz, hzp⟩ ↦ ?_⟩
      cases z with
      | base y => exact hz.resolve_left hzp
      | top b => exact absurd rfl hzp
  refine ⟨(fun v ↦ proj ⁻¹' v) '' 𝒱, ?_, ?_, fun z ↦ ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (h𝒱o v hv).preimage continuous_proj
  · refine eq_univ_of_forall fun z ↦ ?_
    have : proj z ∈ ⋃₀ 𝒱 := h𝒱 ▸ mem_univ _
    obtain ⟨v, hv, hzv⟩ := this
    exact ⟨_, ⟨v, hv, rfl⟩, hzv⟩
  · obtain ⟨w, hw𝒲, hw⟩ := hstar (proj z)
    obtain ⟨u, hu𝒰, hwu⟩ := hpre w hw𝒲
    refine ⟨u, hu𝒰, ?_⟩
    rintro _ ⟨v, hv, rfl⟩ hzv
    exact (preimage_mono (hw v hv hzv)).trans hwu

/-- The fork has no injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence ForkPt := by
  rintro ⟨f, x, hf, hfx⟩
  let F : Set ForkPt := {base p, top true, top false}
  have hF : F.Finite := toFinite _
  obtain ⟨N, hN⟩ := (hF.preimage hf.injOn).bddAbove
  have hout (n : ℕ) : f (n + N + 1) ∉ F := fun h ↦ by
    have := hN h
    omega
  have hproj : ∀ z z' : ForkPt, z ∉ F → z' ∉ F → proj z = proj z' → z = z' := by
    intro z z' hz hz' h
    cases z with
    | top b => cases b <;> simp [F] at hz
    | base y =>
      cases z' with
      | top b => cases b <;> simp [F] at hz'
      | base y' => exact congrArg base h
  refine UpperVietorisFinite.not_hasNontrivialConvergentSequence_betaNat
    ⟨fun n ↦ proj (f (n + N + 1)), proj x, fun n m h ↦ ?_, ?_⟩
  · have := hf (hproj _ _ (hout n) (hout m) h)
    omega
  · exact (continuous_proj.tendsto x).comp
      (hfx.comp (tendsto_atTop_mono (fun n ↦ (by omega : n ≤ n + N + 1)) tendsto_id))

end ForkPt

end TopologyByExample.BetaNatFork
