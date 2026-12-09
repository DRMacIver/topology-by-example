/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
import Mathlib.Topology.Metrizable.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic

/-!
# The Sorgenfrey line is an open quotient of a metrizable paratopological group

Use the additive group of finitely supported real sequences. Record the ordinary sum,
each coordinate as a discrete real, and the set of negative coordinates as one discrete
label. Together these records embed the space in a metrizable countable product. Locally
one can fix the coefficients on any prescribed finite support and the negative label.
Thus near a point the sum can only increase, and any sufficiently small positive increase
can be realized in a fresh coordinate. This answers Problems 3.3.2 and 3.3.3 in
Arhangel'skii and Tkachenko, *Topological Groups and Related Structures*, p. 161.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Function Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.SorgenfreyQuotient

noncomputable section

private abbrev G := ℕ →₀ ℝ
private abbrev D (α : Type) := WithDiscreteTopology α
private def disc {α : Type} (x : α) : D α := WithTopology.toTopology ⊥ x

private def total : G →+ ℝ := Finsupp.liftAddHom fun _ ↦ AddMonoidHom.id ℝ
private def negs (x : G) : Set ℕ := {i | x i < 0}
private def recs (x : G) : ℝ × (ℕ → D ℝ) × D (Set ℕ) :=
  (total x, (fun i ↦ disc (x i)), disc (negs x))

private instance space : TopologicalSpace G := induced recs inferInstance
private theorem emb : IsEmbedding recs := by
  apply IsEmbedding.induced
  intro x y e
  ext i
  exact congrArg (fun z ↦ WithTopology.ofTopology (z.2.1 i)) e

private instance met : MetrizableSpace G := emb.metrizableSpace

private theorem total_cont : Continuous (total : G → ℝ) := emb.continuous.fst

private theorem coord_event (x : G) (i : ℕ) : ∀ᶠ y in 𝓝 x, y i = x i := by
  have hc : Continuous fun y : G ↦ disc (y i) := (continuous_apply i).comp emb.continuous.snd.fst
  have he : ∀ᶠ y in 𝓝 x, disc (y i) = disc (x i) :=
    hc.continuousAt (isOpen_discrete _ |>.mem_nhds (mem_singleton (disc (x i))))
  exact he.mono fun _ h ↦ congrArg WithTopology.ofTopology h

private theorem neg_event (x : G) : ∀ᶠ y in 𝓝 x, negs y = negs x := by
  have hc : Continuous fun y : G ↦ disc (negs y) := emb.continuous.snd.snd
  have he : ∀ᶠ y in 𝓝 x, disc (negs y) = disc (negs x) :=
    hc.continuousAt (isOpen_discrete _ |>.mem_nhds (mem_singleton (disc (negs x))))
  exact he.mono fun _ h ↦ congrArg WithTopology.ofTopology h

private theorem agree_event (x : G) (s : Finset ℕ) :
    ∀ᶠ y in 𝓝 x, ∀ i ∈ s, y i = x i :=
  (eventually_all_finset s).mpr fun i _ ↦ coord_event x i

private theorem nonneg_off {x y : G} (h : negs y = negs x) {i : ℕ}
    (hi : i ∉ x.support) : 0 ≤ y i := by
  have e : x i = 0 := Finsupp.notMem_support_iff.mp hi
  by_contra! hn
  have hm : i ∈ negs y := hn
  rw [h] at hm
  change x i < 0 at hm
  linarith

private theorem add_cont : Continuous (fun p : G × G ↦ p.1 + p.2) := by
  apply continuous_iff_continuousAt.mpr
  rintro ⟨x,y⟩
  apply emb.tendsto_nhds_iff.mpr
  apply Filter.Tendsto.prodMk_nhds
  · change Tendsto (fun z : G × G ↦ total (z.1 + z.2)) _ (𝓝 (total (x+y)))
    simp only [map_add]
    exact (total_cont.continuousAt.comp continuousAt_fst).add
      (total_cont.continuousAt.comp continuousAt_snd)
  apply Filter.Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [continuousAt_fst (coord_event x i), continuousAt_snd (coord_event y i)]
      with z hx hy
    change disc (z.1 i + z.2 i) = disc (x i + y i)
    rw [hx, hy]
  · apply tendsto_nhds_of_eventually_eq
    let s := x.support ∪ y.support
    filter_upwards [continuousAt_fst (agree_event x s), continuousAt_snd (agree_event y s),
      continuousAt_fst (neg_event x), continuousAt_snd (neg_event y)] with z hx hy hnx hny
    congr 1
    ext i
    change z.1 i + z.2 i < 0 ↔ x i + y i < 0
    by_cases hi : i ∈ s
    · rw [hx i hi, hy i hi]
    · have ⟨h₁, h₂⟩ : i ∉ x.support ∧ i ∉ y.support := by simpa [s] using hi
      have hz₁ := nonneg_off hnx h₁
      have hz₂ := nonneg_off hny h₂
      rw [Finsupp.notMem_support_iff.mp h₁, Finsupp.notMem_support_iff.mp h₂]
      simp [not_lt.mpr (add_nonneg hz₁ hz₂)]

private def lower : G →+ ℝₗ := SorgenfreyLine.toReal.symm.toAddMonoidHom.comp total

