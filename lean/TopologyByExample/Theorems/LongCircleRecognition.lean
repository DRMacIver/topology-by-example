/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Theorems.WeakSphere
public import TopologyByExample.Theorems.FixedMore
public import TopologyByExample.Theorems.CWComplexProperties
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Sequential lifting on the long circle

The continuous bijection from the long ray to the long circle has a sequentially
continuous inverse. This transports sphere maps, fixed points and homotopies with
first-countable domain. The inclusion of any neighbourhood of infinity detects
the noncontractibility of the long ray.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace ContinuousMap
open scoped OnePoint unitInterval

namespace TopologyByExample.LongCircle

local notation "M" => OnePoint OpenLongRay

/-- Send the point at infinity to the least point of the long ray. -/
private def unwrap (x : M) : LongRay := (surjective_ofLongRay x).choose

/-- The lift is a right inverse. -/
private theorem wrap_unwrap (x : M) : ofLongRay (unwrap x) = x :=
  (surjective_ofLongRay x).choose_spec

/-- The lift is also a left inverse. -/
private theorem unwrap_wrap (x : LongRay) : unwrap (ofLongRay x) = x := by
  rcases eq_bot_or_bot_lt x with rfl | hx
  · rw [ofLongRay_bot]
    exact (ofLongRay_eq_infty_iff _).mp (wrap_unwrap ∞)
  let a : OpenLongRay := ⟨x, hx⟩
  change unwrap (ofLongRay a.val) = a.val
  rw [ofLongRay_coe]
  exact (ofLongRay_eq_coe_iff _ a).mp (wrap_unwrap a)

/-- A sequence and its limit lift into a single compact initial interval. -/
private theorem unwrap_seq : SeqContinuous unwrap := by
  intro x p hx
  obtain ⟨b, hb⟩ := LongRay.bddAbove_of_countable
    ((countable_range (unwrap ∘ x)).insert (unwrap p))
  let s := Icc (⊥ : LongRay) b
  let u (n : ℕ) : s := ⟨unwrap (x n), bot_le, hb (Or.inr (mem_range_self n))⟩
  let a : s := ⟨unwrap p, bot_le, hb (Or.inl rfl)⟩
  let q : s → M := ofLongRay ∘ Subtype.val
  have hi : IsClosedEmbedding q :=
    (continuous_ofLongRay.comp continuous_subtypeVal).isClosedEmbedding
      ((Function.LeftInverse.injective unwrap_wrap).comp Subtype.val_injective)
  have hu : Filter.Tendsto u Filter.atTop (𝓝 a) := by
    apply hi.isEmbedding.tendsto_nhds_iff.mpr
    have he : q ∘ u = x := funext fun n ↦ wrap_unwrap (x n)
    rw [he, show q a = p from wrap_unwrap p]
    exact hx
  exact (continuous_subtypeVal.tendsto a).comp hu

/-- Maps with sequential source lift continuously to the long ray. -/
private theorem lift_continuous {X : Type*} [TopologicalSpace X] [SequentialSpace X]
    {f : X → M} (hf : Continuous f) : Continuous (unwrap ∘ f) :=
  SeqContinuous.continuous fun _ _ hx ↦ unwrap_seq (hf.seqContinuous hx)

/-- Sphere maps lift continuously and are nullhomotopic in the long ray. -/
theorem weakContractible : LocalHomotopy.WeakContractible M := by
  refine ⟨inferInstance, fun n f ↦ ?_⟩
  obtain ⟨a, ha⟩ := LocalHomotopy.longRay_weak.2 n ⟨_, lift_continuous f.continuous⟩
  let q : C(LongRay, M) := ⟨ofLongRay, continuous_ofLongRay⟩
  have hh := (Homotopic.refl q).comp ha
  have he : q.comp ⟨_, lift_continuous f.continuous⟩ = f :=
    ContinuousMap.ext fun x ↦ wrap_unwrap (f x)
  rw [he] at hh
  exact ⟨q a, hh⟩

