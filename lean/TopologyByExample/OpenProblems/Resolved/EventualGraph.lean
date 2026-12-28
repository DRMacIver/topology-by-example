/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
import Mathlib.Topology.Separation.GDelta

/-!
# A Moscow group projecting onto a prescribed group

Suppose Q admits an abstract homomorphism χ with countable fibres into
a compact first-countable group K. Consider the subgroup of Q × K^ℕ
consisting of pairs (x,f) for which f is eventually equal to χ(x).
No continuity of χ is needed.

The first projection is open because fixing the tail of f leaves any
finite set of coordinates free. Its kernel is a dense subgroup of the
compact group of sequences. The second projection has countable fibres,
so every point of the graph is a Gδ.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.EventualGraph

variable {Q K : Type} [Group Q] [Group K] (χ : Q →* K)

/-- Pairs (x,f) for which f is eventually equal to χ(x). -/
def graph : Subgroup (Q × (ℕ → K)) where
  carrier := {p | ∀ᶠ n in atTop, p.2 n = χ p.1}
  one_mem' := Eventually.of_forall fun _ ↦ (map_one χ).symm
  mul_mem' := by
    intro p q hp hq
    change ∀ᶠ n in atTop, p.2 n * q.2 n = χ (p.1 * q.1)
    filter_upwards [hp, hq] with n hn hn'
    rw [hn, hn', map_mul]
  inv_mem' := by
    intro p hp
    change ∀ᶠ n in atTop, (p.2 n)⁻¹ = χ (p.1⁻¹)
    filter_upwards [hp] with n hn
    rw [hn, map_inv]

/-- The projection onto Q. -/
def proj : graph χ →* Q := (MonoidHom.fst Q (ℕ → K)).comp (graph χ).subtype

variable [TopologicalSpace Q] [TopologicalSpace K]

omit [Group K] in
/-- A sequence in K can be approximated with any prescribed eventual value. -/
theorem tail {f : ℕ → K} {W : Set (ℕ → K)} (hw : W ∈ 𝓝 f) (k : K) :
    ∃ g ∈ W, ∀ᶠ n in atTop, g n = k := by
  let u (m n : ℕ) := if n < m then f n else k
  have h : Tendsto u atTop (𝓝 f) := by
    refine tendsto_pi_nhds.mpr fun n ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop n] with m hm
    simp [u, hm]
  obtain ⟨m, hm⟩ := (h.eventually_mem hw).exists
  refine ⟨u m, hm, ?_⟩
  filter_upwards [eventually_ge_atTop m] with n hn
  simp [u, not_lt.mpr hn]

/-- The graph has its original group Q as a quotient. -/
theorem quotient : IsQuotientMap (proj χ) := by
  have hc : Continuous (proj χ) := continuous_fst.comp continuous_subtypeVal
  have hs : Function.Surjective (proj χ) := fun x ↦
    ⟨⟨(x, fun _ ↦ χ x), Eventually.of_forall fun _ ↦ rfl⟩, rfl⟩
  have ho : IsOpenMap (proj χ) := by
    intro S hS
    apply isOpen_iff_mem_nhds.mpr
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨U, hu, rfl⟩ := IsEmbedding.subtypeVal.isOpen_iff.mp hS
    obtain ⟨V, hv, W, hw, h⟩ := mem_nhds_prod_iff.mp (hu.mem_nhds (x := p.val) hp)
    refine mem_of_superset hv fun x hx ↦ ?_
    obtain ⟨g, hg, hg'⟩ := tail hw (χ x)
    exact ⟨⟨(x, g), hg'⟩, h (show (x, g) ∈ V ×ˢ W from ⟨hx, hg⟩), rfl⟩
  exact ho.isQuotientMap hc hs

