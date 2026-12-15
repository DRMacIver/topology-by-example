/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.UniformSpace.Completion
import Mathlib.Tactic.Group
import Mathlib.Algebra.Group.MinimalAxioms
import Mathlib.Topology.MetricSpace.Completion
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Positivity

/-!
# Two-sided group completion

The two-sided uniformity makes the upper completion into a topological
group. For the required universal property we include a proof that a
two-sided Cauchy filter on a Polish group converges. In a compatible
complete metric, Baire's theorem supplies a right translate of the
filter that is Cauchy for this metric. To see density, use the left
Cauchy condition to put a common point into all left translates of an
open set by a filter member, then use the right Cauchy condition to
confine the translates of a smaller open set to an arbitrarily small
metric ball.

This is part of the proof of Ding's theorem (TBE-OP-0117), following
the countable-group approach in Pestov and Uspenskij, *Projectively
universal countable metrizable groups*, arXiv:1409.4108v2, §§2–3,
with a direct proof of the completion and open mapping steps.

The proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Filter Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.Projective
noncomputable section

variable {G H I : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- The Raikov uniformity on a topological group. -/
public abbrev both (G : Type) [Group G] [t : TopologicalSpace G] [IsTopologicalGroup G] :
    UniformSpace G :=
  (IsTopologicalGroup.rightUniformSpace G ⊓ IsTopologicalGroup.leftUniformSpace G).replaceTopology
    (by rw [UniformSpace.toTopologicalSpace_inf]; exact (inf_idem t).symm)

/-- The right-hand half of the Cauchy condition. -/
@[expose] public def RightC (f : I → G) (l : Filter I) :=
  ∀ U ∈ 𝓝 (1 : G), ∃ s ∈ l, ∀ x ∈ s, ∀ y ∈ s, f x * (f y)⁻¹ ∈ U

omit [IsTopologicalGroup G] in
private theorem square_iff {f : I → G} {l : Filter I} :
    RightC f l ↔ Tendsto (fun p : I × I => f p.2 * (f p.1)⁻¹) (l ×ˢ l) (𝓝 1) := by
  rw [tendsto_def]
  constructor
  · intro h U hu
    obtain ⟨s, hs, hsub⟩ := h U hu
    exact mem_prod_iff.mpr ⟨s, hs, s, hs, fun p hp => hsub _ hp.2 _ hp.1⟩
  intro h U hu
  obtain ⟨a, ha, b, hb, hsub⟩ := mem_prod_iff.mp (h U hu)
  exact ⟨a ∩ b, inter_mem ha hb, fun x hx y hy => hsub (a := (y, x)) ⟨hy.1, hx.2⟩⟩

/-- The two-sided Cauchy condition for the image of a proper filter. -/
public theorem both_iff {f : I → G} {l : Filter I} [l.NeBot] :
    Cauchy (uniformSpace := both G) (map f l) ↔ RightC f l ∧ RightC (fun i => (f i)⁻¹) l := by
  let := both G
  rw [cauchy_map_iff']
  change map _ _ ≤ (comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
    (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G))) ↔ _
  simp only [le_inf_iff, ← map_le_iff_le_comap, map_map, Function.comp_def]
  rw [square_iff, square_iff]
  simp only [inv_inv]
  refine and_congr Iff.rfl ?_
  constructor <;> intro h <;> exact Tendsto.comp h tendsto_prod_swap

private theorem RightC.mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : RightC f l) (hg : RightC g l) : RightC (fun i => f i * g i) l := by
  intro U hu
  obtain ⟨V, hv, hvU⟩ := exists_nhds_one_split hu
  obtain ⟨W, hw, hwV⟩ := exists_nhds_one_split hv
  obtain ⟨s, hs, hf'⟩ := hf W hw
  obtain ⟨i, hi⟩ := Filter.nonempty_of_mem hs
  have hconj : Tendsto (fun z => f i * z * (f i)⁻¹) (𝓝 (1 : G)) (𝓝 1) := by
    have ht : Continuous (fun z : G => f i * z * (f i)⁻¹) := by fun_prop
    simpa using (ht.tendsto (1 : G))
  obtain ⟨t, ht, hg'⟩ := hg _ (hconj hw)
  refine ⟨s ∩ t, inter_mem hs ht, ?_⟩
  intro x hx y hy
  have h := hvU _ (hwV _ (hf' _ hx.1 _ hi) _ (show f i * (g x * (g y)⁻¹) * (f i)⁻¹ ∈ W from
    hg' _ hx.2 _ hy.2)) _ (hwV _ (hf' _ hi _ hy.1) _ (mem_of_mem_nhds hw))
  convert h using 1
  group