/-- Lift a self-map to the long ray and project its fixed point back. -/
theorem fixedPointProperty : FixedPointProperty M := by
  constructor
  intro f hf
  obtain ⟨x, hx⟩ := LongRay.fixedPointProperty.out _
    (lift_continuous (hf.comp continuous_ofLongRay))
  exact ⟨ofLongRay x, (wrap_unwrap _).symm.trans (congrArg ofLongRay hx)⟩

/-- The continuous bijection from the long ray. -/
private def wrap : C(LongRay, M) := ⟨ofLongRay, continuous_ofLongRay⟩

/-- A nullhomotopy would contract the long ray, by lifting the entire homotopy. -/
private theorem essential : ¬wrap.Nullhomotopic := by
  rintro ⟨p, ⟨F⟩⟩
  apply HomotopyMore.longRay
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨unwrap p, ⟨{
    toContinuousMap := ⟨_, lift_continuous F.continuous⟩
    map_zero_left := fun x ↦ (congrArg unwrap (F.map_zero_left x)).trans (unwrap_wrap x)
    map_one_left := fun x ↦ congrArg unwrap (F.map_one_left x)
  }⟩⟩

/-- Every neighbourhood of infinity contains the image of a map homotopic to the
continuous bijection from the long ray. -/
private theorem tail {U : Set M} (hu : U ∈ 𝓝 ∞) :
    ∃ f : C(LongRay, U), wrap.Homotopic
      ((⟨Subtype.val, continuous_subtypeVal⟩ : C(U, M)).comp f) := by
  obtain ⟨ab, -, h⟩ := hasBasis_nhds_infty.mem_iff.mp hu
  obtain ⟨a, ha⟩ := exists_gt ab.2
  have hs (x : LongRay) : wrap (max a.val x) ∈ U := by
    let y : OpenLongRay := ⟨max a.val x,
      (show (⊥ : LongRay) < a.val from a.property).trans_le (le_max_left _ _)⟩
    have hy : ab.2 < y := ha.trans_le (show a ≤ y from le_max_left a.val x)
    change ofLongRay y.val ∈ U
    rw [ofLongRay_coe]
    exact h (Or.inl ⟨y, fun hy' ↦ hy.not_ge hy'.2, rfl⟩)
  let p := (PathPreconnectedSpace.joined (⊥ : LongRay) a.val).somePath
  refine ⟨⟨fun x ↦ ⟨_, hs x⟩,
    (wrap.continuous.comp (continuous_const.max continuous_id)).subtype_mk _⟩, ⟨{
    toFun := fun z ↦ wrap (max (p z.1) z.2)
    continuous_toFun := wrap.continuous.comp ((p.continuous.comp continuous_fst).max continuous_snd)
    map_zero_left := ?_
    map_one_left := ?_
  }⟩⟩
  · intro x
    change wrap (max (p 0) x) = wrap x
    rw [p.source, max_eq_right bot_le]
  · intro x
    change wrap (max (p 1) x) = wrap (max a.val x)
    rw [p.target]

/-- No neighbourhood of infinity has a nullhomotopic inclusion. -/
private theorem not_null {U : Set M} (hu : U ∈ 𝓝 ∞) :
    ¬(⟨Subtype.val, continuous_subtypeVal⟩ : C(U, M)).Nullhomotopic := by
  intro h
  obtain ⟨f, hf⟩ := tail hu
  obtain ⟨p, hp⟩ := h.comp_left f
  exact essential ⟨p, hf.trans hp⟩

/-- The long circle is not semilocally contractible. -/
theorem not_semiContractible : ¬ LocalHomotopy.SemiContractible M := by
  intro h
  obtain ⟨_, hu, hn⟩ := h ∞
  exact not_null hu hn