private theorem local_lower (x : G) : ∀ᶠ y in 𝓝 x, total x ≤ total y := by
  filter_upwards [agree_event x x.support, neg_event x] with y hy hn
  have hpos (i) : 0 ≤ (y - x) i := by
    by_cases hi : i ∈ x.support
    · simp [hy i hi]
    · simpa [Finsupp.notMem_support_iff.mp hi] using nonneg_off hn hi
  have : 0 ≤ total (y-x) := Finset.sum_nonneg fun i _ ↦ hpos i
  simpa using this

private theorem continuous_lower : Continuous lower := by
  apply continuous_iff_continuousAt.mpr
  intro x
  apply (SorgenfreyLine.nhds_basis_Ico _).tendsto_right_iff.mpr
  intro b hb
  have hlt : total x < SorgenfreyLine.toReal b := hb
  filter_upwards [local_lower x, total_cont.continuousAt (Iio_mem_nhds hlt)] with y h₁ h₂
  exact ⟨h₁, h₂⟩

private def spike (z : ℕ × ℝₗ) : G := Finsupp.single z.1 (max 0 (SorgenfreyLine.toReal z.2))
private abbrev domain := (atTop : Filter ℕ) ×ˢ 𝓝 (0 : ℝₗ)

private theorem spike_total (z : ℕ × ℝₗ) : total (spike z) = max 0 (SorgenfreyLine.toReal z.2) :=
  Finsupp.liftAddHom_apply_single ..

private theorem spike_lim : Tendsto spike domain (𝓝 0) := by
  apply emb.tendsto_nhds_iff.mpr
  apply Filter.Tendsto.prodMk_nhds
  · change Tendsto (fun z ↦ total (spike z)) _ (𝓝 (total 0))
    simp only [spike_total, map_zero]
    have ht : Tendsto (fun z : ℕ × ℝₗ ↦ SorgenfreyLine.toReal z.2) domain (𝓝 0) :=
      SorgenfreyLine.continuous_toReal.continuousAt.tendsto.comp tendsto_snd
    simpa using (tendsto_const_nhds (x := (0 : ℝ))).max ht
  apply Filter.Tendsto.prodMk_nhds
  · apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [show ∀ᶠ z : ℕ × ℝₗ in domain, i < z.1 from tendsto_fst (eventually_gt_atTop i)]
      with z hz
    change disc (Finsupp.single z.1 _ i) = disc 0
    rw [Finsupp.single_eq_of_ne (Nat.ne_of_lt hz)]
  · apply tendsto_nhds_of_eventually_eq
    apply Eventually.of_forall
    intro z
    congr 1
    ext i
    by_cases hi : i = z.1
    · subst i
      simp [negs, spike, not_lt.mpr (le_max_left ..)]
    · simp [negs, spike, Finsupp.single_eq_of_ne hi]

private theorem open_lower : IsOpenMap lower := by
  intro U hU
  apply SorgenfreyLine.isOpen_iff.mpr
  rintro _ ⟨x,hx,rfl⟩
  have hc : Tendsto (fun z ↦ x + spike z) domain (𝓝 x) := by
    simpa [Function.comp_def] using (add_cont.continuousAt (x := (x, 0))).tendsto.comp
      (tendsto_const_nhds (x := x) |>.prodMk_nhds spike_lim)
  obtain ⟨A, hA, B, hB, hAB⟩ := Filter.mem_prod_iff.mp (hc (hU.mem_nhds hx))
  obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hA
  obtain ⟨b, hb, hbB⟩ := (SorgenfreyLine.nhds_basis_Ico 0).mem_iff.mp hB
  refine ⟨lower x + b, by simpa using hb, fun y hy ↦ ?_⟩
  have hd : y - lower x ∈ Ico 0 b := ⟨sub_nonneg.mpr hy.1, by linarith [hy.2]⟩
  refine ⟨x + spike (n, y - lower x), hAB ⟨hn, hbB hd⟩, ?_⟩
  rw [map_add]
  have hv : lower (spike (n, y - lower x)) = y - lower x := by
    apply SorgenfreyLine.toReal.injective
    change total (spike _) = _
    rw [spike_total, max_eq_right (show 0 ≤ SorgenfreyLine.toReal (y - lower x) from hd.1)]
  rw [hv]
  abel

private theorem onto_lower : Surjective lower := fun y ↦
  ⟨Finsupp.single 0 (SorgenfreyLine.toReal y), by
    apply SorgenfreyLine.toReal.injective
    exact Finsupp.liftAddHom_apply_single ..⟩

/-- Arhangel'skii–Tkachenko 3.3.3: the additive Sorgenfrey line is an open continuous
homomorphic image of a metrizable paratopological group. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At333SorgenfreyLineOpenHomImageMetrizablePara := by
  exact ⟨Multiplicative G, inferInstance, inferInstance, fun x ↦ lower x.toAdd,
    add_cont, met, fun x y ↦ lower.map_add x.toAdd y.toAdd, continuous_lower,
    open_lower, onto_lower⟩

/-- Arhangel'skii–Tkachenko 3.3.2: an open continuous homomorphic image of a metrizable
paratopological group can be Hausdorff and nonmetrizable. -/
theorem disproved : ¬ ArhangelskiiTkachenkoGroups1.At332OpenHomImageMetrizableParaMetrizable := by
  intro h
  apply SorgenfreyLine.not_metrizableSpace
  exact h (Multiplicative G) (Multiplicative ℝₗ) lower.toMultiplicative add_cont met
    (continuous_add (M := ℝₗ)) (inferInstanceAs (T2Space ℝₗ))
    continuous_lower open_lower onto_lower

end

end TopologyByExample.OpenProblems.Solutions.SorgenfreyQuotient
