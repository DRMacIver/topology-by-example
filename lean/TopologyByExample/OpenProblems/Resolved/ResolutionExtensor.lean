/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Resolution
public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import TopologyByExample.OpenProblems.Resolved.PolyhedronInd
import TopologyByExample.OpenProblems.Resolved.SystemExtensor
import TopologyByExample.OpenProblems.Resolved.ClassIndex
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Absolute extensors for a space with replaced points

Let points of a compact space `B` be replaced by copies of a compact space `Y`. If a polyhedron is
an absolute extensor for `B` and for `Y`, then it is one for the resulting space. This is shown for
one point first. Finite systems of closed sets with nerve in the complex come from a stage in which
only finitely many points are replaced.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Resolution

open QagtPartQ1 Polyhedron

variable {m : ℕ} {K : Set (Finset (Fin m))}

/-- One point is replaced. -/
theorem isAbsExtensor_of_point (hK : IsSimplicialComplex m K) {W W' : Type} [TopologicalSpace W]
    [CompactSpace W] [T2Space W] [TopologicalSpace W'] [CompactSpace W'] [T2Space W']
    (hW : IsAbsExtensor W (GeomRealization K)) {ρ : W' → W} (hρ : Continuous ρ) {w : W}
    (hw : IsAbsExtensor ↥(ρ ⁻¹' {w}) (GeomRealization K))
    (hinj : ∀ z z', ρ z = ρ z' → ρ z ≠ w → z = z') : IsAbsExtensor W' (GeomRealization K) := by
  classical
  intro F hF f hf
  let v₀ := vert hK ⟨0, hK.1⟩
  have hG : IsClosed (ρ ⁻¹' {w}) := isClosed_singleton.preimage hρ
  obtain ⟨g₀, hg₀, hgf₀⟩ := hw (Subtype.val ⁻¹' F) (hF.preimage continuous_subtypeVal)
    (fun z ↦ f ⟨z.val.val, z.property⟩)
    (hf.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
  let f₁ : W' → GeomRealization K := fun z ↦ if hz : z ∈ F then f ⟨z, hz⟩ else
    if hz : z ∈ ρ ⁻¹' {w} then g₀ ⟨z, hz⟩ else v₀
  have hf₁F : ∀ z : F, f₁ z = f z := fun z ↦ dite_eq_left z.property
  have hf₁G : ∀ z : ↥(ρ ⁻¹' {w}), f₁ z = g₀ z := fun z ↦ by
    by_cases hz : z.val ∈ F
    · exact (dite_eq_left hz).trans (hgf₀ ⟨z, hz⟩).symm
    · exact (dite_eq_right hz).trans (dite_eq_left z.property)
  have hf₁ : ContinuousOn f₁ (F ∪ ρ ⁻¹' {w}) := by
    refine ContinuousOn.union_of_isClosed ?_ ?_ hF hG
    · rw [continuousOn_iff_continuous_domRestrict]
      convert hf using 1
      exact funext hf₁F
    · rw [continuousOn_iff_continuous_domRestrict]
      convert hg₀ using 1
      exact funext hf₁G
  obtain ⟨φ, O, hφ, hO, hFO, hφO, hφf⟩ := exists_nhds_extension hK (hF.union hG)
    (continuousOn_iff_continuous_domRestrict.1 hf₁)
  -- a neighbourhood of the point
  have hE : IsOpen (ρ '' Oᶜ)ᶜ := (hO.isClosed_compl.isCompact.image hρ).isClosed.isOpen_compl
  have hwE : w ∈ (ρ '' Oᶜ)ᶜ := by
    rintro ⟨z, hz, hzw⟩
    exact hz (hFO (Or.inr hzw))
  obtain ⟨D, hD, hDc, hDE⟩ := exists_mem_nhds_isClosed_subset (hE.mem_nhds hwE)
  have hDO : ρ ⁻¹' D ⊆ O := fun z hz ↦ by
    by_contra hzO
    exact hDE hz ⟨z, hzO, rfl⟩
  let C : Set W' := ρ ⁻¹' (interior D)ᶜ
  have hC : IsClosed C := isOpen_interior.isClosed_compl.preimage hρ
  have hwD : w ∈ interior D := mem_interior_iff_mem_nhds.2 hD
  have : CompactSpace C := isCompact_iff_compactSpace.1 hC.isCompact
  have hCe : IsAbsExtensor C (GeomRealization K) := by
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding
      ((hρ.comp continuous_subtypeVal).isClosedEmbedding fun z z' h ↦ Subtype.ext ?_) hW
    exact hinj _ _ h fun h' ↦ z.property (by rw [h']; exact hwD)
  have hin : ∀ z ∈ F ∪ ρ ⁻¹' D, z ∈ O := fun z hz ↦ hz.elim (fun h ↦ hFO (Or.inl h)) fun h ↦ hDO h
  obtain ⟨g, hg, hgφ⟩ := hCe (Subtype.val ⁻¹' (F ∪ ρ ⁻¹' D))
    ((hF.union (hDc.preimage hρ)).preimage continuous_subtypeVal)
    (fun z ↦ ⟨φ z.val.val, hφO _ (hin _ z.property)⟩)
    ((hφ.comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _)
  let G : W' → GeomRealization K := fun z ↦ if hz : z ∈ ρ ⁻¹' D then ⟨φ z, hφO z (hDO hz)⟩ else
    if hz : z ∈ C then g ⟨z, hz⟩ else v₀
  have hGD : ∀ z : ↥(ρ ⁻¹' D), G z = ⟨φ z, hφO z (hDO z.property)⟩ :=
    fun z ↦ dite_eq_left z.property
  have hGC : ∀ z : C, G z = g z := fun z ↦ by
    by_cases hz : z.val ∈ ρ ⁻¹' D
    · exact (dite_eq_left hz).trans (hgφ ⟨z, Or.inr hz⟩).symm
    · exact (dite_eq_right hz).trans (dite_eq_left z.property)
  have hcov : ∀ z, z ∈ ρ ⁻¹' D ∨ z ∈ C := fun z ↦
    (em (ρ z ∈ interior D)).imp (fun h ↦ (interior_subset h : ρ z ∈ D)) id
  refine ⟨G, ?_, fun z ↦ ?_⟩
  · rw [← continuousOn_univ, ← eq_univ_of_forall (s := ρ ⁻¹' D ∪ C) hcov]
    refine ContinuousOn.union_of_isClosed ?_ ?_ (hDc.preimage hρ) hC
    · rw [continuousOn_iff_continuous_domRestrict]
      convert (hφ.comp continuous_subtypeVal).subtype_mk
        fun z : ↥(ρ ⁻¹' D) ↦ hφO z (hDO z.property) using 1
      exact funext hGD
    · rw [continuousOn_iff_continuous_domRestrict]
      convert hg using 1
      exact funext hGC
  · have h1 : φ z = (f z).val := (hφf ⟨z, Or.inl z.property⟩).trans
      (congrArg Subtype.val (hf₁F z))
    rcases hcov z with hz | hz
    · exact (hGD ⟨z, hz⟩).trans (Subtype.ext h1)
    · exact (hGC ⟨z, hz⟩).trans ((hgφ ⟨⟨z, hz⟩, Or.inl z.property⟩).trans (Subtype.ext h1))

variable {B Y T : Type} {x : T → B} {h : T → B → Y} [TopologicalSpace B] [TopologicalSpace Y]
  [CompactSpace B] [T2Space B] [CompactSpace Y] [T2Space Y]

/-- The projection to a stage where only some points are replaced. -/
def stage (Φ : Set T) (z : Res x h) : Res (fun t : Φ ↦ x t) fun t : Φ ↦ h t :=
  ⟨(z.val.1, fun t ↦ z.val.2 t), fun t ↦ z.property t⟩

omit [CompactSpace B] [T2Space B] [CompactSpace Y] [T2Space Y] in
theorem continuous_stage (Φ : Set T) : Continuous (stage (x := x) (h := h) Φ) :=
  ((continuous_fst.comp continuous_subtypeVal).prodMk (continuous_pi fun t ↦
    (continuous_apply t.val).comp (continuous_snd.comp continuous_subtypeVal))).subtype_mk _

/-- The projection between two stages. -/
def restr {Φ Ψ : Set T} (hΦ : Φ ⊆ Ψ) (z : Res (fun t : Ψ ↦ x t) fun t : Ψ ↦ h t) :
    Res (fun t : Φ ↦ x t) fun t : Φ ↦ h t :=
  ⟨(z.val.1, fun t : Φ ↦ z.val.2 ⟨t, hΦ t.property⟩), fun t ↦ z.property ⟨t, hΦ t.property⟩⟩

omit [CompactSpace B] [T2Space B] [CompactSpace Y] [T2Space Y] in
theorem continuous_restr {Φ Ψ : Set T} (hΦ : Φ ⊆ Ψ) :
    Continuous (restr (x := x) (h := h) hΦ) :=
  Continuous.subtype_mk (f := fun z : Res (fun t : Ψ ↦ x t) fun t : Ψ ↦ h t ↦
    ((z.val.1, fun t : Φ ↦ z.val.2 ⟨t, hΦ t.property⟩) : B × (Φ → Y))) (by fun_prop) _

/-- Finite stages. -/
theorem isAbsExtensor_stage (hK : IsSimplicialComplex m K) (hx : Function.Injective x)
    (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) (hB : IsAbsExtensor B (GeomRealization K))
    (hY : IsAbsExtensor Y (GeomRealization K)) {Φ : Set T} (hΦ : Φ.Finite) :
    IsAbsExtensor (Res (fun t : Φ ↦ x t) fun t : Φ ↦ h t) (GeomRealization K) := by
  have hcomp : ∀ Ψ : Set T, CompactSpace (Res (fun t : Ψ ↦ x t) fun t : Ψ ↦ h t) :=
    fun Ψ ↦ compactSpace fun t ↦ hh t
  have hinj : ∀ Ψ : Set T, Function.Injective fun t : Ψ ↦ x t :=
    fun Ψ s t hst ↦ Subtype.ext (hx hst)
  induction Φ, hΦ using Set.Finite.induction_on with
  | empty =>
    have := hcomp ∅
    exact CircleExtensor.isAbsExtensor_of_isClosedEmbedding
      (continuous_proj.isClosedEmbedding fun z z' h ↦ ext_res h fun t ↦ t.property.elim) hB
  | @insert t Φ ht _ ih =>
    have := hcomp Φ
    have := hcomp (insert t Φ)
    let t' : ↥(insert t Φ) := ⟨t, mem_insert t Φ⟩
    have hsub : ∀ s : ↥(insert t Φ), s ≠ t' → s.val ∈ Φ := fun s hs ↦
      s.property.resolve_left fun h ↦ hs (Subtype.ext h)
    have hfib : ∀ z, restr (x := x) (h := h) (subset_insert t Φ) z =
        sec (fun s : Φ ↦ x s) (fun s : Φ ↦ h s) (x t) ↔ proj z = x t := by
      intro z
      constructor
      · intro hz
        exact congrArg proj hz
      · intro hz
        have h1 := eq_sec (z := restr (x := x) (h := h) (subset_insert t Φ) z) fun s hs ↦
          ht (hx (hz.symm.trans hs) ▸ s.property)
        rw [h1]
        exact congrArg _ hz
    refine isAbsExtensor_of_point hK ih (continuous_restr (subset_insert t Φ))
      (w := sec _ _ (x t)) ?_ ?_
    · have hcl : IsClosed (restr (x := x) (h := h) (subset_insert t Φ) ⁻¹'
          {sec (fun s : Φ ↦ x s) (fun s : Φ ↦ h s) (x t)}) :=
        isClosed_singleton.preimage (continuous_restr _)
      have := isCompact_iff_compactSpace.1 hcl.isCompact
      refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (((continuous_coord t').comp
        continuous_subtypeVal).isClosedEmbedding fun z z' hzz ↦ Subtype.ext ?_) hY
      have h1 : proj z.val = x t := (hfib _).1 z.property
      have h2 : proj z'.val = x t := (hfib _).1 z'.property
      rw [eq_fib (hinj _) (t := t') h1, eq_fib (hinj _) (t := t') h2]
      exact congrArg _ hzz
    · intro z z' hzz hz
      have h0 : proj z = proj z' :=
        congrArg (proj (x := fun s : Φ ↦ x s) (h := fun s : Φ ↦ h s)) hzz
      refine ext_res h0 fun s ↦ ?_
      by_cases hs : s = t'
      · subst hs
        have h1 : proj z ≠ x t := fun h ↦ hz ((hfib z).2 h)
        exact (coord_eq (t := t') h1).trans ((congrArg _ h0).trans
          (coord_eq (t := t') (h0 ▸ h1)).symm)
      · exact congrArg (coord (⟨s, hsub s hs⟩ : Φ)) hzz

/-- Polyhedra which are absolute extensors for the two spaces are absolute extensors for the
result. -/
theorem isAbsExtensor_res (hK : IsSimplicialComplex m K) (hx : Function.Injective x)
    (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) (hB : IsAbsExtensor B (GeomRealization K))
    (hY : IsAbsExtensor Y (GeomRealization K)) :
    IsAbsExtensor (Res x h) (GeomRealization K) := by
  classical
  have := compactSpace hh
  refine isAbsExtensor_of_systems hK fun F hF hFK ↦ ?_
  -- a finite stage
  have key : ∀ s : Finset (Fin m), s ∉ K → ∃ Φ : Finset T, ∀ z : Fin m → Res x h,
      (∀ i ∈ s, z i ∈ F i) → ¬ ∀ i ∈ s, ∀ j ∈ s, proj (z i) = proj (z j) ∧
        ∀ t ∈ Φ, coord t (z i) = coord t (z j) := by
    intro s hs
    by_contra! hcon
    let E : Finset T → Set (Fin m → Res x h) := fun Φ ↦ {z | (∀ i ∈ s, z i ∈ F i) ∧
      ∀ i ∈ s, ∀ j ∈ s, proj (z i) = proj (z j) ∧ ∀ t ∈ Φ, coord t (z i) = coord t (z j)}
    have hE : ∀ Φ, IsClosed (E Φ) := by
      intro Φ
      have h1 : E Φ = (⋂ i ∈ s, {z | z i ∈ F i}) ∩ ⋂ i ∈ s, ⋂ j ∈ s,
          ({z | proj (z i) = proj (z j)} ∩ ⋂ t ∈ Φ, {z | coord t (z i) = coord t (z j)}) := by
        ext z
        simp [E]
      rw [h1]
      refine (isClosed_biInter fun i _ ↦ (hF i).preimage (continuous_apply i)).inter
        (isClosed_biInter fun i _ ↦ isClosed_biInter fun j _ ↦ IsClosed.inter ?_ ?_)
      · exact isClosed_eq (continuous_proj.comp (continuous_apply i))
          (continuous_proj.comp (continuous_apply j))
      · exact isClosed_biInter fun t _ ↦ isClosed_eq ((continuous_coord t).comp
          (continuous_apply i)) ((continuous_coord t).comp (continuous_apply j))
    obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed E
      (fun Φ Ψ ↦ ⟨Φ ∪ Ψ, fun z hz ↦ ⟨hz.1, fun i hi j hj ↦ ⟨(hz.2 i hi j hj).1, fun t ht ↦
        (hz.2 i hi j hj).2 t (Finset.mem_union_left _ ht)⟩⟩, fun z hz ↦ ⟨hz.1, fun i hi j hj ↦
        ⟨(hz.2 i hi j hj).1, fun t ht ↦ (hz.2 i hi j hj).2 t (Finset.mem_union_right _ ht)⟩⟩⟩)
      (fun Φ ↦ hcon Φ) (fun Φ ↦ (hE Φ).isCompact) hE
    have hz' := fun Φ ↦ mem_iInter.1 hz Φ
    have hne : s.Nonempty := Finset.ne_empty_iff_nonempty.1 fun h0 ↦ hs
      (h0 ▸ hK.2.2 {⟨0, hK.1⟩} (hK.2.1 _) _ (Finset.empty_subset _))
    obtain ⟨i, hi⟩ := hne
    refine hs (hFK s (z i) fun j hj ↦ ?_)
    have : z i = z j := ext_res ((hz' ∅).2 i hi j hj).1 fun t ↦
      ((hz' {t}).2 i hi j hj).2 t (Finset.mem_singleton_self t)
    rw [this]
    exact (hz' ∅).1 j hj
  choose! Φ hΦ using key
  let Ψ : Set T := ⋃ s : Finset (Fin m), (Φ s : Set T)
  have hΨ : Ψ.Finite := finite_iUnion fun s ↦ (Φ s).finite_toSet
  have hc : CompactSpace (Res (fun t : Ψ ↦ x t) fun t : Ψ ↦ h t) := compactSpace fun t ↦ hh t
  obtain ⟨U, hU, hUK, hUc⟩ := exists_open_system hK (isAbsExtensor_stage hK hx hh hB hY hΨ)
    (F := fun i ↦ stage Ψ '' F i)
    (fun i ↦ ((hF i).isCompact.image (continuous_stage Ψ)).isClosed) fun s hs ↦ by
      refine eq_empty_of_forall_notMem fun w hw ↦ ?_
      have hw' := fun i hi ↦ mem_iInter₂.1 hw i hi
      obtain ⟨i₀, hi₀⟩ : s.Nonempty := Finset.ne_empty_iff_nonempty.1 fun h0 ↦ hs
        (h0 ▸ hK.2.2 {⟨0, hK.1⟩} (hK.2.1 _) _ (Finset.empty_subset _))
      have : Nonempty (Res x h) := ⟨(hw' i₀ hi₀).choose⟩
      choose! z hz hzw using hw'
      refine hΦ s hs z hz fun i hi j hj ↦ ?_
      have h1 : stage Ψ (z i) = stage Ψ (z j) := (hzw i hi).trans (hzw j hj).symm
      exact ⟨congrArg (proj (x := fun t : Ψ ↦ x t) (h := fun t : Ψ ↦ h t)) h1, fun t ht ↦
        congrArg (coord (⟨t, mem_iUnion.2 ⟨s, ht⟩⟩ : Ψ)) h1⟩
  refine ⟨fun i ↦ stage Ψ ⁻¹' U i, fun i ↦ ⟨(hU i).1.preimage (continuous_stage Ψ), fun z hz ↦
    (hU i).2 (mem_image_of_mem _ hz)⟩, fun s z hz ↦ ?_, ?_⟩
  · by_contra hs
    exact (hUK s hs).subset (mem_iInter₂.2 hz)
  · rw [← preimage_iUnion, hUc, preimage_univ]

end TopologyByExample.OpenProblems.Resolved.Resolution