/-- An upper bound for the lifted image gives a nullhomotopy inside an arc. -/
private theorem short (g : C(LongRay, M)) (b : OpenLongRay)
    (hb : ∀ x, g x ∈ ((↑) : OpenLongRay → M) '' Iio b) : g.Nullhomotopic := by
  let K := Icc (⊥ : LongRay) b.val
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc b.property
  have : ContractibleSpace K :=
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)
  have hk (x : LongRay) : unwrap (g x) ∈ K := by
    obtain ⟨y, hy, he⟩ := hb x
    refine ⟨bot_le, ?_⟩
    rw [← he, ← ofLongRay_coe y, unwrap_wrap]
    exact (show y < b from hy).le
  let v : C(LongRay, K) :=
    ⟨fun x ↦ ⟨_, hk x⟩, (lift_continuous g.continuous).subtype_mk _⟩
  let w : C(K, M) := ⟨_, continuous_ofLongRay.comp continuous_subtypeVal⟩
  have hw := ((id_nullhomotopic K).comp_left v).comp_right w
  rwa [show w.comp ((ContinuousMap.id K).comp v) = g from
    ContinuousMap.ext fun x ↦ wrap_unwrap (g x)] at hw

/-- A self-map homotopic to the identity cannot send infinity into the open long ray. -/
private theorem fixes_infty {f : C(M, M)} (hf : f.Homotopic (ContinuousMap.id M)) :
    f ∞ = ∞ := by
  generalize he : f ∞ = p
  induction p using OnePoint.rec with
  | infty => rfl
  | coe p =>
    exfalso
    obtain ⟨b, hb⟩ := exists_gt p
    let U := f ⁻¹' (((↑) : OpenLongRay → M) '' Iio b)
    have hu : U ∈ 𝓝 ∞ :=
      ((OnePoint.isOpen_image_coe.mpr isOpen_Iio).preimage f.continuous).mem_nhds ⟨p, hb, he.symm⟩
    obtain ⟨g, hg⟩ := tail hu
    let v : C(LongRay, M) := (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, M)).comp g
    obtain ⟨q, hq⟩ := short (f.comp v) b (fun x ↦ (g x).property)
    exact essential ⟨q, (hg.trans (hf.symm.comp (.refl v))).trans hq⟩

/-- Two constant maps into the long circle are homotopic. -/
private theorem constants (x y : M) :
    (ContinuousMap.const M x).Homotopic (ContinuousMap.const M y) := by
  let p := (pathPreconnectedSpace.joined x y).somePath
  exact ⟨{
    toFun z := p z.1
    continuous_toFun := p.continuous.comp continuous_fst
    map_zero_left := fun _ ↦ p.source
    map_one_left := fun _ ↦ p.target
  }⟩

/-- Every translation in an H-space structure would have to fix infinity. -/
theorem not_hspace : ¬ AdmitsHSpaceStructure M := by
  rintro ⟨⟨H⟩⟩
  let i := ContinuousMap.id M
  have left (a : M) : (H.hmul.comp ((ContinuousMap.const M a).prodMk i)).Homotopic i :=
    ((Homotopic.refl H.hmul).comp ((constants a H.e).prodMk (.refl i))).trans
      ⟨H.eHmul.toHomotopy⟩
  have right : (H.hmul.comp (i.prodMk (ContinuousMap.const M ∞))).Homotopic i :=
    ((Homotopic.refl H.hmul).comp ((Homotopic.refl i).prodMk (constants ∞ H.e))).trans
      ⟨H.hmulE.toHomotopy⟩
  have he : H.hmul.comp (i.prodMk (ContinuousMap.const M ∞)) = ContinuousMap.const M ∞ :=
    ContinuousMap.ext fun x ↦ fixes_infty (left x)
  rw [he] at right
  exact essential ((show i.Nullhomotopic from ⟨∞, right.symm⟩).comp_left wrap)

end TopologyByExample.LongCircle