theorem moscow [T1Space Q] [T1Space K] [FirstCountableTopology K]
    (hχ : ∀ k, {x | χ x = k}.Countable) : IsMoscowSpace (graph χ) := by
  let f : graph χ → (ℕ → K) := fun p ↦ p.val.2
  have hf : Continuous f := continuous_snd.comp continuous_subtypeVal
  intro U _ p hp
  let S := f ⁻¹' {f p}
  have hc : S.Countable := by
    have hi : InjOn (proj χ) S := by
      intro x hx y hy e
      exact Subtype.ext (Prod.ext e ((show f x = f p from hx).trans
        (show f y = f p from hy).symm))
    apply countable_of_injective_of_countable_image hi
    apply (hχ (χ p.val.1)).mono
    rintro _ ⟨x, hx, rfl⟩
    have he : f x = f p := hx
    obtain ⟨n, hn, hn'⟩ := (show (∀ᶠ n in atTop, f x n = χ x.val.1) from x.property).and
      (show (∀ᶠ n in atTop, f p n = χ p.val.1) from p.property) |>.exists
    exact hn.symm.trans ((congrFun he n).trans hn')
  have hs : IsGδ S := (IsGδ.singleton _).preimage hf
  have hs' : (S \ {p}).Countable := hc.mono sdiff_subset
  refine ⟨S ∩ (S \ {p})ᶜ, hs.inter hs'.isGδ_compl,
    ⟨rfl, fun h ↦ h.2 rfl⟩, ?_⟩
  intro x hx
  have e : x = p := by_contra fun h ↦ hx.2 ⟨hx.1, h⟩
  exact e.symm ▸ hp

variable [IsTopologicalGroup Q] [IsTopologicalGroup K]

/-- The kernel is precompact by the compactness of K^ℕ. -/
theorem precompact [CompactSpace K] : IsPrecompactGroup (proj χ).ker := by
  let H := (proj χ).ker
  let f : H → (ℕ → K) := fun p ↦ p.val.val.2
  have h1 (p : H) : p.val.val.1 = 1 := p.property
  have hd (k : ℕ → K) {W : Set (ℕ → K)} (hw : W ∈ 𝓝 k) : ∃ p : H, f p ∈ W := by
    obtain ⟨g, hg, hg'⟩ := tail hw (χ 1)
    exact ⟨⟨⟨(1, g), hg'⟩, rfl⟩, hg⟩
  refine ⟨inferInstance, fun U hu hU ↦ ?_⟩
  let j : H → Q × (ℕ → K) := fun p ↦ p.val.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  obtain ⟨W, hw, he⟩ := hj.isOpen_iff.mp hu
  have hW : ((1 : Q), (1 : ℕ → K)) ∈ W := by
    rw [← he] at hU
    exact hU
  let V := (fun y : ℕ → K ↦ ((1 : Q), y)) ⁻¹' W
  have hv : IsOpen V := hw.preimage (continuous_const.prodMk continuous_id)
  let D (p : H) := {k : ℕ → K | (f p)⁻¹ * k ∈ V}
  have ho (p : H) : IsOpen (D p) := hv.preimage (continuous_const_mul _)
  have hcov : (univ : Set (ℕ → K)) ⊆ ⋃ p, D p := by
    intro k _
    have h : {y : ℕ → K | y⁻¹ * k ∈ V} ∈ 𝓝 k :=
      (hv.preimage (continuous_inv.mul continuous_const)).mem_nhds
        (by simpa using (show (1 : ℕ → K) ∈ V from hW))
    exact mem_iUnion.mpr (hd k h)
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover D ho hcov
  refine ⟨F, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (hF (mem_univ (f x)))
  refine mem_iUnion₂.mpr ⟨p, hp, p⁻¹ * x, ?_, mul_inv_cancel_left _ _⟩
  rw [← he]
  change ((p.val.val.1)⁻¹ * x.val.val.1, (f p)⁻¹ * f x) ∈ W
  rw [h1, h1, inv_one, one_mul]
  exact hx

/-- The eventual graph realizes Q as the quotient in Problem 6.8.4. -/
theorem quotient_moscow [T2Space Q] [T2Space K] [FirstCountableTopology K] [CompactSpace K]
    (hχ : ∀ k, {x | χ x = k}.Countable)
    (h : ArhangelskiiTkachenkoGroups2.MoscowGroupQuotientByClosedPrecompactSubgroupMoscow) :
    IsMoscowSpace Q := by
  apply h (graph χ) (proj χ).ker inferInstance inferInstance (moscow χ hχ)
    (isClosed_singleton.preimage (quotient χ).continuous) (precompact χ)
    Q (proj χ) (quotient χ)
  intro x y
  rw [MonoidHom.mem_ker, map_mul, map_inv, inv_mul_eq_one]

end TopologyByExample.OpenProblems.Resolved.EventualGraph