private theorem both_mul {f g : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l))
    (hg : Cauchy (uniformSpace := both G) (map g l)) :
    Cauchy (uniformSpace := both G) (map (fun i => f i * g i) l) := by
  rw [both_iff] at hf hg ⊢
  exact ⟨hf.1.mul hg.1, by simpa only [mul_inv_rev] using hg.2.mul hf.2⟩

private theorem both_inv {f : I → G} {l : Filter I} [l.NeBot]
    (hf : Cauchy (uniformSpace := both G) (map f l)) :
    Cauchy (uniformSpace := both G) (map (fun i => (f i)⁻¹) l) := by
  rw [both_iff] at hf ⊢
  exact ⟨hf.2, by simpa using hf.1⟩

open UniformSpace (Completion)
section Completeness

private theorem raikov_polish [PolishSpace G] {f : I → G} {l : Filter I} [l.NeBot]
    (hr : RightC f l) (hl : RightC (fun i => (f i)⁻¹) l) :
    ∃ x : G, Tendsto f l (𝓝 x) := by
  let := upgradeIsCompletelyMetrizable G
  let A (ε : ℝ) := {x : G | ∃ s ∈ l, ∃ y : G, ∀ i ∈ s, dist (f i * x) y < ε}
  have hd (ε : ℝ) (hε : 0 < ε) : Dense (interior (A ε)) := by
    rw [dense_iff_inter_open]
    intro V hv hne
    obtain ⟨v, hv'⟩ := hne
    have hv₁ : {z : G | z * v ∈ V} ∈ 𝓝 (1 : G) :=
      (continuous_id.mul continuous_const).continuousAt.preimage_mem_nhds
        (hv.mem_nhds (by simpa))
    obtain ⟨s, hs, hs'⟩ := hl _ hv₁
    obtain ⟨j, hj⟩ := Filter.nonempty_of_mem hs
    let y := f j * v
    have h₀ : (fun p : G × G => p.1 * p.2) ⁻¹' Metric.ball y ε ∈ 𝓝 ((1 : G), y) :=
      continuous_mul.continuousAt.preimage_mem_nhds (by simpa using Metric.ball_mem_nhds y hε)
    rw [nhds_prod_eq] at h₀
    obtain ⟨U, hU, W, hW, hsw⟩ := mem_prod_iff.mp h₀
    obtain ⟨t, ht, ht'⟩ := hr _ hU
    obtain ⟨k, hk, hk'⟩ := Filter.nonempty_of_mem (inter_mem hs ht)
    refine ⟨(f k)⁻¹ * y, ?_, mem_interior_iff_mem_nhds.mpr ?_⟩
    · have hx := hs' k hk j hj
      simpa only [mem_ofPred_eq, inv_inv, mul_assoc, y] using hx
    have hw : (fun z => f k * z) ⁻¹' W ∈ 𝓝 ((f k)⁻¹ * y) :=
      (continuous_const.mul continuous_id).continuousAt.preimage_mem_nhds (by simpa)
    apply Filter.mem_of_superset hw
    intro z hz
    refine ⟨t, ht, y, ?_⟩
    intro i hi
    have hmem : (f i * (f k)⁻¹) * (f k * z) ∈ Metric.ball y ε :=
      hsw (a := (f i * (f k)⁻¹, f k*z)) ⟨ht' _ hi _ hk', hz⟩
    simpa [mul_assoc] using hmem
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen_nat (fun n =>
    isOpen_interior (s := A (1 / ((n : ℝ)+1)))) (fun n => hd _ (by positivity))).nonempty
  have hc : Cauchy (l.map fun i => f i * x) := by
    rw [Metric.cauchy_iff]
    refine ⟨inferInstance, ?_⟩
    intro ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    obtain ⟨s, hs, y, hy⟩ := interior_subset (mem_iInter.mp hx n)
    refine ⟨Metric.ball y (ε/2), mem_map.mpr (Filter.mem_of_superset hs
      fun i hi => Metric.mem_ball.mpr ((hy i hi).trans hn)), ?_⟩
    intro u hu v hv
    exact (dist_triangle_right _ _ y).trans_lt ((add_lt_add hu hv).trans_eq (add_halves _))
  obtain ⟨z, hz⟩ := CompleteSpace.complete hc
  have hlim : Tendsto (fun i => f i*x) l (𝓝 z) := hz
  exact ⟨z*x⁻¹, by simpa using hlim.mul_const x⁻¹⟩

