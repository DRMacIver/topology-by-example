/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AttachedLineArcs
public import TopologyByExample.Theorems.AttachedLineLocal
import all TopologyByExample.Theorems.AttachedLineLocal
import all TopologyByExample.Theorems.CutPointExamples
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.CompactTests
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Tactic.TypeStar

/-!
# Paths in spaces with attached lines

Injective paths with both endpoints on the zero section cannot leave it.
This reflects both local arc connectedness and local injective path connectedness
to a T₁ base. Local simple connectedness and the compact Hausdorff coincidence
test pass from the base to the space with lines attached.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- Testing both coordinates suffices to test coincidence. -/
theorem kTwoHausdorff (h : CompactTests.KTwoHausdorff X) :
    CompactTests.KTwoHausdorff (AttachedLines X) := by
  constructor
  intro K _ _ _ f g hf hg
  have hb := h.out K _ _ (continuous_base.comp hf) (continuous_base.comp hg)
  have ht := isClosed_eq (continuous_height.comp hf) (continuous_height.comp hg)
  convert hb.inter ht using 1
  ext x
  exact ⟨fun he ↦ ⟨congrArg base he, congrArg height he⟩,
    fun he ↦ injection (Prod.ext he.1 he.2)⟩

private theorem simple_of_convex {A : Set X} {V : Set (AttachedLines X)}
    (he : zeroSection ⁻¹' V = A) (ha : ∀ p ∈ V, p.base ∈ A)
    (hc : ∀ x, Convex ℝ (line x ⁻¹' V)) (hA : SimplyConnectedSpace A) :
    SimplyConnectedSpace V := by
  have hz (x : X) (hx : x ∈ A) : x ∈ zeroSection ⁻¹' V := he.symm ▸ hx
  let i : C(A, V) := ⟨fun x ↦ ⟨zeroSection x.val, hz _ x.property⟩,
    (continuous_zeroSection.comp continuous_subtypeVal).subtype_mk _⟩
  let r : C(V, A) := ⟨fun p ↦ ⟨p.val.base, ha _ p.property⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
  have hmem (z : unitInterval × V) :
      line z.2.val.base (z.1.val * z.2.val.height) ∈ V := by
    exact (hc z.2.val.base).smul_mem_of_zero_mem (x := z.2.val.height)
      (hz _ (ha _ z.2.property)) z.2.property z.1.property
  suffices h : Nonempty (ContinuousMap.HomotopyEquiv A V) from
    h.elim fun e ↦ e.simplyConnectedSpace_iff.mp hA
  refine ⟨i, r, ContinuousMap.Homotopic.refl _, ⟨{
    toFun := fun z ↦ ⟨_, hmem z⟩
    continuous_toFun := (continuous_slide.comp
      (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))).subtype_mk _
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro p
    apply Subtype.ext
    change line p.val.base ((0 : unitInterval).val * p.val.height) = zeroSection p.val.base
    simp [line, zeroSection]
  · intro p
    apply Subtype.ext
    change line p.val.base ((1 : unitInterval).val * p.val.height) = p.val
    simp [line]

/-- Attaching lines preserves local simple connectedness. -/
theorem localSimple (hX : LocalHomotopy.LocalSimple X) :
    LocalHomotopy.LocalSimple (AttachedLines X) := by
  rintro ⟨x, t⟩ W hw
  obtain ⟨U, hu, ho, hm⟩ := mem_nhds_iff.mp hw
  by_cases ht : t = 0
  · subst t
    obtain ⟨A, hmA, hA, ha, hc⟩ := hX x _ ((ho.preimage continuous_zeroSection).mem_nhds hm)
    obtain ⟨V, hv, hs, he, hb, hconv⟩ := basic_of_zero hA ho ha
    have hx : x ∈ zeroSection ⁻¹' V := he.symm ▸ mem_of_mem_nhds hmA
    exact ⟨V, hv.mem_nhds hx, hv, hs.trans hu, simple_of_convex he hb hconv hc⟩
  obtain ⟨I, hi, _, hc, hv, hs⟩ := basic_of_nonzero ht ho hm
  have he : IsEmbedding (line x) :=
    IsEmbedding.of_leftInverse (fun _ ↦ rfl) continuous_height (continuous_line x)
  have := (he.homeomorphImage I).contractibleSpace_iff.mp (hc.contractibleSpace ⟨t, hi⟩)
  exact ⟨_, hv.mem_nhds (mem_image_of_mem _ hi), hv, hs.trans hu, inferInstance⟩

variable [T1Space X]

/-- An injective path between attachment points stays on the zero section. -/
theorem stays {a b : X} {f : unitInterval → AttachedLines X}
    (hf : Continuous f) (hi : Function.Injective f)
    (ha : f 0 = zeroSection a) (hb : f 1 = zeroSection b) (t : unitInterval) :
    zeroSection (f t).base = f t := by
  obtain ⟨u, hu, eu⟩ := root_mem (isPreconnected_Iic.image f hf.continuousOn)
    ⟨0, unitInterval.nonneg', ha⟩ (show f t ∈ f '' Iic t from mem_image_of_mem _ le_rfl)
  obtain ⟨v, hv, ev⟩ := root_mem (isPreconnected_Ici.image f hf.continuousOn)
    ⟨1, unitInterval.le_one', hb⟩ (show f t ∈ f '' Ici t from mem_image_of_mem _ le_rfl)
  have he := hi (eu.trans ev.symm)
  have h : u = t := le_antisymm hu (he.symm ▸ hv)
  exact eu.symm.trans (congrArg f h)

private theorem project {V : Set (AttachedLines X)} {a b : zeroSection ⁻¹' V}
    (p : Path (⟨zeroSection a.val, a.property⟩ : V) ⟨zeroSection b.val, b.property⟩)
    (hi : Function.Injective p) :
    ∃ q : Path a b, ∀ t, zeroSection (q t).val = (p t).val := by
  have h := stays (continuous_subtypeVal.comp p.continuous) (Subtype.val_injective.comp hi)
    (congrArg Subtype.val p.source) (congrArg Subtype.val p.target)
  have hm (t : unitInterval) : (p t).val.base ∈ zeroSection ⁻¹' V := by
    change zeroSection (p t).val.base ∈ V
    rw [show zeroSection (p t).val.base = (p t).val from h t]
    exact (p t).property
  refine ⟨{ toFun := fun t ↦ ⟨_, hm t⟩
            continuous_toFun := (continuous_base.comp
              (continuous_subtypeVal.comp p.continuous)).subtype_mk _
            source' := Subtype.ext (congrArg (base ∘ Subtype.val) p.source)
            target' := Subtype.ext (congrArg (base ∘ Subtype.val) p.target) }, h⟩

/-- Local injective path connectedness passes to the zero section over a T₁ base. -/
theorem reflect_localInjective (h : LocallyInjectivelyPathConnectedSpace (AttachedLines X)) :
    LocallyInjectivelyPathConnectedSpace X := by
  constructor
  intro x U hu hx
  obtain ⟨V, hv, hm, hs, hc⟩ := h.exists_open (zeroSection x) _
    (hu.preimage continuous_base) hx
  refine ⟨zeroSection ⁻¹' V, hv.preimage continuous_zeroSection, hm, fun _ h ↦ hs h, ⟨?_⟩⟩
  intro a b hab
  obtain ⟨p, hp⟩ := hc.exists_injective_path ⟨zeroSection a.val, a.property⟩
    ⟨zeroSection b.val, b.property⟩
    (fun he ↦ hab (Subtype.ext (congrArg (base ∘ Subtype.val) he)))
  obtain ⟨q, hq⟩ := project (a := a) (b := b) p hp
  refine ⟨q, fun s t he ↦ hp (Subtype.ext ?_)⟩
  rw [← hq, ← hq, he]

/-- Local arc connectedness passes to the zero section over a T₁ base. -/
theorem reflect_localArc (h : LocallyArcConnectedSpace (AttachedLines X)) :
    LocallyArcConnectedSpace X := by
  constructor
  intro x U hu hx
  obtain ⟨V, hv, hm, hs, hc⟩ := h.exists_open (zeroSection x) _
    (hu.preimage continuous_base) hx
  refine ⟨zeroSection ⁻¹' V, hv.preimage continuous_zeroSection, hm, fun _ h ↦ hs h, ⟨?_⟩⟩
  intro a b hab
  obtain ⟨p, hp⟩ := hc.exists_arc ⟨zeroSection a.val, a.property⟩
    ⟨zeroSection b.val, b.property⟩
    (fun he ↦ hab (Subtype.ext (congrArg (base ∘ Subtype.val) he)))
  obtain ⟨q, hq⟩ := project (a := a) (b := b) p hp.injective
  refine ⟨q, IsEmbedding.of_comp q.continuous
    (continuous_zeroSection.comp continuous_subtypeVal) ?_⟩
  rw [show (zeroSection ∘ Subtype.val) ∘ q = Subtype.val ∘ p from funext hq]
  exact IsEmbedding.subtypeVal.comp hp

end TopologyByExample.AttachedLines