end Completeness

attribute [local instance] both

private theorem contMul :
    ∃ m : Completion G × Completion G → Completion G, Continuous m ∧
      ∀ x y : G, m (x, y) = ↑(x*y) := by
  let e : G → Completion G := (↑)
  have hd := (Completion.isDenseInducing_coe (α := G)).prodMap
    (Completion.isDenseInducing_coe (α := G))
  let f (p : G × G) := e (p.1 * p.2)
  refine ⟨hd.extend f, ?_, fun x y => hd.extend_eq ?_ (x, y)⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap (Prod.map e e) (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto (Prod.map e e) l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    rw [show f = e ∘ fun p : G × G => p.1 * p.2 from rfl,
      ← map_map, show e = _ from rfl, h.cauchy_map_iff]
    apply both_mul
    · rw [← h.cauchy_map_iff, map_map]
      exact (continuous_fst.continuousAt.tendsto.comp ht).cauchy_map
    rw [← h.cauchy_map_iff, map_map]
    exact (continuous_snd.continuousAt.tendsto.comp ht).cauchy_map
  exact (Completion.continuous_coe G).comp continuous_mul

private theorem contInv :
    ∃ inv : Completion G → Completion G, Continuous inv ∧
      ∀ x : G, inv x = ↑(x⁻¹) := by
  let e : G → Completion G := (↑)
  have hd := Completion.isDenseInducing_coe (α := G)
  let f (x : G) := e x⁻¹
  refine ⟨hd.extend f, ?_, fun x => hd.extend_eq ?_ x⟩
  · apply hd.continuous_extend_of_cauchy
    intro p
    let l := comap e (𝓝 p)
    have : l.NeBot := hd.comap_nhds_neBot p
    have ht : Tendsto e l (𝓝 p) := tendsto_comap
    have h := Completion.isUniformInducing_coe G
    have hc : Cauchy (l.map (id : G → G)) := by
      rw [map_id, ← h.cauchy_map_iff]
      exact ht.cauchy_map
    have hx := h.cauchy_map_iff.mpr (both_inv hc)
    rw [map_map] at hx
    exact hx
  exact (Completion.continuous_coe G).comp continuous_inv

private theorem group_structure :
    ∃ (_ : Group (Completion G)), IsTopologicalGroup (Completion G) ∧
      ∀ x y : G, (↑(x*y) : Completion G) = ↑x * ↑y := by
  obtain ⟨m, hm, h₁⟩ := contMul (G := G)
  obtain ⟨i, hi, h₂⟩ := contInv (G := G)
  let : Mul (Completion G) := ⟨fun x y => m (x, y)⟩
  let : Inv (Completion G) := ⟨i⟩
  let : One (Completion G) := ⟨↑(1 : G)⟩
  have hmul : ContinuousMul (Completion G) := ⟨hm⟩
  have hinv : ContinuousInv (Completion G) := ⟨hi⟩
  have h₃ (x y z : Completion G) : x*y*z = x*(y*z) := by
    refine Completion.induction_on₃ x y z (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b c
    change m (m (a, b), c) = m (a, m (b, c))
    rw [h₁, h₁, h₁, h₁, mul_assoc]
  have h₄ (x : Completion G) : 1*x = x := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_id) ?_
    intro a
    change m (↑(1 : G), a) = ↑a
    rw [h₁, one_mul]
  have h₅ (x : Completion G) : x⁻¹*x = 1 := by
    refine Completion.induction_on x (isClosed_eq (by fun_prop) continuous_const) ?_
    intro a
    change m (i a, a) = ↑(1 : G)
    rw [h₂, h₁, inv_mul_cancel]
  let : Group (Completion G) := Group.ofLeftAxioms h₃ h₄ h₅
  exact ⟨inferInstance, ⟨⟩, fun x y => (h₁ x y).symm⟩

/-- Every countable group with a countable identity basis has a Polish group
completion in which homomorphisms into Polish groups extend continuously. -/
public theorem completion (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [Countable G] [(𝓝 (1 : G)).IsCountablyGenerated] :
    ∃ (K : Type) (_ : Group K) (_ : TopologicalSpace K) (j : G →* K),
      IsTopologicalGroup K ∧ T2Space K ∧ PolishSpace K ∧ IsDenseInducing j ∧
      ∀ (H : Type) [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
        [T2Space H] [PolishSpace H] (φ : G →* H), Continuous φ →
        ∃ ψ : K →* H, Continuous ψ ∧ ∀ g, ψ (j g) = φ g := by
  classical
  have hu : (uniformity G).IsCountablyGenerated := by
    change ((comap (fun p : G × G => p.2 * p.1⁻¹) (𝓝 (1 : G))) ⊓
      (comap (fun p : G × G => p.1⁻¹ * p.2) (𝓝 (1 : G)))).IsCountablyGenerated
    infer_instance
  let := UniformSpace.pseudoMetricSpace G
  obtain ⟨grp, top, hg⟩ := group_structure (G := G)
  let j : G →* Completion G := MonoidHom.mk' (fun g => ↑g) hg
  have hd : IsDenseInducing j := Completion.isDenseInducing_coe
  refine ⟨Completion G, grp, inferInstance, j, top, inferInstance, inferInstance, hd, ?_⟩
  intro H _ _ _ _ _ φ hφ
  have hc : Continuous (hd.extend φ) := by
    apply hd.continuous_extend
    intro x
    let l := comap j (𝓝 x)
    have : l.NeBot := hd.comap_nhds_neBot x
    have hj : Tendsto j l (𝓝 x) := tendsto_comap
    have hh : Cauchy (l.map (id : G → G)) := by
      rw [map_id]
      exact (Completion.isUniformInducing_coe G).cauchy_map_iff.mp hj.cauchy_map
    obtain ⟨hr, hl⟩ := both_iff.mp hh
    apply raikov_polish
    · intro U hU
      obtain ⟨s, hs, h⟩ := hr (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
      refine ⟨s, hs, fun a ha b hb => ?_⟩
      simpa using h a ha b hb
    intro U hU
    obtain ⟨s, hs, h⟩ := hl (φ ⁻¹' U) (hφ.continuousAt.preimage_mem_nhds (by simpa))
    refine ⟨s, hs, fun a ha b hb => ?_⟩
    simpa using h a ha b hb
  have hψ (x y : Completion G) : hd.extend φ (x*y) = hd.extend φ x * hd.extend φ y := by
    refine Completion.induction_on₂ x y (isClosed_eq (by fun_prop) (by fun_prop)) ?_
    intro a b
    change hd.extend φ (j a * j b) = hd.extend φ (j a) * hd.extend φ (j b)
    rw [← map_mul, hd.extend_eq hφ, hd.extend_eq hφ, hd.extend_eq hφ, map_mul]
  exact ⟨MonoidHom.mk' _ hψ, hc, hd.extend_eq hφ⟩

end
end TopologyByExample.OpenProblems.Solutions.Projective
